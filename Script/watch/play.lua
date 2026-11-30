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
function makeActor(room, index) -- 6149
	local sp = room.spawns -- 6150
	if index < 0 or index >= #sp then -- 6150
		return { -- 6152
			x = 0, -- 6152
			y = 0, -- 6152
			depth = 0, -- 6152
			depthSpeed = 0, -- 6152
			vx = 0, -- 6152
			vy = 0, -- 6152
			w = CHILD_W, -- 6152
			h = CHILD_H, -- 6152
			onGround = true, -- 6152
			facing = 1, -- 6152
			crouch = false, -- 6152
			rollT = 0, -- 6152
			covered = false, -- 6152
			alive = false -- 6152
		} -- 6152
	end -- 6152
	local s = sp[index + 1] -- 6154
	local child = s.h < SOLDIER_H -- 6155
	local ground = room.depth -- 6156
	local depth = ground == nil and 0 or math.max( -- 6157
		ground.min, -- 6157
		math.min(ground.max, s.depth or 0) -- 6157
	) -- 6157
	return { -- 6158
		x = s.x, -- 6159
		y = s.y, -- 6159
		depth = depth, -- 6159
		depthSpeed = 0, -- 6159
		vx = 0, -- 6159
		vy = 0, -- 6159
		w = child and CHILD_W or SOLDIER_W, -- 6160
		h = child and CHILD_H or SOLDIER_H, -- 6161
		onGround = true, -- 6162
		facing = 1, -- 6162
		crouch = false, -- 6162
		rollT = 0, -- 6162
		covered = false, -- 6162
		alive = true -- 6162
	} -- 6162
end -- 6162
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6167
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6168
end -- 6167
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6175
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6176
end -- 6175
function rayInterval(origin, direction, min, max) -- 6183
	if direction == 0 then -- 6183
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6185
	end -- 6185
	local a = (min - origin) / direction -- 6187
	local b = (max - origin) / direction -- 6188
	return { -- 6189
		min = math.min(a, b), -- 6189
		max = math.max(a, b) -- 6189
	} -- 6189
end -- 6189
function hitBox(ray, box) -- 6193
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6194
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6195
	local enter = math.max(0, x.min, y.min) -- 6196
	local leave = math.min(99999, x.max, y.max) -- 6197
	if box.depth ~= nil then -- 6197
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6199
		enter = math.max(enter, depth.min) -- 6200
		leave = math.min(leave, depth.max) -- 6201
	end -- 6201
	return leave >= enter and enter or -1 -- 6203
end -- 6203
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
	if self.room.key == "tower" and story.route == "soldier" then -- 1281
		self.carryOn = false -- 1285
		self.run.story.carry = false -- 1286
		self.player.w = SOLDIER_W -- 1287
		self.player.h = SOLDIER_H -- 1288
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1289
		self.partner = { -- 1290
			x = math.max(self.ox + 408, self.player.x - 24), -- 1291
			y = 0, -- 1292
			depth = 0, -- 1293
			depthSpeed = 0, -- 1294
			vx = 0, -- 1295
			vy = 0, -- 1296
			w = CHILD_W, -- 1297
			h = CHILD_H, -- 1298
			onGround = true, -- 1299
			facing = 1, -- 1300
			crouch = false, -- 1301
			rollT = 0, -- 1302
			covered = false, -- 1303
			alive = true -- 1304
		} -- 1304
	end -- 1304
	if self.room.key == "tower" then -- 1304
		if story.segments.tower_door == true then -- 1304
			self:openTowerDoor() -- 1310
		end -- 1310
		self.towerHanded = story.segments.tower_handover == true -- 1312
		self.deskHold = 0 -- 1313
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1313
			self.phase = story.phase -- 1315
			self.phaseTick = story.phaseTick -- 1316
			if story.phase == "tower-knock" then -- 1316
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1318
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1318
				self:writeTowerNames() -- 1320
			end -- 1320
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1320
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1323
				self.player.y = 0 -- 1324
				if story.route == "soldier" and self.partner.alive then -- 1324
					self.partner.x = self.player.x - 28 -- 1326
					self.partner.y = 0 -- 1327
					self.partner.facing = 1 -- 1328
				end -- 1328
			end -- 1328
		end -- 1328
	end -- 1328
	if self.room.key == "prologue" then -- 1328
		local ph = story.phase -- 1335
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1335
			self.phase = ph -- 1337
			self.phaseTick = story.phaseTick -- 1338
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 260) -- 1339
			self.player.y = 0 -- 1340
			self.player.depth = 0 -- 1341
			self.player.vx = 0 -- 1342
			self.partner.x = self.ox + 300 -- 1343
			self.partner.y = 0 -- 1344
			self.partner.depth = 0 -- 1345
			self.partner.vx = 0 -- 1346
			self.partner.alive = true -- 1347
			if ph == "prologue-follow" then -- 1347
				self.partner.crouch = false -- 1349
				self.partner.h = CHILD_H -- 1350
			else -- 1350
				self.partner.crouch = true -- 1352
				self.partner.h = CHILD_CROUCH_H -- 1353
			end -- 1353
			self.cam.x = self.player.x -- 1355
		end -- 1355
		return -- 1357
	end -- 1357
	if self.room.key ~= "gate" then -- 1357
		return -- 1360
	end -- 1360
	local ____temp_51 -- 1362
	if self.room.story == nil then -- 1362
		____temp_51 = nil -- 1362
	else -- 1362
		____temp_51 = self.room.story.gate -- 1362
	end -- 1362
	local g = ____temp_51 -- 1362
	if g == nil then -- 1362
		return -- 1364
	end -- 1364
	if story.phase == "gate-send" then -- 1364
		self.phase = "gate-send" -- 1368
		self.gateTick = g.holdTicks -- 1369
		self.gateSpawned = #GATE_WAVE_MARKS -- 1370
		self.enemies = {} -- 1371
		self.player.x = self.ox + g.doorX - 40 -- 1372
		self.player.y = 0 -- 1373
		self.player.depth = 0 -- 1374
		self.player.vx = 0 -- 1375
		self.player.vy = 0 -- 1376
		self.player.onGround = true -- 1377
		self.partner.x = self.ox + g.waitX -- 1378
		self.partner.y = 0 -- 1379
		self.partner.depth = 0 -- 1380
		self.partner.alive = true -- 1381
		self.cam.x = self.player.x -- 1382
		self.handTicks = 0 -- 1383
		self.handArmed = false -- 1384
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 1385
		return -- 1386
	end -- 1386
	if not story.settled then -- 1386
		return -- 1389
	end -- 1389
	self.gateTick = g.holdTicks -- 1392
	self.gateSpawned = #GATE_WAVE_MARKS -- 1393
	self.enemies = {} -- 1394
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 1394
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 1396
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 1397
		self:swapToChild(g.doorX + 30) -- 1398
		self.countPrevMove = 0 -- 1399
		self.countArmed = false -- 1400
		return -- 1401
	end -- 1401
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 1401
		self.phase = story.phase -- 1404
		self.countTick = ____exports.GATE_COUNT_END -- 1405
		self.phaseTick = story.phaseTick -- 1406
		self:swapToChild(g.doorX + 30) -- 1407
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 1408
			0, -- 1408
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 1408
		) -- 1408
		self.handArmed = false -- 1409
	end -- 1409
end -- 1251
function Play.prototype.buildWorld(self) -- 1414
	local room = self.room -- 1415
	self.boxes = {} -- 1416
	self.floors = {} -- 1417
	local i = 0 -- 1418
	do -- 1418
		i = 0 -- 1419
		while i < #room.floors do -- 1419
			local f = room.floors[i + 1] -- 1420
			local ____self_floors_52 = self.floors -- 1420
			____self_floors_52[#____self_floors_52 + 1] = {x0 = f.x0, x1 = f.x1, y0 = f.y, y1 = f.y} -- 1421
			i = i + 1 -- 1419
		end -- 1419
	end -- 1419
	do -- 1419
		i = 0 -- 1423
		while i < #room.solids do -- 1423
			local s = room.solids[i + 1] -- 1424
			if not s.decorative then -- 1424
				local ____self_boxes_64 = self.boxes -- 1430
				local ____s_x_55 = s.x -- 1431
				local ____temp_56 = s.x + s.w -- 1431
				local ____s_y_57 = s.y -- 1431
				local ____temp_58 = s.y + s.h -- 1431
				local ____temp_53 -- 1432
				if room.depth == nil then -- 1432
					____temp_53 = nil -- 1432
				else -- 1432
					____temp_53 = s.depth -- 1432
				end -- 1432
				local ____temp_59 = s.passable == true -- 1433
				local ____s_label_60 = s.label -- 1433
				local ____s_id_61 = s.id -- 1434
				local ____temp_62 = s.soft == true -- 1434
				local ____temp_63 = s.hidden == true -- 1434
				local ____temp_54 -- 1435
				if s.breakable == nil then -- 1435
					____temp_54 = nil -- 1435
				else -- 1435
					____temp_54 = __TS__ObjectAssign({}, s.breakable) -- 1435
				end -- 1435
				____self_boxes_64[#____self_boxes_64 + 1] = { -- 1430
					x0 = ____s_x_55, -- 1431
					x1 = ____temp_56, -- 1431
					y0 = ____s_y_57, -- 1431
					y1 = ____temp_58, -- 1431
					depth = ____temp_53, -- 1432
					passable = ____temp_59, -- 1433
					label = ____s_label_60, -- 1433
					id = ____s_id_61, -- 1434
					soft = ____temp_62, -- 1434
					hidden = ____temp_63, -- 1434
					breakable = ____temp_54, -- 1435
					interact = s.interact -- 1436
				} -- 1436
			end -- 1436
			i = i + 1 -- 1423
		end -- 1423
	end -- 1423
	local arch = room.arch -- 1440
	if arch.h > 0 then -- 1440
		local bottom = arch.y + arch.h -- 1442
		local ____self_boxes_65 = self.boxes -- 1442
		____self_boxes_65[#____self_boxes_65 + 1] = { -- 1443
			x0 = arch.x0, -- 1443
			x1 = arch.x1, -- 1443
			y0 = bottom, -- 1443
			y1 = bottom + (arch.thickness or 1), -- 1443
			depth = room.depth, -- 1444
			label = arch.label -- 1444
		} -- 1444
	end -- 1444
	do -- 1444
		i = 0 -- 1446
		while i < #room.stairs do -- 1446
			local st = room.stairs[i + 1] -- 1447
			local n = st.steps + 1 -- 1448
			local stepW = (st.x1 - st.x0) / n -- 1449
			local k = 0 -- 1450
			do -- 1450
				k = 0 -- 1451
				while k < n do -- 1451
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1452
					local x0 = st.x0 + stepW * k -- 1453
					local ____self_boxes_69 = self.boxes -- 1456
					local ____temp_67 = x0 + stepW -- 1457
					local ____temp_68 = -8 -- 1457
					local ____temp_66 -- 1458
					if room.depth == nil then -- 1458
						____temp_66 = nil -- 1458
					else -- 1458
						____temp_66 = st.depth -- 1458
					end -- 1458
					____self_boxes_69[#____self_boxes_69 + 1] = { -- 1456
						x0 = x0, -- 1457
						x1 = ____temp_67, -- 1457
						y0 = ____temp_68, -- 1457
						y1 = y, -- 1457
						depth = ____temp_66, -- 1458
						passable = true, -- 1459
						crouchStep = st.crouchStep -- 1459
					} -- 1459
					k = k + 1 -- 1451
				end -- 1451
			end -- 1451
			i = i + 1 -- 1446
		end -- 1446
	end -- 1446
end -- 1414
function Play.prototype.setupCampaign(self) -- 1469
	local wr = self.room -- 1470
	local c = wr.campaign -- 1471
	if c == nil then -- 1471
		return -- 1473
	end -- 1473
	self.roomStartTick = self.run.ticks -- 1475
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 1476
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1476
		self.run.joined = true -- 1480
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1480
		local ____self_run_74 = self.run -- 1483
		local ____temp_73 -- 1483
		if wr.key == "s2-drygoods" then -- 1483
			local ____temp_72 = self.run.route ~= "drygoods" -- 1484
			if not ____temp_72 then -- 1484
				local ____opt_70 = self.run.props.s2_board -- 1484
				____temp_72 = (____opt_70 and ____opt_70.broken) == true -- 1484
			end -- 1484
			____temp_73 = ____temp_72 -- 1484
		else -- 1484
			____temp_73 = wr.key == "c1-yard" and self.run.c1Latch -- 1485
		end -- 1485
		____self_run_74.joined = ____temp_73 -- 1483
	end -- 1483
	local x = wr.minX + 60 -- 1487
	local y = 0 -- 1488
	local depth = 0 -- 1489
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1489
		x = wr.minX + 210 -- 1491
		depth = -32 -- 1492
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1492
		x = wr.minX + 40 -- 1494
		y = 32 -- 1495
		depth = 32 -- 1496
	end -- 1496
	self.player = { -- 1498
		x = x, -- 1499
		y = y, -- 1499
		depth = depth, -- 1499
		depthSpeed = 0, -- 1499
		vx = 0, -- 1499
		vy = 0, -- 1499
		w = SOLDIER_W, -- 1500
		h = SOLDIER_H, -- 1500
		onGround = y <= 0, -- 1500
		facing = 1, -- 1500
		crouch = false, -- 1500
		rollT = 0, -- 1500
		covered = false, -- 1500
		alive = true -- 1500
	} -- 1500
	self.coyoteT = 0 -- 1502
	self.jumpBufT = 0 -- 1503
	self.playerJumped = false -- 1504
	self.jumpCutActive = false -- 1505
	self.partner = { -- 1506
		x = x + 60, -- 1507
		y = y, -- 1507
		depth = depth, -- 1507
		depthSpeed = 0, -- 1507
		vx = 0, -- 1507
		vy = 0, -- 1507
		w = CHILD_W, -- 1508
		h = CHILD_H, -- 1508
		onGround = y <= 0, -- 1508
		facing = 1, -- 1508
		crouch = false, -- 1508
		rollT = 0, -- 1508
		covered = false, -- 1508
		alive = true -- 1508
	} -- 1508
	self.cam.x = x -- 1510
	self.cam.y = y + CAM_LOOK_UP -- 1511
	self.phase = "run" -- 1512
	self.hp = self.maxHp -- 1513
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1513
		if self.run.story.talents == nil then -- 1513
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1516
		end -- 1516
		local st = self.run.story.talents -- 1518
		local variants = ESCORT_VARIANTS[wr.key] -- 1519
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1519
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1521
		else -- 1521
			st.variant = 0 -- 1523
		end -- 1523
		if wr.key == "escort3" then -- 1523
			if st.room ~= "escort3" then -- 1523
				st.room = "escort3" -- 1529
				st.deferred = true -- 1530
				st.offers = {} -- 1531
			end -- 1531
		else -- 1531
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1534
		end -- 1534
	end -- 1534
	self:buildEnemies() -- 1537
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1538
	local i = 0 -- 1539
	do -- 1539
		i = 0 -- 1540
		while i < #self.boxes do -- 1540
			do -- 1540
				local b = self.boxes[i + 1] -- 1541
				if b.id == nil then -- 1541
					goto __continue162 -- 1543
				end -- 1543
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 1543
					b.broken = true -- 1547
					goto __continue162 -- 1548
				end -- 1548
				local st = self.run.props[b.id] -- 1550
				if st ~= nil then -- 1550
					b.broken = st.broken -- 1552
					local ____temp_75 -- 1553
					if b.breakable == nil then -- 1553
						____temp_75 = nil -- 1553
					else -- 1553
						____temp_75 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1553
					end -- 1553
					b.breakable = ____temp_75 -- 1553
					b.hidden = b.hidden == true and st.revealed ~= true -- 1554
					if b.hidden then -- 1554
						b.broken = true -- 1556
					end -- 1556
				elseif b.hidden == true then -- 1556
					b.broken = true -- 1560
				end -- 1560
			end -- 1560
			::__continue162:: -- 1560
			i = i + 1 -- 1540
		end -- 1540
	end -- 1540
	if wr.cart.bodyW > 0 then -- 1540
		self.cartAxle = wr.cart.startX -- 1564
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1564
			self.cartAxle = wr.cart.endX -- 1566
			self.cartDocked = true -- 1567
		end -- 1567
	end -- 1567
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1570
end -- 1469
function Play.prototype.log(self, line) -- 1573
	local ____self_run_log_76 = self.run.log -- 1573
	____self_run_log_76[#____self_run_log_76 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1574
	if #self.run.log > 120 then -- 1574
		table.remove(self.run.log, 1) -- 1576
	end -- 1576
end -- 1573
function Play.prototype.buildEnemies(self) -- 1580
	self.enemies = {} -- 1581
	if self.isCampaign then -- 1581
		local variants = ESCORT_VARIANTS[self.room.key] -- 1583
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1584
		local ____useVariant_80 -- 1589
		if useVariant then -- 1589
			local ____temp_79 = #variants - 1 -- 1590
			local ____opt_77 = self.run.story.talents -- 1590
			____useVariant_80 = math.max( -- 1590
				0, -- 1590
				math.min(____temp_79, ____opt_77 and ____opt_77.variant or 0) -- 1590
			) -- 1590
		else -- 1590
			____useVariant_80 = 0 -- 1591
		end -- 1591
		local vIdx = ____useVariant_80 -- 1589
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1592
		local i = 0 -- 1593
		do -- 1593
			i = 0 -- 1594
			while i < #spawnList do -- 1594
				local sp = spawnList[i + 1] -- 1595
				local kind = sp.kind or "gunner" -- 1596
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1597
				local sx = useVariant and self.ox + sp.x or sp.x -- 1598
				local ____self_enemies_81 = self.enemies -- 1598
				____self_enemies_81[#____self_enemies_81 + 1] = { -- 1599
					x = sx, -- 1600
					y = sp.y, -- 1600
					depth = sp.depth, -- 1600
					w = 26, -- 1600
					h = sp.h, -- 1600
					alive = true, -- 1600
					hitT = 0, -- 1600
					warnT = 0, -- 1600
					fireCd = 40, -- 1600
					kind = kind, -- 1601
					shieldHp = hp, -- 1601
					shieldHpMax = hp, -- 1601
					drop = sp.drop or "none", -- 1601
					homeX = sx, -- 1602
					swingT = 0, -- 1602
					awake = false, -- 1602
					squad = i -- 1602
				} -- 1602
				i = i + 1 -- 1594
			end -- 1594
		end -- 1594
		return -- 1605
	end -- 1605
	if self.room.key == "checkpoint" then -- 1605
		local ____self_enemies_82 = self.enemies -- 1605
		____self_enemies_82[#____self_enemies_82 + 1] = { -- 1608
			x = self.ox + 430, -- 1608
			y = 0, -- 1608
			w = 26, -- 1608
			h = 84, -- 1608
			alive = true, -- 1608
			hitT = 0, -- 1608
			warnT = 0, -- 1608
			fireCd = 0 -- 1608
		} -- 1608
		local ____self_enemies_83 = self.enemies -- 1608
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1609
			x = self.ox + 505, -- 1609
			y = 0, -- 1609
			w = 26, -- 1609
			h = 84, -- 1609
			alive = true, -- 1609
			hitT = 0, -- 1609
			warnT = 0, -- 1609
			fireCd = 0 -- 1609
		} -- 1609
		return -- 1610
	end -- 1610
	if self.room.key == "street" then -- 1610
		local ____self_enemies_84 = self.enemies -- 1610
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1614
			x = self.ox + 340, -- 1614
			y = 0, -- 1614
			w = 26, -- 1614
			h = 84, -- 1614
			alive = true, -- 1614
			hitT = 0, -- 1614
			warnT = 0, -- 1614
			fireCd = 0 -- 1614
		} -- 1614
		local ____self_enemies_85 = self.enemies -- 1614
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1615
			x = self.ox + 560, -- 1615
			y = 0, -- 1615
			w = 26, -- 1615
			h = 84, -- 1615
			alive = true, -- 1615
			hitT = 0, -- 1615
			warnT = 0, -- 1615
			fireCd = 0 -- 1615
		} -- 1615
	end -- 1615
end -- 1580
function Play.prototype.emit(self, name, data) -- 1621
	local ____self_events_86 = self.events -- 1621
	____self_events_86[#____self_events_86 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1622
	self.eventSeq = self.eventSeq + 1 -- 1623
	if #self.events > 256 then -- 1623
		table.remove(self.events, 1) -- 1625
	end -- 1625
end -- 1621
function Play.prototype.drainEvents(self) -- 1633
	local out = self.events -- 1634
	self.events = {} -- 1635
	return out -- 1636
end -- 1633
function Play.prototype.adoptEvents(self, events) -- 1645
	if #events == 0 then -- 1645
		return -- 1647
	end -- 1647
	local keep = {} -- 1649
	local i = 0 -- 1650
	do -- 1650
		i = 0 -- 1651
		while i < #events do -- 1651
			do -- 1651
				local e = events[i + 1] -- 1652
				if e.name == "knock" and e.data.room ~= self.room.key then -- 1652
					goto __continue184 -- 1654
				end -- 1654
				keep[#keep + 1] = e -- 1656
			end -- 1656
			::__continue184:: -- 1656
			i = i + 1 -- 1651
		end -- 1651
	end -- 1651
	if #keep == 0 then -- 1651
		return -- 1659
	end -- 1659
	self.events = __TS__ArrayConcat(keep, self.events) -- 1661
	do -- 1661
		i = 0 -- 1662
		while i < #self.events do -- 1662
			self.events[i + 1].seq = i -- 1663
			i = i + 1 -- 1662
		end -- 1662
	end -- 1662
	self.eventSeq = #self.events -- 1665
end -- 1645
function Play.prototype.talentRank(self, talent) -- 1668
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 1668
		return self.run.story.talents.ranks[talent] or 0 -- 1670
	end -- 1670
	return 0 -- 1672
end -- 1668
function Play.prototype.reloadNeedTicks(self) -- 1676
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 1677
end -- 1676
function Play.prototype.getStoryTalentOffers(self) -- 1681
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1681
		return {} -- 1683
	end -- 1683
	local st = self.run.story.talents -- 1685
	return st ~= nil and st.room == self.room.key and st.offers or ({}) -- 1686
end -- 1681
function Play.prototype.getStoryTalentRanks(self) -- 1690
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 1690
		return nil -- 1692
	end -- 1692
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 1694
end -- 1690
function Play.prototype.getEscortAttempt(self) -- 1698
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 1699
end -- 1698
function Play.prototype.chooseTalent(self, slot) -- 1702
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 1702
		return false -- 1704
	end -- 1704
	local st = self.run.story.talents -- 1706
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 1707
	if st == nil or talent == nil then -- 1707
		return false -- 1709
	end -- 1709
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 1711
	st.offers = {} -- 1712
	self.talentModalActive = false -- 1713
	local extraMsg = "" -- 1714
	if talent == "vitality" then -- 1714
		self.maxHp = self.maxHp + 1 -- 1716
		self.hp = self.hp + 1 -- 1717
		self.run.story.maxHp = self.maxHp -- 1718
		self.run.story.hp = self.hp -- 1719
	elseif talent == "salvage" then -- 1719
		local inv = self.run.inventory -- 1721
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 1721
			inv.wood = inv.wood + 1 -- 1723
			extraMsg = " · 得木纹筹×1" -- 1724
		else -- 1724
			inv.bell = inv.bell + 1 -- 1726
			extraMsg = " · 得铃纹筹×1" -- 1727
		end -- 1727
		self:syncCraftBench() -- 1729
	end -- 1729
	self.sessionDirty = true -- 1731
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 1732
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 1733
	return true -- 1734
end -- 1702
function Play.prototype.beginReload(self) -- 1741
	self.reloadT = self:reloadTicks() -- 1742
	local camp = self.room.campaign -- 1743
	if camp ~= nil and camp.reloadPuzzle == true then -- 1743
		self:openReloadPuzzle() -- 1745
	end -- 1745
end -- 1741
function Play.prototype.openReloadPuzzle(self) -- 1750
	self.jumpBufT = 0 -- 1751
	self.reloadOpen = true -- 1752
	self.reloadAnswerTicks = 0 -- 1753
	self.reloadWorldTicks = 0 -- 1754
	self.reloadPath = {RELOAD_START} -- 1755
	self.reloadPendingEffect = "" -- 1756
	self.reloadTryCount = self.reloadTryCount + 1 -- 1757
	self:emit( -- 1758
		"reloadOpen", -- 1758
		{ -- 1758
			tryCount = self.reloadTryCount, -- 1758
			needTicks = self:reloadNeedTicks() -- 1758
		} -- 1758
	) -- 1758
end -- 1750
function Play.prototype.closeReloadPuzzle(self) -- 1762
	self.reloadOpen = false -- 1763
	self.reloadAnswerTicks = 0 -- 1764
	self.reloadWorldTicks = 0 -- 1765
	self.reloadPath = {RELOAD_START} -- 1766
	self.reloadPendingEffect = "" -- 1767
end -- 1762
function Play.prototype.reloadTapNode(self, node) -- 1774
	if not self.reloadOpen then -- 1774
		return -- 1776
	end -- 1776
	local path = self.reloadPath -- 1778
	local last = path[#path] -- 1779
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1779
		self.reloadPath = {RELOAD_START} -- 1781
		self:emit("reloadInvalid", {node = node, at = last}) -- 1782
		return -- 1783
	end -- 1783
	path[#path + 1] = node -- 1785
	if node ~= RELOAD_TARGET then -- 1785
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1787
		return -- 1788
	end -- 1788
	if not reloadPathValid(path) then -- 1788
		self.reloadPath = {RELOAD_START} -- 1791
		self:emit("reloadInvalid", {node = node, at = last}) -- 1792
		return -- 1793
	end -- 1793
	self.reloadPendingEffect = reloadEffectOf(path) -- 1795
	self.reloadOpen = false -- 1796
	self.reloadT = 0 -- 1797
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1798
	self:flashSet( -- 1801
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1801
		1.4 -- 1801
	) -- 1801
end -- 1774
function Play.prototype.consumeReloadEffect(self) -- 1805
	local e = self.reloadPendingEffect -- 1806
	if e ~= "" then -- 1806
		self.reloadPendingEffect = "" -- 1808
	end -- 1808
	return e -- 1810
end -- 1805
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1817
	if count == nil then -- 1817
		count = 1 -- 1817
	end -- 1817
	if delayTicks == nil then -- 1817
		delayTicks = 60 -- 1817
	end -- 1817
	local best = -1 -- 1818
	local bestD = 1000000000 -- 1819
	local i = 0 -- 1820
	local woken = {} -- 1821
	local n = 0 -- 1822
	while n < count do -- 1822
		best = -1 -- 1824
		bestD = 1000000000 -- 1825
		do -- 1825
			i = 0 -- 1826
			while i < #self.enemies do -- 1826
				do -- 1826
					if woken[i] == true then -- 1826
						goto __continue218 -- 1828
					end -- 1828
					local e = self.enemies[i + 1] -- 1830
					if not e.alive then -- 1830
						goto __continue218 -- 1832
					end -- 1832
					local d = math.abs(e.x - from.x) -- 1834
					if d < bestD then -- 1834
						bestD = d -- 1836
						best = i -- 1837
					end -- 1837
				end -- 1837
				::__continue218:: -- 1837
				i = i + 1 -- 1826
			end -- 1826
		end -- 1826
		if best < 0 then -- 1826
			break -- 1841
		end -- 1841
		woken[best] = true -- 1843
		local e = self.enemies[best + 1] -- 1844
		e.awake = true -- 1845
		e.warnT = 0 -- 1846
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1847
		n = n + 1 -- 1848
	end -- 1848
	if n == 0 then -- 1848
		return -- 1851
	end -- 1851
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1853
end -- 1817
function Play.prototype.reloadTicks(self) -- 1856
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1857
end -- 1856
function Play.prototype.update(self, dt, input) -- 1860
	self:syncCraftBench() -- 1861
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1861
		self:closeCraftBench() -- 1863
		return -- 1864
	end -- 1864
	if input.pause.pressed then -- 1864
		self.paused = not self.paused -- 1867
	end -- 1867
	if self.flashT > 0 then -- 1867
		self.flashT = self.flashT - dt -- 1870
		if self.flashT <= 0 then -- 1870
			self.flash = "" -- 1872
		end -- 1872
	end -- 1872
	if self.traceT > 0 then -- 1872
		self.traceT = self.traceT - dt -- 1876
		if self.traceT <= 0 then -- 1876
			self.trace = nil -- 1878
		end -- 1878
	end -- 1878
	if self.paused then -- 1878
		self:updateCamera(dt) -- 1882
		return -- 1883
	end -- 1883
	if self.escortFailed then -- 1883
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1887
		self:updateCamera(dt) -- 1888
		return -- 1889
	end -- 1889
	if self.craftBench.active then -- 1889
		self:updateCamera(dt) -- 1894
		return -- 1895
	end -- 1895
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1895
		self:updateCamera(dt) -- 1899
		return -- 1900
	end -- 1900
	if self.reloadOpen then -- 1900
		local needTicks = self:reloadNeedTicks() -- 1906
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1907
		if self.reloadAnswerTicks > needTicks then -- 1907
			self.reloadOpen = false -- 1909
			self.reloadPendingEffect = "" -- 1910
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1911
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1912
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1912
			self:updateCamera(dt) -- 1914
			return -- 1915
		else -- 1915
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1917
		end -- 1917
	end -- 1917
	self.ticks = self.ticks + 1 -- 1921
	if self.invulnT > 0 then -- 1921
		self.invulnT = self.invulnT - 1 -- 1925
	end -- 1925
	if self.isCampaign then -- 1925
		local ____self_run_87, ____ticks_88 = self.run, "ticks" -- 1925
		____self_run_87[____ticks_88] = ____self_run_87[____ticks_88] + 1 -- 1928
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1929
	end -- 1929
	local p = self.player -- 1931
	self:stepPlayer(p, dt, input) -- 1932
	self:refreshCover(p, input) -- 1934
	if self.carryOn then -- 1934
		self:carryPose() -- 1936
	end -- 1936
	if self.isCampaign then -- 1936
		self:stepCampaign(dt, input) -- 1939
		if not self.carryOn then -- 1939
			self:stepCampaignPartner(dt) -- 1941
		end -- 1941
	end -- 1941
	self:stepEnemies(dt, input) -- 1946
	if not self.isCampaign then -- 1946
		self:stepStory(dt, input) -- 1948
		self:stepEscort(dt, input) -- 1949
		self:stepVillage(dt, input) -- 1950
		self:stepChase(dt, input) -- 1951
		self:stepInteract(dt, input) -- 1952
	end -- 1952
	self:updateGate() -- 1954
	self:updateCamera(dt) -- 1955
	self:syncStory() -- 1957
end -- 1860
function Play.prototype.needsCrouch(self, a) -- 1961
	for ____, box in ipairs(self.boxes) do -- 1962
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 1962
			return true -- 1967
		end -- 1967
	end -- 1967
	return false -- 1970
end -- 1961
function Play.prototype.coverAt(self, a) -- 1977
	local best = nil -- 1978
	local bestGap = 24 -- 1979
	local half = a.w / 2 -- 1980
	local i = 0 -- 1981
	do -- 1981
		i = 0 -- 1982
		while i < #self.boxes do -- 1982
			do -- 1982
				local b = self.boxes[i + 1] -- 1983
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1983
					goto __continue252 -- 1985
				end -- 1985
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1985
					goto __continue252 -- 1988
				end -- 1988
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1990
				if gap < bestGap then -- 1990
					bestGap = gap -- 1992
					best = b -- 1993
				end -- 1993
			end -- 1993
			::__continue252:: -- 1993
			i = i + 1 -- 1982
		end -- 1982
	end -- 1982
	return best -- 1996
end -- 1977
function Play.prototype.nearCover(self, a) -- 1999
	return self:coverAt(a) ~= nil -- 2000
end -- 1999
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2004
	if enemy == nil then -- 2004
		return false -- 2006
	end -- 2006
	local fromRight = enemy.x >= a.x -- 2008
	local edge = fromRight and b.x0 or b.x1 -- 2009
	local ____fromRight_89 -- 2010
	if fromRight then -- 2010
		____fromRight_89 = edge >= a.x - 0.001 and edge <= enemy.x -- 2010
	else -- 2010
		____fromRight_89 = edge <= a.x + 0.001 and edge >= enemy.x -- 2011
	end -- 2011
	local between = ____fromRight_89 -- 2010
	local separation = enemy.x - a.x -- 2012
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2013
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 2014
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2015
end -- 2004
function Play.prototype.nearestEnemy(self, a) -- 2018
	local best -- 2019
	local bestD = 1000000000 -- 2020
	local i = 0 -- 2021
	do -- 2021
		i = 0 -- 2022
		while i < #self.enemies do -- 2022
			do -- 2022
				local e = self.enemies[i + 1] -- 2023
				if not e.alive then -- 2023
					goto __continue261 -- 2025
				end -- 2025
				local d = math.abs(e.x - a.x) -- 2027
				if d < bestD then -- 2027
					bestD = d -- 2029
					best = e -- 2030
				end -- 2030
			end -- 2030
			::__continue261:: -- 2030
			i = i + 1 -- 2022
		end -- 2022
	end -- 2022
	return best -- 2033
end -- 2018
function Play.prototype.refreshCover(self, a, input) -- 2037
	if self.childMode then -- 2037
		self.coverNear = false -- 2039
		self.coverHug = false -- 2040
		self.coverEntity = "" -- 2041
		self.coverBlocking = false -- 2042
		a.covered = false -- 2043
		return -- 2044
	end -- 2044
	local b = self:coverAt(a) -- 2046
	self.coverNear = b ~= nil -- 2047
	a.covered = self.coverNear and input.cover.held -- 2048
	self.coverHug = a.covered -- 2049
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2050
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2051
		b, -- 2051
		a, -- 2051
		self:nearestEnemy(a) -- 2051
	) -- 2051
end -- 2037
function Play.prototype.cartHandleInReach(self, a) -- 2055
	if a == nil then -- 2055
		a = self.player -- 2055
	end -- 2055
	local c = self.room.cart -- 2056
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2056
		return false -- 2058
	end -- 2058
	local handleX = self.cartAxle + c.handleOffset -- 2060
	local ____table_childMode_90 -- 2061
	if self.childMode then -- 2061
		____table_childMode_90 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2062
	else -- 2062
		____table_childMode_90 = inReachDepth(a.depth, c.depth or 0) -- 2063
	end -- 2063
	local depthOk = ____table_childMode_90 -- 2061
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2064
end -- 2055
function Play.prototype.nearLowLedge(self, a, facing) -- 2069
	if facing == nil then -- 2069
		facing = a.facing -- 2069
	end -- 2069
	local reach = 26 -- 2070
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2071
	local x1 = x0 + reach -- 2072
	local i = 0 -- 2073
	do -- 2073
		i = 0 -- 2074
		while i < #self.boxes do -- 2074
			do -- 2074
				local b = self.boxes[i + 1] -- 2075
				if b.passable or b.broken or b.hidden or b.soft then -- 2075
					goto __continue270 -- 2076
				end -- 2076
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2076
					goto __continue270 -- 2078
				end -- 2078
				local rise = b.y1 - a.y -- 2080
				if rise > 0 and rise <= LEDGE_RISE then -- 2080
					return true -- 2082
				end -- 2082
			end -- 2082
			::__continue270:: -- 2082
			i = i + 1 -- 2074
		end -- 2074
	end -- 2074
	return false -- 2085
end -- 2069
function Play.prototype.stepPlayer(self, a, dt, input) -- 2088
	a.depthSpeed = 0 -- 2089
	if not a.alive then -- 2089
		return -- 2091
	end -- 2091
	local isChild = self.childMode -- 2093
	local lowArch = isChild and self:needsCrouch(a) -- 2095
	if self:storyLocked() then -- 2095
		a.vx = 0 -- 2098
		a.crouch = isChild and lowArch -- 2099
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2100
		self.coyoteT = 0 -- 2101
		self.jumpBufT = 0 -- 2102
		self.playerJumped = false -- 2103
		self.jumpCutActive = false -- 2104
		self:fallY(a, dt) -- 2105
		return -- 2106
	end -- 2106
	if not isChild and self.escort.state == "calming" then -- 2106
		a.crouch = false -- 2110
		a.h = SOLDIER_H -- 2111
		a.vx = 0 -- 2112
		self.coyoteT = 0 -- 2113
		self.jumpBufT = 0 -- 2114
		self.playerJumped = false -- 2115
		self.jumpCutActive = false -- 2116
		self:fallY(a, dt) -- 2117
		return -- 2118
	end -- 2118
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2120
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2121
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2122
	local nearCover = not isChild and self:nearCover(a) -- 2123
	a.covered = nearCover and input.cover.held -- 2124
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2126
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2127
	if a.onGround then -- 2127
		self.coyoteT = 0.09 -- 2131
		self.playerJumped = false -- 2132
		self.jumpCutActive = false -- 2133
	else -- 2133
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 2135
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 2135
			self.jumpCutActive = true -- 2137
		end -- 2137
	end -- 2137
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 2137
		self.jumpBufT = 0 -- 2141
	elseif input.jump.pressed then -- 2141
		self.jumpBufT = 0.1 -- 2143
		self.bufferedJumpReleased = input.jump.released -- 2144
	else -- 2144
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 2146
		if self.jumpBufT > 0 and input.jump.released then -- 2146
			self.bufferedJumpReleased = true -- 2147
		end -- 2147
	end -- 2147
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 2147
		a.rollT = 0 -- 2152
	end -- 2152
	if a.rollT > 0 then -- 2152
		if a.rollT <= 0.075 then -- 2152
			if input.fire.pressed and (not self.isCampaign or self.reloadT <= 0) then -- 2152
				a.rollT = 0 -- 2156
				self.jumpBufT = 0 -- 2157
				self:shoot(a) -- 2158
				return -- 2159
			end -- 2159
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 2159
				a.rollT = 0 -- 2162
				a.vy = SOLDIER_JUMP -- 2163
				a.onGround = false -- 2164
				self.coyoteT = 0 -- 2165
				self.jumpBufT = 0 -- 2166
				self.playerJumped = true -- 2167
				self.jumpCutActive = self.bufferedJumpReleased -- 2168
				self:flashSet("翻上去", 0.3) -- 2169
				return -- 2170
			end -- 2170
		end -- 2170
		local rollStep = math.min(dt, a.rollT) -- 2173
		local progress = 1 - (a.rollT - rollStep / 2) / ROLL_TIME -- 2174
		local curveMul = 1.28 - 0.56 * progress -- 2175
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 2176
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2177
		a.vx = a.facing * rollSpd * curveMul -- 2178
		self:slideX(a, a.vx * rollStep) -- 2179
		self:fallY(a, dt, true) -- 2180
		if a.rollT <= 0 then -- 2180
			self:flashSet("翻滚结束", 0.5) -- 2182
		end -- 2182
		return -- 2184
	end -- 2184
	if not isChild and self.jumpBufT > 0 then -- 2184
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 2188
		local vault = self:nearLowLedge(a, facing) -- 2189
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 2190
		if canVault then -- 2190
			a.facing = facing -- 2192
			self.jumpBufT = 0 -- 2193
			a.vy = SOLDIER_JUMP -- 2194
			a.onGround = false -- 2195
			self.coyoteT = 0 -- 2196
			self.playerJumped = true -- 2197
			self.jumpCutActive = self.bufferedJumpReleased -- 2198
			self:flashSet("翻上去", 0.3) -- 2199
			return -- 2200
		end -- 2200
		if a.onGround then -- 2200
			a.facing = facing -- 2203
			self.jumpBufT = 0 -- 2204
			a.rollT = ROLL_TIME -- 2205
			self:flashSet("翻滚", 0.3) -- 2206
			return -- 2207
		end -- 2207
	end -- 2207
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2211
	if isChild then -- 2211
		if input.cover.held then -- 2211
			speed = CHILD_SLOW -- 2214
		end -- 2214
		if a.crouch then -- 2214
			speed = CHILD_SLOW -- 2217
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2217
			speed = CHILD_SPEED * 1.22 -- 2221
		end -- 2221
	else -- 2221
		if self:isEscortRoom() then -- 2221
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2225
		end -- 2225
		if a.covered then -- 2225
			speed = speed * 0.45 -- 2228
		end -- 2228
	end -- 2228
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2233
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2234
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2236
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2237
	if dir ~= 0 then -- 2237
		a.facing = dir > 0 and 1 or -1 -- 2239
	end -- 2239
	local targetVx = dir * speed * diagonal -- 2242
	if handsBusy then -- 2242
		a.vx = 0 -- 2244
	elseif dir ~= 0 then -- 2244
		local reversing = a.vx * targetVx < -1 -- 2246
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 2247
		local maxStep = speed / rampTime * dt -- 2248
		local diffVx = targetVx - a.vx -- 2249
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 2250
	else -- 2250
		local stopTime = a.onGround and 0.04 or 0.08 -- 2252
		local maxDecel = speed / stopTime * dt -- 2253
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 2254
	end -- 2254
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 2258
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 2258
		a.vy = CHILD_JUMP -- 2260
		a.onGround = false -- 2261
		self.coyoteT = 0 -- 2262
		self.jumpBufT = 0 -- 2263
		self.playerJumped = true -- 2264
		self.jumpCutActive = self.bufferedJumpReleased -- 2265
		self:flashSet("跳", 0.25) -- 2266
	end -- 2266
	local previousDepth = a.depth -- 2270
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2271
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2272
	self:slideX(a, a.vx * dt) -- 2273
	self:fallY(a, dt, true) -- 2274
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2274
		self:shoot(a) -- 2278
	end -- 2278
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 2281
	local ____temp_93 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2282
	if ____temp_93 then -- 2282
		local ____opt_91 = self.room.campaign -- 2282
		____temp_93 = (____opt_91 and ____opt_91.reloadPuzzle) == true -- 2282
	end -- 2282
	if ____temp_93 and wantManualReload then -- 2282
		input.uiRightPressed = false -- 2284
		self:beginReload() -- 2285
	end -- 2285
end -- 2088
function Play.prototype.stepPartner(self, p, dt) -- 2290
	local a = self.partner -- 2291
	if not a.alive then -- 2291
		return -- 2293
	end -- 2293
	a.crouch = false -- 2295
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2296
	a.vx = 0 -- 2297
	a.depthSpeed = 0 -- 2298
	self:fallY(a, dt) -- 2299
end -- 2290
function Play.prototype.stepEscort(self, dt, input) -- 2306
	local a = self.partner -- 2307
	a.depthSpeed = 0 -- 2308
	if not a.alive then -- 2308
		return -- 2310
	end -- 2310
	if self.room.key == "gatepath" then -- 2310
		if self.carryOn then -- 2310
			return -- 2315
		end -- 2315
		local p = self.player -- 2318
		a.depth = p.depth -- 2319
		a.facing = p.facing -- 2320
		a.crouch = false -- 2321
		a.h = CHILD_H -- 2322
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2323
		a.y = p.y -- 2324
		a.vy = 0 -- 2325
		a.vx = p.vx -- 2326
		a.onGround = p.onGround -- 2327
		return -- 2328
	end -- 2328
	if not self:escortOn() then -- 2328
		a.vx = 0 -- 2331
		self:fallY(a, dt) -- 2332
		return -- 2333
	end -- 2333
	local p = self.player -- 2335
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2336
	local hadKnock1 = self.escort.knock1 -- 2337
	local hadKnock2 = self.escort.knock2 -- 2338
	self.calmConsumed = self.escort:update( -- 2339
		input, -- 2339
		p.x, -- 2339
		p.facing, -- 2339
		a.x, -- 2339
		dist -- 2339
	) -- 2339
	if not hadKnock1 and self.escort.knock1 then -- 2339
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2342
	end -- 2342
	if not hadKnock2 and self.escort.knock2 then -- 2342
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2345
	end -- 2345
	a.crouch = self.escort.crouchPose -- 2347
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2348
	if not self.escort.stopped then -- 2348
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2350
		local previousDepth = a.depth -- 2351
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2352
		local distance = math.max( -- 2353
			-travel, -- 2353
			math.min(travel, targetDepth - previousDepth) -- 2353
		) -- 2353
		self:slideDepth(a, distance) -- 2354
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2355
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2355
			a.vy = CHILD_JUMP -- 2357
			a.onGround = false -- 2358
		end -- 2358
	end -- 2358
	local dir = self.escort:moveDir(a.x) -- 2361
	a.vx = dir * CHILD_SPEED -- 2362
	if dir ~= 0 then -- 2362
		a.facing = dir -- 2364
		local before = a.x -- 2365
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2366
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2366
			a.vy = CHILD_JUMP -- 2369
			a.onGround = false -- 2370
		end -- 2370
	end -- 2370
	self:fallY(a, dt) -- 2373
end -- 2306
function Play.prototype.escortOn(self) -- 2377
	if self.room.key == "checkpoint" then -- 2377
		return true -- 2379
	end -- 2379
	if self.room.key == "gatepath" then -- 2379
		return true -- 2382
	end -- 2382
	if self.room.key == "prologue" then -- 2382
		return self.phase == "prologue-follow" -- 2385
	end -- 2385
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2385
		return true -- 2389
	end -- 2389
	return self.room.key == "street" -- 2391
end -- 2377
function Play.prototype.storyLocked(self) -- 2395
	if self.caughtT > 0 then -- 2395
		return true -- 2397
	end -- 2397
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2397
		return true -- 2401
	end -- 2401
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2401
		return true -- 2404
	end -- 2404
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2404
		return true -- 2407
	end -- 2407
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2407
		return true -- 2410
	end -- 2410
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2410
		return true -- 2413
	end -- 2413
	if self.craftBench.active then -- 2413
		return true -- 2417
	end -- 2417
	return false -- 2419
end -- 2395
function Play.prototype.swapToChild(self, x) -- 2423
	local tmp = self.player -- 2424
	self.player = self.partner -- 2425
	self.partner = tmp -- 2426
	self.childMode = true -- 2427
	self.player.alive = true -- 2428
	self.player.x = self.ox + x -- 2429
	self.player.y = 0 -- 2430
	self.player.depth = 0 -- 2431
	self.player.depthSpeed = 0 -- 2432
	self.player.vy = 0 -- 2433
	self.player.vx = 0 -- 2434
	self.player.onGround = true -- 2435
	self.player.crouch = false -- 2436
	self.player.h = CHILD_H -- 2437
	self.player.facing = 1 -- 2438
	self.player.rollT = 0 -- 2439
	self.coyoteT = 0 -- 2440
	self.jumpBufT = 0 -- 2441
	self.playerJumped = false -- 2442
	self.jumpCutActive = false -- 2443
	self.partner.alive = true -- 2444
	self.cam.x = self.player.x -- 2445
end -- 2423
function Play.prototype.swapToSoldier(self, x, childX) -- 2449
	local tmp = self.player -- 2450
	self.player = self.partner -- 2451
	self.partner = tmp -- 2452
	self.childMode = false -- 2453
	self.player.alive = true -- 2454
	self.player.x = self.ox + x -- 2455
	self.player.y = 0 -- 2456
	self.player.depth = 0 -- 2457
	self.player.depthSpeed = 0 -- 2458
	self.player.vy = 0 -- 2459
	self.player.vx = 0 -- 2460
	self.player.onGround = true -- 2461
	self.player.crouch = false -- 2462
	self.player.h = SOLDIER_H -- 2463
	self.player.facing = 1 -- 2464
	self.player.rollT = 0 -- 2465
	self.coyoteT = 0 -- 2466
	self.jumpBufT = 0 -- 2467
	self.playerJumped = false -- 2468
	self.jumpCutActive = false -- 2469
	self.partner.alive = true -- 2470
	self.partner.x = self.ox + childX -- 2471
	self.partner.y = 0 -- 2472
	self.partner.depth = 0 -- 2473
	self.partner.depthSpeed = 0 -- 2474
	self.partner.vx = 0 -- 2475
	self.partner.vy = 0 -- 2476
	self.partner.onGround = true -- 2477
	self.partner.crouch = true -- 2478
	self.partner.h = CHILD_CROUCH_H -- 2479
	self.cam.x = self.player.x -- 2480
end -- 2449
function Play.prototype.stepStory(self, dt, input) -- 2484
	if self.room.key == "prologue" then -- 2484
		self:stepPrologue(dt, input) -- 2486
	elseif self.room.key == "street" then -- 2486
		self:stepStreet(dt, input) -- 2488
	elseif self.room.key == "gate" then -- 2488
		self:stepGate(dt, input) -- 2490
	elseif self.room.key == "gatepath" then -- 2490
		self:stepGatePath() -- 2492
	elseif self.room.key == "tower" then -- 2492
		self:stepTower(dt, input) -- 2494
	elseif self.room.key == "museum" then -- 2494
		self:stepMuseum(dt, input) -- 2496
	end -- 2496
end -- 2484
function Play.prototype.canPersistProgress(self) -- 2502
	return not self.isCampaign and self.run.source == "official" -- 2503
end -- 2502
function Play.prototype.wellWindow(self) -- 2507
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2508
end -- 2507
function Play.prototype.nearWell(self) -- 2513
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2514
end -- 2513
function Play.prototype.pickWell(self) -- 2522
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2522
		return false -- 2524
	end -- 2524
	self.phase = "prologue-well" -- 2526
	self.phaseTick = 0 -- 2527
	self.wellOpen = false -- 2528
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2529
	self:log("旧井拾取") -- 2530
	return true -- 2531
end -- 2522
function Play.prototype.stepPrologue(self, dt, input) -- 2534
	local child = self.partner -- 2535
	if self.museumReturn then -- 2535
		self.museumReturn = false -- 2538
		self.phase = "prologue-wait" -- 2539
		self.phaseTick = 0 -- 2540
		self.player.x = self.ox + 260 -- 2541
		self.player.y = 0 -- 2542
		self.player.depth = 0 -- 2543
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2544
	end -- 2544
	if self.phase == "prologue-wake" then -- 2544
		self.introTick = self.introTick + 1 -- 2548
		if self.introTick == 60 then -- 2548
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2550
		end -- 2550
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2550
			self.phase = "prologue-shadow" -- 2553
			self.introTick = 0 -- 2554
			self:flashSet("门缝里两道影子", 1.2) -- 2555
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2556
		end -- 2556
		return -- 2558
	end -- 2558
	if self.phase == "prologue-shadow" then -- 2558
		self.introTick = self.introTick + 1 -- 2561
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2561
			self.phase = "prologue-escape" -- 2564
			self.introTick = 0 -- 2565
			self.escapeRemaining = self.escapeDuration -- 2566
			self.escapeRetryCount = 0 -- 2567
			self:swapToChild(100) -- 2568
			self:flashSet( -- 2569
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2569
				1.6 -- 2569
			) -- 2569
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2570
		end -- 2570
		return -- 2574
	end -- 2574
	if self.phase == "prologue-escape" then -- 2574
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2577
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2577
			self.phase = "prologue-hide" -- 2580
			self.introTick = 0 -- 2581
			self.player.vx = 0 -- 2582
			self.player.crouch = true -- 2583
			self.player.h = CHILD_CROUCH_H -- 2584
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2585
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2586
			return -- 2590
		end -- 2590
		if self.escapeRemaining <= 0 then -- 2590
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2594
			self.player.x = self.ox + 100 -- 2595
			self.player.y = 0 -- 2596
			self.player.depth = 0 -- 2597
			self.player.vx = 0 -- 2598
			self.player.vy = 0 -- 2599
			self.escapeRemaining = self.escapeDuration -- 2600
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2601
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2602
			return -- 2603
		end -- 2603
		return -- 2605
	end -- 2605
	if self.phase == "prologue-hide" then -- 2605
		self.introTick = self.introTick + 1 -- 2608
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2608
			self.phase = "prologue-wait" -- 2611
			self.phaseTick = 0 -- 2612
			self.introTick = 0 -- 2613
			self:swapToSoldier(260, 300) -- 2614
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2615
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2616
		end -- 2616
		return -- 2618
	end -- 2618
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2621
	if self.phase == "prologue-wait" then -- 2621
		child.crouch = true -- 2623
		child.h = CHILD_CROUCH_H -- 2624
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2624
			self:pickWell() -- 2626
			return -- 2627
		end -- 2627
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2627
			self.archive.museumPhase = "well_reflect" -- 2632
			self.archiveDirty = true -- 2633
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2634
			return -- 2635
		end -- 2635
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2637
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2639
		if near and input.interact.pressed then -- 2639
			self.phase = "prologue-give" -- 2641
			self.phaseTick = 0 -- 2642
			self:flashSet("递出针套", 1) -- 2643
		end -- 2643
		return -- 2645
	end -- 2645
	if self.phase == "prologue-well" then -- 2645
		self.phaseTick = self.phaseTick + 1 -- 2649
		if self.phaseTick == 12 then -- 2649
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2651
		elseif self.phaseTick >= 30 then -- 2651
			self.phase = "prologue-wait" -- 2653
			self.phaseTick = 0 -- 2654
			self.wellTaken = true -- 2655
			self.wellOpen = false -- 2656
			self.run.archive.artifactOwned = true -- 2657
			self.archiveDirty = true -- 2658
			self:emit("artifactFound", { -- 2659
				x = self.ox + self.wellX, -- 2660
				y = 0, -- 2660
				room = "prologue", -- 2660
				once = true, -- 2660
				source = self.run.source -- 2661
			}) -- 2661
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2663
			self:log("井底取到时间穿梭器") -- 2664
		end -- 2664
		return -- 2666
	end -- 2666
	if self.phase == "prologue-give" then -- 2666
		self.phaseTick = self.phaseTick + 1 -- 2669
		if self.phaseTick == 36 then -- 2669
			self:flashSet("针套递过去", 0.9) -- 2671
		elseif self.phaseTick == 108 then -- 2671
			self:flashSet("纸条塞进针套", 1) -- 2673
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2673
			self.phase = "prologue-follow" -- 2675
			self.phaseTick = 0 -- 2676
			child.crouch = false -- 2677
			child.h = CHILD_H -- 2678
			self:flashSet("她跟上了", 1.2) -- 2679
		end -- 2679
		return -- 2681
	end -- 2681
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2681
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2685
		self:requestRoom(next, "序章跟到门口") -- 2686
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2687
	end -- 2687
end -- 2534
function Play.prototype.stepStreet(self, dt, input) -- 2692
	local p = self.player -- 2693
	local c = self.partner -- 2694
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2694
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2696
		self:requestRoom(next, "两人都到街尾") -- 2697
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2698
	end -- 2698
end -- 2692
function Play.prototype.spawnGateWave(self) -- 2702
	local ____self_94, ____gateSpawned_95 = self, "gateSpawned" -- 2702
	local ____self_gateSpawned_96 = ____self_94[____gateSpawned_95] -- 2702
	____self_94[____gateSpawned_95] = ____self_gateSpawned_96 + 1 -- 2703
	local idx = ____self_gateSpawned_96 -- 2703
	local enemy = { -- 2704
		x = self.ox + 620 + idx * 62, -- 2705
		y = 0, -- 2705
		w = 26, -- 2705
		h = 84, -- 2705
		alive = true, -- 2706
		hitT = 0, -- 2706
		warnT = 0, -- 2706
		fireCd = 90 + idx * 45 -- 2706
	} -- 2706
	local ____self_enemies_97 = self.enemies -- 2706
	____self_enemies_97[#____self_enemies_97 + 1] = enemy -- 2708
	return enemy -- 2709
end -- 2702
function Play.prototype.restoreGateSession(self, s) -- 2713
	local ____opt_98 = self.room.story -- 2713
	local g = ____opt_98 and ____opt_98.gate -- 2714
	if g == nil then -- 2714
		return -- 2715
	end -- 2715
	self.gateFailCount = s.gateFailCount or 0 -- 2716
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 2716
		return -- 2717
	end -- 2717
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 2718
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 2719
	self.gateRestartArmed = not self.gateNeedConfirm -- 2720
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 2720
		return -- 2721
	end -- 2721
	self.partner.x = g.waitX -- 2722
	if s.phase ~= "gate-hold" then -- 2722
		return -- 2723
	end -- 2723
	self.phase = "gate-hold" -- 2724
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 2725
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2725
		local ____opt_100 = s.gateEnemies -- 2725
		local saved = ____opt_100 and ____opt_100[self.gateSpawned + 1] -- 2727
		local enemy = self:spawnGateWave() -- 2728
		if saved ~= nil then -- 2728
			enemy.x = math.max( -- 2731
				self.room.minX, -- 2731
				math.min(self.room.maxX, saved.x) -- 2731
			) -- 2731
			enemy.alive = saved.alive -- 2732
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 2733
			enemy.fireCd = saved.fireCd -- 2734
		end -- 2734
	end -- 2734
end -- 2713
function Play.prototype.stepGate(self, dt, input) -- 2740
	local ____temp_102 -- 2741
	if self.room.story == nil then -- 2741
		____temp_102 = nil -- 2741
	else -- 2741
		____temp_102 = self.room.story.gate -- 2741
	end -- 2741
	local g = ____temp_102 -- 2741
	if g == nil then -- 2741
		return -- 2743
	end -- 2743
	local p = self.player -- 2745
	if self.phase == "gate-idle" then -- 2745
		local a = self.partner -- 2748
		local gap = g.waitX - a.x -- 2749
		if math.abs(gap) > 3 then -- 2749
			a.facing = gap > 0 and 1 or -1 -- 2751
			a.vx = a.facing * CHILD_SPEED -- 2752
			local beforeX = a.x -- 2753
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2754
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2754
				a.vy = CHILD_JUMP -- 2756
				a.onGround = false -- 2757
			end -- 2757
			self:fallY(a, dt) -- 2759
		else -- 2759
			a.vx = 0 -- 2761
			a.x = g.waitX -- 2762
		end -- 2762
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2765
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2766
		if self.gateNeedConfirm then -- 2766
			if not input.interact.held then -- 2766
				self.gateRestartArmed = true -- 2771
			end -- 2771
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2771
				self.gateNeedConfirm = false -- 2774
				self.gateRestartArmed = true -- 2775
				self.phase = "gate-hold" -- 2776
				self.gateTick = 0 -- 2777
				self.gateSpawned = 0 -- 2778
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2779
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2780
			end -- 2780
			return -- 2782
		end -- 2782
		if atWinch and atWait then -- 2782
			self.phase = "gate-hold" -- 2785
			self.gateTick = 0 -- 2786
			self.gateSpawned = 0 -- 2787
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2788
		end -- 2788
		return -- 2790
	end -- 2790
	if self.phase == "gate-hold" then -- 2790
		self.gateTick = self.gateTick + 1 -- 2793
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 2793
			local idx = self.gateSpawned -- 2796
			self:spawnGateWave() -- 2797
			self:flashSet( -- 2798
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2798
				0.9 -- 2798
			) -- 2798
		end -- 2798
		if self.gateTick == 900 then -- 2798
			self:flashSet("棚布落下", 1) -- 2801
		elseif self.gateTick == 2100 then -- 2801
			self:flashSet("门底透进冷光了", 1) -- 2803
		end -- 2803
		if self.gateTick >= g.holdTicks then -- 2803
			self:captureGateBlood() -- 2808
			self.phase = "gate-send" -- 2809
			self.phaseTick = 0 -- 2810
			self.enemies = {} -- 2812
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2813
		end -- 2813
		return -- 2815
	end -- 2815
	if self.phase == "gate-send" then -- 2815
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2818
		if near and input.interact.pressed then -- 2818
			self:commitRoute() -- 2822
			self:swapToChild(g.doorX + 30) -- 2823
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2824
			self.phaseTick = 0 -- 2825
			self.countTick = 0 -- 2826
			self.countArmed = false -- 2828
			self.countPrevMove = input.moveX -- 2829
			self:flashSet("门开了 · 送她出去", 1.8) -- 2830
		end -- 2830
		return -- 2832
	end -- 2832
	if self.phase == "gate-farewell" then -- 2832
		self.phaseTick = self.phaseTick + 1 -- 2835
		self.countPrevMove = input.moveX -- 2836
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2836
			self.phase = "gate-count" -- 2838
			self.phaseTick = 0 -- 2839
			self.countTick = 0 -- 2840
			self.countArmed = false -- 2841
		end -- 2841
		return -- 2843
	end -- 2843
	if self.phase == "gate-count" then -- 2843
		self.countTick = self.countTick + 1 -- 2846
		if self.countTick == 360 then -- 2846
			self:flashSet("门关上", 0.9) -- 2848
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2848
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2850
			if self.storyRoute == "soldier" then -- 2850
				self.phase = "gate-wait" -- 2856
				self.phaseTick = 0 -- 2857
				self.knocks = 1 -- 2858
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2859
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2861
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2862
			else -- 2862
				self:flashSet("数到二十", 2.2) -- 2864
			end -- 2864
		end -- 2864
		local prevMove = self.countPrevMove -- 2869
		self.countPrevMove = input.moveX -- 2870
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2870
			if prevMove <= 0 and input.moveX > 0 then -- 2870
				self.countArmed = true -- 2873
			end -- 2873
			if self.countArmed and input.moveX > 0 then -- 2873
				self.phase = "gate-walk" -- 2876
				self.phaseTick = 0 -- 2877
				self:flashSet("她迈出第一步", 1.4) -- 2878
				self:emit("storyExit", { -- 2879
					route = "child", -- 2879
					via = "walk", -- 2879
					countTick = self.countTick, -- 2879
					hp = self.hp, -- 2879
					maxHp = self.maxHp -- 2879
				}) -- 2879
			end -- 2879
		end -- 2879
		return -- 2882
	end -- 2882
	if self.phase == "gate-wait" then -- 2882
		self.phaseTick = self.phaseTick + 1 -- 2886
		if self.phaseTick == 12 then -- 2886
			self.knocks = 2 -- 2888
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2889
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2890
		end -- 2890
		local held = input.interact.held or self.intentGateReunionHold -- 2892
		if not held then -- 2892
			if self.handTicks > 0 then -- 2892
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2895
			end -- 2895
			self.handTicks = 0 -- 2897
			self.handArmed = true -- 2898
			return -- 2899
		end -- 2899
		if self.handArmed then -- 2899
			self.handTicks = self.handTicks + 1 -- 2902
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2902
				self.intentGateReunionHold = false -- 2904
				self.phase = "gate-hand" -- 2905
				self.phaseTick = 0 -- 2906
				self.handDone = true -- 2907
				self.tied = true -- 2908
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2909
				if not self.lineSaid then -- 2909
					self.lineSaid = true -- 2911
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2912
				end -- 2912
				self:flashSet("我们走吧。", 3) -- 2914
			end -- 2914
		end -- 2914
		return -- 2917
	end -- 2917
	if self.phase == "gate-hand" then -- 2917
		self.phaseTick = self.phaseTick + 1 -- 2921
		if self.phaseTick == 30 then -- 2921
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2923
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2923
			self:emit("storyExit", { -- 2925
				route = "soldier", -- 2925
				via = "hand", -- 2925
				handTicks = self.handTicks, -- 2925
				hp = self.hp, -- 2925
				maxHp = self.maxHp -- 2925
			}) -- 2925
			self:requestRoom("gatepath", "牵手同行") -- 2926
		end -- 2926
		return -- 2928
	end -- 2928
	if self.phase == "gate-walk" then -- 2928
		if self.player.x >= g.exitX then -- 2928
			self:requestRoom("outside", "走出城门") -- 2933
			self:flashSet("出城门 · 城外", 1.4) -- 2934
		end -- 2934
	end -- 2934
end -- 2740
function Play.prototype.captureGateBlood(self) -- 2943
	self.hpAtGate = self.hp -- 2944
	self.maxHpAtGate = self.maxHp -- 2945
end -- 2943
function Play.prototype.commitRoute(self) -- 2952
	if self.storySettled then -- 2952
		return -- 2954
	end -- 2954
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2956
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2957
	self.hpAtGate = hp -- 2958
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2959
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2960
	self.storySettled = true -- 2961
	self.sessionDirty = true -- 2962
	self:emit("storyRouteLocked", { -- 2963
		route = self.storyRoute, -- 2964
		hp = self.hp, -- 2964
		maxHp = self.maxHp, -- 2964
		hpAtGate = self.hpAtGate, -- 2965
		maxHpAtGate = self.maxHpAtGate -- 2965
	}) -- 2965
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2967
end -- 2952
function Play.prototype.syncStory(self) -- 2971
	local s = self.run.story -- 2972
	if s == nil then -- 2972
		return -- 2974
	end -- 2974
	s.hp = self.hp -- 2976
	s.maxHp = self.maxHp -- 2977
	s.route = self.storyRoute -- 2978
	s.settled = self.storySettled -- 2979
	s.hpAtGate = self.hpAtGate -- 2980
	s.maxHpAtGate = self.maxHpAtGate -- 2981
	s.handDone = self.handDone -- 2982
	s.lineSaid = self.lineSaid -- 2983
	s.tied = self.tied -- 2984
	s.carry = self.carryOn -- 2985
	s.museumReturn = self.museumReturn -- 2986
	s.escortDone = self.escortDone -- 2987
	s.craftedWeapon = self.run.story.craftedWeapon -- 2988
	s.equippedWeapon = self.equippedWeapon -- 2989
	s.ending = self.run.story.ending -- 2990
	if self.room.key == "gate" then -- 2990
		s.phase = self.phase -- 2992
		s.countTick = self.countTick -- 2993
		s.phaseTick = self.phaseTick -- 2994
		s.handTicks = self.handTicks -- 2995
	end -- 2995
	if self.room.key == "prologue" then -- 2995
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2995
			s.phase = self.phase -- 3000
			s.phaseTick = self.phaseTick -- 3001
		end -- 3001
	end -- 3001
	if self.room.key == "tower" then -- 3001
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 3001
			s.phase = self.phase -- 3007
			s.phaseTick = self.phaseTick -- 3008
		end -- 3008
	end -- 3008
end -- 2971
function Play.prototype.stepGatePath(self) -- 3014
	local ____temp_103 -- 3015
	if self.room.story == nil then -- 3015
		____temp_103 = nil -- 3015
	else -- 3015
		____temp_103 = self.room.story.gatepath -- 3015
	end -- 3015
	local gp = ____temp_103 -- 3015
	if self.phase == "gatepath-start" then -- 3015
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 3015
			self.carryOn = true -- 3018
			self.phase = "gatepath-carry" -- 3019
			self.phaseTick = 0 -- 3020
			self.pathDone = true -- 3021
			self.escortDone = false -- 3022
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 3023
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 3024
			self:flashSet("蹲下 · 背起小满", 2.6) -- 3025
		end -- 3025
		return -- 3027
	end -- 3027
	if self.phase == "gatepath-carry" then -- 3027
		self.phaseTick = self.phaseTick + 1 -- 3030
		if self.phaseTick == 20 then -- 3030
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 3032
		end -- 3032
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 3032
			self:requestRoom(gp.next, "背负进首战") -- 3035
			self:flashSet("背上她 · 巷口有脚步", 2) -- 3036
		end -- 3036
	end -- 3036
end -- 3014
function Play.prototype.carryPose(self) -- 3045
	local p = self.player -- 3046
	local a = self.partner -- 3047
	a.alive = true -- 3048
	a.x = p.x - p.facing * 12 -- 3049
	a.y = p.y + 26 -- 3050
	a.depth = p.depth -- 3051
	a.vx = p.vx -- 3052
	a.vy = 0 -- 3053
	a.onGround = true -- 3054
	a.crouch = false -- 3055
	a.h = CHILD_CROUCH_H -- 3056
	a.facing = p.facing -- 3057
end -- 3045
function Play.prototype.stepMuseum(self, dt, input) -- 3065
	self.partner.alive = false -- 3066
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 3067
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 3070
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 3071
	local intentTarget = self.pendingMuseumIntentTarget -- 3072
	self.pendingMuseumIntentTarget = "" -- 3073
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 3074
	if self.phase == "museum-cabinet" then -- 3074
		if atCase and interactHit or intentTarget == "cabinet" then -- 3074
			self.phase = "museum-hall" -- 3077
			self.phaseTick = 0 -- 3078
			if self:canPersistProgress() then -- 3078
				self.archive.museumPhase = "hall_walk" -- 3080
				self.archiveDirty = true -- 3081
			end -- 3081
			self:emit( -- 3083
				"museumStep", -- 3083
				{ -- 3083
					step = "cabinet", -- 3083
					x = self.ox + mu.cabinetX, -- 3083
					persisted = self:canPersistProgress() -- 3083
				} -- 3083
			) -- 3083
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 3084
		end -- 3084
		return -- 3086
	end -- 3086
	if self.phase == "museum-hall" then -- 3086
		if intentTarget == "lamp_direct" and nearLamp then -- 3086
			self:emit( -- 3090
				"museumStep", -- 3090
				{ -- 3090
					step = "hall", -- 3090
					x = self.ox + mu.hallX, -- 3090
					persisted = self:canPersistProgress() -- 3090
				} -- 3090
			) -- 3090
			self.phase = "museum-return" -- 3091
			self.phaseTick = 0 -- 3092
			if self:canPersistProgress() then -- 3092
				self.archive.museumPhase = "return_cabinet" -- 3094
				self.archiveDirty = true -- 3095
			end -- 3095
			self:emit( -- 3097
				"museumStep", -- 3097
				{ -- 3097
					step = "lamp", -- 3097
					x = self.ox + mu.lampX, -- 3097
					persisted = self:canPersistProgress() -- 3097
				} -- 3097
			) -- 3097
			self:flashSet("灯 · 转向西窗", 1.8) -- 3098
			return -- 3099
		end -- 3099
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3099
			self.phase = "museum-lamp" -- 3102
			self.phaseTick = 0 -- 3103
			if self:canPersistProgress() then -- 3103
				self.archive.museumPhase = "lamp_turn" -- 3105
				self.archiveDirty = true -- 3106
			end -- 3106
			self:emit( -- 3108
				"museumStep", -- 3108
				{ -- 3108
					step = "hall", -- 3108
					x = self.ox + mu.hallX, -- 3108
					persisted = self:canPersistProgress() -- 3108
				} -- 3108
			) -- 3108
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3109
		end -- 3109
		return -- 3111
	end -- 3111
	if self.phase == "museum-lamp" then -- 3111
		if nearLamp and interactHit then -- 3111
			self.phase = "museum-return" -- 3115
			self.phaseTick = 0 -- 3116
			if self:canPersistProgress() then -- 3116
				self.archive.museumPhase = "return_cabinet" -- 3118
				self.archiveDirty = true -- 3119
			end -- 3119
			self:emit( -- 3121
				"museumStep", -- 3121
				{ -- 3121
					step = "lamp", -- 3121
					x = self.ox + mu.lampX, -- 3121
					persisted = self:canPersistProgress() -- 3121
				} -- 3121
			) -- 3121
			self:flashSet("灯 · 转向西窗", 1.8) -- 3122
		end -- 3122
		return -- 3124
	end -- 3124
	if self.phase == "museum-return" then -- 3124
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3124
			self.phase = "museum-knock" -- 3128
			self.phaseTick = 0 -- 3129
			self:emit( -- 3130
				"museumStep", -- 3130
				{ -- 3130
					step = "knock", -- 3130
					count = 1, -- 3130
					x = self.ox + mu.cabinetX, -- 3130
					persisted = self:canPersistProgress() -- 3130
				} -- 3130
			) -- 3130
			self:flashSet("回柜边 · 第一下", 0.8) -- 3131
		end -- 3131
		return -- 3133
	end -- 3133
	if self.phase == "museum-knock" then -- 3133
		self.phaseTick = self.phaseTick + 1 -- 3136
		if self.phaseTick == 8 then -- 3136
			self:emit( -- 3138
				"museumStep", -- 3138
				{ -- 3138
					step = "knock", -- 3138
					count = 2, -- 3138
					x = self.ox + mu.cabinetX, -- 3138
					persisted = self:canPersistProgress() -- 3138
				} -- 3138
			) -- 3138
			self:flashSet("回柜边 · 第二下", 0.8) -- 3139
		elseif self.phaseTick >= 36 then -- 3139
			self.phase = "museum-done" -- 3141
			self.phaseTick = 0 -- 3142
			if self:canPersistProgress() then -- 3142
				self.archive.museumSeen = true -- 3144
				self.archive.museumPhase = "done" -- 3145
				self.archiveDirty = true -- 3146
			end -- 3146
			self:emit( -- 3148
				"museumDone", -- 3148
				{ -- 3148
					steps = 4, -- 3148
					museumSeen = self.archive.museumSeen, -- 3148
					persisted = self:canPersistProgress() -- 3148
				} -- 3148
			) -- 3148
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3149
			self:log("博物馆 · 回柜边") -- 3150
		end -- 3150
		return -- 3152
	end -- 3152
	if interactHit then -- 3152
		self.museumReturn = true -- 3155
		self:requestRoom("prologue", "回柜边") -- 3156
	end -- 3156
end -- 3065
function Play.prototype.openTowerDoor(self) -- 3160
	self.towerDoorOpen = true -- 3161
	do -- 3161
		local i = 0 -- 3162
		while i < #self.boxes do -- 3162
			if self.boxes[i + 1].id == "tower_door" then -- 3162
				self.boxes[i + 1].hidden = true -- 3164
			end -- 3164
			i = i + 1 -- 3162
		end -- 3162
	end -- 3162
	self.run.story.segments.tower_door = true -- 3167
end -- 3160
function Play.prototype.writeTowerNames(self) -- 3170
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 3171
end -- 3170
function Play.prototype.stepTower(self, dt, input) -- 3174
	local ____temp_104 -- 3175
	if self.room.story == nil then -- 3175
		____temp_104 = nil -- 3175
	else -- 3175
		____temp_104 = self.room.story.tower -- 3175
	end -- 3175
	local t = ____temp_104 -- 3175
	if t == nil then -- 3175
		return -- 3177
	end -- 3177
	if self.storyRoute == "soldier" and self.partner.alive then -- 3177
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3181
		local gap = targetX - self.partner.x -- 3182
		if math.abs(gap) > 2 then -- 3182
			local dir = gap > 0 and 1 or -1 -- 3184
			local stepDist = math.min( -- 3185
				math.abs(gap), -- 3185
				SOLDIER_SPEED * dt -- 3185
			) -- 3185
			self.partner.facing = dir -- 3186
			self.partner.vx = dir * SOLDIER_SPEED -- 3187
			local ____self_partner_105, ____x_106 = self.partner, "x" -- 3187
			____self_partner_105[____x_106] = ____self_partner_105[____x_106] + dir * stepDist -- 3188
		else -- 3188
			self.partner.vx = 0 -- 3190
			self.partner.facing = 1 -- 3191
		end -- 3191
	end -- 3191
	if self.phase == "tower-wait" then -- 3191
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3195
		if near and input.interact.pressed then -- 3195
			self.phase = "tower-knock" -- 3197
			self.phaseTick = 0 -- 3198
			self.knocks = 1 -- 3199
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3200
			self:flashSet("叩两下 · 第一声", 0.6) -- 3201
		end -- 3201
		return -- 3203
	end -- 3203
	if self.phase == "tower-knock" then -- 3203
		self.phaseTick = self.phaseTick + 1 -- 3206
		if self.phaseTick == TOWER_REPLY_TICK then -- 3206
			self.knocks = 2 -- 3208
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3209
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3210
		elseif self.phaseTick >= t.knockTicks then -- 3210
			self:openTowerDoor() -- 3212
			self.phase = "tower-enter" -- 3213
			self.phaseTick = 0 -- 3214
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3215
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3216
		end -- 3216
		return -- 3218
	end -- 3218
	if self.phase == "tower-enter" then -- 3218
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3218
			self.phase = "tower-desk" -- 3222
			self.phaseTick = 0 -- 3223
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3224
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3225
		end -- 3225
		return -- 3227
	end -- 3227
	if self.phase == "tower-desk" then -- 3227
		local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 3230
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3231
		if not near or not input.interact.held then -- 3231
			self.deskHold = 0 -- 3233
			return -- 3234
		end -- 3234
		self.deskHold = self.deskHold + 1 -- 3236
		if self.deskHold == 12 then -- 3236
			self:flashSet("针套 · 放在桌上", 1) -- 3238
		elseif self.deskHold == 24 then -- 3238
			self:flashSet("指南针 · 压住纸条", 1) -- 3240
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3240
			self.towerHanded = true -- 3242
			self.deskHold = 0 -- 3243
			self.run.story.segments.tower_handover = true -- 3244
			self.phase = "tower-given" -- 3245
			self.phaseTick = 0 -- 3246
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3247
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3252
		end -- 3252
		return -- 3254
	end -- 3254
	if self.phase == "tower-given" then -- 3254
		local soldier = self.storyRoute == "soldier" -- 3259
		self.phaseTick = self.phaseTick + 1 -- 3260
		if self.phaseTick == TOWER_NAME_TICK then -- 3260
			self:writeTowerNames() -- 3262
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3263
		elseif self.phaseTick == 120 then -- 3263
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3265
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3265
			self.phase = "tower-end" -- 3267
			self.phaseTick = 0 -- 3268
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3269
			if not self.run.finished then -- 3269
				self.run.finished = true -- 3271
				local ending = soldier and "reunion" or "lamp" -- 3272
				self.run.story.ending = ending -- 3273
				local ____soldier_107 -- 3276
				if soldier then -- 3276
					____soldier_107 = self.run.story.segments.escort5 == true -- 3277
				else -- 3277
					____soldier_107 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3278
				end -- 3278
				local played = ____soldier_107 -- 3276
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3279
				if official then -- 3279
					if soldier then -- 3279
						self.run.archive.soldierCleared = true -- 3283
					else -- 3283
						self.run.archive.childCleared = true -- 3285
					end -- 3285
					self.archiveDirty = true -- 3287
				end -- 3287
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3289
				self:emit("endingReached", { -- 3290
					route = soldier and "soldier" or "child", -- 3291
					ending = ending, -- 3292
					official = official, -- 3293
					source = self.run.source, -- 3294
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3295
					childCleared = self.run.archive.childCleared, -- 3296
					soldierCleared = self.run.archive.soldierCleared, -- 3297
					artifactOwned = self.run.archive.artifactOwned, -- 3298
					equipped = self.equippedWeapon -- 3299
				}) -- 3299
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3301
			end -- 3301
		end -- 3301
		return -- 3304
	end -- 3304
	self.phaseTick = self.phaseTick + 1 -- 3306
	local held = input.interact.held or input.retry.held -- 3307
	if self.towerEndMustRelease then -- 3307
		if not held then -- 3307
			self.towerEndMustRelease = false -- 3310
		end -- 3310
		return -- 3312
	end -- 3312
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3314
	if self.phaseTick < waitTicks then -- 3314
		if input.interact.pressed or input.retry.pressed then -- 3314
			self.towerEndMustRelease = held -- 3317
		end -- 3317
		return -- 3319
	end -- 3319
	if input.interact.pressed or input.retry.pressed then -- 3319
		self.restartStory = true -- 3323
		self:requestRoom("prologue", "片尾再玩") -- 3324
		self:flashSet("回到序章", 1.4) -- 3325
	end -- 3325
end -- 3174
function Play.prototype.stepChase(self, dt, input) -- 3330
	if self.caughtT > 0 then -- 3330
		self.caughtT = self.caughtT - dt -- 3332
		if self.caughtT <= 0 then -- 3332
			self:recoverFromCaught() -- 3334
		end -- 3334
		return -- 3336
	end -- 3336
	if self.room.key == "village" then -- 3336
		self:stepScavChase() -- 3339
	elseif self.room.key == "forest" then -- 3339
		self:stepForestRoute() -- 3341
		self:stepDog(dt) -- 3342
		if self.player.x >= self.ox + 1450 then -- 3342
			self:requestRoom("tower", "到林缘北塔") -- 3345
			self:flashSet("林缘 · 北塔", 1.4) -- 3346
		end -- 3346
	end -- 3346
end -- 3330
function Play.prototype.stepScavChase(self) -- 3352
	local s = self.room.scavenger -- 3353
	if s == nil then -- 3353
		return -- 3355
	end -- 3355
	local p = self.player -- 3357
	if self.passed and p.x > self.ox + 440 then -- 3357
		if self.scavChase then -- 3357
			self.scavChase = false -- 3361
			self.scavState = "back" -- 3362
			self.scavT = 0 -- 3363
		end -- 3363
		return -- 3365
	end -- 3365
	local dx = p.x - self.scavX -- 3367
	local dist = math.abs(dx) -- 3368
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3369
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3370
	if not self.scavChase then -- 3370
		if visible then -- 3370
			self.scavSee = self.scavSee + 1 -- 3373
			if self.scavSee >= 24 then -- 3373
				self.scavChase = true -- 3375
				self.scavState = "chase" -- 3376
				self.scavTargetX = p.x -- 3377
				self:flashSet("他看见你了", 1.2) -- 3378
			end -- 3378
		else -- 3378
			self.scavSee = 0 -- 3381
		end -- 3381
		return -- 3383
	end -- 3383
	if hidden then -- 3383
		self.scavSee = 0 -- 3387
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3388
		self.scavT = self.scavT - 1 -- 3389
		if self.scavT <= 0 then -- 3389
			self.scavChase = false -- 3391
			self.scavState = "patrol" -- 3392
			self:flashSet("他失去了目标", 1) -- 3393
		end -- 3393
		return -- 3395
	end -- 3395
	local dir = p.x > self.scavX and 1 or -1 -- 3398
	self.scavX = self.scavX + dir * 96 / 60 -- 3399
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, SCAVENGER_DEPTH) and math.abs(p.y - s.y) < 40 then -- 3399
		self:caught() -- 3401
		return -- 3402
	end -- 3402
end -- 3352
function Play.prototype.insideBurrow(self) -- 3406
	local p = self.player -- 3407
	local roof = FOREST_BURROW -- 3408
	local x = p.x - self.ox -- 3409
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 3410
end -- 3406
function Play.prototype.stepDog(self, dt) -- 3416
	local ____temp_108 -- 3417
	if self.room.story == nil then -- 3417
		____temp_108 = nil -- 3417
	else -- 3417
		____temp_108 = self.room.story.dog -- 3417
	end -- 3417
	local dog = ____temp_108 -- 3417
	if dog == nil then -- 3417
		return -- 3419
	end -- 3419
	local p = self.player -- 3421
	local ox = self.ox -- 3422
	local dist = math.abs(p.x - self.dogX) -- 3423
	local inBurrowCover = self:insideBurrow() -- 3424
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3425
	local sheltered = inBurrowCover or inBrushCover -- 3429
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3430
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3431
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3432
	if self.dogState == "patrol" then -- 3432
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3434
		if self.dogX < dog.x0 then -- 3434
			self.dogX = dog.x0 -- 3436
			self.dogDir = 1 -- 3437
		elseif self.dogX > dog.x1 then -- 3437
			self.dogX = dog.x1 -- 3439
			self.dogDir = -1 -- 3440
		end -- 3440
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3442
		local twigOffsets = {235, 455, 865, 1115} -- 3443
		local nearTwig = false -- 3444
		local ti = 0 -- 3445
		do -- 3445
			ti = 0 -- 3446
			while ti < #twigOffsets do -- 3446
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3446
					nearTwig = true -- 3448
					break -- 3449
				end -- 3449
				ti = ti + 1 -- 3446
			end -- 3446
		end -- 3446
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3452
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3452
			self.dogState = "ear" -- 3454
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3455
			self.dogTargetX = p.x -- 3456
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3457
		end -- 3457
		return -- 3459
	end -- 3459
	if self.dogState == "ear" then -- 3459
		if sheltered then -- 3459
			self.dogState = "sniff" -- 3463
			self.dogT = 45 -- 3464
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3465
			return -- 3466
		end -- 3466
		self.dogT = self.dogT - 1 -- 3468
		if self.dogT <= 0 then -- 3468
			self.dogState = "chase" -- 3470
			self.dogTargetX = p.x -- 3471
			self:flashSet("狗追来了", 1.4) -- 3472
		end -- 3472
		return -- 3474
	end -- 3474
	if self.dogState == "chase" then -- 3474
		local dir = p.x > self.dogX and 1 or -1 -- 3477
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3478
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, DOG_DEPTH) and math.abs(p.y) < 40 then -- 3478
			self:caught() -- 3480
			self.dogState = "sniff" -- 3481
			self.dogT = 60 -- 3482
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3482
			self.dogState = "sniff" -- 3484
			self.dogT = 60 -- 3485
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3486
		end -- 3486
		return -- 3488
	end -- 3488
	if self.dogState == "sniff" then -- 3488
		self.dogT = self.dogT - 1 -- 3491
		if self.dogT <= 0 then -- 3491
			self.dogState = "back" -- 3493
		end -- 3493
		return -- 3495
	end -- 3495
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3498
	self.dogX = self.dogX + dir * dog.speed * dt -- 3499
	if math.abs(self.dogX - dog.x0) < 2 then -- 3499
		self.dogX = dog.x0 -- 3501
		self.dogState = "patrol" -- 3502
	end -- 3502
end -- 3416
function Play.prototype.stepForestRoute(self) -- 3507
	local p = self.player -- 3508
	local ox = self.ox -- 3509
	if self.forestPath == "" then -- 3509
		if self:insideBurrow() then -- 3509
			self.forestPath = "burrow" -- 3512
			self.run.story.segments.forest_burrow = true -- 3513
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3514
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3515
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3515
			self.forestPath = "ditch" -- 3517
			self.run.story.segments.forest_ditch = true -- 3518
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3519
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3520
		end -- 3520
	end -- 3520
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3520
		self.waterSeen = true -- 3524
		self.run.story.segments.water_lantern = true -- 3525
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3526
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3527
	end -- 3527
end -- 3507
function Play.prototype.caught(self) -- 3531
	self.caughtT = 1 -- 3532
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3533
end -- 3531
function Play.prototype.recoverFromCaught(self) -- 3537
	local p = self.player -- 3538
	p.x = self.ox + 140 -- 3539
	p.y = 0 -- 3540
	p.vy = 0 -- 3541
	p.vx = 0 -- 3542
	p.onGround = true -- 3543
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3543
		self.scavX = self.room.scavenger.x0 -- 3545
		self.scavState = "patrol" -- 3546
		self.scavSee = 0 -- 3547
		self.scavChase = false -- 3548
		self.scavT = 0 -- 3549
	end -- 3549
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3549
		self.dogX = self.room.story.dog.x0 -- 3552
		self.dogState = "patrol" -- 3553
		self.dogT = 0 -- 3554
	end -- 3554
	self.cam.x = p.x -- 3556
	self.cam.y = p.y + CAM_LOOK_UP -- 3557
	self:flashSet("回到安全点", 1.2) -- 3558
end -- 3537
function Play.prototype.updateGate(self) -- 3562
	if self.room.key ~= "checkpoint" then -- 3562
		self.gateOpen = false -- 3564
		return -- 3565
	end -- 3565
	local function inZone(x) -- 3567
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3567
	end -- 3567
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3568
end -- 3562
function Play.prototype.addItem(self, kind) -- 3574
	local inv = self.run.inventory -- 3575
	if kind == "shield" then -- 3575
		if inv.shield >= TOOL_CAP then -- 3575
			return false -- 3578
		end -- 3578
		inv.shield = inv.shield + 1 -- 3580
		return true -- 3581
	end -- 3581
	if kind == "wedge" then -- 3581
		if inv.wedge >= CONSUMABLE_CAP then -- 3581
			return false -- 3585
		end -- 3585
		inv.wedge = inv.wedge + 1 -- 3587
		return true -- 3588
	end -- 3588
	if kind == "ammo" then -- 3588
		if inv.ammo >= CONSUMABLE_CAP then -- 3588
			return false -- 3592
		end -- 3592
		inv.ammo = inv.ammo + 1 -- 3594
		return true -- 3595
	end -- 3595
	if kind == "scrap" then -- 3595
		inv.scrap = inv.scrap + 1 -- 3599
		return true -- 3600
	end -- 3600
	if kind == "wood" then -- 3600
		inv.wood = inv.wood + 1 -- 3603
		return true -- 3604
	end -- 3604
	if kind == "bell" then -- 3604
		inv.bell = inv.bell + 1 -- 3607
		return true -- 3608
	end -- 3608
	if kind == "pass" then -- 3608
		inv.pass = inv.pass + 1 -- 3611
		return true -- 3612
	end -- 3612
	if kind == "quickbelt" then -- 3612
		inv.quickbelt = inv.quickbelt + 1 -- 3615
		return true -- 3616
	end -- 3616
	return false -- 3618
end -- 3574
function Play.prototype.findBox(self, id) -- 3621
	local i = 0 -- 3622
	do -- 3622
		i = 0 -- 3623
		while i < #self.boxes do -- 3623
			if self.boxes[i + 1].id == id then -- 3623
				return self.boxes[i + 1] -- 3625
			end -- 3625
			i = i + 1 -- 3623
		end -- 3623
	end -- 3623
	return nil -- 3628
end -- 3621
function Play.prototype.findWedgeTarget(self) -- 3632
	local best = nil -- 3633
	local bestD = 0 -- 3634
	local i = 0 -- 3635
	do -- 3635
		i = 0 -- 3636
		while i < #self.boxes do -- 3636
			do -- 3636
				local b = self.boxes[i + 1] -- 3637
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3637
					goto __continue558 -- 3639
				end -- 3639
				if not self:nearBox(b, 26) then -- 3639
					goto __continue558 -- 3642
				end -- 3642
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3644
				if best == nil or d < bestD then -- 3644
					best = b -- 3646
					bestD = d -- 3647
				end -- 3647
			end -- 3647
			::__continue558:: -- 3647
			i = i + 1 -- 3636
		end -- 3636
	end -- 3636
	return best -- 3650
end -- 3632
function Play.prototype.stepCraft(self, input) -- 3658
	local inv = self.run.inventory -- 3659
	local required = math.max( -- 3660
		6, -- 3660
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3660
	) -- 3660
	if self.craftT > 0 then -- 3660
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3660
			self.craftT = 0 -- 3664
			self:flashSet("制作中断", 0.8) -- 3665
			return true -- 3666
		end -- 3666
		self.craftT = self.craftT + 1 -- 3668
		if self.craftT >= required then -- 3668
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3668
				inv.scrap = inv.scrap - 1 -- 3671
				inv.wedge = inv.wedge + 1 -- 3672
				self:flashSet("制得木楔", 1.2) -- 3673
				self:log("制木楔") -- 3674
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3675
			end -- 3675
			self.craftT = 0 -- 3677
		end -- 3677
		return true -- 3679
	end -- 3679
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 3679
		self.craftT = 1 -- 3682
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3683
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3684
		return true -- 3685
	end -- 3685
	return false -- 3687
end -- 3658
function Play.prototype.nearBox(self, b, reach) -- 3690
	local p = self.player -- 3691
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3692
end -- 3690
function Play.prototype.nearbyCampaignMechanism(self) -- 3698
	if not self.isCampaign or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 3698
		return nil -- 3699
	end -- 3699
	local p = self.player -- 3700
	local best = nil -- 3701
	local bestD = 1000000000 -- 3702
	local i = 0 -- 3703
	do -- 3703
		i = 0 -- 3704
		while i < #self.boxes do -- 3704
			do -- 3704
				local b = self.boxes[i + 1] -- 3705
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3705
					goto __continue572 -- 3707
				end -- 3707
				if not self:nearBox(b, b.interact.reach or 27) then -- 3707
					goto __continue572 -- 3710
				end -- 3710
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3712
				if d < bestD then -- 3712
					bestD = d -- 3714
					best = b -- 3715
				end -- 3715
			end -- 3715
			::__continue572:: -- 3715
			i = i + 1 -- 3704
		end -- 3704
	end -- 3704
	return best -- 3718
end -- 3698
function Play.prototype.stepCampaign(self, dt, input) -- 3722
	local wr = self.room -- 3723
	local p = self.player -- 3724
	if self.reloadT > 0 then -- 3724
		self.reloadT = self.reloadT - 1 -- 3726
	end -- 3726
	if self.bracedShield ~= nil then -- 3726
		self.bracedShield.x = p.x + p.facing * 26 -- 3730
		self.bracedShield.y = p.y -- 3731
		local shBox = __TS__ArrayFind( -- 3732
			self.boxes, -- 3732
			function(____, b) return b.id == "braced_shield" end -- 3732
		) -- 3732
		if shBox ~= nil then -- 3732
			shBox.x0 = self.bracedShield.x - 15 -- 3734
			shBox.x1 = self.bracedShield.x + 15 -- 3735
			shBox.y0 = self.bracedShield.y -- 3736
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3737
		end -- 3737
	end -- 3737
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3737
		self.run.route = "drygoods" -- 3743
		local ____self_run_111 = self.run -- 3744
		local ____opt_109 = self.run.props.s2_board -- 3744
		____self_run_111.joined = (____opt_109 and ____opt_109.broken) == true -- 3744
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 小满到窗板后等", 1.3) -- 3745
		self:log("转布行线") -- 3746
	end -- 3746
	if wr.key == "escort3" then -- 3746
		if input.interact.pressed and self:inCraftBenchReach() then -- 3746
			self:openCraftBench() -- 3752
			return -- 3753
		end -- 3753
		local ____temp_114 = self.storyRoute == "soldier" -- 3755
		if ____temp_114 then -- 3755
			local ____opt_112 = self.run.story.talents -- 3755
			____temp_114 = (____opt_112 and ____opt_112.deferred) == true -- 3755
		end -- 3755
		if ____temp_114 and p.x >= wr.minX + 940 then -- 3755
			self:triggerDeferredEscort3Draft() -- 3756
		end -- 3756
	end -- 3756
	local i = 0 -- 3760
	do -- 3760
		i = 0 -- 3761
		while i < #self.pickups do -- 3761
			do -- 3761
				local pk = self.pickups[i + 1] -- 3762
				if self.run.taken[pk.id] == true then -- 3762
					goto __continue586 -- 3764
				end -- 3764
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3766
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3767
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3767
					if not self:addItem(pk.kind) then -- 3767
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3771
						self:log("满包拒绝 " .. pk.kind) -- 3772
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3773
						goto __continue586 -- 3774
					end -- 3774
					self.run.taken[pk.id] = true -- 3776
					self:flashSet("拾取 " .. pk.label, 1) -- 3777
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3778
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3779
				end -- 3779
			end -- 3779
			::__continue586:: -- 3779
			i = i + 1 -- 3761
		end -- 3761
	end -- 3761
	self.calmConsumed = false -- 3783
	local ____temp_120 = self.partner.alive and self.run.joined -- 3784
	if ____temp_120 then -- 3784
		local ____opt_115 = self.room.campaign -- 3784
		local ____temp_119 = (____opt_115 and ____opt_115.chapter) == "S" -- 3785
		if not ____temp_119 then -- 3785
			local ____opt_117 = self.room.campaign -- 3785
			____temp_119 = (____opt_117 and ____opt_117.chapter) == "C" -- 3785
		end -- 3785
		____temp_120 = ____temp_119 -- 3784
	end -- 3784
	if ____temp_120 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3784
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3787
		local hadK1 = self.escort.knock1 -- 3788
		local hadK2 = self.escort.knock2 -- 3789
		self.calmConsumed = self.escort:update( -- 3790
			input, -- 3790
			p.x, -- 3790
			p.facing, -- 3790
			self.partner.x, -- 3790
			dist -- 3790
		) -- 3790
		if not hadK1 and self.escort.knock1 then -- 3790
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3792
		end -- 3792
		if not hadK2 and self.escort.knock2 then -- 3792
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3795
		end -- 3795
		self.partner.crouch = self.escort.crouchPose -- 3797
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3798
	end -- 3798
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3798
		self:campaignInteract() -- 3801
	end -- 3801
	self:stepCampaignCart(dt, input) -- 3803
	self:stepCampaignGoal() -- 3804
	self:campaignCheckpoint() -- 3805
end -- 3722
function Play.prototype.campaignCheckpoint(self) -- 3809
	local i = 0 -- 3810
	do -- 3810
		i = 0 -- 3811
		while i < #self.room.marks do -- 3811
			do -- 3811
				local m = self.room.marks[i + 1] -- 3812
				if m.kind ~= 0 then -- 3812
					goto __continue596 -- 3814
				end -- 3814
				local dx = self.player.x - m.x -- 3816
				local dy = self.player.y - m.y -- 3817
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3817
					self.checkpoint = m.x -- 3819
					self:captureCheckpoint(m.x) -- 3820
					self:flashSet("检查点", 1) -- 3821
				end -- 3821
			end -- 3821
			::__continue596:: -- 3821
			i = i + 1 -- 3811
		end -- 3811
	end -- 3811
end -- 3809
function Play.prototype.campaignInteract(self) -- 3827
	local b = self:nearbyCampaignMechanism() -- 3828
	if b ~= nil then -- 3828
		self:useInteract(b) -- 3830
		return -- 3831
	end -- 3831
	local inv = self.run.inventory -- 3833
	if inv.wedge > 0 then -- 3833
		local w = self:findWedgeTarget() -- 3835
		if w ~= nil then -- 3835
			local ____opt_121 = w.breakable -- 3835
			local extraHp = (____opt_121 and ____opt_121.wedgeHp or 1) + self:talentRank("salvage") -- 3837
			if w.breakable ~= nil then -- 3837
				local ____w_breakable_123, ____hp_124 = w.breakable, "hp" -- 3837
				____w_breakable_123[____hp_124] = ____w_breakable_123[____hp_124] + extraHp -- 3839
			end -- 3839
			inv.wedge = inv.wedge - 1 -- 3841
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3842
			self:flashSet( -- 3844
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3844
				1.2 -- 3844
			) -- 3844
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3845
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3846
			return -- 3847
		end -- 3847
		if self:isEscortRoom() then -- 3847
			local p = self.player -- 3850
			local wx = math.max( -- 3851
				self.room.minX + 64, -- 3851
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3851
			) -- 3851
			local hp = 1 + self:talentRank("salvage") -- 3852
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3853
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3854
			local ____self_boxes_125 = self.boxes -- 3854
			____self_boxes_125[#____self_boxes_125 + 1] = { -- 3855
				x0 = wx - 12, -- 3856
				x1 = wx + 12, -- 3857
				y0 = p.y, -- 3858
				y1 = p.y + 48, -- 3859
				depth = {min = p.depth - 20, max = p.depth + 20}, -- 3860
				label = "立起的木楔掩体", -- 3861
				id = wid, -- 3862
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3863
			} -- 3863
			inv.wedge = inv.wedge - 1 -- 3865
			self:flashSet( -- 3866
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3866
				1.2 -- 3866
			) -- 3866
			self:log("立木楔掩体") -- 3867
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3868
			return -- 3869
		end -- 3869
	end -- 3869
	if inv.ammo > 0 and self.reloadT > 0 then -- 3869
		self.reloadT = 0 -- 3874
		self:closeReloadPuzzle() -- 3875
		inv.ammo = inv.ammo - 1 -- 3876
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3877
		self:log("用备用弹包") -- 3878
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3879
		return -- 3880
	end -- 3880
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3882
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3882
		local p = self.player -- 3886
		local shHp = 1 + self:talentRank("salvage") -- 3887
		self.bracedShield = { -- 3888
			x = p.x + p.facing * 26, -- 3888
			y = p.y, -- 3888
			w = 30, -- 3888
			h = 64, -- 3888
			hp = shHp -- 3888
		} -- 3888
		local ____self_boxes_126 = self.boxes -- 3888
		____self_boxes_126[#____self_boxes_126 + 1] = { -- 3889
			x0 = self.bracedShield.x - 15, -- 3890
			x1 = self.bracedShield.x + 15, -- 3890
			y0 = p.y, -- 3891
			y1 = p.y + 64, -- 3891
			depth = {min = -46, max = 46}, -- 3891
			label = "架起的残盾", -- 3891
			id = "braced_shield", -- 3891
			soft = true -- 3892
		} -- 3892
		inv.shield = inv.shield - 1 -- 3894
		self:flashSet( -- 3895
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3895
			1.2 -- 3895
		) -- 3895
		self:log("架残盾") -- 3896
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3897
		return -- 3898
	end -- 3898
	if inv.pass > 0 and self.run.joined == false then -- 3898
		inv.pass = inv.pass - 1 -- 3901
		self.run.joined = true -- 3902
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3903
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3904
		return -- 3905
	end -- 3905
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3907
end -- 3827
function Play.prototype.useInteract(self, b) -- 3910
	local kind = b.interact == nil and "" or b.interact.kind -- 3911
	local wr = self.room -- 3912
	if kind == "open_board" then -- 3912
		b.broken = true -- 3914
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3915
		for ____, cover in ipairs(self.boxes) do -- 3916
			if cover.id == "s2_board_cover" then -- 3916
				cover.broken = false -- 3918
				cover.hidden = false -- 3919
			end -- 3919
		end -- 3919
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3922
		self.run.joined = true -- 3923
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 3924
		self:log("放下窗板") -- 3925
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 3926
		return -- 3927
	end -- 3927
	if kind == "lower_curtain" then -- 3927
		for ____, curtain in ipairs(self.boxes) do -- 3930
			if curtain.id == "c2_curtain" then -- 3930
				curtain.broken = false -- 3932
				curtain.hidden = false -- 3933
			end -- 3933
		end -- 3933
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3936
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3937
		self:log("放下木帘") -- 3938
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3939
		return -- 3940
	end -- 3940
	if kind == "raise_latch" then -- 3940
		if wr.key == "c2-granary" and not self.cartDocked then -- 3940
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3944
			return -- 3945
		end -- 3945
		b.broken = true -- 3947
		self.objectiveDone = true -- 3948
		if wr.key == "c1-yard" then -- 3948
			self.run.c1Latch = true -- 3951
			self.run.joined = true -- 3952
			for ____, door in ipairs(self.boxes) do -- 3953
				if door.id == "c1_door" then -- 3953
					door.broken = true -- 3955
				end -- 3955
			end -- 3955
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3958
		else -- 3958
			self.run.c2Latch = true -- 3960
			self.run.joined = true -- 3961
		end -- 3961
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3963
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3964
		self:log("抬闩") -- 3965
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3966
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3967
	end -- 3967
end -- 3910
function Play.prototype.stepCampaignCart(self, dt, input) -- 3972
	local wr = self.room -- 3973
	local c = wr.cart -- 3974
	if c.bodyW <= 0 then -- 3974
		return -- 3976
	end -- 3976
	local p = self.player -- 3978
	local handleX = self.cartAxle + c.handleOffset -- 3979
	if not self.gripping then -- 3979
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3979
			self.gripping = true -- 3983
			self:flashSet("握住车柄 · 往右推车", 1) -- 3984
		end -- 3984
		return -- 3986
	end -- 3986
	if input.interact.pressed then -- 3986
		self.gripping = false -- 3989
		self:flashSet("松手", 0.5) -- 3990
		return -- 3991
	end -- 3991
	if not self.cartDocked then -- 3991
		if input.moveX ~= 0 and not self:stuckCart() then -- 3991
			self.cartAxle = math.max( -- 3995
				c.startX, -- 3995
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3995
			) -- 3995
		end -- 3995
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3995
			self.cartExposed = true -- 4000
			local gun = nil -- 4001
			local gi = 0 -- 4002
			do -- 4002
				gi = 0 -- 4003
				while gi < #self.enemies do -- 4003
					local e = self.enemies[gi + 1] -- 4004
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 4004
						gun = e -- 4006
						break -- 4007
					end -- 4007
					gi = gi + 1 -- 4003
				end -- 4003
			end -- 4003
			if gun ~= nil then -- 4003
				self:campaignEnemyFire(gun) -- 4011
			end -- 4011
		end -- 4011
		p.x = self.cartAxle + c.handleOffset -- 4014
		p.y = c.baseY -- 4015
		p.depth = c.depth or 0 -- 4016
		p.vx = 0 -- 4017
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 4017
			self.cartAxle = c.endX -- 4019
			self.cartDocked = true -- 4020
			self.gripping = false -- 4021
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 4022
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 4023
			self:flashSet("车轮入窝", 1.2) -- 4024
			self:log("车轮入窝") -- 4025
		end -- 4025
	end -- 4025
end -- 3972
function Play.prototype.stuckCart(self) -- 4031
	local i = 0 -- 4032
	do -- 4032
		i = 0 -- 4033
		while i < #self.boxes do -- 4033
			do -- 4033
				local b = self.boxes[i + 1] -- 4034
				if b.broken == true or b.breakable == nil or b.soft == true then -- 4034
					goto __continue639 -- 4036
				end -- 4036
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 4038
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 4038
					return true -- 4040
				end -- 4040
			end -- 4040
			::__continue639:: -- 4040
			i = i + 1 -- 4033
		end -- 4033
	end -- 4033
	return false -- 4043
end -- 4031
function Play.prototype.stepCampaignGoal(self) -- 4047
	local wr = self.room -- 4048
	local c = wr.campaign -- 4049
	if c == nil then -- 4049
		return -- 4051
	end -- 4051
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 4051
		self.objectiveDone = true -- 4054
	end -- 4054
	if c.goal == "reach_exit" then -- 4054
		self.objectiveDone = true -- 4057
	end -- 4057
	if not self.objectiveDone then -- 4057
		return -- 4060
	end -- 4060
	local p = self.player -- 4062
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 4063
	if p.x < c.exitX or not partnerOk then -- 4063
		return -- 4065
	end -- 4065
	if self.run.story.segments[wr.key] ~= true then -- 4065
		self.run.story.segments[wr.key] = true -- 4069
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 4070
	end -- 4070
	if wr.key == "escort5" then -- 4070
		self.escortDone = true -- 4074
		self.run.story.escortDone = true -- 4075
	end -- 4075
	if c.next ~= nil and c.next ~= "" then -- 4075
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4078
		self:flashSet("过关 · " .. c.next, 1.2) -- 4079
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4079
		self:requestRoom("gate", "军粮棚出口") -- 4082
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4083
	elseif not self.run.finished then -- 4083
		self.run.finished = true -- 4085
		self:flashSet( -- 4086
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4086
			2 -- 4086
		) -- 4086
		self:log("军粮棚清完 · 回城门") -- 4087
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4088
	end -- 4088
end -- 4047
function Play.prototype.stepCampaignPartner(self, dt) -- 4093
	local a = self.partner -- 4094
	local wr = self.room -- 4095
	local cp = wr.companion -- 4096
	if not a.alive then -- 4096
		return -- 4098
	end -- 4098
	local p = self.player -- 4100
	if self.craftBench.active then -- 4100
		a.vx = 0 -- 4103
		return -- 4104
	end -- 4104
	local wait = false -- 4106
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4107
	local targetDepth = p.depth -- 4108
	if self.run.joined == false then -- 4108
		wait = true -- 4110
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4111
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4112
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4112
		wait = true -- 4114
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4115
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4116
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4116
		wait = true -- 4118
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4119
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4120
	end -- 4120
	local bypass = cp and cp.groundBypass -- 4122
	if bypass ~= nil then -- 4122
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 4122
			targetX = math.min( -- 4126
				targetX, -- 4126
				math.max(a.x, p.x - 52) -- 4126
			) -- 4126
		end -- 4126
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 4128
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 4131
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4132
		local lastDepth = a.depth -- 4133
		local lastX = a.x -- 4134
		a.h = CHILD_H -- 4135
		a.crouch = false -- 4136
		self:slideDepth( -- 4137
			a, -- 4137
			math.max( -- 4137
				-depthStep, -- 4137
				math.min(depthStep, walkDepth - lastDepth) -- 4137
			) -- 4137
		) -- 4137
		local dx = targetX - a.x -- 4138
		if math.abs(dx) > (wait and 18 or 74) then -- 4138
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4140
			a.facing = dx > 0 and 1 or -1 -- 4141
			self:slideX( -- 4142
				a, -- 4142
				a.facing * math.min( -- 4142
					math.abs(dx), -- 4142
					speed * dt -- 4142
				) -- 4142
			) -- 4142
		end -- 4142
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 4144
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 4145
		self:fallY(a, dt) -- 4146
		return -- 4147
	end -- 4147
	if self.partnerStuck > 0.3 then -- 4147
		a.x = a.x + a.facing * 44 -- 4151
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4152
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4153
		self.partnerLaneHold = 1.1 -- 4154
		self.partnerStuck = 0 -- 4155
	end -- 4155
	if self.partnerLaneHold > 0 then -- 4155
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4158
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4159
	end -- 4159
	local dx = targetX - a.x -- 4161
	local stopTol = wait and 18 or 74 -- 4162
	if math.abs(dx) > stopTol then -- 4162
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4164
		local before = a.x -- 4165
		a.vx = dx > 0 and speed or -speed -- 4166
		a.facing = dx > 0 and 1 or -1 -- 4167
		self:slideX(a, a.vx * dt) -- 4168
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4168
			a.vy = CHILD_JUMP -- 4171
			a.onGround = false -- 4172
		end -- 4172
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4174
	else -- 4174
		a.vx = 0 -- 4176
		self.partnerStuck = 0 -- 4177
	end -- 4177
	local dz = targetDepth - a.depth -- 4179
	if math.abs(dz) > 6 then -- 4179
		local step = math.max( -- 4181
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4181
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4181
		) -- 4181
		a.depth = a.depth + step -- 4182
	end -- 4182
	a.depthSpeed = 0 -- 4184
	a.h = CHILD_H -- 4185
	a.crouch = false -- 4186
	self:fallY(a, dt) -- 4187
end -- 4093
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4191
	local p = self.player -- 4192
	local i = 0 -- 4193
	do -- 4193
		i = 0 -- 4194
		while i < #self.enemies and not self.escortFailed do -- 4194
			do -- 4194
				local e = self.enemies[i + 1] -- 4195
				if e.kind == "target" then -- 4195
					if not e.alive then -- 4195
						if e.hitT > 0 then -- 4195
							e.hitT = e.hitT - dt -- 4200
						end -- 4200
						if e.hitT <= 0 then -- 4200
							e.alive = true -- 4203
							e.hitT = 0 -- 4204
						end -- 4204
					end -- 4204
					goto __continue670 -- 4207
				end -- 4207
				if not e.alive then -- 4207
					goto __continue670 -- 4210
				end -- 4210
				if e.kind == "breaker" then -- 4210
					self:stepBreaker(e, dt) -- 4213
					goto __continue670 -- 4214
				end -- 4214
				if e.kind == "shield" then -- 4214
					self:stepShield(e, dt, input) -- 4217
					goto __continue670 -- 4218
				end -- 4218
				local dx = e.x - p.x -- 4221
				if not e.awake then -- 4221
					if math.abs(dx) > 520 then -- 4221
						goto __continue670 -- 4224
					end -- 4224
					e.awake = true -- 4226
					e.fireCd = 48 -- 4227
					goto __continue670 -- 4228
				end -- 4228
				if math.abs(dx) > ENEMY_RANGE then -- 4228
					goto __continue670 -- 4231
				end -- 4231
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4231
					goto __continue670 -- 4236
				end -- 4236
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4236
					goto __continue670 -- 4239
				end -- 4239
				if self:blockedShot(e, p) then -- 4239
					if e.warnT > 0 then -- 4239
						e.warnT = 0 -- 4245
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4246
					end -- 4246
					goto __continue670 -- 4248
				end -- 4248
				if e.warnT > 0 then -- 4248
					e.warnT = e.warnT - 1 -- 4251
					if e.warnT <= 0 then -- 4251
						self:campaignEnemyFire(e) -- 4253
					end -- 4253
				elseif e.fireCd > 0 then -- 4253
					e.fireCd = e.fireCd - 1 -- 4256
					if e.fireCd <= 0 then -- 4256
						e.warnT = WARN_TICKS -- 4258
					end -- 4258
				else -- 4258
					e.fireCd = 40 -- 4261
				end -- 4261
			end -- 4261
			::__continue670:: -- 4261
			i = i + 1 -- 4194
		end -- 4194
	end -- 4194
end -- 4191
function Play.prototype.blockedShot(self, e, p) -- 4267
	local eDepth = e.depth or 0 -- 4268
	local ex = e.x -- 4269
	local ey = e.y + e.h * 0.62 -- 4271
	local px = p.x -- 4272
	local py = p.y + p.h * 0.55 -- 4273
	local dx = px - ex -- 4274
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4275
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4276
	if len < 0.01 then -- 4276
		return false -- 4278
	end -- 4278
	local ray = { -- 4282
		x = ex, -- 4283
		y = ey, -- 4283
		dx = dx / len, -- 4284
		dy = (py - ey) / len, -- 4284
		depth = eDepth, -- 4285
		dDepth = (p.depth - eDepth) / len -- 4285
	} -- 4285
	local best = -1 -- 4287
	local j = 0 -- 4288
	do -- 4288
		j = 0 -- 4289
		while j < #self.boxes do -- 4289
			do -- 4289
				local b = self.boxes[j + 1] -- 4290
				if b.broken == true or b.passable == true or b.hidden == true then -- 4290
					goto __continue693 -- 4292
				end -- 4292
				if b.id == "braced_shield" then -- 4292
					goto __continue693 -- 4297
				end -- 4297
				local t = hitBox(ray, b) -- 4299
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4299
					best = t -- 4303
				end -- 4303
			end -- 4303
			::__continue693:: -- 4303
			j = j + 1 -- 4289
		end -- 4289
	end -- 4289
	return best >= 0 -- 4306
end -- 4267
function Play.prototype.campaignEnemyFire(self, e) -- 4309
	local p = self.player -- 4310
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4311
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4311
		local ____self_bracedShield_131, ____hp_132 = self.bracedShield, "hp" -- 4311
		____self_bracedShield_131[____hp_132] = ____self_bracedShield_131[____hp_132] - 1 -- 4313
		if self.bracedShield.hp <= 0 then -- 4313
			self.boxes = __TS__ArrayFilter( -- 4315
				self.boxes, -- 4315
				function(____, b) return b.id ~= "braced_shield" end -- 4315
			) -- 4315
			self.bracedShield = nil -- 4316
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4317
		else -- 4317
			self:flashSet( -- 4319
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4319
				1 -- 4319
			) -- 4319
		end -- 4319
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4321
		return -- 4322
	end -- 4322
	if self:blockedShot(e, p) then -- 4322
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4325
		return -- 4326
	end -- 4326
	local cover = self:blockedByCover(e, p) -- 4328
	if cover ~= nil and self.coverHug then -- 4328
		self.coveredFlash = 0.5 -- 4330
		self:flashSet("掩体挡下", 0.6) -- 4331
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4332
		return -- 4337
	end -- 4337
	if self.invulnT > 0 then -- 4337
		return -- 4340
	end -- 4340
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4342
	self.craftT = 0 -- 4343
	self.hp = self.hp - 1 -- 4344
	self:emit("actorHit", { -- 4345
		target = "player", -- 4345
		amount = 1, -- 4345
		hp = self.hp, -- 4345
		maxHp = self.maxHp, -- 4345
		enemyX = e.x -- 4345
	}) -- 4345
	self:flashSet( -- 4346
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4346
		0.8 -- 4346
	) -- 4346
	if self.hp <= 0 then -- 4346
		self:campaignFailed() -- 4348
	end -- 4348
end -- 4309
function Play.prototype.stepShield(self, e, dt, input) -- 4353
	local p = self.player -- 4354
	local dx = p.x - e.x -- 4355
	local adx = math.abs(dx) -- 4356
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4359
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4360
	if adx > 44 then -- 4360
		local before = e.x -- 4362
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4363
		local nextX = math.max( -- 4364
			self.room.minX + 16, -- 4364
			math.min(self.room.maxX - 16, e.x + stepX) -- 4364
		) -- 4364
		if not self:enemyBlockedAtX(e, nextX) then -- 4364
			e.x = nextX -- 4366
		end -- 4366
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4366
			e.depth = math.max( -- 4370
				-32, -- 4370
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4370
			) -- 4370
		end -- 4370
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4370
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4375
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4376
		if not rollDodges and self.invulnT <= 0 then -- 4376
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4378
			self.craftT = 0 -- 4379
			self.hp = self.hp - 1 -- 4380
			self:emit("actorHit", { -- 4381
				target = "player", -- 4381
				amount = 1, -- 4381
				hp = self.hp, -- 4381
				maxHp = self.maxHp, -- 4381
				enemyX = e.x -- 4381
			}) -- 4381
			self:flashSet( -- 4382
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4382
				0.8 -- 4382
			) -- 4382
			if self.hp <= 0 then -- 4382
				self:campaignFailed() -- 4384
				return -- 4385
			end -- 4385
		end -- 4385
		e.swingT = 70 -- 4388
	end -- 4388
	if (e.swingT or 0) > 0 then -- 4388
		e.swingT = (e.swingT or 0) - 1 -- 4391
	end -- 4391
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4391
		local dd = p.depth - (e.depth or 0) -- 4394
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4395
	end -- 4395
end -- 4353
function Play.prototype.stepBreaker(self, e, dt) -- 4400
	local p = self.player -- 4401
	if e.awake ~= true then -- 4401
		if math.abs(p.x - e.x) < 560 then -- 4401
			e.awake = true -- 4404
		else -- 4404
			return -- 4406
		end -- 4406
	end -- 4406
	local target = nil -- 4409
	local bestD = 1000000000 -- 4410
	local i = 0 -- 4411
	do -- 4411
		i = 0 -- 4412
		while i < #self.boxes do -- 4412
			do -- 4412
				local b = self.boxes[i + 1] -- 4413
				if b.breakable == nil or b.broken == true then -- 4413
					goto __continue720 -- 4415
				end -- 4415
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4417
				if d < bestD then -- 4417
					bestD = d -- 4419
					target = b -- 4420
				end -- 4420
			end -- 4420
			::__continue720:: -- 4420
			i = i + 1 -- 4412
		end -- 4412
	end -- 4412
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4423
	local dx = tx - e.x -- 4424
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4425
	if math.abs(dx) > reach then -- 4425
		local before = e.x -- 4427
		local nextX = math.max( -- 4428
			self.room.minX + 16, -- 4428
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4428
		) -- 4428
		if not self:enemyBlockedAtX(e, nextX) then -- 4428
			e.x = nextX -- 4430
		end -- 4430
		if math.abs(e.x - before) < 0.3 then -- 4430
			e.depth = math.max( -- 4433
				-32, -- 4433
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4433
			) -- 4433
		end -- 4433
	elseif (e.swingT or 0) <= 0 then -- 4433
		e.swingT = 64 -- 4436
		if target ~= nil then -- 4436
			self:damageProp(target, 2) -- 4438
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4438
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4441
			self.craftT = 0 -- 4442
			self.hp = self.hp - 1 -- 4443
			self:emit("actorHit", { -- 4444
				target = "player", -- 4444
				amount = 1, -- 4444
				hp = self.hp, -- 4444
				maxHp = self.maxHp, -- 4444
				enemyX = e.x -- 4444
			}) -- 4444
			self:flashSet("破障手近身", 0.8) -- 4445
			if self.hp <= 0 then -- 4445
				self:campaignFailed() -- 4447
				return -- 4448
			end -- 4448
		end -- 4448
	end -- 4448
	if (e.swingT or 0) > 0 then -- 4448
		e.swingT = (e.swingT or 0) - 1 -- 4453
	end -- 4453
end -- 4400
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4458
	local half = e.w * 0.5 -- 4459
	local d = e.depth or 0 -- 4460
	local i = 0 -- 4461
	do -- 4461
		i = 0 -- 4462
		while i < #self.boxes do -- 4462
			do -- 4462
				local b = self.boxes[i + 1] -- 4463
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4463
					goto __continue733 -- 4465
				end -- 4465
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4465
					goto __continue733 -- 4468
				end -- 4468
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4468
					return true -- 4471
				end -- 4471
			end -- 4471
			::__continue733:: -- 4471
			i = i + 1 -- 4462
		end -- 4462
	end -- 4462
	return false -- 4474
end -- 4458
function Play.prototype.campaignFailed(self) -- 4477
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4477
		if self.escortFailed then -- 4477
			return -- 4482
		end -- 4482
		if self.useEscortDeathSummary then -- 4482
			local story = self.run.story -- 4484
			local st = story.talents -- 4485
			local ranksCopy = { -- 4486
				vitality = st and st.ranks.vitality or 0, -- 4487
				guard = st and st.ranks.guard or 0, -- 4488
				stride = st and st.ranks.stride or 0, -- 4489
				focus = st and st.ranks.focus or 0, -- 4490
				push_force = st and st.ranks.push_force or 0, -- 4491
				echo_wide = st and st.ranks.echo_wide or 0, -- 4492
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4493
				salvage = st and st.ranks.salvage or 0 -- 4494
			} -- 4494
			local cleared = 0 -- 4496
			local segKeys = { -- 4497
				"escort1", -- 4497
				"escort2", -- 4497
				"escort3", -- 4497
				"escort4", -- 4497
				"escort5" -- 4497
			} -- 4497
			local si = 0 -- 4498
			do -- 4498
				si = 0 -- 4499
				while si < #segKeys do -- 4499
					if story.segments[segKeys[si + 1]] == true then -- 4499
						cleared = cleared + 1 -- 4501
					end -- 4501
					si = si + 1 -- 4499
				end -- 4499
			end -- 4499
			self.escortFailed = true -- 4504
			self.escortFailedTicks = 0 -- 4505
			self.talentModalActive = false -- 4506
			self.craftBench.active = false -- 4507
			self.reloadT = 0 -- 4508
			self:closeReloadPuzzle() -- 4509
			self.gripping = false -- 4510
			self.escortSummary = { -- 4511
				roomKey = self.room.key, -- 4512
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4513
				seed = st ~= nil and st.randomState or self.run.seed, -- 4514
				equippedWeapon = self.equippedWeapon, -- 4515
				segmentsCleared = cleared, -- 4516
				ranks = ranksCopy -- 4517
			} -- 4517
			self:resetEscortAttempt() -- 4519
			self:flashSet("折返山道 · 重整再赴", 2) -- 4520
			self:log("男主线折返 · 展示小结") -- 4521
			self:emit("campaignFailed", { -- 4522
				room = self.room.key, -- 4523
				hp = 0, -- 4523
				maxHp = self.maxHp, -- 4523
				reset = true, -- 4524
				to = "escort1", -- 4524
				route = self.storyRoute, -- 4524
				summary = true -- 4524
			}) -- 4524
			return -- 4526
		end -- 4526
		self:restartEscortRun() -- 4528
		return -- 4529
	end -- 4529
	local p = self.player -- 4531
	self.hp = self.maxHp -- 4532
	self.invulnT = INVULN_RESPAWN_TICKS -- 4533
	self.reloadT = 0 -- 4534
	self:closeReloadPuzzle() -- 4535
	self.gripping = false -- 4536
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4537
	self:log("被击倒") -- 4538
	p.x = self.room.minX + 90 -- 4539
	p.y = 0 -- 4540
	p.depth = 0 -- 4541
	p.vx = 0 -- 4542
	p.vy = 0 -- 4543
	p.onGround = true -- 4544
	p.rollT = 0 -- 4545
	self.partner.x = p.x - 50 -- 4546
	self.partner.y = 0 -- 4547
	self.partner.depth = 0 -- 4548
	self.cam.x = p.x -- 4549
	local i = 0 -- 4550
	do -- 4550
		i = 0 -- 4551
		while i < #self.enemies do -- 4551
			do -- 4551
				local e = self.enemies[i + 1] -- 4552
				if not e.alive then -- 4552
					goto __continue745 -- 4554
				end -- 4554
				e.x = e.homeX == nil and e.x or e.homeX -- 4556
				e.warnT = 0 -- 4557
				e.fireCd = 40 -- 4558
				e.swingT = 0 -- 4559
				e.awake = false -- 4560
			end -- 4560
			::__continue745:: -- 4560
			i = i + 1 -- 4551
		end -- 4551
	end -- 4551
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4562
end -- 4477
function Play.prototype.isEscortRoom(self) -- 4566
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4567
end -- 4566
function Play.prototype.confirmEscortRestart(self) -- 4571
	if not self.escortFailed then -- 4571
		return false -- 4573
	end -- 4573
	self:requestRoom("escort1", "男主线失败重开") -- 4575
	return true -- 4576
end -- 4571
function Play.prototype.restartEscortRun(self) -- 4580
	self:resetEscortAttempt() -- 4581
	self:requestRoom("escort1", "男主线失败重开") -- 4582
end -- 4580
function Play.prototype.resetEscortAttempt(self) -- 4590
	local story = self.run.story -- 4591
	local inv = self.run.inventory -- 4592
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4593
	local nextAttempt = prevAttempt + 1 -- 4594
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4595
	if vitBonus > 0 then -- 4595
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4597
		story.maxHp = self.maxHp -- 4598
	end -- 4598
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4600
	self.hp = self.maxHp -- 4601
	story.hp = self.maxHp -- 4602
	story.cp = nil -- 4603
	self.checkpointSnap = nil -- 4604
	story.carry = false -- 4605
	self.carryOn = false -- 4606
	story.craftedWeapon = "" -- 4607
	self.equippedWeapon = "standard_gun" -- 4608
	story.equippedWeapon = "standard_gun" -- 4609
	story.escortDone = false -- 4610
	self.escortDone = false -- 4611
	story.segments = {} -- 4612
	inv.wood = 0 -- 4613
	inv.bell = 0 -- 4614
	inv.scrap = 0 -- 4615
	inv.wedge = 0 -- 4616
	inv.ammo = 0 -- 4617
	inv.quickbelt = 0 -- 4618
	inv.shield = 0 -- 4619
	inv.pass = 0 -- 4620
	local taken = self.run.taken -- 4621
	local keys = __TS__ObjectKeys(taken) -- 4622
	local i = 0 -- 4623
	do -- 4623
		i = 0 -- 4624
		while i < #keys do -- 4624
			local k = keys[i + 1] -- 4625
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4625
				__TS__Delete(taken, k) -- 4627
			end -- 4627
			i = i + 1 -- 4624
		end -- 4624
	end -- 4624
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4630
	do -- 4630
		i = 0 -- 4631
		while i < #propKeys do -- 4631
			local pk = propKeys[i + 1] -- 4632
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4632
				__TS__Delete(self.run.props, pk) -- 4635
			end -- 4635
			i = i + 1 -- 4631
		end -- 4631
	end -- 4631
	self.bracedShield = nil -- 4638
	self.talentModalActive = false -- 4639
	self.run.joined = true -- 4640
	self.reloadT = 0 -- 4641
	self:closeReloadPuzzle() -- 4642
	self.gripping = false -- 4643
	self.sessionDirty = true -- 4644
	self:flashSet( -- 4645
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4645
		2 -- 4645
	) -- 4645
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4646
	if not self.useEscortDeathSummary then -- 4646
		self:emit("campaignFailed", { -- 4648
			room = self.room.key, -- 4649
			hp = 0, -- 4649
			maxHp = self.maxHp, -- 4649
			reset = true, -- 4650
			to = "escort1", -- 4650
			route = self.storyRoute, -- 4650
			attempt = nextAttempt -- 4650
		}) -- 4650
	end -- 4650
end -- 4590
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4656
	local i = 0 -- 4657
	do -- 4657
		i = 0 -- 4658
		while i < #self.enemies do -- 4658
			do -- 4658
				if i == skipIndex then -- 4658
					goto __continue762 -- 4660
				end -- 4660
				local e = self.enemies[i + 1] -- 4662
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4662
					goto __continue762 -- 4664
				end -- 4664
				e.awake = true -- 4666
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4667
				e.warnT = 0 -- 4668
			end -- 4668
			::__continue762:: -- 4668
			i = i + 1 -- 4658
		end -- 4658
	end -- 4658
end -- 4656
function Play.prototype.stepEnemies(self, dt, input) -- 4672
	local i = 0 -- 4673
	do -- 4673
		i = 0 -- 4674
		while i < #self.enemies do -- 4674
			local e = self.enemies[i + 1] -- 4675
			if e.hitT > 0 then -- 4675
				e.hitT = e.hitT - dt -- 4677
			end -- 4677
			i = i + 1 -- 4674
		end -- 4674
	end -- 4674
	if self.coveredFlash > 0 then -- 4674
		self.coveredFlash = self.coveredFlash - dt -- 4681
	end -- 4681
	if self.isCampaign then -- 4681
		self:stepCampaignEnemies(dt, input) -- 4684
		return -- 4685
	end -- 4685
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4685
		return -- 4689
	end -- 4689
	do -- 4689
		i = 0 -- 4691
		while i < #self.enemies do -- 4691
			do -- 4691
				local e = self.enemies[i + 1] -- 4692
				if not e.alive then -- 4692
					goto __continue773 -- 4694
				end -- 4694
				if e.warnT > 0 then -- 4694
					e.warnT = e.warnT - 1 -- 4697
					if e.warnT <= 0 then -- 4697
						self:enemyFire(e, input) -- 4699
					end -- 4699
					goto __continue773 -- 4701
				end -- 4701
				if e.fireCd > 0 then -- 4701
					e.fireCd = e.fireCd - 1 -- 4704
					if e.fireCd <= 0 then -- 4704
						e.warnT = WARN_TICKS -- 4706
					end -- 4706
				else -- 4706
					e.warnT = WARN_TICKS -- 4710
				end -- 4710
			end -- 4710
			::__continue773:: -- 4710
			i = i + 1 -- 4691
		end -- 4691
	end -- 4691
end -- 4672
function Play.prototype.enemyFire(self, e, input) -- 4716
	local p = self.player -- 4717
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4717
		self:flashSet("枪声响在远处", 0.4) -- 4719
		e.fireCd = FIRE_COOLDOWN -- 4720
		return -- 4721
	end -- 4721
	if self:blockedShot(e, p) then -- 4721
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4724
		e.fireCd = FIRE_COOLDOWN -- 4725
		return -- 4726
	end -- 4726
	local cover = self:blockedByCover(e, p) -- 4729
	local hugging = cover ~= nil -- 4730
	self.coverBlocking = hugging -- 4731
	local covered = hugging and input.cover.held -- 4732
	if covered then -- 4732
		self.coveredFlash = 0.5 -- 4734
		self:flashSet("掩体挡下", 0.5) -- 4735
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4736
		e.fireCd = FIRE_COOLDOWN -- 4741
		return -- 4742
	end -- 4742
	if self.invulnT > 0 then -- 4742
		e.fireCd = FIRE_COOLDOWN -- 4745
		return -- 4746
	end -- 4746
	self.invulnT = INVULN_HIT_TICKS -- 4748
	self.hp = self.hp - 1 -- 4749
	self:emit("actorHit", { -- 4750
		target = "player", -- 4750
		amount = 1, -- 4750
		hp = self.hp, -- 4750
		maxHp = self.maxHp, -- 4750
		enemyX = e.x -- 4750
	}) -- 4750
	self:flashSet( -- 4751
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4751
		0.7 -- 4751
	) -- 4751
	e.fireCd = FIRE_COOLDOWN -- 4752
	if self.hp <= 0 then -- 4752
		self:gateFailed() -- 4754
	end -- 4754
end -- 4716
function Play.prototype.blockedByCover(self, enemy, p) -- 4759
	local b = self:coverAt(p) -- 4760
	if b == nil then -- 4760
		return nil -- 4762
	end -- 4762
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4764
end -- 4759
function Play.prototype.gateFailed(self) -- 4768
	local ____temp_149 -- 4769
	if self.room.story == nil then -- 4769
		____temp_149 = nil -- 4769
	else -- 4769
		____temp_149 = self.room.story.gate -- 4769
	end -- 4769
	local g = ____temp_149 -- 4769
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4770
	self.hp = self.maxHp -- 4771
	self.gateTick = 0 -- 4772
	self.gateSpawned = 0 -- 4773
	self.enemies = {} -- 4774
	self.gateFailCount = self.gateFailCount + 1 -- 4775
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4777
	self.player.y = 0 -- 4778
	self.player.vy = 0 -- 4779
	self.player.depth = 0 -- 4780
	self.player.depthSpeed = 0 -- 4781
	self.player.onGround = true -- 4782
	self.player.crouch = false -- 4783
	self.player.h = SOLDIER_H -- 4784
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4785
	self.partner.y = 0 -- 4786
	self.partner.vy = 0 -- 4787
	self.partner.depth = 0 -- 4788
	self.partner.depthSpeed = 0 -- 4789
	self.partner.onGround = true -- 4790
	self.cam.x = self.player.x -- 4791
	self.phase = "gate-idle" -- 4792
	self.phaseTick = 0 -- 4793
	self.coverHug = false -- 4794
	self.coverBlocking = false -- 4795
	self.coverEntity = "" -- 4796
	self.gateNeedConfirm = true -- 4797
	self.gateRestartArmed = false -- 4798
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4799
end -- 4768
function Play.prototype.finishOutsideCart(self) -- 4803
	self.redCartMemoryT = 30 -- 4804
	if self.run.story ~= nil then -- 4804
		self.run.story.segments.outside_cart = true -- 4806
		self.run.story.segments.outside_memory = true -- 4807
	end -- 4807
	self.sessionDirty = true -- 4809
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 4810
end -- 4803
function Play.prototype.stepInteract(self, dt, input) -- 4813
	local p = self.player -- 4814
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 4815
	local calmUsed = self.calmConsumed -- 4816
	self.calmConsumed = false -- 4817
	local calming = self.escort.state == "calming" -- 4819
	self.focusCart = false -- 4820
	if self.room.key == "outside" then -- 4820
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 4822
	end -- 4822
	if not calmUsed and not calming then -- 4822
		self:stepCart(dt, input) -- 4826
	end -- 4826
	if calmUsed then -- 4826
		self:flashSet("安抚 · 敲两下", 0.8) -- 4831
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4831
		if self.knockT > 0 then -- 4831
			self.knocks = self.knocks + 1 -- 4835
		else -- 4835
			self.knocks = 1 -- 4837
		end -- 4837
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4839
		self.knockT = 1.2 -- 4840
		if self.knocks >= 2 then -- 4840
			self:flashSet("敲两下", 0.8) -- 4842
			self.knocks = 0 -- 4843
		else -- 4843
			self:flashSet("敲一下", 0.5) -- 4845
		end -- 4845
	elseif self.knockT > 0 then -- 4845
		self.knockT = self.knockT - dt -- 4848
		if self.knockT <= 0 then -- 4848
			self.knocks = 0 -- 4850
		end -- 4850
	end -- 4850
	local i = 0 -- 4855
	do -- 4855
		i = 0 -- 4856
		while i < #self.room.marks do -- 4856
			do -- 4856
				local m = self.room.marks[i + 1] -- 4857
				if m.kind ~= 0 then -- 4857
					goto __continue803 -- 4859
				end -- 4859
				local subjects = {self.partner, self.player} -- 4861
				local k = 0 -- 4862
				do -- 4862
					k = 0 -- 4863
					while k < #subjects do -- 4863
						do -- 4863
							local s = subjects[k + 1] -- 4864
							if not s.alive then -- 4864
								goto __continue806 -- 4866
							end -- 4866
							local dx = s.x - m.x -- 4868
							local dy = s.y - m.y -- 4869
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4869
								self.checkpoint = m.x -- 4871
								self.checkpointCartAxle = self.cartAxle -- 4872
								if self.isCampaign then -- 4872
									self:captureCheckpoint(m.x) -- 4875
								end -- 4875
								if self.room.cart.bodyW > 0 then -- 4875
									if self.cartDocked then -- 4875
										self:flashSet("检查点 · 车已落窝", 1) -- 4879
									else -- 4879
										self:flashSet("检查点 · 车还没到位", 1) -- 4881
									end -- 4881
								else -- 4881
									self:flashSet("检查点", 1) -- 4884
								end -- 4884
							end -- 4884
						end -- 4884
						::__continue806:: -- 4884
						k = k + 1 -- 4863
					end -- 4863
				end -- 4863
			end -- 4863
			::__continue803:: -- 4863
			i = i + 1 -- 4856
		end -- 4856
	end -- 4856
	self:checkCarryGate() -- 4890
end -- 4813
function Play.prototype.bottleAimHeld(self, input) -- 4893
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 4894
end -- 4893
function Play.prototype.cancelBottleAim(self, input) -- 4898
	self.aimHold = 0 -- 4899
	self.bottleAimX = -1 -- 4900
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 4901
end -- 4898
function Play.prototype.bottleOnShelf(self) -- 4904
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 4905
end -- 4904
function Play.prototype.canPickUpBottle(self) -- 4908
	local bottle = self.room.bottle -- 4909
	if bottle == nil or not self:bottleOnShelf() or not inReachDepth(self.player.depth) then -- 4909
		return false -- 4910
	end -- 4910
	local dx = self.player.x - bottle.x -- 4911
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 4912
	return dx * dx + dy * dy < 56 * 56 -- 4913
end -- 4908
function Play.prototype.stepVillage(self, dt, input) -- 4917
	if self.room.key ~= "village" then -- 4917
		return -- 4919
	end -- 4919
	local p = self.player -- 4921
	local scav = self.room.scavenger -- 4922
	if input.interact.pressed and self:canPickUpBottle() then -- 4922
		self.hasBottle = true -- 4926
		self:flashSet("拾起瓶子", 0.8) -- 4927
	end -- 4927
	if self.hasBottle then -- 4927
		local kbmMouseAim = input:isKbmMode() and input.inside -- 4932
		local rawAimHeld = self:bottleAimHeld(input) -- 4933
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 4934
		if input.bottleCanceled then -- 4934
			self:cancelBottleAim(input) -- 4936
		elseif self.bottleAimCancelLatch then -- 4936
			self.bottleAimCancelLatch = rawAimHeld -- 4938
		elseif rawAimHeld then -- 4938
			self.aimHold = self.aimHold + dt -- 4940
			if self.aimHold > 1.2 then -- 4940
				self.aimHold = 1.2 -- 4942
			end -- 4942
			local cached = self:bottleEnd() -- 4945
			self.bottleAimX = cached.x -- 4946
			self.bottleAimY = cached.y -- 4947
			self.bottleAimDepth = cached.depth -- 4948
			self.bottleAimHitBasin = cached.hitBasin -- 4949
		else -- 4949
			if rawAimReleased then -- 4949
				if self.aimHold < 0.12 then -- 4949
					self:flashSet( -- 4953
						input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手", -- 4953
						0.9 -- 4953
					) -- 4953
				else -- 4953
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 4955
					self:throwBottle(____end) -- 4958
				end -- 4958
			end -- 4958
			self:cancelBottleAim() -- 4961
		end -- 4961
	else -- 4961
		self.aimHold = 0 -- 4964
		self.bottleAimX = -1 -- 4965
		self.bottleAimCancelLatch = false -- 4966
	end -- 4966
	local fly = self.bottleFly -- 4971
	if fly ~= nil then -- 4971
		fly.t = fly.t + dt -- 4973
		fly.x = fly.x0 + fly.vx * fly.t -- 4974
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4975
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4976
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 4976
			self:landBottle(fly) -- 4978
		end -- 4978
	end -- 4978
	if self.bottleLandT > 0 then -- 4978
		self.bottleLandT = self.bottleLandT - dt -- 4982
	end -- 4982
	if scav ~= nil then -- 4982
		self:stepScav(dt, scav) -- 4986
	end -- 4986
	local line = self.room.passLine -- 4989
	if line ~= nil and not self.passed and p.x >= line then -- 4989
		self.passed = true -- 4991
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4992
	end -- 4992
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4995
	if underTable then -- 4995
		self.footHintT = self.footHintT - 1 -- 4997
		if self.footHintT <= 0 then -- 4997
			self.footHintT = 90 -- 4999
			local scavX = self.scavX -- 5000
			local near = math.abs(scavX - p.x) < 120 -- 5001
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 5002
			local heard = self.scavState == "chase" or near and not walkingAway -- 5003
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 5004
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 5005
		end -- 5005
	else -- 5005
		self.footHintT = 0 -- 5008
	end -- 5008
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 5008
		self.ditchHinted = true -- 5012
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 5013
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 5014
	end -- 5014
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 5017
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 5017
		self:requestRoom("forest", "蹲下钻过暗渠") -- 5020
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 5021
	end -- 5021
end -- 4917
function Play.prototype.bottleEnd(self) -- 5026
	if self.bottleMapper ~= nil then -- 5026
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 5028
		hit.x = math.max( -- 5029
			self.room.minX + 12, -- 5029
			math.min(self.room.maxX - 12, hit.x) -- 5029
		) -- 5029
		return hit -- 5030
	end -- 5030
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5032
	local clampedX = math.max( -- 5035
		self.room.minX + 12, -- 5035
		math.min(self.room.maxX - 12, aim.x) -- 5035
	) -- 5035
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 5036
	return {x = clampedX, y = g, depth = 0} -- 5037
end -- 5026
function Play.prototype.throwBottle(self, ____end) -- 5041
	local tx = ____end.x -- 5042
	local ty = ____end.y -- 5043
	local p = self.player -- 5044
	local dir = tx >= p.x and 1 or -1 -- 5046
	p.facing = dir -- 5047
	local x0 = p.x + dir * 10 -- 5048
	local y0 = p.y + p.h * 0.7 -- 5049
	self.bottleTargetX = tx -- 5050
	self.bottleTargetY = ty -- 5051
	self.bottleSurfaceY = ty -- 5052
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 5053
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 5054
	self.bottleFly = { -- 5055
		x = x0, -- 5055
		y = y0, -- 5055
		x0 = x0, -- 5055
		y0 = y0, -- 5055
		vx = vx, -- 5055
		vy = vy, -- 5055
		t = 0, -- 5055
		startDepth = p.depth, -- 5055
		target = ____end -- 5055
	} -- 5055
	self.hasBottle = false -- 5056
	self:flashSet("投出", 0.4) -- 5057
	self:emit( -- 5058
		"bottleThrown", -- 5058
		{ -- 5058
			fromX = x0, -- 5059
			fromY = y0, -- 5060
			targetX = tx, -- 5061
			targetY = ty, -- 5062
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 5063
		} -- 5063
	) -- 5063
end -- 5041
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 5068
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5068
		return "soft" -- 5070
	end -- 5070
	local ____hitBasin_150 = hitBasin -- 5072
	if ____hitBasin_150 == nil then -- 5072
		____hitBasin_150 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 5072
	end -- 5072
	if ____hitBasin_150 then -- 5072
		return "iron" -- 5073
	end -- 5073
	return "brick" -- 5075
end -- 5068
function Play.prototype.landBottle(self, fly) -- 5079
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5080
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5081
	local s = self.room.scavenger -- 5082
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 5083
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5084
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5085
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5086
	self.bottleFly = nil -- 5087
	self.bottleTargetX = -1 -- 5088
	self.bottleTargetY = 0 -- 5089
	self.bottleSurfaceY = -1 -- 5090
	self.bottleLandX = x -- 5091
	self.bottleLandY = y -- 5092
	self.bottleLandDepth = fly.target.depth -- 5093
	self.bottleLandSurface = surface -- 5094
	self.bottleLandT = 0.9 -- 5095
	self:emit("bottleLanded", { -- 5096
		x = x, -- 5097
		y = y, -- 5098
		surface = surface, -- 5099
		heard = heard, -- 5100
		resonance = surface == "iron", -- 5101
		stallTicks = heard and stallTicks or 0, -- 5102
		scavState = self.scavState -- 5103
	}) -- 5103
	self:hearBottle(x, surface) -- 5105
end -- 5079
function Play.prototype.hearBottle(self, x, surface) -- 5109
	if surface == nil then -- 5109
		surface = "brick" -- 5109
	end -- 5109
	local s = self.room.scavenger -- 5110
	if s == nil then -- 5110
		return -- 5112
	end -- 5112
	if surface == "soft" then -- 5112
		self:flashSet("落在软土 · 没出声", 0.8) -- 5115
		return -- 5116
	end -- 5116
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5118
	if math.abs(x - self.scavX) > effRange then -- 5118
		self:flashSet("落地 · 他没听见", 0.6) -- 5120
		return -- 5121
	end -- 5121
	self.scavState = "turn" -- 5123
	self.scavT = s.hearTicks -- 5124
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5125
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5126
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5127
end -- 5109
function Play.prototype.stepScav(self, dt, s) -- 5131
	if self.scavState == "chase" then -- 5131
		return -- 5134
	end -- 5134
	if self.scavState == "turn" then -- 5134
		self.scavT = self.scavT - 1 -- 5137
		if self.scavT <= 0 then -- 5137
			self.scavState = "walk" -- 5139
		end -- 5139
		return -- 5141
	end -- 5141
	if self.scavState == "walk" then -- 5141
		local d = self.scavTargetX - self.scavX -- 5144
		if math.abs(d) < 4 then -- 5144
			self.scavState = "stall" -- 5146
			self.scavT = s.stallTicks + self.scavStallBonus -- 5147
			self.scavStallBonus = 0 -- 5148
			return -- 5149
		end -- 5149
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5151
		return -- 5152
	end -- 5152
	if self.scavState == "stall" then -- 5152
		self.scavT = self.scavT - 1 -- 5155
		if self.scavT <= 0 then -- 5155
			self.scavState = "back" -- 5157
		end -- 5157
		return -- 5159
	end -- 5159
	if self.scavState == "back" then -- 5159
		local home = math.max( -- 5162
			s.x0, -- 5162
			math.min(s.x1, self.scavX) -- 5162
		) -- 5162
		if math.abs(home - self.scavX) < 2 then -- 5162
			self.scavState = "patrol" -- 5164
			return -- 5165
		end -- 5165
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5167
		return -- 5168
	end -- 5168
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5170
	if self.scavX >= s.x1 then -- 5170
		self.scavX = s.x1 -- 5172
		self.scavDir = -1 -- 5173
	elseif self.scavX <= s.x0 then -- 5173
		self.scavX = s.x0 -- 5175
		self.scavDir = 1 -- 5176
	end -- 5176
end -- 5131
function Play.prototype.stepCart(self, dt, input) -- 5184
	local p = self.player -- 5185
	local c = self.room.cart -- 5186
	if self.gripping then -- 5186
		if not input.interact.held then -- 5186
			self.gripping = false -- 5190
			self:flashSet("松开车把", 0.4) -- 5191
			return -- 5192
		end -- 5192
	else -- 5192
		if not input.interact.pressed then -- 5192
			return -- 5196
		end -- 5196
		if not self:cartHandleInReach(p) then -- 5196
			return -- 5199
		end -- 5199
		local track = c.depth or 0 -- 5201
		if self:limitDepth(p, track) ~= track then -- 5201
			return -- 5203
		end -- 5203
		p.depth = track -- 5205
		p.depthSpeed = 0 -- 5206
		self.gripping = true -- 5207
		self:flashSet("握住车把", 0.4) -- 5208
		return -- 5209
	end -- 5209
	if self.cartDocked then -- 5209
		return -- 5213
	end -- 5213
	local dir = input.moveX -- 5215
	if dir == 0 then -- 5215
		return -- 5217
	end -- 5217
	local lo = math.min(c.startX, c.endX) -- 5219
	local hi = math.max(c.startX, c.endX) -- 5220
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5221
	if next < lo then -- 5221
		next = lo -- 5223
	end -- 5223
	if next > hi then -- 5223
		next = hi -- 5226
	end -- 5226
	local delta = next - self.cartAxle -- 5228
	if delta == 0 then -- 5228
		return -- 5230
	end -- 5230
	self.cartAxle = next -- 5232
	p.x = p.x + delta -- 5233
	p.facing = dir > 0 and 1 or -1 -- 5234
	self:slideX(p, 0) -- 5235
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5235
		self.gripping = false -- 5237
		self:flashSet("跟不上了，脱手", 0.6) -- 5238
		return -- 5239
	end -- 5239
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5239
		self.cartDocked = true -- 5242
		self.gripping = false -- 5243
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5244
		self:flashSet("车轮落窝", 1.2) -- 5245
		if self.room.key == "outside" then -- 5245
			self:finishOutsideCart() -- 5247
		end -- 5247
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5247
		self:flashSet("车轮回到起点", 0.5) -- 5250
	end -- 5250
end -- 5184
function Play.prototype.requestRoom(self, key, reason) -- 5258
	if self.wantRoom ~= "" then -- 5258
		return -- 5262
	end -- 5262
	self.wantRoom = key -- 5264
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5265
end -- 5258
function Play.prototype.checkCarryGate(self) -- 5272
	if self.room.key == "checkpoint" then -- 5272
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5272
			self.carryCartAxle = self.cartAxle -- 5275
			self.carryCartDocked = self.cartDocked -- 5276
			self:requestRoom("gate", "检查站出口") -- 5277
			self:flashSet("出检查站 · 城门", 1.2) -- 5278
		end -- 5278
		return -- 5280
	end -- 5280
	if self.room.key == "outside" then -- 5280
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5280
			self.carryCartAxle = self.cartAxle -- 5286
			self.carryCartDocked = self.cartDocked -- 5287
			self:requestRoom("village", "墙根走完") -- 5288
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5289
		end -- 5289
	end -- 5289
end -- 5272
function Play.prototype.aimAt(self, wx, wy) -- 5296
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5297
	self.aimX = s.x -- 5298
	self.aimY = s.y -- 5299
end -- 5296
function Play.prototype.shoot(self, a) -- 5302
	if self.isCampaign and self.reloadT > 0 then -- 5302
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5304
		return -- 5305
	end -- 5305
	local ox = a.x + a.facing * 8 -- 5307
	local muzzleY = a.y + a.h * 0.72 -- 5308
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5309
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5311
	local dx = aim.x - ox -- 5314
	local dy = aim.y - oy -- 5315
	local len = math.sqrt(dx * dx + dy * dy) -- 5316
	if len < 0.001 then -- 5316
		dx = a.facing -- 5318
		dy = 0 -- 5319
	else -- 5319
		dx = dx / len -- 5321
		dy = dy / len -- 5322
	end -- 5322
	if dx ~= 0 then -- 5322
		a.facing = dx > 0 and 1 or -1 -- 5325
	end -- 5325
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5328
	local hitEnemy = self:raycastEnemies(ray) -- 5329
	local tEnemy = hitEnemy.t -- 5330
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5331
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5332
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5333
	local tWall = solid.t -- 5334
	local rawEffect = self:consumeReloadEffect() -- 5336
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5337
	local reloadEffect = rawEffect -- 5338
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5340
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5341
	self.trace = { -- 5343
		x0 = ox, -- 5343
		y0 = oy, -- 5343
		x1 = ox + dx * t, -- 5343
		y1 = oy + dy * t, -- 5343
		hit = hit -- 5343
	} -- 5343
	self.traceT = 0.12 -- 5344
	self:applyFireDanger(ox) -- 5345
	local killed = false -- 5346
	if hit then -- 5346
		local i = hitEnemy.index -- 5348
		local e = self.enemies[i + 1] -- 5349
		local impactY = oy + dy * tEnemy -- 5350
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5351
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5352
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5352
			local pushRank = self:talentRank("push_force") -- 5354
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5355
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5356
			e.hitT = 0.3 -- 5357
			if reloadEffect == "push" then -- 5357
				local kb = 46 + 24 * pushRank -- 5359
				e.x = math.max( -- 5360
					self.room.minX + 20, -- 5360
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5360
				) -- 5360
				if pushRank > 0 then -- 5360
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5362
				end -- 5362
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5364
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5365
			else -- 5365
				self:flashSet( -- 5367
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5367
					0.8 -- 5367
				) -- 5367
			end -- 5367
			self:emit("shotResolved", { -- 5369
				hit = true, -- 5370
				enemyIndex = i, -- 5370
				enemyX = e.x, -- 5370
				aimX = aim.x, -- 5370
				aimY = aim.y, -- 5370
				impactX = ox + dx * t, -- 5371
				impactY = oy + dy * t, -- 5371
				shield = true -- 5371
			}) -- 5371
			self:beginReload() -- 5373
			return -- 5374
		end -- 5374
		e.alive = false -- 5376
		e.hitT = 0.4 -- 5377
		killed = true -- 5378
		self:flashSet("命中", 0.6) -- 5379
		self:dropFor(e) -- 5380
		local lpRank = self:talentRank("lantern_pierce") -- 5381
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5381
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5383
			self:blindNearby(e, blindRadius, i) -- 5384
		end -- 5384
		if reloadEffect == "push" then -- 5384
			local pushRank = self:talentRank("push_force") -- 5387
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5388
			if pushRank > 0 then -- 5388
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5390
			end -- 5390
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5392
		elseif reloadEffect == "echo" then -- 5392
			local echoRank = self:talentRank("echo_wide") -- 5394
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5395
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5396
		elseif reloadEffect == "light" then -- 5396
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5398
		end -- 5398
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5398
		self:damageProp(solid.box, 1) -- 5401
	else -- 5401
		self:flashSet("打空", 0.35) -- 5403
	end -- 5403
	if self.isCampaign then -- 5403
		self:beginReload() -- 5406
	end -- 5406
	self:emit("shotResolved", { -- 5408
		hit = hit, -- 5409
		enemyIndex = hit and hitEnemy.index or -1, -- 5410
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5411
		aimX = aim.x, -- 5412
		aimY = aim.y, -- 5413
		impactX = ox + dx * t, -- 5414
		impactY = oy + dy * t -- 5415
	}) -- 5415
end -- 5302
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5420
	local i = 0 -- 5421
	do -- 5421
		i = 0 -- 5422
		while i < #self.enemies do -- 5422
			do -- 5422
				if i == skipIndex then -- 5422
					goto __continue909 -- 5424
				end -- 5424
				local e = self.enemies[i + 1] -- 5426
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5426
					goto __continue909 -- 5428
				end -- 5428
				e.warnT = 0 -- 5430
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5431
				local pushDir = e.x >= center.x and 1 or -1 -- 5432
				e.x = math.max( -- 5433
					self.room.minX + 20, -- 5433
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5433
				) -- 5433
			end -- 5433
			::__continue909:: -- 5433
			i = i + 1 -- 5422
		end -- 5422
	end -- 5422
end -- 5420
function Play.prototype.applyFireDanger(self, shotX) -- 5438
	local ____temp_156 = self.isCampaign and self.run.joined -- 5439
	if ____temp_156 then -- 5439
		local ____opt_151 = self.room.campaign -- 5439
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5440
		if not ____temp_155 then -- 5440
			local ____opt_153 = self.room.campaign -- 5440
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5440
		end -- 5440
		____temp_156 = ____temp_155 -- 5439
	end -- 5439
	local isStorySc = ____temp_156 -- 5439
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5439
		return -- 5442
	end -- 5442
	local dangerX = shotX -- 5444
	local best = -1 -- 5445
	local bestD = 1000000000 -- 5446
	local i = 0 -- 5447
	do -- 5447
		i = 0 -- 5448
		while i < #self.enemies do -- 5448
			do -- 5448
				local e = self.enemies[i + 1] -- 5449
				if not e.alive then -- 5449
					goto __continue915 -- 5451
				end -- 5451
				local d = math.abs(e.x - self.partner.x) -- 5453
				if d < bestD then -- 5453
					bestD = d -- 5455
					best = i -- 5456
				end -- 5456
			end -- 5456
			::__continue915:: -- 5456
			i = i + 1 -- 5448
		end -- 5448
	end -- 5448
	if best >= 0 then -- 5448
		dangerX = self.enemies[best + 1].x -- 5460
	end -- 5460
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5460
		return -- 5464
	end -- 5464
	local exposed = self:childExposed(dangerX) -- 5466
	local before = self.escort.fear -- 5467
	local dangerId = self.nextDangerId -- 5468
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5469
	self.nextDangerId = self.nextDangerId + 1 -- 5470
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5471
	if after > before then -- 5471
		self:flashSet( -- 5473
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5473
			1 -- 5473
		) -- 5473
	elseif not exposed then -- 5473
		self:flashSet("枪声没够到她", 0.5) -- 5475
	end -- 5475
end -- 5438
function Play.prototype.childExposed(self, dangerX) -- 5480
	local c = self.partner -- 5481
	if not c.alive then -- 5481
		return false -- 5483
	end -- 5483
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5483
		self.boxes, -- 5486
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5486
	) then -- 5486
		return false -- 5487
	end -- 5487
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5487
		return false -- 5490
	end -- 5490
	local toDanger = dangerX - c.x -- 5492
	local toPlayer = self.player.x - c.x -- 5493
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5493
		return false -- 5496
	end -- 5496
	return true -- 5498
end -- 5480
function Play.prototype.raycastEnemies(self, ray) -- 5502
	local best = -1 -- 5503
	local bestI = -1 -- 5504
	do -- 5504
		local i = 0 -- 5505
		while i < #self.enemies do -- 5505
			do -- 5505
				local e = self.enemies[i + 1] -- 5506
				if not e.alive then -- 5506
					goto __continue930 -- 5508
				end -- 5508
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5510
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5511
				if t >= 0 and (best < 0 or t < best) then -- 5511
					best = t -- 5513
					bestI = i -- 5514
				end -- 5514
			end -- 5514
			::__continue930:: -- 5514
			i = i + 1 -- 5505
		end -- 5505
	end -- 5505
	return {t = best, index = bestI} -- 5517
end -- 5502
function Play.prototype.raycastWorld(self, ray) -- 5520
	return self:raycastSolid(ray).t -- 5521
end -- 5520
function Play.prototype.raycastSolid(self, ray) -- 5525
	local best = -1 -- 5526
	local bestBox = nil -- 5527
	for ____, box in ipairs(self.boxes) do -- 5528
		do -- 5528
			if box.broken == true or box.hidden == true then -- 5528
				goto __continue935 -- 5530
			end -- 5530
			local t = hitBox(ray, box) -- 5535
			if t > 2 and (best < 0 or t < best) then -- 5535
				best = t -- 5538
				bestBox = box -- 5539
			end -- 5539
		end -- 5539
		::__continue935:: -- 5539
	end -- 5539
	if ray.dy < 0 then -- 5539
		local t = -ray.y / ray.dy -- 5543
		if t >= 0 and (best < 0 or t < best) then -- 5543
			best = t -- 5545
			bestBox = nil -- 5546
		end -- 5546
	end -- 5546
	return {t = best, box = bestBox} -- 5549
end -- 5525
function Play.prototype.dropFor(self, e) -- 5553
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5553
		return -- 5555
	end -- 5555
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5555
		return -- 5558
	end -- 5558
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5560
	local ____self_pickups_157 = self.pickups -- 5560
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5561
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5562
		kind = e.drop, -- 5562
		x = e.x, -- 5562
		y = e.y, -- 5562
		depth = e.depth, -- 5563
		label = label .. " ×1" -- 5563
	} -- 5563
	self:log("掉落 " .. label) -- 5565
end -- 5553
function Play.prototype.damageProp(self, b, amount) -- 5569
	if b.breakable == nil or b.broken == true then -- 5569
		return -- 5571
	end -- 5571
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5571
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5573
	if b.breakable.hp > 0 then -- 5573
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5575
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5576
		return -- 5577
	end -- 5577
	b.broken = true -- 5579
	for ____, other in ipairs(self.boxes) do -- 5580
		if other.id ~= nil and other.id == b.id then -- 5580
			other.broken = true -- 5582
		end -- 5582
	end -- 5582
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5585
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5586
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5587
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5588
end -- 5569
function Play.prototype.slideDepth(self, a, distance) -- 5592
	a.depth = self:limitDepth(a, a.depth + distance) -- 5593
end -- 5592
function Play.prototype.limitDepth(self, a, target) -- 5596
	local road = self.room.depth -- 5597
	if road == nil or target == a.depth then -- 5597
		return a.depth -- 5599
	end -- 5599
	local next = math.max( -- 5601
		road.min, -- 5601
		math.min(road.max, target) -- 5601
	) -- 5601
	local half = a.w / 2 -- 5602
	for ____, b in ipairs(self.boxes) do -- 5603
		do -- 5603
			local footprint = b.depth -- 5604
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5604
				goto __continue953 -- 5609
			end -- 5609
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5611
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5612
			if a.depth <= front and next > front then -- 5612
				next = front -- 5614
			elseif a.depth >= back and next < back then -- 5614
				next = back -- 5616
			end -- 5616
		end -- 5616
		::__continue953:: -- 5616
	end -- 5616
	return next -- 5619
end -- 5596
function Play.prototype.cartLatchBounds(self) -- 5623
	if self.room.key ~= "outside" or self.cartDocked then -- 5623
		return nil -- 5624
	end -- 5624
	local arch = self.room.arch -- 5625
	local halfWidth = self.room.cart.bodyW / 2 -- 5626
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 5627
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 5628
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5629
end -- 5623
function Play.prototype.slideX(self, a, dx) -- 5633
	local nx = a.x + dx -- 5634
	local half = a.w / 2 -- 5635
	local room = self.room -- 5636
	nx = math.max( -- 5637
		room.minX + half, -- 5637
		math.min(room.maxX - half, nx) -- 5637
	) -- 5637
	local i = 0 -- 5638
	do -- 5638
		i = 0 -- 5639
		while i < #self.boxes do -- 5639
			do -- 5639
				local b = self.boxes[i + 1] -- 5640
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5640
					goto __continue962 -- 5642
				end -- 5642
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5642
					goto __continue962 -- 5645
				end -- 5645
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5645
					goto __continue962 -- 5648
				end -- 5648
				if nx + half > b.x0 and nx - half < b.x1 then -- 5648
					if a.x <= b.x0 then -- 5648
						nx = b.x0 - half -- 5652
					elseif a.x >= b.x1 then -- 5652
						nx = b.x1 + half -- 5654
					else -- 5654
						nx = a.x -- 5656
					end -- 5656
				end -- 5656
			end -- 5656
			::__continue962:: -- 5656
			i = i + 1 -- 5639
		end -- 5639
	end -- 5639
	local latch = self:cartLatchBounds() -- 5660
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5660
		if a.x <= latch.x then -- 5660
			nx = latch.x - half -- 5664
		elseif a.x >= latch.x + latch.width then -- 5664
			nx = latch.x + latch.width + half -- 5666
		else -- 5666
			nx = a.x -- 5668
		end -- 5668
	end -- 5668
	a.x = nx -- 5671
end -- 5633
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 5675
	local gMul = 1 -- 5676
	if usePlayerFeel == true then -- 5676
		if self.jumpCutActive and a.vy > 80 then -- 5676
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 5680
		end -- 5680
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 5680
			gMul = 0.8 -- 5683
		elseif not a.onGround and a.vy < -55 then -- 5683
			gMul = 1.24 -- 5685
		end -- 5685
	end -- 5685
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 5688
	if a.vy < -900 then -- 5688
		a.vy = -900 -- 5690
	end -- 5690
	local ny = a.y + a.vy * dt -- 5692
	local half = a.w / 2 -- 5693
	if a.vy <= 0 then -- 5693
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5696
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 5697
		local ground = self:groundAt( -- 5698
			a.x, -- 5698
			a.y + 0.5 + reach, -- 5698
			half, -- 5698
			a.depth, -- 5698
			crouchRise -- 5698
		) -- 5698
		if ny <= ground then -- 5698
			ny = ground -- 5700
			a.vy = 0 -- 5701
			a.onGround = true -- 5702
		else -- 5702
			a.onGround = false -- 5704
		end -- 5704
	else -- 5704
		a.onGround = false -- 5707
		local i = 0 -- 5708
		do -- 5708
			i = 0 -- 5709
			while i < #self.boxes do -- 5709
				do -- 5709
					local b = self.boxes[i + 1] -- 5710
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5710
						goto __continue985 -- 5712
					end -- 5712
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5712
						goto __continue985 -- 5715
					end -- 5715
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5715
						goto __continue985 -- 5718
					end -- 5718
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5718
						ny = b.y0 - a.h -- 5721
						a.vy = 0 -- 5722
					end -- 5722
				end -- 5722
				::__continue985:: -- 5722
				i = i + 1 -- 5709
			end -- 5709
		end -- 5709
	end -- 5709
	a.y = ny -- 5726
end -- 5675
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 5730
	if depth == nil then -- 5730
		depth = 0 -- 5730
	end -- 5730
	if crouchRise == nil then -- 5730
		crouchRise = 0 -- 5730
	end -- 5730
	local g = -9999 -- 5731
	local i = 0 -- 5732
	do -- 5732
		i = 0 -- 5733
		while i < #self.floors do -- 5733
			local f = self.floors[i + 1] -- 5734
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5734
				g = f.y1 -- 5736
			end -- 5736
			i = i + 1 -- 5733
		end -- 5733
	end -- 5733
	do -- 5733
		i = 0 -- 5739
		while i < #self.boxes do -- 5739
			do -- 5739
				local b = self.boxes[i + 1] -- 5740
				if b.broken == true or b.hidden == true or b.soft == true then -- 5740
					goto __continue995 -- 5742
				end -- 5742
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 5744
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5744
					g = b.y1 -- 5747
				end -- 5747
			end -- 5747
			::__continue995:: -- 5747
			i = i + 1 -- 5739
		end -- 5739
	end -- 5739
	return g -- 5750
end -- 5730
function Play.prototype.updateCamera(self, dt) -- 5753
	local p = self.player -- 5754
	local tx = p.x + p.facing * 30 -- 5755
	local ty = p.y + CAM_LOOK_UP -- 5756
	local k = math.min(1, CAM_FOLLOW * dt) -- 5757
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5758
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5759
end -- 5753
function Play.prototype.clampCamera(self, w, h) -- 5763
	local room = self.room -- 5764
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5765
	local spanX = room.maxX - room.minX -- 5766
	if spanX <= halfW * 2 then -- 5766
		self.cam.x = (room.minX + room.maxX) / 2 -- 5768
	else -- 5768
		self.cam.x = math.max( -- 5770
			room.minX + halfW, -- 5770
			math.min(room.maxX - halfW, self.cam.x) -- 5770
		) -- 5770
	end -- 5770
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5773
	local spanY = room.height -- 5774
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5775
	if spanY <= halfH * 2 then -- 5775
		self.cam.y = camY -- 5777
	else -- 5777
		self.cam.y = math.max( -- 5779
			camY, -- 5779
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5779
		) -- 5779
	end -- 5779
end -- 5763
function Play.prototype.flashSet(self, text, t) -- 5783
	self.flash = text -- 5784
	self.flashT = t -- 5785
end -- 5783
function Play.prototype.statusText(self) -- 5789
	local p = self.player -- 5790
	local parts = {} -- 5791
	local who = self.childMode and "小满" or "周戍" -- 5792
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5793
	if self.room.key == "prologue" then -- 5793
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5796
		if self.phase == "prologue-wake" then -- 5796
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5798
		elseif self.phase == "prologue-shadow" then -- 5798
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5800
		elseif self.phase == "prologue-escape" then -- 5800
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5802
		elseif self.phase == "prologue-hide" then -- 5802
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5804
		elseif self.phase == "prologue-wait" then -- 5804
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5806
		elseif self.phase == "prologue-give" then -- 5806
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5808
		else -- 5808
			parts[#parts + 1] = "跟随" -- 5810
		end -- 5810
		if self.paused then -- 5810
			parts[#parts + 1] = "已暂停" -- 5813
		end -- 5813
		return table.concat(parts, " · ") -- 5815
	end -- 5815
	if self.room.key == "street" then -- 5815
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5818
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5819
		if self.paused then -- 5819
			parts[#parts + 1] = "已暂停" -- 5821
		end -- 5821
		return table.concat(parts, " · ") -- 5823
	end -- 5823
	if self.room.key == "gate" then -- 5823
		local ____temp_160 -- 5826
		if self.room.story == nil then -- 5826
			____temp_160 = nil -- 5826
		else -- 5826
			____temp_160 = self.room.story.gate -- 5826
		end -- 5826
		local g = ____temp_160 -- 5826
		if g ~= nil then -- 5826
			parts[#parts + 1] = self:gateLabel() -- 5828
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5829
				0, -- 5830
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5830
			))) .. " 秒" -- 5830
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5831
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5832
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5833
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5834
			if self.gateFailCount > 0 then -- 5834
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5836
			end -- 5836
			if self.flash ~= "" then -- 5836
				parts[#parts + 1] = self.flash -- 5839
			end -- 5839
		end -- 5839
		if self.paused then -- 5839
			parts[#parts + 1] = "已暂停" -- 5843
		end -- 5843
		return table.concat(parts, " · ") -- 5845
	end -- 5845
	if self.room.key == "forest" then -- 5845
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5848
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5849
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5850
		if self.caughtT > 0 then -- 5850
			parts[#parts + 1] = "复位中" -- 5852
		end -- 5852
		if self.paused then -- 5852
			parts[#parts + 1] = "已暂停" -- 5855
		end -- 5855
		return table.concat(parts, " · ") -- 5857
	end -- 5857
	if self.room.key == "tower" then -- 5857
		if self.phase == "tower-wait" then -- 5857
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5861
		elseif self.phase == "tower-knock" then -- 5861
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5863
		elseif self.phase == "tower-enter" then -- 5863
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5865
		elseif self.phase == "tower-desk" then -- 5865
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5867
		elseif self.phase == "tower-given" then -- 5867
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5869
		else -- 5869
			parts[#parts + 1] = "片尾" -- 5871
		end -- 5871
		if self.paused then -- 5871
			parts[#parts + 1] = "已暂停" -- 5874
		end -- 5874
		return table.concat(parts, " · ") -- 5876
	end -- 5876
	if self.room.key == "village" then -- 5876
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5879
		if self.hasBottle then -- 5879
			parts[#parts + 1] = "有瓶" -- 5881
		elseif self.bottleFly ~= nil then -- 5881
			parts[#parts + 1] = "瓶在飞" -- 5883
		else -- 5883
			parts[#parts + 1] = "空手" -- 5885
		end -- 5885
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5887
		if self.scavChase then -- 5887
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5889
		end -- 5889
		if self.passed then -- 5889
			parts[#parts + 1] = "已过通行线" -- 5892
		end -- 5892
		if self.paused then -- 5892
			parts[#parts + 1] = "已暂停" -- 5895
		end -- 5895
		return table.concat(parts, " · ") -- 5897
	end -- 5897
	local isChild = self.childMode -- 5900
	if isChild then -- 5900
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5902
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5903
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5904
	else -- 5904
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5906
		if p.rollT > 0 then -- 5906
			parts[#parts + 1] = "翻滚中" -- 5908
		end -- 5908
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5910
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5911
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5912
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5913
	end -- 5913
	if self.checkpoint >= 0 then -- 5913
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5916
	end -- 5916
	if self.paused then -- 5916
		parts[#parts + 1] = "已暂停" -- 5919
	end -- 5919
	return table.concat(parts, " · ") -- 5921
end -- 5789
function Play.prototype.aliveEnemies(self) -- 5925
	local n = 0 -- 5926
	local i = 0 -- 5927
	do -- 5927
		i = 0 -- 5928
		while i < #self.enemies do -- 5928
			if self.enemies[i + 1].alive then -- 5928
				n = n + 1 -- 5930
			end -- 5930
			i = i + 1 -- 5928
		end -- 5928
	end -- 5928
	return n -- 5933
end -- 5925
function Play.prototype.threatened(self) -- 5938
	do -- 5938
		local i = 0 -- 5939
		while i < #self.enemies do -- 5939
			local e = self.enemies[i + 1] -- 5940
			if e.alive and e.warnT > 0 then -- 5940
				return true -- 5942
			end -- 5942
			i = i + 1 -- 5939
		end -- 5939
	end -- 5939
	return false -- 5945
end -- 5938
function Play.prototype.gateSecondsLeft(self) -- 5948
	local ____temp_161 -- 5949
	if self.room.story == nil then -- 5949
		____temp_161 = nil -- 5949
	else -- 5949
		____temp_161 = self.room.story.gate -- 5949
	end -- 5949
	local g = ____temp_161 -- 5949
	if g == nil then -- 5949
		return 0 -- 5951
	end -- 5951
	return math.max( -- 5953
		0, -- 5953
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5953
	) -- 5953
end -- 5948
function Play.prototype.gateLabel(self) -- 5956
	if self.phase == "gate-idle" then -- 5956
		return "待就位" -- 5958
	end -- 5958
	if self.phase == "gate-hold" then -- 5958
		return "守点中" -- 5961
	end -- 5961
	if self.phase == "gate-send" then -- 5961
		return "送别" -- 5964
	end -- 5964
	if self.phase == "gate-farewell" then -- 5964
		return "嘱咐 " .. tostring(self.phaseTick) -- 5967
	end -- 5967
	if self.phase == "gate-count" then -- 5967
		return "数数 " .. tostring(self.countTick) -- 5970
	end -- 5970
	return "她走" -- 5972
end -- 5956
function Play.prototype.dogLabel(self) -- 5976
	if self.dogState == "ear" then -- 5976
		return "转耳" -- 5978
	end -- 5978
	if self.dogState == "chase" then -- 5978
		return "追" -- 5981
	end -- 5981
	if self.dogState == "sniff" then -- 5981
		return "停" -- 5984
	end -- 5984
	if self.dogState == "back" then -- 5984
		return "回线" -- 5987
	end -- 5987
	return "巡逻" -- 5989
end -- 5976
function Play.prototype.doorXOf(self) -- 5992
	local ____temp_162 -- 5993
	if self.room.story == nil then -- 5993
		____temp_162 = nil -- 5993
	else -- 5993
		____temp_162 = self.room.story.tower -- 5993
	end -- 5993
	local t = ____temp_162 -- 5993
	return t == nil and 0 or t.doorX -- 5994
end -- 5992
function Play.prototype.scavLabel(self) -- 5998
	if self.scavState == "chase" then -- 5998
		return "追" -- 6000
	end -- 6000
	if self.scavState == "turn" then -- 6000
		return "转头" -- 6003
	end -- 6003
	if self.scavState == "walk" then -- 6003
		return "赶来" -- 6006
	end -- 6006
	if self.scavState == "stall" then -- 6006
		return "停住" -- 6009
	end -- 6009
	if self.scavState == "back" then -- 6009
		return "回位" -- 6012
	end -- 6012
	return "巡逻" -- 6014
end -- 5998
function Play.prototype.hintText(self) -- 6018
	if self.paused then -- 6018
		return "Esc 继续 · R 重置" -- 6020
	end -- 6020
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6020
		if self:threatened() then -- 6020
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6026
		end -- 6026
		if self.coverHug then -- 6026
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6029
		end -- 6029
		if self.coverNear then -- 6029
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6032
		end -- 6032
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6034
	end -- 6034
	if self.flash ~= "" then -- 6034
		return self.flash -- 6037
	end -- 6037
	if self.room.key == "prologue" then -- 6037
		if self.phase == "prologue-wake" then -- 6037
			return "父亲在门外唤 · 小满睁眼" -- 6041
		end -- 6041
		if self.phase == "prologue-shadow" then -- 6041
			return "墙上两道人影 · 碗滚到脚边" -- 6044
		end -- 6044
		if self.phase == "prologue-escape" then -- 6044
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6047
		end -- 6047
		if self.phase == "prologue-hide" then -- 6047
			return "柜门合上 · 屏住呼吸" -- 6050
		end -- 6050
		if self.phase == "prologue-wait" then -- 6050
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6053
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6054
		end -- 6054
		if self.phase == "prologue-give" then -- 6054
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6057
		end -- 6057
		return "她跟着你了 · 两人一起走到门口 680" -- 6059
	end -- 6059
	if self.room.key == "street" then -- 6059
		if self:aliveEnemies() > 0 then -- 6059
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6063
		end -- 6063
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6065
	end -- 6065
	if self.room.key == "gate" then -- 6065
		local ____temp_163 -- 6068
		if self.room.story == nil then -- 6068
			____temp_163 = nil -- 6068
		else -- 6068
			____temp_163 = self.room.story.gate -- 6068
		end -- 6068
		local g = ____temp_163 -- 6068
		if g ~= nil then -- 6068
			if self.phase == "gate-idle" then -- 6068
				if self.gateNeedConfirm then -- 6068
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6072
				end -- 6072
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6074
			end -- 6074
			if self.phase == "gate-hold" then -- 6074
				if self.coveredFlash > 0 then -- 6074
					return "掩体挡下了这一枪 · 别露头" -- 6078
				end -- 6078
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6080
			end -- 6080
			if self.phase == "gate-send" then -- 6080
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6083
			end -- 6083
			if self.phase == "gate-farewell" then -- 6083
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6086
			end -- 6086
			if self.phase == "gate-count" then -- 6086
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6086
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6090
				end -- 6090
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6092
			end -- 6092
			return "她自己走 · 跟着出城门 1120" -- 6094
		end -- 6094
	end -- 6094
	if self.room.key == "forest" then -- 6094
		if self.dogState == "chase" then -- 6094
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6099
		end -- 6099
		if self.dogState == "ear" then -- 6099
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6102
		end -- 6102
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6104
	end -- 6104
	if self.room.key == "tower" then -- 6104
		if self.phase == "tower-wait" then -- 6104
			return "走到门前 445 点一次 E 敲两下" -- 6108
		end -- 6108
		if self.phase == "tower-knock" then -- 6108
			return "敲两下 · 等门开" -- 6111
		end -- 6111
		if self.phase == "tower-given" then -- 6111
			return "递交针套和纸条 · 看登记簿最后一行" -- 6114
		end -- 6114
		return "片尾 · 点 E 再玩一次，回到序章" -- 6116
	end -- 6116
	if self.room.key == "village" then -- 6116
		if self.bottleFly ~= nil then -- 6116
			return "等瓶子落地 · 触地才发声" -- 6120
		end -- 6120
		if self.hasBottle then -- 6120
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6123
		end -- 6123
		if self.passed then -- 6123
			return "右侧暗渠口 · 蹲下向后墙走" -- 6126
		end -- 6126
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6128
	end -- 6128
	if self.room.key == "outside" then -- 6128
		if self.focusCart then -- 6128
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6132
		end -- 6132
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6134
	end -- 6134
	if self.escort.state == "frozen" then -- 6134
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6134
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6138
		end -- 6138
		return "小满吓住了 · 走过去，靠近再点 E" -- 6140
	end -- 6140
	if self.escort.state == "calming" then -- 6140
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6143
	end -- 6143
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6145
end -- 6018
__TS__SetDescriptor( -- 6018
	Play.prototype, -- 6018
	"paused", -- 6018
	{ -- 6018
		get = function(self) -- 6018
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