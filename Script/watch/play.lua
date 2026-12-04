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
local makeActor, rayInterval, hitBox, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H -- 6198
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
function makeActor(room, index) -- 6198
	local sp = room.spawns -- 6199
	if index < 0 or index >= #sp then -- 6200
		return { -- 6201
			x = 0, -- 6201
			y = 0, -- 6201
			depth = 0, -- 6201
			depthSpeed = 0, -- 6201
			vx = 0, -- 6201
			vy = 0, -- 6201
			w = CHILD_W, -- 6201
			h = CHILD_H, -- 6201
			onGround = true, -- 6201
			facing = 1, -- 6201
			crouch = false, -- 6201
			rollT = 0, -- 6201
			covered = false, -- 6201
			alive = false -- 6201
		} -- 6201
	end -- 6201
	local s = sp[index + 1] -- 6203
	local child = s.h < SOLDIER_H -- 6204
	local ground = room.depth -- 6205
	local depth = ground == nil and 0 or math.max( -- 6206
		ground.min, -- 6206
		math.min(ground.max, s.depth or 0) -- 6206
	) -- 6206
	return { -- 6207
		x = s.x, -- 6208
		y = s.y, -- 6208
		depth = depth, -- 6208
		depthSpeed = 0, -- 6208
		vx = 0, -- 6208
		vy = 0, -- 6208
		w = child and CHILD_W or SOLDIER_W, -- 6209
		h = child and CHILD_H or SOLDIER_H, -- 6210
		onGround = true, -- 6211
		facing = 1, -- 6211
		crouch = false, -- 6211
		rollT = 0, -- 6211
		covered = false, -- 6211
		alive = true -- 6211
	} -- 6211
end -- 6211
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6216
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6217
end -- 6216
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6224
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6225
end -- 6224
function rayInterval(origin, direction, min, max) -- 6232
	if direction == 0 then -- 6233
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6234
	end -- 6234
	local a = (min - origin) / direction -- 6236
	local b = (max - origin) / direction -- 6237
	return { -- 6238
		min = math.min(a, b), -- 6238
		max = math.max(a, b) -- 6238
	} -- 6238
end -- 6238
function hitBox(ray, box) -- 6242
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6243
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6244
	local enter = math.max(0, x.min, y.min) -- 6245
	local leave = math.min(99999, x.max, y.max) -- 6246
	if box.depth ~= nil then -- 6247
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6248
		enter = math.max(enter, depth.min) -- 6249
		leave = math.min(leave, depth.max) -- 6250
	end -- 6250
	return leave >= enter and enter or -1 -- 6252
end -- 6252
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
function Play.prototype.isUnderLowCeiling(self) -- 1971
	return self.childMode and self:needsCrouch(self.player) -- 1972
end -- 1971
function Play.prototype.canUseAmmoPack(self) -- 1976
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 1977
end -- 1976
function Play.prototype.useAmmoPack(self) -- 1982
	if not self:canUseAmmoPack() then -- 1983
		return false -- 1984
	end -- 1984
	local inv = self.run.inventory -- 1986
	self.reloadT = 0 -- 1987
	self:closeReloadPuzzle() -- 1988
	inv.ammo = inv.ammo - 1 -- 1989
	self:flashSet("备用弹包 · 膛内补满", 1) -- 1990
	self:log("用备用弹包") -- 1991
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 1992
	return true -- 1993
end -- 1982
function Play.prototype.needsCrouch(self, a) -- 1997
	for ____, box in ipairs(self.boxes) do -- 1998
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1999
			return true -- 2003
		end -- 2003
	end -- 2003
	return false -- 2006
end -- 1997
function Play.prototype.coverAt(self, a) -- 2013
	local best = nil -- 2014
	local bestGap = 24 -- 2015
	local half = a.w / 2 -- 2016
	local i = 0 -- 2017
	do -- 2017
		i = 0 -- 2018
		while i < #self.boxes do -- 2018
			do -- 2018
				local b = self.boxes[i + 1] -- 2019
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2020
					goto __continue258 -- 2021
				end -- 2021
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2023
					goto __continue258 -- 2024
				end -- 2024
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2026
				if gap < bestGap then -- 2027
					bestGap = gap -- 2028
					best = b -- 2029
				end -- 2029
			end -- 2029
			::__continue258:: -- 2029
			i = i + 1 -- 2018
		end -- 2018
	end -- 2018
	return best -- 2032
end -- 2013
function Play.prototype.nearCover(self, a) -- 2035
	return self:coverAt(a) ~= nil -- 2036
end -- 2035
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2040
	if enemy == nil then -- 2041
		return false -- 2042
	end -- 2042
	local fromRight = enemy.x >= a.x -- 2044
	local edge = fromRight and b.x0 or b.x1 -- 2045
	local ____fromRight_89 -- 2046
	if fromRight then -- 2046
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2046
	else -- 2046
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2047
	end -- 2047
	local between = ____fromRight_89 -- 2046
	local separation = enemy.x - a.x -- 2048
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2049
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2050
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2051
end -- 2040
function Play.prototype.nearestEnemy(self, a) -- 2054
	local best -- 2055
	local bestD = 1000000000 -- 2056
	local i = 0 -- 2057
	do -- 2057
		i = 0 -- 2058
		while i < #self.enemies do -- 2058
			do -- 2058
				local e = self.enemies[i + 1] -- 2059
				if not e.alive then -- 2060
					goto __continue267 -- 2061
				end -- 2061
				local d = math.abs(e.x - a.x) -- 2063
				if d < bestD then -- 2064
					bestD = d -- 2065
					best = e -- 2066
				end -- 2066
			end -- 2066
			::__continue267:: -- 2066
			i = i + 1 -- 2058
		end -- 2058
	end -- 2058
	return best -- 2069
end -- 2054
function Play.prototype.refreshCover(self, a, input) -- 2073
	if self.childMode then -- 2074
		self.coverNear = false -- 2075
		self.coverHug = false -- 2076
		self.coverEntity = "" -- 2077
		self.coverBlocking = false -- 2078
		a.covered = false -- 2079
		return -- 2080
	end -- 2080
	local b = self:coverAt(a) -- 2082
	self.coverNear = b ~= nil -- 2083
	a.covered = self.coverNear and input.cover.held -- 2084
	self.coverHug = a.covered -- 2085
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2086
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2087
		b, -- 2087
		a, -- 2087
		self:nearestEnemy(a) -- 2087
	) -- 2087
end -- 2073
function Play.prototype.cartHandleInReach(self, a) -- 2091
	if a == nil then -- 2091
		a = self.player -- 2091
	end -- 2091
	local c = self.room.cart -- 2092
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2093
		return false -- 2094
	end -- 2094
	local handleX = self.cartAxle + c.handleOffset -- 2096
	local ____table_childMode_90 -- 2097
	if self.childMode then -- 2097
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2098
	else -- 2098
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2099
	end -- 2099
	local depthOk = ____table_childMode_90 -- 2097
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2100
end -- 2091
function Play.prototype.nearLowLedge(self, a, facing) -- 2105
	if facing == nil then -- 2105
		facing = a.facing -- 2105
	end -- 2105
	local reach = 26 -- 2106
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2107
	local x1 = x0 + reach -- 2108
	local i = 0 -- 2109
	do -- 2109
		i = 0 -- 2110
		while i < #self.boxes do -- 2110
			do -- 2110
				local b = self.boxes[i + 1] -- 2111
				if b.passable or b.broken or b.hidden or b.soft then -- 2112
					goto __continue276 -- 2112
				end -- 2112
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2113
					goto __continue276 -- 2114
				end -- 2114
				local rise = b.y1 - a.y -- 2116
				if rise > 0 and rise <= LEDGE_RISE then -- 2117
					return true -- 2118
				end -- 2118
			end -- 2118
			::__continue276:: -- 2118
			i = i + 1 -- 2110
		end -- 2110
	end -- 2110
	return false -- 2121
end -- 2105
function Play.prototype.stepPlayer(self, a, dt, input) -- 2124
	a.depthSpeed = 0 -- 2125
	if not a.alive then -- 2126
		return -- 2127
	end -- 2127
	local isChild = self.childMode -- 2129
	local lowArch = isChild and self:needsCrouch(a) -- 2131
	if self:storyLocked() then -- 2133
		a.vx = 0 -- 2134
		a.crouch = isChild and lowArch -- 2135
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2136
		self.coyoteT = 0 -- 2137
		self.jumpBufT = 0 -- 2138
		self.playerJumped = false -- 2139
		self.jumpCutActive = false -- 2140
		self:fallY(a, dt) -- 2141
		return -- 2142
	end -- 2142
	if not isChild and self.escort.state == "calming" then -- 2145
		a.crouch = false -- 2146
		a.h = SOLDIER_H -- 2147
		a.vx = 0 -- 2148
		self.coyoteT = 0 -- 2149
		self.jumpBufT = 0 -- 2150
		self.playerJumped = false -- 2151
		self.jumpCutActive = false -- 2152
		self:fallY(a, dt) -- 2153
		return -- 2154
	end -- 2154
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2156
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2157
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2158
	local nearCover = not isChild and self:nearCover(a) -- 2159
	a.covered = nearCover and input.cover.held -- 2160
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2162
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2163
	if a.onGround then -- 2166
		self.coyoteT = 0.09 -- 2167
		self.playerJumped = false -- 2168
		self.jumpCutActive = false -- 2169
	else -- 2169
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2171
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2172
			self.jumpCutActive = true -- 2173
		end -- 2173
	end -- 2173
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2176
		self.jumpBufT = 0 -- 2177
	elseif input.jump.pressed then -- 2178
		self.jumpBufT = 0.1 -- 2179
		self.bufferedJumpReleased = input.jump.released -- 2180
	else -- 2180
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2182
		if self.jumpBufT > 0 and input.jump.released then -- 2183
			self.bufferedJumpReleased = true -- 2183
		end -- 2183
	end -- 2183
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2188
		a.rollT = 0 -- 2188
	end -- 2188
	if a.rollT > 0 then -- 2189
		if a.rollT <= 0.075 then -- 2190
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2191
				a.rollT = 0 -- 2192
				self.jumpBufT = 0 -- 2193
				self:shoot(a) -- 2194
				return -- 2195
			end -- 2195
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2197
				a.rollT = 0 -- 2198
				a.vy = SOLDIER_JUMP -- 2199
				a.onGround = false -- 2200
				self.coyoteT = 0 -- 2201
				self.jumpBufT = 0 -- 2202
				self.playerJumped = true -- 2203
				self.jumpCutActive = self.bufferedJumpReleased -- 2204
				self:flashSet("翻上去", 0.3) -- 2205
				return -- 2206
			end -- 2206
		end -- 2206
		local rollStep = math.min(dt, a.rollT) -- 2209
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2210
		local curveMul = 1.28 - 0.56 * progress -- 2211
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2212
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2213
		a.vx = a.facing * rollSpd * curveMul -- 2214
		self:slideX(a, a.vx * rollStep) -- 2215
		self:fallY(a, dt, true) -- 2216
		if a.rollT <= 0 then -- 2217
			self:flashSet("翻滚结束", 0.5) -- 2218
		end -- 2218
		return -- 2220
	end -- 2220
	if not isChild and self.jumpBufT > 0 then -- 2223
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2224
		local vault = self:nearLowLedge(a, facing) -- 2225
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2226
		if canVault then -- 2227
			a.facing = facing -- 2228
			self.jumpBufT = 0 -- 2229
			a.vy = SOLDIER_JUMP -- 2230
			a.onGround = false -- 2231
			self.coyoteT = 0 -- 2232
			self.playerJumped = true -- 2233
			self.jumpCutActive = self.bufferedJumpReleased -- 2234
			self:flashSet("翻上去", 0.3) -- 2235
			return -- 2236
		end -- 2236
		if a.onGround then -- 2238
			a.facing = facing -- 2239
			self.jumpBufT = 0 -- 2240
			a.rollT = ROLL_TIME -- 2241
			self:flashSet("翻滚", 0.3) -- 2242
			return -- 2243
		end -- 2243
	end -- 2243
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2247
	if isChild then -- 2248
		if input.cover.held then -- 2249
			speed = CHILD_SLOW -- 2250
		end -- 2250
		if a.crouch then -- 2252
			speed = CHILD_SLOW -- 2253
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2254
			speed = CHILD_SPEED * 1.22 -- 2257
		end -- 2257
	else -- 2257
		if self:isEscortRoom() then -- 2260
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2261
		end -- 2261
		if a.covered then -- 2263
			speed = speed * 0.45 -- 2264
		end -- 2264
	end -- 2264
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2269
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2270
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2272
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2273
	if dir ~= 0 then -- 2274
		a.facing = dir > 0 and 1 or -1 -- 2275
	end -- 2275
	local targetVx = dir * speed * diagonal -- 2278
	if handsBusy then -- 2279
		a.vx = 0 -- 2280
	elseif dir ~= 0 then -- 2281
		local reversing = a.vx * targetVx < -1 -- 2282
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2283
		local maxStep = speed / rampTime * dt -- 2284
		local diffVx = targetVx - a.vx -- 2285
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2286
	else -- 2286
		local stopTime = a.onGround and 0.04 or 0.08 -- 2288
		local maxDecel = speed / stopTime * dt -- 2289
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2290
	end -- 2290
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2294
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2295
		a.vy = CHILD_JUMP -- 2296
		a.onGround = false -- 2297
		self.coyoteT = 0 -- 2298
		self.jumpBufT = 0 -- 2299
		self.playerJumped = true -- 2300
		self.jumpCutActive = self.bufferedJumpReleased -- 2301
		self:flashSet("跳", 0.25) -- 2302
	end -- 2302
	local previousDepth = a.depth -- 2306
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2307
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2308
	self:slideX(a, a.vx * dt) -- 2309
	self:fallY(a, dt, true) -- 2310
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2313
		self:shoot(a) -- 2314
	end -- 2314
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2317
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2318
	if ____temp_93 then -- 2318
		local ____opt_91 = self.room.campaign -- 2319
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2318
	end -- 2318
	if ____temp_93 and wantManualReload then -- 2318
		input.uiRightPressed = false -- 2320
		self:beginReload() -- 2321
	end -- 2321
end -- 2124
function Play.prototype.stepPartner(self, p, dt) -- 2326
	local a = self.partner -- 2327
	if not a.alive then -- 2328
		return -- 2329
	end -- 2329
	a.crouch = false -- 2331
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2332
	a.vx = 0 -- 2333
	a.depthSpeed = 0 -- 2334
	self:fallY(a, dt) -- 2335
end -- 2326
function Play.prototype.stepEscort(self, dt, input) -- 2342
	local a = self.partner -- 2343
	a.depthSpeed = 0 -- 2344
	if not a.alive then -- 2345
		return -- 2346
	end -- 2346
	if self.room.key == "gatepath" then -- 2348
		if self.carryOn then -- 2350
			return -- 2351
		end -- 2351
		local p = self.player -- 2354
		a.depth = p.depth -- 2355
		a.facing = p.facing -- 2356
		a.crouch = false -- 2357
		a.h = CHILD_H -- 2358
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2359
		a.y = p.y -- 2360
		a.vy = 0 -- 2361
		a.vx = p.vx -- 2362
		a.onGround = p.onGround -- 2363
		return -- 2364
	end -- 2364
	if not self:escortOn() then -- 2366
		a.vx = 0 -- 2367
		self:fallY(a, dt) -- 2368
		return -- 2369
	end -- 2369
	local p = self.player -- 2371
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2372
	local hadKnock1 = self.escort.knock1 -- 2373
	local hadKnock2 = self.escort.knock2 -- 2374
	self.calmConsumed = self.escort:update( -- 2375
		input, -- 2375
		p.x, -- 2375
		p.facing, -- 2375
		a.x, -- 2375
		dist -- 2375
	) -- 2375
	if not hadKnock1 and self.escort.knock1 then -- 2377
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2378
	end -- 2378
	if not hadKnock2 and self.escort.knock2 then -- 2380
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2381
	end -- 2381
	a.crouch = self.escort.crouchPose -- 2383
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2384
	if not self.escort.stopped then -- 2385
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2386
		local previousDepth = a.depth -- 2387
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2388
		local distance = math.max( -- 2389
			-travel, -- 2389
			math.min(travel, targetDepth - previousDepth) -- 2389
		) -- 2389
		self:slideDepth(a, distance) -- 2390
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2391
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2392
			a.vy = CHILD_JUMP -- 2393
			a.onGround = false -- 2394
		end -- 2394
	end -- 2394
	local dir = self.escort:moveDir(a.x) -- 2397
	a.vx = dir * CHILD_SPEED -- 2398
	if dir ~= 0 then -- 2399
		a.facing = dir -- 2400
		local before = a.x -- 2401
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2402
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2404
			a.vy = CHILD_JUMP -- 2405
			a.onGround = false -- 2406
		end -- 2406
	end -- 2406
	self:fallY(a, dt) -- 2409
end -- 2342
function Play.prototype.escortOn(self) -- 2413
	if self.room.key == "checkpoint" then -- 2414
		return true -- 2415
	end -- 2415
	if self.room.key == "gatepath" then -- 2417
		return true -- 2418
	end -- 2418
	if self.room.key == "prologue" then -- 2420
		return self.phase == "prologue-follow" -- 2421
	end -- 2421
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2423
		return true -- 2425
	end -- 2425
	return self.room.key == "street" -- 2427
end -- 2413
function Play.prototype.storyLocked(self) -- 2431
	if self.caughtT > 0 then -- 2432
		return true -- 2433
	end -- 2433
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2435
		return true -- 2437
	end -- 2437
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2439
		return true -- 2440
	end -- 2440
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2442
		return true -- 2443
	end -- 2443
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2445
		return true -- 2446
	end -- 2446
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2448
		return true -- 2449
	end -- 2449
	if self.craftBench.active then -- 2452
		return true -- 2453
	end -- 2453
	return false -- 2455
end -- 2431
function Play.prototype.swapToChild(self, x) -- 2459
	local tmp = self.player -- 2460
	self.player = self.partner -- 2461
	self.partner = tmp -- 2462
	self.childMode = true -- 2463
	self.player.alive = true -- 2464
	self.player.x = self.ox + x -- 2465
	self.player.y = 0 -- 2466
	self.player.depth = 0 -- 2467
	self.player.depthSpeed = 0 -- 2468
	self.player.vy = 0 -- 2469
	self.player.vx = 0 -- 2470
	self.player.onGround = true -- 2471
	self.player.crouch = false -- 2472
	self.player.h = CHILD_H -- 2473
	self.player.facing = 1 -- 2474
	self.player.rollT = 0 -- 2475
	self.coyoteT = 0 -- 2476
	self.jumpBufT = 0 -- 2477
	self.playerJumped = false -- 2478
	self.jumpCutActive = false -- 2479
	self.partner.alive = true -- 2480
	self.cam.x = self.player.x -- 2481
end -- 2459
function Play.prototype.swapToSoldier(self, x, childX) -- 2485
	local tmp = self.player -- 2486
	self.player = self.partner -- 2487
	self.partner = tmp -- 2488
	self.childMode = false -- 2489
	self.player.alive = true -- 2490
	self.player.x = self.ox + x -- 2491
	self.player.y = 0 -- 2492
	self.player.depth = 0 -- 2493
	self.player.depthSpeed = 0 -- 2494
	self.player.vy = 0 -- 2495
	self.player.vx = 0 -- 2496
	self.player.onGround = true -- 2497
	self.player.crouch = false -- 2498
	self.player.h = SOLDIER_H -- 2499
	self.player.facing = 1 -- 2500
	self.player.rollT = 0 -- 2501
	self.coyoteT = 0 -- 2502
	self.jumpBufT = 0 -- 2503
	self.playerJumped = false -- 2504
	self.jumpCutActive = false -- 2505
	self.partner.alive = true -- 2506
	self.partner.x = self.ox + childX -- 2507
	self.partner.y = 0 -- 2508
	self.partner.depth = 0 -- 2509
	self.partner.depthSpeed = 0 -- 2510
	self.partner.vx = 0 -- 2511
	self.partner.vy = 0 -- 2512
	self.partner.onGround = true -- 2513
	self.partner.crouch = true -- 2514
	self.partner.h = CHILD_CROUCH_H -- 2515
	self.cam.x = self.player.x -- 2516
end -- 2485
function Play.prototype.stepStory(self, dt, input) -- 2520
	if self.room.key == "prologue" then -- 2521
		self:stepPrologue(dt, input) -- 2522
	elseif self.room.key == "street" then -- 2523
		self:stepStreet(dt, input) -- 2524
	elseif self.room.key == "gate" then -- 2525
		self:stepGate(dt, input) -- 2526
	elseif self.room.key == "gatepath" then -- 2527
		self:stepGatePath() -- 2528
	elseif self.room.key == "tower" then -- 2529
		self:stepTower(dt, input) -- 2530
	elseif self.room.key == "museum" then -- 2531
		self:stepMuseum(dt, input) -- 2532
	end -- 2532
end -- 2520
function Play.prototype.canPersistProgress(self) -- 2538
	return not self.isCampaign and self.run.source == "official" -- 2539
end -- 2538
function Play.prototype.wellWindow(self) -- 2543
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2544
end -- 2543
function Play.prototype.nearWell(self) -- 2549
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2550
end -- 2549
function Play.prototype.pickWell(self) -- 2558
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2559
		return false -- 2560
	end -- 2560
	self.phase = "prologue-well" -- 2562
	self.phaseTick = 0 -- 2563
	self.wellOpen = false -- 2564
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2565
	self:log("旧井拾取") -- 2566
	return true -- 2567
end -- 2558
function Play.prototype.stepPrologue(self, dt, input) -- 2570
	local child = self.partner -- 2571
	if self.museumReturn then -- 2572
		self.museumReturn = false -- 2574
		self.phase = "prologue-wait" -- 2575
		self.phaseTick = 0 -- 2576
		self.player.x = self.ox + 260 -- 2577
		self.player.y = 0 -- 2578
		self.player.depth = 0 -- 2579
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2580
	end -- 2580
	if self.phase == "prologue-wake" then -- 2583
		self.introTick = self.introTick + 1 -- 2584
		if self.introTick == 60 then -- 2585
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2586
		end -- 2586
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2588
			self.phase = "prologue-shadow" -- 2589
			self.introTick = 0 -- 2590
			self:flashSet("门缝里两道影子", 1.2) -- 2591
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2592
		end -- 2592
		return -- 2594
	end -- 2594
	if self.phase == "prologue-shadow" then -- 2596
		self.introTick = self.introTick + 1 -- 2597
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2598
			self.phase = "prologue-escape" -- 2600
			self.introTick = 0 -- 2601
			self.escapeRemaining = self.escapeDuration -- 2602
			self.escapeRetryCount = 0 -- 2603
			self:swapToChild(100) -- 2604
			self:flashSet( -- 2605
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2605
				1.6 -- 2605
			) -- 2605
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2606
		end -- 2606
		return -- 2610
	end -- 2610
	if self.phase == "prologue-escape" then -- 2612
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2613
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2614
			self.phase = "prologue-hide" -- 2616
			self.introTick = 0 -- 2617
			self.player.vx = 0 -- 2618
			self.player.crouch = true -- 2619
			self.player.h = CHILD_CROUCH_H -- 2620
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2621
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2622
			return -- 2626
		end -- 2626
		if self.escapeRemaining <= 0 then -- 2628
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2630
			self.player.x = self.ox + 100 -- 2631
			self.player.y = 0 -- 2632
			self.player.depth = 0 -- 2633
			self.player.vx = 0 -- 2634
			self.player.vy = 0 -- 2635
			self.escapeRemaining = self.escapeDuration -- 2636
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2637
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2638
			return -- 2639
		end -- 2639
		return -- 2641
	end -- 2641
	if self.phase == "prologue-hide" then -- 2643
		self.introTick = self.introTick + 1 -- 2644
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2645
			self.phase = "prologue-wait" -- 2647
			self.phaseTick = 0 -- 2648
			self.introTick = 0 -- 2649
			self:swapToSoldier(260, 300) -- 2650
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2651
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2652
		end -- 2652
		return -- 2654
	end -- 2654
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2657
	if self.phase == "prologue-wait" then -- 2658
		child.crouch = true -- 2659
		child.h = CHILD_CROUCH_H -- 2660
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2661
			self:pickWell() -- 2662
			return -- 2663
		end -- 2663
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2666
			self.archive.museumPhase = "well_reflect" -- 2668
			self.archiveDirty = true -- 2669
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2670
			return -- 2671
		end -- 2671
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2673
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2675
		if near and input.interact.pressed then -- 2676
			self.phase = "prologue-give" -- 2677
			self.phaseTick = 0 -- 2678
			self:flashSet("递出针套", 1) -- 2679
		end -- 2679
		return -- 2681
	end -- 2681
	if self.phase == "prologue-well" then -- 2683
		self.phaseTick = self.phaseTick + 1 -- 2685
		if self.phaseTick == 12 then -- 2686
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2687
		elseif self.phaseTick >= 30 then -- 2688
			self.phase = "prologue-wait" -- 2689
			self.phaseTick = 0 -- 2690
			self.wellTaken = true -- 2691
			self.wellOpen = false -- 2692
			self.run.archive.artifactOwned = true -- 2693
			self.archiveDirty = true -- 2694
			self:emit("artifactFound", { -- 2695
				x = self.ox + self.wellX, -- 2696
				y = 0, -- 2696
				room = "prologue", -- 2696
				once = true, -- 2696
				source = self.run.source -- 2697
			}) -- 2697
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2699
			self:log("井底取到时间穿梭器") -- 2700
		end -- 2700
		return -- 2702
	end -- 2702
	if self.phase == "prologue-give" then -- 2704
		self.phaseTick = self.phaseTick + 1 -- 2705
		if self.phaseTick == 36 then -- 2706
			self:flashSet("针套递过去", 0.9) -- 2707
		elseif self.phaseTick == 108 then -- 2708
			self:flashSet("纸条塞进针套", 1) -- 2709
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2710
			self.phase = "prologue-follow" -- 2711
			self.phaseTick = 0 -- 2712
			child.crouch = false -- 2713
			child.h = CHILD_H -- 2714
			self:flashSet("她跟上了", 1.2) -- 2715
		end -- 2715
		return -- 2717
	end -- 2717
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2720
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2721
		self:requestRoom(next, "序章跟到门口") -- 2722
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2723
	end -- 2723
end -- 2570
function Play.prototype.stepStreet(self, dt, input) -- 2728
	local p = self.player -- 2729
	local c = self.partner -- 2730
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2731
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2732
		self:requestRoom(next, "两人都到街尾") -- 2733
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2734
	end -- 2734
end -- 2728
function Play.prototype.spawnGateWave(self) -- 2738
	local ____self_94, ____gateSpawned_95 = self, "gateSpawned" -- 2739
	local ____self_gateSpawned_96 = ____self_94[____gateSpawned_95] -- 2739
	____self_94[____gateSpawned_95] = ____self_gateSpawned_96 + 1 -- 2739
	local idx = ____self_gateSpawned_96 -- 2739
	local enemy = { -- 2740
		x = self.ox + 620 + idx * 62, -- 2741
		y = 0, -- 2741
		w = 26, -- 2741
		h = 84, -- 2741
		alive = true, -- 2742
		hitT = 0, -- 2742
		warnT = 0, -- 2742
		fireCd = 90 + idx * 45 -- 2742
	} -- 2742
	local ____self_enemies_97 = self.enemies -- 2744
	____self_enemies_97[#____self_enemies_97 + 1] = enemy -- 2744
	return enemy -- 2745
end -- 2738
function Play.prototype.restoreGateSession(self, s) -- 2749
	local ____opt_98 = self.room.story -- 2750
	local g = ____opt_98 and ____opt_98.gate -- 2750
	if g == nil then -- 2751
		return -- 2751
	end -- 2751
	self.gateFailCount = s.gateFailCount or 0 -- 2752
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2753
		return -- 2753
	end -- 2753
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2754
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2755
	self.gateRestartArmed = not self.gateNeedConfirm -- 2756
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2757
		return -- 2757
	end -- 2757
	self.partner.x = g.waitX -- 2758
	if s.phase ~= "gate-hold" then -- 2759
		return -- 2759
	end -- 2759
	self.phase = "gate-hold" -- 2760
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2761
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2762
		local ____opt_100 = s.gateEnemies -- 2763
		local saved = ____opt_100 and ____opt_100[self.gateSpawned + 1] -- 2763
		local enemy = self:spawnGateWave() -- 2764
		if saved ~= nil then -- 2766
			enemy.x = math.max( -- 2767
				self.room.minX, -- 2767
				math.min(self.room.maxX, saved.x) -- 2767
			) -- 2767
			enemy.alive = saved.alive -- 2768
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2769
			enemy.fireCd = saved.fireCd -- 2770
		end -- 2770
	end -- 2770
end -- 2749
function Play.prototype.stepGate(self, dt, input) -- 2776
	local ____temp_102 -- 2777
	if self.room.story == nil then -- 2777
		____temp_102 = nil -- 2777
	else -- 2777
		____temp_102 = self.room.story.gate -- 2777
	end -- 2777
	local g = ____temp_102 -- 2777
	if g == nil then -- 2778
		return -- 2779
	end -- 2779
	local p = self.player -- 2781
	if self.phase == "gate-idle" then -- 2782
		local a = self.partner -- 2784
		local gap = g.waitX - a.x -- 2785
		if math.abs(gap) > 3 then -- 2786
			a.facing = gap > 0 and 1 or -1 -- 2787
			a.vx = a.facing * CHILD_SPEED -- 2788
			local beforeX = a.x -- 2789
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2790
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2791
				a.vy = CHILD_JUMP -- 2792
				a.onGround = false -- 2793
			end -- 2793
			self:fallY(a, dt) -- 2795
		else -- 2795
			a.vx = 0 -- 2797
			a.x = g.waitX -- 2798
		end -- 2798
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2801
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2802
		if self.gateNeedConfirm then -- 2803
			if not input.interact.held then -- 2806
				self.gateRestartArmed = true -- 2807
			end -- 2807
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2809
				self.gateNeedConfirm = false -- 2810
				self.gateRestartArmed = true -- 2811
				self.phase = "gate-hold" -- 2812
				self.gateTick = 0 -- 2813
				self.gateSpawned = 0 -- 2814
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2815
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2816
			end -- 2816
			return -- 2818
		end -- 2818
		if atWinch and atWait then -- 2820
			self.phase = "gate-hold" -- 2821
			self.gateTick = 0 -- 2822
			self.gateSpawned = 0 -- 2823
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2824
		end -- 2824
		return -- 2826
	end -- 2826
	if self.phase == "gate-hold" then -- 2828
		self.gateTick = self.gateTick + 1 -- 2829
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2831
			local idx = self.gateSpawned -- 2832
			self:spawnGateWave() -- 2833
			self:flashSet( -- 2834
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2834
				0.9 -- 2834
			) -- 2834
		end -- 2834
		if self.gateTick == 900 then -- 2836
			self:flashSet("棚布落下", 1) -- 2837
		elseif self.gateTick == 2100 then -- 2838
			self:flashSet("门底透进冷光了", 1) -- 2839
		end -- 2839
		if self.gateTick >= g.holdTicks then -- 2841
			self:captureGateBlood() -- 2844
			self.phase = "gate-send" -- 2845
			self.phaseTick = 0 -- 2846
			self.enemies = {} -- 2848
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2849
		end -- 2849
		return -- 2851
	end -- 2851
	if self.phase == "gate-send" then -- 2853
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2854
		if near and input.interact.pressed then -- 2855
			self:commitRoute() -- 2858
			self:swapToChild(g.doorX + 30) -- 2859
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2860
			self.phaseTick = 0 -- 2861
			self.countTick = 0 -- 2862
			self.countArmed = false -- 2864
			self.countPrevMove = input.moveX -- 2865
			self:flashSet("门开了 · 送她出去", 1.8) -- 2866
		end -- 2866
		return -- 2868
	end -- 2868
	if self.phase == "gate-farewell" then -- 2870
		self.phaseTick = self.phaseTick + 1 -- 2871
		self.countPrevMove = input.moveX -- 2872
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2873
			self.phase = "gate-count" -- 2874
			self.phaseTick = 0 -- 2875
			self.countTick = 0 -- 2876
			self.countArmed = false -- 2877
		end -- 2877
		return -- 2879
	end -- 2879
	if self.phase == "gate-count" then -- 2881
		self.countTick = self.countTick + 1 -- 2882
		if self.countTick == 360 then -- 2883
			self:flashSet("门关上", 0.9) -- 2884
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2885
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2886
			if self.storyRoute == "soldier" then -- 2890
				self.phase = "gate-wait" -- 2892
				self.phaseTick = 0 -- 2893
				self.knocks = 1 -- 2894
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2895
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2897
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2898
			else -- 2898
				self:flashSet("数到二十", 2.2) -- 2900
			end -- 2900
		end -- 2900
		local prevMove = self.countPrevMove -- 2905
		self.countPrevMove = input.moveX -- 2906
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2907
			if prevMove <= 0 and input.moveX > 0 then -- 2908
				self.countArmed = true -- 2909
			end -- 2909
			if self.countArmed and input.moveX > 0 then -- 2911
				self.phase = "gate-walk" -- 2912
				self.phaseTick = 0 -- 2913
				self:flashSet("她迈出第一步", 1.4) -- 2914
				self:emit("storyExit", { -- 2915
					route = "child", -- 2915
					via = "walk", -- 2915
					countTick = self.countTick, -- 2915
					hp = self.hp, -- 2915
					maxHp = self.maxHp -- 2915
				}) -- 2915
			end -- 2915
		end -- 2915
		return -- 2918
	end -- 2918
	if self.phase == "gate-wait" then -- 2920
		self.phaseTick = self.phaseTick + 1 -- 2922
		if self.phaseTick == 12 then -- 2923
			self.knocks = 2 -- 2924
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2925
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2926
		end -- 2926
		local held = input.interact.held or self.intentGateReunionHold -- 2928
		if not held then -- 2929
			if self.handTicks > 0 then -- 2930
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2931
			end -- 2931
			self.handTicks = 0 -- 2933
			self.handArmed = true -- 2934
			return -- 2935
		end -- 2935
		if self.handArmed then -- 2937
			self.handTicks = self.handTicks + 1 -- 2938
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2939
				self.intentGateReunionHold = false -- 2940
				self.phase = "gate-hand" -- 2941
				self.phaseTick = 0 -- 2942
				self.handDone = true -- 2943
				self.tied = true -- 2944
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2945
				if not self.lineSaid then -- 2946
					self.lineSaid = true -- 2947
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2948
				end -- 2948
				self:flashSet("我们走吧。", 3) -- 2950
			end -- 2950
		end -- 2950
		return -- 2953
	end -- 2953
	if self.phase == "gate-hand" then -- 2955
		self.phaseTick = self.phaseTick + 1 -- 2957
		if self.phaseTick == 30 then -- 2958
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2959
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2960
			self:emit("storyExit", { -- 2961
				route = "soldier", -- 2961
				via = "hand", -- 2961
				handTicks = self.handTicks, -- 2961
				hp = self.hp, -- 2961
				maxHp = self.maxHp -- 2961
			}) -- 2961
			self:requestRoom("gatepath", "牵手同行") -- 2962
		end -- 2962
		return -- 2964
	end -- 2964
	if self.phase == "gate-walk" then -- 2967
		if self.player.x >= g.exitX then -- 2968
			self:requestRoom("outside", "走出城门") -- 2969
			self:flashSet("出城门 · 城外", 1.4) -- 2970
		end -- 2970
	end -- 2970
end -- 2776
function Play.prototype.captureGateBlood(self) -- 2979
	self.hpAtGate = self.hp -- 2980
	self.maxHpAtGate = self.maxHp -- 2981
end -- 2979
function Play.prototype.commitRoute(self) -- 2988
	if self.storySettled then -- 2989
		return -- 2990
	end -- 2990
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2992
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2993
	self.hpAtGate = hp -- 2994
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2995
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2996
	self.storySettled = true -- 2997
	self.sessionDirty = true -- 2998
	self:emit("storyRouteLocked", { -- 2999
		route = self.storyRoute, -- 3000
		hp = self.hp, -- 3000
		maxHp = self.maxHp, -- 3000
		hpAtGate = self.hpAtGate, -- 3001
		maxHpAtGate = self.maxHpAtGate -- 3001
	}) -- 3001
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 3003
end -- 2988
function Play.prototype.syncStory(self) -- 3007
	local s = self.run.story -- 3008
	if s == nil then -- 3009
		return -- 3010
	end -- 3010
	s.hp = self.hp -- 3012
	s.maxHp = self.maxHp -- 3013
	s.route = self.storyRoute -- 3014
	s.settled = self.storySettled -- 3015
	s.hpAtGate = self.hpAtGate -- 3016
	s.maxHpAtGate = self.maxHpAtGate -- 3017
	s.handDone = self.handDone -- 3018
	s.lineSaid = self.lineSaid -- 3019
	s.tied = self.tied -- 3020
	s.carry = self.carryOn -- 3021
	s.museumReturn = self.museumReturn -- 3022
	s.escortDone = self.escortDone -- 3023
	s.craftedWeapon = self.run.story.craftedWeapon -- 3024
	s.equippedWeapon = self.equippedWeapon -- 3025
	s.ending = self.run.story.ending -- 3026
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 3027
		s.phase = self.phase -- 3028
		s.phaseTick = self.phaseTick -- 3029
	end -- 3029
	if self.room.key == "gate" then -- 3031
		s.countTick = self.countTick -- 3032
		s.handTicks = self.handTicks -- 3033
	end -- 3033
	if self.room.key == "prologue" then -- 3035
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3037
			s.phase = self.phase -- 3038
			s.phaseTick = self.phaseTick -- 3039
		end -- 3039
	end -- 3039
	if self.room.key == "tower" then -- 3042
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3044
			s.phase = self.phase -- 3045
			s.phaseTick = self.phaseTick -- 3046
		end -- 3046
	end -- 3046
end -- 3007
function Play.prototype.stepGatePath(self) -- 3052
	local ____temp_103 -- 3053
	if self.room.story == nil then -- 3053
		____temp_103 = nil -- 3053
	else -- 3053
		____temp_103 = self.room.story.gatepath -- 3053
	end -- 3053
	local gp = ____temp_103 -- 3053
	if self.phase == "gatepath-start" then -- 3054
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3055
			self.carryOn = true -- 3056
			self.phase = "gatepath-carry" -- 3057
			self.phaseTick = 0 -- 3058
			self.pathDone = true -- 3059
			self.escortDone = false -- 3060
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3061
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3062
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3063
		end -- 3063
		return -- 3065
	end -- 3065
	if self.phase == "gatepath-carry" then -- 3067
		self.phaseTick = self.phaseTick + 1 -- 3068
		if self.phaseTick == 20 then -- 3069
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3070
		end -- 3070
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3072
			self:requestRoom(gp.next, "背负进首战") -- 3073
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3074
		end -- 3074
	end -- 3074
end -- 3052
function Play.prototype.carryPose(self) -- 3083
	local p = self.player -- 3084
	local a = self.partner -- 3085
	a.alive = true -- 3086
	a.x = p.x - p.facing * 12 -- 3087
	a.y = p.y + 26 -- 3088
	a.depth = p.depth -- 3089
	a.vx = p.vx -- 3090
	a.vy = 0 -- 3091
	a.onGround = true -- 3092
	a.crouch = false -- 3093
	a.h = CHILD_CROUCH_H -- 3094
	a.facing = p.facing -- 3095
end -- 3083
function Play.prototype.stepMuseum(self, dt, input) -- 3103
	self.partner.alive = false -- 3104
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3105
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3108
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3109
	local intentTarget = self.pendingMuseumIntentTarget -- 3110
	self.pendingMuseumIntentTarget = "" -- 3111
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3112
	if self.phase == "museum-cabinet" then -- 3113
		if atCase and interactHit or intentTarget == "cabinet" then -- 3114
			self.phase = "museum-hall" -- 3115
			self.phaseTick = 0 -- 3116
			if self:canPersistProgress() then -- 3117
				self.archive.museumPhase = "hall_walk" -- 3118
				self.archiveDirty = true -- 3119
			end -- 3119
			self:emit( -- 3121
				"museumStep", -- 3121
				{ -- 3121
					step = "cabinet", -- 3121
					x = self.ox + mu.cabinetX, -- 3121
					persisted = self:canPersistProgress() -- 3121
				} -- 3121
			) -- 3121
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3122
		end -- 3122
		return -- 3124
	end -- 3124
	if self.phase == "museum-hall" then -- 3126
		if intentTarget == "lamp_direct" and nearLamp then -- 3127
			self:emit( -- 3128
				"museumStep", -- 3128
				{ -- 3128
					step = "hall", -- 3128
					x = self.ox + mu.hallX, -- 3128
					persisted = self:canPersistProgress() -- 3128
				} -- 3128
			) -- 3128
			self.phase = "museum-return" -- 3129
			self.phaseTick = 0 -- 3130
			if self:canPersistProgress() then -- 3131
				self.archive.museumPhase = "return_cabinet" -- 3132
				self.archiveDirty = true -- 3133
			end -- 3133
			self:emit( -- 3135
				"museumStep", -- 3135
				{ -- 3135
					step = "lamp", -- 3135
					x = self.ox + mu.lampX, -- 3135
					persisted = self:canPersistProgress() -- 3135
				} -- 3135
			) -- 3135
			self:flashSet("灯 · 转向西窗", 1.8) -- 3136
			return -- 3137
		end -- 3137
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3139
			self.phase = "museum-lamp" -- 3140
			self.phaseTick = 0 -- 3141
			if self:canPersistProgress() then -- 3142
				self.archive.museumPhase = "lamp_turn" -- 3143
				self.archiveDirty = true -- 3144
			end -- 3144
			self:emit( -- 3146
				"museumStep", -- 3146
				{ -- 3146
					step = "hall", -- 3146
					x = self.ox + mu.hallX, -- 3146
					persisted = self:canPersistProgress() -- 3146
				} -- 3146
			) -- 3146
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3147
		end -- 3147
		return -- 3149
	end -- 3149
	if self.phase == "museum-lamp" then -- 3151
		if nearLamp and interactHit then -- 3152
			self.phase = "museum-return" -- 3153
			self.phaseTick = 0 -- 3154
			if self:canPersistProgress() then -- 3155
				self.archive.museumPhase = "return_cabinet" -- 3156
				self.archiveDirty = true -- 3157
			end -- 3157
			self:emit( -- 3159
				"museumStep", -- 3159
				{ -- 3159
					step = "lamp", -- 3159
					x = self.ox + mu.lampX, -- 3159
					persisted = self:canPersistProgress() -- 3159
				} -- 3159
			) -- 3159
			self:flashSet("灯 · 转向西窗", 1.8) -- 3160
		end -- 3160
		return -- 3162
	end -- 3162
	if self.phase == "museum-return" then -- 3164
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3165
			self.phase = "museum-knock" -- 3166
			self.phaseTick = 0 -- 3167
			self:emit( -- 3168
				"museumStep", -- 3168
				{ -- 3168
					step = "knock", -- 3168
					count = 1, -- 3168
					x = self.ox + mu.cabinetX, -- 3168
					persisted = self:canPersistProgress() -- 3168
				} -- 3168
			) -- 3168
			self:flashSet("回柜边 · 第一下", 0.8) -- 3169
		end -- 3169
		return -- 3171
	end -- 3171
	if self.phase == "museum-knock" then -- 3173
		self.phaseTick = self.phaseTick + 1 -- 3174
		if self.phaseTick == 8 then -- 3175
			self:emit( -- 3176
				"museumStep", -- 3176
				{ -- 3176
					step = "knock", -- 3176
					count = 2, -- 3176
					x = self.ox + mu.cabinetX, -- 3176
					persisted = self:canPersistProgress() -- 3176
				} -- 3176
			) -- 3176
			self:flashSet("回柜边 · 第二下", 0.8) -- 3177
		elseif self.phaseTick >= 36 then -- 3178
			self.phase = "museum-done" -- 3179
			self.phaseTick = 0 -- 3180
			if self:canPersistProgress() then -- 3181
				self.archive.museumSeen = true -- 3182
				self.archive.museumPhase = "done" -- 3183
				self.archiveDirty = true -- 3184
			end -- 3184
			self:emit( -- 3186
				"museumDone", -- 3186
				{ -- 3186
					steps = 4, -- 3186
					museumSeen = self.archive.museumSeen, -- 3186
					persisted = self:canPersistProgress() -- 3186
				} -- 3186
			) -- 3186
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3187
			self:log("博物馆 · 回柜边") -- 3188
		end -- 3188
		return -- 3190
	end -- 3190
	if interactHit then -- 3192
		self.museumReturn = true -- 3193
		self:requestRoom("prologue", "回柜边") -- 3194
	end -- 3194
end -- 3103
function Play.prototype.openTowerDoor(self) -- 3198
	self.towerDoorOpen = true -- 3199
	do -- 3199
		local i = 0 -- 3200
		while i < #self.boxes do -- 3200
			if self.boxes[i + 1].id == "tower_door" then -- 3201
				self.boxes[i + 1].hidden = true -- 3202
			end -- 3202
			i = i + 1 -- 3200
		end -- 3200
	end -- 3200
	self.run.story.segments.tower_door = true -- 3205
end -- 3198
function Play.prototype.writeTowerNames(self) -- 3208
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3209
end -- 3208
function Play.prototype.stepTower(self, dt, input) -- 3212
	local ____temp_104 -- 3213
	if self.room.story == nil then -- 3213
		____temp_104 = nil -- 3213
	else -- 3213
		____temp_104 = self.room.story.tower -- 3213
	end -- 3213
	local t = ____temp_104 -- 3213
	if t == nil then -- 3214
		return -- 3215
	end -- 3215
	if self.storyRoute == "soldier" and self.partner.alive then -- 3218
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3219
		local gap = targetX - self.partner.x -- 3220
		if math.abs(gap) > 2 then -- 3221
			local dir = gap > 0 and 1 or -1 -- 3222
			local stepDist = math.min( -- 3223
				math.abs(gap), -- 3223
				SOLDIER_SPEED * dt -- 3223
			) -- 3223
			self.partner.facing = dir -- 3224
			self.partner.vx = dir * SOLDIER_SPEED -- 3225
			local ____self_partner_105, ____x_106 = self.partner, "x" -- 3226
			____self_partner_105[____x_106] = ____self_partner_105[____x_106] + dir * stepDist -- 3226
		else -- 3226
			self.partner.vx = 0 -- 3228
			self.partner.facing = 1 -- 3229
		end -- 3229
	end -- 3229
	if self.phase == "tower-wait" then -- 3232
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3233
		if near and input.interact.pressed then -- 3234
			self.phase = "tower-knock" -- 3235
			self.phaseTick = 0 -- 3236
			self.knocks = 1 -- 3237
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3238
			self:flashSet("叩两下 · 第一声", 0.6) -- 3239
		end -- 3239
		return -- 3241
	end -- 3241
	if self.phase == "tower-knock" then -- 3243
		self.phaseTick = self.phaseTick + 1 -- 3244
		if self.phaseTick == TOWER_REPLY_TICK then -- 3245
			self.knocks = 2 -- 3246
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3247
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3248
		elseif self.phaseTick >= t.knockTicks then -- 3249
			self:openTowerDoor() -- 3250
			self.phase = "tower-enter" -- 3251
			self.phaseTick = 0 -- 3252
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3253
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3254
		end -- 3254
		return -- 3256
	end -- 3256
	if self.phase == "tower-enter" then -- 3258
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3259
			self.phase = "tower-desk" -- 3260
			self.phaseTick = 0 -- 3261
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3262
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3263
		end -- 3263
		return -- 3265
	end -- 3265
	if self.phase == "tower-desk" then -- 3267
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3268
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3269
		if not near or not input.interact.held then -- 3270
			self.deskHold = 0 -- 3271
			return -- 3272
		end -- 3272
		self.deskHold = self.deskHold + 1 -- 3274
		if self.deskHold == 12 then -- 3275
			self:flashSet("针套 · 放在桌上", 1) -- 3276
		elseif self.deskHold == 24 then -- 3277
			self:flashSet("指南针 · 压住纸条", 1) -- 3278
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3279
			self.towerHanded = true -- 3280
			self.deskHold = 0 -- 3281
			self.run.story.segments.tower_handover = true -- 3282
			self.phase = "tower-given" -- 3283
			self.phaseTick = 0 -- 3284
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3285
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3290
		end -- 3290
		return -- 3292
	end -- 3292
	if self.phase == "tower-given" then -- 3294
		local soldier = self.storyRoute == "soldier" -- 3297
		self.phaseTick = self.phaseTick + 1 -- 3298
		if self.phaseTick == TOWER_NAME_TICK then -- 3299
			self:writeTowerNames() -- 3300
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3301
		elseif self.phaseTick == 120 then -- 3302
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3303
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3304
			self.phase = "tower-end" -- 3305
			self.phaseTick = 0 -- 3306
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3307
			if not self.run.finished then -- 3308
				self.run.finished = true -- 3309
				local ending = soldier and "reunion" or "lamp" -- 3310
				self.run.story.ending = ending -- 3311
				local ____soldier_107 -- 3314
				if soldier then -- 3314
					____soldier_107 = self.run.story.segments.escort5 == true -- 3315
				else -- 3315
					____soldier_107 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3316
				end -- 3316
				local played = ____soldier_107 -- 3314
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3317
				if official then -- 3319
					if soldier then -- 3320
						self.run.archive.soldierCleared = true -- 3321
					else -- 3321
						self.run.archive.childCleared = true -- 3323
					end -- 3323
					self.archiveDirty = true -- 3325
				end -- 3325
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3327
				self:emit("endingReached", { -- 3328
					route = soldier and "soldier" or "child", -- 3329
					ending = ending, -- 3330
					official = official, -- 3331
					source = self.run.source, -- 3332
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3333
					childCleared = self.run.archive.childCleared, -- 3334
					soldierCleared = self.run.archive.soldierCleared, -- 3335
					artifactOwned = self.run.archive.artifactOwned, -- 3336
					equipped = self.equippedWeapon -- 3337
				}) -- 3337
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3339
			end -- 3339
		end -- 3339
		return -- 3342
	end -- 3342
	self.phaseTick = self.phaseTick + 1 -- 3344
	local held = input.interact.held or input.retry.held -- 3345
	if self.towerEndMustRelease then -- 3346
		if not held then -- 3347
			self.towerEndMustRelease = false -- 3348
		end -- 3348
		return -- 3350
	end -- 3350
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3352
	if self.phaseTick < waitTicks then -- 3353
		if input.interact.pressed or input.retry.pressed then -- 3354
			self.towerEndMustRelease = held -- 3355
		end -- 3355
		return -- 3357
	end -- 3357
	if input.interact.pressed or input.retry.pressed then -- 3359
		self.restartStory = true -- 3361
		self:requestRoom("prologue", "片尾再玩") -- 3362
		self:flashSet("回到序章", 1.4) -- 3363
	end -- 3363
end -- 3212
function Play.prototype.stepChase(self, dt, input) -- 3368
	if self.caughtT > 0 then -- 3369
		self.caughtT = self.caughtT - dt -- 3370
		if self.caughtT <= 0 then -- 3371
			self:recoverFromCaught() -- 3372
		end -- 3372
		return -- 3374
	end -- 3374
	if self.room.key == "village" then -- 3376
		self:stepScavChase() -- 3377
	elseif self.room.key == "forest" then -- 3378
		self:stepForestRoute() -- 3379
		self:stepDog(dt) -- 3380
		if self.player.x >= self.ox + 1450 then -- 3382
			self:requestRoom("tower", "到林缘北塔") -- 3383
			self:flashSet("林缘 · 北塔", 1.4) -- 3384
		end -- 3384
	end -- 3384
end -- 3368
function Play.prototype.stepScavChase(self) -- 3390
	local s = self.room.scavenger -- 3391
	if s == nil then -- 3392
		return -- 3393
	end -- 3393
	local p = self.player -- 3395
	if self.passed and p.x > self.ox + 440 then -- 3397
		if self.scavChase then -- 3398
			self.scavChase = false -- 3399
			self.scavState = "back" -- 3400
			self.scavT = 0 -- 3401
		end -- 3401
		return -- 3403
	end -- 3403
	local dx = p.x - self.scavX -- 3405
	local dist = math.abs(dx) -- 3406
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3407
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3408
	if not self.scavChase then -- 3409
		if visible then -- 3410
			self.scavSee = self.scavSee + 1 -- 3411
			if self.scavSee >= 24 then -- 3412
				self.scavChase = true -- 3413
				self.scavState = "chase" -- 3414
				self.scavTargetX = p.x -- 3415
				self:flashSet("他看见你了", 1.2) -- 3416
			end -- 3416
		else -- 3416
			self.scavSee = 0 -- 3419
		end -- 3419
		return -- 3421
	end -- 3421
	if hidden then -- 3424
		self.scavSee = 0 -- 3425
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3426
		self.scavT = self.scavT - 1 -- 3427
		if self.scavT <= 0 then -- 3428
			self.scavChase = false -- 3429
			self.scavState = "patrol" -- 3430
			self:flashSet("他失去了目标", 1) -- 3431
		end -- 3431
		return -- 3433
	end -- 3433
	local dir = p.x > self.scavX and 1 or -1 -- 3436
	self.scavX = self.scavX + dir * 96 / 60 -- 3437
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3438
		self:caught() -- 3439
		return -- 3440
	end -- 3440
end -- 3390
function Play.prototype.insideBurrow(self) -- 3444
	local p = self.player -- 3445
	local roof = FOREST_BURROW -- 3446
	local x = p.x - self.ox -- 3447
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3448
end -- 3444
function Play.prototype.stepDog(self, dt) -- 3454
	local ____temp_108 -- 3455
	if self.room.story == nil then -- 3455
		____temp_108 = nil -- 3455
	else -- 3455
		____temp_108 = self.room.story.dog -- 3455
	end -- 3455
	local dog = ____temp_108 -- 3455
	if dog == nil then -- 3456
		return -- 3457
	end -- 3457
	local p = self.player -- 3459
	local ox = self.ox -- 3460
	local dist = math.abs(p.x - self.dogX) -- 3461
	local inBurrowCover = self:insideBurrow() -- 3462
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3463
	local sheltered = inBurrowCover or inBrushCover -- 3467
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3468
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3469
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3470
	if self.dogState == "patrol" then -- 3471
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3472
		if self.dogX < dog.x0 then -- 3473
			self.dogX = dog.x0 -- 3474
			self.dogDir = 1 -- 3475
		elseif self.dogX > dog.x1 then -- 3476
			self.dogX = dog.x1 -- 3477
			self.dogDir = -1 -- 3478
		end -- 3478
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3480
		local twigOffsets = {235, 455, 865, 1115} -- 3481
		local nearTwig = false -- 3482
		local ti = 0 -- 3483
		do -- 3483
			ti = 0 -- 3484
			while ti < #twigOffsets do -- 3484
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3485
					nearTwig = true -- 3486
					break -- 3487
				end -- 3487
				ti = ti + 1 -- 3484
			end -- 3484
		end -- 3484
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3490
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3491
			self.dogState = "ear" -- 3492
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3493
			self.dogTargetX = p.x -- 3494
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3495
		end -- 3495
		return -- 3497
	end -- 3497
	if self.dogState == "ear" then -- 3499
		if sheltered then -- 3500
			self.dogState = "sniff" -- 3501
			self.dogT = 45 -- 3502
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3503
			return -- 3504
		end -- 3504
		self.dogT = self.dogT - 1 -- 3506
		if self.dogT <= 0 then -- 3507
			self.dogState = "chase" -- 3508
			self.dogTargetX = p.x -- 3509
			self:flashSet("狗追来了", 1.4) -- 3510
		end -- 3510
		return -- 3512
	end -- 3512
	if self.dogState == "chase" then -- 3514
		local dir = p.x > self.dogX and 1 or -1 -- 3515
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3516
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3517
			self:caught() -- 3518
			self.dogState = "sniff" -- 3519
			self.dogT = 60 -- 3520
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3521
			self.dogState = "sniff" -- 3522
			self.dogT = 60 -- 3523
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3524
		end -- 3524
		return -- 3526
	end -- 3526
	if self.dogState == "sniff" then -- 3528
		self.dogT = self.dogT - 1 -- 3529
		if self.dogT <= 0 then -- 3530
			self.dogState = "back" -- 3531
		end -- 3531
		return -- 3533
	end -- 3533
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3536
	self.dogX = self.dogX + dir * dog.speed * dt -- 3537
	if math.abs(self.dogX - dog.x0) < 2 then -- 3538
		self.dogX = dog.x0 -- 3539
		self.dogState = "patrol" -- 3540
	end -- 3540
end -- 3454
function Play.prototype.stepForestRoute(self) -- 3545
	local p = self.player -- 3546
	local ox = self.ox -- 3547
	if self.forestPath == "" then -- 3548
		if self:insideBurrow() then -- 3549
			self.forestPath = "burrow" -- 3550
			self.run.story.segments.forest_burrow = true -- 3551
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3552
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3553
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3554
			self.forestPath = "ditch" -- 3555
			self.run.story.segments.forest_ditch = true -- 3556
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3557
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3558
		end -- 3558
	end -- 3558
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3561
		self.waterSeen = true -- 3562
		self.run.story.segments.water_lantern = true -- 3563
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3564
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3565
	end -- 3565
end -- 3545
function Play.prototype.caught(self) -- 3569
	self.caughtT = 1 -- 3570
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3571
end -- 3569
function Play.prototype.recoverFromCaught(self) -- 3575
	local p = self.player -- 3576
	p.x = self.ox + 140 -- 3577
	p.y = 0 -- 3578
	p.vy = 0 -- 3579
	p.vx = 0 -- 3580
	p.onGround = true -- 3581
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3582
		self.scavX = self.room.scavenger.x0 -- 3583
		self.scavState = "patrol" -- 3584
		self.scavSee = 0 -- 3585
		self.scavChase = false -- 3586
		self.scavT = 0 -- 3587
	end -- 3587
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3589
		self.dogX = self.room.story.dog.x0 -- 3590
		self.dogState = "patrol" -- 3591
		self.dogT = 0 -- 3592
	end -- 3592
	self.cam.x = p.x -- 3594
	self.cam.y = p.y + CAM_LOOK_UP -- 3595
	self:flashSet("回到安全点", 1.2) -- 3596
end -- 3575
function Play.prototype.updateGate(self) -- 3600
	if self.room.key ~= "checkpoint" then -- 3601
		self.gateOpen = false -- 3602
		return -- 3603
	end -- 3603
	local function inZone(x) -- 3605
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3605
	end -- 3605
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3606
end -- 3600
function Play.prototype.addItem(self, kind) -- 3612
	local inv = self.run.inventory -- 3613
	if kind == "shield" then -- 3614
		if inv.shield >= TOOL_CAP then -- 3615
			return false -- 3616
		end -- 3616
		inv.shield = inv.shield + 1 -- 3618
		return true -- 3619
	end -- 3619
	if kind == "wedge" then -- 3621
		if inv.wedge >= CONSUMABLE_CAP then -- 3622
			return false -- 3623
		end -- 3623
		inv.wedge = inv.wedge + 1 -- 3625
		return true -- 3626
	end -- 3626
	if kind == "ammo" then -- 3628
		if inv.ammo >= CONSUMABLE_CAP then -- 3629
			return false -- 3630
		end -- 3630
		inv.ammo = inv.ammo + 1 -- 3632
		return true -- 3633
	end -- 3633
	if kind == "scrap" then -- 3635
		inv.scrap = inv.scrap + 1 -- 3637
		return true -- 3638
	end -- 3638
	if kind == "wood" then -- 3640
		inv.wood = inv.wood + 1 -- 3641
		return true -- 3642
	end -- 3642
	if kind == "bell" then -- 3644
		inv.bell = inv.bell + 1 -- 3645
		return true -- 3646
	end -- 3646
	if kind == "pass" then -- 3648
		inv.pass = inv.pass + 1 -- 3649
		return true -- 3650
	end -- 3650
	if kind == "quickbelt" then -- 3652
		inv.quickbelt = inv.quickbelt + 1 -- 3653
		return true -- 3654
	end -- 3654
	return false -- 3656
end -- 3612
function Play.prototype.findBox(self, id) -- 3659
	local i = 0 -- 3660
	do -- 3660
		i = 0 -- 3661
		while i < #self.boxes do -- 3661
			if self.boxes[i + 1].id == id then -- 3662
				return self.boxes[i + 1] -- 3663
			end -- 3663
			i = i + 1 -- 3661
		end -- 3661
	end -- 3661
	return nil -- 3666
end -- 3659
function Play.prototype.findWedgeTarget(self) -- 3670
	local best = nil -- 3671
	local bestD = 0 -- 3672
	local i = 0 -- 3673
	do -- 3673
		i = 0 -- 3674
		while i < #self.boxes do -- 3674
			do -- 3674
				local b = self.boxes[i + 1] -- 3675
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3676
					goto __continue565 -- 3677
				end -- 3677
				if not self:nearBox(b, 26) then -- 3679
					goto __continue565 -- 3680
				end -- 3680
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3682
				if best == nil or d < bestD then -- 3683
					best = b -- 3684
					bestD = d -- 3685
				end -- 3685
			end -- 3685
			::__continue565:: -- 3685
			i = i + 1 -- 3674
		end -- 3674
	end -- 3674
	return best -- 3688
end -- 3670
function Play.prototype.stepCraft(self, input) -- 3696
	local inv = self.run.inventory -- 3697
	local required = math.max( -- 3698
		6, -- 3698
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3698
	) -- 3698
	if self.craftT > 0 then -- 3699
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3700
			self.craftT = 0 -- 3702
			self:flashSet("制作中断", 0.8) -- 3703
			return true -- 3704
		end -- 3704
		self.craftT = self.craftT + 1 -- 3706
		if self.craftT >= required then -- 3707
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3708
				inv.scrap = inv.scrap - 1 -- 3709
				inv.wedge = inv.wedge + 1 -- 3710
				self:flashSet("制得木楔", 1.2) -- 3711
				self:log("制木楔") -- 3712
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3713
			end -- 3713
			self.craftT = 0 -- 3715
		end -- 3715
		return true -- 3717
	end -- 3717
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3719
		self.craftT = 1 -- 3720
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3721
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3722
		return true -- 3723
	end -- 3723
	return false -- 3725
end -- 3696
function Play.prototype.nearBox(self, b, reach) -- 3728
	local p = self.player -- 3729
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3730
end -- 3728
function Play.prototype.nearbyCampaignMechanism(self) -- 3736
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3737
		return nil -- 3737
	end -- 3737
	local p = self.player -- 3738
	local best = nil -- 3739
	local bestD = 1000000000 -- 3740
	local i = 0 -- 3741
	do -- 3741
		i = 0 -- 3742
		while i < #self.boxes do -- 3742
			do -- 3742
				local b = self.boxes[i + 1] -- 3743
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3744
					goto __continue579 -- 3745
				end -- 3745
				if not self:nearBox(b, b.interact.reach or 27) then -- 3747
					goto __continue579 -- 3748
				end -- 3748
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3750
				if d < bestD then -- 3751
					bestD = d -- 3752
					best = b -- 3753
				end -- 3753
			end -- 3753
			::__continue579:: -- 3753
			i = i + 1 -- 3742
		end -- 3742
	end -- 3742
	return best -- 3756
end -- 3736
function Play.prototype.stepCampaign(self, dt, input) -- 3760
	local wr = self.room -- 3761
	local p = self.player -- 3762
	if self.reloadT > 0 then -- 3763
		self.reloadT = self.reloadT - 1 -- 3764
	end -- 3764
	if self.bracedShield ~= nil then -- 3767
		self.bracedShield.x = p.x + p.facing * 26 -- 3768
		self.bracedShield.y = p.y -- 3769
		local shBox = __TS__ArrayFind( -- 3770
			self.boxes, -- 3770
			function(____, b) return b.id == "braced_shield" end -- 3770
		) -- 3770
		if shBox ~= nil then -- 3771
			shBox.x0 = self.bracedShield.x - 15 -- 3772
			shBox.x1 = self.bracedShield.x + 15 -- 3773
			shBox.y0 = self.bracedShield.y -- 3774
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3775
		end -- 3775
	end -- 3775
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3779
		self.run.route = "drygoods" -- 3781
		local ____self_run_111 = self.run -- 3782
		local ____opt_109 = self.run.props.s2_board -- 3782
		____self_run_111.joined = (____opt_109 and ____opt_109.broken) == true -- 3782
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3783
		self:log("转布行线") -- 3784
	end -- 3784
	if wr.key == "escort3" then -- 3788
		if input.interact.pressed and self:inCraftBenchReach() then -- 3789
			self:openCraftBench() -- 3790
			return -- 3791
		end -- 3791
		local ____temp_114 = self.storyRoute == "soldier" -- 3793
		if ____temp_114 then -- 3793
			local ____opt_112 = self.run.story.talents -- 3793
			____temp_114 = (____opt_112 and ____opt_112.deferred) == true -- 3793
		end -- 3793
		if ____temp_114 and p.x >= wr.minX + 940 then -- 3793
			self:triggerDeferredEscort3Draft() -- 3794
		end -- 3794
	end -- 3794
	local i = 0 -- 3798
	do -- 3798
		i = 0 -- 3799
		while i < #self.pickups do -- 3799
			do -- 3799
				local pk = self.pickups[i + 1] -- 3800
				if self.run.taken[pk.id] == true then -- 3801
					goto __continue593 -- 3802
				end -- 3802
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3804
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3805
				if math.abs(pk.x - p.x) >= 44 or dy >= 60 or not sameDepth then -- 3806
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3807
					goto __continue593 -- 3808
				end -- 3808
				if not self:addItem(pk.kind) then -- 3810
					if not self.rejectedPickupsInReach[pk.id] then -- 3812
						self.rejectedPickupsInReach[pk.id] = true -- 3813
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3814
						self:log("满包拒绝 " .. pk.kind) -- 3815
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3816
					end -- 3816
					goto __continue593 -- 3818
				end -- 3818
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 3820
				self.run.taken[pk.id] = true -- 3821
				self:flashSet("拾取 " .. pk.label, 1) -- 3822
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3823
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3824
			end -- 3824
			::__continue593:: -- 3824
			i = i + 1 -- 3799
		end -- 3799
	end -- 3799
	self.calmConsumed = false -- 3827
	local ____temp_120 = self.partner.alive and self.run.joined -- 3828
	if ____temp_120 then -- 3828
		local ____opt_115 = self.room.campaign -- 3829
		local ____temp_119 = (____opt_115 and ____opt_115.chapter) == "S" -- 3829
		if not ____temp_119 then -- 3829
			local ____opt_117 = self.room.campaign -- 3829
			____temp_119 = (____opt_117 and ____opt_117.chapter) == "C" -- 3829
		end -- 3829
		____temp_120 = ____temp_119 -- 3828
	end -- 3828
	if ____temp_120 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3828
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3831
		local hadK1 = self.escort.knock1 -- 3832
		local hadK2 = self.escort.knock2 -- 3833
		self.calmConsumed = self.escort:update( -- 3834
			input, -- 3834
			p.x, -- 3834
			p.facing, -- 3834
			self.partner.x, -- 3834
			dist -- 3834
		) -- 3834
		if not hadK1 and self.escort.knock1 then -- 3835
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3836
		end -- 3836
		if not hadK2 and self.escort.knock2 then -- 3838
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3839
		end -- 3839
		self.partner.crouch = self.escort.crouchPose -- 3841
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3842
	end -- 3842
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3844
		self:campaignInteract() -- 3845
	end -- 3845
	self:stepCampaignCart(dt, input) -- 3847
	self:stepCampaignGoal() -- 3848
	self:campaignCheckpoint() -- 3849
end -- 3760
function Play.prototype.campaignCheckpoint(self) -- 3853
	local i = 0 -- 3854
	do -- 3854
		i = 0 -- 3855
		while i < #self.room.marks do -- 3855
			do -- 3855
				local m = self.room.marks[i + 1] -- 3856
				if m.kind ~= 0 then -- 3857
					goto __continue604 -- 3858
				end -- 3858
				local dx = self.player.x - m.x -- 3860
				local dy = self.player.y - m.y -- 3861
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3862
					self.checkpoint = m.x -- 3863
					self:captureCheckpoint(m.x) -- 3864
					self:flashSet("检查点", 1) -- 3865
				end -- 3865
			end -- 3865
			::__continue604:: -- 3865
			i = i + 1 -- 3855
		end -- 3855
	end -- 3855
end -- 3853
function Play.prototype.campaignInteract(self) -- 3871
	local b = self:nearbyCampaignMechanism() -- 3872
	if b ~= nil then -- 3873
		self:useInteract(b) -- 3874
		return -- 3875
	end -- 3875
	local inv = self.run.inventory -- 3877
	if inv.wedge > 0 then -- 3878
		local w = self:findWedgeTarget() -- 3879
		if w ~= nil then -- 3880
			local ____opt_121 = w.breakable -- 3881
			local extraHp = (____opt_121 and ____opt_121.wedgeHp or 1) + self:talentRank("salvage") -- 3881
			if w.breakable ~= nil then -- 3882
				local ____w_breakable_123, ____hp_124 = w.breakable, "hp" -- 3883
				____w_breakable_123[____hp_124] = ____w_breakable_123[____hp_124] + extraHp -- 3883
			end -- 3883
			inv.wedge = inv.wedge - 1 -- 3885
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3886
			self:flashSet( -- 3888
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3888
				1.2 -- 3888
			) -- 3888
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3889
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3890
			return -- 3891
		end -- 3891
		if self:isEscortRoom() then -- 3893
			local p = self.player -- 3894
			local wx = math.max( -- 3895
				self.room.minX + 64, -- 3895
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3895
			) -- 3895
			local hp = 1 + self:talentRank("salvage") -- 3896
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3897
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3898
			local ____self_boxes_125 = self.boxes -- 3899
			____self_boxes_125[#____self_boxes_125 + 1] = { -- 3899
				x0 = wx - 12, -- 3900
				x1 = wx + 12, -- 3901
				y0 = p.y, -- 3902
				y1 = p.y + 48, -- 3903
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3904
				label = "立起的木楔掩体", -- 3905
				id = wid, -- 3906
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3907
			} -- 3907
			inv.wedge = inv.wedge - 1 -- 3909
			self:flashSet( -- 3910
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3910
				1.2 -- 3910
			) -- 3910
			self:log("立木楔掩体") -- 3911
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3912
			return -- 3913
		end -- 3913
	end -- 3913
	if inv.ammo > 0 and self.reloadT > 0 then -- 3916
		self.reloadT = 0 -- 3918
		self:closeReloadPuzzle() -- 3919
		inv.ammo = inv.ammo - 1 -- 3920
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3921
		self:log("用备用弹包") -- 3922
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3923
		return -- 3924
	end -- 3924
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3926
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3929
		local p = self.player -- 3930
		local shHp = 1 + self:talentRank("salvage") -- 3931
		self.bracedShield = { -- 3932
			x = p.x + p.facing * 26, -- 3932
			y = p.y, -- 3932
			w = 30, -- 3932
			h = 64, -- 3932
			hp = shHp -- 3932
		} -- 3932
		local ____self_boxes_126 = self.boxes -- 3933
		____self_boxes_126[#____self_boxes_126 + 1] = { -- 3933
			x0 = self.bracedShield.x - 15, -- 3934
			x1 = self.bracedShield.x + 15, -- 3934
			y0 = p.y, -- 3935
			y1 = p.y + 64, -- 3935
			depth = {min = -46, max = 46}, -- 3935
			label = "架起的残盾", -- 3935
			id = "braced_shield", -- 3935
			soft = true -- 3936
		} -- 3936
		inv.shield = inv.shield - 1 -- 3938
		self:flashSet( -- 3939
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3939
			1.2 -- 3939
		) -- 3939
		self:log("架残盾") -- 3940
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3941
		return -- 3942
	end -- 3942
	if inv.pass > 0 and self.run.joined == false then -- 3944
		inv.pass = inv.pass - 1 -- 3945
		self.run.joined = true -- 3946
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3947
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3948
		return -- 3949
	end -- 3949
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3951
end -- 3871
function Play.prototype.useInteract(self, b) -- 3954
	local kind = b.interact == nil and "" or b.interact.kind -- 3955
	local wr = self.room -- 3956
	if kind == "open_board" then -- 3957
		b.broken = true -- 3958
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3959
		for ____, cover in ipairs(self.boxes) do -- 3960
			if cover.id == "s2_board_cover" then -- 3961
				cover.broken = false -- 3962
				cover.hidden = false -- 3963
			end -- 3963
		end -- 3963
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3966
		self.run.joined = true -- 3967
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3968
		self:log("放下窗板") -- 3969
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3970
		return -- 3971
	end -- 3971
	if kind == "lower_curtain" then -- 3973
		for ____, curtain in ipairs(self.boxes) do -- 3974
			if curtain.id == "c2_curtain" then -- 3975
				curtain.broken = false -- 3976
				curtain.hidden = false -- 3977
			end -- 3977
		end -- 3977
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3980
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3981
		self:log("放下木帘") -- 3982
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3983
		return -- 3984
	end -- 3984
	if kind == "raise_latch" then -- 3986
		if wr.key == "c2-granary" and not self.cartDocked then -- 3987
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3988
			return -- 3989
		end -- 3989
		b.broken = true -- 3991
		self.objectiveDone = true -- 3992
		if wr.key == "c1-yard" then -- 3994
			self.run.c1Latch = true -- 3995
			self.run.joined = true -- 3996
			for ____, door in ipairs(self.boxes) do -- 3997
				if door.id == "c1_door" then -- 3998
					door.broken = true -- 3999
				end -- 3999
			end -- 3999
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 4002
		else -- 4002
			self.run.c2Latch = true -- 4004
			self.run.joined = true -- 4005
		end -- 4005
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 4007
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 4008
		self:log("抬闩") -- 4009
		self:flashSet("抬闩 · 通路打开", 1.4) -- 4010
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 4011
	end -- 4011
end -- 3954
function Play.prototype.stepCampaignCart(self, dt, input) -- 4016
	local wr = self.room -- 4017
	local c = wr.cart -- 4018
	if c.bodyW <= 0 then -- 4019
		return -- 4020
	end -- 4020
	local p = self.player -- 4022
	local handleX = self.cartAxle + c.handleOffset -- 4023
	if not self.gripping then -- 4024
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 4025
			self.gripping = true -- 4027
			self:flashSet("握住车柄 · 往右推车", 1) -- 4028
		end -- 4028
		return -- 4030
	end -- 4030
	if input.interact.pressed then -- 4032
		self.gripping = false -- 4033
		self:flashSet("松手", 0.5) -- 4034
		return -- 4035
	end -- 4035
	if not self.cartDocked then -- 4037
		if input.moveX ~= 0 and not self:stuckCart() then -- 4038
			self.cartAxle = math.max( -- 4039
				c.startX, -- 4039
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4039
			) -- 4039
		end -- 4039
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4043
			self.cartExposed = true -- 4044
			local gun = nil -- 4045
			local gi = 0 -- 4046
			do -- 4046
				gi = 0 -- 4047
				while gi < #self.enemies do -- 4047
					local e = self.enemies[gi + 1] -- 4048
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4049
						gun = e -- 4050
						break -- 4051
					end -- 4051
					gi = gi + 1 -- 4047
				end -- 4047
			end -- 4047
			if gun ~= nil then -- 4054
				self:campaignEnemyFire(gun) -- 4055
			end -- 4055
		end -- 4055
		p.x = self.cartAxle + c.handleOffset -- 4058
		p.y = c.baseY -- 4059
		p.depth = c.depth or 0 -- 4060
		p.vx = 0 -- 4061
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4062
			self.cartAxle = c.endX -- 4063
			self.cartDocked = true -- 4064
			self.gripping = false -- 4065
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4066
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4067
			self:flashSet("车轮入窝", 1.2) -- 4068
			self:log("车轮入窝") -- 4069
		end -- 4069
	end -- 4069
end -- 4016
function Play.prototype.stuckCart(self) -- 4075
	local i = 0 -- 4076
	do -- 4076
		i = 0 -- 4077
		while i < #self.boxes do -- 4077
			do -- 4077
				local b = self.boxes[i + 1] -- 4078
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4079
					goto __continue647 -- 4080
				end -- 4080
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4082
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4083
					return true -- 4084
				end -- 4084
			end -- 4084
			::__continue647:: -- 4084
			i = i + 1 -- 4077
		end -- 4077
	end -- 4077
	return false -- 4087
end -- 4075
function Play.prototype.stepCampaignGoal(self) -- 4091
	local wr = self.room -- 4092
	local c = wr.campaign -- 4093
	if c == nil then -- 4094
		return -- 4095
	end -- 4095
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4097
		self.objectiveDone = true -- 4098
	end -- 4098
	if c.goal == "reach_exit" then -- 4100
		self.objectiveDone = true -- 4101
	end -- 4101
	if not self.objectiveDone then -- 4103
		return -- 4104
	end -- 4104
	local p = self.player -- 4106
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4107
	if p.x < c.exitX or not partnerOk then -- 4108
		return -- 4109
	end -- 4109
	if self.run.story.segments[wr.key] ~= true then -- 4112
		self.run.story.segments[wr.key] = true -- 4113
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4114
	end -- 4114
	if wr.key == "escort5" then -- 4117
		self.escortDone = true -- 4118
		self.run.story.escortDone = true -- 4119
	end -- 4119
	if c.next ~= nil and c.next ~= "" then -- 4121
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4122
		self:flashSet("过关 · " .. c.next, 1.2) -- 4123
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4124
		self:requestRoom("gate", "军粮棚出口") -- 4126
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4127
	elseif not self.run.finished then -- 4128
		self.run.finished = true -- 4129
		self:flashSet( -- 4130
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4130
			2 -- 4130
		) -- 4130
		self:log("军粮棚清完 · 回城门") -- 4131
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4132
	end -- 4132
end -- 4091
function Play.prototype.stepCampaignPartner(self, dt) -- 4137
	local a = self.partner -- 4138
	local wr = self.room -- 4139
	local cp = wr.companion -- 4140
	if not a.alive then -- 4141
		return -- 4142
	end -- 4142
	local p = self.player -- 4144
	if self.craftBench.active then -- 4146
		a.vx = 0 -- 4147
		return -- 4148
	end -- 4148
	local wait = false -- 4150
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4151
	local targetDepth = p.depth -- 4152
	if self.run.joined == false then -- 4153
		wait = true -- 4154
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4155
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4156
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4157
		wait = true -- 4158
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4159
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4160
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4161
		wait = true -- 4162
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4163
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4164
	end -- 4164
	local bypass = cp and cp.groundBypass -- 4166
	if bypass ~= nil then -- 4167
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4169
			targetX = math.min( -- 4170
				targetX, -- 4170
				math.max(a.x, p.x - 52) -- 4170
			) -- 4170
		end -- 4170
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4172
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4175
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4176
		local lastDepth = a.depth -- 4177
		local lastX = a.x -- 4178
		a.h = CHILD_H -- 4179
		a.crouch = false -- 4180
		self:slideDepth( -- 4181
			a, -- 4181
			math.max( -- 4181
				-depthStep, -- 4181
				math.min(depthStep, walkDepth - lastDepth) -- 4181
			) -- 4181
		) -- 4181
		local dx = targetX - a.x -- 4182
		if math.abs(dx) > (wait and 18 or 74) then -- 4183
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4184
			a.facing = dx > 0 and 1 or -1 -- 4185
			self:slideX( -- 4186
				a, -- 4186
				a.facing * math.min( -- 4186
					math.abs(dx), -- 4186
					speed * dt -- 4186
				) -- 4186
			) -- 4186
		end -- 4186
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4188
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4189
		self:fallY(a, dt) -- 4190
		return -- 4191
	end -- 4191
	if self.partnerStuck > 0.3 then -- 4193
		a.x = a.x + a.facing * 44 -- 4195
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4196
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4197
		self.partnerLaneHold = 1.1 -- 4198
		self.partnerStuck = 0 -- 4199
	end -- 4199
	if self.partnerLaneHold > 0 then -- 4201
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4202
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4203
	end -- 4203
	local dx = targetX - a.x -- 4205
	local stopTol = wait and 18 or 74 -- 4206
	if math.abs(dx) > stopTol then -- 4207
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4208
		local before = a.x -- 4209
		a.vx = dx > 0 and speed or -speed -- 4210
		a.facing = dx > 0 and 1 or -1 -- 4211
		self:slideX(a, a.vx * dt) -- 4212
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4214
			a.vy = CHILD_JUMP -- 4215
			a.onGround = false -- 4216
		end -- 4216
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4218
	else -- 4218
		a.vx = 0 -- 4220
		self.partnerStuck = 0 -- 4221
	end -- 4221
	local dz = targetDepth - a.depth -- 4223
	if math.abs(dz) > 6 then -- 4224
		local step = math.max( -- 4225
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4225
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4225
		) -- 4225
		a.depth = a.depth + step -- 4226
	end -- 4226
	a.depthSpeed = 0 -- 4228
	a.h = CHILD_H -- 4229
	a.crouch = false -- 4230
	self:fallY(a, dt) -- 4231
end -- 4137
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4235
	local p = self.player -- 4236
	local i = 0 -- 4237
	do -- 4237
		i = 0 -- 4238
		while i < #self.enemies and not self.escortFailed do -- 4238
			do -- 4238
				local e = self.enemies[i + 1] -- 4239
				if e.kind == "target" then -- 4240
					if not e.alive then -- 4242
						if e.hitT > 0 then -- 4243
							e.hitT = e.hitT - dt -- 4244
						end -- 4244
						if e.hitT <= 0 then -- 4246
							e.alive = true -- 4247
							e.hitT = 0 -- 4248
						end -- 4248
					end -- 4248
					goto __continue678 -- 4251
				end -- 4251
				if not e.alive then -- 4253
					goto __continue678 -- 4254
				end -- 4254
				if e.kind == "breaker" then -- 4256
					self:stepBreaker(e, dt) -- 4257
					goto __continue678 -- 4258
				end -- 4258
				if e.kind == "shield" then -- 4260
					self:stepShield(e, dt, input) -- 4261
					goto __continue678 -- 4262
				end -- 4262
				local dx = e.x - p.x -- 4265
				if not e.awake then -- 4266
					if math.abs(dx) > 520 then -- 4267
						goto __continue678 -- 4268
					end -- 4268
					e.awake = true -- 4270
					e.fireCd = 48 -- 4271
					goto __continue678 -- 4272
				end -- 4272
				if math.abs(dx) > ENEMY_RANGE then -- 4274
					goto __continue678 -- 4275
				end -- 4275
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4279
					goto __continue678 -- 4280
				end -- 4280
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4282
					goto __continue678 -- 4283
				end -- 4283
				if self:blockedShot(e, p) then -- 4285
					if e.warnT > 0 then -- 4288
						e.warnT = 0 -- 4289
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4290
					end -- 4290
					goto __continue678 -- 4292
				end -- 4292
				if e.warnT > 0 then -- 4294
					e.warnT = e.warnT - 1 -- 4295
					if e.warnT <= 0 then -- 4296
						self:campaignEnemyFire(e) -- 4297
					end -- 4297
				elseif e.fireCd > 0 then -- 4299
					e.fireCd = e.fireCd - 1 -- 4300
					if e.fireCd <= 0 then -- 4301
						e.warnT = WARN_TICKS -- 4302
					end -- 4302
				else -- 4302
					e.fireCd = 40 -- 4305
				end -- 4305
			end -- 4305
			::__continue678:: -- 4305
			i = i + 1 -- 4238
		end -- 4238
	end -- 4238
end -- 4235
function Play.prototype.blockedShot(self, e, p) -- 4311
	local eDepth = e.depth or 0 -- 4312
	local ex = e.x -- 4313
	local ey = e.y + e.h * 0.62 -- 4315
	local px = p.x -- 4316
	local py = p.y + p.h * 0.55 -- 4317
	local dx = px - ex -- 4318
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4319
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4320
	if len < 0.01 then -- 4321
		return false -- 4322
	end -- 4322
	local ray = { -- 4326
		x = ex, -- 4327
		y = ey, -- 4327
		dx = dx / len, -- 4328
		dy = (py - ey) / len, -- 4328
		depth = eDepth, -- 4329
		dDepth = (p.depth - eDepth) / len -- 4329
	} -- 4329
	local best = -1 -- 4331
	local j = 0 -- 4332
	do -- 4332
		j = 0 -- 4333
		while j < #self.boxes do -- 4333
			do -- 4333
				local b = self.boxes[j + 1] -- 4334
				if b.broken == true or b.passable == true or b.hidden == true then -- 4335
					goto __continue701 -- 4336
				end -- 4336
				if b.id == "braced_shield" then -- 4340
					goto __continue701 -- 4341
				end -- 4341
				local t = hitBox(ray, b) -- 4343
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4346
					best = t -- 4347
				end -- 4347
			end -- 4347
			::__continue701:: -- 4347
			j = j + 1 -- 4333
		end -- 4333
	end -- 4333
	return best >= 0 -- 4350
end -- 4311
function Play.prototype.campaignEnemyFire(self, e) -- 4353
	local p = self.player -- 4354
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4355
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4356
		local ____self_bracedShield_131, ____hp_132 = self.bracedShield, "hp" -- 4357
		____self_bracedShield_131[____hp_132] = ____self_bracedShield_131[____hp_132] - 1 -- 4357
		if self.bracedShield.hp <= 0 then -- 4358
			self.boxes = __TS__ArrayFilter( -- 4359
				self.boxes, -- 4359
				function(____, b) return b.id ~= "braced_shield" end -- 4359
			) -- 4359
			self.bracedShield = nil -- 4360
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4361
		else -- 4361
			self:flashSet( -- 4363
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4363
				1 -- 4363
			) -- 4363
		end -- 4363
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4365
		return -- 4366
	end -- 4366
	if self:blockedShot(e, p) then -- 4368
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4369
		return -- 4370
	end -- 4370
	local cover = self:blockedByCover(e, p) -- 4372
	if cover ~= nil and self.coverHug then -- 4373
		self.coveredFlash = 0.5 -- 4374
		self:flashSet("掩体挡下", 0.6) -- 4375
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4376
		return -- 4381
	end -- 4381
	if self.invulnT > 0 then -- 4383
		return -- 4384
	end -- 4384
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4386
	self.craftT = 0 -- 4387
	self.hp = self.hp - 1 -- 4388
	self:emit("actorHit", { -- 4389
		target = "player", -- 4389
		amount = 1, -- 4389
		hp = self.hp, -- 4389
		maxHp = self.maxHp, -- 4389
		enemyX = e.x -- 4389
	}) -- 4389
	self:flashSet( -- 4390
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4390
		0.8 -- 4390
	) -- 4390
	if self.hp <= 0 then -- 4391
		self:campaignFailed() -- 4392
	end -- 4392
end -- 4353
function Play.prototype.stepShield(self, e, dt, input) -- 4397
	local p = self.player -- 4398
	local dx = p.x - e.x -- 4399
	local adx = math.abs(dx) -- 4400
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4403
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4404
	if adx > 44 then -- 4405
		local before = e.x -- 4406
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4407
		local nextX = math.max( -- 4408
			self.room.minX + 16, -- 4408
			math.min(self.room.maxX - 16, e.x + stepX) -- 4408
		) -- 4408
		if not self:enemyBlockedAtX(e, nextX) then -- 4409
			e.x = nextX -- 4410
		end -- 4410
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4412
			e.depth = math.max( -- 4414
				-32, -- 4414
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4414
			) -- 4414
		end -- 4414
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4416
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4419
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4420
		if not rollDodges and self.invulnT <= 0 then -- 4421
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4422
			self.craftT = 0 -- 4423
			self.hp = self.hp - 1 -- 4424
			self:emit("actorHit", { -- 4425
				target = "player", -- 4425
				amount = 1, -- 4425
				hp = self.hp, -- 4425
				maxHp = self.maxHp, -- 4425
				enemyX = e.x -- 4425
			}) -- 4425
			self:flashSet( -- 4426
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4426
				0.8 -- 4426
			) -- 4426
			if self.hp <= 0 then -- 4427
				self:campaignFailed() -- 4428
				return -- 4429
			end -- 4429
		end -- 4429
		e.swingT = 70 -- 4432
	end -- 4432
	if (e.swingT or 0) > 0 then -- 4434
		e.swingT = (e.swingT or 0) - 1 -- 4435
	end -- 4435
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4437
		local dd = p.depth - (e.depth or 0) -- 4438
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4439
	end -- 4439
end -- 4397
function Play.prototype.stepBreaker(self, e, dt) -- 4444
	local p = self.player -- 4445
	if e.awake ~= true then -- 4446
		if math.abs(p.x - e.x) < 560 then -- 4447
			e.awake = true -- 4448
		else -- 4448
			return -- 4450
		end -- 4450
	end -- 4450
	local target = nil -- 4453
	local bestD = 1000000000 -- 4454
	local i = 0 -- 4455
	do -- 4455
		i = 0 -- 4456
		while i < #self.boxes do -- 4456
			do -- 4456
				local b = self.boxes[i + 1] -- 4457
				if b.breakable == nil or b.broken == true then -- 4458
					goto __continue728 -- 4459
				end -- 4459
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4461
				if d < bestD then -- 4462
					bestD = d -- 4463
					target = b -- 4464
				end -- 4464
			end -- 4464
			::__continue728:: -- 4464
			i = i + 1 -- 4456
		end -- 4456
	end -- 4456
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4467
	local dx = tx - e.x -- 4468
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4469
	if math.abs(dx) > reach then -- 4470
		local before = e.x -- 4471
		local nextX = math.max( -- 4472
			self.room.minX + 16, -- 4472
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4472
		) -- 4472
		if not self:enemyBlockedAtX(e, nextX) then -- 4473
			e.x = nextX -- 4474
		end -- 4474
		if math.abs(e.x - before) < 0.3 then -- 4476
			e.depth = math.max( -- 4477
				-32, -- 4477
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4477
			) -- 4477
		end -- 4477
	elseif (e.swingT or 0) <= 0 then -- 4479
		e.swingT = 64 -- 4480
		if target ~= nil then -- 4481
			self:damageProp(target, 2) -- 4482
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4483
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
			self:flashSet("破障手近身", 0.8) -- 4489
			if self.hp <= 0 then -- 4490
				self:campaignFailed() -- 4491
				return -- 4492
			end -- 4492
		end -- 4492
	end -- 4492
	if (e.swingT or 0) > 0 then -- 4496
		e.swingT = (e.swingT or 0) - 1 -- 4497
	end -- 4497
end -- 4444
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4502
	local half = e.w * 0.5 -- 4503
	local d = e.depth or 0 -- 4504
	local i = 0 -- 4505
	do -- 4505
		i = 0 -- 4506
		while i < #self.boxes do -- 4506
			do -- 4506
				local b = self.boxes[i + 1] -- 4507
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4508
					goto __continue741 -- 4509
				end -- 4509
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4511
					goto __continue741 -- 4512
				end -- 4512
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4514
					return true -- 4515
				end -- 4515
			end -- 4515
			::__continue741:: -- 4515
			i = i + 1 -- 4506
		end -- 4506
	end -- 4506
	return false -- 4518
end -- 4502
function Play.prototype.campaignFailed(self) -- 4521
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4525
		if self.escortFailed then -- 4526
			return -- 4526
		end -- 4526
		if self.useEscortDeathSummary then -- 4527
			local story = self.run.story -- 4528
			local st = story.talents -- 4529
			local ranksCopy = { -- 4530
				vitality = st and st.ranks.vitality or 0, -- 4531
				guard = st and st.ranks.guard or 0, -- 4532
				stride = st and st.ranks.stride or 0, -- 4533
				focus = st and st.ranks.focus or 0, -- 4534
				push_force = st and st.ranks.push_force or 0, -- 4535
				echo_wide = st and st.ranks.echo_wide or 0, -- 4536
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4537
				salvage = st and st.ranks.salvage or 0 -- 4538
			} -- 4538
			local cleared = 0 -- 4540
			local segKeys = { -- 4541
				"escort1", -- 4541
				"escort2", -- 4541
				"escort3", -- 4541
				"escort4", -- 4541
				"escort5" -- 4541
			} -- 4541
			local si = 0 -- 4542
			do -- 4542
				si = 0 -- 4543
				while si < #segKeys do -- 4543
					if story.segments[segKeys[si + 1]] == true then -- 4544
						cleared = cleared + 1 -- 4545
					end -- 4545
					si = si + 1 -- 4543
				end -- 4543
			end -- 4543
			self.escortFailed = true -- 4548
			self.escortFailedTicks = 0 -- 4549
			self.talentModalActive = false -- 4550
			self.craftBench.active = false -- 4551
			self.reloadT = 0 -- 4552
			self:closeReloadPuzzle() -- 4553
			self.gripping = false -- 4554
			self.escortSummary = { -- 4555
				roomKey = self.room.key, -- 4556
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4557
				seed = st ~= nil and st.randomState or self.run.seed, -- 4558
				equippedWeapon = self.equippedWeapon, -- 4559
				segmentsCleared = cleared, -- 4560
				ranks = ranksCopy -- 4561
			} -- 4561
			self:resetEscortAttempt() -- 4563
			self:flashSet("折返山道 · 重整再赴", 2) -- 4564
			self:log("男主线折返 · 展示小结") -- 4565
			self:emit("campaignFailed", { -- 4566
				room = self.room.key, -- 4567
				hp = 0, -- 4567
				maxHp = self.maxHp, -- 4567
				reset = true, -- 4568
				to = "escort1", -- 4568
				route = self.storyRoute, -- 4568
				summary = true -- 4568
			}) -- 4568
			return -- 4570
		end -- 4570
		self:restartEscortRun() -- 4572
		return -- 4573
	end -- 4573
	local p = self.player -- 4575
	self.hp = self.maxHp -- 4576
	self.invulnT = INVULN_RESPAWN_TICKS -- 4577
	self.reloadT = 0 -- 4578
	self:closeReloadPuzzle() -- 4579
	self.gripping = false -- 4580
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4581
	self:log("被击倒") -- 4582
	p.x = self.room.minX + 90 -- 4583
	p.y = 0 -- 4584
	p.depth = 0 -- 4585
	p.vx = 0 -- 4586
	p.vy = 0 -- 4587
	p.onGround = true -- 4588
	p.rollT = 0 -- 4589
	self.partner.x = p.x - 50 -- 4590
	self.partner.y = 0 -- 4591
	self.partner.depth = 0 -- 4592
	self.cam.x = p.x -- 4593
	local i = 0 -- 4594
	do -- 4594
		i = 0 -- 4595
		while i < #self.enemies do -- 4595
			do -- 4595
				local e = self.enemies[i + 1] -- 4596
				if not e.alive then -- 4597
					goto __continue753 -- 4598
				end -- 4598
				e.x = e.homeX == nil and e.x or e.homeX -- 4600
				e.warnT = 0 -- 4601
				e.fireCd = 40 -- 4602
				e.swingT = 0 -- 4603
				e.awake = false -- 4604
			end -- 4604
			::__continue753:: -- 4604
			i = i + 1 -- 4595
		end -- 4595
	end -- 4595
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4606
end -- 4521
function Play.prototype.isEscortRoom(self) -- 4610
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4611
end -- 4610
function Play.prototype.confirmEscortRestart(self) -- 4615
	if not self.escortFailed then -- 4616
		return false -- 4617
	end -- 4617
	self:requestRoom("escort1", "男主线失败重开") -- 4619
	return true -- 4620
end -- 4615
function Play.prototype.restartEscortRun(self) -- 4624
	self:resetEscortAttempt() -- 4625
	self:requestRoom("escort1", "男主线失败重开") -- 4626
end -- 4624
function Play.prototype.resetEscortAttempt(self) -- 4634
	local story = self.run.story -- 4635
	local inv = self.run.inventory -- 4636
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4637
	local nextAttempt = prevAttempt + 1 -- 4638
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4639
	if vitBonus > 0 then -- 4640
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4641
		story.maxHp = self.maxHp -- 4642
	end -- 4642
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4644
	self.hp = self.maxHp -- 4645
	story.hp = self.maxHp -- 4646
	story.cp = nil -- 4647
	self.checkpointSnap = nil -- 4648
	story.carry = false -- 4649
	self.carryOn = false -- 4650
	story.craftedWeapon = "" -- 4651
	self.equippedWeapon = "standard_gun" -- 4652
	story.equippedWeapon = "standard_gun" -- 4653
	story.escortDone = false -- 4654
	self.escortDone = false -- 4655
	story.segments = {} -- 4656
	inv.wood = 0 -- 4657
	inv.bell = 0 -- 4658
	inv.scrap = 0 -- 4659
	inv.wedge = 0 -- 4660
	inv.ammo = 0 -- 4661
	inv.quickbelt = 0 -- 4662
	inv.shield = 0 -- 4663
	inv.pass = 0 -- 4664
	local taken = self.run.taken -- 4665
	local keys = __TS__ObjectKeys(taken) -- 4666
	local i = 0 -- 4667
	do -- 4667
		i = 0 -- 4668
		while i < #keys do -- 4668
			local k = keys[i + 1] -- 4669
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4670
				__TS__Delete(taken, k) -- 4671
			end -- 4671
			i = i + 1 -- 4668
		end -- 4668
	end -- 4668
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4674
	do -- 4674
		i = 0 -- 4675
		while i < #propKeys do -- 4675
			local pk = propKeys[i + 1] -- 4676
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4677
				__TS__Delete(self.run.props, pk) -- 4679
			end -- 4679
			i = i + 1 -- 4675
		end -- 4675
	end -- 4675
	self.bracedShield = nil -- 4682
	self.talentModalActive = false -- 4683
	self.run.joined = true -- 4684
	self.reloadT = 0 -- 4685
	self:closeReloadPuzzle() -- 4686
	self.gripping = false -- 4687
	self.sessionDirty = true -- 4688
	self:flashSet( -- 4689
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4689
		2 -- 4689
	) -- 4689
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4690
	if not self.useEscortDeathSummary then -- 4691
		self:emit("campaignFailed", { -- 4692
			room = self.room.key, -- 4693
			hp = 0, -- 4693
			maxHp = self.maxHp, -- 4693
			reset = true, -- 4694
			to = "escort1", -- 4694
			route = self.storyRoute, -- 4694
			attempt = nextAttempt -- 4694
		}) -- 4694
	end -- 4694
end -- 4634
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4700
	local i = 0 -- 4701
	do -- 4701
		i = 0 -- 4702
		while i < #self.enemies do -- 4702
			do -- 4702
				if i == skipIndex then -- 4703
					goto __continue770 -- 4704
				end -- 4704
				local e = self.enemies[i + 1] -- 4706
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4707
					goto __continue770 -- 4708
				end -- 4708
				e.awake = true -- 4710
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4711
				e.warnT = 0 -- 4712
			end -- 4712
			::__continue770:: -- 4712
			i = i + 1 -- 4702
		end -- 4702
	end -- 4702
end -- 4700
function Play.prototype.stepEnemies(self, dt, input) -- 4716
	local i = 0 -- 4717
	do -- 4717
		i = 0 -- 4718
		while i < #self.enemies do -- 4718
			local e = self.enemies[i + 1] -- 4719
			if e.hitT > 0 then -- 4720
				e.hitT = e.hitT - dt -- 4721
			end -- 4721
			i = i + 1 -- 4718
		end -- 4718
	end -- 4718
	if self.coveredFlash > 0 then -- 4724
		self.coveredFlash = self.coveredFlash - dt -- 4725
	end -- 4725
	if self.isCampaign then -- 4727
		self:stepCampaignEnemies(dt, input) -- 4728
		return -- 4729
	end -- 4729
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4732
		return -- 4733
	end -- 4733
	do -- 4733
		i = 0 -- 4735
		while i < #self.enemies do -- 4735
			do -- 4735
				local e = self.enemies[i + 1] -- 4736
				if not e.alive then -- 4737
					goto __continue781 -- 4738
				end -- 4738
				if e.warnT > 0 then -- 4740
					e.warnT = e.warnT - 1 -- 4741
					if e.warnT <= 0 then -- 4742
						self:enemyFire(e, input) -- 4743
					end -- 4743
					goto __continue781 -- 4745
				end -- 4745
				if e.fireCd > 0 then -- 4747
					e.fireCd = e.fireCd - 1 -- 4748
					if e.fireCd <= 0 then -- 4749
						e.warnT = WARN_TICKS -- 4750
					end -- 4750
				else -- 4750
					e.warnT = WARN_TICKS -- 4754
				end -- 4754
			end -- 4754
			::__continue781:: -- 4754
			i = i + 1 -- 4735
		end -- 4735
	end -- 4735
end -- 4716
function Play.prototype.enemyFire(self, e, input) -- 4760
	local p = self.player -- 4761
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4762
		self:flashSet("枪声响在远处", 0.4) -- 4763
		e.fireCd = FIRE_COOLDOWN -- 4764
		return -- 4765
	end -- 4765
	if self:blockedShot(e, p) then -- 4767
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4768
		e.fireCd = FIRE_COOLDOWN -- 4769
		return -- 4770
	end -- 4770
	local cover = self:blockedByCover(e, p) -- 4773
	local hugging = cover ~= nil -- 4774
	self.coverBlocking = hugging -- 4775
	local covered = hugging and input.cover.held -- 4776
	if covered then -- 4777
		self.coveredFlash = 0.5 -- 4778
		self:flashSet("掩体挡下", 0.5) -- 4779
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4780
		e.fireCd = FIRE_COOLDOWN -- 4785
		return -- 4786
	end -- 4786
	if self.invulnT > 0 then -- 4788
		e.fireCd = FIRE_COOLDOWN -- 4789
		return -- 4790
	end -- 4790
	self.invulnT = INVULN_HIT_TICKS -- 4792
	self.hp = self.hp - 1 -- 4793
	self:emit("actorHit", { -- 4794
		target = "player", -- 4794
		amount = 1, -- 4794
		hp = self.hp, -- 4794
		maxHp = self.maxHp, -- 4794
		enemyX = e.x -- 4794
	}) -- 4794
	self:flashSet( -- 4795
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4795
		0.7 -- 4795
	) -- 4795
	e.fireCd = FIRE_COOLDOWN -- 4796
	if self.hp <= 0 then -- 4797
		self:gateFailed() -- 4798
	end -- 4798
end -- 4760
function Play.prototype.blockedByCover(self, enemy, p) -- 4803
	local b = self:coverAt(p) -- 4804
	if b == nil then -- 4805
		return nil -- 4806
	end -- 4806
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4808
end -- 4803
function Play.prototype.gateFailed(self) -- 4812
	local ____temp_149 -- 4813
	if self.room.story == nil then -- 4813
		____temp_149 = nil -- 4813
	else -- 4813
		____temp_149 = self.room.story.gate -- 4813
	end -- 4813
	local g = ____temp_149 -- 4813
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4814
	self.hp = self.maxHp -- 4815
	self.gateTick = 0 -- 4816
	self.gateSpawned = 0 -- 4817
	self.enemies = {} -- 4818
	self.gateFailCount = self.gateFailCount + 1 -- 4819
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4821
	self.player.y = 0 -- 4822
	self.player.vy = 0 -- 4823
	self.player.depth = 0 -- 4824
	self.player.depthSpeed = 0 -- 4825
	self.player.onGround = true -- 4826
	self.player.crouch = false -- 4827
	self.player.h = SOLDIER_H -- 4828
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4829
	self.partner.y = 0 -- 4830
	self.partner.vy = 0 -- 4831
	self.partner.depth = 0 -- 4832
	self.partner.depthSpeed = 0 -- 4833
	self.partner.onGround = true -- 4834
	self.cam.x = self.player.x -- 4835
	self.phase = "gate-idle" -- 4836
	self.phaseTick = 0 -- 4837
	self.coverHug = false -- 4838
	self.coverBlocking = false -- 4839
	self.coverEntity = "" -- 4840
	self.gateNeedConfirm = true -- 4841
	self.gateRestartArmed = false -- 4842
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4843
end -- 4812
function Play.prototype.finishOutsideCart(self) -- 4847
	self.redCartMemoryT = 30 -- 4848
	if self.run.story ~= nil then -- 4849
		self.run.story.segments.outside_cart = true -- 4850
		self.run.story.segments.outside_memory = true -- 4851
	end -- 4851
	self.sessionDirty = true -- 4853
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4854
end -- 4847
function Play.prototype.stepInteract(self, dt, input) -- 4857
	local p = self.player -- 4858
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4859
	local calmUsed = self.calmConsumed -- 4860
	self.calmConsumed = false -- 4861
	local calming = self.escort.state == "calming" -- 4863
	self.focusCart = false -- 4864
	if self.room.key == "outside" then -- 4865
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4866
	end -- 4866
	if not calmUsed and not calming then -- 4869
		self:stepCart(dt, input) -- 4870
	end -- 4870
	if calmUsed then -- 4874
		self:flashSet("安抚 · 敲两下", 0.8) -- 4875
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4876
		if self.knockT > 0 then -- 4878
			self.knocks = self.knocks + 1 -- 4879
		else -- 4879
			self.knocks = 1 -- 4881
		end -- 4881
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4883
		self.knockT = 1.2 -- 4884
		if self.knocks >= 2 then -- 4885
			self:flashSet("敲两下", 0.8) -- 4886
			self.knocks = 0 -- 4887
		else -- 4887
			self:flashSet("敲一下", 0.5) -- 4889
		end -- 4889
	elseif self.knockT > 0 then -- 4891
		self.knockT = self.knockT - dt -- 4892
		if self.knockT <= 0 then -- 4893
			self.knocks = 0 -- 4894
		end -- 4894
	end -- 4894
	local i = 0 -- 4899
	do -- 4899
		i = 0 -- 4900
		while i < #self.room.marks do -- 4900
			do -- 4900
				local m = self.room.marks[i + 1] -- 4901
				if m.kind ~= 0 then -- 4902
					goto __continue811 -- 4903
				end -- 4903
				local subjects = {self.partner, self.player} -- 4905
				local k = 0 -- 4906
				do -- 4906
					k = 0 -- 4907
					while k < #subjects do -- 4907
						do -- 4907
							local s = subjects[k + 1] -- 4908
							if not s.alive then -- 4909
								goto __continue814 -- 4910
							end -- 4910
							local dx = s.x - m.x -- 4912
							local dy = s.y - m.y -- 4913
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4914
								self.checkpoint = m.x -- 4915
								self.checkpointCartAxle = self.cartAxle -- 4916
								if self.isCampaign then -- 4918
									self:captureCheckpoint(m.x) -- 4919
								end -- 4919
								if self.room.cart.bodyW > 0 then -- 4921
									if self.cartDocked then -- 4922
										self:flashSet("检查点 · 车已落窝", 1) -- 4923
									else -- 4923
										self:flashSet("检查点 · 车还没到位", 1) -- 4925
									end -- 4925
								else -- 4925
									self:flashSet("检查点", 1) -- 4928
								end -- 4928
							end -- 4928
						end -- 4928
						::__continue814:: -- 4928
						k = k + 1 -- 4907
					end -- 4907
				end -- 4907
			end -- 4907
			::__continue811:: -- 4907
			i = i + 1 -- 4900
		end -- 4900
	end -- 4900
	self:checkCarryGate() -- 4934
end -- 4857
function Play.prototype.bottleAimHeld(self, input) -- 4937
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4938
end -- 4937
function Play.prototype.cancelBottleAim(self, input) -- 4942
	self.aimHold = 0 -- 4943
	self.bottleAimX = -1 -- 4944
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4945
end -- 4942
function Play.prototype.bottleOnShelf(self) -- 4948
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4949
end -- 4948
function Play.prototype.canPickUpBottle(self) -- 4952
	local bottle = self.room.bottle -- 4953
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4954
		return false -- 4954
	end -- 4954
	local dx = self.player.x - bottle.x -- 4955
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4956
	return dx * dx + dy * dy < 56 * 56 -- 4957
end -- 4952
function Play.prototype.stepVillage(self, dt, input) -- 4961
	if self.room.key ~= "village" then -- 4962
		return -- 4963
	end -- 4963
	local p = self.player -- 4965
	local scav = self.room.scavenger -- 4966
	if input.interact.pressed and self:canPickUpBottle() then -- 4969
		self.hasBottle = true -- 4970
		self:flashSet("拾起瓶子", 0.8) -- 4971
	end -- 4971
	if self.hasBottle then -- 4975
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4976
		local rawAimHeld = self:bottleAimHeld(input) -- 4977
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4978
		if input.bottleCanceled then -- 4979
			self:cancelBottleAim(input) -- 4980
		elseif self.bottleAimCancelLatch then -- 4981
			self.bottleAimCancelLatch = rawAimHeld -- 4982
		elseif rawAimHeld then -- 4983
			self.aimHold = self.aimHold + dt -- 4984
			if self.aimHold > 1.2 then -- 4985
				self.aimHold = 1.2 -- 4986
			end -- 4986
			local cached = self:bottleEnd() -- 4989
			self.bottleAimX = cached.x -- 4990
			self.bottleAimY = cached.y -- 4991
			self.bottleAimDepth = cached.depth -- 4992
			self.bottleAimHitBasin = cached.hitBasin -- 4993
		else -- 4993
			if rawAimReleased then -- 4995
				if self.aimHold < 0.12 then -- 4996
					self:flashSet( -- 4997
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4997
						0.9 -- 4997
					) -- 4997
				else -- 4997
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4999
					self:throwBottle(____end) -- 5002
				end -- 5002
			end -- 5002
			self:cancelBottleAim() -- 5005
		end -- 5005
	else -- 5005
		self.aimHold = 0 -- 5008
		self.bottleAimX = -1 -- 5009
		self.bottleAimCancelLatch = false -- 5010
	end -- 5010
	local fly = self.bottleFly -- 5015
	if fly ~= nil then -- 5016
		fly.t = fly.t + dt -- 5017
		fly.x = fly.x0 + fly.vx * fly.t -- 5018
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 5019
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 5020
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 5021
			self:landBottle(fly) -- 5022
		end -- 5022
	end -- 5022
	if self.bottleLandT > 0 then -- 5025
		self.bottleLandT = self.bottleLandT - dt -- 5026
	end -- 5026
	if scav ~= nil then -- 5029
		self:stepScav(dt, scav) -- 5030
	end -- 5030
	local line = self.room.passLine -- 5033
	if line ~= nil and not self.passed and p.x >= line then -- 5034
		self.passed = true -- 5035
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5036
	end -- 5036
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 5039
	if underTable then -- 5040
		self.footHintT = self.footHintT - 1 -- 5041
		if self.footHintT <= 0 then -- 5042
			self.footHintT = 90 -- 5043
			local scavX = self.scavX -- 5044
			local near = math.abs(scavX - p.x) < 120 -- 5045
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5046
			local heard = self.scavState == "chase" or near and not walkingAway -- 5047
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5048
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5049
		end -- 5049
	else -- 5049
		self.footHintT = 0 -- 5052
	end -- 5052
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5055
		self.ditchHinted = true -- 5056
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5057
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5058
	end -- 5058
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5061
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5063
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5064
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5065
	end -- 5065
end -- 4961
function Play.prototype.bottleEnd(self) -- 5070
	if self.bottleMapper ~= nil then -- 5071
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5072
		hit.x = math.max( -- 5073
			self.room.minX + 12, -- 5073
			math.min(self.room.maxX - 12, hit.x) -- 5073
		) -- 5073
		return hit -- 5074
	end -- 5074
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5076
	local clampedX = math.max( -- 5079
		self.room.minX + 12, -- 5079
		math.min(self.room.maxX - 12, aim.x) -- 5079
	) -- 5079
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5080
	return {x = clampedX, y = g, depth = 0} -- 5081
end -- 5070
function Play.prototype.throwBottle(self, ____end) -- 5085
	local tx = ____end.x -- 5086
	local ty = ____end.y -- 5087
	local p = self.player -- 5088
	local dir = tx >= p.x and 1 or -1 -- 5090
	p.facing = dir -- 5091
	local x0 = p.x + dir * 10 -- 5092
	local y0 = p.y + p.h * 0.7 -- 5093
	self.bottleTargetX = tx -- 5094
	self.bottleTargetY = ty -- 5095
	self.bottleSurfaceY = ty -- 5096
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5097
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5098
	self.bottleFly = { -- 5099
		x = x0, -- 5099
		y = y0, -- 5099
		x0 = x0, -- 5099
		y0 = y0, -- 5099
		vx = vx, -- 5099
		vy = vy, -- 5099
		t = 0, -- 5099
		startDepth = p.depth, -- 5099
		target = ____end -- 5099
	} -- 5099
	self.hasBottle = false -- 5100
	self:flashSet("投出", 0.4) -- 5101
	self:emit( -- 5102
		"bottleThrown", -- 5102
		{ -- 5102
			fromX = x0, -- 5103
			fromY = y0, -- 5104
			targetX = tx, -- 5105
			targetY = ty, -- 5106
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5107
		} -- 5107
	) -- 5107
end -- 5085
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5112
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5113
		return "soft" -- 5114
	end -- 5114
	local ____hitBasin_150 = hitBasin -- 5116
	if ____hitBasin_150 == nil then -- 5116
		____hitBasin_150 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5116
	end -- 5116
	if ____hitBasin_150 then -- 5116
		return "iron" -- 5117
	end -- 5117
	return "brick" -- 5119
end -- 5112
function Play.prototype.landBottle(self, fly) -- 5123
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5124
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5125
	local s = self.room.scavenger -- 5126
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5127
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5128
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5129
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5130
	self.bottleFly = nil -- 5131
	self.bottleTargetX = -1 -- 5132
	self.bottleTargetY = 0 -- 5133
	self.bottleSurfaceY = -1 -- 5134
	self.bottleLandX = x -- 5135
	self.bottleLandY = y -- 5136
	self.bottleLandDepth = fly.target.depth -- 5137
	self.bottleLandSurface = surface -- 5138
	self.bottleLandT = 0.9 -- 5139
	self:emit("bottleLanded", { -- 5140
		x = x, -- 5141
		y = y, -- 5142
		surface = surface, -- 5143
		heard = heard, -- 5144
		resonance = surface == "iron", -- 5145
		stallTicks = heard and stallTicks or 0, -- 5146
		scavState = self.scavState -- 5147
	}) -- 5147
	self:hearBottle(x, surface) -- 5149
end -- 5123
function Play.prototype.hearBottle(self, x, surface) -- 5153
	if surface == nil then -- 5153
		surface = "brick" -- 5153
	end -- 5153
	local s = self.room.scavenger -- 5154
	if s == nil then -- 5155
		return -- 5156
	end -- 5156
	if surface == "soft" then -- 5158
		self:flashSet("落在软土 · 没出声", 0.8) -- 5159
		return -- 5160
	end -- 5160
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5162
	if math.abs(x - self.scavX) > effRange then -- 5163
		self:flashSet("落地 · 他没听见", 0.6) -- 5164
		return -- 5165
	end -- 5165
	self.scavState = "turn" -- 5167
	self.scavT = s.hearTicks -- 5168
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5169
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5170
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5171
end -- 5153
function Play.prototype.stepScav(self, dt, s) -- 5175
	if self.scavState == "chase" then -- 5177
		return -- 5178
	end -- 5178
	if self.scavState == "turn" then -- 5180
		self.scavT = self.scavT - 1 -- 5181
		if self.scavT <= 0 then -- 5182
			self.scavState = "walk" -- 5183
		end -- 5183
		return -- 5185
	end -- 5185
	if self.scavState == "walk" then -- 5187
		local d = self.scavTargetX - self.scavX -- 5188
		if math.abs(d) < 4 then -- 5189
			self.scavState = "stall" -- 5190
			self.scavT = s.stallTicks + self.scavStallBonus -- 5191
			self.scavStallBonus = 0 -- 5192
			return -- 5193
		end -- 5193
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5195
		return -- 5196
	end -- 5196
	if self.scavState == "stall" then -- 5198
		self.scavT = self.scavT - 1 -- 5199
		if self.scavT <= 0 then -- 5200
			self.scavState = "back" -- 5201
		end -- 5201
		return -- 5203
	end -- 5203
	if self.scavState == "back" then -- 5205
		local home = math.max( -- 5206
			s.x0, -- 5206
			math.min(s.x1, self.scavX) -- 5206
		) -- 5206
		if math.abs(home - self.scavX) < 2 then -- 5207
			self.scavState = "patrol" -- 5208
			return -- 5209
		end -- 5209
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5211
		return -- 5212
	end -- 5212
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5214
	if self.scavX >= s.x1 then -- 5215
		self.scavX = s.x1 -- 5216
		self.scavDir = -1 -- 5217
	elseif self.scavX <= s.x0 then -- 5218
		self.scavX = s.x0 -- 5219
		self.scavDir = 1 -- 5220
	end -- 5220
end -- 5175
function Play.prototype.stepCart(self, dt, input) -- 5228
	local p = self.player -- 5229
	local c = self.room.cart -- 5230
	if self.gripping then -- 5232
		if not input.interact.held then -- 5233
			self.gripping = false -- 5234
			self:flashSet("松开车把", 0.4) -- 5235
			return -- 5236
		end -- 5236
	else -- 5236
		if not input.interact.pressed then -- 5239
			return -- 5240
		end -- 5240
		if not self:cartHandleInReach(p) then -- 5242
			return -- 5243
		end -- 5243
		local track = c.depth or 0 -- 5245
		if self:limitDepth(p, track) ~= track then -- 5246
			return -- 5247
		end -- 5247
		p.depth = track -- 5249
		p.depthSpeed = 0 -- 5250
		self.gripping = true -- 5251
		self:flashSet("握住车把", 0.4) -- 5252
		return -- 5253
	end -- 5253
	if self.cartDocked then -- 5256
		return -- 5257
	end -- 5257
	local dir = input.moveX -- 5259
	if dir == 0 then -- 5260
		return -- 5261
	end -- 5261
	local lo = math.min(c.startX, c.endX) -- 5263
	local hi = math.max(c.startX, c.endX) -- 5264
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5265
	if next < lo then -- 5266
		next = lo -- 5267
	end -- 5267
	if next > hi then -- 5269
		next = hi -- 5270
	end -- 5270
	local delta = next - self.cartAxle -- 5272
	if delta == 0 then -- 5273
		return -- 5274
	end -- 5274
	self.cartAxle = next -- 5276
	p.x = p.x + delta -- 5277
	p.facing = dir > 0 and 1 or -1 -- 5278
	self:slideX(p, 0) -- 5279
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5280
		self.gripping = false -- 5281
		self:flashSet("跟不上了，脱手", 0.6) -- 5282
		return -- 5283
	end -- 5283
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5285
		self.cartDocked = true -- 5286
		self.gripping = false -- 5287
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5288
		self:flashSet("车轮落窝", 1.2) -- 5289
		if self.room.key == "outside" then -- 5290
			self:finishOutsideCart() -- 5291
		end -- 5291
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5293
		self:flashSet("车轮回到起点", 0.5) -- 5294
	end -- 5294
end -- 5228
function Play.prototype.requestRoom(self, key, reason) -- 5302
	if self.wantRoom ~= "" then -- 5305
		return -- 5306
	end -- 5306
	self.wantRoom = key -- 5308
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5309
end -- 5302
function Play.prototype.checkCarryGate(self) -- 5316
	if self.room.key == "checkpoint" then -- 5317
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5318
			self.carryCartAxle = self.cartAxle -- 5319
			self.carryCartDocked = self.cartDocked -- 5320
			self:requestRoom("gate", "检查站出口") -- 5321
			self:flashSet("出检查站 · 城门", 1.2) -- 5322
		end -- 5322
		return -- 5324
	end -- 5324
	if self.room.key == "outside" then -- 5326
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5329
			self.carryCartAxle = self.cartAxle -- 5330
			self.carryCartDocked = self.cartDocked -- 5331
			self:requestRoom("village", "墙根走完") -- 5332
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5333
		end -- 5333
	end -- 5333
end -- 5316
function Play.prototype.aimAt(self, wx, wy) -- 5340
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5341
	self.aimX = s.x -- 5342
	self.aimY = s.y -- 5343
end -- 5340
function Play.prototype.shoot(self, a) -- 5346
	if self.isCampaign and self.reloadT > 0 then -- 5347
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5348
		return -- 5349
	end -- 5349
	local ox = a.x + a.facing * 8 -- 5351
	local muzzleY = a.y + a.h * 0.72 -- 5352
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5353
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5355
	local dx = aim.x - ox -- 5358
	local dy = aim.y - oy -- 5359
	local len = math.sqrt(dx * dx + dy * dy) -- 5360
	if len < 0.001 then -- 5361
		dx = a.facing -- 5362
		dy = 0 -- 5363
	else -- 5363
		dx = dx / len -- 5365
		dy = dy / len -- 5366
	end -- 5366
	if dx ~= 0 then -- 5368
		a.facing = dx > 0 and 1 or -1 -- 5369
	end -- 5369
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5372
	local hitEnemy = self:raycastEnemies(ray) -- 5373
	local tEnemy = hitEnemy.t -- 5374
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5375
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5376
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5377
	local tWall = solid.t -- 5378
	local rawEffect = self:consumeReloadEffect() -- 5380
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5381
	local reloadEffect = rawEffect -- 5382
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5384
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5385
	self.trace = { -- 5387
		x0 = ox, -- 5387
		y0 = oy, -- 5387
		x1 = ox + dx * t, -- 5387
		y1 = oy + dy * t, -- 5387
		hit = hit -- 5387
	} -- 5387
	self.traceT = 0.12 -- 5388
	self:applyFireDanger(ox) -- 5389
	local killed = false -- 5390
	if hit then -- 5391
		local i = hitEnemy.index -- 5392
		local e = self.enemies[i + 1] -- 5393
		local impactY = oy + dy * tEnemy -- 5394
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5395
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5396
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5397
			local pushRank = self:talentRank("push_force") -- 5398
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5399
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5400
			e.hitT = 0.3 -- 5401
			if reloadEffect == "push" then -- 5402
				local kb = 46 + 24 * pushRank -- 5403
				e.x = math.max( -- 5404
					self.room.minX + 20, -- 5404
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5404
				) -- 5404
				if pushRank > 0 then -- 5405
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5406
				end -- 5406
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5408
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5409
			else -- 5409
				self:flashSet( -- 5411
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5411
					0.8 -- 5411
				) -- 5411
			end -- 5411
			self:emit("shotResolved", { -- 5413
				hit = true, -- 5414
				enemyIndex = i, -- 5414
				enemyX = e.x, -- 5414
				aimX = aim.x, -- 5414
				aimY = aim.y, -- 5414
				impactX = ox + dx * t, -- 5415
				impactY = oy + dy * t, -- 5415
				shield = true -- 5415
			}) -- 5415
			self:beginReload() -- 5417
			return -- 5418
		end -- 5418
		e.alive = false -- 5420
		e.hitT = 0.4 -- 5421
		killed = true -- 5422
		self:flashSet("命中", 0.6) -- 5423
		self:dropFor(e) -- 5424
		local lpRank = self:talentRank("lantern_pierce") -- 5425
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5426
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5427
			self:blindNearby(e, blindRadius, i) -- 5428
		end -- 5428
		if reloadEffect == "push" then -- 5430
			local pushRank = self:talentRank("push_force") -- 5431
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5432
			if pushRank > 0 then -- 5433
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5434
			end -- 5434
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5436
		elseif reloadEffect == "echo" then -- 5437
			local echoRank = self:talentRank("echo_wide") -- 5438
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5439
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5440
		elseif reloadEffect == "light" then -- 5441
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5442
		end -- 5442
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5444
		self:damageProp(solid.box, 1) -- 5445
	else -- 5445
		self:flashSet("打空", 0.35) -- 5447
	end -- 5447
	if self.isCampaign then -- 5449
		self:beginReload() -- 5450
	end -- 5450
	self:emit("shotResolved", { -- 5452
		hit = hit, -- 5453
		enemyIndex = hit and hitEnemy.index or -1, -- 5454
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5455
		aimX = aim.x, -- 5456
		aimY = aim.y, -- 5457
		impactX = ox + dx * t, -- 5458
		impactY = oy + dy * t -- 5459
	}) -- 5459
end -- 5346
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5464
	local i = 0 -- 5465
	do -- 5465
		i = 0 -- 5466
		while i < #self.enemies do -- 5466
			do -- 5466
				if i == skipIndex then -- 5467
					goto __continue917 -- 5468
				end -- 5468
				local e = self.enemies[i + 1] -- 5470
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5471
					goto __continue917 -- 5472
				end -- 5472
				e.warnT = 0 -- 5474
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5475
				local pushDir = e.x >= center.x and 1 or -1 -- 5476
				e.x = math.max( -- 5477
					self.room.minX + 20, -- 5477
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5477
				) -- 5477
			end -- 5477
			::__continue917:: -- 5477
			i = i + 1 -- 5466
		end -- 5466
	end -- 5466
end -- 5464
function Play.prototype.applyFireDanger(self, shotX) -- 5482
	local ____temp_156 = self.isCampaign and self.run.joined -- 5483
	if ____temp_156 then -- 5483
		local ____opt_151 = self.room.campaign -- 5484
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5484
		if not ____temp_155 then -- 5484
			local ____opt_153 = self.room.campaign -- 5484
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5484
		end -- 5484
		____temp_156 = ____temp_155 -- 5483
	end -- 5483
	local isStorySc = ____temp_156 -- 5483
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5485
		return -- 5486
	end -- 5486
	local dangerX = shotX -- 5488
	local best = -1 -- 5489
	local bestD = 1000000000 -- 5490
	local i = 0 -- 5491
	do -- 5491
		i = 0 -- 5492
		while i < #self.enemies do -- 5492
			do -- 5492
				local e = self.enemies[i + 1] -- 5493
				if not e.alive then -- 5494
					goto __continue923 -- 5495
				end -- 5495
				local d = math.abs(e.x - self.partner.x) -- 5497
				if d < bestD then -- 5498
					bestD = d -- 5499
					best = i -- 5500
				end -- 5500
			end -- 5500
			::__continue923:: -- 5500
			i = i + 1 -- 5492
		end -- 5492
	end -- 5492
	if best >= 0 then -- 5503
		dangerX = self.enemies[best + 1].x -- 5504
	end -- 5504
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5507
		return -- 5508
	end -- 5508
	local exposed = self:childExposed(dangerX) -- 5510
	local before = self.escort.fear -- 5511
	local dangerId = self.nextDangerId -- 5512
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5513
	self.nextDangerId = self.nextDangerId + 1 -- 5514
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5515
	if after > before then -- 5516
		self:flashSet( -- 5517
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5517
			1 -- 5517
		) -- 5517
	elseif not exposed then -- 5518
		self:flashSet("枪声没够到她", 0.5) -- 5519
	end -- 5519
end -- 5482
function Play.prototype.childExposed(self, dangerX) -- 5524
	local c = self.partner -- 5525
	if not c.alive then -- 5526
		return false -- 5527
	end -- 5527
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5529
		self.boxes, -- 5530
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5530
	) then -- 5530
		return false -- 5531
	end -- 5531
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5533
		return false -- 5534
	end -- 5534
	local toDanger = dangerX - c.x -- 5536
	local toPlayer = self.player.x - c.x -- 5537
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5538
		return false -- 5540
	end -- 5540
	return true -- 5542
end -- 5524
function Play.prototype.raycastEnemies(self, ray) -- 5546
	local best = -1 -- 5547
	local bestI = -1 -- 5548
	do -- 5548
		local i = 0 -- 5549
		while i < #self.enemies do -- 5549
			do -- 5549
				local e = self.enemies[i + 1] -- 5550
				if not e.alive then -- 5551
					goto __continue938 -- 5552
				end -- 5552
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5554
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5555
				if t >= 0 and (best < 0 or t < best) then -- 5556
					best = t -- 5557
					bestI = i -- 5558
				end -- 5558
			end -- 5558
			::__continue938:: -- 5558
			i = i + 1 -- 5549
		end -- 5549
	end -- 5549
	return {t = best, index = bestI} -- 5561
end -- 5546
function Play.prototype.raycastWorld(self, ray) -- 5564
	return self:raycastSolid(ray).t -- 5565
end -- 5564
function Play.prototype.raycastSolid(self, ray) -- 5569
	local best = -1 -- 5570
	local bestBox = nil -- 5571
	for ____, box in ipairs(self.boxes) do -- 5572
		do -- 5572
			if box.broken == true or box.hidden == true then -- 5573
				goto __continue943 -- 5574
			end -- 5574
			local t = hitBox(ray, box) -- 5579
			if t > 2 and (best < 0 or t < best) then -- 5581
				best = t -- 5582
				bestBox = box -- 5583
			end -- 5583
		end -- 5583
		::__continue943:: -- 5583
	end -- 5583
	if ray.dy < 0 then -- 5586
		local t = -ray.y / ray.dy -- 5587
		if t >= 0 and (best < 0 or t < best) then -- 5588
			best = t -- 5589
			bestBox = nil -- 5590
		end -- 5590
	end -- 5590
	return {t = best, box = bestBox} -- 5593
end -- 5569
function Play.prototype.dropFor(self, e) -- 5597
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5598
		return -- 5599
	end -- 5599
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5601
		return -- 5602
	end -- 5602
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5604
	local ____self_pickups_157 = self.pickups -- 5605
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5605
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5606
		kind = e.drop, -- 5606
		x = e.x, -- 5606
		y = e.y, -- 5606
		depth = e.depth, -- 5607
		label = label .. " ×1" -- 5607
	} -- 5607
	self:log("掉落 " .. label) -- 5609
end -- 5597
function Play.prototype.damageProp(self, b, amount) -- 5613
	if b.breakable == nil or b.broken == true then -- 5614
		return -- 5615
	end -- 5615
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5617
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5617
	if b.breakable.hp > 0 then -- 5618
		if b.id ~= nil then -- 5619
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5620
			state.hp = b.breakable.hp -- 5621
			self.run.props[b.id] = state -- 5622
		end -- 5622
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5624
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5625
		return -- 5626
	end -- 5626
	b.broken = true -- 5628
	for ____, other in ipairs(self.boxes) do -- 5629
		if other.id ~= nil and other.id == b.id then -- 5630
			other.broken = true -- 5631
		end -- 5631
	end -- 5631
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5634
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5635
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5636
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5637
end -- 5613
function Play.prototype.slideDepth(self, a, distance) -- 5641
	a.depth = self:limitDepth(a, a.depth + distance) -- 5642
end -- 5641
function Play.prototype.limitDepth(self, a, target) -- 5645
	local road = self.room.depth -- 5646
	if road == nil or target == a.depth then -- 5647
		return a.depth -- 5648
	end -- 5648
	local next = math.max( -- 5650
		road.min, -- 5650
		math.min(road.max, target) -- 5650
	) -- 5650
	local half = a.w / 2 -- 5651
	for ____, b in ipairs(self.boxes) do -- 5652
		do -- 5652
			local footprint = b.depth -- 5653
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5654
				goto __continue962 -- 5658
			end -- 5658
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5660
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5661
			if a.depth <= front and next > front then -- 5662
				next = front -- 5663
			elseif a.depth >= back and next < back then -- 5664
				next = back -- 5665
			end -- 5665
		end -- 5665
		::__continue962:: -- 5665
	end -- 5665
	return next -- 5668
end -- 5645
function Play.prototype.cartLatchBounds(self) -- 5672
	if self.room.key ~= "outside" or self.cartDocked then -- 5673
		return nil -- 5673
	end -- 5673
	local arch = self.room.arch -- 5674
	local halfWidth = self.room.cart.bodyW / 2 -- 5675
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5676
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5677
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5678
end -- 5672
function Play.prototype.slideX(self, a, dx) -- 5682
	local nx = a.x + dx -- 5683
	local half = a.w / 2 -- 5684
	local room = self.room -- 5685
	nx = math.max( -- 5686
		room.minX + half, -- 5686
		math.min(room.maxX - half, nx) -- 5686
	) -- 5686
	local i = 0 -- 5687
	do -- 5687
		i = 0 -- 5688
		while i < #self.boxes do -- 5688
			do -- 5688
				local b = self.boxes[i + 1] -- 5689
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5690
					goto __continue971 -- 5691
				end -- 5691
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5693
					goto __continue971 -- 5694
				end -- 5694
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5696
					goto __continue971 -- 5697
				end -- 5697
				if nx + half > b.x0 and nx - half < b.x1 then -- 5699
					if a.x <= b.x0 then -- 5700
						nx = b.x0 - half -- 5701
					elseif a.x >= b.x1 then -- 5702
						nx = b.x1 + half -- 5703
					else -- 5703
						nx = a.x -- 5705
					end -- 5705
				end -- 5705
			end -- 5705
			::__continue971:: -- 5705
			i = i + 1 -- 5688
		end -- 5688
	end -- 5688
	local latch = self:cartLatchBounds() -- 5709
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5710
		if a.x <= latch.x then -- 5712
			nx = latch.x - half -- 5713
		elseif a.x >= latch.x + latch.width then -- 5714
			nx = latch.x + latch.width + half -- 5715
		else -- 5715
			nx = a.x -- 5717
		end -- 5717
	end -- 5717
	a.x = nx -- 5720
end -- 5682
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5724
	local gMul = 1 -- 5725
	if usePlayerFeel == true then -- 5726
		if self.jumpCutActive and a.vy > 80 then -- 5727
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5729
		end -- 5729
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5731
			gMul = 0.8 -- 5732
		elseif not a.onGround and a.vy < -55 then -- 5733
			gMul = 1.24 -- 5734
		end -- 5734
	end -- 5734
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5737
	if a.vy < -900 then -- 5738
		a.vy = -900 -- 5739
	end -- 5739
	local ny = a.y + a.vy * dt -- 5741
	local half = a.w / 2 -- 5742
	if a.vy <= 0 then -- 5743
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5745
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5746
		local ground = self:groundAt( -- 5747
			a.x, -- 5747
			a.y + 0.5 + reach, -- 5747
			half, -- 5747
			a.depth, -- 5747
			crouchRise -- 5747
		) -- 5747
		if ny <= ground then -- 5748
			ny = ground -- 5749
			a.vy = 0 -- 5750
			a.onGround = true -- 5751
		else -- 5751
			a.onGround = false -- 5753
		end -- 5753
	else -- 5753
		a.onGround = false -- 5756
		local i = 0 -- 5757
		do -- 5757
			i = 0 -- 5758
			while i < #self.boxes do -- 5758
				do -- 5758
					local b = self.boxes[i + 1] -- 5759
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5760
						goto __continue994 -- 5761
					end -- 5761
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5763
						goto __continue994 -- 5764
					end -- 5764
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5766
						goto __continue994 -- 5767
					end -- 5767
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5769
						ny = b.y0 - a.h -- 5770
						a.vy = 0 -- 5771
					end -- 5771
				end -- 5771
				::__continue994:: -- 5771
				i = i + 1 -- 5758
			end -- 5758
		end -- 5758
	end -- 5758
	a.y = ny -- 5775
end -- 5724
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5779
	if depth == nil then -- 5779
		depth = 0 -- 5779
	end -- 5779
	if crouchRise == nil then -- 5779
		crouchRise = 0 -- 5779
	end -- 5779
	local g = -9999 -- 5780
	local i = 0 -- 5781
	do -- 5781
		i = 0 -- 5782
		while i < #self.floors do -- 5782
			local f = self.floors[i + 1] -- 5783
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5784
				g = f.y1 -- 5785
			end -- 5785
			i = i + 1 -- 5782
		end -- 5782
	end -- 5782
	do -- 5782
		i = 0 -- 5788
		while i < #self.boxes do -- 5788
			do -- 5788
				local b = self.boxes[i + 1] -- 5789
				if b.broken == true or b.hidden == true or b.soft == true then -- 5790
					goto __continue1004 -- 5791
				end -- 5791
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5793
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5794
					g = b.y1 -- 5796
				end -- 5796
			end -- 5796
			::__continue1004:: -- 5796
			i = i + 1 -- 5788
		end -- 5788
	end -- 5788
	return g -- 5799
end -- 5779
function Play.prototype.updateCamera(self, dt) -- 5802
	local p = self.player -- 5803
	local tx = p.x + p.facing * 30 -- 5804
	local ty = p.y + CAM_LOOK_UP -- 5805
	local k = math.min(1, CAM_FOLLOW * dt) -- 5806
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5807
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5808
end -- 5802
function Play.prototype.clampCamera(self, w, h) -- 5812
	local room = self.room -- 5813
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5814
	local spanX = room.maxX - room.minX -- 5815
	if spanX <= halfW * 2 then -- 5816
		self.cam.x = (room.minX + room.maxX) / 2 -- 5817
	else -- 5817
		self.cam.x = math.max( -- 5819
			room.minX + halfW, -- 5819
			math.min(room.maxX - halfW, self.cam.x) -- 5819
		) -- 5819
	end -- 5819
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5822
	local spanY = room.height -- 5823
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5824
	if spanY <= halfH * 2 then -- 5825
		self.cam.y = camY -- 5826
	else -- 5826
		self.cam.y = math.max( -- 5828
			camY, -- 5828
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5828
		) -- 5828
	end -- 5828
end -- 5812
function Play.prototype.flashSet(self, text, t) -- 5832
	self.flash = text -- 5833
	self.flashT = t -- 5834
end -- 5832
function Play.prototype.statusText(self) -- 5838
	local p = self.player -- 5839
	local parts = {} -- 5840
	local who = self.childMode and "小满" or "周戍" -- 5841
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5842
	if self.room.key == "prologue" then -- 5844
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5845
		if self.phase == "prologue-wake" then -- 5846
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5847
		elseif self.phase == "prologue-shadow" then -- 5848
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5849
		elseif self.phase == "prologue-escape" then -- 5850
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5851
		elseif self.phase == "prologue-hide" then -- 5852
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5853
		elseif self.phase == "prologue-wait" then -- 5854
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5855
		elseif self.phase == "prologue-give" then -- 5856
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5857
		else -- 5857
			parts[#parts + 1] = "跟随" -- 5859
		end -- 5859
		if self.paused then -- 5861
			parts[#parts + 1] = "已暂停" -- 5862
		end -- 5862
		return table.concat(parts, " · ") -- 5864
	end -- 5864
	if self.room.key == "street" then -- 5866
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5867
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5868
		if self.paused then -- 5869
			parts[#parts + 1] = "已暂停" -- 5870
		end -- 5870
		return table.concat(parts, " · ") -- 5872
	end -- 5872
	if self.room.key == "gate" then -- 5874
		local ____temp_160 -- 5875
		if self.room.story == nil then -- 5875
			____temp_160 = nil -- 5875
		else -- 5875
			____temp_160 = self.room.story.gate -- 5875
		end -- 5875
		local g = ____temp_160 -- 5875
		if g ~= nil then -- 5876
			parts[#parts + 1] = self:gateLabel() -- 5877
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5878
				0, -- 5879
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5879
			))) .. " 秒" -- 5879
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5880
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5881
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5882
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5883
			if self.gateFailCount > 0 then -- 5884
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5885
			end -- 5885
			if self.flash ~= "" then -- 5887
				parts[#parts + 1] = self.flash -- 5888
			end -- 5888
		end -- 5888
		if self.paused then -- 5891
			parts[#parts + 1] = "已暂停" -- 5892
		end -- 5892
		return table.concat(parts, " · ") -- 5894
	end -- 5894
	if self.room.key == "forest" then -- 5896
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5897
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5898
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5899
		if self.caughtT > 0 then -- 5900
			parts[#parts + 1] = "复位中" -- 5901
		end -- 5901
		if self.paused then -- 5903
			parts[#parts + 1] = "已暂停" -- 5904
		end -- 5904
		return table.concat(parts, " · ") -- 5906
	end -- 5906
	if self.room.key == "tower" then -- 5908
		if self.phase == "tower-wait" then -- 5909
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5910
		elseif self.phase == "tower-knock" then -- 5911
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5912
		elseif self.phase == "tower-enter" then -- 5913
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5914
		elseif self.phase == "tower-desk" then -- 5915
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5916
		elseif self.phase == "tower-given" then -- 5917
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5918
		else -- 5918
			parts[#parts + 1] = "片尾" -- 5920
		end -- 5920
		if self.paused then -- 5922
			parts[#parts + 1] = "已暂停" -- 5923
		end -- 5923
		return table.concat(parts, " · ") -- 5925
	end -- 5925
	if self.room.key == "village" then -- 5927
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5928
		if self.hasBottle then -- 5929
			parts[#parts + 1] = "有瓶" -- 5930
		elseif self.bottleFly ~= nil then -- 5931
			parts[#parts + 1] = "瓶在飞" -- 5932
		else -- 5932
			parts[#parts + 1] = "空手" -- 5934
		end -- 5934
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5936
		if self.scavChase then -- 5937
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5938
		end -- 5938
		if self.passed then -- 5940
			parts[#parts + 1] = "已过通行线" -- 5941
		end -- 5941
		if self.paused then -- 5943
			parts[#parts + 1] = "已暂停" -- 5944
		end -- 5944
		return table.concat(parts, " · ") -- 5946
	end -- 5946
	local isChild = self.childMode -- 5949
	if isChild then -- 5950
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5951
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5952
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5953
	else -- 5953
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5955
		if p.rollT > 0 then -- 5956
			parts[#parts + 1] = "翻滚中" -- 5957
		end -- 5957
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5959
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5960
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5961
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5962
	end -- 5962
	if self.checkpoint >= 0 then -- 5964
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5965
	end -- 5965
	if self.paused then -- 5967
		parts[#parts + 1] = "已暂停" -- 5968
	end -- 5968
	return table.concat(parts, " · ") -- 5970
end -- 5838
function Play.prototype.aliveEnemies(self) -- 5974
	local n = 0 -- 5975
	local i = 0 -- 5976
	do -- 5976
		i = 0 -- 5977
		while i < #self.enemies do -- 5977
			if self.enemies[i + 1].alive then -- 5978
				n = n + 1 -- 5979
			end -- 5979
			i = i + 1 -- 5977
		end -- 5977
	end -- 5977
	return n -- 5982
end -- 5974
function Play.prototype.threatened(self) -- 5987
	do -- 5987
		local i = 0 -- 5988
		while i < #self.enemies do -- 5988
			local e = self.enemies[i + 1] -- 5989
			if e.alive and e.warnT > 0 then -- 5990
				return true -- 5991
			end -- 5991
			i = i + 1 -- 5988
		end -- 5988
	end -- 5988
	return false -- 5994
end -- 5987
function Play.prototype.gateSecondsLeft(self) -- 5997
	local ____temp_161 -- 5998
	if self.room.story == nil then -- 5998
		____temp_161 = nil -- 5998
	else -- 5998
		____temp_161 = self.room.story.gate -- 5998
	end -- 5998
	local g = ____temp_161 -- 5998
	if g == nil then -- 5999
		return 0 -- 6000
	end -- 6000
	return math.max( -- 6002
		0, -- 6002
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 6002
	) -- 6002
end -- 5997
function Play.prototype.gateLabel(self) -- 6005
	if self.phase == "gate-idle" then -- 6006
		return "待就位" -- 6007
	end -- 6007
	if self.phase == "gate-hold" then -- 6009
		return "守点中" -- 6010
	end -- 6010
	if self.phase == "gate-send" then -- 6012
		return "送别" -- 6013
	end -- 6013
	if self.phase == "gate-farewell" then -- 6015
		return "嘱咐 " .. tostring(self.phaseTick) -- 6016
	end -- 6016
	if self.phase == "gate-count" then -- 6018
		return "数数 " .. tostring(self.countTick) -- 6019
	end -- 6019
	return "她走" -- 6021
end -- 6005
function Play.prototype.dogLabel(self) -- 6025
	if self.dogState == "ear" then -- 6026
		return "转耳" -- 6027
	end -- 6027
	if self.dogState == "chase" then -- 6029
		return "追" -- 6030
	end -- 6030
	if self.dogState == "sniff" then -- 6032
		return "停" -- 6033
	end -- 6033
	if self.dogState == "back" then -- 6035
		return "回线" -- 6036
	end -- 6036
	return "巡逻" -- 6038
end -- 6025
function Play.prototype.doorXOf(self) -- 6041
	local ____temp_162 -- 6042
	if self.room.story == nil then -- 6042
		____temp_162 = nil -- 6042
	else -- 6042
		____temp_162 = self.room.story.tower -- 6042
	end -- 6042
	local t = ____temp_162 -- 6042
	return t == nil and 0 or t.doorX -- 6043
end -- 6041
function Play.prototype.scavLabel(self) -- 6047
	if self.scavState == "chase" then -- 6048
		return "追" -- 6049
	end -- 6049
	if self.scavState == "turn" then -- 6051
		return "转头" -- 6052
	end -- 6052
	if self.scavState == "walk" then -- 6054
		return "赶来" -- 6055
	end -- 6055
	if self.scavState == "stall" then -- 6057
		return "停住" -- 6058
	end -- 6058
	if self.scavState == "back" then -- 6060
		return "回位" -- 6061
	end -- 6061
	return "巡逻" -- 6063
end -- 6047
function Play.prototype.hintText(self) -- 6067
	if self.paused then -- 6068
		return "Esc 继续 · R 重置" -- 6069
	end -- 6069
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6073
		if self:threatened() then -- 6074
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6075
		end -- 6075
		if self.coverHug then -- 6077
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6078
		end -- 6078
		if self.coverNear then -- 6080
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6081
		end -- 6081
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6083
	end -- 6083
	if self.flash ~= "" then -- 6085
		return self.flash -- 6086
	end -- 6086
	if self.room.key == "prologue" then -- 6088
		if self.phase == "prologue-wake" then -- 6089
			return "父亲在门外唤 · 小满睁眼" -- 6090
		end -- 6090
		if self.phase == "prologue-shadow" then -- 6092
			return "墙上两道人影 · 碗滚到脚边" -- 6093
		end -- 6093
		if self.phase == "prologue-escape" then -- 6095
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6096
		end -- 6096
		if self.phase == "prologue-hide" then -- 6098
			return "柜门合上 · 屏住呼吸" -- 6099
		end -- 6099
		if self.phase == "prologue-wait" then -- 6101
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6102
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6103
		end -- 6103
		if self.phase == "prologue-give" then -- 6105
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6106
		end -- 6106
		return "她跟着你了 · 两人一起走到门口 680" -- 6108
	end -- 6108
	if self.room.key == "street" then -- 6110
		if self:aliveEnemies() > 0 then -- 6111
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6112
		end -- 6112
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6114
	end -- 6114
	if self.room.key == "gate" then -- 6116
		local ____temp_163 -- 6117
		if self.room.story == nil then -- 6117
			____temp_163 = nil -- 6117
		else -- 6117
			____temp_163 = self.room.story.gate -- 6117
		end -- 6117
		local g = ____temp_163 -- 6117
		if g ~= nil then -- 6118
			if self.phase == "gate-idle" then -- 6119
				if self.gateNeedConfirm then -- 6120
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6121
				end -- 6121
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6123
			end -- 6123
			if self.phase == "gate-hold" then -- 6125
				if self.coveredFlash > 0 then -- 6126
					return "掩体挡下了这一枪 · 别露头" -- 6127
				end -- 6127
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6129
			end -- 6129
			if self.phase == "gate-send" then -- 6131
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6132
			end -- 6132
			if self.phase == "gate-farewell" then -- 6134
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6135
			end -- 6135
			if self.phase == "gate-count" then -- 6137
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6138
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6139
				end -- 6139
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6141
			end -- 6141
			return "她自己走 · 跟着出城门 1120" -- 6143
		end -- 6143
	end -- 6143
	if self.room.key == "forest" then -- 6146
		if self.dogState == "chase" then -- 6147
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6148
		end -- 6148
		if self.dogState == "ear" then -- 6150
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6151
		end -- 6151
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6153
	end -- 6153
	if self.room.key == "tower" then -- 6155
		if self.phase == "tower-wait" then -- 6156
			return "走到门前 445 点一次 E 敲两下" -- 6157
		end -- 6157
		if self.phase == "tower-knock" then -- 6159
			return "敲两下 · 等门开" -- 6160
		end -- 6160
		if self.phase == "tower-given" then -- 6162
			return "递交针套和纸条 · 看登记簿最后一行" -- 6163
		end -- 6163
		return "片尾 · 点 E 再玩一次，回到序章" -- 6165
	end -- 6165
	if self.room.key == "village" then -- 6167
		if self.bottleFly ~= nil then -- 6168
			return "等瓶子落地 · 触地才发声" -- 6169
		end -- 6169
		if self.hasBottle then -- 6171
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6172
		end -- 6172
		if self.passed then -- 6174
			return "右侧暗渠口 · 蹲下向后墙走" -- 6175
		end -- 6175
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6177
	end -- 6177
	if self.room.key == "outside" then -- 6179
		if self.focusCart then -- 6180
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6181
		end -- 6181
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6183
	end -- 6183
	if self.escort.state == "frozen" then -- 6185
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6186
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6187
		end -- 6187
		return "小满吓住了 · 走过去，靠近再点 E" -- 6189
	end -- 6189
	if self.escort.state == "calming" then -- 6191
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6192
	end -- 6192
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6194
end -- 6067
__TS__SetDescriptor( -- 6067
	Play.prototype, -- 6067
	"paused", -- 6067
	{ -- 6067
		get = function(self) -- 6067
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
