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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 6311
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
function makeActor(room, index) -- 6311
	local sp = room.spawns -- 6312
	if index < 0 or index >= #sp then -- 6313
		return { -- 6314
			x = 0, -- 6314
			y = 0, -- 6314
			depth = 0, -- 6314
			depthSpeed = 0, -- 6314
			vx = 0, -- 6314
			vy = 0, -- 6314
			w = CHILD_W, -- 6314
			h = CHILD_H, -- 6314
			onGround = true, -- 6314
			facing = 1, -- 6314
			crouch = false, -- 6314
			rollT = 0, -- 6314
			covered = false, -- 6314
			alive = false -- 6314
		} -- 6314
	end -- 6314
	local s = sp[index + 1] -- 6316
	local child = s.h < SOLDIER_H -- 6317
	local ground = room.depth -- 6318
	local depth = ground == nil and 0 or math.max( -- 6319
		ground.min, -- 6319
		math.min(ground.max, s.depth or 0) -- 6319
	) -- 6319
	return { -- 6320
		x = s.x, -- 6321
		y = s.y, -- 6321
		depth = depth, -- 6321
		depthSpeed = 0, -- 6321
		vx = 0, -- 6321
		vy = 0, -- 6321
		w = child and CHILD_W or SOLDIER_W, -- 6322
		h = child and CHILD_H or SOLDIER_H, -- 6323
		onGround = true, -- 6324
		facing = 1, -- 6324
		crouch = false, -- 6324
		rollT = 0, -- 6324
		covered = false, -- 6324
		alive = true -- 6324
	} -- 6324
end -- 6324
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6329
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6330
end -- 6329
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6337
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6338
end -- 6337
function rayInterval(origin, direction, min, max) -- 6345
	if direction == 0 then -- 6346
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6347
	end -- 6347
	local a = (min - origin) / direction -- 6349
	local b = (max - origin) / direction -- 6350
	return { -- 6351
		min = math.min(a, b), -- 6351
		max = math.max(a, b) -- 6351
	} -- 6351
end -- 6351
function hitBox(ray, box) -- 6355
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6356
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6357
	local enter = math.max(0, x.min, y.min) -- 6358
	local leave = math.min(99999, x.max, y.max) -- 6359
	if box.depth ~= nil then -- 6360
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6361
		enter = math.max(enter, depth.min) -- 6362
		leave = math.min(leave, depth.max) -- 6363
	end -- 6363
	return leave >= enter and enter or -1 -- 6365
end -- 6365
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
	if tick >= ____exports.GATE_COUNT_END then -- 68
		return 20 -- 68
	end -- 68
	if tick >= 1260 then -- 69
		return 19 -- 69
	end -- 69
	if tick >= 1080 then -- 70
		return 18 -- 70
	end -- 70
	if tick >= 480 then -- 71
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
local GATE_WAVE_MARKS = {0, 540, 900, 1500} -- 189
local WARN_TICKS = 36 -- 190
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 192
local CONSUMABLE_CAP = 1 -- 193
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 195
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 197
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 199
local FIRE_COOLDOWN = 150 -- 200
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 202
local ENEMY_RANGE = 760 -- 203
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 205
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 207
local DEPTH_SPEED_RATIO = 0.55 -- 208
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 209
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 297
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 298
	if zoom < 1 then -- 299
		zoom = 1 -- 300
	end -- 300
	return { -- 302
		zoom = zoom, -- 303
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 304
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 305
	} -- 305
end -- 297
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 328
	if key == "prologue" then -- 329
		return "prologue-wait" -- 332
	end -- 332
	if key == "street" then -- 334
		return "street-run" -- 335
	end -- 335
	if key == "gate" then -- 337
		return "gate-idle" -- 338
	end -- 338
	if key == "gatepath" then -- 340
		return "gatepath-start" -- 341
	end -- 341
	if key == "forest" then -- 343
		return "forest-run" -- 344
	end -- 344
	if key == "tower" then -- 346
		return "tower-wait" -- 347
	end -- 347
	if key == "museum" then -- 349
		return "museum-cabinet" -- 350
	end -- 350
	return "run" -- 352
end -- 328
____exports.Play = __TS__Class() -- 355
local Play = ____exports.Play -- 355
Play.name = "Play" -- 355
function Play.prototype.____constructor(self, room, resume, run) -- 685
	self.enemies = {} -- 360
	self.boxes = {} -- 361
	self.floors = {} -- 362
	self.checkpoint = -1 -- 364
	self.flash = "" -- 366
	self.flashT = 0 -- 367
	self.traceT = 0 -- 370
	self.focusCart = false -- 372
	self.knocks = 0 -- 374
	self.knockT = 0 -- 375
	self.cartAxle = 0 -- 379
	self.cartDocked = false -- 381
	self.gripping = false -- 383
	self.gateOpen = false -- 385
	self.calmConsumed = false -- 387
	self.craftT = 0 -- 389
	self.nextDangerId = 1 -- 391
	self.wantRoom = "" -- 393
	self.carryCartAxle = -1 -- 395
	self.carryCartDocked = false -- 396
	self.checkpointCartAxle = -1 -- 398
	self.hasBottle = false -- 402
	self.bottleLandX = -1 -- 406
	self.bottleLandDepth = 0 -- 407
	self.bottleLandSurface = "brick" -- 408
	self.bottleTargetX = -1 -- 409
	self.bottleTargetY = 0 -- 410
	self.bottleLandT = 0 -- 411
	self.aimHold = 0 -- 413
	self.bottleAimCancelLatch = false -- 415
	self.redCartMemoryT = 0 -- 417
	self.footHintT = 0 -- 419
	self.ditchHinted = false -- 421
	self.forestPath = "" -- 423
	self.waterSeen = false -- 425
	self.scavStallBonus = 0 -- 427
	self.intentGateReunionHold = false -- 429
	self.pendingMuseumIntentTarget = "" -- 431
	self.scavX = 0 -- 433
	self.scavDir = 1 -- 434
	self.scavState = "patrol" -- 435
	self.scavT = 0 -- 436
	self.scavTargetX = 0 -- 437
	self.passed = false -- 439
	self.childMode = false -- 443
	self.phase = "" -- 445
	self.phaseTick = 0 -- 447
	self.gateTick = 0 -- 449
	self.countTick = 0 -- 451
	self.countArmed = false -- 453
	self.countPrevMove = 0 -- 455
	self.caughtT = 0 -- 457
	self.hp = 3 -- 459
	self.maxHp = 3 -- 460
	self.invulnT = 0 -- 466
	self.partnerStuck = 0 -- 468
	self.partnerLaneIdx = 0 -- 470
	self.partnerLaneHold = 0 -- 471
	self.coveredFlash = 0 -- 473
	self.coverHug = false -- 475
	self.coverNear = false -- 477
	self.coverEntity = "" -- 479
	self.coverBlocking = false -- 481
	self.gateNeedConfirm = false -- 483
	self.gateRestartArmed = true -- 485
	self.bottleAimX = -1 -- 487
	self.bottleAimY = 0 -- 488
	self.bottleAimDepth = 0 -- 489
	self.bottleSurfaceY = -1 -- 493
	self.bottleLandY = 0 -- 495
	self.events = {} -- 497
	self.eventSeq = 0 -- 499
	self.dogX = 0 -- 501
	self.dogDir = 1 -- 502
	self.dogState = "patrol" -- 503
	self.dogT = 0 -- 504
	self.dogTargetX = 0 -- 505
	self.scavSee = 0 -- 507
	self.scavChase = false -- 508
	self.gateSpawned = 0 -- 510
	self.gateFailCount = 0 -- 512
	self.isCampaign = false -- 516
	self.archiveDirty = false -- 524
	self.sessionDirty = false -- 526
	self.restartStory = false -- 528
	self.wellOpen = false -- 530
	self.wellX = 430 -- 532
	self.wellTaken = false -- 534
	self.museumReturn = false -- 536
	self.endingLines = {"", ""} -- 538
	self.towerDoorOpen = false -- 540
	self.towerHanded = false -- 541
	self.deskHold = 0 -- 542
	self.towerEndMustRelease = false -- 544
	self.equippedWeapon = "standard_gun" -- 557
	self.craftBench = { -- 559
		active = false, -- 560
		firstCraftDone = false, -- 561
		justCraftedTimer = 0, -- 562
		inventory = {}, -- 563
		recipes = {}, -- 564
		equippedWeapon = "standard_gun" -- 565
	} -- 565
	self.handledCraftRequests = {} -- 568
	self.benchReach = 48 -- 570
	self.pickups = {} -- 574
	self.rejectedPickupsInReach = {} -- 575
	self.reloadT = 0 -- 577
	self.objectiveDone = false -- 581
	self.hint = "" -- 583
	self.roomStartTick = 0 -- 585
	self.cartHitT = 0 -- 587
	self.cartExposed = false -- 588
	self.storyRoute = "" -- 592
	self.storySettled = false -- 594
	self.hpAtGate = -1 -- 596
	self.maxHpAtGate = -1 -- 597
	self.gatePreviewHp = 0 -- 599
	self.handTicks = 0 -- 601
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 603
	self.handArmed = false -- 605
	self.handDone = false -- 607
	self.lineSaid = false -- 608
	self.tied = false -- 610
	self.pathDone = false -- 612
	self.carryOn = false -- 614
	self.escortDone = false -- 616
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 620
	self.escapeRemaining = 0 -- 622
	self.escapeRetryCount = 0 -- 624
	self.introTick = 0 -- 626
	self.reloadOpen = false -- 630
	self.reloadAnswerTicks = 0 -- 632
	self.reloadWorldTicks = 0 -- 634
	self.reloadPath = {RELOAD_START} -- 636
	self.reloadPendingEffect = "" -- 638
	self.reloadTryCount = 0 -- 640
	self.talentModalActive = false -- 643
	self.useEscortDeathSummary = false -- 644
	self.escortFailed = false -- 645
	self.escortFailedTicks = 0 -- 646
	self.escortSummary = nil -- 647
	self.fieldWedgeSeq = 0 -- 655
	self.coyoteT = 0 -- 658
	self.jumpBufT = 0 -- 659
	self.bufferedJumpReleased = false -- 660
	self.playerJumped = false -- 661
	self.jumpCutActive = false -- 662
	self.isPaused = false -- 664
	self.ticks = 0 -- 671
	self.view = {zoom = 1, ox = 0, oy = 0} -- 673
	self.ox = 0 -- 675
	self.aimX = 0 -- 677
	self.aimY = 0 -- 678
	self.viewW = 0 -- 680
	self.viewH = 0 -- 681
	self.ox = room.originX -- 687
	self.room = withOrigin(room) -- 688
	local wr = self.room -- 689
	self.run = run or createRun() -- 690
	self.inventory = self.run.inventory -- 691
	self.archive = self.run.archive -- 692
	local story = self.run.story -- 693
	local savedEq = story.equippedWeapon -- 694
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 695
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 696
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 697
		self.equippedWeapon = savedEq -- 698
	else -- 698
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 700
	end -- 700
	self.isCampaign = wr.campaign ~= nil -- 702
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 703
	self:buildWorld() -- 704
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 707
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 709
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 710
	local soloRoom = wr.key == "museum" -- 712
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 713
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 714
	self.player = makeActor(wr, playerIdx) -- 715
	self.partner = makeActor(wr, partnerIdx) -- 716
	self.phase = phaseOf(wr.key) -- 717
	if soloRoom then -- 718
		if self.run.source == "chapter" then -- 720
			self.phase = "museum-cabinet" -- 721
		else -- 721
			local mp = self.archive.museumPhase -- 724
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 725
		end -- 725
	end -- 725
	if wr.story ~= nil then -- 731
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 732
	end -- 732
	self.cam.x = self.player.x -- 734
	self.cam.y = self.player.y + CAM_LOOK_UP -- 735
	self.cartAxle = wr.cart.startX -- 736
	self.escort = __TS__New( -- 737
		Escort, -- 737
		safeAnchorX(wr.marks) -- 737
	) -- 737
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 738
	if self.isCampaign then -- 739
		self:setupCampaign() -- 740
	else -- 740
		self:buildEnemies() -- 742
	end -- 742
	if resume ~= nil and resume.checkpoint > 0 then -- 745
		self.checkpoint = resume.checkpoint -- 746
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 747
			self.cartAxle = self.room.cart.endX -- 748
			self.cartDocked = true -- 749
			self.player.x = self.ox + 380 -- 752
			self.player.y = 0 -- 753
			self.player.vy = 0 -- 754
			self.player.onGround = true -- 755
			self.cam.x = self.player.x -- 756
			self.cam.y = self.player.y + CAM_LOOK_UP -- 757
		end -- 757
	end -- 757
	self:restoreStory() -- 760
end -- 685
function Play.prototype.towerEndReady(self) -- 547
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 548
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 549
end -- 547
function Play.prototype.recipeViews(self) -- 773
	local out = {} -- 774
	local i = 0 -- 775
	do -- 775
		i = 0 -- 776
		while i < #CRAFT_RECIPES do -- 776
			local r = CRAFT_RECIPES[i + 1] -- 777
			local cost = {} -- 778
			if r.cost.wood ~= nil then -- 779
				cost.wood = r.cost.wood -- 780
			end -- 780
			if r.cost.bell ~= nil then -- 782
				cost.bell = r.cost.bell -- 783
			end -- 783
			out[#out + 1] = { -- 785
				id = r.id, -- 786
				name = r.name, -- 787
				desc = r.desc, -- 788
				enhancedEffect = r.enhancedEffect, -- 789
				cost = cost, -- 790
				crafted = self.run.story.craftedWeapon == r.id -- 791
			} -- 791
			i = i + 1 -- 776
		end -- 776
	end -- 776
	if self.archive.artifactOwned then -- 795
		out[#out + 1] = { -- 796
			id = ARTIFACT_WEAPON_ID, -- 797
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 798
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 799
			enhancedEffect = "light", -- 800
			cost = {}, -- 801
			crafted = true -- 802
		} -- 802
	end -- 802
	return out -- 805
end -- 773
function Play.prototype.syncCraftBench(self) -- 809
	local view = self.craftBench -- 810
	local inv = self.run.inventory -- 811
	view.inventory = { -- 812
		wood = inv.wood, -- 812
		bell = inv.bell, -- 812
		scrap = inv.scrap, -- 812
		wedge = inv.wedge, -- 812
		ammo = inv.ammo -- 812
	} -- 812
	view.recipes = self:recipeViews() -- 813
	view.equippedWeapon = self.equippedWeapon -- 814
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 815
	if view.justCraftedTimer > 0 then -- 816
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 817
	end -- 817
end -- 809
function Play.prototype.inCraftBenchReach(self) -- 821
	local x = self.player.x - self.room.minX -- 822
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 823
end -- 821
function Play.prototype.openCraftBench(self) -- 827
	if self.room.key ~= "escort3" or self.craftBench.active then -- 828
		return -- 829
	end -- 829
	self.jumpBufT = 0 -- 831
	self.craftBench.active = true -- 832
	self.carryOn = false -- 833
	self.run.story.carry = false -- 834
	self.player.vx = 0 -- 835
	self.player.vy = 0 -- 836
	self.craftBench.justCraftedTimer = 0 -- 837
	self:syncCraftBench() -- 838
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 839
	self:log("开工台") -- 840
	self:emit( -- 841
		"benchOpen", -- 841
		{ -- 841
			recipes = __TS__ArrayMap( -- 842
				self.craftBench.recipes, -- 842
				function(____, r) return r.id end -- 842
			), -- 842
			inventory = self.craftBench.inventory, -- 843
			carry = self.carryOn -- 844
		} -- 844
	) -- 844
end -- 827
function Play.prototype.closeCraftBench(self) -- 849
	if not self.craftBench.active then -- 850
		return -- 851
	end -- 851
	self.craftBench.active = false -- 853
	self.craftBench.justCraftedTimer = 0 -- 854
	self.carryOn = true -- 855
	self.run.story.carry = true -- 856
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 857
	self:log("离站背起") -- 858
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 859
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 860
		self:triggerDeferredEscort3Draft() -- 861
	end -- 861
end -- 849
function Play.prototype.triggerDeferredEscort3Draft(self) -- 866
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 867
		return false -- 868
	end -- 868
	if self.run.story.talents == nil then -- 870
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 871
	end -- 871
	local st = self.run.story.talents -- 873
	if not st.deferred and st.room == "escort3" then -- 874
		return false -- 875
	end -- 875
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 877
	if self.useEscortDeathSummary and #st.offers > 0 then -- 878
		self.jumpBufT = 0 -- 879
		self.talentModalActive = true -- 880
	end -- 880
	self.sessionDirty = true -- 882
	return #st.offers > 0 -- 883
end -- 866
function Play.prototype.openTalentDraft(self) -- 887
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 888
		self.jumpBufT = 0 -- 889
		self.talentModalActive = true -- 890
	end -- 890
end -- 887
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 898
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 899
		return false -- 900
	end -- 900
	local recipe = findRecipe(recipeId) -- 902
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 903
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 904
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 905
		return false -- 906
	end -- 906
	local missing = missingMaterials(self.run.inventory, recipe) -- 908
	if #missing > 0 then -- 909
		self:flashSet( -- 910
			"缺料 · " .. table.concat(missing, " / "), -- 910
			1.6 -- 910
		) -- 910
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 911
		return false -- 912
	end -- 912
	payMaterials(self.run.inventory, recipe) -- 914
	self.handledCraftRequests[requestId] = true -- 915
	self.run.story.craftedWeapon = recipe.id -- 916
	self.run.story.equippedWeapon = recipe.id -- 917
	self.equippedWeapon = recipe.id -- 918
	self.sessionDirty = true -- 919
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 920
	self.craftBench.firstCraftDone = true -- 921
	self:syncCraftBench() -- 922
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 923
	self:log("改制 " .. recipe.id) -- 924
	self:emit("benchCraft", { -- 925
		recipeId = recipe.id, -- 926
		weapon = recipe.id, -- 927
		effect = recipe.enhancedEffect, -- 928
		wood = self.run.inventory.wood, -- 929
		bell = self.run.inventory.bell -- 930
	}) -- 930
	return true -- 932
end -- 898
function Play.prototype.equipWeapon(self, weaponId) -- 936
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 937
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 938
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 939
		return false -- 940
	end -- 940
	self.equippedWeapon = weaponId -- 942
	self.run.story.equippedWeapon = weaponId -- 943
	self.sessionDirty = true -- 944
	self:syncCraftBench() -- 945
	self:flashSet( -- 946
		"已装备 " .. weaponNameOf(weaponId), -- 946
		1 -- 946
	) -- 946
	self:emit("benchEquip", {weapon = weaponId}) -- 947
	return true -- 948
end -- 936
function Play.prototype.toggleArtifactWeapon(self) -- 952
	if not self.archive.artifactOwned or self.childMode then -- 953
		return false -- 954
	end -- 954
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 956
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 957
		return self:equipWeapon(fallback) -- 958
	end -- 958
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 960
end -- 952
function Play.prototype.exportSession(self) -- 964
	self:syncStory() -- 965
	local story = self.run.story -- 966
	local inv = self.run.inventory -- 967
	local taken = {} -- 968
	for k in pairs(self.run.taken) do -- 969
		if self.run.taken[k] == true then -- 970
			taken[#taken + 1] = k -- 971
		end -- 971
	end -- 971
	local segments = {} -- 974
	for k in pairs(story.segments) do -- 975
		if story.segments[k] == true then -- 976
			segments[#segments + 1] = k -- 977
		end -- 977
	end -- 977
	local props = {} -- 980
	for k in pairs(self.run.props) do -- 981
		local st = self.run.props[k] -- 982
		if st ~= nil then -- 983
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 984
		end -- 984
	end -- 984
	local talentRanks = {} -- 993
	if story.talents ~= nil then -- 994
		local ti = 0 -- 995
		do -- 995
			ti = 0 -- 996
			while ti < #ALL_TALENTS do -- 996
				local tid = ALL_TALENTS[ti + 1] -- 997
				local rk = story.talents.ranks[tid] or 0 -- 998
				if rk > 0 then -- 999
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1000
				end -- 1000
				ti = ti + 1 -- 996
			end -- 996
		end -- 996
	end -- 996
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 1006
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 1007
	local ____self_run_seed_6 = self.run.seed -- 1008
	local ____story_route_7 = story.route -- 1009
	local ____story_hp_8 = story.hp -- 1010
	local ____story_maxHp_9 = story.maxHp -- 1011
	local ____story_hpAtGate_10 = story.hpAtGate -- 1012
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1013
	local ____story_settled_12 = story.settled -- 1014
	local ____self_phase_13 = self.phase -- 1015
	local ____story_countTick_14 = story.countTick -- 1016
	local ____story_phaseTick_15 = story.phaseTick -- 1017
	local ____story_handTicks_16 = story.handTicks -- 1018
	local ____story_handDone_17 = story.handDone -- 1019
	local ____story_lineSaid_18 = story.lineSaid -- 1020
	local ____story_tied_19 = story.tied -- 1021
	local ____story_carry_20 = story.carry -- 1022
	local ____story_escortDone_21 = story.escortDone -- 1023
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1024
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1025
	local ____inv_wood_24 = inv.wood -- 1026
	local ____inv_bell_25 = inv.bell -- 1027
	local ____inv_scrap_26 = inv.scrap -- 1028
	local ____inv_wedge_27 = inv.wedge -- 1029
	local ____inv_ammo_28 = inv.ammo -- 1030
	local ____inv_shield_29 = inv.shield -- 1031
	local ____inv_pass_30 = inv.pass -- 1032
	local ____inv_quickbelt_31 = inv.quickbelt -- 1033
	local ____taken_32 = taken -- 1034
	local ____segments_33 = segments -- 1035
	local ____self_cartAxle_34 = self.cartAxle -- 1036
	local ____self_cartDocked_35 = self.cartDocked -- 1037
	local ____self_run_route_36 = self.run.route -- 1038
	local ____self_run_joined_37 = self.run.joined -- 1039
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1040
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1041
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1042
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1043
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1044
	local ____talentRanks_43 = talentRanks -- 1045
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1046
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1047
	local ____temp_0 -- 1048
	if story.talents ~= nil then -- 1048
		____temp_0 = story.talents.deferred -- 1048
	else -- 1048
		____temp_0 = false -- 1048
	end -- 1048
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1049
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1050
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1051
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1052
	local ____props_50 = props -- 1053
	local ____table_escortFailed_1 -- 1054
	if self.escortFailed then -- 1054
		____table_escortFailed_1 = nil -- 1054
	else -- 1054
		____table_escortFailed_1 = self.player.x -- 1054
	end -- 1054
	local ____table_escortFailed_2 -- 1055
	if self.escortFailed then -- 1055
		____table_escortFailed_2 = nil -- 1055
	else -- 1055
		____table_escortFailed_2 = self.player.y -- 1055
	end -- 1055
	local ____table_escortFailed_3 -- 1056
	if self.escortFailed then -- 1056
		____table_escortFailed_3 = nil -- 1056
	else -- 1056
		____table_escortFailed_3 = self.player.depth -- 1056
	end -- 1056
	return { -- 1004
		roomKey = ____temp_4, -- 1006
		checkpoint = ____temp_5, -- 1007
		seed = ____self_run_seed_6, -- 1008
		route = ____story_route_7, -- 1009
		hp = ____story_hp_8, -- 1010
		maxHp = ____story_maxHp_9, -- 1011
		hpAtGate = ____story_hpAtGate_10, -- 1012
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1013
		settled = ____story_settled_12, -- 1014
		phase = ____self_phase_13, -- 1015
		countTick = ____story_countTick_14, -- 1016
		phaseTick = ____story_phaseTick_15, -- 1017
		handTicks = ____story_handTicks_16, -- 1018
		handDone = ____story_handDone_17, -- 1019
		lineSaid = ____story_lineSaid_18, -- 1020
		tied = ____story_tied_19, -- 1021
		carry = ____story_carry_20, -- 1022
		escortDone = ____story_escortDone_21, -- 1023
		craftedWeapon = ____story_craftedWeapon_22, -- 1024
		equippedWeapon = ____self_equippedWeapon_23, -- 1025
		wood = ____inv_wood_24, -- 1026
		bell = ____inv_bell_25, -- 1027
		scrap = ____inv_scrap_26, -- 1028
		wedge = ____inv_wedge_27, -- 1029
		ammo = ____inv_ammo_28, -- 1030
		shield = ____inv_shield_29, -- 1031
		pass = ____inv_pass_30, -- 1032
		quickbelt = ____inv_quickbelt_31, -- 1033
		taken = ____taken_32, -- 1034
		segments = ____segments_33, -- 1035
		cartAxle = ____self_cartAxle_34, -- 1036
		cartDocked = ____self_cartDocked_35, -- 1037
		campaignRoute = ____self_run_route_36, -- 1038
		joined = ____self_run_joined_37, -- 1039
		c1Latch = ____self_run_c1Latch_38, -- 1040
		c2Latch = ____self_run_c2Latch_39, -- 1041
		talentSeed = ____temp_40, -- 1042
		talentRoom = ____temp_41, -- 1043
		talentOffers = ____temp_42, -- 1044
		talentRanks = ____talentRanks_43, -- 1045
		escortAttempt = ____temp_44, -- 1046
		escortVariant = ____temp_45, -- 1047
		talentDeferred = ____temp_0, -- 1048
		talentVitality = ____temp_46, -- 1049
		talentReload = ____temp_47, -- 1050
		talentGuard = ____temp_48, -- 1051
		talentCraft = ____temp_49, -- 1052
		props = ____props_50, -- 1053
		playerX = ____table_escortFailed_1, -- 1054
		playerY = ____table_escortFailed_2, -- 1055
		playerDepth = ____table_escortFailed_3, -- 1056
		gateTick = self.gateTick, -- 1057
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1058
			self.enemies, -- 1058
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1058
		) or nil, -- 1059
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1060
		gateFailCount = self.gateFailCount, -- 1061
		gateNeedConfirm = self.gateNeedConfirm, -- 1062
		hasBottle = self.hasBottle, -- 1063
		villagePassed = self.passed -- 1064
	} -- 1064
end -- 964
function Play.prototype.submitFeIntent(self, intent) -- 1072
	local kind = intent == nil and "" or intent.kind -- 1073
	if kind == "gateReunionHold" then -- 1074
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1075
			return false -- 1076
		end -- 1076
		local holding = intent.holding == true -- 1078
		self.intentGateReunionHold = holding -- 1079
		if not holding and self.phase == "gate-wait" then -- 1080
			if self.handTicks > 0 then -- 1081
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1082
			end -- 1082
			self.handTicks = 0 -- 1084
			self.handArmed = true -- 1085
		end -- 1085
		return true -- 1087
	end -- 1087
	if kind == "reloadOpen" then -- 1089
		local camp = self.room.campaign -- 1090
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1091
			return false -- 1092
		end -- 1092
		self:beginReload() -- 1094
		return self.reloadOpen -- 1095
	end -- 1095
	if kind == "reloadPathPreview" then -- 1097
		local path = intent.path -- 1098
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1099
	end -- 1099
	if kind == "reloadTapNode" then -- 1101
		local node = intent.node -- 1102
		if type(node) == "number" then -- 1103
			self:reloadTapNode(node) -- 1104
			return true -- 1105
		end -- 1105
		return false -- 1107
	end -- 1107
	if kind == "reloadPathCommit" then -- 1109
		local path = intent.path -- 1110
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1111
			local list = path -- 1112
			local i = 0 -- 1113
			do -- 1113
				i = 0 -- 1114
				while i < #list do -- 1114
					do -- 1114
						if i == 0 and list[i + 1] == RELOAD_START then -- 1115
							goto __continue89 -- 1116
						end -- 1116
						self:reloadTapNode(list[i + 1]) -- 1118
					end -- 1118
					::__continue89:: -- 1118
					i = i + 1 -- 1114
				end -- 1114
			end -- 1114
			return true -- 1120
		end -- 1120
		return false -- 1122
	end -- 1122
	if kind == "reloadCancel" then -- 1124
		self:closeReloadPuzzle() -- 1125
		return true -- 1126
	end -- 1126
	if kind == "reloadUseAmmo" then -- 1128
		return self:useAmmoPack() -- 1129
	end -- 1129
	if kind == "craftSubmit" then -- 1131
		local recipeId = intent.recipeId -- 1132
		local requestId = intent.requestId -- 1133
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1134
			return self:craftAtBench(recipeId, requestId) -- 1135
		end -- 1135
		return false -- 1137
	end -- 1137
	if kind == "craftEquip" then -- 1139
		local weaponId = intent.weaponId -- 1140
		if type(weaponId) == "string" then -- 1141
			return self:equipWeapon(weaponId) -- 1142
		end -- 1142
		return false -- 1144
	end -- 1144
	if kind == "craftClose" then -- 1146
		self:closeCraftBench() -- 1147
		return true -- 1148
	end -- 1148
	if kind == "chooseTalent" then -- 1150
		local slot = intent.slot -- 1151
		if type(slot) == "number" then -- 1152
			return self:chooseTalent(slot) -- 1153
		end -- 1153
		return false -- 1155
	end -- 1155
	if kind == "wellPick" then -- 1157
		return self:pickWell() -- 1158
	end -- 1158
	if kind == "museumInteract" then -- 1160
		local target = type(intent.target) == "string" and intent.target or "" -- 1161
		if target == "well_pickup" or target == "well" then -- 1162
			return self:pickWell() -- 1163
		end -- 1163
		if self.room.key ~= "museum" then -- 1165
			return false -- 1166
		end -- 1166
		return self:triggerMuseumIntent(target) -- 1168
	end -- 1168
	return false -- 1170
end -- 1072
function Play.prototype.triggerMuseumIntent(self, target) -- 1174
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1175
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1178
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1179
	if self.phase == "museum-cabinet" then -- 1180
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1181
			self.pendingMuseumIntentTarget = "cabinet" -- 1182
			return true -- 1183
		end -- 1183
	end -- 1183
	if self.phase == "museum-hall" then -- 1186
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1187
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1188
			return true -- 1189
		end -- 1189
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1191
			self.pendingMuseumIntentTarget = "hall" -- 1192
			return true -- 1193
		end -- 1193
	end -- 1193
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1196
		self.pendingMuseumIntentTarget = "lamp" -- 1199
		return true -- 1200
	end -- 1200
	if self.phase == "museum-return" then -- 1202
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1203
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1205
			return true -- 1206
		end -- 1206
	end -- 1206
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1209
		self.pendingMuseumIntentTarget = "done" -- 1210
		return true -- 1211
	end -- 1211
	return false -- 1213
end -- 1174
function Play.prototype.captureCheckpoint(self, id) -- 1217
	local inv = self.run.inventory -- 1218
	self.checkpointSnap = { -- 1219
		id = id, -- 1220
		wood = inv.wood, -- 1221
		bell = inv.bell, -- 1222
		scrap = inv.scrap, -- 1223
		wedge = inv.wedge, -- 1224
		ammo = inv.ammo, -- 1225
		shield = inv.shield, -- 1226
		pass = inv.pass, -- 1227
		quickbelt = inv.quickbelt, -- 1228
		crafted = self.run.story.craftedWeapon, -- 1229
		equipped = self.equippedWeapon, -- 1230
		carry = self.carryOn -- 1231
	} -- 1231
	self.run.story.cp = self.checkpointSnap -- 1233
end -- 1217
function Play.prototype.applyCheckpointSnap(self, id) -- 1237
	local snap = self.run.story.cp -- 1238
	if snap == nil or snap.id ~= id then -- 1239
		return false -- 1240
	end -- 1240
	self.checkpointSnap = snap -- 1242
	local inv = self.run.inventory -- 1243
	inv.wood = snap.wood -- 1244
	inv.bell = snap.bell -- 1245
	inv.scrap = snap.scrap -- 1246
	inv.wedge = snap.wedge -- 1247
	inv.ammo = snap.ammo -- 1248
	inv.shield = snap.shield -- 1249
	inv.pass = snap.pass -- 1250
	inv.quickbelt = snap.quickbelt -- 1251
	self.run.story.craftedWeapon = snap.crafted -- 1252
	self.equippedWeapon = snap.equipped -- 1253
	self.run.story.equippedWeapon = snap.equipped -- 1254
	self.carryOn = snap.carry -- 1255
	self.run.story.carry = snap.carry -- 1256
	self.craftBench.active = false -- 1257
	self:syncCraftBench() -- 1258
	return true -- 1259
end -- 1237
function Play.prototype.restoreStory(self) -- 1262
	local story = self.run.story -- 1263
	if story == nil then -- 1264
		return -- 1265
	end -- 1265
	if story.maxHp > 0 then -- 1267
		self.maxHp = story.maxHp -- 1268
		self.hp = math.max( -- 1269
			1, -- 1269
			math.min(story.hp, story.maxHp) -- 1269
		) -- 1269
	end -- 1269
	if self.run.source == "chapter" and self.room.key == "gate" and story.hp > 0 and story.hp < story.maxHp then -- 1271
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1272
	end -- 1272
	self.storyRoute = story.route -- 1274
	self.storySettled = story.settled -- 1275
	self.hpAtGate = story.hpAtGate -- 1276
	self.maxHpAtGate = story.maxHpAtGate -- 1277
	self.handDone = story.handDone -- 1278
	self.lineSaid = story.lineSaid -- 1279
	self.tied = story.handDone -- 1280
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1281
	self.museumReturn = story.museumReturn -- 1282
	story.museumReturn = false -- 1283
	self.escortDone = story.escortDone -- 1284
	self:syncCraftBench() -- 1285
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1286
		self.cartAxle = self.room.cart.endX -- 1287
		self.cartDocked = true -- 1288
	end -- 1288
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1290
	self.waterSeen = story.segments.water_lantern == true -- 1292
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1294
		self:applyCheckpointSnap(self.checkpoint) -- 1295
	end -- 1295
	if self.room.key == "gatepath" and self.carryOn then -- 1298
		self.phase = "gatepath-carry" -- 1299
		self.pathDone = true -- 1300
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1301
	end -- 1301
	if self.room.key == "tower" and story.route == "soldier" then -- 1304
		self.carryOn = false -- 1305
		self.run.story.carry = false -- 1306
		self.player.w = SOLDIER_W -- 1307
		self.player.h = SOLDIER_H -- 1308
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1309
		self.partner = { -- 1310
			x = math.max(self.ox + 408, self.player.x - 24), -- 1311
			y = 0, -- 1312
			depth = 0, -- 1313
			depthSpeed = 0, -- 1314
			vx = 0, -- 1315
			vy = 0, -- 1316
			w = CHILD_W, -- 1317
			h = CHILD_H, -- 1318
			onGround = true, -- 1319
			facing = 1, -- 1320
			crouch = false, -- 1321
			rollT = 0, -- 1322
			covered = false, -- 1323
			alive = true -- 1324
		} -- 1324
	end -- 1324
	if self.room.key == "tower" then -- 1328
		if story.segments.tower_door == true then -- 1329
			self:openTowerDoor() -- 1330
		end -- 1330
		self.towerHanded = story.segments.tower_handover == true -- 1332
		self.deskHold = 0 -- 1333
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1334
			self.phase = story.phase -- 1335
			self.phaseTick = story.phaseTick -- 1336
			if story.phase == "tower-knock" then -- 1337
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1338
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1339
				self:writeTowerNames() -- 1340
			end -- 1340
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1342
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1343
				self.player.y = 0 -- 1344
				if story.route == "soldier" and self.partner.alive then -- 1345
					self.partner.x = self.player.x - 28 -- 1346
					self.partner.y = 0 -- 1347
					self.partner.facing = 1 -- 1348
				end -- 1348
			end -- 1348
		end -- 1348
	end -- 1348
	if self.room.key == "prologue" then -- 1354
		local ph = story.phase -- 1355
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1356
			self.phase = ph -- 1357
			self.phaseTick = story.phaseTick -- 1358
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1359
			self.player.y = 0 -- 1360
			self.player.depth = 0 -- 1361
			self.player.vx = 0 -- 1362
			self.partner.x = self.ox + 300 -- 1363
			self.partner.y = 0 -- 1364
			self.partner.depth = 0 -- 1365
			self.partner.vx = 0 -- 1366
			self.partner.alive = true -- 1367
			if ph == "prologue-follow" then -- 1368
				self.partner.crouch = false -- 1369
				self.partner.h = CHILD_H -- 1370
			else -- 1370
				self.partner.crouch = true -- 1372
				self.partner.h = CHILD_CROUCH_H -- 1373
			end -- 1373
			self.cam.x = self.player.x -- 1375
		end -- 1375
		return -- 1377
	end -- 1377
	if self.room.key ~= "gate" then -- 1379
		return -- 1380
	end -- 1380
	local ____temp_51 -- 1382
	if self.room.story == nil then -- 1382
		____temp_51 = nil -- 1382
	else -- 1382
		____temp_51 = self.room.story.gate -- 1382
	end -- 1382
	local g = ____temp_51 -- 1382
	if g == nil then -- 1383
		return -- 1384
	end -- 1384
	if story.phase == "gate-send" then -- 1387
		self.phase = "gate-send" -- 1388
		self.gateTick = g.holdTicks -- 1389
		self.gateSpawned = #GATE_WAVE_MARKS -- 1390
		self.enemies = {} -- 1391
		self.player.x = self.ox + g.doorX - 40 -- 1392
		self.player.y = 0 -- 1393
		self.player.depth = 0 -- 1394
		self.player.vx = 0 -- 1395
		self.player.vy = 0 -- 1396
		self.player.onGround = true -- 1397
		self.partner.x = self.ox + g.waitX -- 1398
		self.partner.y = 0 -- 1399
		self.partner.depth = 0 -- 1400
		self.partner.alive = true -- 1401
		self.cam.x = self.player.x -- 1402
		self.handTicks = 0 -- 1403
		self.handArmed = false -- 1404
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1405
		return -- 1406
	end -- 1406
	if not story.settled then -- 1408
		return -- 1409
	end -- 1409
	self.gateTick = g.holdTicks -- 1412
	self.gateSpawned = #GATE_WAVE_MARKS -- 1413
	self.enemies = {} -- 1414
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1415
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1416
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1417
		self:swapToChild(g.doorX + 30) -- 1418
		self.countPrevMove = 0 -- 1419
		self.countArmed = false -- 1420
		return -- 1421
	end -- 1421
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1423
		self.phase = story.phase -- 1424
		self.countTick = ____exports.GATE_COUNT_END -- 1425
		self.phaseTick = story.phaseTick -- 1426
		self:swapToChild(g.doorX + 30) -- 1427
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1428
			0, -- 1428
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1428
		) -- 1428
		self.handArmed = false -- 1429
	end -- 1429
end -- 1262
function Play.prototype.buildWorld(self) -- 1434
	local room = self.room -- 1435
	self.boxes = {} -- 1436
	self.floors = {} -- 1437
	local i = 0 -- 1438
	do -- 1438
		i = 0 -- 1439
		while i < #room.floors do -- 1439
			local f = room.floors[i + 1] -- 1440
			local ____self_floors_52 = self.floors -- 1441
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1441
			i = i + 1 -- 1439
		end -- 1439
	end -- 1439
	do -- 1439
		i = 0 -- 1443
		while i < #room.solids do -- 1443
			local s = room.solids[i + 1] -- 1444
			if not s.decorative then -- 1445
				local ____self_boxes_64 = self.boxes -- 1450
				local ____s_x_55 = s.x -- 1451
				local ____temp_56 = s.x + s.w -- 1451
				local ____s_y_57 = s.y -- 1451
				local ____temp_58 = s.y + s.h -- 1451
				local ____temp_53 -- 1452
				if room.depth == nil then -- 1452
					____temp_53 = nil -- 1452
				else -- 1452
					____temp_53 = s.depth -- 1452
				end -- 1452
				local ____temp_59 = s.passable == true -- 1453
				local ____s_label_60 = s.label -- 1453
				local ____s_id_61 = s.id -- 1454
				local ____temp_62 = s.soft == true -- 1454
				local ____temp_63 = s.hidden == true -- 1454
				local ____temp_54 -- 1455
				if s.breakable == nil then -- 1455
					____temp_54 = nil -- 1455
				else -- 1455
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1455
				end -- 1455
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1450
					x0 = ____s_x_55, -- 1451
					x1 = ____temp_56, -- 1451
					y0 = ____s_y_57, -- 1451
					y1 = ____temp_58, -- 1451
					depth = ____temp_53, -- 1452
					passable = ____temp_59, -- 1453
					label = ____s_label_60, -- 1453
					id = ____s_id_61, -- 1454
					soft = ____temp_62, -- 1454
					hidden = ____temp_63, -- 1454
					breakable = ____temp_54, -- 1455
					interact = s.interact -- 1456
				} -- 1456
			end -- 1456
			i = i + 1 -- 1443
		end -- 1443
	end -- 1443
	local arch = room.arch -- 1460
	if arch.h > 0 then -- 1461
		local bottom = arch.y + arch.h -- 1462
		local ____self_boxes_65 = self.boxes -- 1463
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1463
			x0 = arch.x0, -- 1463
			x1 = arch.x1, -- 1463
			y0 = bottom, -- 1463
			y1 = bottom + (arch.thickness or 1), -- 1463
			depth = room.depth, -- 1464
			label = arch.label -- 1464
		} -- 1464
	end -- 1464
	do -- 1464
		i = 0 -- 1466
		while i < #room.stairs do -- 1466
			local st = room.stairs[i + 1] -- 1467
			local n = st.steps + 1 -- 1468
			local stepW = (st.x1 - st.x0) / n -- 1469
			local k = 0 -- 1470
			do -- 1470
				k = 0 -- 1471
				while k < n do -- 1471
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1472
					local x0 = st.x0 + stepW * k -- 1473
					local ____self_boxes_69 = self.boxes -- 1476
					local ____temp_67 = x0 + stepW -- 1477
					local ____temp_68 = -8 -- 1477
					local ____temp_66 -- 1478
					if room.depth == nil then -- 1478
						____temp_66 = nil -- 1478
					else -- 1478
						____temp_66 = st.depth -- 1478
					end -- 1478
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1476
						x0 = x0, -- 1477
						x1 = ____temp_67, -- 1477
						y0 = ____temp_68, -- 1477
						y1 = y, -- 1477
						depth = ____temp_66, -- 1478
						passable = true, -- 1479
						crouchStep = st.crouchStep -- 1479
					} -- 1479
					k = k + 1 -- 1471
				end -- 1471
			end -- 1471
			i = i + 1 -- 1466
		end -- 1466
	end -- 1466
end -- 1434
function Play.prototype.setupCampaign(self) -- 1489
	local wr = self.room -- 1490
	local c = wr.campaign -- 1491
	if c == nil then -- 1492
		return -- 1493
	end -- 1493
	self.roomStartTick = self.run.ticks -- 1495
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1496
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1498
		self.run.joined = true -- 1500
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1501
		local ____self_run_74 = self.run -- 1503
		local ____temp_73 -- 1503
		if wr.key == "s2-drygoods" then -- 1503
			local ____temp_72 = self.run.route ~= "drygoods" -- 1504
			if not ____temp_72 then -- 1504
				local ____opt_70 = self.run.props.s2_board -- 1504
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1504
			end -- 1504
			____temp_73 = ____temp_72 -- 1504
		else -- 1504
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1505
		end -- 1505
		____self_run_74.joined = ____temp_73 -- 1503
	end -- 1503
	local x = wr.minX + 60 -- 1507
	local y = 0 -- 1508
	local depth = 0 -- 1509
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1510
		x = wr.minX + 210 -- 1511
		depth = -32 -- 1512
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1513
		x = wr.minX + 40 -- 1514
		y = 32 -- 1515
		depth = 32 -- 1516
	end -- 1516
	self.player = { -- 1518
		x = x, -- 1519
		y = y, -- 1519
		depth = depth, -- 1519
		depthSpeed = 0, -- 1519
		vx = 0, -- 1519
		vy = 0, -- 1519
		w = SOLDIER_W, -- 1520
		h = SOLDIER_H, -- 1520
		onGround = y <= 0, -- 1520
		facing = 1, -- 1520
		crouch = false, -- 1520
		rollT = 0, -- 1520
		covered = false, -- 1520
		alive = true -- 1520
	} -- 1520
	self.coyoteT = 0 -- 1522
	self.jumpBufT = 0 -- 1523
	self.playerJumped = false -- 1524
	self.jumpCutActive = false -- 1525
	self.partner = { -- 1526
		x = x + 60, -- 1527
		y = y, -- 1527
		depth = depth, -- 1527
		depthSpeed = 0, -- 1527
		vx = 0, -- 1527
		vy = 0, -- 1527
		w = CHILD_W, -- 1528
		h = CHILD_H, -- 1528
		onGround = y <= 0, -- 1528
		facing = 1, -- 1528
		crouch = false, -- 1528
		rollT = 0, -- 1528
		covered = false, -- 1528
		alive = true -- 1528
	} -- 1528
	self.cam.x = x -- 1530
	self.cam.y = y + CAM_LOOK_UP -- 1531
	self.phase = "run" -- 1532
	self.hp = self.maxHp -- 1533
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1534
		if self.run.story.talents == nil then -- 1535
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1536
		end -- 1536
		local st = self.run.story.talents -- 1538
		local variants = ESCORT_VARIANTS[wr.key] -- 1539
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1540
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1541
		else -- 1541
			st.variant = 0 -- 1543
		end -- 1543
		if wr.key == "escort3" then -- 1547
			if st.room ~= "escort3" then -- 1548
				st.room = "escort3" -- 1549
				st.deferred = true -- 1550
				st.offers = {} -- 1551
			end -- 1551
		else -- 1551
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1554
		end -- 1554
	end -- 1554
	self:buildEnemies() -- 1557
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1558
	local i = 0 -- 1559
	do -- 1559
		i = 0 -- 1560
		while i < #self.boxes do -- 1560
			do -- 1560
				local b = self.boxes[i + 1] -- 1561
				if b.id == nil then -- 1562
					goto __continue167 -- 1563
				end -- 1563
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1566
					b.broken = true -- 1567
					goto __continue167 -- 1568
				end -- 1568
				local st = self.run.props[b.id] -- 1570
				if st ~= nil then -- 1571
					b.broken = st.broken -- 1572
					local ____temp_75 -- 1573
					if b.breakable == nil then -- 1573
						____temp_75 = nil -- 1573
					else -- 1573
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1573
					end -- 1573
					b.breakable = ____temp_75 -- 1573
					b.hidden = b.hidden == true and st.revealed ~= true -- 1574
					if b.hidden then -- 1575
						b.broken = true -- 1576
					end -- 1576
				elseif b.hidden == true then -- 1578
					b.broken = true -- 1580
				end -- 1580
			end -- 1580
			::__continue167:: -- 1580
			i = i + 1 -- 1560
		end -- 1560
	end -- 1560
	if wr.cart.bodyW > 0 then -- 1583
		self.cartAxle = wr.cart.startX -- 1584
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1585
			self.cartAxle = wr.cart.endX -- 1586
			self.cartDocked = true -- 1587
		end -- 1587
	end -- 1587
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1590
end -- 1489
function Play.prototype.log(self, line) -- 1593
	local ____self_run_log_76 = self.run.log -- 1594
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1594
	if #self.run.log > 120 then -- 1595
		table.remove(self.run.log, 1) -- 1596
	end -- 1596
end -- 1593
function Play.prototype.buildEnemies(self) -- 1600
	self.enemies = {} -- 1601
	if self.isCampaign then -- 1602
		local variants = ESCORT_VARIANTS[self.room.key] -- 1603
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1604
		local ____useVariant_80 -- 1609
		if useVariant then -- 1609
			local ____temp_79 = #variants - 1 -- 1610
			local ____opt_77 = self.run.story.talents -- 1610
			____useVariant_80 = math.max( -- 1610
				0, -- 1610
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1610
			) -- 1610
		else -- 1610
			____useVariant_80 = 0 -- 1611
		end -- 1611
		local vIdx = ____useVariant_80 -- 1609
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1612
		local i = 0 -- 1613
		do -- 1613
			i = 0 -- 1614
			while i < #spawnList do -- 1614
				local sp = spawnList[i + 1] -- 1615
				local kind = sp.kind or "gunner" -- 1616
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1617
				local sx = useVariant and self.ox + sp.x or sp.x -- 1618
				local ____self_enemies_81 = self.enemies -- 1619
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1619
					x = sx, -- 1620
					y = sp.y, -- 1620
					depth = sp.depth, -- 1620
					w = 26, -- 1620
					h = sp.h, -- 1620
					alive = true, -- 1620
					hitT = 0, -- 1620
					warnT = 0, -- 1620
					fireCd = 40, -- 1620
					kind = kind, -- 1621
					shieldHp = hp, -- 1621
					shieldHpMax = hp, -- 1621
					drop = sp.drop or "none", -- 1621
					homeX = sx, -- 1622
					swingT = 0, -- 1622
					awake = false, -- 1622
					squad = i -- 1622
				} -- 1622
				i = i + 1 -- 1614
			end -- 1614
		end -- 1614
		return -- 1625
	end -- 1625
	if self.room.key == "checkpoint" then -- 1627
		local ____self_enemies_82 = self.enemies -- 1628
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1628
			x = self.ox + 430, -- 1628
			y = 0, -- 1628
			w = 26, -- 1628
			h = 84, -- 1628
			alive = true, -- 1628
			hitT = 0, -- 1628
			warnT = 0, -- 1628
			fireCd = 0 -- 1628
		} -- 1628
		local ____self_enemies_83 = self.enemies -- 1629
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1629
			x = self.ox + 505, -- 1629
			y = 0, -- 1629
			w = 26, -- 1629
			h = 84, -- 1629
			alive = true, -- 1629
			hitT = 0, -- 1629
			warnT = 0, -- 1629
			fireCd = 0 -- 1629
		} -- 1629
		return -- 1630
	end -- 1630
	if self.room.key == "street" then -- 1632
		local ____self_enemies_84 = self.enemies -- 1634
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1634
			x = self.ox + 340, -- 1634
			y = 0, -- 1634
			w = 26, -- 1634
			h = 84, -- 1634
			alive = true, -- 1634
			hitT = 0, -- 1634
			warnT = 0, -- 1634
			fireCd = 0 -- 1634
		} -- 1634
		local ____self_enemies_85 = self.enemies -- 1635
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1635
			x = self.ox + 560, -- 1635
			y = 0, -- 1635
			w = 26, -- 1635
			h = 84, -- 1635
			alive = true, -- 1635
			hitT = 0, -- 1635
			warnT = 0, -- 1635
			fireCd = 0 -- 1635
		} -- 1635
	end -- 1635
end -- 1600
function Play.prototype.emit(self, name, data) -- 1641
	local ____self_events_86 = self.events -- 1642
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1642
	self.eventSeq = self.eventSeq + 1 -- 1643
	if #self.events > 256 then -- 1644
		table.remove(self.events, 1) -- 1645
	end -- 1645
end -- 1641
function Play.prototype.drainEvents(self) -- 1653
	local out = self.events -- 1654
	self.events = {} -- 1655
	return out -- 1656
end -- 1653
function Play.prototype.adoptEvents(self, events) -- 1665
	if #events == 0 then -- 1666
		return -- 1667
	end -- 1667
	local keep = {} -- 1669
	local i = 0 -- 1670
	do -- 1670
		i = 0 -- 1671
		while i < #events do -- 1671
			do -- 1671
				local e = events[i + 1] -- 1672
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1673
					goto __continue189 -- 1674
				end -- 1674
				keep[#keep + 1] = e -- 1676
			end -- 1676
			::__continue189:: -- 1676
			i = i + 1 -- 1671
		end -- 1671
	end -- 1671
	if #keep == 0 then -- 1678
		return -- 1679
	end -- 1679
	self.events = __TS__ArrayConcat(keep, self.events) -- 1681
	do -- 1681
		i = 0 -- 1682
		while i < #self.events do -- 1682
			self.events[i + 1].seq = i -- 1683
			i = i + 1 -- 1682
		end -- 1682
	end -- 1682
	self.eventSeq = #self.events -- 1685
end -- 1665
function Play.prototype.talentRank(self, talent) -- 1688
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1689
		return self.run.story.talents.ranks[talent] or 0 -- 1690
	end -- 1690
	return 0 -- 1692
end -- 1688
function Play.prototype.reloadNeedTicks(self) -- 1696
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1697
end -- 1696
function Play.prototype.getStoryTalentOffers(self) -- 1701
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1702
		return {} -- 1703
	end -- 1703
	local st = self.run.story.talents -- 1705
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1706
end -- 1701
function Play.prototype.getStoryTalentRanks(self) -- 1710
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1711
		return nil -- 1712
	end -- 1712
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1714
end -- 1710
function Play.prototype.getEscortAttempt(self) -- 1718
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1719
end -- 1718
function Play.prototype.chooseTalent(self, slot) -- 1722
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1723
		return false -- 1724
	end -- 1724
	local st = self.run.story.talents -- 1726
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1727
	if st == nil or talent == nil then -- 1728
		return false -- 1729
	end -- 1729
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1731
	st.offers = {} -- 1732
	self.talentModalActive = false -- 1733
	local extraMsg = "" -- 1734
	if talent == "vitality" then -- 1735
		self.maxHp = self.maxHp + 1 -- 1736
		self.hp = self.hp + 1 -- 1737
		self.run.story.maxHp = self.maxHp -- 1738
		self.run.story.hp = self.hp -- 1739
	elseif talent == "salvage" then -- 1740
		local inv = self.run.inventory -- 1741
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1742
			inv.wood = inv.wood + 1 -- 1743
			extraMsg = " · 得木纹筹×1" -- 1744
		else -- 1744
			inv.bell = inv.bell + 1 -- 1746
			extraMsg = " · 得铃纹筹×1" -- 1747
		end -- 1747
		self:syncCraftBench() -- 1749
	end -- 1749
	self.sessionDirty = true -- 1751
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1752
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1753
	return true -- 1754
end -- 1722
function Play.prototype.beginReload(self) -- 1761
	self.reloadT = self:reloadTicks() -- 1762
	local camp = self.room.campaign -- 1763
	if camp ~= nil and camp.reloadPuzzle == true then -- 1764
		self:openReloadPuzzle() -- 1765
	end -- 1765
end -- 1761
function Play.prototype.openReloadPuzzle(self) -- 1770
	self.jumpBufT = 0 -- 1771
	self.reloadOpen = true -- 1772
	self.reloadAnswerTicks = 0 -- 1773
	self.reloadWorldTicks = 0 -- 1774
	self.reloadPath = {RELOAD_START} -- 1775
	self.reloadPendingEffect = "" -- 1776
	self.reloadTryCount = self.reloadTryCount + 1 -- 1777
	self:emit( -- 1778
		"reloadOpen", -- 1778
		{ -- 1778
			tryCount = self.reloadTryCount, -- 1778
			needTicks = self:reloadNeedTicks() -- 1778
		} -- 1778
	) -- 1778
end -- 1770
function Play.prototype.closeReloadPuzzle(self) -- 1782
	self.reloadOpen = false -- 1783
	self.reloadAnswerTicks = 0 -- 1784
	self.reloadWorldTicks = 0 -- 1785
	self.reloadPath = {RELOAD_START} -- 1786
	self.reloadPendingEffect = "" -- 1787
end -- 1782
function Play.prototype.reloadTapNode(self, node) -- 1794
	if not self.reloadOpen then -- 1795
		return -- 1796
	end -- 1796
	local path = self.reloadPath -- 1798
	local last = path[#path] -- 1799
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1800
		self.reloadPath = {RELOAD_START} -- 1801
		self:emit("reloadInvalid", {node = node, at = last}) -- 1802
		return -- 1803
	end -- 1803
	path[#path + 1] = node -- 1805
	if node ~= RELOAD_TARGET then -- 1806
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1807
		return -- 1808
	end -- 1808
	if not reloadPathValid(path) then -- 1810
		self.reloadPath = {RELOAD_START} -- 1811
		self:emit("reloadInvalid", {node = node, at = last}) -- 1812
		return -- 1813
	end -- 1813
	self.reloadPendingEffect = reloadEffectOf(path) -- 1815
	self.reloadOpen = false -- 1816
	self.reloadT = 0 -- 1817
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1818
	self:flashSet( -- 1821
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1821
		1.4 -- 1821
	) -- 1821
end -- 1794
function Play.prototype.consumeReloadEffect(self) -- 1825
	local e = self.reloadPendingEffect -- 1826
	if e ~= "" then -- 1827
		self.reloadPendingEffect = "" -- 1828
	end -- 1828
	return e -- 1830
end -- 1825
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1837
	if count == nil then -- 1837
		count = 1 -- 1837
	end -- 1837
	if delayTicks == nil then -- 1837
		delayTicks = 60 -- 1837
	end -- 1837
	local best = -1 -- 1838
	local bestD = 1000000000 -- 1839
	local i = 0 -- 1840
	local woken = {} -- 1841
	local n = 0 -- 1842
	while n < count do -- 1843
		best = -1 -- 1844
		bestD = 1000000000 -- 1845
		do -- 1845
			i = 0 -- 1846
			while i < #self.enemies do -- 1846
				do -- 1846
					if woken[i] == true then -- 1847
						goto __continue223 -- 1848
					end -- 1848
					local e = self.enemies[i + 1] -- 1850
					if not e.alive then -- 1851
						goto __continue223 -- 1852
					end -- 1852
					local d = math.abs(e.x - from.x) -- 1854
					if d < bestD then -- 1855
						bestD = d -- 1856
						best = i -- 1857
					end -- 1857
				end -- 1857
				::__continue223:: -- 1857
				i = i + 1 -- 1846
			end -- 1846
		end -- 1846
		if best < 0 then -- 1860
			break -- 1861
		end -- 1861
		woken[best] = true -- 1863
		local e = self.enemies[best + 1] -- 1864
		e.awake = true -- 1865
		e.warnT = 0 -- 1866
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1867
		n = n + 1 -- 1868
	end -- 1868
	if n == 0 then -- 1870
		return -- 1871
	end -- 1871
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1873
end -- 1837
function Play.prototype.reloadTicks(self) -- 1876
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1877
end -- 1876
function Play.prototype.update(self, dt, input) -- 1880
	self:syncCraftBench() -- 1881
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1882
		self:closeCraftBench() -- 1883
		return -- 1884
	end -- 1884
	if input.pause.pressed then -- 1886
		self.paused = not self.paused -- 1887
	end -- 1887
	if self.flashT > 0 then -- 1889
		self.flashT = self.flashT - dt -- 1890
		if self.flashT <= 0 then -- 1891
			self.flash = "" -- 1892
		end -- 1892
	end -- 1892
	if self.traceT > 0 then -- 1895
		self.traceT = self.traceT - dt -- 1896
		if self.traceT <= 0 then -- 1897
			self.trace = nil -- 1898
		end -- 1898
	end -- 1898
	if self.paused then -- 1901
		self:updateCamera(dt) -- 1902
		return -- 1903
	end -- 1903
	if self.escortFailed then -- 1906
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1907
		self:updateCamera(dt) -- 1908
		return -- 1909
	end -- 1909
	if self.craftBench.active then -- 1913
		self:updateCamera(dt) -- 1914
		return -- 1915
	end -- 1915
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1918
		self:updateCamera(dt) -- 1919
		return -- 1920
	end -- 1920
	if self.reloadOpen then -- 1925
		local needTicks = self:reloadNeedTicks() -- 1926
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1927
		if self.reloadAnswerTicks > needTicks then -- 1928
			self.reloadOpen = false -- 1929
			self.reloadPendingEffect = "" -- 1930
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1931
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1932
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1933
			self:updateCamera(dt) -- 1934
			return -- 1935
		else -- 1935
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1937
		end -- 1937
	end -- 1937
	self.ticks = self.ticks + 1 -- 1941
	if self.invulnT > 0 then -- 1944
		self.invulnT = self.invulnT - 1 -- 1945
	end -- 1945
	if self.isCampaign then -- 1947
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1948
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1948
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1949
	end -- 1949
	local p = self.player -- 1951
	self:stepPlayer(p, dt, input) -- 1952
	self:refreshCover(p, input) -- 1954
	if self.carryOn then -- 1955
		self:carryPose() -- 1956
	end -- 1956
	if self.isCampaign then -- 1958
		self:stepCampaign(dt, input) -- 1959
		if not self.carryOn then -- 1960
			self:stepCampaignPartner(dt) -- 1961
		end -- 1961
	end -- 1961
	self:stepEnemies(dt, input) -- 1966
	if not self.isCampaign then -- 1967
		self:stepStory(dt, input) -- 1968
		self:stepEscort(dt, input) -- 1969
		self:stepVillage(dt, input) -- 1970
		self:stepChase(dt, input) -- 1971
		self:stepInteract(dt, input) -- 1972
	end -- 1972
	self:updateGate() -- 1974
	self:updateCamera(dt) -- 1975
	self:syncStory() -- 1977
end -- 1880
function Play.prototype.isEnemyLineClear(self, index) -- 1981
	local e = self.enemies[index + 1] -- 1982
	if e == nil or not e.alive then -- 1983
		return false -- 1984
	end -- 1984
	if self.reloadPendingEffect == "light" then -- 1986
		return true -- 1987
	end -- 1987
	local a = self.player -- 1989
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 1990
	local muzzleY = a.y + a.h * 0.72 -- 1991
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 1992
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 1993
	local tx = e.x -- 1994
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 1995
	local targetDepth = e.depth or 0 -- 1996
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 1997
	local dx = tx - ox -- 1998
	local dy = ty - oy -- 1999
	local dist = math.sqrt(dx * dx + dy * dy) -- 2000
	if dist < 1 then -- 2001
		return true -- 2002
	end -- 2002
	local ndx = dx / dist -- 2004
	local ndy = dy / dist -- 2005
	local dDepth = (targetDepth - a.depth) / dist -- 2006
	local solid = self:raycastSolid({ -- 2007
		x = ox, -- 2008
		y = muzzleY, -- 2009
		dx = ndx, -- 2010
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2011
		depth = a.depth, -- 2012
		dDepth = dDepth -- 2013
	}) -- 2013
	return solid.t < 0 or solid.t >= dist - 8 -- 2015
end -- 1981
function Play.prototype.isUnderLowCeiling(self) -- 2019
	return self.childMode and self:needsCrouch(self.player) -- 2020
end -- 2019
function Play.prototype.canUseAmmoPack(self) -- 2024
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2025
end -- 2024
function Play.prototype.useAmmoPack(self) -- 2030
	if not self:canUseAmmoPack() then -- 2031
		return false -- 2032
	end -- 2032
	local inv = self.run.inventory -- 2034
	self.reloadT = 0 -- 2035
	self:closeReloadPuzzle() -- 2036
	inv.ammo = inv.ammo - 1 -- 2037
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2038
	self:log("用备用弹包") -- 2039
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2040
	return true -- 2041
end -- 2030
function Play.prototype.needsCrouch(self, a) -- 2045
	for ____, box in ipairs(self.boxes) do -- 2046
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2047
			return true -- 2051
		end -- 2051
	end -- 2051
	return false -- 2054
end -- 2045
function Play.prototype.coverAt(self, a) -- 2061
	local best = nil -- 2062
	local bestGap = 24 -- 2063
	local half = a.w / 2 -- 2064
	local i = 0 -- 2065
	do -- 2065
		i = 0 -- 2066
		while i < #self.boxes do -- 2066
			do -- 2066
				local b = self.boxes[i + 1] -- 2067
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2068
					goto __continue265 -- 2069
				end -- 2069
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2071
					goto __continue265 -- 2072
				end -- 2072
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2074
				if gap < bestGap then -- 2075
					bestGap = gap -- 2076
					best = b -- 2077
				end -- 2077
			end -- 2077
			::__continue265:: -- 2077
			i = i + 1 -- 2066
		end -- 2066
	end -- 2066
	return best -- 2080
end -- 2061
function Play.prototype.nearCover(self, a) -- 2083
	return self:coverAt(a) ~= nil -- 2084
end -- 2083
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2088
	if enemy == nil then -- 2089
		return false -- 2090
	end -- 2090
	local fromRight = enemy.x >= a.x -- 2092
	local edge = fromRight and b.x0 or b.x1 -- 2093
	local ____fromRight_89 -- 2094
	if fromRight then -- 2094
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2094
	else -- 2094
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2095
	end -- 2095
	local between = ____fromRight_89 -- 2094
	local separation = enemy.x - a.x -- 2096
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2097
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2098
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2099
end -- 2088
function Play.prototype.nearestEnemy(self, a) -- 2102
	local best -- 2103
	local bestD = 1000000000 -- 2104
	local i = 0 -- 2105
	do -- 2105
		i = 0 -- 2106
		while i < #self.enemies do -- 2106
			do -- 2106
				local e = self.enemies[i + 1] -- 2107
				if not e.alive then -- 2108
					goto __continue274 -- 2109
				end -- 2109
				local d = math.abs(e.x - a.x) -- 2111
				if d < bestD then -- 2112
					bestD = d -- 2113
					best = e -- 2114
				end -- 2114
			end -- 2114
			::__continue274:: -- 2114
			i = i + 1 -- 2106
		end -- 2106
	end -- 2106
	return best -- 2117
end -- 2102
function Play.prototype.refreshCover(self, a, input) -- 2121
	if self.childMode then -- 2122
		self.coverNear = false -- 2123
		self.coverHug = false -- 2124
		self.coverEntity = "" -- 2125
		self.coverBlocking = false -- 2126
		a.covered = false -- 2127
		return -- 2128
	end -- 2128
	local b = self:coverAt(a) -- 2130
	self.coverNear = b ~= nil -- 2131
	a.covered = self.coverNear and input.cover.held -- 2132
	self.coverHug = a.covered -- 2133
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2134
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2135
		b, -- 2135
		a, -- 2135
		self:nearestEnemy(a) -- 2135
	) -- 2135
end -- 2121
function Play.prototype.cartHandleInReach(self, a) -- 2139
	if a == nil then -- 2139
		a = self.player -- 2139
	end -- 2139
	local c = self.room.cart -- 2140
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2141
		return false -- 2142
	end -- 2142
	local handleX = self.cartAxle + c.handleOffset -- 2144
	local ____table_childMode_90 -- 2145
	if self.childMode then -- 2145
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2146
	else -- 2146
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2147
	end -- 2147
	local depthOk = ____table_childMode_90 -- 2145
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2148
end -- 2139
function Play.prototype.nearLowLedge(self, a, facing) -- 2153
	if facing == nil then -- 2153
		facing = a.facing -- 2153
	end -- 2153
	local reach = 26 -- 2154
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2155
	local x1 = x0 + reach -- 2156
	local i = 0 -- 2157
	do -- 2157
		i = 0 -- 2158
		while i < #self.boxes do -- 2158
			do -- 2158
				local b = self.boxes[i + 1] -- 2159
				if b.passable or b.broken or b.hidden or b.soft then -- 2160
					goto __continue283 -- 2160
				end -- 2160
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2161
					goto __continue283 -- 2162
				end -- 2162
				local rise = b.y1 - a.y -- 2164
				if rise > 0 and rise <= LEDGE_RISE then -- 2165
					return true -- 2166
				end -- 2166
			end -- 2166
			::__continue283:: -- 2166
			i = i + 1 -- 2158
		end -- 2158
	end -- 2158
	return false -- 2169
end -- 2153
function Play.prototype.stepPlayer(self, a, dt, input) -- 2172
	a.depthSpeed = 0 -- 2173
	if not a.alive then -- 2174
		return -- 2175
	end -- 2175
	local isChild = self.childMode -- 2177
	local lowArch = isChild and self:needsCrouch(a) -- 2179
	if self:storyLocked() then -- 2181
		a.vx = 0 -- 2182
		a.crouch = isChild and lowArch -- 2183
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2184
		self.coyoteT = 0 -- 2185
		self.jumpBufT = 0 -- 2186
		self.playerJumped = false -- 2187
		self.jumpCutActive = false -- 2188
		self:fallY(a, dt) -- 2189
		return -- 2190
	end -- 2190
	if not isChild and self.escort.state == "calming" then -- 2193
		a.crouch = false -- 2194
		a.h = SOLDIER_H -- 2195
		a.vx = 0 -- 2196
		self.coyoteT = 0 -- 2197
		self.jumpBufT = 0 -- 2198
		self.playerJumped = false -- 2199
		self.jumpCutActive = false -- 2200
		self:fallY(a, dt) -- 2201
		return -- 2202
	end -- 2202
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2204
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2205
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2206
	local nearCover = not isChild and self:nearCover(a) -- 2207
	a.covered = nearCover and input.cover.held -- 2208
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2210
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2211
	if a.onGround then -- 2214
		self.coyoteT = 0.09 -- 2215
		self.playerJumped = false -- 2216
		self.jumpCutActive = false -- 2217
	else -- 2217
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2219
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2220
			self.jumpCutActive = true -- 2221
		end -- 2221
	end -- 2221
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2224
		self.jumpBufT = 0 -- 2225
	elseif input.jump.pressed then -- 2226
		self.jumpBufT = 0.1 -- 2227
		self.bufferedJumpReleased = input.jump.released -- 2228
	else -- 2228
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2230
		if self.jumpBufT > 0 and input.jump.released then -- 2231
			self.bufferedJumpReleased = true -- 2231
		end -- 2231
	end -- 2231
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2236
		a.rollT = 0 -- 2236
	end -- 2236
	if a.rollT > 0 then -- 2237
		if a.rollT <= 0.075 then -- 2238
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2239
				a.rollT = 0 -- 2240
				self.jumpBufT = 0 -- 2241
				self:shoot(a) -- 2242
				return -- 2243
			end -- 2243
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2245
				a.rollT = 0 -- 2246
				a.vy = SOLDIER_JUMP -- 2247
				a.onGround = false -- 2248
				self.coyoteT = 0 -- 2249
				self.jumpBufT = 0 -- 2250
				self.playerJumped = true -- 2251
				self.jumpCutActive = self.bufferedJumpReleased -- 2252
				self:flashSet("翻上去", 0.3) -- 2253
				return -- 2254
			end -- 2254
		end -- 2254
		local rollStep = math.min(dt, a.rollT) -- 2257
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2258
		local curveMul = 1.28 - 0.56 * progress -- 2259
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2260
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2261
		a.vx = a.facing * rollSpd * curveMul -- 2262
		self:slideX(a, a.vx * rollStep) -- 2263
		self:fallY(a, dt, true) -- 2264
		if a.rollT <= 0 then -- 2265
			self:flashSet("翻滚结束", 0.5) -- 2266
		end -- 2266
		return -- 2268
	end -- 2268
	if not isChild and self.jumpBufT > 0 then -- 2271
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2272
		local vault = self:nearLowLedge(a, facing) -- 2273
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2274
		if canVault then -- 2275
			a.facing = facing -- 2276
			self.jumpBufT = 0 -- 2277
			a.vy = SOLDIER_JUMP -- 2278
			a.onGround = false -- 2279
			self.coyoteT = 0 -- 2280
			self.playerJumped = true -- 2281
			self.jumpCutActive = self.bufferedJumpReleased -- 2282
			self:flashSet("翻上去", 0.3) -- 2283
			return -- 2284
		end -- 2284
		if a.onGround then -- 2286
			a.facing = facing -- 2287
			self.jumpBufT = 0 -- 2288
			a.rollT = ROLL_TIME -- 2289
			self:flashSet("翻滚", 0.3) -- 2290
			return -- 2291
		end -- 2291
	end -- 2291
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2295
	if isChild then -- 2296
		if input.cover.held then -- 2297
			speed = CHILD_SLOW -- 2298
		end -- 2298
		if a.crouch then -- 2300
			speed = CHILD_SLOW -- 2301
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2302
			speed = CHILD_SPEED * 1.22 -- 2305
		end -- 2305
	else -- 2305
		if self:isEscortRoom() then -- 2308
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2309
		end -- 2309
		if a.covered then -- 2311
			speed = speed * 0.45 -- 2312
		end -- 2312
	end -- 2312
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2317
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2318
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2320
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2321
	if dir ~= 0 then -- 2322
		a.facing = dir > 0 and 1 or -1 -- 2323
	end -- 2323
	local targetVx = dir * speed * diagonal -- 2326
	if handsBusy then -- 2327
		a.vx = 0 -- 2328
	elseif dir ~= 0 then -- 2329
		local reversing = a.vx * targetVx < -1 -- 2330
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2331
		local maxStep = speed / rampTime * dt -- 2332
		local diffVx = targetVx - a.vx -- 2333
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2334
	else -- 2334
		local stopTime = a.onGround and 0.04 or 0.08 -- 2336
		local maxDecel = speed / stopTime * dt -- 2337
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2338
	end -- 2338
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2342
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2343
		a.vy = CHILD_JUMP -- 2344
		a.onGround = false -- 2345
		self.coyoteT = 0 -- 2346
		self.jumpBufT = 0 -- 2347
		self.playerJumped = true -- 2348
		self.jumpCutActive = self.bufferedJumpReleased -- 2349
		self:flashSet("跳", 0.25) -- 2350
	end -- 2350
	local previousDepth = a.depth -- 2354
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2355
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2356
	self:slideX(a, a.vx * dt) -- 2357
	self:fallY(a, dt, true) -- 2358
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2361
		self:shoot(a) -- 2362
	end -- 2362
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2365
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2366
	if ____temp_93 then -- 2366
		local ____opt_91 = self.room.campaign -- 2367
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2366
	end -- 2366
	if ____temp_93 and wantManualReload then -- 2366
		input.uiRightPressed = false -- 2368
		self:beginReload() -- 2369
	end -- 2369
end -- 2172
function Play.prototype.stepPartner(self, p, dt) -- 2374
	local a = self.partner -- 2375
	if not a.alive then -- 2376
		return -- 2377
	end -- 2377
	a.crouch = false -- 2379
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2380
	a.vx = 0 -- 2381
	a.depthSpeed = 0 -- 2382
	self:fallY(a, dt) -- 2383
end -- 2374
function Play.prototype.stepEscort(self, dt, input) -- 2390
	local a = self.partner -- 2391
	a.depthSpeed = 0 -- 2392
	if not a.alive then -- 2393
		return -- 2394
	end -- 2394
	if self.room.key == "gatepath" then -- 2396
		if self.carryOn then -- 2398
			return -- 2399
		end -- 2399
		local p = self.player -- 2402
		a.depth = p.depth -- 2403
		a.facing = p.facing -- 2404
		a.crouch = false -- 2405
		a.h = CHILD_H -- 2406
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2407
		a.y = p.y -- 2408
		a.vy = 0 -- 2409
		a.vx = p.vx -- 2410
		a.onGround = p.onGround -- 2411
		return -- 2412
	end -- 2412
	if not self:escortOn() then -- 2414
		a.vx = 0 -- 2415
		self:fallY(a, dt) -- 2416
		return -- 2417
	end -- 2417
	local p = self.player -- 2419
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2420
	local hadKnock1 = self.escort.knock1 -- 2421
	local hadKnock2 = self.escort.knock2 -- 2422
	self.calmConsumed = self.escort:update( -- 2423
		input, -- 2423
		p.x, -- 2423
		p.facing, -- 2423
		a.x, -- 2423
		dist -- 2423
	) -- 2423
	if not hadKnock1 and self.escort.knock1 then -- 2425
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2426
	end -- 2426
	if not hadKnock2 and self.escort.knock2 then -- 2428
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2429
	end -- 2429
	a.crouch = self.escort.crouchPose -- 2431
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2432
	if not self.escort.stopped then -- 2433
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2434
		local previousDepth = a.depth -- 2435
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2436
		local distance = math.max( -- 2437
			-travel, -- 2437
			math.min(travel, targetDepth - previousDepth) -- 2437
		) -- 2437
		self:slideDepth(a, distance) -- 2438
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2439
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2440
			a.vy = CHILD_JUMP -- 2441
			a.onGround = false -- 2442
		end -- 2442
	end -- 2442
	local dir = self.escort:moveDir(a.x) -- 2445
	a.vx = dir * CHILD_SPEED -- 2446
	if dir ~= 0 then -- 2447
		a.facing = dir -- 2448
		local before = a.x -- 2449
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2450
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2452
			a.vy = CHILD_JUMP -- 2453
			a.onGround = false -- 2454
		end -- 2454
	end -- 2454
	self:fallY(a, dt) -- 2457
end -- 2390
function Play.prototype.escortOn(self) -- 2461
	if self.room.key == "checkpoint" then -- 2462
		return true -- 2463
	end -- 2463
	if self.room.key == "gatepath" then -- 2465
		return true -- 2466
	end -- 2466
	if self.room.key == "prologue" then -- 2468
		return self.phase == "prologue-follow" -- 2469
	end -- 2469
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2471
		return true -- 2473
	end -- 2473
	return self.room.key == "street" -- 2475
end -- 2461
function Play.prototype.storyLocked(self) -- 2479
	if self.caughtT > 0 then -- 2480
		return true -- 2481
	end -- 2481
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2483
		return true -- 2485
	end -- 2485
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2487
		return true -- 2488
	end -- 2488
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2490
		return true -- 2491
	end -- 2491
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2493
		return true -- 2494
	end -- 2494
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2496
		return true -- 2497
	end -- 2497
	if self.craftBench.active then -- 2500
		return true -- 2501
	end -- 2501
	return false -- 2503
end -- 2479
function Play.prototype.swapToChild(self, x) -- 2507
	local tmp = self.player -- 2508
	self.player = self.partner -- 2509
	self.partner = tmp -- 2510
	self.childMode = true -- 2511
	self.player.alive = true -- 2512
	self.player.x = self.ox + x -- 2513
	self.player.y = 0 -- 2514
	self.player.depth = 0 -- 2515
	self.player.depthSpeed = 0 -- 2516
	self.player.vy = 0 -- 2517
	self.player.vx = 0 -- 2518
	self.player.onGround = true -- 2519
	self.player.crouch = false -- 2520
	self.player.h = CHILD_H -- 2521
	self.player.facing = 1 -- 2522
	self.player.rollT = 0 -- 2523
	self.coyoteT = 0 -- 2524
	self.jumpBufT = 0 -- 2525
	self.playerJumped = false -- 2526
	self.jumpCutActive = false -- 2527
	self.partner.alive = true -- 2528
	self.cam.x = self.player.x -- 2529
end -- 2507
function Play.prototype.swapToSoldier(self, x, childX) -- 2533
	local tmp = self.player -- 2534
	self.player = self.partner -- 2535
	self.partner = tmp -- 2536
	self.childMode = false -- 2537
	self.player.alive = true -- 2538
	self.player.x = self.ox + x -- 2539
	self.player.y = 0 -- 2540
	self.player.depth = 0 -- 2541
	self.player.depthSpeed = 0 -- 2542
	self.player.vy = 0 -- 2543
	self.player.vx = 0 -- 2544
	self.player.onGround = true -- 2545
	self.player.crouch = false -- 2546
	self.player.h = SOLDIER_H -- 2547
	self.player.facing = 1 -- 2548
	self.player.rollT = 0 -- 2549
	self.coyoteT = 0 -- 2550
	self.jumpBufT = 0 -- 2551
	self.playerJumped = false -- 2552
	self.jumpCutActive = false -- 2553
	self.partner.alive = true -- 2554
	self.partner.x = self.ox + childX -- 2555
	self.partner.y = 0 -- 2556
	self.partner.depth = 0 -- 2557
	self.partner.depthSpeed = 0 -- 2558
	self.partner.vx = 0 -- 2559
	self.partner.vy = 0 -- 2560
	self.partner.onGround = true -- 2561
	self.partner.crouch = true -- 2562
	self.partner.h = CHILD_CROUCH_H -- 2563
	self.cam.x = self.player.x -- 2564
end -- 2533
function Play.prototype.stepStory(self, dt, input) -- 2568
	if self.room.key == "prologue" then -- 2569
		self:stepPrologue(dt, input) -- 2570
	elseif self.room.key == "street" then -- 2571
		self:stepStreet(dt, input) -- 2572
	elseif self.room.key == "gate" then -- 2573
		self:stepGate(dt, input) -- 2574
	elseif self.room.key == "gatepath" then -- 2575
		self:stepGatePath() -- 2576
	elseif self.room.key == "tower" then -- 2577
		self:stepTower(dt, input) -- 2578
	elseif self.room.key == "museum" then -- 2579
		self:stepMuseum(dt, input) -- 2580
	end -- 2580
end -- 2568
function Play.prototype.canPersistProgress(self) -- 2586
	return not self.isCampaign and self.run.source == "official" -- 2587
end -- 2586
function Play.prototype.wellWindow(self) -- 2591
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2592
end -- 2591
function Play.prototype.nearWell(self) -- 2597
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2598
end -- 2597
function Play.prototype.pickWell(self) -- 2606
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2607
		return false -- 2608
	end -- 2608
	self.phase = "prologue-well" -- 2610
	self.phaseTick = 0 -- 2611
	self.wellOpen = false -- 2612
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2613
	self:log("旧井拾取") -- 2614
	return true -- 2615
end -- 2606
function Play.prototype.stepPrologue(self, dt, input) -- 2618
	local child = self.partner -- 2619
	if self.museumReturn then -- 2620
		self.museumReturn = false -- 2622
		self.phase = "prologue-wait" -- 2623
		self.phaseTick = 0 -- 2624
		self.player.x = self.ox + 260 -- 2625
		self.player.y = 0 -- 2626
		self.player.depth = 0 -- 2627
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2628
	end -- 2628
	if self.phase == "prologue-wake" then -- 2631
		self.introTick = self.introTick + 1 -- 2632
		if self.introTick == 60 then -- 2633
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2634
		end -- 2634
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2636
			self.phase = "prologue-shadow" -- 2637
			self.introTick = 0 -- 2638
			self:flashSet("门缝里两道影子", 1.2) -- 2639
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2640
		end -- 2640
		return -- 2642
	end -- 2642
	if self.phase == "prologue-shadow" then -- 2644
		self.introTick = self.introTick + 1 -- 2645
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2646
			self.phase = "prologue-escape" -- 2648
			self.introTick = 0 -- 2649
			self.escapeRemaining = self.escapeDuration -- 2650
			self.escapeRetryCount = 0 -- 2651
			self:swapToChild(100) -- 2652
			self:flashSet( -- 2653
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2653
				1.6 -- 2653
			) -- 2653
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2654
		end -- 2654
		return -- 2658
	end -- 2658
	if self.phase == "prologue-escape" then -- 2660
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2661
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2662
			self.phase = "prologue-hide" -- 2664
			self.introTick = 0 -- 2665
			self.player.vx = 0 -- 2666
			self.player.crouch = true -- 2667
			self.player.h = CHILD_CROUCH_H -- 2668
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2669
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2670
			return -- 2674
		end -- 2674
		if self.escapeRemaining <= 0 then -- 2676
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2678
			self.player.x = self.ox + 100 -- 2679
			self.player.y = 0 -- 2680
			self.player.depth = 0 -- 2681
			self.player.vx = 0 -- 2682
			self.player.vy = 0 -- 2683
			self.escapeRemaining = self.escapeDuration -- 2684
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2685
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2686
			return -- 2687
		end -- 2687
		return -- 2689
	end -- 2689
	if self.phase == "prologue-hide" then -- 2691
		self.introTick = self.introTick + 1 -- 2692
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2693
			self.phase = "prologue-wait" -- 2695
			self.phaseTick = 0 -- 2696
			self.introTick = 0 -- 2697
			self:swapToSoldier(260, 300) -- 2698
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2699
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2700
		end -- 2700
		return -- 2702
	end -- 2702
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2705
	if self.phase == "prologue-wait" then -- 2706
		child.crouch = true -- 2707
		child.h = CHILD_CROUCH_H -- 2708
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2709
			self:pickWell() -- 2710
			return -- 2711
		end -- 2711
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2714
			self.archive.museumPhase = "well_reflect" -- 2716
			self.archiveDirty = true -- 2717
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2718
			return -- 2719
		end -- 2719
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2721
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2723
		if near and input.interact.pressed then -- 2724
			self.phase = "prologue-give" -- 2725
			self.phaseTick = 0 -- 2726
			self:flashSet("递出针套", 1) -- 2727
		end -- 2727
		return -- 2729
	end -- 2729
	if self.phase == "prologue-well" then -- 2731
		self.phaseTick = self.phaseTick + 1 -- 2733
		if self.phaseTick == 12 then -- 2734
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2735
		elseif self.phaseTick >= 30 then -- 2736
			self.phase = "prologue-wait" -- 2737
			self.phaseTick = 0 -- 2738
			self.wellTaken = true -- 2739
			self.wellOpen = false -- 2740
			self.run.archive.artifactOwned = true -- 2741
			self.archiveDirty = true -- 2742
			self:emit("artifactFound", { -- 2743
				x = self.ox + self.wellX, -- 2744
				y = 0, -- 2744
				room = "prologue", -- 2744
				once = true, -- 2744
				source = self.run.source -- 2745
			}) -- 2745
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2747
			self:log("井底取到时间穿梭器") -- 2748
		end -- 2748
		return -- 2750
	end -- 2750
	if self.phase == "prologue-give" then -- 2752
		self.phaseTick = self.phaseTick + 1 -- 2753
		if self.phaseTick == 36 then -- 2754
			self:flashSet("针套递过去", 0.9) -- 2755
		elseif self.phaseTick == 108 then -- 2756
			self:flashSet("纸条塞进针套", 1) -- 2757
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2758
			self.phase = "prologue-follow" -- 2759
			self.phaseTick = 0 -- 2760
			child.crouch = false -- 2761
			child.h = CHILD_H -- 2762
			self:flashSet("她跟上了", 1.2) -- 2763
		end -- 2763
		return -- 2765
	end -- 2765
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2768
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2769
		self:requestRoom(next, "序章跟到门口") -- 2770
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2771
	end -- 2771
end -- 2618
function Play.prototype.stepStreet(self, dt, input) -- 2776
	local p = self.player -- 2777
	local c = self.partner -- 2778
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2779
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2780
		self:requestRoom(next, "两人都到街尾") -- 2781
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2782
	end -- 2782
end -- 2776
function Play.prototype.spawnGateWave(self) -- 2786
	local ____self_94, ____gateSpawned_95 = self, "gateSpawned" -- 2787
	local ____self_gateSpawned_96 = ____self_94[____gateSpawned_95] -- 2787
	____self_94[____gateSpawned_95] = ____self_gateSpawned_96 + 1 -- 2787
	local idx = ____self_gateSpawned_96 -- 2787
	local enemy = { -- 2788
		x = self.ox + 620 + idx * 62, -- 2789
		y = 0, -- 2789
		w = 26, -- 2789
		h = 84, -- 2789
		alive = true, -- 2790
		hitT = 0, -- 2790
		warnT = 0, -- 2790
		fireCd = 90 + idx * 45 -- 2790
	} -- 2790
	local ____self_enemies_97 = self.enemies -- 2792
	____self_enemies_97[#____self_enemies_97 + 1] = enemy -- 2792
	return enemy -- 2793
end -- 2786
function Play.prototype.restoreGateSession(self, s) -- 2797
	local ____opt_98 = self.room.story -- 2798
	local g = ____opt_98 and ____opt_98.gate -- 2798
	if g == nil then -- 2799
		return -- 2799
	end -- 2799
	self.gateFailCount = s.gateFailCount or 0 -- 2800
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2801
		return -- 2801
	end -- 2801
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2802
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2803
	self.gateRestartArmed = not self.gateNeedConfirm -- 2804
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2805
		return -- 2805
	end -- 2805
	self.partner.x = g.waitX -- 2806
	if s.phase ~= "gate-hold" then -- 2807
		return -- 2807
	end -- 2807
	self.phase = "gate-hold" -- 2808
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2809
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2810
		local ____opt_100 = s.gateEnemies -- 2811
		local saved = ____opt_100 and ____opt_100[self.gateSpawned + 1] -- 2811
		local enemy = self:spawnGateWave() -- 2812
		if saved ~= nil then -- 2814
			enemy.x = math.max( -- 2815
				self.room.minX, -- 2815
				math.min(self.room.maxX, saved.x) -- 2815
			) -- 2815
			enemy.alive = saved.alive -- 2816
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2817
			enemy.fireCd = saved.fireCd -- 2818
		end -- 2818
	end -- 2818
end -- 2797
function Play.prototype.stepGate(self, dt, input) -- 2824
	local ____temp_102 -- 2825
	if self.room.story == nil then -- 2825
		____temp_102 = nil -- 2825
	else -- 2825
		____temp_102 = self.room.story.gate -- 2825
	end -- 2825
	local g = ____temp_102 -- 2825
	if g == nil then -- 2826
		return -- 2827
	end -- 2827
	local p = self.player -- 2829
	if self.phase == "gate-idle" then -- 2830
		local a = self.partner -- 2832
		local gap = g.waitX - a.x -- 2833
		if math.abs(gap) > 3 then -- 2834
			a.facing = gap > 0 and 1 or -1 -- 2835
			a.vx = a.facing * CHILD_SPEED -- 2836
			local beforeX = a.x -- 2837
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2838
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2839
				a.vy = CHILD_JUMP -- 2840
				a.onGround = false -- 2841
			end -- 2841
			self:fallY(a, dt) -- 2843
		else -- 2843
			a.vx = 0 -- 2845
			a.x = g.waitX -- 2846
		end -- 2846
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2849
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2850
		if self.gateNeedConfirm then -- 2851
			if not input.interact.held then -- 2854
				self.gateRestartArmed = true -- 2855
			end -- 2855
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2857
				self.gateNeedConfirm = false -- 2858
				self.gateRestartArmed = true -- 2859
				self.phase = "gate-hold" -- 2860
				self.gateTick = 0 -- 2861
				self.gateSpawned = 0 -- 2862
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2863
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2864
			end -- 2864
			return -- 2866
		end -- 2866
		if atWinch and atWait then -- 2868
			self.phase = "gate-hold" -- 2869
			self.gateTick = 0 -- 2870
			self.gateSpawned = 0 -- 2871
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2872
		end -- 2872
		return -- 2874
	end -- 2874
	if self.phase == "gate-hold" then -- 2876
		self.gateTick = self.gateTick + 1 -- 2877
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2879
			local idx = self.gateSpawned -- 2880
			self:spawnGateWave() -- 2881
			self:flashSet( -- 2882
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2882
				0.9 -- 2882
			) -- 2882
		end -- 2882
		if self.gateTick == 900 then -- 2884
			self:flashSet("棚布落下", 1) -- 2885
		elseif self.gateTick == 2100 then -- 2886
			self:flashSet("门底透进冷光了", 1) -- 2887
		end -- 2887
		if self.gateTick >= g.holdTicks then -- 2889
			self:captureGateBlood() -- 2892
			self.phase = "gate-send" -- 2893
			self.phaseTick = 0 -- 2894
			self.enemies = {} -- 2896
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2897
		end -- 2897
		return -- 2899
	end -- 2899
	if self.phase == "gate-send" then -- 2901
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2902
		if near and input.interact.pressed then -- 2903
			self:commitRoute() -- 2906
			self:swapToChild(g.doorX + 30) -- 2907
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2908
			self.phaseTick = 0 -- 2909
			self.countTick = 0 -- 2910
			self.countArmed = false -- 2912
			self.countPrevMove = input.moveX -- 2913
			self:flashSet("门开了 · 送她出去", 1.8) -- 2914
		end -- 2914
		return -- 2916
	end -- 2916
	if self.phase == "gate-farewell" then -- 2918
		self.phaseTick = self.phaseTick + 1 -- 2919
		self.countPrevMove = input.moveX -- 2920
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2921
			self.phase = "gate-count" -- 2922
			self.phaseTick = 0 -- 2923
			self.countTick = 0 -- 2924
			self.countArmed = false -- 2925
		end -- 2925
		return -- 2927
	end -- 2927
	if self.phase == "gate-count" then -- 2929
		self.countTick = self.countTick + 1 -- 2930
		if self.countTick == 360 then -- 2931
			self:flashSet("门关上", 0.9) -- 2932
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2933
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2934
			if self.storyRoute == "soldier" then -- 2938
				self.phase = "gate-wait" -- 2940
				self.phaseTick = 0 -- 2941
				self.knocks = 1 -- 2942
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2943
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2945
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2946
			else -- 2946
				self:flashSet("数到二十", 2.2) -- 2948
			end -- 2948
		end -- 2948
		local prevMove = self.countPrevMove -- 2953
		self.countPrevMove = input.moveX -- 2954
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2955
			if prevMove <= 0 and input.moveX > 0 then -- 2956
				self.countArmed = true -- 2957
			end -- 2957
			if self.countArmed and input.moveX > 0 then -- 2959
				self.phase = "gate-walk" -- 2960
				self.phaseTick = 0 -- 2961
				self:flashSet("她迈出第一步", 1.4) -- 2962
				self:emit("storyExit", { -- 2963
					route = "child", -- 2963
					via = "walk", -- 2963
					countTick = self.countTick, -- 2963
					hp = self.hp, -- 2963
					maxHp = self.maxHp -- 2963
				}) -- 2963
			end -- 2963
		end -- 2963
		return -- 2966
	end -- 2966
	if self.phase == "gate-wait" then -- 2968
		self.phaseTick = self.phaseTick + 1 -- 2970
		if self.phaseTick == 12 then -- 2971
			self.knocks = 2 -- 2972
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2973
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2974
		end -- 2974
		local held = input.interact.held or self.intentGateReunionHold -- 2976
		if not held then -- 2977
			if self.handTicks > 0 then -- 2978
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2979
			end -- 2979
			self.handTicks = 0 -- 2981
			self.handArmed = true -- 2982
			return -- 2983
		end -- 2983
		if self.handArmed then -- 2985
			self.handTicks = self.handTicks + 1 -- 2986
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2987
				self.intentGateReunionHold = false -- 2988
				self.phase = "gate-hand" -- 2989
				self.phaseTick = 0 -- 2990
				self.handDone = true -- 2991
				self.tied = true -- 2992
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2993
				if not self.lineSaid then -- 2994
					self.lineSaid = true -- 2995
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2996
				end -- 2996
				self:flashSet("我们走吧。", 3) -- 2998
			end -- 2998
		end -- 2998
		return -- 3001
	end -- 3001
	if self.phase == "gate-hand" then -- 3003
		self.phaseTick = self.phaseTick + 1 -- 3005
		if self.phaseTick == 30 then -- 3006
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 3007
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 3008
			self:emit("storyExit", { -- 3009
				route = "soldier", -- 3009
				via = "hand", -- 3009
				handTicks = self.handTicks, -- 3009
				hp = self.hp, -- 3009
				maxHp = self.maxHp -- 3009
			}) -- 3009
			self:requestRoom("gatepath", "牵手同行") -- 3010
		end -- 3010
		return -- 3012
	end -- 3012
	if self.phase == "gate-walk" then -- 3015
		if self.player.x >= g.exitX then -- 3016
			self:requestRoom("outside", "走出城门") -- 3017
			self:flashSet("出城门 · 城外", 1.4) -- 3018
		end -- 3018
	end -- 3018
end -- 2824
function Play.prototype.captureGateBlood(self) -- 3027
	self.hpAtGate = self.hp -- 3028
	self.maxHpAtGate = self.maxHp -- 3029
end -- 3027
function Play.prototype.commitRoute(self) -- 3036
	if self.storySettled then -- 3037
		return -- 3038
	end -- 3038
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3040
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3041
	self.hpAtGate = hp -- 3042
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3043
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3044
	self.storySettled = true -- 3045
	self.sessionDirty = true -- 3046
	self:emit("storyRouteLocked", { -- 3047
		route = self.storyRoute, -- 3048
		hp = self.hp, -- 3048
		maxHp = self.maxHp, -- 3048
		hpAtGate = self.hpAtGate, -- 3049
		maxHpAtGate = self.maxHpAtGate -- 3049
	}) -- 3049
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3051
end -- 3036
function Play.prototype.syncStory(self) -- 3055
	local s = self.run.story -- 3056
	if s == nil then -- 3057
		return -- 3058
	end -- 3058
	s.hp = self.hp -- 3060
	s.maxHp = self.maxHp -- 3061
	s.route = self.storyRoute -- 3062
	s.settled = self.storySettled -- 3063
	s.hpAtGate = self.hpAtGate -- 3064
	s.maxHpAtGate = self.maxHpAtGate -- 3065
	s.handDone = self.handDone -- 3066
	s.lineSaid = self.lineSaid -- 3067
	s.tied = self.tied -- 3068
	s.carry = self.carryOn -- 3069
	s.museumReturn = self.museumReturn -- 3070
	s.escortDone = self.escortDone -- 3071
	s.craftedWeapon = self.run.story.craftedWeapon -- 3072
	s.equippedWeapon = self.equippedWeapon -- 3073
	s.ending = self.run.story.ending -- 3074
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3075
		s.phase = self.phase -- 3076
		s.phaseTick = self.phaseTick -- 3077
	end -- 3077
	if self.room.key == "gate" then -- 3079
		s.countTick = self.countTick -- 3080
		s.handTicks = self.handTicks -- 3081
	end -- 3081
	if self.room.key == "prologue" then -- 3083
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3085
			s.phase = self.phase -- 3086
			s.phaseTick = self.phaseTick -- 3087
		end -- 3087
	end -- 3087
	if self.room.key == "tower" then -- 3090
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3092
			s.phase = self.phase -- 3093
			s.phaseTick = self.phaseTick -- 3094
		end -- 3094
	end -- 3094
end -- 3055
function Play.prototype.stepGatePath(self) -- 3100
	local ____temp_103 -- 3101
	if self.room.story == nil then -- 3101
		____temp_103 = nil -- 3101
	else -- 3101
		____temp_103 = self.room.story.gatepath -- 3101
	end -- 3101
	local gp = ____temp_103 -- 3101
	if self.phase == "gatepath-start" then -- 3102
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3103
			self.carryOn = true -- 3104
			self.phase = "gatepath-carry" -- 3105
			self.phaseTick = 0 -- 3106
			self.pathDone = true -- 3107
			self.escortDone = false -- 3108
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3109
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3110
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3111
		end -- 3111
		return -- 3113
	end -- 3113
	if self.phase == "gatepath-carry" then -- 3115
		self.phaseTick = self.phaseTick + 1 -- 3116
		if self.phaseTick == 20 then -- 3117
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3118
		end -- 3118
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3120
			self:requestRoom(gp.next, "背负进首战") -- 3121
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3122
		end -- 3122
	end -- 3122
end -- 3100
function Play.prototype.carryPose(self) -- 3131
	local p = self.player -- 3132
	local a = self.partner -- 3133
	a.alive = true -- 3134
	a.x = p.x - p.facing * 12 -- 3135
	a.y = p.y + 26 -- 3136
	a.depth = p.depth -- 3137
	a.vx = p.vx -- 3138
	a.vy = 0 -- 3139
	a.onGround = true -- 3140
	a.crouch = false -- 3141
	a.h = CHILD_CROUCH_H -- 3142
	a.facing = p.facing -- 3143
end -- 3131
function Play.prototype.stepMuseum(self, dt, input) -- 3151
	self.partner.alive = false -- 3152
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3153
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3156
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3157
	local intentTarget = self.pendingMuseumIntentTarget -- 3158
	self.pendingMuseumIntentTarget = "" -- 3159
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3160
	if self.phase == "museum-cabinet" then -- 3161
		if atCase and interactHit or intentTarget == "cabinet" then -- 3162
			self.phase = "museum-hall" -- 3163
			self.phaseTick = 0 -- 3164
			if self:canPersistProgress() then -- 3165
				self.archive.museumPhase = "hall_walk" -- 3166
				self.archiveDirty = true -- 3167
			end -- 3167
			self:emit( -- 3169
				"museumStep", -- 3169
				{ -- 3169
					step = "cabinet", -- 3169
					x = self.ox + mu.cabinetX, -- 3169
					persisted = self:canPersistProgress() -- 3169
				} -- 3169
			) -- 3169
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3170
		end -- 3170
		return -- 3172
	end -- 3172
	if self.phase == "museum-hall" then -- 3174
		if intentTarget == "lamp_direct" and nearLamp then -- 3175
			self:emit( -- 3176
				"museumStep", -- 3176
				{ -- 3176
					step = "hall", -- 3176
					x = self.ox + mu.hallX, -- 3176
					persisted = self:canPersistProgress() -- 3176
				} -- 3176
			) -- 3176
			self.phase = "museum-return" -- 3177
			self.phaseTick = 0 -- 3178
			if self:canPersistProgress() then -- 3179
				self.archive.museumPhase = "return_cabinet" -- 3180
				self.archiveDirty = true -- 3181
			end -- 3181
			self:emit( -- 3183
				"museumStep", -- 3183
				{ -- 3183
					step = "lamp", -- 3183
					x = self.ox + mu.lampX, -- 3183
					persisted = self:canPersistProgress() -- 3183
				} -- 3183
			) -- 3183
			self:flashSet("灯 · 转向西窗", 1.8) -- 3184
			return -- 3185
		end -- 3185
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3187
			self.phase = "museum-lamp" -- 3188
			self.phaseTick = 0 -- 3189
			if self:canPersistProgress() then -- 3190
				self.archive.museumPhase = "lamp_turn" -- 3191
				self.archiveDirty = true -- 3192
			end -- 3192
			self:emit( -- 3194
				"museumStep", -- 3194
				{ -- 3194
					step = "hall", -- 3194
					x = self.ox + mu.hallX, -- 3194
					persisted = self:canPersistProgress() -- 3194
				} -- 3194
			) -- 3194
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3195
		end -- 3195
		return -- 3197
	end -- 3197
	if self.phase == "museum-lamp" then -- 3199
		if nearLamp and interactHit then -- 3200
			self.phase = "museum-return" -- 3201
			self.phaseTick = 0 -- 3202
			if self:canPersistProgress() then -- 3203
				self.archive.museumPhase = "return_cabinet" -- 3204
				self.archiveDirty = true -- 3205
			end -- 3205
			self:emit( -- 3207
				"museumStep", -- 3207
				{ -- 3207
					step = "lamp", -- 3207
					x = self.ox + mu.lampX, -- 3207
					persisted = self:canPersistProgress() -- 3207
				} -- 3207
			) -- 3207
			self:flashSet("灯 · 转向西窗", 1.8) -- 3208
		end -- 3208
		return -- 3210
	end -- 3210
	if self.phase == "museum-return" then -- 3212
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3213
			self.phase = "museum-knock" -- 3214
			self.phaseTick = 0 -- 3215
			self:emit( -- 3216
				"museumStep", -- 3216
				{ -- 3216
					step = "knock", -- 3216
					count = 1, -- 3216
					x = self.ox + mu.cabinetX, -- 3216
					persisted = self:canPersistProgress() -- 3216
				} -- 3216
			) -- 3216
			self:flashSet("回柜边 · 第一下", 0.8) -- 3217
		end -- 3217
		return -- 3219
	end -- 3219
	if self.phase == "museum-knock" then -- 3221
		self.phaseTick = self.phaseTick + 1 -- 3222
		if self.phaseTick == 8 then -- 3223
			self:emit( -- 3224
				"museumStep", -- 3224
				{ -- 3224
					step = "knock", -- 3224
					count = 2, -- 3224
					x = self.ox + mu.cabinetX, -- 3224
					persisted = self:canPersistProgress() -- 3224
				} -- 3224
			) -- 3224
			self:flashSet("回柜边 · 第二下", 0.8) -- 3225
		elseif self.phaseTick >= 36 then -- 3226
			self.phase = "museum-done" -- 3227
			self.phaseTick = 0 -- 3228
			if self:canPersistProgress() then -- 3229
				self.archive.museumSeen = true -- 3230
				self.archive.museumPhase = "done" -- 3231
				self.archiveDirty = true -- 3232
			end -- 3232
			self:emit( -- 3234
				"museumDone", -- 3234
				{ -- 3234
					steps = 4, -- 3234
					museumSeen = self.archive.museumSeen, -- 3234
					persisted = self:canPersistProgress() -- 3234
				} -- 3234
			) -- 3234
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3235
			self:log("博物馆 · 回柜边") -- 3236
		end -- 3236
		return -- 3238
	end -- 3238
	if interactHit then -- 3240
		self.museumReturn = true -- 3241
		self:requestRoom("prologue", "回柜边") -- 3242
	end -- 3242
end -- 3151
function Play.prototype.openTowerDoor(self) -- 3246
	self.towerDoorOpen = true -- 3247
	do -- 3247
		local i = 0 -- 3248
		while i < #self.boxes do -- 3248
			if self.boxes[i + 1].id == "tower_door" then -- 3249
				self.boxes[i + 1].hidden = true -- 3250
			end -- 3250
			i = i + 1 -- 3248
		end -- 3248
	end -- 3248
	self.run.story.segments.tower_door = true -- 3253
end -- 3246
function Play.prototype.writeTowerNames(self) -- 3256
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3257
end -- 3256
function Play.prototype.stepTower(self, dt, input) -- 3260
	local ____temp_104 -- 3261
	if self.room.story == nil then -- 3261
		____temp_104 = nil -- 3261
	else -- 3261
		____temp_104 = self.room.story.tower -- 3261
	end -- 3261
	local t = ____temp_104 -- 3261
	if t == nil then -- 3262
		return -- 3263
	end -- 3263
	if self.storyRoute == "soldier" and self.partner.alive then -- 3266
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3267
		local gap = targetX - self.partner.x -- 3268
		if math.abs(gap) > 2 then -- 3269
			local dir = gap > 0 and 1 or -1 -- 3270
			local stepDist = math.min( -- 3271
				math.abs(gap), -- 3271
				SOLDIER_SPEED * dt -- 3271
			) -- 3271
			self.partner.facing = dir -- 3272
			self.partner.vx = dir * SOLDIER_SPEED -- 3273
			local ____self_partner_105, ____x_106 = self.partner, "x" -- 3274
			____self_partner_105[____x_106] = ____self_partner_105[____x_106] + dir * stepDist -- 3274
		else -- 3274
			self.partner.vx = 0 -- 3276
			self.partner.facing = 1 -- 3277
		end -- 3277
	end -- 3277
	if self.phase == "tower-wait" then -- 3280
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3281
		if near and input.interact.pressed then -- 3282
			self.phase = "tower-knock" -- 3283
			self.phaseTick = 0 -- 3284
			self.knocks = 1 -- 3285
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3286
			self:flashSet("叩两下 · 第一声", 0.6) -- 3287
		end -- 3287
		return -- 3289
	end -- 3289
	if self.phase == "tower-knock" then -- 3291
		self.phaseTick = self.phaseTick + 1 -- 3292
		if self.phaseTick == TOWER_REPLY_TICK then -- 3293
			self.knocks = 2 -- 3294
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3295
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3296
		elseif self.phaseTick >= t.knockTicks then -- 3297
			self:openTowerDoor() -- 3298
			self.phase = "tower-enter" -- 3299
			self.phaseTick = 0 -- 3300
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3301
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3302
		end -- 3302
		return -- 3304
	end -- 3304
	if self.phase == "tower-enter" then -- 3306
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3307
			self.phase = "tower-desk" -- 3308
			self.phaseTick = 0 -- 3309
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3310
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3311
		end -- 3311
		return -- 3313
	end -- 3313
	if self.phase == "tower-desk" then -- 3315
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3316
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3317
		if not near or not input.interact.held then -- 3318
			self.deskHold = 0 -- 3319
			return -- 3320
		end -- 3320
		self.deskHold = self.deskHold + 1 -- 3322
		if self.deskHold == 12 then -- 3323
			self:flashSet("针套 · 放在桌上", 1) -- 3324
		elseif self.deskHold == 24 then -- 3325
			self:flashSet("指南针 · 压住纸条", 1) -- 3326
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3327
			self.towerHanded = true -- 3328
			self.deskHold = 0 -- 3329
			self.run.story.segments.tower_handover = true -- 3330
			self.phase = "tower-given" -- 3331
			self.phaseTick = 0 -- 3332
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3333
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3338
		end -- 3338
		return -- 3340
	end -- 3340
	if self.phase == "tower-given" then -- 3342
		local soldier = self.storyRoute == "soldier" -- 3345
		self.phaseTick = self.phaseTick + 1 -- 3346
		if self.phaseTick == TOWER_NAME_TICK then -- 3347
			self:writeTowerNames() -- 3348
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3349
		elseif self.phaseTick == 120 then -- 3350
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3351
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3352
			self.phase = "tower-end" -- 3353
			self.phaseTick = 0 -- 3354
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3355
			if not self.run.finished then -- 3356
				self.run.finished = true -- 3357
				local ending = soldier and "reunion" or "lamp" -- 3358
				self.run.story.ending = ending -- 3359
				local ____soldier_107 -- 3362
				if soldier then -- 3362
					____soldier_107 = self.run.story.segments.escort5 == true -- 3363
				else -- 3363
					____soldier_107 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3364
				end -- 3364
				local played = ____soldier_107 -- 3362
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3365
				if official then -- 3367
					if soldier then -- 3368
						self.run.archive.soldierCleared = true -- 3369
					else -- 3369
						self.run.archive.childCleared = true -- 3371
					end -- 3371
					self.archiveDirty = true -- 3373
				end -- 3373
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3375
				self:emit("endingReached", { -- 3376
					route = soldier and "soldier" or "child", -- 3377
					ending = ending, -- 3378
					official = official, -- 3379
					source = self.run.source, -- 3380
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3381
					childCleared = self.run.archive.childCleared, -- 3382
					soldierCleared = self.run.archive.soldierCleared, -- 3383
					artifactOwned = self.run.archive.artifactOwned, -- 3384
					equipped = self.equippedWeapon -- 3385
				}) -- 3385
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3387
			end -- 3387
		end -- 3387
		return -- 3390
	end -- 3390
	self.phaseTick = self.phaseTick + 1 -- 3392
	local held = input.interact.held or input.retry.held -- 3393
	if self.towerEndMustRelease then -- 3394
		if not held then -- 3395
			self.towerEndMustRelease = false -- 3396
		end -- 3396
		return -- 3398
	end -- 3398
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3400
	if self.phaseTick < waitTicks then -- 3401
		if input.interact.pressed or input.retry.pressed then -- 3402
			self.towerEndMustRelease = held -- 3403
		end -- 3403
		return -- 3405
	end -- 3405
	if input.interact.pressed or input.retry.pressed then -- 3407
		self.restartStory = true -- 3409
		self:requestRoom("prologue", "片尾再玩") -- 3410
		self:flashSet("回到序章", 1.4) -- 3411
	end -- 3411
end -- 3260
function Play.prototype.stepChase(self, dt, input) -- 3416
	if self.caughtT > 0 then -- 3417
		self.caughtT = self.caughtT - dt -- 3418
		if self.caughtT <= 0 then -- 3419
			self:recoverFromCaught() -- 3420
		end -- 3420
		return -- 3422
	end -- 3422
	if self.room.key == "village" then -- 3424
		self:stepScavChase() -- 3425
	elseif self.room.key == "forest" then -- 3426
		self:stepForestRoute() -- 3427
		self:stepDog(dt) -- 3428
		if self.player.x >= self.ox + 1450 then -- 3430
			self:requestRoom("tower", "到林缘北塔") -- 3431
			self:flashSet("林缘 · 北塔", 1.4) -- 3432
		end -- 3432
	end -- 3432
end -- 3416
function Play.prototype.stepScavChase(self) -- 3438
	local s = self.room.scavenger -- 3439
	if s == nil then -- 3440
		return -- 3441
	end -- 3441
	local p = self.player -- 3443
	if self.passed and p.x > self.ox + 440 then -- 3445
		if self.scavChase then -- 3446
			self.scavChase = false -- 3447
			self.scavState = "back" -- 3448
			self.scavT = 0 -- 3449
		end -- 3449
		return -- 3451
	end -- 3451
	local dx = p.x - self.scavX -- 3453
	local dist = math.abs(dx) -- 3454
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3455
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3456
	if not self.scavChase then -- 3457
		if visible then -- 3458
			self.scavSee = self.scavSee + 1 -- 3459
			if self.scavSee >= 24 then -- 3460
				self.scavChase = true -- 3461
				self.scavState = "chase" -- 3462
				self.scavTargetX = p.x -- 3463
				self:flashSet("他看见你了", 1.2) -- 3464
			end -- 3464
		else -- 3464
			self.scavSee = 0 -- 3467
		end -- 3467
		return -- 3469
	end -- 3469
	if hidden then -- 3472
		self.scavSee = 0 -- 3473
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3474
		self.scavT = self.scavT - 1 -- 3475
		if self.scavT <= 0 then -- 3476
			self.scavChase = false -- 3477
			self.scavState = "patrol" -- 3478
			self:flashSet("他失去了目标", 1) -- 3479
		end -- 3479
		return -- 3481
	end -- 3481
	local dir = p.x > self.scavX and 1 or -1 -- 3484
	self.scavX = self.scavX + dir * 96 / 60 -- 3485
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3486
		self:caught() -- 3487
		return -- 3488
	end -- 3488
end -- 3438
function Play.prototype.insideBurrow(self) -- 3492
	local p = self.player -- 3493
	local roof = FOREST_BURROW -- 3494
	local x = p.x - self.ox -- 3495
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3496
end -- 3492
function Play.prototype.stepDog(self, dt) -- 3502
	local ____temp_108 -- 3503
	if self.room.story == nil then -- 3503
		____temp_108 = nil -- 3503
	else -- 3503
		____temp_108 = self.room.story.dog -- 3503
	end -- 3503
	local dog = ____temp_108 -- 3503
	if dog == nil then -- 3504
		return -- 3505
	end -- 3505
	local p = self.player -- 3507
	local ox = self.ox -- 3508
	local dist = math.abs(p.x - self.dogX) -- 3509
	local inBurrowCover = self:insideBurrow() -- 3510
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3511
	local sheltered = inBurrowCover or inBrushCover -- 3515
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3516
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3517
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3518
	if self.dogState == "patrol" then -- 3519
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3520
		if self.dogX < dog.x0 then -- 3521
			self.dogX = dog.x0 -- 3522
			self.dogDir = 1 -- 3523
		elseif self.dogX > dog.x1 then -- 3524
			self.dogX = dog.x1 -- 3525
			self.dogDir = -1 -- 3526
		end -- 3526
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3528
		local twigOffsets = {235, 455, 865, 1115} -- 3529
		local nearTwig = false -- 3530
		local ti = 0 -- 3531
		do -- 3531
			ti = 0 -- 3532
			while ti < #twigOffsets do -- 3532
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3533
					nearTwig = true -- 3534
					break -- 3535
				end -- 3535
				ti = ti + 1 -- 3532
			end -- 3532
		end -- 3532
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3538
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3539
			self.dogState = "ear" -- 3540
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3541
			self.dogTargetX = p.x -- 3542
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3543
		end -- 3543
		return -- 3545
	end -- 3545
	if self.dogState == "ear" then -- 3547
		if sheltered then -- 3548
			self.dogState = "sniff" -- 3549
			self.dogT = 45 -- 3550
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3551
			return -- 3552
		end -- 3552
		self.dogT = self.dogT - 1 -- 3554
		if self.dogT <= 0 then -- 3555
			self.dogState = "chase" -- 3556
			self.dogTargetX = p.x -- 3557
			self:flashSet("狗追来了", 1.4) -- 3558
		end -- 3558
		return -- 3560
	end -- 3560
	if self.dogState == "chase" then -- 3562
		local dir = p.x > self.dogX and 1 or -1 -- 3563
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3564
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3565
			self:caught() -- 3566
			self.dogState = "sniff" -- 3567
			self.dogT = 60 -- 3568
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3569
			self.dogState = "sniff" -- 3570
			self.dogT = 60 -- 3571
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3572
		end -- 3572
		return -- 3574
	end -- 3574
	if self.dogState == "sniff" then -- 3576
		self.dogT = self.dogT - 1 -- 3577
		if self.dogT <= 0 then -- 3578
			self.dogState = "back" -- 3579
		end -- 3579
		return -- 3581
	end -- 3581
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3584
	self.dogX = self.dogX + dir * dog.speed * dt -- 3585
	if math.abs(self.dogX - dog.x0) < 2 then -- 3586
		self.dogX = dog.x0 -- 3587
		self.dogState = "patrol" -- 3588
	end -- 3588
end -- 3502
function Play.prototype.stepForestRoute(self) -- 3593
	local p = self.player -- 3594
	local ox = self.ox -- 3595
	if self.forestPath == "" then -- 3596
		if self:insideBurrow() then -- 3597
			self.forestPath = "burrow" -- 3598
			self.run.story.segments.forest_burrow = true -- 3599
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3600
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3601
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3602
			self.forestPath = "ditch" -- 3603
			self.run.story.segments.forest_ditch = true -- 3604
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3605
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3606
		end -- 3606
	end -- 3606
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3609
		self.waterSeen = true -- 3610
		self.run.story.segments.water_lantern = true -- 3611
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3612
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3613
	end -- 3613
end -- 3593
function Play.prototype.caught(self) -- 3617
	self.caughtT = 1 -- 3618
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3619
end -- 3617
function Play.prototype.recoverFromCaught(self) -- 3623
	local p = self.player -- 3624
	p.x = self.ox + 140 -- 3625
	p.y = 0 -- 3626
	p.vy = 0 -- 3627
	p.vx = 0 -- 3628
	p.onGround = true -- 3629
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3630
		self.scavX = self.room.scavenger.x0 -- 3631
		self.scavState = "patrol" -- 3632
		self.scavSee = 0 -- 3633
		self.scavChase = false -- 3634
		self.scavT = 0 -- 3635
	end -- 3635
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3637
		self.dogX = self.room.story.dog.x0 -- 3638
		self.dogState = "patrol" -- 3639
		self.dogT = 0 -- 3640
	end -- 3640
	self.cam.x = p.x -- 3642
	self.cam.y = p.y + CAM_LOOK_UP -- 3643
	self:flashSet("回到安全点", 1.2) -- 3644
end -- 3623
function Play.prototype.updateGate(self) -- 3648
	if self.room.key ~= "checkpoint" then -- 3649
		self.gateOpen = false -- 3650
		return -- 3651
	end -- 3651
	local function inZone(x) -- 3653
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3653
	end -- 3653
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3654
end -- 3648
function Play.prototype.addItem(self, kind) -- 3660
	local inv = self.run.inventory -- 3661
	if kind == "shield" then -- 3662
		if inv.shield >= TOOL_CAP then -- 3663
			return false -- 3664
		end -- 3664
		inv.shield = inv.shield + 1 -- 3666
		return true -- 3667
	end -- 3667
	if kind == "wedge" then -- 3669
		if inv.wedge >= CONSUMABLE_CAP then -- 3670
			return false -- 3671
		end -- 3671
		inv.wedge = inv.wedge + 1 -- 3673
		return true -- 3674
	end -- 3674
	if kind == "ammo" then -- 3676
		if inv.ammo >= CONSUMABLE_CAP then -- 3677
			return false -- 3678
		end -- 3678
		inv.ammo = inv.ammo + 1 -- 3680
		return true -- 3681
	end -- 3681
	if kind == "scrap" then -- 3683
		inv.scrap = inv.scrap + 1 -- 3685
		return true -- 3686
	end -- 3686
	if kind == "wood" then -- 3688
		inv.wood = inv.wood + 1 -- 3689
		return true -- 3690
	end -- 3690
	if kind == "bell" then -- 3692
		inv.bell = inv.bell + 1 -- 3693
		return true -- 3694
	end -- 3694
	if kind == "pass" then -- 3696
		inv.pass = inv.pass + 1 -- 3697
		return true -- 3698
	end -- 3698
	if kind == "quickbelt" then -- 3700
		inv.quickbelt = inv.quickbelt + 1 -- 3701
		return true -- 3702
	end -- 3702
	return false -- 3704
end -- 3660
function Play.prototype.findBox(self, id) -- 3707
	local i = 0 -- 3708
	do -- 3708
		i = 0 -- 3709
		while i < #self.boxes do -- 3709
			if self.boxes[i + 1].id == id then -- 3710
				return self.boxes[i + 1] -- 3711
			end -- 3711
			i = i + 1 -- 3709
		end -- 3709
	end -- 3709
	return nil -- 3714
end -- 3707
function Play.prototype.getScrapCraftRequiredTicks(self) -- 3718
	return math.max( -- 3719
		6, -- 3719
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3719
	) -- 3719
end -- 3718
function Play.prototype.canCraftWedgeFromScrap(self) -- 3723
	local inv = self.run.inventory -- 3724
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 3725
end -- 3723
function Play.prototype.getTacticalItemAction(self) -- 3731
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 3736
		return nil -- 3737
	end -- 3737
	local inv = self.run.inventory -- 3739
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 3740
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 3741
	end -- 3741
	if self.reloadOpen then -- 3743
		return nil -- 3744
	end -- 3744
	if inv.wedge > 0 then -- 3746
		if self:findWedgeTarget() ~= nil then -- 3747
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 3748
		end -- 3748
		if self:isEscortRoom() then -- 3750
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 3751
		end -- 3751
	end -- 3751
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3754
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3757
		return {kind = "shield", label = "架盾", count = inv.shield} -- 3758
	end -- 3758
	if inv.pass > 0 and self.run.joined == false then -- 3760
		return {kind = "pass", label = "号牌", count = inv.pass} -- 3761
	end -- 3761
	return nil -- 3763
end -- 3731
function Play.prototype.useTacticalItem(self) -- 3767
	local action = self:getTacticalItemAction() -- 3768
	if action == nil then -- 3769
		return false -- 3770
	end -- 3770
	local inv = self.run.inventory -- 3772
	if action.kind == "ammo" then -- 3773
		return self:useAmmoPack() -- 3774
	end -- 3774
	if action.kind == "wedge_reinforce" then -- 3776
		local w = self:findWedgeTarget() -- 3777
		if w == nil then -- 3778
			return false -- 3778
		end -- 3778
		local ____opt_109 = w.breakable -- 3779
		local extraHp = (____opt_109 and ____opt_109.wedgeHp or 1) + self:talentRank("salvage") -- 3779
		if w.breakable ~= nil then -- 3780
			local ____w_breakable_111, ____hp_112 = w.breakable, "hp" -- 3781
			____w_breakable_111[____hp_112] = ____w_breakable_111[____hp_112] + extraHp -- 3781
		end -- 3781
		inv.wedge = inv.wedge - 1 -- 3783
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3784
		self:flashSet( -- 3786
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3786
			1.2 -- 3786
		) -- 3786
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3787
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3788
		return true -- 3789
	end -- 3789
	if action.kind == "wedge_place" then -- 3791
		local p = self.player -- 3792
		local wx = math.max( -- 3793
			self.room.minX + 64, -- 3793
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3793
		) -- 3793
		local hp = 1 + self:talentRank("salvage") -- 3794
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3795
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3796
		local ____self_boxes_113 = self.boxes -- 3797
		____self_boxes_113[#____self_boxes_113 + 1] = { -- 3797
			x0 = wx - 12, -- 3798
			x1 = wx + 12, -- 3799
			y0 = p.y, -- 3800
			y1 = p.y + 48, -- 3801
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 3802
			label = "立起的木楔掩体", -- 3803
			id = wid, -- 3804
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3805
		} -- 3805
		inv.wedge = inv.wedge - 1 -- 3807
		self:flashSet( -- 3808
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3808
			1.2 -- 3808
		) -- 3808
		self:log("立木楔掩体") -- 3809
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3810
		return true -- 3811
	end -- 3811
	if action.kind == "shield" then -- 3813
		local p = self.player -- 3814
		local shHp = 1 + self:talentRank("salvage") -- 3815
		self.bracedShield = { -- 3816
			x = p.x + p.facing * 26, -- 3816
			y = p.y, -- 3816
			w = 30, -- 3816
			h = 64, -- 3816
			hp = shHp -- 3816
		} -- 3816
		local ____self_boxes_114 = self.boxes -- 3817
		____self_boxes_114[#____self_boxes_114 + 1] = { -- 3817
			x0 = self.bracedShield.x - 15, -- 3818
			x1 = self.bracedShield.x + 15, -- 3818
			y0 = p.y, -- 3819
			y1 = p.y + 64, -- 3819
			depth = {min = -46, max = 46}, -- 3819
			label = "架起的残盾", -- 3819
			id = "braced_shield", -- 3819
			soft = true -- 3820
		} -- 3820
		inv.shield = inv.shield - 1 -- 3822
		self:flashSet( -- 3823
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3823
			1.2 -- 3823
		) -- 3823
		self:log("架残盾") -- 3824
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3825
		return true -- 3826
	end -- 3826
	if action.kind == "pass" then -- 3828
		inv.pass = inv.pass - 1 -- 3829
		self.run.joined = true -- 3830
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3831
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3832
		return true -- 3833
	end -- 3833
	return false -- 3835
end -- 3767
function Play.prototype.findWedgeTarget(self) -- 3839
	local best = nil -- 3840
	local bestD = 0 -- 3841
	local i = 0 -- 3842
	do -- 3842
		i = 0 -- 3843
		while i < #self.boxes do -- 3843
			do -- 3843
				local b = self.boxes[i + 1] -- 3844
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3845
					goto __continue592 -- 3846
				end -- 3846
				if not self:nearBox(b, 26) then -- 3848
					goto __continue592 -- 3849
				end -- 3849
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3851
				if best == nil or d < bestD then -- 3852
					best = b -- 3853
					bestD = d -- 3854
				end -- 3854
			end -- 3854
			::__continue592:: -- 3854
			i = i + 1 -- 3843
		end -- 3843
	end -- 3843
	return best -- 3857
end -- 3839
function Play.prototype.stepCraft(self, input) -- 3865
	local inv = self.run.inventory -- 3866
	local required = math.max( -- 3867
		6, -- 3867
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3867
	) -- 3867
	if self.craftT > 0 then -- 3868
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3869
			self.craftT = 0 -- 3871
			self:flashSet("制作中断", 0.8) -- 3872
			return true -- 3873
		end -- 3873
		self.craftT = self.craftT + 1 -- 3875
		if self.craftT >= required then -- 3876
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3877
				inv.scrap = inv.scrap - 1 -- 3878
				inv.wedge = inv.wedge + 1 -- 3879
				self:flashSet("制得木楔", 1.2) -- 3880
				self:log("制木楔") -- 3881
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3882
			end -- 3882
			self.craftT = 0 -- 3884
		end -- 3884
		return true -- 3886
	end -- 3886
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3888
		self.craftT = 1 -- 3889
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3890
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3891
		return true -- 3892
	end -- 3892
	return false -- 3894
end -- 3865
function Play.prototype.nearBox(self, b, reach) -- 3897
	local p = self.player -- 3898
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3899
end -- 3897
function Play.prototype.nearbyCampaignMechanism(self) -- 3905
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3906
		return nil -- 3906
	end -- 3906
	local p = self.player -- 3907
	local best = nil -- 3908
	local bestD = 1000000000 -- 3909
	local i = 0 -- 3910
	do -- 3910
		i = 0 -- 3911
		while i < #self.boxes do -- 3911
			do -- 3911
				local b = self.boxes[i + 1] -- 3912
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3913
					goto __continue606 -- 3914
				end -- 3914
				if not self:nearBox(b, b.interact.reach or 27) then -- 3916
					goto __continue606 -- 3917
				end -- 3917
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3919
				if d < bestD then -- 3920
					bestD = d -- 3921
					best = b -- 3922
				end -- 3922
			end -- 3922
			::__continue606:: -- 3922
			i = i + 1 -- 3911
		end -- 3911
	end -- 3911
	return best -- 3925
end -- 3905
function Play.prototype.stepCampaign(self, dt, input) -- 3929
	local wr = self.room -- 3930
	local p = self.player -- 3931
	if self.reloadT > 0 then -- 3932
		self.reloadT = self.reloadT - 1 -- 3933
	end -- 3933
	if self.bracedShield ~= nil then -- 3936
		self.bracedShield.x = p.x + p.facing * 26 -- 3937
		self.bracedShield.y = p.y -- 3938
		local shBox = __TS__ArrayFind( -- 3939
			self.boxes, -- 3939
			function(____, b) return b.id == "braced_shield" end -- 3939
		) -- 3939
		if shBox ~= nil then -- 3940
			shBox.x0 = self.bracedShield.x - 15 -- 3941
			shBox.x1 = self.bracedShield.x + 15 -- 3942
			shBox.y0 = self.bracedShield.y -- 3943
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3944
		end -- 3944
	end -- 3944
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3948
		self.run.route = "drygoods" -- 3950
		local ____self_run_117 = self.run -- 3951
		local ____opt_115 = self.run.props.s2_board -- 3951
		____self_run_117.joined = (____opt_115 and ____opt_115.broken) == true -- 3951
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3952
		self:log("转布行线") -- 3953
	end -- 3953
	if wr.key == "escort3" then -- 3957
		if input.interact.pressed and self:inCraftBenchReach() then -- 3958
			self:openCraftBench() -- 3959
			return -- 3960
		end -- 3960
		local ____temp_120 = self.storyRoute == "soldier" -- 3962
		if ____temp_120 then -- 3962
			local ____opt_118 = self.run.story.talents -- 3962
			____temp_120 = (____opt_118 and ____opt_118.deferred) == true -- 3962
		end -- 3962
		if ____temp_120 and p.x >= wr.minX + 940 then -- 3962
			self:triggerDeferredEscort3Draft() -- 3963
		end -- 3963
	end -- 3963
	local i = 0 -- 3967
	do -- 3967
		i = 0 -- 3968
		while i < #self.pickups do -- 3968
			do -- 3968
				local pk = self.pickups[i + 1] -- 3969
				if self.run.taken[pk.id] == true then -- 3970
					goto __continue620 -- 3971
				end -- 3971
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3973
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3974
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3975
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3976
					goto __continue620 -- 3977
				end -- 3977
				if not self:addItem(pk.kind) then -- 3979
					if not self.rejectedPickupsInReach[pk.id] then -- 3981
						self.rejectedPickupsInReach[pk.id] = true -- 3982
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3983
						self:log("满包拒绝 " .. pk.kind) -- 3984
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3985
					end -- 3985
					goto __continue620 -- 3987
				end -- 3987
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3989
				self.run.taken[pk.id] = true -- 3990
				self:flashSet("拾取 " .. pk.label, 1) -- 3991
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3992
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3993
			end -- 3993
			::__continue620:: -- 3993
			i = i + 1 -- 3968
		end -- 3968
	end -- 3968
	self.calmConsumed = false -- 3996
	local ____temp_126 = self.partner.alive and self.run.joined -- 3997
	if ____temp_126 then -- 3997
		local ____opt_121 = self.room.campaign -- 3998
		local ____temp_125 = (____opt_121 and ____opt_121.chapter) == "S" -- 3998
		if not ____temp_125 then -- 3998
			local ____opt_123 = self.room.campaign -- 3998
			____temp_125 = (____opt_123 and ____opt_123.chapter) == "C" -- 3998
		end -- 3998
		____temp_126 = ____temp_125 -- 3997
	end -- 3997
	if ____temp_126 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3997
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 4000
		local hadK1 = self.escort.knock1 -- 4001
		local hadK2 = self.escort.knock2 -- 4002
		self.calmConsumed = self.escort:update( -- 4003
			input, -- 4003
			p.x, -- 4003
			p.facing, -- 4003
			self.partner.x, -- 4003
			dist -- 4003
		) -- 4003
		if not hadK1 and self.escort.knock1 then -- 4004
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 4005
		end -- 4005
		if not hadK2 and self.escort.knock2 then -- 4007
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 4008
		end -- 4008
		self.partner.crouch = self.escort.crouchPose -- 4010
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4011
	end -- 4011
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4013
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4014
		self:campaignInteract() -- 4015
	end -- 4015
	self:stepCampaignCart(dt, input) -- 4017
	self:stepCampaignGoal() -- 4018
	self:campaignCheckpoint() -- 4019
end -- 3929
function Play.prototype.campaignCheckpoint(self) -- 4023
	local i = 0 -- 4024
	do -- 4024
		i = 0 -- 4025
		while i < #self.room.marks do -- 4025
			do -- 4025
				local m = self.room.marks[i + 1] -- 4026
				if m.kind ~= 0 then -- 4027
					goto __continue631 -- 4028
				end -- 4028
				local dx = self.player.x - m.x -- 4030
				local dy = self.player.y - m.y -- 4031
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4032
					self.checkpoint = m.x -- 4033
					self:captureCheckpoint(m.x) -- 4034
					self:flashSet("检查点", 1) -- 4035
				end -- 4035
			end -- 4035
			::__continue631:: -- 4035
			i = i + 1 -- 4025
		end -- 4025
	end -- 4025
end -- 4023
function Play.prototype.campaignInteract(self) -- 4041
	local b = self:nearbyCampaignMechanism() -- 4042
	if b ~= nil then -- 4043
		self:useInteract(b) -- 4044
		return -- 4045
	end -- 4045
	if self:useTacticalItem() then -- 4047
		return -- 4048
	end -- 4048
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4050
end -- 4041
function Play.prototype.useInteract(self, b) -- 4053
	local kind = b.interact == nil and "" or b.interact.kind -- 4054
	local wr = self.room -- 4055
	if kind == "open_board" then -- 4056
		b.broken = true -- 4057
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4058
		for ____, cover in ipairs(self.boxes) do -- 4059
			if cover.id == "s2_board_cover" then -- 4060
				cover.broken = false -- 4061
				cover.hidden = false -- 4062
			end -- 4062
		end -- 4062
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4065
		self.run.joined = true -- 4066
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4067
		self:log("放下窗板") -- 4068
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4069
		return -- 4070
	end -- 4070
	if kind == "lower_curtain" then -- 4072
		for ____, curtain in ipairs(self.boxes) do -- 4073
			if curtain.id == "c2_curtain" then -- 4074
				curtain.broken = false -- 4075
				curtain.hidden = false -- 4076
			end -- 4076
		end -- 4076
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4079
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4080
		self:log("放下木帘") -- 4081
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4082
		return -- 4083
	end -- 4083
	if kind == "raise_latch" then -- 4085
		if wr.key == "c2-granary" and not self.cartDocked then -- 4086
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4087
			return -- 4088
		end -- 4088
		b.broken = true -- 4090
		self.objectiveDone = true -- 4091
		if wr.key == "c1-yard" then -- 4093
			self.run.c1Latch = true -- 4094
			self.run.joined = true -- 4095
			for ____, door in ipairs(self.boxes) do -- 4096
				if door.id == "c1_door" then -- 4097
					door.broken = true -- 4098
				end -- 4098
			end -- 4098
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4101
		else -- 4101
			self.run.c2Latch = true -- 4103
			self.run.joined = true -- 4104
		end -- 4104
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4106
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4107
		self:log("抬闩") -- 4108
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4109
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4110
	end -- 4110
end -- 4053
function Play.prototype.stepCampaignCart(self, dt, input) -- 4115
	local wr = self.room -- 4116
	local c = wr.cart -- 4117
	if c.bodyW <= 0 then -- 4118
		return -- 4119
	end -- 4119
	local p = self.player -- 4121
	local handleX = self.cartAxle + c.handleOffset -- 4122
	if not self.gripping then -- 4123
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4124
			self.gripping = true -- 4126
			self:flashSet("握住车柄 · 往右推车", 1) -- 4127
		end -- 4127
		return -- 4129
	end -- 4129
	if input.interact.pressed then -- 4131
		self.gripping = false -- 4132
		self:flashSet("松手", 0.5) -- 4133
		return -- 4134
	end -- 4134
	if not self.cartDocked then -- 4136
		if input.moveX ~= 0 and not self:stuckCart() then -- 4137
			self.cartAxle = math.max( -- 4138
				c.startX, -- 4138
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4138
			) -- 4138
		end -- 4138
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4142
			self.cartExposed = true -- 4143
			local gun = nil -- 4144
			local gi = 0 -- 4145
			do -- 4145
				gi = 0 -- 4146
				while gi < #self.enemies do -- 4146
					local e = self.enemies[gi + 1] -- 4147
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4148
						gun = e -- 4149
						break -- 4150
					end -- 4150
					gi = gi + 1 -- 4146
				end -- 4146
			end -- 4146
			if gun ~= nil then -- 4153
				self:campaignEnemyFire(gun) -- 4154
			end -- 4154
		end -- 4154
		p.x = self.cartAxle + c.handleOffset -- 4157
		p.y = c.baseY -- 4158
		p.depth = c.depth or 0 -- 4159
		p.vx = 0 -- 4160
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4161
			self.cartAxle = c.endX -- 4162
			self.cartDocked = true -- 4163
			self.gripping = false -- 4164
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4165
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4166
			self:flashSet("车轮入窝", 1.2) -- 4167
			self:log("车轮入窝") -- 4168
		end -- 4168
	end -- 4168
end -- 4115
function Play.prototype.stuckCart(self) -- 4174
	local i = 0 -- 4175
	do -- 4175
		i = 0 -- 4176
		while i < #self.boxes do -- 4176
			do -- 4176
				local b = self.boxes[i + 1] -- 4177
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4178
					goto __continue668 -- 4179
				end -- 4179
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4181
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4182
					return true -- 4183
				end -- 4183
			end -- 4183
			::__continue668:: -- 4183
			i = i + 1 -- 4176
		end -- 4176
	end -- 4176
	return false -- 4186
end -- 4174
function Play.prototype.stepCampaignGoal(self) -- 4190
	local wr = self.room -- 4191
	local c = wr.campaign -- 4192
	if c == nil then -- 4193
		return -- 4194
	end -- 4194
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4196
		self.objectiveDone = true -- 4197
	end -- 4197
	if c.goal == "reach_exit" then -- 4199
		self.objectiveDone = true -- 4200
	end -- 4200
	if not self.objectiveDone then -- 4202
		return -- 4203
	end -- 4203
	local p = self.player -- 4205
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4206
	if p.x < c.exitX or not partnerOk then -- 4207
		return -- 4208
	end -- 4208
	if self.run.story.segments[wr.key] ~= true then -- 4211
		self.run.story.segments[wr.key] = true -- 4212
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4213
	end -- 4213
	if wr.key == "escort5" then -- 4216
		self.escortDone = true -- 4217
		self.run.story.escortDone = true -- 4218
	end -- 4218
	if c.next ~= nil and c.next ~= "" then -- 4220
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4221
		self:flashSet("过关 · " .. c.next, 1.2) -- 4222
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4223
		self:requestRoom("gate", "军粮棚出口") -- 4225
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4226
	elseif not self.run.finished then -- 4227
		self.run.finished = true -- 4228
		self:flashSet( -- 4229
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4229
			2 -- 4229
		) -- 4229
		self:log("军粮棚清完 · 回城门") -- 4230
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4231
	end -- 4231
end -- 4190
function Play.prototype.stepCampaignPartner(self, dt) -- 4236
	local a = self.partner -- 4237
	local wr = self.room -- 4238
	local cp = wr.companion -- 4239
	if not a.alive then -- 4240
		return -- 4241
	end -- 4241
	local p = self.player -- 4243
	if self.craftBench.active then -- 4245
		a.vx = 0 -- 4246
		return -- 4247
	end -- 4247
	local wait = false -- 4249
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4250
	local targetDepth = p.depth -- 4251
	if self.run.joined == false then -- 4252
		wait = true -- 4253
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4254
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4255
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4256
		wait = true -- 4257
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4258
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4259
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4260
		wait = true -- 4261
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4262
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4263
	end -- 4263
	local bypass = cp and cp.groundBypass -- 4265
	if bypass ~= nil then -- 4266
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4268
			targetX = math.min( -- 4269
				targetX, -- 4269
				math.max(a.x, p.x - 52) -- 4269
			) -- 4269
		end -- 4269
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4271
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4274
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4275
		local lastDepth = a.depth -- 4276
		local lastX = a.x -- 4277
		a.h = CHILD_H -- 4278
		a.crouch = false -- 4279
		self:slideDepth( -- 4280
			a, -- 4280
			math.max( -- 4280
				-depthStep, -- 4280
				math.min(depthStep, walkDepth - lastDepth) -- 4280
			) -- 4280
		) -- 4280
		local dx = targetX - a.x -- 4281
		if math.abs(dx) > (wait and 18 or 74) then -- 4282
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4283
			a.facing = dx > 0 and 1 or -1 -- 4284
			self:slideX( -- 4285
				a, -- 4285
				a.facing * math.min( -- 4285
					math.abs(dx), -- 4285
					speed * dt -- 4285
				) -- 4285
			) -- 4285
		end -- 4285
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4287
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4288
		self:fallY(a, dt) -- 4289
		return -- 4290
	end -- 4290
	if self.partnerStuck > 0.3 then -- 4292
		a.x = a.x + a.facing * 44 -- 4294
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4295
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4296
		self.partnerLaneHold = 1.1 -- 4297
		self.partnerStuck = 0 -- 4298
	end -- 4298
	if self.partnerLaneHold > 0 then -- 4300
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4301
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4302
	end -- 4302
	local dx = targetX - a.x -- 4304
	local stopTol = wait and 18 or 74 -- 4305
	if math.abs(dx) > stopTol then -- 4306
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4307
		local before = a.x -- 4308
		a.vx = dx > 0 and speed or -speed -- 4309
		a.facing = dx > 0 and 1 or -1 -- 4310
		self:slideX(a, a.vx * dt) -- 4311
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4313
			a.vy = CHILD_JUMP -- 4314
			a.onGround = false -- 4315
		end -- 4315
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4317
	else -- 4317
		a.vx = 0 -- 4319
		self.partnerStuck = 0 -- 4320
	end -- 4320
	local dz = targetDepth - a.depth -- 4322
	if math.abs(dz) > 6 then -- 4323
		local step = math.max( -- 4324
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4324
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4324
		) -- 4324
		a.depth = a.depth + step -- 4325
	end -- 4325
	a.depthSpeed = 0 -- 4327
	a.h = CHILD_H -- 4328
	a.crouch = false -- 4329
	self:fallY(a, dt) -- 4330
end -- 4236
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4334
	local p = self.player -- 4335
	local i = 0 -- 4336
	do -- 4336
		i = 0 -- 4337
		while i < #self.enemies and not self.escortFailed do -- 4337
			do -- 4337
				local e = self.enemies[i + 1] -- 4338
				if e.kind == "target" then -- 4339
					if not e.alive then -- 4341
						if e.hitT > 0 then -- 4342
							e.hitT = e.hitT - dt -- 4343
						end -- 4343
						if e.hitT <= 0 then -- 4345
							e.alive = true -- 4346
							e.hitT = 0 -- 4347
						end -- 4347
					end -- 4347
					goto __continue699 -- 4350
				end -- 4350
				if not e.alive then -- 4352
					goto __continue699 -- 4353
				end -- 4353
				if e.kind == "breaker" then -- 4355
					self:stepBreaker(e, dt) -- 4356
					goto __continue699 -- 4357
				end -- 4357
				if e.kind == "shield" then -- 4359
					self:stepShield(e, dt, input) -- 4360
					goto __continue699 -- 4361
				end -- 4361
				local dx = e.x - p.x -- 4364
				if not e.awake then -- 4365
					if math.abs(dx) > 520 then -- 4366
						goto __continue699 -- 4367
					end -- 4367
					e.awake = true -- 4369
					e.fireCd = 48 -- 4370
					goto __continue699 -- 4371
				end -- 4371
				if math.abs(dx) > ENEMY_RANGE then -- 4373
					goto __continue699 -- 4374
				end -- 4374
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4378
					goto __continue699 -- 4379
				end -- 4379
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4381
					goto __continue699 -- 4382
				end -- 4382
				if self:blockedShot(e, p) then -- 4384
					if e.warnT > 0 then -- 4387
						e.warnT = 0 -- 4388
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4389
					end -- 4389
					goto __continue699 -- 4391
				end -- 4391
				if e.warnT > 0 then -- 4393
					e.warnT = e.warnT - 1 -- 4394
					if e.warnT <= 0 then -- 4395
						self:campaignEnemyFire(e) -- 4396
					end -- 4396
				elseif e.fireCd > 0 then -- 4398
					e.fireCd = e.fireCd - 1 -- 4399
					if e.fireCd <= 0 then -- 4400
						e.warnT = WARN_TICKS -- 4401
					end -- 4401
				else -- 4401
					e.fireCd = 40 -- 4404
				end -- 4404
			end -- 4404
			::__continue699:: -- 4404
			i = i + 1 -- 4337
		end -- 4337
	end -- 4337
end -- 4334
function Play.prototype.blockedShot(self, e, p) -- 4410
	local eDepth = e.depth or 0 -- 4411
	local ex = e.x -- 4412
	local ey = e.y + e.h * 0.62 -- 4414
	local px = p.x -- 4415
	local py = p.y + p.h * 0.55 -- 4416
	local dx = px - ex -- 4417
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4418
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4419
	if len < 0.01 then -- 4420
		return false -- 4421
	end -- 4421
	local ray = { -- 4425
		x = ex, -- 4426
		y = ey, -- 4426
		dx = dx / len, -- 4427
		dy = (py - ey) / len, -- 4427
		depth = eDepth, -- 4428
		dDepth = (p.depth - eDepth) / len -- 4428
	} -- 4428
	local best = -1 -- 4430
	local j = 0 -- 4431
	do -- 4431
		j = 0 -- 4432
		while j < #self.boxes do -- 4432
			do -- 4432
				local b = self.boxes[j + 1] -- 4433
				if b.broken == true or b.passable == true or b.hidden == true then -- 4434
					goto __continue722 -- 4435
				end -- 4435
				if b.id == "braced_shield" then -- 4439
					goto __continue722 -- 4440
				end -- 4440
				local t = hitBox(ray, b) -- 4442
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4445
					best = t -- 4446
				end -- 4446
			end -- 4446
			::__continue722:: -- 4446
			j = j + 1 -- 4432
		end -- 4432
	end -- 4432
	return best >= 0 -- 4449
end -- 4410
function Play.prototype.campaignEnemyFire(self, e) -- 4452
	local p = self.player -- 4453
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4454
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4455
		local ____self_bracedShield_131, ____hp_132 = self.bracedShield, "hp" -- 4456
		____self_bracedShield_131[____hp_132] = ____self_bracedShield_131[____hp_132] - 1 -- 4456
		if self.bracedShield.hp <= 0 then -- 4457
			self.boxes = __TS__ArrayFilter( -- 4458
				self.boxes, -- 4458
				function(____, b) return b.id ~= "braced_shield" end -- 4458
			) -- 4458
			self.bracedShield = nil -- 4459
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4460
		else -- 4460
			self:flashSet( -- 4462
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4462
				1 -- 4462
			) -- 4462
		end -- 4462
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4464
		return -- 4465
	end -- 4465
	if self:blockedShot(e, p) then -- 4467
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4468
		return -- 4469
	end -- 4469
	local cover = self:blockedByCover(e, p) -- 4471
	if cover ~= nil and self.coverHug then -- 4472
		self.coveredFlash = 0.5 -- 4473
		self:flashSet("掩体挡下", 0.6) -- 4474
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4475
		return -- 4480
	end -- 4480
	if self.invulnT > 0 then -- 4482
		return -- 4483
	end -- 4483
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4485
	self.craftT = 0 -- 4486
	self.hp = self.hp - 1 -- 4487
	self:emit("actorHit", { -- 4488
		target = "player", -- 4488
		amount = 1, -- 4488
		hp = self.hp, -- 4488
		maxHp = self.maxHp, -- 4488
		enemyX = e.x -- 4488
	}) -- 4488
	self:flashSet( -- 4489
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4489
		0.8 -- 4489
	) -- 4489
	if self.hp <= 0 then -- 4490
		self:campaignFailed() -- 4491
	end -- 4491
end -- 4452
function Play.prototype.stepShield(self, e, dt, input) -- 4496
	local p = self.player -- 4497
	local dx = p.x - e.x -- 4498
	local adx = math.abs(dx) -- 4499
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4502
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4503
	if adx > 44 then -- 4504
		local before = e.x -- 4505
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4506
		local nextX = math.max( -- 4507
			self.room.minX + 16, -- 4507
			math.min(self.room.maxX - 16, e.x + stepX) -- 4507
		) -- 4507
		if not self:enemyBlockedAtX(e, nextX) then -- 4508
			e.x = nextX -- 4509
		end -- 4509
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4511
			e.depth = math.max( -- 4513
				-32, -- 4513
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4513
			) -- 4513
		end -- 4513
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4515
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4518
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4519
		if not rollDodges and self.invulnT <= 0 then -- 4520
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4521
			self.craftT = 0 -- 4522
			self.hp = self.hp - 1 -- 4523
			self:emit("actorHit", { -- 4524
				target = "player", -- 4524
				amount = 1, -- 4524
				hp = self.hp, -- 4524
				maxHp = self.maxHp, -- 4524
				enemyX = e.x -- 4524
			}) -- 4524
			self:flashSet( -- 4525
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4525
				0.8 -- 4525
			) -- 4525
			if self.hp <= 0 then -- 4526
				self:campaignFailed() -- 4527
				return -- 4528
			end -- 4528
		end -- 4528
		e.swingT = 70 -- 4531
	end -- 4531
	if (e.swingT or 0) > 0 then -- 4533
		e.swingT = (e.swingT or 0) - 1 -- 4534
	end -- 4534
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4536
		local dd = p.depth - (e.depth or 0) -- 4537
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4538
	end -- 4538
end -- 4496
function Play.prototype.stepBreaker(self, e, dt) -- 4543
	local p = self.player -- 4544
	if e.awake ~= true then -- 4545
		if math.abs(p.x - e.x) < 560 then -- 4546
			e.awake = true -- 4547
		else -- 4547
			return -- 4549
		end -- 4549
	end -- 4549
	local target = nil -- 4552
	local bestD = 1000000000 -- 4553
	local i = 0 -- 4554
	do -- 4554
		i = 0 -- 4555
		while i < #self.boxes do -- 4555
			do -- 4555
				local b = self.boxes[i + 1] -- 4556
				if b.breakable == nil or b.broken == true then -- 4557
					goto __continue749 -- 4558
				end -- 4558
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4560
				if d < bestD then -- 4561
					bestD = d -- 4562
					target = b -- 4563
				end -- 4563
			end -- 4563
			::__continue749:: -- 4563
			i = i + 1 -- 4555
		end -- 4555
	end -- 4555
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4566
	local dx = tx - e.x -- 4567
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4568
	if math.abs(dx) > reach then -- 4569
		local before = e.x -- 4570
		local nextX = math.max( -- 4571
			self.room.minX + 16, -- 4571
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4571
		) -- 4571
		if not self:enemyBlockedAtX(e, nextX) then -- 4572
			e.x = nextX -- 4573
		end -- 4573
		if math.abs(e.x - before) < 0.3 then -- 4575
			e.depth = math.max( -- 4576
				-32, -- 4576
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4576
			) -- 4576
		end -- 4576
	elseif (e.swingT or 0) <= 0 then -- 4578
		e.swingT = 64 -- 4579
		if target ~= nil then -- 4580
			self:damageProp(target, 2) -- 4581
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4582
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4584
			self.craftT = 0 -- 4585
			self.hp = self.hp - 1 -- 4586
			self:emit("actorHit", { -- 4587
				target = "player", -- 4587
				amount = 1, -- 4587
				hp = self.hp, -- 4587
				maxHp = self.maxHp, -- 4587
				enemyX = e.x -- 4587
			}) -- 4587
			self:flashSet("破障手近身", 0.8) -- 4588
			if self.hp <= 0 then -- 4589
				self:campaignFailed() -- 4590
				return -- 4591
			end -- 4591
		end -- 4591
	end -- 4591
	if (e.swingT or 0) > 0 then -- 4595
		e.swingT = (e.swingT or 0) - 1 -- 4596
	end -- 4596
end -- 4543
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4601
	local half = e.w * 0.5 -- 4602
	local d = e.depth or 0 -- 4603
	local i = 0 -- 4604
	do -- 4604
		i = 0 -- 4605
		while i < #self.boxes do -- 4605
			do -- 4605
				local b = self.boxes[i + 1] -- 4606
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4607
					goto __continue762 -- 4608
				end -- 4608
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4610
					goto __continue762 -- 4611
				end -- 4611
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4613
					return true -- 4614
				end -- 4614
			end -- 4614
			::__continue762:: -- 4614
			i = i + 1 -- 4605
		end -- 4605
	end -- 4605
	return false -- 4617
end -- 4601
function Play.prototype.campaignFailed(self) -- 4620
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4624
		if self.escortFailed then -- 4625
			return -- 4625
		end -- 4625
		if self.useEscortDeathSummary then -- 4626
			local story = self.run.story -- 4627
			local st = story.talents -- 4628
			local ranksCopy = { -- 4629
				vitality = st and st.ranks.vitality or 0, -- 4630
				guard = st and st.ranks.guard or 0, -- 4631
				stride = st and st.ranks.stride or 0, -- 4632
				focus = st and st.ranks.focus or 0, -- 4633
				push_force = st and st.ranks.push_force or 0, -- 4634
				echo_wide = st and st.ranks.echo_wide or 0, -- 4635
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4636
				salvage = st and st.ranks.salvage or 0 -- 4637
			} -- 4637
			local cleared = 0 -- 4639
			local segKeys = { -- 4640
				"escort1", -- 4640
				"escort2", -- 4640
				"escort3", -- 4640
				"escort4", -- 4640
				"escort5" -- 4640
			} -- 4640
			local si = 0 -- 4641
			do -- 4641
				si = 0 -- 4642
				while si < #segKeys do -- 4642
					if story.segments[segKeys[si + 1]] == true then -- 4643
						cleared = cleared + 1 -- 4644
					end -- 4644
					si = si + 1 -- 4642
				end -- 4642
			end -- 4642
			self.escortFailed = true -- 4647
			self.escortFailedTicks = 0 -- 4648
			self.talentModalActive = false -- 4649
			self.craftBench.active = false -- 4650
			self.reloadT = 0 -- 4651
			self:closeReloadPuzzle() -- 4652
			self.gripping = false -- 4653
			self.escortSummary = { -- 4654
				roomKey = self.room.key, -- 4655
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4656
				seed = st ~= nil and st.randomState or self.run.seed, -- 4657
				equippedWeapon = self.equippedWeapon, -- 4658
				segmentsCleared = cleared, -- 4659
				ranks = ranksCopy -- 4660
			} -- 4660
			self:resetEscortAttempt() -- 4662
			self:flashSet("折返山道 · 重整再赴", 2) -- 4663
			self:log("男主线折返 · 展示小结") -- 4664
			self:emit("campaignFailed", { -- 4665
				room = self.room.key, -- 4666
				hp = 0, -- 4666
				maxHp = self.maxHp, -- 4666
				reset = true, -- 4667
				to = "escort1", -- 4667
				route = self.storyRoute, -- 4667
				summary = true -- 4667
			}) -- 4667
			return -- 4669
		end -- 4669
		self:restartEscortRun() -- 4671
		return -- 4672
	end -- 4672
	local p = self.player -- 4674
	self.hp = self.maxHp -- 4675
	self.invulnT = INVULN_RESPAWN_TICKS -- 4676
	self.reloadT = 0 -- 4677
	self:closeReloadPuzzle() -- 4678
	self.gripping = false -- 4679
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4680
	self:log("被击倒") -- 4681
	p.x = self.room.minX + 90 -- 4682
	p.y = 0 -- 4683
	p.depth = 0 -- 4684
	p.vx = 0 -- 4685
	p.vy = 0 -- 4686
	p.onGround = true -- 4687
	p.rollT = 0 -- 4688
	self.partner.x = p.x - 50 -- 4689
	self.partner.y = 0 -- 4690
	self.partner.depth = 0 -- 4691
	self.cam.x = p.x -- 4692
	local i = 0 -- 4693
	do -- 4693
		i = 0 -- 4694
		while i < #self.enemies do -- 4694
			do -- 4694
				local e = self.enemies[i + 1] -- 4695
				if not e.alive then -- 4696
					goto __continue774 -- 4697
				end -- 4697
				e.x = e.homeX == nil and e.x or e.homeX -- 4699
				e.warnT = 0 -- 4700
				e.fireCd = 40 -- 4701
				e.swingT = 0 -- 4702
				e.awake = false -- 4703
			end -- 4703
			::__continue774:: -- 4703
			i = i + 1 -- 4694
		end -- 4694
	end -- 4694
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4705
end -- 4620
function Play.prototype.isEscortRoom(self) -- 4709
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4710
end -- 4709
function Play.prototype.confirmEscortRestart(self) -- 4714
	if not self.escortFailed then -- 4715
		return false -- 4716
	end -- 4716
	self:requestRoom("escort1", "男主线失败重开") -- 4718
	return true -- 4719
end -- 4714
function Play.prototype.restartEscortRun(self) -- 4723
	self:resetEscortAttempt() -- 4724
	self:requestRoom("escort1", "男主线失败重开") -- 4725
end -- 4723
function Play.prototype.resetEscortAttempt(self) -- 4733
	local story = self.run.story -- 4734
	local inv = self.run.inventory -- 4735
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4736
	local nextAttempt = prevAttempt + 1 -- 4737
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4738
	if vitBonus > 0 then -- 4739
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4740
		story.maxHp = self.maxHp -- 4741
	end -- 4741
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4743
	self.hp = self.maxHp -- 4744
	story.hp = self.maxHp -- 4745
	story.cp = nil -- 4746
	self.checkpointSnap = nil -- 4747
	story.carry = false -- 4748
	self.carryOn = false -- 4749
	story.craftedWeapon = "" -- 4750
	self.equippedWeapon = "standard_gun" -- 4751
	story.equippedWeapon = "standard_gun" -- 4752
	story.escortDone = false -- 4753
	self.escortDone = false -- 4754
	story.segments = {} -- 4755
	inv.wood = 0 -- 4756
	inv.bell = 0 -- 4757
	inv.scrap = 0 -- 4758
	inv.wedge = 0 -- 4759
	inv.ammo = 0 -- 4760
	inv.quickbelt = 0 -- 4761
	inv.shield = 0 -- 4762
	inv.pass = 0 -- 4763
	local taken = self.run.taken -- 4764
	local keys = __TS__ObjectKeys(taken) -- 4765
	local i = 0 -- 4766
	do -- 4766
		i = 0 -- 4767
		while i < #keys do -- 4767
			local k = keys[i + 1] -- 4768
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4769
				__TS__Delete(taken, k) -- 4770
			end -- 4770
			i = i + 1 -- 4767
		end -- 4767
	end -- 4767
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4773
	do -- 4773
		i = 0 -- 4774
		while i < #propKeys do -- 4774
			local pk = propKeys[i + 1] -- 4775
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4776
				__TS__Delete(self.run.props, pk) -- 4778
			end -- 4778
			i = i + 1 -- 4774
		end -- 4774
	end -- 4774
	self.bracedShield = nil -- 4781
	self.talentModalActive = false -- 4782
	self.run.joined = true -- 4783
	self.reloadT = 0 -- 4784
	self:closeReloadPuzzle() -- 4785
	self.gripping = false -- 4786
	self.sessionDirty = true -- 4787
	self:flashSet( -- 4788
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4788
		2 -- 4788
	) -- 4788
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4789
	if not self.useEscortDeathSummary then -- 4790
		self:emit("campaignFailed", { -- 4791
			room = self.room.key, -- 4792
			hp = 0, -- 4792
			maxHp = self.maxHp, -- 4792
			reset = true, -- 4793
			to = "escort1", -- 4793
			route = self.storyRoute, -- 4793
			attempt = nextAttempt -- 4793
		}) -- 4793
	end -- 4793
end -- 4733
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4799
	local i = 0 -- 4800
	do -- 4800
		i = 0 -- 4801
		while i < #self.enemies do -- 4801
			do -- 4801
				if i == skipIndex then -- 4802
					goto __continue791 -- 4803
				end -- 4803
				local e = self.enemies[i + 1] -- 4805
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4806
					goto __continue791 -- 4807
				end -- 4807
				e.awake = true -- 4809
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4810
				e.warnT = 0 -- 4811
			end -- 4811
			::__continue791:: -- 4811
			i = i + 1 -- 4801
		end -- 4801
	end -- 4801
end -- 4799
function Play.prototype.stepEnemies(self, dt, input) -- 4815
	local i = 0 -- 4816
	do -- 4816
		i = 0 -- 4817
		while i < #self.enemies do -- 4817
			local e = self.enemies[i + 1] -- 4818
			if e.hitT > 0 then -- 4819
				e.hitT = e.hitT - dt -- 4820
			end -- 4820
			i = i + 1 -- 4817
		end -- 4817
	end -- 4817
	if self.coveredFlash > 0 then -- 4823
		self.coveredFlash = self.coveredFlash - dt -- 4824
	end -- 4824
	if self.isCampaign then -- 4826
		self:stepCampaignEnemies(dt, input) -- 4827
		return -- 4828
	end -- 4828
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4831
		return -- 4832
	end -- 4832
	do -- 4832
		i = 0 -- 4834
		while i < #self.enemies do -- 4834
			do -- 4834
				local e = self.enemies[i + 1] -- 4835
				if not e.alive then -- 4836
					goto __continue802 -- 4837
				end -- 4837
				if e.warnT > 0 then -- 4839
					e.warnT = e.warnT - 1 -- 4840
					if e.warnT <= 0 then -- 4841
						self:enemyFire(e, input) -- 4842
					end -- 4842
					goto __continue802 -- 4844
				end -- 4844
				if e.fireCd > 0 then -- 4846
					e.fireCd = e.fireCd - 1 -- 4847
					if e.fireCd <= 0 then -- 4848
						e.warnT = WARN_TICKS -- 4849
					end -- 4849
				else -- 4849
					e.warnT = WARN_TICKS -- 4853
				end -- 4853
			end -- 4853
			::__continue802:: -- 4853
			i = i + 1 -- 4834
		end -- 4834
	end -- 4834
end -- 4815
function Play.prototype.enemyFire(self, e, input) -- 4859
	local p = self.player -- 4860
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4861
		self:flashSet("枪声响在远处", 0.4) -- 4862
		e.fireCd = FIRE_COOLDOWN -- 4863
		return -- 4864
	end -- 4864
	if self:blockedShot(e, p) then -- 4866
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4867
		e.fireCd = FIRE_COOLDOWN -- 4868
		return -- 4869
	end -- 4869
	local cover = self:blockedByCover(e, p) -- 4872
	local hugging = cover ~= nil -- 4873
	self.coverBlocking = hugging -- 4874
	local covered = hugging and input.cover.held -- 4875
	if covered then -- 4876
		self.coveredFlash = 0.5 -- 4877
		self:flashSet("掩体挡下", 0.5) -- 4878
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4879
		e.fireCd = FIRE_COOLDOWN -- 4884
		return -- 4885
	end -- 4885
	if self.invulnT > 0 then -- 4887
		e.fireCd = FIRE_COOLDOWN -- 4888
		return -- 4889
	end -- 4889
	self.invulnT = INVULN_HIT_TICKS -- 4891
	self.hp = self.hp - 1 -- 4892
	self:emit("actorHit", { -- 4893
		target = "player", -- 4893
		amount = 1, -- 4893
		hp = self.hp, -- 4893
		maxHp = self.maxHp, -- 4893
		enemyX = e.x -- 4893
	}) -- 4893
	self:flashSet( -- 4894
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4894
		0.7 -- 4894
	) -- 4894
	e.fireCd = FIRE_COOLDOWN -- 4895
	if self.hp <= 0 then -- 4896
		self:gateFailed() -- 4897
	end -- 4897
end -- 4859
function Play.prototype.blockedByCover(self, enemy, p) -- 4902
	local b = self:coverAt(p) -- 4903
	if b == nil then -- 4904
		return nil -- 4905
	end -- 4905
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4907
end -- 4902
function Play.prototype.gateFailed(self) -- 4911
	local ____temp_149 -- 4912
	if self.room.story == nil then -- 4912
		____temp_149 = nil -- 4912
	else -- 4912
		____temp_149 = self.room.story.gate -- 4912
	end -- 4912
	local g = ____temp_149 -- 4912
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4913
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 4914
	self.gateTick = 0 -- 4915
	self.gateSpawned = 0 -- 4916
	self.enemies = {} -- 4917
	self.gateFailCount = self.gateFailCount + 1 -- 4918
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4920
	self.player.y = 0 -- 4921
	self.player.vy = 0 -- 4922
	self.player.depth = 0 -- 4923
	self.player.depthSpeed = 0 -- 4924
	self.player.onGround = true -- 4925
	self.player.crouch = false -- 4926
	self.player.h = SOLDIER_H -- 4927
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4928
	self.partner.y = 0 -- 4929
	self.partner.vy = 0 -- 4930
	self.partner.depth = 0 -- 4931
	self.partner.depthSpeed = 0 -- 4932
	self.partner.onGround = true -- 4933
	self.cam.x = self.player.x -- 4934
	self.phase = "gate-idle" -- 4935
	self.phaseTick = 0 -- 4936
	self.coverHug = false -- 4937
	self.coverBlocking = false -- 4938
	self.coverEntity = "" -- 4939
	self.gateNeedConfirm = true -- 4940
	self.gateRestartArmed = false -- 4941
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4942
end -- 4911
function Play.prototype.finishOutsideCart(self) -- 4946
	self.redCartMemoryT = 30 -- 4947
	if self.run.story ~= nil then -- 4948
		self.run.story.segments.outside_cart = true -- 4949
		self.run.story.segments.outside_memory = true -- 4950
	end -- 4950
	self.sessionDirty = true -- 4952
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4953
end -- 4946
function Play.prototype.stepInteract(self, dt, input) -- 4956
	local p = self.player -- 4957
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4958
	local calmUsed = self.calmConsumed -- 4959
	self.calmConsumed = false -- 4960
	local calming = self.escort.state == "calming" -- 4962
	self.focusCart = false -- 4963
	if self.room.key == "outside" then -- 4964
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4965
	end -- 4965
	if not calmUsed and not calming then -- 4968
		self:stepCart(dt, input) -- 4969
	end -- 4969
	if calmUsed then -- 4973
		self:flashSet("安抚 · 敲两下", 0.8) -- 4974
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4975
		if self.knockT > 0 then -- 4977
			self.knocks = self.knocks + 1 -- 4978
		else -- 4978
			self.knocks = 1 -- 4980
		end -- 4980
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4982
		self.knockT = 1.2 -- 4983
		if self.knocks >= 2 then -- 4984
			self:flashSet("敲两下", 0.8) -- 4985
			self.knocks = 0 -- 4986
		else -- 4986
			self:flashSet("敲一下", 0.5) -- 4988
		end -- 4988
	elseif self.knockT > 0 then -- 4990
		self.knockT = self.knockT - dt -- 4991
		if self.knockT <= 0 then -- 4992
			self.knocks = 0 -- 4993
		end -- 4993
	end -- 4993
	local i = 0 -- 4998
	do -- 4998
		i = 0 -- 4999
		while i < #self.room.marks do -- 4999
			do -- 4999
				local m = self.room.marks[i + 1] -- 5000
				if m.kind ~= 0 then -- 5001
					goto __continue832 -- 5002
				end -- 5002
				local subjects = {self.partner, self.player} -- 5004
				local k = 0 -- 5005
				do -- 5005
					k = 0 -- 5006
					while k < #subjects do -- 5006
						do -- 5006
							local s = subjects[k + 1] -- 5007
							if not s.alive then -- 5008
								goto __continue835 -- 5009
							end -- 5009
							local dx = s.x - m.x -- 5011
							local dy = s.y - m.y -- 5012
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5013
								self.checkpoint = m.x -- 5014
								self.checkpointCartAxle = self.cartAxle -- 5015
								if self.isCampaign then -- 5017
									self:captureCheckpoint(m.x) -- 5018
								end -- 5018
								if self.room.cart.bodyW > 0 then -- 5020
									if self.cartDocked then -- 5021
										self:flashSet("检查点 · 车已落窝", 1) -- 5022
									else -- 5022
										self:flashSet("检查点 · 车还没到位", 1) -- 5024
									end -- 5024
								else -- 5024
									self:flashSet("检查点", 1) -- 5027
								end -- 5027
							end -- 5027
						end -- 5027
						::__continue835:: -- 5027
						k = k + 1 -- 5006
					end -- 5006
				end -- 5006
			end -- 5006
			::__continue832:: -- 5006
			i = i + 1 -- 4999
		end -- 4999
	end -- 4999
	self:checkCarryGate() -- 5033
end -- 4956
function Play.prototype.bottleAimHeld(self, input) -- 5036
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5037
end -- 5036
function Play.prototype.cancelBottleAim(self, input) -- 5041
	self.aimHold = 0 -- 5042
	self.bottleAimX = -1 -- 5043
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5044
end -- 5041
function Play.prototype.bottleOnShelf(self) -- 5047
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5048
end -- 5047
function Play.prototype.canPickUpBottle(self) -- 5051
	local bottle = self.room.bottle -- 5052
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 5053
		return false -- 5053
	end -- 5053
	local dx = self.player.x - bottle.x -- 5054
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5055
	return dx * dx + dy * dy < 56 * 56 -- 5056
end -- 5051
function Play.prototype.stepVillage(self, dt, input) -- 5060
	if self.room.key ~= "village" then -- 5061
		return -- 5062
	end -- 5062
	local p = self.player -- 5064
	local scav = self.room.scavenger -- 5065
	if input.interact.pressed and self:canPickUpBottle() then -- 5068
		self.hasBottle = true -- 5069
		self:flashSet("拾起瓶子", 0.8) -- 5070
	end -- 5070
	if self.hasBottle then -- 5074
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5075
		local rawAimHeld = self:bottleAimHeld(input) -- 5076
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5077
		if input.bottleCanceled then -- 5078
			self:cancelBottleAim(input) -- 5079
		elseif self.bottleAimCancelLatch then -- 5080
			self.bottleAimCancelLatch = rawAimHeld -- 5081
		elseif rawAimHeld then -- 5082
			self.aimHold = self.aimHold + dt -- 5083
			if self.aimHold > 1.2 then -- 5084
				self.aimHold = 1.2 -- 5085
			end -- 5085
			local cached = self:bottleEnd() -- 5089
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5090
				local bx = self.room.basinX -- 5092
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5093
				if dBasin <= 38 then -- 5094
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5095
				end -- 5095
			end -- 5095
			self.bottleAimX = cached.x -- 5098
			self.bottleAimY = cached.y -- 5099
			self.bottleAimDepth = cached.depth -- 5100
			self.bottleAimHitBasin = cached.hitBasin -- 5101
		else -- 5101
			if rawAimReleased then -- 5103
				if self.aimHold < 0.12 then -- 5104
					self:flashSet( -- 5105
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5106
						0.9 -- 5109
					) -- 5109
				else -- 5109
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5112
					self:throwBottle(____end) -- 5115
				end -- 5115
			end -- 5115
			self:cancelBottleAim() -- 5118
		end -- 5118
	else -- 5118
		self.aimHold = 0 -- 5121
		self.bottleAimX = -1 -- 5122
		self.bottleAimCancelLatch = false -- 5123
	end -- 5123
	local fly = self.bottleFly -- 5128
	if fly ~= nil then -- 5129
		fly.t = fly.t + dt -- 5130
		fly.x = fly.x0 + fly.vx * fly.t -- 5131
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5132
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5133
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5134
			self:landBottle(fly) -- 5135
		end -- 5135
	end -- 5135
	if self.bottleLandT > 0 then -- 5138
		self.bottleLandT = self.bottleLandT - dt -- 5139
	end -- 5139
	if scav ~= nil then -- 5142
		self:stepScav(dt, scav) -- 5143
	end -- 5143
	local line = self.room.passLine -- 5146
	if line ~= nil and not self.passed and p.x >= line then -- 5147
		self.passed = true -- 5148
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5149
	end -- 5149
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 5152
	if underTable then -- 5153
		self.footHintT = self.footHintT - 1 -- 5154
		if self.footHintT <= 0 then -- 5155
			self.footHintT = 90 -- 5156
			local scavX = self.scavX -- 5157
			local near = math.abs(scavX - p.x) < 120 -- 5158
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5159
			local heard = self.scavState == "chase" or near and not walkingAway -- 5160
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5161
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5162
		end -- 5162
	else -- 5162
		self.footHintT = 0 -- 5165
	end -- 5165
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5168
		self.ditchHinted = true -- 5169
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5170
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5171
	end -- 5171
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5174
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5176
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5177
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5178
	end -- 5178
end -- 5060
function Play.prototype.bottleEnd(self) -- 5183
	if self.bottleMapper ~= nil then -- 5184
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5185
		hit.x = math.max( -- 5186
			self.room.minX + 12, -- 5186
			math.min(self.room.maxX - 12, hit.x) -- 5186
		) -- 5186
		return hit -- 5187
	end -- 5187
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5189
	local clampedX = math.max( -- 5192
		self.room.minX + 12, -- 5192
		math.min(self.room.maxX - 12, aim.x) -- 5192
	) -- 5192
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5193
	return {x = clampedX, y = g, depth = 0} -- 5194
end -- 5183
function Play.prototype.throwBottle(self, ____end) -- 5198
	local tx = ____end.x -- 5199
	local ty = ____end.y -- 5200
	local p = self.player -- 5201
	local dir = tx >= p.x and 1 or -1 -- 5203
	p.facing = dir -- 5204
	local x0 = p.x + dir * 10 -- 5205
	local y0 = p.y + p.h * 0.7 -- 5206
	self.bottleTargetX = tx -- 5207
	self.bottleTargetY = ty -- 5208
	self.bottleSurfaceY = ty -- 5209
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5210
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5211
	self.bottleFly = { -- 5212
		x = x0, -- 5212
		y = y0, -- 5212
		x0 = x0, -- 5212
		y0 = y0, -- 5212
		vx = vx, -- 5212
		vy = vy, -- 5212
		t = 0, -- 5212
		startDepth = p.depth, -- 5212
		target = ____end -- 5212
	} -- 5212
	self.hasBottle = false -- 5213
	self:flashSet("投出", 0.4) -- 5214
	self:emit( -- 5215
		"bottleThrown", -- 5215
		{ -- 5215
			fromX = x0, -- 5216
			fromY = y0, -- 5217
			targetX = tx, -- 5218
			targetY = ty, -- 5219
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5220
		} -- 5220
	) -- 5220
end -- 5198
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5225
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5226
		return "soft" -- 5227
	end -- 5227
	local ____hitBasin_150 = hitBasin -- 5229
	if ____hitBasin_150 == nil then -- 5229
		____hitBasin_150 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5229
	end -- 5229
	if ____hitBasin_150 then -- 5229
		return "iron" -- 5230
	end -- 5230
	return "brick" -- 5232
end -- 5225
function Play.prototype.landBottle(self, fly) -- 5236
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5237
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5238
	local s = self.room.scavenger -- 5239
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5240
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5241
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5242
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5243
	self.bottleFly = nil -- 5244
	self.bottleTargetX = -1 -- 5245
	self.bottleTargetY = 0 -- 5246
	self.bottleSurfaceY = -1 -- 5247
	self.bottleLandX = x -- 5248
	self.bottleLandY = y -- 5249
	self.bottleLandDepth = fly.target.depth -- 5250
	self.bottleLandSurface = surface -- 5251
	self.bottleLandT = 0.9 -- 5252
	self:emit("bottleLanded", { -- 5253
		x = x, -- 5254
		y = y, -- 5255
		surface = surface, -- 5256
		heard = heard, -- 5257
		resonance = surface == "iron", -- 5258
		stallTicks = heard and stallTicks or 0, -- 5259
		scavState = self.scavState -- 5260
	}) -- 5260
	self:hearBottle(x, surface) -- 5262
end -- 5236
function Play.prototype.hearBottle(self, x, surface) -- 5266
	if surface == nil then -- 5266
		surface = "brick" -- 5266
	end -- 5266
	local s = self.room.scavenger -- 5267
	if s == nil then -- 5268
		return -- 5269
	end -- 5269
	if surface == "soft" then -- 5271
		self:flashSet("落在软土 · 没出声", 0.8) -- 5272
		return -- 5273
	end -- 5273
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5275
	if math.abs(x - self.scavX) > effRange then -- 5276
		self:flashSet("落地 · 他没听见", 0.6) -- 5277
		return -- 5278
	end -- 5278
	self.scavState = "turn" -- 5280
	self.scavT = s.hearTicks -- 5281
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5282
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5283
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5284
end -- 5266
function Play.prototype.stepScav(self, dt, s) -- 5288
	if self.scavState == "chase" then -- 5290
		return -- 5291
	end -- 5291
	if self.scavState == "turn" then -- 5293
		self.scavT = self.scavT - 1 -- 5294
		if self.scavT <= 0 then -- 5295
			self.scavState = "walk" -- 5296
		end -- 5296
		return -- 5298
	end -- 5298
	if self.scavState == "walk" then -- 5300
		local d = self.scavTargetX - self.scavX -- 5301
		if math.abs(d) < 4 then -- 5302
			self.scavState = "stall" -- 5303
			self.scavT = s.stallTicks + self.scavStallBonus -- 5304
			self.scavStallBonus = 0 -- 5305
			return -- 5306
		end -- 5306
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5308
		return -- 5309
	end -- 5309
	if self.scavState == "stall" then -- 5311
		self.scavT = self.scavT - 1 -- 5312
		if self.scavT <= 0 then -- 5313
			self.scavState = "back" -- 5314
		end -- 5314
		return -- 5316
	end -- 5316
	if self.scavState == "back" then -- 5318
		local home = math.max( -- 5319
			s.x0, -- 5319
			math.min(s.x1, self.scavX) -- 5319
		) -- 5319
		if math.abs(home - self.scavX) < 2 then -- 5320
			self.scavState = "patrol" -- 5321
			return -- 5322
		end -- 5322
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5324
		return -- 5325
	end -- 5325
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5327
	if self.scavX >= s.x1 then -- 5328
		self.scavX = s.x1 -- 5329
		self.scavDir = -1 -- 5330
	elseif self.scavX <= s.x0 then -- 5331
		self.scavX = s.x0 -- 5332
		self.scavDir = 1 -- 5333
	end -- 5333
end -- 5288
function Play.prototype.stepCart(self, dt, input) -- 5341
	local p = self.player -- 5342
	local c = self.room.cart -- 5343
	if self.gripping then -- 5345
		if not input.interact.held then -- 5346
			self.gripping = false -- 5347
			self:flashSet("松开车把", 0.4) -- 5348
			return -- 5349
		end -- 5349
	else -- 5349
		if not input.interact.pressed then -- 5352
			return -- 5353
		end -- 5353
		if not self:cartHandleInReach(p) then -- 5355
			return -- 5356
		end -- 5356
		local track = c.depth or 0 -- 5358
		if self:limitDepth(p, track) ~= track then -- 5359
			return -- 5360
		end -- 5360
		p.depth = track -- 5362
		p.depthSpeed = 0 -- 5363
		self.gripping = true -- 5364
		self:flashSet("握住车把", 0.4) -- 5365
		return -- 5366
	end -- 5366
	if self.cartDocked then -- 5369
		return -- 5370
	end -- 5370
	local dir = input.moveX -- 5372
	if dir == 0 then -- 5373
		return -- 5374
	end -- 5374
	local lo = math.min(c.startX, c.endX) -- 5376
	local hi = math.max(c.startX, c.endX) -- 5377
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5378
	if next < lo then -- 5379
		next = lo -- 5380
	end -- 5380
	if next > hi then -- 5382
		next = hi -- 5383
	end -- 5383
	local delta = next - self.cartAxle -- 5385
	if delta == 0 then -- 5386
		return -- 5387
	end -- 5387
	self.cartAxle = next -- 5389
	p.x = p.x + delta -- 5390
	p.facing = dir > 0 and 1 or -1 -- 5391
	self:slideX(p, 0) -- 5392
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5393
		self.gripping = false -- 5394
		self:flashSet("跟不上了，脱手", 0.6) -- 5395
		return -- 5396
	end -- 5396
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5398
		self.cartDocked = true -- 5399
		self.gripping = false -- 5400
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5401
		self:flashSet("车轮落窝", 1.2) -- 5402
		if self.room.key == "outside" then -- 5403
			self:finishOutsideCart() -- 5404
		end -- 5404
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5406
		self:flashSet("车轮回到起点", 0.5) -- 5407
	end -- 5407
end -- 5341
function Play.prototype.requestRoom(self, key, reason) -- 5415
	if self.wantRoom ~= "" then -- 5418
		return -- 5419
	end -- 5419
	self.wantRoom = key -- 5421
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5422
end -- 5415
function Play.prototype.checkCarryGate(self) -- 5429
	if self.room.key == "checkpoint" then -- 5430
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5431
			self.carryCartAxle = self.cartAxle -- 5432
			self.carryCartDocked = self.cartDocked -- 5433
			self:requestRoom("gate", "检查站出口") -- 5434
			self:flashSet("出检查站 · 城门", 1.2) -- 5435
		end -- 5435
		return -- 5437
	end -- 5437
	if self.room.key == "outside" then -- 5439
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5442
			self.carryCartAxle = self.cartAxle -- 5443
			self.carryCartDocked = self.cartDocked -- 5444
			self:requestRoom("village", "墙根走完") -- 5445
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5446
		end -- 5446
	end -- 5446
end -- 5429
function Play.prototype.aimAt(self, wx, wy) -- 5453
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5454
	self.aimX = s.x -- 5455
	self.aimY = s.y -- 5456
end -- 5453
function Play.prototype.shoot(self, a) -- 5459
	if self.isCampaign and self.reloadT > 0 then -- 5460
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5461
		return -- 5462
	end -- 5462
	local ox = a.x + a.facing * 8 -- 5464
	local muzzleY = a.y + a.h * 0.72 -- 5465
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5466
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5468
	local dx = aim.x - ox -- 5471
	local dy = aim.y - oy -- 5472
	local len = math.sqrt(dx * dx + dy * dy) -- 5473
	if len < 0.001 then -- 5474
		dx = a.facing -- 5475
		dy = 0 -- 5476
	else -- 5476
		dx = dx / len -- 5478
		dy = dy / len -- 5479
	end -- 5479
	if dx ~= 0 then -- 5481
		a.facing = dx > 0 and 1 or -1 -- 5482
	end -- 5482
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5485
	local hitEnemy = self:raycastEnemies(ray) -- 5486
	local tEnemy = hitEnemy.t -- 5487
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5488
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5489
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5490
	local tWall = solid.t -- 5491
	local rawEffect = self:consumeReloadEffect() -- 5493
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5494
	local reloadEffect = rawEffect -- 5495
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5497
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5498
	self.trace = { -- 5500
		x0 = ox, -- 5500
		y0 = oy, -- 5500
		x1 = ox + dx * t, -- 5500
		y1 = oy + dy * t, -- 5500
		hit = hit -- 5500
	} -- 5500
	self.traceT = 0.12 -- 5501
	self:applyFireDanger(ox) -- 5502
	local killed = false -- 5503
	if hit then -- 5504
		local i = hitEnemy.index -- 5505
		local e = self.enemies[i + 1] -- 5506
		local impactY = oy + dy * tEnemy -- 5507
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5508
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5509
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5510
			local pushRank = self:talentRank("push_force") -- 5511
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5512
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5513
			e.hitT = 0.3 -- 5514
			if reloadEffect == "push" then -- 5515
				local kb = 46 + 24 * pushRank -- 5516
				e.x = math.max( -- 5517
					self.room.minX + 20, -- 5517
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5517
				) -- 5517
				if pushRank > 0 then -- 5518
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5519
				end -- 5519
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5521
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5522
			else -- 5522
				self:flashSet( -- 5524
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5524
					0.8 -- 5524
				) -- 5524
			end -- 5524
			self:emit("shotResolved", { -- 5526
				hit = true, -- 5527
				enemyIndex = i, -- 5527
				enemyX = e.x, -- 5527
				aimX = aim.x, -- 5527
				aimY = aim.y, -- 5527
				impactX = ox + dx * t, -- 5528
				impactY = oy + dy * t, -- 5528
				shield = true -- 5528
			}) -- 5528
			self:beginReload() -- 5530
			return -- 5531
		end -- 5531
		e.alive = false -- 5533
		e.hitT = 0.4 -- 5534
		killed = true -- 5535
		self:flashSet("命中", 0.6) -- 5536
		self:dropFor(e) -- 5537
		local lpRank = self:talentRank("lantern_pierce") -- 5538
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5539
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5540
			self:blindNearby(e, blindRadius, i) -- 5541
		end -- 5541
		if reloadEffect == "push" then -- 5543
			local pushRank = self:talentRank("push_force") -- 5544
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5545
			if pushRank > 0 then -- 5546
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5547
			end -- 5547
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5549
		elseif reloadEffect == "echo" then -- 5550
			local echoRank = self:talentRank("echo_wide") -- 5551
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5552
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5553
		elseif reloadEffect == "light" then -- 5554
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5555
		end -- 5555
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5557
		self:damageProp(solid.box, 1) -- 5558
	else -- 5558
		self:flashSet("打空", 0.35) -- 5560
	end -- 5560
	if self.isCampaign then -- 5562
		self:beginReload() -- 5563
	end -- 5563
	self:emit("shotResolved", { -- 5565
		hit = hit, -- 5566
		enemyIndex = hit and hitEnemy.index or -1, -- 5567
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5568
		aimX = aim.x, -- 5569
		aimY = aim.y, -- 5570
		impactX = ox + dx * t, -- 5571
		impactY = oy + dy * t -- 5572
	}) -- 5572
end -- 5459
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5577
	local i = 0 -- 5578
	do -- 5578
		i = 0 -- 5579
		while i < #self.enemies do -- 5579
			do -- 5579
				if i == skipIndex then -- 5580
					goto __continue940 -- 5581
				end -- 5581
				local e = self.enemies[i + 1] -- 5583
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5584
					goto __continue940 -- 5585
				end -- 5585
				e.warnT = 0 -- 5587
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5588
				local pushDir = e.x >= center.x and 1 or -1 -- 5589
				e.x = math.max( -- 5590
					self.room.minX + 20, -- 5590
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5590
				) -- 5590
			end -- 5590
			::__continue940:: -- 5590
			i = i + 1 -- 5579
		end -- 5579
	end -- 5579
end -- 5577
function Play.prototype.applyFireDanger(self, shotX) -- 5595
	local ____temp_156 = self.isCampaign and self.run.joined -- 5596
	if ____temp_156 then -- 5596
		local ____opt_151 = self.room.campaign -- 5597
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5597
		if not ____temp_155 then -- 5597
			local ____opt_153 = self.room.campaign -- 5597
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5597
		end -- 5597
		____temp_156 = ____temp_155 -- 5596
	end -- 5596
	local isStorySc = ____temp_156 -- 5596
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5598
		return -- 5599
	end -- 5599
	local dangerX = shotX -- 5601
	local best = -1 -- 5602
	local bestD = 1000000000 -- 5603
	local i = 0 -- 5604
	do -- 5604
		i = 0 -- 5605
		while i < #self.enemies do -- 5605
			do -- 5605
				local e = self.enemies[i + 1] -- 5606
				if not e.alive then -- 5607
					goto __continue946 -- 5608
				end -- 5608
				local d = math.abs(e.x - self.partner.x) -- 5610
				if d < bestD then -- 5611
					bestD = d -- 5612
					best = i -- 5613
				end -- 5613
			end -- 5613
			::__continue946:: -- 5613
			i = i + 1 -- 5605
		end -- 5605
	end -- 5605
	if best >= 0 then -- 5616
		dangerX = self.enemies[best + 1].x -- 5617
	end -- 5617
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5620
		return -- 5621
	end -- 5621
	local exposed = self:childExposed(dangerX) -- 5623
	local before = self.escort.fear -- 5624
	local dangerId = self.nextDangerId -- 5625
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5626
	self.nextDangerId = self.nextDangerId + 1 -- 5627
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5628
	if after > before then -- 5629
		self:flashSet( -- 5630
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5630
			1 -- 5630
		) -- 5630
	elseif not exposed then -- 5631
		self:flashSet("枪声没够到她", 0.5) -- 5632
	end -- 5632
end -- 5595
function Play.prototype.childExposed(self, dangerX) -- 5637
	local c = self.partner -- 5638
	if not c.alive then -- 5639
		return false -- 5640
	end -- 5640
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5642
		self.boxes, -- 5643
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5643
	) then -- 5643
		return false -- 5644
	end -- 5644
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5646
		return false -- 5647
	end -- 5647
	local toDanger = dangerX - c.x -- 5649
	local toPlayer = self.player.x - c.x -- 5650
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5651
		return false -- 5653
	end -- 5653
	return true -- 5655
end -- 5637
function Play.prototype.raycastEnemies(self, ray) -- 5659
	local best = -1 -- 5660
	local bestI = -1 -- 5661
	do -- 5661
		local i = 0 -- 5662
		while i < #self.enemies do -- 5662
			do -- 5662
				local e = self.enemies[i + 1] -- 5663
				if not e.alive then -- 5664
					goto __continue961 -- 5665
				end -- 5665
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5667
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5668
				if t >= 0 and (best < 0 or t < best) then -- 5669
					best = t -- 5670
					bestI = i -- 5671
				end -- 5671
			end -- 5671
			::__continue961:: -- 5671
			i = i + 1 -- 5662
		end -- 5662
	end -- 5662
	return {t = best, index = bestI} -- 5674
end -- 5659
function Play.prototype.raycastWorld(self, ray) -- 5677
	return self:raycastSolid(ray).t -- 5678
end -- 5677
function Play.prototype.raycastSolid(self, ray) -- 5682
	local best = -1 -- 5683
	local bestBox = nil -- 5684
	for ____, box in ipairs(self.boxes) do -- 5685
		do -- 5685
			if box.broken == true or box.hidden == true then -- 5686
				goto __continue966 -- 5687
			end -- 5687
			local t = hitBox(ray, box) -- 5692
			if t > 2 and (best < 0 or t < best) then -- 5694
				best = t -- 5695
				bestBox = box -- 5696
			end -- 5696
		end -- 5696
		::__continue966:: -- 5696
	end -- 5696
	if ray.dy < 0 then -- 5699
		local t = -ray.y / ray.dy -- 5700
		if t >= 0 and (best < 0 or t < best) then -- 5701
			best = t -- 5702
			bestBox = nil -- 5703
		end -- 5703
	end -- 5703
	return {t = best, box = bestBox} -- 5706
end -- 5682
function Play.prototype.dropFor(self, e) -- 5710
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5711
		return -- 5712
	end -- 5712
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5714
		return -- 5715
	end -- 5715
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5717
	local ____self_pickups_157 = self.pickups -- 5718
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5718
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5719
		kind = e.drop, -- 5719
		x = e.x, -- 5719
		y = e.y, -- 5719
		depth = e.depth, -- 5720
		label = label .. " ×1" -- 5720
	} -- 5720
	self:log("掉落 " .. label) -- 5722
end -- 5710
function Play.prototype.damageProp(self, b, amount) -- 5726
	if b.breakable == nil or b.broken == true then -- 5727
		return -- 5728
	end -- 5728
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5730
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5730
	if b.breakable.hp > 0 then -- 5731
		if b.id ~= nil then -- 5732
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5733
			state.hp = b.breakable.hp -- 5734
			self.run.props[b.id] = state -- 5735
		end -- 5735
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5737
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5738
		return -- 5739
	end -- 5739
	b.broken = true -- 5741
	for ____, other in ipairs(self.boxes) do -- 5742
		if other.id ~= nil and other.id == b.id then -- 5743
			other.broken = true -- 5744
		end -- 5744
	end -- 5744
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5747
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5748
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5749
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5750
end -- 5726
function Play.prototype.slideDepth(self, a, distance) -- 5754
	a.depth = self:limitDepth(a, a.depth + distance) -- 5755
end -- 5754
function Play.prototype.limitDepth(self, a, target) -- 5758
	local road = self.room.depth -- 5759
	if road == nil or target == a.depth then -- 5760
		return a.depth -- 5761
	end -- 5761
	local next = math.max( -- 5763
		road.min, -- 5763
		math.min(road.max, target) -- 5763
	) -- 5763
	local half = a.w / 2 -- 5764
	for ____, b in ipairs(self.boxes) do -- 5765
		do -- 5765
			local footprint = b.depth -- 5766
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5767
				goto __continue985 -- 5771
			end -- 5771
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5773
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5774
			if a.depth <= front and next > front then -- 5775
				next = front -- 5776
			elseif a.depth >= back and next < back then -- 5777
				next = back -- 5778
			end -- 5778
		end -- 5778
		::__continue985:: -- 5778
	end -- 5778
	return next -- 5781
end -- 5758
function Play.prototype.cartLatchBounds(self) -- 5785
	if self.room.key ~= "outside" or self.cartDocked then -- 5786
		return nil -- 5786
	end -- 5786
	local arch = self.room.arch -- 5787
	local halfWidth = self.room.cart.bodyW / 2 -- 5788
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5789
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5790
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5791
end -- 5785
function Play.prototype.slideX(self, a, dx) -- 5795
	local nx = a.x + dx -- 5796
	local half = a.w / 2 -- 5797
	local room = self.room -- 5798
	nx = math.max( -- 5799
		room.minX + half, -- 5799
		math.min(room.maxX - half, nx) -- 5799
	) -- 5799
	local i = 0 -- 5800
	do -- 5800
		i = 0 -- 5801
		while i < #self.boxes do -- 5801
			do -- 5801
				local b = self.boxes[i + 1] -- 5802
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5803
					goto __continue994 -- 5804
				end -- 5804
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5806
					goto __continue994 -- 5807
				end -- 5807
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5809
					goto __continue994 -- 5810
				end -- 5810
				if nx + half > b.x0 and nx - half < b.x1 then -- 5812
					if a.x <= b.x0 then -- 5813
						nx = b.x0 - half -- 5814
					elseif a.x >= b.x1 then -- 5815
						nx = b.x1 + half -- 5816
					else -- 5816
						nx = a.x -- 5818
					end -- 5818
				end -- 5818
			end -- 5818
			::__continue994:: -- 5818
			i = i + 1 -- 5801
		end -- 5801
	end -- 5801
	local latch = self:cartLatchBounds() -- 5822
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5823
		if a.x <= latch.x then -- 5825
			nx = latch.x - half -- 5826
		elseif a.x >= latch.x + latch.width then -- 5827
			nx = latch.x + latch.width + half -- 5828
		else -- 5828
			nx = a.x -- 5830
		end -- 5830
	end -- 5830
	a.x = nx -- 5833
end -- 5795
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5837
	local gMul = 1 -- 5838
	if usePlayerFeel == true then -- 5839
		if self.jumpCutActive and a.vy > 80 then -- 5840
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5842
		end -- 5842
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5844
			gMul = 0.8 -- 5845
		elseif not a.onGround and a.vy < -55 then -- 5846
			gMul = 1.24 -- 5847
		end -- 5847
	end -- 5847
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5850
	if a.vy < -900 then -- 5851
		a.vy = -900 -- 5852
	end -- 5852
	local ny = a.y + a.vy * dt -- 5854
	local half = a.w / 2 -- 5855
	if a.vy <= 0 then -- 5856
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5858
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5859
		local ground = self:groundAt( -- 5860
			a.x, -- 5860
			a.y + 0.5 + reach, -- 5860
			half, -- 5860
			a.depth, -- 5860
			crouchRise -- 5860
		) -- 5860
		if ny <= ground then -- 5861
			ny = ground -- 5862
			a.vy = 0 -- 5863
			a.onGround = true -- 5864
		else -- 5864
			a.onGround = false -- 5866
		end -- 5866
	else -- 5866
		a.onGround = false -- 5869
		local i = 0 -- 5870
		do -- 5870
			i = 0 -- 5871
			while i < #self.boxes do -- 5871
				do -- 5871
					local b = self.boxes[i + 1] -- 5872
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5873
						goto __continue1017 -- 5874
					end -- 5874
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5876
						goto __continue1017 -- 5877
					end -- 5877
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5879
						goto __continue1017 -- 5880
					end -- 5880
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5882
						ny = b.y0 - a.h -- 5883
						a.vy = 0 -- 5884
					end -- 5884
				end -- 5884
				::__continue1017:: -- 5884
				i = i + 1 -- 5871
			end -- 5871
		end -- 5871
	end -- 5871
	a.y = ny -- 5888
end -- 5837
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5892
	if depth == nil then -- 5892
		depth = 0 -- 5892
	end -- 5892
	if crouchRise == nil then -- 5892
		crouchRise = 0 -- 5892
	end -- 5892
	local g = -9999 -- 5893
	local i = 0 -- 5894
	do -- 5894
		i = 0 -- 5895
		while i < #self.floors do -- 5895
			local f = self.floors[i + 1] -- 5896
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5897
				g = f.y1 -- 5898
			end -- 5898
			i = i + 1 -- 5895
		end -- 5895
	end -- 5895
	do -- 5895
		i = 0 -- 5901
		while i < #self.boxes do -- 5901
			do -- 5901
				local b = self.boxes[i + 1] -- 5902
				if b.broken == true or b.hidden == true or b.soft == true then -- 5903
					goto __continue1027 -- 5904
				end -- 5904
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5906
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5907
					g = b.y1 -- 5909
				end -- 5909
			end -- 5909
			::__continue1027:: -- 5909
			i = i + 1 -- 5901
		end -- 5901
	end -- 5901
	return g -- 5912
end -- 5892
function Play.prototype.updateCamera(self, dt) -- 5915
	local p = self.player -- 5916
	local tx = p.x + p.facing * 30 -- 5917
	local ty = p.y + CAM_LOOK_UP -- 5918
	local k = math.min(1, CAM_FOLLOW * dt) -- 5919
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5920
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5921
end -- 5915
function Play.prototype.clampCamera(self, w, h) -- 5925
	local room = self.room -- 5926
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5927
	local spanX = room.maxX - room.minX -- 5928
	if spanX <= halfW * 2 then -- 5929
		self.cam.x = (room.minX + room.maxX) / 2 -- 5930
	else -- 5930
		self.cam.x = math.max( -- 5932
			room.minX + halfW, -- 5932
			math.min(room.maxX - halfW, self.cam.x) -- 5932
		) -- 5932
	end -- 5932
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5935
	local spanY = room.height -- 5936
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5937
	if spanY <= halfH * 2 then -- 5938
		self.cam.y = camY -- 5939
	else -- 5939
		self.cam.y = math.max( -- 5941
			camY, -- 5941
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5941
		) -- 5941
	end -- 5941
end -- 5925
function Play.prototype.flashSet(self, text, t) -- 5945
	self.flash = text -- 5946
	self.flashT = t -- 5947
end -- 5945
function Play.prototype.statusText(self) -- 5951
	local p = self.player -- 5952
	local parts = {} -- 5953
	local who = self.childMode and "小满" or "周戍" -- 5954
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5955
	if self.room.key == "prologue" then -- 5957
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5958
		if self.phase == "prologue-wake" then -- 5959
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5960
		elseif self.phase == "prologue-shadow" then -- 5961
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5962
		elseif self.phase == "prologue-escape" then -- 5963
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5964
		elseif self.phase == "prologue-hide" then -- 5965
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5966
		elseif self.phase == "prologue-wait" then -- 5967
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5968
		elseif self.phase == "prologue-give" then -- 5969
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5970
		else -- 5970
			parts[#parts + 1] = "跟随" -- 5972
		end -- 5972
		if self.paused then -- 5974
			parts[#parts + 1] = "已暂停" -- 5975
		end -- 5975
		return table.concat(parts, " · ") -- 5977
	end -- 5977
	if self.room.key == "street" then -- 5979
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5980
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5981
		if self.paused then -- 5982
			parts[#parts + 1] = "已暂停" -- 5983
		end -- 5983
		return table.concat(parts, " · ") -- 5985
	end -- 5985
	if self.room.key == "gate" then -- 5987
		local ____temp_160 -- 5988
		if self.room.story == nil then -- 5988
			____temp_160 = nil -- 5988
		else -- 5988
			____temp_160 = self.room.story.gate -- 5988
		end -- 5988
		local g = ____temp_160 -- 5988
		if g ~= nil then -- 5989
			parts[#parts + 1] = self:gateLabel() -- 5990
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5991
				0, -- 5992
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5992
			))) .. " 秒" -- 5992
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5993
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5994
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5995
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5996
			if self.gateFailCount > 0 then -- 5997
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5998
			end -- 5998
			if self.flash ~= "" then -- 6000
				parts[#parts + 1] = self.flash -- 6001
			end -- 6001
		end -- 6001
		if self.paused then -- 6004
			parts[#parts + 1] = "已暂停" -- 6005
		end -- 6005
		return table.concat(parts, " · ") -- 6007
	end -- 6007
	if self.room.key == "forest" then -- 6009
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6010
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6011
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6012
		if self.caughtT > 0 then -- 6013
			parts[#parts + 1] = "复位中" -- 6014
		end -- 6014
		if self.paused then -- 6016
			parts[#parts + 1] = "已暂停" -- 6017
		end -- 6017
		return table.concat(parts, " · ") -- 6019
	end -- 6019
	if self.room.key == "tower" then -- 6021
		if self.phase == "tower-wait" then -- 6022
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6023
		elseif self.phase == "tower-knock" then -- 6024
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6025
		elseif self.phase == "tower-enter" then -- 6026
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6027
		elseif self.phase == "tower-desk" then -- 6028
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6029
		elseif self.phase == "tower-given" then -- 6030
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6031
		else -- 6031
			parts[#parts + 1] = "片尾" -- 6033
		end -- 6033
		if self.paused then -- 6035
			parts[#parts + 1] = "已暂停" -- 6036
		end -- 6036
		return table.concat(parts, " · ") -- 6038
	end -- 6038
	if self.room.key == "village" then -- 6040
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6041
		if self.hasBottle then -- 6042
			parts[#parts + 1] = "有瓶" -- 6043
		elseif self.bottleFly ~= nil then -- 6044
			parts[#parts + 1] = "瓶在飞" -- 6045
		else -- 6045
			parts[#parts + 1] = "空手" -- 6047
		end -- 6047
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6049
		if self.scavChase then -- 6050
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6051
		end -- 6051
		if self.passed then -- 6053
			parts[#parts + 1] = "已过通行线" -- 6054
		end -- 6054
		if self.paused then -- 6056
			parts[#parts + 1] = "已暂停" -- 6057
		end -- 6057
		return table.concat(parts, " · ") -- 6059
	end -- 6059
	local isChild = self.childMode -- 6062
	if isChild then -- 6063
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6064
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6065
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6066
	else -- 6066
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6068
		if p.rollT > 0 then -- 6069
			parts[#parts + 1] = "翻滚中" -- 6070
		end -- 6070
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6072
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6073
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6074
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6075
	end -- 6075
	if self.checkpoint >= 0 then -- 6077
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6078
	end -- 6078
	if self.paused then -- 6080
		parts[#parts + 1] = "已暂停" -- 6081
	end -- 6081
	return table.concat(parts, " · ") -- 6083
end -- 5951
function Play.prototype.aliveEnemies(self) -- 6087
	local n = 0 -- 6088
	local i = 0 -- 6089
	do -- 6089
		i = 0 -- 6090
		while i < #self.enemies do -- 6090
			if self.enemies[i + 1].alive then -- 6091
				n = n + 1 -- 6092
			end -- 6092
			i = i + 1 -- 6090
		end -- 6090
	end -- 6090
	return n -- 6095
end -- 6087
function Play.prototype.threatened(self) -- 6100
	do -- 6100
		local i = 0 -- 6101
		while i < #self.enemies do -- 6101
			local e = self.enemies[i + 1] -- 6102
			if e.alive and e.warnT > 0 then -- 6103
				return true -- 6104
			end -- 6104
			i = i + 1 -- 6101
		end -- 6101
	end -- 6101
	return false -- 6107
end -- 6100
function Play.prototype.gateSecondsLeft(self) -- 6110
	local ____temp_161 -- 6111
	if self.room.story == nil then -- 6111
		____temp_161 = nil -- 6111
	else -- 6111
		____temp_161 = self.room.story.gate -- 6111
	end -- 6111
	local g = ____temp_161 -- 6111
	if g == nil then -- 6112
		return 0 -- 6113
	end -- 6113
	return math.max( -- 6115
		0, -- 6115
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6115
	) -- 6115
end -- 6110
function Play.prototype.gateLabel(self) -- 6118
	if self.phase == "gate-idle" then -- 6119
		return "待就位" -- 6120
	end -- 6120
	if self.phase == "gate-hold" then -- 6122
		return "守点中" -- 6123
	end -- 6123
	if self.phase == "gate-send" then -- 6125
		return "送别" -- 6126
	end -- 6126
	if self.phase == "gate-farewell" then -- 6128
		return "嘱咐 " .. tostring(self.phaseTick) -- 6129
	end -- 6129
	if self.phase == "gate-count" then -- 6131
		return "数数 " .. tostring(self.countTick) -- 6132
	end -- 6132
	return "她走" -- 6134
end -- 6118
function Play.prototype.dogLabel(self) -- 6138
	if self.dogState == "ear" then -- 6139
		return "转耳" -- 6140
	end -- 6140
	if self.dogState == "chase" then -- 6142
		return "追" -- 6143
	end -- 6143
	if self.dogState == "sniff" then -- 6145
		return "停" -- 6146
	end -- 6146
	if self.dogState == "back" then -- 6148
		return "回线" -- 6149
	end -- 6149
	return "巡逻" -- 6151
end -- 6138
function Play.prototype.doorXOf(self) -- 6154
	local ____temp_162 -- 6155
	if self.room.story == nil then -- 6155
		____temp_162 = nil -- 6155
	else -- 6155
		____temp_162 = self.room.story.tower -- 6155
	end -- 6155
	local t = ____temp_162 -- 6155
	return t == nil and 0 or t.doorX -- 6156
end -- 6154
function Play.prototype.scavLabel(self) -- 6160
	if self.scavState == "chase" then -- 6161
		return "追" -- 6162
	end -- 6162
	if self.scavState == "turn" then -- 6164
		return "转头" -- 6165
	end -- 6165
	if self.scavState == "walk" then -- 6167
		return "赶来" -- 6168
	end -- 6168
	if self.scavState == "stall" then -- 6170
		return "停住" -- 6171
	end -- 6171
	if self.scavState == "back" then -- 6173
		return "回位" -- 6174
	end -- 6174
	return "巡逻" -- 6176
end -- 6160
function Play.prototype.hintText(self) -- 6180
	if self.paused then -- 6181
		return "Esc 继续 · R 重置" -- 6182
	end -- 6182
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6186
		if self:threatened() then -- 6187
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6188
		end -- 6188
		if self.coverHug then -- 6190
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6191
		end -- 6191
		if self.coverNear then -- 6193
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6194
		end -- 6194
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6196
	end -- 6196
	if self.flash ~= "" then -- 6198
		return self.flash -- 6199
	end -- 6199
	if self.room.key == "prologue" then -- 6201
		if self.phase == "prologue-wake" then -- 6202
			return "父亲在门外唤 · 小满睁眼" -- 6203
		end -- 6203
		if self.phase == "prologue-shadow" then -- 6205
			return "墙上两道人影 · 碗滚到脚边" -- 6206
		end -- 6206
		if self.phase == "prologue-escape" then -- 6208
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6209
		end -- 6209
		if self.phase == "prologue-hide" then -- 6211
			return "柜门合上 · 屏住呼吸" -- 6212
		end -- 6212
		if self.phase == "prologue-wait" then -- 6214
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6215
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6216
		end -- 6216
		if self.phase == "prologue-give" then -- 6218
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6219
		end -- 6219
		return "她跟着你了 · 两人一起走到门口 680" -- 6221
	end -- 6221
	if self.room.key == "street" then -- 6223
		if self:aliveEnemies() > 0 then -- 6224
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6225
		end -- 6225
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6227
	end -- 6227
	if self.room.key == "gate" then -- 6229
		local ____temp_163 -- 6230
		if self.room.story == nil then -- 6230
			____temp_163 = nil -- 6230
		else -- 6230
			____temp_163 = self.room.story.gate -- 6230
		end -- 6230
		local g = ____temp_163 -- 6230
		if g ~= nil then -- 6231
			if self.phase == "gate-idle" then -- 6232
				if self.gateNeedConfirm then -- 6233
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6234
				end -- 6234
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6236
			end -- 6236
			if self.phase == "gate-hold" then -- 6238
				if self.coveredFlash > 0 then -- 6239
					return "掩体挡下了这一枪 · 别露头" -- 6240
				end -- 6240
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6242
			end -- 6242
			if self.phase == "gate-send" then -- 6244
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6245
			end -- 6245
			if self.phase == "gate-farewell" then -- 6247
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6248
			end -- 6248
			if self.phase == "gate-count" then -- 6250
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6251
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6252
				end -- 6252
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6254
			end -- 6254
			return "她自己走 · 跟着出城门 1120" -- 6256
		end -- 6256
	end -- 6256
	if self.room.key == "forest" then -- 6259
		if self.dogState == "chase" then -- 6260
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6261
		end -- 6261
		if self.dogState == "ear" then -- 6263
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6264
		end -- 6264
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6266
	end -- 6266
	if self.room.key == "tower" then -- 6268
		if self.phase == "tower-wait" then -- 6269
			return "走到门前 445 点一次 E 敲两下" -- 6270
		end -- 6270
		if self.phase == "tower-knock" then -- 6272
			return "敲两下 · 等门开" -- 6273
		end -- 6273
		if self.phase == "tower-given" then -- 6275
			return "递交针套和纸条 · 看登记簿最后一行" -- 6276
		end -- 6276
		return "片尾 · 点 E 再玩一次，回到序章" -- 6278
	end -- 6278
	if self.room.key == "village" then -- 6280
		if self.bottleFly ~= nil then -- 6281
			return "等瓶子落地 · 触地才发声" -- 6282
		end -- 6282
		if self.hasBottle then -- 6284
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6285
		end -- 6285
		if self.passed then -- 6287
			return "右侧暗渠口 · 蹲下向后墙走" -- 6288
		end -- 6288
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6290
	end -- 6290
	if self.room.key == "outside" then -- 6292
		if self.focusCart then -- 6293
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6294
		end -- 6294
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6296
	end -- 6296
	if self.escort.state == "frozen" then -- 6298
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6299
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6300
		end -- 6300
		return "小满吓住了 · 走过去，靠近再点 E" -- 6302
	end -- 6302
	if self.escort.state == "calming" then -- 6304
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6305
	end -- 6305
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6307
end -- 6180
__TS__SetDescriptor( -- 6180
	Play.prototype, -- 6180
	"paused", -- 6180
	{ -- 6180
		get = function(self) -- 6180
			return self.isPaused -- 665
		end, -- 665
		set = function(self, value) -- 666
			self.isPaused = value -- 667
			if value then -- 668
				self.jumpBufT = 0 -- 668
			end -- 668
		end -- 668
	}, -- 668
	true -- 668
) -- 668
return ____exports -- 668
