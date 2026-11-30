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
function makeActor(room, index) -- 6162
	local sp = room.spawns -- 6163
	if index < 0 or index >= #sp then -- 6163
		return { -- 6165
			x = 0, -- 6165
			y = 0, -- 6165
			depth = 0, -- 6165
			depthSpeed = 0, -- 6165
			vx = 0, -- 6165
			vy = 0, -- 6165
			w = CHILD_W, -- 6165
			h = CHILD_H, -- 6165
			onGround = true, -- 6165
			facing = 1, -- 6165
			crouch = false, -- 6165
			rollT = 0, -- 6165
			covered = false, -- 6165
			alive = false -- 6165
		} -- 6165
	end -- 6165
	local s = sp[index + 1] -- 6167
	local child = s.h < SOLDIER_H -- 6168
	local ground = room.depth -- 6169
	local depth = ground == nil and 0 or math.max( -- 6170
		ground.min, -- 6170
		math.min(ground.max, s.depth or 0) -- 6170
	) -- 6170
	return { -- 6171
		x = s.x, -- 6172
		y = s.y, -- 6172
		depth = depth, -- 6172
		depthSpeed = 0, -- 6172
		vx = 0, -- 6172
		vy = 0, -- 6172
		w = child and CHILD_W or SOLDIER_W, -- 6173
		h = child and CHILD_H or SOLDIER_H, -- 6174
		onGround = true, -- 6175
		facing = 1, -- 6175
		crouch = false, -- 6175
		rollT = 0, -- 6175
		covered = false, -- 6175
		alive = true -- 6175
	} -- 6175
end -- 6175
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6180
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6181
end -- 6180
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6188
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6189
end -- 6188
function rayInterval(origin, direction, min, max) -- 6196
	if direction == 0 then -- 6196
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6198
	end -- 6198
	local a = (min - origin) / direction -- 6200
	local b = (max - origin) / direction -- 6201
	return { -- 6202
		min = math.min(a, b), -- 6202
		max = math.max(a, b) -- 6202
	} -- 6202
end -- 6202
function hitBox(ray, box) -- 6206
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6207
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6208
	local enter = math.max(0, x.min, y.min) -- 6209
	local leave = math.min(99999, x.max, y.max) -- 6210
	if box.depth ~= nil then -- 6210
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6212
		enter = math.max(enter, depth.min) -- 6213
		leave = math.min(leave, depth.max) -- 6214
	end -- 6214
	return leave >= enter and enter or -1 -- 6216
end -- 6216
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
function Play.prototype.____constructor(self, room, resume, run) -- 682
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
	self.reloadT = 0 -- 576
	self.objectiveDone = false -- 580
	self.hint = "" -- 582
	self.roomStartTick = 0 -- 584
	self.cartHitT = 0 -- 586
	self.cartExposed = false -- 587
	self.storyRoute = "" -- 591
	self.storySettled = false -- 593
	self.hpAtGate = -1 -- 595
	self.maxHpAtGate = -1 -- 596
	self.handTicks = 0 -- 598
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 600
	self.handArmed = false -- 602
	self.handDone = false -- 604
	self.lineSaid = false -- 605
	self.tied = false -- 607
	self.pathDone = false -- 609
	self.carryOn = false -- 611
	self.escortDone = false -- 613
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 617
	self.escapeRemaining = 0 -- 619
	self.escapeRetryCount = 0 -- 621
	self.introTick = 0 -- 623
	self.reloadOpen = false -- 627
	self.reloadAnswerTicks = 0 -- 629
	self.reloadWorldTicks = 0 -- 631
	self.reloadPath = {RELOAD_START} -- 633
	self.reloadPendingEffect = "" -- 635
	self.reloadTryCount = 0 -- 637
	self.talentModalActive = false -- 640
	self.useEscortDeathSummary = false -- 641
	self.escortFailed = false -- 642
	self.escortFailedTicks = 0 -- 643
	self.escortSummary = nil -- 644
	self.fieldWedgeSeq = 0 -- 652
	self.coyoteT = 0 -- 655
	self.jumpBufT = 0 -- 656
	self.bufferedJumpReleased = false -- 657
	self.playerJumped = false -- 658
	self.jumpCutActive = false -- 659
	self.isPaused = false -- 661
	self.ticks = 0 -- 668
	self.view = {zoom = 1, ox = 0, oy = 0} -- 670
	self.ox = 0 -- 672
	self.aimX = 0 -- 674
	self.aimY = 0 -- 675
	self.viewW = 0 -- 677
	self.viewH = 0 -- 678
	self.ox = room.originX -- 684
	self.room = withOrigin(room) -- 685
	local wr = self.room -- 686
	self.run = run or createRun() -- 687
	self.inventory = self.run.inventory -- 688
	self.archive = self.run.archive -- 689
	local story = self.run.story -- 690
	local savedEq = story.equippedWeapon -- 691
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 691
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 693
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 693
		self.equippedWeapon = savedEq -- 695
	else -- 695
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 697
	end -- 697
	self.isCampaign = wr.campaign ~= nil -- 699
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 700
	self:buildWorld() -- 701
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 704
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 706
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 707
	local soloRoom = wr.key == "museum" -- 709
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 710
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 711
	self.player = makeActor(wr, playerIdx) -- 712
	self.partner = makeActor(wr, partnerIdx) -- 713
	self.phase = phaseOf(wr.key) -- 714
	if soloRoom then -- 714
		local mp = self.archive.museumPhase -- 717
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 718
	end -- 718
	if wr.story ~= nil then -- 718
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 724
	end -- 724
	self.cam.x = self.player.x -- 726
	self.cam.y = self.player.y + CAM_LOOK_UP -- 727
	self.cartAxle = wr.cart.startX -- 728
	self.escort = __TS__New( -- 729
		Escort, -- 729
		safeAnchorX(wr.marks) -- 729
	) -- 729
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 730
	if self.isCampaign then -- 730
		self:setupCampaign() -- 732
	else -- 732
		self:buildEnemies() -- 734
	end -- 734
	if resume ~= nil and resume.checkpoint > 0 then -- 734
		self.checkpoint = resume.checkpoint -- 738
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 738
			self.cartAxle = self.room.cart.endX -- 740
			self.cartDocked = true -- 741
			self.player.x = self.ox + 380 -- 744
			self.player.y = 0 -- 745
			self.player.vy = 0 -- 746
			self.player.onGround = true -- 747
			self.cam.x = self.player.x -- 748
			self.cam.y = self.player.y + CAM_LOOK_UP -- 749
		end -- 749
	end -- 749
	self:restoreStory() -- 752
end -- 682
function Play.prototype.towerEndReady(self) -- 547
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 548
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 549
end -- 547
function Play.prototype.recipeViews(self) -- 765
	local out = {} -- 766
	local i = 0 -- 767
	do -- 767
		i = 0 -- 768
		while i < #CRAFT_RECIPES do -- 768
			local r = CRAFT_RECIPES[i + 1] -- 769
			local cost = {} -- 770
			if r.cost.wood ~= nil then -- 770
				cost.wood = r.cost.wood -- 772
			end -- 772
			if r.cost.bell ~= nil then -- 772
				cost.bell = r.cost.bell -- 775
			end -- 775
			out[#out + 1] = { -- 777
				id = r.id, -- 778
				name = r.name, -- 779
				desc = r.desc, -- 780
				enhancedEffect = r.enhancedEffect, -- 781
				cost = cost, -- 782
				crafted = self.run.story.craftedWeapon == r.id -- 783
			} -- 783
			i = i + 1 -- 768
		end -- 768
	end -- 768
	if self.archive.artifactOwned then -- 768
		out[#out + 1] = { -- 788
			id = ARTIFACT_WEAPON_ID, -- 789
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 790
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 791
			enhancedEffect = "light", -- 792
			cost = {}, -- 793
			crafted = true -- 794
		} -- 794
	end -- 794
	return out -- 797
end -- 765
function Play.prototype.syncCraftBench(self) -- 801
	local view = self.craftBench -- 802
	local inv = self.run.inventory -- 803
	view.inventory = { -- 804
		wood = inv.wood, -- 804
		bell = inv.bell, -- 804
		scrap = inv.scrap, -- 804
		wedge = inv.wedge, -- 804
		ammo = inv.ammo -- 804
	} -- 804
	view.recipes = self:recipeViews() -- 805
	view.equippedWeapon = self.equippedWeapon -- 806
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 807
	if view.justCraftedTimer > 0 then -- 807
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 809
	end -- 809
end -- 801
function Play.prototype.inCraftBenchReach(self) -- 813
	local x = self.player.x - self.room.minX -- 814
	return self.room.key == "escort3" and not self.craftBench.active and x >= 472 and x <= 710 and self.player.y < 60 -- 815
end -- 813
function Play.prototype.openCraftBench(self) -- 819
	if self.room.key ~= "escort3" or self.craftBench.active then -- 819
		return -- 821
	end -- 821
	self.jumpBufT = 0 -- 823
	self.craftBench.active = true -- 824
	self.carryOn = false -- 825
	self.run.story.carry = false -- 826
	self.player.vx = 0 -- 827
	self.player.vy = 0 -- 828
	self.craftBench.justCraftedTimer = 0 -- 829
	self:syncCraftBench() -- 830
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 831
	self:log("开工台") -- 832
	self:emit( -- 833
		"benchOpen", -- 833
		{ -- 833
			recipes = __TS__ArrayMap( -- 834
				self.craftBench.recipes, -- 834
				function(____, r) return r.id end -- 834
			), -- 834
			inventory = self.craftBench.inventory, -- 835
			carry = self.carryOn -- 836
		} -- 836
	) -- 836
end -- 819
function Play.prototype.closeCraftBench(self) -- 841
	if not self.craftBench.active then -- 841
		return -- 843
	end -- 843
	self.craftBench.active = false -- 845
	self.craftBench.justCraftedTimer = 0 -- 846
	self.carryOn = true -- 847
	self.run.story.carry = true -- 848
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 849
	self:log("离站背起") -- 850
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 851
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 851
		self:triggerDeferredEscort3Draft() -- 853
	end -- 853
end -- 841
function Play.prototype.triggerDeferredEscort3Draft(self) -- 858
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 858
		return false -- 860
	end -- 860
	if self.run.story.talents == nil then -- 860
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 863
	end -- 863
	local st = self.run.story.talents -- 865
	if not st.deferred and st.room == "escort3" then -- 865
		return false -- 867
	end -- 867
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 869
	if self.useEscortDeathSummary and #st.offers > 0 then -- 869
		self.jumpBufT = 0 -- 871
		self.talentModalActive = true -- 872
	end -- 872
	self.sessionDirty = true -- 874
	return #st.offers > 0 -- 875
end -- 858
function Play.prototype.openTalentDraft(self) -- 879
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 879
		self.jumpBufT = 0 -- 881
		self.talentModalActive = true -- 882
	end -- 882
end -- 879
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 890
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 890
		return false -- 892
	end -- 892
	local recipe = findRecipe(recipeId) -- 894
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 894
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 896
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 897
		return false -- 898
	end -- 898
	local missing = missingMaterials(self.run.inventory, recipe) -- 900
	if #missing > 0 then -- 900
		self:flashSet( -- 902
			"缺料 · " .. table.concat(missing, " / "), -- 902
			1.6 -- 902
		) -- 902
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 903
		return false -- 904
	end -- 904
	payMaterials(self.run.inventory, recipe) -- 906
	self.handledCraftRequests[requestId] = true -- 907
	self.run.story.craftedWeapon = recipe.id -- 908
	self.run.story.equippedWeapon = recipe.id -- 909
	self.equippedWeapon = recipe.id -- 910
	self.sessionDirty = true -- 911
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 912
	self.craftBench.firstCraftDone = true -- 913
	self:syncCraftBench() -- 914
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 915
	self:log("改制 " .. recipe.id) -- 916
	self:emit("benchCraft", { -- 917
		recipeId = recipe.id, -- 918
		weapon = recipe.id, -- 919
		effect = recipe.enhancedEffect, -- 920
		wood = self.run.inventory.wood, -- 921
		bell = self.run.inventory.bell -- 922
	}) -- 922
	return true -- 924
end -- 890
function Play.prototype.equipWeapon(self, weaponId) -- 928
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 929
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 929
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 931
		return false -- 932
	end -- 932
	self.equippedWeapon = weaponId -- 934
	self.run.story.equippedWeapon = weaponId -- 935
	self.sessionDirty = true -- 936
	self:syncCraftBench() -- 937
	self:flashSet( -- 938
		"已装备 " .. weaponNameOf(weaponId), -- 938
		1 -- 938
	) -- 938
	self:emit("benchEquip", {weapon = weaponId}) -- 939
	return true -- 940
end -- 928
function Play.prototype.toggleArtifactWeapon(self) -- 944
	if not self.archive.artifactOwned or self.childMode then -- 944
		return false -- 946
	end -- 946
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 946
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 949
		return self:equipWeapon(fallback) -- 950
	end -- 950
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 952
end -- 944
function Play.prototype.exportSession(self) -- 956
	self:syncStory() -- 957
	local story = self.run.story -- 958
	local inv = self.run.inventory -- 959
	local taken = {} -- 960
	for k in pairs(self.run.taken) do -- 961
		if self.run.taken[k] == true then -- 961
			taken[#taken + 1] = k -- 963
		end -- 963
	end -- 963
	local segments = {} -- 966
	for k in pairs(story.segments) do -- 967
		if story.segments[k] == true then -- 967
			segments[#segments + 1] = k -- 969
		end -- 969
	end -- 969
	local props = {} -- 972
	for k in pairs(self.run.props) do -- 973
		local st = self.run.props[k] -- 974
		if st ~= nil then -- 974
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 976
		end -- 976
	end -- 976
	local talentRanks = {} -- 985
	if story.talents ~= nil then -- 985
		local ti = 0 -- 987
		do -- 987
			ti = 0 -- 988
			while ti < #ALL_TALENTS do -- 988
				local tid = ALL_TALENTS[ti + 1] -- 989
				local rk = story.talents.ranks[tid] or 0 -- 990
				if rk > 0 then -- 990
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 992
				end -- 992
				ti = ti + 1 -- 988
			end -- 988
		end -- 988
	end -- 988
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 998
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 999
	local ____self_run_seed_6 = self.run.seed -- 1000
	local ____story_route_7 = story.route -- 1001
	local ____story_hp_8 = story.hp -- 1002
	local ____story_maxHp_9 = story.maxHp -- 1003
	local ____story_hpAtGate_10 = story.hpAtGate -- 1004
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1005
	local ____story_settled_12 = story.settled -- 1006
	local ____self_phase_13 = self.phase -- 1007
	local ____story_countTick_14 = story.countTick -- 1008
	local ____story_phaseTick_15 = story.phaseTick -- 1009
	local ____story_handTicks_16 = story.handTicks -- 1010
	local ____story_handDone_17 = story.handDone -- 1011
	local ____story_lineSaid_18 = story.lineSaid -- 1012
	local ____story_tied_19 = story.tied -- 1013
	local ____story_carry_20 = story.carry -- 1014
	local ____story_escortDone_21 = story.escortDone -- 1015
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1016
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1017
	local ____inv_wood_24 = inv.wood -- 1018
	local ____inv_bell_25 = inv.bell -- 1019
	local ____inv_scrap_26 = inv.scrap -- 1020
	local ____inv_wedge_27 = inv.wedge -- 1021
	local ____inv_ammo_28 = inv.ammo -- 1022
	local ____inv_shield_29 = inv.shield -- 1023
	local ____inv_pass_30 = inv.pass -- 1024
	local ____inv_quickbelt_31 = inv.quickbelt -- 1025
	local ____taken_32 = taken -- 1026
	local ____segments_33 = segments -- 1027
	local ____self_cartAxle_34 = self.cartAxle -- 1028
	local ____self_cartDocked_35 = self.cartDocked -- 1029
	local ____self_run_route_36 = self.run.route -- 1030
	local ____self_run_joined_37 = self.run.joined -- 1031
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1032
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1033
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1034
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1035
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1036
	local ____talentRanks_43 = talentRanks -- 1037
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1038
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1039
	local ____temp_0 -- 1040
	if story.talents ~= nil then -- 1040
		____temp_0 = story.talents.deferred -- 1040
	else -- 1040
		____temp_0 = false -- 1040
	end -- 1040
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1041
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1042
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1043
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1044
	local ____props_50 = props -- 1045
	local ____table_escortFailed_1 -- 1046
	if self.escortFailed then -- 1046
		____table_escortFailed_1 = nil -- 1046
	else -- 1046
		____table_escortFailed_1 = self.player.x -- 1046
	end -- 1046
	local ____table_escortFailed_2 -- 1047
	if self.escortFailed then -- 1047
		____table_escortFailed_2 = nil -- 1047
	else -- 1047
		____table_escortFailed_2 = self.player.y -- 1047
	end -- 1047
	local ____table_escortFailed_3 -- 1048
	if self.escortFailed then -- 1048
		____table_escortFailed_3 = nil -- 1048
	else -- 1048
		____table_escortFailed_3 = self.player.depth -- 1048
	end -- 1048
	return { -- 996
		roomKey = ____temp_4, -- 998
		checkpoint = ____temp_5, -- 999
		seed = ____self_run_seed_6, -- 1000
		route = ____story_route_7, -- 1001
		hp = ____story_hp_8, -- 1002
		maxHp = ____story_maxHp_9, -- 1003
		hpAtGate = ____story_hpAtGate_10, -- 1004
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1005
		settled = ____story_settled_12, -- 1006
		phase = ____self_phase_13, -- 1007
		countTick = ____story_countTick_14, -- 1008
		phaseTick = ____story_phaseTick_15, -- 1009
		handTicks = ____story_handTicks_16, -- 1010
		handDone = ____story_handDone_17, -- 1011
		lineSaid = ____story_lineSaid_18, -- 1012
		tied = ____story_tied_19, -- 1013
		carry = ____story_carry_20, -- 1014
		escortDone = ____story_escortDone_21, -- 1015
		craftedWeapon = ____story_craftedWeapon_22, -- 1016
		equippedWeapon = ____self_equippedWeapon_23, -- 1017
		wood = ____inv_wood_24, -- 1018
		bell = ____inv_bell_25, -- 1019
		scrap = ____inv_scrap_26, -- 1020
		wedge = ____inv_wedge_27, -- 1021
		ammo = ____inv_ammo_28, -- 1022
		shield = ____inv_shield_29, -- 1023
		pass = ____inv_pass_30, -- 1024
		quickbelt = ____inv_quickbelt_31, -- 1025
		taken = ____taken_32, -- 1026
		segments = ____segments_33, -- 1027
		cartAxle = ____self_cartAxle_34, -- 1028
		cartDocked = ____self_cartDocked_35, -- 1029
		campaignRoute = ____self_run_route_36, -- 1030
		joined = ____self_run_joined_37, -- 1031
		c1Latch = ____self_run_c1Latch_38, -- 1032
		c2Latch = ____self_run_c2Latch_39, -- 1033
		talentSeed = ____temp_40, -- 1034
		talentRoom = ____temp_41, -- 1035
		talentOffers = ____temp_42, -- 1036
		talentRanks = ____talentRanks_43, -- 1037
		escortAttempt = ____temp_44, -- 1038
		escortVariant = ____temp_45, -- 1039
		talentDeferred = ____temp_0, -- 1040
		talentVitality = ____temp_46, -- 1041
		talentReload = ____temp_47, -- 1042
		talentGuard = ____temp_48, -- 1043
		talentCraft = ____temp_49, -- 1044
		props = ____props_50, -- 1045
		playerX = ____table_escortFailed_1, -- 1046
		playerY = ____table_escortFailed_2, -- 1047
		playerDepth = ____table_escortFailed_3, -- 1048
		gateTick = self.gateTick, -- 1049
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1050
			self.enemies, -- 1050
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1050
		) or nil, -- 1050
		gateInvuln = self.room.key == "gate" and self.invulnT or 0, -- 1052
		gateFailCount = self.gateFailCount, -- 1053
		gateNeedConfirm = self.gateNeedConfirm, -- 1054
		hasBottle = self.hasBottle, -- 1055
		villagePassed = self.passed -- 1056
	} -- 1056
end -- 956
function Play.prototype.submitFeIntent(self, intent) -- 1064
	local kind = intent == nil and "" or intent.kind -- 1065
	if kind == "gateReunionHold" then -- 1065
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1065
			return false -- 1068
		end -- 1068
		local holding = intent.holding == true -- 1070
		self.intentGateReunionHold = holding -- 1071
		if not holding and self.phase == "gate-wait" then -- 1071
			if self.handTicks > 0 then -- 1071
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1074
			end -- 1074
			self.handTicks = 0 -- 1076
			self.handArmed = true -- 1077
		end -- 1077
		return true -- 1079
	end -- 1079
	if kind == "reloadOpen" then -- 1079
		local camp = self.room.campaign -- 1082
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1082
			return false -- 1084
		end -- 1084
		self:beginReload() -- 1086
		return self.reloadOpen -- 1087
	end -- 1087
	if kind == "reloadPathPreview" then -- 1087
		local path = intent.path -- 1090
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1091
	end -- 1091
	if kind == "reloadTapNode" then -- 1091
		local node = intent.node -- 1094
		if type(node) == "number" then -- 1094
			self:reloadTapNode(node) -- 1096
			return true -- 1097
		end -- 1097
		return false -- 1099
	end -- 1099
	if kind == "reloadPathCommit" then -- 1099
		local path = intent.path -- 1102
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1102
			local list = path -- 1104
			local i = 0 -- 1105
			do -- 1105
				i = 0 -- 1106
				while i < #list do -- 1106
					do -- 1106
						if i == 0 and list[i + 1] == RELOAD_START then -- 1106
							goto __continue87 -- 1108
						end -- 1108
						self:reloadTapNode(list[i + 1]) -- 1110
					end -- 1110
					::__continue87:: -- 1110
					i = i + 1 -- 1106
				end -- 1106
			end -- 1106
			return true -- 1112
		end -- 1112
		return false -- 1114
	end -- 1114
	if kind == "reloadCancel" then -- 1114
		self:closeReloadPuzzle() -- 1117
		return true -- 1118
	end -- 1118
	if kind == "craftSubmit" then -- 1118
		local recipeId = intent.recipeId -- 1121
		local requestId = intent.requestId -- 1122
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1122
			return self:craftAtBench(recipeId, requestId) -- 1124
		end -- 1124
		return false -- 1126
	end -- 1126
	if kind == "craftEquip" then -- 1126
		local weaponId = intent.weaponId -- 1129
		if type(weaponId) == "string" then -- 1129
			return self:equipWeapon(weaponId) -- 1131
		end -- 1131
		return false -- 1133
	end -- 1133
	if kind == "craftClose" then -- 1133
		self:closeCraftBench() -- 1136
		return true -- 1137
	end -- 1137
	if kind == "chooseTalent" then -- 1137
		local slot = intent.slot -- 1140
		if type(slot) == "number" then -- 1140
			return self:chooseTalent(slot) -- 1142
		end -- 1142
		return false -- 1144
	end -- 1144
	if kind == "wellPick" then -- 1144
		return self:pickWell() -- 1147
	end -- 1147
	if kind == "museumInteract" then -- 1147
		local target = type(intent.target) == "string" and intent.target or "" -- 1150
		if target == "well_pickup" or target == "well" then -- 1150
			return self:pickWell() -- 1152
		end -- 1152
		if self.room.key ~= "museum" then -- 1152
			return false -- 1155
		end -- 1155
		return self:triggerMuseumIntent(target) -- 1157
	end -- 1157
	return false -- 1159
end -- 1064
function Play.prototype.triggerMuseumIntent(self, target) -- 1163
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1164
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1167
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1168
	if self.phase == "museum-cabinet" then -- 1168
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1168
			self.pendingMuseumIntentTarget = "cabinet" -- 1171
			return true -- 1172
		end -- 1172
	end -- 1172
	if self.phase == "museum-hall" then -- 1172
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1172
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1177
			return true -- 1178
		end -- 1178
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1178
			self.pendingMuseumIntentTarget = "hall" -- 1181
			return true -- 1182
		end -- 1182
	end -- 1182
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1182
		self.pendingMuseumIntentTarget = "lamp" -- 1188
		return true -- 1189
	end -- 1189
	if self.phase == "museum-return" then -- 1189
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1189
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1194
			return true -- 1195
		end -- 1195
	end -- 1195
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1195
		self.pendingMuseumIntentTarget = "done" -- 1199
		return true -- 1200
	end -- 1200
	return false -- 1202
end -- 1163
function Play.prototype.captureCheckpoint(self, id) -- 1206
	local inv = self.run.inventory -- 1207
	self.checkpointSnap = { -- 1208
		id = id, -- 1209
		wood = inv.wood, -- 1210
		bell = inv.bell, -- 1211
		scrap = inv.scrap, -- 1212
		wedge = inv.wedge, -- 1213
		ammo = inv.ammo, -- 1214
		shield = inv.shield, -- 1215
		pass = inv.pass, -- 1216
		quickbelt = inv.quickbelt, -- 1217
		crafted = self.run.story.craftedWeapon, -- 1218
		equipped = self.equippedWeapon, -- 1219
		carry = self.carryOn -- 1220
	} -- 1220
	self.run.story.cp = self.checkpointSnap -- 1222
end -- 1206
function Play.prototype.applyCheckpointSnap(self, id) -- 1226
	local snap = self.run.story.cp -- 1227
	if snap == nil or snap.id ~= id then -- 1227
		return false -- 1229
	end -- 1229
	self.checkpointSnap = snap -- 1231
	local inv = self.run.inventory -- 1232
	inv.wood = snap.wood -- 1233
	inv.bell = snap.bell -- 1234
	inv.scrap = snap.scrap -- 1235
	inv.wedge = snap.wedge -- 1236
	inv.ammo = snap.ammo -- 1237
	inv.shield = snap.shield -- 1238
	inv.pass = snap.pass -- 1239
	inv.quickbelt = snap.quickbelt -- 1240
	self.run.story.craftedWeapon = snap.crafted -- 1241
	self.equippedWeapon = snap.equipped -- 1242
	self.run.story.equippedWeapon = snap.equipped -- 1243
	self.carryOn = snap.carry -- 1244
	self.run.story.carry = snap.carry -- 1245
	self.craftBench.active = false -- 1246
	self:syncCraftBench() -- 1247
	return true -- 1248
end -- 1226
function Play.prototype.restoreStory(self) -- 1251
	local story = self.run.story -- 1252
	if story == nil then -- 1252
		return -- 1254
	end -- 1254
	if story.maxHp > 0 then -- 1254
		self.maxHp = story.maxHp -- 1257
		self.hp = math.max( -- 1258
			1, -- 1258
			math.min(story.hp, story.maxHp) -- 1258
		) -- 1258
	end -- 1258
	self.storyRoute = story.route -- 1260
	self.storySettled = story.settled -- 1261
	self.hpAtGate = story.hpAtGate -- 1262
	self.maxHpAtGate = story.maxHpAtGate -- 1263
	self.handDone = story.handDone -- 1264
	self.lineSaid = story.lineSaid -- 1265
	self.tied = story.handDone -- 1266
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1267
	self.museumReturn = story.museumReturn -- 1268
	story.museumReturn = false -- 1269
	self.escortDone = story.escortDone -- 1270
	self:syncCraftBench() -- 1271
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1271
		self.cartAxle = self.room.cart.endX -- 1273
		self.cartDocked = true -- 1274
	end -- 1274
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1276
	self.waterSeen = story.segments.water_lantern == true -- 1278
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1278
		self:applyCheckpointSnap(self.checkpoint) -- 1281
	end -- 1281
	if self.room.key == "gatepath" and self.carryOn then -- 1281
		self.phase = "gatepath-carry" -- 1285
		self.pathDone = true -- 1286
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1287
	end -- 1287
	if self.room.key == "tower" and story.route == "soldier" then -- 1287
		self.carryOn = false -- 1291
		self.run.story.carry = false -- 1292
		self.player.w = SOLDIER_W -- 1293
		self.player.h = SOLDIER_H -- 1294
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1295
		self.partner = { -- 1296
			x = math.max(self.ox + 408, self.player.x - 24), -- 1297
			y = 0, -- 1298
			depth = 0, -- 1299
			depthSpeed = 0, -- 1300
			vx = 0, -- 1301
			vy = 0, -- 1302
			w = CHILD_W, -- 1303
			h = CHILD_H, -- 1304
			onGround = true, -- 1305
			facing = 1, -- 1306
			crouch = false, -- 1307
			rollT = 0, -- 1308
			covered = false, -- 1309
			alive = true -- 1310
		} -- 1310
	end -- 1310
	if self.room.key == "tower" then -- 1310
		if story.segments.tower_door == true then -- 1310
			self:openTowerDoor() -- 1316
		end -- 1316
		self.towerHanded = story.segments.tower_handover == true -- 1318
		self.deskHold = 0 -- 1319
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1319
			self.phase = story.phase -- 1321
			self.phaseTick = story.phaseTick -- 1322
			if story.phase == "tower-knock" then -- 1322
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1324
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1324
				self:writeTowerNames() -- 1326
			end -- 1326
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1326
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1329
				self.player.y = 0 -- 1330
				if story.route == "soldier" and self.partner.alive then -- 1330
					self.partner.x = self.player.x - 28 -- 1332
					self.partner.y = 0 -- 1333
					self.partner.facing = 1 -- 1334
				end -- 1334
			end -- 1334
		end -- 1334
	end -- 1334
	if self.room.key == "prologue" then -- 1334
		local ph = story.phase -- 1341
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1341
			self.phase = ph -- 1343
			self.phaseTick = story.phaseTick -- 1344
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1345
			self.player.y = 0 -- 1346
			self.player.depth = 0 -- 1347
			self.player.vx = 0 -- 1348
			self.partner.x = self.ox + 300 -- 1349
			self.partner.y = 0 -- 1350
			self.partner.depth = 0 -- 1351
			self.partner.vx = 0 -- 1352
			self.partner.alive = true -- 1353
			if ph == "prologue-follow" then -- 1353
				self.partner.crouch = false -- 1355
				self.partner.h = CHILD_H -- 1356
			else -- 1356
				self.partner.crouch = true -- 1358
				self.partner.h = CHILD_CROUCH_H -- 1359
			end -- 1359
			self.cam.x = self.player.x -- 1361
		end -- 1361
		return -- 1363
	end -- 1363
	if self.room.key ~= "gate" then -- 1363
		return -- 1366
	end -- 1366
	local ____temp_51 -- 1368
	if self.room.story == nil then -- 1368
		____temp_51 = nil -- 1368
	else -- 1368
		____temp_51 = self.room.story.gate -- 1368
	end -- 1368
	local g = ____temp_51 -- 1368
	if g == nil then -- 1368
		return -- 1370
	end -- 1370
	if story.phase == "gate-send" then -- 1370
		self.phase = "gate-send" -- 1374
		self.gateTick = g.holdTicks -- 1375
		self.gateSpawned = #GATE_WAVE_MARKS -- 1376
		self.enemies = {} -- 1377
		self.player.x = self.ox + g.doorX - 40 -- 1378
		self.player.y = 0 -- 1379
		self.player.depth = 0 -- 1380
		self.player.vx = 0 -- 1381
		self.player.vy = 0 -- 1382
		self.player.onGround = true -- 1383
		self.partner.x = self.ox + g.waitX -- 1384
		self.partner.y = 0 -- 1385
		self.partner.depth = 0 -- 1386
		self.partner.alive = true -- 1387
		self.cam.x = self.player.x -- 1388
		self.handTicks = 0 -- 1389
		self.handArmed = false -- 1390
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1391
		return -- 1392
	end -- 1392
	if not story.settled then -- 1392
		return -- 1395
	end -- 1395
	self.gateTick = g.holdTicks -- 1398
	self.gateSpawned = #GATE_WAVE_MARKS -- 1399
	self.enemies = {} -- 1400
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1400
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1402
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1403
		self:swapToChild(g.doorX + 30) -- 1404
		self.countPrevMove = 0 -- 1405
		self.countArmed = false -- 1406
		return -- 1407
	end -- 1407
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1407
		self.phase = story.phase -- 1410
		self.countTick = ____exports.GATE_COUNT_END -- 1411
		self.phaseTick = story.phaseTick -- 1412
		self:swapToChild(g.doorX + 30) -- 1413
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1414
			0, -- 1414
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1414
		) -- 1414
		self.handArmed = false -- 1415
	end -- 1415
end -- 1251
function Play.prototype.buildWorld(self) -- 1420
	local room = self.room -- 1421
	self.boxes = {} -- 1422
	self.floors = {} -- 1423
	local i = 0 -- 1424
	do -- 1424
		i = 0 -- 1425
		while i < #room.floors do -- 1425
			local f = room.floors[i + 1] -- 1426
			local ____self_floors_52 = self.floors -- 1426
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1427
			i = i + 1 -- 1425
		end -- 1425
	end -- 1425
	do -- 1425
		i = 0 -- 1429
		while i < #room.solids do -- 1429
			local s = room.solids[i + 1] -- 1430
			if not s.decorative then -- 1430
				local ____self_boxes_64 = self.boxes -- 1436
				local ____s_x_55 = s.x -- 1437
				local ____temp_56 = s.x + s.w -- 1437
				local ____s_y_57 = s.y -- 1437
				local ____temp_58 = s.y + s.h -- 1437
				local ____temp_53 -- 1438
				if room.depth == nil then -- 1438
					____temp_53 = nil -- 1438
				else -- 1438
					____temp_53 = s.depth -- 1438
				end -- 1438
				local ____temp_59 = s.passable == true -- 1439
				local ____s_label_60 = s.label -- 1439
				local ____s_id_61 = s.id -- 1440
				local ____temp_62 = s.soft == true -- 1440
				local ____temp_63 = s.hidden == true -- 1440
				local ____temp_54 -- 1441
				if s.breakable == nil then -- 1441
					____temp_54 = nil -- 1441
				else -- 1441
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1441
				end -- 1441
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1436
					x0 = ____s_x_55, -- 1437
					x1 = ____temp_56, -- 1437
					y0 = ____s_y_57, -- 1437
					y1 = ____temp_58, -- 1437
					depth = ____temp_53, -- 1438
					passable = ____temp_59, -- 1439
					label = ____s_label_60, -- 1439
					id = ____s_id_61, -- 1440
					soft = ____temp_62, -- 1440
					hidden = ____temp_63, -- 1440
					breakable = ____temp_54, -- 1441
					interact = s.interact -- 1442
				} -- 1442
			end -- 1442
			i = i + 1 -- 1429
		end -- 1429
	end -- 1429
	local arch = room.arch -- 1446
	if arch.h > 0 then -- 1446
		local bottom = arch.y + arch.h -- 1448
		local ____self_boxes_65 = self.boxes -- 1448
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1449
			x0 = arch.x0, -- 1449
			x1 = arch.x1, -- 1449
			y0 = bottom, -- 1449
			y1 = bottom + (arch.thickness or 1), -- 1449
			depth = room.depth, -- 1450
			label = arch.label -- 1450
		} -- 1450
	end -- 1450
	do -- 1450
		i = 0 -- 1452
		while i < #room.stairs do -- 1452
			local st = room.stairs[i + 1] -- 1453
			local n = st.steps + 1 -- 1454
			local stepW = (st.x1 - st.x0) / n -- 1455
			local k = 0 -- 1456
			do -- 1456
				k = 0 -- 1457
				while k < n do -- 1457
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1458
					local x0 = st.x0 + stepW * k -- 1459
					local ____self_boxes_69 = self.boxes -- 1462
					local ____temp_67 = x0 + stepW -- 1463
					local ____temp_68 = -8 -- 1463
					local ____temp_66 -- 1464
					if room.depth == nil then -- 1464
						____temp_66 = nil -- 1464
					else -- 1464
						____temp_66 = st.depth -- 1464
					end -- 1464
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1462
						x0 = x0, -- 1463
						x1 = ____temp_67, -- 1463
						y0 = ____temp_68, -- 1463
						y1 = y, -- 1463
						depth = ____temp_66, -- 1464
						passable = true, -- 1465
						crouchStep = st.crouchStep -- 1465
					} -- 1465
					k = k + 1 -- 1457
				end -- 1457
			end -- 1457
			i = i + 1 -- 1452
		end -- 1452
	end -- 1452
end -- 1420
function Play.prototype.setupCampaign(self) -- 1475
	local wr = self.room -- 1476
	local c = wr.campaign -- 1477
	if c == nil then -- 1477
		return -- 1479
	end -- 1479
	self.roomStartTick = self.run.ticks -- 1481
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1482
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1482
		self.run.joined = true -- 1486
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1486
		local ____self_run_74 = self.run -- 1489
		local ____temp_73 -- 1489
		if wr.key == "s2-drygoods" then -- 1489
			local ____temp_72 = self.run.route ~= "drygoods" -- 1490
			if not ____temp_72 then -- 1490
				local ____opt_70 = self.run.props.s2_board -- 1490
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1490
			end -- 1490
			____temp_73 = ____temp_72 -- 1490
		else -- 1490
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1491
		end -- 1491
		____self_run_74.joined = ____temp_73 -- 1489
	end -- 1489
	local x = wr.minX + 60 -- 1493
	local y = 0 -- 1494
	local depth = 0 -- 1495
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1495
		x = wr.minX + 210 -- 1497
		depth = -32 -- 1498
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1498
		x = wr.minX + 40 -- 1500
		y = 32 -- 1501
		depth = 32 -- 1502
	end -- 1502
	self.player = { -- 1504
		x = x, -- 1505
		y = y, -- 1505
		depth = depth, -- 1505
		depthSpeed = 0, -- 1505
		vx = 0, -- 1505
		vy = 0, -- 1505
		w = SOLDIER_W, -- 1506
		h = SOLDIER_H, -- 1506
		onGround = y <= 0, -- 1506
		facing = 1, -- 1506
		crouch = false, -- 1506
		rollT = 0, -- 1506
		covered = false, -- 1506
		alive = true -- 1506
	} -- 1506
	self.coyoteT = 0 -- 1508
	self.jumpBufT = 0 -- 1509
	self.playerJumped = false -- 1510
	self.jumpCutActive = false -- 1511
	self.partner = { -- 1512
		x = x + 60, -- 1513
		y = y, -- 1513
		depth = depth, -- 1513
		depthSpeed = 0, -- 1513
		vx = 0, -- 1513
		vy = 0, -- 1513
		w = CHILD_W, -- 1514
		h = CHILD_H, -- 1514
		onGround = y <= 0, -- 1514
		facing = 1, -- 1514
		crouch = false, -- 1514
		rollT = 0, -- 1514
		covered = false, -- 1514
		alive = true -- 1514
	} -- 1514
	self.cam.x = x -- 1516
	self.cam.y = y + CAM_LOOK_UP -- 1517
	self.phase = "run" -- 1518
	self.hp = self.maxHp -- 1519
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1519
		if self.run.story.talents == nil then -- 1519
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1522
		end -- 1522
		local st = self.run.story.talents -- 1524
		local variants = ESCORT_VARIANTS[wr.key] -- 1525
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1525
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1527
		else -- 1527
			st.variant = 0 -- 1529
		end -- 1529
		if wr.key == "escort3" then -- 1529
			if st.room ~= "escort3" then -- 1529
				st.room = "escort3" -- 1535
				st.deferred = true -- 1536
				st.offers = {} -- 1537
			end -- 1537
		else -- 1537
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1540
		end -- 1540
	end -- 1540
	self:buildEnemies() -- 1543
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1544
	local i = 0 -- 1545
	do -- 1545
		i = 0 -- 1546
		while i < #self.boxes do -- 1546
			do -- 1546
				local b = self.boxes[i + 1] -- 1547
				if b.id == nil then -- 1547
					goto __continue163 -- 1549
				end -- 1549
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1549
					b.broken = true -- 1553
					goto __continue163 -- 1554
				end -- 1554
				local st = self.run.props[b.id] -- 1556
				if st ~= nil then -- 1556
					b.broken = st.broken -- 1558
					local ____temp_75 -- 1559
					if b.breakable == nil then -- 1559
						____temp_75 = nil -- 1559
					else -- 1559
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1559
					end -- 1559
					b.breakable = ____temp_75 -- 1559
					b.hidden = b.hidden == true and st.revealed ~= true -- 1560
					if b.hidden then -- 1560
						b.broken = true -- 1562
					end -- 1562
				elseif b.hidden == true then -- 1562
					b.broken = true -- 1566
				end -- 1566
			end -- 1566
			::__continue163:: -- 1566
			i = i + 1 -- 1546
		end -- 1546
	end -- 1546
	if wr.cart.bodyW > 0 then -- 1546
		self.cartAxle = wr.cart.startX -- 1570
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1570
			self.cartAxle = wr.cart.endX -- 1572
			self.cartDocked = true -- 1573
		end -- 1573
	end -- 1573
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1576
end -- 1475
function Play.prototype.log(self, line) -- 1579
	local ____self_run_log_76 = self.run.log -- 1579
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1580
	if #self.run.log > 120 then -- 1580
		table.remove(self.run.log, 1) -- 1582
	end -- 1582
end -- 1579
function Play.prototype.buildEnemies(self) -- 1586
	self.enemies = {} -- 1587
	if self.isCampaign then -- 1587
		local variants = ESCORT_VARIANTS[self.room.key] -- 1589
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1590
		local ____useVariant_80 -- 1595
		if useVariant then -- 1595
			local ____temp_79 = #variants - 1 -- 1596
			local ____opt_77 = self.run.story.talents -- 1596
			____useVariant_80 = math.max( -- 1596
				0, -- 1596
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1596
			) -- 1596
		else -- 1596
			____useVariant_80 = 0 -- 1597
		end -- 1597
		local vIdx = ____useVariant_80 -- 1595
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1598
		local i = 0 -- 1599
		do -- 1599
			i = 0 -- 1600
			while i < #spawnList do -- 1600
				local sp = spawnList[i + 1] -- 1601
				local kind = sp.kind or "gunner" -- 1602
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1603
				local sx = useVariant and self.ox + sp.x or sp.x -- 1604
				local ____self_enemies_81 = self.enemies -- 1604
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1605
					x = sx, -- 1606
					y = sp.y, -- 1606
					depth = sp.depth, -- 1606
					w = 26, -- 1606
					h = sp.h, -- 1606
					alive = true, -- 1606
					hitT = 0, -- 1606
					warnT = 0, -- 1606
					fireCd = 40, -- 1606
					kind = kind, -- 1607
					shieldHp = hp, -- 1607
					shieldHpMax = hp, -- 1607
					drop = sp.drop or "none", -- 1607
					homeX = sx, -- 1608
					swingT = 0, -- 1608
					awake = false, -- 1608
					squad = i -- 1608
				} -- 1608
				i = i + 1 -- 1600
			end -- 1600
		end -- 1600
		return -- 1611
	end -- 1611
	if self.room.key == "checkpoint" then -- 1611
		local ____self_enemies_82 = self.enemies -- 1611
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1614
			x = self.ox + 430, -- 1614
			y = 0, -- 1614
			w = 26, -- 1614
			h = 84, -- 1614
			alive = true, -- 1614
			hitT = 0, -- 1614
			warnT = 0, -- 1614
			fireCd = 0 -- 1614
		} -- 1614
		local ____self_enemies_83 = self.enemies -- 1614
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1615
			x = self.ox + 505, -- 1615
			y = 0, -- 1615
			w = 26, -- 1615
			h = 84, -- 1615
			alive = true, -- 1615
			hitT = 0, -- 1615
			warnT = 0, -- 1615
			fireCd = 0 -- 1615
		} -- 1615
		return -- 1616
	end -- 1616
	if self.room.key == "street" then -- 1616
		local ____self_enemies_84 = self.enemies -- 1616
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1620
			x = self.ox + 340, -- 1620
			y = 0, -- 1620
			w = 26, -- 1620
			h = 84, -- 1620
			alive = true, -- 1620
			hitT = 0, -- 1620
			warnT = 0, -- 1620
			fireCd = 0 -- 1620
		} -- 1620
		local ____self_enemies_85 = self.enemies -- 1620
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1621
			x = self.ox + 560, -- 1621
			y = 0, -- 1621
			w = 26, -- 1621
			h = 84, -- 1621
			alive = true, -- 1621
			hitT = 0, -- 1621
			warnT = 0, -- 1621
			fireCd = 0 -- 1621
		} -- 1621
	end -- 1621
end -- 1586
function Play.prototype.emit(self, name, data) -- 1627
	local ____self_events_86 = self.events -- 1627
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1628
	self.eventSeq = self.eventSeq + 1 -- 1629
	if #self.events > 256 then -- 1629
		table.remove(self.events, 1) -- 1631
	end -- 1631
end -- 1627
function Play.prototype.drainEvents(self) -- 1639
	local out = self.events -- 1640
	self.events = {} -- 1641
	return out -- 1642
end -- 1639
function Play.prototype.adoptEvents(self, events) -- 1651
	if #events == 0 then -- 1651
		return -- 1653
	end -- 1653
	local keep = {} -- 1655
	local i = 0 -- 1656
	do -- 1656
		i = 0 -- 1657
		while i < #events do -- 1657
			do -- 1657
				local e = events[i + 1] -- 1658
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1658
					goto __continue185 -- 1660
				end -- 1660
				keep[#keep + 1] = e -- 1662
			end -- 1662
			::__continue185:: -- 1662
			i = i + 1 -- 1657
		end -- 1657
	end -- 1657
	if #keep == 0 then -- 1657
		return -- 1665
	end -- 1665
	self.events = __TS__ArrayConcat(keep, self.events) -- 1667
	do -- 1667
		i = 0 -- 1668
		while i < #self.events do -- 1668
			self.events[i + 1].seq = i -- 1669
			i = i + 1 -- 1668
		end -- 1668
	end -- 1668
	self.eventSeq = #self.events -- 1671
end -- 1651
function Play.prototype.talentRank(self, talent) -- 1674
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1674
		return self.run.story.talents.ranks[talent] or 0 -- 1676
	end -- 1676
	return 0 -- 1678
end -- 1674
function Play.prototype.reloadNeedTicks(self) -- 1682
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1683
end -- 1682
function Play.prototype.getStoryTalentOffers(self) -- 1687
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1687
		return {} -- 1689
	end -- 1689
	local st = self.run.story.talents -- 1691
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1692
end -- 1687
function Play.prototype.getStoryTalentRanks(self) -- 1696
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1696
		return nil -- 1698
	end -- 1698
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1700
end -- 1696
function Play.prototype.getEscortAttempt(self) -- 1704
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1705
end -- 1704
function Play.prototype.chooseTalent(self, slot) -- 1708
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1708
		return false -- 1710
	end -- 1710
	local st = self.run.story.talents -- 1712
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1713
	if st == nil or talent == nil then -- 1713
		return false -- 1715
	end -- 1715
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1717
	st.offers = {} -- 1718
	self.talentModalActive = false -- 1719
	local extraMsg = "" -- 1720
	if talent == "vitality" then -- 1720
		self.maxHp = self.maxHp + 1 -- 1722
		self.hp = self.hp + 1 -- 1723
		self.run.story.maxHp = self.maxHp -- 1724
		self.run.story.hp = self.hp -- 1725
	elseif talent == "salvage" then -- 1725
		local inv = self.run.inventory -- 1727
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1727
			inv.wood = inv.wood + 1 -- 1729
			extraMsg = " · 得木纹筹×1" -- 1730
		else -- 1730
			inv.bell = inv.bell + 1 -- 1732
			extraMsg = " · 得铃纹筹×1" -- 1733
		end -- 1733
		self:syncCraftBench() -- 1735
	end -- 1735
	self.sessionDirty = true -- 1737
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1738
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1739
	return true -- 1740
end -- 1708
function Play.prototype.beginReload(self) -- 1747
	self.reloadT = self:reloadTicks() -- 1748
	local camp = self.room.campaign -- 1749
	if camp ~= nil and camp.reloadPuzzle == true then -- 1749
		self:openReloadPuzzle() -- 1751
	end -- 1751
end -- 1747
function Play.prototype.openReloadPuzzle(self) -- 1756
	self.jumpBufT = 0 -- 1757
	self.reloadOpen = true -- 1758
	self.reloadAnswerTicks = 0 -- 1759
	self.reloadWorldTicks = 0 -- 1760
	self.reloadPath = {RELOAD_START} -- 1761
	self.reloadPendingEffect = "" -- 1762
	self.reloadTryCount = self.reloadTryCount + 1 -- 1763
	self:emit( -- 1764
		"reloadOpen", -- 1764
		{ -- 1764
			tryCount = self.reloadTryCount, -- 1764
			needTicks = self:reloadNeedTicks() -- 1764
		} -- 1764
	) -- 1764
end -- 1756
function Play.prototype.closeReloadPuzzle(self) -- 1768
	self.reloadOpen = false -- 1769
	self.reloadAnswerTicks = 0 -- 1770
	self.reloadWorldTicks = 0 -- 1771
	self.reloadPath = {RELOAD_START} -- 1772
	self.reloadPendingEffect = "" -- 1773
end -- 1768
function Play.prototype.reloadTapNode(self, node) -- 1780
	if not self.reloadOpen then -- 1780
		return -- 1782
	end -- 1782
	local path = self.reloadPath -- 1784
	local last = path[#path] -- 1785
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1785
		self.reloadPath = {RELOAD_START} -- 1787
		self:emit("reloadInvalid", {node = node, at = last}) -- 1788
		return -- 1789
	end -- 1789
	path[#path + 1] = node -- 1791
	if node ~= RELOAD_TARGET then -- 1791
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1793
		return -- 1794
	end -- 1794
	if not reloadPathValid(path) then -- 1794
		self.reloadPath = {RELOAD_START} -- 1797
		self:emit("reloadInvalid", {node = node, at = last}) -- 1798
		return -- 1799
	end -- 1799
	self.reloadPendingEffect = reloadEffectOf(path) -- 1801
	self.reloadOpen = false -- 1802
	self.reloadT = 0 -- 1803
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1804
	self:flashSet( -- 1807
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1807
		1.4 -- 1807
	) -- 1807
end -- 1780
function Play.prototype.consumeReloadEffect(self) -- 1811
	local e = self.reloadPendingEffect -- 1812
	if e ~= "" then -- 1812
		self.reloadPendingEffect = "" -- 1814
	end -- 1814
	return e -- 1816
end -- 1811
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1823
	if count == nil then -- 1823
		count = 1 -- 1823
	end -- 1823
	if delayTicks == nil then -- 1823
		delayTicks = 60 -- 1823
	end -- 1823
	local best = -1 -- 1824
	local bestD = 1000000000 -- 1825
	local i = 0 -- 1826
	local woken = {} -- 1827
	local n = 0 -- 1828
	while n < count do -- 1828
		best = -1 -- 1830
		bestD = 1000000000 -- 1831
		do -- 1831
			i = 0 -- 1832
			while i < #self.enemies do -- 1832
				do -- 1832
					if woken[i] == true then -- 1832
						goto __continue219 -- 1834
					end -- 1834
					local e = self.enemies[i + 1] -- 1836
					if not e.alive then -- 1836
						goto __continue219 -- 1838
					end -- 1838
					local d = math.abs(e.x - from.x) -- 1840
					if d < bestD then -- 1840
						bestD = d -- 1842
						best = i -- 1843
					end -- 1843
				end -- 1843
				::__continue219:: -- 1843
				i = i + 1 -- 1832
			end -- 1832
		end -- 1832
		if best < 0 then -- 1832
			break -- 1847
		end -- 1847
		woken[best] = true -- 1849
		local e = self.enemies[best + 1] -- 1850
		e.awake = true -- 1851
		e.warnT = 0 -- 1852
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1853
		n = n + 1 -- 1854
	end -- 1854
	if n == 0 then -- 1854
		return -- 1857
	end -- 1857
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1859
end -- 1823
function Play.prototype.reloadTicks(self) -- 1862
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1863
end -- 1862
function Play.prototype.update(self, dt, input) -- 1866
	self:syncCraftBench() -- 1867
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1867
		self:closeCraftBench() -- 1869
		return -- 1870
	end -- 1870
	if input.pause.pressed then -- 1870
		self.paused = not self.paused -- 1873
	end -- 1873
	if self.flashT > 0 then -- 1873
		self.flashT = self.flashT - dt -- 1876
		if self.flashT <= 0 then -- 1876
			self.flash = "" -- 1878
		end -- 1878
	end -- 1878
	if self.traceT > 0 then -- 1878
		self.traceT = self.traceT - dt -- 1882
		if self.traceT <= 0 then -- 1882
			self.trace = nil -- 1884
		end -- 1884
	end -- 1884
	if self.paused then -- 1884
		self:updateCamera(dt) -- 1888
		return -- 1889
	end -- 1889
	if self.escortFailed then -- 1889
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1893
		self:updateCamera(dt) -- 1894
		return -- 1895
	end -- 1895
	if self.craftBench.active then -- 1895
		self:updateCamera(dt) -- 1900
		return -- 1901
	end -- 1901
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1901
		self:updateCamera(dt) -- 1905
		return -- 1906
	end -- 1906
	if self.reloadOpen then -- 1906
		local needTicks = self:reloadNeedTicks() -- 1912
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1913
		if self.reloadAnswerTicks > needTicks then -- 1913
			self.reloadOpen = false -- 1915
			self.reloadPendingEffect = "" -- 1916
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1917
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1918
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1918
			self:updateCamera(dt) -- 1920
			return -- 1921
		else -- 1921
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1923
		end -- 1923
	end -- 1923
	self.ticks = self.ticks + 1 -- 1927
	if self.invulnT > 0 then -- 1927
		self.invulnT = self.invulnT - 1 -- 1931
	end -- 1931
	if self.isCampaign then -- 1931
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1931
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1934
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1935
	end -- 1935
	local p = self.player -- 1937
	self:stepPlayer(p, dt, input) -- 1938
	self:refreshCover(p, input) -- 1940
	if self.carryOn then -- 1940
		self:carryPose() -- 1942
	end -- 1942
	if self.isCampaign then -- 1942
		self:stepCampaign(dt, input) -- 1945
		if not self.carryOn then -- 1945
			self:stepCampaignPartner(dt) -- 1947
		end -- 1947
	end -- 1947
	self:stepEnemies(dt, input) -- 1952
	if not self.isCampaign then -- 1952
		self:stepStory(dt, input) -- 1954
		self:stepEscort(dt, input) -- 1955
		self:stepVillage(dt, input) -- 1956
		self:stepChase(dt, input) -- 1957
		self:stepInteract(dt, input) -- 1958
	end -- 1958
	self:updateGate() -- 1960
	self:updateCamera(dt) -- 1961
	self:syncStory() -- 1963
end -- 1866
function Play.prototype.needsCrouch(self, a) -- 1967
	for ____, box in ipairs(self.boxes) do -- 1968
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1968
			return true -- 1973
		end -- 1973
	end -- 1973
	return false -- 1976
end -- 1967
function Play.prototype.coverAt(self, a) -- 1983
	local best = nil -- 1984
	local bestGap = 24 -- 1985
	local half = a.w / 2 -- 1986
	local i = 0 -- 1987
	do -- 1987
		i = 0 -- 1988
		while i < #self.boxes do -- 1988
			do -- 1988
				local b = self.boxes[i + 1] -- 1989
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1989
					goto __continue253 -- 1991
				end -- 1991
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1991
					goto __continue253 -- 1994
				end -- 1994
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1996
				if gap < bestGap then -- 1996
					bestGap = gap -- 1998
					best = b -- 1999
				end -- 1999
			end -- 1999
			::__continue253:: -- 1999
			i = i + 1 -- 1988
		end -- 1988
	end -- 1988
	return best -- 2002
end -- 1983
function Play.prototype.nearCover(self, a) -- 2005
	return self:coverAt(a) ~= nil -- 2006
end -- 2005
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2010
	if enemy == nil then -- 2010
		return false -- 2012
	end -- 2012
	local fromRight = enemy.x >= a.x -- 2014
	local edge = fromRight and b.x0 or b.x1 -- 2015
	local ____fromRight_89 -- 2016
	if fromRight then -- 2016
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2016
	else -- 2016
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2017
	end -- 2017
	local between = ____fromRight_89 -- 2016
	local separation = enemy.x - a.x -- 2018
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2019
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2020
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2021
end -- 2010
function Play.prototype.nearestEnemy(self, a) -- 2024
	local best -- 2025
	local bestD = 1000000000 -- 2026
	local i = 0 -- 2027
	do -- 2027
		i = 0 -- 2028
		while i < #self.enemies do -- 2028
			do -- 2028
				local e = self.enemies[i + 1] -- 2029
				if not e.alive then -- 2029
					goto __continue262 -- 2031
				end -- 2031
				local d = math.abs(e.x - a.x) -- 2033
				if d < bestD then -- 2033
					bestD = d -- 2035
					best = e -- 2036
				end -- 2036
			end -- 2036
			::__continue262:: -- 2036
			i = i + 1 -- 2028
		end -- 2028
	end -- 2028
	return best -- 2039
end -- 2024
function Play.prototype.refreshCover(self, a, input) -- 2043
	if self.childMode then -- 2043
		self.coverNear = false -- 2045
		self.coverHug = false -- 2046
		self.coverEntity = "" -- 2047
		self.coverBlocking = false -- 2048
		a.covered = false -- 2049
		return -- 2050
	end -- 2050
	local b = self:coverAt(a) -- 2052
	self.coverNear = b ~= nil -- 2053
	a.covered = self.coverNear and input.cover.held -- 2054
	self.coverHug = a.covered -- 2055
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2056
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2057
		b, -- 2057
		a, -- 2057
		self:nearestEnemy(a) -- 2057
	) -- 2057
end -- 2043
function Play.prototype.cartHandleInReach(self, a) -- 2061
	if a == nil then -- 2061
		a = self.player -- 2061
	end -- 2061
	local c = self.room.cart -- 2062
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2062
		return false -- 2064
	end -- 2064
	local handleX = self.cartAxle + c.handleOffset -- 2066
	local ____table_childMode_90 -- 2067
	if self.childMode then -- 2067
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2068
	else -- 2068
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2069
	end -- 2069
	local depthOk = ____table_childMode_90 -- 2067
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2070
end -- 2061
function Play.prototype.nearLowLedge(self, a, facing) -- 2075
	if facing == nil then -- 2075
		facing = a.facing -- 2075
	end -- 2075
	local reach = 26 -- 2076
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2077
	local x1 = x0 + reach -- 2078
	local i = 0 -- 2079
	do -- 2079
		i = 0 -- 2080
		while i < #self.boxes do -- 2080
			do -- 2080
				local b = self.boxes[i + 1] -- 2081
				if b.passable or b.broken or b.hidden or b.soft then -- 2081
					goto __continue271 -- 2082
				end -- 2082
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2082
					goto __continue271 -- 2084
				end -- 2084
				local rise = b.y1 - a.y -- 2086
				if rise > 0 and rise <= LEDGE_RISE then -- 2086
					return true -- 2088
				end -- 2088
			end -- 2088
			::__continue271:: -- 2088
			i = i + 1 -- 2080
		end -- 2080
	end -- 2080
	return false -- 2091
end -- 2075
function Play.prototype.stepPlayer(self, a, dt, input) -- 2094
	a.depthSpeed = 0 -- 2095
	if not a.alive then -- 2095
		return -- 2097
	end -- 2097
	local isChild = self.childMode -- 2099
	local lowArch = isChild and self:needsCrouch(a) -- 2101
	if self:storyLocked() then -- 2101
		a.vx = 0 -- 2104
		a.crouch = isChild and lowArch -- 2105
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2106
		self.coyoteT = 0 -- 2107
		self.jumpBufT = 0 -- 2108
		self.playerJumped = false -- 2109
		self.jumpCutActive = false -- 2110
		self:fallY(a, dt) -- 2111
		return -- 2112
	end -- 2112
	if not isChild and self.escort.state == "calming" then -- 2112
		a.crouch = false -- 2116
		a.h = SOLDIER_H -- 2117
		a.vx = 0 -- 2118
		self.coyoteT = 0 -- 2119
		self.jumpBufT = 0 -- 2120
		self.playerJumped = false -- 2121
		self.jumpCutActive = false -- 2122
		self:fallY(a, dt) -- 2123
		return -- 2124
	end -- 2124
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2126
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2127
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2128
	local nearCover = not isChild and self:nearCover(a) -- 2129
	a.covered = nearCover and input.cover.held -- 2130
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2132
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2133
	if a.onGround then -- 2133
		self.coyoteT = 0.09 -- 2137
		self.playerJumped = false -- 2138
		self.jumpCutActive = false -- 2139
	else -- 2139
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2141
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2141
			self.jumpCutActive = true -- 2143
		end -- 2143
	end -- 2143
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2143
		self.jumpBufT = 0 -- 2147
	elseif input.jump.pressed then -- 2147
		self.jumpBufT = 0.1 -- 2149
		self.bufferedJumpReleased = input.jump.released -- 2150
	else -- 2150
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2152
		if self.jumpBufT > 0 and input.jump.released then -- 2152
			self.bufferedJumpReleased = true -- 2153
		end -- 2153
	end -- 2153
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2153
		a.rollT = 0 -- 2158
	end -- 2158
	if a.rollT > 0 then -- 2158
		if a.rollT <= 0.075 then -- 2158
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2158
				a.rollT = 0 -- 2162
				self.jumpBufT = 0 -- 2163
				self:shoot(a) -- 2164
				return -- 2165
			end -- 2165
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2165
				a.rollT = 0 -- 2168
				a.vy = SOLDIER_JUMP -- 2169
				a.onGround = false -- 2170
				self.coyoteT = 0 -- 2171
				self.jumpBufT = 0 -- 2172
				self.playerJumped = true -- 2173
				self.jumpCutActive = self.bufferedJumpReleased -- 2174
				self:flashSet("翻上去", 0.3) -- 2175
				return -- 2176
			end -- 2176
		end -- 2176
		local rollStep = math.min(dt, a.rollT) -- 2179
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2180
		local curveMul = 1.28 - 0.56 * progress -- 2181
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2182
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2183
		a.vx = a.facing * rollSpd * curveMul -- 2184
		self:slideX(a, a.vx * rollStep) -- 2185
		self:fallY(a, dt, true) -- 2186
		if a.rollT <= 0 then -- 2186
			self:flashSet("翻滚结束", 0.5) -- 2188
		end -- 2188
		return -- 2190
	end -- 2190
	if not isChild and self.jumpBufT > 0 then -- 2190
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2194
		local vault = self:nearLowLedge(a, facing) -- 2195
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2196
		if canVault then -- 2196
			a.facing = facing -- 2198
			self.jumpBufT = 0 -- 2199
			a.vy = SOLDIER_JUMP -- 2200
			a.onGround = false -- 2201
			self.coyoteT = 0 -- 2202
			self.playerJumped = true -- 2203
			self.jumpCutActive = self.bufferedJumpReleased -- 2204
			self:flashSet("翻上去", 0.3) -- 2205
			return -- 2206
		end -- 2206
		if a.onGround then -- 2206
			a.facing = facing -- 2209
			self.jumpBufT = 0 -- 2210
			a.rollT = ROLL_TIME -- 2211
			self:flashSet("翻滚", 0.3) -- 2212
			return -- 2213
		end -- 2213
	end -- 2213
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2217
	if isChild then -- 2217
		if input.cover.held then -- 2217
			speed = CHILD_SLOW -- 2220
		end -- 2220
		if a.crouch then -- 2220
			speed = CHILD_SLOW -- 2223
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2223
			speed = CHILD_SPEED * 1.22 -- 2227
		end -- 2227
	else -- 2227
		if self:isEscortRoom() then -- 2227
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2231
		end -- 2231
		if a.covered then -- 2231
			speed = speed * 0.45 -- 2234
		end -- 2234
	end -- 2234
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2239
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2240
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2242
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2243
	if dir ~= 0 then -- 2243
		a.facing = dir > 0 and 1 or -1 -- 2245
	end -- 2245
	local targetVx = dir * speed * diagonal -- 2248
	if handsBusy then -- 2248
		a.vx = 0 -- 2250
	elseif dir ~= 0 then -- 2250
		local reversing = a.vx * targetVx < -1 -- 2252
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2253
		local maxStep = speed / rampTime * dt -- 2254
		local diffVx = targetVx - a.vx -- 2255
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2256
	else -- 2256
		local stopTime = a.onGround and 0.04 or 0.08 -- 2258
		local maxDecel = speed / stopTime * dt -- 2259
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2260
	end -- 2260
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2264
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2264
		a.vy = CHILD_JUMP -- 2266
		a.onGround = false -- 2267
		self.coyoteT = 0 -- 2268
		self.jumpBufT = 0 -- 2269
		self.playerJumped = true -- 2270
		self.jumpCutActive = self.bufferedJumpReleased -- 2271
		self:flashSet("跳", 0.25) -- 2272
	end -- 2272
	local previousDepth = a.depth -- 2276
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2277
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2278
	self:slideX(a, a.vx * dt) -- 2279
	self:fallY(a, dt, true) -- 2280
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2280
		self:shoot(a) -- 2284
	end -- 2284
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2287
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2288
	if ____temp_93 then -- 2288
		local ____opt_91 = self.room.campaign -- 2288
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2288
	end -- 2288
	if ____temp_93 and wantManualReload then -- 2288
		input.uiRightPressed = false -- 2290
		self:beginReload() -- 2291
	end -- 2291
end -- 2094
function Play.prototype.stepPartner(self, p, dt) -- 2296
	local a = self.partner -- 2297
	if not a.alive then -- 2297
		return -- 2299
	end -- 2299
	a.crouch = false -- 2301
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2302
	a.vx = 0 -- 2303
	a.depthSpeed = 0 -- 2304
	self:fallY(a, dt) -- 2305
end -- 2296
function Play.prototype.stepEscort(self, dt, input) -- 2312
	local a = self.partner -- 2313
	a.depthSpeed = 0 -- 2314
	if not a.alive then -- 2314
		return -- 2316
	end -- 2316
	if self.room.key == "gatepath" then -- 2316
		if self.carryOn then -- 2316
			return -- 2321
		end -- 2321
		local p = self.player -- 2324
		a.depth = p.depth -- 2325
		a.facing = p.facing -- 2326
		a.crouch = false -- 2327
		a.h = CHILD_H -- 2328
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2329
		a.y = p.y -- 2330
		a.vy = 0 -- 2331
		a.vx = p.vx -- 2332
		a.onGround = p.onGround -- 2333
		return -- 2334
	end -- 2334
	if not self:escortOn() then -- 2334
		a.vx = 0 -- 2337
		self:fallY(a, dt) -- 2338
		return -- 2339
	end -- 2339
	local p = self.player -- 2341
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2342
	local hadKnock1 = self.escort.knock1 -- 2343
	local hadKnock2 = self.escort.knock2 -- 2344
	self.calmConsumed = self.escort:update( -- 2345
		input, -- 2345
		p.x, -- 2345
		p.facing, -- 2345
		a.x, -- 2345
		dist -- 2345
	) -- 2345
	if not hadKnock1 and self.escort.knock1 then -- 2345
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2348
	end -- 2348
	if not hadKnock2 and self.escort.knock2 then -- 2348
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2351
	end -- 2351
	a.crouch = self.escort.crouchPose -- 2353
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2354
	if not self.escort.stopped then -- 2354
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2356
		local previousDepth = a.depth -- 2357
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2358
		local distance = math.max( -- 2359
			-travel, -- 2359
			math.min(travel, targetDepth - previousDepth) -- 2359
		) -- 2359
		self:slideDepth(a, distance) -- 2360
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2361
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2361
			a.vy = CHILD_JUMP -- 2363
			a.onGround = false -- 2364
		end -- 2364
	end -- 2364
	local dir = self.escort:moveDir(a.x) -- 2367
	a.vx = dir * CHILD_SPEED -- 2368
	if dir ~= 0 then -- 2368
		a.facing = dir -- 2370
		local before = a.x -- 2371
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2372
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2372
			a.vy = CHILD_JUMP -- 2375
			a.onGround = false -- 2376
		end -- 2376
	end -- 2376
	self:fallY(a, dt) -- 2379
end -- 2312
function Play.prototype.escortOn(self) -- 2383
	if self.room.key == "checkpoint" then -- 2383
		return true -- 2385
	end -- 2385
	if self.room.key == "gatepath" then -- 2385
		return true -- 2388
	end -- 2388
	if self.room.key == "prologue" then -- 2388
		return self.phase == "prologue-follow" -- 2391
	end -- 2391
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2391
		return true -- 2395
	end -- 2395
	return self.room.key == "street" -- 2397
end -- 2383
function Play.prototype.storyLocked(self) -- 2401
	if self.caughtT > 0 then -- 2401
		return true -- 2403
	end -- 2403
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2403
		return true -- 2407
	end -- 2407
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2407
		return true -- 2410
	end -- 2410
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2410
		return true -- 2413
	end -- 2413
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2413
		return true -- 2416
	end -- 2416
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2416
		return true -- 2419
	end -- 2419
	if self.craftBench.active then -- 2419
		return true -- 2423
	end -- 2423
	return false -- 2425
end -- 2401
function Play.prototype.swapToChild(self, x) -- 2429
	local tmp = self.player -- 2430
	self.player = self.partner -- 2431
	self.partner = tmp -- 2432
	self.childMode = true -- 2433
	self.player.alive = true -- 2434
	self.player.x = self.ox + x -- 2435
	self.player.y = 0 -- 2436
	self.player.depth = 0 -- 2437
	self.player.depthSpeed = 0 -- 2438
	self.player.vy = 0 -- 2439
	self.player.vx = 0 -- 2440
	self.player.onGround = true -- 2441
	self.player.crouch = false -- 2442
	self.player.h = CHILD_H -- 2443
	self.player.facing = 1 -- 2444
	self.player.rollT = 0 -- 2445
	self.coyoteT = 0 -- 2446
	self.jumpBufT = 0 -- 2447
	self.playerJumped = false -- 2448
	self.jumpCutActive = false -- 2449
	self.partner.alive = true -- 2450
	self.cam.x = self.player.x -- 2451
end -- 2429
function Play.prototype.swapToSoldier(self, x, childX) -- 2455
	local tmp = self.player -- 2456
	self.player = self.partner -- 2457
	self.partner = tmp -- 2458
	self.childMode = false -- 2459
	self.player.alive = true -- 2460
	self.player.x = self.ox + x -- 2461
	self.player.y = 0 -- 2462
	self.player.depth = 0 -- 2463
	self.player.depthSpeed = 0 -- 2464
	self.player.vy = 0 -- 2465
	self.player.vx = 0 -- 2466
	self.player.onGround = true -- 2467
	self.player.crouch = false -- 2468
	self.player.h = SOLDIER_H -- 2469
	self.player.facing = 1 -- 2470
	self.player.rollT = 0 -- 2471
	self.coyoteT = 0 -- 2472
	self.jumpBufT = 0 -- 2473
	self.playerJumped = false -- 2474
	self.jumpCutActive = false -- 2475
	self.partner.alive = true -- 2476
	self.partner.x = self.ox + childX -- 2477
	self.partner.y = 0 -- 2478
	self.partner.depth = 0 -- 2479
	self.partner.depthSpeed = 0 -- 2480
	self.partner.vx = 0 -- 2481
	self.partner.vy = 0 -- 2482
	self.partner.onGround = true -- 2483
	self.partner.crouch = true -- 2484
	self.partner.h = CHILD_CROUCH_H -- 2485
	self.cam.x = self.player.x -- 2486
end -- 2455
function Play.prototype.stepStory(self, dt, input) -- 2490
	if self.room.key == "prologue" then -- 2490
		self:stepPrologue(dt, input) -- 2492
	elseif self.room.key == "street" then -- 2492
		self:stepStreet(dt, input) -- 2494
	elseif self.room.key == "gate" then -- 2494
		self:stepGate(dt, input) -- 2496
	elseif self.room.key == "gatepath" then -- 2496
		self:stepGatePath() -- 2498
	elseif self.room.key == "tower" then -- 2498
		self:stepTower(dt, input) -- 2500
	elseif self.room.key == "museum" then -- 2500
		self:stepMuseum(dt, input) -- 2502
	end -- 2502
end -- 2490
function Play.prototype.canPersistProgress(self) -- 2508
	return not self.isCampaign and self.run.source == "official" -- 2509
end -- 2508
function Play.prototype.wellWindow(self) -- 2513
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2514
end -- 2513
function Play.prototype.nearWell(self) -- 2519
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2520
end -- 2519
function Play.prototype.pickWell(self) -- 2528
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2528
		return false -- 2530
	end -- 2530
	self.phase = "prologue-well" -- 2532
	self.phaseTick = 0 -- 2533
	self.wellOpen = false -- 2534
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2535
	self:log("旧井拾取") -- 2536
	return true -- 2537
end -- 2528
function Play.prototype.stepPrologue(self, dt, input) -- 2540
	local child = self.partner -- 2541
	if self.museumReturn then -- 2541
		self.museumReturn = false -- 2544
		self.phase = "prologue-wait" -- 2545
		self.phaseTick = 0 -- 2546
		self.player.x = self.ox + 260 -- 2547
		self.player.y = 0 -- 2548
		self.player.depth = 0 -- 2549
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2550
	end -- 2550
	if self.phase == "prologue-wake" then -- 2550
		self.introTick = self.introTick + 1 -- 2554
		if self.introTick == 60 then -- 2554
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2556
		end -- 2556
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2556
			self.phase = "prologue-shadow" -- 2559
			self.introTick = 0 -- 2560
			self:flashSet("门缝里两道影子", 1.2) -- 2561
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2562
		end -- 2562
		return -- 2564
	end -- 2564
	if self.phase == "prologue-shadow" then -- 2564
		self.introTick = self.introTick + 1 -- 2567
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2567
			self.phase = "prologue-escape" -- 2570
			self.introTick = 0 -- 2571
			self.escapeRemaining = self.escapeDuration -- 2572
			self.escapeRetryCount = 0 -- 2573
			self:swapToChild(100) -- 2574
			self:flashSet( -- 2575
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2575
				1.6 -- 2575
			) -- 2575
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2576
		end -- 2576
		return -- 2580
	end -- 2580
	if self.phase == "prologue-escape" then -- 2580
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2583
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2583
			self.phase = "prologue-hide" -- 2586
			self.introTick = 0 -- 2587
			self.player.vx = 0 -- 2588
			self.player.crouch = true -- 2589
			self.player.h = CHILD_CROUCH_H -- 2590
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2591
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2592
			return -- 2596
		end -- 2596
		if self.escapeRemaining <= 0 then -- 2596
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2600
			self.player.x = self.ox + 100 -- 2601
			self.player.y = 0 -- 2602
			self.player.depth = 0 -- 2603
			self.player.vx = 0 -- 2604
			self.player.vy = 0 -- 2605
			self.escapeRemaining = self.escapeDuration -- 2606
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2607
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2608
			return -- 2609
		end -- 2609
		return -- 2611
	end -- 2611
	if self.phase == "prologue-hide" then -- 2611
		self.introTick = self.introTick + 1 -- 2614
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2614
			self.phase = "prologue-wait" -- 2617
			self.phaseTick = 0 -- 2618
			self.introTick = 0 -- 2619
			self:swapToSoldier(260, 300) -- 2620
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2621
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2622
		end -- 2622
		return -- 2624
	end -- 2624
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2627
	if self.phase == "prologue-wait" then -- 2627
		child.crouch = true -- 2629
		child.h = CHILD_CROUCH_H -- 2630
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2630
			self:pickWell() -- 2632
			return -- 2633
		end -- 2633
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2633
			self.archive.museumPhase = "well_reflect" -- 2638
			self.archiveDirty = true -- 2639
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2640
			return -- 2641
		end -- 2641
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2643
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2645
		if near and input.interact.pressed then -- 2645
			self.phase = "prologue-give" -- 2647
			self.phaseTick = 0 -- 2648
			self:flashSet("递出针套", 1) -- 2649
		end -- 2649
		return -- 2651
	end -- 2651
	if self.phase == "prologue-well" then -- 2651
		self.phaseTick = self.phaseTick + 1 -- 2655
		if self.phaseTick == 12 then -- 2655
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2657
		elseif self.phaseTick >= 30 then -- 2657
			self.phase = "prologue-wait" -- 2659
			self.phaseTick = 0 -- 2660
			self.wellTaken = true -- 2661
			self.wellOpen = false -- 2662
			self.run.archive.artifactOwned = true -- 2663
			self.archiveDirty = true -- 2664
			self:emit("artifactFound", { -- 2665
				x = self.ox + self.wellX, -- 2666
				y = 0, -- 2666
				room = "prologue", -- 2666
				once = true, -- 2666
				source = self.run.source -- 2667
			}) -- 2667
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2669
			self:log("井底取到时间穿梭器") -- 2670
		end -- 2670
		return -- 2672
	end -- 2672
	if self.phase == "prologue-give" then -- 2672
		self.phaseTick = self.phaseTick + 1 -- 2675
		if self.phaseTick == 36 then -- 2675
			self:flashSet("针套递过去", 0.9) -- 2677
		elseif self.phaseTick == 108 then -- 2677
			self:flashSet("纸条塞进针套", 1) -- 2679
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2679
			self.phase = "prologue-follow" -- 2681
			self.phaseTick = 0 -- 2682
			child.crouch = false -- 2683
			child.h = CHILD_H -- 2684
			self:flashSet("她跟上了", 1.2) -- 2685
		end -- 2685
		return -- 2687
	end -- 2687
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2687
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2691
		self:requestRoom(next, "序章跟到门口") -- 2692
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2693
	end -- 2693
end -- 2540
function Play.prototype.stepStreet(self, dt, input) -- 2698
	local p = self.player -- 2699
	local c = self.partner -- 2700
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2700
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2702
		self:requestRoom(next, "两人都到街尾") -- 2703
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2704
	end -- 2704
end -- 2698
function Play.prototype.spawnGateWave(self) -- 2708
	local ____self_94, ____gateSpawned_95 = self, "gateSpawned" -- 2708
	local ____self_gateSpawned_96 = ____self_94[____gateSpawned_95] -- 2708
	____self_94[____gateSpawned_95] = ____self_gateSpawned_96 + 1 -- 2709
	local idx = ____self_gateSpawned_96 -- 2709
	local enemy = { -- 2710
		x = self.ox + 620 + idx * 62, -- 2711
		y = 0, -- 2711
		w = 26, -- 2711
		h = 84, -- 2711
		alive = true, -- 2712
		hitT = 0, -- 2712
		warnT = 0, -- 2712
		fireCd = 90 + idx * 45 -- 2712
	} -- 2712
	local ____self_enemies_97 = self.enemies -- 2712
	____self_enemies_97[#____self_enemies_97 + 1] = enemy -- 2714
	return enemy -- 2715
end -- 2708
function Play.prototype.restoreGateSession(self, s) -- 2719
	local ____opt_98 = self.room.story -- 2719
	local g = ____opt_98 and ____opt_98.gate -- 2720
	if g == nil then -- 2720
		return -- 2721
	end -- 2721
	self.gateFailCount = s.gateFailCount or 0 -- 2722
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2722
		return -- 2723
	end -- 2723
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2724
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2725
	self.gateRestartArmed = not self.gateNeedConfirm -- 2726
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2726
		return -- 2727
	end -- 2727
	self.partner.x = g.waitX -- 2728
	if s.phase ~= "gate-hold" then -- 2728
		return -- 2729
	end -- 2729
	self.phase = "gate-hold" -- 2730
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2731
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2731
		local ____opt_100 = s.gateEnemies -- 2731
		local saved = ____opt_100 and ____opt_100[self.gateSpawned + 1] -- 2733
		local enemy = self:spawnGateWave() -- 2734
		if saved ~= nil then -- 2734
			enemy.x = math.max( -- 2737
				self.room.minX, -- 2737
				math.min(self.room.maxX, saved.x) -- 2737
			) -- 2737
			enemy.alive = saved.alive -- 2738
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2739
			enemy.fireCd = saved.fireCd -- 2740
		end -- 2740
	end -- 2740
end -- 2719
function Play.prototype.stepGate(self, dt, input) -- 2746
	local ____temp_102 -- 2747
	if self.room.story == nil then -- 2747
		____temp_102 = nil -- 2747
	else -- 2747
		____temp_102 = self.room.story.gate -- 2747
	end -- 2747
	local g = ____temp_102 -- 2747
	if g == nil then -- 2747
		return -- 2749
	end -- 2749
	local p = self.player -- 2751
	if self.phase == "gate-idle" then -- 2751
		local a = self.partner -- 2754
		local gap = g.waitX - a.x -- 2755
		if math.abs(gap) > 3 then -- 2755
			a.facing = gap > 0 and 1 or -1 -- 2757
			a.vx = a.facing * CHILD_SPEED -- 2758
			local beforeX = a.x -- 2759
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2760
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2760
				a.vy = CHILD_JUMP -- 2762
				a.onGround = false -- 2763
			end -- 2763
			self:fallY(a, dt) -- 2765
		else -- 2765
			a.vx = 0 -- 2767
			a.x = g.waitX -- 2768
		end -- 2768
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2771
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2772
		if self.gateNeedConfirm then -- 2772
			if not input.interact.held then -- 2772
				self.gateRestartArmed = true -- 2777
			end -- 2777
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2777
				self.gateNeedConfirm = false -- 2780
				self.gateRestartArmed = true -- 2781
				self.phase = "gate-hold" -- 2782
				self.gateTick = 0 -- 2783
				self.gateSpawned = 0 -- 2784
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2785
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2786
			end -- 2786
			return -- 2788
		end -- 2788
		if atWinch and atWait then -- 2788
			self.phase = "gate-hold" -- 2791
			self.gateTick = 0 -- 2792
			self.gateSpawned = 0 -- 2793
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2794
		end -- 2794
		return -- 2796
	end -- 2796
	if self.phase == "gate-hold" then -- 2796
		self.gateTick = self.gateTick + 1 -- 2799
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2799
			local idx = self.gateSpawned -- 2802
			self:spawnGateWave() -- 2803
			self:flashSet( -- 2804
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2804
				0.9 -- 2804
			) -- 2804
		end -- 2804
		if self.gateTick == 900 then -- 2804
			self:flashSet("棚布落下", 1) -- 2807
		elseif self.gateTick == 2100 then -- 2807
			self:flashSet("门底透进冷光了", 1) -- 2809
		end -- 2809
		if self.gateTick >= g.holdTicks then -- 2809
			self:captureGateBlood() -- 2814
			self.phase = "gate-send" -- 2815
			self.phaseTick = 0 -- 2816
			self.enemies = {} -- 2818
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2819
		end -- 2819
		return -- 2821
	end -- 2821
	if self.phase == "gate-send" then -- 2821
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2824
		if near and input.interact.pressed then -- 2824
			self:commitRoute() -- 2828
			self:swapToChild(g.doorX + 30) -- 2829
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2830
			self.phaseTick = 0 -- 2831
			self.countTick = 0 -- 2832
			self.countArmed = false -- 2834
			self.countPrevMove = input.moveX -- 2835
			self:flashSet("门开了 · 送她出去", 1.8) -- 2836
		end -- 2836
		return -- 2838
	end -- 2838
	if self.phase == "gate-farewell" then -- 2838
		self.phaseTick = self.phaseTick + 1 -- 2841
		self.countPrevMove = input.moveX -- 2842
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2842
			self.phase = "gate-count" -- 2844
			self.phaseTick = 0 -- 2845
			self.countTick = 0 -- 2846
			self.countArmed = false -- 2847
		end -- 2847
		return -- 2849
	end -- 2849
	if self.phase == "gate-count" then -- 2849
		self.countTick = self.countTick + 1 -- 2852
		if self.countTick == 360 then -- 2852
			self:flashSet("门关上", 0.9) -- 2854
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2854
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2856
			if self.storyRoute == "soldier" then -- 2856
				self.phase = "gate-wait" -- 2862
				self.phaseTick = 0 -- 2863
				self.knocks = 1 -- 2864
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2865
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2867
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2868
			else -- 2868
				self:flashSet("数到二十", 2.2) -- 2870
			end -- 2870
		end -- 2870
		local prevMove = self.countPrevMove -- 2875
		self.countPrevMove = input.moveX -- 2876
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2876
			if prevMove <= 0 and input.moveX > 0 then -- 2876
				self.countArmed = true -- 2879
			end -- 2879
			if self.countArmed and input.moveX > 0 then -- 2879
				self.phase = "gate-walk" -- 2882
				self.phaseTick = 0 -- 2883
				self:flashSet("她迈出第一步", 1.4) -- 2884
				self:emit("storyExit", { -- 2885
					route = "child", -- 2885
					via = "walk", -- 2885
					countTick = self.countTick, -- 2885
					hp = self.hp, -- 2885
					maxHp = self.maxHp -- 2885
				}) -- 2885
			end -- 2885
		end -- 2885
		return -- 2888
	end -- 2888
	if self.phase == "gate-wait" then -- 2888
		self.phaseTick = self.phaseTick + 1 -- 2892
		if self.phaseTick == 12 then -- 2892
			self.knocks = 2 -- 2894
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2895
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2896
		end -- 2896
		local held = input.interact.held or self.intentGateReunionHold -- 2898
		if not held then -- 2898
			if self.handTicks > 0 then -- 2898
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2901
			end -- 2901
			self.handTicks = 0 -- 2903
			self.handArmed = true -- 2904
			return -- 2905
		end -- 2905
		if self.handArmed then -- 2905
			self.handTicks = self.handTicks + 1 -- 2908
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2908
				self.intentGateReunionHold = false -- 2910
				self.phase = "gate-hand" -- 2911
				self.phaseTick = 0 -- 2912
				self.handDone = true -- 2913
				self.tied = true -- 2914
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2915
				if not self.lineSaid then -- 2915
					self.lineSaid = true -- 2917
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2918
				end -- 2918
				self:flashSet("我们走吧。", 3) -- 2920
			end -- 2920
		end -- 2920
		return -- 2923
	end -- 2923
	if self.phase == "gate-hand" then -- 2923
		self.phaseTick = self.phaseTick + 1 -- 2927
		if self.phaseTick == 30 then -- 2927
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2929
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2929
			self:emit("storyExit", { -- 2931
				route = "soldier", -- 2931
				via = "hand", -- 2931
				handTicks = self.handTicks, -- 2931
				hp = self.hp, -- 2931
				maxHp = self.maxHp -- 2931
			}) -- 2931
			self:requestRoom("gatepath", "牵手同行") -- 2932
		end -- 2932
		return -- 2934
	end -- 2934
	if self.phase == "gate-walk" then -- 2934
		if self.player.x >= g.exitX then -- 2934
			self:requestRoom("outside", "走出城门") -- 2939
			self:flashSet("出城门 · 城外", 1.4) -- 2940
		end -- 2940
	end -- 2940
end -- 2746
function Play.prototype.captureGateBlood(self) -- 2949
	self.hpAtGate = self.hp -- 2950
	self.maxHpAtGate = self.maxHp -- 2951
end -- 2949
function Play.prototype.commitRoute(self) -- 2958
	if self.storySettled then -- 2958
		return -- 2960
	end -- 2960
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2962
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2963
	self.hpAtGate = hp -- 2964
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2965
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2966
	self.storySettled = true -- 2967
	self.sessionDirty = true -- 2968
	self:emit("storyRouteLocked", { -- 2969
		route = self.storyRoute, -- 2970
		hp = self.hp, -- 2970
		maxHp = self.maxHp, -- 2970
		hpAtGate = self.hpAtGate, -- 2971
		maxHpAtGate = self.maxHpAtGate -- 2971
	}) -- 2971
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2973
end -- 2958
function Play.prototype.syncStory(self) -- 2977
	local s = self.run.story -- 2978
	if s == nil then -- 2978
		return -- 2980
	end -- 2980
	s.hp = self.hp -- 2982
	s.maxHp = self.maxHp -- 2983
	s.route = self.storyRoute -- 2984
	s.settled = self.storySettled -- 2985
	s.hpAtGate = self.hpAtGate -- 2986
	s.maxHpAtGate = self.maxHpAtGate -- 2987
	s.handDone = self.handDone -- 2988
	s.lineSaid = self.lineSaid -- 2989
	s.tied = self.tied -- 2990
	s.carry = self.carryOn -- 2991
	s.museumReturn = self.museumReturn -- 2992
	s.escortDone = self.escortDone -- 2993
	s.craftedWeapon = self.run.story.craftedWeapon -- 2994
	s.equippedWeapon = self.equippedWeapon -- 2995
	s.ending = self.run.story.ending -- 2996
	if self.room.key == "gate" or self.room.key == "gatepath" then -- 2996
		s.phase = self.phase -- 2998
		s.phaseTick = self.phaseTick -- 2999
	end -- 2999
	if self.room.key == "gate" then -- 2999
		s.countTick = self.countTick -- 3002
		s.handTicks = self.handTicks -- 3003
	end -- 3003
	if self.room.key == "prologue" then -- 3003
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 3003
			s.phase = self.phase -- 3008
			s.phaseTick = self.phaseTick -- 3009
		end -- 3009
	end -- 3009
	if self.room.key == "tower" then -- 3009
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3009
			s.phase = self.phase -- 3015
			s.phaseTick = self.phaseTick -- 3016
		end -- 3016
	end -- 3016
end -- 2977
function Play.prototype.stepGatePath(self) -- 3022
	local ____temp_103 -- 3023
	if self.room.story == nil then -- 3023
		____temp_103 = nil -- 3023
	else -- 3023
		____temp_103 = self.room.story.gatepath -- 3023
	end -- 3023
	local gp = ____temp_103 -- 3023
	if self.phase == "gatepath-start" then -- 3023
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3023
			self.carryOn = true -- 3026
			self.phase = "gatepath-carry" -- 3027
			self.phaseTick = 0 -- 3028
			self.pathDone = true -- 3029
			self.escortDone = false -- 3030
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3031
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3032
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3033
		end -- 3033
		return -- 3035
	end -- 3035
	if self.phase == "gatepath-carry" then -- 3035
		self.phaseTick = self.phaseTick + 1 -- 3038
		if self.phaseTick == 20 then -- 3038
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3040
		end -- 3040
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3040
			self:requestRoom(gp.next, "背负进首战") -- 3043
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3044
		end -- 3044
	end -- 3044
end -- 3022
function Play.prototype.carryPose(self) -- 3053
	local p = self.player -- 3054
	local a = self.partner -- 3055
	a.alive = true -- 3056
	a.x = p.x - p.facing * 12 -- 3057
	a.y = p.y + 26 -- 3058
	a.depth = p.depth -- 3059
	a.vx = p.vx -- 3060
	a.vy = 0 -- 3061
	a.onGround = true -- 3062
	a.crouch = false -- 3063
	a.h = CHILD_CROUCH_H -- 3064
	a.facing = p.facing -- 3065
end -- 3053
function Play.prototype.stepMuseum(self, dt, input) -- 3073
	self.partner.alive = false -- 3074
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3075
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3078
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3079
	local intentTarget = self.pendingMuseumIntentTarget -- 3080
	self.pendingMuseumIntentTarget = "" -- 3081
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3082
	if self.phase == "museum-cabinet" then -- 3082
		if atCase and interactHit or intentTarget == "cabinet" then -- 3082
			self.phase = "museum-hall" -- 3085
			self.phaseTick = 0 -- 3086
			if self:canPersistProgress() then -- 3086
				self.archive.museumPhase = "hall_walk" -- 3088
				self.archiveDirty = true -- 3089
			end -- 3089
			self:emit( -- 3091
				"museumStep", -- 3091
				{ -- 3091
					step = "cabinet", -- 3091
					x = self.ox + mu.cabinetX, -- 3091
					persisted = self:canPersistProgress() -- 3091
				} -- 3091
			) -- 3091
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3092
		end -- 3092
		return -- 3094
	end -- 3094
	if self.phase == "museum-hall" then -- 3094
		if intentTarget == "lamp_direct" and nearLamp then -- 3094
			self:emit( -- 3098
				"museumStep", -- 3098
				{ -- 3098
					step = "hall", -- 3098
					x = self.ox + mu.hallX, -- 3098
					persisted = self:canPersistProgress() -- 3098
				} -- 3098
			) -- 3098
			self.phase = "museum-return" -- 3099
			self.phaseTick = 0 -- 3100
			if self:canPersistProgress() then -- 3100
				self.archive.museumPhase = "return_cabinet" -- 3102
				self.archiveDirty = true -- 3103
			end -- 3103
			self:emit( -- 3105
				"museumStep", -- 3105
				{ -- 3105
					step = "lamp", -- 3105
					x = self.ox + mu.lampX, -- 3105
					persisted = self:canPersistProgress() -- 3105
				} -- 3105
			) -- 3105
			self:flashSet("灯 · 转向西窗", 1.8) -- 3106
			return -- 3107
		end -- 3107
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3107
			self.phase = "museum-lamp" -- 3110
			self.phaseTick = 0 -- 3111
			if self:canPersistProgress() then -- 3111
				self.archive.museumPhase = "lamp_turn" -- 3113
				self.archiveDirty = true -- 3114
			end -- 3114
			self:emit( -- 3116
				"museumStep", -- 3116
				{ -- 3116
					step = "hall", -- 3116
					x = self.ox + mu.hallX, -- 3116
					persisted = self:canPersistProgress() -- 3116
				} -- 3116
			) -- 3116
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3117
		end -- 3117
		return -- 3119
	end -- 3119
	if self.phase == "museum-lamp" then -- 3119
		if nearLamp and interactHit then -- 3119
			self.phase = "museum-return" -- 3123
			self.phaseTick = 0 -- 3124
			if self:canPersistProgress() then -- 3124
				self.archive.museumPhase = "return_cabinet" -- 3126
				self.archiveDirty = true -- 3127
			end -- 3127
			self:emit( -- 3129
				"museumStep", -- 3129
				{ -- 3129
					step = "lamp", -- 3129
					x = self.ox + mu.lampX, -- 3129
					persisted = self:canPersistProgress() -- 3129
				} -- 3129
			) -- 3129
			self:flashSet("灯 · 转向西窗", 1.8) -- 3130
		end -- 3130
		return -- 3132
	end -- 3132
	if self.phase == "museum-return" then -- 3132
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3132
			self.phase = "museum-knock" -- 3136
			self.phaseTick = 0 -- 3137
			self:emit( -- 3138
				"museumStep", -- 3138
				{ -- 3138
					step = "knock", -- 3138
					count = 1, -- 3138
					x = self.ox + mu.cabinetX, -- 3138
					persisted = self:canPersistProgress() -- 3138
				} -- 3138
			) -- 3138
			self:flashSet("回柜边 · 第一下", 0.8) -- 3139
		end -- 3139
		return -- 3141
	end -- 3141
	if self.phase == "museum-knock" then -- 3141
		self.phaseTick = self.phaseTick + 1 -- 3144
		if self.phaseTick == 8 then -- 3144
			self:emit( -- 3146
				"museumStep", -- 3146
				{ -- 3146
					step = "knock", -- 3146
					count = 2, -- 3146
					x = self.ox + mu.cabinetX, -- 3146
					persisted = self:canPersistProgress() -- 3146
				} -- 3146
			) -- 3146
			self:flashSet("回柜边 · 第二下", 0.8) -- 3147
		elseif self.phaseTick >= 36 then -- 3147
			self.phase = "museum-done" -- 3149
			self.phaseTick = 0 -- 3150
			if self:canPersistProgress() then -- 3150
				self.archive.museumSeen = true -- 3152
				self.archive.museumPhase = "done" -- 3153
				self.archiveDirty = true -- 3154
			end -- 3154
			self:emit( -- 3156
				"museumDone", -- 3156
				{ -- 3156
					steps = 4, -- 3156
					museumSeen = self.archive.museumSeen, -- 3156
					persisted = self:canPersistProgress() -- 3156
				} -- 3156
			) -- 3156
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3157
			self:log("博物馆 · 回柜边") -- 3158
		end -- 3158
		return -- 3160
	end -- 3160
	if interactHit then -- 3160
		self.museumReturn = true -- 3163
		self:requestRoom("prologue", "回柜边") -- 3164
	end -- 3164
end -- 3073
function Play.prototype.openTowerDoor(self) -- 3168
	self.towerDoorOpen = true -- 3169
	do -- 3169
		local i = 0 -- 3170
		while i < #self.boxes do -- 3170
			if self.boxes[i + 1].id == "tower_door" then -- 3170
				self.boxes[i + 1].hidden = true -- 3172
			end -- 3172
			i = i + 1 -- 3170
		end -- 3170
	end -- 3170
	self.run.story.segments.tower_door = true -- 3175
end -- 3168
function Play.prototype.writeTowerNames(self) -- 3178
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3179
end -- 3178
function Play.prototype.stepTower(self, dt, input) -- 3182
	local ____temp_104 -- 3183
	if self.room.story == nil then -- 3183
		____temp_104 = nil -- 3183
	else -- 3183
		____temp_104 = self.room.story.tower -- 3183
	end -- 3183
	local t = ____temp_104 -- 3183
	if t == nil then -- 3183
		return -- 3185
	end -- 3185
	if self.storyRoute == "soldier" and self.partner.alive then -- 3185
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3189
		local gap = targetX - self.partner.x -- 3190
		if math.abs(gap) > 2 then -- 3190
			local dir = gap > 0 and 1 or -1 -- 3192
			local stepDist = math.min( -- 3193
				math.abs(gap), -- 3193
				SOLDIER_SPEED * dt -- 3193
			) -- 3193
			self.partner.facing = dir -- 3194
			self.partner.vx = dir * SOLDIER_SPEED -- 3195
			local ____self_partner_105, ____x_106 = self.partner, "x" -- 3195
			____self_partner_105[____x_106] = ____self_partner_105[____x_106] + dir * stepDist -- 3196
		else -- 3196
			self.partner.vx = 0 -- 3198
			self.partner.facing = 1 -- 3199
		end -- 3199
	end -- 3199
	if self.phase == "tower-wait" then -- 3199
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3203
		if near and input.interact.pressed then -- 3203
			self.phase = "tower-knock" -- 3205
			self.phaseTick = 0 -- 3206
			self.knocks = 1 -- 3207
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3208
			self:flashSet("叩两下 · 第一声", 0.6) -- 3209
		end -- 3209
		return -- 3211
	end -- 3211
	if self.phase == "tower-knock" then -- 3211
		self.phaseTick = self.phaseTick + 1 -- 3214
		if self.phaseTick == TOWER_REPLY_TICK then -- 3214
			self.knocks = 2 -- 3216
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3217
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3218
		elseif self.phaseTick >= t.knockTicks then -- 3218
			self:openTowerDoor() -- 3220
			self.phase = "tower-enter" -- 3221
			self.phaseTick = 0 -- 3222
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3223
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3224
		end -- 3224
		return -- 3226
	end -- 3226
	if self.phase == "tower-enter" then -- 3226
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3226
			self.phase = "tower-desk" -- 3230
			self.phaseTick = 0 -- 3231
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3232
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3233
		end -- 3233
		return -- 3235
	end -- 3235
	if self.phase == "tower-desk" then -- 3235
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3238
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3239
		if not near or not input.interact.held then -- 3239
			self.deskHold = 0 -- 3241
			return -- 3242
		end -- 3242
		self.deskHold = self.deskHold + 1 -- 3244
		if self.deskHold == 12 then -- 3244
			self:flashSet("针套 · 放在桌上", 1) -- 3246
		elseif self.deskHold == 24 then -- 3246
			self:flashSet("指南针 · 压住纸条", 1) -- 3248
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3248
			self.towerHanded = true -- 3250
			self.deskHold = 0 -- 3251
			self.run.story.segments.tower_handover = true -- 3252
			self.phase = "tower-given" -- 3253
			self.phaseTick = 0 -- 3254
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3255
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3260
		end -- 3260
		return -- 3262
	end -- 3262
	if self.phase == "tower-given" then -- 3262
		local soldier = self.storyRoute == "soldier" -- 3267
		self.phaseTick = self.phaseTick + 1 -- 3268
		if self.phaseTick == TOWER_NAME_TICK then -- 3268
			self:writeTowerNames() -- 3270
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3271
		elseif self.phaseTick == 120 then -- 3271
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3273
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3273
			self.phase = "tower-end" -- 3275
			self.phaseTick = 0 -- 3276
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3277
			if not self.run.finished then -- 3277
				self.run.finished = true -- 3279
				local ending = soldier and "reunion" or "lamp" -- 3280
				self.run.story.ending = ending -- 3281
				local ____soldier_107 -- 3284
				if soldier then -- 3284
					____soldier_107 = self.run.story.segments.escort5 == true -- 3285
				else -- 3285
					____soldier_107 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3286
				end -- 3286
				local played = ____soldier_107 -- 3284
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3287
				if official then -- 3287
					if soldier then -- 3287
						self.run.archive.soldierCleared = true -- 3291
					else -- 3291
						self.run.archive.childCleared = true -- 3293
					end -- 3293
					self.archiveDirty = true -- 3295
				end -- 3295
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3297
				self:emit("endingReached", { -- 3298
					route = soldier and "soldier" or "child", -- 3299
					ending = ending, -- 3300
					official = official, -- 3301
					source = self.run.source, -- 3302
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3303
					childCleared = self.run.archive.childCleared, -- 3304
					soldierCleared = self.run.archive.soldierCleared, -- 3305
					artifactOwned = self.run.archive.artifactOwned, -- 3306
					equipped = self.equippedWeapon -- 3307
				}) -- 3307
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3309
			end -- 3309
		end -- 3309
		return -- 3312
	end -- 3312
	self.phaseTick = self.phaseTick + 1 -- 3314
	local held = input.interact.held or input.retry.held -- 3315
	if self.towerEndMustRelease then -- 3315
		if not held then -- 3315
			self.towerEndMustRelease = false -- 3318
		end -- 3318
		return -- 3320
	end -- 3320
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3322
	if self.phaseTick < waitTicks then -- 3322
		if input.interact.pressed or input.retry.pressed then -- 3322
			self.towerEndMustRelease = held -- 3325
		end -- 3325
		return -- 3327
	end -- 3327
	if input.interact.pressed or input.retry.pressed then -- 3327
		self.restartStory = true -- 3331
		self:requestRoom("prologue", "片尾再玩") -- 3332
		self:flashSet("回到序章", 1.4) -- 3333
	end -- 3333
end -- 3182
function Play.prototype.stepChase(self, dt, input) -- 3338
	if self.caughtT > 0 then -- 3338
		self.caughtT = self.caughtT - dt -- 3340
		if self.caughtT <= 0 then -- 3340
			self:recoverFromCaught() -- 3342
		end -- 3342
		return -- 3344
	end -- 3344
	if self.room.key == "village" then -- 3344
		self:stepScavChase() -- 3347
	elseif self.room.key == "forest" then -- 3347
		self:stepForestRoute() -- 3349
		self:stepDog(dt) -- 3350
		if self.player.x >= self.ox + 1450 then -- 3350
			self:requestRoom("tower", "到林缘北塔") -- 3353
			self:flashSet("林缘 · 北塔", 1.4) -- 3354
		end -- 3354
	end -- 3354
end -- 3338
function Play.prototype.stepScavChase(self) -- 3360
	local s = self.room.scavenger -- 3361
	if s == nil then -- 3361
		return -- 3363
	end -- 3363
	local p = self.player -- 3365
	if self.passed and p.x > self.ox + 440 then -- 3365
		if self.scavChase then -- 3365
			self.scavChase = false -- 3369
			self.scavState = "back" -- 3370
			self.scavT = 0 -- 3371
		end -- 3371
		return -- 3373
	end -- 3373
	local dx = p.x - self.scavX -- 3375
	local dist = math.abs(dx) -- 3376
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3377
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3378
	if not self.scavChase then -- 3378
		if visible then -- 3378
			self.scavSee = self.scavSee + 1 -- 3381
			if self.scavSee >= 24 then -- 3381
				self.scavChase = true -- 3383
				self.scavState = "chase" -- 3384
				self.scavTargetX = p.x -- 3385
				self:flashSet("他看见你了", 1.2) -- 3386
			end -- 3386
		else -- 3386
			self.scavSee = 0 -- 3389
		end -- 3389
		return -- 3391
	end -- 3391
	if hidden then -- 3391
		self.scavSee = 0 -- 3395
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3396
		self.scavT = self.scavT - 1 -- 3397
		if self.scavT <= 0 then -- 3397
			self.scavChase = false -- 3399
			self.scavState = "patrol" -- 3400
			self:flashSet("他失去了目标", 1) -- 3401
		end -- 3401
		return -- 3403
	end -- 3403
	local dir = p.x > self.scavX and 1 or -1 -- 3406
	self.scavX = self.scavX + dir * 96 / 60 -- 3407
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3407
		self:caught() -- 3409
		return -- 3410
	end -- 3410
end -- 3360
function Play.prototype.insideBurrow(self) -- 3414
	local p = self.player -- 3415
	local roof = FOREST_BURROW -- 3416
	local x = p.x - self.ox -- 3417
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3418
end -- 3414
function Play.prototype.stepDog(self, dt) -- 3424
	local ____temp_108 -- 3425
	if self.room.story == nil then -- 3425
		____temp_108 = nil -- 3425
	else -- 3425
		____temp_108 = self.room.story.dog -- 3425
	end -- 3425
	local dog = ____temp_108 -- 3425
	if dog == nil then -- 3425
		return -- 3427
	end -- 3427
	local p = self.player -- 3429
	local ox = self.ox -- 3430
	local dist = math.abs(p.x - self.dogX) -- 3431
	local inBurrowCover = self:insideBurrow() -- 3432
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3433
	local sheltered = inBurrowCover or inBrushCover -- 3437
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3438
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3439
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3440
	if self.dogState == "patrol" then -- 3440
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3442
		if self.dogX < dog.x0 then -- 3442
			self.dogX = dog.x0 -- 3444
			self.dogDir = 1 -- 3445
		elseif self.dogX > dog.x1 then -- 3445
			self.dogX = dog.x1 -- 3447
			self.dogDir = -1 -- 3448
		end -- 3448
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3450
		local twigOffsets = {235, 455, 865, 1115} -- 3451
		local nearTwig = false -- 3452
		local ti = 0 -- 3453
		do -- 3453
			ti = 0 -- 3454
			while ti < #twigOffsets do -- 3454
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3454
					nearTwig = true -- 3456
					break -- 3457
				end -- 3457
				ti = ti + 1 -- 3454
			end -- 3454
		end -- 3454
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3460
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3460
			self.dogState = "ear" -- 3462
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3463
			self.dogTargetX = p.x -- 3464
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3465
		end -- 3465
		return -- 3467
	end -- 3467
	if self.dogState == "ear" then -- 3467
		if sheltered then -- 3467
			self.dogState = "sniff" -- 3471
			self.dogT = 45 -- 3472
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3473
			return -- 3474
		end -- 3474
		self.dogT = self.dogT - 1 -- 3476
		if self.dogT <= 0 then -- 3476
			self.dogState = "chase" -- 3478
			self.dogTargetX = p.x -- 3479
			self:flashSet("狗追来了", 1.4) -- 3480
		end -- 3480
		return -- 3482
	end -- 3482
	if self.dogState == "chase" then -- 3482
		local dir = p.x > self.dogX and 1 or -1 -- 3485
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3486
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3486
			self:caught() -- 3488
			self.dogState = "sniff" -- 3489
			self.dogT = 60 -- 3490
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3490
			self.dogState = "sniff" -- 3492
			self.dogT = 60 -- 3493
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3494
		end -- 3494
		return -- 3496
	end -- 3496
	if self.dogState == "sniff" then -- 3496
		self.dogT = self.dogT - 1 -- 3499
		if self.dogT <= 0 then -- 3499
			self.dogState = "back" -- 3501
		end -- 3501
		return -- 3503
	end -- 3503
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3506
	self.dogX = self.dogX + dir * dog.speed * dt -- 3507
	if math.abs(self.dogX - dog.x0) < 2 then -- 3507
		self.dogX = dog.x0 -- 3509
		self.dogState = "patrol" -- 3510
	end -- 3510
end -- 3424
function Play.prototype.stepForestRoute(self) -- 3515
	local p = self.player -- 3516
	local ox = self.ox -- 3517
	if self.forestPath == "" then -- 3517
		if self:insideBurrow() then -- 3517
			self.forestPath = "burrow" -- 3520
			self.run.story.segments.forest_burrow = true -- 3521
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3522
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3523
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3523
			self.forestPath = "ditch" -- 3525
			self.run.story.segments.forest_ditch = true -- 3526
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3527
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3528
		end -- 3528
	end -- 3528
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3528
		self.waterSeen = true -- 3532
		self.run.story.segments.water_lantern = true -- 3533
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3534
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3535
	end -- 3535
end -- 3515
function Play.prototype.caught(self) -- 3539
	self.caughtT = 1 -- 3540
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3541
end -- 3539
function Play.prototype.recoverFromCaught(self) -- 3545
	local p = self.player -- 3546
	p.x = self.ox + 140 -- 3547
	p.y = 0 -- 3548
	p.vy = 0 -- 3549
	p.vx = 0 -- 3550
	p.onGround = true -- 3551
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3551
		self.scavX = self.room.scavenger.x0 -- 3553
		self.scavState = "patrol" -- 3554
		self.scavSee = 0 -- 3555
		self.scavChase = false -- 3556
		self.scavT = 0 -- 3557
	end -- 3557
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3557
		self.dogX = self.room.story.dog.x0 -- 3560
		self.dogState = "patrol" -- 3561
		self.dogT = 0 -- 3562
	end -- 3562
	self.cam.x = p.x -- 3564
	self.cam.y = p.y + CAM_LOOK_UP -- 3565
	self:flashSet("回到安全点", 1.2) -- 3566
end -- 3545
function Play.prototype.updateGate(self) -- 3570
	if self.room.key ~= "checkpoint" then -- 3570
		self.gateOpen = false -- 3572
		return -- 3573
	end -- 3573
	local function inZone(x) -- 3575
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3575
	end -- 3575
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3576
end -- 3570
function Play.prototype.addItem(self, kind) -- 3582
	local inv = self.run.inventory -- 3583
	if kind == "shield" then -- 3583
		if inv.shield >= TOOL_CAP then -- 3583
			return false -- 3586
		end -- 3586
		inv.shield = inv.shield + 1 -- 3588
		return true -- 3589
	end -- 3589
	if kind == "wedge" then -- 3589
		if inv.wedge >= CONSUMABLE_CAP then -- 3589
			return false -- 3593
		end -- 3593
		inv.wedge = inv.wedge + 1 -- 3595
		return true -- 3596
	end -- 3596
	if kind == "ammo" then -- 3596
		if inv.ammo >= CONSUMABLE_CAP then -- 3596
			return false -- 3600
		end -- 3600
		inv.ammo = inv.ammo + 1 -- 3602
		return true -- 3603
	end -- 3603
	if kind == "scrap" then -- 3603
		inv.scrap = inv.scrap + 1 -- 3607
		return true -- 3608
	end -- 3608
	if kind == "wood" then -- 3608
		inv.wood = inv.wood + 1 -- 3611
		return true -- 3612
	end -- 3612
	if kind == "bell" then -- 3612
		inv.bell = inv.bell + 1 -- 3615
		return true -- 3616
	end -- 3616
	if kind == "pass" then -- 3616
		inv.pass = inv.pass + 1 -- 3619
		return true -- 3620
	end -- 3620
	if kind == "quickbelt" then -- 3620
		inv.quickbelt = inv.quickbelt + 1 -- 3623
		return true -- 3624
	end -- 3624
	return false -- 3626
end -- 3582
function Play.prototype.findBox(self, id) -- 3629
	local i = 0 -- 3630
	do -- 3630
		i = 0 -- 3631
		while i < #self.boxes do -- 3631
			if self.boxes[i + 1].id == id then -- 3631
				return self.boxes[i + 1] -- 3633
			end -- 3633
			i = i + 1 -- 3631
		end -- 3631
	end -- 3631
	return nil -- 3636
end -- 3629
function Play.prototype.findWedgeTarget(self) -- 3640
	local best = nil -- 3641
	local bestD = 0 -- 3642
	local i = 0 -- 3643
	do -- 3643
		i = 0 -- 3644
		while i < #self.boxes do -- 3644
			do -- 3644
				local b = self.boxes[i + 1] -- 3645
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3645
					goto __continue560 -- 3647
				end -- 3647
				if not self:nearBox(b, 26) then -- 3647
					goto __continue560 -- 3650
				end -- 3650
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3652
				if best == nil or d < bestD then -- 3652
					best = b -- 3654
					bestD = d -- 3655
				end -- 3655
			end -- 3655
			::__continue560:: -- 3655
			i = i + 1 -- 3644
		end -- 3644
	end -- 3644
	return best -- 3658
end -- 3640
function Play.prototype.stepCraft(self, input) -- 3666
	local inv = self.run.inventory -- 3667
	local required = math.max( -- 3668
		6, -- 3668
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3668
	) -- 3668
	if self.craftT > 0 then -- 3668
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3668
			self.craftT = 0 -- 3672
			self:flashSet("制作中断", 0.8) -- 3673
			return true -- 3674
		end -- 3674
		self.craftT = self.craftT + 1 -- 3676
		if self.craftT >= required then -- 3676
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3676
				inv.scrap = inv.scrap - 1 -- 3679
				inv.wedge = inv.wedge + 1 -- 3680
				self:flashSet("制得木楔", 1.2) -- 3681
				self:log("制木楔") -- 3682
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3683
			end -- 3683
			self.craftT = 0 -- 3685
		end -- 3685
		return true -- 3687
	end -- 3687
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3687
		self.craftT = 1 -- 3690
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3691
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3692
		return true -- 3693
	end -- 3693
	return false -- 3695
end -- 3666
function Play.prototype.nearBox(self, b, reach) -- 3698
	local p = self.player -- 3699
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3700
end -- 3698
function Play.prototype.nearbyCampaignMechanism(self) -- 3706
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3706
		return nil -- 3707
	end -- 3707
	local p = self.player -- 3708
	local best = nil -- 3709
	local bestD = 1000000000 -- 3710
	local i = 0 -- 3711
	do -- 3711
		i = 0 -- 3712
		while i < #self.boxes do -- 3712
			do -- 3712
				local b = self.boxes[i + 1] -- 3713
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3713
					goto __continue574 -- 3715
				end -- 3715
				if not self:nearBox(b, b.interact.reach or 27) then -- 3715
					goto __continue574 -- 3718
				end -- 3718
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3720
				if d < bestD then -- 3720
					bestD = d -- 3722
					best = b -- 3723
				end -- 3723
			end -- 3723
			::__continue574:: -- 3723
			i = i + 1 -- 3712
		end -- 3712
	end -- 3712
	return best -- 3726
end -- 3706
function Play.prototype.stepCampaign(self, dt, input) -- 3730
	local wr = self.room -- 3731
	local p = self.player -- 3732
	if self.reloadT > 0 then -- 3732
		self.reloadT = self.reloadT - 1 -- 3734
	end -- 3734
	if self.bracedShield ~= nil then -- 3734
		self.bracedShield.x = p.x + p.facing * 26 -- 3738
		self.bracedShield.y = p.y -- 3739
		local shBox = __TS__ArrayFind( -- 3740
			self.boxes, -- 3740
			function(____, b) return b.id == "braced_shield" end -- 3740
		) -- 3740
		if shBox ~= nil then -- 3740
			shBox.x0 = self.bracedShield.x - 15 -- 3742
			shBox.x1 = self.bracedShield.x + 15 -- 3743
			shBox.y0 = self.bracedShield.y -- 3744
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3745
		end -- 3745
	end -- 3745
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3745
		self.run.route = "drygoods" -- 3751
		local ____self_run_111 = self.run -- 3752
		local ____opt_109 = self.run.props.s2_board -- 3752
		____self_run_111.joined = (____opt_109 and ____opt_109.broken) == true -- 3752
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3753
		self:log("转布行线") -- 3754
	end -- 3754
	if wr.key == "escort3" then -- 3754
		if input.interact.pressed and self:inCraftBenchReach() then -- 3754
			self:openCraftBench() -- 3760
			return -- 3761
		end -- 3761
		local ____temp_114 = self.storyRoute == "soldier" -- 3763
		if ____temp_114 then -- 3763
			local ____opt_112 = self.run.story.talents -- 3763
			____temp_114 = (____opt_112 and ____opt_112.deferred) == true -- 3763
		end -- 3763
		if ____temp_114 and p.x >= wr.minX + 940 then -- 3763
			self:triggerDeferredEscort3Draft() -- 3764
		end -- 3764
	end -- 3764
	local i = 0 -- 3768
	do -- 3768
		i = 0 -- 3769
		while i < #self.pickups do -- 3769
			do -- 3769
				local pk = self.pickups[i + 1] -- 3770
				if self.run.taken[pk.id] == true then -- 3770
					goto __continue588 -- 3772
				end -- 3772
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3774
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3775
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3775
					if not self:addItem(pk.kind) then -- 3775
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3779
						self:log("满包拒绝 " .. pk.kind) -- 3780
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3781
						goto __continue588 -- 3782
					end -- 3782
					self.run.taken[pk.id] = true -- 3784
					self:flashSet("拾取 " .. pk.label, 1) -- 3785
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3786
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3787
				end -- 3787
			end -- 3787
			::__continue588:: -- 3787
			i = i + 1 -- 3769
		end -- 3769
	end -- 3769
	self.calmConsumed = false -- 3791
	local ____temp_120 = self.partner.alive and self.run.joined -- 3792
	if ____temp_120 then -- 3792
		local ____opt_115 = self.room.campaign -- 3792
		local ____temp_119 = (____opt_115 and ____opt_115.chapter) == "S" -- 3793
		if not ____temp_119 then -- 3793
			local ____opt_117 = self.room.campaign -- 3793
			____temp_119 = (____opt_117 and ____opt_117.chapter) == "C" -- 3793
		end -- 3793
		____temp_120 = ____temp_119 -- 3792
	end -- 3792
	if ____temp_120 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3792
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3795
		local hadK1 = self.escort.knock1 -- 3796
		local hadK2 = self.escort.knock2 -- 3797
		self.calmConsumed = self.escort:update( -- 3798
			input, -- 3798
			p.x, -- 3798
			p.facing, -- 3798
			self.partner.x, -- 3798
			dist -- 3798
		) -- 3798
		if not hadK1 and self.escort.knock1 then -- 3798
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3800
		end -- 3800
		if not hadK2 and self.escort.knock2 then -- 3800
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3803
		end -- 3803
		self.partner.crouch = self.escort.crouchPose -- 3805
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3806
	end -- 3806
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3806
		self:campaignInteract() -- 3809
	end -- 3809
	self:stepCampaignCart(dt, input) -- 3811
	self:stepCampaignGoal() -- 3812
	self:campaignCheckpoint() -- 3813
end -- 3730
function Play.prototype.campaignCheckpoint(self) -- 3817
	local i = 0 -- 3818
	do -- 3818
		i = 0 -- 3819
		while i < #self.room.marks do -- 3819
			do -- 3819
				local m = self.room.marks[i + 1] -- 3820
				if m.kind ~= 0 then -- 3820
					goto __continue598 -- 3822
				end -- 3822
				local dx = self.player.x - m.x -- 3824
				local dy = self.player.y - m.y -- 3825
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3825
					self.checkpoint = m.x -- 3827
					self:captureCheckpoint(m.x) -- 3828
					self:flashSet("检查点", 1) -- 3829
				end -- 3829
			end -- 3829
			::__continue598:: -- 3829
			i = i + 1 -- 3819
		end -- 3819
	end -- 3819
end -- 3817
function Play.prototype.campaignInteract(self) -- 3835
	local b = self:nearbyCampaignMechanism() -- 3836
	if b ~= nil then -- 3836
		self:useInteract(b) -- 3838
		return -- 3839
	end -- 3839
	local inv = self.run.inventory -- 3841
	if inv.wedge > 0 then -- 3841
		local w = self:findWedgeTarget() -- 3843
		if w ~= nil then -- 3843
			local ____opt_121 = w.breakable -- 3843
			local extraHp = (____opt_121 and ____opt_121.wedgeHp or 1) + self:talentRank("salvage") -- 3845
			if w.breakable ~= nil then -- 3845
				local ____w_breakable_123, ____hp_124 = w.breakable, "hp" -- 3845
				____w_breakable_123[____hp_124] = ____w_breakable_123[____hp_124] + extraHp -- 3847
			end -- 3847
			inv.wedge = inv.wedge - 1 -- 3849
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3850
			self:flashSet( -- 3852
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3852
				1.2 -- 3852
			) -- 3852
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3853
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3854
			return -- 3855
		end -- 3855
		if self:isEscortRoom() then -- 3855
			local p = self.player -- 3858
			local wx = math.max( -- 3859
				self.room.minX + 64, -- 3859
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3859
			) -- 3859
			local hp = 1 + self:talentRank("salvage") -- 3860
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3861
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3862
			local ____self_boxes_125 = self.boxes -- 3862
			____self_boxes_125[#____self_boxes_125 + 1] = { -- 3863
				x0 = wx - 12, -- 3864
				x1 = wx + 12, -- 3865
				y0 = p.y, -- 3866
				y1 = p.y + 48, -- 3867
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3868
				label = "立起的木楔掩体", -- 3869
				id = wid, -- 3870
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3871
			} -- 3871
			inv.wedge = inv.wedge - 1 -- 3873
			self:flashSet( -- 3874
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3874
				1.2 -- 3874
			) -- 3874
			self:log("立木楔掩体") -- 3875
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3876
			return -- 3877
		end -- 3877
	end -- 3877
	if inv.ammo > 0 and self.reloadT > 0 then -- 3877
		self.reloadT = 0 -- 3882
		self:closeReloadPuzzle() -- 3883
		inv.ammo = inv.ammo - 1 -- 3884
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3885
		self:log("用备用弹包") -- 3886
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3887
		return -- 3888
	end -- 3888
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3890
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3890
		local p = self.player -- 3894
		local shHp = 1 + self:talentRank("salvage") -- 3895
		self.bracedShield = { -- 3896
			x = p.x + p.facing * 26, -- 3896
			y = p.y, -- 3896
			w = 30, -- 3896
			h = 64, -- 3896
			hp = shHp -- 3896
		} -- 3896
		local ____self_boxes_126 = self.boxes -- 3896
		____self_boxes_126[#____self_boxes_126 + 1] = { -- 3897
			x0 = self.bracedShield.x - 15, -- 3898
			x1 = self.bracedShield.x + 15, -- 3898
			y0 = p.y, -- 3899
			y1 = p.y + 64, -- 3899
			depth = {min = -46, max = 46}, -- 3899
			label = "架起的残盾", -- 3899
			id = "braced_shield", -- 3899
			soft = true -- 3900
		} -- 3900
		inv.shield = inv.shield - 1 -- 3902
		self:flashSet( -- 3903
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3903
			1.2 -- 3903
		) -- 3903
		self:log("架残盾") -- 3904
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3905
		return -- 3906
	end -- 3906
	if inv.pass > 0 and self.run.joined == false then -- 3906
		inv.pass = inv.pass - 1 -- 3909
		self.run.joined = true -- 3910
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3911
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3912
		return -- 3913
	end -- 3913
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3915
end -- 3835
function Play.prototype.useInteract(self, b) -- 3918
	local kind = b.interact == nil and "" or b.interact.kind -- 3919
	local wr = self.room -- 3920
	if kind == "open_board" then -- 3920
		b.broken = true -- 3922
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3923
		for ____, cover in ipairs(self.boxes) do -- 3924
			if cover.id == "s2_board_cover" then -- 3924
				cover.broken = false -- 3926
				cover.hidden = false -- 3927
			end -- 3927
		end -- 3927
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3930
		self.run.joined = true -- 3931
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3932
		self:log("放下窗板") -- 3933
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3934
		return -- 3935
	end -- 3935
	if kind == "lower_curtain" then -- 3935
		for ____, curtain in ipairs(self.boxes) do -- 3938
			if curtain.id == "c2_curtain" then -- 3938
				curtain.broken = false -- 3940
				curtain.hidden = false -- 3941
			end -- 3941
		end -- 3941
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3944
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3945
		self:log("放下木帘") -- 3946
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3947
		return -- 3948
	end -- 3948
	if kind == "raise_latch" then -- 3948
		if wr.key == "c2-granary" and not self.cartDocked then -- 3948
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3952
			return -- 3953
		end -- 3953
		b.broken = true -- 3955
		self.objectiveDone = true -- 3956
		if wr.key == "c1-yard" then -- 3956
			self.run.c1Latch = true -- 3959
			self.run.joined = true -- 3960
			for ____, door in ipairs(self.boxes) do -- 3961
				if door.id == "c1_door" then -- 3961
					door.broken = true -- 3963
				end -- 3963
			end -- 3963
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3966
		else -- 3966
			self.run.c2Latch = true -- 3968
			self.run.joined = true -- 3969
		end -- 3969
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3971
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3972
		self:log("抬闩") -- 3973
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3974
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3975
	end -- 3975
end -- 3918
function Play.prototype.stepCampaignCart(self, dt, input) -- 3980
	local wr = self.room -- 3981
	local c = wr.cart -- 3982
	if c.bodyW <= 0 then -- 3982
		return -- 3984
	end -- 3984
	local p = self.player -- 3986
	local handleX = self.cartAxle + c.handleOffset -- 3987
	if not self.gripping then -- 3987
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3987
			self.gripping = true -- 3991
			self:flashSet("握住车柄 · 往右推车", 1) -- 3992
		end -- 3992
		return -- 3994
	end -- 3994
	if input.interact.pressed then -- 3994
		self.gripping = false -- 3997
		self:flashSet("松手", 0.5) -- 3998
		return -- 3999
	end -- 3999
	if not self.cartDocked then -- 3999
		if input.moveX ~= 0 and not self:stuckCart() then -- 3999
			self.cartAxle = math.max( -- 4003
				c.startX, -- 4003
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 4003
			) -- 4003
		end -- 4003
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 4003
			self.cartExposed = true -- 4008
			local gun = nil -- 4009
			local gi = 0 -- 4010
			do -- 4010
				gi = 0 -- 4011
				while gi < #self.enemies do -- 4011
					local e = self.enemies[gi + 1] -- 4012
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4012
						gun = e -- 4014
						break -- 4015
					end -- 4015
					gi = gi + 1 -- 4011
				end -- 4011
			end -- 4011
			if gun ~= nil then -- 4011
				self:campaignEnemyFire(gun) -- 4019
			end -- 4019
		end -- 4019
		p.x = self.cartAxle + c.handleOffset -- 4022
		p.y = c.baseY -- 4023
		p.depth = c.depth or 0 -- 4024
		p.vx = 0 -- 4025
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4025
			self.cartAxle = c.endX -- 4027
			self.cartDocked = true -- 4028
			self.gripping = false -- 4029
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4030
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4031
			self:flashSet("车轮入窝", 1.2) -- 4032
			self:log("车轮入窝") -- 4033
		end -- 4033
	end -- 4033
end -- 3980
function Play.prototype.stuckCart(self) -- 4039
	local i = 0 -- 4040
	do -- 4040
		i = 0 -- 4041
		while i < #self.boxes do -- 4041
			do -- 4041
				local b = self.boxes[i + 1] -- 4042
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4042
					goto __continue641 -- 4044
				end -- 4044
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4046
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4046
					return true -- 4048
				end -- 4048
			end -- 4048
			::__continue641:: -- 4048
			i = i + 1 -- 4041
		end -- 4041
	end -- 4041
	return false -- 4051
end -- 4039
function Play.prototype.stepCampaignGoal(self) -- 4055
	local wr = self.room -- 4056
	local c = wr.campaign -- 4057
	if c == nil then -- 4057
		return -- 4059
	end -- 4059
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4059
		self.objectiveDone = true -- 4062
	end -- 4062
	if c.goal == "reach_exit" then -- 4062
		self.objectiveDone = true -- 4065
	end -- 4065
	if not self.objectiveDone then -- 4065
		return -- 4068
	end -- 4068
	local p = self.player -- 4070
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4071
	if p.x < c.exitX or not partnerOk then -- 4071
		return -- 4073
	end -- 4073
	if self.run.story.segments[wr.key] ~= true then -- 4073
		self.run.story.segments[wr.key] = true -- 4077
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4078
	end -- 4078
	if wr.key == "escort5" then -- 4078
		self.escortDone = true -- 4082
		self.run.story.escortDone = true -- 4083
	end -- 4083
	if c.next ~= nil and c.next ~= "" then -- 4083
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4086
		self:flashSet("过关 · " .. c.next, 1.2) -- 4087
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4087
		self:requestRoom("gate", "军粮棚出口") -- 4090
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4091
	elseif not self.run.finished then -- 4091
		self.run.finished = true -- 4093
		self:flashSet( -- 4094
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4094
			2 -- 4094
		) -- 4094
		self:log("军粮棚清完 · 回城门") -- 4095
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4096
	end -- 4096
end -- 4055
function Play.prototype.stepCampaignPartner(self, dt) -- 4101
	local a = self.partner -- 4102
	local wr = self.room -- 4103
	local cp = wr.companion -- 4104
	if not a.alive then -- 4104
		return -- 4106
	end -- 4106
	local p = self.player -- 4108
	if self.craftBench.active then -- 4108
		a.vx = 0 -- 4111
		return -- 4112
	end -- 4112
	local wait = false -- 4114
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4115
	local targetDepth = p.depth -- 4116
	if self.run.joined == false then -- 4116
		wait = true -- 4118
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4119
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4120
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4120
		wait = true -- 4122
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4123
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4124
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4124
		wait = true -- 4126
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4127
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4128
	end -- 4128
	local bypass = cp and cp.groundBypass -- 4130
	if bypass ~= nil then -- 4130
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4130
			targetX = math.min( -- 4134
				targetX, -- 4134
				math.max(a.x, p.x - 52) -- 4134
			) -- 4134
		end -- 4134
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4136
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4139
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4140
		local lastDepth = a.depth -- 4141
		local lastX = a.x -- 4142
		a.h = CHILD_H -- 4143
		a.crouch = false -- 4144
		self:slideDepth( -- 4145
			a, -- 4145
			math.max( -- 4145
				-depthStep, -- 4145
				math.min(depthStep, walkDepth - lastDepth) -- 4145
			) -- 4145
		) -- 4145
		local dx = targetX - a.x -- 4146
		if math.abs(dx) > (wait and 18 or 74) then -- 4146
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4148
			a.facing = dx > 0 and 1 or -1 -- 4149
			self:slideX( -- 4150
				a, -- 4150
				a.facing * math.min( -- 4150
					math.abs(dx), -- 4150
					speed * dt -- 4150
				) -- 4150
			) -- 4150
		end -- 4150
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4152
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4153
		self:fallY(a, dt) -- 4154
		return -- 4155
	end -- 4155
	if self.partnerStuck > 0.3 then -- 4155
		a.x = a.x + a.facing * 44 -- 4159
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4160
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4161
		self.partnerLaneHold = 1.1 -- 4162
		self.partnerStuck = 0 -- 4163
	end -- 4163
	if self.partnerLaneHold > 0 then -- 4163
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4166
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4167
	end -- 4167
	local dx = targetX - a.x -- 4169
	local stopTol = wait and 18 or 74 -- 4170
	if math.abs(dx) > stopTol then -- 4170
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4172
		local before = a.x -- 4173
		a.vx = dx > 0 and speed or -speed -- 4174
		a.facing = dx > 0 and 1 or -1 -- 4175
		self:slideX(a, a.vx * dt) -- 4176
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4176
			a.vy = CHILD_JUMP -- 4179
			a.onGround = false -- 4180
		end -- 4180
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4182
	else -- 4182
		a.vx = 0 -- 4184
		self.partnerStuck = 0 -- 4185
	end -- 4185
	local dz = targetDepth - a.depth -- 4187
	if math.abs(dz) > 6 then -- 4187
		local step = math.max( -- 4189
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4189
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4189
		) -- 4189
		a.depth = a.depth + step -- 4190
	end -- 4190
	a.depthSpeed = 0 -- 4192
	a.h = CHILD_H -- 4193
	a.crouch = false -- 4194
	self:fallY(a, dt) -- 4195
end -- 4101
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4199
	local p = self.player -- 4200
	local i = 0 -- 4201
	do -- 4201
		i = 0 -- 4202
		while i < #self.enemies and not self.escortFailed do -- 4202
			do -- 4202
				local e = self.enemies[i + 1] -- 4203
				if e.kind == "target" then -- 4203
					if not e.alive then -- 4203
						if e.hitT > 0 then -- 4203
							e.hitT = e.hitT - dt -- 4208
						end -- 4208
						if e.hitT <= 0 then -- 4208
							e.alive = true -- 4211
							e.hitT = 0 -- 4212
						end -- 4212
					end -- 4212
					goto __continue672 -- 4215
				end -- 4215
				if not e.alive then -- 4215
					goto __continue672 -- 4218
				end -- 4218
				if e.kind == "breaker" then -- 4218
					self:stepBreaker(e, dt) -- 4221
					goto __continue672 -- 4222
				end -- 4222
				if e.kind == "shield" then -- 4222
					self:stepShield(e, dt, input) -- 4225
					goto __continue672 -- 4226
				end -- 4226
				local dx = e.x - p.x -- 4229
				if not e.awake then -- 4229
					if math.abs(dx) > 520 then -- 4229
						goto __continue672 -- 4232
					end -- 4232
					e.awake = true -- 4234
					e.fireCd = 48 -- 4235
					goto __continue672 -- 4236
				end -- 4236
				if math.abs(dx) > ENEMY_RANGE then -- 4236
					goto __continue672 -- 4239
				end -- 4239
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4239
					goto __continue672 -- 4244
				end -- 4244
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4244
					goto __continue672 -- 4247
				end -- 4247
				if self:blockedShot(e, p) then -- 4247
					if e.warnT > 0 then -- 4247
						e.warnT = 0 -- 4253
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4254
					end -- 4254
					goto __continue672 -- 4256
				end -- 4256
				if e.warnT > 0 then -- 4256
					e.warnT = e.warnT - 1 -- 4259
					if e.warnT <= 0 then -- 4259
						self:campaignEnemyFire(e) -- 4261
					end -- 4261
				elseif e.fireCd > 0 then -- 4261
					e.fireCd = e.fireCd - 1 -- 4264
					if e.fireCd <= 0 then -- 4264
						e.warnT = WARN_TICKS -- 4266
					end -- 4266
				else -- 4266
					e.fireCd = 40 -- 4269
				end -- 4269
			end -- 4269
			::__continue672:: -- 4269
			i = i + 1 -- 4202
		end -- 4202
	end -- 4202
end -- 4199
function Play.prototype.blockedShot(self, e, p) -- 4275
	local eDepth = e.depth or 0 -- 4276
	local ex = e.x -- 4277
	local ey = e.y + e.h * 0.62 -- 4279
	local px = p.x -- 4280
	local py = p.y + p.h * 0.55 -- 4281
	local dx = px - ex -- 4282
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4283
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4284
	if len < 0.01 then -- 4284
		return false -- 4286
	end -- 4286
	local ray = { -- 4290
		x = ex, -- 4291
		y = ey, -- 4291
		dx = dx / len, -- 4292
		dy = (py - ey) / len, -- 4292
		depth = eDepth, -- 4293
		dDepth = (p.depth - eDepth) / len -- 4293
	} -- 4293
	local best = -1 -- 4295
	local j = 0 -- 4296
	do -- 4296
		j = 0 -- 4297
		while j < #self.boxes do -- 4297
			do -- 4297
				local b = self.boxes[j + 1] -- 4298
				if b.broken == true or b.passable == true or b.hidden == true then -- 4298
					goto __continue695 -- 4300
				end -- 4300
				if b.id == "braced_shield" then -- 4300
					goto __continue695 -- 4305
				end -- 4305
				local t = hitBox(ray, b) -- 4307
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4307
					best = t -- 4311
				end -- 4311
			end -- 4311
			::__continue695:: -- 4311
			j = j + 1 -- 4297
		end -- 4297
	end -- 4297
	return best >= 0 -- 4314
end -- 4275
function Play.prototype.campaignEnemyFire(self, e) -- 4317
	local p = self.player -- 4318
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4319
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4319
		local ____self_bracedShield_131, ____hp_132 = self.bracedShield, "hp" -- 4319
		____self_bracedShield_131[____hp_132] = ____self_bracedShield_131[____hp_132] - 1 -- 4321
		if self.bracedShield.hp <= 0 then -- 4321
			self.boxes = __TS__ArrayFilter( -- 4323
				self.boxes, -- 4323
				function(____, b) return b.id ~= "braced_shield" end -- 4323
			) -- 4323
			self.bracedShield = nil -- 4324
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4325
		else -- 4325
			self:flashSet( -- 4327
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4327
				1 -- 4327
			) -- 4327
		end -- 4327
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4329
		return -- 4330
	end -- 4330
	if self:blockedShot(e, p) then -- 4330
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4333
		return -- 4334
	end -- 4334
	local cover = self:blockedByCover(e, p) -- 4336
	if cover ~= nil and self.coverHug then -- 4336
		self.coveredFlash = 0.5 -- 4338
		self:flashSet("掩体挡下", 0.6) -- 4339
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4340
		return -- 4345
	end -- 4345
	if self.invulnT > 0 then -- 4345
		return -- 4348
	end -- 4348
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4350
	self.craftT = 0 -- 4351
	self.hp = self.hp - 1 -- 4352
	self:emit("actorHit", { -- 4353
		target = "player", -- 4353
		amount = 1, -- 4353
		hp = self.hp, -- 4353
		maxHp = self.maxHp, -- 4353
		enemyX = e.x -- 4353
	}) -- 4353
	self:flashSet( -- 4354
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4354
		0.8 -- 4354
	) -- 4354
	if self.hp <= 0 then -- 4354
		self:campaignFailed() -- 4356
	end -- 4356
end -- 4317
function Play.prototype.stepShield(self, e, dt, input) -- 4361
	local p = self.player -- 4362
	local dx = p.x - e.x -- 4363
	local adx = math.abs(dx) -- 4364
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4367
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4368
	if adx > 44 then -- 4368
		local before = e.x -- 4370
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4371
		local nextX = math.max( -- 4372
			self.room.minX + 16, -- 4372
			math.min(self.room.maxX - 16, e.x + stepX) -- 4372
		) -- 4372
		if not self:enemyBlockedAtX(e, nextX) then -- 4372
			e.x = nextX -- 4374
		end -- 4374
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4374
			e.depth = math.max( -- 4378
				-32, -- 4378
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4378
			) -- 4378
		end -- 4378
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4378
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4383
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4384
		if not rollDodges and self.invulnT <= 0 then -- 4384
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
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4390
				0.8 -- 4390
			) -- 4390
			if self.hp <= 0 then -- 4390
				self:campaignFailed() -- 4392
				return -- 4393
			end -- 4393
		end -- 4393
		e.swingT = 70 -- 4396
	end -- 4396
	if (e.swingT or 0) > 0 then -- 4396
		e.swingT = (e.swingT or 0) - 1 -- 4399
	end -- 4399
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4399
		local dd = p.depth - (e.depth or 0) -- 4402
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4403
	end -- 4403
end -- 4361
function Play.prototype.stepBreaker(self, e, dt) -- 4408
	local p = self.player -- 4409
	if e.awake ~= true then -- 4409
		if math.abs(p.x - e.x) < 560 then -- 4409
			e.awake = true -- 4412
		else -- 4412
			return -- 4414
		end -- 4414
	end -- 4414
	local target = nil -- 4417
	local bestD = 1000000000 -- 4418
	local i = 0 -- 4419
	do -- 4419
		i = 0 -- 4420
		while i < #self.boxes do -- 4420
			do -- 4420
				local b = self.boxes[i + 1] -- 4421
				if b.breakable == nil or b.broken == true then -- 4421
					goto __continue722 -- 4423
				end -- 4423
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4425
				if d < bestD then -- 4425
					bestD = d -- 4427
					target = b -- 4428
				end -- 4428
			end -- 4428
			::__continue722:: -- 4428
			i = i + 1 -- 4420
		end -- 4420
	end -- 4420
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4431
	local dx = tx - e.x -- 4432
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4433
	if math.abs(dx) > reach then -- 4433
		local before = e.x -- 4435
		local nextX = math.max( -- 4436
			self.room.minX + 16, -- 4436
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4436
		) -- 4436
		if not self:enemyBlockedAtX(e, nextX) then -- 4436
			e.x = nextX -- 4438
		end -- 4438
		if math.abs(e.x - before) < 0.3 then -- 4438
			e.depth = math.max( -- 4441
				-32, -- 4441
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4441
			) -- 4441
		end -- 4441
	elseif (e.swingT or 0) <= 0 then -- 4441
		e.swingT = 64 -- 4444
		if target ~= nil then -- 4444
			self:damageProp(target, 2) -- 4446
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4446
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4449
			self.craftT = 0 -- 4450
			self.hp = self.hp - 1 -- 4451
			self:emit("actorHit", { -- 4452
				target = "player", -- 4452
				amount = 1, -- 4452
				hp = self.hp, -- 4452
				maxHp = self.maxHp, -- 4452
				enemyX = e.x -- 4452
			}) -- 4452
			self:flashSet("破障手近身", 0.8) -- 4453
			if self.hp <= 0 then -- 4453
				self:campaignFailed() -- 4455
				return -- 4456
			end -- 4456
		end -- 4456
	end -- 4456
	if (e.swingT or 0) > 0 then -- 4456
		e.swingT = (e.swingT or 0) - 1 -- 4461
	end -- 4461
end -- 4408
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4466
	local half = e.w * 0.5 -- 4467
	local d = e.depth or 0 -- 4468
	local i = 0 -- 4469
	do -- 4469
		i = 0 -- 4470
		while i < #self.boxes do -- 4470
			do -- 4470
				local b = self.boxes[i + 1] -- 4471
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4471
					goto __continue735 -- 4473
				end -- 4473
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4473
					goto __continue735 -- 4476
				end -- 4476
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4476
					return true -- 4479
				end -- 4479
			end -- 4479
			::__continue735:: -- 4479
			i = i + 1 -- 4470
		end -- 4470
	end -- 4470
	return false -- 4482
end -- 4466
function Play.prototype.campaignFailed(self) -- 4485
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4485
		if self.escortFailed then -- 4485
			return -- 4490
		end -- 4490
		if self.useEscortDeathSummary then -- 4490
			local story = self.run.story -- 4492
			local st = story.talents -- 4493
			local ranksCopy = { -- 4494
				vitality = st and st.ranks.vitality or 0, -- 4495
				guard = st and st.ranks.guard or 0, -- 4496
				stride = st and st.ranks.stride or 0, -- 4497
				focus = st and st.ranks.focus or 0, -- 4498
				push_force = st and st.ranks.push_force or 0, -- 4499
				echo_wide = st and st.ranks.echo_wide or 0, -- 4500
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4501
				salvage = st and st.ranks.salvage or 0 -- 4502
			} -- 4502
			local cleared = 0 -- 4504
			local segKeys = { -- 4505
				"escort1", -- 4505
				"escort2", -- 4505
				"escort3", -- 4505
				"escort4", -- 4505
				"escort5" -- 4505
			} -- 4505
			local si = 0 -- 4506
			do -- 4506
				si = 0 -- 4507
				while si < #segKeys do -- 4507
					if story.segments[segKeys[si + 1]] == true then -- 4507
						cleared = cleared + 1 -- 4509
					end -- 4509
					si = si + 1 -- 4507
				end -- 4507
			end -- 4507
			self.escortFailed = true -- 4512
			self.escortFailedTicks = 0 -- 4513
			self.talentModalActive = false -- 4514
			self.craftBench.active = false -- 4515
			self.reloadT = 0 -- 4516
			self:closeReloadPuzzle() -- 4517
			self.gripping = false -- 4518
			self.escortSummary = { -- 4519
				roomKey = self.room.key, -- 4520
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4521
				seed = st ~= nil and st.randomState or self.run.seed, -- 4522
				equippedWeapon = self.equippedWeapon, -- 4523
				segmentsCleared = cleared, -- 4524
				ranks = ranksCopy -- 4525
			} -- 4525
			self:resetEscortAttempt() -- 4527
			self:flashSet("折返山道 · 重整再赴", 2) -- 4528
			self:log("男主线折返 · 展示小结") -- 4529
			self:emit("campaignFailed", { -- 4530
				room = self.room.key, -- 4531
				hp = 0, -- 4531
				maxHp = self.maxHp, -- 4531
				reset = true, -- 4532
				to = "escort1", -- 4532
				route = self.storyRoute, -- 4532
				summary = true -- 4532
			}) -- 4532
			return -- 4534
		end -- 4534
		self:restartEscortRun() -- 4536
		return -- 4537
	end -- 4537
	local p = self.player -- 4539
	self.hp = self.maxHp -- 4540
	self.invulnT = INVULN_RESPAWN_TICKS -- 4541
	self.reloadT = 0 -- 4542
	self:closeReloadPuzzle() -- 4543
	self.gripping = false -- 4544
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4545
	self:log("被击倒") -- 4546
	p.x = self.room.minX + 90 -- 4547
	p.y = 0 -- 4548
	p.depth = 0 -- 4549
	p.vx = 0 -- 4550
	p.vy = 0 -- 4551
	p.onGround = true -- 4552
	p.rollT = 0 -- 4553
	self.partner.x = p.x - 50 -- 4554
	self.partner.y = 0 -- 4555
	self.partner.depth = 0 -- 4556
	self.cam.x = p.x -- 4557
	local i = 0 -- 4558
	do -- 4558
		i = 0 -- 4559
		while i < #self.enemies do -- 4559
			do -- 4559
				local e = self.enemies[i + 1] -- 4560
				if not e.alive then -- 4560
					goto __continue747 -- 4562
				end -- 4562
				e.x = e.homeX == nil and e.x or e.homeX -- 4564
				e.warnT = 0 -- 4565
				e.fireCd = 40 -- 4566
				e.swingT = 0 -- 4567
				e.awake = false -- 4568
			end -- 4568
			::__continue747:: -- 4568
			i = i + 1 -- 4559
		end -- 4559
	end -- 4559
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4570
end -- 4485
function Play.prototype.isEscortRoom(self) -- 4574
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4575
end -- 4574
function Play.prototype.confirmEscortRestart(self) -- 4579
	if not self.escortFailed then -- 4579
		return false -- 4581
	end -- 4581
	self:requestRoom("escort1", "男主线失败重开") -- 4583
	return true -- 4584
end -- 4579
function Play.prototype.restartEscortRun(self) -- 4588
	self:resetEscortAttempt() -- 4589
	self:requestRoom("escort1", "男主线失败重开") -- 4590
end -- 4588
function Play.prototype.resetEscortAttempt(self) -- 4598
	local story = self.run.story -- 4599
	local inv = self.run.inventory -- 4600
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4601
	local nextAttempt = prevAttempt + 1 -- 4602
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4603
	if vitBonus > 0 then -- 4603
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4605
		story.maxHp = self.maxHp -- 4606
	end -- 4606
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4608
	self.hp = self.maxHp -- 4609
	story.hp = self.maxHp -- 4610
	story.cp = nil -- 4611
	self.checkpointSnap = nil -- 4612
	story.carry = false -- 4613
	self.carryOn = false -- 4614
	story.craftedWeapon = "" -- 4615
	self.equippedWeapon = "standard_gun" -- 4616
	story.equippedWeapon = "standard_gun" -- 4617
	story.escortDone = false -- 4618
	self.escortDone = false -- 4619
	story.segments = {} -- 4620
	inv.wood = 0 -- 4621
	inv.bell = 0 -- 4622
	inv.scrap = 0 -- 4623
	inv.wedge = 0 -- 4624
	inv.ammo = 0 -- 4625
	inv.quickbelt = 0 -- 4626
	inv.shield = 0 -- 4627
	inv.pass = 0 -- 4628
	local taken = self.run.taken -- 4629
	local keys = __TS__ObjectKeys(taken) -- 4630
	local i = 0 -- 4631
	do -- 4631
		i = 0 -- 4632
		while i < #keys do -- 4632
			local k = keys[i + 1] -- 4633
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4633
				__TS__Delete(taken, k) -- 4635
			end -- 4635
			i = i + 1 -- 4632
		end -- 4632
	end -- 4632
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4638
	do -- 4638
		i = 0 -- 4639
		while i < #propKeys do -- 4639
			local pk = propKeys[i + 1] -- 4640
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4640
				__TS__Delete(self.run.props, pk) -- 4643
			end -- 4643
			i = i + 1 -- 4639
		end -- 4639
	end -- 4639
	self.bracedShield = nil -- 4646
	self.talentModalActive = false -- 4647
	self.run.joined = true -- 4648
	self.reloadT = 0 -- 4649
	self:closeReloadPuzzle() -- 4650
	self.gripping = false -- 4651
	self.sessionDirty = true -- 4652
	self:flashSet( -- 4653
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4653
		2 -- 4653
	) -- 4653
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4654
	if not self.useEscortDeathSummary then -- 4654
		self:emit("campaignFailed", { -- 4656
			room = self.room.key, -- 4657
			hp = 0, -- 4657
			maxHp = self.maxHp, -- 4657
			reset = true, -- 4658
			to = "escort1", -- 4658
			route = self.storyRoute, -- 4658
			attempt = nextAttempt -- 4658
		}) -- 4658
	end -- 4658
end -- 4598
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4664
	local i = 0 -- 4665
	do -- 4665
		i = 0 -- 4666
		while i < #self.enemies do -- 4666
			do -- 4666
				if i == skipIndex then -- 4666
					goto __continue764 -- 4668
				end -- 4668
				local e = self.enemies[i + 1] -- 4670
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4670
					goto __continue764 -- 4672
				end -- 4672
				e.awake = true -- 4674
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4675
				e.warnT = 0 -- 4676
			end -- 4676
			::__continue764:: -- 4676
			i = i + 1 -- 4666
		end -- 4666
	end -- 4666
end -- 4664
function Play.prototype.stepEnemies(self, dt, input) -- 4680
	local i = 0 -- 4681
	do -- 4681
		i = 0 -- 4682
		while i < #self.enemies do -- 4682
			local e = self.enemies[i + 1] -- 4683
			if e.hitT > 0 then -- 4683
				e.hitT = e.hitT - dt -- 4685
			end -- 4685
			i = i + 1 -- 4682
		end -- 4682
	end -- 4682
	if self.coveredFlash > 0 then -- 4682
		self.coveredFlash = self.coveredFlash - dt -- 4689
	end -- 4689
	if self.isCampaign then -- 4689
		self:stepCampaignEnemies(dt, input) -- 4692
		return -- 4693
	end -- 4693
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4693
		return -- 4697
	end -- 4697
	do -- 4697
		i = 0 -- 4699
		while i < #self.enemies do -- 4699
			do -- 4699
				local e = self.enemies[i + 1] -- 4700
				if not e.alive then -- 4700
					goto __continue775 -- 4702
				end -- 4702
				if e.warnT > 0 then -- 4702
					e.warnT = e.warnT - 1 -- 4705
					if e.warnT <= 0 then -- 4705
						self:enemyFire(e, input) -- 4707
					end -- 4707
					goto __continue775 -- 4709
				end -- 4709
				if e.fireCd > 0 then -- 4709
					e.fireCd = e.fireCd - 1 -- 4712
					if e.fireCd <= 0 then -- 4712
						e.warnT = WARN_TICKS -- 4714
					end -- 4714
				else -- 4714
					e.warnT = WARN_TICKS -- 4718
				end -- 4718
			end -- 4718
			::__continue775:: -- 4718
			i = i + 1 -- 4699
		end -- 4699
	end -- 4699
end -- 4680
function Play.prototype.enemyFire(self, e, input) -- 4724
	local p = self.player -- 4725
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4725
		self:flashSet("枪声响在远处", 0.4) -- 4727
		e.fireCd = FIRE_COOLDOWN -- 4728
		return -- 4729
	end -- 4729
	if self:blockedShot(e, p) then -- 4729
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4732
		e.fireCd = FIRE_COOLDOWN -- 4733
		return -- 4734
	end -- 4734
	local cover = self:blockedByCover(e, p) -- 4737
	local hugging = cover ~= nil -- 4738
	self.coverBlocking = hugging -- 4739
	local covered = hugging and input.cover.held -- 4740
	if covered then -- 4740
		self.coveredFlash = 0.5 -- 4742
		self:flashSet("掩体挡下", 0.5) -- 4743
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4744
		e.fireCd = FIRE_COOLDOWN -- 4749
		return -- 4750
	end -- 4750
	if self.invulnT > 0 then -- 4750
		e.fireCd = FIRE_COOLDOWN -- 4753
		return -- 4754
	end -- 4754
	self.invulnT = INVULN_HIT_TICKS -- 4756
	self.hp = self.hp - 1 -- 4757
	self:emit("actorHit", { -- 4758
		target = "player", -- 4758
		amount = 1, -- 4758
		hp = self.hp, -- 4758
		maxHp = self.maxHp, -- 4758
		enemyX = e.x -- 4758
	}) -- 4758
	self:flashSet( -- 4759
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4759
		0.7 -- 4759
	) -- 4759
	e.fireCd = FIRE_COOLDOWN -- 4760
	if self.hp <= 0 then -- 4760
		self:gateFailed() -- 4762
	end -- 4762
end -- 4724
function Play.prototype.blockedByCover(self, enemy, p) -- 4767
	local b = self:coverAt(p) -- 4768
	if b == nil then -- 4768
		return nil -- 4770
	end -- 4770
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4772
end -- 4767
function Play.prototype.gateFailed(self) -- 4776
	local ____temp_149 -- 4777
	if self.room.story == nil then -- 4777
		____temp_149 = nil -- 4777
	else -- 4777
		____temp_149 = self.room.story.gate -- 4777
	end -- 4777
	local g = ____temp_149 -- 4777
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4778
	self.hp = self.maxHp -- 4779
	self.gateTick = 0 -- 4780
	self.gateSpawned = 0 -- 4781
	self.enemies = {} -- 4782
	self.gateFailCount = self.gateFailCount + 1 -- 4783
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4785
	self.player.y = 0 -- 4786
	self.player.vy = 0 -- 4787
	self.player.depth = 0 -- 4788
	self.player.depthSpeed = 0 -- 4789
	self.player.onGround = true -- 4790
	self.player.crouch = false -- 4791
	self.player.h = SOLDIER_H -- 4792
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4793
	self.partner.y = 0 -- 4794
	self.partner.vy = 0 -- 4795
	self.partner.depth = 0 -- 4796
	self.partner.depthSpeed = 0 -- 4797
	self.partner.onGround = true -- 4798
	self.cam.x = self.player.x -- 4799
	self.phase = "gate-idle" -- 4800
	self.phaseTick = 0 -- 4801
	self.coverHug = false -- 4802
	self.coverBlocking = false -- 4803
	self.coverEntity = "" -- 4804
	self.gateNeedConfirm = true -- 4805
	self.gateRestartArmed = false -- 4806
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4807
end -- 4776
function Play.prototype.finishOutsideCart(self) -- 4811
	self.redCartMemoryT = 30 -- 4812
	if self.run.story ~= nil then -- 4812
		self.run.story.segments.outside_cart = true -- 4814
		self.run.story.segments.outside_memory = true -- 4815
	end -- 4815
	self.sessionDirty = true -- 4817
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4818
end -- 4811
function Play.prototype.stepInteract(self, dt, input) -- 4821
	local p = self.player -- 4822
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4823
	local calmUsed = self.calmConsumed -- 4824
	self.calmConsumed = false -- 4825
	local calming = self.escort.state == "calming" -- 4827
	self.focusCart = false -- 4828
	if self.room.key == "outside" then -- 4828
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4830
	end -- 4830
	if not calmUsed and not calming then -- 4830
		self:stepCart(dt, input) -- 4834
	end -- 4834
	if calmUsed then -- 4834
		self:flashSet("安抚 · 敲两下", 0.8) -- 4839
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4839
		if self.knockT > 0 then -- 4839
			self.knocks = self.knocks + 1 -- 4843
		else -- 4843
			self.knocks = 1 -- 4845
		end -- 4845
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4847
		self.knockT = 1.2 -- 4848
		if self.knocks >= 2 then -- 4848
			self:flashSet("敲两下", 0.8) -- 4850
			self.knocks = 0 -- 4851
		else -- 4851
			self:flashSet("敲一下", 0.5) -- 4853
		end -- 4853
	elseif self.knockT > 0 then -- 4853
		self.knockT = self.knockT - dt -- 4856
		if self.knockT <= 0 then -- 4856
			self.knocks = 0 -- 4858
		end -- 4858
	end -- 4858
	local i = 0 -- 4863
	do -- 4863
		i = 0 -- 4864
		while i < #self.room.marks do -- 4864
			do -- 4864
				local m = self.room.marks[i + 1] -- 4865
				if m.kind ~= 0 then -- 4865
					goto __continue805 -- 4867
				end -- 4867
				local subjects = {self.partner, self.player} -- 4869
				local k = 0 -- 4870
				do -- 4870
					k = 0 -- 4871
					while k < #subjects do -- 4871
						do -- 4871
							local s = subjects[k + 1] -- 4872
							if not s.alive then -- 4872
								goto __continue808 -- 4874
							end -- 4874
							local dx = s.x - m.x -- 4876
							local dy = s.y - m.y -- 4877
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4877
								self.checkpoint = m.x -- 4879
								self.checkpointCartAxle = self.cartAxle -- 4880
								if self.isCampaign then -- 4880
									self:captureCheckpoint(m.x) -- 4883
								end -- 4883
								if self.room.cart.bodyW > 0 then -- 4883
									if self.cartDocked then -- 4883
										self:flashSet("检查点 · 车已落窝", 1) -- 4887
									else -- 4887
										self:flashSet("检查点 · 车还没到位", 1) -- 4889
									end -- 4889
								else -- 4889
									self:flashSet("检查点", 1) -- 4892
								end -- 4892
							end -- 4892
						end -- 4892
						::__continue808:: -- 4892
						k = k + 1 -- 4871
					end -- 4871
				end -- 4871
			end -- 4871
			::__continue805:: -- 4871
			i = i + 1 -- 4864
		end -- 4864
	end -- 4864
	self:checkCarryGate() -- 4898
end -- 4821
function Play.prototype.bottleAimHeld(self, input) -- 4901
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4902
end -- 4901
function Play.prototype.cancelBottleAim(self, input) -- 4906
	self.aimHold = 0 -- 4907
	self.bottleAimX = -1 -- 4908
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4909
end -- 4906
function Play.prototype.bottleOnShelf(self) -- 4912
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4913
end -- 4912
function Play.prototype.canPickUpBottle(self) -- 4916
	local bottle = self.room.bottle -- 4917
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4917
		return false -- 4918
	end -- 4918
	local dx = self.player.x - bottle.x -- 4919
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4920
	return dx * dx + dy * dy < 56 * 56 -- 4921
end -- 4916
function Play.prototype.stepVillage(self, dt, input) -- 4925
	if self.room.key ~= "village" then -- 4925
		return -- 4927
	end -- 4927
	local p = self.player -- 4929
	local scav = self.room.scavenger -- 4930
	if input.interact.pressed and self:canPickUpBottle() then -- 4930
		self.hasBottle = true -- 4934
		self:flashSet("拾起瓶子", 0.8) -- 4935
	end -- 4935
	if self.hasBottle then -- 4935
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4940
		local rawAimHeld = self:bottleAimHeld(input) -- 4941
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4942
		if input.bottleCanceled then -- 4942
			self:cancelBottleAim(input) -- 4944
		elseif self.bottleAimCancelLatch then -- 4944
			self.bottleAimCancelLatch = rawAimHeld -- 4946
		elseif rawAimHeld then -- 4946
			self.aimHold = self.aimHold + dt -- 4948
			if self.aimHold > 1.2 then -- 4948
				self.aimHold = 1.2 -- 4950
			end -- 4950
			local cached = self:bottleEnd() -- 4953
			self.bottleAimX = cached.x -- 4954
			self.bottleAimY = cached.y -- 4955
			self.bottleAimDepth = cached.depth -- 4956
			self.bottleAimHitBasin = cached.hitBasin -- 4957
		else -- 4957
			if rawAimReleased then -- 4957
				if self.aimHold < 0.12 then -- 4957
					self:flashSet( -- 4961
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4961
						0.9 -- 4961
					) -- 4961
				else -- 4961
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4963
					self:throwBottle(____end) -- 4966
				end -- 4966
			end -- 4966
			self:cancelBottleAim() -- 4969
		end -- 4969
	else -- 4969
		self.aimHold = 0 -- 4972
		self.bottleAimX = -1 -- 4973
		self.bottleAimCancelLatch = false -- 4974
	end -- 4974
	local fly = self.bottleFly -- 4979
	if fly ~= nil then -- 4979
		fly.t = fly.t + dt -- 4981
		fly.x = fly.x0 + fly.vx * fly.t -- 4982
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4983
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4984
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4984
			self:landBottle(fly) -- 4986
		end -- 4986
	end -- 4986
	if self.bottleLandT > 0 then -- 4986
		self.bottleLandT = self.bottleLandT - dt -- 4990
	end -- 4990
	if scav ~= nil then -- 4990
		self:stepScav(dt, scav) -- 4994
	end -- 4994
	local line = self.room.passLine -- 4997
	if line ~= nil and not self.passed and p.x >= line then -- 4997
		self.passed = true -- 4999
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 5000
	end -- 5000
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 5003
	if underTable then -- 5003
		self.footHintT = self.footHintT - 1 -- 5005
		if self.footHintT <= 0 then -- 5005
			self.footHintT = 90 -- 5007
			local scavX = self.scavX -- 5008
			local near = math.abs(scavX - p.x) < 120 -- 5009
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5010
			local heard = self.scavState == "chase" or near and not walkingAway -- 5011
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5012
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5013
		end -- 5013
	else -- 5013
		self.footHintT = 0 -- 5016
	end -- 5016
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5016
		self.ditchHinted = true -- 5020
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5021
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5022
	end -- 5022
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5025
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5025
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5028
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5029
	end -- 5029
end -- 4925
function Play.prototype.bottleEnd(self) -- 5034
	if self.bottleMapper ~= nil then -- 5034
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5036
		hit.x = math.max( -- 5037
			self.room.minX + 12, -- 5037
			math.min(self.room.maxX - 12, hit.x) -- 5037
		) -- 5037
		return hit -- 5038
	end -- 5038
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5040
	local clampedX = math.max( -- 5043
		self.room.minX + 12, -- 5043
		math.min(self.room.maxX - 12, aim.x) -- 5043
	) -- 5043
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5044
	return {x = clampedX, y = g, depth = 0} -- 5045
end -- 5034
function Play.prototype.throwBottle(self, ____end) -- 5049
	local tx = ____end.x -- 5050
	local ty = ____end.y -- 5051
	local p = self.player -- 5052
	local dir = tx >= p.x and 1 or -1 -- 5054
	p.facing = dir -- 5055
	local x0 = p.x + dir * 10 -- 5056
	local y0 = p.y + p.h * 0.7 -- 5057
	self.bottleTargetX = tx -- 5058
	self.bottleTargetY = ty -- 5059
	self.bottleSurfaceY = ty -- 5060
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5061
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5062
	self.bottleFly = { -- 5063
		x = x0, -- 5063
		y = y0, -- 5063
		x0 = x0, -- 5063
		y0 = y0, -- 5063
		vx = vx, -- 5063
		vy = vy, -- 5063
		t = 0, -- 5063
		startDepth = p.depth, -- 5063
		target = ____end -- 5063
	} -- 5063
	self.hasBottle = false -- 5064
	self:flashSet("投出", 0.4) -- 5065
	self:emit( -- 5066
		"bottleThrown", -- 5066
		{ -- 5066
			fromX = x0, -- 5067
			fromY = y0, -- 5068
			targetX = tx, -- 5069
			targetY = ty, -- 5070
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5071
		} -- 5071
	) -- 5071
end -- 5049
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5076
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5076
		return "soft" -- 5078
	end -- 5078
	local ____hitBasin_150 = hitBasin -- 5080
	if ____hitBasin_150 == nil then -- 5080
		____hitBasin_150 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5080
	end -- 5080
	if ____hitBasin_150 then -- 5080
		return "iron" -- 5081
	end -- 5081
	return "brick" -- 5083
end -- 5076
function Play.prototype.landBottle(self, fly) -- 5087
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5088
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5089
	local s = self.room.scavenger -- 5090
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5091
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5092
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5093
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5094
	self.bottleFly = nil -- 5095
	self.bottleTargetX = -1 -- 5096
	self.bottleTargetY = 0 -- 5097
	self.bottleSurfaceY = -1 -- 5098
	self.bottleLandX = x -- 5099
	self.bottleLandY = y -- 5100
	self.bottleLandDepth = fly.target.depth -- 5101
	self.bottleLandSurface = surface -- 5102
	self.bottleLandT = 0.9 -- 5103
	self:emit("bottleLanded", { -- 5104
		x = x, -- 5105
		y = y, -- 5106
		surface = surface, -- 5107
		heard = heard, -- 5108
		resonance = surface == "iron", -- 5109
		stallTicks = heard and stallTicks or 0, -- 5110
		scavState = self.scavState -- 5111
	}) -- 5111
	self:hearBottle(x, surface) -- 5113
end -- 5087
function Play.prototype.hearBottle(self, x, surface) -- 5117
	if surface == nil then -- 5117
		surface = "brick" -- 5117
	end -- 5117
	local s = self.room.scavenger -- 5118
	if s == nil then -- 5118
		return -- 5120
	end -- 5120
	if surface == "soft" then -- 5120
		self:flashSet("落在软土 · 没出声", 0.8) -- 5123
		return -- 5124
	end -- 5124
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5126
	if math.abs(x - self.scavX) > effRange then -- 5126
		self:flashSet("落地 · 他没听见", 0.6) -- 5128
		return -- 5129
	end -- 5129
	self.scavState = "turn" -- 5131
	self.scavT = s.hearTicks -- 5132
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5133
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5134
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5135
end -- 5117
function Play.prototype.stepScav(self, dt, s) -- 5139
	if self.scavState == "chase" then -- 5139
		return -- 5142
	end -- 5142
	if self.scavState == "turn" then -- 5142
		self.scavT = self.scavT - 1 -- 5145
		if self.scavT <= 0 then -- 5145
			self.scavState = "walk" -- 5147
		end -- 5147
		return -- 5149
	end -- 5149
	if self.scavState == "walk" then -- 5149
		local d = self.scavTargetX - self.scavX -- 5152
		if math.abs(d) < 4 then -- 5152
			self.scavState = "stall" -- 5154
			self.scavT = s.stallTicks + self.scavStallBonus -- 5155
			self.scavStallBonus = 0 -- 5156
			return -- 5157
		end -- 5157
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5159
		return -- 5160
	end -- 5160
	if self.scavState == "stall" then -- 5160
		self.scavT = self.scavT - 1 -- 5163
		if self.scavT <= 0 then -- 5163
			self.scavState = "back" -- 5165
		end -- 5165
		return -- 5167
	end -- 5167
	if self.scavState == "back" then -- 5167
		local home = math.max( -- 5170
			s.x0, -- 5170
			math.min(s.x1, self.scavX) -- 5170
		) -- 5170
		if math.abs(home - self.scavX) < 2 then -- 5170
			self.scavState = "patrol" -- 5172
			return -- 5173
		end -- 5173
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5175
		return -- 5176
	end -- 5176
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5178
	if self.scavX >= s.x1 then -- 5178
		self.scavX = s.x1 -- 5180
		self.scavDir = -1 -- 5181
	elseif self.scavX <= s.x0 then -- 5181
		self.scavX = s.x0 -- 5183
		self.scavDir = 1 -- 5184
	end -- 5184
end -- 5139
function Play.prototype.stepCart(self, dt, input) -- 5192
	local p = self.player -- 5193
	local c = self.room.cart -- 5194
	if self.gripping then -- 5194
		if not input.interact.held then -- 5194
			self.gripping = false -- 5198
			self:flashSet("松开车把", 0.4) -- 5199
			return -- 5200
		end -- 5200
	else -- 5200
		if not input.interact.pressed then -- 5200
			return -- 5204
		end -- 5204
		if not self:cartHandleInReach(p) then -- 5204
			return -- 5207
		end -- 5207
		local track = c.depth or 0 -- 5209
		if self:limitDepth(p, track) ~= track then -- 5209
			return -- 5211
		end -- 5211
		p.depth = track -- 5213
		p.depthSpeed = 0 -- 5214
		self.gripping = true -- 5215
		self:flashSet("握住车把", 0.4) -- 5216
		return -- 5217
	end -- 5217
	if self.cartDocked then -- 5217
		return -- 5221
	end -- 5221
	local dir = input.moveX -- 5223
	if dir == 0 then -- 5223
		return -- 5225
	end -- 5225
	local lo = math.min(c.startX, c.endX) -- 5227
	local hi = math.max(c.startX, c.endX) -- 5228
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5229
	if next < lo then -- 5229
		next = lo -- 5231
	end -- 5231
	if next > hi then -- 5231
		next = hi -- 5234
	end -- 5234
	local delta = next - self.cartAxle -- 5236
	if delta == 0 then -- 5236
		return -- 5238
	end -- 5238
	self.cartAxle = next -- 5240
	p.x = p.x + delta -- 5241
	p.facing = dir > 0 and 1 or -1 -- 5242
	self:slideX(p, 0) -- 5243
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5243
		self.gripping = false -- 5245
		self:flashSet("跟不上了，脱手", 0.6) -- 5246
		return -- 5247
	end -- 5247
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5247
		self.cartDocked = true -- 5250
		self.gripping = false -- 5251
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5252
		self:flashSet("车轮落窝", 1.2) -- 5253
		if self.room.key == "outside" then -- 5253
			self:finishOutsideCart() -- 5255
		end -- 5255
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5255
		self:flashSet("车轮回到起点", 0.5) -- 5258
	end -- 5258
end -- 5192
function Play.prototype.requestRoom(self, key, reason) -- 5266
	if self.wantRoom ~= "" then -- 5266
		return -- 5270
	end -- 5270
	self.wantRoom = key -- 5272
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5273
end -- 5266
function Play.prototype.checkCarryGate(self) -- 5280
	if self.room.key == "checkpoint" then -- 5280
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5280
			self.carryCartAxle = self.cartAxle -- 5283
			self.carryCartDocked = self.cartDocked -- 5284
			self:requestRoom("gate", "检查站出口") -- 5285
			self:flashSet("出检查站 · 城门", 1.2) -- 5286
		end -- 5286
		return -- 5288
	end -- 5288
	if self.room.key == "outside" then -- 5288
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5288
			self.carryCartAxle = self.cartAxle -- 5294
			self.carryCartDocked = self.cartDocked -- 5295
			self:requestRoom("village", "墙根走完") -- 5296
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5297
		end -- 5297
	end -- 5297
end -- 5280
function Play.prototype.aimAt(self, wx, wy) -- 5304
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5305
	self.aimX = s.x -- 5306
	self.aimY = s.y -- 5307
end -- 5304
function Play.prototype.shoot(self, a) -- 5310
	if self.isCampaign and self.reloadT > 0 then -- 5310
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5312
		return -- 5313
	end -- 5313
	local ox = a.x + a.facing * 8 -- 5315
	local muzzleY = a.y + a.h * 0.72 -- 5316
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5317
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5319
	local dx = aim.x - ox -- 5322
	local dy = aim.y - oy -- 5323
	local len = math.sqrt(dx * dx + dy * dy) -- 5324
	if len < 0.001 then -- 5324
		dx = a.facing -- 5326
		dy = 0 -- 5327
	else -- 5327
		dx = dx / len -- 5329
		dy = dy / len -- 5330
	end -- 5330
	if dx ~= 0 then -- 5330
		a.facing = dx > 0 and 1 or -1 -- 5333
	end -- 5333
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5336
	local hitEnemy = self:raycastEnemies(ray) -- 5337
	local tEnemy = hitEnemy.t -- 5338
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5339
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5340
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5341
	local tWall = solid.t -- 5342
	local rawEffect = self:consumeReloadEffect() -- 5344
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5345
	local reloadEffect = rawEffect -- 5346
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5348
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5349
	self.trace = { -- 5351
		x0 = ox, -- 5351
		y0 = oy, -- 5351
		x1 = ox + dx * t, -- 5351
		y1 = oy + dy * t, -- 5351
		hit = hit -- 5351
	} -- 5351
	self.traceT = 0.12 -- 5352
	self:applyFireDanger(ox) -- 5353
	local killed = false -- 5354
	if hit then -- 5354
		local i = hitEnemy.index -- 5356
		local e = self.enemies[i + 1] -- 5357
		local impactY = oy + dy * tEnemy -- 5358
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5359
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5360
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5360
			local pushRank = self:talentRank("push_force") -- 5362
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5363
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5364
			e.hitT = 0.3 -- 5365
			if reloadEffect == "push" then -- 5365
				local kb = 46 + 24 * pushRank -- 5367
				e.x = math.max( -- 5368
					self.room.minX + 20, -- 5368
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5368
				) -- 5368
				if pushRank > 0 then -- 5368
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5370
				end -- 5370
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5372
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5373
			else -- 5373
				self:flashSet( -- 5375
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5375
					0.8 -- 5375
				) -- 5375
			end -- 5375
			self:emit("shotResolved", { -- 5377
				hit = true, -- 5378
				enemyIndex = i, -- 5378
				enemyX = e.x, -- 5378
				aimX = aim.x, -- 5378
				aimY = aim.y, -- 5378
				impactX = ox + dx * t, -- 5379
				impactY = oy + dy * t, -- 5379
				shield = true -- 5379
			}) -- 5379
			self:beginReload() -- 5381
			return -- 5382
		end -- 5382
		e.alive = false -- 5384
		e.hitT = 0.4 -- 5385
		killed = true -- 5386
		self:flashSet("命中", 0.6) -- 5387
		self:dropFor(e) -- 5388
		local lpRank = self:talentRank("lantern_pierce") -- 5389
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5389
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5391
			self:blindNearby(e, blindRadius, i) -- 5392
		end -- 5392
		if reloadEffect == "push" then -- 5392
			local pushRank = self:talentRank("push_force") -- 5395
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5396
			if pushRank > 0 then -- 5396
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5398
			end -- 5398
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5400
		elseif reloadEffect == "echo" then -- 5400
			local echoRank = self:talentRank("echo_wide") -- 5402
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5403
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5404
		elseif reloadEffect == "light" then -- 5404
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5406
		end -- 5406
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5406
		self:damageProp(solid.box, 1) -- 5409
	else -- 5409
		self:flashSet("打空", 0.35) -- 5411
	end -- 5411
	if self.isCampaign then -- 5411
		self:beginReload() -- 5414
	end -- 5414
	self:emit("shotResolved", { -- 5416
		hit = hit, -- 5417
		enemyIndex = hit and hitEnemy.index or -1, -- 5418
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5419
		aimX = aim.x, -- 5420
		aimY = aim.y, -- 5421
		impactX = ox + dx * t, -- 5422
		impactY = oy + dy * t -- 5423
	}) -- 5423
end -- 5310
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5428
	local i = 0 -- 5429
	do -- 5429
		i = 0 -- 5430
		while i < #self.enemies do -- 5430
			do -- 5430
				if i == skipIndex then -- 5430
					goto __continue911 -- 5432
				end -- 5432
				local e = self.enemies[i + 1] -- 5434
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5434
					goto __continue911 -- 5436
				end -- 5436
				e.warnT = 0 -- 5438
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5439
				local pushDir = e.x >= center.x and 1 or -1 -- 5440
				e.x = math.max( -- 5441
					self.room.minX + 20, -- 5441
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5441
				) -- 5441
			end -- 5441
			::__continue911:: -- 5441
			i = i + 1 -- 5430
		end -- 5430
	end -- 5430
end -- 5428
function Play.prototype.applyFireDanger(self, shotX) -- 5446
	local ____temp_156 = self.isCampaign and self.run.joined -- 5447
	if ____temp_156 then -- 5447
		local ____opt_151 = self.room.campaign -- 5447
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5448
		if not ____temp_155 then -- 5448
			local ____opt_153 = self.room.campaign -- 5448
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5448
		end -- 5448
		____temp_156 = ____temp_155 -- 5447
	end -- 5447
	local isStorySc = ____temp_156 -- 5447
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5447
		return -- 5450
	end -- 5450
	local dangerX = shotX -- 5452
	local best = -1 -- 5453
	local bestD = 1000000000 -- 5454
	local i = 0 -- 5455
	do -- 5455
		i = 0 -- 5456
		while i < #self.enemies do -- 5456
			do -- 5456
				local e = self.enemies[i + 1] -- 5457
				if not e.alive then -- 5457
					goto __continue917 -- 5459
				end -- 5459
				local d = math.abs(e.x - self.partner.x) -- 5461
				if d < bestD then -- 5461
					bestD = d -- 5463
					best = i -- 5464
				end -- 5464
			end -- 5464
			::__continue917:: -- 5464
			i = i + 1 -- 5456
		end -- 5456
	end -- 5456
	if best >= 0 then -- 5456
		dangerX = self.enemies[best + 1].x -- 5468
	end -- 5468
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5468
		return -- 5472
	end -- 5472
	local exposed = self:childExposed(dangerX) -- 5474
	local before = self.escort.fear -- 5475
	local dangerId = self.nextDangerId -- 5476
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5477
	self.nextDangerId = self.nextDangerId + 1 -- 5478
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5479
	if after > before then -- 5479
		self:flashSet( -- 5481
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5481
			1 -- 5481
		) -- 5481
	elseif not exposed then -- 5481
		self:flashSet("枪声没够到她", 0.5) -- 5483
	end -- 5483
end -- 5446
function Play.prototype.childExposed(self, dangerX) -- 5488
	local c = self.partner -- 5489
	if not c.alive then -- 5489
		return false -- 5491
	end -- 5491
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5491
		self.boxes, -- 5494
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5494
	) then -- 5494
		return false -- 5495
	end -- 5495
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5495
		return false -- 5498
	end -- 5498
	local toDanger = dangerX - c.x -- 5500
	local toPlayer = self.player.x - c.x -- 5501
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5501
		return false -- 5504
	end -- 5504
	return true -- 5506
end -- 5488
function Play.prototype.raycastEnemies(self, ray) -- 5510
	local best = -1 -- 5511
	local bestI = -1 -- 5512
	do -- 5512
		local i = 0 -- 5513
		while i < #self.enemies do -- 5513
			do -- 5513
				local e = self.enemies[i + 1] -- 5514
				if not e.alive then -- 5514
					goto __continue932 -- 5516
				end -- 5516
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5518
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5519
				if t >= 0 and (best < 0 or t < best) then -- 5519
					best = t -- 5521
					bestI = i -- 5522
				end -- 5522
			end -- 5522
			::__continue932:: -- 5522
			i = i + 1 -- 5513
		end -- 5513
	end -- 5513
	return {t = best, index = bestI} -- 5525
end -- 5510
function Play.prototype.raycastWorld(self, ray) -- 5528
	return self:raycastSolid(ray).t -- 5529
end -- 5528
function Play.prototype.raycastSolid(self, ray) -- 5533
	local best = -1 -- 5534
	local bestBox = nil -- 5535
	for ____, box in ipairs(self.boxes) do -- 5536
		do -- 5536
			if box.broken == true or box.hidden == true then -- 5536
				goto __continue937 -- 5538
			end -- 5538
			local t = hitBox(ray, box) -- 5543
			if t > 2 and (best < 0 or t < best) then -- 5543
				best = t -- 5546
				bestBox = box -- 5547
			end -- 5547
		end -- 5547
		::__continue937:: -- 5547
	end -- 5547
	if ray.dy < 0 then -- 5547
		local t = -ray.y / ray.dy -- 5551
		if t >= 0 and (best < 0 or t < best) then -- 5551
			best = t -- 5553
			bestBox = nil -- 5554
		end -- 5554
	end -- 5554
	return {t = best, box = bestBox} -- 5557
end -- 5533
function Play.prototype.dropFor(self, e) -- 5561
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5561
		return -- 5563
	end -- 5563
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5563
		return -- 5566
	end -- 5566
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5568
	local ____self_pickups_157 = self.pickups -- 5568
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5569
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5570
		kind = e.drop, -- 5570
		x = e.x, -- 5570
		y = e.y, -- 5570
		depth = e.depth, -- 5571
		label = label .. " ×1" -- 5571
	} -- 5571
	self:log("掉落 " .. label) -- 5573
end -- 5561
function Play.prototype.damageProp(self, b, amount) -- 5577
	if b.breakable == nil or b.broken == true then -- 5577
		return -- 5579
	end -- 5579
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5579
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5581
	if b.breakable.hp > 0 then -- 5581
		if b.id ~= nil then -- 5581
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 5584
			state.hp = b.breakable.hp -- 5585
			self.run.props[b.id] = state -- 5586
		end -- 5586
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5588
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5589
		return -- 5590
	end -- 5590
	b.broken = true -- 5592
	for ____, other in ipairs(self.boxes) do -- 5593
		if other.id ~= nil and other.id == b.id then -- 5593
			other.broken = true -- 5595
		end -- 5595
	end -- 5595
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5598
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5599
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5600
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5601
end -- 5577
function Play.prototype.slideDepth(self, a, distance) -- 5605
	a.depth = self:limitDepth(a, a.depth + distance) -- 5606
end -- 5605
function Play.prototype.limitDepth(self, a, target) -- 5609
	local road = self.room.depth -- 5610
	if road == nil or target == a.depth then -- 5610
		return a.depth -- 5612
	end -- 5612
	local next = math.max( -- 5614
		road.min, -- 5614
		math.min(road.max, target) -- 5614
	) -- 5614
	local half = a.w / 2 -- 5615
	for ____, b in ipairs(self.boxes) do -- 5616
		do -- 5616
			local footprint = b.depth -- 5617
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5617
				goto __continue956 -- 5622
			end -- 5622
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5624
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5625
			if a.depth <= front and next > front then -- 5625
				next = front -- 5627
			elseif a.depth >= back and next < back then -- 5627
				next = back -- 5629
			end -- 5629
		end -- 5629
		::__continue956:: -- 5629
	end -- 5629
	return next -- 5632
end -- 5609
function Play.prototype.cartLatchBounds(self) -- 5636
	if self.room.key ~= "outside" or self.cartDocked then -- 5636
		return nil -- 5637
	end -- 5637
	local arch = self.room.arch -- 5638
	local halfWidth = self.room.cart.bodyW / 2 -- 5639
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5640
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5641
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5642
end -- 5636
function Play.prototype.slideX(self, a, dx) -- 5646
	local nx = a.x + dx -- 5647
	local half = a.w / 2 -- 5648
	local room = self.room -- 5649
	nx = math.max( -- 5650
		room.minX + half, -- 5650
		math.min(room.maxX - half, nx) -- 5650
	) -- 5650
	local i = 0 -- 5651
	do -- 5651
		i = 0 -- 5652
		while i < #self.boxes do -- 5652
			do -- 5652
				local b = self.boxes[i + 1] -- 5653
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5653
					goto __continue965 -- 5655
				end -- 5655
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5655
					goto __continue965 -- 5658
				end -- 5658
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5658
					goto __continue965 -- 5661
				end -- 5661
				if nx + half > b.x0 and nx - half < b.x1 then -- 5661
					if a.x <= b.x0 then -- 5661
						nx = b.x0 - half -- 5665
					elseif a.x >= b.x1 then -- 5665
						nx = b.x1 + half -- 5667
					else -- 5667
						nx = a.x -- 5669
					end -- 5669
				end -- 5669
			end -- 5669
			::__continue965:: -- 5669
			i = i + 1 -- 5652
		end -- 5652
	end -- 5652
	local latch = self:cartLatchBounds() -- 5673
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5673
		if a.x <= latch.x then -- 5673
			nx = latch.x - half -- 5677
		elseif a.x >= latch.x + latch.width then -- 5677
			nx = latch.x + latch.width + half -- 5679
		else -- 5679
			nx = a.x -- 5681
		end -- 5681
	end -- 5681
	a.x = nx -- 5684
end -- 5646
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5688
	local gMul = 1 -- 5689
	if usePlayerFeel == true then -- 5689
		if self.jumpCutActive and a.vy > 80 then -- 5689
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5693
		end -- 5693
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5693
			gMul = 0.8 -- 5696
		elseif not a.onGround and a.vy < -55 then -- 5696
			gMul = 1.24 -- 5698
		end -- 5698
	end -- 5698
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5701
	if a.vy < -900 then -- 5701
		a.vy = -900 -- 5703
	end -- 5703
	local ny = a.y + a.vy * dt -- 5705
	local half = a.w / 2 -- 5706
	if a.vy <= 0 then -- 5706
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5709
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5710
		local ground = self:groundAt( -- 5711
			a.x, -- 5711
			a.y + 0.5 + reach, -- 5711
			half, -- 5711
			a.depth, -- 5711
			crouchRise -- 5711
		) -- 5711
		if ny <= ground then -- 5711
			ny = ground -- 5713
			a.vy = 0 -- 5714
			a.onGround = true -- 5715
		else -- 5715
			a.onGround = false -- 5717
		end -- 5717
	else -- 5717
		a.onGround = false -- 5720
		local i = 0 -- 5721
		do -- 5721
			i = 0 -- 5722
			while i < #self.boxes do -- 5722
				do -- 5722
					local b = self.boxes[i + 1] -- 5723
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5723
						goto __continue988 -- 5725
					end -- 5725
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5725
						goto __continue988 -- 5728
					end -- 5728
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5728
						goto __continue988 -- 5731
					end -- 5731
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5731
						ny = b.y0 - a.h -- 5734
						a.vy = 0 -- 5735
					end -- 5735
				end -- 5735
				::__continue988:: -- 5735
				i = i + 1 -- 5722
			end -- 5722
		end -- 5722
	end -- 5722
	a.y = ny -- 5739
end -- 5688
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5743
	if depth == nil then -- 5743
		depth = 0 -- 5743
	end -- 5743
	if crouchRise == nil then -- 5743
		crouchRise = 0 -- 5743
	end -- 5743
	local g = -9999 -- 5744
	local i = 0 -- 5745
	do -- 5745
		i = 0 -- 5746
		while i < #self.floors do -- 5746
			local f = self.floors[i + 1] -- 5747
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5747
				g = f.y1 -- 5749
			end -- 5749
			i = i + 1 -- 5746
		end -- 5746
	end -- 5746
	do -- 5746
		i = 0 -- 5752
		while i < #self.boxes do -- 5752
			do -- 5752
				local b = self.boxes[i + 1] -- 5753
				if b.broken == true or b.hidden == true or b.soft == true then -- 5753
					goto __continue998 -- 5755
				end -- 5755
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5757
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5757
					g = b.y1 -- 5760
				end -- 5760
			end -- 5760
			::__continue998:: -- 5760
			i = i + 1 -- 5752
		end -- 5752
	end -- 5752
	return g -- 5763
end -- 5743
function Play.prototype.updateCamera(self, dt) -- 5766
	local p = self.player -- 5767
	local tx = p.x + p.facing * 30 -- 5768
	local ty = p.y + CAM_LOOK_UP -- 5769
	local k = math.min(1, CAM_FOLLOW * dt) -- 5770
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5771
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5772
end -- 5766
function Play.prototype.clampCamera(self, w, h) -- 5776
	local room = self.room -- 5777
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5778
	local spanX = room.maxX - room.minX -- 5779
	if spanX <= halfW * 2 then -- 5779
		self.cam.x = (room.minX + room.maxX) / 2 -- 5781
	else -- 5781
		self.cam.x = math.max( -- 5783
			room.minX + halfW, -- 5783
			math.min(room.maxX - halfW, self.cam.x) -- 5783
		) -- 5783
	end -- 5783
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5786
	local spanY = room.height -- 5787
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5788
	if spanY <= halfH * 2 then -- 5788
		self.cam.y = camY -- 5790
	else -- 5790
		self.cam.y = math.max( -- 5792
			camY, -- 5792
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5792
		) -- 5792
	end -- 5792
end -- 5776
function Play.prototype.flashSet(self, text, t) -- 5796
	self.flash = text -- 5797
	self.flashT = t -- 5798
end -- 5796
function Play.prototype.statusText(self) -- 5802
	local p = self.player -- 5803
	local parts = {} -- 5804
	local who = self.childMode and "小满" or "周戍" -- 5805
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5806
	if self.room.key == "prologue" then -- 5806
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5809
		if self.phase == "prologue-wake" then -- 5809
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5811
		elseif self.phase == "prologue-shadow" then -- 5811
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5813
		elseif self.phase == "prologue-escape" then -- 5813
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5815
		elseif self.phase == "prologue-hide" then -- 5815
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5817
		elseif self.phase == "prologue-wait" then -- 5817
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5819
		elseif self.phase == "prologue-give" then -- 5819
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5821
		else -- 5821
			parts[#parts + 1] = "跟随" -- 5823
		end -- 5823
		if self.paused then -- 5823
			parts[#parts + 1] = "已暂停" -- 5826
		end -- 5826
		return table.concat(parts, " · ") -- 5828
	end -- 5828
	if self.room.key == "street" then -- 5828
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5831
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5832
		if self.paused then -- 5832
			parts[#parts + 1] = "已暂停" -- 5834
		end -- 5834
		return table.concat(parts, " · ") -- 5836
	end -- 5836
	if self.room.key == "gate" then -- 5836
		local ____temp_160 -- 5839
		if self.room.story == nil then -- 5839
			____temp_160 = nil -- 5839
		else -- 5839
			____temp_160 = self.room.story.gate -- 5839
		end -- 5839
		local g = ____temp_160 -- 5839
		if g ~= nil then -- 5839
			parts[#parts + 1] = self:gateLabel() -- 5841
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5842
				0, -- 5843
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5843
			))) .. " 秒" -- 5843
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5844
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5845
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5846
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5847
			if self.gateFailCount > 0 then -- 5847
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5849
			end -- 5849
			if self.flash ~= "" then -- 5849
				parts[#parts + 1] = self.flash -- 5852
			end -- 5852
		end -- 5852
		if self.paused then -- 5852
			parts[#parts + 1] = "已暂停" -- 5856
		end -- 5856
		return table.concat(parts, " · ") -- 5858
	end -- 5858
	if self.room.key == "forest" then -- 5858
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5861
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5862
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5863
		if self.caughtT > 0 then -- 5863
			parts[#parts + 1] = "复位中" -- 5865
		end -- 5865
		if self.paused then -- 5865
			parts[#parts + 1] = "已暂停" -- 5868
		end -- 5868
		return table.concat(parts, " · ") -- 5870
	end -- 5870
	if self.room.key == "tower" then -- 5870
		if self.phase == "tower-wait" then -- 5870
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5874
		elseif self.phase == "tower-knock" then -- 5874
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5876
		elseif self.phase == "tower-enter" then -- 5876
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5878
		elseif self.phase == "tower-desk" then -- 5878
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5880
		elseif self.phase == "tower-given" then -- 5880
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5882
		else -- 5882
			parts[#parts + 1] = "片尾" -- 5884
		end -- 5884
		if self.paused then -- 5884
			parts[#parts + 1] = "已暂停" -- 5887
		end -- 5887
		return table.concat(parts, " · ") -- 5889
	end -- 5889
	if self.room.key == "village" then -- 5889
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5892
		if self.hasBottle then -- 5892
			parts[#parts + 1] = "有瓶" -- 5894
		elseif self.bottleFly ~= nil then -- 5894
			parts[#parts + 1] = "瓶在飞" -- 5896
		else -- 5896
			parts[#parts + 1] = "空手" -- 5898
		end -- 5898
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5900
		if self.scavChase then -- 5900
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5902
		end -- 5902
		if self.passed then -- 5902
			parts[#parts + 1] = "已过通行线" -- 5905
		end -- 5905
		if self.paused then -- 5905
			parts[#parts + 1] = "已暂停" -- 5908
		end -- 5908
		return table.concat(parts, " · ") -- 5910
	end -- 5910
	local isChild = self.childMode -- 5913
	if isChild then -- 5913
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5915
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5916
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5917
	else -- 5917
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5919
		if p.rollT > 0 then -- 5919
			parts[#parts + 1] = "翻滚中" -- 5921
		end -- 5921
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5923
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5924
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5925
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5926
	end -- 5926
	if self.checkpoint >= 0 then -- 5926
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5929
	end -- 5929
	if self.paused then -- 5929
		parts[#parts + 1] = "已暂停" -- 5932
	end -- 5932
	return table.concat(parts, " · ") -- 5934
end -- 5802
function Play.prototype.aliveEnemies(self) -- 5938
	local n = 0 -- 5939
	local i = 0 -- 5940
	do -- 5940
		i = 0 -- 5941
		while i < #self.enemies do -- 5941
			if self.enemies[i + 1].alive then -- 5941
				n = n + 1 -- 5943
			end -- 5943
			i = i + 1 -- 5941
		end -- 5941
	end -- 5941
	return n -- 5946
end -- 5938
function Play.prototype.threatened(self) -- 5951
	do -- 5951
		local i = 0 -- 5952
		while i < #self.enemies do -- 5952
			local e = self.enemies[i + 1] -- 5953
			if e.alive and e.warnT > 0 then -- 5953
				return true -- 5955
			end -- 5955
			i = i + 1 -- 5952
		end -- 5952
	end -- 5952
	return false -- 5958
end -- 5951
function Play.prototype.gateSecondsLeft(self) -- 5961
	local ____temp_161 -- 5962
	if self.room.story == nil then -- 5962
		____temp_161 = nil -- 5962
	else -- 5962
		____temp_161 = self.room.story.gate -- 5962
	end -- 5962
	local g = ____temp_161 -- 5962
	if g == nil then -- 5962
		return 0 -- 5964
	end -- 5964
	return math.max( -- 5966
		0, -- 5966
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5966
	) -- 5966
end -- 5961
function Play.prototype.gateLabel(self) -- 5969
	if self.phase == "gate-idle" then -- 5969
		return "待就位" -- 5971
	end -- 5971
	if self.phase == "gate-hold" then -- 5971
		return "守点中" -- 5974
	end -- 5974
	if self.phase == "gate-send" then -- 5974
		return "送别" -- 5977
	end -- 5977
	if self.phase == "gate-farewell" then -- 5977
		return "嘱咐 " .. tostring(self.phaseTick) -- 5980
	end -- 5980
	if self.phase == "gate-count" then -- 5980
		return "数数 " .. tostring(self.countTick) -- 5983
	end -- 5983
	return "她走" -- 5985
end -- 5969
function Play.prototype.dogLabel(self) -- 5989
	if self.dogState == "ear" then -- 5989
		return "转耳" -- 5991
	end -- 5991
	if self.dogState == "chase" then -- 5991
		return "追" -- 5994
	end -- 5994
	if self.dogState == "sniff" then -- 5994
		return "停" -- 5997
	end -- 5997
	if self.dogState == "back" then -- 5997
		return "回线" -- 6000
	end -- 6000
	return "巡逻" -- 6002
end -- 5989
function Play.prototype.doorXOf(self) -- 6005
	local ____temp_162 -- 6006
	if self.room.story == nil then -- 6006
		____temp_162 = nil -- 6006
	else -- 6006
		____temp_162 = self.room.story.tower -- 6006
	end -- 6006
	local t = ____temp_162 -- 6006
	return t == nil and 0 or t.doorX -- 6007
end -- 6005
function Play.prototype.scavLabel(self) -- 6011
	if self.scavState == "chase" then -- 6011
		return "追" -- 6013
	end -- 6013
	if self.scavState == "turn" then -- 6013
		return "转头" -- 6016
	end -- 6016
	if self.scavState == "walk" then -- 6016
		return "赶来" -- 6019
	end -- 6019
	if self.scavState == "stall" then -- 6019
		return "停住" -- 6022
	end -- 6022
	if self.scavState == "back" then -- 6022
		return "回位" -- 6025
	end -- 6025
	return "巡逻" -- 6027
end -- 6011
function Play.prototype.hintText(self) -- 6031
	if self.paused then -- 6031
		return "Esc 继续 · R 重置" -- 6033
	end -- 6033
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6033
		if self:threatened() then -- 6033
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6039
		end -- 6039
		if self.coverHug then -- 6039
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6042
		end -- 6042
		if self.coverNear then -- 6042
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6045
		end -- 6045
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6047
	end -- 6047
	if self.flash ~= "" then -- 6047
		return self.flash -- 6050
	end -- 6050
	if self.room.key == "prologue" then -- 6050
		if self.phase == "prologue-wake" then -- 6050
			return "父亲在门外唤 · 小满睁眼" -- 6054
		end -- 6054
		if self.phase == "prologue-shadow" then -- 6054
			return "墙上两道人影 · 碗滚到脚边" -- 6057
		end -- 6057
		if self.phase == "prologue-escape" then -- 6057
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6060
		end -- 6060
		if self.phase == "prologue-hide" then -- 6060
			return "柜门合上 · 屏住呼吸" -- 6063
		end -- 6063
		if self.phase == "prologue-wait" then -- 6063
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6066
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6067
		end -- 6067
		if self.phase == "prologue-give" then -- 6067
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6070
		end -- 6070
		return "她跟着你了 · 两人一起走到门口 680" -- 6072
	end -- 6072
	if self.room.key == "street" then -- 6072
		if self:aliveEnemies() > 0 then -- 6072
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6076
		end -- 6076
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6078
	end -- 6078
	if self.room.key == "gate" then -- 6078
		local ____temp_163 -- 6081
		if self.room.story == nil then -- 6081
			____temp_163 = nil -- 6081
		else -- 6081
			____temp_163 = self.room.story.gate -- 6081
		end -- 6081
		local g = ____temp_163 -- 6081
		if g ~= nil then -- 6081
			if self.phase == "gate-idle" then -- 6081
				if self.gateNeedConfirm then -- 6081
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6085
				end -- 6085
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6087
			end -- 6087
			if self.phase == "gate-hold" then -- 6087
				if self.coveredFlash > 0 then -- 6087
					return "掩体挡下了这一枪 · 别露头" -- 6091
				end -- 6091
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6093
			end -- 6093
			if self.phase == "gate-send" then -- 6093
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6096
			end -- 6096
			if self.phase == "gate-farewell" then -- 6096
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6099
			end -- 6099
			if self.phase == "gate-count" then -- 6099
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6099
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6103
				end -- 6103
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6105
			end -- 6105
			return "她自己走 · 跟着出城门 1120" -- 6107
		end -- 6107
	end -- 6107
	if self.room.key == "forest" then -- 6107
		if self.dogState == "chase" then -- 6107
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6112
		end -- 6112
		if self.dogState == "ear" then -- 6112
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6115
		end -- 6115
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6117
	end -- 6117
	if self.room.key == "tower" then -- 6117
		if self.phase == "tower-wait" then -- 6117
			return "走到门前 445 点一次 E 敲两下" -- 6121
		end -- 6121
		if self.phase == "tower-knock" then -- 6121
			return "敲两下 · 等门开" -- 6124
		end -- 6124
		if self.phase == "tower-given" then -- 6124
			return "递交针套和纸条 · 看登记簿最后一行" -- 6127
		end -- 6127
		return "片尾 · 点 E 再玩一次，回到序章" -- 6129
	end -- 6129
	if self.room.key == "village" then -- 6129
		if self.bottleFly ~= nil then -- 6129
			return "等瓶子落地 · 触地才发声" -- 6133
		end -- 6133
		if self.hasBottle then -- 6133
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6136
		end -- 6136
		if self.passed then -- 6136
			return "右侧暗渠口 · 蹲下向后墙走" -- 6139
		end -- 6139
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6141
	end -- 6141
	if self.room.key == "outside" then -- 6141
		if self.focusCart then -- 6141
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6145
		end -- 6145
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6147
	end -- 6147
	if self.escort.state == "frozen" then -- 6147
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6147
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6151
		end -- 6151
		return "小满吓住了 · 走过去，靠近再点 E" -- 6153
	end -- 6153
	if self.escort.state == "calming" then -- 6153
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6156
	end -- 6156
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6158
end -- 6031
__TS__SetDescriptor( -- 6031
	Play.prototype, -- 6031
	"paused", -- 6031
	{ -- 6031
		get = function(self) -- 6031
			return self.isPaused -- 662
		end, -- 662
		set = function(self, value) -- 662
			self.isPaused = value -- 664
			if value then -- 664
				self.jumpBufT = 0 -- 665
			end -- 665
		end -- 665
	}, -- 665
	true -- 665
) -- 665
return ____exports -- 665