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
function makeActor(room, index) -- 6169
	local sp = room.spawns -- 6170
	if index < 0 or index >= #sp then -- 6170
		return { -- 6172
			x = 0, -- 6172
			y = 0, -- 6172
			depth = 0, -- 6172
			depthSpeed = 0, -- 6172
			vx = 0, -- 6172
			vy = 0, -- 6172
			w = CHILD_W, -- 6172
			h = CHILD_H, -- 6172
			onGround = true, -- 6172
			facing = 1, -- 6172
			crouch = false, -- 6172
			rollT = 0, -- 6172
			covered = false, -- 6172
			alive = false -- 6172
		} -- 6172
	end -- 6172
	local s = sp[index + 1] -- 6174
	local child = s.h < SOLDIER_H -- 6175
	local ground = room.depth -- 6176
	local depth = ground == nil and 0 or math.max( -- 6177
		ground.min, -- 6177
		math.min(ground.max, s.depth or 0) -- 6177
	) -- 6177
	return { -- 6178
		x = s.x, -- 6179
		y = s.y, -- 6179
		depth = depth, -- 6179
		depthSpeed = 0, -- 6179
		vx = 0, -- 6179
		vy = 0, -- 6179
		w = child and CHILD_W or SOLDIER_W, -- 6180
		h = child and CHILD_H or SOLDIER_H, -- 6181
		onGround = true, -- 6182
		facing = 1, -- 6182
		crouch = false, -- 6182
		rollT = 0, -- 6182
		covered = false, -- 6182
		alive = true -- 6182
	} -- 6182
end -- 6182
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6187
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6188
end -- 6187
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6195
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6196
end -- 6195
function rayInterval(origin, direction, min, max) -- 6203
	if direction == 0 then -- 6203
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6205
	end -- 6205
	local a = (min - origin) / direction -- 6207
	local b = (max - origin) / direction -- 6208
	return { -- 6209
		min = math.min(a, b), -- 6209
		max = math.max(a, b) -- 6209
	} -- 6209
end -- 6209
function hitBox(ray, box) -- 6213
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6214
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6215
	local enter = math.max(0, x.min, y.min) -- 6216
	local leave = math.min(99999, x.max, y.max) -- 6217
	if box.depth ~= nil then -- 6217
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6219
		enter = math.max(enter, depth.min) -- 6220
		leave = math.min(leave, depth.max) -- 6221
	end -- 6221
	return leave >= enter and enter or -1 -- 6223
end -- 6223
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
	if zoom < 1 then -- 298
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
	if key == "prologue" then -- 328
		return "prologue-wait" -- 332
	end -- 332
	if key == "street" then -- 332
		return "street-run" -- 335
	end -- 335
	if key == "gate" then -- 335
		return "gate-idle" -- 338
	end -- 338
	if key == "gatepath" then -- 338
		return "gatepath-start" -- 341
	end -- 341
	if key == "forest" then -- 341
		return "forest-run" -- 344
	end -- 344
	if key == "tower" then -- 344
		return "tower-wait" -- 347
	end -- 347
	if key == "museum" then -- 347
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
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 692
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 694
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 694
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
	if soloRoom then -- 715
		local mp = self.archive.museumPhase -- 718
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 719
	end -- 719
	if wr.story ~= nil then -- 719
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
	if self.isCampaign then -- 731
		self:setupCampaign() -- 733
	else -- 733
		self:buildEnemies() -- 735
	end -- 735
	if resume ~= nil and resume.checkpoint > 0 then -- 735
		self.checkpoint = resume.checkpoint -- 739
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 739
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
			if r.cost.wood ~= nil then -- 771
				cost.wood = r.cost.wood -- 773
			end -- 773
			if r.cost.bell ~= nil then -- 773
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
	if self.archive.artifactOwned then -- 769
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
	if view.justCraftedTimer > 0 then -- 808
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 810
	end -- 810
end -- 802
function Play.prototype.inCraftBenchReach(self) -- 814
	local x = self.player.x - self.room.minX -- 815
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 816
end -- 814
function Play.prototype.openCraftBench(self) -- 820
	if self.room.key ~= "escort3" or self.craftBench.active then -- 820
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
	if not self.craftBench.active then -- 842
		return -- 844
	end -- 844
	self.craftBench.active = false -- 846
	self.craftBench.justCraftedTimer = 0 -- 847
	self.carryOn = true -- 848
	self.run.story.carry = true -- 849
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 850
	self:log("离站背起") -- 851
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 852
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 852
		self:triggerDeferredEscort3Draft() -- 854
	end -- 854
end -- 842
function Play.prototype.triggerDeferredEscort3Draft(self) -- 859
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 859
		return false -- 861
	end -- 861
	if self.run.story.talents == nil then -- 861
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 864
	end -- 864
	local st = self.run.story.talents -- 866
	if not st.deferred and st.room == "escort3" then -- 866
		return false -- 868
	end -- 868
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 870
	if self.useEscortDeathSummary and #st.offers > 0 then -- 870
		self.jumpBufT = 0 -- 872
		self.talentModalActive = true -- 873
	end -- 873
	self.sessionDirty = true -- 875
	return #st.offers > 0 -- 876
end -- 859
function Play.prototype.openTalentDraft(self) -- 880
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 880
		self.jumpBufT = 0 -- 882
		self.talentModalActive = true -- 883
	end -- 883
end -- 880
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 891
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 891
		return false -- 893
	end -- 893
	local recipe = findRecipe(recipeId) -- 895
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 895
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 897
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 898
		return false -- 899
	end -- 899
	local missing = missingMaterials(self.run.inventory, recipe) -- 901
	if #missing > 0 then -- 901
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
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 930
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
	if not self.archive.artifactOwned or self.childMode then -- 945
		return false -- 947
	end -- 947
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 947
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
		if self.run.taken[k] == true then -- 962
			taken[#taken + 1] = k -- 964
		end -- 964
	end -- 964
	local segments = {} -- 967
	for k in pairs(story.segments) do -- 968
		if story.segments[k] == true then -- 968
			segments[#segments + 1] = k -- 970
		end -- 970
	end -- 970
	local props = {} -- 973
	for k in pairs(self.run.props) do -- 974
		local st = self.run.props[k] -- 975
		if st ~= nil then -- 975
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 977
		end -- 977
	end -- 977
	local talentRanks = {} -- 986
	if story.talents ~= nil then -- 986
		local ti = 0 -- 988
		do -- 988
			ti = 0 -- 989
			while ti < #ALL_TALENTS do -- 989
				local tid = ALL_TALENTS[ti + 1] -- 990
				local rk = story.talents.ranks[tid] or 0 -- 991
				if rk > 0 then -- 991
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
		) or nil, -- 1051
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1053
		gateFailCount = self.gateFailCount, -- 1054
		gateNeedConfirm = self.gateNeedConfirm, -- 1055
		hasBottle = self.hasBottle, -- 1056
		villagePassed = self.passed -- 1057
	} -- 1057
end -- 957
function Play.prototype.submitFeIntent(self, intent) -- 1065
	local kind = intent == nil and "" or intent.kind -- 1066
	if kind == "gateReunionHold" then -- 1066
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1066
			return false -- 1069
		end -- 1069
		local holding = intent.holding == true -- 1071
		self.intentGateReunionHold = holding -- 1072
		if not holding and self.phase == "gate-wait" then -- 1072
			if self.handTicks > 0 then -- 1072
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1075
			end -- 1075
			self.handTicks = 0 -- 1077
			self.handArmed = true -- 1078
		end -- 1078
		return true -- 1080
	end -- 1080
	if kind == "reloadOpen" then -- 1080
		local camp = self.room.campaign -- 1083
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1083
			return false -- 1085
		end -- 1085
		self:beginReload() -- 1087
		return self.reloadOpen -- 1088
	end -- 1088
	if kind == "reloadPathPreview" then -- 1088
		local path = intent.path -- 1091
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1092
	end -- 1092
	if kind == "reloadTapNode" then -- 1092
		local node = intent.node -- 1095
		if type(node) == "number" then -- 1095
			self:reloadTapNode(node) -- 1097
			return true -- 1098
		end -- 1098
		return false -- 1100
	end -- 1100
	if kind == "reloadPathCommit" then -- 1100
		local path = intent.path -- 1103
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1103
			local list = path -- 1105
			local i = 0 -- 1106
			do -- 1106
				i = 0 -- 1107
				while i < #list do -- 1107
					do -- 1107
						if i == 0 and list[i + 1] == RELOAD_START then -- 1107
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
	if kind == "reloadCancel" then -- 1115
		self:closeReloadPuzzle() -- 1118
		return true -- 1119
	end -- 1119
	if kind == "craftSubmit" then -- 1119
		local recipeId = intent.recipeId -- 1122
		local requestId = intent.requestId -- 1123
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1123
			return self:craftAtBench(recipeId, requestId) -- 1125
		end -- 1125
		return false -- 1127
	end -- 1127
	if kind == "craftEquip" then -- 1127
		local weaponId = intent.weaponId -- 1130
		if type(weaponId) == "string" then -- 1130
			return self:equipWeapon(weaponId) -- 1132
		end -- 1132
		return false -- 1134
	end -- 1134
	if kind == "craftClose" then -- 1134
		self:closeCraftBench() -- 1137
		return true -- 1138
	end -- 1138
	if kind == "chooseTalent" then -- 1138
		local slot = intent.slot -- 1141
		if type(slot) == "number" then -- 1141
			return self:chooseTalent(slot) -- 1143
		end -- 1143
		return false -- 1145
	end -- 1145
	if kind == "wellPick" then -- 1145
		return self:pickWell() -- 1148
	end -- 1148
	if kind == "museumInteract" then -- 1148
		local target = type(intent.target) == "string" and intent.target or "" -- 1151
		if target == "well_pickup" or target == "well" then -- 1151
			return self:pickWell() -- 1153
		end -- 1153
		if self.room.key ~= "museum" then -- 1153
			return false -- 1156
		end -- 1156
		return self:triggerMuseumIntent(target) -- 1158
	end -- 1158
	return false -- 1160
end -- 1065
function Play.prototype.triggerMuseumIntent(self, target) -- 1164
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1165
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1168
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1169
	if self.phase == "museum-cabinet" then -- 1169
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1169
			self.pendingMuseumIntentTarget = "cabinet" -- 1172
			return true -- 1173
		end -- 1173
	end -- 1173
	if self.phase == "museum-hall" then -- 1173
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1173
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1178
			return true -- 1179
		end -- 1179
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1179
			self.pendingMuseumIntentTarget = "hall" -- 1182
			return true -- 1183
		end -- 1183
	end -- 1183
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1183
		self.pendingMuseumIntentTarget = "lamp" -- 1189
		return true -- 1190
	end -- 1190
	if self.phase == "museum-return" then -- 1190
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1190
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1195
			return true -- 1196
		end -- 1196
	end -- 1196
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1196
		self.pendingMuseumIntentTarget = "done" -- 1200
		return true -- 1201
	end -- 1201
	return false -- 1203
end -- 1164
function Play.prototype.captureCheckpoint(self, id) -- 1207
	local inv = self.run.inventory -- 1208
	self.checkpointSnap = { -- 1209
		id = id, -- 1210
		wood = inv.wood, -- 1211
		bell = inv.bell, -- 1212
		scrap = inv.scrap, -- 1213
		wedge = inv.wedge, -- 1214
		ammo = inv.ammo, -- 1215
		shield = inv.shield, -- 1216
		pass = inv.pass, -- 1217
		quickbelt = inv.quickbelt, -- 1218
		crafted = self.run.story.craftedWeapon, -- 1219
		equipped = self.equippedWeapon, -- 1220
		carry = self.carryOn -- 1221
	} -- 1221
	self.run.story.cp = self.checkpointSnap -- 1223
end -- 1207
function Play.prototype.applyCheckpointSnap(self, id) -- 1227
	local snap = self.run.story.cp -- 1228
	if snap == nil or snap.id ~= id then -- 1228
		return false -- 1230
	end -- 1230
	self.checkpointSnap = snap -- 1232
	local inv = self.run.inventory -- 1233
	inv.wood = snap.wood -- 1234
	inv.bell = snap.bell -- 1235
	inv.scrap = snap.scrap -- 1236
	inv.wedge = snap.wedge -- 1237
	inv.ammo = snap.ammo -- 1238
	inv.shield = snap.shield -- 1239
	inv.pass = snap.pass -- 1240
	inv.quickbelt = snap.quickbelt -- 1241
	self.run.story.craftedWeapon = snap.crafted -- 1242
	self.equippedWeapon = snap.equipped -- 1243
	self.run.story.equippedWeapon = snap.equipped -- 1244
	self.carryOn = snap.carry -- 1245
	self.run.story.carry = snap.carry -- 1246
	self.craftBench.active = false -- 1247
	self:syncCraftBench() -- 1248
	return true -- 1249
end -- 1227
function Play.prototype.restoreStory(self) -- 1252
	local story = self.run.story -- 1253
	if story == nil then -- 1253
		return -- 1255
	end -- 1255
	if story.maxHp > 0 then -- 1255
		self.maxHp = story.maxHp -- 1258
		self.hp = math.max( -- 1259
			1, -- 1259
			math.min(story.hp, story.maxHp) -- 1259
		) -- 1259
	end -- 1259
	self.storyRoute = story.route -- 1261
	self.storySettled = story.settled -- 1262
	self.hpAtGate = story.hpAtGate -- 1263
	self.maxHpAtGate = story.maxHpAtGate -- 1264
	self.handDone = story.handDone -- 1265
	self.lineSaid = story.lineSaid -- 1266
	self.tied = story.handDone -- 1267
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1268
	self.museumReturn = story.museumReturn -- 1269
	story.museumReturn = false -- 1270
	self.escortDone = story.escortDone -- 1271
	self:syncCraftBench() -- 1272
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1272
		self.cartAxle = self.room.cart.endX -- 1274
		self.cartDocked = true -- 1275
	end -- 1275
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1277
	self.waterSeen = story.segments.water_lantern == true -- 1279
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1279
		self:applyCheckpointSnap(self.checkpoint) -- 1282
	end -- 1282
	if self.room.key == "gatepath" and self.carryOn then -- 1282
		self.phase = "gatepath-carry" -- 1286
		self.pathDone = true -- 1287
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1288
	end -- 1288
	if self.room.key == "tower" and story.route == "soldier" then -- 1288
		self.carryOn = false -- 1292
		self.run.story.carry = false -- 1293
		self.player.w = SOLDIER_W -- 1294
		self.player.h = SOLDIER_H -- 1295
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1296
		self.partner = { -- 1297
			x = math.max(self.ox + 408, self.player.x - 24), -- 1298
			y = 0, -- 1299
			depth = 0, -- 1300
			depthSpeed = 0, -- 1301
			vx = 0, -- 1302
			vy = 0, -- 1303
			w = CHILD_W, -- 1304
			h = CHILD_H, -- 1305
			onGround = true, -- 1306
			facing = 1, -- 1307
			crouch = false, -- 1308
			rollT = 0, -- 1309
			covered = false, -- 1310
			alive = true -- 1311
		} -- 1311
	end -- 1311
	if self.room.key == "tower" then -- 1311
		if story.segments.tower_door == true then -- 1311
			self:openTowerDoor() -- 1317
		end -- 1317
		self.towerHanded = story.segments.tower_handover == true -- 1319
		self.deskHold = 0 -- 1320
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1320
			self.phase = story.phase -- 1322
			self.phaseTick = story.phaseTick -- 1323
			if story.phase == "tower-knock" then -- 1323
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1325
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1325
				self:writeTowerNames() -- 1327
			end -- 1327
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1327
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1330
				self.player.y = 0 -- 1331
				if story.route == "soldier" and self.partner.alive then -- 1331
					self.partner.x = self.player.x - 28 -- 1333
					self.partner.y = 0 -- 1334
					self.partner.facing = 1 -- 1335
				end -- 1335
			end -- 1335
		end -- 1335
	end -- 1335
	if self.room.key == "prologue" then -- 1335
		local ph = story.phase -- 1342
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1342
			self.phase = ph -- 1344
			self.phaseTick = story.phaseTick -- 1345
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1346
			self.player.y = 0 -- 1347
			self.player.depth = 0 -- 1348
			self.player.vx = 0 -- 1349
			self.partner.x = self.ox + 300 -- 1350
			self.partner.y = 0 -- 1351
			self.partner.depth = 0 -- 1352
			self.partner.vx = 0 -- 1353
			self.partner.alive = true -- 1354
			if ph == "prologue-follow" then -- 1354
				self.partner.crouch = false -- 1356
				self.partner.h = CHILD_H -- 1357
			else -- 1357
				self.partner.crouch = true -- 1359
				self.partner.h = CHILD_CROUCH_H -- 1360
			end -- 1360
			self.cam.x = self.player.x -- 1362
		end -- 1362
		return -- 1364
	end -- 1364
	if self.room.key ~= "gate" then -- 1364
		return -- 1367
	end -- 1367
	local ____temp_51 -- 1369
	if self.room.story == nil then -- 1369
		____temp_51 = nil -- 1369
	else -- 1369
		____temp_51 = self.room.story.gate -- 1369
	end -- 1369
	local g = ____temp_51 -- 1369
	if g == nil then -- 1369
		return -- 1371
	end -- 1371
	if story.phase == "gate-send" then -- 1371
		self.phase = "gate-send" -- 1375
		self.gateTick = g.holdTicks -- 1376
		self.gateSpawned = #GATE_WAVE_MARKS -- 1377
		self.enemies = {} -- 1378
		self.player.x = self.ox + g.doorX - 40 -- 1379
		self.player.y = 0 -- 1380
		self.player.depth = 0 -- 1381
		self.player.vx = 0 -- 1382
		self.player.vy = 0 -- 1383
		self.player.onGround = true -- 1384
		self.partner.x = self.ox + g.waitX -- 1385
		self.partner.y = 0 -- 1386
		self.partner.depth = 0 -- 1387
		self.partner.alive = true -- 1388
		self.cam.x = self.player.x -- 1389
		self.handTicks = 0 -- 1390
		self.handArmed = false -- 1391
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1392
		return -- 1393
	end -- 1393
	if not story.settled then -- 1393
		return -- 1396
	end -- 1396
	self.gateTick = g.holdTicks -- 1399
	self.gateSpawned = #GATE_WAVE_MARKS -- 1400
	self.enemies = {} -- 1401
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1401
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1403
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1404
		self:swapToChild(g.doorX + 30) -- 1405
		self.countPrevMove = 0 -- 1406
		self.countArmed = false -- 1407
		return -- 1408
	end -- 1408
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1408
		self.phase = story.phase -- 1411
		self.countTick = ____exports.GATE_COUNT_END -- 1412
		self.phaseTick = story.phaseTick -- 1413
		self:swapToChild(g.doorX + 30) -- 1414
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1415
			0, -- 1415
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1415
		) -- 1415
		self.handArmed = false -- 1416
	end -- 1416
end -- 1252
function Play.prototype.buildWorld(self) -- 1421
	local room = self.room -- 1422
	self.boxes = {} -- 1423
	self.floors = {} -- 1424
	local i = 0 -- 1425
	do -- 1425
		i = 0 -- 1426
		while i < #room.floors do -- 1426
			local f = room.floors[i + 1] -- 1427
			local ____self_floors_52 = self.floors -- 1427
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1428
			i = i + 1 -- 1426
		end -- 1426
	end -- 1426
	do -- 1426
		i = 0 -- 1430
		while i < #room.solids do -- 1430
			local s = room.solids[i + 1] -- 1431
			if not s.decorative then -- 1431
				local ____self_boxes_64 = self.boxes -- 1437
				local ____s_x_55 = s.x -- 1438
				local ____temp_56 = s.x + s.w -- 1438
				local ____s_y_57 = s.y -- 1438
				local ____temp_58 = s.y + s.h -- 1438
				local ____temp_53 -- 1439
				if room.depth == nil then -- 1439
					____temp_53 = nil -- 1439
				else -- 1439
					____temp_53 = s.depth -- 1439
				end -- 1439
				local ____temp_59 = s.passable == true -- 1440
				local ____s_label_60 = s.label -- 1440
				local ____s_id_61 = s.id -- 1441
				local ____temp_62 = s.soft == true -- 1441
				local ____temp_63 = s.hidden == true -- 1441
				local ____temp_54 -- 1442
				if s.breakable == nil then -- 1442
					____temp_54 = nil -- 1442
				else -- 1442
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1442
				end -- 1442
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1437
					x0 = ____s_x_55, -- 1438
					x1 = ____temp_56, -- 1438
					y0 = ____s_y_57, -- 1438
					y1 = ____temp_58, -- 1438
					depth = ____temp_53, -- 1439
					passable = ____temp_59, -- 1440
					label = ____s_label_60, -- 1440
					id = ____s_id_61, -- 1441
					soft = ____temp_62, -- 1441
					hidden = ____temp_63, -- 1441
					breakable = ____temp_54, -- 1442
					interact = s.interact -- 1443
				} -- 1443
			end -- 1443
			i = i + 1 -- 1430
		end -- 1430
	end -- 1430
	local arch = room.arch -- 1447
	if arch.h > 0 then -- 1447
		local bottom = arch.y + arch.h -- 1449
		local ____self_boxes_65 = self.boxes -- 1449
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1450
			x0 = arch.x0, -- 1450
			x1 = arch.x1, -- 1450
			y0 = bottom, -- 1450
			y1 = bottom + (arch.thickness or 1), -- 1450
			depth = room.depth, -- 1451
			label = arch.label -- 1451
		} -- 1451
	end -- 1451
	do -- 1451
		i = 0 -- 1453
		while i < #room.stairs do -- 1453
			local st = room.stairs[i + 1] -- 1454
			local n = st.steps + 1 -- 1455
			local stepW = (st.x1 - st.x0) / n -- 1456
			local k = 0 -- 1457
			do -- 1457
				k = 0 -- 1458
				while k < n do -- 1458
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1459
					local x0 = st.x0 + stepW * k -- 1460
					local ____self_boxes_69 = self.boxes -- 1463
					local ____temp_67 = x0 + stepW -- 1464
					local ____temp_68 = -8 -- 1464
					local ____temp_66 -- 1465
					if room.depth == nil then -- 1465
						____temp_66 = nil -- 1465
					else -- 1465
						____temp_66 = st.depth -- 1465
					end -- 1465
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1463
						x0 = x0, -- 1464
						x1 = ____temp_67, -- 1464
						y0 = ____temp_68, -- 1464
						y1 = y, -- 1464
						depth = ____temp_66, -- 1465
						passable = true, -- 1466
						crouchStep = st.crouchStep -- 1466
					} -- 1466
					k = k + 1 -- 1458
				end -- 1458
			end -- 1458
			i = i + 1 -- 1453
		end -- 1453
	end -- 1453
end -- 1421
function Play.prototype.setupCampaign(self) -- 1476
	local wr = self.room -- 1477
	local c = wr.campaign -- 1478
	if c == nil then -- 1478
		return -- 1480
	end -- 1480
	self.roomStartTick = self.run.ticks -- 1482
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1483
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1483
		self.run.joined = true -- 1487
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1487
		local ____self_run_74 = self.run -- 1490
		local ____temp_73 -- 1490
		if wr.key == "s2-drygoods" then -- 1490
			local ____temp_72 = self.run.route ~= "drygoods" -- 1491
			if not ____temp_72 then -- 1491
				local ____opt_70 = self.run.props.s2_board -- 1491
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1491
			end -- 1491
			____temp_73 = ____temp_72 -- 1491
		else -- 1491
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1492
		end -- 1492
		____self_run_74.joined = ____temp_73 -- 1490
	end -- 1490
	local x = wr.minX + 60 -- 1494
	local y = 0 -- 1495
	local depth = 0 -- 1496
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1496
		x = wr.minX + 210 -- 1498
		depth = -32 -- 1499
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1499
		x = wr.minX + 40 -- 1501
		y = 32 -- 1502
		depth = 32 -- 1503
	end -- 1503
	self.player = { -- 1505
		x = x, -- 1506
		y = y, -- 1506
		depth = depth, -- 1506
		depthSpeed = 0, -- 1506
		vx = 0, -- 1506
		vy = 0, -- 1506
		w = SOLDIER_W, -- 1507
		h = SOLDIER_H, -- 1507
		onGround = y <= 0, -- 1507
		facing = 1, -- 1507
		crouch = false, -- 1507
		rollT = 0, -- 1507
		covered = false, -- 1507
		alive = true -- 1507
	} -- 1507
	self.coyoteT = 0 -- 1509
	self.jumpBufT = 0 -- 1510
	self.playerJumped = false -- 1511
	self.jumpCutActive = false -- 1512
	self.partner = { -- 1513
		x = x + 60, -- 1514
		y = y, -- 1514
		depth = depth, -- 1514
		depthSpeed = 0, -- 1514
		vx = 0, -- 1514
		vy = 0, -- 1514
		w = CHILD_W, -- 1515
		h = CHILD_H, -- 1515
		onGround = y <= 0, -- 1515
		facing = 1, -- 1515
		crouch = false, -- 1515
		rollT = 0, -- 1515
		covered = false, -- 1515
		alive = true -- 1515
	} -- 1515
	self.cam.x = x -- 1517
	self.cam.y = y + CAM_LOOK_UP -- 1518
	self.phase = "run" -- 1519
	self.hp = self.maxHp -- 1520
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1520
		if self.run.story.talents == nil then -- 1520
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1523
		end -- 1523
		local st = self.run.story.talents -- 1525
		local variants = ESCORT_VARIANTS[wr.key] -- 1526
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1526
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1528
		else -- 1528
			st.variant = 0 -- 1530
		end -- 1530
		if wr.key == "escort3" then -- 1530
			if st.room ~= "escort3" then -- 1530
				st.room = "escort3" -- 1536
				st.deferred = true -- 1537
				st.offers = {} -- 1538
			end -- 1538
		else -- 1538
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1541
		end -- 1541
	end -- 1541
	self:buildEnemies() -- 1544
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1545
	local i = 0 -- 1546
	do -- 1546
		i = 0 -- 1547
		while i < #self.boxes do -- 1547
			do -- 1547
				local b = self.boxes[i + 1] -- 1548
				if b.id == nil then -- 1548
					goto __continue163 -- 1550
				end -- 1550
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1550
					b.broken = true -- 1554
					goto __continue163 -- 1555
				end -- 1555
				local st = self.run.props[b.id] -- 1557
				if st ~= nil then -- 1557
					b.broken = st.broken -- 1559
					local ____temp_75 -- 1560
					if b.breakable == nil then -- 1560
						____temp_75 = nil -- 1560
					else -- 1560
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1560
					end -- 1560
					b.breakable = ____temp_75 -- 1560
					b.hidden = b.hidden == true and st.revealed ~= true -- 1561
					if b.hidden then -- 1561
						b.broken = true -- 1563
					end -- 1563
				elseif b.hidden == true then -- 1563
					b.broken = true -- 1567
				end -- 1567
			end -- 1567
			::__continue163:: -- 1567
			i = i + 1 -- 1547
		end -- 1547
	end -- 1547
	if wr.cart.bodyW > 0 then -- 1547
		self.cartAxle = wr.cart.startX -- 1571
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1571
			self.cartAxle = wr.cart.endX -- 1573
			self.cartDocked = true -- 1574
		end -- 1574
	end -- 1574
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1577
end -- 1476
function Play.prototype.log(self, line) -- 1580
	local ____self_run_log_76 = self.run.log -- 1580
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1581
	if #self.run.log > 120 then -- 1581
		table.remove(self.run.log, 1) -- 1583
	end -- 1583
end -- 1580
function Play.prototype.buildEnemies(self) -- 1587
	self.enemies = {} -- 1588
	if self.isCampaign then -- 1588
		local variants = ESCORT_VARIANTS[self.room.key] -- 1590
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1591
		local ____useVariant_80 -- 1596
		if useVariant then -- 1596
			local ____temp_79 = #variants - 1 -- 1597
			local ____opt_77 = self.run.story.talents -- 1597
			____useVariant_80 = math.max( -- 1597
				0, -- 1597
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1597
			) -- 1597
		else -- 1597
			____useVariant_80 = 0 -- 1598
		end -- 1598
		local vIdx = ____useVariant_80 -- 1596
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1599
		local i = 0 -- 1600
		do -- 1600
			i = 0 -- 1601
			while i < #spawnList do -- 1601
				local sp = spawnList[i + 1] -- 1602
				local kind = sp.kind or "gunner" -- 1603
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1604
				local sx = useVariant and self.ox + sp.x or sp.x -- 1605
				local ____self_enemies_81 = self.enemies -- 1605
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1606
					x = sx, -- 1607
					y = sp.y, -- 1607
					depth = sp.depth, -- 1607
					w = 26, -- 1607
					h = sp.h, -- 1607
					alive = true, -- 1607
					hitT = 0, -- 1607
					warnT = 0, -- 1607
					fireCd = 40, -- 1607
					kind = kind, -- 1608
					shieldHp = hp, -- 1608
					shieldHpMax = hp, -- 1608
					drop = sp.drop or "none", -- 1608
					homeX = sx, -- 1609
					swingT = 0, -- 1609
					awake = false, -- 1609
					squad = i -- 1609
				} -- 1609
				i = i + 1 -- 1601
			end -- 1601
		end -- 1601
		return -- 1612
	end -- 1612
	if self.room.key == "checkpoint" then -- 1612
		local ____self_enemies_82 = self.enemies -- 1612
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1615
			x = self.ox + 430, -- 1615
			y = 0, -- 1615
			w = 26, -- 1615
			h = 84, -- 1615
			alive = true, -- 1615
			hitT = 0, -- 1615
			warnT = 0, -- 1615
			fireCd = 0 -- 1615
		} -- 1615
		local ____self_enemies_83 = self.enemies -- 1615
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1616
			x = self.ox + 505, -- 1616
			y = 0, -- 1616
			w = 26, -- 1616
			h = 84, -- 1616
			alive = true, -- 1616
			hitT = 0, -- 1616
			warnT = 0, -- 1616
			fireCd = 0 -- 1616
		} -- 1616
		return -- 1617
	end -- 1617
	if self.room.key == "street" then -- 1617
		local ____self_enemies_84 = self.enemies -- 1617
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1621
			x = self.ox + 340, -- 1621
			y = 0, -- 1621
			w = 26, -- 1621
			h = 84, -- 1621
			alive = true, -- 1621
			hitT = 0, -- 1621
			warnT = 0, -- 1621
			fireCd = 0 -- 1621
		} -- 1621
		local ____self_enemies_85 = self.enemies -- 1621
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1622
			x = self.ox + 560, -- 1622
			y = 0, -- 1622
			w = 26, -- 1622
			h = 84, -- 1622
			alive = true, -- 1622
			hitT = 0, -- 1622
			warnT = 0, -- 1622
			fireCd = 0 -- 1622
		} -- 1622
	end -- 1622
end -- 1587
function Play.prototype.emit(self, name, data) -- 1628
	local ____self_events_86 = self.events -- 1628
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1629
	self.eventSeq = self.eventSeq + 1 -- 1630
	if #self.events > 256 then -- 1630
		table.remove(self.events, 1) -- 1632
	end -- 1632
end -- 1628
function Play.prototype.drainEvents(self) -- 1640
	local out = self.events -- 1641
	self.events = {} -- 1642
	return out -- 1643
end -- 1640
function Play.prototype.adoptEvents(self, events) -- 1652
	if #events == 0 then -- 1652
		return -- 1654
	end -- 1654
	local keep = {} -- 1656
	local i = 0 -- 1657
	do -- 1657
		i = 0 -- 1658
		while i < #events do -- 1658
			do -- 1658
				local e = events[i + 1] -- 1659
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1659
					goto __continue185 -- 1661
				end -- 1661
				keep[#keep + 1] = e -- 1663
			end -- 1663
			::__continue185:: -- 1663
			i = i + 1 -- 1658
		end -- 1658
	end -- 1658
	if #keep == 0 then -- 1658
		return -- 1666
	end -- 1666
	self.events = __TS__ArrayConcat(keep, self.events) -- 1668
	do -- 1668
		i = 0 -- 1669
		while i < #self.events do -- 1669
			self.events[i + 1].seq = i -- 1670
			i = i + 1 -- 1669
		end -- 1669
	end -- 1669
	self.eventSeq = #self.events -- 1672
end -- 1652
function Play.prototype.talentRank(self, talent) -- 1675
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1675
		return self.run.story.talents.ranks[talent] or 0 -- 1677
	end -- 1677
	return 0 -- 1679
end -- 1675
function Play.prototype.reloadNeedTicks(self) -- 1683
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1684
end -- 1683
function Play.prototype.getStoryTalentOffers(self) -- 1688
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1688
		return {} -- 1690
	end -- 1690
	local st = self.run.story.talents -- 1692
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1693
end -- 1688
function Play.prototype.getStoryTalentRanks(self) -- 1697
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1697
		return nil -- 1699
	end -- 1699
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1701
end -- 1697
function Play.prototype.getEscortAttempt(self) -- 1705
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1706
end -- 1705
function Play.prototype.chooseTalent(self, slot) -- 1709
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1709
		return false -- 1711
	end -- 1711
	local st = self.run.story.talents -- 1713
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1714
	if st == nil or talent == nil then -- 1714
		return false -- 1716
	end -- 1716
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1718
	st.offers = {} -- 1719
	self.talentModalActive = false -- 1720
	local extraMsg = "" -- 1721
	if talent == "vitality" then -- 1721
		self.maxHp = self.maxHp + 1 -- 1723
		self.hp = self.hp + 1 -- 1724
		self.run.story.maxHp = self.maxHp -- 1725
		self.run.story.hp = self.hp -- 1726
	elseif talent == "salvage" then -- 1726
		local inv = self.run.inventory -- 1728
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1728
			inv.wood = inv.wood + 1 -- 1730
			extraMsg = " · 得木纹筹×1" -- 1731
		else -- 1731
			inv.bell = inv.bell + 1 -- 1733
			extraMsg = " · 得铃纹筹×1" -- 1734
		end -- 1734
		self:syncCraftBench() -- 1736
	end -- 1736
	self.sessionDirty = true -- 1738
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1739
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1740
	return true -- 1741
end -- 1709
function Play.prototype.beginReload(self) -- 1748
	self.reloadT = self:reloadTicks() -- 1749
	local camp = self.room.campaign -- 1750
	if camp ~= nil and camp.reloadPuzzle == true then -- 1750
		self:openReloadPuzzle() -- 1752
	end -- 1752
end -- 1748
function Play.prototype.openReloadPuzzle(self) -- 1757
	self.jumpBufT = 0 -- 1758
	self.reloadOpen = true -- 1759
	self.reloadAnswerTicks = 0 -- 1760
	self.reloadWorldTicks = 0 -- 1761
	self.reloadPath = {RELOAD_START} -- 1762
	self.reloadPendingEffect = "" -- 1763
	self.reloadTryCount = self.reloadTryCount + 1 -- 1764
	self:emit( -- 1765
		"reloadOpen", -- 1765
		{ -- 1765
			tryCount = self.reloadTryCount, -- 1765
			needTicks = self:reloadNeedTicks() -- 1765
		} -- 1765
	) -- 1765
end -- 1757
function Play.prototype.closeReloadPuzzle(self) -- 1769
	self.reloadOpen = false -- 1770
	self.reloadAnswerTicks = 0 -- 1771
	self.reloadWorldTicks = 0 -- 1772
	self.reloadPath = {RELOAD_START} -- 1773
	self.reloadPendingEffect = "" -- 1774
end -- 1769
function Play.prototype.reloadTapNode(self, node) -- 1781
	if not self.reloadOpen then -- 1781
		return -- 1783
	end -- 1783
	local path = self.reloadPath -- 1785
	local last = path[#path] -- 1786
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1786
		self.reloadPath = {RELOAD_START} -- 1788
		self:emit("reloadInvalid", {node = node, at = last}) -- 1789
		return -- 1790
	end -- 1790
	path[#path + 1] = node -- 1792
	if node ~= RELOAD_TARGET then -- 1792
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1794
		return -- 1795
	end -- 1795
	if not reloadPathValid(path) then -- 1795
		self.reloadPath = {RELOAD_START} -- 1798
		self:emit("reloadInvalid", {node = node, at = last}) -- 1799
		return -- 1800
	end -- 1800
	self.reloadPendingEffect = reloadEffectOf(path) -- 1802
	self.reloadOpen = false -- 1803
	self.reloadT = 0 -- 1804
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1805
	self:flashSet( -- 1808
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1808
		1.4 -- 1808
	) -- 1808
end -- 1781
function Play.prototype.consumeReloadEffect(self) -- 1812
	local e = self.reloadPendingEffect -- 1813
	if e ~= "" then -- 1813
		self.reloadPendingEffect = "" -- 1815
	end -- 1815
	return e -- 1817
end -- 1812
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1824
	if count == nil then -- 1824
		count = 1 -- 1824
	end -- 1824
	if delayTicks == nil then -- 1824
		delayTicks = 60 -- 1824
	end -- 1824
	local best = -1 -- 1825
	local bestD = 1000000000 -- 1826
	local i = 0 -- 1827
	local woken = {} -- 1828
	local n = 0 -- 1829
	while n < count do -- 1829
		best = -1 -- 1831
		bestD = 1000000000 -- 1832
		do -- 1832
			i = 0 -- 1833
			while i < #self.enemies do -- 1833
				do -- 1833
					if woken[i] == true then -- 1833
						goto __continue219 -- 1835
					end -- 1835
					local e = self.enemies[i + 1] -- 1837
					if not e.alive then -- 1837
						goto __continue219 -- 1839
					end -- 1839
					local d = math.abs(e.x - from.x) -- 1841
					if d < bestD then -- 1841
						bestD = d -- 1843
						best = i -- 1844
					end -- 1844
				end -- 1844
				::__continue219:: -- 1844
				i = i + 1 -- 1833
			end -- 1833
		end -- 1833
		if best < 0 then -- 1833
			break -- 1848
		end -- 1848
		woken[best] = true -- 1850
		local e = self.enemies[best + 1] -- 1851
		e.awake = true -- 1852
		e.warnT = 0 -- 1853
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1854
		n = n + 1 -- 1855
	end -- 1855
	if n == 0 then -- 1855
		return -- 1858
	end -- 1858
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1860
end -- 1824
function Play.prototype.reloadTicks(self) -- 1863
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1864
end -- 1863
function Play.prototype.update(self, dt, input) -- 1867
	self:syncCraftBench() -- 1868
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1868
		self:closeCraftBench() -- 1870
		return -- 1871
	end -- 1871
	if input.pause.pressed then -- 1871
		self.paused = not self.paused -- 1874
	end -- 1874
	if self.flashT > 0 then -- 1874
		self.flashT = self.flashT - dt -- 1877
		if self.flashT <= 0 then -- 1877
			self.flash = "" -- 1879
		end -- 1879
	end -- 1879
	if self.traceT > 0 then -- 1879
		self.traceT = self.traceT - dt -- 1883
		if self.traceT <= 0 then -- 1883
			self.trace = nil -- 1885
		end -- 1885
	end -- 1885
	if self.paused then -- 1885
		self:updateCamera(dt) -- 1889
		return -- 1890
	end -- 1890
	if self.escortFailed then -- 1890
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1894
		self:updateCamera(dt) -- 1895
		return -- 1896
	end -- 1896
	if self.craftBench.active then -- 1896
		self:updateCamera(dt) -- 1901
		return -- 1902
	end -- 1902
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1902
		self:updateCamera(dt) -- 1906
		return -- 1907
	end -- 1907
	if self.reloadOpen then -- 1907
		local needTicks = self:reloadNeedTicks() -- 1913
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1914
		if self.reloadAnswerTicks > needTicks then -- 1914
			self.reloadOpen = false -- 1916
			self.reloadPendingEffect = "" -- 1917
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1918
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1919
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1919
			self:updateCamera(dt) -- 1921
			return -- 1922
		else -- 1922
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1924
		end -- 1924
	end -- 1924
	self.ticks = self.ticks + 1 -- 1928
	if self.invulnT > 0 then -- 1928
		self.invulnT = self.invulnT - 1 -- 1932
	end -- 1932
	if self.isCampaign then -- 1932
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1932
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1935
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1936
	end -- 1936
	local p = self.player -- 1938
	self:stepPlayer(p, dt, input) -- 1939
	self:refreshCover(p, input) -- 1941
	if self.carryOn then -- 1941
		self:carryPose() -- 1943
	end -- 1943
	if self.isCampaign then -- 1943
		self:stepCampaign(dt, input) -- 1946
		if not self.carryOn then -- 1946
			self:stepCampaignPartner(dt) -- 1948
		end -- 1948
	end -- 1948
	self:stepEnemies(dt, input) -- 1953
	if not self.isCampaign then -- 1953
		self:stepStory(dt, input) -- 1955
		self:stepEscort(dt, input) -- 1956
		self:stepVillage(dt, input) -- 1957
		self:stepChase(dt, input) -- 1958
		self:stepInteract(dt, input) -- 1959
	end -- 1959
	self:updateGate() -- 1961
	self:updateCamera(dt) -- 1962
	self:syncStory() -- 1964
end -- 1867
function Play.prototype.needsCrouch(self, a) -- 1968
	for ____, box in ipairs(self.boxes) do -- 1969
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1969
			return true -- 1974
		end -- 1974
	end -- 1974
	return false -- 1977
end -- 1968
function Play.prototype.coverAt(self, a) -- 1984
	local best = nil -- 1985
	local bestGap = 24 -- 1986
	local half = a.w / 2 -- 1987
	local i = 0 -- 1988
	do -- 1988
		i = 0 -- 1989
		while i < #self.boxes do -- 1989
			do -- 1989
				local b = self.boxes[i + 1] -- 1990
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1990
					goto __continue253 -- 1992
				end -- 1992
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1992
					goto __continue253 -- 1995
				end -- 1995
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1997
				if gap < bestGap then -- 1997
					bestGap = gap -- 1999
					best = b -- 2000
				end -- 2000
			end -- 2000
			::__continue253:: -- 2000
			i = i + 1 -- 1989
		end -- 1989
	end -- 1989
	return best -- 2003
end -- 1984
function Play.prototype.nearCover(self, a) -- 2006
	return self:coverAt(a) ~= nil -- 2007
end -- 2006
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2011
	if enemy == nil then -- 2011
		return false -- 2013
	end -- 2013
	local fromRight = enemy.x >= a.x -- 2015
	local edge = fromRight and b.x0 or b.x1 -- 2016
	local ____fromRight_89 -- 2017
	if fromRight then -- 2017
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2017
	else -- 2017
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2018
	end -- 2018
	local between = ____fromRight_89 -- 2017
	local separation = enemy.x - a.x -- 2019
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2020
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2021
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2022
end -- 2011
function Play.prototype.nearestEnemy(self, a) -- 2025
	local best -- 2026
	local bestD = 1000000000 -- 2027
	local i = 0 -- 2028
	do -- 2028
		i = 0 -- 2029
		while i < #self.enemies do -- 2029
			do -- 2029
				local e = self.enemies[i + 1] -- 2030
				if not e.alive then -- 2030
					goto __continue262 -- 2032
				end -- 2032
				local d = math.abs(e.x - a.x) -- 2034
				if d < bestD then -- 2034
					bestD = d -- 2036
					best = e -- 2037
				end -- 2037
			end -- 2037
			::__continue262:: -- 2037
			i = i + 1 -- 2029
		end -- 2029
	end -- 2029
	return best -- 2040
end -- 2025
function Play.prototype.refreshCover(self, a, input) -- 2044
	if self.childMode then -- 2044
		self.coverNear = false -- 2046
		self.coverHug = false -- 2047
		self.coverEntity = "" -- 2048
		self.coverBlocking = false -- 2049
		a.covered = false -- 2050
		return -- 2051
	end -- 2051
	local b = self:coverAt(a) -- 2053
	self.coverNear = b ~= nil -- 2054
	a.covered = self.coverNear and input.cover.held -- 2055
	self.coverHug = a.covered -- 2056
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2057
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2058
		b, -- 2058
		a, -- 2058
		self:nearestEnemy(a) -- 2058
	) -- 2058
end -- 2044
function Play.prototype.cartHandleInReach(self, a) -- 2062
	if a == nil then -- 2062
		a = self.player -- 2062
	end -- 2062
	local c = self.room.cart -- 2063
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2063
		return false -- 2065
	end -- 2065
	local handleX = self.cartAxle + c.handleOffset -- 2067
	local ____table_childMode_90 -- 2068
	if self.childMode then -- 2068
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2069
	else -- 2069
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2070
	end -- 2070
	local depthOk = ____table_childMode_90 -- 2068
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2071
end -- 2062
function Play.prototype.nearLowLedge(self, a, facing) -- 2076
	if facing == nil then -- 2076
		facing = a.facing -- 2076
	end -- 2076
	local reach = 26 -- 2077
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2078
	local x1 = x0 + reach -- 2079
	local i = 0 -- 2080
	do -- 2080
		i = 0 -- 2081
		while i < #self.boxes do -- 2081
			do -- 2081
				local b = self.boxes[i + 1] -- 2082
				if b.passable or b.broken or b.hidden or b.soft then -- 2082
					goto __continue271 -- 2083
				end -- 2083
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2083
					goto __continue271 -- 2085
				end -- 2085
				local rise = b.y1 - a.y -- 2087
				if rise > 0 and rise <= LEDGE_RISE then -- 2087
					return true -- 2089
				end -- 2089
			end -- 2089
			::__continue271:: -- 2089
			i = i + 1 -- 2081
		end -- 2081
	end -- 2081
	return false -- 2092
end -- 2076
function Play.prototype.stepPlayer(self, a, dt, input) -- 2095
	a.depthSpeed = 0 -- 2096
	if not a.alive then -- 2096
		return -- 2098
	end -- 2098
	local isChild = self.childMode -- 2100
	local lowArch = isChild and self:needsCrouch(a) -- 2102
	if self:storyLocked() then -- 2102
		a.vx = 0 -- 2105
		a.crouch = isChild and lowArch -- 2106
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2107
		self.coyoteT = 0 -- 2108
		self.jumpBufT = 0 -- 2109
		self.playerJumped = false -- 2110
		self.jumpCutActive = false -- 2111
		self:fallY(a, dt) -- 2112
		return -- 2113
	end -- 2113
	if not isChild and self.escort.state == "calming" then -- 2113
		a.crouch = false -- 2117
		a.h = SOLDIER_H -- 2118
		a.vx = 0 -- 2119
		self.coyoteT = 0 -- 2120
		self.jumpBufT = 0 -- 2121
		self.playerJumped = false -- 2122
		self.jumpCutActive = false -- 2123
		self:fallY(a, dt) -- 2124
		return -- 2125
	end -- 2125
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2127
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2128
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2129
	local nearCover = not isChild and self:nearCover(a) -- 2130
	a.covered = nearCover and input.cover.held -- 2131
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2133
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2134
	if a.onGround then -- 2134
		self.coyoteT = 0.09 -- 2138
		self.playerJumped = false -- 2139
		self.jumpCutActive = false -- 2140
	else -- 2140
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2142
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2142
			self.jumpCutActive = true -- 2144
		end -- 2144
	end -- 2144
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2144
		self.jumpBufT = 0 -- 2148
	elseif input.jump.pressed then -- 2148
		self.jumpBufT = 0.1 -- 2150
		self.bufferedJumpReleased = input.jump.released -- 2151
	else -- 2151
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2153
		if self.jumpBufT > 0 and input.jump.released then -- 2153
			self.bufferedJumpReleased = true -- 2154
		end -- 2154
	end -- 2154
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2154
		a.rollT = 0 -- 2159
	end -- 2159
	if a.rollT > 0 then -- 2159
		if a.rollT <= 0.075 then -- 2159
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2159
				a.rollT = 0 -- 2163
				self.jumpBufT = 0 -- 2164
				self:shoot(a) -- 2165
				return -- 2166
			end -- 2166
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2166
				a.rollT = 0 -- 2169
				a.vy = SOLDIER_JUMP -- 2170
				a.onGround = false -- 2171
				self.coyoteT = 0 -- 2172
				self.jumpBufT = 0 -- 2173
				self.playerJumped = true -- 2174
				self.jumpCutActive = self.bufferedJumpReleased -- 2175
				self:flashSet("翻上去", 0.3) -- 2176
				return -- 2177
			end -- 2177
		end -- 2177
		local rollStep = math.min(dt, a.rollT) -- 2180
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2181
		local curveMul = 1.28 - 0.56 * progress -- 2182
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2183
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2184
		a.vx = a.facing * rollSpd * curveMul -- 2185
		self:slideX(a, a.vx * rollStep) -- 2186
		self:fallY(a, dt, true) -- 2187
		if a.rollT <= 0 then -- 2187
			self:flashSet("翻滚结束", 0.5) -- 2189
		end -- 2189
		return -- 2191
	end -- 2191
	if not isChild and self.jumpBufT > 0 then -- 2191
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2195
		local vault = self:nearLowLedge(a, facing) -- 2196
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2197
		if canVault then -- 2197
			a.facing = facing -- 2199
			self.jumpBufT = 0 -- 2200
			a.vy = SOLDIER_JUMP -- 2201
			a.onGround = false -- 2202
			self.coyoteT = 0 -- 2203
			self.playerJumped = true -- 2204
			self.jumpCutActive = self.bufferedJumpReleased -- 2205
			self:flashSet("翻上去", 0.3) -- 2206
			return -- 2207
		end -- 2207
		if a.onGround then -- 2207
			a.facing = facing -- 2210
			self.jumpBufT = 0 -- 2211
			a.rollT = ROLL_TIME -- 2212
			self:flashSet("翻滚", 0.3) -- 2213
			return -- 2214
		end -- 2214
	end -- 2214
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2218
	if isChild then -- 2218
		if input.cover.held then -- 2218
			speed = CHILD_SLOW -- 2221
		end -- 2221
		if a.crouch then -- 2221
			speed = CHILD_SLOW -- 2224
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2224
			speed = CHILD_SPEED * 1.22 -- 2228
		end -- 2228
	else -- 2228
		if self:isEscortRoom() then -- 2228
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2232
		end -- 2232
		if a.covered then -- 2232
			speed = speed * 0.45 -- 2235
		end -- 2235
	end -- 2235
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2240
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2241
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2243
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2244
	if dir ~= 0 then -- 2244
		a.facing = dir > 0 and 1 or -1 -- 2246
	end -- 2246
	local targetVx = dir * speed * diagonal -- 2249
	if handsBusy then -- 2249
		a.vx = 0 -- 2251
	elseif dir ~= 0 then -- 2251
		local reversing = a.vx * targetVx < -1 -- 2253
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2254
		local maxStep = speed / rampTime * dt -- 2255
		local diffVx = targetVx - a.vx -- 2256
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2257
	else -- 2257
		local stopTime = a.onGround and 0.04 or 0.08 -- 2259
		local maxDecel = speed / stopTime * dt -- 2260
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2261
	end -- 2261
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2265
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2265
		a.vy = CHILD_JUMP -- 2267
		a.onGround = false -- 2268
		self.coyoteT = 0 -- 2269
		self.jumpBufT = 0 -- 2270
		self.playerJumped = true -- 2271
		self.jumpCutActive = self.bufferedJumpReleased -- 2272
		self:flashSet("跳", 0.25) -- 2273
	end -- 2273
	local previousDepth = a.depth -- 2277
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2278
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2279
	self:slideX(a, a.vx * dt) -- 2280
	self:fallY(a, dt, true) -- 2281
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2281
		self:shoot(a) -- 2285
	end -- 2285
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2288
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2289
	if ____temp_93 then -- 2289
		local ____opt_91 = self.room.campaign -- 2289
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2289
	end -- 2289
	if ____temp_93 and wantManualReload then -- 2289
		input.uiRightPressed = false -- 2291
		self:beginReload() -- 2292
	end -- 2292
end -- 2095
function Play.prototype.stepPartner(self, p, dt) -- 2297
	local a = self.partner -- 2298
	if not a.alive then -- 2298
		return -- 2300
	end -- 2300
	a.crouch = false -- 2302
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2303
	a.vx = 0 -- 2304
	a.depthSpeed = 0 -- 2305
	self:fallY(a, dt) -- 2306
end -- 2297
function Play.prototype.stepEscort(self, dt, input) -- 2313
	local a = self.partner -- 2314
	a.depthSpeed = 0 -- 2315
	if not a.alive then -- 2315
		return -- 2317
	end -- 2317
	if self.room.key == "gatepath" then -- 2317
		if self.carryOn then -- 2317
			return -- 2322
		end -- 2322
		local p = self.player -- 2325
		a.depth = p.depth -- 2326
		a.facing = p.facing -- 2327
		a.crouch = false -- 2328
		a.h = CHILD_H -- 2329
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2330
		a.y = p.y -- 2331
		a.vy = 0 -- 2332
		a.vx = p.vx -- 2333
		a.onGround = p.onGround -- 2334
		return -- 2335
	end -- 2335
	if not self:escortOn() then -- 2335
		a.vx = 0 -- 2338
		self:fallY(a, dt) -- 2339
		return -- 2340
	end -- 2340
	local p = self.player -- 2342
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2343
	local hadKnock1 = self.escort.knock1 -- 2344
	local hadKnock2 = self.escort.knock2 -- 2345
	self.calmConsumed = self.escort:update( -- 2346
		input, -- 2346
		p.x, -- 2346
		p.facing, -- 2346
		a.x, -- 2346
		dist -- 2346
	) -- 2346
	if not hadKnock1 and self.escort.knock1 then -- 2346
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2349
	end -- 2349
	if not hadKnock2 and self.escort.knock2 then -- 2349
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2352
	end -- 2352
	a.crouch = self.escort.crouchPose -- 2354
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2355
	if not self.escort.stopped then -- 2355
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2357
		local previousDepth = a.depth -- 2358
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2359
		local distance = math.max( -- 2360
			-travel, -- 2360
			math.min(travel, targetDepth - previousDepth) -- 2360
		) -- 2360
		self:slideDepth(a, distance) -- 2361
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2362
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2362
			a.vy = CHILD_JUMP -- 2364
			a.onGround = false -- 2365
		end -- 2365
	end -- 2365
	local dir = self.escort:moveDir(a.x) -- 2368
	a.vx = dir * CHILD_SPEED -- 2369
	if dir ~= 0 then -- 2369
		a.facing = dir -- 2371
		local before = a.x -- 2372
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2373
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2373
			a.vy = CHILD_JUMP -- 2376
			a.onGround = false -- 2377
		end -- 2377
	end -- 2377
	self:fallY(a, dt) -- 2380
end -- 2313
function Play.prototype.escortOn(self) -- 2384
	if self.room.key == "checkpoint" then -- 2384
		return true -- 2386
	end -- 2386
	if self.room.key == "gatepath" then -- 2386
		return true -- 2389
	end -- 2389
	if self.room.key == "prologue" then -- 2389
		return self.phase == "prologue-follow" -- 2392
	end -- 2392
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2392
		return true -- 2396
	end -- 2396
	return self.room.key == "street" -- 2398
end -- 2384
function Play.prototype.storyLocked(self) -- 2402
	if self.caughtT > 0 then -- 2402
		return true -- 2404
	end -- 2404
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2404
		return true -- 2408
	end -- 2408
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2408
		return true -- 2411
	end -- 2411
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2411
		return true -- 2414
	end -- 2414
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2414
		return true -- 2417
	end -- 2417
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2417
		return true -- 2420
	end -- 2420
	if self.craftBench.active then -- 2420
		return true -- 2424
	end -- 2424
	return false -- 2426
end -- 2402
function Play.prototype.swapToChild(self, x) -- 2430
	local tmp = self.player -- 2431
	self.player = self.partner -- 2432
	self.partner = tmp -- 2433
	self.childMode = true -- 2434
	self.player.alive = true -- 2435
	self.player.x = self.ox + x -- 2436
	self.player.y = 0 -- 2437
	self.player.depth = 0 -- 2438
	self.player.depthSpeed = 0 -- 2439
	self.player.vy = 0 -- 2440
	self.player.vx = 0 -- 2441
	self.player.onGround = true -- 2442
	self.player.crouch = false -- 2443
	self.player.h = CHILD_H -- 2444
	self.player.facing = 1 -- 2445
	self.player.rollT = 0 -- 2446
	self.coyoteT = 0 -- 2447
	self.jumpBufT = 0 -- 2448
	self.playerJumped = false -- 2449
	self.jumpCutActive = false -- 2450
	self.partner.alive = true -- 2451
	self.cam.x = self.player.x -- 2452
end -- 2430
function Play.prototype.swapToSoldier(self, x, childX) -- 2456
	local tmp = self.player -- 2457
	self.player = self.partner -- 2458
	self.partner = tmp -- 2459
	self.childMode = false -- 2460
	self.player.alive = true -- 2461
	self.player.x = self.ox + x -- 2462
	self.player.y = 0 -- 2463
	self.player.depth = 0 -- 2464
	self.player.depthSpeed = 0 -- 2465
	self.player.vy = 0 -- 2466
	self.player.vx = 0 -- 2467
	self.player.onGround = true -- 2468
	self.player.crouch = false -- 2469
	self.player.h = SOLDIER_H -- 2470
	self.player.facing = 1 -- 2471
	self.player.rollT = 0 -- 2472
	self.coyoteT = 0 -- 2473
	self.jumpBufT = 0 -- 2474
	self.playerJumped = false -- 2475
	self.jumpCutActive = false -- 2476
	self.partner.alive = true -- 2477
	self.partner.x = self.ox + childX -- 2478
	self.partner.y = 0 -- 2479
	self.partner.depth = 0 -- 2480
	self.partner.depthSpeed = 0 -- 2481
	self.partner.vx = 0 -- 2482
	self.partner.vy = 0 -- 2483
	self.partner.onGround = true -- 2484
	self.partner.crouch = true -- 2485
	self.partner.h = CHILD_CROUCH_H -- 2486
	self.cam.x = self.player.x -- 2487
end -- 2456
function Play.prototype.stepStory(self, dt, input) -- 2491
	if self.room.key == "prologue" then -- 2491
		self:stepPrologue(dt, input) -- 2493
	elseif self.room.key == "street" then -- 2493
		self:stepStreet(dt, input) -- 2495
	elseif self.room.key == "gate" then -- 2495
		self:stepGate(dt, input) -- 2497
	elseif self.room.key == "gatepath" then -- 2497
		self:stepGatePath() -- 2499
	elseif self.room.key == "tower" then -- 2499
		self:stepTower(dt, input) -- 2501
	elseif self.room.key == "museum" then -- 2501
		self:stepMuseum(dt, input) -- 2503
	end -- 2503
end -- 2491
function Play.prototype.canPersistProgress(self) -- 2509
	return not self.isCampaign and self.run.source == "official" -- 2510
end -- 2509
function Play.prototype.wellWindow(self) -- 2514
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2515
end -- 2514
function Play.prototype.nearWell(self) -- 2520
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2521
end -- 2520
function Play.prototype.pickWell(self) -- 2529
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2529
		return false -- 2531
	end -- 2531
	self.phase = "prologue-well" -- 2533
	self.phaseTick = 0 -- 2534
	self.wellOpen = false -- 2535
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2536
	self:log("旧井拾取") -- 2537
	return true -- 2538
end -- 2529
function Play.prototype.stepPrologue(self, dt, input) -- 2541
	local child = self.partner -- 2542
	if self.museumReturn then -- 2542
		self.museumReturn = false -- 2545
		self.phase = "prologue-wait" -- 2546
		self.phaseTick = 0 -- 2547
		self.player.x = self.ox + 260 -- 2548
		self.player.y = 0 -- 2549
		self.player.depth = 0 -- 2550
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2551
	end -- 2551
	if self.phase == "prologue-wake" then -- 2551
		self.introTick = self.introTick + 1 -- 2555
		if self.introTick == 60 then -- 2555
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2557
		end -- 2557
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2557
			self.phase = "prologue-shadow" -- 2560
			self.introTick = 0 -- 2561
			self:flashSet("门缝里两道影子", 1.2) -- 2562
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2563
		end -- 2563
		return -- 2565
	end -- 2565
	if self.phase == "prologue-shadow" then -- 2565
		self.introTick = self.introTick + 1 -- 2568
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2568
			self.phase = "prologue-escape" -- 2571
			self.introTick = 0 -- 2572
			self.escapeRemaining = self.escapeDuration -- 2573
			self.escapeRetryCount = 0 -- 2574
			self:swapToChild(100) -- 2575
			self:flashSet( -- 2576
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2576
				1.6 -- 2576
			) -- 2576
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2577
		end -- 2577
		return -- 2581
	end -- 2581
	if self.phase == "prologue-escape" then -- 2581
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2584
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2584
			self.phase = "prologue-hide" -- 2587
			self.introTick = 0 -- 2588
			self.player.vx = 0 -- 2589
			self.player.crouch = true -- 2590
			self.player.h = CHILD_CROUCH_H -- 2591
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2592
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2593
			return -- 2597
		end -- 2597
		if self.escapeRemaining <= 0 then -- 2597
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2601
			self.player.x = self.ox + 100 -- 2602
			self.player.y = 0 -- 2603
			self.player.depth = 0 -- 2604
			self.player.vx = 0 -- 2605
			self.player.vy = 0 -- 2606
			self.escapeRemaining = self.escapeDuration -- 2607
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2608
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2609
			return -- 2610
		end -- 2610
		return -- 2612
	end -- 2612
	if self.phase == "prologue-hide" then -- 2612
		self.introTick = self.introTick + 1 -- 2615
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2615
			self.phase = "prologue-wait" -- 2618
			self.phaseTick = 0 -- 2619
			self.introTick = 0 -- 2620
			self:swapToSoldier(260, 300) -- 2621
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2622
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2623
		end -- 2623
		return -- 2625
	end -- 2625
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2628
	if self.phase == "prologue-wait" then -- 2628
		child.crouch = true -- 2630
		child.h = CHILD_CROUCH_H -- 2631
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2631
			self:pickWell() -- 2633
			return -- 2634
		end -- 2634
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2634
			self.archive.museumPhase = "well_reflect" -- 2639
			self.archiveDirty = true -- 2640
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2641
			return -- 2642
		end -- 2642
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2644
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2646
		if near and input.interact.pressed then -- 2646
			self.phase = "prologue-give" -- 2648
			self.phaseTick = 0 -- 2649
			self:flashSet("递出针套", 1) -- 2650
		end -- 2650
		return -- 2652
	end -- 2652
	if self.phase == "prologue-well" then -- 2652
		self.phaseTick = self.phaseTick + 1 -- 2656
		if self.phaseTick == 12 then -- 2656
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2658
		elseif self.phaseTick >= 30 then -- 2658
			self.phase = "prologue-wait" -- 2660
			self.phaseTick = 0 -- 2661
			self.wellTaken = true -- 2662
			self.wellOpen = false -- 2663
			self.run.archive.artifactOwned = true -- 2664
			self.archiveDirty = true -- 2665
			self:emit("artifactFound", { -- 2666
				x = self.ox + self.wellX, -- 2667
				y = 0, -- 2667
				room = "prologue", -- 2667
				once = true, -- 2667
				source = self.run.source -- 2668
			}) -- 2668
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2670
			self:log("井底取到时间穿梭器") -- 2671
		end -- 2671
		return -- 2673
	end -- 2673
	if self.phase == "prologue-give" then -- 2673
		self.phaseTick = self.phaseTick + 1 -- 2676
		if self.phaseTick == 36 then -- 2676
			self:flashSet("针套递过去", 0.9) -- 2678
		elseif self.phaseTick == 108 then -- 2678
			self:flashSet("纸条塞进针套", 1) -- 2680
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2680
			self.phase = "prologue-follow" -- 2682
			self.phaseTick = 0 -- 2683
			child.crouch = false -- 2684
			child.h = CHILD_H -- 2685
			self:flashSet("她跟上了", 1.2) -- 2686
		end -- 2686
		return -- 2688
	end -- 2688
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2688
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2692
		self:requestRoom(next, "序章跟到门口") -- 2693
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2694
	end -- 2694
end -- 2541
function Play.prototype.stepStreet(self, dt, input) -- 2699
	local p = self.player -- 2700
	local c = self.partner -- 2701
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2701
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2703
		self:requestRoom(next, "两人都到街尾") -- 2704
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2705
	end -- 2705
end -- 2699
function Play.prototype.spawnGateWave(self) -- 2709
	local ____self_94, ____gateSpawned_95 = self, "gateSpawned" -- 2709
	local ____self_gateSpawned_96 = ____self_94[____gateSpawned_95] -- 2709
	____self_94[____gateSpawned_95] = ____self_gateSpawned_96 + 1 -- 2710
	local idx = ____self_gateSpawned_96 -- 2710
	local enemy = { -- 2711
		x = self.ox + 620 + idx * 62, -- 2712
		y = 0, -- 2712
		w = 26, -- 2712
		h = 84, -- 2712
		alive = true, -- 2713
		hitT = 0, -- 2713
		warnT = 0, -- 2713
		fireCd = 90 + idx * 45 -- 2713
	} -- 2713
	local ____self_enemies_97 = self.enemies -- 2713
	____self_enemies_97[#____self_enemies_97 + 1] = enemy -- 2715
	return enemy -- 2716
end -- 2709
function Play.prototype.restoreGateSession(self, s) -- 2720
	local ____opt_98 = self.room.story -- 2720
	local g = ____opt_98 and ____opt_98.gate -- 2721
	if g == nil then -- 2721
		return -- 2722
	end -- 2722
	self.gateFailCount = s.gateFailCount or 0 -- 2723
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2723
		return -- 2724
	end -- 2724
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2725
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2726
	self.gateRestartArmed = not self.gateNeedConfirm -- 2727
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2727
		return -- 2728
	end -- 2728
	self.partner.x = g.waitX -- 2729
	if s.phase ~= "gate-hold" then -- 2729
		return -- 2730
	end -- 2730
	self.phase = "gate-hold" -- 2731
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2732
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2732
		local ____opt_100 = s.gateEnemies -- 2732
		local saved = ____opt_100 and ____opt_100[self.gateSpawned + 1] -- 2734
		local enemy = self:spawnGateWave() -- 2735
		if saved ~= nil then -- 2735
			enemy.x = math.max( -- 2738
				self.room.minX, -- 2738
				math.min(self.room.maxX, saved.x) -- 2738
			) -- 2738
			enemy.alive = saved.alive -- 2739
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2740
			enemy.fireCd = saved.fireCd -- 2741
		end -- 2741
	end -- 2741
end -- 2720
function Play.prototype.stepGate(self, dt, input) -- 2747
	local ____temp_102 -- 2748
	if self.room.story == nil then -- 2748
		____temp_102 = nil -- 2748
	else -- 2748
		____temp_102 = self.room.story.gate -- 2748
	end -- 2748
	local g = ____temp_102 -- 2748
	if g == nil then -- 2748
		return -- 2750
	end -- 2750
	local p = self.player -- 2752
	if self.phase == "gate-idle" then -- 2752
		local a = self.partner -- 2755
		local gap = g.waitX - a.x -- 2756
		if math.abs(gap) > 3 then -- 2756
			a.facing = gap > 0 and 1 or -1 -- 2758
			a.vx = a.facing * CHILD_SPEED -- 2759
			local beforeX = a.x -- 2760
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2761
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2761
				a.vy = CHILD_JUMP -- 2763
				a.onGround = false -- 2764
			end -- 2764
			self:fallY(a, dt) -- 2766
		else -- 2766
			a.vx = 0 -- 2768
			a.x = g.waitX -- 2769
		end -- 2769
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2772
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2773
		if self.gateNeedConfirm then -- 2773
			if not input.interact.held then -- 2773
				self.gateRestartArmed = true -- 2778
			end -- 2778
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2778
				self.gateNeedConfirm = false -- 2781
				self.gateRestartArmed = true -- 2782
				self.phase = "gate-hold" -- 2783
				self.gateTick = 0 -- 2784
				self.gateSpawned = 0 -- 2785
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2786
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2787
			end -- 2787
			return -- 2789
		end -- 2789
		if atWinch and atWait then -- 2789
			self.phase = "gate-hold" -- 2792
			self.gateTick = 0 -- 2793
			self.gateSpawned = 0 -- 2794
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2795
		end -- 2795
		return -- 2797
	end -- 2797
	if self.phase == "gate-hold" then -- 2797
		self.gateTick = self.gateTick + 1 -- 2800
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2800
			local idx = self.gateSpawned -- 2803
			self:spawnGateWave() -- 2804
			self:flashSet( -- 2805
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2805
				0.9 -- 2805
			) -- 2805
		end -- 2805
		if self.gateTick == 900 then -- 2805
			self:flashSet("棚布落下", 1) -- 2808
		elseif self.gateTick == 2100 then -- 2808
			self:flashSet("门底透进冷光了", 1) -- 2810
		end -- 2810
		if self.gateTick >= g.holdTicks then -- 2810
			self:captureGateBlood() -- 2815
			self.phase = "gate-send" -- 2816
			self.phaseTick = 0 -- 2817
			self.enemies = {} -- 2819
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2820
		end -- 2820
		return -- 2822
	end -- 2822
	if self.phase == "gate-send" then -- 2822
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2825
		if near and input.interact.pressed then -- 2825
			self:commitRoute() -- 2829
			self:swapToChild(g.doorX + 30) -- 2830
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2831
			self.phaseTick = 0 -- 2832
			self.countTick = 0 -- 2833
			self.countArmed = false -- 2835
			self.countPrevMove = input.moveX -- 2836
			self:flashSet("门开了 · 送她出去", 1.8) -- 2837
		end -- 2837
		return -- 2839
	end -- 2839
	if self.phase == "gate-farewell" then -- 2839
		self.phaseTick = self.phaseTick + 1 -- 2842
		self.countPrevMove = input.moveX -- 2843
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2843
			self.phase = "gate-count" -- 2845
			self.phaseTick = 0 -- 2846
			self.countTick = 0 -- 2847
			self.countArmed = false -- 2848
		end -- 2848
		return -- 2850
	end -- 2850
	if self.phase == "gate-count" then -- 2850
		self.countTick = self.countTick + 1 -- 2853
		if self.countTick == 360 then -- 2853
			self:flashSet("门关上", 0.9) -- 2855
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2855
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2857
			if self.storyRoute == "soldier" then -- 2857
				self.phase = "gate-wait" -- 2863
				self.phaseTick = 0 -- 2864
				self.knocks = 1 -- 2865
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2866
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2868
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2869
			else -- 2869
				self:flashSet("数到二十", 2.2) -- 2871
			end -- 2871
		end -- 2871
		local prevMove = self.countPrevMove -- 2876
		self.countPrevMove = input.moveX -- 2877
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2877
			if prevMove <= 0 and input.moveX > 0 then -- 2877
				self.countArmed = true -- 2880
			end -- 2880
			if self.countArmed and input.moveX > 0 then -- 2880
				self.phase = "gate-walk" -- 2883
				self.phaseTick = 0 -- 2884
				self:flashSet("她迈出第一步", 1.4) -- 2885
				self:emit("storyExit", { -- 2886
					route = "child", -- 2886
					via = "walk", -- 2886
					countTick = self.countTick, -- 2886
					hp = self.hp, -- 2886
					maxHp = self.maxHp -- 2886
				}) -- 2886
			end -- 2886
		end -- 2886
		return -- 2889
	end -- 2889
	if self.phase == "gate-wait" then -- 2889
		self.phaseTick = self.phaseTick + 1 -- 2893
		if self.phaseTick == 12 then -- 2893
			self.knocks = 2 -- 2895
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2896
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2897
		end -- 2897
		local held = input.interact.held or self.intentGateReunionHold -- 2899
		if not held then -- 2899
			if self.handTicks > 0 then -- 2899
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2902
			end -- 2902
			self.handTicks = 0 -- 2904
			self.handArmed = true -- 2905
			return -- 2906
		end -- 2906
		if self.handArmed then -- 2906
			self.handTicks = self.handTicks + 1 -- 2909
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2909
				self.intentGateReunionHold = false -- 2911
				self.phase = "gate-hand" -- 2912
				self.phaseTick = 0 -- 2913
				self.handDone = true -- 2914
				self.tied = true -- 2915
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2916
				if not self.lineSaid then -- 2916
					self.lineSaid = true -- 2918
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2919
				end -- 2919
				self:flashSet("我们走吧。", 3) -- 2921
			end -- 2921
		end -- 2921
		return -- 2924
	end -- 2924
	if self.phase == "gate-hand" then -- 2924
		self.phaseTick = self.phaseTick + 1 -- 2928
		if self.phaseTick == 30 then -- 2928
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2930
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2930
			self:emit("storyExit", { -- 2932
				route = "soldier", -- 2932
				via = "hand", -- 2932
				handTicks = self.handTicks, -- 2932
				hp = self.hp, -- 2932
				maxHp = self.maxHp -- 2932
			}) -- 2932
			self:requestRoom("gatepath", "牵手同行") -- 2933
		end -- 2933
		return -- 2935
	end -- 2935
	if self.phase == "gate-walk" then -- 2935
		if self.player.x >= g.exitX then -- 2935
			self:requestRoom("outside", "走出城门") -- 2940
			self:flashSet("出城门 · 城外", 1.4) -- 2941
		end -- 2941
	end -- 2941
end -- 2747
function Play.prototype.captureGateBlood(self) -- 2950
	self.hpAtGate = self.hp -- 2951
	self.maxHpAtGate = self.maxHp -- 2952
end -- 2950
function Play.prototype.commitRoute(self) -- 2959
	if self.storySettled then -- 2959
		return -- 2961
	end -- 2961
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2963
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2964
	self.hpAtGate = hp -- 2965
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2966
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2967
	self.storySettled = true -- 2968
	self.sessionDirty = true -- 2969
	self:emit("storyRouteLocked", { -- 2970
		route = self.storyRoute, -- 2971
		hp = self.hp, -- 2971
		maxHp = self.maxHp, -- 2971
		hpAtGate = self.hpAtGate, -- 2972
		maxHpAtGate = self.maxHpAtGate -- 2972
	}) -- 2972
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2974
end -- 2959
function Play.prototype.syncStory(self) -- 2978
	local s = self.run.story -- 2979
	if s == nil then -- 2979
		return -- 2981
	end -- 2981
	s.hp = self.hp -- 2983
	s.maxHp = self.maxHp -- 2984
	s.route = self.storyRoute -- 2985
	s.settled = self.storySettled -- 2986
	s.hpAtGate = self.hpAtGate -- 2987
	s.maxHpAtGate = self.maxHpAtGate -- 2988
	s.handDone = self.handDone -- 2989
	s.lineSaid = self.lineSaid -- 2990
	s.tied = self.tied -- 2991
	s.carry = self.carryOn -- 2992
	s.museumReturn = self.museumReturn -- 2993
	s.escortDone = self.escortDone -- 2994
	s.craftedWeapon = self.run.story.craftedWeapon -- 2995
	s.equippedWeapon = self.equippedWeapon -- 2996
	s.ending = self.run.story.ending -- 2997
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 2997
		s.phase = self.phase -- 2999
		s.phaseTick = self.phaseTick -- 3000
	end -- 3000
	if self.room.key == "gate" then -- 3000
		s.countTick = self.countTick -- 3003
		s.handTicks = self.handTicks -- 3004
	end -- 3004
	if self.room.key == "prologue" then -- 3004
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3004
			s.phase = self.phase -- 3009
			s.phaseTick = self.phaseTick -- 3010
		end -- 3010
	end -- 3010
	if self.room.key == "tower" then -- 3010
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3010
			s.phase = self.phase -- 3016
			s.phaseTick = self.phaseTick -- 3017
		end -- 3017
	end -- 3017
end -- 2978
function Play.prototype.stepGatePath(self) -- 3023
	local ____temp_103 -- 3024
	if self.room.story == nil then -- 3024
		____temp_103 = nil -- 3024
	else -- 3024
		____temp_103 = self.room.story.gatepath -- 3024
	end -- 3024
	local gp = ____temp_103 -- 3024
	if self.phase == "gatepath-start" then -- 3024
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3024
			self.carryOn = true -- 3027
			self.phase = "gatepath-carry" -- 3028
			self.phaseTick = 0 -- 3029
			self.pathDone = true -- 3030
			self.escortDone = false -- 3031
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3032
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3033
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3034
		end -- 3034
		return -- 3036
	end -- 3036
	if self.phase == "gatepath-carry" then -- 3036
		self.phaseTick = self.phaseTick + 1 -- 3039
		if self.phaseTick == 20 then -- 3039
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3041
		end -- 3041
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3041
			self:requestRoom(gp.next, "背负进首战") -- 3044
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3045
		end -- 3045
	end -- 3045
end -- 3023
function Play.prototype.carryPose(self) -- 3054
	local p = self.player -- 3055
	local a = self.partner -- 3056
	a.alive = true -- 3057
	a.x = p.x - p.facing * 12 -- 3058
	a.y = p.y + 26 -- 3059
	a.depth = p.depth -- 3060
	a.vx = p.vx -- 3061
	a.vy = 0 -- 3062
	a.onGround = true -- 3063
	a.crouch = false -- 3064
	a.h = CHILD_CROUCH_H -- 3065
	a.facing = p.facing -- 3066
end -- 3054
function Play.prototype.stepMuseum(self, dt, input) -- 3074
	self.partner.alive = false -- 3075
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3076
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3079
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3080
	local intentTarget = self.pendingMuseumIntentTarget -- 3081
	self.pendingMuseumIntentTarget = "" -- 3082
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3083
	if self.phase == "museum-cabinet" then -- 3083
		if atCase and interactHit or intentTarget == "cabinet" then -- 3083
			self.phase = "museum-hall" -- 3086
			self.phaseTick = 0 -- 3087
			if self:canPersistProgress() then -- 3087
				self.archive.museumPhase = "hall_walk" -- 3089
				self.archiveDirty = true -- 3090
			end -- 3090
			self:emit( -- 3092
				"museumStep", -- 3092
				{ -- 3092
					step = "cabinet", -- 3092
					x = self.ox + mu.cabinetX, -- 3092
					persisted = self:canPersistProgress() -- 3092
				} -- 3092
			) -- 3092
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3093
		end -- 3093
		return -- 3095
	end -- 3095
	if self.phase == "museum-hall" then -- 3095
		if intentTarget == "lamp_direct" and nearLamp then -- 3095
			self:emit( -- 3099
				"museumStep", -- 3099
				{ -- 3099
					step = "hall", -- 3099
					x = self.ox + mu.hallX, -- 3099
					persisted = self:canPersistProgress() -- 3099
				} -- 3099
			) -- 3099
			self.phase = "museum-return" -- 3100
			self.phaseTick = 0 -- 3101
			if self:canPersistProgress() then -- 3101
				self.archive.museumPhase = "return_cabinet" -- 3103
				self.archiveDirty = true -- 3104
			end -- 3104
			self:emit( -- 3106
				"museumStep", -- 3106
				{ -- 3106
					step = "lamp", -- 3106
					x = self.ox + mu.lampX, -- 3106
					persisted = self:canPersistProgress() -- 3106
				} -- 3106
			) -- 3106
			self:flashSet("灯 · 转向西窗", 1.8) -- 3107
			return -- 3108
		end -- 3108
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3108
			self.phase = "museum-lamp" -- 3111
			self.phaseTick = 0 -- 3112
			if self:canPersistProgress() then -- 3112
				self.archive.museumPhase = "lamp_turn" -- 3114
				self.archiveDirty = true -- 3115
			end -- 3115
			self:emit( -- 3117
				"museumStep", -- 3117
				{ -- 3117
					step = "hall", -- 3117
					x = self.ox + mu.hallX, -- 3117
					persisted = self:canPersistProgress() -- 3117
				} -- 3117
			) -- 3117
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3118
		end -- 3118
		return -- 3120
	end -- 3120
	if self.phase == "museum-lamp" then -- 3120
		if nearLamp and interactHit then -- 3120
			self.phase = "museum-return" -- 3124
			self.phaseTick = 0 -- 3125
			if self:canPersistProgress() then -- 3125
				self.archive.museumPhase = "return_cabinet" -- 3127
				self.archiveDirty = true -- 3128
			end -- 3128
			self:emit( -- 3130
				"museumStep", -- 3130
				{ -- 3130
					step = "lamp", -- 3130
					x = self.ox + mu.lampX, -- 3130
					persisted = self:canPersistProgress() -- 3130
				} -- 3130
			) -- 3130
			self:flashSet("灯 · 转向西窗", 1.8) -- 3131
		end -- 3131
		return -- 3133
	end -- 3133
	if self.phase == "museum-return" then -- 3133
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3133
			self.phase = "museum-knock" -- 3137
			self.phaseTick = 0 -- 3138
			self:emit( -- 3139
				"museumStep", -- 3139
				{ -- 3139
					step = "knock", -- 3139
					count = 1, -- 3139
					x = self.ox + mu.cabinetX, -- 3139
					persisted = self:canPersistProgress() -- 3139
				} -- 3139
			) -- 3139
			self:flashSet("回柜边 · 第一下", 0.8) -- 3140
		end -- 3140
		return -- 3142
	end -- 3142
	if self.phase == "museum-knock" then -- 3142
		self.phaseTick = self.phaseTick + 1 -- 3145
		if self.phaseTick == 8 then -- 3145
			self:emit( -- 3147
				"museumStep", -- 3147
				{ -- 3147
					step = "knock", -- 3147
					count = 2, -- 3147
					x = self.ox + mu.cabinetX, -- 3147
					persisted = self:canPersistProgress() -- 3147
				} -- 3147
			) -- 3147
			self:flashSet("回柜边 · 第二下", 0.8) -- 3148
		elseif self.phaseTick >= 36 then -- 3148
			self.phase = "museum-done" -- 3150
			self.phaseTick = 0 -- 3151
			if self:canPersistProgress() then -- 3151
				self.archive.museumSeen = true -- 3153
				self.archive.museumPhase = "done" -- 3154
				self.archiveDirty = true -- 3155
			end -- 3155
			self:emit( -- 3157
				"museumDone", -- 3157
				{ -- 3157
					steps = 4, -- 3157
					museumSeen = self.archive.museumSeen, -- 3157
					persisted = self:canPersistProgress() -- 3157
				} -- 3157
			) -- 3157
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3158
			self:log("博物馆 · 回柜边") -- 3159
		end -- 3159
		return -- 3161
	end -- 3161
	if interactHit then -- 3161
		self.museumReturn = true -- 3164
		self:requestRoom("prologue", "回柜边") -- 3165
	end -- 3165
end -- 3074
function Play.prototype.openTowerDoor(self) -- 3169
	self.towerDoorOpen = true -- 3170
	do -- 3170
		local i = 0 -- 3171
		while i < #self.boxes do -- 3171
			if self.boxes[i + 1].id == "tower_door" then -- 3171
				self.boxes[i + 1].hidden = true -- 3173
			end -- 3173
			i = i + 1 -- 3171
		end -- 3171
	end -- 3171
	self.run.story.segments.tower_door = true -- 3176
end -- 3169
function Play.prototype.writeTowerNames(self) -- 3179
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3180
end -- 3179
function Play.prototype.stepTower(self, dt, input) -- 3183
	local ____temp_104 -- 3184
	if self.room.story == nil then -- 3184
		____temp_104 = nil -- 3184
	else -- 3184
		____temp_104 = self.room.story.tower -- 3184
	end -- 3184
	local t = ____temp_104 -- 3184
	if t == nil then -- 3184
		return -- 3186
	end -- 3186
	if self.storyRoute == "soldier" and self.partner.alive then -- 3186
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3190
		local gap = targetX - self.partner.x -- 3191
		if math.abs(gap) > 2 then -- 3191
			local dir = gap > 0 and 1 or -1 -- 3193
			local stepDist = math.min( -- 3194
				math.abs(gap), -- 3194
				SOLDIER_SPEED * dt -- 3194
			) -- 3194
			self.partner.facing = dir -- 3195
			self.partner.vx = dir * SOLDIER_SPEED -- 3196
			local ____self_partner_105, ____x_106 = self.partner, "x" -- 3196
			____self_partner_105[____x_106] = ____self_partner_105[____x_106] + dir * stepDist -- 3197
		else -- 3197
			self.partner.vx = 0 -- 3199
			self.partner.facing = 1 -- 3200
		end -- 3200
	end -- 3200
	if self.phase == "tower-wait" then -- 3200
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3204
		if near and input.interact.pressed then -- 3204
			self.phase = "tower-knock" -- 3206
			self.phaseTick = 0 -- 3207
			self.knocks = 1 -- 3208
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3209
			self:flashSet("叩两下 · 第一声", 0.6) -- 3210
		end -- 3210
		return -- 3212
	end -- 3212
	if self.phase == "tower-knock" then -- 3212
		self.phaseTick = self.phaseTick + 1 -- 3215
		if self.phaseTick == TOWER_REPLY_TICK then -- 3215
			self.knocks = 2 -- 3217
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3218
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3219
		elseif self.phaseTick >= t.knockTicks then -- 3219
			self:openTowerDoor() -- 3221
			self.phase = "tower-enter" -- 3222
			self.phaseTick = 0 -- 3223
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3224
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3225
		end -- 3225
		return -- 3227
	end -- 3227
	if self.phase == "tower-enter" then -- 3227
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3227
			self.phase = "tower-desk" -- 3231
			self.phaseTick = 0 -- 3232
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3233
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3234
		end -- 3234
		return -- 3236
	end -- 3236
	if self.phase == "tower-desk" then -- 3236
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3239
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3240
		if not near or not input.interact.held then -- 3240
			self.deskHold = 0 -- 3242
			return -- 3243
		end -- 3243
		self.deskHold = self.deskHold + 1 -- 3245
		if self.deskHold == 12 then -- 3245
			self:flashSet("针套 · 放在桌上", 1) -- 3247
		elseif self.deskHold == 24 then -- 3247
			self:flashSet("指南针 · 压住纸条", 1) -- 3249
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3249
			self.towerHanded = true -- 3251
			self.deskHold = 0 -- 3252
			self.run.story.segments.tower_handover = true -- 3253
			self.phase = "tower-given" -- 3254
			self.phaseTick = 0 -- 3255
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3256
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3261
		end -- 3261
		return -- 3263
	end -- 3263
	if self.phase == "tower-given" then -- 3263
		local soldier = self.storyRoute == "soldier" -- 3268
		self.phaseTick = self.phaseTick + 1 -- 3269
		if self.phaseTick == TOWER_NAME_TICK then -- 3269
			self:writeTowerNames() -- 3271
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3272
		elseif self.phaseTick == 120 then -- 3272
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3274
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3274
			self.phase = "tower-end" -- 3276
			self.phaseTick = 0 -- 3277
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3278
			if not self.run.finished then -- 3278
				self.run.finished = true -- 3280
				local ending = soldier and "reunion" or "lamp" -- 3281
				self.run.story.ending = ending -- 3282
				local ____soldier_107 -- 3285
				if soldier then -- 3285
					____soldier_107 = self.run.story.segments.escort5 == true -- 3286
				else -- 3286
					____soldier_107 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3287
				end -- 3287
				local played = ____soldier_107 -- 3285
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3288
				if official then -- 3288
					if soldier then -- 3288
						self.run.archive.soldierCleared = true -- 3292
					else -- 3292
						self.run.archive.childCleared = true -- 3294
					end -- 3294
					self.archiveDirty = true -- 3296
				end -- 3296
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3298
				self:emit("endingReached", { -- 3299
					route = soldier and "soldier" or "child", -- 3300
					ending = ending, -- 3301
					official = official, -- 3302
					source = self.run.source, -- 3303
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3304
					childCleared = self.run.archive.childCleared, -- 3305
					soldierCleared = self.run.archive.soldierCleared, -- 3306
					artifactOwned = self.run.archive.artifactOwned, -- 3307
					equipped = self.equippedWeapon -- 3308
				}) -- 3308
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3310
			end -- 3310
		end -- 3310
		return -- 3313
	end -- 3313
	self.phaseTick = self.phaseTick + 1 -- 3315
	local held = input.interact.held or input.retry.held -- 3316
	if self.towerEndMustRelease then -- 3316
		if not held then -- 3316
			self.towerEndMustRelease = false -- 3319
		end -- 3319
		return -- 3321
	end -- 3321
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3323
	if self.phaseTick < waitTicks then -- 3323
		if input.interact.pressed or input.retry.pressed then -- 3323
			self.towerEndMustRelease = held -- 3326
		end -- 3326
		return -- 3328
	end -- 3328
	if input.interact.pressed or input.retry.pressed then -- 3328
		self.restartStory = true -- 3332
		self:requestRoom("prologue", "片尾再玩") -- 3333
		self:flashSet("回到序章", 1.4) -- 3334
	end -- 3334
end -- 3183
function Play.prototype.stepChase(self, dt, input) -- 3339
	if self.caughtT > 0 then -- 3339
		self.caughtT = self.caughtT - dt -- 3341
		if self.caughtT <= 0 then -- 3341
			self:recoverFromCaught() -- 3343
		end -- 3343
		return -- 3345
	end -- 3345
	if self.room.key == "village" then -- 3345
		self:stepScavChase() -- 3348
	elseif self.room.key == "forest" then -- 3348
		self:stepForestRoute() -- 3350
		self:stepDog(dt) -- 3351
		if self.player.x >= self.ox + 1450 then -- 3351
			self:requestRoom("tower", "到林缘北塔") -- 3354
			self:flashSet("林缘 · 北塔", 1.4) -- 3355
		end -- 3355
	end -- 3355
end -- 3339
function Play.prototype.stepScavChase(self) -- 3361
	local s = self.room.scavenger -- 3362
	if s == nil then -- 3362
		return -- 3364
	end -- 3364
	local p = self.player -- 3366
	if self.passed and p.x > self.ox + 440 then -- 3366
		if self.scavChase then -- 3366
			self.scavChase = false -- 3370
			self.scavState = "back" -- 3371
			self.scavT = 0 -- 3372
		end -- 3372
		return -- 3374
	end -- 3374
	local dx = p.x - self.scavX -- 3376
	local dist = math.abs(dx) -- 3377
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3378
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3379
	if not self.scavChase then -- 3379
		if visible then -- 3379
			self.scavSee = self.scavSee + 1 -- 3382
			if self.scavSee >= 24 then -- 3382
				self.scavChase = true -- 3384
				self.scavState = "chase" -- 3385
				self.scavTargetX = p.x -- 3386
				self:flashSet("他看见你了", 1.2) -- 3387
			end -- 3387
		else -- 3387
			self.scavSee = 0 -- 3390
		end -- 3390
		return -- 3392
	end -- 3392
	if hidden then -- 3392
		self.scavSee = 0 -- 3396
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3397
		self.scavT = self.scavT - 1 -- 3398
		if self.scavT <= 0 then -- 3398
			self.scavChase = false -- 3400
			self.scavState = "patrol" -- 3401
			self:flashSet("他失去了目标", 1) -- 3402
		end -- 3402
		return -- 3404
	end -- 3404
	local dir = p.x > self.scavX and 1 or -1 -- 3407
	self.scavX = self.scavX + dir * 96 / 60 -- 3408
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3408
		self:caught() -- 3410
		return -- 3411
	end -- 3411
end -- 3361
function Play.prototype.insideBurrow(self) -- 3415
	local p = self.player -- 3416
	local roof = FOREST_BURROW -- 3417
	local x = p.x - self.ox -- 3418
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3419
end -- 3415
function Play.prototype.stepDog(self, dt) -- 3425
	local ____temp_108 -- 3426
	if self.room.story == nil then -- 3426
		____temp_108 = nil -- 3426
	else -- 3426
		____temp_108 = self.room.story.dog -- 3426
	end -- 3426
	local dog = ____temp_108 -- 3426
	if dog == nil then -- 3426
		return -- 3428
	end -- 3428
	local p = self.player -- 3430
	local ox = self.ox -- 3431
	local dist = math.abs(p.x - self.dogX) -- 3432
	local inBurrowCover = self:insideBurrow() -- 3433
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3434
	local sheltered = inBurrowCover or inBrushCover -- 3438
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3439
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3440
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3441
	if self.dogState == "patrol" then -- 3441
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3443
		if self.dogX < dog.x0 then -- 3443
			self.dogX = dog.x0 -- 3445
			self.dogDir = 1 -- 3446
		elseif self.dogX > dog.x1 then -- 3446
			self.dogX = dog.x1 -- 3448
			self.dogDir = -1 -- 3449
		end -- 3449
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3451
		local twigOffsets = {235, 455, 865, 1115} -- 3452
		local nearTwig = false -- 3453
		local ti = 0 -- 3454
		do -- 3454
			ti = 0 -- 3455
			while ti < #twigOffsets do -- 3455
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3455
					nearTwig = true -- 3457
					break -- 3458
				end -- 3458
				ti = ti + 1 -- 3455
			end -- 3455
		end -- 3455
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3461
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3461
			self.dogState = "ear" -- 3463
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3464
			self.dogTargetX = p.x -- 3465
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3466
		end -- 3466
		return -- 3468
	end -- 3468
	if self.dogState == "ear" then -- 3468
		if sheltered then -- 3468
			self.dogState = "sniff" -- 3472
			self.dogT = 45 -- 3473
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3474
			return -- 3475
		end -- 3475
		self.dogT = self.dogT - 1 -- 3477
		if self.dogT <= 0 then -- 3477
			self.dogState = "chase" -- 3479
			self.dogTargetX = p.x -- 3480
			self:flashSet("狗追来了", 1.4) -- 3481
		end -- 3481
		return -- 3483
	end -- 3483
	if self.dogState == "chase" then -- 3483
		local dir = p.x > self.dogX and 1 or -1 -- 3486
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3487
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3487
			self:caught() -- 3489
			self.dogState = "sniff" -- 3490
			self.dogT = 60 -- 3491
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3491
			self.dogState = "sniff" -- 3493
			self.dogT = 60 -- 3494
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3495
		end -- 3495
		return -- 3497
	end -- 3497
	if self.dogState == "sniff" then -- 3497
		self.dogT = self.dogT - 1 -- 3500
		if self.dogT <= 0 then -- 3500
			self.dogState = "back" -- 3502
		end -- 3502
		return -- 3504
	end -- 3504
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3507
	self.dogX = self.dogX + dir * dog.speed * dt -- 3508
	if math.abs(self.dogX - dog.x0) < 2 then -- 3508
		self.dogX = dog.x0 -- 3510
		self.dogState = "patrol" -- 3511
	end -- 3511
end -- 3425
function Play.prototype.stepForestRoute(self) -- 3516
	local p = self.player -- 3517
	local ox = self.ox -- 3518
	if self.forestPath == "" then -- 3518
		if self:insideBurrow() then -- 3518
			self.forestPath = "burrow" -- 3521
			self.run.story.segments.forest_burrow = true -- 3522
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3523
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3524
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3524
			self.forestPath = "ditch" -- 3526
			self.run.story.segments.forest_ditch = true -- 3527
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3528
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3529
		end -- 3529
	end -- 3529
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3529
		self.waterSeen = true -- 3533
		self.run.story.segments.water_lantern = true -- 3534
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3535
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3536
	end -- 3536
end -- 3516
function Play.prototype.caught(self) -- 3540
	self.caughtT = 1 -- 3541
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3542
end -- 3540
function Play.prototype.recoverFromCaught(self) -- 3546
	local p = self.player -- 3547
	p.x = self.ox + 140 -- 3548
	p.y = 0 -- 3549
	p.vy = 0 -- 3550
	p.vx = 0 -- 3551
	p.onGround = true -- 3552
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3552
		self.scavX = self.room.scavenger.x0 -- 3554
		self.scavState = "patrol" -- 3555
		self.scavSee = 0 -- 3556
		self.scavChase = false -- 3557
		self.scavT = 0 -- 3558
	end -- 3558
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3558
		self.dogX = self.room.story.dog.x0 -- 3561
		self.dogState = "patrol" -- 3562
		self.dogT = 0 -- 3563
	end -- 3563
	self.cam.x = p.x -- 3565
	self.cam.y = p.y + CAM_LOOK_UP -- 3566
	self:flashSet("回到安全点", 1.2) -- 3567
end -- 3546
function Play.prototype.updateGate(self) -- 3571
	if self.room.key ~= "checkpoint" then -- 3571
		self.gateOpen = false -- 3573
		return -- 3574
	end -- 3574
	local function inZone(x) -- 3576
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3576
	end -- 3576
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3577
end -- 3571
function Play.prototype.addItem(self, kind) -- 3583
	local inv = self.run.inventory -- 3584
	if kind == "shield" then -- 3584
		if inv.shield >= TOOL_CAP then -- 3584
			return false -- 3587
		end -- 3587
		inv.shield = inv.shield + 1 -- 3589
		return true -- 3590
	end -- 3590
	if kind == "wedge" then -- 3590
		if inv.wedge >= CONSUMABLE_CAP then -- 3590
			return false -- 3594
		end -- 3594
		inv.wedge = inv.wedge + 1 -- 3596
		return true -- 3597
	end -- 3597
	if kind == "ammo" then -- 3597
		if inv.ammo >= CONSUMABLE_CAP then -- 3597
			return false -- 3601
		end -- 3601
		inv.ammo = inv.ammo + 1 -- 3603
		return true -- 3604
	end -- 3604
	if kind == "scrap" then -- 3604
		inv.scrap = inv.scrap + 1 -- 3608
		return true -- 3609
	end -- 3609
	if kind == "wood" then -- 3609
		inv.wood = inv.wood + 1 -- 3612
		return true -- 3613
	end -- 3613
	if kind == "bell" then -- 3613
		inv.bell = inv.bell + 1 -- 3616
		return true -- 3617
	end -- 3617
	if kind == "pass" then -- 3617
		inv.pass = inv.pass + 1 -- 3620
		return true -- 3621
	end -- 3621
	if kind == "quickbelt" then -- 3621
		inv.quickbelt = inv.quickbelt + 1 -- 3624
		return true -- 3625
	end -- 3625
	return false -- 3627
end -- 3583
function Play.prototype.findBox(self, id) -- 3630
	local i = 0 -- 3631
	do -- 3631
		i = 0 -- 3632
		while i < #self.boxes do -- 3632
			if self.boxes[i + 1].id == id then -- 3632
				return self.boxes[i + 1] -- 3634
			end -- 3634
			i = i + 1 -- 3632
		end -- 3632
	end -- 3632
	return nil -- 3637
end -- 3630
function Play.prototype.findWedgeTarget(self) -- 3641
	local best = nil -- 3642
	local bestD = 0 -- 3643
	local i = 0 -- 3644
	do -- 3644
		i = 0 -- 3645
		while i < #self.boxes do -- 3645
			do -- 3645
				local b = self.boxes[i + 1] -- 3646
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3646
					goto __continue560 -- 3648
				end -- 3648
				if not self:nearBox(b, 26) then -- 3648
					goto __continue560 -- 3651
				end -- 3651
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3653
				if best == nil or d < bestD then -- 3653
					best = b -- 3655
					bestD = d -- 3656
				end -- 3656
			end -- 3656
			::__continue560:: -- 3656
			i = i + 1 -- 3645
		end -- 3645
	end -- 3645
	return best -- 3659
end -- 3641
function Play.prototype.stepCraft(self, input) -- 3667
	local inv = self.run.inventory -- 3668
	local required = math.max( -- 3669
		6, -- 3669
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3669
	) -- 3669
	if self.craftT > 0 then -- 3669
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3669
			self.craftT = 0 -- 3673
			self:flashSet("制作中断", 0.8) -- 3674
			return true -- 3675
		end -- 3675
		self.craftT = self.craftT + 1 -- 3677
		if self.craftT >= required then -- 3677
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3677
				inv.scrap = inv.scrap - 1 -- 3680
				inv.wedge = inv.wedge + 1 -- 3681
				self:flashSet("制得木楔", 1.2) -- 3682
				self:log("制木楔") -- 3683
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3684
			end -- 3684
			self.craftT = 0 -- 3686
		end -- 3686
		return true -- 3688
	end -- 3688
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3688
		self.craftT = 1 -- 3691
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3692
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3693
		return true -- 3694
	end -- 3694
	return false -- 3696
end -- 3667
function Play.prototype.nearBox(self, b, reach) -- 3699
	local p = self.player -- 3700
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3701
end -- 3699
function Play.prototype.nearbyCampaignMechanism(self) -- 3707
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3707
		return nil -- 3708
	end -- 3708
	local p = self.player -- 3709
	local best = nil -- 3710
	local bestD = 1000000000 -- 3711
	local i = 0 -- 3712
	do -- 3712
		i = 0 -- 3713
		while i < #self.boxes do -- 3713
			do -- 3713
				local b = self.boxes[i + 1] -- 3714
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3714
					goto __continue574 -- 3716
				end -- 3716
				if not self:nearBox(b, b.interact.reach or 27) then -- 3716
					goto __continue574 -- 3719
				end -- 3719
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3721
				if d < bestD then -- 3721
					bestD = d -- 3723
					best = b -- 3724
				end -- 3724
			end -- 3724
			::__continue574:: -- 3724
			i = i + 1 -- 3713
		end -- 3713
	end -- 3713
	return best -- 3727
end -- 3707
function Play.prototype.stepCampaign(self, dt, input) -- 3731
	local wr = self.room -- 3732
	local p = self.player -- 3733
	if self.reloadT > 0 then -- 3733
		self.reloadT = self.reloadT - 1 -- 3735
	end -- 3735
	if self.bracedShield ~= nil then -- 3735
		self.bracedShield.x = p.x + p.facing * 26 -- 3739
		self.bracedShield.y = p.y -- 3740
		local shBox = __TS__ArrayFind( -- 3741
			self.boxes, -- 3741
			function(____, b) return b.id == "braced_shield" end -- 3741
		) -- 3741
		if shBox ~= nil then -- 3741
			shBox.x0 = self.bracedShield.x - 15 -- 3743
			shBox.x1 = self.bracedShield.x + 15 -- 3744
			shBox.y0 = self.bracedShield.y -- 3745
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3746
		end -- 3746
	end -- 3746
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3746
		self.run.route = "drygoods" -- 3752
		local ____self_run_111 = self.run -- 3753
		local ____opt_109 = self.run.props.s2_board -- 3753
		____self_run_111.joined = (____opt_109 and ____opt_109.broken) == true -- 3753
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3754
		self:log("转布行线") -- 3755
	end -- 3755
	if wr.key == "escort3" then -- 3755
		if input.interact.pressed and self:inCraftBenchReach() then -- 3755
			self:openCraftBench() -- 3761
			return -- 3762
		end -- 3762
		local ____temp_114 = self.storyRoute == "soldier" -- 3764
		if ____temp_114 then -- 3764
			local ____opt_112 = self.run.story.talents -- 3764
			____temp_114 = (____opt_112 and ____opt_112.deferred) == true -- 3764
		end -- 3764
		if ____temp_114 and p.x >= wr.minX + 940 then -- 3764
			self:triggerDeferredEscort3Draft() -- 3765
		end -- 3765
	end -- 3765
	local i = 0 -- 3769
	do -- 3769
		i = 0 -- 3770
		while i < #self.pickups do -- 3770
			do -- 3770
				local pk = self.pickups[i + 1] -- 3771
				if self.run.taken[pk.id] == true then -- 3771
					goto __continue588 -- 3773
				end -- 3773
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3775
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3776
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3776
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3778
					goto __continue588 -- 3779
				end -- 3779
				if not self:addItem(pk.kind) then -- 3779
					if not self.rejectedPickupsInReach[pk.id] then -- 3779
						self.rejectedPickupsInReach[pk.id] = true -- 3784
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3785
						self:log("满包拒绝 " .. pk.kind) -- 3786
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3787
					end -- 3787
					goto __continue588 -- 3789
				end -- 3789
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3791
				self.run.taken[pk.id] = true -- 3792
				self:flashSet("拾取 " .. pk.label, 1) -- 3793
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3794
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3795
			end -- 3795
			::__continue588:: -- 3795
			i = i + 1 -- 3770
		end -- 3770
	end -- 3770
	self.calmConsumed = false -- 3798
	local ____temp_120 = self.partner.alive and self.run.joined -- 3799
	if ____temp_120 then -- 3799
		local ____opt_115 = self.room.campaign -- 3799
		local ____temp_119 = (____opt_115 and ____opt_115.chapter) == "S" -- 3800
		if not ____temp_119 then -- 3800
			local ____opt_117 = self.room.campaign -- 3800
			____temp_119 = (____opt_117 and ____opt_117.chapter) == "C" -- 3800
		end -- 3800
		____temp_120 = ____temp_119 -- 3799
	end -- 3799
	if ____temp_120 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3799
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3802
		local hadK1 = self.escort.knock1 -- 3803
		local hadK2 = self.escort.knock2 -- 3804
		self.calmConsumed = self.escort:update( -- 3805
			input, -- 3805
			p.x, -- 3805
			p.facing, -- 3805
			self.partner.x, -- 3805
			dist -- 3805
		) -- 3805
		if not hadK1 and self.escort.knock1 then -- 3805
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3807
		end -- 3807
		if not hadK2 and self.escort.knock2 then -- 3807
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3810
		end -- 3810
		self.partner.crouch = self.escort.crouchPose -- 3812
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3813
	end -- 3813
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3813
		self:campaignInteract() -- 3816
	end -- 3816
	self:stepCampaignCart(dt, input) -- 3818
	self:stepCampaignGoal() -- 3819
	self:campaignCheckpoint() -- 3820
end -- 3731
function Play.prototype.campaignCheckpoint(self) -- 3824
	local i = 0 -- 3825
	do -- 3825
		i = 0 -- 3826
		while i < #self.room.marks do -- 3826
			do -- 3826
				local m = self.room.marks[i + 1] -- 3827
				if m.kind ~= 0 then -- 3827
					goto __continue599 -- 3829
				end -- 3829
				local dx = self.player.x - m.x -- 3831
				local dy = self.player.y - m.y -- 3832
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3832
					self.checkpoint = m.x -- 3834
					self:captureCheckpoint(m.x) -- 3835
					self:flashSet("检查点", 1) -- 3836
				end -- 3836
			end -- 3836
			::__continue599:: -- 3836
			i = i + 1 -- 3826
		end -- 3826
	end -- 3826
end -- 3824
function Play.prototype.campaignInteract(self) -- 3842
	local b = self:nearbyCampaignMechanism() -- 3843
	if b ~= nil then -- 3843
		self:useInteract(b) -- 3845
		return -- 3846
	end -- 3846
	local inv = self.run.inventory -- 3848
	if inv.wedge > 0 then -- 3848
		local w = self:findWedgeTarget() -- 3850
		if w ~= nil then -- 3850
			local ____opt_121 = w.breakable -- 3850
			local extraHp = (____opt_121 and ____opt_121.wedgeHp or 1) + self:talentRank("salvage") -- 3852
			if w.breakable ~= nil then -- 3852
				local ____w_breakable_123, ____hp_124 = w.breakable, "hp" -- 3852
				____w_breakable_123[____hp_124] = ____w_breakable_123[____hp_124] + extraHp -- 3854
			end -- 3854
			inv.wedge = inv.wedge - 1 -- 3856
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3857
			self:flashSet( -- 3859
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3859
				1.2 -- 3859
			) -- 3859
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3860
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3861
			return -- 3862
		end -- 3862
		if self:isEscortRoom() then -- 3862
			local p = self.player -- 3865
			local wx = math.max( -- 3866
				self.room.minX + 64, -- 3866
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3866
			) -- 3866
			local hp = 1 + self:talentRank("salvage") -- 3867
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3868
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3869
			local ____self_boxes_125 = self.boxes -- 3869
			____self_boxes_125[#____self_boxes_125 + 1] = { -- 3870
				x0 = wx - 12, -- 3871
				x1 = wx + 12, -- 3872
				y0 = p.y, -- 3873
				y1 = p.y + 48, -- 3874
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3875
				label = "立起的木楔掩体", -- 3876
				id = wid, -- 3877
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3878
			} -- 3878
			inv.wedge = inv.wedge - 1 -- 3880
			self:flashSet( -- 3881
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3881
				1.2 -- 3881
			) -- 3881
			self:log("立木楔掩体") -- 3882
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3883
			return -- 3884
		end -- 3884
	end -- 3884
	if inv.ammo > 0 and self.reloadT > 0 then -- 3884
		self.reloadT = 0 -- 3889
		self:closeReloadPuzzle() -- 3890
		inv.ammo = inv.ammo - 1 -- 3891
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3892
		self:log("用备用弹包") -- 3893
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3894
		return -- 3895
	end -- 3895
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3897
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3897
		local p = self.player -- 3901
		local shHp = 1 + self:talentRank("salvage") -- 3902
		self.bracedShield = { -- 3903
			x = p.x + p.facing * 26, -- 3903
			y = p.y, -- 3903
			w = 30, -- 3903
			h = 64, -- 3903
			hp = shHp -- 3903
		} -- 3903
		local ____self_boxes_126 = self.boxes -- 3903
		____self_boxes_126[#____self_boxes_126 + 1] = { -- 3904
			x0 = self.bracedShield.x - 15, -- 3905
			x1 = self.bracedShield.x + 15, -- 3905
			y0 = p.y, -- 3906
			y1 = p.y + 64, -- 3906
			depth = {min = -46, max = 46}, -- 3906
			label = "架起的残盾", -- 3906
			id = "braced_shield", -- 3906
			soft = true -- 3907
		} -- 3907
		inv.shield = inv.shield - 1 -- 3909
		self:flashSet( -- 3910
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3910
			1.2 -- 3910
		) -- 3910
		self:log("架残盾") -- 3911
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3912
		return -- 3913
	end -- 3913
	if inv.pass > 0 and self.run.joined == false then -- 3913
		inv.pass = inv.pass - 1 -- 3916
		self.run.joined = true -- 3917
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3918
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3919
		return -- 3920
	end -- 3920
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3922
end -- 3842
function Play.prototype.useInteract(self, b) -- 3925
	local kind = b.interact == nil and "" or b.interact.kind -- 3926
	local wr = self.room -- 3927
	if kind == "open_board" then -- 3927
		b.broken = true -- 3929
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3930
		for ____, cover in ipairs(self.boxes) do -- 3931
			if cover.id == "s2_board_cover" then -- 3931
				cover.broken = false -- 3933
				cover.hidden = false -- 3934
			end -- 3934
		end -- 3934
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3937
		self.run.joined = true -- 3938
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3939
		self:log("放下窗板") -- 3940
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3941
		return -- 3942
	end -- 3942
	if kind == "lower_curtain" then -- 3942
		for ____, curtain in ipairs(self.boxes) do -- 3945
			if curtain.id == "c2_curtain" then -- 3945
				curtain.broken = false -- 3947
				curtain.hidden = false -- 3948
			end -- 3948
		end -- 3948
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3951
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3952
		self:log("放下木帘") -- 3953
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3954
		return -- 3955
	end -- 3955
	if kind == "raise_latch" then -- 3955
		if wr.key == "c2-granary" and not self.cartDocked then -- 3955
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3959
			return -- 3960
		end -- 3960
		b.broken = true -- 3962
		self.objectiveDone = true -- 3963
		if wr.key == "c1-yard" then -- 3963
			self.run.c1Latch = true -- 3966
			self.run.joined = true -- 3967
			for ____, door in ipairs(self.boxes) do -- 3968
				if door.id == "c1_door" then -- 3968
					door.broken = true -- 3970
				end -- 3970
			end -- 3970
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3973
		else -- 3973
			self.run.c2Latch = true -- 3975
			self.run.joined = true -- 3976
		end -- 3976
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3978
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3979
		self:log("抬闩") -- 3980
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3981
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3982
	end -- 3982
end -- 3925
function Play.prototype.stepCampaignCart(self, dt, input) -- 3987
	local wr = self.room -- 3988
	local c = wr.cart -- 3989
	if c.bodyW <= 0 then -- 3989
		return -- 3991
	end -- 3991
	local p = self.player -- 3993
	local handleX = self.cartAxle + c.handleOffset -- 3994
	if not self.gripping then -- 3994
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3994
			self.gripping = true -- 3998
			self:flashSet("握住车柄 · 往右推车", 1) -- 3999
		end -- 3999
		return -- 4001
	end -- 4001
	if input.interact.pressed then -- 4001
		self.gripping = false -- 4004
		self:flashSet("松手", 0.5) -- 4005
		return -- 4006
	end -- 4006
	if not self.cartDocked then -- 4006
		if input.moveX ~= 0 and not self:stuckCart() then -- 4006
			self.cartAxle = math.max( -- 4010
				c.startX, -- 4010
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4010
			) -- 4010
		end -- 4010
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4010
			self.cartExposed = true -- 4015
			local gun = nil -- 4016
			local gi = 0 -- 4017
			do -- 4017
				gi = 0 -- 4018
				while gi < #self.enemies do -- 4018
					local e = self.enemies[gi + 1] -- 4019
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4019
						gun = e -- 4021
						break -- 4022
					end -- 4022
					gi = gi + 1 -- 4018
				end -- 4018
			end -- 4018
			if gun ~= nil then -- 4018
				self:campaignEnemyFire(gun) -- 4026
			end -- 4026
		end -- 4026
		p.x = self.cartAxle + c.handleOffset -- 4029
		p.y = c.baseY -- 4030
		p.depth = c.depth or 0 -- 4031
		p.vx = 0 -- 4032
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4032
			self.cartAxle = c.endX -- 4034
			self.cartDocked = true -- 4035
			self.gripping = false -- 4036
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4037
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4038
			self:flashSet("车轮入窝", 1.2) -- 4039
			self:log("车轮入窝") -- 4040
		end -- 4040
	end -- 4040
end -- 3987
function Play.prototype.stuckCart(self) -- 4046
	local i = 0 -- 4047
	do -- 4047
		i = 0 -- 4048
		while i < #self.boxes do -- 4048
			do -- 4048
				local b = self.boxes[i + 1] -- 4049
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4049
					goto __continue642 -- 4051
				end -- 4051
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4053
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4053
					return true -- 4055
				end -- 4055
			end -- 4055
			::__continue642:: -- 4055
			i = i + 1 -- 4048
		end -- 4048
	end -- 4048
	return false -- 4058
end -- 4046
function Play.prototype.stepCampaignGoal(self) -- 4062
	local wr = self.room -- 4063
	local c = wr.campaign -- 4064
	if c == nil then -- 4064
		return -- 4066
	end -- 4066
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4066
		self.objectiveDone = true -- 4069
	end -- 4069
	if c.goal == "reach_exit" then -- 4069
		self.objectiveDone = true -- 4072
	end -- 4072
	if not self.objectiveDone then -- 4072
		return -- 4075
	end -- 4075
	local p = self.player -- 4077
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4078
	if p.x < c.exitX or not partnerOk then -- 4078
		return -- 4080
	end -- 4080
	if self.run.story.segments[wr.key] ~= true then -- 4080
		self.run.story.segments[wr.key] = true -- 4084
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4085
	end -- 4085
	if wr.key == "escort5" then -- 4085
		self.escortDone = true -- 4089
		self.run.story.escortDone = true -- 4090
	end -- 4090
	if c.next ~= nil and c.next ~= "" then -- 4090
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4093
		self:flashSet("过关 · " .. c.next, 1.2) -- 4094
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4094
		self:requestRoom("gate", "军粮棚出口") -- 4097
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4098
	elseif not self.run.finished then -- 4098
		self.run.finished = true -- 4100
		self:flashSet( -- 4101
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4101
			2 -- 4101
		) -- 4101
		self:log("军粮棚清完 · 回城门") -- 4102
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4103
	end -- 4103
end -- 4062
function Play.prototype.stepCampaignPartner(self, dt) -- 4108
	local a = self.partner -- 4109
	local wr = self.room -- 4110
	local cp = wr.companion -- 4111
	if not a.alive then -- 4111
		return -- 4113
	end -- 4113
	local p = self.player -- 4115
	if self.craftBench.active then -- 4115
		a.vx = 0 -- 4118
		return -- 4119
	end -- 4119
	local wait = false -- 4121
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4122
	local targetDepth = p.depth -- 4123
	if self.run.joined == false then -- 4123
		wait = true -- 4125
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4126
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4127
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4127
		wait = true -- 4129
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4130
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4131
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4131
		wait = true -- 4133
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4134
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4135
	end -- 4135
	local bypass = cp and cp.groundBypass -- 4137
	if bypass ~= nil then -- 4137
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4137
			targetX = math.min( -- 4141
				targetX, -- 4141
				math.max(a.x, p.x - 52) -- 4141
			) -- 4141
		end -- 4141
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4143
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4146
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4147
		local lastDepth = a.depth -- 4148
		local lastX = a.x -- 4149
		a.h = CHILD_H -- 4150
		a.crouch = false -- 4151
		self:slideDepth( -- 4152
			a, -- 4152
			math.max( -- 4152
				-depthStep, -- 4152
				math.min(depthStep, walkDepth - lastDepth) -- 4152
			) -- 4152
		) -- 4152
		local dx = targetX - a.x -- 4153
		if math.abs(dx) > (wait and 18 or 74) then -- 4153
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4155
			a.facing = dx > 0 and 1 or -1 -- 4156
			self:slideX( -- 4157
				a, -- 4157
				a.facing * math.min( -- 4157
					math.abs(dx), -- 4157
					speed * dt -- 4157
				) -- 4157
			) -- 4157
		end -- 4157
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4159
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4160
		self:fallY(a, dt) -- 4161
		return -- 4162
	end -- 4162
	if self.partnerStuck > 0.3 then -- 4162
		a.x = a.x + a.facing * 44 -- 4166
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4167
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4168
		self.partnerLaneHold = 1.1 -- 4169
		self.partnerStuck = 0 -- 4170
	end -- 4170
	if self.partnerLaneHold > 0 then -- 4170
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4173
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4174
	end -- 4174
	local dx = targetX - a.x -- 4176
	local stopTol = wait and 18 or 74 -- 4177
	if math.abs(dx) > stopTol then -- 4177
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4179
		local before = a.x -- 4180
		a.vx = dx > 0 and speed or -speed -- 4181
		a.facing = dx > 0 and 1 or -1 -- 4182
		self:slideX(a, a.vx * dt) -- 4183
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4183
			a.vy = CHILD_JUMP -- 4186
			a.onGround = false -- 4187
		end -- 4187
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4189
	else -- 4189
		a.vx = 0 -- 4191
		self.partnerStuck = 0 -- 4192
	end -- 4192
	local dz = targetDepth - a.depth -- 4194
	if math.abs(dz) > 6 then -- 4194
		local step = math.max( -- 4196
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4196
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4196
		) -- 4196
		a.depth = a.depth + step -- 4197
	end -- 4197
	a.depthSpeed = 0 -- 4199
	a.h = CHILD_H -- 4200
	a.crouch = false -- 4201
	self:fallY(a, dt) -- 4202
end -- 4108
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4206
	local p = self.player -- 4207
	local i = 0 -- 4208
	do -- 4208
		i = 0 -- 4209
		while i < #self.enemies and not self.escortFailed do -- 4209
			do -- 4209
				local e = self.enemies[i + 1] -- 4210
				if e.kind == "target" then -- 4210
					if not e.alive then -- 4210
						if e.hitT > 0 then -- 4210
							e.hitT = e.hitT - dt -- 4215
						end -- 4215
						if e.hitT <= 0 then -- 4215
							e.alive = true -- 4218
							e.hitT = 0 -- 4219
						end -- 4219
					end -- 4219
					goto __continue673 -- 4222
				end -- 4222
				if not e.alive then -- 4222
					goto __continue673 -- 4225
				end -- 4225
				if e.kind == "breaker" then -- 4225
					self:stepBreaker(e, dt) -- 4228
					goto __continue673 -- 4229
				end -- 4229
				if e.kind == "shield" then -- 4229
					self:stepShield(e, dt, input) -- 4232
					goto __continue673 -- 4233
				end -- 4233
				local dx = e.x - p.x -- 4236
				if not e.awake then -- 4236
					if math.abs(dx) > 520 then -- 4236
						goto __continue673 -- 4239
					end -- 4239
					e.awake = true -- 4241
					e.fireCd = 48 -- 4242
					goto __continue673 -- 4243
				end -- 4243
				if math.abs(dx) > ENEMY_RANGE then -- 4243
					goto __continue673 -- 4246
				end -- 4246
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4246
					goto __continue673 -- 4251
				end -- 4251
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4251
					goto __continue673 -- 4254
				end -- 4254
				if self:blockedShot(e, p) then -- 4254
					if e.warnT > 0 then -- 4254
						e.warnT = 0 -- 4260
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4261
					end -- 4261
					goto __continue673 -- 4263
				end -- 4263
				if e.warnT > 0 then -- 4263
					e.warnT = e.warnT - 1 -- 4266
					if e.warnT <= 0 then -- 4266
						self:campaignEnemyFire(e) -- 4268
					end -- 4268
				elseif e.fireCd > 0 then -- 4268
					e.fireCd = e.fireCd - 1 -- 4271
					if e.fireCd <= 0 then -- 4271
						e.warnT = WARN_TICKS -- 4273
					end -- 4273
				else -- 4273
					e.fireCd = 40 -- 4276
				end -- 4276
			end -- 4276
			::__continue673:: -- 4276
			i = i + 1 -- 4209
		end -- 4209
	end -- 4209
end -- 4206
function Play.prototype.blockedShot(self, e, p) -- 4282
	local eDepth = e.depth or 0 -- 4283
	local ex = e.x -- 4284
	local ey = e.y + e.h * 0.62 -- 4286
	local px = p.x -- 4287
	local py = p.y + p.h * 0.55 -- 4288
	local dx = px - ex -- 4289
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4290
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4291
	if len < 0.01 then -- 4291
		return false -- 4293
	end -- 4293
	local ray = { -- 4297
		x = ex, -- 4298
		y = ey, -- 4298
		dx = dx / len, -- 4299
		dy = (py - ey) / len, -- 4299
		depth = eDepth, -- 4300
		dDepth = (p.depth - eDepth) / len -- 4300
	} -- 4300
	local best = -1 -- 4302
	local j = 0 -- 4303
	do -- 4303
		j = 0 -- 4304
		while j < #self.boxes do -- 4304
			do -- 4304
				local b = self.boxes[j + 1] -- 4305
				if b.broken == true or b.passable == true or b.hidden == true then -- 4305
					goto __continue696 -- 4307
				end -- 4307
				if b.id == "braced_shield" then -- 4307
					goto __continue696 -- 4312
				end -- 4312
				local t = hitBox(ray, b) -- 4314
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4314
					best = t -- 4318
				end -- 4318
			end -- 4318
			::__continue696:: -- 4318
			j = j + 1 -- 4304
		end -- 4304
	end -- 4304
	return best >= 0 -- 4321
end -- 4282
function Play.prototype.campaignEnemyFire(self, e) -- 4324
	local p = self.player -- 4325
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4326
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4326
		local ____self_bracedShield_131, ____hp_132 = self.bracedShield, "hp" -- 4326
		____self_bracedShield_131[____hp_132] = ____self_bracedShield_131[____hp_132] - 1 -- 4328
		if self.bracedShield.hp <= 0 then -- 4328
			self.boxes = __TS__ArrayFilter( -- 4330
				self.boxes, -- 4330
				function(____, b) return b.id ~= "braced_shield" end -- 4330
			) -- 4330
			self.bracedShield = nil -- 4331
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4332
		else -- 4332
			self:flashSet( -- 4334
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4334
				1 -- 4334
			) -- 4334
		end -- 4334
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4336
		return -- 4337
	end -- 4337
	if self:blockedShot(e, p) then -- 4337
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4340
		return -- 4341
	end -- 4341
	local cover = self:blockedByCover(e, p) -- 4343
	if cover ~= nil and self.coverHug then -- 4343
		self.coveredFlash = 0.5 -- 4345
		self:flashSet("掩体挡下", 0.6) -- 4346
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4347
		return -- 4352
	end -- 4352
	if self.invulnT > 0 then -- 4352
		return -- 4355
	end -- 4355
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4357
	self.craftT = 0 -- 4358
	self.hp = self.hp - 1 -- 4359
	self:emit("actorHit", { -- 4360
		target = "player", -- 4360
		amount = 1, -- 4360
		hp = self.hp, -- 4360
		maxHp = self.maxHp, -- 4360
		enemyX = e.x -- 4360
	}) -- 4360
	self:flashSet( -- 4361
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4361
		0.8 -- 4361
	) -- 4361
	if self.hp <= 0 then -- 4361
		self:campaignFailed() -- 4363
	end -- 4363
end -- 4324
function Play.prototype.stepShield(self, e, dt, input) -- 4368
	local p = self.player -- 4369
	local dx = p.x - e.x -- 4370
	local adx = math.abs(dx) -- 4371
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4374
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4375
	if adx > 44 then -- 4375
		local before = e.x -- 4377
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4378
		local nextX = math.max( -- 4379
			self.room.minX + 16, -- 4379
			math.min(self.room.maxX - 16, e.x + stepX) -- 4379
		) -- 4379
		if not self:enemyBlockedAtX(e, nextX) then -- 4379
			e.x = nextX -- 4381
		end -- 4381
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4381
			e.depth = math.max( -- 4385
				-32, -- 4385
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4385
			) -- 4385
		end -- 4385
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4385
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4390
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4391
		if not rollDodges and self.invulnT <= 0 then -- 4391
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4393
			self.craftT = 0 -- 4394
			self.hp = self.hp - 1 -- 4395
			self:emit("actorHit", { -- 4396
				target = "player", -- 4396
				amount = 1, -- 4396
				hp = self.hp, -- 4396
				maxHp = self.maxHp, -- 4396
				enemyX = e.x -- 4396
			}) -- 4396
			self:flashSet( -- 4397
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4397
				0.8 -- 4397
			) -- 4397
			if self.hp <= 0 then -- 4397
				self:campaignFailed() -- 4399
				return -- 4400
			end -- 4400
		end -- 4400
		e.swingT = 70 -- 4403
	end -- 4403
	if (e.swingT or 0) > 0 then -- 4403
		e.swingT = (e.swingT or 0) - 1 -- 4406
	end -- 4406
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4406
		local dd = p.depth - (e.depth or 0) -- 4409
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4410
	end -- 4410
end -- 4368
function Play.prototype.stepBreaker(self, e, dt) -- 4415
	local p = self.player -- 4416
	if e.awake ~= true then -- 4416
		if math.abs(p.x - e.x) < 560 then -- 4416
			e.awake = true -- 4419
		else -- 4419
			return -- 4421
		end -- 4421
	end -- 4421
	local target = nil -- 4424
	local bestD = 1000000000 -- 4425
	local i = 0 -- 4426
	do -- 4426
		i = 0 -- 4427
		while i < #self.boxes do -- 4427
			do -- 4427
				local b = self.boxes[i + 1] -- 4428
				if b.breakable == nil or b.broken == true then -- 4428
					goto __continue723 -- 4430
				end -- 4430
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4432
				if d < bestD then -- 4432
					bestD = d -- 4434
					target = b -- 4435
				end -- 4435
			end -- 4435
			::__continue723:: -- 4435
			i = i + 1 -- 4427
		end -- 4427
	end -- 4427
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4438
	local dx = tx - e.x -- 4439
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4440
	if math.abs(dx) > reach then -- 4440
		local before = e.x -- 4442
		local nextX = math.max( -- 4443
			self.room.minX + 16, -- 4443
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4443
		) -- 4443
		if not self:enemyBlockedAtX(e, nextX) then -- 4443
			e.x = nextX -- 4445
		end -- 4445
		if math.abs(e.x - before) < 0.3 then -- 4445
			e.depth = math.max( -- 4448
				-32, -- 4448
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4448
			) -- 4448
		end -- 4448
	elseif (e.swingT or 0) <= 0 then -- 4448
		e.swingT = 64 -- 4451
		if target ~= nil then -- 4451
			self:damageProp(target, 2) -- 4453
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4453
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4456
			self.craftT = 0 -- 4457
			self.hp = self.hp - 1 -- 4458
			self:emit("actorHit", { -- 4459
				target = "player", -- 4459
				amount = 1, -- 4459
				hp = self.hp, -- 4459
				maxHp = self.maxHp, -- 4459
				enemyX = e.x -- 4459
			}) -- 4459
			self:flashSet("破障手近身", 0.8) -- 4460
			if self.hp <= 0 then -- 4460
				self:campaignFailed() -- 4462
				return -- 4463
			end -- 4463
		end -- 4463
	end -- 4463
	if (e.swingT or 0) > 0 then -- 4463
		e.swingT = (e.swingT or 0) - 1 -- 4468
	end -- 4468
end -- 4415
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4473
	local half = e.w * 0.5 -- 4474
	local d = e.depth or 0 -- 4475
	local i = 0 -- 4476
	do -- 4476
		i = 0 -- 4477
		while i < #self.boxes do -- 4477
			do -- 4477
				local b = self.boxes[i + 1] -- 4478
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4478
					goto __continue736 -- 4480
				end -- 4480
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4480
					goto __continue736 -- 4483
				end -- 4483
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4483
					return true -- 4486
				end -- 4486
			end -- 4486
			::__continue736:: -- 4486
			i = i + 1 -- 4477
		end -- 4477
	end -- 4477
	return false -- 4489
end -- 4473
function Play.prototype.campaignFailed(self) -- 4492
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4492
		if self.escortFailed then -- 4492
			return -- 4497
		end -- 4497
		if self.useEscortDeathSummary then -- 4497
			local story = self.run.story -- 4499
			local st = story.talents -- 4500
			local ranksCopy = { -- 4501
				vitality = st and st.ranks.vitality or 0, -- 4502
				guard = st and st.ranks.guard or 0, -- 4503
				stride = st and st.ranks.stride or 0, -- 4504
				focus = st and st.ranks.focus or 0, -- 4505
				push_force = st and st.ranks.push_force or 0, -- 4506
				echo_wide = st and st.ranks.echo_wide or 0, -- 4507
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4508
				salvage = st and st.ranks.salvage or 0 -- 4509
			} -- 4509
			local cleared = 0 -- 4511
			local segKeys = { -- 4512
				"escort1", -- 4512
				"escort2", -- 4512
				"escort3", -- 4512
				"escort4", -- 4512
				"escort5" -- 4512
			} -- 4512
			local si = 0 -- 4513
			do -- 4513
				si = 0 -- 4514
				while si < #segKeys do -- 4514
					if story.segments[segKeys[si + 1]] == true then -- 4514
						cleared = cleared + 1 -- 4516
					end -- 4516
					si = si + 1 -- 4514
				end -- 4514
			end -- 4514
			self.escortFailed = true -- 4519
			self.escortFailedTicks = 0 -- 4520
			self.talentModalActive = false -- 4521
			self.craftBench.active = false -- 4522
			self.reloadT = 0 -- 4523
			self:closeReloadPuzzle() -- 4524
			self.gripping = false -- 4525
			self.escortSummary = { -- 4526
				roomKey = self.room.key, -- 4527
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4528
				seed = st ~= nil and st.randomState or self.run.seed, -- 4529
				equippedWeapon = self.equippedWeapon, -- 4530
				segmentsCleared = cleared, -- 4531
				ranks = ranksCopy -- 4532
			} -- 4532
			self:resetEscortAttempt() -- 4534
			self:flashSet("折返山道 · 重整再赴", 2) -- 4535
			self:log("男主线折返 · 展示小结") -- 4536
			self:emit("campaignFailed", { -- 4537
				room = self.room.key, -- 4538
				hp = 0, -- 4538
				maxHp = self.maxHp, -- 4538
				reset = true, -- 4539
				to = "escort1", -- 4539
				route = self.storyRoute, -- 4539
				summary = true -- 4539
			}) -- 4539
			return -- 4541
		end -- 4541
		self:restartEscortRun() -- 4543
		return -- 4544
	end -- 4544
	local p = self.player -- 4546
	self.hp = self.maxHp -- 4547
	self.invulnT = INVULN_RESPAWN_TICKS -- 4548
	self.reloadT = 0 -- 4549
	self:closeReloadPuzzle() -- 4550
	self.gripping = false -- 4551
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4552
	self:log("被击倒") -- 4553
	p.x = self.room.minX + 90 -- 4554
	p.y = 0 -- 4555
	p.depth = 0 -- 4556
	p.vx = 0 -- 4557
	p.vy = 0 -- 4558
	p.onGround = true -- 4559
	p.rollT = 0 -- 4560
	self.partner.x = p.x - 50 -- 4561
	self.partner.y = 0 -- 4562
	self.partner.depth = 0 -- 4563
	self.cam.x = p.x -- 4564
	local i = 0 -- 4565
	do -- 4565
		i = 0 -- 4566
		while i < #self.enemies do -- 4566
			do -- 4566
				local e = self.enemies[i + 1] -- 4567
				if not e.alive then -- 4567
					goto __continue748 -- 4569
				end -- 4569
				e.x = e.homeX == nil and e.x or e.homeX -- 4571
				e.warnT = 0 -- 4572
				e.fireCd = 40 -- 4573
				e.swingT = 0 -- 4574
				e.awake = false -- 4575
			end -- 4575
			::__continue748:: -- 4575
			i = i + 1 -- 4566
		end -- 4566
	end -- 4566
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4577
end -- 4492
function Play.prototype.isEscortRoom(self) -- 4581
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4582
end -- 4581
function Play.prototype.confirmEscortRestart(self) -- 4586
	if not self.escortFailed then -- 4586
		return false -- 4588
	end -- 4588
	self:requestRoom("escort1", "男主线失败重开") -- 4590
	return true -- 4591
end -- 4586
function Play.prototype.restartEscortRun(self) -- 4595
	self:resetEscortAttempt() -- 4596
	self:requestRoom("escort1", "男主线失败重开") -- 4597
end -- 4595
function Play.prototype.resetEscortAttempt(self) -- 4605
	local story = self.run.story -- 4606
	local inv = self.run.inventory -- 4607
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4608
	local nextAttempt = prevAttempt + 1 -- 4609
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4610
	if vitBonus > 0 then -- 4610
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4612
		story.maxHp = self.maxHp -- 4613
	end -- 4613
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4615
	self.hp = self.maxHp -- 4616
	story.hp = self.maxHp -- 4617
	story.cp = nil -- 4618
	self.checkpointSnap = nil -- 4619
	story.carry = false -- 4620
	self.carryOn = false -- 4621
	story.craftedWeapon = "" -- 4622
	self.equippedWeapon = "standard_gun" -- 4623
	story.equippedWeapon = "standard_gun" -- 4624
	story.escortDone = false -- 4625
	self.escortDone = false -- 4626
	story.segments = {} -- 4627
	inv.wood = 0 -- 4628
	inv.bell = 0 -- 4629
	inv.scrap = 0 -- 4630
	inv.wedge = 0 -- 4631
	inv.ammo = 0 -- 4632
	inv.quickbelt = 0 -- 4633
	inv.shield = 0 -- 4634
	inv.pass = 0 -- 4635
	local taken = self.run.taken -- 4636
	local keys = __TS__ObjectKeys(taken) -- 4637
	local i = 0 -- 4638
	do -- 4638
		i = 0 -- 4639
		while i < #keys do -- 4639
			local k = keys[i + 1] -- 4640
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4640
				__TS__Delete(taken, k) -- 4642
			end -- 4642
			i = i + 1 -- 4639
		end -- 4639
	end -- 4639
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4645
	do -- 4645
		i = 0 -- 4646
		while i < #propKeys do -- 4646
			local pk = propKeys[i + 1] -- 4647
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4647
				__TS__Delete(self.run.props, pk) -- 4650
			end -- 4650
			i = i + 1 -- 4646
		end -- 4646
	end -- 4646
	self.bracedShield = nil -- 4653
	self.talentModalActive = false -- 4654
	self.run.joined = true -- 4655
	self.reloadT = 0 -- 4656
	self:closeReloadPuzzle() -- 4657
	self.gripping = false -- 4658
	self.sessionDirty = true -- 4659
	self:flashSet( -- 4660
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4660
		2 -- 4660
	) -- 4660
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4661
	if not self.useEscortDeathSummary then -- 4661
		self:emit("campaignFailed", { -- 4663
			room = self.room.key, -- 4664
			hp = 0, -- 4664
			maxHp = self.maxHp, -- 4664
			reset = true, -- 4665
			to = "escort1", -- 4665
			route = self.storyRoute, -- 4665
			attempt = nextAttempt -- 4665
		}) -- 4665
	end -- 4665
end -- 4605
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4671
	local i = 0 -- 4672
	do -- 4672
		i = 0 -- 4673
		while i < #self.enemies do -- 4673
			do -- 4673
				if i == skipIndex then -- 4673
					goto __continue765 -- 4675
				end -- 4675
				local e = self.enemies[i + 1] -- 4677
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4677
					goto __continue765 -- 4679
				end -- 4679
				e.awake = true -- 4681
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4682
				e.warnT = 0 -- 4683
			end -- 4683
			::__continue765:: -- 4683
			i = i + 1 -- 4673
		end -- 4673
	end -- 4673
end -- 4671
function Play.prototype.stepEnemies(self, dt, input) -- 4687
	local i = 0 -- 4688
	do -- 4688
		i = 0 -- 4689
		while i < #self.enemies do -- 4689
			local e = self.enemies[i + 1] -- 4690
			if e.hitT > 0 then -- 4690
				e.hitT = e.hitT - dt -- 4692
			end -- 4692
			i = i + 1 -- 4689
		end -- 4689
	end -- 4689
	if self.coveredFlash > 0 then -- 4689
		self.coveredFlash = self.coveredFlash - dt -- 4696
	end -- 4696
	if self.isCampaign then -- 4696
		self:stepCampaignEnemies(dt, input) -- 4699
		return -- 4700
	end -- 4700
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4700
		return -- 4704
	end -- 4704
	do -- 4704
		i = 0 -- 4706
		while i < #self.enemies do -- 4706
			do -- 4706
				local e = self.enemies[i + 1] -- 4707
				if not e.alive then -- 4707
					goto __continue776 -- 4709
				end -- 4709
				if e.warnT > 0 then -- 4709
					e.warnT = e.warnT - 1 -- 4712
					if e.warnT <= 0 then -- 4712
						self:enemyFire(e, input) -- 4714
					end -- 4714
					goto __continue776 -- 4716
				end -- 4716
				if e.fireCd > 0 then -- 4716
					e.fireCd = e.fireCd - 1 -- 4719
					if e.fireCd <= 0 then -- 4719
						e.warnT = WARN_TICKS -- 4721
					end -- 4721
				else -- 4721
					e.warnT = WARN_TICKS -- 4725
				end -- 4725
			end -- 4725
			::__continue776:: -- 4725
			i = i + 1 -- 4706
		end -- 4706
	end -- 4706
end -- 4687
function Play.prototype.enemyFire(self, e, input) -- 4731
	local p = self.player -- 4732
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4732
		self:flashSet("枪声响在远处", 0.4) -- 4734
		e.fireCd = FIRE_COOLDOWN -- 4735
		return -- 4736
	end -- 4736
	if self:blockedShot(e, p) then -- 4736
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4739
		e.fireCd = FIRE_COOLDOWN -- 4740
		return -- 4741
	end -- 4741
	local cover = self:blockedByCover(e, p) -- 4744
	local hugging = cover ~= nil -- 4745
	self.coverBlocking = hugging -- 4746
	local covered = hugging and input.cover.held -- 4747
	if covered then -- 4747
		self.coveredFlash = 0.5 -- 4749
		self:flashSet("掩体挡下", 0.5) -- 4750
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4751
		e.fireCd = FIRE_COOLDOWN -- 4756
		return -- 4757
	end -- 4757
	if self.invulnT > 0 then -- 4757
		e.fireCd = FIRE_COOLDOWN -- 4760
		return -- 4761
	end -- 4761
	self.invulnT = INVULN_HIT_TICKS -- 4763
	self.hp = self.hp - 1 -- 4764
	self:emit("actorHit", { -- 4765
		target = "player", -- 4765
		amount = 1, -- 4765
		hp = self.hp, -- 4765
		maxHp = self.maxHp, -- 4765
		enemyX = e.x -- 4765
	}) -- 4765
	self:flashSet( -- 4766
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4766
		0.7 -- 4766
	) -- 4766
	e.fireCd = FIRE_COOLDOWN -- 4767
	if self.hp <= 0 then -- 4767
		self:gateFailed() -- 4769
	end -- 4769
end -- 4731
function Play.prototype.blockedByCover(self, enemy, p) -- 4774
	local b = self:coverAt(p) -- 4775
	if b == nil then -- 4775
		return nil -- 4777
	end -- 4777
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4779
end -- 4774
function Play.prototype.gateFailed(self) -- 4783
	local ____temp_149 -- 4784
	if self.room.story == nil then -- 4784
		____temp_149 = nil -- 4784
	else -- 4784
		____temp_149 = self.room.story.gate -- 4784
	end -- 4784
	local g = ____temp_149 -- 4784
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4785
	self.hp = self.maxHp -- 4786
	self.gateTick = 0 -- 4787
	self.gateSpawned = 0 -- 4788
	self.enemies = {} -- 4789
	self.gateFailCount = self.gateFailCount + 1 -- 4790
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4792
	self.player.y = 0 -- 4793
	self.player.vy = 0 -- 4794
	self.player.depth = 0 -- 4795
	self.player.depthSpeed = 0 -- 4796
	self.player.onGround = true -- 4797
	self.player.crouch = false -- 4798
	self.player.h = SOLDIER_H -- 4799
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4800
	self.partner.y = 0 -- 4801
	self.partner.vy = 0 -- 4802
	self.partner.depth = 0 -- 4803
	self.partner.depthSpeed = 0 -- 4804
	self.partner.onGround = true -- 4805
	self.cam.x = self.player.x -- 4806
	self.phase = "gate-idle" -- 4807
	self.phaseTick = 0 -- 4808
	self.coverHug = false -- 4809
	self.coverBlocking = false -- 4810
	self.coverEntity = "" -- 4811
	self.gateNeedConfirm = true -- 4812
	self.gateRestartArmed = false -- 4813
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4814
end -- 4783
function Play.prototype.finishOutsideCart(self) -- 4818
	self.redCartMemoryT = 30 -- 4819
	if self.run.story ~= nil then -- 4819
		self.run.story.segments.outside_cart = true -- 4821
		self.run.story.segments.outside_memory = true -- 4822
	end -- 4822
	self.sessionDirty = true -- 4824
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4825
end -- 4818
function Play.prototype.stepInteract(self, dt, input) -- 4828
	local p = self.player -- 4829
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4830
	local calmUsed = self.calmConsumed -- 4831
	self.calmConsumed = false -- 4832
	local calming = self.escort.state == "calming" -- 4834
	self.focusCart = false -- 4835
	if self.room.key == "outside" then -- 4835
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4837
	end -- 4837
	if not calmUsed and not calming then -- 4837
		self:stepCart(dt, input) -- 4841
	end -- 4841
	if calmUsed then -- 4841
		self:flashSet("安抚 · 敲两下", 0.8) -- 4846
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4846
		if self.knockT > 0 then -- 4846
			self.knocks = self.knocks + 1 -- 4850
		else -- 4850
			self.knocks = 1 -- 4852
		end -- 4852
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4854
		self.knockT = 1.2 -- 4855
		if self.knocks >= 2 then -- 4855
			self:flashSet("敲两下", 0.8) -- 4857
			self.knocks = 0 -- 4858
		else -- 4858
			self:flashSet("敲一下", 0.5) -- 4860
		end -- 4860
	elseif self.knockT > 0 then -- 4860
		self.knockT = self.knockT - dt -- 4863
		if self.knockT <= 0 then -- 4863
			self.knocks = 0 -- 4865
		end -- 4865
	end -- 4865
	local i = 0 -- 4870
	do -- 4870
		i = 0 -- 4871
		while i < #self.room.marks do -- 4871
			do -- 4871
				local m = self.room.marks[i + 1] -- 4872
				if m.kind ~= 0 then -- 4872
					goto __continue806 -- 4874
				end -- 4874
				local subjects = {self.partner, self.player} -- 4876
				local k = 0 -- 4877
				do -- 4877
					k = 0 -- 4878
					while k < #subjects do -- 4878
						do -- 4878
							local s = subjects[k + 1] -- 4879
							if not s.alive then -- 4879
								goto __continue809 -- 4881
							end -- 4881
							local dx = s.x - m.x -- 4883
							local dy = s.y - m.y -- 4884
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4884
								self.checkpoint = m.x -- 4886
								self.checkpointCartAxle = self.cartAxle -- 4887
								if self.isCampaign then -- 4887
									self:captureCheckpoint(m.x) -- 4890
								end -- 4890
								if self.room.cart.bodyW > 0 then -- 4890
									if self.cartDocked then -- 4890
										self:flashSet("检查点 · 车已落窝", 1) -- 4894
									else -- 4894
										self:flashSet("检查点 · 车还没到位", 1) -- 4896
									end -- 4896
								else -- 4896
									self:flashSet("检查点", 1) -- 4899
								end -- 4899
							end -- 4899
						end -- 4899
						::__continue809:: -- 4899
						k = k + 1 -- 4878
					end -- 4878
				end -- 4878
			end -- 4878
			::__continue806:: -- 4878
			i = i + 1 -- 4871
		end -- 4871
	end -- 4871
	self:checkCarryGate() -- 4905
end -- 4828
function Play.prototype.bottleAimHeld(self, input) -- 4908
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4909
end -- 4908
function Play.prototype.cancelBottleAim(self, input) -- 4913
	self.aimHold = 0 -- 4914
	self.bottleAimX = -1 -- 4915
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4916
end -- 4913
function Play.prototype.bottleOnShelf(self) -- 4919
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4920
end -- 4919
function Play.prototype.canPickUpBottle(self) -- 4923
	local bottle = self.room.bottle -- 4924
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4924
		return false -- 4925
	end -- 4925
	local dx = self.player.x - bottle.x -- 4926
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4927
	return dx * dx + dy * dy < 56 * 56 -- 4928
end -- 4923
function Play.prototype.stepVillage(self, dt, input) -- 4932
	if self.room.key ~= "village" then -- 4932
		return -- 4934
	end -- 4934
	local p = self.player -- 4936
	local scav = self.room.scavenger -- 4937
	if input.interact.pressed and self:canPickUpBottle() then -- 4937
		self.hasBottle = true -- 4941
		self:flashSet("拾起瓶子", 0.8) -- 4942
	end -- 4942
	if self.hasBottle then -- 4942
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4947
		local rawAimHeld = self:bottleAimHeld(input) -- 4948
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4949
		if input.bottleCanceled then -- 4949
			self:cancelBottleAim(input) -- 4951
		elseif self.bottleAimCancelLatch then -- 4951
			self.bottleAimCancelLatch = rawAimHeld -- 4953
		elseif rawAimHeld then -- 4953
			self.aimHold = self.aimHold + dt -- 4955
			if self.aimHold > 1.2 then -- 4955
				self.aimHold = 1.2 -- 4957
			end -- 4957
			local cached = self:bottleEnd() -- 4960
			self.bottleAimX = cached.x -- 4961
			self.bottleAimY = cached.y -- 4962
			self.bottleAimDepth = cached.depth -- 4963
			self.bottleAimHitBasin = cached.hitBasin -- 4964
		else -- 4964
			if rawAimReleased then -- 4964
				if self.aimHold < 0.12 then -- 4964
					self:flashSet( -- 4968
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4968
						0.9 -- 4968
					) -- 4968
				else -- 4968
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4970
					self:throwBottle(____end) -- 4973
				end -- 4973
			end -- 4973
			self:cancelBottleAim() -- 4976
		end -- 4976
	else -- 4976
		self.aimHold = 0 -- 4979
		self.bottleAimX = -1 -- 4980
		self.bottleAimCancelLatch = false -- 4981
	end -- 4981
	local fly = self.bottleFly -- 4986
	if fly ~= nil then -- 4986
		fly.t = fly.t + dt -- 4988
		fly.x = fly.x0 + fly.vx * fly.t -- 4989
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4990
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4991
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4991
			self:landBottle(fly) -- 4993
		end -- 4993
	end -- 4993
	if self.bottleLandT > 0 then -- 4993
		self.bottleLandT = self.bottleLandT - dt -- 4997
	end -- 4997
	if scav ~= nil then -- 4997
		self:stepScav(dt, scav) -- 5001
	end -- 5001
	local line = self.room.passLine -- 5004
	if line ~= nil and not self.passed and p.x >= line then -- 5004
		self.passed = true -- 5006
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5007
	end -- 5007
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 5010
	if underTable then -- 5010
		self.footHintT = self.footHintT - 1 -- 5012
		if self.footHintT <= 0 then -- 5012
			self.footHintT = 90 -- 5014
			local scavX = self.scavX -- 5015
			local near = math.abs(scavX - p.x) < 120 -- 5016
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5017
			local heard = self.scavState == "chase" or near and not walkingAway -- 5018
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5019
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5020
		end -- 5020
	else -- 5020
		self.footHintT = 0 -- 5023
	end -- 5023
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5023
		self.ditchHinted = true -- 5027
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5028
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5029
	end -- 5029
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5032
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5032
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5035
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5036
	end -- 5036
end -- 4932
function Play.prototype.bottleEnd(self) -- 5041
	if self.bottleMapper ~= nil then -- 5041
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5043
		hit.x = math.max( -- 5044
			self.room.minX + 12, -- 5044
			math.min(self.room.maxX - 12, hit.x) -- 5044
		) -- 5044
		return hit -- 5045
	end -- 5045
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5047
	local clampedX = math.max( -- 5050
		self.room.minX + 12, -- 5050
		math.min(self.room.maxX - 12, aim.x) -- 5050
	) -- 5050
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5051
	return {x = clampedX, y = g, depth = 0} -- 5052
end -- 5041
function Play.prototype.throwBottle(self, ____end) -- 5056
	local tx = ____end.x -- 5057
	local ty = ____end.y -- 5058
	local p = self.player -- 5059
	local dir = tx >= p.x and 1 or -1 -- 5061
	p.facing = dir -- 5062
	local x0 = p.x + dir * 10 -- 5063
	local y0 = p.y + p.h * 0.7 -- 5064
	self.bottleTargetX = tx -- 5065
	self.bottleTargetY = ty -- 5066
	self.bottleSurfaceY = ty -- 5067
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5068
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5069
	self.bottleFly = { -- 5070
		x = x0, -- 5070
		y = y0, -- 5070
		x0 = x0, -- 5070
		y0 = y0, -- 5070
		vx = vx, -- 5070
		vy = vy, -- 5070
		t = 0, -- 5070
		startDepth = p.depth, -- 5070
		target = ____end -- 5070
	} -- 5070
	self.hasBottle = false -- 5071
	self:flashSet("投出", 0.4) -- 5072
	self:emit( -- 5073
		"bottleThrown", -- 5073
		{ -- 5073
			fromX = x0, -- 5074
			fromY = y0, -- 5075
			targetX = tx, -- 5076
			targetY = ty, -- 5077
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5078
		} -- 5078
	) -- 5078
end -- 5056
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5083
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5083
		return "soft" -- 5085
	end -- 5085
	local ____hitBasin_150 = hitBasin -- 5087
	if ____hitBasin_150 == nil then -- 5087
		____hitBasin_150 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5087
	end -- 5087
	if ____hitBasin_150 then -- 5087
		return "iron" -- 5088
	end -- 5088
	return "brick" -- 5090
end -- 5083
function Play.prototype.landBottle(self, fly) -- 5094
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5095
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5096
	local s = self.room.scavenger -- 5097
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5098
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5099
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5100
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5101
	self.bottleFly = nil -- 5102
	self.bottleTargetX = -1 -- 5103
	self.bottleTargetY = 0 -- 5104
	self.bottleSurfaceY = -1 -- 5105
	self.bottleLandX = x -- 5106
	self.bottleLandY = y -- 5107
	self.bottleLandDepth = fly.target.depth -- 5108
	self.bottleLandSurface = surface -- 5109
	self.bottleLandT = 0.9 -- 5110
	self:emit("bottleLanded", { -- 5111
		x = x, -- 5112
		y = y, -- 5113
		surface = surface, -- 5114
		heard = heard, -- 5115
		resonance = surface == "iron", -- 5116
		stallTicks = heard and stallTicks or 0, -- 5117
		scavState = self.scavState -- 5118
	}) -- 5118
	self:hearBottle(x, surface) -- 5120
end -- 5094
function Play.prototype.hearBottle(self, x, surface) -- 5124
	if surface == nil then -- 5124
		surface = "brick" -- 5124
	end -- 5124
	local s = self.room.scavenger -- 5125
	if s == nil then -- 5125
		return -- 5127
	end -- 5127
	if surface == "soft" then -- 5127
		self:flashSet("落在软土 · 没出声", 0.8) -- 5130
		return -- 5131
	end -- 5131
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5133
	if math.abs(x - self.scavX) > effRange then -- 5133
		self:flashSet("落地 · 他没听见", 0.6) -- 5135
		return -- 5136
	end -- 5136
	self.scavState = "turn" -- 5138
	self.scavT = s.hearTicks -- 5139
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5140
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5141
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5142
end -- 5124
function Play.prototype.stepScav(self, dt, s) -- 5146
	if self.scavState == "chase" then -- 5146
		return -- 5149
	end -- 5149
	if self.scavState == "turn" then -- 5149
		self.scavT = self.scavT - 1 -- 5152
		if self.scavT <= 0 then -- 5152
			self.scavState = "walk" -- 5154
		end -- 5154
		return -- 5156
	end -- 5156
	if self.scavState == "walk" then -- 5156
		local d = self.scavTargetX - self.scavX -- 5159
		if math.abs(d) < 4 then -- 5159
			self.scavState = "stall" -- 5161
			self.scavT = s.stallTicks + self.scavStallBonus -- 5162
			self.scavStallBonus = 0 -- 5163
			return -- 5164
		end -- 5164
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5166
		return -- 5167
	end -- 5167
	if self.scavState == "stall" then -- 5167
		self.scavT = self.scavT - 1 -- 5170
		if self.scavT <= 0 then -- 5170
			self.scavState = "back" -- 5172
		end -- 5172
		return -- 5174
	end -- 5174
	if self.scavState == "back" then -- 5174
		local home = math.max( -- 5177
			s.x0, -- 5177
			math.min(s.x1, self.scavX) -- 5177
		) -- 5177
		if math.abs(home - self.scavX) < 2 then -- 5177
			self.scavState = "patrol" -- 5179
			return -- 5180
		end -- 5180
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5182
		return -- 5183
	end -- 5183
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5185
	if self.scavX >= s.x1 then -- 5185
		self.scavX = s.x1 -- 5187
		self.scavDir = -1 -- 5188
	elseif self.scavX <= s.x0 then -- 5188
		self.scavX = s.x0 -- 5190
		self.scavDir = 1 -- 5191
	end -- 5191
end -- 5146
function Play.prototype.stepCart(self, dt, input) -- 5199
	local p = self.player -- 5200
	local c = self.room.cart -- 5201
	if self.gripping then -- 5201
		if not input.interact.held then -- 5201
			self.gripping = false -- 5205
			self:flashSet("松开车把", 0.4) -- 5206
			return -- 5207
		end -- 5207
	else -- 5207
		if not input.interact.pressed then -- 5207
			return -- 5211
		end -- 5211
		if not self:cartHandleInReach(p) then -- 5211
			return -- 5214
		end -- 5214
		local track = c.depth or 0 -- 5216
		if self:limitDepth(p, track) ~= track then -- 5216
			return -- 5218
		end -- 5218
		p.depth = track -- 5220
		p.depthSpeed = 0 -- 5221
		self.gripping = true -- 5222
		self:flashSet("握住车把", 0.4) -- 5223
		return -- 5224
	end -- 5224
	if self.cartDocked then -- 5224
		return -- 5228
	end -- 5228
	local dir = input.moveX -- 5230
	if dir == 0 then -- 5230
		return -- 5232
	end -- 5232
	local lo = math.min(c.startX, c.endX) -- 5234
	local hi = math.max(c.startX, c.endX) -- 5235
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5236
	if next < lo then -- 5236
		next = lo -- 5238
	end -- 5238
	if next > hi then -- 5238
		next = hi -- 5241
	end -- 5241
	local delta = next - self.cartAxle -- 5243
	if delta == 0 then -- 5243
		return -- 5245
	end -- 5245
	self.cartAxle = next -- 5247
	p.x = p.x + delta -- 5248
	p.facing = dir > 0 and 1 or -1 -- 5249
	self:slideX(p, 0) -- 5250
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5250
		self.gripping = false -- 5252
		self:flashSet("跟不上了，脱手", 0.6) -- 5253
		return -- 5254
	end -- 5254
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5254
		self.cartDocked = true -- 5257
		self.gripping = false -- 5258
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5259
		self:flashSet("车轮落窝", 1.2) -- 5260
		if self.room.key == "outside" then -- 5260
			self:finishOutsideCart() -- 5262
		end -- 5262
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5262
		self:flashSet("车轮回到起点", 0.5) -- 5265
	end -- 5265
end -- 5199
function Play.prototype.requestRoom(self, key, reason) -- 5273
	if self.wantRoom ~= "" then -- 5273
		return -- 5277
	end -- 5277
	self.wantRoom = key -- 5279
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5280
end -- 5273
function Play.prototype.checkCarryGate(self) -- 5287
	if self.room.key == "checkpoint" then -- 5287
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5287
			self.carryCartAxle = self.cartAxle -- 5290
			self.carryCartDocked = self.cartDocked -- 5291
			self:requestRoom("gate", "检查站出口") -- 5292
			self:flashSet("出检查站 · 城门", 1.2) -- 5293
		end -- 5293
		return -- 5295
	end -- 5295
	if self.room.key == "outside" then -- 5295
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5295
			self.carryCartAxle = self.cartAxle -- 5301
			self.carryCartDocked = self.cartDocked -- 5302
			self:requestRoom("village", "墙根走完") -- 5303
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5304
		end -- 5304
	end -- 5304
end -- 5287
function Play.prototype.aimAt(self, wx, wy) -- 5311
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5312
	self.aimX = s.x -- 5313
	self.aimY = s.y -- 5314
end -- 5311
function Play.prototype.shoot(self, a) -- 5317
	if self.isCampaign and self.reloadT > 0 then -- 5317
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5319
		return -- 5320
	end -- 5320
	local ox = a.x + a.facing * 8 -- 5322
	local muzzleY = a.y + a.h * 0.72 -- 5323
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5324
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5326
	local dx = aim.x - ox -- 5329
	local dy = aim.y - oy -- 5330
	local len = math.sqrt(dx * dx + dy * dy) -- 5331
	if len < 0.001 then -- 5331
		dx = a.facing -- 5333
		dy = 0 -- 5334
	else -- 5334
		dx = dx / len -- 5336
		dy = dy / len -- 5337
	end -- 5337
	if dx ~= 0 then -- 5337
		a.facing = dx > 0 and 1 or -1 -- 5340
	end -- 5340
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5343
	local hitEnemy = self:raycastEnemies(ray) -- 5344
	local tEnemy = hitEnemy.t -- 5345
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5346
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5347
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5348
	local tWall = solid.t -- 5349
	local rawEffect = self:consumeReloadEffect() -- 5351
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5352
	local reloadEffect = rawEffect -- 5353
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5355
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5356
	self.trace = { -- 5358
		x0 = ox, -- 5358
		y0 = oy, -- 5358
		x1 = ox + dx * t, -- 5358
		y1 = oy + dy * t, -- 5358
		hit = hit -- 5358
	} -- 5358
	self.traceT = 0.12 -- 5359
	self:applyFireDanger(ox) -- 5360
	local killed = false -- 5361
	if hit then -- 5361
		local i = hitEnemy.index -- 5363
		local e = self.enemies[i + 1] -- 5364
		local impactY = oy + dy * tEnemy -- 5365
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5366
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5367
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5367
			local pushRank = self:talentRank("push_force") -- 5369
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5370
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5371
			e.hitT = 0.3 -- 5372
			if reloadEffect == "push" then -- 5372
				local kb = 46 + 24 * pushRank -- 5374
				e.x = math.max( -- 5375
					self.room.minX + 20, -- 5375
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5375
				) -- 5375
				if pushRank > 0 then -- 5375
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5377
				end -- 5377
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5379
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5380
			else -- 5380
				self:flashSet( -- 5382
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5382
					0.8 -- 5382
				) -- 5382
			end -- 5382
			self:emit("shotResolved", { -- 5384
				hit = true, -- 5385
				enemyIndex = i, -- 5385
				enemyX = e.x, -- 5385
				aimX = aim.x, -- 5385
				aimY = aim.y, -- 5385
				impactX = ox + dx * t, -- 5386
				impactY = oy + dy * t, -- 5386
				shield = true -- 5386
			}) -- 5386
			self:beginReload() -- 5388
			return -- 5389
		end -- 5389
		e.alive = false -- 5391
		e.hitT = 0.4 -- 5392
		killed = true -- 5393
		self:flashSet("命中", 0.6) -- 5394
		self:dropFor(e) -- 5395
		local lpRank = self:talentRank("lantern_pierce") -- 5396
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5396
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5398
			self:blindNearby(e, blindRadius, i) -- 5399
		end -- 5399
		if reloadEffect == "push" then -- 5399
			local pushRank = self:talentRank("push_force") -- 5402
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5403
			if pushRank > 0 then -- 5403
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5405
			end -- 5405
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5407
		elseif reloadEffect == "echo" then -- 5407
			local echoRank = self:talentRank("echo_wide") -- 5409
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5410
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5411
		elseif reloadEffect == "light" then -- 5411
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5413
		end -- 5413
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5413
		self:damageProp(solid.box, 1) -- 5416
	else -- 5416
		self:flashSet("打空", 0.35) -- 5418
	end -- 5418
	if self.isCampaign then -- 5418
		self:beginReload() -- 5421
	end -- 5421
	self:emit("shotResolved", { -- 5423
		hit = hit, -- 5424
		enemyIndex = hit and hitEnemy.index or -1, -- 5425
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5426
		aimX = aim.x, -- 5427
		aimY = aim.y, -- 5428
		impactX = ox + dx * t, -- 5429
		impactY = oy + dy * t -- 5430
	}) -- 5430
end -- 5317
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5435
	local i = 0 -- 5436
	do -- 5436
		i = 0 -- 5437
		while i < #self.enemies do -- 5437
			do -- 5437
				if i == skipIndex then -- 5437
					goto __continue912 -- 5439
				end -- 5439
				local e = self.enemies[i + 1] -- 5441
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5441
					goto __continue912 -- 5443
				end -- 5443
				e.warnT = 0 -- 5445
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5446
				local pushDir = e.x >= center.x and 1 or -1 -- 5447
				e.x = math.max( -- 5448
					self.room.minX + 20, -- 5448
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5448
				) -- 5448
			end -- 5448
			::__continue912:: -- 5448
			i = i + 1 -- 5437
		end -- 5437
	end -- 5437
end -- 5435
function Play.prototype.applyFireDanger(self, shotX) -- 5453
	local ____temp_156 = self.isCampaign and self.run.joined -- 5454
	if ____temp_156 then -- 5454
		local ____opt_151 = self.room.campaign -- 5454
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5455
		if not ____temp_155 then -- 5455
			local ____opt_153 = self.room.campaign -- 5455
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5455
		end -- 5455
		____temp_156 = ____temp_155 -- 5454
	end -- 5454
	local isStorySc = ____temp_156 -- 5454
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5454
		return -- 5457
	end -- 5457
	local dangerX = shotX -- 5459
	local best = -1 -- 5460
	local bestD = 1000000000 -- 5461
	local i = 0 -- 5462
	do -- 5462
		i = 0 -- 5463
		while i < #self.enemies do -- 5463
			do -- 5463
				local e = self.enemies[i + 1] -- 5464
				if not e.alive then -- 5464
					goto __continue918 -- 5466
				end -- 5466
				local d = math.abs(e.x - self.partner.x) -- 5468
				if d < bestD then -- 5468
					bestD = d -- 5470
					best = i -- 5471
				end -- 5471
			end -- 5471
			::__continue918:: -- 5471
			i = i + 1 -- 5463
		end -- 5463
	end -- 5463
	if best >= 0 then -- 5463
		dangerX = self.enemies[best + 1].x -- 5475
	end -- 5475
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5475
		return -- 5479
	end -- 5479
	local exposed = self:childExposed(dangerX) -- 5481
	local before = self.escort.fear -- 5482
	local dangerId = self.nextDangerId -- 5483
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5484
	self.nextDangerId = self.nextDangerId + 1 -- 5485
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5486
	if after > before then -- 5486
		self:flashSet( -- 5488
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5488
			1 -- 5488
		) -- 5488
	elseif not exposed then -- 5488
		self:flashSet("枪声没够到她", 0.5) -- 5490
	end -- 5490
end -- 5453
function Play.prototype.childExposed(self, dangerX) -- 5495
	local c = self.partner -- 5496
	if not c.alive then -- 5496
		return false -- 5498
	end -- 5498
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5498
		self.boxes, -- 5501
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5501
	) then -- 5501
		return false -- 5502
	end -- 5502
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5502
		return false -- 5505
	end -- 5505
	local toDanger = dangerX - c.x -- 5507
	local toPlayer = self.player.x - c.x -- 5508
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5508
		return false -- 5511
	end -- 5511
	return true -- 5513
end -- 5495
function Play.prototype.raycastEnemies(self, ray) -- 5517
	local best = -1 -- 5518
	local bestI = -1 -- 5519
	do -- 5519
		local i = 0 -- 5520
		while i < #self.enemies do -- 5520
			do -- 5520
				local e = self.enemies[i + 1] -- 5521
				if not e.alive then -- 5521
					goto __continue933 -- 5523
				end -- 5523
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5525
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5526
				if t >= 0 and (best < 0 or t < best) then -- 5526
					best = t -- 5528
					bestI = i -- 5529
				end -- 5529
			end -- 5529
			::__continue933:: -- 5529
			i = i + 1 -- 5520
		end -- 5520
	end -- 5520
	return {t = best, index = bestI} -- 5532
end -- 5517
function Play.prototype.raycastWorld(self, ray) -- 5535
	return self:raycastSolid(ray).t -- 5536
end -- 5535
function Play.prototype.raycastSolid(self, ray) -- 5540
	local best = -1 -- 5541
	local bestBox = nil -- 5542
	for ____, box in ipairs(self.boxes) do -- 5543
		do -- 5543
			if box.broken == true or box.hidden == true then -- 5543
				goto __continue938 -- 5545
			end -- 5545
			local t = hitBox(ray, box) -- 5550
			if t > 2 and (best < 0 or t < best) then -- 5550
				best = t -- 5553
				bestBox = box -- 5554
			end -- 5554
		end -- 5554
		::__continue938:: -- 5554
	end -- 5554
	if ray.dy < 0 then -- 5554
		local t = -ray.y / ray.dy -- 5558
		if t >= 0 and (best < 0 or t < best) then -- 5558
			best = t -- 5560
			bestBox = nil -- 5561
		end -- 5561
	end -- 5561
	return {t = best, box = bestBox} -- 5564
end -- 5540
function Play.prototype.dropFor(self, e) -- 5568
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5568
		return -- 5570
	end -- 5570
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5570
		return -- 5573
	end -- 5573
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5575
	local ____self_pickups_157 = self.pickups -- 5575
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5576
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5577
		kind = e.drop, -- 5577
		x = e.x, -- 5577
		y = e.y, -- 5577
		depth = e.depth, -- 5578
		label = label .. " ×1" -- 5578
	} -- 5578
	self:log("掉落 " .. label) -- 5580
end -- 5568
function Play.prototype.damageProp(self, b, amount) -- 5584
	if b.breakable == nil or b.broken == true then -- 5584
		return -- 5586
	end -- 5586
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5586
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5588
	if b.breakable.hp > 0 then -- 5588
		if b.id ~= nil then -- 5588
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5591
			state.hp = b.breakable.hp -- 5592
			self.run.props[b.id] = state -- 5593
		end -- 5593
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5595
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5596
		return -- 5597
	end -- 5597
	b.broken = true -- 5599
	for ____, other in ipairs(self.boxes) do -- 5600
		if other.id ~= nil and other.id == b.id then -- 5600
			other.broken = true -- 5602
		end -- 5602
	end -- 5602
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5605
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5606
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5607
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5608
end -- 5584
function Play.prototype.slideDepth(self, a, distance) -- 5612
	a.depth = self:limitDepth(a, a.depth + distance) -- 5613
end -- 5612
function Play.prototype.limitDepth(self, a, target) -- 5616
	local road = self.room.depth -- 5617
	if road == nil or target == a.depth then -- 5617
		return a.depth -- 5619
	end -- 5619
	local next = math.max( -- 5621
		road.min, -- 5621
		math.min(road.max, target) -- 5621
	) -- 5621
	local half = a.w / 2 -- 5622
	for ____, b in ipairs(self.boxes) do -- 5623
		do -- 5623
			local footprint = b.depth -- 5624
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5624
				goto __continue957 -- 5629
			end -- 5629
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5631
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5632
			if a.depth <= front and next > front then -- 5632
				next = front -- 5634
			elseif a.depth >= back and next < back then -- 5634
				next = back -- 5636
			end -- 5636
		end -- 5636
		::__continue957:: -- 5636
	end -- 5636
	return next -- 5639
end -- 5616
function Play.prototype.cartLatchBounds(self) -- 5643
	if self.room.key ~= "outside" or self.cartDocked then -- 5643
		return nil -- 5644
	end -- 5644
	local arch = self.room.arch -- 5645
	local halfWidth = self.room.cart.bodyW / 2 -- 5646
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5647
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5648
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5649
end -- 5643
function Play.prototype.slideX(self, a, dx) -- 5653
	local nx = a.x + dx -- 5654
	local half = a.w / 2 -- 5655
	local room = self.room -- 5656
	nx = math.max( -- 5657
		room.minX + half, -- 5657
		math.min(room.maxX - half, nx) -- 5657
	) -- 5657
	local i = 0 -- 5658
	do -- 5658
		i = 0 -- 5659
		while i < #self.boxes do -- 5659
			do -- 5659
				local b = self.boxes[i + 1] -- 5660
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5660
					goto __continue966 -- 5662
				end -- 5662
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5662
					goto __continue966 -- 5665
				end -- 5665
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5665
					goto __continue966 -- 5668
				end -- 5668
				if nx + half > b.x0 and nx - half < b.x1 then -- 5668
					if a.x <= b.x0 then -- 5668
						nx = b.x0 - half -- 5672
					elseif a.x >= b.x1 then -- 5672
						nx = b.x1 + half -- 5674
					else -- 5674
						nx = a.x -- 5676
					end -- 5676
				end -- 5676
			end -- 5676
			::__continue966:: -- 5676
			i = i + 1 -- 5659
		end -- 5659
	end -- 5659
	local latch = self:cartLatchBounds() -- 5680
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5680
		if a.x <= latch.x then -- 5680
			nx = latch.x - half -- 5684
		elseif a.x >= latch.x + latch.width then -- 5684
			nx = latch.x + latch.width + half -- 5686
		else -- 5686
			nx = a.x -- 5688
		end -- 5688
	end -- 5688
	a.x = nx -- 5691
end -- 5653
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5695
	local gMul = 1 -- 5696
	if usePlayerFeel == true then -- 5696
		if self.jumpCutActive and a.vy > 80 then -- 5696
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5700
		end -- 5700
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5700
			gMul = 0.8 -- 5703
		elseif not a.onGround and a.vy < -55 then -- 5703
			gMul = 1.24 -- 5705
		end -- 5705
	end -- 5705
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5708
	if a.vy < -900 then -- 5708
		a.vy = -900 -- 5710
	end -- 5710
	local ny = a.y + a.vy * dt -- 5712
	local half = a.w / 2 -- 5713
	if a.vy <= 0 then -- 5713
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5716
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5717
		local ground = self:groundAt( -- 5718
			a.x, -- 5718
			a.y + 0.5 + reach, -- 5718
			half, -- 5718
			a.depth, -- 5718
			crouchRise -- 5718
		) -- 5718
		if ny <= ground then -- 5718
			ny = ground -- 5720
			a.vy = 0 -- 5721
			a.onGround = true -- 5722
		else -- 5722
			a.onGround = false -- 5724
		end -- 5724
	else -- 5724
		a.onGround = false -- 5727
		local i = 0 -- 5728
		do -- 5728
			i = 0 -- 5729
			while i < #self.boxes do -- 5729
				do -- 5729
					local b = self.boxes[i + 1] -- 5730
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5730
						goto __continue989 -- 5732
					end -- 5732
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5732
						goto __continue989 -- 5735
					end -- 5735
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5735
						goto __continue989 -- 5738
					end -- 5738
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5738
						ny = b.y0 - a.h -- 5741
						a.vy = 0 -- 5742
					end -- 5742
				end -- 5742
				::__continue989:: -- 5742
				i = i + 1 -- 5729
			end -- 5729
		end -- 5729
	end -- 5729
	a.y = ny -- 5746
end -- 5695
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5750
	if depth == nil then -- 5750
		depth = 0 -- 5750
	end -- 5750
	if crouchRise == nil then -- 5750
		crouchRise = 0 -- 5750
	end -- 5750
	local g = -9999 -- 5751
	local i = 0 -- 5752
	do -- 5752
		i = 0 -- 5753
		while i < #self.floors do -- 5753
			local f = self.floors[i + 1] -- 5754
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5754
				g = f.y1 -- 5756
			end -- 5756
			i = i + 1 -- 5753
		end -- 5753
	end -- 5753
	do -- 5753
		i = 0 -- 5759
		while i < #self.boxes do -- 5759
			do -- 5759
				local b = self.boxes[i + 1] -- 5760
				if b.broken == true or b.hidden == true or b.soft == true then -- 5760
					goto __continue999 -- 5762
				end -- 5762
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5764
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5764
					g = b.y1 -- 5767
				end -- 5767
			end -- 5767
			::__continue999:: -- 5767
			i = i + 1 -- 5759
		end -- 5759
	end -- 5759
	return g -- 5770
end -- 5750
function Play.prototype.updateCamera(self, dt) -- 5773
	local p = self.player -- 5774
	local tx = p.x + p.facing * 30 -- 5775
	local ty = p.y + CAM_LOOK_UP -- 5776
	local k = math.min(1, CAM_FOLLOW * dt) -- 5777
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5778
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5779
end -- 5773
function Play.prototype.clampCamera(self, w, h) -- 5783
	local room = self.room -- 5784
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5785
	local spanX = room.maxX - room.minX -- 5786
	if spanX <= halfW * 2 then -- 5786
		self.cam.x = (room.minX + room.maxX) / 2 -- 5788
	else -- 5788
		self.cam.x = math.max( -- 5790
			room.minX + halfW, -- 5790
			math.min(room.maxX - halfW, self.cam.x) -- 5790
		) -- 5790
	end -- 5790
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5793
	local spanY = room.height -- 5794
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5795
	if spanY <= halfH * 2 then -- 5795
		self.cam.y = camY -- 5797
	else -- 5797
		self.cam.y = math.max( -- 5799
			camY, -- 5799
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5799
		) -- 5799
	end -- 5799
end -- 5783
function Play.prototype.flashSet(self, text, t) -- 5803
	self.flash = text -- 5804
	self.flashT = t -- 5805
end -- 5803
function Play.prototype.statusText(self) -- 5809
	local p = self.player -- 5810
	local parts = {} -- 5811
	local who = self.childMode and "小满" or "周戍" -- 5812
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5813
	if self.room.key == "prologue" then -- 5813
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5816
		if self.phase == "prologue-wake" then -- 5816
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5818
		elseif self.phase == "prologue-shadow" then -- 5818
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5820
		elseif self.phase == "prologue-escape" then -- 5820
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5822
		elseif self.phase == "prologue-hide" then -- 5822
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5824
		elseif self.phase == "prologue-wait" then -- 5824
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5826
		elseif self.phase == "prologue-give" then -- 5826
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5828
		else -- 5828
			parts[#parts + 1] = "跟随" -- 5830
		end -- 5830
		if self.paused then -- 5830
			parts[#parts + 1] = "已暂停" -- 5833
		end -- 5833
		return table.concat(parts, " · ") -- 5835
	end -- 5835
	if self.room.key == "street" then -- 5835
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5838
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5839
		if self.paused then -- 5839
			parts[#parts + 1] = "已暂停" -- 5841
		end -- 5841
		return table.concat(parts, " · ") -- 5843
	end -- 5843
	if self.room.key == "gate" then -- 5843
		local ____temp_160 -- 5846
		if self.room.story == nil then -- 5846
			____temp_160 = nil -- 5846
		else -- 5846
			____temp_160 = self.room.story.gate -- 5846
		end -- 5846
		local g = ____temp_160 -- 5846
		if g ~= nil then -- 5846
			parts[#parts + 1] = self:gateLabel() -- 5848
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5849
				0, -- 5850
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5850
			))) .. " 秒" -- 5850
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5851
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5852
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5853
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5854
			if self.gateFailCount > 0 then -- 5854
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5856
			end -- 5856
			if self.flash ~= "" then -- 5856
				parts[#parts + 1] = self.flash -- 5859
			end -- 5859
		end -- 5859
		if self.paused then -- 5859
			parts[#parts + 1] = "已暂停" -- 5863
		end -- 5863
		return table.concat(parts, " · ") -- 5865
	end -- 5865
	if self.room.key == "forest" then -- 5865
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5868
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5869
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5870
		if self.caughtT > 0 then -- 5870
			parts[#parts + 1] = "复位中" -- 5872
		end -- 5872
		if self.paused then -- 5872
			parts[#parts + 1] = "已暂停" -- 5875
		end -- 5875
		return table.concat(parts, " · ") -- 5877
	end -- 5877
	if self.room.key == "tower" then -- 5877
		if self.phase == "tower-wait" then -- 5877
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5881
		elseif self.phase == "tower-knock" then -- 5881
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5883
		elseif self.phase == "tower-enter" then -- 5883
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5885
		elseif self.phase == "tower-desk" then -- 5885
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5887
		elseif self.phase == "tower-given" then -- 5887
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5889
		else -- 5889
			parts[#parts + 1] = "片尾" -- 5891
		end -- 5891
		if self.paused then -- 5891
			parts[#parts + 1] = "已暂停" -- 5894
		end -- 5894
		return table.concat(parts, " · ") -- 5896
	end -- 5896
	if self.room.key == "village" then -- 5896
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5899
		if self.hasBottle then -- 5899
			parts[#parts + 1] = "有瓶" -- 5901
		elseif self.bottleFly ~= nil then -- 5901
			parts[#parts + 1] = "瓶在飞" -- 5903
		else -- 5903
			parts[#parts + 1] = "空手" -- 5905
		end -- 5905
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5907
		if self.scavChase then -- 5907
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5909
		end -- 5909
		if self.passed then -- 5909
			parts[#parts + 1] = "已过通行线" -- 5912
		end -- 5912
		if self.paused then -- 5912
			parts[#parts + 1] = "已暂停" -- 5915
		end -- 5915
		return table.concat(parts, " · ") -- 5917
	end -- 5917
	local isChild = self.childMode -- 5920
	if isChild then -- 5920
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5922
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5923
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5924
	else -- 5924
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5926
		if p.rollT > 0 then -- 5926
			parts[#parts + 1] = "翻滚中" -- 5928
		end -- 5928
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5930
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5931
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5932
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5933
	end -- 5933
	if self.checkpoint >= 0 then -- 5933
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5936
	end -- 5936
	if self.paused then -- 5936
		parts[#parts + 1] = "已暂停" -- 5939
	end -- 5939
	return table.concat(parts, " · ") -- 5941
end -- 5809
function Play.prototype.aliveEnemies(self) -- 5945
	local n = 0 -- 5946
	local i = 0 -- 5947
	do -- 5947
		i = 0 -- 5948
		while i < #self.enemies do -- 5948
			if self.enemies[i + 1].alive then -- 5948
				n = n + 1 -- 5950
			end -- 5950
			i = i + 1 -- 5948
		end -- 5948
	end -- 5948
	return n -- 5953
end -- 5945
function Play.prototype.threatened(self) -- 5958
	do -- 5958
		local i = 0 -- 5959
		while i < #self.enemies do -- 5959
			local e = self.enemies[i + 1] -- 5960
			if e.alive and e.warnT > 0 then -- 5960
				return true -- 5962
			end -- 5962
			i = i + 1 -- 5959
		end -- 5959
	end -- 5959
	return false -- 5965
end -- 5958
function Play.prototype.gateSecondsLeft(self) -- 5968
	local ____temp_161 -- 5969
	if self.room.story == nil then -- 5969
		____temp_161 = nil -- 5969
	else -- 5969
		____temp_161 = self.room.story.gate -- 5969
	end -- 5969
	local g = ____temp_161 -- 5969
	if g == nil then -- 5969
		return 0 -- 5971
	end -- 5971
	return math.max( -- 5973
		0, -- 5973
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5973
	) -- 5973
end -- 5968
function Play.prototype.gateLabel(self) -- 5976
	if self.phase == "gate-idle" then -- 5976
		return "待就位" -- 5978
	end -- 5978
	if self.phase == "gate-hold" then -- 5978
		return "守点中" -- 5981
	end -- 5981
	if self.phase == "gate-send" then -- 5981
		return "送别" -- 5984
	end -- 5984
	if self.phase == "gate-farewell" then -- 5984
		return "嘱咐 " .. tostring(self.phaseTick) -- 5987
	end -- 5987
	if self.phase == "gate-count" then -- 5987
		return "数数 " .. tostring(self.countTick) -- 5990
	end -- 5990
	return "她走" -- 5992
end -- 5976
function Play.prototype.dogLabel(self) -- 5996
	if self.dogState == "ear" then -- 5996
		return "转耳" -- 5998
	end -- 5998
	if self.dogState == "chase" then -- 5998
		return "追" -- 6001
	end -- 6001
	if self.dogState == "sniff" then -- 6001
		return "停" -- 6004
	end -- 6004
	if self.dogState == "back" then -- 6004
		return "回线" -- 6007
	end -- 6007
	return "巡逻" -- 6009
end -- 5996
function Play.prototype.doorXOf(self) -- 6012
	local ____temp_162 -- 6013
	if self.room.story == nil then -- 6013
		____temp_162 = nil -- 6013
	else -- 6013
		____temp_162 = self.room.story.tower -- 6013
	end -- 6013
	local t = ____temp_162 -- 6013
	return t == nil and 0 or t.doorX -- 6014
end -- 6012
function Play.prototype.scavLabel(self) -- 6018
	if self.scavState == "chase" then -- 6018
		return "追" -- 6020
	end -- 6020
	if self.scavState == "turn" then -- 6020
		return "转头" -- 6023
	end -- 6023
	if self.scavState == "walk" then -- 6023
		return "赶来" -- 6026
	end -- 6026
	if self.scavState == "stall" then -- 6026
		return "停住" -- 6029
	end -- 6029
	if self.scavState == "back" then -- 6029
		return "回位" -- 6032
	end -- 6032
	return "巡逻" -- 6034
end -- 6018
function Play.prototype.hintText(self) -- 6038
	if self.paused then -- 6038
		return "Esc 继续 · R 重置" -- 6040
	end -- 6040
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6040
		if self:threatened() then -- 6040
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6046
		end -- 6046
		if self.coverHug then -- 6046
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6049
		end -- 6049
		if self.coverNear then -- 6049
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6052
		end -- 6052
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6054
	end -- 6054
	if self.flash ~= "" then -- 6054
		return self.flash -- 6057
	end -- 6057
	if self.room.key == "prologue" then -- 6057
		if self.phase == "prologue-wake" then -- 6057
			return "父亲在门外唤 · 小满睁眼" -- 6061
		end -- 6061
		if self.phase == "prologue-shadow" then -- 6061
			return "墙上两道人影 · 碗滚到脚边" -- 6064
		end -- 6064
		if self.phase == "prologue-escape" then -- 6064
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6067
		end -- 6067
		if self.phase == "prologue-hide" then -- 6067
			return "柜门合上 · 屏住呼吸" -- 6070
		end -- 6070
		if self.phase == "prologue-wait" then -- 6070
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6073
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6074
		end -- 6074
		if self.phase == "prologue-give" then -- 6074
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6077
		end -- 6077
		return "她跟着你了 · 两人一起走到门口 680" -- 6079
	end -- 6079
	if self.room.key == "street" then -- 6079
		if self:aliveEnemies() > 0 then -- 6079
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6083
		end -- 6083
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6085
	end -- 6085
	if self.room.key == "gate" then -- 6085
		local ____temp_163 -- 6088
		if self.room.story == nil then -- 6088
			____temp_163 = nil -- 6088
		else -- 6088
			____temp_163 = self.room.story.gate -- 6088
		end -- 6088
		local g = ____temp_163 -- 6088
		if g ~= nil then -- 6088
			if self.phase == "gate-idle" then -- 6088
				if self.gateNeedConfirm then -- 6088
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6092
				end -- 6092
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6094
			end -- 6094
			if self.phase == "gate-hold" then -- 6094
				if self.coveredFlash > 0 then -- 6094
					return "掩体挡下了这一枪 · 别露头" -- 6098
				end -- 6098
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6100
			end -- 6100
			if self.phase == "gate-send" then -- 6100
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6103
			end -- 6103
			if self.phase == "gate-farewell" then -- 6103
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6106
			end -- 6106
			if self.phase == "gate-count" then -- 6106
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6106
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6110
				end -- 6110
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6112
			end -- 6112
			return "她自己走 · 跟着出城门 1120" -- 6114
		end -- 6114
	end -- 6114
	if self.room.key == "forest" then -- 6114
		if self.dogState == "chase" then -- 6114
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6119
		end -- 6119
		if self.dogState == "ear" then -- 6119
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6122
		end -- 6122
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6124
	end -- 6124
	if self.room.key == "tower" then -- 6124
		if self.phase == "tower-wait" then -- 6124
			return "走到门前 445 点一次 E 敲两下" -- 6128
		end -- 6128
		if self.phase == "tower-knock" then -- 6128
			return "敲两下 · 等门开" -- 6131
		end -- 6131
		if self.phase == "tower-given" then -- 6131
			return "递交针套和纸条 · 看登记簿最后一行" -- 6134
		end -- 6134
		return "片尾 · 点 E 再玩一次，回到序章" -- 6136
	end -- 6136
	if self.room.key == "village" then -- 6136
		if self.bottleFly ~= nil then -- 6136
			return "等瓶子落地 · 触地才发声" -- 6140
		end -- 6140
		if self.hasBottle then -- 6140
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6143
		end -- 6143
		if self.passed then -- 6143
			return "右侧暗渠口 · 蹲下向后墙走" -- 6146
		end -- 6146
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6148
	end -- 6148
	if self.room.key == "outside" then -- 6148
		if self.focusCart then -- 6148
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6152
		end -- 6152
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6154
	end -- 6154
	if self.escort.state == "frozen" then -- 6154
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6154
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6158
		end -- 6158
		return "小满吓住了 · 走过去，靠近再点 E" -- 6160
	end -- 6160
	if self.escort.state == "calming" then -- 6160
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6163
	end -- 6163
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6165
end -- 6038
__TS__SetDescriptor( -- 6038
	Play.prototype, -- 6038
	"paused", -- 6038
	{ -- 6038
		get = function(self) -- 6038
			return self.isPaused -- 663
		end, -- 663
		set = function(self, value) -- 663
			self.isPaused = value -- 665
			if value then -- 665
				self.jumpBufT = 0 -- 666
			end -- 666
		end -- 666
	}, -- 666
	true -- 666
) -- 666
return ____exports -- 666