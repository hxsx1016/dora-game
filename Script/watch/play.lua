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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 6301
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
function makeActor(room, index) -- 6301
	local sp = room.spawns -- 6302
	if index < 0 or index >= #sp then -- 6303
		return { -- 6304
			x = 0, -- 6304
			y = 0, -- 6304
			depth = 0, -- 6304
			depthSpeed = 0, -- 6304
			vx = 0, -- 6304
			vy = 0, -- 6304
			w = CHILD_W, -- 6304
			h = CHILD_H, -- 6304
			onGround = true, -- 6304
			facing = 1, -- 6304
			crouch = false, -- 6304
			rollT = 0, -- 6304
			covered = false, -- 6304
			alive = false -- 6304
		} -- 6304
	end -- 6304
	local s = sp[index + 1] -- 6306
	local child = s.h < SOLDIER_H -- 6307
	local ground = room.depth -- 6308
	local depth = ground == nil and 0 or math.max( -- 6309
		ground.min, -- 6309
		math.min(ground.max, s.depth or 0) -- 6309
	) -- 6309
	return { -- 6310
		x = s.x, -- 6311
		y = s.y, -- 6311
		depth = depth, -- 6311
		depthSpeed = 0, -- 6311
		vx = 0, -- 6311
		vy = 0, -- 6311
		w = child and CHILD_W or SOLDIER_W, -- 6312
		h = child and CHILD_H or SOLDIER_H, -- 6313
		onGround = true, -- 6314
		facing = 1, -- 6314
		crouch = false, -- 6314
		rollT = 0, -- 6314
		covered = false, -- 6314
		alive = true -- 6314
	} -- 6314
end -- 6314
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6319
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6320
end -- 6319
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6327
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6328
end -- 6327
function rayInterval(origin, direction, min, max) -- 6335
	if direction == 0 then -- 6336
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6337
	end -- 6337
	local a = (min - origin) / direction -- 6339
	local b = (max - origin) / direction -- 6340
	return { -- 6341
		min = math.min(a, b), -- 6341
		max = math.max(a, b) -- 6341
	} -- 6341
end -- 6341
function hitBox(ray, box) -- 6345
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6346
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6347
	local enter = math.max(0, x.min, y.min) -- 6348
	local leave = math.min(99999, x.max, y.max) -- 6349
	if box.depth ~= nil then -- 6350
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6351
		enter = math.max(enter, depth.min) -- 6352
		leave = math.min(leave, depth.max) -- 6353
	end -- 6353
	return leave >= enter and enter or -1 -- 6355
end -- 6355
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
function Play.prototype.____constructor(self, room, resume, run) -- 683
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
	self.handTicks = 0 -- 599
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 601
	self.handArmed = false -- 603
	self.handDone = false -- 605
	self.lineSaid = false -- 606
	self.tied = false -- 608
	self.pathDone = false -- 610
	self.carryOn = false -- 612
	self.escortDone = false -- 614
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 618
	self.escapeRemaining = 0 -- 620
	self.escapeRetryCount = 0 -- 622
	self.introTick = 0 -- 624
	self.reloadOpen = false -- 628
	self.reloadAnswerTicks = 0 -- 630
	self.reloadWorldTicks = 0 -- 632
	self.reloadPath = {RELOAD_START} -- 634
	self.reloadPendingEffect = "" -- 636
	self.reloadTryCount = 0 -- 638
	self.talentModalActive = false -- 641
	self.useEscortDeathSummary = false -- 642
	self.escortFailed = false -- 643
	self.escortFailedTicks = 0 -- 644
	self.escortSummary = nil -- 645
	self.fieldWedgeSeq = 0 -- 653
	self.coyoteT = 0 -- 656
	self.jumpBufT = 0 -- 657
	self.bufferedJumpReleased = false -- 658
	self.playerJumped = false -- 659
	self.jumpCutActive = false -- 660
	self.isPaused = false -- 662
	self.ticks = 0 -- 669
	self.view = {zoom = 1, ox = 0, oy = 0} -- 671
	self.ox = 0 -- 673
	self.aimX = 0 -- 675
	self.aimY = 0 -- 676
	self.viewW = 0 -- 678
	self.viewH = 0 -- 679
	self.ox = room.originX -- 685
	self.room = withOrigin(room) -- 686
	local wr = self.room -- 687
	self.run = run or createRun() -- 688
	self.inventory = self.run.inventory -- 689
	self.archive = self.run.archive -- 690
	local story = self.run.story -- 691
	local savedEq = story.equippedWeapon -- 692
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 693
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 694
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 695
		self.equippedWeapon = savedEq -- 696
	else -- 696
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 698
	end -- 698
	self.isCampaign = wr.campaign ~= nil -- 700
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 701
	self:buildWorld() -- 702
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 705
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 707
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 708
	local soloRoom = wr.key == "museum" -- 710
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 711
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 712
	self.player = makeActor(wr, playerIdx) -- 713
	self.partner = makeActor(wr, partnerIdx) -- 714
	self.phase = phaseOf(wr.key) -- 715
	if soloRoom then -- 716
		local mp = self.archive.museumPhase -- 718
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 719
	end -- 719
	if wr.story ~= nil then -- 724
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 725
	end -- 725
	self.cam.x = self.player.x -- 727
	self.cam.y = self.player.y + CAM_LOOK_UP -- 728
	self.cartAxle = wr.cart.startX -- 729
	self.escort = __TS__New( -- 730
		Escort, -- 730
		safeAnchorX(wr.marks) -- 730
	) -- 730
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 731
	if self.isCampaign then -- 732
		self:setupCampaign() -- 733
	else -- 733
		self:buildEnemies() -- 735
	end -- 735
	if resume ~= nil and resume.checkpoint > 0 then -- 738
		self.checkpoint = resume.checkpoint -- 739
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 740
			self.cartAxle = self.room.cart.endX -- 741
			self.cartDocked = true -- 742
			self.player.x = self.ox + 380 -- 745
			self.player.y = 0 -- 746
			self.player.vy = 0 -- 747
			self.player.onGround = true -- 748
			self.cam.x = self.player.x -- 749
			self.cam.y = self.player.y + CAM_LOOK_UP -- 750
		end -- 750
	end -- 750
	self:restoreStory() -- 753
end -- 683
function Play.prototype.towerEndReady(self) -- 547
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 548
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 549
end -- 547
function Play.prototype.recipeViews(self) -- 766
	local out = {} -- 767
	local i = 0 -- 768
	do -- 768
		i = 0 -- 769
		while i < #CRAFT_RECIPES do -- 769
			local r = CRAFT_RECIPES[i + 1] -- 770
			local cost = {} -- 771
			if r.cost.wood ~= nil then -- 772
				cost.wood = r.cost.wood -- 773
			end -- 773
			if r.cost.bell ~= nil then -- 775
				cost.bell = r.cost.bell -- 776
			end -- 776
			out[#out + 1] = { -- 778
				id = r.id, -- 779
				name = r.name, -- 780
				desc = r.desc, -- 781
				enhancedEffect = r.enhancedEffect, -- 782
				cost = cost, -- 783
				crafted = self.run.story.craftedWeapon == r.id -- 784
			} -- 784
			i = i + 1 -- 769
		end -- 769
	end -- 769
	if self.archive.artifactOwned then -- 788
		out[#out + 1] = { -- 789
			id = ARTIFACT_WEAPON_ID, -- 790
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 791
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 792
			enhancedEffect = "light", -- 793
			cost = {}, -- 794
			crafted = true -- 795
		} -- 795
	end -- 795
	return out -- 798
end -- 766
function Play.prototype.syncCraftBench(self) -- 802
	local view = self.craftBench -- 803
	local inv = self.run.inventory -- 804
	view.inventory = { -- 805
		wood = inv.wood, -- 805
		bell = inv.bell, -- 805
		scrap = inv.scrap, -- 805
		wedge = inv.wedge, -- 805
		ammo = inv.ammo -- 805
	} -- 805
	view.recipes = self:recipeViews() -- 806
	view.equippedWeapon = self.equippedWeapon -- 807
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 808
	if view.justCraftedTimer > 0 then -- 809
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 810
	end -- 810
end -- 802
function Play.prototype.inCraftBenchReach(self) -- 814
	local x = self.player.x - self.room.minX -- 815
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 816
end -- 814
function Play.prototype.openCraftBench(self) -- 820
	if self.room.key ~= "escort3" or self.craftBench.active then -- 821
		return -- 822
	end -- 822
	self.jumpBufT = 0 -- 824
	self.craftBench.active = true -- 825
	self.carryOn = false -- 826
	self.run.story.carry = false -- 827
	self.player.vx = 0 -- 828
	self.player.vy = 0 -- 829
	self.craftBench.justCraftedTimer = 0 -- 830
	self:syncCraftBench() -- 831
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 832
	self:log("开工台") -- 833
	self:emit( -- 834
		"benchOpen", -- 834
		{ -- 834
			recipes = __TS__ArrayMap( -- 835
				self.craftBench.recipes, -- 835
				function(____, r) return r.id end -- 835
			), -- 835
			inventory = self.craftBench.inventory, -- 836
			carry = self.carryOn -- 837
		} -- 837
	) -- 837
end -- 820
function Play.prototype.closeCraftBench(self) -- 842
	if not self.craftBench.active then -- 843
		return -- 844
	end -- 844
	self.craftBench.active = false -- 846
	self.craftBench.justCraftedTimer = 0 -- 847
	self.carryOn = true -- 848
	self.run.story.carry = true -- 849
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 850
	self:log("离站背起") -- 851
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 852
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 853
		self:triggerDeferredEscort3Draft() -- 854
	end -- 854
end -- 842
function Play.prototype.triggerDeferredEscort3Draft(self) -- 859
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 860
		return false -- 861
	end -- 861
	if self.run.story.talents == nil then -- 863
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 864
	end -- 864
	local st = self.run.story.talents -- 866
	if not st.deferred and st.room == "escort3" then -- 867
		return false -- 868
	end -- 868
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 870
	if self.useEscortDeathSummary and #st.offers > 0 then -- 871
		self.jumpBufT = 0 -- 872
		self.talentModalActive = true -- 873
	end -- 873
	self.sessionDirty = true -- 875
	return #st.offers > 0 -- 876
end -- 859
function Play.prototype.openTalentDraft(self) -- 880
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 881
		self.jumpBufT = 0 -- 882
		self.talentModalActive = true -- 883
	end -- 883
end -- 880
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 891
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 892
		return false -- 893
	end -- 893
	local recipe = findRecipe(recipeId) -- 895
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 896
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 897
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 898
		return false -- 899
	end -- 899
	local missing = missingMaterials(self.run.inventory, recipe) -- 901
	if #missing > 0 then -- 902
		self:flashSet( -- 903
			"缺料 · " .. table.concat(missing, " / "), -- 903
			1.6 -- 903
		) -- 903
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 904
		return false -- 905
	end -- 905
	payMaterials(self.run.inventory, recipe) -- 907
	self.handledCraftRequests[requestId] = true -- 908
	self.run.story.craftedWeapon = recipe.id -- 909
	self.run.story.equippedWeapon = recipe.id -- 910
	self.equippedWeapon = recipe.id -- 911
	self.sessionDirty = true -- 912
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 913
	self.craftBench.firstCraftDone = true -- 914
	self:syncCraftBench() -- 915
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 916
	self:log("改制 " .. recipe.id) -- 917
	self:emit("benchCraft", { -- 918
		recipeId = recipe.id, -- 919
		weapon = recipe.id, -- 920
		effect = recipe.enhancedEffect, -- 921
		wood = self.run.inventory.wood, -- 922
		bell = self.run.inventory.bell -- 923
	}) -- 923
	return true -- 925
end -- 891
function Play.prototype.equipWeapon(self, weaponId) -- 929
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 930
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 931
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 932
		return false -- 933
	end -- 933
	self.equippedWeapon = weaponId -- 935
	self.run.story.equippedWeapon = weaponId -- 936
	self.sessionDirty = true -- 937
	self:syncCraftBench() -- 938
	self:flashSet( -- 939
		"已装备 " .. weaponNameOf(weaponId), -- 939
		1 -- 939
	) -- 939
	self:emit("benchEquip", {weapon = weaponId}) -- 940
	return true -- 941
end -- 929
function Play.prototype.toggleArtifactWeapon(self) -- 945
	if not self.archive.artifactOwned or self.childMode then -- 946
		return false -- 947
	end -- 947
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 949
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 950
		return self:equipWeapon(fallback) -- 951
	end -- 951
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 953
end -- 945
function Play.prototype.exportSession(self) -- 957
	self:syncStory() -- 958
	local story = self.run.story -- 959
	local inv = self.run.inventory -- 960
	local taken = {} -- 961
	for k in pairs(self.run.taken) do -- 962
		if self.run.taken[k] == true then -- 963
			taken[#taken + 1] = k -- 964
		end -- 964
	end -- 964
	local segments = {} -- 967
	for k in pairs(story.segments) do -- 968
		if story.segments[k] == true then -- 969
			segments[#segments + 1] = k -- 970
		end -- 970
	end -- 970
	local props = {} -- 973
	for k in pairs(self.run.props) do -- 974
		local st = self.run.props[k] -- 975
		if st ~= nil then -- 976
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 977
		end -- 977
	end -- 977
	local talentRanks = {} -- 986
	if story.talents ~= nil then -- 987
		local ti = 0 -- 988
		do -- 988
			ti = 0 -- 989
			while ti < #ALL_TALENTS do -- 989
				local tid = ALL_TALENTS[ti + 1] -- 990
				local rk = story.talents.ranks[tid] or 0 -- 991
				if rk > 0 then -- 992
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 993
				end -- 993
				ti = ti + 1 -- 989
			end -- 989
		end -- 989
	end -- 989
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 999
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 1000
	local ____self_run_seed_6 = self.run.seed -- 1001
	local ____story_route_7 = story.route -- 1002
	local ____story_hp_8 = story.hp -- 1003
	local ____story_maxHp_9 = story.maxHp -- 1004
	local ____story_hpAtGate_10 = story.hpAtGate -- 1005
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1006
	local ____story_settled_12 = story.settled -- 1007
	local ____self_phase_13 = self.phase -- 1008
	local ____story_countTick_14 = story.countTick -- 1009
	local ____story_phaseTick_15 = story.phaseTick -- 1010
	local ____story_handTicks_16 = story.handTicks -- 1011
	local ____story_handDone_17 = story.handDone -- 1012
	local ____story_lineSaid_18 = story.lineSaid -- 1013
	local ____story_tied_19 = story.tied -- 1014
	local ____story_carry_20 = story.carry -- 1015
	local ____story_escortDone_21 = story.escortDone -- 1016
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1017
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1018
	local ____inv_wood_24 = inv.wood -- 1019
	local ____inv_bell_25 = inv.bell -- 1020
	local ____inv_scrap_26 = inv.scrap -- 1021
	local ____inv_wedge_27 = inv.wedge -- 1022
	local ____inv_ammo_28 = inv.ammo -- 1023
	local ____inv_shield_29 = inv.shield -- 1024
	local ____inv_pass_30 = inv.pass -- 1025
	local ____inv_quickbelt_31 = inv.quickbelt -- 1026
	local ____taken_32 = taken -- 1027
	local ____segments_33 = segments -- 1028
	local ____self_cartAxle_34 = self.cartAxle -- 1029
	local ____self_cartDocked_35 = self.cartDocked -- 1030
	local ____self_run_route_36 = self.run.route -- 1031
	local ____self_run_joined_37 = self.run.joined -- 1032
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1033
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1034
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1035
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1036
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1037
	local ____talentRanks_43 = talentRanks -- 1038
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1039
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1040
	local ____temp_0 -- 1041
	if story.talents ~= nil then -- 1041
		____temp_0 = story.talents.deferred -- 1041
	else -- 1041
		____temp_0 = false -- 1041
	end -- 1041
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1042
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1043
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1044
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1045
	local ____props_50 = props -- 1046
	local ____table_escortFailed_1 -- 1047
	if self.escortFailed then -- 1047
		____table_escortFailed_1 = nil -- 1047
	else -- 1047
		____table_escortFailed_1 = self.player.x -- 1047
	end -- 1047
	local ____table_escortFailed_2 -- 1048
	if self.escortFailed then -- 1048
		____table_escortFailed_2 = nil -- 1048
	else -- 1048
		____table_escortFailed_2 = self.player.y -- 1048
	end -- 1048
	local ____table_escortFailed_3 -- 1049
	if self.escortFailed then -- 1049
		____table_escortFailed_3 = nil -- 1049
	else -- 1049
		____table_escortFailed_3 = self.player.depth -- 1049
	end -- 1049
	return { -- 997
		roomKey = ____temp_4, -- 999
		checkpoint = ____temp_5, -- 1000
		seed = ____self_run_seed_6, -- 1001
		route = ____story_route_7, -- 1002
		hp = ____story_hp_8, -- 1003
		maxHp = ____story_maxHp_9, -- 1004
		hpAtGate = ____story_hpAtGate_10, -- 1005
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1006
		settled = ____story_settled_12, -- 1007
		phase = ____self_phase_13, -- 1008
		countTick = ____story_countTick_14, -- 1009
		phaseTick = ____story_phaseTick_15, -- 1010
		handTicks = ____story_handTicks_16, -- 1011
		handDone = ____story_handDone_17, -- 1012
		lineSaid = ____story_lineSaid_18, -- 1013
		tied = ____story_tied_19, -- 1014
		carry = ____story_carry_20, -- 1015
		escortDone = ____story_escortDone_21, -- 1016
		craftedWeapon = ____story_craftedWeapon_22, -- 1017
		equippedWeapon = ____self_equippedWeapon_23, -- 1018
		wood = ____inv_wood_24, -- 1019
		bell = ____inv_bell_25, -- 1020
		scrap = ____inv_scrap_26, -- 1021
		wedge = ____inv_wedge_27, -- 1022
		ammo = ____inv_ammo_28, -- 1023
		shield = ____inv_shield_29, -- 1024
		pass = ____inv_pass_30, -- 1025
		quickbelt = ____inv_quickbelt_31, -- 1026
		taken = ____taken_32, -- 1027
		segments = ____segments_33, -- 1028
		cartAxle = ____self_cartAxle_34, -- 1029
		cartDocked = ____self_cartDocked_35, -- 1030
		campaignRoute = ____self_run_route_36, -- 1031
		joined = ____self_run_joined_37, -- 1032
		c1Latch = ____self_run_c1Latch_38, -- 1033
		c2Latch = ____self_run_c2Latch_39, -- 1034
		talentSeed = ____temp_40, -- 1035
		talentRoom = ____temp_41, -- 1036
		talentOffers = ____temp_42, -- 1037
		talentRanks = ____talentRanks_43, -- 1038
		escortAttempt = ____temp_44, -- 1039
		escortVariant = ____temp_45, -- 1040
		talentDeferred = ____temp_0, -- 1041
		talentVitality = ____temp_46, -- 1042
		talentReload = ____temp_47, -- 1043
		talentGuard = ____temp_48, -- 1044
		talentCraft = ____temp_49, -- 1045
		props = ____props_50, -- 1046
		playerX = ____table_escortFailed_1, -- 1047
		playerY = ____table_escortFailed_2, -- 1048
		playerDepth = ____table_escortFailed_3, -- 1049
		gateTick = self.gateTick, -- 1050
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1051
			self.enemies, -- 1051
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1051
		) or nil, -- 1052
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1053
		gateFailCount = self.gateFailCount, -- 1054
		gateNeedConfirm = self.gateNeedConfirm, -- 1055
		hasBottle = self.hasBottle, -- 1056
		villagePassed = self.passed -- 1057
	} -- 1057
end -- 957
function Play.prototype.submitFeIntent(self, intent) -- 1065
	local kind = intent == nil and "" or intent.kind -- 1066
	if kind == "gateReunionHold" then -- 1067
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1068
			return false -- 1069
		end -- 1069
		local holding = intent.holding == true -- 1071
		self.intentGateReunionHold = holding -- 1072
		if not holding and self.phase == "gate-wait" then -- 1073
			if self.handTicks > 0 then -- 1074
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1075
			end -- 1075
			self.handTicks = 0 -- 1077
			self.handArmed = true -- 1078
		end -- 1078
		return true -- 1080
	end -- 1080
	if kind == "reloadOpen" then -- 1082
		local camp = self.room.campaign -- 1083
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1084
			return false -- 1085
		end -- 1085
		self:beginReload() -- 1087
		return self.reloadOpen -- 1088
	end -- 1088
	if kind == "reloadPathPreview" then -- 1090
		local path = intent.path -- 1091
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1092
	end -- 1092
	if kind == "reloadTapNode" then -- 1094
		local node = intent.node -- 1095
		if type(node) == "number" then -- 1096
			self:reloadTapNode(node) -- 1097
			return true -- 1098
		end -- 1098
		return false -- 1100
	end -- 1100
	if kind == "reloadPathCommit" then -- 1102
		local path = intent.path -- 1103
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1104
			local list = path -- 1105
			local i = 0 -- 1106
			do -- 1106
				i = 0 -- 1107
				while i < #list do -- 1107
					do -- 1107
						if i == 0 and list[i + 1] == RELOAD_START then -- 1108
							goto __continue87 -- 1109
						end -- 1109
						self:reloadTapNode(list[i + 1]) -- 1111
					end -- 1111
					::__continue87:: -- 1111
					i = i + 1 -- 1107
				end -- 1107
			end -- 1107
			return true -- 1113
		end -- 1113
		return false -- 1115
	end -- 1115
	if kind == "reloadCancel" then -- 1117
		self:closeReloadPuzzle() -- 1118
		return true -- 1119
	end -- 1119
	if kind == "reloadUseAmmo" then -- 1121
		return self:useAmmoPack() -- 1122
	end -- 1122
	if kind == "craftSubmit" then -- 1124
		local recipeId = intent.recipeId -- 1125
		local requestId = intent.requestId -- 1126
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1127
			return self:craftAtBench(recipeId, requestId) -- 1128
		end -- 1128
		return false -- 1130
	end -- 1130
	if kind == "craftEquip" then -- 1132
		local weaponId = intent.weaponId -- 1133
		if type(weaponId) == "string" then -- 1134
			return self:equipWeapon(weaponId) -- 1135
		end -- 1135
		return false -- 1137
	end -- 1137
	if kind == "craftClose" then -- 1139
		self:closeCraftBench() -- 1140
		return true -- 1141
	end -- 1141
	if kind == "chooseTalent" then -- 1143
		local slot = intent.slot -- 1144
		if type(slot) == "number" then -- 1145
			return self:chooseTalent(slot) -- 1146
		end -- 1146
		return false -- 1148
	end -- 1148
	if kind == "wellPick" then -- 1150
		return self:pickWell() -- 1151
	end -- 1151
	if kind == "museumInteract" then -- 1153
		local target = type(intent.target) == "string" and intent.target or "" -- 1154
		if target == "well_pickup" or target == "well" then -- 1155
			return self:pickWell() -- 1156
		end -- 1156
		if self.room.key ~= "museum" then -- 1158
			return false -- 1159
		end -- 1159
		return self:triggerMuseumIntent(target) -- 1161
	end -- 1161
	return false -- 1163
end -- 1065
function Play.prototype.triggerMuseumIntent(self, target) -- 1167
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1168
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1171
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1172
	if self.phase == "museum-cabinet" then -- 1173
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1174
			self.pendingMuseumIntentTarget = "cabinet" -- 1175
			return true -- 1176
		end -- 1176
	end -- 1176
	if self.phase == "museum-hall" then -- 1179
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1180
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1181
			return true -- 1182
		end -- 1182
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1184
			self.pendingMuseumIntentTarget = "hall" -- 1185
			return true -- 1186
		end -- 1186
	end -- 1186
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1189
		self.pendingMuseumIntentTarget = "lamp" -- 1192
		return true -- 1193
	end -- 1193
	if self.phase == "museum-return" then -- 1195
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1196
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1198
			return true -- 1199
		end -- 1199
	end -- 1199
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1202
		self.pendingMuseumIntentTarget = "done" -- 1203
		return true -- 1204
	end -- 1204
	return false -- 1206
end -- 1167
function Play.prototype.captureCheckpoint(self, id) -- 1210
	local inv = self.run.inventory -- 1211
	self.checkpointSnap = { -- 1212
		id = id, -- 1213
		wood = inv.wood, -- 1214
		bell = inv.bell, -- 1215
		scrap = inv.scrap, -- 1216
		wedge = inv.wedge, -- 1217
		ammo = inv.ammo, -- 1218
		shield = inv.shield, -- 1219
		pass = inv.pass, -- 1220
		quickbelt = inv.quickbelt, -- 1221
		crafted = self.run.story.craftedWeapon, -- 1222
		equipped = self.equippedWeapon, -- 1223
		carry = self.carryOn -- 1224
	} -- 1224
	self.run.story.cp = self.checkpointSnap -- 1226
end -- 1210
function Play.prototype.applyCheckpointSnap(self, id) -- 1230
	local snap = self.run.story.cp -- 1231
	if snap == nil or snap.id ~= id then -- 1232
		return false -- 1233
	end -- 1233
	self.checkpointSnap = snap -- 1235
	local inv = self.run.inventory -- 1236
	inv.wood = snap.wood -- 1237
	inv.bell = snap.bell -- 1238
	inv.scrap = snap.scrap -- 1239
	inv.wedge = snap.wedge -- 1240
	inv.ammo = snap.ammo -- 1241
	inv.shield = snap.shield -- 1242
	inv.pass = snap.pass -- 1243
	inv.quickbelt = snap.quickbelt -- 1244
	self.run.story.craftedWeapon = snap.crafted -- 1245
	self.equippedWeapon = snap.equipped -- 1246
	self.run.story.equippedWeapon = snap.equipped -- 1247
	self.carryOn = snap.carry -- 1248
	self.run.story.carry = snap.carry -- 1249
	self.craftBench.active = false -- 1250
	self:syncCraftBench() -- 1251
	return true -- 1252
end -- 1230
function Play.prototype.restoreStory(self) -- 1255
	local story = self.run.story -- 1256
	if story == nil then -- 1257
		return -- 1258
	end -- 1258
	if story.maxHp > 0 then -- 1260
		self.maxHp = story.maxHp -- 1261
		self.hp = math.max( -- 1262
			1, -- 1262
			math.min(story.hp, story.maxHp) -- 1262
		) -- 1262
	end -- 1262
	self.storyRoute = story.route -- 1264
	self.storySettled = story.settled -- 1265
	self.hpAtGate = story.hpAtGate -- 1266
	self.maxHpAtGate = story.maxHpAtGate -- 1267
	self.handDone = story.handDone -- 1268
	self.lineSaid = story.lineSaid -- 1269
	self.tied = story.handDone -- 1270
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1271
	self.museumReturn = story.museumReturn -- 1272
	story.museumReturn = false -- 1273
	self.escortDone = story.escortDone -- 1274
	self:syncCraftBench() -- 1275
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1276
		self.cartAxle = self.room.cart.endX -- 1277
		self.cartDocked = true -- 1278
	end -- 1278
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1280
	self.waterSeen = story.segments.water_lantern == true -- 1282
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1284
		self:applyCheckpointSnap(self.checkpoint) -- 1285
	end -- 1285
	if self.room.key == "gatepath" and self.carryOn then -- 1288
		self.phase = "gatepath-carry" -- 1289
		self.pathDone = true -- 1290
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1291
	end -- 1291
	if self.room.key == "tower" and story.route == "soldier" then -- 1294
		self.carryOn = false -- 1295
		self.run.story.carry = false -- 1296
		self.player.w = SOLDIER_W -- 1297
		self.player.h = SOLDIER_H -- 1298
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1299
		self.partner = { -- 1300
			x = math.max(self.ox + 408, self.player.x - 24), -- 1301
			y = 0, -- 1302
			depth = 0, -- 1303
			depthSpeed = 0, -- 1304
			vx = 0, -- 1305
			vy = 0, -- 1306
			w = CHILD_W, -- 1307
			h = CHILD_H, -- 1308
			onGround = true, -- 1309
			facing = 1, -- 1310
			crouch = false, -- 1311
			rollT = 0, -- 1312
			covered = false, -- 1313
			alive = true -- 1314
		} -- 1314
	end -- 1314
	if self.room.key == "tower" then -- 1318
		if story.segments.tower_door == true then -- 1319
			self:openTowerDoor() -- 1320
		end -- 1320
		self.towerHanded = story.segments.tower_handover == true -- 1322
		self.deskHold = 0 -- 1323
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1324
			self.phase = story.phase -- 1325
			self.phaseTick = story.phaseTick -- 1326
			if story.phase == "tower-knock" then -- 1327
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1328
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1329
				self:writeTowerNames() -- 1330
			end -- 1330
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1332
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1333
				self.player.y = 0 -- 1334
				if story.route == "soldier" and self.partner.alive then -- 1335
					self.partner.x = self.player.x - 28 -- 1336
					self.partner.y = 0 -- 1337
					self.partner.facing = 1 -- 1338
				end -- 1338
			end -- 1338
		end -- 1338
	end -- 1338
	if self.room.key == "prologue" then -- 1344
		local ph = story.phase -- 1345
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1346
			self.phase = ph -- 1347
			self.phaseTick = story.phaseTick -- 1348
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1349
			self.player.y = 0 -- 1350
			self.player.depth = 0 -- 1351
			self.player.vx = 0 -- 1352
			self.partner.x = self.ox + 300 -- 1353
			self.partner.y = 0 -- 1354
			self.partner.depth = 0 -- 1355
			self.partner.vx = 0 -- 1356
			self.partner.alive = true -- 1357
			if ph == "prologue-follow" then -- 1358
				self.partner.crouch = false -- 1359
				self.partner.h = CHILD_H -- 1360
			else -- 1360
				self.partner.crouch = true -- 1362
				self.partner.h = CHILD_CROUCH_H -- 1363
			end -- 1363
			self.cam.x = self.player.x -- 1365
		end -- 1365
		return -- 1367
	end -- 1367
	if self.room.key ~= "gate" then -- 1369
		return -- 1370
	end -- 1370
	local ____temp_51 -- 1372
	if self.room.story == nil then -- 1372
		____temp_51 = nil -- 1372
	else -- 1372
		____temp_51 = self.room.story.gate -- 1372
	end -- 1372
	local g = ____temp_51 -- 1372
	if g == nil then -- 1373
		return -- 1374
	end -- 1374
	if story.phase == "gate-send" then -- 1377
		self.phase = "gate-send" -- 1378
		self.gateTick = g.holdTicks -- 1379
		self.gateSpawned = #GATE_WAVE_MARKS -- 1380
		self.enemies = {} -- 1381
		self.player.x = self.ox + g.doorX - 40 -- 1382
		self.player.y = 0 -- 1383
		self.player.depth = 0 -- 1384
		self.player.vx = 0 -- 1385
		self.player.vy = 0 -- 1386
		self.player.onGround = true -- 1387
		self.partner.x = self.ox + g.waitX -- 1388
		self.partner.y = 0 -- 1389
		self.partner.depth = 0 -- 1390
		self.partner.alive = true -- 1391
		self.cam.x = self.player.x -- 1392
		self.handTicks = 0 -- 1393
		self.handArmed = false -- 1394
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1395
		return -- 1396
	end -- 1396
	if not story.settled then -- 1398
		return -- 1399
	end -- 1399
	self.gateTick = g.holdTicks -- 1402
	self.gateSpawned = #GATE_WAVE_MARKS -- 1403
	self.enemies = {} -- 1404
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1405
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1406
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1407
		self:swapToChild(g.doorX + 30) -- 1408
		self.countPrevMove = 0 -- 1409
		self.countArmed = false -- 1410
		return -- 1411
	end -- 1411
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1413
		self.phase = story.phase -- 1414
		self.countTick = ____exports.GATE_COUNT_END -- 1415
		self.phaseTick = story.phaseTick -- 1416
		self:swapToChild(g.doorX + 30) -- 1417
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1418
			0, -- 1418
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1418
		) -- 1418
		self.handArmed = false -- 1419
	end -- 1419
end -- 1255
function Play.prototype.buildWorld(self) -- 1424
	local room = self.room -- 1425
	self.boxes = {} -- 1426
	self.floors = {} -- 1427
	local i = 0 -- 1428
	do -- 1428
		i = 0 -- 1429
		while i < #room.floors do -- 1429
			local f = room.floors[i + 1] -- 1430
			local ____self_floors_52 = self.floors -- 1431
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1431
			i = i + 1 -- 1429
		end -- 1429
	end -- 1429
	do -- 1429
		i = 0 -- 1433
		while i < #room.solids do -- 1433
			local s = room.solids[i + 1] -- 1434
			if not s.decorative then -- 1435
				local ____self_boxes_64 = self.boxes -- 1440
				local ____s_x_55 = s.x -- 1441
				local ____temp_56 = s.x + s.w -- 1441
				local ____s_y_57 = s.y -- 1441
				local ____temp_58 = s.y + s.h -- 1441
				local ____temp_53 -- 1442
				if room.depth == nil then -- 1442
					____temp_53 = nil -- 1442
				else -- 1442
					____temp_53 = s.depth -- 1442
				end -- 1442
				local ____temp_59 = s.passable == true -- 1443
				local ____s_label_60 = s.label -- 1443
				local ____s_id_61 = s.id -- 1444
				local ____temp_62 = s.soft == true -- 1444
				local ____temp_63 = s.hidden == true -- 1444
				local ____temp_54 -- 1445
				if s.breakable == nil then -- 1445
					____temp_54 = nil -- 1445
				else -- 1445
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1445
				end -- 1445
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1440
					x0 = ____s_x_55, -- 1441
					x1 = ____temp_56, -- 1441
					y0 = ____s_y_57, -- 1441
					y1 = ____temp_58, -- 1441
					depth = ____temp_53, -- 1442
					passable = ____temp_59, -- 1443
					label = ____s_label_60, -- 1443
					id = ____s_id_61, -- 1444
					soft = ____temp_62, -- 1444
					hidden = ____temp_63, -- 1444
					breakable = ____temp_54, -- 1445
					interact = s.interact -- 1446
				} -- 1446
			end -- 1446
			i = i + 1 -- 1433
		end -- 1433
	end -- 1433
	local arch = room.arch -- 1450
	if arch.h > 0 then -- 1451
		local bottom = arch.y + arch.h -- 1452
		local ____self_boxes_65 = self.boxes -- 1453
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1453
			x0 = arch.x0, -- 1453
			x1 = arch.x1, -- 1453
			y0 = bottom, -- 1453
			y1 = bottom + (arch.thickness or 1), -- 1453
			depth = room.depth, -- 1454
			label = arch.label -- 1454
		} -- 1454
	end -- 1454
	do -- 1454
		i = 0 -- 1456
		while i < #room.stairs do -- 1456
			local st = room.stairs[i + 1] -- 1457
			local n = st.steps + 1 -- 1458
			local stepW = (st.x1 - st.x0) / n -- 1459
			local k = 0 -- 1460
			do -- 1460
				k = 0 -- 1461
				while k < n do -- 1461
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1462
					local x0 = st.x0 + stepW * k -- 1463
					local ____self_boxes_69 = self.boxes -- 1466
					local ____temp_67 = x0 + stepW -- 1467
					local ____temp_68 = -8 -- 1467
					local ____temp_66 -- 1468
					if room.depth == nil then -- 1468
						____temp_66 = nil -- 1468
					else -- 1468
						____temp_66 = st.depth -- 1468
					end -- 1468
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1466
						x0 = x0, -- 1467
						x1 = ____temp_67, -- 1467
						y0 = ____temp_68, -- 1467
						y1 = y, -- 1467
						depth = ____temp_66, -- 1468
						passable = true, -- 1469
						crouchStep = st.crouchStep -- 1469
					} -- 1469
					k = k + 1 -- 1461
				end -- 1461
			end -- 1461
			i = i + 1 -- 1456
		end -- 1456
	end -- 1456
end -- 1424
function Play.prototype.setupCampaign(self) -- 1479
	local wr = self.room -- 1480
	local c = wr.campaign -- 1481
	if c == nil then -- 1482
		return -- 1483
	end -- 1483
	self.roomStartTick = self.run.ticks -- 1485
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1486
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1488
		self.run.joined = true -- 1490
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1491
		local ____self_run_74 = self.run -- 1493
		local ____temp_73 -- 1493
		if wr.key == "s2-drygoods" then -- 1493
			local ____temp_72 = self.run.route ~= "drygoods" -- 1494
			if not ____temp_72 then -- 1494
				local ____opt_70 = self.run.props.s2_board -- 1494
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1494
			end -- 1494
			____temp_73 = ____temp_72 -- 1494
		else -- 1494
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1495
		end -- 1495
		____self_run_74.joined = ____temp_73 -- 1493
	end -- 1493
	local x = wr.minX + 60 -- 1497
	local y = 0 -- 1498
	local depth = 0 -- 1499
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1500
		x = wr.minX + 210 -- 1501
		depth = -32 -- 1502
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1503
		x = wr.minX + 40 -- 1504
		y = 32 -- 1505
		depth = 32 -- 1506
	end -- 1506
	self.player = { -- 1508
		x = x, -- 1509
		y = y, -- 1509
		depth = depth, -- 1509
		depthSpeed = 0, -- 1509
		vx = 0, -- 1509
		vy = 0, -- 1509
		w = SOLDIER_W, -- 1510
		h = SOLDIER_H, -- 1510
		onGround = y <= 0, -- 1510
		facing = 1, -- 1510
		crouch = false, -- 1510
		rollT = 0, -- 1510
		covered = false, -- 1510
		alive = true -- 1510
	} -- 1510
	self.coyoteT = 0 -- 1512
	self.jumpBufT = 0 -- 1513
	self.playerJumped = false -- 1514
	self.jumpCutActive = false -- 1515
	self.partner = { -- 1516
		x = x + 60, -- 1517
		y = y, -- 1517
		depth = depth, -- 1517
		depthSpeed = 0, -- 1517
		vx = 0, -- 1517
		vy = 0, -- 1517
		w = CHILD_W, -- 1518
		h = CHILD_H, -- 1518
		onGround = y <= 0, -- 1518
		facing = 1, -- 1518
		crouch = false, -- 1518
		rollT = 0, -- 1518
		covered = false, -- 1518
		alive = true -- 1518
	} -- 1518
	self.cam.x = x -- 1520
	self.cam.y = y + CAM_LOOK_UP -- 1521
	self.phase = "run" -- 1522
	self.hp = self.maxHp -- 1523
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1524
		if self.run.story.talents == nil then -- 1525
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1526
		end -- 1526
		local st = self.run.story.talents -- 1528
		local variants = ESCORT_VARIANTS[wr.key] -- 1529
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1530
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1531
		else -- 1531
			st.variant = 0 -- 1533
		end -- 1533
		if wr.key == "escort3" then -- 1537
			if st.room ~= "escort3" then -- 1538
				st.room = "escort3" -- 1539
				st.deferred = true -- 1540
				st.offers = {} -- 1541
			end -- 1541
		else -- 1541
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1544
		end -- 1544
	end -- 1544
	self:buildEnemies() -- 1547
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1548
	local i = 0 -- 1549
	do -- 1549
		i = 0 -- 1550
		while i < #self.boxes do -- 1550
			do -- 1550
				local b = self.boxes[i + 1] -- 1551
				if b.id == nil then -- 1552
					goto __continue164 -- 1553
				end -- 1553
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1556
					b.broken = true -- 1557
					goto __continue164 -- 1558
				end -- 1558
				local st = self.run.props[b.id] -- 1560
				if st ~= nil then -- 1561
					b.broken = st.broken -- 1562
					local ____temp_75 -- 1563
					if b.breakable == nil then -- 1563
						____temp_75 = nil -- 1563
					else -- 1563
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1563
					end -- 1563
					b.breakable = ____temp_75 -- 1563
					b.hidden = b.hidden == true and st.revealed ~= true -- 1564
					if b.hidden then -- 1565
						b.broken = true -- 1566
					end -- 1566
				elseif b.hidden == true then -- 1568
					b.broken = true -- 1570
				end -- 1570
			end -- 1570
			::__continue164:: -- 1570
			i = i + 1 -- 1550
		end -- 1550
	end -- 1550
	if wr.cart.bodyW > 0 then -- 1573
		self.cartAxle = wr.cart.startX -- 1574
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1575
			self.cartAxle = wr.cart.endX -- 1576
			self.cartDocked = true -- 1577
		end -- 1577
	end -- 1577
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1580
end -- 1479
function Play.prototype.log(self, line) -- 1583
	local ____self_run_log_76 = self.run.log -- 1584
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1584
	if #self.run.log > 120 then -- 1585
		table.remove(self.run.log, 1) -- 1586
	end -- 1586
end -- 1583
function Play.prototype.buildEnemies(self) -- 1590
	self.enemies = {} -- 1591
	if self.isCampaign then -- 1592
		local variants = ESCORT_VARIANTS[self.room.key] -- 1593
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1594
		local ____useVariant_80 -- 1599
		if useVariant then -- 1599
			local ____temp_79 = #variants - 1 -- 1600
			local ____opt_77 = self.run.story.talents -- 1600
			____useVariant_80 = math.max( -- 1600
				0, -- 1600
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1600
			) -- 1600
		else -- 1600
			____useVariant_80 = 0 -- 1601
		end -- 1601
		local vIdx = ____useVariant_80 -- 1599
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1602
		local i = 0 -- 1603
		do -- 1603
			i = 0 -- 1604
			while i < #spawnList do -- 1604
				local sp = spawnList[i + 1] -- 1605
				local kind = sp.kind or "gunner" -- 1606
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1607
				local sx = useVariant and self.ox + sp.x or sp.x -- 1608
				local ____self_enemies_81 = self.enemies -- 1609
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1609
					x = sx, -- 1610
					y = sp.y, -- 1610
					depth = sp.depth, -- 1610
					w = 26, -- 1610
					h = sp.h, -- 1610
					alive = true, -- 1610
					hitT = 0, -- 1610
					warnT = 0, -- 1610
					fireCd = 40, -- 1610
					kind = kind, -- 1611
					shieldHp = hp, -- 1611
					shieldHpMax = hp, -- 1611
					drop = sp.drop or "none", -- 1611
					homeX = sx, -- 1612
					swingT = 0, -- 1612
					awake = false, -- 1612
					squad = i -- 1612
				} -- 1612
				i = i + 1 -- 1604
			end -- 1604
		end -- 1604
		return -- 1615
	end -- 1615
	if self.room.key == "checkpoint" then -- 1617
		local ____self_enemies_82 = self.enemies -- 1618
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1618
			x = self.ox + 430, -- 1618
			y = 0, -- 1618
			w = 26, -- 1618
			h = 84, -- 1618
			alive = true, -- 1618
			hitT = 0, -- 1618
			warnT = 0, -- 1618
			fireCd = 0 -- 1618
		} -- 1618
		local ____self_enemies_83 = self.enemies -- 1619
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1619
			x = self.ox + 505, -- 1619
			y = 0, -- 1619
			w = 26, -- 1619
			h = 84, -- 1619
			alive = true, -- 1619
			hitT = 0, -- 1619
			warnT = 0, -- 1619
			fireCd = 0 -- 1619
		} -- 1619
		return -- 1620
	end -- 1620
	if self.room.key == "street" then -- 1622
		local ____self_enemies_84 = self.enemies -- 1624
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1624
			x = self.ox + 340, -- 1624
			y = 0, -- 1624
			w = 26, -- 1624
			h = 84, -- 1624
			alive = true, -- 1624
			hitT = 0, -- 1624
			warnT = 0, -- 1624
			fireCd = 0 -- 1624
		} -- 1624
		local ____self_enemies_85 = self.enemies -- 1625
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1625
			x = self.ox + 560, -- 1625
			y = 0, -- 1625
			w = 26, -- 1625
			h = 84, -- 1625
			alive = true, -- 1625
			hitT = 0, -- 1625
			warnT = 0, -- 1625
			fireCd = 0 -- 1625
		} -- 1625
	end -- 1625
end -- 1590
function Play.prototype.emit(self, name, data) -- 1631
	local ____self_events_86 = self.events -- 1632
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1632
	self.eventSeq = self.eventSeq + 1 -- 1633
	if #self.events > 256 then -- 1634
		table.remove(self.events, 1) -- 1635
	end -- 1635
end -- 1631
function Play.prototype.drainEvents(self) -- 1643
	local out = self.events -- 1644
	self.events = {} -- 1645
	return out -- 1646
end -- 1643
function Play.prototype.adoptEvents(self, events) -- 1655
	if #events == 0 then -- 1656
		return -- 1657
	end -- 1657
	local keep = {} -- 1659
	local i = 0 -- 1660
	do -- 1660
		i = 0 -- 1661
		while i < #events do -- 1661
			do -- 1661
				local e = events[i + 1] -- 1662
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1663
					goto __continue186 -- 1664
				end -- 1664
				keep[#keep + 1] = e -- 1666
			end -- 1666
			::__continue186:: -- 1666
			i = i + 1 -- 1661
		end -- 1661
	end -- 1661
	if #keep == 0 then -- 1668
		return -- 1669
	end -- 1669
	self.events = __TS__ArrayConcat(keep, self.events) -- 1671
	do -- 1671
		i = 0 -- 1672
		while i < #self.events do -- 1672
			self.events[i + 1].seq = i -- 1673
			i = i + 1 -- 1672
		end -- 1672
	end -- 1672
	self.eventSeq = #self.events -- 1675
end -- 1655
function Play.prototype.talentRank(self, talent) -- 1678
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1679
		return self.run.story.talents.ranks[talent] or 0 -- 1680
	end -- 1680
	return 0 -- 1682
end -- 1678
function Play.prototype.reloadNeedTicks(self) -- 1686
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1687
end -- 1686
function Play.prototype.getStoryTalentOffers(self) -- 1691
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1692
		return {} -- 1693
	end -- 1693
	local st = self.run.story.talents -- 1695
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1696
end -- 1691
function Play.prototype.getStoryTalentRanks(self) -- 1700
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1701
		return nil -- 1702
	end -- 1702
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1704
end -- 1700
function Play.prototype.getEscortAttempt(self) -- 1708
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1709
end -- 1708
function Play.prototype.chooseTalent(self, slot) -- 1712
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1713
		return false -- 1714
	end -- 1714
	local st = self.run.story.talents -- 1716
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1717
	if st == nil or talent == nil then -- 1718
		return false -- 1719
	end -- 1719
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1721
	st.offers = {} -- 1722
	self.talentModalActive = false -- 1723
	local extraMsg = "" -- 1724
	if talent == "vitality" then -- 1725
		self.maxHp = self.maxHp + 1 -- 1726
		self.hp = self.hp + 1 -- 1727
		self.run.story.maxHp = self.maxHp -- 1728
		self.run.story.hp = self.hp -- 1729
	elseif talent == "salvage" then -- 1730
		local inv = self.run.inventory -- 1731
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1732
			inv.wood = inv.wood + 1 -- 1733
			extraMsg = " · 得木纹筹×1" -- 1734
		else -- 1734
			inv.bell = inv.bell + 1 -- 1736
			extraMsg = " · 得铃纹筹×1" -- 1737
		end -- 1737
		self:syncCraftBench() -- 1739
	end -- 1739
	self.sessionDirty = true -- 1741
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1742
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1743
	return true -- 1744
end -- 1712
function Play.prototype.beginReload(self) -- 1751
	self.reloadT = self:reloadTicks() -- 1752
	local camp = self.room.campaign -- 1753
	if camp ~= nil and camp.reloadPuzzle == true then -- 1754
		self:openReloadPuzzle() -- 1755
	end -- 1755
end -- 1751
function Play.prototype.openReloadPuzzle(self) -- 1760
	self.jumpBufT = 0 -- 1761
	self.reloadOpen = true -- 1762
	self.reloadAnswerTicks = 0 -- 1763
	self.reloadWorldTicks = 0 -- 1764
	self.reloadPath = {RELOAD_START} -- 1765
	self.reloadPendingEffect = "" -- 1766
	self.reloadTryCount = self.reloadTryCount + 1 -- 1767
	self:emit( -- 1768
		"reloadOpen", -- 1768
		{ -- 1768
			tryCount = self.reloadTryCount, -- 1768
			needTicks = self:reloadNeedTicks() -- 1768
		} -- 1768
	) -- 1768
end -- 1760
function Play.prototype.closeReloadPuzzle(self) -- 1772
	self.reloadOpen = false -- 1773
	self.reloadAnswerTicks = 0 -- 1774
	self.reloadWorldTicks = 0 -- 1775
	self.reloadPath = {RELOAD_START} -- 1776
	self.reloadPendingEffect = "" -- 1777
end -- 1772
function Play.prototype.reloadTapNode(self, node) -- 1784
	if not self.reloadOpen then -- 1785
		return -- 1786
	end -- 1786
	local path = self.reloadPath -- 1788
	local last = path[#path] -- 1789
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1790
		self.reloadPath = {RELOAD_START} -- 1791
		self:emit("reloadInvalid", {node = node, at = last}) -- 1792
		return -- 1793
	end -- 1793
	path[#path + 1] = node -- 1795
	if node ~= RELOAD_TARGET then -- 1796
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1797
		return -- 1798
	end -- 1798
	if not reloadPathValid(path) then -- 1800
		self.reloadPath = {RELOAD_START} -- 1801
		self:emit("reloadInvalid", {node = node, at = last}) -- 1802
		return -- 1803
	end -- 1803
	self.reloadPendingEffect = reloadEffectOf(path) -- 1805
	self.reloadOpen = false -- 1806
	self.reloadT = 0 -- 1807
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1808
	self:flashSet( -- 1811
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1811
		1.4 -- 1811
	) -- 1811
end -- 1784
function Play.prototype.consumeReloadEffect(self) -- 1815
	local e = self.reloadPendingEffect -- 1816
	if e ~= "" then -- 1817
		self.reloadPendingEffect = "" -- 1818
	end -- 1818
	return e -- 1820
end -- 1815
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1827
	if count == nil then -- 1827
		count = 1 -- 1827
	end -- 1827
	if delayTicks == nil then -- 1827
		delayTicks = 60 -- 1827
	end -- 1827
	local best = -1 -- 1828
	local bestD = 1000000000 -- 1829
	local i = 0 -- 1830
	local woken = {} -- 1831
	local n = 0 -- 1832
	while n < count do -- 1833
		best = -1 -- 1834
		bestD = 1000000000 -- 1835
		do -- 1835
			i = 0 -- 1836
			while i < #self.enemies do -- 1836
				do -- 1836
					if woken[i] == true then -- 1837
						goto __continue220 -- 1838
					end -- 1838
					local e = self.enemies[i + 1] -- 1840
					if not e.alive then -- 1841
						goto __continue220 -- 1842
					end -- 1842
					local d = math.abs(e.x - from.x) -- 1844
					if d < bestD then -- 1845
						bestD = d -- 1846
						best = i -- 1847
					end -- 1847
				end -- 1847
				::__continue220:: -- 1847
				i = i + 1 -- 1836
			end -- 1836
		end -- 1836
		if best < 0 then -- 1850
			break -- 1851
		end -- 1851
		woken[best] = true -- 1853
		local e = self.enemies[best + 1] -- 1854
		e.awake = true -- 1855
		e.warnT = 0 -- 1856
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1857
		n = n + 1 -- 1858
	end -- 1858
	if n == 0 then -- 1860
		return -- 1861
	end -- 1861
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1863
end -- 1827
function Play.prototype.reloadTicks(self) -- 1866
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1867
end -- 1866
function Play.prototype.update(self, dt, input) -- 1870
	self:syncCraftBench() -- 1871
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1872
		self:closeCraftBench() -- 1873
		return -- 1874
	end -- 1874
	if input.pause.pressed then -- 1876
		self.paused = not self.paused -- 1877
	end -- 1877
	if self.flashT > 0 then -- 1879
		self.flashT = self.flashT - dt -- 1880
		if self.flashT <= 0 then -- 1881
			self.flash = "" -- 1882
		end -- 1882
	end -- 1882
	if self.traceT > 0 then -- 1885
		self.traceT = self.traceT - dt -- 1886
		if self.traceT <= 0 then -- 1887
			self.trace = nil -- 1888
		end -- 1888
	end -- 1888
	if self.paused then -- 1891
		self:updateCamera(dt) -- 1892
		return -- 1893
	end -- 1893
	if self.escortFailed then -- 1896
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1897
		self:updateCamera(dt) -- 1898
		return -- 1899
	end -- 1899
	if self.craftBench.active then -- 1903
		self:updateCamera(dt) -- 1904
		return -- 1905
	end -- 1905
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1908
		self:updateCamera(dt) -- 1909
		return -- 1910
	end -- 1910
	if self.reloadOpen then -- 1915
		local needTicks = self:reloadNeedTicks() -- 1916
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1917
		if self.reloadAnswerTicks > needTicks then -- 1918
			self.reloadOpen = false -- 1919
			self.reloadPendingEffect = "" -- 1920
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1921
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1922
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1923
			self:updateCamera(dt) -- 1924
			return -- 1925
		else -- 1925
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1927
		end -- 1927
	end -- 1927
	self.ticks = self.ticks + 1 -- 1931
	if self.invulnT > 0 then -- 1934
		self.invulnT = self.invulnT - 1 -- 1935
	end -- 1935
	if self.isCampaign then -- 1937
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1938
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1938
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1939
	end -- 1939
	local p = self.player -- 1941
	self:stepPlayer(p, dt, input) -- 1942
	self:refreshCover(p, input) -- 1944
	if self.carryOn then -- 1945
		self:carryPose() -- 1946
	end -- 1946
	if self.isCampaign then -- 1948
		self:stepCampaign(dt, input) -- 1949
		if not self.carryOn then -- 1950
			self:stepCampaignPartner(dt) -- 1951
		end -- 1951
	end -- 1951
	self:stepEnemies(dt, input) -- 1956
	if not self.isCampaign then -- 1957
		self:stepStory(dt, input) -- 1958
		self:stepEscort(dt, input) -- 1959
		self:stepVillage(dt, input) -- 1960
		self:stepChase(dt, input) -- 1961
		self:stepInteract(dt, input) -- 1962
	end -- 1962
	self:updateGate() -- 1964
	self:updateCamera(dt) -- 1965
	self:syncStory() -- 1967
end -- 1870
function Play.prototype.isEnemyLineClear(self, index) -- 1971
	local e = self.enemies[index + 1] -- 1972
	if e == nil or not e.alive then -- 1973
		return false -- 1974
	end -- 1974
	if self.reloadPendingEffect == "light" then -- 1976
		return true -- 1977
	end -- 1977
	local a = self.player -- 1979
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 1980
	local muzzleY = a.y + a.h * 0.72 -- 1981
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 1982
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 1983
	local tx = e.x -- 1984
	local tyWorld = e.y + e.h * (isShield and 0.88 or 0.6) -- 1985
	local targetDepth = e.depth or 0 -- 1986
	local ty = tyWorld + targetDepth * DEPTH_Y_SCALE -- 1987
	local dx = tx - ox -- 1988
	local dy = ty - oy -- 1989
	local dist = math.sqrt(dx * dx + dy * dy) -- 1990
	if dist < 1 then -- 1991
		return true -- 1992
	end -- 1992
	local ndx = dx / dist -- 1994
	local ndy = dy / dist -- 1995
	local dDepth = (targetDepth - a.depth) / dist -- 1996
	local solid = self:raycastSolid({ -- 1997
		x = ox, -- 1998
		y = muzzleY, -- 1999
		dx = ndx, -- 2000
		dy = ndy - dDepth * DEPTH_Y_SCALE, -- 2001
		depth = a.depth, -- 2002
		dDepth = dDepth -- 2003
	}) -- 2003
	return solid.t < 0 or solid.t >= dist - 8 -- 2005
end -- 1971
function Play.prototype.isUnderLowCeiling(self) -- 2009
	return self.childMode and self:needsCrouch(self.player) -- 2010
end -- 2009
function Play.prototype.canUseAmmoPack(self) -- 2014
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2015
end -- 2014
function Play.prototype.useAmmoPack(self) -- 2020
	if not self:canUseAmmoPack() then -- 2021
		return false -- 2022
	end -- 2022
	local inv = self.run.inventory -- 2024
	self.reloadT = 0 -- 2025
	self:closeReloadPuzzle() -- 2026
	inv.ammo = inv.ammo - 1 -- 2027
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2028
	self:log("用备用弹包") -- 2029
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2030
	return true -- 2031
end -- 2020
function Play.prototype.needsCrouch(self, a) -- 2035
	for ____, box in ipairs(self.boxes) do -- 2036
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2037
			return true -- 2041
		end -- 2041
	end -- 2041
	return false -- 2044
end -- 2035
function Play.prototype.coverAt(self, a) -- 2051
	local best = nil -- 2052
	local bestGap = 24 -- 2053
	local half = a.w / 2 -- 2054
	local i = 0 -- 2055
	do -- 2055
		i = 0 -- 2056
		while i < #self.boxes do -- 2056
			do -- 2056
				local b = self.boxes[i + 1] -- 2057
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2058
					goto __continue262 -- 2059
				end -- 2059
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2061
					goto __continue262 -- 2062
				end -- 2062
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2064
				if gap < bestGap then -- 2065
					bestGap = gap -- 2066
					best = b -- 2067
				end -- 2067
			end -- 2067
			::__continue262:: -- 2067
			i = i + 1 -- 2056
		end -- 2056
	end -- 2056
	return best -- 2070
end -- 2051
function Play.prototype.nearCover(self, a) -- 2073
	return self:coverAt(a) ~= nil -- 2074
end -- 2073
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2078
	if enemy == nil then -- 2079
		return false -- 2080
	end -- 2080
	local fromRight = enemy.x >= a.x -- 2082
	local edge = fromRight and b.x0 or b.x1 -- 2083
	local ____fromRight_89 -- 2084
	if fromRight then -- 2084
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2084
	else -- 2084
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2085
	end -- 2085
	local between = ____fromRight_89 -- 2084
	local separation = enemy.x - a.x -- 2086
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2087
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2088
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2089
end -- 2078
function Play.prototype.nearestEnemy(self, a) -- 2092
	local best -- 2093
	local bestD = 1000000000 -- 2094
	local i = 0 -- 2095
	do -- 2095
		i = 0 -- 2096
		while i < #self.enemies do -- 2096
			do -- 2096
				local e = self.enemies[i + 1] -- 2097
				if not e.alive then -- 2098
					goto __continue271 -- 2099
				end -- 2099
				local d = math.abs(e.x - a.x) -- 2101
				if d < bestD then -- 2102
					bestD = d -- 2103
					best = e -- 2104
				end -- 2104
			end -- 2104
			::__continue271:: -- 2104
			i = i + 1 -- 2096
		end -- 2096
	end -- 2096
	return best -- 2107
end -- 2092
function Play.prototype.refreshCover(self, a, input) -- 2111
	if self.childMode then -- 2112
		self.coverNear = false -- 2113
		self.coverHug = false -- 2114
		self.coverEntity = "" -- 2115
		self.coverBlocking = false -- 2116
		a.covered = false -- 2117
		return -- 2118
	end -- 2118
	local b = self:coverAt(a) -- 2120
	self.coverNear = b ~= nil -- 2121
	a.covered = self.coverNear and input.cover.held -- 2122
	self.coverHug = a.covered -- 2123
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2124
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2125
		b, -- 2125
		a, -- 2125
		self:nearestEnemy(a) -- 2125
	) -- 2125
end -- 2111
function Play.prototype.cartHandleInReach(self, a) -- 2129
	if a == nil then -- 2129
		a = self.player -- 2129
	end -- 2129
	local c = self.room.cart -- 2130
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2131
		return false -- 2132
	end -- 2132
	local handleX = self.cartAxle + c.handleOffset -- 2134
	local ____table_childMode_90 -- 2135
	if self.childMode then -- 2135
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2136
	else -- 2136
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2137
	end -- 2137
	local depthOk = ____table_childMode_90 -- 2135
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2138
end -- 2129
function Play.prototype.nearLowLedge(self, a, facing) -- 2143
	if facing == nil then -- 2143
		facing = a.facing -- 2143
	end -- 2143
	local reach = 26 -- 2144
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2145
	local x1 = x0 + reach -- 2146
	local i = 0 -- 2147
	do -- 2147
		i = 0 -- 2148
		while i < #self.boxes do -- 2148
			do -- 2148
				local b = self.boxes[i + 1] -- 2149
				if b.passable or b.broken or b.hidden or b.soft then -- 2150
					goto __continue280 -- 2150
				end -- 2150
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2151
					goto __continue280 -- 2152
				end -- 2152
				local rise = b.y1 - a.y -- 2154
				if rise > 0 and rise <= LEDGE_RISE then -- 2155
					return true -- 2156
				end -- 2156
			end -- 2156
			::__continue280:: -- 2156
			i = i + 1 -- 2148
		end -- 2148
	end -- 2148
	return false -- 2159
end -- 2143
function Play.prototype.stepPlayer(self, a, dt, input) -- 2162
	a.depthSpeed = 0 -- 2163
	if not a.alive then -- 2164
		return -- 2165
	end -- 2165
	local isChild = self.childMode -- 2167
	local lowArch = isChild and self:needsCrouch(a) -- 2169
	if self:storyLocked() then -- 2171
		a.vx = 0 -- 2172
		a.crouch = isChild and lowArch -- 2173
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2174
		self.coyoteT = 0 -- 2175
		self.jumpBufT = 0 -- 2176
		self.playerJumped = false -- 2177
		self.jumpCutActive = false -- 2178
		self:fallY(a, dt) -- 2179
		return -- 2180
	end -- 2180
	if not isChild and self.escort.state == "calming" then -- 2183
		a.crouch = false -- 2184
		a.h = SOLDIER_H -- 2185
		a.vx = 0 -- 2186
		self.coyoteT = 0 -- 2187
		self.jumpBufT = 0 -- 2188
		self.playerJumped = false -- 2189
		self.jumpCutActive = false -- 2190
		self:fallY(a, dt) -- 2191
		return -- 2192
	end -- 2192
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2194
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2195
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2196
	local nearCover = not isChild and self:nearCover(a) -- 2197
	a.covered = nearCover and input.cover.held -- 2198
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2200
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2201
	if a.onGround then -- 2204
		self.coyoteT = 0.09 -- 2205
		self.playerJumped = false -- 2206
		self.jumpCutActive = false -- 2207
	else -- 2207
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2209
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2210
			self.jumpCutActive = true -- 2211
		end -- 2211
	end -- 2211
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2214
		self.jumpBufT = 0 -- 2215
	elseif input.jump.pressed then -- 2216
		self.jumpBufT = 0.1 -- 2217
		self.bufferedJumpReleased = input.jump.released -- 2218
	else -- 2218
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2220
		if self.jumpBufT > 0 and input.jump.released then -- 2221
			self.bufferedJumpReleased = true -- 2221
		end -- 2221
	end -- 2221
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2226
		a.rollT = 0 -- 2226
	end -- 2226
	if a.rollT > 0 then -- 2227
		if a.rollT <= 0.075 then -- 2228
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2229
				a.rollT = 0 -- 2230
				self.jumpBufT = 0 -- 2231
				self:shoot(a) -- 2232
				return -- 2233
			end -- 2233
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2235
				a.rollT = 0 -- 2236
				a.vy = SOLDIER_JUMP -- 2237
				a.onGround = false -- 2238
				self.coyoteT = 0 -- 2239
				self.jumpBufT = 0 -- 2240
				self.playerJumped = true -- 2241
				self.jumpCutActive = self.bufferedJumpReleased -- 2242
				self:flashSet("翻上去", 0.3) -- 2243
				return -- 2244
			end -- 2244
		end -- 2244
		local rollStep = math.min(dt, a.rollT) -- 2247
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2248
		local curveMul = 1.28 - 0.56 * progress -- 2249
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2250
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2251
		a.vx = a.facing * rollSpd * curveMul -- 2252
		self:slideX(a, a.vx * rollStep) -- 2253
		self:fallY(a, dt, true) -- 2254
		if a.rollT <= 0 then -- 2255
			self:flashSet("翻滚结束", 0.5) -- 2256
		end -- 2256
		return -- 2258
	end -- 2258
	if not isChild and self.jumpBufT > 0 then -- 2261
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2262
		local vault = self:nearLowLedge(a, facing) -- 2263
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2264
		if canVault then -- 2265
			a.facing = facing -- 2266
			self.jumpBufT = 0 -- 2267
			a.vy = SOLDIER_JUMP -- 2268
			a.onGround = false -- 2269
			self.coyoteT = 0 -- 2270
			self.playerJumped = true -- 2271
			self.jumpCutActive = self.bufferedJumpReleased -- 2272
			self:flashSet("翻上去", 0.3) -- 2273
			return -- 2274
		end -- 2274
		if a.onGround then -- 2276
			a.facing = facing -- 2277
			self.jumpBufT = 0 -- 2278
			a.rollT = ROLL_TIME -- 2279
			self:flashSet("翻滚", 0.3) -- 2280
			return -- 2281
		end -- 2281
	end -- 2281
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2285
	if isChild then -- 2286
		if input.cover.held then -- 2287
			speed = CHILD_SLOW -- 2288
		end -- 2288
		if a.crouch then -- 2290
			speed = CHILD_SLOW -- 2291
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2292
			speed = CHILD_SPEED * 1.22 -- 2295
		end -- 2295
	else -- 2295
		if self:isEscortRoom() then -- 2298
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2299
		end -- 2299
		if a.covered then -- 2301
			speed = speed * 0.45 -- 2302
		end -- 2302
	end -- 2302
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2307
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2308
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2310
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2311
	if dir ~= 0 then -- 2312
		a.facing = dir > 0 and 1 or -1 -- 2313
	end -- 2313
	local targetVx = dir * speed * diagonal -- 2316
	if handsBusy then -- 2317
		a.vx = 0 -- 2318
	elseif dir ~= 0 then -- 2319
		local reversing = a.vx * targetVx < -1 -- 2320
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2321
		local maxStep = speed / rampTime * dt -- 2322
		local diffVx = targetVx - a.vx -- 2323
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2324
	else -- 2324
		local stopTime = a.onGround and 0.04 or 0.08 -- 2326
		local maxDecel = speed / stopTime * dt -- 2327
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2328
	end -- 2328
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2332
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2333
		a.vy = CHILD_JUMP -- 2334
		a.onGround = false -- 2335
		self.coyoteT = 0 -- 2336
		self.jumpBufT = 0 -- 2337
		self.playerJumped = true -- 2338
		self.jumpCutActive = self.bufferedJumpReleased -- 2339
		self:flashSet("跳", 0.25) -- 2340
	end -- 2340
	local previousDepth = a.depth -- 2344
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2345
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2346
	self:slideX(a, a.vx * dt) -- 2347
	self:fallY(a, dt, true) -- 2348
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2351
		self:shoot(a) -- 2352
	end -- 2352
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2355
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2356
	if ____temp_93 then -- 2356
		local ____opt_91 = self.room.campaign -- 2357
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2356
	end -- 2356
	if ____temp_93 and wantManualReload then -- 2356
		input.uiRightPressed = false -- 2358
		self:beginReload() -- 2359
	end -- 2359
end -- 2162
function Play.prototype.stepPartner(self, p, dt) -- 2364
	local a = self.partner -- 2365
	if not a.alive then -- 2366
		return -- 2367
	end -- 2367
	a.crouch = false -- 2369
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2370
	a.vx = 0 -- 2371
	a.depthSpeed = 0 -- 2372
	self:fallY(a, dt) -- 2373
end -- 2364
function Play.prototype.stepEscort(self, dt, input) -- 2380
	local a = self.partner -- 2381
	a.depthSpeed = 0 -- 2382
	if not a.alive then -- 2383
		return -- 2384
	end -- 2384
	if self.room.key == "gatepath" then -- 2386
		if self.carryOn then -- 2388
			return -- 2389
		end -- 2389
		local p = self.player -- 2392
		a.depth = p.depth -- 2393
		a.facing = p.facing -- 2394
		a.crouch = false -- 2395
		a.h = CHILD_H -- 2396
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2397
		a.y = p.y -- 2398
		a.vy = 0 -- 2399
		a.vx = p.vx -- 2400
		a.onGround = p.onGround -- 2401
		return -- 2402
	end -- 2402
	if not self:escortOn() then -- 2404
		a.vx = 0 -- 2405
		self:fallY(a, dt) -- 2406
		return -- 2407
	end -- 2407
	local p = self.player -- 2409
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2410
	local hadKnock1 = self.escort.knock1 -- 2411
	local hadKnock2 = self.escort.knock2 -- 2412
	self.calmConsumed = self.escort:update( -- 2413
		input, -- 2413
		p.x, -- 2413
		p.facing, -- 2413
		a.x, -- 2413
		dist -- 2413
	) -- 2413
	if not hadKnock1 and self.escort.knock1 then -- 2415
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2416
	end -- 2416
	if not hadKnock2 and self.escort.knock2 then -- 2418
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2419
	end -- 2419
	a.crouch = self.escort.crouchPose -- 2421
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2422
	if not self.escort.stopped then -- 2423
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2424
		local previousDepth = a.depth -- 2425
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2426
		local distance = math.max( -- 2427
			-travel, -- 2427
			math.min(travel, targetDepth - previousDepth) -- 2427
		) -- 2427
		self:slideDepth(a, distance) -- 2428
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2429
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2430
			a.vy = CHILD_JUMP -- 2431
			a.onGround = false -- 2432
		end -- 2432
	end -- 2432
	local dir = self.escort:moveDir(a.x) -- 2435
	a.vx = dir * CHILD_SPEED -- 2436
	if dir ~= 0 then -- 2437
		a.facing = dir -- 2438
		local before = a.x -- 2439
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2440
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2442
			a.vy = CHILD_JUMP -- 2443
			a.onGround = false -- 2444
		end -- 2444
	end -- 2444
	self:fallY(a, dt) -- 2447
end -- 2380
function Play.prototype.escortOn(self) -- 2451
	if self.room.key == "checkpoint" then -- 2452
		return true -- 2453
	end -- 2453
	if self.room.key == "gatepath" then -- 2455
		return true -- 2456
	end -- 2456
	if self.room.key == "prologue" then -- 2458
		return self.phase == "prologue-follow" -- 2459
	end -- 2459
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2461
		return true -- 2463
	end -- 2463
	return self.room.key == "street" -- 2465
end -- 2451
function Play.prototype.storyLocked(self) -- 2469
	if self.caughtT > 0 then -- 2470
		return true -- 2471
	end -- 2471
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2473
		return true -- 2475
	end -- 2475
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2477
		return true -- 2478
	end -- 2478
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2480
		return true -- 2481
	end -- 2481
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2483
		return true -- 2484
	end -- 2484
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2486
		return true -- 2487
	end -- 2487
	if self.craftBench.active then -- 2490
		return true -- 2491
	end -- 2491
	return false -- 2493
end -- 2469
function Play.prototype.swapToChild(self, x) -- 2497
	local tmp = self.player -- 2498
	self.player = self.partner -- 2499
	self.partner = tmp -- 2500
	self.childMode = true -- 2501
	self.player.alive = true -- 2502
	self.player.x = self.ox + x -- 2503
	self.player.y = 0 -- 2504
	self.player.depth = 0 -- 2505
	self.player.depthSpeed = 0 -- 2506
	self.player.vy = 0 -- 2507
	self.player.vx = 0 -- 2508
	self.player.onGround = true -- 2509
	self.player.crouch = false -- 2510
	self.player.h = CHILD_H -- 2511
	self.player.facing = 1 -- 2512
	self.player.rollT = 0 -- 2513
	self.coyoteT = 0 -- 2514
	self.jumpBufT = 0 -- 2515
	self.playerJumped = false -- 2516
	self.jumpCutActive = false -- 2517
	self.partner.alive = true -- 2518
	self.cam.x = self.player.x -- 2519
end -- 2497
function Play.prototype.swapToSoldier(self, x, childX) -- 2523
	local tmp = self.player -- 2524
	self.player = self.partner -- 2525
	self.partner = tmp -- 2526
	self.childMode = false -- 2527
	self.player.alive = true -- 2528
	self.player.x = self.ox + x -- 2529
	self.player.y = 0 -- 2530
	self.player.depth = 0 -- 2531
	self.player.depthSpeed = 0 -- 2532
	self.player.vy = 0 -- 2533
	self.player.vx = 0 -- 2534
	self.player.onGround = true -- 2535
	self.player.crouch = false -- 2536
	self.player.h = SOLDIER_H -- 2537
	self.player.facing = 1 -- 2538
	self.player.rollT = 0 -- 2539
	self.coyoteT = 0 -- 2540
	self.jumpBufT = 0 -- 2541
	self.playerJumped = false -- 2542
	self.jumpCutActive = false -- 2543
	self.partner.alive = true -- 2544
	self.partner.x = self.ox + childX -- 2545
	self.partner.y = 0 -- 2546
	self.partner.depth = 0 -- 2547
	self.partner.depthSpeed = 0 -- 2548
	self.partner.vx = 0 -- 2549
	self.partner.vy = 0 -- 2550
	self.partner.onGround = true -- 2551
	self.partner.crouch = true -- 2552
	self.partner.h = CHILD_CROUCH_H -- 2553
	self.cam.x = self.player.x -- 2554
end -- 2523
function Play.prototype.stepStory(self, dt, input) -- 2558
	if self.room.key == "prologue" then -- 2559
		self:stepPrologue(dt, input) -- 2560
	elseif self.room.key == "street" then -- 2561
		self:stepStreet(dt, input) -- 2562
	elseif self.room.key == "gate" then -- 2563
		self:stepGate(dt, input) -- 2564
	elseif self.room.key == "gatepath" then -- 2565
		self:stepGatePath() -- 2566
	elseif self.room.key == "tower" then -- 2567
		self:stepTower(dt, input) -- 2568
	elseif self.room.key == "museum" then -- 2569
		self:stepMuseum(dt, input) -- 2570
	end -- 2570
end -- 2558
function Play.prototype.canPersistProgress(self) -- 2576
	return not self.isCampaign and self.run.source == "official" -- 2577
end -- 2576
function Play.prototype.wellWindow(self) -- 2581
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2582
end -- 2581
function Play.prototype.nearWell(self) -- 2587
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2588
end -- 2587
function Play.prototype.pickWell(self) -- 2596
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2597
		return false -- 2598
	end -- 2598
	self.phase = "prologue-well" -- 2600
	self.phaseTick = 0 -- 2601
	self.wellOpen = false -- 2602
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2603
	self:log("旧井拾取") -- 2604
	return true -- 2605
end -- 2596
function Play.prototype.stepPrologue(self, dt, input) -- 2608
	local child = self.partner -- 2609
	if self.museumReturn then -- 2610
		self.museumReturn = false -- 2612
		self.phase = "prologue-wait" -- 2613
		self.phaseTick = 0 -- 2614
		self.player.x = self.ox + 260 -- 2615
		self.player.y = 0 -- 2616
		self.player.depth = 0 -- 2617
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2618
	end -- 2618
	if self.phase == "prologue-wake" then -- 2621
		self.introTick = self.introTick + 1 -- 2622
		if self.introTick == 60 then -- 2623
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2624
		end -- 2624
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2626
			self.phase = "prologue-shadow" -- 2627
			self.introTick = 0 -- 2628
			self:flashSet("门缝里两道影子", 1.2) -- 2629
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2630
		end -- 2630
		return -- 2632
	end -- 2632
	if self.phase == "prologue-shadow" then -- 2634
		self.introTick = self.introTick + 1 -- 2635
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2636
			self.phase = "prologue-escape" -- 2638
			self.introTick = 0 -- 2639
			self.escapeRemaining = self.escapeDuration -- 2640
			self.escapeRetryCount = 0 -- 2641
			self:swapToChild(100) -- 2642
			self:flashSet( -- 2643
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2643
				1.6 -- 2643
			) -- 2643
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2644
		end -- 2644
		return -- 2648
	end -- 2648
	if self.phase == "prologue-escape" then -- 2650
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2651
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2652
			self.phase = "prologue-hide" -- 2654
			self.introTick = 0 -- 2655
			self.player.vx = 0 -- 2656
			self.player.crouch = true -- 2657
			self.player.h = CHILD_CROUCH_H -- 2658
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2659
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2660
			return -- 2664
		end -- 2664
		if self.escapeRemaining <= 0 then -- 2666
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2668
			self.player.x = self.ox + 100 -- 2669
			self.player.y = 0 -- 2670
			self.player.depth = 0 -- 2671
			self.player.vx = 0 -- 2672
			self.player.vy = 0 -- 2673
			self.escapeRemaining = self.escapeDuration -- 2674
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2675
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2676
			return -- 2677
		end -- 2677
		return -- 2679
	end -- 2679
	if self.phase == "prologue-hide" then -- 2681
		self.introTick = self.introTick + 1 -- 2682
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2683
			self.phase = "prologue-wait" -- 2685
			self.phaseTick = 0 -- 2686
			self.introTick = 0 -- 2687
			self:swapToSoldier(260, 300) -- 2688
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2689
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2690
		end -- 2690
		return -- 2692
	end -- 2692
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2695
	if self.phase == "prologue-wait" then -- 2696
		child.crouch = true -- 2697
		child.h = CHILD_CROUCH_H -- 2698
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2699
			self:pickWell() -- 2700
			return -- 2701
		end -- 2701
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2704
			self.archive.museumPhase = "well_reflect" -- 2706
			self.archiveDirty = true -- 2707
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2708
			return -- 2709
		end -- 2709
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2711
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2713
		if near and input.interact.pressed then -- 2714
			self.phase = "prologue-give" -- 2715
			self.phaseTick = 0 -- 2716
			self:flashSet("递出针套", 1) -- 2717
		end -- 2717
		return -- 2719
	end -- 2719
	if self.phase == "prologue-well" then -- 2721
		self.phaseTick = self.phaseTick + 1 -- 2723
		if self.phaseTick == 12 then -- 2724
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2725
		elseif self.phaseTick >= 30 then -- 2726
			self.phase = "prologue-wait" -- 2727
			self.phaseTick = 0 -- 2728
			self.wellTaken = true -- 2729
			self.wellOpen = false -- 2730
			self.run.archive.artifactOwned = true -- 2731
			self.archiveDirty = true -- 2732
			self:emit("artifactFound", { -- 2733
				x = self.ox + self.wellX, -- 2734
				y = 0, -- 2734
				room = "prologue", -- 2734
				once = true, -- 2734
				source = self.run.source -- 2735
			}) -- 2735
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2737
			self:log("井底取到时间穿梭器") -- 2738
		end -- 2738
		return -- 2740
	end -- 2740
	if self.phase == "prologue-give" then -- 2742
		self.phaseTick = self.phaseTick + 1 -- 2743
		if self.phaseTick == 36 then -- 2744
			self:flashSet("针套递过去", 0.9) -- 2745
		elseif self.phaseTick == 108 then -- 2746
			self:flashSet("纸条塞进针套", 1) -- 2747
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2748
			self.phase = "prologue-follow" -- 2749
			self.phaseTick = 0 -- 2750
			child.crouch = false -- 2751
			child.h = CHILD_H -- 2752
			self:flashSet("她跟上了", 1.2) -- 2753
		end -- 2753
		return -- 2755
	end -- 2755
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2758
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2759
		self:requestRoom(next, "序章跟到门口") -- 2760
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2761
	end -- 2761
end -- 2608
function Play.prototype.stepStreet(self, dt, input) -- 2766
	local p = self.player -- 2767
	local c = self.partner -- 2768
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2769
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2770
		self:requestRoom(next, "两人都到街尾") -- 2771
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2772
	end -- 2772
end -- 2766
function Play.prototype.spawnGateWave(self) -- 2776
	local ____self_94, ____gateSpawned_95 = self, "gateSpawned" -- 2777
	local ____self_gateSpawned_96 = ____self_94[____gateSpawned_95] -- 2777
	____self_94[____gateSpawned_95] = ____self_gateSpawned_96 + 1 -- 2777
	local idx = ____self_gateSpawned_96 -- 2777
	local enemy = { -- 2778
		x = self.ox + 620 + idx * 62, -- 2779
		y = 0, -- 2779
		w = 26, -- 2779
		h = 84, -- 2779
		alive = true, -- 2780
		hitT = 0, -- 2780
		warnT = 0, -- 2780
		fireCd = 90 + idx * 45 -- 2780
	} -- 2780
	local ____self_enemies_97 = self.enemies -- 2782
	____self_enemies_97[#____self_enemies_97 + 1] = enemy -- 2782
	return enemy -- 2783
end -- 2776
function Play.prototype.restoreGateSession(self, s) -- 2787
	local ____opt_98 = self.room.story -- 2788
	local g = ____opt_98 and ____opt_98.gate -- 2788
	if g == nil then -- 2789
		return -- 2789
	end -- 2789
	self.gateFailCount = s.gateFailCount or 0 -- 2790
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2791
		return -- 2791
	end -- 2791
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2792
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2793
	self.gateRestartArmed = not self.gateNeedConfirm -- 2794
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2795
		return -- 2795
	end -- 2795
	self.partner.x = g.waitX -- 2796
	if s.phase ~= "gate-hold" then -- 2797
		return -- 2797
	end -- 2797
	self.phase = "gate-hold" -- 2798
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2799
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2800
		local ____opt_100 = s.gateEnemies -- 2801
		local saved = ____opt_100 and ____opt_100[self.gateSpawned + 1] -- 2801
		local enemy = self:spawnGateWave() -- 2802
		if saved ~= nil then -- 2804
			enemy.x = math.max( -- 2805
				self.room.minX, -- 2805
				math.min(self.room.maxX, saved.x) -- 2805
			) -- 2805
			enemy.alive = saved.alive -- 2806
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2807
			enemy.fireCd = saved.fireCd -- 2808
		end -- 2808
	end -- 2808
end -- 2787
function Play.prototype.stepGate(self, dt, input) -- 2814
	local ____temp_102 -- 2815
	if self.room.story == nil then -- 2815
		____temp_102 = nil -- 2815
	else -- 2815
		____temp_102 = self.room.story.gate -- 2815
	end -- 2815
	local g = ____temp_102 -- 2815
	if g == nil then -- 2816
		return -- 2817
	end -- 2817
	local p = self.player -- 2819
	if self.phase == "gate-idle" then -- 2820
		local a = self.partner -- 2822
		local gap = g.waitX - a.x -- 2823
		if math.abs(gap) > 3 then -- 2824
			a.facing = gap > 0 and 1 or -1 -- 2825
			a.vx = a.facing * CHILD_SPEED -- 2826
			local beforeX = a.x -- 2827
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2828
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2829
				a.vy = CHILD_JUMP -- 2830
				a.onGround = false -- 2831
			end -- 2831
			self:fallY(a, dt) -- 2833
		else -- 2833
			a.vx = 0 -- 2835
			a.x = g.waitX -- 2836
		end -- 2836
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2839
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2840
		if self.gateNeedConfirm then -- 2841
			if not input.interact.held then -- 2844
				self.gateRestartArmed = true -- 2845
			end -- 2845
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2847
				self.gateNeedConfirm = false -- 2848
				self.gateRestartArmed = true -- 2849
				self.phase = "gate-hold" -- 2850
				self.gateTick = 0 -- 2851
				self.gateSpawned = 0 -- 2852
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2853
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2854
			end -- 2854
			return -- 2856
		end -- 2856
		if atWinch and atWait then -- 2858
			self.phase = "gate-hold" -- 2859
			self.gateTick = 0 -- 2860
			self.gateSpawned = 0 -- 2861
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2862
		end -- 2862
		return -- 2864
	end -- 2864
	if self.phase == "gate-hold" then -- 2866
		self.gateTick = self.gateTick + 1 -- 2867
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2869
			local idx = self.gateSpawned -- 2870
			self:spawnGateWave() -- 2871
			self:flashSet( -- 2872
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2872
				0.9 -- 2872
			) -- 2872
		end -- 2872
		if self.gateTick == 900 then -- 2874
			self:flashSet("棚布落下", 1) -- 2875
		elseif self.gateTick == 2100 then -- 2876
			self:flashSet("门底透进冷光了", 1) -- 2877
		end -- 2877
		if self.gateTick >= g.holdTicks then -- 2879
			self:captureGateBlood() -- 2882
			self.phase = "gate-send" -- 2883
			self.phaseTick = 0 -- 2884
			self.enemies = {} -- 2886
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2887
		end -- 2887
		return -- 2889
	end -- 2889
	if self.phase == "gate-send" then -- 2891
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2892
		if near and input.interact.pressed then -- 2893
			self:commitRoute() -- 2896
			self:swapToChild(g.doorX + 30) -- 2897
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2898
			self.phaseTick = 0 -- 2899
			self.countTick = 0 -- 2900
			self.countArmed = false -- 2902
			self.countPrevMove = input.moveX -- 2903
			self:flashSet("门开了 · 送她出去", 1.8) -- 2904
		end -- 2904
		return -- 2906
	end -- 2906
	if self.phase == "gate-farewell" then -- 2908
		self.phaseTick = self.phaseTick + 1 -- 2909
		self.countPrevMove = input.moveX -- 2910
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2911
			self.phase = "gate-count" -- 2912
			self.phaseTick = 0 -- 2913
			self.countTick = 0 -- 2914
			self.countArmed = false -- 2915
		end -- 2915
		return -- 2917
	end -- 2917
	if self.phase == "gate-count" then -- 2919
		self.countTick = self.countTick + 1 -- 2920
		if self.countTick == 360 then -- 2921
			self:flashSet("门关上", 0.9) -- 2922
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2923
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2924
			if self.storyRoute == "soldier" then -- 2928
				self.phase = "gate-wait" -- 2930
				self.phaseTick = 0 -- 2931
				self.knocks = 1 -- 2932
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2933
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2935
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2936
			else -- 2936
				self:flashSet("数到二十", 2.2) -- 2938
			end -- 2938
		end -- 2938
		local prevMove = self.countPrevMove -- 2943
		self.countPrevMove = input.moveX -- 2944
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2945
			if prevMove <= 0 and input.moveX > 0 then -- 2946
				self.countArmed = true -- 2947
			end -- 2947
			if self.countArmed and input.moveX > 0 then -- 2949
				self.phase = "gate-walk" -- 2950
				self.phaseTick = 0 -- 2951
				self:flashSet("她迈出第一步", 1.4) -- 2952
				self:emit("storyExit", { -- 2953
					route = "child", -- 2953
					via = "walk", -- 2953
					countTick = self.countTick, -- 2953
					hp = self.hp, -- 2953
					maxHp = self.maxHp -- 2953
				}) -- 2953
			end -- 2953
		end -- 2953
		return -- 2956
	end -- 2956
	if self.phase == "gate-wait" then -- 2958
		self.phaseTick = self.phaseTick + 1 -- 2960
		if self.phaseTick == 12 then -- 2961
			self.knocks = 2 -- 2962
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2963
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2964
		end -- 2964
		local held = input.interact.held or self.intentGateReunionHold -- 2966
		if not held then -- 2967
			if self.handTicks > 0 then -- 2968
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2969
			end -- 2969
			self.handTicks = 0 -- 2971
			self.handArmed = true -- 2972
			return -- 2973
		end -- 2973
		if self.handArmed then -- 2975
			self.handTicks = self.handTicks + 1 -- 2976
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2977
				self.intentGateReunionHold = false -- 2978
				self.phase = "gate-hand" -- 2979
				self.phaseTick = 0 -- 2980
				self.handDone = true -- 2981
				self.tied = true -- 2982
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2983
				if not self.lineSaid then -- 2984
					self.lineSaid = true -- 2985
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2986
				end -- 2986
				self:flashSet("我们走吧。", 3) -- 2988
			end -- 2988
		end -- 2988
		return -- 2991
	end -- 2991
	if self.phase == "gate-hand" then -- 2993
		self.phaseTick = self.phaseTick + 1 -- 2995
		if self.phaseTick == 30 then -- 2996
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2997
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2998
			self:emit("storyExit", { -- 2999
				route = "soldier", -- 2999
				via = "hand", -- 2999
				handTicks = self.handTicks, -- 2999
				hp = self.hp, -- 2999
				maxHp = self.maxHp -- 2999
			}) -- 2999
			self:requestRoom("gatepath", "牵手同行") -- 3000
		end -- 3000
		return -- 3002
	end -- 3002
	if self.phase == "gate-walk" then -- 3005
		if self.player.x >= g.exitX then -- 3006
			self:requestRoom("outside", "走出城门") -- 3007
			self:flashSet("出城门 · 城外", 1.4) -- 3008
		end -- 3008
	end -- 3008
end -- 2814
function Play.prototype.captureGateBlood(self) -- 3017
	self.hpAtGate = self.hp -- 3018
	self.maxHpAtGate = self.maxHp -- 3019
end -- 3017
function Play.prototype.commitRoute(self) -- 3026
	if self.storySettled then -- 3027
		return -- 3028
	end -- 3028
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 3030
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 3031
	self.hpAtGate = hp -- 3032
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 3033
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 3034
	self.storySettled = true -- 3035
	self.sessionDirty = true -- 3036
	self:emit("storyRouteLocked", { -- 3037
		route = self.storyRoute, -- 3038
		hp = self.hp, -- 3038
		maxHp = self.maxHp, -- 3038
		hpAtGate = self.hpAtGate, -- 3039
		maxHpAtGate = self.maxHpAtGate -- 3039
	}) -- 3039
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3041
end -- 3026
function Play.prototype.syncStory(self) -- 3045
	local s = self.run.story -- 3046
	if s == nil then -- 3047
		return -- 3048
	end -- 3048
	s.hp = self.hp -- 3050
	s.maxHp = self.maxHp -- 3051
	s.route = self.storyRoute -- 3052
	s.settled = self.storySettled -- 3053
	s.hpAtGate = self.hpAtGate -- 3054
	s.maxHpAtGate = self.maxHpAtGate -- 3055
	s.handDone = self.handDone -- 3056
	s.lineSaid = self.lineSaid -- 3057
	s.tied = self.tied -- 3058
	s.carry = self.carryOn -- 3059
	s.museumReturn = self.museumReturn -- 3060
	s.escortDone = self.escortDone -- 3061
	s.craftedWeapon = self.run.story.craftedWeapon -- 3062
	s.equippedWeapon = self.equippedWeapon -- 3063
	s.ending = self.run.story.ending -- 3064
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3065
		s.phase = self.phase -- 3066
		s.phaseTick = self.phaseTick -- 3067
	end -- 3067
	if self.room.key == "gate" then -- 3069
		s.countTick = self.countTick -- 3070
		s.handTicks = self.handTicks -- 3071
	end -- 3071
	if self.room.key == "prologue" then -- 3073
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3075
			s.phase = self.phase -- 3076
			s.phaseTick = self.phaseTick -- 3077
		end -- 3077
	end -- 3077
	if self.room.key == "tower" then -- 3080
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3082
			s.phase = self.phase -- 3083
			s.phaseTick = self.phaseTick -- 3084
		end -- 3084
	end -- 3084
end -- 3045
function Play.prototype.stepGatePath(self) -- 3090
	local ____temp_103 -- 3091
	if self.room.story == nil then -- 3091
		____temp_103 = nil -- 3091
	else -- 3091
		____temp_103 = self.room.story.gatepath -- 3091
	end -- 3091
	local gp = ____temp_103 -- 3091
	if self.phase == "gatepath-start" then -- 3092
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3093
			self.carryOn = true -- 3094
			self.phase = "gatepath-carry" -- 3095
			self.phaseTick = 0 -- 3096
			self.pathDone = true -- 3097
			self.escortDone = false -- 3098
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3099
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3100
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3101
		end -- 3101
		return -- 3103
	end -- 3103
	if self.phase == "gatepath-carry" then -- 3105
		self.phaseTick = self.phaseTick + 1 -- 3106
		if self.phaseTick == 20 then -- 3107
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3108
		end -- 3108
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3110
			self:requestRoom(gp.next, "背负进首战") -- 3111
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3112
		end -- 3112
	end -- 3112
end -- 3090
function Play.prototype.carryPose(self) -- 3121
	local p = self.player -- 3122
	local a = self.partner -- 3123
	a.alive = true -- 3124
	a.x = p.x - p.facing * 12 -- 3125
	a.y = p.y + 26 -- 3126
	a.depth = p.depth -- 3127
	a.vx = p.vx -- 3128
	a.vy = 0 -- 3129
	a.onGround = true -- 3130
	a.crouch = false -- 3131
	a.h = CHILD_CROUCH_H -- 3132
	a.facing = p.facing -- 3133
end -- 3121
function Play.prototype.stepMuseum(self, dt, input) -- 3141
	self.partner.alive = false -- 3142
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3143
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3146
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3147
	local intentTarget = self.pendingMuseumIntentTarget -- 3148
	self.pendingMuseumIntentTarget = "" -- 3149
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3150
	if self.phase == "museum-cabinet" then -- 3151
		if atCase and interactHit or intentTarget == "cabinet" then -- 3152
			self.phase = "museum-hall" -- 3153
			self.phaseTick = 0 -- 3154
			if self:canPersistProgress() then -- 3155
				self.archive.museumPhase = "hall_walk" -- 3156
				self.archiveDirty = true -- 3157
			end -- 3157
			self:emit( -- 3159
				"museumStep", -- 3159
				{ -- 3159
					step = "cabinet", -- 3159
					x = self.ox + mu.cabinetX, -- 3159
					persisted = self:canPersistProgress() -- 3159
				} -- 3159
			) -- 3159
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3160
		end -- 3160
		return -- 3162
	end -- 3162
	if self.phase == "museum-hall" then -- 3164
		if intentTarget == "lamp_direct" and nearLamp then -- 3165
			self:emit( -- 3166
				"museumStep", -- 3166
				{ -- 3166
					step = "hall", -- 3166
					x = self.ox + mu.hallX, -- 3166
					persisted = self:canPersistProgress() -- 3166
				} -- 3166
			) -- 3166
			self.phase = "museum-return" -- 3167
			self.phaseTick = 0 -- 3168
			if self:canPersistProgress() then -- 3169
				self.archive.museumPhase = "return_cabinet" -- 3170
				self.archiveDirty = true -- 3171
			end -- 3171
			self:emit( -- 3173
				"museumStep", -- 3173
				{ -- 3173
					step = "lamp", -- 3173
					x = self.ox + mu.lampX, -- 3173
					persisted = self:canPersistProgress() -- 3173
				} -- 3173
			) -- 3173
			self:flashSet("灯 · 转向西窗", 1.8) -- 3174
			return -- 3175
		end -- 3175
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3177
			self.phase = "museum-lamp" -- 3178
			self.phaseTick = 0 -- 3179
			if self:canPersistProgress() then -- 3180
				self.archive.museumPhase = "lamp_turn" -- 3181
				self.archiveDirty = true -- 3182
			end -- 3182
			self:emit( -- 3184
				"museumStep", -- 3184
				{ -- 3184
					step = "hall", -- 3184
					x = self.ox + mu.hallX, -- 3184
					persisted = self:canPersistProgress() -- 3184
				} -- 3184
			) -- 3184
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3185
		end -- 3185
		return -- 3187
	end -- 3187
	if self.phase == "museum-lamp" then -- 3189
		if nearLamp and interactHit then -- 3190
			self.phase = "museum-return" -- 3191
			self.phaseTick = 0 -- 3192
			if self:canPersistProgress() then -- 3193
				self.archive.museumPhase = "return_cabinet" -- 3194
				self.archiveDirty = true -- 3195
			end -- 3195
			self:emit( -- 3197
				"museumStep", -- 3197
				{ -- 3197
					step = "lamp", -- 3197
					x = self.ox + mu.lampX, -- 3197
					persisted = self:canPersistProgress() -- 3197
				} -- 3197
			) -- 3197
			self:flashSet("灯 · 转向西窗", 1.8) -- 3198
		end -- 3198
		return -- 3200
	end -- 3200
	if self.phase == "museum-return" then -- 3202
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3203
			self.phase = "museum-knock" -- 3204
			self.phaseTick = 0 -- 3205
			self:emit( -- 3206
				"museumStep", -- 3206
				{ -- 3206
					step = "knock", -- 3206
					count = 1, -- 3206
					x = self.ox + mu.cabinetX, -- 3206
					persisted = self:canPersistProgress() -- 3206
				} -- 3206
			) -- 3206
			self:flashSet("回柜边 · 第一下", 0.8) -- 3207
		end -- 3207
		return -- 3209
	end -- 3209
	if self.phase == "museum-knock" then -- 3211
		self.phaseTick = self.phaseTick + 1 -- 3212
		if self.phaseTick == 8 then -- 3213
			self:emit( -- 3214
				"museumStep", -- 3214
				{ -- 3214
					step = "knock", -- 3214
					count = 2, -- 3214
					x = self.ox + mu.cabinetX, -- 3214
					persisted = self:canPersistProgress() -- 3214
				} -- 3214
			) -- 3214
			self:flashSet("回柜边 · 第二下", 0.8) -- 3215
		elseif self.phaseTick >= 36 then -- 3216
			self.phase = "museum-done" -- 3217
			self.phaseTick = 0 -- 3218
			if self:canPersistProgress() then -- 3219
				self.archive.museumSeen = true -- 3220
				self.archive.museumPhase = "done" -- 3221
				self.archiveDirty = true -- 3222
			end -- 3222
			self:emit( -- 3224
				"museumDone", -- 3224
				{ -- 3224
					steps = 4, -- 3224
					museumSeen = self.archive.museumSeen, -- 3224
					persisted = self:canPersistProgress() -- 3224
				} -- 3224
			) -- 3224
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3225
			self:log("博物馆 · 回柜边") -- 3226
		end -- 3226
		return -- 3228
	end -- 3228
	if interactHit then -- 3230
		self.museumReturn = true -- 3231
		self:requestRoom("prologue", "回柜边") -- 3232
	end -- 3232
end -- 3141
function Play.prototype.openTowerDoor(self) -- 3236
	self.towerDoorOpen = true -- 3237
	do -- 3237
		local i = 0 -- 3238
		while i < #self.boxes do -- 3238
			if self.boxes[i + 1].id == "tower_door" then -- 3239
				self.boxes[i + 1].hidden = true -- 3240
			end -- 3240
			i = i + 1 -- 3238
		end -- 3238
	end -- 3238
	self.run.story.segments.tower_door = true -- 3243
end -- 3236
function Play.prototype.writeTowerNames(self) -- 3246
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3247
end -- 3246
function Play.prototype.stepTower(self, dt, input) -- 3250
	local ____temp_104 -- 3251
	if self.room.story == nil then -- 3251
		____temp_104 = nil -- 3251
	else -- 3251
		____temp_104 = self.room.story.tower -- 3251
	end -- 3251
	local t = ____temp_104 -- 3251
	if t == nil then -- 3252
		return -- 3253
	end -- 3253
	if self.storyRoute == "soldier" and self.partner.alive then -- 3256
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3257
		local gap = targetX - self.partner.x -- 3258
		if math.abs(gap) > 2 then -- 3259
			local dir = gap > 0 and 1 or -1 -- 3260
			local stepDist = math.min( -- 3261
				math.abs(gap), -- 3261
				SOLDIER_SPEED * dt -- 3261
			) -- 3261
			self.partner.facing = dir -- 3262
			self.partner.vx = dir * SOLDIER_SPEED -- 3263
			local ____self_partner_105, ____x_106 = self.partner, "x" -- 3264
			____self_partner_105[____x_106] = ____self_partner_105[____x_106] + dir * stepDist -- 3264
		else -- 3264
			self.partner.vx = 0 -- 3266
			self.partner.facing = 1 -- 3267
		end -- 3267
	end -- 3267
	if self.phase == "tower-wait" then -- 3270
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3271
		if near and input.interact.pressed then -- 3272
			self.phase = "tower-knock" -- 3273
			self.phaseTick = 0 -- 3274
			self.knocks = 1 -- 3275
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3276
			self:flashSet("叩两下 · 第一声", 0.6) -- 3277
		end -- 3277
		return -- 3279
	end -- 3279
	if self.phase == "tower-knock" then -- 3281
		self.phaseTick = self.phaseTick + 1 -- 3282
		if self.phaseTick == TOWER_REPLY_TICK then -- 3283
			self.knocks = 2 -- 3284
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3285
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3286
		elseif self.phaseTick >= t.knockTicks then -- 3287
			self:openTowerDoor() -- 3288
			self.phase = "tower-enter" -- 3289
			self.phaseTick = 0 -- 3290
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3291
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3292
		end -- 3292
		return -- 3294
	end -- 3294
	if self.phase == "tower-enter" then -- 3296
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3297
			self.phase = "tower-desk" -- 3298
			self.phaseTick = 0 -- 3299
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3300
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3301
		end -- 3301
		return -- 3303
	end -- 3303
	if self.phase == "tower-desk" then -- 3305
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3306
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3307
		if not near or not input.interact.held then -- 3308
			self.deskHold = 0 -- 3309
			return -- 3310
		end -- 3310
		self.deskHold = self.deskHold + 1 -- 3312
		if self.deskHold == 12 then -- 3313
			self:flashSet("针套 · 放在桌上", 1) -- 3314
		elseif self.deskHold == 24 then -- 3315
			self:flashSet("指南针 · 压住纸条", 1) -- 3316
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3317
			self.towerHanded = true -- 3318
			self.deskHold = 0 -- 3319
			self.run.story.segments.tower_handover = true -- 3320
			self.phase = "tower-given" -- 3321
			self.phaseTick = 0 -- 3322
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3323
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3328
		end -- 3328
		return -- 3330
	end -- 3330
	if self.phase == "tower-given" then -- 3332
		local soldier = self.storyRoute == "soldier" -- 3335
		self.phaseTick = self.phaseTick + 1 -- 3336
		if self.phaseTick == TOWER_NAME_TICK then -- 3337
			self:writeTowerNames() -- 3338
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3339
		elseif self.phaseTick == 120 then -- 3340
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3341
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3342
			self.phase = "tower-end" -- 3343
			self.phaseTick = 0 -- 3344
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3345
			if not self.run.finished then -- 3346
				self.run.finished = true -- 3347
				local ending = soldier and "reunion" or "lamp" -- 3348
				self.run.story.ending = ending -- 3349
				local ____soldier_107 -- 3352
				if soldier then -- 3352
					____soldier_107 = self.run.story.segments.escort5 == true -- 3353
				else -- 3353
					____soldier_107 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3354
				end -- 3354
				local played = ____soldier_107 -- 3352
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3355
				if official then -- 3357
					if soldier then -- 3358
						self.run.archive.soldierCleared = true -- 3359
					else -- 3359
						self.run.archive.childCleared = true -- 3361
					end -- 3361
					self.archiveDirty = true -- 3363
				end -- 3363
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3365
				self:emit("endingReached", { -- 3366
					route = soldier and "soldier" or "child", -- 3367
					ending = ending, -- 3368
					official = official, -- 3369
					source = self.run.source, -- 3370
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3371
					childCleared = self.run.archive.childCleared, -- 3372
					soldierCleared = self.run.archive.soldierCleared, -- 3373
					artifactOwned = self.run.archive.artifactOwned, -- 3374
					equipped = self.equippedWeapon -- 3375
				}) -- 3375
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3377
			end -- 3377
		end -- 3377
		return -- 3380
	end -- 3380
	self.phaseTick = self.phaseTick + 1 -- 3382
	local held = input.interact.held or input.retry.held -- 3383
	if self.towerEndMustRelease then -- 3384
		if not held then -- 3385
			self.towerEndMustRelease = false -- 3386
		end -- 3386
		return -- 3388
	end -- 3388
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3390
	if self.phaseTick < waitTicks then -- 3391
		if input.interact.pressed or input.retry.pressed then -- 3392
			self.towerEndMustRelease = held -- 3393
		end -- 3393
		return -- 3395
	end -- 3395
	if input.interact.pressed or input.retry.pressed then -- 3397
		self.restartStory = true -- 3399
		self:requestRoom("prologue", "片尾再玩") -- 3400
		self:flashSet("回到序章", 1.4) -- 3401
	end -- 3401
end -- 3250
function Play.prototype.stepChase(self, dt, input) -- 3406
	if self.caughtT > 0 then -- 3407
		self.caughtT = self.caughtT - dt -- 3408
		if self.caughtT <= 0 then -- 3409
			self:recoverFromCaught() -- 3410
		end -- 3410
		return -- 3412
	end -- 3412
	if self.room.key == "village" then -- 3414
		self:stepScavChase() -- 3415
	elseif self.room.key == "forest" then -- 3416
		self:stepForestRoute() -- 3417
		self:stepDog(dt) -- 3418
		if self.player.x >= self.ox + 1450 then -- 3420
			self:requestRoom("tower", "到林缘北塔") -- 3421
			self:flashSet("林缘 · 北塔", 1.4) -- 3422
		end -- 3422
	end -- 3422
end -- 3406
function Play.prototype.stepScavChase(self) -- 3428
	local s = self.room.scavenger -- 3429
	if s == nil then -- 3430
		return -- 3431
	end -- 3431
	local p = self.player -- 3433
	if self.passed and p.x > self.ox + 440 then -- 3435
		if self.scavChase then -- 3436
			self.scavChase = false -- 3437
			self.scavState = "back" -- 3438
			self.scavT = 0 -- 3439
		end -- 3439
		return -- 3441
	end -- 3441
	local dx = p.x - self.scavX -- 3443
	local dist = math.abs(dx) -- 3444
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3445
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3446
	if not self.scavChase then -- 3447
		if visible then -- 3448
			self.scavSee = self.scavSee + 1 -- 3449
			if self.scavSee >= 24 then -- 3450
				self.scavChase = true -- 3451
				self.scavState = "chase" -- 3452
				self.scavTargetX = p.x -- 3453
				self:flashSet("他看见你了", 1.2) -- 3454
			end -- 3454
		else -- 3454
			self.scavSee = 0 -- 3457
		end -- 3457
		return -- 3459
	end -- 3459
	if hidden then -- 3462
		self.scavSee = 0 -- 3463
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3464
		self.scavT = self.scavT - 1 -- 3465
		if self.scavT <= 0 then -- 3466
			self.scavChase = false -- 3467
			self.scavState = "patrol" -- 3468
			self:flashSet("他失去了目标", 1) -- 3469
		end -- 3469
		return -- 3471
	end -- 3471
	local dir = p.x > self.scavX and 1 or -1 -- 3474
	self.scavX = self.scavX + dir * 96 / 60 -- 3475
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3476
		self:caught() -- 3477
		return -- 3478
	end -- 3478
end -- 3428
function Play.prototype.insideBurrow(self) -- 3482
	local p = self.player -- 3483
	local roof = FOREST_BURROW -- 3484
	local x = p.x - self.ox -- 3485
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3486
end -- 3482
function Play.prototype.stepDog(self, dt) -- 3492
	local ____temp_108 -- 3493
	if self.room.story == nil then -- 3493
		____temp_108 = nil -- 3493
	else -- 3493
		____temp_108 = self.room.story.dog -- 3493
	end -- 3493
	local dog = ____temp_108 -- 3493
	if dog == nil then -- 3494
		return -- 3495
	end -- 3495
	local p = self.player -- 3497
	local ox = self.ox -- 3498
	local dist = math.abs(p.x - self.dogX) -- 3499
	local inBurrowCover = self:insideBurrow() -- 3500
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3501
	local sheltered = inBurrowCover or inBrushCover -- 3505
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3506
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3507
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3508
	if self.dogState == "patrol" then -- 3509
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3510
		if self.dogX < dog.x0 then -- 3511
			self.dogX = dog.x0 -- 3512
			self.dogDir = 1 -- 3513
		elseif self.dogX > dog.x1 then -- 3514
			self.dogX = dog.x1 -- 3515
			self.dogDir = -1 -- 3516
		end -- 3516
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3518
		local twigOffsets = {235, 455, 865, 1115} -- 3519
		local nearTwig = false -- 3520
		local ti = 0 -- 3521
		do -- 3521
			ti = 0 -- 3522
			while ti < #twigOffsets do -- 3522
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3523
					nearTwig = true -- 3524
					break -- 3525
				end -- 3525
				ti = ti + 1 -- 3522
			end -- 3522
		end -- 3522
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3528
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3529
			self.dogState = "ear" -- 3530
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3531
			self.dogTargetX = p.x -- 3532
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3533
		end -- 3533
		return -- 3535
	end -- 3535
	if self.dogState == "ear" then -- 3537
		if sheltered then -- 3538
			self.dogState = "sniff" -- 3539
			self.dogT = 45 -- 3540
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3541
			return -- 3542
		end -- 3542
		self.dogT = self.dogT - 1 -- 3544
		if self.dogT <= 0 then -- 3545
			self.dogState = "chase" -- 3546
			self.dogTargetX = p.x -- 3547
			self:flashSet("狗追来了", 1.4) -- 3548
		end -- 3548
		return -- 3550
	end -- 3550
	if self.dogState == "chase" then -- 3552
		local dir = p.x > self.dogX and 1 or -1 -- 3553
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3554
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3555
			self:caught() -- 3556
			self.dogState = "sniff" -- 3557
			self.dogT = 60 -- 3558
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3559
			self.dogState = "sniff" -- 3560
			self.dogT = 60 -- 3561
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3562
		end -- 3562
		return -- 3564
	end -- 3564
	if self.dogState == "sniff" then -- 3566
		self.dogT = self.dogT - 1 -- 3567
		if self.dogT <= 0 then -- 3568
			self.dogState = "back" -- 3569
		end -- 3569
		return -- 3571
	end -- 3571
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3574
	self.dogX = self.dogX + dir * dog.speed * dt -- 3575
	if math.abs(self.dogX - dog.x0) < 2 then -- 3576
		self.dogX = dog.x0 -- 3577
		self.dogState = "patrol" -- 3578
	end -- 3578
end -- 3492
function Play.prototype.stepForestRoute(self) -- 3583
	local p = self.player -- 3584
	local ox = self.ox -- 3585
	if self.forestPath == "" then -- 3586
		if self:insideBurrow() then -- 3587
			self.forestPath = "burrow" -- 3588
			self.run.story.segments.forest_burrow = true -- 3589
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3590
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3591
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3592
			self.forestPath = "ditch" -- 3593
			self.run.story.segments.forest_ditch = true -- 3594
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3595
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3596
		end -- 3596
	end -- 3596
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3599
		self.waterSeen = true -- 3600
		self.run.story.segments.water_lantern = true -- 3601
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3602
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3603
	end -- 3603
end -- 3583
function Play.prototype.caught(self) -- 3607
	self.caughtT = 1 -- 3608
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3609
end -- 3607
function Play.prototype.recoverFromCaught(self) -- 3613
	local p = self.player -- 3614
	p.x = self.ox + 140 -- 3615
	p.y = 0 -- 3616
	p.vy = 0 -- 3617
	p.vx = 0 -- 3618
	p.onGround = true -- 3619
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3620
		self.scavX = self.room.scavenger.x0 -- 3621
		self.scavState = "patrol" -- 3622
		self.scavSee = 0 -- 3623
		self.scavChase = false -- 3624
		self.scavT = 0 -- 3625
	end -- 3625
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3627
		self.dogX = self.room.story.dog.x0 -- 3628
		self.dogState = "patrol" -- 3629
		self.dogT = 0 -- 3630
	end -- 3630
	self.cam.x = p.x -- 3632
	self.cam.y = p.y + CAM_LOOK_UP -- 3633
	self:flashSet("回到安全点", 1.2) -- 3634
end -- 3613
function Play.prototype.updateGate(self) -- 3638
	if self.room.key ~= "checkpoint" then -- 3639
		self.gateOpen = false -- 3640
		return -- 3641
	end -- 3641
	local function inZone(x) -- 3643
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3643
	end -- 3643
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3644
end -- 3638
function Play.prototype.addItem(self, kind) -- 3650
	local inv = self.run.inventory -- 3651
	if kind == "shield" then -- 3652
		if inv.shield >= TOOL_CAP then -- 3653
			return false -- 3654
		end -- 3654
		inv.shield = inv.shield + 1 -- 3656
		return true -- 3657
	end -- 3657
	if kind == "wedge" then -- 3659
		if inv.wedge >= CONSUMABLE_CAP then -- 3660
			return false -- 3661
		end -- 3661
		inv.wedge = inv.wedge + 1 -- 3663
		return true -- 3664
	end -- 3664
	if kind == "ammo" then -- 3666
		if inv.ammo >= CONSUMABLE_CAP then -- 3667
			return false -- 3668
		end -- 3668
		inv.ammo = inv.ammo + 1 -- 3670
		return true -- 3671
	end -- 3671
	if kind == "scrap" then -- 3673
		inv.scrap = inv.scrap + 1 -- 3675
		return true -- 3676
	end -- 3676
	if kind == "wood" then -- 3678
		inv.wood = inv.wood + 1 -- 3679
		return true -- 3680
	end -- 3680
	if kind == "bell" then -- 3682
		inv.bell = inv.bell + 1 -- 3683
		return true -- 3684
	end -- 3684
	if kind == "pass" then -- 3686
		inv.pass = inv.pass + 1 -- 3687
		return true -- 3688
	end -- 3688
	if kind == "quickbelt" then -- 3690
		inv.quickbelt = inv.quickbelt + 1 -- 3691
		return true -- 3692
	end -- 3692
	return false -- 3694
end -- 3650
function Play.prototype.findBox(self, id) -- 3697
	local i = 0 -- 3698
	do -- 3698
		i = 0 -- 3699
		while i < #self.boxes do -- 3699
			if self.boxes[i + 1].id == id then -- 3700
				return self.boxes[i + 1] -- 3701
			end -- 3701
			i = i + 1 -- 3699
		end -- 3699
	end -- 3699
	return nil -- 3704
end -- 3697
function Play.prototype.getScrapCraftRequiredTicks(self) -- 3708
	return math.max( -- 3709
		6, -- 3709
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3709
	) -- 3709
end -- 3708
function Play.prototype.canCraftWedgeFromScrap(self) -- 3713
	local inv = self.run.inventory -- 3714
	return not self.childMode and self.isCampaign and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 3715
end -- 3713
function Play.prototype.getTacticalItemAction(self) -- 3721
	if not self.isCampaign or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 3726
		return nil -- 3727
	end -- 3727
	local inv = self.run.inventory -- 3729
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 3730
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 3731
	end -- 3731
	if self.reloadOpen then -- 3733
		return nil -- 3734
	end -- 3734
	if inv.wedge > 0 then -- 3736
		if self:findWedgeTarget() ~= nil then -- 3737
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 3738
		end -- 3738
		if self:isEscortRoom() then -- 3740
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 3741
		end -- 3741
	end -- 3741
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3744
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3747
		return {kind = "shield", label = "架盾", count = inv.shield} -- 3748
	end -- 3748
	if inv.pass > 0 and self.run.joined == false then -- 3750
		return {kind = "pass", label = "号牌", count = inv.pass} -- 3751
	end -- 3751
	return nil -- 3753
end -- 3721
function Play.prototype.useTacticalItem(self) -- 3757
	local action = self:getTacticalItemAction() -- 3758
	if action == nil then -- 3759
		return false -- 3760
	end -- 3760
	local inv = self.run.inventory -- 3762
	if action.kind == "ammo" then -- 3763
		return self:useAmmoPack() -- 3764
	end -- 3764
	if action.kind == "wedge_reinforce" then -- 3766
		local w = self:findWedgeTarget() -- 3767
		if w == nil then -- 3768
			return false -- 3768
		end -- 3768
		local ____opt_109 = w.breakable -- 3769
		local extraHp = (____opt_109 and ____opt_109.wedgeHp or 1) + self:talentRank("salvage") -- 3769
		if w.breakable ~= nil then -- 3770
			local ____w_breakable_111, ____hp_112 = w.breakable, "hp" -- 3771
			____w_breakable_111[____hp_112] = ____w_breakable_111[____hp_112] + extraHp -- 3771
		end -- 3771
		inv.wedge = inv.wedge - 1 -- 3773
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3774
		self:flashSet( -- 3776
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3776
			1.2 -- 3776
		) -- 3776
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3777
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3778
		return true -- 3779
	end -- 3779
	if action.kind == "wedge_place" then -- 3781
		local p = self.player -- 3782
		local wx = math.max( -- 3783
			self.room.minX + 64, -- 3783
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3783
		) -- 3783
		local hp = 1 + self:talentRank("salvage") -- 3784
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3785
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3786
		local ____self_boxes_113 = self.boxes -- 3787
		____self_boxes_113[#____self_boxes_113 + 1] = { -- 3787
			x0 = wx - 12, -- 3788
			x1 = wx + 12, -- 3789
			y0 = p.y, -- 3790
			y1 = p.y + 48, -- 3791
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 3792
			label = "立起的木楔掩体", -- 3793
			id = wid, -- 3794
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3795
		} -- 3795
		inv.wedge = inv.wedge - 1 -- 3797
		self:flashSet( -- 3798
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3798
			1.2 -- 3798
		) -- 3798
		self:log("立木楔掩体") -- 3799
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3800
		return true -- 3801
	end -- 3801
	if action.kind == "shield" then -- 3803
		local p = self.player -- 3804
		local shHp = 1 + self:talentRank("salvage") -- 3805
		self.bracedShield = { -- 3806
			x = p.x + p.facing * 26, -- 3806
			y = p.y, -- 3806
			w = 30, -- 3806
			h = 64, -- 3806
			hp = shHp -- 3806
		} -- 3806
		local ____self_boxes_114 = self.boxes -- 3807
		____self_boxes_114[#____self_boxes_114 + 1] = { -- 3807
			x0 = self.bracedShield.x - 15, -- 3808
			x1 = self.bracedShield.x + 15, -- 3808
			y0 = p.y, -- 3809
			y1 = p.y + 64, -- 3809
			depth = {min = -46, max = 46}, -- 3809
			label = "架起的残盾", -- 3809
			id = "braced_shield", -- 3809
			soft = true -- 3810
		} -- 3810
		inv.shield = inv.shield - 1 -- 3812
		self:flashSet( -- 3813
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3813
			1.2 -- 3813
		) -- 3813
		self:log("架残盾") -- 3814
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3815
		return true -- 3816
	end -- 3816
	if action.kind == "pass" then -- 3818
		inv.pass = inv.pass - 1 -- 3819
		self.run.joined = true -- 3820
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3821
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3822
		return true -- 3823
	end -- 3823
	return false -- 3825
end -- 3757
function Play.prototype.findWedgeTarget(self) -- 3829
	local best = nil -- 3830
	local bestD = 0 -- 3831
	local i = 0 -- 3832
	do -- 3832
		i = 0 -- 3833
		while i < #self.boxes do -- 3833
			do -- 3833
				local b = self.boxes[i + 1] -- 3834
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3835
					goto __continue589 -- 3836
				end -- 3836
				if not self:nearBox(b, 26) then -- 3838
					goto __continue589 -- 3839
				end -- 3839
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3841
				if best == nil or d < bestD then -- 3842
					best = b -- 3843
					bestD = d -- 3844
				end -- 3844
			end -- 3844
			::__continue589:: -- 3844
			i = i + 1 -- 3833
		end -- 3833
	end -- 3833
	return best -- 3847
end -- 3829
function Play.prototype.stepCraft(self, input) -- 3855
	local inv = self.run.inventory -- 3856
	local required = math.max( -- 3857
		6, -- 3857
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3857
	) -- 3857
	if self.craftT > 0 then -- 3858
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3859
			self.craftT = 0 -- 3861
			self:flashSet("制作中断", 0.8) -- 3862
			return true -- 3863
		end -- 3863
		self.craftT = self.craftT + 1 -- 3865
		if self.craftT >= required then -- 3866
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3867
				inv.scrap = inv.scrap - 1 -- 3868
				inv.wedge = inv.wedge + 1 -- 3869
				self:flashSet("制得木楔", 1.2) -- 3870
				self:log("制木楔") -- 3871
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3872
			end -- 3872
			self.craftT = 0 -- 3874
		end -- 3874
		return true -- 3876
	end -- 3876
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3878
		self.craftT = 1 -- 3879
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3880
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3881
		return true -- 3882
	end -- 3882
	return false -- 3884
end -- 3855
function Play.prototype.nearBox(self, b, reach) -- 3887
	local p = self.player -- 3888
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3889
end -- 3887
function Play.prototype.nearbyCampaignMechanism(self) -- 3895
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3896
		return nil -- 3896
	end -- 3896
	local p = self.player -- 3897
	local best = nil -- 3898
	local bestD = 1000000000 -- 3899
	local i = 0 -- 3900
	do -- 3900
		i = 0 -- 3901
		while i < #self.boxes do -- 3901
			do -- 3901
				local b = self.boxes[i + 1] -- 3902
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3903
					goto __continue603 -- 3904
				end -- 3904
				if not self:nearBox(b, b.interact.reach or 27) then -- 3906
					goto __continue603 -- 3907
				end -- 3907
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3909
				if d < bestD then -- 3910
					bestD = d -- 3911
					best = b -- 3912
				end -- 3912
			end -- 3912
			::__continue603:: -- 3912
			i = i + 1 -- 3901
		end -- 3901
	end -- 3901
	return best -- 3915
end -- 3895
function Play.prototype.stepCampaign(self, dt, input) -- 3919
	local wr = self.room -- 3920
	local p = self.player -- 3921
	if self.reloadT > 0 then -- 3922
		self.reloadT = self.reloadT - 1 -- 3923
	end -- 3923
	if self.bracedShield ~= nil then -- 3926
		self.bracedShield.x = p.x + p.facing * 26 -- 3927
		self.bracedShield.y = p.y -- 3928
		local shBox = __TS__ArrayFind( -- 3929
			self.boxes, -- 3929
			function(____, b) return b.id == "braced_shield" end -- 3929
		) -- 3929
		if shBox ~= nil then -- 3930
			shBox.x0 = self.bracedShield.x - 15 -- 3931
			shBox.x1 = self.bracedShield.x + 15 -- 3932
			shBox.y0 = self.bracedShield.y -- 3933
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3934
		end -- 3934
	end -- 3934
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3938
		self.run.route = "drygoods" -- 3940
		local ____self_run_117 = self.run -- 3941
		local ____opt_115 = self.run.props.s2_board -- 3941
		____self_run_117.joined = (____opt_115 and ____opt_115.broken) == true -- 3941
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3942
		self:log("转布行线") -- 3943
	end -- 3943
	if wr.key == "escort3" then -- 3947
		if input.interact.pressed and self:inCraftBenchReach() then -- 3948
			self:openCraftBench() -- 3949
			return -- 3950
		end -- 3950
		local ____temp_120 = self.storyRoute == "soldier" -- 3952
		if ____temp_120 then -- 3952
			local ____opt_118 = self.run.story.talents -- 3952
			____temp_120 = (____opt_118 and ____opt_118.deferred) == true -- 3952
		end -- 3952
		if ____temp_120 and p.x >= wr.minX + 940 then -- 3952
			self:triggerDeferredEscort3Draft() -- 3953
		end -- 3953
	end -- 3953
	local i = 0 -- 3957
	do -- 3957
		i = 0 -- 3958
		while i < #self.pickups do -- 3958
			do -- 3958
				local pk = self.pickups[i + 1] -- 3959
				if self.run.taken[pk.id] == true then -- 3960
					goto __continue617 -- 3961
				end -- 3961
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3963
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3964
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3965
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3966
					goto __continue617 -- 3967
				end -- 3967
				if not self:addItem(pk.kind) then -- 3969
					if not self.rejectedPickupsInReach[pk.id] then -- 3971
						self.rejectedPickupsInReach[pk.id] = true -- 3972
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3973
						self:log("满包拒绝 " .. pk.kind) -- 3974
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3975
					end -- 3975
					goto __continue617 -- 3977
				end -- 3977
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3979
				self.run.taken[pk.id] = true -- 3980
				self:flashSet("拾取 " .. pk.label, 1) -- 3981
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3982
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3983
			end -- 3983
			::__continue617:: -- 3983
			i = i + 1 -- 3958
		end -- 3958
	end -- 3958
	self.calmConsumed = false -- 3986
	local ____temp_126 = self.partner.alive and self.run.joined -- 3987
	if ____temp_126 then -- 3987
		local ____opt_121 = self.room.campaign -- 3988
		local ____temp_125 = (____opt_121 and ____opt_121.chapter) == "S" -- 3988
		if not ____temp_125 then -- 3988
			local ____opt_123 = self.room.campaign -- 3988
			____temp_125 = (____opt_123 and ____opt_123.chapter) == "C" -- 3988
		end -- 3988
		____temp_126 = ____temp_125 -- 3987
	end -- 3987
	if ____temp_126 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3987
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3990
		local hadK1 = self.escort.knock1 -- 3991
		local hadK2 = self.escort.knock2 -- 3992
		self.calmConsumed = self.escort:update( -- 3993
			input, -- 3993
			p.x, -- 3993
			p.facing, -- 3993
			self.partner.x, -- 3993
			dist -- 3993
		) -- 3993
		if not hadK1 and self.escort.knock1 then -- 3994
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3995
		end -- 3995
		if not hadK2 and self.escort.knock2 then -- 3997
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3998
		end -- 3998
		self.partner.crouch = self.escort.crouchPose -- 4000
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 4001
	end -- 4001
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 4003
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 4004
		self:campaignInteract() -- 4005
	end -- 4005
	self:stepCampaignCart(dt, input) -- 4007
	self:stepCampaignGoal() -- 4008
	self:campaignCheckpoint() -- 4009
end -- 3919
function Play.prototype.campaignCheckpoint(self) -- 4013
	local i = 0 -- 4014
	do -- 4014
		i = 0 -- 4015
		while i < #self.room.marks do -- 4015
			do -- 4015
				local m = self.room.marks[i + 1] -- 4016
				if m.kind ~= 0 then -- 4017
					goto __continue628 -- 4018
				end -- 4018
				local dx = self.player.x - m.x -- 4020
				local dy = self.player.y - m.y -- 4021
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4022
					self.checkpoint = m.x -- 4023
					self:captureCheckpoint(m.x) -- 4024
					self:flashSet("检查点", 1) -- 4025
				end -- 4025
			end -- 4025
			::__continue628:: -- 4025
			i = i + 1 -- 4015
		end -- 4015
	end -- 4015
end -- 4013
function Play.prototype.campaignInteract(self) -- 4031
	local b = self:nearbyCampaignMechanism() -- 4032
	if b ~= nil then -- 4033
		self:useInteract(b) -- 4034
		return -- 4035
	end -- 4035
	if self:useTacticalItem() then -- 4037
		return -- 4038
	end -- 4038
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 4040
end -- 4031
function Play.prototype.useInteract(self, b) -- 4043
	local kind = b.interact == nil and "" or b.interact.kind -- 4044
	local wr = self.room -- 4045
	if kind == "open_board" then -- 4046
		b.broken = true -- 4047
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 4048
		for ____, cover in ipairs(self.boxes) do -- 4049
			if cover.id == "s2_board_cover" then -- 4050
				cover.broken = false -- 4051
				cover.hidden = false -- 4052
			end -- 4052
		end -- 4052
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 4055
		self.run.joined = true -- 4056
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 4057
		self:log("放下窗板") -- 4058
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 4059
		return -- 4060
	end -- 4060
	if kind == "lower_curtain" then -- 4062
		for ____, curtain in ipairs(self.boxes) do -- 4063
			if curtain.id == "c2_curtain" then -- 4064
				curtain.broken = false -- 4065
				curtain.hidden = false -- 4066
			end -- 4066
		end -- 4066
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 4069
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 4070
		self:log("放下木帘") -- 4071
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 4072
		return -- 4073
	end -- 4073
	if kind == "raise_latch" then -- 4075
		if wr.key == "c2-granary" and not self.cartDocked then -- 4076
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 4077
			return -- 4078
		end -- 4078
		b.broken = true -- 4080
		self.objectiveDone = true -- 4081
		if wr.key == "c1-yard" then -- 4083
			self.run.c1Latch = true -- 4084
			self.run.joined = true -- 4085
			for ____, door in ipairs(self.boxes) do -- 4086
				if door.id == "c1_door" then -- 4087
					door.broken = true -- 4088
				end -- 4088
			end -- 4088
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4091
		else -- 4091
			self.run.c2Latch = true -- 4093
			self.run.joined = true -- 4094
		end -- 4094
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4096
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4097
		self:log("抬闩") -- 4098
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4099
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4100
	end -- 4100
end -- 4043
function Play.prototype.stepCampaignCart(self, dt, input) -- 4105
	local wr = self.room -- 4106
	local c = wr.cart -- 4107
	if c.bodyW <= 0 then -- 4108
		return -- 4109
	end -- 4109
	local p = self.player -- 4111
	local handleX = self.cartAxle + c.handleOffset -- 4112
	if not self.gripping then -- 4113
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4114
			self.gripping = true -- 4116
			self:flashSet("握住车柄 · 往右推车", 1) -- 4117
		end -- 4117
		return -- 4119
	end -- 4119
	if input.interact.pressed then -- 4121
		self.gripping = false -- 4122
		self:flashSet("松手", 0.5) -- 4123
		return -- 4124
	end -- 4124
	if not self.cartDocked then -- 4126
		if input.moveX ~= 0 and not self:stuckCart() then -- 4127
			self.cartAxle = math.max( -- 4128
				c.startX, -- 4128
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4128
			) -- 4128
		end -- 4128
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4132
			self.cartExposed = true -- 4133
			local gun = nil -- 4134
			local gi = 0 -- 4135
			do -- 4135
				gi = 0 -- 4136
				while gi < #self.enemies do -- 4136
					local e = self.enemies[gi + 1] -- 4137
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4138
						gun = e -- 4139
						break -- 4140
					end -- 4140
					gi = gi + 1 -- 4136
				end -- 4136
			end -- 4136
			if gun ~= nil then -- 4143
				self:campaignEnemyFire(gun) -- 4144
			end -- 4144
		end -- 4144
		p.x = self.cartAxle + c.handleOffset -- 4147
		p.y = c.baseY -- 4148
		p.depth = c.depth or 0 -- 4149
		p.vx = 0 -- 4150
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4151
			self.cartAxle = c.endX -- 4152
			self.cartDocked = true -- 4153
			self.gripping = false -- 4154
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4155
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4156
			self:flashSet("车轮入窝", 1.2) -- 4157
			self:log("车轮入窝") -- 4158
		end -- 4158
	end -- 4158
end -- 4105
function Play.prototype.stuckCart(self) -- 4164
	local i = 0 -- 4165
	do -- 4165
		i = 0 -- 4166
		while i < #self.boxes do -- 4166
			do -- 4166
				local b = self.boxes[i + 1] -- 4167
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4168
					goto __continue665 -- 4169
				end -- 4169
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4171
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4172
					return true -- 4173
				end -- 4173
			end -- 4173
			::__continue665:: -- 4173
			i = i + 1 -- 4166
		end -- 4166
	end -- 4166
	return false -- 4176
end -- 4164
function Play.prototype.stepCampaignGoal(self) -- 4180
	local wr = self.room -- 4181
	local c = wr.campaign -- 4182
	if c == nil then -- 4183
		return -- 4184
	end -- 4184
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4186
		self.objectiveDone = true -- 4187
	end -- 4187
	if c.goal == "reach_exit" then -- 4189
		self.objectiveDone = true -- 4190
	end -- 4190
	if not self.objectiveDone then -- 4192
		return -- 4193
	end -- 4193
	local p = self.player -- 4195
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4196
	if p.x < c.exitX or not partnerOk then -- 4197
		return -- 4198
	end -- 4198
	if self.run.story.segments[wr.key] ~= true then -- 4201
		self.run.story.segments[wr.key] = true -- 4202
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4203
	end -- 4203
	if wr.key == "escort5" then -- 4206
		self.escortDone = true -- 4207
		self.run.story.escortDone = true -- 4208
	end -- 4208
	if c.next ~= nil and c.next ~= "" then -- 4210
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4211
		self:flashSet("过关 · " .. c.next, 1.2) -- 4212
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4213
		self:requestRoom("gate", "军粮棚出口") -- 4215
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4216
	elseif not self.run.finished then -- 4217
		self.run.finished = true -- 4218
		self:flashSet( -- 4219
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4219
			2 -- 4219
		) -- 4219
		self:log("军粮棚清完 · 回城门") -- 4220
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4221
	end -- 4221
end -- 4180
function Play.prototype.stepCampaignPartner(self, dt) -- 4226
	local a = self.partner -- 4227
	local wr = self.room -- 4228
	local cp = wr.companion -- 4229
	if not a.alive then -- 4230
		return -- 4231
	end -- 4231
	local p = self.player -- 4233
	if self.craftBench.active then -- 4235
		a.vx = 0 -- 4236
		return -- 4237
	end -- 4237
	local wait = false -- 4239
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4240
	local targetDepth = p.depth -- 4241
	if self.run.joined == false then -- 4242
		wait = true -- 4243
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4244
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4245
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4246
		wait = true -- 4247
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4248
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4249
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4250
		wait = true -- 4251
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4252
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4253
	end -- 4253
	local bypass = cp and cp.groundBypass -- 4255
	if bypass ~= nil then -- 4256
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4258
			targetX = math.min( -- 4259
				targetX, -- 4259
				math.max(a.x, p.x - 52) -- 4259
			) -- 4259
		end -- 4259
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4261
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4264
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4265
		local lastDepth = a.depth -- 4266
		local lastX = a.x -- 4267
		a.h = CHILD_H -- 4268
		a.crouch = false -- 4269
		self:slideDepth( -- 4270
			a, -- 4270
			math.max( -- 4270
				-depthStep, -- 4270
				math.min(depthStep, walkDepth - lastDepth) -- 4270
			) -- 4270
		) -- 4270
		local dx = targetX - a.x -- 4271
		if math.abs(dx) > (wait and 18 or 74) then -- 4272
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4273
			a.facing = dx > 0 and 1 or -1 -- 4274
			self:slideX( -- 4275
				a, -- 4275
				a.facing * math.min( -- 4275
					math.abs(dx), -- 4275
					speed * dt -- 4275
				) -- 4275
			) -- 4275
		end -- 4275
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4277
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4278
		self:fallY(a, dt) -- 4279
		return -- 4280
	end -- 4280
	if self.partnerStuck > 0.3 then -- 4282
		a.x = a.x + a.facing * 44 -- 4284
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4285
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4286
		self.partnerLaneHold = 1.1 -- 4287
		self.partnerStuck = 0 -- 4288
	end -- 4288
	if self.partnerLaneHold > 0 then -- 4290
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4291
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4292
	end -- 4292
	local dx = targetX - a.x -- 4294
	local stopTol = wait and 18 or 74 -- 4295
	if math.abs(dx) > stopTol then -- 4296
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4297
		local before = a.x -- 4298
		a.vx = dx > 0 and speed or -speed -- 4299
		a.facing = dx > 0 and 1 or -1 -- 4300
		self:slideX(a, a.vx * dt) -- 4301
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4303
			a.vy = CHILD_JUMP -- 4304
			a.onGround = false -- 4305
		end -- 4305
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4307
	else -- 4307
		a.vx = 0 -- 4309
		self.partnerStuck = 0 -- 4310
	end -- 4310
	local dz = targetDepth - a.depth -- 4312
	if math.abs(dz) > 6 then -- 4313
		local step = math.max( -- 4314
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4314
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4314
		) -- 4314
		a.depth = a.depth + step -- 4315
	end -- 4315
	a.depthSpeed = 0 -- 4317
	a.h = CHILD_H -- 4318
	a.crouch = false -- 4319
	self:fallY(a, dt) -- 4320
end -- 4226
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4324
	local p = self.player -- 4325
	local i = 0 -- 4326
	do -- 4326
		i = 0 -- 4327
		while i < #self.enemies and not self.escortFailed do -- 4327
			do -- 4327
				local e = self.enemies[i + 1] -- 4328
				if e.kind == "target" then -- 4329
					if not e.alive then -- 4331
						if e.hitT > 0 then -- 4332
							e.hitT = e.hitT - dt -- 4333
						end -- 4333
						if e.hitT <= 0 then -- 4335
							e.alive = true -- 4336
							e.hitT = 0 -- 4337
						end -- 4337
					end -- 4337
					goto __continue696 -- 4340
				end -- 4340
				if not e.alive then -- 4342
					goto __continue696 -- 4343
				end -- 4343
				if e.kind == "breaker" then -- 4345
					self:stepBreaker(e, dt) -- 4346
					goto __continue696 -- 4347
				end -- 4347
				if e.kind == "shield" then -- 4349
					self:stepShield(e, dt, input) -- 4350
					goto __continue696 -- 4351
				end -- 4351
				local dx = e.x - p.x -- 4354
				if not e.awake then -- 4355
					if math.abs(dx) > 520 then -- 4356
						goto __continue696 -- 4357
					end -- 4357
					e.awake = true -- 4359
					e.fireCd = 48 -- 4360
					goto __continue696 -- 4361
				end -- 4361
				if math.abs(dx) > ENEMY_RANGE then -- 4363
					goto __continue696 -- 4364
				end -- 4364
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4368
					goto __continue696 -- 4369
				end -- 4369
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4371
					goto __continue696 -- 4372
				end -- 4372
				if self:blockedShot(e, p) then -- 4374
					if e.warnT > 0 then -- 4377
						e.warnT = 0 -- 4378
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4379
					end -- 4379
					goto __continue696 -- 4381
				end -- 4381
				if e.warnT > 0 then -- 4383
					e.warnT = e.warnT - 1 -- 4384
					if e.warnT <= 0 then -- 4385
						self:campaignEnemyFire(e) -- 4386
					end -- 4386
				elseif e.fireCd > 0 then -- 4388
					e.fireCd = e.fireCd - 1 -- 4389
					if e.fireCd <= 0 then -- 4390
						e.warnT = WARN_TICKS -- 4391
					end -- 4391
				else -- 4391
					e.fireCd = 40 -- 4394
				end -- 4394
			end -- 4394
			::__continue696:: -- 4394
			i = i + 1 -- 4327
		end -- 4327
	end -- 4327
end -- 4324
function Play.prototype.blockedShot(self, e, p) -- 4400
	local eDepth = e.depth or 0 -- 4401
	local ex = e.x -- 4402
	local ey = e.y + e.h * 0.62 -- 4404
	local px = p.x -- 4405
	local py = p.y + p.h * 0.55 -- 4406
	local dx = px - ex -- 4407
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4408
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4409
	if len < 0.01 then -- 4410
		return false -- 4411
	end -- 4411
	local ray = { -- 4415
		x = ex, -- 4416
		y = ey, -- 4416
		dx = dx / len, -- 4417
		dy = (py - ey) / len, -- 4417
		depth = eDepth, -- 4418
		dDepth = (p.depth - eDepth) / len -- 4418
	} -- 4418
	local best = -1 -- 4420
	local j = 0 -- 4421
	do -- 4421
		j = 0 -- 4422
		while j < #self.boxes do -- 4422
			do -- 4422
				local b = self.boxes[j + 1] -- 4423
				if b.broken == true or b.passable == true or b.hidden == true then -- 4424
					goto __continue719 -- 4425
				end -- 4425
				if b.id == "braced_shield" then -- 4429
					goto __continue719 -- 4430
				end -- 4430
				local t = hitBox(ray, b) -- 4432
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4435
					best = t -- 4436
				end -- 4436
			end -- 4436
			::__continue719:: -- 4436
			j = j + 1 -- 4422
		end -- 4422
	end -- 4422
	return best >= 0 -- 4439
end -- 4400
function Play.prototype.campaignEnemyFire(self, e) -- 4442
	local p = self.player -- 4443
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4444
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4445
		local ____self_bracedShield_131, ____hp_132 = self.bracedShield, "hp" -- 4446
		____self_bracedShield_131[____hp_132] = ____self_bracedShield_131[____hp_132] - 1 -- 4446
		if self.bracedShield.hp <= 0 then -- 4447
			self.boxes = __TS__ArrayFilter( -- 4448
				self.boxes, -- 4448
				function(____, b) return b.id ~= "braced_shield" end -- 4448
			) -- 4448
			self.bracedShield = nil -- 4449
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4450
		else -- 4450
			self:flashSet( -- 4452
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4452
				1 -- 4452
			) -- 4452
		end -- 4452
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4454
		return -- 4455
	end -- 4455
	if self:blockedShot(e, p) then -- 4457
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4458
		return -- 4459
	end -- 4459
	local cover = self:blockedByCover(e, p) -- 4461
	if cover ~= nil and self.coverHug then -- 4462
		self.coveredFlash = 0.5 -- 4463
		self:flashSet("掩体挡下", 0.6) -- 4464
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4465
		return -- 4470
	end -- 4470
	if self.invulnT > 0 then -- 4472
		return -- 4473
	end -- 4473
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4475
	self.craftT = 0 -- 4476
	self.hp = self.hp - 1 -- 4477
	self:emit("actorHit", { -- 4478
		target = "player", -- 4478
		amount = 1, -- 4478
		hp = self.hp, -- 4478
		maxHp = self.maxHp, -- 4478
		enemyX = e.x -- 4478
	}) -- 4478
	self:flashSet( -- 4479
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4479
		0.8 -- 4479
	) -- 4479
	if self.hp <= 0 then -- 4480
		self:campaignFailed() -- 4481
	end -- 4481
end -- 4442
function Play.prototype.stepShield(self, e, dt, input) -- 4486
	local p = self.player -- 4487
	local dx = p.x - e.x -- 4488
	local adx = math.abs(dx) -- 4489
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4492
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4493
	if adx > 44 then -- 4494
		local before = e.x -- 4495
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4496
		local nextX = math.max( -- 4497
			self.room.minX + 16, -- 4497
			math.min(self.room.maxX - 16, e.x + stepX) -- 4497
		) -- 4497
		if not self:enemyBlockedAtX(e, nextX) then -- 4498
			e.x = nextX -- 4499
		end -- 4499
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4501
			e.depth = math.max( -- 4503
				-32, -- 4503
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4503
			) -- 4503
		end -- 4503
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4505
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4508
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4509
		if not rollDodges and self.invulnT <= 0 then -- 4510
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4511
			self.craftT = 0 -- 4512
			self.hp = self.hp - 1 -- 4513
			self:emit("actorHit", { -- 4514
				target = "player", -- 4514
				amount = 1, -- 4514
				hp = self.hp, -- 4514
				maxHp = self.maxHp, -- 4514
				enemyX = e.x -- 4514
			}) -- 4514
			self:flashSet( -- 4515
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4515
				0.8 -- 4515
			) -- 4515
			if self.hp <= 0 then -- 4516
				self:campaignFailed() -- 4517
				return -- 4518
			end -- 4518
		end -- 4518
		e.swingT = 70 -- 4521
	end -- 4521
	if (e.swingT or 0) > 0 then -- 4523
		e.swingT = (e.swingT or 0) - 1 -- 4524
	end -- 4524
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4526
		local dd = p.depth - (e.depth or 0) -- 4527
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4528
	end -- 4528
end -- 4486
function Play.prototype.stepBreaker(self, e, dt) -- 4533
	local p = self.player -- 4534
	if e.awake ~= true then -- 4535
		if math.abs(p.x - e.x) < 560 then -- 4536
			e.awake = true -- 4537
		else -- 4537
			return -- 4539
		end -- 4539
	end -- 4539
	local target = nil -- 4542
	local bestD = 1000000000 -- 4543
	local i = 0 -- 4544
	do -- 4544
		i = 0 -- 4545
		while i < #self.boxes do -- 4545
			do -- 4545
				local b = self.boxes[i + 1] -- 4546
				if b.breakable == nil or b.broken == true then -- 4547
					goto __continue746 -- 4548
				end -- 4548
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4550
				if d < bestD then -- 4551
					bestD = d -- 4552
					target = b -- 4553
				end -- 4553
			end -- 4553
			::__continue746:: -- 4553
			i = i + 1 -- 4545
		end -- 4545
	end -- 4545
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4556
	local dx = tx - e.x -- 4557
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4558
	if math.abs(dx) > reach then -- 4559
		local before = e.x -- 4560
		local nextX = math.max( -- 4561
			self.room.minX + 16, -- 4561
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4561
		) -- 4561
		if not self:enemyBlockedAtX(e, nextX) then -- 4562
			e.x = nextX -- 4563
		end -- 4563
		if math.abs(e.x - before) < 0.3 then -- 4565
			e.depth = math.max( -- 4566
				-32, -- 4566
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4566
			) -- 4566
		end -- 4566
	elseif (e.swingT or 0) <= 0 then -- 4568
		e.swingT = 64 -- 4569
		if target ~= nil then -- 4570
			self:damageProp(target, 2) -- 4571
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4572
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4574
			self.craftT = 0 -- 4575
			self.hp = self.hp - 1 -- 4576
			self:emit("actorHit", { -- 4577
				target = "player", -- 4577
				amount = 1, -- 4577
				hp = self.hp, -- 4577
				maxHp = self.maxHp, -- 4577
				enemyX = e.x -- 4577
			}) -- 4577
			self:flashSet("破障手近身", 0.8) -- 4578
			if self.hp <= 0 then -- 4579
				self:campaignFailed() -- 4580
				return -- 4581
			end -- 4581
		end -- 4581
	end -- 4581
	if (e.swingT or 0) > 0 then -- 4585
		e.swingT = (e.swingT or 0) - 1 -- 4586
	end -- 4586
end -- 4533
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4591
	local half = e.w * 0.5 -- 4592
	local d = e.depth or 0 -- 4593
	local i = 0 -- 4594
	do -- 4594
		i = 0 -- 4595
		while i < #self.boxes do -- 4595
			do -- 4595
				local b = self.boxes[i + 1] -- 4596
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4597
					goto __continue759 -- 4598
				end -- 4598
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4600
					goto __continue759 -- 4601
				end -- 4601
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4603
					return true -- 4604
				end -- 4604
			end -- 4604
			::__continue759:: -- 4604
			i = i + 1 -- 4595
		end -- 4595
	end -- 4595
	return false -- 4607
end -- 4591
function Play.prototype.campaignFailed(self) -- 4610
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4614
		if self.escortFailed then -- 4615
			return -- 4615
		end -- 4615
		if self.useEscortDeathSummary then -- 4616
			local story = self.run.story -- 4617
			local st = story.talents -- 4618
			local ranksCopy = { -- 4619
				vitality = st and st.ranks.vitality or 0, -- 4620
				guard = st and st.ranks.guard or 0, -- 4621
				stride = st and st.ranks.stride or 0, -- 4622
				focus = st and st.ranks.focus or 0, -- 4623
				push_force = st and st.ranks.push_force or 0, -- 4624
				echo_wide = st and st.ranks.echo_wide or 0, -- 4625
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4626
				salvage = st and st.ranks.salvage or 0 -- 4627
			} -- 4627
			local cleared = 0 -- 4629
			local segKeys = { -- 4630
				"escort1", -- 4630
				"escort2", -- 4630
				"escort3", -- 4630
				"escort4", -- 4630
				"escort5" -- 4630
			} -- 4630
			local si = 0 -- 4631
			do -- 4631
				si = 0 -- 4632
				while si < #segKeys do -- 4632
					if story.segments[segKeys[si + 1]] == true then -- 4633
						cleared = cleared + 1 -- 4634
					end -- 4634
					si = si + 1 -- 4632
				end -- 4632
			end -- 4632
			self.escortFailed = true -- 4637
			self.escortFailedTicks = 0 -- 4638
			self.talentModalActive = false -- 4639
			self.craftBench.active = false -- 4640
			self.reloadT = 0 -- 4641
			self:closeReloadPuzzle() -- 4642
			self.gripping = false -- 4643
			self.escortSummary = { -- 4644
				roomKey = self.room.key, -- 4645
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4646
				seed = st ~= nil and st.randomState or self.run.seed, -- 4647
				equippedWeapon = self.equippedWeapon, -- 4648
				segmentsCleared = cleared, -- 4649
				ranks = ranksCopy -- 4650
			} -- 4650
			self:resetEscortAttempt() -- 4652
			self:flashSet("折返山道 · 重整再赴", 2) -- 4653
			self:log("男主线折返 · 展示小结") -- 4654
			self:emit("campaignFailed", { -- 4655
				room = self.room.key, -- 4656
				hp = 0, -- 4656
				maxHp = self.maxHp, -- 4656
				reset = true, -- 4657
				to = "escort1", -- 4657
				route = self.storyRoute, -- 4657
				summary = true -- 4657
			}) -- 4657
			return -- 4659
		end -- 4659
		self:restartEscortRun() -- 4661
		return -- 4662
	end -- 4662
	local p = self.player -- 4664
	self.hp = self.maxHp -- 4665
	self.invulnT = INVULN_RESPAWN_TICKS -- 4666
	self.reloadT = 0 -- 4667
	self:closeReloadPuzzle() -- 4668
	self.gripping = false -- 4669
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4670
	self:log("被击倒") -- 4671
	p.x = self.room.minX + 90 -- 4672
	p.y = 0 -- 4673
	p.depth = 0 -- 4674
	p.vx = 0 -- 4675
	p.vy = 0 -- 4676
	p.onGround = true -- 4677
	p.rollT = 0 -- 4678
	self.partner.x = p.x - 50 -- 4679
	self.partner.y = 0 -- 4680
	self.partner.depth = 0 -- 4681
	self.cam.x = p.x -- 4682
	local i = 0 -- 4683
	do -- 4683
		i = 0 -- 4684
		while i < #self.enemies do -- 4684
			do -- 4684
				local e = self.enemies[i + 1] -- 4685
				if not e.alive then -- 4686
					goto __continue771 -- 4687
				end -- 4687
				e.x = e.homeX == nil and e.x or e.homeX -- 4689
				e.warnT = 0 -- 4690
				e.fireCd = 40 -- 4691
				e.swingT = 0 -- 4692
				e.awake = false -- 4693
			end -- 4693
			::__continue771:: -- 4693
			i = i + 1 -- 4684
		end -- 4684
	end -- 4684
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4695
end -- 4610
function Play.prototype.isEscortRoom(self) -- 4699
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4700
end -- 4699
function Play.prototype.confirmEscortRestart(self) -- 4704
	if not self.escortFailed then -- 4705
		return false -- 4706
	end -- 4706
	self:requestRoom("escort1", "男主线失败重开") -- 4708
	return true -- 4709
end -- 4704
function Play.prototype.restartEscortRun(self) -- 4713
	self:resetEscortAttempt() -- 4714
	self:requestRoom("escort1", "男主线失败重开") -- 4715
end -- 4713
function Play.prototype.resetEscortAttempt(self) -- 4723
	local story = self.run.story -- 4724
	local inv = self.run.inventory -- 4725
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4726
	local nextAttempt = prevAttempt + 1 -- 4727
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4728
	if vitBonus > 0 then -- 4729
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4730
		story.maxHp = self.maxHp -- 4731
	end -- 4731
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4733
	self.hp = self.maxHp -- 4734
	story.hp = self.maxHp -- 4735
	story.cp = nil -- 4736
	self.checkpointSnap = nil -- 4737
	story.carry = false -- 4738
	self.carryOn = false -- 4739
	story.craftedWeapon = "" -- 4740
	self.equippedWeapon = "standard_gun" -- 4741
	story.equippedWeapon = "standard_gun" -- 4742
	story.escortDone = false -- 4743
	self.escortDone = false -- 4744
	story.segments = {} -- 4745
	inv.wood = 0 -- 4746
	inv.bell = 0 -- 4747
	inv.scrap = 0 -- 4748
	inv.wedge = 0 -- 4749
	inv.ammo = 0 -- 4750
	inv.quickbelt = 0 -- 4751
	inv.shield = 0 -- 4752
	inv.pass = 0 -- 4753
	local taken = self.run.taken -- 4754
	local keys = __TS__ObjectKeys(taken) -- 4755
	local i = 0 -- 4756
	do -- 4756
		i = 0 -- 4757
		while i < #keys do -- 4757
			local k = keys[i + 1] -- 4758
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4759
				__TS__Delete(taken, k) -- 4760
			end -- 4760
			i = i + 1 -- 4757
		end -- 4757
	end -- 4757
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4763
	do -- 4763
		i = 0 -- 4764
		while i < #propKeys do -- 4764
			local pk = propKeys[i + 1] -- 4765
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4766
				__TS__Delete(self.run.props, pk) -- 4768
			end -- 4768
			i = i + 1 -- 4764
		end -- 4764
	end -- 4764
	self.bracedShield = nil -- 4771
	self.talentModalActive = false -- 4772
	self.run.joined = true -- 4773
	self.reloadT = 0 -- 4774
	self:closeReloadPuzzle() -- 4775
	self.gripping = false -- 4776
	self.sessionDirty = true -- 4777
	self:flashSet( -- 4778
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4778
		2 -- 4778
	) -- 4778
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4779
	if not self.useEscortDeathSummary then -- 4780
		self:emit("campaignFailed", { -- 4781
			room = self.room.key, -- 4782
			hp = 0, -- 4782
			maxHp = self.maxHp, -- 4782
			reset = true, -- 4783
			to = "escort1", -- 4783
			route = self.storyRoute, -- 4783
			attempt = nextAttempt -- 4783
		}) -- 4783
	end -- 4783
end -- 4723
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4789
	local i = 0 -- 4790
	do -- 4790
		i = 0 -- 4791
		while i < #self.enemies do -- 4791
			do -- 4791
				if i == skipIndex then -- 4792
					goto __continue788 -- 4793
				end -- 4793
				local e = self.enemies[i + 1] -- 4795
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4796
					goto __continue788 -- 4797
				end -- 4797
				e.awake = true -- 4799
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4800
				e.warnT = 0 -- 4801
			end -- 4801
			::__continue788:: -- 4801
			i = i + 1 -- 4791
		end -- 4791
	end -- 4791
end -- 4789
function Play.prototype.stepEnemies(self, dt, input) -- 4805
	local i = 0 -- 4806
	do -- 4806
		i = 0 -- 4807
		while i < #self.enemies do -- 4807
			local e = self.enemies[i + 1] -- 4808
			if e.hitT > 0 then -- 4809
				e.hitT = e.hitT - dt -- 4810
			end -- 4810
			i = i + 1 -- 4807
		end -- 4807
	end -- 4807
	if self.coveredFlash > 0 then -- 4813
		self.coveredFlash = self.coveredFlash - dt -- 4814
	end -- 4814
	if self.isCampaign then -- 4816
		self:stepCampaignEnemies(dt, input) -- 4817
		return -- 4818
	end -- 4818
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4821
		return -- 4822
	end -- 4822
	do -- 4822
		i = 0 -- 4824
		while i < #self.enemies do -- 4824
			do -- 4824
				local e = self.enemies[i + 1] -- 4825
				if not e.alive then -- 4826
					goto __continue799 -- 4827
				end -- 4827
				if e.warnT > 0 then -- 4829
					e.warnT = e.warnT - 1 -- 4830
					if e.warnT <= 0 then -- 4831
						self:enemyFire(e, input) -- 4832
					end -- 4832
					goto __continue799 -- 4834
				end -- 4834
				if e.fireCd > 0 then -- 4836
					e.fireCd = e.fireCd - 1 -- 4837
					if e.fireCd <= 0 then -- 4838
						e.warnT = WARN_TICKS -- 4839
					end -- 4839
				else -- 4839
					e.warnT = WARN_TICKS -- 4843
				end -- 4843
			end -- 4843
			::__continue799:: -- 4843
			i = i + 1 -- 4824
		end -- 4824
	end -- 4824
end -- 4805
function Play.prototype.enemyFire(self, e, input) -- 4849
	local p = self.player -- 4850
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4851
		self:flashSet("枪声响在远处", 0.4) -- 4852
		e.fireCd = FIRE_COOLDOWN -- 4853
		return -- 4854
	end -- 4854
	if self:blockedShot(e, p) then -- 4856
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4857
		e.fireCd = FIRE_COOLDOWN -- 4858
		return -- 4859
	end -- 4859
	local cover = self:blockedByCover(e, p) -- 4862
	local hugging = cover ~= nil -- 4863
	self.coverBlocking = hugging -- 4864
	local covered = hugging and input.cover.held -- 4865
	if covered then -- 4866
		self.coveredFlash = 0.5 -- 4867
		self:flashSet("掩体挡下", 0.5) -- 4868
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4869
		e.fireCd = FIRE_COOLDOWN -- 4874
		return -- 4875
	end -- 4875
	if self.invulnT > 0 then -- 4877
		e.fireCd = FIRE_COOLDOWN -- 4878
		return -- 4879
	end -- 4879
	self.invulnT = INVULN_HIT_TICKS -- 4881
	self.hp = self.hp - 1 -- 4882
	self:emit("actorHit", { -- 4883
		target = "player", -- 4883
		amount = 1, -- 4883
		hp = self.hp, -- 4883
		maxHp = self.maxHp, -- 4883
		enemyX = e.x -- 4883
	}) -- 4883
	self:flashSet( -- 4884
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4884
		0.7 -- 4884
	) -- 4884
	e.fireCd = FIRE_COOLDOWN -- 4885
	if self.hp <= 0 then -- 4886
		self:gateFailed() -- 4887
	end -- 4887
end -- 4849
function Play.prototype.blockedByCover(self, enemy, p) -- 4892
	local b = self:coverAt(p) -- 4893
	if b == nil then -- 4894
		return nil -- 4895
	end -- 4895
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4897
end -- 4892
function Play.prototype.gateFailed(self) -- 4901
	local ____temp_149 -- 4902
	if self.room.story == nil then -- 4902
		____temp_149 = nil -- 4902
	else -- 4902
		____temp_149 = self.room.story.gate -- 4902
	end -- 4902
	local g = ____temp_149 -- 4902
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4903
	self.hp = self.maxHp -- 4904
	self.gateTick = 0 -- 4905
	self.gateSpawned = 0 -- 4906
	self.enemies = {} -- 4907
	self.gateFailCount = self.gateFailCount + 1 -- 4908
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4910
	self.player.y = 0 -- 4911
	self.player.vy = 0 -- 4912
	self.player.depth = 0 -- 4913
	self.player.depthSpeed = 0 -- 4914
	self.player.onGround = true -- 4915
	self.player.crouch = false -- 4916
	self.player.h = SOLDIER_H -- 4917
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4918
	self.partner.y = 0 -- 4919
	self.partner.vy = 0 -- 4920
	self.partner.depth = 0 -- 4921
	self.partner.depthSpeed = 0 -- 4922
	self.partner.onGround = true -- 4923
	self.cam.x = self.player.x -- 4924
	self.phase = "gate-idle" -- 4925
	self.phaseTick = 0 -- 4926
	self.coverHug = false -- 4927
	self.coverBlocking = false -- 4928
	self.coverEntity = "" -- 4929
	self.gateNeedConfirm = true -- 4930
	self.gateRestartArmed = false -- 4931
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4932
end -- 4901
function Play.prototype.finishOutsideCart(self) -- 4936
	self.redCartMemoryT = 30 -- 4937
	if self.run.story ~= nil then -- 4938
		self.run.story.segments.outside_cart = true -- 4939
		self.run.story.segments.outside_memory = true -- 4940
	end -- 4940
	self.sessionDirty = true -- 4942
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4943
end -- 4936
function Play.prototype.stepInteract(self, dt, input) -- 4946
	local p = self.player -- 4947
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4948
	local calmUsed = self.calmConsumed -- 4949
	self.calmConsumed = false -- 4950
	local calming = self.escort.state == "calming" -- 4952
	self.focusCart = false -- 4953
	if self.room.key == "outside" then -- 4954
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4955
	end -- 4955
	if not calmUsed and not calming then -- 4958
		self:stepCart(dt, input) -- 4959
	end -- 4959
	if calmUsed then -- 4963
		self:flashSet("安抚 · 敲两下", 0.8) -- 4964
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4965
		if self.knockT > 0 then -- 4967
			self.knocks = self.knocks + 1 -- 4968
		else -- 4968
			self.knocks = 1 -- 4970
		end -- 4970
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4972
		self.knockT = 1.2 -- 4973
		if self.knocks >= 2 then -- 4974
			self:flashSet("敲两下", 0.8) -- 4975
			self.knocks = 0 -- 4976
		else -- 4976
			self:flashSet("敲一下", 0.5) -- 4978
		end -- 4978
	elseif self.knockT > 0 then -- 4980
		self.knockT = self.knockT - dt -- 4981
		if self.knockT <= 0 then -- 4982
			self.knocks = 0 -- 4983
		end -- 4983
	end -- 4983
	local i = 0 -- 4988
	do -- 4988
		i = 0 -- 4989
		while i < #self.room.marks do -- 4989
			do -- 4989
				local m = self.room.marks[i + 1] -- 4990
				if m.kind ~= 0 then -- 4991
					goto __continue829 -- 4992
				end -- 4992
				local subjects = {self.partner, self.player} -- 4994
				local k = 0 -- 4995
				do -- 4995
					k = 0 -- 4996
					while k < #subjects do -- 4996
						do -- 4996
							local s = subjects[k + 1] -- 4997
							if not s.alive then -- 4998
								goto __continue832 -- 4999
							end -- 4999
							local dx = s.x - m.x -- 5001
							local dy = s.y - m.y -- 5002
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5003
								self.checkpoint = m.x -- 5004
								self.checkpointCartAxle = self.cartAxle -- 5005
								if self.isCampaign then -- 5007
									self:captureCheckpoint(m.x) -- 5008
								end -- 5008
								if self.room.cart.bodyW > 0 then -- 5010
									if self.cartDocked then -- 5011
										self:flashSet("检查点 · 车已落窝", 1) -- 5012
									else -- 5012
										self:flashSet("检查点 · 车还没到位", 1) -- 5014
									end -- 5014
								else -- 5014
									self:flashSet("检查点", 1) -- 5017
								end -- 5017
							end -- 5017
						end -- 5017
						::__continue832:: -- 5017
						k = k + 1 -- 4996
					end -- 4996
				end -- 4996
			end -- 4996
			::__continue829:: -- 4996
			i = i + 1 -- 4989
		end -- 4989
	end -- 4989
	self:checkCarryGate() -- 5023
end -- 4946
function Play.prototype.bottleAimHeld(self, input) -- 5026
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 5027
end -- 5026
function Play.prototype.cancelBottleAim(self, input) -- 5031
	self.aimHold = 0 -- 5032
	self.bottleAimX = -1 -- 5033
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 5034
end -- 5031
function Play.prototype.bottleOnShelf(self) -- 5037
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 5038
end -- 5037
function Play.prototype.canPickUpBottle(self) -- 5041
	local bottle = self.room.bottle -- 5042
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 5043
		return false -- 5043
	end -- 5043
	local dx = self.player.x - bottle.x -- 5044
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 5045
	return dx * dx + dy * dy < 56 * 56 -- 5046
end -- 5041
function Play.prototype.stepVillage(self, dt, input) -- 5050
	if self.room.key ~= "village" then -- 5051
		return -- 5052
	end -- 5052
	local p = self.player -- 5054
	local scav = self.room.scavenger -- 5055
	if input.interact.pressed and self:canPickUpBottle() then -- 5058
		self.hasBottle = true -- 5059
		self:flashSet("拾起瓶子", 0.8) -- 5060
	end -- 5060
	if self.hasBottle then -- 5064
		local kbmMouseAim = input:isKbmMode() and input.inside -- 5065
		local rawAimHeld = self:bottleAimHeld(input) -- 5066
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 5067
		if input.bottleCanceled then -- 5068
			self:cancelBottleAim(input) -- 5069
		elseif self.bottleAimCancelLatch then -- 5070
			self.bottleAimCancelLatch = rawAimHeld -- 5071
		elseif rawAimHeld then -- 5072
			self.aimHold = self.aimHold + dt -- 5073
			if self.aimHold > 1.2 then -- 5074
				self.aimHold = 1.2 -- 5075
			end -- 5075
			local cached = self:bottleEnd() -- 5079
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 5080
				local bx = self.room.basinX -- 5082
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 5083
				if dBasin <= 38 then -- 5084
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 5085
				end -- 5085
			end -- 5085
			self.bottleAimX = cached.x -- 5088
			self.bottleAimY = cached.y -- 5089
			self.bottleAimDepth = cached.depth -- 5090
			self.bottleAimHitBasin = cached.hitBasin -- 5091
		else -- 5091
			if rawAimReleased then -- 5093
				if self.aimHold < 0.12 then -- 5094
					self:flashSet( -- 5095
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 5096
						0.9 -- 5099
					) -- 5099
				else -- 5099
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 5102
					self:throwBottle(____end) -- 5105
				end -- 5105
			end -- 5105
			self:cancelBottleAim() -- 5108
		end -- 5108
	else -- 5108
		self.aimHold = 0 -- 5111
		self.bottleAimX = -1 -- 5112
		self.bottleAimCancelLatch = false -- 5113
	end -- 5113
	local fly = self.bottleFly -- 5118
	if fly ~= nil then -- 5119
		fly.t = fly.t + dt -- 5120
		fly.x = fly.x0 + fly.vx * fly.t -- 5121
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5122
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5123
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5124
			self:landBottle(fly) -- 5125
		end -- 5125
	end -- 5125
	if self.bottleLandT > 0 then -- 5128
		self.bottleLandT = self.bottleLandT - dt -- 5129
	end -- 5129
	if scav ~= nil then -- 5132
		self:stepScav(dt, scav) -- 5133
	end -- 5133
	local line = self.room.passLine -- 5136
	if line ~= nil and not self.passed and p.x >= line then -- 5137
		self.passed = true -- 5138
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5139
	end -- 5139
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 5142
	if underTable then -- 5143
		self.footHintT = self.footHintT - 1 -- 5144
		if self.footHintT <= 0 then -- 5145
			self.footHintT = 90 -- 5146
			local scavX = self.scavX -- 5147
			local near = math.abs(scavX - p.x) < 120 -- 5148
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5149
			local heard = self.scavState == "chase" or near and not walkingAway -- 5150
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5151
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5152
		end -- 5152
	else -- 5152
		self.footHintT = 0 -- 5155
	end -- 5155
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5158
		self.ditchHinted = true -- 5159
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5160
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5161
	end -- 5161
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5164
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5166
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5167
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5168
	end -- 5168
end -- 5050
function Play.prototype.bottleEnd(self) -- 5173
	if self.bottleMapper ~= nil then -- 5174
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5175
		hit.x = math.max( -- 5176
			self.room.minX + 12, -- 5176
			math.min(self.room.maxX - 12, hit.x) -- 5176
		) -- 5176
		return hit -- 5177
	end -- 5177
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5179
	local clampedX = math.max( -- 5182
		self.room.minX + 12, -- 5182
		math.min(self.room.maxX - 12, aim.x) -- 5182
	) -- 5182
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5183
	return {x = clampedX, y = g, depth = 0} -- 5184
end -- 5173
function Play.prototype.throwBottle(self, ____end) -- 5188
	local tx = ____end.x -- 5189
	local ty = ____end.y -- 5190
	local p = self.player -- 5191
	local dir = tx >= p.x and 1 or -1 -- 5193
	p.facing = dir -- 5194
	local x0 = p.x + dir * 10 -- 5195
	local y0 = p.y + p.h * 0.7 -- 5196
	self.bottleTargetX = tx -- 5197
	self.bottleTargetY = ty -- 5198
	self.bottleSurfaceY = ty -- 5199
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5200
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5201
	self.bottleFly = { -- 5202
		x = x0, -- 5202
		y = y0, -- 5202
		x0 = x0, -- 5202
		y0 = y0, -- 5202
		vx = vx, -- 5202
		vy = vy, -- 5202
		t = 0, -- 5202
		startDepth = p.depth, -- 5202
		target = ____end -- 5202
	} -- 5202
	self.hasBottle = false -- 5203
	self:flashSet("投出", 0.4) -- 5204
	self:emit( -- 5205
		"bottleThrown", -- 5205
		{ -- 5205
			fromX = x0, -- 5206
			fromY = y0, -- 5207
			targetX = tx, -- 5208
			targetY = ty, -- 5209
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5210
		} -- 5210
	) -- 5210
end -- 5188
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5215
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5216
		return "soft" -- 5217
	end -- 5217
	local ____hitBasin_150 = hitBasin -- 5219
	if ____hitBasin_150 == nil then -- 5219
		____hitBasin_150 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5219
	end -- 5219
	if ____hitBasin_150 then -- 5219
		return "iron" -- 5220
	end -- 5220
	return "brick" -- 5222
end -- 5215
function Play.prototype.landBottle(self, fly) -- 5226
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5227
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5228
	local s = self.room.scavenger -- 5229
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5230
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5231
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5232
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5233
	self.bottleFly = nil -- 5234
	self.bottleTargetX = -1 -- 5235
	self.bottleTargetY = 0 -- 5236
	self.bottleSurfaceY = -1 -- 5237
	self.bottleLandX = x -- 5238
	self.bottleLandY = y -- 5239
	self.bottleLandDepth = fly.target.depth -- 5240
	self.bottleLandSurface = surface -- 5241
	self.bottleLandT = 0.9 -- 5242
	self:emit("bottleLanded", { -- 5243
		x = x, -- 5244
		y = y, -- 5245
		surface = surface, -- 5246
		heard = heard, -- 5247
		resonance = surface == "iron", -- 5248
		stallTicks = heard and stallTicks or 0, -- 5249
		scavState = self.scavState -- 5250
	}) -- 5250
	self:hearBottle(x, surface) -- 5252
end -- 5226
function Play.prototype.hearBottle(self, x, surface) -- 5256
	if surface == nil then -- 5256
		surface = "brick" -- 5256
	end -- 5256
	local s = self.room.scavenger -- 5257
	if s == nil then -- 5258
		return -- 5259
	end -- 5259
	if surface == "soft" then -- 5261
		self:flashSet("落在软土 · 没出声", 0.8) -- 5262
		return -- 5263
	end -- 5263
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5265
	if math.abs(x - self.scavX) > effRange then -- 5266
		self:flashSet("落地 · 他没听见", 0.6) -- 5267
		return -- 5268
	end -- 5268
	self.scavState = "turn" -- 5270
	self.scavT = s.hearTicks -- 5271
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5272
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5273
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5274
end -- 5256
function Play.prototype.stepScav(self, dt, s) -- 5278
	if self.scavState == "chase" then -- 5280
		return -- 5281
	end -- 5281
	if self.scavState == "turn" then -- 5283
		self.scavT = self.scavT - 1 -- 5284
		if self.scavT <= 0 then -- 5285
			self.scavState = "walk" -- 5286
		end -- 5286
		return -- 5288
	end -- 5288
	if self.scavState == "walk" then -- 5290
		local d = self.scavTargetX - self.scavX -- 5291
		if math.abs(d) < 4 then -- 5292
			self.scavState = "stall" -- 5293
			self.scavT = s.stallTicks + self.scavStallBonus -- 5294
			self.scavStallBonus = 0 -- 5295
			return -- 5296
		end -- 5296
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5298
		return -- 5299
	end -- 5299
	if self.scavState == "stall" then -- 5301
		self.scavT = self.scavT - 1 -- 5302
		if self.scavT <= 0 then -- 5303
			self.scavState = "back" -- 5304
		end -- 5304
		return -- 5306
	end -- 5306
	if self.scavState == "back" then -- 5308
		local home = math.max( -- 5309
			s.x0, -- 5309
			math.min(s.x1, self.scavX) -- 5309
		) -- 5309
		if math.abs(home - self.scavX) < 2 then -- 5310
			self.scavState = "patrol" -- 5311
			return -- 5312
		end -- 5312
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5314
		return -- 5315
	end -- 5315
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5317
	if self.scavX >= s.x1 then -- 5318
		self.scavX = s.x1 -- 5319
		self.scavDir = -1 -- 5320
	elseif self.scavX <= s.x0 then -- 5321
		self.scavX = s.x0 -- 5322
		self.scavDir = 1 -- 5323
	end -- 5323
end -- 5278
function Play.prototype.stepCart(self, dt, input) -- 5331
	local p = self.player -- 5332
	local c = self.room.cart -- 5333
	if self.gripping then -- 5335
		if not input.interact.held then -- 5336
			self.gripping = false -- 5337
			self:flashSet("松开车把", 0.4) -- 5338
			return -- 5339
		end -- 5339
	else -- 5339
		if not input.interact.pressed then -- 5342
			return -- 5343
		end -- 5343
		if not self:cartHandleInReach(p) then -- 5345
			return -- 5346
		end -- 5346
		local track = c.depth or 0 -- 5348
		if self:limitDepth(p, track) ~= track then -- 5349
			return -- 5350
		end -- 5350
		p.depth = track -- 5352
		p.depthSpeed = 0 -- 5353
		self.gripping = true -- 5354
		self:flashSet("握住车把", 0.4) -- 5355
		return -- 5356
	end -- 5356
	if self.cartDocked then -- 5359
		return -- 5360
	end -- 5360
	local dir = input.moveX -- 5362
	if dir == 0 then -- 5363
		return -- 5364
	end -- 5364
	local lo = math.min(c.startX, c.endX) -- 5366
	local hi = math.max(c.startX, c.endX) -- 5367
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5368
	if next < lo then -- 5369
		next = lo -- 5370
	end -- 5370
	if next > hi then -- 5372
		next = hi -- 5373
	end -- 5373
	local delta = next - self.cartAxle -- 5375
	if delta == 0 then -- 5376
		return -- 5377
	end -- 5377
	self.cartAxle = next -- 5379
	p.x = p.x + delta -- 5380
	p.facing = dir > 0 and 1 or -1 -- 5381
	self:slideX(p, 0) -- 5382
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5383
		self.gripping = false -- 5384
		self:flashSet("跟不上了，脱手", 0.6) -- 5385
		return -- 5386
	end -- 5386
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5388
		self.cartDocked = true -- 5389
		self.gripping = false -- 5390
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5391
		self:flashSet("车轮落窝", 1.2) -- 5392
		if self.room.key == "outside" then -- 5393
			self:finishOutsideCart() -- 5394
		end -- 5394
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5396
		self:flashSet("车轮回到起点", 0.5) -- 5397
	end -- 5397
end -- 5331
function Play.prototype.requestRoom(self, key, reason) -- 5405
	if self.wantRoom ~= "" then -- 5408
		return -- 5409
	end -- 5409
	self.wantRoom = key -- 5411
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5412
end -- 5405
function Play.prototype.checkCarryGate(self) -- 5419
	if self.room.key == "checkpoint" then -- 5420
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5421
			self.carryCartAxle = self.cartAxle -- 5422
			self.carryCartDocked = self.cartDocked -- 5423
			self:requestRoom("gate", "检查站出口") -- 5424
			self:flashSet("出检查站 · 城门", 1.2) -- 5425
		end -- 5425
		return -- 5427
	end -- 5427
	if self.room.key == "outside" then -- 5429
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5432
			self.carryCartAxle = self.cartAxle -- 5433
			self.carryCartDocked = self.cartDocked -- 5434
			self:requestRoom("village", "墙根走完") -- 5435
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5436
		end -- 5436
	end -- 5436
end -- 5419
function Play.prototype.aimAt(self, wx, wy) -- 5443
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5444
	self.aimX = s.x -- 5445
	self.aimY = s.y -- 5446
end -- 5443
function Play.prototype.shoot(self, a) -- 5449
	if self.isCampaign and self.reloadT > 0 then -- 5450
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5451
		return -- 5452
	end -- 5452
	local ox = a.x + a.facing * 8 -- 5454
	local muzzleY = a.y + a.h * 0.72 -- 5455
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5456
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5458
	local dx = aim.x - ox -- 5461
	local dy = aim.y - oy -- 5462
	local len = math.sqrt(dx * dx + dy * dy) -- 5463
	if len < 0.001 then -- 5464
		dx = a.facing -- 5465
		dy = 0 -- 5466
	else -- 5466
		dx = dx / len -- 5468
		dy = dy / len -- 5469
	end -- 5469
	if dx ~= 0 then -- 5471
		a.facing = dx > 0 and 1 or -1 -- 5472
	end -- 5472
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5475
	local hitEnemy = self:raycastEnemies(ray) -- 5476
	local tEnemy = hitEnemy.t -- 5477
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5478
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5479
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5480
	local tWall = solid.t -- 5481
	local rawEffect = self:consumeReloadEffect() -- 5483
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5484
	local reloadEffect = rawEffect -- 5485
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5487
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5488
	self.trace = { -- 5490
		x0 = ox, -- 5490
		y0 = oy, -- 5490
		x1 = ox + dx * t, -- 5490
		y1 = oy + dy * t, -- 5490
		hit = hit -- 5490
	} -- 5490
	self.traceT = 0.12 -- 5491
	self:applyFireDanger(ox) -- 5492
	local killed = false -- 5493
	if hit then -- 5494
		local i = hitEnemy.index -- 5495
		local e = self.enemies[i + 1] -- 5496
		local impactY = oy + dy * tEnemy -- 5497
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5498
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5499
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5500
			local pushRank = self:talentRank("push_force") -- 5501
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5502
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5503
			e.hitT = 0.3 -- 5504
			if reloadEffect == "push" then -- 5505
				local kb = 46 + 24 * pushRank -- 5506
				e.x = math.max( -- 5507
					self.room.minX + 20, -- 5507
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5507
				) -- 5507
				if pushRank > 0 then -- 5508
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5509
				end -- 5509
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5511
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5512
			else -- 5512
				self:flashSet( -- 5514
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5514
					0.8 -- 5514
				) -- 5514
			end -- 5514
			self:emit("shotResolved", { -- 5516
				hit = true, -- 5517
				enemyIndex = i, -- 5517
				enemyX = e.x, -- 5517
				aimX = aim.x, -- 5517
				aimY = aim.y, -- 5517
				impactX = ox + dx * t, -- 5518
				impactY = oy + dy * t, -- 5518
				shield = true -- 5518
			}) -- 5518
			self:beginReload() -- 5520
			return -- 5521
		end -- 5521
		e.alive = false -- 5523
		e.hitT = 0.4 -- 5524
		killed = true -- 5525
		self:flashSet("命中", 0.6) -- 5526
		self:dropFor(e) -- 5527
		local lpRank = self:talentRank("lantern_pierce") -- 5528
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5529
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5530
			self:blindNearby(e, blindRadius, i) -- 5531
		end -- 5531
		if reloadEffect == "push" then -- 5533
			local pushRank = self:talentRank("push_force") -- 5534
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5535
			if pushRank > 0 then -- 5536
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5537
			end -- 5537
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5539
		elseif reloadEffect == "echo" then -- 5540
			local echoRank = self:talentRank("echo_wide") -- 5541
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5542
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5543
		elseif reloadEffect == "light" then -- 5544
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5545
		end -- 5545
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5547
		self:damageProp(solid.box, 1) -- 5548
	else -- 5548
		self:flashSet("打空", 0.35) -- 5550
	end -- 5550
	if self.isCampaign then -- 5552
		self:beginReload() -- 5553
	end -- 5553
	self:emit("shotResolved", { -- 5555
		hit = hit, -- 5556
		enemyIndex = hit and hitEnemy.index or -1, -- 5557
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5558
		aimX = aim.x, -- 5559
		aimY = aim.y, -- 5560
		impactX = ox + dx * t, -- 5561
		impactY = oy + dy * t -- 5562
	}) -- 5562
end -- 5449
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5567
	local i = 0 -- 5568
	do -- 5568
		i = 0 -- 5569
		while i < #self.enemies do -- 5569
			do -- 5569
				if i == skipIndex then -- 5570
					goto __continue937 -- 5571
				end -- 5571
				local e = self.enemies[i + 1] -- 5573
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5574
					goto __continue937 -- 5575
				end -- 5575
				e.warnT = 0 -- 5577
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5578
				local pushDir = e.x >= center.x and 1 or -1 -- 5579
				e.x = math.max( -- 5580
					self.room.minX + 20, -- 5580
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5580
				) -- 5580
			end -- 5580
			::__continue937:: -- 5580
			i = i + 1 -- 5569
		end -- 5569
	end -- 5569
end -- 5567
function Play.prototype.applyFireDanger(self, shotX) -- 5585
	local ____temp_156 = self.isCampaign and self.run.joined -- 5586
	if ____temp_156 then -- 5586
		local ____opt_151 = self.room.campaign -- 5587
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5587
		if not ____temp_155 then -- 5587
			local ____opt_153 = self.room.campaign -- 5587
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5587
		end -- 5587
		____temp_156 = ____temp_155 -- 5586
	end -- 5586
	local isStorySc = ____temp_156 -- 5586
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5588
		return -- 5589
	end -- 5589
	local dangerX = shotX -- 5591
	local best = -1 -- 5592
	local bestD = 1000000000 -- 5593
	local i = 0 -- 5594
	do -- 5594
		i = 0 -- 5595
		while i < #self.enemies do -- 5595
			do -- 5595
				local e = self.enemies[i + 1] -- 5596
				if not e.alive then -- 5597
					goto __continue943 -- 5598
				end -- 5598
				local d = math.abs(e.x - self.partner.x) -- 5600
				if d < bestD then -- 5601
					bestD = d -- 5602
					best = i -- 5603
				end -- 5603
			end -- 5603
			::__continue943:: -- 5603
			i = i + 1 -- 5595
		end -- 5595
	end -- 5595
	if best >= 0 then -- 5606
		dangerX = self.enemies[best + 1].x -- 5607
	end -- 5607
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5610
		return -- 5611
	end -- 5611
	local exposed = self:childExposed(dangerX) -- 5613
	local before = self.escort.fear -- 5614
	local dangerId = self.nextDangerId -- 5615
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5616
	self.nextDangerId = self.nextDangerId + 1 -- 5617
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5618
	if after > before then -- 5619
		self:flashSet( -- 5620
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5620
			1 -- 5620
		) -- 5620
	elseif not exposed then -- 5621
		self:flashSet("枪声没够到她", 0.5) -- 5622
	end -- 5622
end -- 5585
function Play.prototype.childExposed(self, dangerX) -- 5627
	local c = self.partner -- 5628
	if not c.alive then -- 5629
		return false -- 5630
	end -- 5630
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5632
		self.boxes, -- 5633
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5633
	) then -- 5633
		return false -- 5634
	end -- 5634
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5636
		return false -- 5637
	end -- 5637
	local toDanger = dangerX - c.x -- 5639
	local toPlayer = self.player.x - c.x -- 5640
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5641
		return false -- 5643
	end -- 5643
	return true -- 5645
end -- 5627
function Play.prototype.raycastEnemies(self, ray) -- 5649
	local best = -1 -- 5650
	local bestI = -1 -- 5651
	do -- 5651
		local i = 0 -- 5652
		while i < #self.enemies do -- 5652
			do -- 5652
				local e = self.enemies[i + 1] -- 5653
				if not e.alive then -- 5654
					goto __continue958 -- 5655
				end -- 5655
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5657
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5658
				if t >= 0 and (best < 0 or t < best) then -- 5659
					best = t -- 5660
					bestI = i -- 5661
				end -- 5661
			end -- 5661
			::__continue958:: -- 5661
			i = i + 1 -- 5652
		end -- 5652
	end -- 5652
	return {t = best, index = bestI} -- 5664
end -- 5649
function Play.prototype.raycastWorld(self, ray) -- 5667
	return self:raycastSolid(ray).t -- 5668
end -- 5667
function Play.prototype.raycastSolid(self, ray) -- 5672
	local best = -1 -- 5673
	local bestBox = nil -- 5674
	for ____, box in ipairs(self.boxes) do -- 5675
		do -- 5675
			if box.broken == true or box.hidden == true then -- 5676
				goto __continue963 -- 5677
			end -- 5677
			local t = hitBox(ray, box) -- 5682
			if t > 2 and (best < 0 or t < best) then -- 5684
				best = t -- 5685
				bestBox = box -- 5686
			end -- 5686
		end -- 5686
		::__continue963:: -- 5686
	end -- 5686
	if ray.dy < 0 then -- 5689
		local t = -ray.y / ray.dy -- 5690
		if t >= 0 and (best < 0 or t < best) then -- 5691
			best = t -- 5692
			bestBox = nil -- 5693
		end -- 5693
	end -- 5693
	return {t = best, box = bestBox} -- 5696
end -- 5672
function Play.prototype.dropFor(self, e) -- 5700
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5701
		return -- 5702
	end -- 5702
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5704
		return -- 5705
	end -- 5705
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5707
	local ____self_pickups_157 = self.pickups -- 5708
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5708
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5709
		kind = e.drop, -- 5709
		x = e.x, -- 5709
		y = e.y, -- 5709
		depth = e.depth, -- 5710
		label = label .. " ×1" -- 5710
	} -- 5710
	self:log("掉落 " .. label) -- 5712
end -- 5700
function Play.prototype.damageProp(self, b, amount) -- 5716
	if b.breakable == nil or b.broken == true then -- 5717
		return -- 5718
	end -- 5718
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5720
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5720
	if b.breakable.hp > 0 then -- 5721
		if b.id ~= nil then -- 5722
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5723
			state.hp = b.breakable.hp -- 5724
			self.run.props[b.id] = state -- 5725
		end -- 5725
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5727
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5728
		return -- 5729
	end -- 5729
	b.broken = true -- 5731
	for ____, other in ipairs(self.boxes) do -- 5732
		if other.id ~= nil and other.id == b.id then -- 5733
			other.broken = true -- 5734
		end -- 5734
	end -- 5734
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5737
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5738
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5739
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5740
end -- 5716
function Play.prototype.slideDepth(self, a, distance) -- 5744
	a.depth = self:limitDepth(a, a.depth + distance) -- 5745
end -- 5744
function Play.prototype.limitDepth(self, a, target) -- 5748
	local road = self.room.depth -- 5749
	if road == nil or target == a.depth then -- 5750
		return a.depth -- 5751
	end -- 5751
	local next = math.max( -- 5753
		road.min, -- 5753
		math.min(road.max, target) -- 5753
	) -- 5753
	local half = a.w / 2 -- 5754
	for ____, b in ipairs(self.boxes) do -- 5755
		do -- 5755
			local footprint = b.depth -- 5756
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5757
				goto __continue982 -- 5761
			end -- 5761
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5763
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5764
			if a.depth <= front and next > front then -- 5765
				next = front -- 5766
			elseif a.depth >= back and next < back then -- 5767
				next = back -- 5768
			end -- 5768
		end -- 5768
		::__continue982:: -- 5768
	end -- 5768
	return next -- 5771
end -- 5748
function Play.prototype.cartLatchBounds(self) -- 5775
	if self.room.key ~= "outside" or self.cartDocked then -- 5776
		return nil -- 5776
	end -- 5776
	local arch = self.room.arch -- 5777
	local halfWidth = self.room.cart.bodyW / 2 -- 5778
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5779
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5780
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5781
end -- 5775
function Play.prototype.slideX(self, a, dx) -- 5785
	local nx = a.x + dx -- 5786
	local half = a.w / 2 -- 5787
	local room = self.room -- 5788
	nx = math.max( -- 5789
		room.minX + half, -- 5789
		math.min(room.maxX - half, nx) -- 5789
	) -- 5789
	local i = 0 -- 5790
	do -- 5790
		i = 0 -- 5791
		while i < #self.boxes do -- 5791
			do -- 5791
				local b = self.boxes[i + 1] -- 5792
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5793
					goto __continue991 -- 5794
				end -- 5794
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5796
					goto __continue991 -- 5797
				end -- 5797
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5799
					goto __continue991 -- 5800
				end -- 5800
				if nx + half > b.x0 and nx - half < b.x1 then -- 5802
					if a.x <= b.x0 then -- 5803
						nx = b.x0 - half -- 5804
					elseif a.x >= b.x1 then -- 5805
						nx = b.x1 + half -- 5806
					else -- 5806
						nx = a.x -- 5808
					end -- 5808
				end -- 5808
			end -- 5808
			::__continue991:: -- 5808
			i = i + 1 -- 5791
		end -- 5791
	end -- 5791
	local latch = self:cartLatchBounds() -- 5812
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5813
		if a.x <= latch.x then -- 5815
			nx = latch.x - half -- 5816
		elseif a.x >= latch.x + latch.width then -- 5817
			nx = latch.x + latch.width + half -- 5818
		else -- 5818
			nx = a.x -- 5820
		end -- 5820
	end -- 5820
	a.x = nx -- 5823
end -- 5785
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5827
	local gMul = 1 -- 5828
	if usePlayerFeel == true then -- 5829
		if self.jumpCutActive and a.vy > 80 then -- 5830
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5832
		end -- 5832
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5834
			gMul = 0.8 -- 5835
		elseif not a.onGround and a.vy < -55 then -- 5836
			gMul = 1.24 -- 5837
		end -- 5837
	end -- 5837
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5840
	if a.vy < -900 then -- 5841
		a.vy = -900 -- 5842
	end -- 5842
	local ny = a.y + a.vy * dt -- 5844
	local half = a.w / 2 -- 5845
	if a.vy <= 0 then -- 5846
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5848
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5849
		local ground = self:groundAt( -- 5850
			a.x, -- 5850
			a.y + 0.5 + reach, -- 5850
			half, -- 5850
			a.depth, -- 5850
			crouchRise -- 5850
		) -- 5850
		if ny <= ground then -- 5851
			ny = ground -- 5852
			a.vy = 0 -- 5853
			a.onGround = true -- 5854
		else -- 5854
			a.onGround = false -- 5856
		end -- 5856
	else -- 5856
		a.onGround = false -- 5859
		local i = 0 -- 5860
		do -- 5860
			i = 0 -- 5861
			while i < #self.boxes do -- 5861
				do -- 5861
					local b = self.boxes[i + 1] -- 5862
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5863
						goto __continue1014 -- 5864
					end -- 5864
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5866
						goto __continue1014 -- 5867
					end -- 5867
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5869
						goto __continue1014 -- 5870
					end -- 5870
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5872
						ny = b.y0 - a.h -- 5873
						a.vy = 0 -- 5874
					end -- 5874
				end -- 5874
				::__continue1014:: -- 5874
				i = i + 1 -- 5861
			end -- 5861
		end -- 5861
	end -- 5861
	a.y = ny -- 5878
end -- 5827
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5882
	if depth == nil then -- 5882
		depth = 0 -- 5882
	end -- 5882
	if crouchRise == nil then -- 5882
		crouchRise = 0 -- 5882
	end -- 5882
	local g = -9999 -- 5883
	local i = 0 -- 5884
	do -- 5884
		i = 0 -- 5885
		while i < #self.floors do -- 5885
			local f = self.floors[i + 1] -- 5886
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5887
				g = f.y1 -- 5888
			end -- 5888
			i = i + 1 -- 5885
		end -- 5885
	end -- 5885
	do -- 5885
		i = 0 -- 5891
		while i < #self.boxes do -- 5891
			do -- 5891
				local b = self.boxes[i + 1] -- 5892
				if b.broken == true or b.hidden == true or b.soft == true then -- 5893
					goto __continue1024 -- 5894
				end -- 5894
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5896
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5897
					g = b.y1 -- 5899
				end -- 5899
			end -- 5899
			::__continue1024:: -- 5899
			i = i + 1 -- 5891
		end -- 5891
	end -- 5891
	return g -- 5902
end -- 5882
function Play.prototype.updateCamera(self, dt) -- 5905
	local p = self.player -- 5906
	local tx = p.x + p.facing * 30 -- 5907
	local ty = p.y + CAM_LOOK_UP -- 5908
	local k = math.min(1, CAM_FOLLOW * dt) -- 5909
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5910
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5911
end -- 5905
function Play.prototype.clampCamera(self, w, h) -- 5915
	local room = self.room -- 5916
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5917
	local spanX = room.maxX - room.minX -- 5918
	if spanX <= halfW * 2 then -- 5919
		self.cam.x = (room.minX + room.maxX) / 2 -- 5920
	else -- 5920
		self.cam.x = math.max( -- 5922
			room.minX + halfW, -- 5922
			math.min(room.maxX - halfW, self.cam.x) -- 5922
		) -- 5922
	end -- 5922
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5925
	local spanY = room.height -- 5926
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5927
	if spanY <= halfH * 2 then -- 5928
		self.cam.y = camY -- 5929
	else -- 5929
		self.cam.y = math.max( -- 5931
			camY, -- 5931
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5931
		) -- 5931
	end -- 5931
end -- 5915
function Play.prototype.flashSet(self, text, t) -- 5935
	self.flash = text -- 5936
	self.flashT = t -- 5937
end -- 5935
function Play.prototype.statusText(self) -- 5941
	local p = self.player -- 5942
	local parts = {} -- 5943
	local who = self.childMode and "小满" or "周戍" -- 5944
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5945
	if self.room.key == "prologue" then -- 5947
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5948
		if self.phase == "prologue-wake" then -- 5949
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5950
		elseif self.phase == "prologue-shadow" then -- 5951
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5952
		elseif self.phase == "prologue-escape" then -- 5953
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5954
		elseif self.phase == "prologue-hide" then -- 5955
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5956
		elseif self.phase == "prologue-wait" then -- 5957
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5958
		elseif self.phase == "prologue-give" then -- 5959
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5960
		else -- 5960
			parts[#parts + 1] = "跟随" -- 5962
		end -- 5962
		if self.paused then -- 5964
			parts[#parts + 1] = "已暂停" -- 5965
		end -- 5965
		return table.concat(parts, " · ") -- 5967
	end -- 5967
	if self.room.key == "street" then -- 5969
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5970
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5971
		if self.paused then -- 5972
			parts[#parts + 1] = "已暂停" -- 5973
		end -- 5973
		return table.concat(parts, " · ") -- 5975
	end -- 5975
	if self.room.key == "gate" then -- 5977
		local ____temp_160 -- 5978
		if self.room.story == nil then -- 5978
			____temp_160 = nil -- 5978
		else -- 5978
			____temp_160 = self.room.story.gate -- 5978
		end -- 5978
		local g = ____temp_160 -- 5978
		if g ~= nil then -- 5979
			parts[#parts + 1] = self:gateLabel() -- 5980
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5981
				0, -- 5982
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5982
			))) .. " 秒" -- 5982
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5983
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5984
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5985
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5986
			if self.gateFailCount > 0 then -- 5987
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5988
			end -- 5988
			if self.flash ~= "" then -- 5990
				parts[#parts + 1] = self.flash -- 5991
			end -- 5991
		end -- 5991
		if self.paused then -- 5994
			parts[#parts + 1] = "已暂停" -- 5995
		end -- 5995
		return table.concat(parts, " · ") -- 5997
	end -- 5997
	if self.room.key == "forest" then -- 5999
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6000
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 6001
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 6002
		if self.caughtT > 0 then -- 6003
			parts[#parts + 1] = "复位中" -- 6004
		end -- 6004
		if self.paused then -- 6006
			parts[#parts + 1] = "已暂停" -- 6007
		end -- 6007
		return table.concat(parts, " · ") -- 6009
	end -- 6009
	if self.room.key == "tower" then -- 6011
		if self.phase == "tower-wait" then -- 6012
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 6013
		elseif self.phase == "tower-knock" then -- 6014
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 6015
		elseif self.phase == "tower-enter" then -- 6016
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 6017
		elseif self.phase == "tower-desk" then -- 6018
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 6019
		elseif self.phase == "tower-given" then -- 6020
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 6021
		else -- 6021
			parts[#parts + 1] = "片尾" -- 6023
		end -- 6023
		if self.paused then -- 6025
			parts[#parts + 1] = "已暂停" -- 6026
		end -- 6026
		return table.concat(parts, " · ") -- 6028
	end -- 6028
	if self.room.key == "village" then -- 6030
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6031
		if self.hasBottle then -- 6032
			parts[#parts + 1] = "有瓶" -- 6033
		elseif self.bottleFly ~= nil then -- 6034
			parts[#parts + 1] = "瓶在飞" -- 6035
		else -- 6035
			parts[#parts + 1] = "空手" -- 6037
		end -- 6037
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 6039
		if self.scavChase then -- 6040
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 6041
		end -- 6041
		if self.passed then -- 6043
			parts[#parts + 1] = "已过通行线" -- 6044
		end -- 6044
		if self.paused then -- 6046
			parts[#parts + 1] = "已暂停" -- 6047
		end -- 6047
		return table.concat(parts, " · ") -- 6049
	end -- 6049
	local isChild = self.childMode -- 6052
	if isChild then -- 6053
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 6054
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 6055
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6056
	else -- 6056
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 6058
		if p.rollT > 0 then -- 6059
			parts[#parts + 1] = "翻滚中" -- 6060
		end -- 6060
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 6062
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 6063
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 6064
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 6065
	end -- 6065
	if self.checkpoint >= 0 then -- 6067
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 6068
	end -- 6068
	if self.paused then -- 6070
		parts[#parts + 1] = "已暂停" -- 6071
	end -- 6071
	return table.concat(parts, " · ") -- 6073
end -- 5941
function Play.prototype.aliveEnemies(self) -- 6077
	local n = 0 -- 6078
	local i = 0 -- 6079
	do -- 6079
		i = 0 -- 6080
		while i < #self.enemies do -- 6080
			if self.enemies[i + 1].alive then -- 6081
				n = n + 1 -- 6082
			end -- 6082
			i = i + 1 -- 6080
		end -- 6080
	end -- 6080
	return n -- 6085
end -- 6077
function Play.prototype.threatened(self) -- 6090
	do -- 6090
		local i = 0 -- 6091
		while i < #self.enemies do -- 6091
			local e = self.enemies[i + 1] -- 6092
			if e.alive and e.warnT > 0 then -- 6093
				return true -- 6094
			end -- 6094
			i = i + 1 -- 6091
		end -- 6091
	end -- 6091
	return false -- 6097
end -- 6090
function Play.prototype.gateSecondsLeft(self) -- 6100
	local ____temp_161 -- 6101
	if self.room.story == nil then -- 6101
		____temp_161 = nil -- 6101
	else -- 6101
		____temp_161 = self.room.story.gate -- 6101
	end -- 6101
	local g = ____temp_161 -- 6101
	if g == nil then -- 6102
		return 0 -- 6103
	end -- 6103
	return math.max( -- 6105
		0, -- 6105
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6105
	) -- 6105
end -- 6100
function Play.prototype.gateLabel(self) -- 6108
	if self.phase == "gate-idle" then -- 6109
		return "待就位" -- 6110
	end -- 6110
	if self.phase == "gate-hold" then -- 6112
		return "守点中" -- 6113
	end -- 6113
	if self.phase == "gate-send" then -- 6115
		return "送别" -- 6116
	end -- 6116
	if self.phase == "gate-farewell" then -- 6118
		return "嘱咐 " .. tostring(self.phaseTick) -- 6119
	end -- 6119
	if self.phase == "gate-count" then -- 6121
		return "数数 " .. tostring(self.countTick) -- 6122
	end -- 6122
	return "她走" -- 6124
end -- 6108
function Play.prototype.dogLabel(self) -- 6128
	if self.dogState == "ear" then -- 6129
		return "转耳" -- 6130
	end -- 6130
	if self.dogState == "chase" then -- 6132
		return "追" -- 6133
	end -- 6133
	if self.dogState == "sniff" then -- 6135
		return "停" -- 6136
	end -- 6136
	if self.dogState == "back" then -- 6138
		return "回线" -- 6139
	end -- 6139
	return "巡逻" -- 6141
end -- 6128
function Play.prototype.doorXOf(self) -- 6144
	local ____temp_162 -- 6145
	if self.room.story == nil then -- 6145
		____temp_162 = nil -- 6145
	else -- 6145
		____temp_162 = self.room.story.tower -- 6145
	end -- 6145
	local t = ____temp_162 -- 6145
	return t == nil and 0 or t.doorX -- 6146
end -- 6144
function Play.prototype.scavLabel(self) -- 6150
	if self.scavState == "chase" then -- 6151
		return "追" -- 6152
	end -- 6152
	if self.scavState == "turn" then -- 6154
		return "转头" -- 6155
	end -- 6155
	if self.scavState == "walk" then -- 6157
		return "赶来" -- 6158
	end -- 6158
	if self.scavState == "stall" then -- 6160
		return "停住" -- 6161
	end -- 6161
	if self.scavState == "back" then -- 6163
		return "回位" -- 6164
	end -- 6164
	return "巡逻" -- 6166
end -- 6150
function Play.prototype.hintText(self) -- 6170
	if self.paused then -- 6171
		return "Esc 继续 · R 重置" -- 6172
	end -- 6172
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6176
		if self:threatened() then -- 6177
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6178
		end -- 6178
		if self.coverHug then -- 6180
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6181
		end -- 6181
		if self.coverNear then -- 6183
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6184
		end -- 6184
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6186
	end -- 6186
	if self.flash ~= "" then -- 6188
		return self.flash -- 6189
	end -- 6189
	if self.room.key == "prologue" then -- 6191
		if self.phase == "prologue-wake" then -- 6192
			return "父亲在门外唤 · 小满睁眼" -- 6193
		end -- 6193
		if self.phase == "prologue-shadow" then -- 6195
			return "墙上两道人影 · 碗滚到脚边" -- 6196
		end -- 6196
		if self.phase == "prologue-escape" then -- 6198
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6199
		end -- 6199
		if self.phase == "prologue-hide" then -- 6201
			return "柜门合上 · 屏住呼吸" -- 6202
		end -- 6202
		if self.phase == "prologue-wait" then -- 6204
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6205
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6206
		end -- 6206
		if self.phase == "prologue-give" then -- 6208
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6209
		end -- 6209
		return "她跟着你了 · 两人一起走到门口 680" -- 6211
	end -- 6211
	if self.room.key == "street" then -- 6213
		if self:aliveEnemies() > 0 then -- 6214
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6215
		end -- 6215
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6217
	end -- 6217
	if self.room.key == "gate" then -- 6219
		local ____temp_163 -- 6220
		if self.room.story == nil then -- 6220
			____temp_163 = nil -- 6220
		else -- 6220
			____temp_163 = self.room.story.gate -- 6220
		end -- 6220
		local g = ____temp_163 -- 6220
		if g ~= nil then -- 6221
			if self.phase == "gate-idle" then -- 6222
				if self.gateNeedConfirm then -- 6223
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6224
				end -- 6224
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6226
			end -- 6226
			if self.phase == "gate-hold" then -- 6228
				if self.coveredFlash > 0 then -- 6229
					return "掩体挡下了这一枪 · 别露头" -- 6230
				end -- 6230
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6232
			end -- 6232
			if self.phase == "gate-send" then -- 6234
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6235
			end -- 6235
			if self.phase == "gate-farewell" then -- 6237
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6238
			end -- 6238
			if self.phase == "gate-count" then -- 6240
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6241
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6242
				end -- 6242
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6244
			end -- 6244
			return "她自己走 · 跟着出城门 1120" -- 6246
		end -- 6246
	end -- 6246
	if self.room.key == "forest" then -- 6249
		if self.dogState == "chase" then -- 6250
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6251
		end -- 6251
		if self.dogState == "ear" then -- 6253
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6254
		end -- 6254
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6256
	end -- 6256
	if self.room.key == "tower" then -- 6258
		if self.phase == "tower-wait" then -- 6259
			return "走到门前 445 点一次 E 敲两下" -- 6260
		end -- 6260
		if self.phase == "tower-knock" then -- 6262
			return "敲两下 · 等门开" -- 6263
		end -- 6263
		if self.phase == "tower-given" then -- 6265
			return "递交针套和纸条 · 看登记簿最后一行" -- 6266
		end -- 6266
		return "片尾 · 点 E 再玩一次，回到序章" -- 6268
	end -- 6268
	if self.room.key == "village" then -- 6270
		if self.bottleFly ~= nil then -- 6271
			return "等瓶子落地 · 触地才发声" -- 6272
		end -- 6272
		if self.hasBottle then -- 6274
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6275
		end -- 6275
		if self.passed then -- 6277
			return "右侧暗渠口 · 蹲下向后墙走" -- 6278
		end -- 6278
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6280
	end -- 6280
	if self.room.key == "outside" then -- 6282
		if self.focusCart then -- 6283
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6284
		end -- 6284
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6286
	end -- 6286
	if self.escort.state == "frozen" then -- 6288
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6289
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6290
		end -- 6290
		return "小满吓住了 · 走过去，靠近再点 E" -- 6292
	end -- 6292
	if self.escort.state == "calming" then -- 6294
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6295
	end -- 6295
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6297
end -- 6170
__TS__SetDescriptor( -- 6170
	Play.prototype, -- 6170
	"paused", -- 6170
	{ -- 6170
		get = function(self) -- 6170
			return self.isPaused -- 663
		end, -- 663
		set = function(self, value) -- 664
			self.isPaused = value -- 665
			if value then -- 666
				self.jumpBufT = 0 -- 666
			end -- 666
		end -- 666
	}, -- 666
	true -- 666
) -- 666
return ____exports -- 666
