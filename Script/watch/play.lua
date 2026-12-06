-- [ts]: play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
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
local CULVERT_WALLS = ____rooms.CULVERT_WALLS -- 15
local FOREST_BURROW = ____rooms.FOREST_BURROW -- 15
local FOREST_BUSH_ZONES = ____rooms.FOREST_BUSH_ZONES -- 15
local SCAVENGER_DEPTH = ____rooms.SCAVENGER_DEPTH -- 15
local DOG_DEPTH = ____rooms.DOG_DEPTH -- 15
local TOWER_DESK = ____rooms.TOWER_DESK -- 15
local OUTSIDE_ARCH_OPEN_DEPTH = ____rooms.OUTSIDE_ARCH_OPEN_DEPTH -- 16
local isChild3DRoom = ____rooms.isChild3DRoom -- 16
local ____run = require("Script.watch.run") -- 18
local ALL_TALENTS = ____run.ALL_TALENTS -- 19
local createRun = ____run.createRun -- 19
local createStoryTalents = ____run.createStoryTalents -- 19
local draftTalentOffers = ____run.draftTalentOffers -- 19
local mmss = ____run.mmss -- 20
local pickEscortVariant = ____run.pickEscortVariant -- 20
local talentNames = ____run.talentNames -- 20
local ____clock = require("Script.watch.clock") -- 23
local STEP = ____clock.STEP -- 23
local ____escort = require("Script.watch.escort") -- 24
local CALM_REACH = ____escort.CALM_REACH -- 24
local Escort = ____escort.Escort -- 24
local FEAR_MAX = ____escort.FEAR_MAX -- 24
local safeAnchorX = ____escort.safeAnchorX -- 24
local ____depth = require("Script.watch.depth") -- 25
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 25
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 25
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 25
local LANE_DEPTH = ____depth.LANE_DEPTH -- 25
local inReachDepth = ____depth.inReachDepth -- 25
local overlapsDepth = ____depth.overlapsDepth -- 25
local ____reload = require("Script.watch.reload") -- 26
local RELOAD_ANSWER_PER_WORLD = ____reload.RELOAD_ANSWER_PER_WORLD -- 27
local RELOAD_ANSWER_TICKS = ____reload.RELOAD_ANSWER_TICKS -- 27
local RELOAD_START = ____reload.RELOAD_START -- 27
local RELOAD_TARGET = ____reload.RELOAD_TARGET -- 27
local reloadAdjacent = ____reload.reloadAdjacent -- 28
local reloadEffectName = ____reload.reloadEffectName -- 28
local reloadEffectOf = ____reload.reloadEffectOf -- 28
local reloadPathValid = ____reload.reloadPathValid -- 28
local ____craft = require("Script.watch.craft") -- 30
local ARTIFACT_WEAPON_ID = ____craft.ARTIFACT_WEAPON_ID -- 31
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES -- 31
local findRecipe = ____craft.findRecipe -- 31
local isArtifactWeaponId = ____craft.isArtifactWeaponId -- 31
local missingMaterials = ____craft.missingMaterials -- 31
local payMaterials = ____craft.payMaterials -- 31
local weaponEffectOf = ____craft.weaponEffectOf -- 31
local weaponNameOf = ____craft.weaponNameOf -- 31
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 35
local TutorialDirector = ____tutorial_stage.TutorialDirector -- 35
local ____dialogues = require("Script.watch.dialogues") -- 36
local INTERACTIVE_STORY_SEQUENCES = ____dialogues.INTERACTIVE_STORY_SEQUENCES -- 36
local MUSEUM_PLAQUES = ____dialogues.MUSEUM_PLAQUES -- 36
local WALK_STORY_SEQUENCES = ____dialogues.WALK_STORY_SEQUENCES -- 36
local ____npc_nav = require("Script.watch.npc_nav") -- 37
local createNavState = ____npc_nav.createNavState -- 38
local findCoverShelterPoint = ____npc_nav.findCoverShelterPoint -- 38
local findTacticalStrafeDepth = ____npc_nav.findTacticalStrafeDepth -- 38
local hasFullWidthBarrierBetween = ____npc_nav.hasFullWidthBarrierBetween -- 39
local moveNpcDepth = ____npc_nav.moveNpcDepth -- 39
local moveNpcX = ____npc_nav.moveNpcX -- 39
local projectSafeTarget = ____npc_nav.projectSafeTarget -- 39
local resetNavState = ____npc_nav.resetNavState -- 39
local stepNpcNav25D = ____npc_nav.stepNpcNav25D -- 39
function makeActor(room, index) -- 9457
	local sp = room.spawns -- 9458
	if index < 0 or index >= #sp then -- 9458
		return { -- 9460
			x = 0, -- 9460
			y = 0, -- 9460
			depth = 0, -- 9460
			depthSpeed = 0, -- 9460
			vx = 0, -- 9460
			vy = 0, -- 9460
			w = CHILD_W, -- 9460
			h = CHILD_H, -- 9460
			onGround = true, -- 9460
			facing = 1, -- 9460
			crouch = false, -- 9460
			rollT = 0, -- 9460
			covered = false, -- 9460
			alive = false -- 9460
		} -- 9460
	end -- 9460
	local s = sp[index + 1] -- 9462
	local child = s.h < SOLDIER_H -- 9463
	local ground = room.depth -- 9464
	local depth = ground == nil and 0 or math.max( -- 9465
		ground.min, -- 9465
		math.min(ground.max, s.depth or 0) -- 9465
	) -- 9465
	return { -- 9466
		x = s.x, -- 9467
		y = s.y, -- 9467
		depth = depth, -- 9467
		depthSpeed = 0, -- 9467
		vx = 0, -- 9467
		vy = 0, -- 9467
		w = child and CHILD_W or SOLDIER_W, -- 9468
		h = child and CHILD_H or SOLDIER_H, -- 9469
		onGround = true, -- 9470
		facing = 1, -- 9470
		crouch = false, -- 9470
		rollT = 0, -- 9470
		covered = false, -- 9470
		alive = true -- 9470
	} -- 9470
end -- 9470
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 9475
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 9476
end -- 9475
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 9483
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 9484
end -- 9483
function rayInterval(origin, direction, min, max) -- 9491
	if direction == 0 then -- 9491
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 9493
	end -- 9493
	local a = (min - origin) / direction -- 9495
	local b = (max - origin) / direction -- 9496
	return { -- 9497
		min = math.min(a, b), -- 9497
		max = math.max(a, b) -- 9497
	} -- 9497
end -- 9497
function hitBox(ray, box) -- 9501
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 9502
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 9503
	local enter = math.max(0, x.min, y.min) -- 9504
	local leave = math.min(99999, x.max, y.max) -- 9505
	if box.depth ~= nil then -- 9505
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 9507
		enter = math.max(enter, depth.min) -- 9508
		leave = math.min(leave, depth.max) -- 9509
	end -- 9509
	return leave >= enter and enter or -1 -- 9511
end -- 9511
--- 真 3D 射线与轴对齐包围盒（AABB，游戏坐标系 z = depth）求交；未命中返回 -1。
function ____exports.hitAABB3D(ox, oy, oz, dx, dy, dz, x0, x1, y0, y1, z0, z1) -- 9515
	local ix = rayInterval(ox, dx, x0, x1) -- 9529
	local iy = rayInterval(oy, dy, y0, y1) -- 9530
	local iz = rayInterval(oz, dz, z0, z1) -- 9531
	local enter = math.max(0, ix.min, iy.min, iz.min) -- 9532
	local leave = math.min(99999, ix.max, iy.max, iz.max) -- 9533
	return leave >= enter and enter or -1 -- 9534
end -- 9515
--- 计算角色脚下最近的支撑面高度（从原 fe/renderer/actors.ts 迁入，供 3D 阴影与贴地表现复用）。
function ____exports.supportGroundY(p, a) -- 9538
	local half = a.w / 2 -- 9539
	local ground = 0 -- 9540
	local i = 0 -- 9541
	do -- 9541
		i = 0 -- 9542
		while i < #p.boxes do -- 9542
			do -- 9542
				local b = p.boxes[i + 1] -- 9543
				if b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 9543
					goto __continue1636 -- 9547
				end -- 9547
				if b.y1 <= a.y + 2 and b.y1 > ground then -- 9547
					ground = b.y1 -- 9550
				end -- 9550
			end -- 9550
			::__continue1636:: -- 9550
			i = i + 1 -- 9542
		end -- 9542
	end -- 9542
	return ground -- 9553
end -- 9538
____exports.STEP = STEP -- 43
____exports.GRAVITY = 1000 -- 44
--- 周戍默认体力上限：5 格血（80% 线 = 4 格，允许吃 1 枪失误容错；跌至 <=3 触发独行分流预警）。
____exports.DEFAULT_SOLDIER_MAX_HP = 5 -- 46
--- 门外互动数数总拍数：16 秒 = 960 拍（1–20 声按比例紧凑排布，第 13 声起门后绝对死寂）。
____exports.COUNT_TICKS = 960 -- 48
____exports.GATE_COUNT_END = ____exports.COUNT_TICKS -- 49
--- 北城门死守总拍数：35 秒 = 2100 拍（紧凑 3 波攻防）。
____exports.GATE_HOLD_TICKS = 2100 -- 51
--- 牵手：按住 E 的有效拍数，60 拍/秒 → 0.6 秒。
____exports.GATE_HAND_TICKS = 36 -- 53
--- 80% 门槛：100*hpAtGate >= 80*maxHpAtGate 走男主线（5 格血下 hp>=4 进团圆线）。
____exports.GATE_ROUTE_PERCENT = 80 -- 55
--- 全向 3D 翻滚总时长（秒）与前段真实无敌帧时长（秒）。
____exports.ROLL_TIME = 0.36 -- 57
____exports.ROLL_INVULN_TIME = 0.22 -- 58
--- 敌方高速可见物理弹丸速度（单位/秒，约 12.3 m/s）。
____exports.ENEMY_PROJECTILE_SPEED = 640 -- 60
--- 火药陶瓮默认爆炸波及半径（单位，约 3.17 m）。
____exports.POWDER_KEG_DEFAULT_RADIUS = 165 -- 62
____exports.TOWER_CONFIRM_TICKS = 480 -- 63
local TOWER_REPLY_TICK = 12 -- 64
local TOWER_NAME_TICK = 60 -- 65
local TOWER_REGISTER_TICKS = 180 -- 66
--- 值夜室桌前长按 E 的生效拍数（0.6 秒，与城门牵手同节奏）。
local TOWER_HANDOVER_TICKS = 36 -- 68
--- 跨过门槛的段内 x（门廊 400–490、值夜室 490–700）。
local TOWER_THRESHOLD_X = 500 -- 70
--- P01 黑场听父亲唤「小满」到睁眼落稳：4 秒 = 240 拍。
____exports.PROLOGUE_WAKE_TICKS = 240 -- 74
--- P02 门槛内墙上人影与瓷碗滚到脚边：2 秒 = 120 拍。
____exports.PROLOGUE_SHADOW_TICKS = 120 -- 76
--- 限时逃柜：7.5 秒 = 450 拍；超时退回门口重来，不扣血。
____exports.PROLOGUE_ESCAPE_TICKS = 450 -- 78
--- 入柜后红晕收尽、柜外脚步渐远：0.85 秒 = 51 拍。
____exports.PROLOGUE_HIDE_TICKS = 51 -- 80
--- 序章 P03 柜边递针套特写时长：3.0 秒 = 180 拍（对齐分镜稿与 D01 对白节拍）。
____exports.PROLOGUE_GIVE_TICKS = 180 -- 82
--- 城门 P05 送别嘱咐独立演出时长：约 3.67 秒 = 220 拍（演完再切入 24 秒数到二十，零叠字叠音）。
____exports.GATE_FAREWELL_TICKS = 220 -- 84
--- 小满贴住倒柜左缘（段内 x，柜体从 152 起；玩家半宽 14）即拉门入柜。
____exports.PROLOGUE_CABINET_X = 132 -- 86
--- 16 秒（960 拍）数到二十的节拍映射：1–10 紧凑、11–17 渐缓、18–19 屏息、20 定格。
function ____exports.gateCountAtTick(tick) -- 89
	if tick >= ____exports.GATE_COUNT_END then -- 89
		return 20 -- 90
	end -- 90
	if tick >= 840 then -- 90
		return 19 -- 91
	end -- 91
	if tick >= 720 then -- 91
		return 18 -- 92
	end -- 92
	if tick >= 320 then -- 92
		return 11 + math.floor((tick - 320) * 7 / 400) -- 93
	end -- 93
	return 1 + math.floor(math.max(0, tick) / 32) -- 94
end -- 89
____exports.BOTTLE_FLY_TIME = 0.62 -- 104
CHILD_W = 28 -- 182
CHILD_H = 56 -- 183
local CHILD_CROUCH_H = 34 -- 184
local CHILD_SPEED = 160 -- 185
local CHILD_SLOW = 80 -- 186
local CHILD_JUMP = 320 -- 187
SOLDIER_W = 30 -- 190
SOLDIER_H = 88 -- 191
local SOLDIER_SPEED = 264 -- 192
local ROLL_SPEED = 280 -- 193
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 195
local LEDGE_RISE = 60 -- 196
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 199
____exports.LOGIC_H = 180 -- 200
____exports.UNITS_PER_PX = 2 -- 201
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 203
local CAM_FOLLOW = 9 -- 204
local CAM_LOOK_UP = 46 -- 205
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 208
--- 握把触发半径。
____exports.CART_REACH = 70 -- 210
--- 城门敌兵：35 秒 3 波（0s / 11s / 22s）、举枪预警 39 拍（0.65s）、开火冷却 150 拍、射程 760。
local GATE_WAVE_MARKS = {0, 660, 1320} -- 212
local WARN_TICKS = 39 -- 213
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 215
local CONSUMABLE_CAP = 1 -- 216
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 218
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 220
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 222
local FIRE_COOLDOWN = 150 -- 223
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 225
local ENEMY_RANGE = 760 -- 226
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 228
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 230
--- 3D 战斗道路（宽 3.65m）纵深步速倍率：前后走位灵活、方便翻滚与错位瞄射。
local DEPTH_SPEED_RATIO = 0.72 -- 232
--- 小满线真 3D 四房的纵深移动倍率：在完整 3D 场地中前后走与左右走手感一致，不沿用 2.5D 压扁减速。
local CHILD_3D_DEPTH_SPEED_RATIO = 0.88 -- 234
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 235
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 392
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 393
	if zoom < 1 then -- 393
		zoom = 1 -- 395
	end -- 395
	return { -- 397
		zoom = zoom, -- 398
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 399
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 400
	} -- 400
end -- 392
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 427
	if key == "prologue" or key == "city_night" then -- 427
		return "prologue-wait" -- 431
	end -- 431
	if key == "street" then -- 431
		return "street-run" -- 434
	end -- 434
	if key == "gate" then -- 434
		return "gate-idle" -- 437
	end -- 437
	if key == "gatepath" then -- 437
		return "gatepath-start" -- 440
	end -- 440
	if key == "forest" then -- 440
		return "forest-run" -- 443
	end -- 443
	if key == "tower" then -- 443
		return "tower-wait" -- 446
	end -- 446
	if key == "museum" then -- 446
		return "museum-cabinet" -- 449
	end -- 449
	return "run" -- 451
end -- 427
____exports.Play = __TS__Class() -- 454
local Play = ____exports.Play -- 454
Play.name = "Play" -- 454
function Play.prototype.____constructor(self, room, resume, run) -- 924
	self.enemies = {} -- 459
	self.boxes = {} -- 460
	self.floors = {} -- 461
	self.checkpoint = -1 -- 463
	self.flash = "" -- 465
	self.flashT = 0 -- 466
	self.traceT = 0 -- 469
	self.focusCart = false -- 471
	self.knocks = 0 -- 473
	self.knockT = 0 -- 474
	self.cartAxle = 0 -- 478
	self.cartDocked = false -- 480
	self.gripping = false -- 482
	self.gateOpen = false -- 484
	self.calmConsumed = false -- 486
	self.craftT = 0 -- 488
	self.nextDangerId = 1 -- 490
	self.wantRoom = "" -- 492
	self.carryCartAxle = -1 -- 494
	self.carryCartDocked = false -- 495
	self.checkpointCartAxle = -1 -- 497
	self.hasBottle = false -- 501
	self.bottleLandX = -1 -- 505
	self.bottleLandDepth = 0 -- 506
	self.bottleLandSurface = "brick" -- 507
	self.bottleTargetX = -1 -- 508
	self.bottleTargetY = 0 -- 509
	self.bottleLandT = 0 -- 510
	self.aimHold = 0 -- 512
	self.bottleAimCancelLatch = false -- 514
	self.redCartMemoryT = 0 -- 516
	self.footHintT = 0 -- 518
	self.ditchHinted = false -- 520
	self.forestPath = "" -- 522
	self.waterSeen = false -- 524
	self.scavStallBonus = 0 -- 526
	self.intentGateReunionHold = false -- 528
	self.pendingMuseumIntentTarget = "" -- 530
	self.scavX = 0 -- 532
	self.scavDepth = SCAVENGER_DEPTH -- 533
	self.scavVx = 0 -- 534
	self.scavDepthSpeed = 0 -- 535
	self.scavDir = 1 -- 536
	self.scavState = "patrol" -- 537
	self.scavT = 0 -- 538
	self.scavTargetX = 0 -- 539
	self.scavTargetDepth = SCAVENGER_DEPTH -- 540
	self.partnerNav = createNavState() -- 542
	self.scavNav = createNavState() -- 543
	self.dogNav = createNavState() -- 544
	self.partnerFollowFacing = 1 -- 546
	self.partnerFacingHold = 0 -- 547
	self.passed = false -- 549
	self.childMode = false -- 553
	self.phase = "" -- 555
	self.phaseTick = 0 -- 557
	self.gateTick = 0 -- 559
	self.countTick = 0 -- 561
	self.countArmed = false -- 563
	self.countPrevMove = 0 -- 565
	self.caughtT = 0 -- 567
	self.hp = ____exports.DEFAULT_SOLDIER_MAX_HP -- 569
	self.maxHp = ____exports.DEFAULT_SOLDIER_MAX_HP -- 570
	self.rollDirX = 1 -- 572
	self.rollDirDepth = 0 -- 573
	self.rollInvulnT = 0 -- 574
	self.listeningDoor = false -- 576
	self.behindGateSilent = false -- 578
	self.behindGatePulse = 0 -- 579
	self.kegs = {} -- 581
	self.projectiles = {} -- 583
	self.nextProjectileId = 1 -- 584
	self.gateWoundWarned = false -- 585
	self.museumPlaquesShown = {} -- 586
	self.invulnT = 0 -- 592
	self.partnerStuck = 0 -- 594
	self.partnerLaneIdx = 0 -- 596
	self.partnerLaneHold = 0 -- 597
	self.coveredFlash = 0 -- 599
	self.coverHug = false -- 601
	self.coverNear = false -- 603
	self.coverEntity = "" -- 605
	self.coverBlocking = false -- 607
	self.gateNeedConfirm = false -- 609
	self.gateRestartArmed = true -- 611
	self.bottleAimX = -1 -- 613
	self.bottleAimY = 0 -- 614
	self.bottleAimDepth = 0 -- 615
	self.bottleSurfaceY = -1 -- 619
	self.bottleLandY = 0 -- 621
	self.events = {} -- 623
	self.eventSeq = 0 -- 625
	self.dogX = 0 -- 627
	self.dogDepth = DOG_DEPTH -- 628
	self.dogVx = 0 -- 629
	self.dogDepthSpeed = 0 -- 630
	self.dogDir = 1 -- 631
	self.dogState = "patrol" -- 632
	self.dogT = 0 -- 633
	self.dogTargetX = 0 -- 634
	self.dogTargetDepth = DOG_DEPTH -- 635
	self.inBrushCover = false -- 637
	self.scavSee = 0 -- 639
	self.scavChase = false -- 640
	self.gateSpawned = 0 -- 642
	self.gateFailCount = 0 -- 644
	self.isCampaign = false -- 648
	self.archiveDirty = false -- 656
	self.sessionDirty = false -- 658
	self.restartStory = false -- 660
	self.wellOpen = false -- 662
	self.wellX = 80 -- 664
	self.wellDepth = 56 -- 665
	self.wellTaken = false -- 667
	self.museumReturn = false -- 669
	self.endingLines = {"", ""} -- 671
	self.towerDoorOpen = false -- 673
	self.towerHanded = false -- 674
	self.deskHold = 0 -- 675
	self.towerEndMustRelease = false -- 677
	self.storyDialogEnabled = false -- 679
	self.storyDialogKey = "" -- 680
	self.storyDialogIds = {} -- 681
	self.storyDialogIdx = 0 -- 682
	self.storyDialogElapsed = 0 -- 683
	self.storyDialogJustClosedT = 0 -- 684
	self.storyDialogCompleted = {} -- 685
	self.cityZone = 0 -- 687
	self.northCarryDone = false -- 689
	self.northBenchRestDone = false -- 690
	self.northSegment = 0 -- 691
	self.equippedWeapon = "standard_gun" -- 787
	self.craftBench = { -- 789
		active = false, -- 790
		firstCraftDone = false, -- 791
		justCraftedTimer = 0, -- 792
		inventory = {}, -- 793
		recipes = {}, -- 794
		equippedWeapon = "standard_gun" -- 795
	} -- 795
	self.handledCraftRequests = {} -- 798
	self.benchReach = 48 -- 800
	self.pickups = {} -- 804
	self.rejectedPickupsInReach = {} -- 805
	self.reloadT = 0 -- 807
	self.objectiveDone = false -- 811
	self.hint = "" -- 813
	self.roomStartTick = 0 -- 815
	self.cartHitT = 0 -- 817
	self.cartExposed = false -- 818
	self.storyRoute = "" -- 822
	self.storySettled = false -- 824
	self.hpAtGate = -1 -- 826
	self.maxHpAtGate = -1 -- 827
	self.gatePreviewHp = 0 -- 829
	self.gateCountDoneEmitted = false -- 831
	self.gateBarrierFlashCd = 0 -- 833
	self.handTicks = 0 -- 835
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 837
	self.handArmed = false -- 839
	self.handDone = false -- 841
	self.lineSaid = false -- 842
	self.tied = false -- 844
	self.pathDone = false -- 846
	self.carryOn = false -- 848
	self.escortDone = false -- 850
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 854
	self.escapeRemaining = 0 -- 856
	self.escapeRetryCount = 0 -- 858
	self.introTick = 0 -- 860
	self.reloadOpen = false -- 864
	self.reloadAnswerTicks = 0 -- 866
	self.reloadWorldTicks = 0 -- 868
	self.reloadPath = {RELOAD_START} -- 870
	self.reloadPendingEffect = "" -- 872
	self.reloadTryCount = 0 -- 874
	self.talentModalActive = false -- 877
	self.useEscortDeathSummary = false -- 878
	self.escortFailed = false -- 879
	self.escortFailedTicks = 0 -- 880
	self.escortSummary = nil -- 881
	self.fieldWedgeSeq = 0 -- 889
	self.coyoteT = 0 -- 892
	self.jumpBufT = 0 -- 893
	self.bufferedJumpReleased = false -- 894
	self.playerJumped = false -- 895
	self.jumpCutActive = false -- 896
	self.isPaused = false -- 898
	self.ticks = 0 -- 905
	self.view = {zoom = 1, ox = 0, oy = 0} -- 907
	self.ox = 0 -- 909
	self.aimX = 0 -- 911
	self.aimY = 0 -- 912
	self.viewW = 0 -- 914
	self.viewH = 0 -- 915
	self.ox = room.originX -- 926
	self.room = withOrigin(room) -- 927
	local wr = self.room -- 928
	self.run = run or createRun() -- 929
	self.inventory = self.run.inventory -- 930
	self.archive = self.run.archive -- 931
	local story = self.run.story -- 932
	local savedEq = story.equippedWeapon -- 933
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 933
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 935
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 935
		self.equippedWeapon = savedEq -- 937
	else -- 937
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 939
	end -- 939
	self.isCampaign = wr.campaign ~= nil -- 941
	self.storyDialogEnabled = (wr.key == "city_night" or wr.key == "north_road") and self.run.source ~= "debug" -- 942
	self.wellX = wr.key == "prologue" and 430 or 80 -- 943
	self.wellDepth = wr.key == "prologue" and 0 or 56 -- 944
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 945
	self:buildWorld() -- 946
	self:buildKegs() -- 947
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 950
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 952
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 953
	local soloRoom = wr.key == "museum" -- 955
	if wr.key == "city_night" then -- 955
		self.player = { -- 957
			x = wr.minX + 80, -- 958
			y = 0, -- 958
			depth = 0, -- 958
			depthSpeed = 0, -- 958
			vx = 0, -- 958
			vy = 0, -- 958
			w = SOLDIER_W, -- 959
			h = SOLDIER_H, -- 959
			onGround = true, -- 959
			facing = 1, -- 959
			crouch = false, -- 959
			rollT = 0, -- 959
			covered = false, -- 959
			alive = true -- 959
		} -- 959
		self.partner = { -- 961
			x = wr.minX + 300, -- 962
			y = 0, -- 962
			depth = 0, -- 962
			depthSpeed = 0, -- 962
			vx = 0, -- 962
			vy = 0, -- 962
			w = CHILD_W, -- 963
			h = CHILD_H, -- 963
			onGround = true, -- 963
			facing = 1, -- 963
			crouch = true, -- 963
			rollT = 0, -- 963
			covered = false, -- 963
			alive = true -- 963
		} -- 963
	else -- 963
		local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 966
		local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 967
		self.player = makeActor(wr, playerIdx) -- 968
		self.partner = makeActor(wr, partnerIdx) -- 969
	end -- 969
	self.phase = phaseOf(wr.key) -- 971
	if soloRoom then -- 971
		if self.run.source == "chapter" then -- 971
			self.phase = "museum-cabinet" -- 975
		else -- 975
			local mp = self.archive.museumPhase -- 978
			self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 979
		end -- 979
	end -- 979
	if wr.story ~= nil then -- 979
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 986
	end -- 986
	self.dogDepth = DOG_DEPTH -- 988
	self.dogTargetDepth = DOG_DEPTH -- 989
	self.cam.x = self.player.x -- 990
	self.cam.y = self.player.y + CAM_LOOK_UP -- 991
	self.cartAxle = wr.cart.startX -- 992
	self.escort = __TS__New( -- 993
		Escort, -- 993
		safeAnchorX(wr.marks) -- 993
	) -- 993
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 994
	self.scavDepth = SCAVENGER_DEPTH -- 995
	self.scavTargetDepth = SCAVENGER_DEPTH -- 996
	if self.isCampaign then -- 996
		self:setupCampaign() -- 998
	else -- 998
		self:buildEnemies() -- 1000
		if wr.key == "city_night" then -- 1000
			self:setupCityNightProps() -- 1002
		end -- 1002
	end -- 1002
	if resume ~= nil and resume.checkpoint > 0 then -- 1002
		self.checkpoint = resume.checkpoint -- 1007
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 1007
			self.cartAxle = self.room.cart.endX -- 1009
			self.cartDocked = true -- 1010
			self.player.x = self.ox + 380 -- 1013
			self.player.y = 0 -- 1014
			self.player.vy = 0 -- 1015
			self.player.onGround = true -- 1016
			self.cam.x = self.player.x -- 1017
			self.cam.y = self.player.y + CAM_LOOK_UP -- 1018
		end -- 1018
	end -- 1018
	self:restoreStory() -- 1021
	if wr.key == "tutorial" then -- 1021
		self.tutorialDirector = __TS__New(TutorialDirector) -- 1023
		self.tutorialDirector:init(self) -- 1024
	end -- 1024
end -- 924
function Play.prototype.isPrologueLike(self) -- 693
	return self.room.key == "prologue" or self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 -- 694
end -- 693
function Play.prototype.isCityExplore(self) -- 698
	return self.room.key == "city_night" and self.phase == "city-explore" -- 699
end -- 698
function Play.prototype.isGateLike(self) -- 702
	return self.room.key == "gate" or self.room.key == "city_night" and (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 -- 703
end -- 702
function Play.prototype.isStoryDialogActive(self) -- 707
	return #self.storyDialogIds > 0 and self.storyDialogIdx < #self.storyDialogIds -- 708
end -- 707
function Play.prototype.getCurrentStoryDialogId(self) -- 711
	return self:isStoryDialogActive() and self.storyDialogIds[self.storyDialogIdx + 1] or "" -- 712
end -- 711
function Play.prototype.startStoryDialog(self, seqKey, ids) -- 715
	if self.storyDialogCompleted[seqKey] == true or #ids == 0 then -- 715
		return false -- 717
	end -- 717
	if not self.storyDialogEnabled or self.run.source == "debug" then -- 717
		self.storyDialogCompleted[seqKey] = true -- 720
		return false -- 721
	end -- 721
	self.storyDialogKey = seqKey -- 723
	self.storyDialogIds = __TS__ArraySlice(ids) -- 724
	self.storyDialogIdx = 0 -- 725
	self.storyDialogElapsed = 0 -- 726
	self:emit("storyBeat", {beat = "story_dialog_start", key = seqKey, count = #ids}) -- 727
	return true -- 728
end -- 715
function Play.prototype.advanceStoryDialog(self) -- 731
	if not self:isStoryDialogActive() then -- 731
		return false -- 733
	end -- 733
	if self.storyDialogElapsed < 0.3 then -- 733
		return false -- 736
	end -- 736
	self.storyDialogIdx = self.storyDialogIdx + 1 -- 738
	self.storyDialogElapsed = 0 -- 739
	if self.storyDialogIdx >= #self.storyDialogIds then -- 739
		local doneKey = self.storyDialogKey -- 741
		self.storyDialogCompleted[doneKey] = true -- 742
		self.storyDialogKey = "" -- 743
		self.storyDialogIds = {} -- 744
		self.storyDialogIdx = 0 -- 745
		self.storyDialogJustClosedT = 0.22 -- 746
		self:emit("storyBeat", {beat = "story_dialog_end", key = doneKey}) -- 747
		return true -- 748
	end -- 748
	self:emit("storyBeat", {beat = "story_dialog_next", key = self.storyDialogKey, idx = self.storyDialogIdx}) -- 750
	return true -- 751
end -- 731
function Play.prototype.isNearTowerDoor(self) -- 755
	local ____opt_0 = self.room.story -- 755
	local t = ____opt_0 and ____opt_0.tower -- 756
	if self.room.key ~= "tower" or t == nil then -- 756
		return false -- 758
	end -- 758
	return math.abs(self.player.x - t.doorX) <= 50 and self.player.depth >= -108 and self.player.depth <= 68 -- 760
end -- 755
function Play.prototype.isNearTowerDesk(self) -- 766
	if self.room.key ~= "tower" then -- 766
		return false -- 768
	end -- 768
	local deskX = self.ox + TOWER_DESK.x + TOWER_DESK.w / 2 -- 770
	return math.abs(self.player.x - deskX) <= 105 and math.abs(self.player.depth) <= 92 and self.player.y < 36 -- 771
end -- 766
function Play.prototype.towerEndReady(self) -- 777
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 778
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 779
end -- 777
function Play.prototype.enterTutorialSoldierStep(self, x, partnerX) -- 1029
	if self.childMode then -- 1029
		self:swapToSoldier(x, partnerX) -- 1031
		return -- 1032
	end -- 1032
	self.player.alive = true -- 1034
	self.player.x = self.ox + x -- 1035
	self.player.y = 0 -- 1036
	self.player.depth = 0 -- 1037
	self.player.vx = 0 -- 1038
	self.player.vy = 0 -- 1039
	self.player.onGround = true -- 1040
	self.player.crouch = false -- 1041
	self.player.h = SOLDIER_H -- 1042
	self.player.facing = 1 -- 1043
	self.player.rollT = 0 -- 1044
	self.rollInvulnT = 0 -- 1045
	self.projectiles = {} -- 1046
	self.partner.alive = true -- 1047
	self.partner.x = self.ox + partnerX -- 1048
	self.partner.y = 0 -- 1049
	self.partner.depth = 0 -- 1050
	self.partner.vx = 0 -- 1051
	self.partner.vy = 0 -- 1052
	self.partner.crouch = false -- 1053
	self.partner.h = CHILD_H -- 1054
	resetNavState(self.partnerNav) -- 1055
	self.partnerFollowFacing = self.player.facing -- 1056
	self.partnerFacingHold = 0 -- 1057
	self.cam.x = self.player.x -- 1058
end -- 1029
function Play.prototype.enterTutorialChildStep(self, x) -- 1062
	if not self.childMode then -- 1062
		self:swapToChild(x) -- 1064
		return -- 1065
	end -- 1065
	self.player.alive = true -- 1067
	self.player.x = self.ox + x -- 1068
	self.player.y = 0 -- 1069
	self.player.depth = 0 -- 1070
	self.player.vx = 0 -- 1071
	self.player.vy = 0 -- 1072
	self.player.onGround = true -- 1073
	self.player.crouch = false -- 1074
	self.player.h = CHILD_H -- 1075
	self.player.facing = 1 -- 1076
	self.player.rollT = 0 -- 1077
	self.rollInvulnT = 0 -- 1078
	self.projectiles = {} -- 1079
	self.cam.x = self.player.x -- 1080
end -- 1062
function Play.prototype.spawnTutorialEnemy(self, x, depth, kind) -- 1084
	local ____self_enemies_2 = self.enemies -- 1084
	____self_enemies_2[#____self_enemies_2 + 1] = { -- 1085
		x = self.ox + x, -- 1086
		y = 0, -- 1087
		depth = depth, -- 1088
		w = 26, -- 1089
		h = 84, -- 1090
		alive = true, -- 1091
		hitT = 0, -- 1092
		warnT = 0, -- 1093
		fireCd = kind == "gunner" and 45 or 999999, -- 1094
		kind = kind -- 1095
	} -- 1095
end -- 1084
function Play.prototype.recipeViews(self) -- 1109
	local out = {} -- 1110
	local i = 0 -- 1111
	do -- 1111
		i = 0 -- 1112
		while i < #CRAFT_RECIPES do -- 1112
			local r = CRAFT_RECIPES[i + 1] -- 1113
			local cost = {} -- 1114
			if r.cost.wood ~= nil then -- 1114
				cost.wood = r.cost.wood -- 1116
			end -- 1116
			if r.cost.bell ~= nil then -- 1116
				cost.bell = r.cost.bell -- 1119
			end -- 1119
			out[#out + 1] = { -- 1121
				id = r.id, -- 1122
				name = r.name, -- 1123
				desc = r.desc, -- 1124
				enhancedEffect = r.enhancedEffect, -- 1125
				cost = cost, -- 1126
				crafted = self.run.story.craftedWeapon == r.id -- 1127
			} -- 1127
			i = i + 1 -- 1112
		end -- 1112
	end -- 1112
	if self.archive.artifactOwned then -- 1112
		out[#out + 1] = { -- 1132
			id = ARTIFACT_WEAPON_ID, -- 1133
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 1134
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 1135
			enhancedEffect = "light", -- 1136
			cost = {}, -- 1137
			crafted = true -- 1138
		} -- 1138
	end -- 1138
	return out -- 1141
end -- 1109
function Play.prototype.syncCraftBench(self) -- 1145
	local view = self.craftBench -- 1146
	local inv = self.run.inventory -- 1147
	view.inventory = { -- 1148
		wood = inv.wood, -- 1148
		bell = inv.bell, -- 1148
		scrap = inv.scrap, -- 1148
		wedge = inv.wedge, -- 1148
		ammo = inv.ammo -- 1148
	} -- 1148
	view.recipes = self:recipeViews() -- 1149
	view.equippedWeapon = self.equippedWeapon -- 1150
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 1151
	if view.justCraftedTimer > 0 then -- 1151
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 1153
	end -- 1153
end -- 1145
function Play.prototype.inCraftBenchReach(self) -- 1157
	local x = self.player.x - self.room.minX -- 1158
	if self.craftBench.active or self.player.y >= 60 then -- 1158
		return false -- 1160
	end -- 1160
	if self.room.key == "escort3" then -- 1160
		return x >= 472 and x <= 710 -- 1163
	end -- 1163
	if self.room.key == "north_road" then -- 1163
		return x >= 2472 and x <= 2720 -- 1166
	end -- 1166
	return false -- 1168
end -- 1157
function Play.prototype.openCraftBench(self) -- 1172
	if self.room.key ~= "escort3" and self.room.key ~= "north_road" or self.craftBench.active then -- 1172
		return -- 1174
	end -- 1174
	self.jumpBufT = 0 -- 1176
	self.craftBench.active = true -- 1177
	self.carryOn = false -- 1178
	self.run.story.carry = false -- 1179
	self.player.vx = 0 -- 1180
	self.player.vy = 0 -- 1181
	self.craftBench.justCraftedTimer = 0 -- 1182
	self:syncCraftBench() -- 1183
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 1184
	self:log("开工台") -- 1185
	self:emit( -- 1186
		"benchOpen", -- 1186
		{ -- 1186
			recipes = __TS__ArrayMap( -- 1187
				self.craftBench.recipes, -- 1187
				function(____, r) return r.id end -- 1187
			), -- 1187
			inventory = self.craftBench.inventory, -- 1188
			carry = self.carryOn -- 1189
		} -- 1189
	) -- 1189
end -- 1172
function Play.prototype.closeCraftBench(self) -- 1194
	if not self.craftBench.active then -- 1194
		return -- 1196
	end -- 1196
	self.craftBench.active = false -- 1198
	self.craftBench.justCraftedTimer = 0 -- 1199
	self.carryOn = true -- 1200
	self.run.story.carry = true -- 1201
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 1202
	self:log("离站背起") -- 1203
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 1204
	if self.room.key == "north_road" and self.storyRoute == "soldier" then -- 1204
		self:triggerNorthRoadDraft("north_road_b") -- 1206
	elseif self.room.key == "escort3" and self.storyRoute == "soldier" then -- 1206
		self:triggerDeferredEscort3Draft() -- 1208
	end -- 1208
end -- 1194
function Play.prototype.triggerNorthRoadDraft(self, segKey) -- 1213
	if self.room.key ~= "north_road" or self.storyRoute ~= "soldier" or self.run.finished then -- 1213
		return false -- 1215
	end -- 1215
	local flagKey = "draft_" .. segKey -- 1217
	if self.run.story.segments[flagKey] == true then -- 1217
		return false -- 1219
	end -- 1219
	if self.run.story.talents == nil then -- 1219
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1222
	end -- 1222
	local st = self.run.story.talents -- 1224
	self.run.story.segments[flagKey] = true -- 1225
	st.deferred = true -- 1226
	draftTalentOffers(st, segKey, self.equippedWeapon) -- 1227
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1227
		self.jumpBufT = 0 -- 1229
		self.talentModalActive = true -- 1230
	end -- 1230
	self.sessionDirty = true -- 1232
	return #st.offers > 0 -- 1233
end -- 1213
function Play.prototype.triggerDeferredEscort3Draft(self) -- 1237
	local key = self.room.key -- 1238
	if key == "north_road" then -- 1238
		return self:triggerNorthRoadDraft("north_road_b") -- 1240
	end -- 1240
	if key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 1240
		return false -- 1243
	end -- 1243
	if self.run.story.talents == nil then -- 1243
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1246
	end -- 1246
	local st = self.run.story.talents -- 1248
	if not st.deferred and st.room == key then -- 1248
		return false -- 1250
	end -- 1250
	draftTalentOffers(st, key, self.equippedWeapon) -- 1252
	if self.useEscortDeathSummary and #st.offers > 0 then -- 1252
		self.jumpBufT = 0 -- 1254
		self.talentModalActive = true -- 1255
	end -- 1255
	self.sessionDirty = true -- 1257
	return #st.offers > 0 -- 1258
end -- 1237
function Play.prototype.openTalentDraft(self) -- 1262
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 1262
		self.jumpBufT = 0 -- 1264
		self.talentModalActive = true -- 1265
	end -- 1265
end -- 1262
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 1273
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 1273
		return false -- 1275
	end -- 1275
	local recipe = findRecipe(recipeId) -- 1277
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 1277
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 1279
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 1280
		return false -- 1281
	end -- 1281
	local missing = missingMaterials(self.run.inventory, recipe) -- 1283
	if #missing > 0 then -- 1283
		self:flashSet( -- 1285
			"缺料 · " .. table.concat(missing, " / "), -- 1285
			1.6 -- 1285
		) -- 1285
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 1286
		return false -- 1287
	end -- 1287
	payMaterials(self.run.inventory, recipe) -- 1289
	self.handledCraftRequests[requestId] = true -- 1290
	self.run.story.craftedWeapon = recipe.id -- 1291
	self.run.story.equippedWeapon = recipe.id -- 1292
	self.equippedWeapon = recipe.id -- 1293
	self.sessionDirty = true -- 1294
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 1295
	self.craftBench.firstCraftDone = true -- 1296
	self:syncCraftBench() -- 1297
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 1298
	self:log("改制 " .. recipe.id) -- 1299
	self:emit("benchCraft", { -- 1300
		recipeId = recipe.id, -- 1301
		weapon = recipe.id, -- 1302
		effect = recipe.enhancedEffect, -- 1303
		wood = self.run.inventory.wood, -- 1304
		bell = self.run.inventory.bell -- 1305
	}) -- 1305
	return true -- 1307
end -- 1273
function Play.prototype.equipWeapon(self, weaponId) -- 1311
	local artifactOk = isArtifactWeaponId(weaponId) and self.archive.artifactOwned -- 1312
	local normalizedId = artifactOk and ARTIFACT_WEAPON_ID or weaponId -- 1313
	if normalizedId ~= "standard_gun" and self.run.story.craftedWeapon ~= normalizedId and not artifactOk then -- 1313
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 1315
		return false -- 1316
	end -- 1316
	self.equippedWeapon = normalizedId -- 1318
	self.run.story.equippedWeapon = normalizedId -- 1319
	self.sessionDirty = true -- 1320
	self:syncCraftBench() -- 1321
	self:flashSet( -- 1322
		"已装备 " .. weaponNameOf(normalizedId), -- 1322
		1 -- 1322
	) -- 1322
	self:emit("benchEquip", {weapon = normalizedId}) -- 1323
	return true -- 1324
end -- 1311
function Play.prototype.toggleArtifactWeapon(self) -- 1328
	if not self.archive.artifactOwned or self.childMode then -- 1328
		return false -- 1330
	end -- 1330
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 1330
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 1333
		return self:equipWeapon(fallback) -- 1334
	end -- 1334
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 1336
end -- 1328
function Play.prototype.exportSession(self) -- 1340
	self:syncStory() -- 1341
	local story = self.run.story -- 1342
	local inv = self.run.inventory -- 1343
	local taken = {} -- 1344
	for k in pairs(self.run.taken) do -- 1345
		if self.run.taken[k] == true then -- 1345
			taken[#taken + 1] = k -- 1347
		end -- 1347
	end -- 1347
	local segments = {} -- 1350
	for k in pairs(story.segments) do -- 1351
		if story.segments[k] == true then -- 1351
			segments[#segments + 1] = k -- 1353
		end -- 1353
	end -- 1353
	local props = {} -- 1356
	for k in pairs(self.run.props) do -- 1357
		local st = self.run.props[k] -- 1358
		if st ~= nil then -- 1358
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 1360
		end -- 1360
	end -- 1360
	local talentRanks = {} -- 1369
	if story.talents ~= nil then -- 1369
		local ti = 0 -- 1371
		do -- 1371
			ti = 0 -- 1372
			while ti < #ALL_TALENTS do -- 1372
				local tid = ALL_TALENTS[ti + 1] -- 1373
				local rk = story.talents.ranks[tid] or 0 -- 1374
				if rk > 0 then -- 1374
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 1376
				end -- 1376
				ti = ti + 1 -- 1372
			end -- 1372
		end -- 1372
	end -- 1372
	local ____temp_10 = self.escortFailed and "north_road" or self.room.key -- 1382
	local ____temp_11 = self.escortFailed and 0 or self.checkpoint -- 1383
	local ____self_run_seed_12 = self.run.seed -- 1384
	local ____story_route_13 = story.route -- 1385
	local ____story_hp_14 = story.hp -- 1386
	local ____story_maxHp_15 = story.maxHp -- 1387
	local ____story_hpAtGate_16 = story.hpAtGate -- 1388
	local ____story_maxHpAtGate_17 = story.maxHpAtGate -- 1389
	local ____story_settled_18 = story.settled -- 1390
	local ____self_phase_19 = self.phase -- 1391
	local ____story_countTick_20 = story.countTick -- 1392
	local ____story_phaseTick_21 = story.phaseTick -- 1393
	local ____story_handTicks_22 = story.handTicks -- 1394
	local ____story_handDone_23 = story.handDone -- 1395
	local ____story_lineSaid_24 = story.lineSaid -- 1396
	local ____story_tied_25 = story.tied -- 1397
	local ____story_carry_26 = story.carry -- 1398
	local ____story_escortDone_27 = story.escortDone -- 1399
	local ____story_craftedWeapon_28 = story.craftedWeapon -- 1400
	local ____self_equippedWeapon_29 = self.equippedWeapon -- 1401
	local ____inv_wood_30 = inv.wood -- 1402
	local ____inv_bell_31 = inv.bell -- 1403
	local ____inv_scrap_32 = inv.scrap -- 1404
	local ____inv_wedge_33 = inv.wedge -- 1405
	local ____inv_ammo_34 = inv.ammo -- 1406
	local ____inv_shield_35 = inv.shield -- 1407
	local ____inv_pass_36 = inv.pass -- 1408
	local ____inv_quickbelt_37 = inv.quickbelt -- 1409
	local ____taken_38 = taken -- 1410
	local ____segments_39 = segments -- 1411
	local ____self_cartAxle_40 = self.cartAxle -- 1412
	local ____self_cartDocked_41 = self.cartDocked -- 1413
	local ____self_run_route_42 = self.run.route -- 1414
	local ____self_run_joined_43 = self.run.joined -- 1415
	local ____self_run_c1Latch_44 = self.run.c1Latch -- 1416
	local ____self_run_c2Latch_45 = self.run.c2Latch -- 1417
	local ____temp_46 = story.talents ~= nil and story.talents.randomState or 0 -- 1418
	local ____temp_47 = story.talents ~= nil and story.talents.room or "" -- 1419
	local ____temp_48 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1420
	local ____talentRanks_49 = talentRanks -- 1421
	local ____temp_50 = story.talents ~= nil and story.talents.attempt or 1 -- 1422
	local ____temp_51 = story.talents ~= nil and story.talents.variant or 0 -- 1423
	local ____temp_3 -- 1424
	if story.talents ~= nil then -- 1424
		____temp_3 = story.talents.deferred -- 1424
	else -- 1424
		____temp_3 = false -- 1424
	end -- 1424
	local ____temp_52 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1425
	local ____temp_53 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1426
	local ____temp_54 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1427
	local ____temp_55 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1428
	local ____props_56 = props -- 1429
	local ____table_escortFailed_4 -- 1430
	if self.escortFailed then -- 1430
		____table_escortFailed_4 = nil -- 1430
	else -- 1430
		____table_escortFailed_4 = self.player.x -- 1430
	end -- 1430
	local ____table_escortFailed_5 -- 1431
	if self.escortFailed then -- 1431
		____table_escortFailed_5 = nil -- 1431
	else -- 1431
		____table_escortFailed_5 = self.player.y -- 1431
	end -- 1431
	local ____table_escortFailed_6 -- 1432
	if self.escortFailed then -- 1432
		____table_escortFailed_6 = nil -- 1432
	else -- 1432
		____table_escortFailed_6 = self.player.depth -- 1432
	end -- 1432
	local ____temp_7 -- 1433
	if self.escortFailed or not self.partner.alive then -- 1433
		____temp_7 = nil -- 1433
	else -- 1433
		____temp_7 = self.partner.x -- 1433
	end -- 1433
	local ____temp_8 -- 1434
	if self.escortFailed or not self.partner.alive then -- 1434
		____temp_8 = nil -- 1434
	else -- 1434
		____temp_8 = self.partner.y -- 1434
	end -- 1434
	local ____temp_9 -- 1435
	if self.escortFailed or not self.partner.alive then -- 1435
		____temp_9 = nil -- 1435
	else -- 1435
		____temp_9 = self.partner.depth -- 1435
	end -- 1435
	return { -- 1380
		roomKey = ____temp_10, -- 1382
		checkpoint = ____temp_11, -- 1383
		seed = ____self_run_seed_12, -- 1384
		route = ____story_route_13, -- 1385
		hp = ____story_hp_14, -- 1386
		maxHp = ____story_maxHp_15, -- 1387
		hpAtGate = ____story_hpAtGate_16, -- 1388
		maxHpAtGate = ____story_maxHpAtGate_17, -- 1389
		settled = ____story_settled_18, -- 1390
		phase = ____self_phase_19, -- 1391
		countTick = ____story_countTick_20, -- 1392
		phaseTick = ____story_phaseTick_21, -- 1393
		handTicks = ____story_handTicks_22, -- 1394
		handDone = ____story_handDone_23, -- 1395
		lineSaid = ____story_lineSaid_24, -- 1396
		tied = ____story_tied_25, -- 1397
		carry = ____story_carry_26, -- 1398
		escortDone = ____story_escortDone_27, -- 1399
		craftedWeapon = ____story_craftedWeapon_28, -- 1400
		equippedWeapon = ____self_equippedWeapon_29, -- 1401
		wood = ____inv_wood_30, -- 1402
		bell = ____inv_bell_31, -- 1403
		scrap = ____inv_scrap_32, -- 1404
		wedge = ____inv_wedge_33, -- 1405
		ammo = ____inv_ammo_34, -- 1406
		shield = ____inv_shield_35, -- 1407
		pass = ____inv_pass_36, -- 1408
		quickbelt = ____inv_quickbelt_37, -- 1409
		taken = ____taken_38, -- 1410
		segments = ____segments_39, -- 1411
		cartAxle = ____self_cartAxle_40, -- 1412
		cartDocked = ____self_cartDocked_41, -- 1413
		campaignRoute = ____self_run_route_42, -- 1414
		joined = ____self_run_joined_43, -- 1415
		c1Latch = ____self_run_c1Latch_44, -- 1416
		c2Latch = ____self_run_c2Latch_45, -- 1417
		talentSeed = ____temp_46, -- 1418
		talentRoom = ____temp_47, -- 1419
		talentOffers = ____temp_48, -- 1420
		talentRanks = ____talentRanks_49, -- 1421
		escortAttempt = ____temp_50, -- 1422
		escortVariant = ____temp_51, -- 1423
		talentDeferred = ____temp_3, -- 1424
		talentVitality = ____temp_52, -- 1425
		talentReload = ____temp_53, -- 1426
		talentGuard = ____temp_54, -- 1427
		talentCraft = ____temp_55, -- 1428
		props = ____props_56, -- 1429
		playerX = ____table_escortFailed_4, -- 1430
		playerY = ____table_escortFailed_5, -- 1431
		playerDepth = ____table_escortFailed_6, -- 1432
		partnerX = ____temp_7, -- 1433
		partnerY = ____temp_8, -- 1434
		partnerDepth = ____temp_9, -- 1435
		bracedShieldHp = self.bracedShield ~= nil and self.bracedShield.hp or 0, -- 1436
		gateTick = self.gateTick, -- 1437
		gateEnemies = self.phase == "gate-hold" and __TS__ArrayMap( -- 1438
			self.enemies, -- 1438
			function(____, e) return {x = e.x, alive = e.alive, warnT = e.warnT, fireCd = e.fireCd} end -- 1438
		) or nil, -- 1438
		gateInvuln = self:isGateLike() and self.invulnT or 0, -- 1440
		gateFailCount = self.gateFailCount, -- 1441
		gateNeedConfirm = self.gateNeedConfirm, -- 1442
		hasBottle = self.hasBottle, -- 1443
		villagePassed = self.passed -- 1444
	} -- 1444
end -- 1340
function Play.prototype.getGatePreviewHp(self) -- 1449
	return self.gatePreviewHp -- 1450
end -- 1449
function Play.prototype.isGatePartnerReady(self) -- 1454
	local ____opt_57 = self.room.story -- 1454
	local g = ____opt_57 and ____opt_57.gate -- 1455
	return g ~= nil and self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 1456
end -- 1454
function Play.prototype.isNearGateWinchZone(self, a) -- 1460
	if a == nil then -- 1460
		a = self.player -- 1460
	end -- 1460
	local ____opt_59 = self.room.story -- 1460
	local g = ____opt_59 and ____opt_59.gate -- 1461
	if g == nil then -- 1461
		return false -- 1463
	end -- 1463
	local leftBound = math.max(self.ox + 15, g.winchX - 103) -- 1465
	return a.x >= leftBound and a.x <= g.winchX + 64 and a.y <= 64 -- 1466
end -- 1460
function Play.prototype.isAtGateWinch(self, a) -- 1470
	if a == nil then -- 1470
		a = self.player -- 1470
	end -- 1470
	return self:isNearGateWinchZone(a) and inReachDepth(a.depth) -- 1471
end -- 1470
function Play.prototype.placeActorSafely(self, a, x, y, depth) -- 1475
	local half = a.w / 2 -- 1476
	local road = self.room.depth -- 1477
	a.x = math.max( -- 1478
		self.room.minX + half, -- 1478
		math.min(self.room.maxX - half, x) -- 1478
	) -- 1478
	a.y = math.max(0, y) -- 1479
	a.depth = road == nil and 0 or math.max( -- 1480
		road.min, -- 1480
		math.min(road.max, depth) -- 1480
	) -- 1480
	a.vx = 0 -- 1481
	a.vy = 0 -- 1482
	a.depthSpeed = 0 -- 1483
	do -- 1483
		local i = 0 -- 1484
		while i < #self.floors do -- 1484
			local f = self.floors[i + 1] -- 1485
			if f.y1 > 0 and a.x + half > f.x0 and a.x - half < f.x1 and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) and a.y < f.y1 and f.y1 - a.y <= 3 then -- 1485
				a.y = f.y1 -- 1489
				a.onGround = true -- 1490
			end -- 1490
			i = i + 1 -- 1484
		end -- 1484
	end -- 1484
	if self.room.key == "tower" and a.y < TOWER_DESK.y + TOWER_DESK.h and overlapsDepth(a.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 1484
		local deskL = self.ox + TOWER_DESK.x -- 1496
		local deskR = deskL + TOWER_DESK.w -- 1497
		if a.x + half > deskL and a.x - half < deskR then -- 1497
			a.x = math.max(self.room.minX + half, deskL - half) -- 1499
		end -- 1499
	end -- 1499
	if self.room.key == "village" then -- 1499
		do -- 1499
			local i = 0 -- 1504
			while i < #CULVERT_WALLS do -- 1504
				local w = CULVERT_WALLS[i + 1] -- 1505
				local left = self.ox + w.x -- 1506
				local right = left + w.w -- 1507
				if a.x + half > left and a.x - half < right and a.y < w.y + w.h and overlapsDepth(a.depth, w.depth, ACTOR_DEPTH_HALF) then -- 1507
					a.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 1510
					break -- 1511
				end -- 1511
				i = i + 1 -- 1504
			end -- 1504
		end -- 1504
	end -- 1504
	local function overlapsSolid(cx, cy, ch, cd) -- 1515
		do -- 1515
			local i = 0 -- 1516
			while i < #self.boxes do -- 1516
				do -- 1516
					local b = self.boxes[i + 1] -- 1517
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 1517
						goto __continue128 -- 1519
					end -- 1519
					if cx + half <= b.x0 or cx - half >= b.x1 then -- 1519
						goto __continue128 -- 1522
					end -- 1522
					if cy + ch <= b.y0 + 0.001 or cy >= b.y1 - 0.001 then -- 1522
						goto __continue128 -- 1525
					end -- 1525
					if not overlapsDepth(cd, b.depth, ACTOR_DEPTH_HALF) then -- 1525
						goto __continue128 -- 1528
					end -- 1528
					return b -- 1530
				end -- 1530
				::__continue128:: -- 1530
				i = i + 1 -- 1516
			end -- 1516
		end -- 1516
		return nil -- 1532
	end -- 1515
	local minX = self.room.minX + half -- 1534
	local maxX = self.room.maxX - half -- 1535
	local isChildActor = a.w == CHILD_W -- 1536
	do -- 1536
		local iter = 0 -- 1537
		while iter < 4 do -- 1537
			do -- 1537
				local b = overlapsSolid(a.x, a.y, a.h, a.depth) -- 1538
				if b == nil then -- 1538
					break -- 1540
				end -- 1540
				if isChildActor and b.y0 >= a.y + CHILD_CROUCH_H and not a.crouch then -- 1540
					a.crouch = true -- 1543
					a.h = CHILD_CROUCH_H -- 1544
					goto __continue134 -- 1545
				end -- 1545
				local candidates = {} -- 1547
				local function pushCandidate(cx, cd) -- 1548
					if cx < minX or cx > maxX then -- 1548
						return -- 1549
					end -- 1549
					if road ~= nil and (cd < road.min or cd > road.max) then -- 1549
						return -- 1550
					end -- 1550
					if overlapsSolid(cx, a.y, a.h, cd) ~= nil then -- 1550
						return -- 1551
					end -- 1551
					candidates[#candidates + 1] = { -- 1552
						x = cx, -- 1552
						depth = cd, -- 1552
						cost = math.abs(cx - a.x) + math.abs(cd - a.depth) -- 1552
					} -- 1552
				end -- 1548
				pushCandidate(b.x0 - half, a.depth) -- 1554
				pushCandidate(b.x1 + half, a.depth) -- 1555
				if road ~= nil and b.depth ~= nil then -- 1555
					pushCandidate(a.x, b.depth.min - ACTOR_DEPTH_HALF) -- 1557
					pushCandidate(a.x, b.depth.max + ACTOR_DEPTH_HALF) -- 1558
				end -- 1558
				if #candidates > 0 then -- 1558
					__TS__ArraySort( -- 1561
						candidates, -- 1561
						function(____, u, v) return u.cost - v.cost end -- 1561
					) -- 1561
					a.x = candidates[1].x -- 1562
					a.depth = candidates[1].depth -- 1563
					break -- 1564
				end -- 1564
				local leftX = b.x0 - half -- 1566
				local rightX = b.x1 + half -- 1567
				local canLeft = leftX >= minX -- 1568
				local canRight = rightX <= maxX -- 1569
				if canLeft and (not canRight or math.abs(leftX - a.x) <= math.abs(rightX - a.x)) then -- 1569
					a.x = leftX -- 1571
				elseif canRight then -- 1571
					a.x = rightX -- 1573
				elseif road ~= nil and b.depth ~= nil then -- 1573
					local frontD = b.depth.min - ACTOR_DEPTH_HALF -- 1575
					local backD = b.depth.max + ACTOR_DEPTH_HALF -- 1576
					if frontD >= road.min then -- 1576
						a.depth = frontD -- 1577
					elseif backD <= road.max then -- 1577
						a.depth = backD -- 1578
					else -- 1578
						break -- 1579
					end -- 1579
				else -- 1579
					break -- 1581
				end -- 1581
			end -- 1581
			::__continue134:: -- 1581
			iter = iter + 1 -- 1537
		end -- 1537
	end -- 1537
	local ground = self:groundAt( -- 1584
		a.x, -- 1584
		a.y + 0.5, -- 1584
		half, -- 1584
		a.depth, -- 1584
		0 -- 1584
	) -- 1584
	if a.y <= ground + 0.5 then -- 1584
		a.y = math.max(0, ground) -- 1586
		a.onGround = true -- 1587
	else -- 1587
		a.onGround = false -- 1589
	end -- 1589
end -- 1475
function Play.prototype.restoreBracedShield(self, hp) -- 1594
	if not self.isCampaign or hp <= 0 then -- 1594
		return -- 1596
	end -- 1596
	local p = self.player -- 1598
	local bx = p.x + p.facing * 26 -- 1599
	self.bracedShield = { -- 1600
		x = bx, -- 1600
		y = p.y, -- 1600
		w = 30, -- 1600
		h = 64, -- 1600
		hp = hp -- 1600
	} -- 1600
	local existing = __TS__ArrayFind( -- 1601
		self.boxes, -- 1601
		function(____, b) return b.id == "braced_shield" end -- 1601
	) -- 1601
	if existing ~= nil then -- 1601
		existing.x0 = bx - 15 -- 1603
		existing.x1 = bx + 15 -- 1604
		existing.y0 = p.y -- 1605
		existing.y1 = p.y + 64 -- 1606
		existing.broken = false -- 1607
		existing.hidden = false -- 1608
	else -- 1608
		local ____self_boxes_61 = self.boxes -- 1608
		____self_boxes_61[#____self_boxes_61 + 1] = { -- 1610
			x0 = bx - 15, -- 1611
			x1 = bx + 15, -- 1611
			y0 = p.y, -- 1612
			y1 = p.y + 64, -- 1612
			depth = {min = -46, max = 46}, -- 1612
			label = "架起的残盾", -- 1612
			id = "braced_shield", -- 1612
			soft = true -- 1613
		} -- 1613
	end -- 1613
end -- 1594
function Play.prototype.protectResumeNpcOverlap(self) -- 1619
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 1619
		local s = self.room.scavenger -- 1621
		if math.abs(self.player.x - self.scavX) < 110 then -- 1621
			local dist0 = math.abs(self.player.x - s.x0) -- 1623
			local dist1 = math.abs(self.player.x - s.x1) -- 1624
			self.scavX = dist0 >= dist1 and s.x0 or s.x1 -- 1625
			self.scavDir = dist0 >= dist1 and 1 or -1 -- 1626
			self.scavDepth = SCAVENGER_DEPTH -- 1627
			self.scavTargetDepth = SCAVENGER_DEPTH -- 1628
			self.scavVx = 0 -- 1629
			self.scavDepthSpeed = 0 -- 1630
			self.scavState = "patrol" -- 1631
			self.scavSee = 0 -- 1632
			self.scavChase = false -- 1633
			self.scavT = 0 -- 1634
			resetNavState(self.scavNav) -- 1635
		end -- 1635
	end -- 1635
	local ____temp_64 = self.room.key == "forest" -- 1638
	if ____temp_64 then -- 1638
		local ____opt_62 = self.room.story -- 1638
		____temp_64 = (____opt_62 and ____opt_62.dog) ~= nil -- 1638
	end -- 1638
	if ____temp_64 then -- 1638
		local dog = self.room.story.dog -- 1639
		if math.abs(self.player.x - self.dogX) < 140 then -- 1639
			local dist0 = math.abs(self.player.x - dog.x0) -- 1641
			local dist1 = math.abs(self.player.x - dog.x1) -- 1642
			self.dogX = dist0 >= dist1 and dog.x0 or dog.x1 -- 1643
			self.dogDir = dist0 >= dist1 and 1 or -1 -- 1644
			self.dogDepth = DOG_DEPTH -- 1645
			self.dogTargetDepth = DOG_DEPTH -- 1646
			self.dogVx = 0 -- 1647
			self.dogDepthSpeed = 0 -- 1648
			self.dogState = "patrol" -- 1649
			self.dogT = 0 -- 1650
			resetNavState(self.dogNav) -- 1651
		end -- 1651
	end -- 1651
end -- 1619
function Play.prototype.submitFeIntent(self, intent) -- 1660
	local kind = intent == nil and "" or intent.kind -- 1661
	if kind == "gateReunionHold" then -- 1661
		if not self:isGateLike() or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1661
			return false -- 1664
		end -- 1664
		local holding = intent.holding == true -- 1666
		self.intentGateReunionHold = holding -- 1667
		if not holding and self.phase == "gate-wait" then -- 1667
			if self.handTicks > 0 then -- 1667
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1670
			end -- 1670
			self.handTicks = 0 -- 1672
			self.handArmed = true -- 1673
		end -- 1673
		return true -- 1675
	end -- 1675
	if kind == "reloadOpen" then -- 1675
		local camp = self.room.campaign -- 1678
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1678
			return false -- 1680
		end -- 1680
		self:beginReload() -- 1682
		return self.reloadOpen -- 1683
	end -- 1683
	if kind == "reloadPathPreview" then -- 1683
		local path = intent.path -- 1686
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1687
	end -- 1687
	if kind == "reloadTapNode" then -- 1687
		local node = intent.node -- 1690
		if type(node) == "number" then -- 1690
			self:reloadTapNode(node) -- 1692
			return true -- 1693
		end -- 1693
		return false -- 1695
	end -- 1695
	if kind == "reloadPathCommit" then -- 1695
		local path = intent.path -- 1698
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1698
			local list = path -- 1700
			local i = 0 -- 1701
			do -- 1701
				i = 0 -- 1702
				while i < #list do -- 1702
					do -- 1702
						if i == 0 and list[i + 1] == RELOAD_START then -- 1702
							goto __continue176 -- 1704
						end -- 1704
						self:reloadTapNode(list[i + 1]) -- 1706
					end -- 1706
					::__continue176:: -- 1706
					i = i + 1 -- 1702
				end -- 1702
			end -- 1702
			return true -- 1708
		end -- 1708
		return false -- 1710
	end -- 1710
	if kind == "reloadCancel" then -- 1710
		self:closeReloadPuzzle() -- 1713
		return true -- 1714
	end -- 1714
	if kind == "reloadUseAmmo" then -- 1714
		return self:useAmmoPack() -- 1717
	end -- 1717
	if kind == "craftSubmit" then -- 1717
		local recipeId = intent.recipeId -- 1720
		local requestId = intent.requestId -- 1721
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1721
			return self:craftAtBench(recipeId, requestId) -- 1723
		end -- 1723
		return false -- 1725
	end -- 1725
	if kind == "craftEquip" then -- 1725
		local weaponId = intent.weaponId -- 1728
		if type(weaponId) == "string" then -- 1728
			return self:equipWeapon(weaponId) -- 1730
		end -- 1730
		return false -- 1732
	end -- 1732
	if kind == "craftClose" then -- 1732
		self:closeCraftBench() -- 1735
		return true -- 1736
	end -- 1736
	if kind == "chooseTalent" then -- 1736
		local slot = intent.slot -- 1739
		if type(slot) == "number" then -- 1739
			return self:chooseTalent(slot) -- 1741
		end -- 1741
		return false -- 1743
	end -- 1743
	if kind == "wellPick" then -- 1743
		return self:pickWell() -- 1746
	end -- 1746
	if kind == "museumInteract" then -- 1746
		local target = type(intent.target) == "string" and intent.target or "" -- 1749
		if target == "well_pickup" or target == "well" then -- 1749
			return self:pickWell() -- 1751
		end -- 1751
		if self.room.key ~= "museum" then -- 1751
			return false -- 1754
		end -- 1754
		return self:triggerMuseumIntent(target) -- 1756
	end -- 1756
	return false -- 1758
end -- 1660
function Play.prototype.triggerMuseumIntent(self, target) -- 1762
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1763
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1766
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1767
	if self.phase == "museum-cabinet" then -- 1767
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1767
			self.pendingMuseumIntentTarget = "cabinet" -- 1770
			return true -- 1771
		end -- 1771
	end -- 1771
	if self.phase == "museum-hall" then -- 1771
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1771
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1776
			return true -- 1777
		end -- 1777
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1777
			self.pendingMuseumIntentTarget = "hall" -- 1780
			return true -- 1781
		end -- 1781
	end -- 1781
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1781
		self.pendingMuseumIntentTarget = "lamp" -- 1787
		return true -- 1788
	end -- 1788
	if self.phase == "museum-return" then -- 1788
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1788
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1793
			return true -- 1794
		end -- 1794
	end -- 1794
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1794
		self.pendingMuseumIntentTarget = "done" -- 1798
		return true -- 1799
	end -- 1799
	return false -- 1801
end -- 1762
function Play.prototype.captureCheckpoint(self, id) -- 1805
	local inv = self.run.inventory -- 1806
	self.checkpointSnap = { -- 1807
		id = id, -- 1808
		wood = inv.wood, -- 1809
		bell = inv.bell, -- 1810
		scrap = inv.scrap, -- 1811
		wedge = inv.wedge, -- 1812
		ammo = inv.ammo, -- 1813
		shield = inv.shield, -- 1814
		pass = inv.pass, -- 1815
		quickbelt = inv.quickbelt, -- 1816
		crafted = self.run.story.craftedWeapon, -- 1817
		equipped = self.equippedWeapon, -- 1818
		carry = self.carryOn -- 1819
	} -- 1819
	self.run.story.cp = self.checkpointSnap -- 1821
end -- 1805
function Play.prototype.applyCheckpointSnap(self, id) -- 1825
	local snap = self.run.story.cp -- 1826
	if snap == nil or snap.id ~= id then -- 1826
		return false -- 1828
	end -- 1828
	self.checkpointSnap = snap -- 1830
	local inv = self.run.inventory -- 1831
	inv.wood = snap.wood -- 1832
	inv.bell = snap.bell -- 1833
	inv.scrap = snap.scrap -- 1834
	inv.wedge = snap.wedge -- 1835
	inv.ammo = snap.ammo -- 1836
	inv.shield = snap.shield -- 1837
	inv.pass = snap.pass -- 1838
	inv.quickbelt = snap.quickbelt -- 1839
	self.run.story.craftedWeapon = snap.crafted -- 1840
	self.equippedWeapon = snap.equipped -- 1841
	self.run.story.equippedWeapon = snap.equipped -- 1842
	self.carryOn = snap.carry -- 1843
	self.run.story.carry = snap.carry -- 1844
	self.craftBench.active = false -- 1845
	self:syncCraftBench() -- 1846
	return true -- 1847
end -- 1825
function Play.prototype.restoreStory(self) -- 1850
	local story = self.run.story -- 1851
	if story == nil then -- 1851
		return -- 1853
	end -- 1853
	if story.maxHp > 0 then -- 1853
		if story.maxHp == 3 then -- 1853
			local scaledHp = story.hp >= 3 and ____exports.DEFAULT_SOLDIER_MAX_HP or math.max( -- 1858
				1, -- 1860
				math.min( -- 1860
					____exports.DEFAULT_SOLDIER_MAX_HP - 2, -- 1860
					math.floor(story.hp * ____exports.DEFAULT_SOLDIER_MAX_HP / 3) -- 1860
				) -- 1860
			) -- 1860
			self.maxHp = ____exports.DEFAULT_SOLDIER_MAX_HP -- 1861
			self.hp = scaledHp -- 1862
			story.maxHp = self.maxHp -- 1863
			story.hp = self.hp -- 1864
			if story.maxHpAtGate == 3 and story.hpAtGate >= 0 then -- 1864
				story.maxHpAtGate = ____exports.DEFAULT_SOLDIER_MAX_HP -- 1866
				story.hpAtGate = story.hpAtGate >= 3 and ____exports.DEFAULT_SOLDIER_MAX_HP or math.max( -- 1867
					1, -- 1869
					math.min( -- 1869
						____exports.DEFAULT_SOLDIER_MAX_HP - 2, -- 1869
						math.floor(story.hpAtGate * ____exports.DEFAULT_SOLDIER_MAX_HP / 3) -- 1869
					) -- 1869
				) -- 1869
			end -- 1869
		else -- 1869
			self.maxHp = story.maxHp -- 1872
			self.hp = math.max( -- 1873
				1, -- 1873
				math.min(story.hp, story.maxHp) -- 1873
			) -- 1873
		end -- 1873
	end -- 1873
	if self.run.source == "chapter" and (self.room.key == "gate" or self.room.key == "city_night") and story.hp > 0 and story.hp < story.maxHp then -- 1873
		self.gatePreviewHp = math.min(story.hp, self.maxHp) -- 1877
	end -- 1877
	self.storyRoute = story.route -- 1879
	self.storySettled = story.settled -- 1880
	self.hpAtGate = story.hpAtGate -- 1881
	self.maxHpAtGate = story.maxHpAtGate -- 1882
	self.handDone = story.handDone -- 1883
	self.lineSaid = story.lineSaid -- 1884
	self.tied = story.handDone -- 1885
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1886
	self.museumReturn = story.museumReturn -- 1887
	story.museumReturn = false -- 1888
	self.escortDone = story.escortDone -- 1889
	self:syncCraftBench() -- 1890
	if self.room.key == "outside" and story.segments.outside_cart == true then -- 1890
		self.cartAxle = self.room.cart.endX -- 1892
		self.cartDocked = true -- 1893
	end -- 1893
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1895
	self.waterSeen = story.segments.water_lantern == true -- 1897
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1897
		self:applyCheckpointSnap(self.checkpoint) -- 1900
	end -- 1900
	if self.room.key == "gatepath" and self.carryOn then -- 1900
		self.phase = "gatepath-carry" -- 1904
		self.pathDone = true -- 1905
		self.phaseTick = story.phase == self.phase and story.phaseTick or 0 -- 1906
	end -- 1906
	if self.room.key == "tower" and story.route == "soldier" then -- 1906
		self.carryOn = false -- 1910
		self.run.story.carry = false -- 1911
		self.player.w = SOLDIER_W -- 1912
		self.player.h = SOLDIER_H -- 1913
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1914
		self.partner = { -- 1915
			x = math.max(self.ox + 408, self.player.x - 24), -- 1916
			y = 0, -- 1917
			depth = 0, -- 1918
			depthSpeed = 0, -- 1919
			vx = 0, -- 1920
			vy = 0, -- 1921
			w = CHILD_W, -- 1922
			h = CHILD_H, -- 1923
			onGround = true, -- 1924
			facing = 1, -- 1925
			crouch = false, -- 1926
			rollT = 0, -- 1927
			covered = false, -- 1928
			alive = true -- 1929
		} -- 1929
	end -- 1929
	if self.room.key == "tower" then -- 1929
		if story.segments.tower_door == true then -- 1929
			self:openTowerDoor() -- 1935
		end -- 1935
		self.towerHanded = story.segments.tower_handover == true -- 1937
		self.deskHold = 0 -- 1938
		if story.phase == "tower-knock" or story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1938
			self.phase = story.phase -- 1940
			self.phaseTick = story.phaseTick -- 1941
			if story.phase == "tower-knock" then -- 1941
				self.knocks = self.phaseTick >= TOWER_REPLY_TICK and 2 or 1 -- 1943
			elseif story.phase == "tower-given" and self.phaseTick >= TOWER_NAME_TICK then -- 1943
				self:writeTowerNames() -- 1945
			end -- 1945
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1945
				self.player.x = self.ox + TOWER_DESK.x - self.player.w / 2 -- 1948
				self.player.y = 0 -- 1949
				if story.route == "soldier" and self.partner.alive then -- 1949
					self.partner.x = self.player.x - 28 -- 1951
					self.partner.y = 0 -- 1952
					self.partner.facing = 1 -- 1953
				end -- 1953
			end -- 1953
		end -- 1953
	end -- 1953
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 1953
		local ph = story.phase -- 1960
		if self.room.key == "city_night" and ph == "city-explore" then -- 1960
			self.phase = "city-explore" -- 1962
			self.run.joined = true -- 1963
			self.partner.crouch = false -- 1964
			self.partner.h = CHILD_H -- 1965
			self.partner.alive = true -- 1966
			return -- 1967
		end -- 1967
		if ph == "prologue-wait" or ph == "prologue-give" or ph == "prologue-follow" then -- 1967
			self.phase = ph -- 1970
			self.phaseTick = story.phaseTick -- 1971
			self.player.x = self.ox + (ph == "prologue-follow" and 620 or 268) -- 1973
			self.player.y = 0 -- 1974
			self.player.depth = 0 -- 1975
			self.player.vx = 0 -- 1976
			self.partner.x = self.ox + (ph == "prologue-follow" and 580 or 300) -- 1978
			self.partner.y = 0 -- 1979
			self.partner.depth = 0 -- 1980
			self.partner.vx = 0 -- 1981
			self.partner.alive = true -- 1982
			if ph == "prologue-follow" then -- 1982
				self.partner.crouch = false -- 1984
				self.partner.h = CHILD_H -- 1985
			else -- 1985
				self.partner.crouch = true -- 1987
				self.partner.h = CHILD_CROUCH_H -- 1988
			end -- 1988
			self.cam.x = self.player.x -- 1990
			return -- 1991
		end -- 1991
		if self.room.key == "prologue" or (string.find(ph, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1991
			return -- 1994
		end -- 1994
	end -- 1994
	if self.room.key ~= "gate" and self.room.key ~= "city_night" then -- 1994
		return -- 1998
	end -- 1998
	local ____temp_65 -- 2000
	if self.room.story == nil then -- 2000
		____temp_65 = nil -- 2000
	else -- 2000
		____temp_65 = self.room.story.gate -- 2000
	end -- 2000
	local g = ____temp_65 -- 2000
	if g == nil then -- 2000
		return -- 2002
	end -- 2002
	if story.phase == "gate-send" then -- 2002
		self.phase = "gate-send" -- 2006
		self.gateTick = g.holdTicks -- 2007
		self.gateSpawned = #GATE_WAVE_MARKS -- 2008
		self.enemies = {} -- 2009
		self.player.x = self.ox + g.doorX - 40 -- 2010
		self.player.y = 0 -- 2011
		self.player.depth = 0 -- 2012
		self.player.vx = 0 -- 2013
		self.player.vy = 0 -- 2014
		self.player.onGround = true -- 2015
		self.partner.x = self.ox + g.waitX -- 2016
		self.partner.y = 0 -- 2017
		self.partner.depth = 0 -- 2018
		self.partner.alive = true -- 2019
		self.cam.x = self.player.x -- 2020
		self.handTicks = 0 -- 2021
		self.handArmed = false -- 2022
		self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2023
		return -- 2024
	end -- 2024
	if not story.settled then -- 2024
		return -- 2027
	end -- 2027
	self.gateTick = g.holdTicks -- 2030
	self.gateSpawned = #GATE_WAVE_MARKS -- 2031
	self.enemies = {} -- 2032
	if story.phase == "gate-farewell" or story.phase == "gate-count" or story.phase == "gate-walk" then -- 2032
		self.phase = story.phase == "gate-farewell" and "gate-count" or story.phase -- 2034
		self.countTick = story.phase == "gate-farewell" and 0 or math.max(story.countTick, 0) -- 2035
		self.gateCountDoneEmitted = self.phase == "gate-walk" or self.phase == "gate-count" and self.storyRoute == "child" and self.countTick >= ____exports.GATE_COUNT_END -- 2036
		self:swapToChild(g.doorX + 30) -- 2037
		self.countPrevMove = 0 -- 2038
		self.countArmed = false -- 2039
		return -- 2040
	end -- 2040
	if story.phase == "gate-wait" or story.phase == "gate-hand" then -- 2040
		self.phase = story.phase -- 2043
		self.countTick = ____exports.GATE_COUNT_END -- 2044
		self.gateCountDoneEmitted = true -- 2045
		self.phaseTick = story.phaseTick -- 2046
		self:swapToChild(g.doorX + 30) -- 2047
		self.handTicks = story.handDone and ____exports.GATE_HAND_TICKS or math.max( -- 2048
			0, -- 2048
			math.min(____exports.GATE_HAND_TICKS, story.handTicks) -- 2048
		) -- 2048
		self.handArmed = false -- 2049
	end -- 2049
end -- 1850
function Play.prototype.buildWorld(self) -- 2054
	local room = self.room -- 2055
	self.boxes = {} -- 2056
	self.floors = {} -- 2057
	local i = 0 -- 2058
	do -- 2058
		i = 0 -- 2059
		while i < #room.floors do -- 2059
			local f = room.floors[i + 1] -- 2060
			local ____self_floors_71 = self.floors -- 2061
			local ____f_x0_67 = f.x0 -- 2062
			local ____f_x1_68 = f.x1 -- 2062
			local ____f_y_69 = f.y -- 2062
			local ____f_y_70 = f.y -- 2062
			local ____temp_66 -- 2063
			if room.depth == nil then -- 2063
				____temp_66 = nil -- 2063
			else -- 2063
				____temp_66 = f.depth -- 2063
			end -- 2063
			____self_floors_71[#____self_floors_71 + 1] = { -- 2061
				x0 = ____f_x0_67, -- 2062
				x1 = ____f_x1_68, -- 2062
				y0 = ____f_y_69, -- 2062
				y1 = ____f_y_70, -- 2062
				depth = ____temp_66 -- 2063
			} -- 2063
			i = i + 1 -- 2059
		end -- 2059
	end -- 2059
	do -- 2059
		i = 0 -- 2066
		while i < #room.solids do -- 2066
			local s = room.solids[i + 1] -- 2067
			if not s.decorative then -- 2067
				local ____self_boxes_83 = self.boxes -- 2073
				local ____s_x_74 = s.x -- 2074
				local ____temp_75 = s.x + s.w -- 2074
				local ____s_y_76 = s.y -- 2074
				local ____temp_77 = s.y + s.h -- 2074
				local ____temp_72 -- 2075
				if room.depth == nil then -- 2075
					____temp_72 = nil -- 2075
				else -- 2075
					____temp_72 = s.depth -- 2075
				end -- 2075
				local ____temp_78 = s.passable == true -- 2076
				local ____s_label_79 = s.label -- 2076
				local ____s_id_80 = s.id -- 2077
				local ____temp_81 = s.soft == true -- 2077
				local ____temp_82 = s.hidden == true -- 2077
				local ____temp_73 -- 2078
				if s.breakable == nil then -- 2078
					____temp_73 = nil -- 2078
				else -- 2078
					____temp_73 = __TS__ObjectAssign({}, s.breakable) -- 2078
				end -- 2078
				____self_boxes_83[#____self_boxes_83 + 1] = { -- 2073
					x0 = ____s_x_74, -- 2074
					x1 = ____temp_75, -- 2074
					y0 = ____s_y_76, -- 2074
					y1 = ____temp_77, -- 2074
					depth = ____temp_72, -- 2075
					passable = ____temp_78, -- 2076
					label = ____s_label_79, -- 2076
					id = ____s_id_80, -- 2077
					soft = ____temp_81, -- 2077
					hidden = ____temp_82, -- 2077
					breakable = ____temp_73, -- 2078
					interact = s.interact -- 2079
				} -- 2079
			end -- 2079
			i = i + 1 -- 2066
		end -- 2066
	end -- 2066
	local arch = room.arch -- 2083
	if arch.h > 0 then -- 2083
		local bottom = arch.y + arch.h -- 2085
		local ____self_boxes_88 = self.boxes -- 2086
		local ____arch_x0_85 = arch.x0 -- 2087
		local ____arch_x1_86 = arch.x1 -- 2087
		local ____temp_87 = bottom + (arch.thickness or 1) -- 2087
		local ____temp_84 -- 2088
		if room.depth == nil then -- 2088
			____temp_84 = nil -- 2088
		else -- 2088
			____temp_84 = arch.depth or room.depth -- 2088
		end -- 2088
		____self_boxes_88[#____self_boxes_88 + 1] = { -- 2086
			x0 = ____arch_x0_85, -- 2087
			x1 = ____arch_x1_86, -- 2087
			y0 = bottom, -- 2087
			y1 = ____temp_87, -- 2087
			depth = ____temp_84, -- 2088
			label = arch.label -- 2089
		} -- 2089
	end -- 2089
	do -- 2089
		i = 0 -- 2092
		while i < #room.stairs do -- 2092
			local st = room.stairs[i + 1] -- 2093
			local n = st.steps + 1 -- 2094
			local stepW = (st.x1 - st.x0) / n -- 2095
			local k = 0 -- 2096
			do -- 2096
				k = 0 -- 2097
				while k < n do -- 2097
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 2098
					local x0 = st.x0 + stepW * k -- 2099
					local ____self_boxes_92 = self.boxes -- 2102
					local ____temp_90 = x0 + stepW -- 2103
					local ____temp_91 = -8 -- 2103
					local ____temp_89 -- 2104
					if room.depth == nil then -- 2104
						____temp_89 = nil -- 2104
					else -- 2104
						____temp_89 = st.depth -- 2104
					end -- 2104
					____self_boxes_92[#____self_boxes_92 + 1] = { -- 2102
						x0 = x0, -- 2103
						x1 = ____temp_90, -- 2103
						y0 = ____temp_91, -- 2103
						y1 = y, -- 2103
						depth = ____temp_89, -- 2104
						passable = true, -- 2105
						crouchStep = st.crouchStep -- 2105
					} -- 2105
					k = k + 1 -- 2097
				end -- 2097
			end -- 2097
			i = i + 1 -- 2092
		end -- 2092
	end -- 2092
end -- 2054
function Play.prototype.setupCampaign(self) -- 2115
	local wr = self.room -- 2116
	local c = wr.campaign -- 2117
	if c == nil then -- 2117
		return -- 2119
	end -- 2119
	self.roomStartTick = self.run.ticks -- 2121
	self.objectiveDone = c.goal == "raise_latch" and self.run.c1Latch -- 2122
	if wr.key == "s1-crossroad" or wr.key == "s3-archway" or wr.key == "north_road" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 2122
		self.run.joined = true -- 2127
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 2127
		local ____self_run_97 = self.run -- 2130
		local ____temp_96 -- 2130
		if wr.key == "s2-drygoods" then -- 2130
			local ____temp_95 = self.run.route ~= "drygoods" -- 2131
			if not ____temp_95 then -- 2131
				local ____opt_93 = self.run.props.s2_board -- 2131
				____temp_95 = (____opt_93 and ____opt_93.broken) == true -- 2131
			end -- 2131
			____temp_96 = ____temp_95 -- 2131
		else -- 2131
			____temp_96 = wr.key == "c1-yard" and self.run.c1Latch -- 2132
		end -- 2132
		____self_run_97.joined = ____temp_96 -- 2130
	end -- 2130
	local x = wr.minX + 60 -- 2134
	local y = 0 -- 2135
	local depth = 0 -- 2136
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 2136
		x = wr.minX + 210 -- 2138
		depth = -32 -- 2139
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 2139
		x = wr.minX + 40 -- 2141
		y = 32 -- 2142
		depth = 32 -- 2143
	end -- 2143
	self.player = { -- 2145
		x = x, -- 2146
		y = y, -- 2146
		depth = depth, -- 2146
		depthSpeed = 0, -- 2146
		vx = 0, -- 2146
		vy = 0, -- 2146
		w = SOLDIER_W, -- 2147
		h = SOLDIER_H, -- 2147
		onGround = y <= 0, -- 2147
		facing = 1, -- 2147
		crouch = false, -- 2147
		rollT = 0, -- 2147
		covered = false, -- 2147
		alive = true -- 2147
	} -- 2147
	resetNavState(self.partnerNav) -- 2149
	self.coyoteT = 0 -- 2150
	self.jumpBufT = 0 -- 2151
	self.playerJumped = false -- 2152
	self.jumpCutActive = false -- 2153
	self.partner = { -- 2154
		x = x + 60, -- 2155
		y = y, -- 2155
		depth = depth, -- 2155
		depthSpeed = 0, -- 2155
		vx = 0, -- 2155
		vy = 0, -- 2155
		w = CHILD_W, -- 2156
		h = CHILD_H, -- 2156
		onGround = y <= 0, -- 2156
		facing = 1, -- 2156
		crouch = false, -- 2156
		rollT = 0, -- 2156
		covered = false, -- 2156
		alive = true -- 2156
	} -- 2156
	self.cam.x = x -- 2158
	self.cam.y = y + CAM_LOOK_UP -- 2159
	self.phase = "run" -- 2160
	self.hp = self.maxHp -- 2161
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 2161
		if self.run.story.talents == nil then -- 2161
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 2164
		end -- 2164
		local st = self.run.story.talents -- 2166
		local variants = ESCORT_VARIANTS[wr.key] -- 2167
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 2167
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 2169
		else -- 2169
			st.variant = 0 -- 2171
		end -- 2171
		if wr.key == "north_road" then -- 2171
			local segAVariants = ESCORT_VARIANTS.north_road_a -- 2175
			if self.run.source ~= "debug" and segAVariants ~= nil and #segAVariants > 0 then -- 2175
				st.variant = pickEscortVariant(self.run.seed, st.attempt, "north_road_a", #segAVariants) -- 2177
			else -- 2177
				st.variant = 0 -- 2179
			end -- 2179
			if (string.find(st.room, "north_road", nil, true) or 0) - 1 ~= 0 then -- 2179
				st.room = "north_road" -- 2182
				st.deferred = true -- 2183
				st.offers = {} -- 2184
			end -- 2184
		elseif wr.key == "escort3" then -- 2184
			if st.room ~= wr.key then -- 2184
				st.room = wr.key -- 2188
				st.deferred = true -- 2189
				st.offers = {} -- 2190
			end -- 2190
		else -- 2190
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 2193
		end -- 2193
	end -- 2193
	self:buildEnemies() -- 2196
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2197
	local i = 0 -- 2198
	do -- 2198
		i = 0 -- 2199
		while i < #self.boxes do -- 2199
			do -- 2199
				local b = self.boxes[i + 1] -- 2200
				if b.id == nil then -- 2200
					goto __continue263 -- 2202
				end -- 2202
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2202
					b.broken = true -- 2206
					goto __continue263 -- 2207
				end -- 2207
				local st = self.run.props[b.id] -- 2209
				if st ~= nil then -- 2209
					b.broken = st.broken -- 2211
					local ____temp_98 -- 2212
					if b.breakable == nil then -- 2212
						____temp_98 = nil -- 2212
					else -- 2212
						____temp_98 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2212
					end -- 2212
					b.breakable = ____temp_98 -- 2212
					b.hidden = b.hidden == true and st.revealed ~= true -- 2213
					if b.hidden then -- 2213
						b.broken = true -- 2215
					end -- 2215
				elseif b.hidden == true then -- 2215
					b.broken = true -- 2219
				end -- 2219
			end -- 2219
			::__continue263:: -- 2219
			i = i + 1 -- 2199
		end -- 2199
	end -- 2199
	if wr.cart.bodyW > 0 then -- 2199
		self.cartAxle = wr.cart.startX -- 2223
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2223
			self.cartAxle = wr.cart.endX -- 2225
			self.cartDocked = true -- 2226
		end -- 2226
	end -- 2226
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 2229
end -- 2115
function Play.prototype.log(self, line) -- 2232
	local ____self_run_log_99 = self.run.log -- 2232
	____self_run_log_99[#____self_run_log_99 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 2233
	if #self.run.log > 120 then -- 2233
		table.remove(self.run.log, 1) -- 2235
	end -- 2235
end -- 2232
function Play.prototype.setupCityNightProps(self) -- 2240
	local wr = self.room -- 2241
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 2242
	local i = 0 -- 2243
	do -- 2243
		i = 0 -- 2244
		while i < #self.boxes do -- 2244
			do -- 2244
				local b = self.boxes[i + 1] -- 2245
				if b.id == nil then -- 2245
					goto __continue275 -- 2247
				end -- 2247
				if self.run.c1Latch and (b.id == "c1_door" or b.id == "c1_latch") then -- 2247
					b.broken = true -- 2250
					goto __continue275 -- 2251
				end -- 2251
				if self.run.c2Latch and (b.id == "c2_gate_door" or b.id == "c2_latch") then -- 2251
					b.broken = true -- 2254
					goto __continue275 -- 2255
				end -- 2255
				local st = self.run.props[b.id] -- 2257
				if st ~= nil then -- 2257
					b.broken = st.broken -- 2259
					local ____temp_100 -- 2260
					if b.breakable == nil then -- 2260
						____temp_100 = nil -- 2260
					else -- 2260
						____temp_100 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 2260
					end -- 2260
					b.breakable = ____temp_100 -- 2260
					b.hidden = b.hidden == true and st.revealed ~= true -- 2261
					if b.hidden then -- 2261
						b.broken = true -- 2263
					end -- 2263
				elseif b.hidden == true then -- 2263
					b.broken = true -- 2266
				end -- 2266
			end -- 2266
			::__continue275:: -- 2266
			i = i + 1 -- 2244
		end -- 2244
	end -- 2244
	if wr.cart.bodyW > 0 then -- 2244
		self.cartAxle = wr.cart.startX -- 2270
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 2270
			self.cartAxle = wr.cart.endX -- 2272
			self.cartDocked = true -- 2273
		end -- 2273
	end -- 2273
end -- 2240
function Play.prototype.applyCityNightZone(self, zoneIdx) -- 2279
	if self.room.key ~= "city_night" then -- 2279
		return -- 2281
	end -- 2281
	self.cityZone = math.max( -- 2283
		0, -- 2283
		math.min(3, zoneIdx) -- 2283
	) -- 2283
	self.childMode = false -- 2284
	self.player.w = SOLDIER_W -- 2285
	self.player.h = SOLDIER_H -- 2286
	self.partner.alive = true -- 2287
	self.partner.crouch = false -- 2288
	self.partner.h = CHILD_H -- 2289
	if self.cityZone == 0 then -- 2289
		self.phase = "prologue-wait" -- 2291
		self:placeActorSafely(self.player, 268, 0, 0) -- 2292
		self:placeActorSafely(self.partner, 300, 0, 0) -- 2293
		self.partner.crouch = true -- 2294
		self.partner.h = CHILD_CROUCH_H -- 2295
	elseif self.cityZone == 1 then -- 2295
		self.phase = "city-explore" -- 2297
		self.run.joined = true -- 2298
		self.checkpoint = 980 -- 2299
		self:placeActorSafely(self.player, 990, 0, 0) -- 2300
		self:placeActorSafely(self.partner, 945, 0, 0) -- 2301
	elseif self.cityZone == 2 then -- 2301
		self.phase = "city-explore" -- 2303
		self.run.joined = true -- 2304
		self.checkpoint = 2780 -- 2305
		self:placeActorSafely(self.player, 2790, 0, 0) -- 2306
		self:placeActorSafely(self.partner, 2745, 0, 0) -- 2307
		local i = 0 -- 2309
		do -- 2309
			i = 0 -- 2310
			while i < #self.enemies do -- 2310
				if self.enemies[i + 1].x < 2600 then -- 2310
					self.enemies[i + 1].alive = false -- 2312
				end -- 2312
				i = i + 1 -- 2310
			end -- 2310
		end -- 2310
	else -- 2310
		self.phase = "gate-idle" -- 2316
		self.run.joined = true -- 2317
		self.run.c1Latch = true -- 2318
		self.run.c2Latch = true -- 2319
		self.cartDocked = true -- 2320
		if self.room.cart ~= nil then -- 2320
			self.cartAxle = self.room.cart.endX -- 2322
		end -- 2322
		self.checkpoint = 5560 -- 2324
		self.enemies = {} -- 2325
		self.projectiles = {} -- 2326
		self:resetGateKegs() -- 2327
		local bi = 0 -- 2328
		do -- 2328
			bi = 0 -- 2329
			while bi < #self.boxes do -- 2329
				local bid = self.boxes[bi + 1].id -- 2330
				if bid == "c1_door" or bid == "c1_latch" or bid == "c2_gate_door" or bid == "c2_latch" then -- 2330
					self.boxes[bi + 1].broken = true -- 2332
				end -- 2332
				bi = bi + 1 -- 2329
			end -- 2329
		end -- 2329
		self:placeActorSafely(self.player, 5580, 0, 0) -- 2335
		self:placeActorSafely(self.partner, 5660, 0, 0) -- 2336
	end -- 2336
	resetNavState(self.partnerNav) -- 2338
	self.cam.x = self.player.x -- 2339
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2340
end -- 2279
function Play.prototype.applyNorthRoadZone(self, zoneIdx) -- 2344
	if self.room.key ~= "north_road" then -- 2344
		return -- 2346
	end -- 2346
	local z = math.max( -- 2348
		0, -- 2348
		math.min(2, zoneIdx) -- 2348
	) -- 2348
	self.run.joined = true -- 2349
	self.run.story.route = "soldier" -- 2350
	self.storyRoute = "soldier" -- 2351
	self.storySettled = true -- 2352
	if z == 0 then -- 2352
		self.northSegment = 0 -- 2354
		self.northCarryDone = false -- 2355
		self.northBenchRestDone = false -- 2356
		self.carryOn = false -- 2357
		self.run.story.carry = false -- 2358
		self:placeActorSafely(self.player, 80, 0, 0) -- 2359
		self:placeActorSafely(self.partner, 130, 0, 0) -- 2360
	elseif z == 1 then -- 2360
		self.northSegment = 1 -- 2362
		self.northCarryDone = true -- 2363
		self.northBenchRestDone = true -- 2364
		self.carryOn = false -- 2365
		self.run.story.carry = false -- 2366
		self.checkpoint = 2480 -- 2367
		if self.run.inventory.wood < 2 then -- 2367
			self.run.inventory.wood = 2 -- 2369
		end -- 2369
		if self.run.inventory.bell < 2 then -- 2369
			self.run.inventory.bell = 2 -- 2370
		end -- 2370
		self:placeActorSafely(self.player, 2480, 0, 0) -- 2371
		self:placeActorSafely(self.partner, 2515, 0, 14) -- 2372
		local i = 0 -- 2373
		do -- 2373
			i = 0 -- 2374
			while i < #self.enemies do -- 2374
				if self.enemies[i + 1].x < 2200 then -- 2374
					self.enemies[i + 1].alive = false -- 2376
				end -- 2376
				i = i + 1 -- 2374
			end -- 2374
		end -- 2374
	else -- 2374
		self.northSegment = 2 -- 2380
		self.northCarryDone = true -- 2381
		self.northBenchRestDone = true -- 2382
		self.carryOn = true -- 2383
		self.run.story.carry = true -- 2384
		self.checkpoint = 3420 -- 2385
		self:placeActorSafely(self.player, 3440, 0, 0) -- 2386
		self:carryPose() -- 2387
		local i = 0 -- 2388
		do -- 2388
			i = 0 -- 2389
			while i < #self.enemies do -- 2389
				if self.enemies[i + 1].x < 3400 and self.enemies[i + 1].kind ~= "target" then -- 2389
					self.enemies[i + 1].alive = false -- 2391
				end -- 2391
				i = i + 1 -- 2389
			end -- 2389
		end -- 2389
	end -- 2389
	resetNavState(self.partnerNav) -- 2395
	self.cam.x = self.player.x -- 2396
	self.cam.y = self.player.y + CAM_LOOK_UP -- 2397
end -- 2344
function Play.prototype.buildKegs(self) -- 2401
	self.kegs = {} -- 2402
	local specs = self.room.kegs -- 2403
	if specs == nil then -- 2403
		return -- 2405
	end -- 2405
	local i = 0 -- 2407
	do -- 2407
		i = 0 -- 2408
		while i < #specs do -- 2408
			local sp = specs[i + 1] -- 2409
			local ____opt_101 = self.run.props["keg_" .. sp.id] -- 2409
			local exploded = (____opt_101 and ____opt_101.broken) == true -- 2410
			local ____self_kegs_103 = self.kegs -- 2410
			____self_kegs_103[#____self_kegs_103 + 1] = { -- 2411
				id = sp.id, -- 2412
				x = sp.x, -- 2413
				y = sp.y, -- 2414
				depth = sp.depth, -- 2415
				radius = sp.radius or ____exports.POWDER_KEG_DEFAULT_RADIUS, -- 2416
				exploded = exploded, -- 2417
				label = sp.label -- 2418
			} -- 2418
			i = i + 1 -- 2408
		end -- 2408
	end -- 2408
end -- 2401
function Play.prototype.resetGateKegs(self) -- 2424
	local i = 0 -- 2425
	do -- 2425
		i = 0 -- 2426
		while i < #self.kegs do -- 2426
			local k = self.kegs[i + 1] -- 2427
			if (string.find(k.id, "cn_keg_gate", nil, true) or 0) - 1 == 0 then -- 2427
				k.exploded = false -- 2429
				__TS__Delete(self.run.props, "keg_" .. k.id) -- 2430
			end -- 2430
			i = i + 1 -- 2426
		end -- 2426
	end -- 2426
end -- 2424
function Play.prototype.buildEnemies(self) -- 2435
	self.enemies = {} -- 2436
	if self.isCampaign or self.room.key == "city_night" then -- 2436
		local spawnList = self.room.spawns -- 2438
		local shiftByOx = false -- 2439
		if self.room.key == "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" then -- 2439
			local varsA = ESCORT_VARIANTS.north_road_a -- 2443
			local varsC = ESCORT_VARIANTS.north_road_c -- 2444
			local ____opt_104 = self.run.story.talents -- 2444
			local attempt = ____opt_104 and ____opt_104.attempt or 1 -- 2445
			local vA = varsA ~= nil and #varsA > 0 and pickEscortVariant(self.run.seed, attempt, "north_road_a", #varsA) or 0 -- 2446
			local vC = varsC ~= nil and #varsC > 0 and pickEscortVariant(self.run.seed, attempt, "north_road_c", #varsC) or 0 -- 2449
			local segA = varsA ~= nil and varsA[vA + 1] or ({}) -- 2452
			local segB = __TS__ArrayFilter( -- 2453
				self.room.spawns, -- 2453
				function(____, sp) return sp.kind == "target" end -- 2453
			) -- 2453
			local segC = varsC ~= nil and varsC[vC + 1] or ({}) -- 2454
			local ____array_106 = __TS__SparseArrayNew(table.unpack(segA)) -- 2454
			__TS__SparseArrayPush( -- 2454
				____array_106, -- 2454
				table.unpack(segB) -- 2455
			) -- 2455
			__TS__SparseArrayPush( -- 2455
				____array_106, -- 2455
				table.unpack(segC) -- 2455
			) -- 2455
			spawnList = {__TS__SparseArraySpread(____array_106)} -- 2455
			shiftByOx = true -- 2456
		else -- 2456
			local variants = ESCORT_VARIANTS[self.room.key] -- 2458
			local useVariant = self:isEscortRoom() and self.room.key ~= "north_road" and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 2459
			if useVariant then -- 2459
				local ____temp_109 = #variants - 1 -- 2466
				local ____opt_107 = self.run.story.talents -- 2466
				local vIdx = math.max( -- 2466
					0, -- 2466
					math.min(____temp_109, ____opt_107 and ____opt_107.variant or 0) -- 2466
				) -- 2466
				spawnList = variants[vIdx + 1] -- 2467
				shiftByOx = true -- 2468
			end -- 2468
		end -- 2468
		local i = 0 -- 2471
		do -- 2471
			i = 0 -- 2472
			while i < #spawnList do -- 2472
				local sp = spawnList[i + 1] -- 2473
				local kind = sp.kind or "gunner" -- 2474
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 2475
				local sx = shiftByOx and self.ox + sp.x or sp.x -- 2476
				local ____self_enemies_110 = self.enemies -- 2476
				____self_enemies_110[#____self_enemies_110 + 1] = { -- 2477
					x = sx, -- 2478
					y = sp.y, -- 2478
					depth = sp.depth, -- 2478
					w = 26, -- 2478
					h = sp.h, -- 2478
					alive = true, -- 2478
					hitT = 0, -- 2478
					warnT = 0, -- 2478
					fireCd = 40, -- 2478
					kind = kind, -- 2479
					shieldHp = hp, -- 2479
					shieldHpMax = hp, -- 2479
					drop = sp.drop or "none", -- 2479
					homeX = sx, -- 2480
					homeDepth = sp.depth or 0, -- 2480
					facing = -1, -- 2480
					vx = 0, -- 2480
					depthSpeed = 0, -- 2480
					knockVx = 0, -- 2480
					attackPhase = "none", -- 2481
					swingT = 0, -- 2481
					awake = false, -- 2481
					squad = i, -- 2481
					nav = createNavState(), -- 2481
					strafeT = 0.6 + i % 3 * 0.35, -- 2482
					strafeGoalDepth = sp.depth or 0, -- 2482
					peeking = false -- 2482
				} -- 2482
				i = i + 1 -- 2472
			end -- 2472
		end -- 2472
		return -- 2485
	end -- 2485
	if self.room.key == "checkpoint" then -- 2485
		local ____self_enemies_111 = self.enemies -- 2485
		____self_enemies_111[#____self_enemies_111 + 1] = { -- 2488
			x = self.ox + 430, -- 2488
			y = 0, -- 2488
			w = 26, -- 2488
			h = 84, -- 2488
			alive = true, -- 2488
			hitT = 0, -- 2488
			warnT = 0, -- 2488
			fireCd = 0 -- 2488
		} -- 2488
		local ____self_enemies_112 = self.enemies -- 2488
		____self_enemies_112[#____self_enemies_112 + 1] = { -- 2489
			x = self.ox + 505, -- 2489
			y = 0, -- 2489
			w = 26, -- 2489
			h = 84, -- 2489
			alive = true, -- 2489
			hitT = 0, -- 2489
			warnT = 0, -- 2489
			fireCd = 0 -- 2489
		} -- 2489
		return -- 2490
	end -- 2490
	if self.room.key == "street" then -- 2490
		local ____self_enemies_113 = self.enemies -- 2490
		____self_enemies_113[#____self_enemies_113 + 1] = { -- 2494
			x = self.ox + 340, -- 2494
			y = 0, -- 2494
			w = 26, -- 2494
			h = 84, -- 2494
			alive = true, -- 2494
			hitT = 0, -- 2494
			warnT = 0, -- 2494
			fireCd = 0 -- 2494
		} -- 2494
		local ____self_enemies_114 = self.enemies -- 2494
		____self_enemies_114[#____self_enemies_114 + 1] = { -- 2495
			x = self.ox + 560, -- 2495
			y = 0, -- 2495
			w = 26, -- 2495
			h = 84, -- 2495
			alive = true, -- 2495
			hitT = 0, -- 2495
			warnT = 0, -- 2495
			fireCd = 0 -- 2495
		} -- 2495
	end -- 2495
end -- 2435
function Play.prototype.emit(self, name, data) -- 2501
	local ____self_events_115 = self.events -- 2501
	____self_events_115[#____self_events_115 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 2502
	self.eventSeq = self.eventSeq + 1 -- 2503
	if #self.events > 256 then -- 2503
		table.remove(self.events, 1) -- 2505
	end -- 2505
end -- 2501
function Play.prototype.drainEvents(self) -- 2513
	local out = self.events -- 2514
	self.events = {} -- 2515
	return out -- 2516
end -- 2513
function Play.prototype.adoptEvents(self, events) -- 2525
	if #events == 0 then -- 2525
		return -- 2527
	end -- 2527
	local keep = {} -- 2529
	local i = 0 -- 2530
	do -- 2530
		i = 0 -- 2531
		while i < #events do -- 2531
			do -- 2531
				local e = events[i + 1] -- 2532
				if e.name == "knock" and e.data.room ~= self.room.key then -- 2532
					goto __continue334 -- 2534
				end -- 2534
				keep[#keep + 1] = e -- 2536
			end -- 2536
			::__continue334:: -- 2536
			i = i + 1 -- 2531
		end -- 2531
	end -- 2531
	if #keep == 0 then -- 2531
		return -- 2539
	end -- 2539
	self.events = __TS__ArrayConcat(keep, self.events) -- 2541
	do -- 2541
		i = 0 -- 2542
		while i < #self.events do -- 2542
			self.events[i + 1].seq = i -- 2543
			i = i + 1 -- 2542
		end -- 2542
	end -- 2542
	self.eventSeq = #self.events -- 2545
end -- 2525
function Play.prototype.talentRank(self, talent) -- 2548
	if self.storyRoute == "soldier" and self:isEscortRoom() and self.run.story.talents ~= nil then -- 2548
		return self.run.story.talents.ranks[talent] or 0 -- 2550
	end -- 2550
	return 0 -- 2552
end -- 2548
function Play.prototype.reloadNeedTicks(self) -- 2556
	return RELOAD_ANSWER_TICKS + 60 * self:talentRank("focus") -- 2557
end -- 2556
function Play.prototype.getStoryTalentOffers(self) -- 2561
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2561
		return {} -- 2563
	end -- 2563
	local st = self.run.story.talents -- 2565
	if st == nil then -- 2565
		return {} -- 2567
	end -- 2567
	local roomMatches = st.room == self.room.key or self.room.key == "north_road" and (string.find(st.room, "north_road", nil, true) or 0) - 1 == 0 -- 2569
	return roomMatches and st.offers or ({}) -- 2571
end -- 2561
function Play.prototype.getStoryTalentRanks(self) -- 2575
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() then -- 2575
		return nil -- 2577
	end -- 2577
	return self.run.story.talents ~= nil and self.run.story.talents.ranks or nil -- 2579
end -- 2575
function Play.prototype.getEscortAttempt(self) -- 2583
	return self.run.story.talents ~= nil and math.max(1, self.run.story.talents.attempt) or 1 -- 2584
end -- 2583
function Play.prototype.chooseTalent(self, slot) -- 2587
	if self.storyRoute ~= "soldier" or not self:isEscortRoom() or self.run.finished then -- 2587
		return false -- 2589
	end -- 2589
	local st = self.run.story.talents -- 2591
	local talent = st ~= nil and st.offers[slot + 1] or nil -- 2592
	if st == nil or talent == nil then -- 2592
		return false -- 2594
	end -- 2594
	st.ranks[talent] = (st.ranks[talent] or 0) + 1 -- 2596
	st.offers = {} -- 2597
	self.talentModalActive = false -- 2598
	local extraMsg = "" -- 2599
	if talent == "vitality" then -- 2599
		self.maxHp = self.maxHp + 1 -- 2601
		self.hp = self.hp + 1 -- 2602
		self.run.story.maxHp = self.maxHp -- 2603
		self.run.story.hp = self.hp -- 2604
	elseif talent == "salvage" then -- 2604
		local inv = self.run.inventory -- 2606
		if inv.wood < 2 and inv.wood <= inv.bell or inv.bell >= 1 and st.ranks.salvage % 2 == 1 then -- 2606
			inv.wood = inv.wood + 1 -- 2608
			extraMsg = " · 得木纹筹×1" -- 2609
		else -- 2609
			inv.bell = inv.bell + 1 -- 2611
			extraMsg = " · 得铃纹筹×1" -- 2612
		end -- 2612
		self:syncCraftBench() -- 2614
	end -- 2614
	self.sessionDirty = true -- 2616
	self:flashSet(("本领 · " .. talentNames[talent]) .. extraMsg, 1.5) -- 2617
	self:emit("storyBeat", {beat = "talent_picked", talent = talent, rank = st.ranks[talent], room = self.room.key}) -- 2618
	return true -- 2619
end -- 2587
function Play.prototype.beginReload(self) -- 2626
	self.reloadT = self:reloadTicks() -- 2627
	local camp = self.room.campaign -- 2628
	if camp ~= nil and camp.reloadPuzzle == true then -- 2628
		self:openReloadPuzzle() -- 2630
	end -- 2630
end -- 2626
function Play.prototype.openReloadPuzzle(self) -- 2635
	self.jumpBufT = 0 -- 2636
	self.reloadOpen = true -- 2637
	self.reloadAnswerTicks = 0 -- 2638
	self.reloadWorldTicks = 0 -- 2639
	self.reloadPath = {RELOAD_START} -- 2640
	self.reloadPendingEffect = "" -- 2641
	self.reloadTryCount = self.reloadTryCount + 1 -- 2642
	self:emit( -- 2643
		"reloadOpen", -- 2643
		{ -- 2643
			tryCount = self.reloadTryCount, -- 2643
			needTicks = self:reloadNeedTicks() -- 2643
		} -- 2643
	) -- 2643
end -- 2635
function Play.prototype.closeReloadPuzzle(self) -- 2647
	self.reloadOpen = false -- 2648
	self.reloadAnswerTicks = 0 -- 2649
	self.reloadWorldTicks = 0 -- 2650
	self.reloadPath = {RELOAD_START} -- 2651
	self.reloadPendingEffect = "" -- 2652
end -- 2647
function Play.prototype.reloadTapNode(self, node) -- 2659
	if not self.reloadOpen then -- 2659
		return -- 2661
	end -- 2661
	local path = self.reloadPath -- 2663
	local last = path[#path] -- 2664
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 2664
		self.reloadPath = {RELOAD_START} -- 2666
		self:emit("reloadInvalid", {node = node, at = last}) -- 2667
		return -- 2668
	end -- 2668
	path[#path + 1] = node -- 2670
	if node ~= RELOAD_TARGET then -- 2670
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 2672
		return -- 2673
	end -- 2673
	if not reloadPathValid(path) then -- 2673
		self.reloadPath = {RELOAD_START} -- 2676
		self:emit("reloadInvalid", {node = node, at = last}) -- 2677
		return -- 2678
	end -- 2678
	self.reloadPendingEffect = reloadEffectOf(path) -- 2680
	self.reloadOpen = false -- 2681
	self.reloadT = 0 -- 2682
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 2683
	self:flashSet( -- 2686
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 2686
		1.4 -- 2686
	) -- 2686
end -- 2659
function Play.prototype.consumeReloadEffect(self) -- 2690
	local e = self.reloadPendingEffect -- 2691
	if e ~= "" then -- 2691
		self.reloadPendingEffect = "" -- 2693
	end -- 2693
	return e -- 2695
end -- 2690
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 2702
	if count == nil then -- 2702
		count = 1 -- 2702
	end -- 2702
	if delayTicks == nil then -- 2702
		delayTicks = 60 -- 2702
	end -- 2702
	local best = -1 -- 2703
	local bestD = 1000000000 -- 2704
	local i = 0 -- 2705
	local woken = {} -- 2706
	local n = 0 -- 2707
	while n < count do -- 2707
		best = -1 -- 2709
		bestD = 1000000000 -- 2710
		do -- 2710
			i = 0 -- 2711
			while i < #self.enemies do -- 2711
				do -- 2711
					if woken[i] == true then -- 2711
						goto __continue369 -- 2713
					end -- 2713
					local e = self.enemies[i + 1] -- 2715
					if not e.alive then -- 2715
						goto __continue369 -- 2717
					end -- 2717
					local d = math.abs(e.x - from.x) -- 2719
					if d < bestD then -- 2719
						bestD = d -- 2721
						best = i -- 2722
					end -- 2722
				end -- 2722
				::__continue369:: -- 2722
				i = i + 1 -- 2711
			end -- 2711
		end -- 2711
		if best < 0 then -- 2711
			break -- 2726
		end -- 2726
		woken[best] = true -- 2728
		local e = self.enemies[best + 1] -- 2729
		e.awake = true -- 2730
		e.warnT = 0 -- 2731
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 2732
		n = n + 1 -- 2733
	end -- 2733
	if n == 0 then -- 2733
		return -- 2736
	end -- 2736
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 2738
end -- 2702
function Play.prototype.reloadTicks(self) -- 2741
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 2742
end -- 2741
function Play.prototype.update(self, dt, input) -- 2745
	self:syncCraftBench() -- 2746
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 2746
		self:closeCraftBench() -- 2748
		return -- 2749
	end -- 2749
	if input.pause.pressed then -- 2749
		self.paused = not self.paused -- 2752
	end -- 2752
	if self.flashT > 0 then -- 2752
		self.flashT = self.flashT - dt -- 2755
		if self.flashT <= 0 then -- 2755
			self.flash = "" -- 2757
		end -- 2757
	end -- 2757
	if self.traceT > 0 then -- 2757
		self.traceT = self.traceT - dt -- 2761
		if self.traceT <= 0 then -- 2761
			self.trace = nil -- 2763
		end -- 2763
	end -- 2763
	if self.paused then -- 2763
		self:updateCamera(dt) -- 2767
		return -- 2768
	end -- 2768
	if self.escortFailed then -- 2768
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 2772
		self:updateCamera(dt) -- 2773
		return -- 2774
	end -- 2774
	if self.craftBench.active then -- 2774
		self:updateCamera(dt) -- 2779
		return -- 2780
	end -- 2780
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 2780
		self:updateCamera(dt) -- 2784
		return -- 2785
	end -- 2785
	if self.storyDialogJustClosedT > 0 then -- 2785
		self.storyDialogJustClosedT = math.max(0, self.storyDialogJustClosedT - dt) -- 2788
	end -- 2788
	if self:isStoryDialogActive() then -- 2788
		self.storyDialogElapsed = self.storyDialogElapsed + dt -- 2792
		if input.interact.pressed or input.jump.pressed or input.fire.pressed or input.uiPressed or input.navConfirm then -- 2792
			self:advanceStoryDialog() -- 2794
		end -- 2794
		self:updateCamera(dt) -- 2796
		return -- 2797
	end -- 2797
	if self.reloadOpen then -- 2797
		local needTicks = self:reloadNeedTicks() -- 2803
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 2804
		if self.reloadAnswerTicks > needTicks then -- 2804
			self.reloadOpen = false -- 2806
			self.reloadPendingEffect = "" -- 2807
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 2808
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 2809
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 2809
			self:updateCamera(dt) -- 2811
			return -- 2812
		else -- 2812
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 2814
		end -- 2814
	end -- 2814
	self.ticks = self.ticks + 1 -- 2818
	if self.invulnT > 0 then -- 2818
		self.invulnT = self.invulnT - 1 -- 2822
	end -- 2822
	if self.isCampaign then -- 2822
		local ____self_run_116, ____ticks_117 = self.run, "ticks" -- 2822
		____self_run_116[____ticks_117] = ____self_run_116[____ticks_117] + 1 -- 2825
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 2826
	end -- 2826
	local p = self.player -- 2828
	self:stepPlayer(p, dt, input) -- 2829
	self:refreshCover(p, input) -- 2831
	if self.carryOn then -- 2831
		self:carryPose() -- 2833
	end -- 2833
	if self.isCampaign then -- 2833
		self:stepCampaign(dt, input) -- 2836
		if not self.carryOn then -- 2836
			self:stepCampaignPartner(dt) -- 2838
		end -- 2838
	elseif self:isCityExplore() then -- 2838
		self:stepCityNight(dt, input) -- 2841
		self:stepCampaignPartner(dt) -- 2842
	end -- 2842
	self:stepEnemies(dt, input) -- 2846
	if not self.isCampaign and not self:isCityExplore() then -- 2846
		self:stepStory(dt, input) -- 2848
		self:stepEscort(dt, input) -- 2849
		self:stepVillage(dt, input) -- 2850
		self:stepChase(dt, input) -- 2851
		self:stepInteract(dt, input) -- 2852
	end -- 2852
	self:updateGate() -- 2854
	if self.tutorialDirector ~= nil then -- 2854
		self.tutorialDirector:update(self, dt) -- 2856
	end -- 2856
	self:updateCamera(dt) -- 2858
	self:syncStory() -- 2860
end -- 2745
function Play.prototype.supportGroundY(self, a) -- 2864
	return ____exports.supportGroundY(self, a) -- 2865
end -- 2864
function Play.prototype.isEnemyLineClear(self, index) -- 2869
	local e = self.enemies[index + 1] -- 2870
	if e == nil or not e.alive then -- 2870
		return false -- 2872
	end -- 2872
	if self.reloadPendingEffect == "light" then -- 2872
		return true -- 2875
	end -- 2875
	local a = self.player -- 2877
	local ox = a.x + (e.x >= a.x and 8 or -8) -- 2878
	local oy = a.y + a.h * 0.72 -- 2879
	local oz = a.depth -- 2880
	local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 2881
	local tx = e.x -- 2882
	local ty = e.y + e.h * (isShield and 0.88 or 0.6) -- 2883
	local tz = e.depth or 0 -- 2884
	local dx = tx - ox -- 2885
	local dy = ty - oy -- 2886
	local dz = tz - oz -- 2887
	local dist = math.sqrt(dx * dx + dy * dy + dz * dz) -- 2888
	if dist < 1 then -- 2888
		return true -- 2890
	end -- 2890
	local solid = self:raycastSolid3D( -- 2892
		ox, -- 2892
		oy, -- 2892
		oz, -- 2892
		dx / dist, -- 2892
		dy / dist, -- 2892
		dz / dist, -- 2892
		dist - 6, -- 2892
		true -- 2892
	) -- 2892
	return solid.t < 0 -- 2893
end -- 2869
function Play.prototype.isKegLineClear(self, index) -- 2897
	local k = self.kegs[index + 1] -- 2898
	if k == nil or k.exploded then -- 2898
		return false -- 2900
	end -- 2900
	local a = self.player -- 2902
	local ox = a.x + (k.x >= a.x and 8 or -8) -- 2903
	local oy = a.y + a.h * 0.72 -- 2904
	local oz = a.depth -- 2905
	local tx = k.x -- 2906
	local ty = k.y + 18 -- 2907
	local tz = k.depth -- 2908
	local dx = tx - ox -- 2909
	local dy = ty - oy -- 2910
	local dz = tz - oz -- 2911
	local dist = math.sqrt(dx * dx + dy * dy + dz * dz) -- 2912
	if dist < 1 then -- 2912
		return true -- 2914
	end -- 2914
	local solid = self:raycastSolid3D( -- 2916
		ox, -- 2916
		oy, -- 2916
		oz, -- 2916
		dx / dist, -- 2916
		dy / dist, -- 2916
		dz / dist, -- 2916
		dist - 6, -- 2916
		true -- 2916
	) -- 2916
	return solid.t < 0 -- 2917
end -- 2897
function Play.prototype.isUnderLowCeiling(self) -- 2921
	return self.childMode and self:needsCrouch(self.player) -- 2922
end -- 2921
function Play.prototype.canUseAmmoPack(self) -- 2926
	return self.isCampaign and not self.childMode and self.player.alive and self.run.inventory.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) -- 2927
end -- 2926
function Play.prototype.useAmmoPack(self) -- 2932
	if not self:canUseAmmoPack() then -- 2932
		return false -- 2934
	end -- 2934
	local inv = self.run.inventory -- 2936
	self.reloadT = 0 -- 2937
	self:closeReloadPuzzle() -- 2938
	inv.ammo = inv.ammo - 1 -- 2939
	self:flashSet("备用弹包 · 膛内补满", 1) -- 2940
	self:log("用备用弹包") -- 2941
	self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 2942
	return true -- 2943
end -- 2932
function Play.prototype.needsCrouch(self, a) -- 2947
	for ____, box in ipairs(self.boxes) do -- 2948
		if not box.broken and not box.hidden and not box.soft and not box.passable and a.x + a.w / 2 > box.x0 and a.x - a.w / 2 < box.x1 and overlapsDepth(a.depth, box.depth, ACTOR_DEPTH_HALF) and a.y + CHILD_CROUCH_H <= box.y0 and a.y + CHILD_H > box.y0 then -- 2948
			return true -- 2953
		end -- 2953
	end -- 2953
	return false -- 2956
end -- 2947
function Play.prototype.coverAt(self, a) -- 2963
	local best = nil -- 2964
	local bestGap = 24 -- 2965
	local half = a.w / 2 -- 2966
	local i = 0 -- 2967
	do -- 2967
		i = 0 -- 2968
		while i < #self.boxes do -- 2968
			do -- 2968
				local b = self.boxes[i + 1] -- 2969
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2969
					goto __continue420 -- 2971
				end -- 2971
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 2971
					goto __continue420 -- 2974
				end -- 2974
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 2976
				if gap < bestGap then -- 2976
					bestGap = gap -- 2978
					best = b -- 2979
				end -- 2979
			end -- 2979
			::__continue420:: -- 2979
			i = i + 1 -- 2968
		end -- 2968
	end -- 2968
	return best -- 2982
end -- 2963
function Play.prototype.nearCover(self, a) -- 2985
	return self:coverAt(a) ~= nil -- 2986
end -- 2985
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 2990
	if enemy == nil then -- 2990
		return false -- 2992
	end -- 2992
	local fromRight = enemy.x >= a.x -- 2994
	local edge = fromRight and b.x0 or b.x1 -- 2995
	local ____fromRight_118 -- 2996
	if fromRight then -- 2996
		____fromRight_118 = edge >= a.x - 0.001 and edge <= enemy.x -- 2996
	else -- 2996
		____fromRight_118 = edge <= a.x + 0.001 and edge >= enemy.x -- 2997
	end -- 2997
	local between = ____fromRight_118 -- 2996
	local separation = enemy.x - a.x -- 2998
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 2999
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 3000
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 3001
end -- 2990
function Play.prototype.nearestEnemy(self, a) -- 3004
	local best -- 3005
	local bestD = 1000000000 -- 3006
	local i = 0 -- 3007
	do -- 3007
		i = 0 -- 3008
		while i < #self.enemies do -- 3008
			do -- 3008
				local e = self.enemies[i + 1] -- 3009
				if not e.alive then -- 3009
					goto __continue429 -- 3011
				end -- 3011
				local d = math.abs(e.x - a.x) -- 3013
				if d < bestD then -- 3013
					bestD = d -- 3015
					best = e -- 3016
				end -- 3016
			end -- 3016
			::__continue429:: -- 3016
			i = i + 1 -- 3008
		end -- 3008
	end -- 3008
	return best -- 3019
end -- 3004
function Play.prototype.refreshCover(self, a, input) -- 3023
	if self.childMode then -- 3023
		self.coverNear = false -- 3025
		self.coverHug = false -- 3026
		self.coverEntity = "" -- 3027
		self.coverBlocking = false -- 3028
		a.covered = false -- 3029
		return -- 3030
	end -- 3030
	local b = self:coverAt(a) -- 3032
	self.coverNear = b ~= nil -- 3033
	a.covered = self.coverNear and input.cover.held -- 3034
	self.coverHug = a.covered -- 3035
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 3036
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 3037
		b, -- 3037
		a, -- 3037
		self:nearestEnemy(a) -- 3037
	) -- 3037
end -- 3023
function Play.prototype.cartHandleInReach(self, a) -- 3041
	if a == nil then -- 3041
		a = self.player -- 3041
	end -- 3041
	local c = self.room.cart -- 3042
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 3042
		return false -- 3044
	end -- 3044
	local handleX = self.cartAxle + c.handleOffset -- 3046
	local ____table_childMode_119 -- 3047
	if self.childMode then -- 3047
		____table_childMode_119 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 3048
	else -- 3048
		____table_childMode_119 = inReachDepth(a.depth, c.depth or 0) -- 3049
	end -- 3049
	local depthOk = ____table_childMode_119 -- 3047
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 3050
end -- 3041
function Play.prototype.nearLowLedge(self, a, facing) -- 3055
	if facing == nil then -- 3055
		facing = a.facing -- 3055
	end -- 3055
	local reach = 26 -- 3056
	local x0 = facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 3057
	local x1 = x0 + reach -- 3058
	local i = 0 -- 3059
	do -- 3059
		i = 0 -- 3060
		while i < #self.boxes do -- 3060
			do -- 3060
				local b = self.boxes[i + 1] -- 3061
				if b.passable or b.broken or b.hidden or b.soft then -- 3061
					goto __continue438 -- 3062
				end -- 3062
				if b.x1 <= x0 or b.x0 >= x1 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 3062
					goto __continue438 -- 3064
				end -- 3064
				local rise = b.y1 - a.y -- 3066
				if rise > 0 and rise <= LEDGE_RISE then -- 3066
					return true -- 3068
				end -- 3068
			end -- 3068
			::__continue438:: -- 3068
			i = i + 1 -- 3060
		end -- 3060
	end -- 3060
	return false -- 3071
end -- 3055
function Play.prototype.stepPlayer(self, a, dt, input) -- 3074
	a.depthSpeed = 0 -- 3075
	if not a.alive then -- 3075
		return -- 3077
	end -- 3077
	local isChild = self.childMode -- 3079
	local lowArch = isChild and self:needsCrouch(a) -- 3081
	if self:storyLocked() then -- 3081
		a.vx = 0 -- 3084
		a.crouch = isChild and lowArch -- 3085
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 3086
		self.coyoteT = 0 -- 3087
		self.jumpBufT = 0 -- 3088
		self.playerJumped = false -- 3089
		self.jumpCutActive = false -- 3090
		self:fallY(a, dt) -- 3091
		return -- 3092
	end -- 3092
	if not isChild and self.escort.state == "calming" then -- 3092
		a.crouch = false -- 3096
		a.h = SOLDIER_H -- 3097
		a.vx = 0 -- 3098
		self.coyoteT = 0 -- 3099
		self.jumpBufT = 0 -- 3100
		self.playerJumped = false -- 3101
		self.jumpCutActive = false -- 3102
		self:fallY(a, dt) -- 3103
		return -- 3104
	end -- 3104
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 3106
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 3107
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 3108
	local nearCover = not isChild and self:nearCover(a) -- 3109
	a.covered = nearCover and input.cover.held -- 3110
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 3112
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 3113
	if a.onGround then -- 3113
		self.coyoteT = 0.09 -- 3117
		self.playerJumped = false -- 3118
		self.jumpCutActive = false -- 3119
	else -- 3119
		self.coyoteT = math.max(0, self.coyoteT - dt) -- 3121
		if self.playerJumped and input.jump.released and a.vy > 90 then -- 3121
			self.jumpCutActive = true -- 3123
		end -- 3123
	end -- 3123
	if self.gripping or gripIntent or self.reloadOpen or a.crouch or not isChild and peacefulRoom then -- 3123
		self.jumpBufT = 0 -- 3127
	elseif input.jump.pressed then -- 3127
		self.jumpBufT = 0.1 -- 3129
		self.bufferedJumpReleased = input.jump.released -- 3130
	else -- 3130
		self.jumpBufT = math.max(0, self.jumpBufT - dt) -- 3132
		if self.jumpBufT > 0 and input.jump.released then -- 3132
			self.bufferedJumpReleased = true -- 3133
		end -- 3133
	end -- 3133
	if isChild or peacefulRoom or gripIntent or self.gripping or self.reloadOpen then -- 3133
		a.rollT = 0 -- 3139
		self.rollInvulnT = 0 -- 3140
	end -- 3140
	if a.rollT > 0 then -- 3140
		if a.rollT <= 0.075 then -- 3140
			if input.fire.pressed and self.storyDialogJustClosedT <= 0 and (not self.isCampaign or self.reloadT <= 0) then -- 3140
				a.rollT = 0 -- 3145
				self.rollInvulnT = 0 -- 3146
				self.jumpBufT = 0 -- 3147
				self:shoot(a) -- 3148
				return -- 3149
			end -- 3149
			if a.onGround and self.jumpBufT > 0 and self:nearLowLedge(a) then -- 3149
				a.rollT = 0 -- 3152
				self.rollInvulnT = 0 -- 3153
				a.vy = SOLDIER_JUMP -- 3154
				a.onGround = false -- 3155
				self.coyoteT = 0 -- 3156
				self.jumpBufT = 0 -- 3157
				self.playerJumped = true -- 3158
				self.jumpCutActive = self.bufferedJumpReleased -- 3159
				self:flashSet("翻上去", 0.3) -- 3160
				return -- 3161
			end -- 3161
		end -- 3161
		local rollStep = math.min(dt, a.rollT) -- 3164
		local progress = 1 - (a.rollT - rollStep / 2) / ____exports.ROLL_TIME -- 3165
		local curveMul = 1.28 - 0.56 * progress -- 3166
		a.rollT = a.rollT <= dt + 1e-9 and 0 or a.rollT - dt -- 3167
		self.rollInvulnT = a.rollT <= 0 and 0 or math.max(0, self.rollInvulnT - rollStep) -- 3168
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 3169
		local stepSpd = rollSpd * curveMul -- 3170
		a.vx = self.rollDirX * stepSpd -- 3171
		local prevRollDepth = a.depth -- 3172
		if self.room.depth ~= nil and math.abs(self.rollDirDepth) > 0.0001 then -- 3172
			self:slideDepth(a, self.rollDirDepth * stepSpd * rollStep) -- 3174
		end -- 3174
		a.depthSpeed = rollStep > 0 and (a.depth - prevRollDepth) / rollStep or 0 -- 3176
		self:slideX(a, a.vx * rollStep) -- 3177
		self:clampGateIdleBarrier(a) -- 3178
		self:fallY(a, dt, true) -- 3179
		if a.rollT <= 0 then -- 3179
			self.rollInvulnT = 0 -- 3181
			self:flashSet("翻滚结束", 0.5) -- 3182
		end -- 3182
		return -- 3184
	end -- 3184
	self.rollInvulnT = 0 -- 3186
	if not isChild and self.jumpBufT > 0 then -- 3186
		local facing = input.moveX == 0 and a.facing or (input.moveX > 0 and 1 or -1) -- 3189
		local vault = self:nearLowLedge(a, facing) -- 3190
		local canVault = vault and (a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0) -- 3191
		if canVault then -- 3191
			a.facing = facing -- 3193
			self.jumpBufT = 0 -- 3194
			a.vy = SOLDIER_JUMP -- 3195
			a.onGround = false -- 3196
			self.coyoteT = 0 -- 3197
			self.playerJumped = true -- 3198
			self.jumpCutActive = self.bufferedJumpReleased -- 3199
			self:flashSet("翻上去", 0.3) -- 3200
			return -- 3201
		end -- 3201
		if a.onGround then -- 3201
			local rawDx = input.moveX -- 3204
			local rawDz = self.room.depth ~= nil and -input.moveY or 0 -- 3205
			local mag = math.sqrt(rawDx * rawDx + rawDz * rawDz) -- 3206
			if mag > 0.01 then -- 3206
				self.rollDirX = rawDx / mag -- 3208
				self.rollDirDepth = rawDz / mag -- 3209
				if math.abs(rawDx) > 0.01 then -- 3209
					a.facing = rawDx > 0 and 1 or -1 -- 3211
				end -- 3211
			else -- 3211
				a.facing = facing -- 3214
				self.rollDirX = facing -- 3215
				self.rollDirDepth = 0 -- 3216
			end -- 3216
			self.jumpBufT = 0 -- 3218
			a.rollT = ____exports.ROLL_TIME -- 3219
			self.rollInvulnT = ____exports.ROLL_INVULN_TIME -- 3220
			self:flashSet("翻滚", 0.3) -- 3221
			return -- 3222
		end -- 3222
	end -- 3222
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 3226
	if isChild then -- 3226
		if input.cover.held then -- 3226
			speed = CHILD_SLOW -- 3229
		end -- 3229
		if a.crouch then -- 3229
			speed = CHILD_SLOW -- 3232
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 3232
			speed = CHILD_SPEED * 1.22 -- 3236
		end -- 3236
	else -- 3236
		if self:isEscortRoom() then -- 3236
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 3240
		end -- 3240
		if a.covered then -- 3240
			speed = speed * 0.45 -- 3243
		end -- 3243
	end -- 3243
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 3248
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 3249
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 3251
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 3252
	if dir ~= 0 then -- 3252
		a.facing = dir > 0 and 1 or -1 -- 3254
	end -- 3254
	local targetVx = dir * speed * diagonal -- 3257
	if handsBusy then -- 3257
		a.vx = 0 -- 3259
	elseif dir ~= 0 then -- 3259
		local reversing = a.vx * targetVx < -1 -- 3261
		local rampTime = a.onGround and (reversing and 0.015 or 0.025) or 0.048 -- 3262
		local maxStep = speed / rampTime * dt -- 3263
		local diffVx = targetVx - a.vx -- 3264
		a.vx = math.abs(diffVx) <= maxStep and targetVx or a.vx + (diffVx > 0 and maxStep or -maxStep) -- 3265
	else -- 3265
		local stopTime = a.onGround and 0.04 or 0.08 -- 3267
		local maxDecel = speed / stopTime * dt -- 3268
		a.vx = math.abs(a.vx) <= maxDecel and 0 or a.vx - (a.vx > 0 and maxDecel or -maxDecel) -- 3269
	end -- 3269
	local canChildJump = a.onGround or self.coyoteT > 0 and not self.playerJumped and a.vy <= 0 -- 3273
	if isChild and not self.gripping and not gripIntent and self.jumpBufT > 0 and canChildJump and not a.crouch then -- 3273
		a.vy = CHILD_JUMP -- 3275
		a.onGround = false -- 3276
		self.coyoteT = 0 -- 3277
		self.jumpBufT = 0 -- 3278
		self.playerJumped = true -- 3279
		self.jumpCutActive = self.bufferedJumpReleased -- 3280
		self:flashSet("跳", 0.25) -- 3281
	end -- 3281
	local previousDepth = a.depth -- 3285
	local depthRatio = isChild3DRoom(self.room.key) and CHILD_3D_DEPTH_SPEED_RATIO or DEPTH_SPEED_RATIO -- 3286
	self:slideDepth(a, depthDir * speed * depthRatio * diagonal * dt) -- 3287
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 3288
	self:slideX(a, a.vx * dt) -- 3289
	self:clampGateIdleBarrier(a) -- 3290
	self:fallY(a, dt, true) -- 3291
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and self.storyDialogJustClosedT <= 0 and input.fire.pressed then -- 3291
		self:shoot(a) -- 3295
	end -- 3295
	local wantManualReload = input.flare.pressed or input:isKbmMode() and input.uiRightPressed -- 3298
	local ____temp_122 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 3299
	if ____temp_122 then -- 3299
		local ____opt_120 = self.room.campaign -- 3299
		____temp_122 = (____opt_120 and ____opt_120.reloadPuzzle) == true -- 3299
	end -- 3299
	if ____temp_122 and wantManualReload then -- 3299
		input.uiRightPressed = false -- 3301
		self:beginReload() -- 3302
	end -- 3302
end -- 3074
function Play.prototype.clampGateIdleBarrier(self, a) -- 3307
	if self.room.key == "city_night" and (string.find(self.phase, "prologue-", nil, true) or 0) - 1 == 0 and self.phase ~= "prologue-follow" then -- 3307
		local houseLimit = self.ox + 615 -- 3309
		if a.x > houseLimit then -- 3309
			a.x = houseLimit -- 3311
			a.vx = math.min(0, a.vx) -- 3312
		end -- 3312
		return -- 3314
	end -- 3314
	local ____opt_123 = self.room.story -- 3314
	local g = ____opt_123 and ____opt_123.gate -- 3316
	if g == nil or self.phase ~= "gate-idle" then -- 3316
		return -- 3318
	end -- 3318
	local limitX = g.doorX - 40 -- 3320
	if a.x > limitX then -- 3320
		a.x = limitX -- 3322
		a.vx = math.min(0, a.vx) -- 3323
		if self.gateBarrierFlashCd <= 0 then -- 3323
			self.gateBarrierFlashCd = 150 -- 3325
			self:flashSet("小满会去门洞躲好 · 回左侧绞盘开启守城门", 1.8) -- 3326
		end -- 3326
	end -- 3326
end -- 3307
function Play.prototype.npcNavWorld(self, includeCart) -- 3332
	if includeCart == nil then -- 3332
		includeCart = true -- 3332
	end -- 3332
	local c = self.room.cart -- 3333
	local extraBoxes -- 3334
	if includeCart and c.bodyW > 0 then -- 3334
		local cd = c.depth or 0 -- 3336
		extraBoxes = {{ -- 3337
			x0 = self.cartAxle - c.bodyW * 0.5, -- 3338
			x1 = self.cartAxle + c.bodyW * 0.5, -- 3339
			y0 = c.baseY, -- 3340
			y1 = c.baseY + c.wheelR + c.bodyH, -- 3341
			depth = {min = cd - 12, max = cd + 12} -- 3342
		}} -- 3342
	end -- 3342
	return { -- 3345
		minX = self.room.minX, -- 3346
		maxX = self.room.maxX, -- 3347
		depth = self.room.depth, -- 3348
		boxes = self.boxes, -- 3349
		extraBoxes = extraBoxes -- 3350
	} -- 3350
end -- 3332
function Play.prototype.updatePartnerFollowFacing(self, dt) -- 3355
	local p = self.player -- 3356
	local pf = p.facing >= 0 and 1 or -1 -- 3357
	if math.abs(p.vx) > 20 then -- 3357
		self.partnerFollowFacing = pf -- 3359
		self.partnerFacingHold = 0 -- 3360
	elseif pf ~= self.partnerFollowFacing then -- 3360
		self.partnerFacingHold = self.partnerFacingHold + dt -- 3362
		if self.partnerFacingHold >= 0.25 then -- 3362
			self.partnerFollowFacing = pf -- 3364
			self.partnerFacingHold = 0 -- 3365
		end -- 3365
	else -- 3365
		self.partnerFacingHold = 0 -- 3368
	end -- 3368
	return self.partnerFollowFacing -- 3370
end -- 3355
function Play.prototype.findBlockingHighBox(self, a, dir, probeDepth) -- 3374
	if probeDepth == nil then -- 3374
		probeDepth = a.depth -- 3374
	end -- 3374
	if dir == 0 or self.room.depth == nil then -- 3374
		return nil -- 3376
	end -- 3376
	local half = a.w / 2 -- 3378
	local probeMinX = dir > 0 and a.x - half or a.x - half - 28 -- 3379
	local probeMaxX = dir > 0 and a.x + half + 28 or a.x + half -- 3380
	do -- 3380
		local i = 0 -- 3381
		while i < #self.boxes do -- 3381
			do -- 3381
				local b = self.boxes[i + 1] -- 3382
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true or b.depth == nil then -- 3382
					goto __continue496 -- 3384
				end -- 3384
				if b.y1 - a.y <= 44 then -- 3384
					goto __continue496 -- 3387
				end -- 3387
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 3387
					goto __continue496 -- 3390
				end -- 3390
				if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 3390
					goto __continue496 -- 3393
				end -- 3393
				if not overlapsDepth(probeDepth, b.depth, ACTOR_DEPTH_HALF) then -- 3393
					goto __continue496 -- 3396
				end -- 3396
				return b -- 3398
			end -- 3398
			::__continue496:: -- 3398
			i = i + 1 -- 3381
		end -- 3381
	end -- 3381
	return nil -- 3400
end -- 3374
function Play.prototype.chooseBypassDepth(self, a, blocker, preferredDepth) -- 3404
	local road = self.room.depth -- 3405
	if road == nil or blocker.depth == nil then -- 3405
		return nil -- 3407
	end -- 3407
	local frontLane = blocker.depth.min - ACTOR_DEPTH_HALF - 4 -- 3409
	local backLane = blocker.depth.max + ACTOR_DEPTH_HALF + 4 -- 3410
	local canFront = frontLane >= road.min -- 3411
	local canBack = backLane <= road.max -- 3412
	if not canFront and not canBack then -- 3412
		return nil -- 3414
	end -- 3414
	if canFront and canBack then -- 3414
		local frontCost = math.abs(frontLane - a.depth) + math.abs(preferredDepth - frontLane) * 0.4 -- 3417
		local backCost = math.abs(backLane - a.depth) + math.abs(preferredDepth - backLane) * 0.4 -- 3418
		return frontCost <= backCost and frontLane or backLane -- 3419
	end -- 3419
	return canFront and frontLane or backLane -- 3421
end -- 3404
function Play.prototype.stepPartner(self, p, dt) -- 3425
	local a = self.partner -- 3426
	if not a.alive then -- 3426
		return -- 3428
	end -- 3428
	a.crouch = false -- 3430
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 3431
	a.vx = 0 -- 3432
	a.depthSpeed = 0 -- 3433
	self:fallY(a, dt) -- 3434
end -- 3425
function Play.prototype.stepEscort(self, dt, input) -- 3441
	local a = self.partner -- 3442
	a.depthSpeed = 0 -- 3443
	if not a.alive then -- 3443
		return -- 3445
	end -- 3445
	if self.room.key == "gatepath" then -- 3445
		if self.carryOn then -- 3445
			return -- 3450
		end -- 3450
		local p = self.player -- 3453
		a.depth = p.depth -- 3454
		a.facing = p.facing -- 3455
		a.crouch = false -- 3456
		a.h = CHILD_H -- 3457
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 3458
		a.y = p.y -- 3459
		a.vy = 0 -- 3460
		a.vx = p.vx -- 3461
		a.onGround = p.onGround -- 3462
		return -- 3463
	end -- 3463
	if not self:escortOn() then -- 3463
		a.vx = 0 -- 3466
		self:fallY(a, dt) -- 3467
		return -- 3468
	end -- 3468
	local p = self.player -- 3470
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 3471
	local hadKnock1 = self.escort.knock1 -- 3472
	local hadKnock2 = self.escort.knock2 -- 3473
	self.calmConsumed = self.escort:update( -- 3474
		input, -- 3474
		p.x, -- 3474
		p.facing, -- 3474
		a.x, -- 3474
		dist, -- 3474
		p.depth, -- 3474
		a.depth -- 3474
	) -- 3474
	if not hadKnock1 and self.escort.knock1 then -- 3474
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 3477
	end -- 3477
	if not hadKnock2 and self.escort.knock2 then -- 3477
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 3480
	end -- 3480
	a.crouch = self.escort.crouchPose -- 3482
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 3483
	if self.escort.stopped then -- 3483
		a.vx = 0 -- 3485
		a.depthSpeed = 0 -- 3486
		resetNavState(self.partnerNav) -- 3487
		self:fallY(a, dt) -- 3488
		return -- 3489
	end -- 3489
	local world = self:npcNavWorld(false) -- 3491
	local followFace = self:updatePartnerFollowFacing(dt) -- 3492
	local desiredX = self.escort.targetX -- 3493
	local desiredDepth = self.escort.state == "follow" and p.depth or self.escort.targetDepth -- 3494
	if self.escort.state == "follow" then -- 3494
		local rawX = p.x - followFace * 30 -- 3496
		local safe = projectSafeTarget( -- 3497
			world, -- 3497
			rawX, -- 3497
			p.depth, -- 3497
			p.x, -- 3497
			p.depth, -- 3497
			a.y, -- 3497
			a.w, -- 3497
			a.h, -- 3497
			ACTOR_DEPTH_HALF -- 3497
		) -- 3497
		desiredX = safe.x -- 3498
		desiredDepth = safe.depth -- 3499
	end -- 3499
	local res = stepNpcNav25D(world, { -- 3501
		x = a.x, -- 3502
		y = a.y, -- 3503
		depth = a.depth, -- 3504
		w = a.w, -- 3505
		h = a.h, -- 3506
		halfD = ACTOR_DEPTH_HALF, -- 3507
		targetX = desiredX, -- 3508
		targetDepth = desiredDepth, -- 3509
		moveSpeed = CHILD_SPEED, -- 3510
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 3511
		dt = dt, -- 3512
		arriveX = 6, -- 3513
		arriveDepth = 0.25, -- 3514
		jumpableMaxH = 44, -- 3515
		allowJumpBlocked = true, -- 3516
		probeDist = 28, -- 3517
		stuckThreshold = 18 -- 3518
	}, self.partnerNav) -- 3518
	a.x = res.x -- 3520
	a.depth = res.depth -- 3521
	a.vx = res.vx -- 3522
	a.depthSpeed = res.depthSpeed -- 3523
	if res.movedDirX ~= 0 then -- 3523
		a.facing = res.movedDirX -- 3525
	end -- 3525
	local canJumpDepthLow = res.blockedDepth and res.blockerDepth ~= nil and res.blockerDepth.y1 - a.y <= 44 and self.partnerNav.bypassDepth == nil -- 3528
	if a.onGround and not a.crouch and (res.canJumpBlocker or canJumpDepthLow) then -- 3528
		a.vy = CHILD_JUMP -- 3533
		a.onGround = false -- 3534
	end -- 3534
	self:fallY(a, dt) -- 3536
end -- 3441
function Play.prototype.escortOn(self) -- 3540
	if self.room.key == "tutorial" then -- 3540
		return not self.childMode -- 3542
	end -- 3542
	if self.room.key == "checkpoint" then -- 3542
		return true -- 3545
	end -- 3545
	if self.room.key == "gatepath" then -- 3545
		return true -- 3548
	end -- 3548
	if self.room.key == "prologue" or self.room.key == "city_night" then -- 3548
		return self.phase == "prologue-follow" or self.phase == "city-explore" -- 3551
	end -- 3551
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" or self.room.key == "north_road" then -- 3551
		return true -- 3555
	end -- 3555
	return self.room.key == "street" -- 3557
end -- 3540
function Play.prototype.storyLocked(self) -- 3561
	if self.caughtT > 0 then -- 3561
		return true -- 3563
	end -- 3563
	if self:isPrologueLike() and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide" or self.phase == "prologue-give") then -- 3563
		return true -- 3567
	end -- 3567
	if self:isGateLike() and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 3567
		return true -- 3570
	end -- 3570
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 3570
		return true -- 3573
	end -- 3573
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 3573
		return true -- 3576
	end -- 3576
	if self.craftBench.active then -- 3576
		return true -- 3580
	end -- 3580
	return false -- 3582
end -- 3561
function Play.prototype.swapToChild(self, x) -- 3586
	local tmp = self.player -- 3587
	self.player = self.partner -- 3588
	self.partner = tmp -- 3589
	self.childMode = true -- 3590
	self.player.alive = true -- 3591
	self.player.x = self.ox + x -- 3592
	self.player.y = 0 -- 3593
	self.player.depth = 0 -- 3594
	self.player.depthSpeed = 0 -- 3595
	self.player.vy = 0 -- 3596
	self.player.vx = 0 -- 3597
	self.player.onGround = true -- 3598
	self.player.crouch = false -- 3599
	self.player.h = CHILD_H -- 3600
	self.player.facing = 1 -- 3601
	self.player.rollT = 0 -- 3602
	self.coyoteT = 0 -- 3603
	self.jumpBufT = 0 -- 3604
	self.playerJumped = false -- 3605
	self.jumpCutActive = false -- 3606
	self.partner.alive = true -- 3607
	self.cam.x = self.player.x -- 3608
end -- 3586
function Play.prototype.swapToSoldier(self, x, childX) -- 3612
	local tmp = self.player -- 3613
	self.player = self.partner -- 3614
	self.partner = tmp -- 3615
	self.childMode = false -- 3616
	self.player.alive = true -- 3617
	self.player.x = self.ox + x -- 3618
	self.player.y = 0 -- 3619
	self.player.depth = 0 -- 3620
	self.player.depthSpeed = 0 -- 3621
	self.player.vy = 0 -- 3622
	self.player.vx = 0 -- 3623
	self.player.onGround = true -- 3624
	self.player.crouch = false -- 3625
	self.player.h = SOLDIER_H -- 3626
	self.player.facing = 1 -- 3627
	self.player.rollT = 0 -- 3628
	self.coyoteT = 0 -- 3629
	self.jumpBufT = 0 -- 3630
	self.playerJumped = false -- 3631
	self.jumpCutActive = false -- 3632
	self.partner.alive = true -- 3633
	self.partner.x = self.ox + childX -- 3634
	self.partner.y = 0 -- 3635
	self.partner.depth = 0 -- 3636
	self.partner.depthSpeed = 0 -- 3637
	self.partner.vx = 0 -- 3638
	self.partner.vy = 0 -- 3639
	self.partner.onGround = true -- 3640
	self.partner.crouch = true -- 3641
	self.partner.h = CHILD_CROUCH_H -- 3642
	self.cam.x = self.player.x -- 3643
end -- 3612
function Play.prototype.stepStory(self, dt, input) -- 3647
	if self.room.key == "city_night" then -- 3647
		if (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 3647
			self:stepGate(dt, input) -- 3650
		else -- 3650
			self:stepPrologue(dt, input) -- 3652
		end -- 3652
		return -- 3654
	end -- 3654
	if self.room.key == "prologue" then -- 3654
		self:stepPrologue(dt, input) -- 3657
	elseif self.room.key == "street" then -- 3657
		self:stepStreet(dt, input) -- 3659
	elseif self.room.key == "gate" then -- 3659
		self:stepGate(dt, input) -- 3661
	elseif self.room.key == "gatepath" then -- 3661
		self:stepGatePath() -- 3663
	elseif self.room.key == "tower" then -- 3663
		self:stepTower(dt, input) -- 3665
	elseif self.room.key == "museum" then -- 3665
		self:stepMuseum(dt, input) -- 3667
	end -- 3667
end -- 3647
function Play.prototype.canPersistProgress(self) -- 3673
	return not self.isCampaign and self.run.source == "official" -- 3674
end -- 3673
function Play.prototype.wellWindow(self) -- 3678
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 3679
end -- 3678
function Play.prototype.nearWell(self) -- 3684
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and math.abs(self.player.depth - self.wellDepth) <= INTERACT_DEPTH_REACH + 10 -- 3685
end -- 3684
function Play.prototype.pickWell(self) -- 3694
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 3694
		return false -- 3696
	end -- 3696
	self.phase = "prologue-well" -- 3698
	self.phaseTick = 0 -- 3699
	self.wellOpen = false -- 3700
	self:flashSet("井沿 · 伸手下去", 1.4) -- 3701
	self:log("旧井拾取") -- 3702
	return true -- 3703
end -- 3694
function Play.prototype.stepPrologue(self, dt, input) -- 3706
	local child = self.partner -- 3707
	if self.museumReturn then -- 3707
		self.museumReturn = false -- 3710
		self.phase = "prologue-wait" -- 3711
		self.phaseTick = 0 -- 3712
		self.player.x = self.ox + 268 -- 3713
		self.player.y = 0 -- 3714
		self.player.depth = 0 -- 3715
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 3716
	end -- 3716
	if self.phase == "prologue-wake" then -- 3716
		self.introTick = self.introTick + 1 -- 3720
		if self.introTick == 60 then -- 3720
			self:flashSet("门外有人唤 · 小满", 1.2) -- 3722
		end -- 3722
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 3722
			self.phase = "prologue-shadow" -- 3725
			self.introTick = 0 -- 3726
			self:flashSet("门缝里两道影子", 1.2) -- 3727
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 3728
		end -- 3728
		return -- 3730
	end -- 3730
	if self.phase == "prologue-shadow" then -- 3730
		self.introTick = self.introTick + 1 -- 3733
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 3733
			self.phase = "prologue-escape" -- 3736
			self.introTick = 0 -- 3737
			self.escapeRemaining = self.escapeDuration -- 3738
			self.escapeRetryCount = 0 -- 3739
			self:swapToChild(100) -- 3740
			self:flashSet( -- 3741
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 3741
				1.6 -- 3741
			) -- 3741
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 3742
		end -- 3742
		return -- 3746
	end -- 3746
	if self.phase == "prologue-escape" then -- 3746
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 3749
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 3749
			self.phase = "prologue-hide" -- 3752
			self.introTick = 0 -- 3753
			self.player.vx = 0 -- 3754
			self.player.crouch = true -- 3755
			self.player.h = CHILD_CROUCH_H -- 3756
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 3757
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 3758
			return -- 3762
		end -- 3762
		if self.escapeRemaining <= 0 then -- 3762
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 3766
			self.player.x = self.ox + 100 -- 3767
			self.player.y = 0 -- 3768
			self.player.depth = 0 -- 3769
			self.player.vx = 0 -- 3770
			self.player.vy = 0 -- 3771
			self.escapeRemaining = self.escapeDuration -- 3772
			self:flashSet("再快一点 · 退回门口", 1.4) -- 3773
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 3774
			return -- 3775
		end -- 3775
		return -- 3777
	end -- 3777
	if self.phase == "prologue-hide" then -- 3777
		self.introTick = self.introTick + 1 -- 3780
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 3780
			self.phase = "prologue-wait" -- 3783
			self.phaseTick = 0 -- 3784
			self.introTick = 0 -- 3785
			self:swapToSoldier(268, 300) -- 3786
			self:flashSet("周戍蹲到柜边 · 点 E 递出红布荷包与铜腰牌", 1.6) -- 3787
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 3788
		end -- 3788
		return -- 3790
	end -- 3790
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 3793
	if self.phase == "prologue-wait" then -- 3793
		child.crouch = true -- 3795
		child.h = CHILD_CROUCH_H -- 3796
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 3796
			self:pickWell() -- 3798
			return -- 3799
		end -- 3799
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 3799
			self.archive.museumPhase = "well_reflect" -- 3804
			self.archiveDirty = true -- 3805
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 3806
			return -- 3807
		end -- 3807
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 3809
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 3811
		if near and input.interact.pressed then -- 3811
			self.phase = "prologue-give" -- 3813
			self.phaseTick = 0 -- 3814
			self:flashSet("递出母亲红布荷包与铜腰牌", 1) -- 3815
		end -- 3815
		return -- 3817
	end -- 3817
	if self.phase == "prologue-well" then -- 3817
		self.phaseTick = self.phaseTick + 1 -- 3821
		if self.phaseTick == 12 then -- 3821
			self:flashSet("井底有光 · 一截古铜罗盘柄", 1.2) -- 3823
		elseif self.phaseTick >= 30 then -- 3823
			self.phase = "prologue-wait" -- 3825
			self.phaseTick = 0 -- 3826
			self.wellTaken = true -- 3827
			self.wellOpen = false -- 3828
			self.run.archive.artifactOwned = true -- 3829
			self.archiveDirty = true -- 3830
			self:emit("artifactFound", { -- 3831
				x = self.ox + self.wellX, -- 3832
				y = 0, -- 3832
				depth = self.wellDepth, -- 3832
				room = self.room.key, -- 3832
				once = true, -- 3832
				source = self.run.source -- 3833
			}) -- 3833
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 3835
			self:log("井底取到时间穿梭器") -- 3836
		end -- 3836
		return -- 3838
	end -- 3838
	if self.phase == "prologue-give" then -- 3838
		self.phaseTick = self.phaseTick + 1 -- 3841
		if self.phaseTick == 36 then -- 3841
			self:flashSet("母亲红布荷包与铜腰牌递过去", 0.9) -- 3843
		elseif self.phaseTick == 108 then -- 3843
			self:flashSet("托孤短笺折进红布荷包", 1) -- 3845
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 3845
			self.phase = "prologue-follow" -- 3847
			self.phaseTick = 0 -- 3848
			child.crouch = false -- 3849
			child.h = CHILD_H -- 3850
			self:flashSet("她跟上了", 1.2) -- 3851
			self:startStoryDialog("prologue_brief", INTERACTIVE_STORY_SEQUENCES.prologue_brief) -- 3852
		end -- 3852
		return -- 3854
	end -- 3854
	if self.room.key == "city_night" then -- 3854
		if self.player.x >= self.ox + 560 and self.run.story.segments.walk_threshold ~= true then -- 3854
			self.run.story.segments.walk_threshold = true -- 3859
			self:emit("storyBeat", { -- 3860
				beat = "walk_dialogue", -- 3861
				key = "threshold_walk", -- 3862
				lines = WALK_STORY_SEQUENCES.threshold_walk, -- 3863
				x = self.player.x, -- 3864
				room = "city_night" -- 3865
			}) -- 3865
		end -- 3865
		if self.player.x >= self.ox + 660 then -- 3865
			self.phase = "city-explore" -- 3869
			self.phaseTick = 0 -- 3870
			self.run.joined = true -- 3871
			self.hp = self.maxHp -- 3872
			self.checkpoint = 660 -- 3873
			self.sessionDirty = true -- 3874
			self:emit("storyBeat", {beat = "city_out", x = self.player.x, room = "city_night"}) -- 3875
		end -- 3875
		return -- 3877
	end -- 3877
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 3877
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 3880
		self:requestRoom(next, "序章跟到门口") -- 3881
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 3882
	end -- 3882
end -- 3706
function Play.prototype.stepCityNight(self, dt, input) -- 3887
	local p = self.player -- 3888
	if self.reloadT > 0 then -- 3888
		self.reloadT = self.reloadT - 1 -- 3890
	end -- 3890
	if self.bracedShield ~= nil then -- 3890
		self.bracedShield.x = p.x + p.facing * 26 -- 3893
		self.bracedShield.y = p.y -- 3894
		local shBox = __TS__ArrayFind( -- 3895
			self.boxes, -- 3895
			function(____, b) return b.id == "braced_shield" end -- 3895
		) -- 3895
		if shBox ~= nil then -- 3895
			shBox.x0 = self.bracedShield.x - 15 -- 3897
			shBox.x1 = self.bracedShield.x + 15 -- 3898
			shBox.y0 = self.bracedShield.y -- 3899
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3900
		end -- 3900
	end -- 3900
	local i = 0 -- 3904
	do -- 3904
		i = 0 -- 3905
		while i < #self.pickups do -- 3905
			do -- 3905
				local pk = self.pickups[i + 1] -- 3906
				if self.run.taken[pk.id] == true then -- 3906
					goto __continue582 -- 3908
				end -- 3908
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 18, max = (pk.depth or 0) + 18}, ACTOR_DEPTH_HALF) -- 3910
				local dy = math.abs(pk.y - p.y) -- 3911
				if math.abs(pk.x - p.x) >= 48 or dy >= 56 or not sameDepth then -- 3911
					goto __continue582 -- 3913
				end -- 3913
				if self:addItem(pk.kind) then -- 3913
					self.run.taken[pk.id] = true -- 3916
					self:flashSet("拾取 " .. pk.label, 1) -- 3917
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3918
				end -- 3918
			end -- 3918
			::__continue582:: -- 3918
			i = i + 1 -- 3905
		end -- 3905
	end -- 3905
	self.calmConsumed = false -- 3922
	if self.partner.alive and self.run.joined and (self.escort.fear > 0 or self.escort.state ~= "follow") then -- 3922
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3925
		local hadK1 = self.escort.knock1 -- 3926
		local hadK2 = self.escort.knock2 -- 3927
		self.calmConsumed = self.escort:update( -- 3928
			input, -- 3928
			p.x, -- 3928
			p.facing, -- 3928
			self.partner.x, -- 3928
			dist, -- 3928
			p.depth, -- 3928
			self.partner.depth -- 3928
		) -- 3928
		if not hadK1 and self.escort.knock1 then -- 3928
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3930
		end -- 3930
		if not hadK2 and self.escort.knock2 then -- 3930
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3933
		end -- 3933
		self.partner.crouch = self.escort.crouchPose -- 3935
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3936
	end -- 3936
	if p.x >= 2780 and self.run.story.segments.walk_archway ~= true then -- 3936
		self.run.story.segments.walk_archway = true -- 3940
		self:emit("storyBeat", { -- 3941
			beat = "walk_dialogue", -- 3942
			key = "archway_walk", -- 3943
			lines = WALK_STORY_SEQUENCES.archway_walk, -- 3944
			x = p.x, -- 3945
			room = "city_night" -- 3946
		}) -- 3946
	end -- 3946
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 3950
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 3950
		local b = self:nearbyCampaignMechanism() -- 3952
		if b ~= nil then -- 3952
			self:useInteract(b) -- 3954
		else -- 3954
			self:useTacticalItem() -- 3956
		end -- 3956
	end -- 3956
	self:stepCampaignCart(dt, input) -- 3959
	local prevZone = self.cityZone -- 3962
	if p.x >= 5340 then -- 3962
		self.cityZone = 3 -- 3964
	elseif p.x >= 2740 then -- 3964
		self.cityZone = 2 -- 3966
	elseif p.x >= 940 then -- 3966
		self.cityZone = 1 -- 3968
	else -- 3968
		self.cityZone = 0 -- 3970
	end -- 3970
	if self.cityZone ~= prevZone then -- 3970
		if self.cityZone == 1 and self.checkpoint < 980 then -- 3970
			self.checkpoint = 980 -- 3974
			self.sessionDirty = true -- 3975
		elseif self.cityZone == 2 and self.checkpoint < 2780 then -- 3975
			self.checkpoint = 2780 -- 3977
			self.sessionDirty = true -- 3978
		elseif self.cityZone == 3 and self.checkpoint < 5520 then -- 3978
			self.checkpoint = 5520 -- 3980
			self.sessionDirty = true -- 3981
		end -- 3981
	end -- 3981
	if p.x >= 3940 and self.checkpoint < 3940 then -- 3981
		self.checkpoint = 3940 -- 3985
		self.sessionDirty = true -- 3986
	end -- 3986
	if p.x >= 5540 then -- 3986
		self.phase = "gate-idle" -- 3991
		self.phaseTick = 0 -- 3992
		self.gateTick = 0 -- 3993
		self.gateSpawned = 0 -- 3994
		self.gateWoundWarned = false -- 3995
		self.enemies = {} -- 3996
		self.projectiles = {} -- 3997
		self:resetGateKegs() -- 3998
		self.hp = self.maxHp -- 3999
		self.checkpoint = 5540 -- 4000
		self.sessionDirty = true -- 4001
		self.escort.fear = 0 -- 4002
		self.escort.state = "follow" -- 4003
		self.partner.crouch = false -- 4004
		self.partner.h = CHILD_H -- 4005
		if self.partner.x < 5460 then -- 4005
			self:placeActorSafely(self.partner, 5490, 0, 0) -- 4007
		end -- 4007
		resetNavState(self.partnerNav) -- 4009
		self:emit("storyBeat", {beat = "enter_gate_square", x = p.x, room = "city_night"}) -- 4010
	end -- 4010
end -- 3887
function Play.prototype.stepStreet(self, dt, input) -- 4015
	local p = self.player -- 4016
	local c = self.partner -- 4017
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 4017
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 4019
		self:requestRoom(next, "两人都到街尾") -- 4020
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 4021
	end -- 4021
end -- 4015
function Play.prototype.spawnGateWave(self) -- 4026
	local ____self_125, ____gateSpawned_126 = self, "gateSpawned" -- 4026
	local ____self_gateSpawned_127 = ____self_125[____gateSpawned_126] -- 4026
	____self_125[____gateSpawned_126] = ____self_gateSpawned_127 + 1 -- 4027
	local idx = ____self_gateSpawned_127 -- 4027
	local ____opt_128 = self.room.story -- 4027
	local g = ____opt_128 and ____opt_128.gate -- 4028
	local baseSpawnX = g ~= nil and g.doorX - 240 or self.ox + 620 -- 4029
	local leadDepth = idx == 0 and 0 or (idx == 1 and -50 or 52) -- 4030
	local lead = { -- 4031
		x = baseSpawnX + idx * 54, -- 4032
		y = 0, -- 4032
		depth = leadDepth, -- 4032
		w = 26, -- 4032
		h = 84, -- 4032
		alive = true, -- 4033
		hitT = 0, -- 4033
		warnT = 0, -- 4033
		fireCd = 72 + idx * 24, -- 4033
		kind = "gunner", -- 4034
		homeX = baseSpawnX + idx * 54, -- 4034
		homeDepth = leadDepth, -- 4034
		facing = -1, -- 4035
		vx = 0, -- 4035
		depthSpeed = 0, -- 4035
		knockVx = 0, -- 4035
		attackPhase = "none", -- 4035
		swingT = 0, -- 4035
		awake = true, -- 4036
		squad = idx * 2, -- 4036
		nav = createNavState(), -- 4036
		strafeT = 0.7, -- 4037
		strafeGoalDepth = leadDepth, -- 4037
		peeking = false -- 4037
	} -- 4037
	local ____self_enemies_130 = self.enemies -- 4037
	____self_enemies_130[#____self_enemies_130 + 1] = lead -- 4039
	if idx == 1 then -- 4039
		local shieldX = baseSpawnX + 128 -- 4041
		local ____self_enemies_131 = self.enemies -- 4041
		____self_enemies_131[#____self_enemies_131 + 1] = { -- 4042
			x = shieldX, -- 4043
			y = 0, -- 4043
			depth = 48, -- 4043
			w = 26, -- 4043
			h = 84, -- 4043
			alive = true, -- 4044
			hitT = 0, -- 4044
			warnT = 0, -- 4044
			fireCd = 110, -- 4044
			kind = "shield", -- 4045
			shieldHp = 2, -- 4045
			shieldHpMax = 2, -- 4045
			drop = "none", -- 4045
			homeX = shieldX, -- 4046
			homeDepth = 48, -- 4046
			facing = -1, -- 4046
			vx = 0, -- 4046
			depthSpeed = 0, -- 4046
			knockVx = 0, -- 4046
			attackPhase = "none", -- 4047
			swingT = 0, -- 4047
			awake = true, -- 4047
			squad = idx * 2 + 1, -- 4047
			nav = createNavState() -- 4047
		} -- 4047
	elseif idx == 2 then -- 4047
		local brkX = baseSpawnX + 148 -- 4050
		local ____self_enemies_132 = self.enemies -- 4050
		____self_enemies_132[#____self_enemies_132 + 1] = { -- 4051
			x = brkX, -- 4052
			y = 0, -- 4052
			depth = -44, -- 4052
			w = 26, -- 4052
			h = 84, -- 4052
			alive = true, -- 4053
			hitT = 0, -- 4053
			warnT = 0, -- 4053
			fireCd = 110, -- 4053
			kind = "breaker", -- 4054
			drop = "none", -- 4054
			homeX = brkX, -- 4055
			homeDepth = -44, -- 4055
			facing = -1, -- 4055
			vx = 0, -- 4055
			depthSpeed = 0, -- 4055
			knockVx = 0, -- 4055
			attackPhase = "none", -- 4056
			swingT = 0, -- 4056
			awake = true, -- 4056
			squad = idx * 2 + 1, -- 4056
			nav = createNavState() -- 4056
		} -- 4056
	end -- 4056
	return lead -- 4059
end -- 4026
function Play.prototype.restoreGateSession(self, s) -- 4063
	local ____opt_133 = self.room.story -- 4063
	local g = ____opt_133 and ____opt_133.gate -- 4064
	if g == nil then -- 4064
		return -- 4065
	end -- 4065
	self.gateFailCount = s.gateFailCount or 0 -- 4066
	if s.settled or s.phase ~= "gate-hold" and s.phase ~= "gate-idle" then -- 4066
		return -- 4067
	end -- 4067
	self.invulnT = math.min(INVULN_HIT_TICKS, s.gateInvuln or 0) -- 4068
	self.gateNeedConfirm = s.phase == "gate-idle" and s.gateNeedConfirm == true -- 4069
	self.gateRestartArmed = not self.gateNeedConfirm -- 4070
	if s.phase == "gate-idle" and not self.gateNeedConfirm then -- 4070
		if s.partnerX ~= nil and s.partnerX >= 0 then -- 4070
			local px = math.max( -- 4073
				self.room.minX + self.partner.w / 2, -- 4073
				math.min(g.waitX, s.partnerX) -- 4073
			) -- 4073
			self:placeActorSafely(self.partner, px, s.partnerY or 0, s.partnerDepth or 0) -- 4074
		end -- 4074
		return -- 4076
	end -- 4076
	self.partner.x = g.waitX -- 4078
	if s.phase ~= "gate-hold" then -- 4078
		return -- 4079
	end -- 4079
	self.phase = "gate-hold" -- 4080
	self.gateTick = math.min(s.gateTick or 0, g.holdTicks - 1) -- 4081
	while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 4081
		local ____opt_135 = s.gateEnemies -- 4081
		local saved = ____opt_135 and ____opt_135[self.gateSpawned + 1] -- 4083
		local enemy = self:spawnGateWave() -- 4084
		if saved ~= nil then -- 4084
			enemy.x = math.max( -- 4087
				self.room.minX, -- 4087
				math.min(self.room.maxX, saved.x) -- 4087
			) -- 4087
			enemy.alive = saved.alive -- 4088
			enemy.warnT = math.min(WARN_TICKS, saved.warnT) -- 4089
			enemy.fireCd = saved.fireCd -- 4090
		end -- 4090
	end -- 4090
end -- 4063
function Play.prototype.stepGate(self, dt, input) -- 4096
	local ____temp_137 -- 4097
	if self.room.story == nil then -- 4097
		____temp_137 = nil -- 4097
	else -- 4097
		____temp_137 = self.room.story.gate -- 4097
	end -- 4097
	local g = ____temp_137 -- 4097
	if g == nil then -- 4097
		return -- 4099
	end -- 4099
	local p = self.player -- 4101
	if self.gateBarrierFlashCd > 0 then -- 4101
		self.gateBarrierFlashCd = self.gateBarrierFlashCd - 1 -- 4103
	end -- 4103
	if self.phase == "gate-idle" then -- 4103
		local a = self.partner -- 4109
		local gap = g.waitX - a.x -- 4110
		if math.abs(gap) > 3 then -- 4110
			local world = self:npcNavWorld(false) -- 4112
			local res = stepNpcNav25D(world, { -- 4113
				x = a.x, -- 4114
				y = a.y, -- 4115
				depth = a.depth, -- 4116
				w = a.w, -- 4117
				h = CHILD_H, -- 4118
				halfD = ACTOR_DEPTH_HALF, -- 4119
				targetX = g.waitX, -- 4120
				targetDepth = 0, -- 4121
				moveSpeed = CHILD_SPEED, -- 4122
				depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 4123
				dt = dt, -- 4124
				arriveX = 3, -- 4125
				arriveDepth = 0.5, -- 4126
				jumpableMaxH = 44, -- 4127
				allowJumpBlocked = true, -- 4128
				probeDist = 28, -- 4129
				stuckThreshold = 18 -- 4130
			}, self.partnerNav) -- 4130
			a.x = res.x -- 4132
			a.depth = res.depth -- 4133
			a.vx = res.vx -- 4134
			a.depthSpeed = res.depthSpeed -- 4135
			a.facing = res.movedDirX ~= 0 and res.movedDirX or (gap > 0 and 1 or -1) -- 4136
			if res.canJumpBlocker and a.onGround then -- 4136
				a.vy = CHILD_JUMP -- 4138
				a.onGround = false -- 4139
			end -- 4139
			self:fallY(a, dt) -- 4141
		else -- 4141
			a.vx = 0 -- 4143
			a.x = g.waitX -- 4144
			resetNavState(self.partnerNav) -- 4145
			local previousDepth = a.depth -- 4147
			local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 4148
			self:slideDepth( -- 4149
				a, -- 4149
				math.max( -- 4149
					-travel, -- 4149
					math.min(travel, 0 - previousDepth) -- 4149
				) -- 4149
			) -- 4149
			a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 4150
			self:fallY(a, dt) -- 4151
		end -- 4151
		local nearWinch = self:isNearGateWinchZone(p) -- 4154
		local atWinch = self:isAtGateWinch(p) -- 4155
		local atWait = self:isGatePartnerReady() -- 4156
		local function snapWinchIfNeeded() -- 4157
			if not inReachDepth(p.depth) or p.y >= 20 then -- 4157
				local winchLeft = g.winchX - 78 -- 4159
				local winchRight = g.winchX - 18 -- 4160
				local snapX = p.x + p.w / 2 > winchLeft and p.x - p.w / 2 < winchRight and g.winchX or p.x -- 4161
				self:placeActorSafely(p, snapX, 0, 0) -- 4162
			end -- 4162
		end -- 4157
		if self.gateNeedConfirm then -- 4157
			if not input.interact.held then -- 4157
				self.gateRestartArmed = true -- 4169
			end -- 4169
			if self.gateRestartArmed and nearWinch and atWait and input.interact.pressed then -- 4169
				snapWinchIfNeeded() -- 4172
				self.gateNeedConfirm = false -- 4173
				self.gateRestartArmed = true -- 4174
				self.phase = "gate-hold" -- 4175
				self.gateTick = 0 -- 4176
				self.gateSpawned = 0 -- 4177
				self:flashSet("重新就位 · 守点开始", 1.4) -- 4178
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 4179
			end -- 4179
			return -- 4181
		end -- 4181
		if atWinch and atWait or nearWinch and atWait and input.interact.pressed then -- 4181
			snapWinchIfNeeded() -- 4184
			self.phase = "gate-hold" -- 4185
			self.gateTick = 0 -- 4186
			self.gateSpawned = 0 -- 4187
			self:flashSet("两人就位 · 守点开始", 1.4) -- 4188
			self:startStoryDialog("gate_pre_hold", INTERACTIVE_STORY_SEQUENCES.gate_pre_hold) -- 4189
		end -- 4189
		return -- 4191
	end -- 4191
	if self.phase == "gate-hold" then -- 4191
		self.gateTick = self.gateTick + 1 -- 4194
		while self.gateSpawned < #GATE_WAVE_MARKS and self.gateTick > GATE_WAVE_MARKS[self.gateSpawned + 1] do -- 4194
			local idx = self.gateSpawned -- 4197
			self:spawnGateWave() -- 4198
			self:flashSet( -- 4199
				("敌兵压境 · 第 " .. tostring(idx + 1)) .. "/3 波", -- 4199
				1 -- 4199
			) -- 4199
		end -- 4199
		if self.gateTick == 720 then -- 4199
			self:flashSet("棚布落下", 1) -- 4202
		elseif self.gateTick == 1620 then -- 4202
			self:flashSet("门底透进冷光了", 1) -- 4204
		end -- 4204
		if self.gateTick >= g.holdTicks then -- 4204
			self:captureGateBlood() -- 4209
			self.phase = "gate-send" -- 4210
			self.phaseTick = 0 -- 4211
			self.enemies = {} -- 4213
			self.projectiles = {} -- 4214
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 4215
		end -- 4215
		return -- 4217
	end -- 4217
	if self.phase == "gate-send" then -- 4217
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 4220
		if near and input.interact.pressed then -- 4220
			self:commitRoute() -- 4224
			self:swapToChild(g.doorX + 30) -- 4225
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 4226
			self.phaseTick = 0 -- 4227
			self.countTick = 0 -- 4228
			self.gateCountDoneEmitted = false -- 4229
			self.countArmed = false -- 4231
			self.countPrevMove = input.moveX -- 4232
			self:flashSet("门开了 · 送她出去", 1.8) -- 4233
		end -- 4233
		return -- 4235
	end -- 4235
	if self.phase == "gate-farewell" then -- 4235
		self.phaseTick = self.phaseTick + 1 -- 4238
		self.countPrevMove = input.moveX -- 4239
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 4239
			self.phase = "gate-count" -- 4241
			self.phaseTick = 0 -- 4242
			self.countTick = 0 -- 4243
			self.gateCountDoneEmitted = false -- 4244
			self.countArmed = false -- 4245
		end -- 4245
		return -- 4247
	end -- 4247
	if self.phase == "gate-count" then -- 4247
		self.countTick = self.countTick + 1 -- 4250
		if self.behindGatePulse > 0 then -- 4250
			self.behindGatePulse = math.max(0, self.behindGatePulse - dt * 2.4) -- 4252
		end -- 4252
		local curNum = ____exports.gateCountAtTick(self.countTick) -- 4254
		if self.countTick < ____exports.GATE_COUNT_END then -- 4254
			local wasListening = self.listeningDoor -- 4256
			self.listeningDoor = input.interact.held -- 4257
			if self.listeningDoor and not wasListening then -- 4257
				self:flashSet(self.behindGateSilent and "贴耳听门 · 门后彻底安静下来了……" or "贴耳听门 · 门后仍有搏斗闷响", 1) -- 4259
				self:emit("storyBeat", {beat = "listen_door", silent = self.behindGateSilent, count = curNum, room = self.room.key}) -- 4263
			end -- 4263
		else -- 4263
			self.listeningDoor = false -- 4271
		end -- 4271
		if self.countTick == 240 then -- 4271
			self:flashSet("门关上", 0.9) -- 4274
		end -- 4274
		if self.countTick == 72 then -- 4274
			self.behindGatePulse = 1 -- 4278
			self:emit("storyBeat", { -- 4279
				beat = "behind_gate_lock", -- 4279
				index = 1, -- 4279
				count = curNum, -- 4279
				listening = self.listeningDoor, -- 4279
				room = self.room.key -- 4279
			}) -- 4279
		elseif self.countTick == 150 then -- 4279
			self.behindGatePulse = 1 -- 4281
			self:emit("storyBeat", { -- 4282
				beat = "behind_gate_shot", -- 4282
				index = 2, -- 4282
				count = curNum, -- 4282
				listening = self.listeningDoor, -- 4282
				room = self.room.key -- 4282
			}) -- 4282
		elseif self.countTick == 230 then -- 4282
			self.behindGatePulse = 0.9 -- 4284
			self:emit("storyBeat", { -- 4285
				beat = "behind_gate_clash", -- 4285
				index = 3, -- 4285
				count = curNum, -- 4285
				listening = self.listeningDoor, -- 4285
				room = self.room.key -- 4285
			}) -- 4285
		elseif self.countTick == 310 then -- 4285
			self.behindGatePulse = 1 -- 4287
			self:emit("storyBeat", { -- 4288
				beat = "behind_gate_shot", -- 4288
				index = 4, -- 4288
				count = curNum, -- 4288
				listening = self.listeningDoor, -- 4288
				room = self.room.key -- 4288
			}) -- 4288
		elseif self.countTick == 395 then -- 4288
			self.behindGatePulse = 1 -- 4290
			self:emit("storyBeat", { -- 4291
				beat = "behind_gate_thud", -- 4291
				index = 5, -- 4291
				count = curNum, -- 4291
				listening = self.listeningDoor, -- 4291
				room = self.room.key -- 4291
			}) -- 4291
		elseif self.countTick == 435 and not self.behindGateSilent then -- 4291
			self.behindGateSilent = true -- 4293
			self.behindGatePulse = 0 -- 4294
			self:emit("storyBeat", {beat = "behind_gate_silent", count = 13, listening = self.listeningDoor, room = self.room.key}) -- 4295
		end -- 4295
		if self.countTick >= ____exports.GATE_COUNT_END and not self.gateCountDoneEmitted then -- 4295
			self.gateCountDoneEmitted = true -- 4298
			self.listeningDoor = false -- 4299
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 4300
			if self.storyRoute == "soldier" then -- 4300
				self.phase = "gate-wait" -- 4306
				self.phaseTick = 0 -- 4307
				self.knocks = 1 -- 4308
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 4309
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 4311
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 4312
			else -- 4312
				self:flashSet("数到二十", 2.2) -- 4314
			end -- 4314
		end -- 4314
		local prevMove = self.countPrevMove -- 4318
		self.countPrevMove = input.moveX -- 4319
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 4319
			if prevMove <= 0 and input.moveX > 0 then -- 4319
				self.countArmed = true -- 4322
			end -- 4322
			if self.countArmed and input.moveX > 0 then -- 4322
				self.phase = "gate-walk" -- 4325
				self.phaseTick = 0 -- 4326
				self:flashSet("她迈出第一步", 1.4) -- 4327
				self:emit("storyExit", { -- 4328
					route = "child", -- 4328
					via = "walk", -- 4328
					countTick = self.countTick, -- 4328
					hp = self.hp, -- 4328
					maxHp = self.maxHp -- 4328
				}) -- 4328
			end -- 4328
		end -- 4328
		return -- 4331
	end -- 4331
	self.listeningDoor = false -- 4333
	if self.phase == "gate-wait" then -- 4333
		self.phaseTick = self.phaseTick + 1 -- 4336
		if self.phaseTick == 12 then -- 4336
			self.knocks = 2 -- 4338
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 4339
			self:flashSet("第二下 · 她抬手了", 1.6) -- 4340
		end -- 4340
		local held = input.interact.held or self.intentGateReunionHold -- 4342
		if not held then -- 4342
			if self.handTicks > 0 then -- 4342
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 4345
			end -- 4345
			self.handTicks = 0 -- 4347
			self.handArmed = true -- 4348
			return -- 4349
		end -- 4349
		if self.handArmed then -- 4349
			self.handTicks = self.handTicks + 1 -- 4352
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 4352
				self.intentGateReunionHold = false -- 4354
				self.phase = "gate-hand" -- 4355
				self.phaseTick = 0 -- 4356
				self.handDone = true -- 4357
				self.tied = true -- 4358
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 4359
				if not self.lineSaid then -- 4359
					self.lineSaid = true -- 4361
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 4362
				end -- 4362
				self:flashSet("我们走吧。", 3) -- 4364
			end -- 4364
		end -- 4364
		return -- 4367
	end -- 4367
	if self.phase == "gate-hand" then -- 4367
		self.phaseTick = self.phaseTick + 1 -- 4371
		if self.phaseTick == 30 then -- 4371
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 4373
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 4373
			self:emit("storyExit", { -- 4375
				route = "soldier", -- 4375
				via = "hand", -- 4375
				handTicks = self.handTicks, -- 4375
				hp = self.hp, -- 4375
				maxHp = self.maxHp -- 4375
			}) -- 4375
			local nextMale = self.room.key == "city_night" and "north_road" or "gatepath" -- 4376
			self:requestRoom(nextMale, "牵手同行") -- 4377
		end -- 4377
		return -- 4379
	end -- 4379
	if self.phase == "gate-walk" then -- 4379
		if self.player.x >= g.exitX then -- 4379
			self:requestRoom("outside", "走出城门") -- 4384
			self:flashSet("出城门 · 城外", 1.4) -- 4385
		end -- 4385
	end -- 4385
end -- 4096
function Play.prototype.captureGateBlood(self) -- 4394
	self.hpAtGate = self.hp -- 4395
	self.maxHpAtGate = self.maxHp -- 4396
end -- 4394
function Play.prototype.commitRoute(self) -- 4403
	if self.storySettled then -- 4403
		return -- 4405
	end -- 4405
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 4407
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 4408
	self.hpAtGate = hp -- 4409
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 4410
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 4411
	self.storySettled = true -- 4412
	self.sessionDirty = true -- 4413
	self:emit("storyRouteLocked", { -- 4414
		route = self.storyRoute, -- 4415
		hp = self.hp, -- 4415
		maxHp = self.maxHp, -- 4415
		hpAtGate = self.hpAtGate, -- 4416
		maxHpAtGate = self.maxHpAtGate -- 4416
	}) -- 4416
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 4418
end -- 4403
function Play.prototype.syncStory(self) -- 4422
	local s = self.run.story -- 4423
	if s == nil then -- 4423
		return -- 4425
	end -- 4425
	s.hp = self.hp -- 4427
	s.maxHp = self.maxHp -- 4428
	s.route = self.storyRoute -- 4429
	s.settled = self.storySettled -- 4430
	s.hpAtGate = self.hpAtGate -- 4431
	s.maxHpAtGate = self.maxHpAtGate -- 4432
	s.handDone = self.handDone -- 4433
	s.lineSaid = self.lineSaid -- 4434
	s.tied = self.tied -- 4435
	s.carry = self.carryOn -- 4436
	s.museumReturn = self.museumReturn -- 4437
	s.escortDone = self.escortDone -- 4438
	s.craftedWeapon = self.run.story.craftedWeapon -- 4439
	s.equippedWeapon = self.equippedWeapon -- 4440
	s.ending = self.run.story.ending -- 4441
	if self.room.key == "gate" or self.room.key == "gatepath" or self.room.key == "city_night" then -- 4441
		if self.room.key ~= "city_night" or self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" or self.phase == "city-explore" or (string.find(self.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 4441
			s.phase = self.phase -- 4446
			s.phaseTick = self.phaseTick -- 4447
		end -- 4447
	end -- 4447
	if self:isGateLike() then -- 4447
		s.countTick = self.countTick -- 4451
		s.handTicks = self.handTicks -- 4452
	end -- 4452
	if self.room.key == "prologue" then -- 4452
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 4452
			s.phase = self.phase -- 4457
			s.phaseTick = self.phaseTick -- 4458
		end -- 4458
	end -- 4458
	if self.room.key == "tower" then -- 4458
		if self.phase == "tower-knock" or self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 4458
			s.phase = self.phase -- 4464
			s.phaseTick = self.phaseTick -- 4465
		end -- 4465
	end -- 4465
end -- 4422
function Play.prototype.stepGatePath(self) -- 4471
	local ____temp_138 -- 4472
	if self.room.story == nil then -- 4472
		____temp_138 = nil -- 4472
	else -- 4472
		____temp_138 = self.room.story.gatepath -- 4472
	end -- 4472
	local gp = ____temp_138 -- 4472
	if self.phase == "gatepath-start" then -- 4472
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 4472
			self.carryOn = true -- 4475
			self.phase = "gatepath-carry" -- 4476
			self.phaseTick = 0 -- 4477
			self.pathDone = true -- 4478
			self.escortDone = false -- 4479
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 4480
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 4481
			self:flashSet("蹲下 · 背起小满", 2.6) -- 4482
		end -- 4482
		return -- 4484
	end -- 4484
	if self.phase == "gatepath-carry" then -- 4484
		self.phaseTick = self.phaseTick + 1 -- 4487
		if self.phaseTick == 20 then -- 4487
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 4489
		end -- 4489
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 4489
			self:requestRoom(gp.next, "背负进首战") -- 4492
			self:flashSet("背上她 · 巷口有脚步", 2) -- 4493
		end -- 4493
	end -- 4493
end -- 4471
function Play.prototype.carryPose(self) -- 4502
	local p = self.player -- 4503
	local a = self.partner -- 4504
	a.alive = true -- 4505
	a.x = p.x - p.facing * 12 -- 4506
	a.y = p.y + 26 -- 4507
	a.depth = p.depth -- 4508
	a.vx = p.vx -- 4509
	a.vy = 0 -- 4510
	a.onGround = true -- 4511
	a.crouch = false -- 4512
	a.h = CHILD_CROUCH_H -- 4513
	a.facing = p.facing -- 4514
end -- 4502
function Play.prototype.stepMuseum(self, dt, input) -- 4522
	self.partner.alive = false -- 4523
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 4524
	local pi = 0 -- 4528
	do -- 4528
		pi = 0 -- 4529
		while pi < #MUSEUM_PLAQUES do -- 4529
			local plaque = MUSEUM_PLAQUES[pi + 1] -- 4530
			if self.museumPlaquesShown[plaque.id] ~= true and math.abs(self.player.x - (self.ox + plaque.x)) <= 52 then -- 4530
				self.museumPlaquesShown[plaque.id] = true -- 4532
				self:emit("storyBeat", { -- 4533
					beat = "museum_plaque", -- 4534
					plaqueId = plaque.id, -- 4535
					dialogueId = plaque.dialogueId, -- 4536
					era = plaque.era, -- 4537
					title = plaque.title, -- 4538
					x = self.ox + plaque.x, -- 4539
					room = "museum" -- 4540
				}) -- 4540
				self:flashSet((plaque.era .. " · ") .. plaque.title, 2.2) -- 4542
				break -- 4543
			end -- 4543
			pi = pi + 1 -- 4529
		end -- 4529
	end -- 4529
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 4546
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 4547
	local intentTarget = self.pendingMuseumIntentTarget -- 4548
	self.pendingMuseumIntentTarget = "" -- 4549
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 4550
	if self.phase == "museum-cabinet" then -- 4550
		if atCase and interactHit or intentTarget == "cabinet" then -- 4550
			self.phase = "museum-hall" -- 4553
			self.phaseTick = 0 -- 4554
			if self:canPersistProgress() then -- 4554
				self.archive.museumPhase = "hall_walk" -- 4556
				self.archiveDirty = true -- 4557
			end -- 4557
			self:emit( -- 4559
				"museumStep", -- 4559
				{ -- 4559
					step = "cabinet", -- 4559
					x = self.ox + mu.cabinetX, -- 4559
					persisted = self:canPersistProgress() -- 4559
				} -- 4559
			) -- 4559
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 4560
		end -- 4560
		return -- 4562
	end -- 4562
	if self.phase == "museum-hall" then -- 4562
		if intentTarget == "lamp_direct" and nearLamp then -- 4562
			self:emit( -- 4566
				"museumStep", -- 4566
				{ -- 4566
					step = "hall", -- 4566
					x = self.ox + mu.hallX, -- 4566
					persisted = self:canPersistProgress() -- 4566
				} -- 4566
			) -- 4566
			self.phase = "museum-return" -- 4567
			self.phaseTick = 0 -- 4568
			if self:canPersistProgress() then -- 4568
				self.archive.museumPhase = "return_cabinet" -- 4570
				self.archiveDirty = true -- 4571
			end -- 4571
			self:emit( -- 4573
				"museumStep", -- 4573
				{ -- 4573
					step = "lamp", -- 4573
					x = self.ox + mu.lampX, -- 4573
					persisted = self:canPersistProgress() -- 4573
				} -- 4573
			) -- 4573
			self:flashSet("灯 · 转向西窗", 1.8) -- 4574
			return -- 4575
		end -- 4575
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 4575
			self.phase = "museum-lamp" -- 4578
			self.phaseTick = 0 -- 4579
			if self:canPersistProgress() then -- 4579
				self.archive.museumPhase = "lamp_turn" -- 4581
				self.archiveDirty = true -- 4582
			end -- 4582
			self:emit( -- 4584
				"museumStep", -- 4584
				{ -- 4584
					step = "hall", -- 4584
					x = self.ox + mu.hallX, -- 4584
					persisted = self:canPersistProgress() -- 4584
				} -- 4584
			) -- 4584
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 4585
		end -- 4585
		return -- 4587
	end -- 4587
	if self.phase == "museum-lamp" then -- 4587
		if nearLamp and interactHit then -- 4587
			self.phase = "museum-return" -- 4591
			self.phaseTick = 0 -- 4592
			if self:canPersistProgress() then -- 4592
				self.archive.museumPhase = "return_cabinet" -- 4594
				self.archiveDirty = true -- 4595
			end -- 4595
			self:emit( -- 4597
				"museumStep", -- 4597
				{ -- 4597
					step = "lamp", -- 4597
					x = self.ox + mu.lampX, -- 4597
					persisted = self:canPersistProgress() -- 4597
				} -- 4597
			) -- 4597
			self:flashSet("灯 · 转向西窗", 1.8) -- 4598
		end -- 4598
		return -- 4600
	end -- 4600
	if self.phase == "museum-return" then -- 4600
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 4600
			self.phase = "museum-knock" -- 4604
			self.phaseTick = 0 -- 4605
			self:emit( -- 4606
				"museumStep", -- 4606
				{ -- 4606
					step = "knock", -- 4606
					count = 1, -- 4606
					x = self.ox + mu.cabinetX, -- 4606
					persisted = self:canPersistProgress() -- 4606
				} -- 4606
			) -- 4606
			self:flashSet("回柜边 · 第一下", 0.8) -- 4607
		end -- 4607
		return -- 4609
	end -- 4609
	if self.phase == "museum-knock" then -- 4609
		self.phaseTick = self.phaseTick + 1 -- 4612
		if self.phaseTick == 8 then -- 4612
			self:emit( -- 4614
				"museumStep", -- 4614
				{ -- 4614
					step = "knock", -- 4614
					count = 2, -- 4614
					x = self.ox + mu.cabinetX, -- 4614
					persisted = self:canPersistProgress() -- 4614
				} -- 4614
			) -- 4614
			self:flashSet("回柜边 · 第二下", 0.8) -- 4615
		elseif self.phaseTick >= 36 then -- 4615
			self.phase = "museum-done" -- 4617
			self.phaseTick = 0 -- 4618
			if self:canPersistProgress() then -- 4618
				self.archive.museumSeen = true -- 4620
				self.archive.museumPhase = "done" -- 4621
				self.archiveDirty = true -- 4622
			end -- 4622
			self:emit( -- 4624
				"museumDone", -- 4624
				{ -- 4624
					steps = 4, -- 4624
					museumSeen = self.archive.museumSeen, -- 4624
					persisted = self:canPersistProgress() -- 4624
				} -- 4624
			) -- 4624
			self:flashSet("回柜边 · 灯还亮着", 2) -- 4625
			self:log("博物馆 · 回柜边") -- 4626
		end -- 4626
		return -- 4628
	end -- 4628
	if interactHit then -- 4628
		self.museumReturn = true -- 4631
		self:requestRoom("city_night", "回柜边") -- 4632
	end -- 4632
end -- 4522
function Play.prototype.openTowerDoor(self) -- 4636
	self.towerDoorOpen = true -- 4637
	do -- 4637
		local i = 0 -- 4638
		while i < #self.boxes do -- 4638
			if self.boxes[i + 1].id == "tower_door" then -- 4638
				self.boxes[i + 1].hidden = true -- 4640
			end -- 4640
			i = i + 1 -- 4638
		end -- 4638
	end -- 4638
	self.run.story.segments.tower_door = true -- 4643
end -- 4636
function Play.prototype.writeTowerNames(self) -- 4646
	self.endingLines = self.storyRoute == "soldier" and ({"小满", "周戍"}) or ({"小满", ""}) -- 4647
end -- 4646
function Play.prototype.stepTower(self, dt, input) -- 4650
	local ____temp_139 -- 4651
	if self.room.story == nil then -- 4651
		____temp_139 = nil -- 4651
	else -- 4651
		____temp_139 = self.room.story.tower -- 4651
	end -- 4651
	local t = ____temp_139 -- 4651
	if t == nil then -- 4651
		return -- 4653
	end -- 4653
	if self.storyRoute == "soldier" and self.partner.alive then -- 4653
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 4657
		local gap = targetX - self.partner.x -- 4658
		if math.abs(gap) > 2 then -- 4658
			local dir = gap > 0 and 1 or -1 -- 4660
			local stepDist = math.min( -- 4661
				math.abs(gap), -- 4661
				SOLDIER_SPEED * dt -- 4661
			) -- 4661
			self.partner.facing = dir -- 4662
			self.partner.vx = dir * SOLDIER_SPEED -- 4663
			local ____self_partner_140, ____x_141 = self.partner, "x" -- 4663
			____self_partner_140[____x_141] = ____self_partner_140[____x_141] + dir * stepDist -- 4664
		else -- 4664
			self.partner.vx = 0 -- 4666
			self.partner.facing = 1 -- 4667
		end -- 4667
		local depthGap = self.player.depth - self.partner.depth -- 4669
		if math.abs(depthGap) > 2 then -- 4669
			local maxD = SOLDIER_SPEED * CHILD_3D_DEPTH_SPEED_RATIO * dt -- 4671
			self:slideDepth( -- 4672
				self.partner, -- 4672
				math.max( -- 4672
					-maxD, -- 4672
					math.min(maxD, depthGap) -- 4672
				) -- 4672
			) -- 4672
		end -- 4672
	end -- 4672
	if self.phase == "tower-wait" then -- 4672
		if self:isNearTowerDoor() and input.interact.pressed then -- 4672
			self.phase = "tower-knock" -- 4677
			self.phaseTick = 0 -- 4678
			self.knocks = 1 -- 4679
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 4680
			self:flashSet("叩两下 · 第一声", 0.6) -- 4681
		end -- 4681
		return -- 4683
	end -- 4683
	if self.phase == "tower-knock" then -- 4683
		self.phaseTick = self.phaseTick + 1 -- 4686
		local replyFlashTick = math.max( -- 4687
			TOWER_REPLY_TICK + 16, -- 4687
			math.floor(t.knockTicks * 0.48 + 0.5) -- 4687
		) -- 4687
		if self.phaseTick == TOWER_REPLY_TICK then -- 4687
			self.knocks = 2 -- 4689
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 4690
			self:flashSet("叩两下 · 第二声", 0.6) -- 4691
		elseif self.phaseTick == replyFlashTick then -- 4691
			self:flashSet("门里回叩两下 · 守卒应门", 1.1) -- 4693
		elseif self.phaseTick >= t.knockTicks then -- 4693
			self:openTowerDoor() -- 4695
			self.phase = "tower-enter" -- 4696
			self.phaseTick = 0 -- 4697
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 4698
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 4699
		end -- 4699
		return -- 4701
	end -- 4701
	if self.phase == "tower-enter" then -- 4701
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 4701
			self.phase = "tower-desk" -- 4705
			self.phaseTick = 0 -- 4706
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 4707
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 4708
		end -- 4708
		return -- 4710
	end -- 4710
	if self.phase == "tower-desk" then -- 4710
		if not self:isNearTowerDesk() or not input.interact.held then -- 4710
			self.deskHold = 0 -- 4714
			return -- 4715
		end -- 4715
		self.deskHold = self.deskHold + 1 -- 4717
		if self.deskHold == 12 then -- 4717
			self:flashSet("母亲红布荷包 · 放在桌上", 1) -- 4719
		elseif self.deskHold == 24 then -- 4719
			self:flashSet("「宁村所·周」铜腰牌 · 压住托孤短笺", 1) -- 4721
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 4721
			self.towerHanded = true -- 4723
			self.deskHold = 0 -- 4724
			self.run.story.segments.tower_handover = true -- 4725
			self.phase = "tower-given" -- 4726
			self.phaseTick = 0 -- 4727
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "母亲红布荷包、宁村所·周铜腰牌、托孤短笺"}) -- 4728
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 4733
		end -- 4733
		return -- 4735
	end -- 4735
	if self.phase == "tower-given" then -- 4735
		local soldier = self.storyRoute == "soldier" -- 4740
		self.phaseTick = self.phaseTick + 1 -- 4741
		if self.phaseTick == TOWER_NAME_TICK then -- 4741
			self:writeTowerNames() -- 4743
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 4744
		elseif self.phaseTick == 120 then -- 4744
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 4746
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 4746
			self.phase = "tower-end" -- 4748
			self.phaseTick = 0 -- 4749
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 4750
			if not self.run.finished then -- 4750
				self.run.finished = true -- 4752
				local ending = soldier and "reunion" or "lamp" -- 4753
				self.run.story.ending = ending -- 4754
				local ____soldier_142 -- 4757
				if soldier then -- 4757
					____soldier_142 = self.run.story.segments.escort5 == true -- 4758
				else -- 4758
					____soldier_142 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 4759
				end -- 4759
				local played = ____soldier_142 -- 4757
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 4760
				if official then -- 4760
					if soldier then -- 4760
						self.run.archive.soldierCleared = true -- 4764
					else -- 4764
						self.run.archive.childCleared = true -- 4766
					end -- 4766
					self.archiveDirty = true -- 4768
				end -- 4768
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 4770
				self:emit("endingReached", { -- 4771
					route = soldier and "soldier" or "child", -- 4772
					ending = ending, -- 4773
					official = official, -- 4774
					source = self.run.source, -- 4775
					lines = {self.endingLines[1], self.endingLines[2]}, -- 4776
					childCleared = self.run.archive.childCleared, -- 4777
					soldierCleared = self.run.archive.soldierCleared, -- 4778
					artifactOwned = self.run.archive.artifactOwned, -- 4779
					equipped = self.equippedWeapon -- 4780
				}) -- 4780
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 4782
			end -- 4782
		end -- 4782
		return -- 4785
	end -- 4785
	self.phaseTick = self.phaseTick + 1 -- 4787
	local held = input.interact.held or input.retry.held -- 4788
	if self.towerEndMustRelease then -- 4788
		if not held then -- 4788
			self.towerEndMustRelease = false -- 4791
		end -- 4791
		return -- 4793
	end -- 4793
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 4795
	if self.phaseTick < waitTicks then -- 4795
		if input.interact.pressed or input.retry.pressed then -- 4795
			self.towerEndMustRelease = held -- 4798
		end -- 4798
		return -- 4800
	end -- 4800
	if input.interact.pressed or input.retry.pressed then -- 4800
		self.restartStory = true -- 4804
		self:requestRoom("city_night", "片尾再玩") -- 4805
		self:flashSet("回到宁村夜城", 1.4) -- 4806
	end -- 4806
end -- 4650
function Play.prototype.stepChase(self, dt, input) -- 4811
	if self.caughtT > 0 then -- 4811
		self.caughtT = self.caughtT - dt -- 4813
		if self.caughtT <= 0 then -- 4813
			self:recoverFromCaught() -- 4815
		end -- 4815
		return -- 4817
	end -- 4817
	if self.room.key == "village" or self.room.key == "tutorial" and self.childMode then -- 4817
		self:stepScavChase(dt) -- 4820
	elseif self.room.key == "forest" then -- 4820
		self:stepForestRoute() -- 4822
		self:stepDog(dt) -- 4823
		if self.player.x >= self.ox + 1450 then -- 4823
			self:requestRoom("tower", "到林缘北塔") -- 4826
			self:flashSet("林缘 · 北塔", 1.4) -- 4827
		end -- 4827
	end -- 4827
end -- 4811
function Play.prototype.isUnderVillageTable(self, p) -- 4833
	if p == nil then -- 4833
		p = self.player -- 4833
	end -- 4833
	local arch = self.room.arch -- 4834
	if self.room.key ~= "village" or arch.h <= 0 then -- 4834
		return false -- 4836
	end -- 4836
	local archDepth = arch.depth or self.room.depth -- 4838
	return p.x > arch.x0 and p.x < arch.x1 and overlapsDepth(p.depth, archDepth, ACTOR_DEPTH_HALF) and p.y + p.h <= arch.y + arch.h -- 4839
end -- 4833
function Play.prototype.moveNpcOnPlane(self, x, depth, targetX, targetDepth, speed, dt, halfW, halfD, height, nav) -- 4845
	local world = self:npcNavWorld(false) -- 4857
	local res = stepNpcNav25D(world, { -- 4858
		x = x, -- 4859
		y = 0, -- 4860
		depth = depth, -- 4861
		w = halfW * 2, -- 4862
		h = height, -- 4863
		halfD = halfD, -- 4864
		targetX = targetX, -- 4865
		targetDepth = targetDepth, -- 4866
		moveSpeed = speed, -- 4867
		depthSpeed = speed, -- 4868
		dt = dt, -- 4869
		arriveX = 3.5, -- 4870
		arriveDepth = 3.5, -- 4871
		roadInset = halfD, -- 4872
		jumpableMaxH = 0, -- 4873
		probeDist = 24, -- 4874
		stuckThreshold = 24, -- 4875
		normalizeDiagonal = true -- 4876
	}, nav) -- 4876
	return { -- 4878
		x = res.x, -- 4879
		depth = res.depth, -- 4880
		vx = res.vx, -- 4881
		depthSpeed = res.depthSpeed, -- 4882
		movedDirX = res.movedDirX, -- 4883
		arrived = res.arrived, -- 4884
		blockedHold = res.blockedHold -- 4885
	} -- 4885
end -- 4845
function Play.prototype.stepScavChase(self, dt) -- 4890
	local s = self.room.scavenger -- 4891
	if s == nil then -- 4891
		return -- 4893
	end -- 4893
	local p = self.player -- 4895
	if self.passed and p.x > self.ox + 440 then -- 4895
		if self.scavChase then -- 4895
			self.scavChase = false -- 4899
			self.scavState = "back" -- 4900
			self.scavT = 0 -- 4901
		end -- 4901
		return -- 4903
	end -- 4903
	local dx = p.x - self.scavX -- 4905
	local dz = p.depth - self.scavDepth -- 4906
	local dist2D = math.sqrt(dx * dx + dz * dz) -- 4907
	local arch = self.room.arch -- 4908
	local archDepth = arch.depth or self.room.depth -- 4909
	local underTable = self:isUnderVillageTable(p) -- 4910
	local behindTableOrShelf = p.crouch and p.y <= 4 and (p.x <= self.ox + 150 or arch.h > 0 and p.x <= arch.x0 + 8 and overlapsDepth(p.depth, archDepth, 10)) -- 4912
	local distracted = self.scavState == "turn" or self.scavState == "walk" or self.scavState == "stall" -- 4917
	local lookDir = distracted and (self.scavTargetX >= self.scavX and 1 or -1) or self.scavDir -- 4918
	local ____distracted_144 = distracted -- 4919
	if ____distracted_144 then -- 4919
		local ____temp_143 -- 4919
		if lookDir > 0 then -- 4919
			____temp_143 = p.x < self.scavX - 8 -- 4919
		else -- 4919
			____temp_143 = p.x > self.scavX + 8 -- 4919
		end -- 4919
		____distracted_144 = ____temp_143 -- 4919
	end -- 4919
	local behindBack = ____distracted_144 and dist2D > 28 -- 4919
	local hidden = underTable or behindTableOrShelf or behindBack -- 4920
	local sightRange = p.crouch and 175 or 260 -- 4921
	local visible = not hidden and dist2D < sightRange and math.abs(p.y - s.y) < 65 -- 4922
	if not self.scavChase then -- 4922
		if visible then -- 4922
			self.scavSee = self.scavSee + 1 -- 4925
			if self.scavSee >= 24 then -- 4925
				self.scavChase = true -- 4927
				self.scavState = "chase" -- 4928
				self.scavTargetX = p.x -- 4929
				self.scavTargetDepth = p.depth -- 4930
				self:flashSet("他看见你了", 1.2) -- 4931
			end -- 4931
		else -- 4931
			self.scavSee = 0 -- 4934
		end -- 4934
		return -- 4936
	end -- 4936
	if underTable or behindTableOrShelf then -- 4936
		self.scavSee = 0 -- 4940
		self.scavVx = 0 -- 4941
		self.scavDepthSpeed = 0 -- 4942
		resetNavState(self.scavNav) -- 4943
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 4944
		self.scavT = self.scavT - 1 -- 4945
		if self.scavT <= 0 then -- 4945
			self.scavChase = false -- 4947
			self.scavState = "back" -- 4948
			self:flashSet("他失去了目标", 1) -- 4949
		end -- 4949
		return -- 4951
	end -- 4951
	self.scavTargetX = p.x -- 4954
	self.scavTargetDepth = p.depth -- 4955
	local moved = self:moveNpcOnPlane( -- 4956
		self.scavX, -- 4956
		self.scavDepth, -- 4956
		p.x, -- 4956
		p.depth, -- 4956
		96, -- 4956
		dt, -- 4956
		14, -- 4956
		9, -- 4956
		s.h, -- 4956
		self.scavNav -- 4956
	) -- 4956
	self.scavX = moved.x -- 4957
	self.scavDepth = moved.depth -- 4958
	self.scavVx = moved.vx -- 4959
	self.scavDepthSpeed = moved.depthSpeed -- 4960
	if moved.movedDirX ~= 0 then -- 4960
		self.scavDir = moved.movedDirX -- 4962
	end -- 4962
	if math.abs(p.x - self.scavX) < 18 and inReachDepth(p.depth, self.scavDepth) and math.abs(p.y - s.y) < 40 then -- 4962
		self.scavVx = 0 -- 4965
		self.scavDepthSpeed = 0 -- 4966
		resetNavState(self.scavNav) -- 4967
		self:caught() -- 4968
		return -- 4969
	end -- 4969
	if moved.blockedHold then -- 4969
		self.scavT = self.scavT > 0 and self.scavT or 45 -- 4972
		self.scavT = self.scavT - 1 -- 4973
		if self.scavT <= 0 then -- 4973
			self.scavChase = false -- 4975
			self.scavState = "back" -- 4976
			self.scavVx = 0 -- 4977
			self.scavDepthSpeed = 0 -- 4978
			resetNavState(self.scavNav) -- 4979
		end -- 4979
	else -- 4979
		self.scavT = 0 -- 4982
	end -- 4982
end -- 4890
function Play.prototype.insideBurrow(self) -- 4986
	local p = self.player -- 4987
	local roof = FOREST_BURROW -- 4988
	local x = p.x - self.ox -- 4989
	return p.crouch and p.onGround and p.y + p.h <= roof.y and x >= roof.x and x <= roof.x + roof.w and p.depth >= roof.depth.min and p.depth <= roof.depth.max -- 4990
end -- 4986
function Play.prototype.isInBrushCover(self) -- 4996
	if self.room.key ~= "forest" then -- 4996
		return false -- 4998
	end -- 4998
	local p = self.player -- 5000
	if not p.crouch or p.y > 12 then -- 5000
		return false -- 5002
	end -- 5002
	local lx = p.x - self.ox -- 5004
	local i = 0 -- 5005
	do -- 5005
		i = 0 -- 5006
		while i < #FOREST_BUSH_ZONES do -- 5006
			local z = FOREST_BUSH_ZONES[i + 1] -- 5007
			if lx >= z.x0 and lx <= z.x1 and p.depth >= z.depth.min and p.depth <= z.depth.max then -- 5007
				return true -- 5009
			end -- 5009
			i = i + 1 -- 5006
		end -- 5006
	end -- 5006
	return false -- 5012
end -- 4996
function Play.prototype.stepDog(self, dt) -- 5016
	local ____temp_145 -- 5017
	if self.room.story == nil then -- 5017
		____temp_145 = nil -- 5017
	else -- 5017
		____temp_145 = self.room.story.dog -- 5017
	end -- 5017
	local dog = ____temp_145 -- 5017
	if dog == nil then -- 5017
		self.inBrushCover = false -- 5019
		return -- 5020
	end -- 5020
	local p = self.player -- 5022
	local ox = self.ox -- 5023
	local ddx = p.x - self.dogX -- 5024
	local ddz = p.depth - self.dogDepth -- 5025
	local dist = math.sqrt(ddx * ddx + ddz * ddz) -- 5026
	local inBurrowCover = self:insideBurrow() -- 5027
	local inBrushCover = self:isInBrushCover() -- 5028
	self.inBrushCover = inBrushCover -- 5029
	local sheltered = inBurrowCover or inBrushCover -- 5030
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 5031
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 5032
	local earNeedTicks = inDitchSprint and 12 or 18 -- 5033
	if self.dogState == "patrol" then -- 5033
		local world = self:npcNavWorld(false) -- 5035
		local prevX = self.dogX -- 5036
		local prevD = self.dogDepth -- 5037
		local stepX = self.dogDir * dog.speed * dt -- 5038
		local resX = moveNpcX( -- 5039
			world, -- 5039
			self.dogX, -- 5039
			0, -- 5039
			self.dogDepth, -- 5039
			32, -- 5039
			38, -- 5039
			9, -- 5039
			stepX -- 5039
		) -- 5039
		self.dogX = resX.x -- 5040
		if resX.blocked or self.dogX <= dog.x0 then -- 5040
			if self.dogX < dog.x0 then -- 5040
				self.dogX = dog.x0 -- 5042
			end -- 5042
			self.dogDir = 1 -- 5043
		elseif self.dogX >= dog.x1 then -- 5043
			self.dogX = dog.x1 -- 5045
			self.dogDir = -1 -- 5046
		end -- 5046
		local depthReturn = DOG_DEPTH - self.dogDepth -- 5048
		if math.abs(depthReturn) > 0.5 then -- 5048
			local maxD = dog.speed * 0.6 * dt -- 5050
			local resD = moveNpcDepth( -- 5051
				world, -- 5051
				self.dogX, -- 5051
				0, -- 5051
				self.dogDepth, -- 5051
				32, -- 5051
				38, -- 5051
				9, -- 5051
				math.max( -- 5051
					-maxD, -- 5051
					math.min(maxD, depthReturn) -- 5051
				), -- 5051
				9 -- 5051
			) -- 5051
			self.dogDepth = resD.depth -- 5052
		end -- 5052
		self.dogVx = dt > 0 and (self.dogX - prevX) / dt or 0 -- 5054
		self.dogDepthSpeed = dt > 0 and (self.dogDepth - prevD) / dt or 0 -- 5055
		local moving = math.abs(p.vx) > 1 or math.abs(p.depthSpeed) > 1 or not p.onGround -- 5056
		local twigOffsets = {235, 455, 865, 1115} -- 5057
		local nearTwig = false -- 5058
		local ti = 0 -- 5059
		do -- 5059
			ti = 0 -- 5060
			while ti < #twigOffsets do -- 5060
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and math.abs(p.depth + 6) <= 24 and p.y <= 8 then -- 5060
					nearTwig = true -- 5062
					break -- 5063
				end -- 5063
				ti = ti + 1 -- 5060
			end -- 5060
		end -- 5060
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 5066
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 5066
			self.dogState = "ear" -- 5068
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 5069
			self.dogTargetX = p.x -- 5070
			self.dogTargetDepth = p.depth -- 5071
			self.dogVx = 0 -- 5072
			self.dogDepthSpeed = 0 -- 5073
			resetNavState(self.dogNav) -- 5074
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 5075
		end -- 5075
		return -- 5077
	end -- 5077
	if self.dogState == "ear" then -- 5077
		self.dogVx = 0 -- 5080
		self.dogDepthSpeed = 0 -- 5081
		if sheltered then -- 5081
			self.dogState = "sniff" -- 5083
			self.dogT = 45 -- 5084
			self:flashSet(inBrushCover and "藏进草丛 · 狗顿住了" or "钻进遮蔽 · 狗顿住了", 0.9) -- 5085
			return -- 5086
		end -- 5086
		self.dogT = self.dogT - 1 -- 5088
		if self.dogT <= 0 then -- 5088
			self.dogState = "chase" -- 5090
			self.dogTargetX = p.x -- 5091
			self.dogTargetDepth = p.depth -- 5092
			resetNavState(self.dogNav) -- 5093
			self:flashSet("狗追来了", 1.4) -- 5094
		end -- 5094
		return -- 5096
	end -- 5096
	if self.dogState == "chase" then -- 5096
		self.dogTargetX = p.x -- 5099
		self.dogTargetDepth = p.depth -- 5100
		local moved = self:moveNpcOnPlane( -- 5101
			self.dogX, -- 5101
			self.dogDepth, -- 5101
			p.x, -- 5101
			p.depth, -- 5101
			dog.speed * 1.4, -- 5101
			dt, -- 5101
			16, -- 5101
			9, -- 5101
			38, -- 5101
			self.dogNav -- 5101
		) -- 5101
		self.dogX = moved.x -- 5102
		self.dogDepth = moved.depth -- 5103
		self.dogVx = moved.vx -- 5104
		self.dogDepthSpeed = moved.depthSpeed -- 5105
		if moved.movedDirX ~= 0 then -- 5105
			self.dogDir = moved.movedDirX -- 5107
		end -- 5107
		if not sheltered and math.abs(p.x - self.dogX) < 18 and inReachDepth(p.depth, self.dogDepth) and math.abs(p.y) < 40 then -- 5107
			self:caught() -- 5110
			self.dogState = "sniff" -- 5111
			self.dogT = 60 -- 5112
			self.dogVx = 0 -- 5113
			self.dogDepthSpeed = 0 -- 5114
			resetNavState(self.dogNav) -- 5115
		elseif dist > effectiveRange * 1.5 or sheltered or moved.blockedHold and self.dogNav.stuckTicks >= 45 then -- 5115
			self.dogState = "sniff" -- 5117
			self.dogT = 60 -- 5118
			self.dogVx = 0 -- 5119
			self.dogDepthSpeed = 0 -- 5120
			resetNavState(self.dogNav) -- 5121
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or (inBrushCover and "高草丛遮住身形 · 狗停下了" or "狗停下了"), 0.9) -- 5122
		end -- 5122
		return -- 5124
	end -- 5124
	if self.dogState == "sniff" then -- 5124
		self.dogVx = 0 -- 5127
		self.dogDepthSpeed = 0 -- 5128
		self.dogT = self.dogT - 1 -- 5129
		if self.dogT <= 0 then -- 5129
			self.dogState = "back" -- 5131
			resetNavState(self.dogNav) -- 5132
		end -- 5132
		return -- 5134
	end -- 5134
	local moved = self:moveNpcOnPlane( -- 5137
		self.dogX, -- 5137
		self.dogDepth, -- 5137
		dog.x0, -- 5137
		DOG_DEPTH, -- 5137
		dog.speed, -- 5137
		dt, -- 5137
		16, -- 5137
		9, -- 5137
		38, -- 5137
		self.dogNav -- 5137
	) -- 5137
	self.dogX = moved.x -- 5138
	self.dogDepth = moved.depth -- 5139
	self.dogVx = moved.vx -- 5140
	self.dogDepthSpeed = moved.depthSpeed -- 5141
	if moved.movedDirX ~= 0 then -- 5141
		self.dogDir = moved.movedDirX -- 5143
	end -- 5143
	if moved.arrived or moved.blockedHold then -- 5143
		if moved.arrived then -- 5143
			self.dogX = dog.x0 -- 5147
			self.dogDepth = DOG_DEPTH -- 5148
		end -- 5148
		self.dogState = "patrol" -- 5150
		resetNavState(self.dogNav) -- 5151
	end -- 5151
end -- 5016
function Play.prototype.stepForestRoute(self) -- 5156
	local p = self.player -- 5157
	local ox = self.ox -- 5158
	if self.forestPath == "" then -- 5158
		if self:insideBurrow() then -- 5158
			self.forestPath = "burrow" -- 5161
			self.run.story.segments.forest_burrow = true -- 5162
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 5163
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 5164
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 5164
			self.forestPath = "ditch" -- 5166
			self.run.story.segments.forest_ditch = true -- 5167
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 5168
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 5169
		end -- 5169
	end -- 5169
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 5169
		self.waterSeen = true -- 5173
		self.run.story.segments.water_lantern = true -- 5174
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 5175
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 5176
	end -- 5176
end -- 5156
function Play.prototype.caught(self) -- 5180
	self.caughtT = 1 -- 5181
	self:flashSet("被抓 · 回到安全点", 1.6) -- 5182
end -- 5180
function Play.prototype.recoverFromCaught(self) -- 5186
	local p = self.player -- 5187
	p.x = self.ox + (self.room.key == "tutorial" and 1310 or 150) -- 5189
	p.y = 0 -- 5190
	p.depth = 0 -- 5191
	p.depthSpeed = 0 -- 5192
	p.vy = 0 -- 5193
	p.vx = 0 -- 5194
	p.onGround = true -- 5195
	self.bottleFly = nil -- 5196
	self.bottleLandT = 0 -- 5197
	self.bottleTargetX = -1 -- 5198
	self.bottleTargetY = 0 -- 5199
	self.bottleSurfaceY = -1 -- 5200
	if (self.room.key == "village" or self.room.key == "tutorial") and self.room.scavenger ~= nil then -- 5200
		self.scavX = self.room.scavenger.x0 -- 5202
		self.scavDepth = SCAVENGER_DEPTH -- 5203
		self.scavTargetDepth = SCAVENGER_DEPTH -- 5204
		self.scavVx = 0 -- 5205
		self.scavDepthSpeed = 0 -- 5206
		self.scavState = "patrol" -- 5207
		self.scavSee = 0 -- 5208
		self.scavChase = false -- 5209
		self.scavT = 0 -- 5210
		resetNavState(self.scavNav) -- 5211
	end -- 5211
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 5211
		self.dogX = self.room.story.dog.x0 -- 5214
		self.dogDepth = DOG_DEPTH -- 5215
		self.dogTargetDepth = DOG_DEPTH -- 5216
		self.dogVx = 0 -- 5217
		self.dogDepthSpeed = 0 -- 5218
		self.dogState = "patrol" -- 5219
		self.dogT = 0 -- 5220
		self.inBrushCover = false -- 5221
		resetNavState(self.dogNav) -- 5222
	end -- 5222
	self.cam.x = p.x -- 5224
	self.cam.y = p.y + CAM_LOOK_UP -- 5225
	self:flashSet("回到安全点", 1.2) -- 5226
end -- 5186
function Play.prototype.updateGate(self) -- 5230
	if self.room.key ~= "checkpoint" then -- 5230
		self.gateOpen = false -- 5232
		return -- 5233
	end -- 5233
	local function inZone(x) -- 5235
		return x >= self.ox + 792 -- 5235
	end -- 5235
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 5236
end -- 5230
function Play.prototype.addItem(self, kind) -- 5242
	local inv = self.run.inventory -- 5243
	if kind == "shield" then -- 5243
		if inv.shield >= TOOL_CAP then -- 5243
			return false -- 5246
		end -- 5246
		inv.shield = inv.shield + 1 -- 5248
		return true -- 5249
	end -- 5249
	if kind == "wedge" then -- 5249
		if inv.wedge >= CONSUMABLE_CAP then -- 5249
			return false -- 5253
		end -- 5253
		inv.wedge = inv.wedge + 1 -- 5255
		return true -- 5256
	end -- 5256
	if kind == "ammo" then -- 5256
		if inv.ammo >= CONSUMABLE_CAP then -- 5256
			return false -- 5260
		end -- 5260
		inv.ammo = inv.ammo + 1 -- 5262
		return true -- 5263
	end -- 5263
	if kind == "scrap" then -- 5263
		inv.scrap = inv.scrap + 1 -- 5267
		return true -- 5268
	end -- 5268
	if kind == "wood" then -- 5268
		inv.wood = inv.wood + 1 -- 5271
		return true -- 5272
	end -- 5272
	if kind == "bell" then -- 5272
		inv.bell = inv.bell + 1 -- 5275
		return true -- 5276
	end -- 5276
	if kind == "pass" then -- 5276
		inv.pass = inv.pass + 1 -- 5279
		return true -- 5280
	end -- 5280
	if kind == "quickbelt" then -- 5280
		inv.quickbelt = inv.quickbelt + 1 -- 5283
		return true -- 5284
	end -- 5284
	return false -- 5286
end -- 5242
function Play.prototype.findBox(self, id) -- 5289
	local i = 0 -- 5290
	do -- 5290
		i = 0 -- 5291
		while i < #self.boxes do -- 5291
			if self.boxes[i + 1].id == id then -- 5291
				return self.boxes[i + 1] -- 5293
			end -- 5293
			i = i + 1 -- 5291
		end -- 5291
	end -- 5291
	return nil -- 5296
end -- 5289
function Play.prototype.getScrapCraftRequiredTicks(self) -- 5300
	return math.max( -- 5301
		6, -- 5301
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5301
	) -- 5301
end -- 5300
function Play.prototype.canCraftWedgeFromScrap(self) -- 5305
	local inv = self.run.inventory -- 5306
	return not self.childMode and (self.isCampaign or self:isCityExplore()) and self.player.alive and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and not self.gripping and self:nearbyCampaignMechanism() == nil -- 5307
end -- 5305
function Play.prototype.getTacticalItemAction(self) -- 5313
	if not self.isCampaign and not self:isCityExplore() or self.childMode or not self.player.alive or self.paused or self.craftBench.active then -- 5313
		return nil -- 5319
	end -- 5319
	local inv = self.run.inventory -- 5321
	if inv.ammo > 0 and (self.reloadT > 0 or self.reloadOpen) then -- 5321
		return {kind = "ammo", label = "弹包", count = inv.ammo} -- 5323
	end -- 5323
	if self.reloadOpen then -- 5323
		return nil -- 5326
	end -- 5326
	if inv.wedge > 0 then -- 5326
		if self:findWedgeTarget() ~= nil then -- 5326
			return {kind = "wedge_reinforce", label = "钉楔", count = inv.wedge} -- 5330
		end -- 5330
		if self:isEscortRoom() then -- 5330
			return {kind = "wedge_place", label = "立楔", count = inv.wedge} -- 5333
		end -- 5333
	end -- 5333
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isCityExplore() and self.player.x >= 4400 and self.player.x <= 5040 or self:isEscortRoom() -- 5336
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 5336
		return {kind = "shield", label = "架盾", count = inv.shield} -- 5341
	end -- 5341
	if inv.pass > 0 and self.run.joined == false then -- 5341
		return {kind = "pass", label = "号牌", count = inv.pass} -- 5344
	end -- 5344
	return nil -- 5346
end -- 5313
function Play.prototype.useTacticalItem(self) -- 5350
	local action = self:getTacticalItemAction() -- 5351
	if action == nil then -- 5351
		return false -- 5353
	end -- 5353
	local inv = self.run.inventory -- 5355
	if action.kind == "ammo" then -- 5355
		return self:useAmmoPack() -- 5357
	end -- 5357
	if action.kind == "wedge_reinforce" then -- 5357
		local w = self:findWedgeTarget() -- 5360
		if w == nil then -- 5360
			return false -- 5361
		end -- 5361
		local ____opt_146 = w.breakable -- 5361
		local extraHp = (____opt_146 and ____opt_146.wedgeHp or 1) + self:talentRank("salvage") -- 5362
		if w.breakable ~= nil then -- 5362
			local ____w_breakable_148, ____hp_149 = w.breakable, "hp" -- 5362
			____w_breakable_148[____hp_149] = ____w_breakable_148[____hp_149] + extraHp -- 5364
		end -- 5364
		inv.wedge = inv.wedge - 1 -- 5366
		self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 5367
		self:flashSet( -- 5369
			extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 5369
			1.2 -- 5369
		) -- 5369
		self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 5370
		self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 5371
		return true -- 5372
	end -- 5372
	if action.kind == "wedge_place" then -- 5372
		local p = self.player -- 5375
		local wx = math.max( -- 5376
			self.room.minX + 64, -- 5376
			math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 5376
		) -- 5376
		local hp = 1 + self:talentRank("salvage") -- 5377
		self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 5378
		local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 5379
		local ____self_boxes_150 = self.boxes -- 5379
		____self_boxes_150[#____self_boxes_150 + 1] = { -- 5380
			x0 = wx - 12, -- 5381
			x1 = wx + 12, -- 5382
			y0 = p.y, -- 5383
			y1 = p.y + 48, -- 5384
			depth = {min = p.depth - 20, max = p.depth + 20}, -- 5385
			label = "立起的木楔掩体", -- 5386
			id = wid, -- 5387
			breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 5388
		} -- 5388
		inv.wedge = inv.wedge - 1 -- 5390
		self:flashSet( -- 5391
			"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 5391
			1.2 -- 5391
		) -- 5391
		self:log("立木楔掩体") -- 5392
		self:emit("interactUsed", {kind = "wedge", x = wx}) -- 5393
		return true -- 5394
	end -- 5394
	if action.kind == "shield" then -- 5394
		local p = self.player -- 5397
		local shHp = 1 + self:talentRank("salvage") -- 5398
		self.bracedShield = { -- 5399
			x = p.x + p.facing * 26, -- 5399
			y = p.y, -- 5399
			w = 30, -- 5399
			h = 64, -- 5399
			hp = shHp -- 5399
		} -- 5399
		local ____self_boxes_151 = self.boxes -- 5399
		____self_boxes_151[#____self_boxes_151 + 1] = { -- 5400
			x0 = self.bracedShield.x - 15, -- 5401
			x1 = self.bracedShield.x + 15, -- 5401
			y0 = p.y, -- 5402
			y1 = p.y + 64, -- 5402
			depth = {min = -46, max = 46}, -- 5402
			label = "架起的残盾", -- 5402
			id = "braced_shield", -- 5402
			soft = true -- 5403
		} -- 5403
		inv.shield = inv.shield - 1 -- 5405
		self:flashSet( -- 5406
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 5406
			1.2 -- 5406
		) -- 5406
		self:log("架残盾") -- 5407
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 5408
		return true -- 5409
	end -- 5409
	if action.kind == "pass" then -- 5409
		inv.pass = inv.pass - 1 -- 5412
		self.run.joined = true -- 5413
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 5414
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 5415
		return true -- 5416
	end -- 5416
	return false -- 5418
end -- 5350
function Play.prototype.findWedgeTarget(self) -- 5422
	local best = nil -- 5423
	local bestD = 0 -- 5424
	local i = 0 -- 5425
	do -- 5425
		i = 0 -- 5426
		while i < #self.boxes do -- 5426
			do -- 5426
				local b = self.boxes[i + 1] -- 5427
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 5427
					goto __continue851 -- 5429
				end -- 5429
				local ____temp_154 = b.id ~= nil -- 5431
				if ____temp_154 then -- 5431
					local ____opt_152 = self.run.props[b.id] -- 5431
					____temp_154 = (____opt_152 and ____opt_152.wedge) == true -- 5431
				end -- 5431
				if ____temp_154 then -- 5431
					goto __continue851 -- 5432
				end -- 5432
				if not self:nearBox(b, 26) then -- 5432
					goto __continue851 -- 5435
				end -- 5435
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 5437
				if best == nil or d < bestD then -- 5437
					best = b -- 5439
					bestD = d -- 5440
				end -- 5440
			end -- 5440
			::__continue851:: -- 5440
			i = i + 1 -- 5426
		end -- 5426
	end -- 5426
	return best -- 5443
end -- 5422
function Play.prototype.stepCraft(self, input) -- 5451
	local inv = self.run.inventory -- 5452
	local required = math.max( -- 5453
		6, -- 5453
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 5453
	) -- 5453
	if self.craftT > 0 then -- 5453
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 5453
			self.craftT = 0 -- 5457
			self:flashSet("制作中断", 0.8) -- 5458
			return true -- 5459
		end -- 5459
		self.craftT = self.craftT + 1 -- 5461
		if self.craftT >= required then -- 5461
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 5461
				inv.scrap = inv.scrap - 1 -- 5464
				inv.wedge = inv.wedge + 1 -- 5465
				self:flashSet("制得木楔", 1.2) -- 5466
				self:log("制木楔") -- 5467
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 5468
			end -- 5468
			self.craftT = 0 -- 5470
		end -- 5470
		return true -- 5472
	end -- 5472
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:nearbyCampaignMechanism() == nil then -- 5472
		self.craftT = 1 -- 5475
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 5476
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 5477
		return true -- 5478
	end -- 5478
	return false -- 5480
end -- 5451
function Play.prototype.nearBox(self, b, reach) -- 5483
	local p = self.player -- 5484
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 5485
end -- 5483
function Play.prototype.nearbyCampaignMechanism(self) -- 5491
	if not self.isCampaign and not self:isCityExplore() or self.paused or not self.player.alive or self.reloadOpen or self.craftBench.active then -- 5491
		return nil -- 5492
	end -- 5492
	local p = self.player -- 5493
	local best = nil -- 5494
	local bestD = 1000000000 -- 5495
	local i = 0 -- 5496
	do -- 5496
		i = 0 -- 5497
		while i < #self.boxes do -- 5497
			do -- 5497
				local b = self.boxes[i + 1] -- 5498
				if b.interact == nil or b.broken == true or b.hidden == true then -- 5498
					goto __continue866 -- 5500
				end -- 5500
				if not self:nearBox(b, b.interact.reach or 27) then -- 5500
					goto __continue866 -- 5503
				end -- 5503
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 5505
				if d < bestD then -- 5505
					bestD = d -- 5507
					best = b -- 5508
				end -- 5508
			end -- 5508
			::__continue866:: -- 5508
			i = i + 1 -- 5497
		end -- 5497
	end -- 5497
	return best -- 5511
end -- 5491
function Play.prototype.stepCampaign(self, dt, input) -- 5515
	local wr = self.room -- 5516
	local p = self.player -- 5517
	if self.reloadT > 0 then -- 5517
		self.reloadT = self.reloadT - 1 -- 5519
	end -- 5519
	if self.bracedShield ~= nil then -- 5519
		self.bracedShield.x = p.x + p.facing * 26 -- 5523
		self.bracedShield.y = p.y -- 5524
		local shBox = __TS__ArrayFind( -- 5525
			self.boxes, -- 5525
			function(____, b) return b.id == "braced_shield" end -- 5525
		) -- 5525
		if shBox ~= nil then -- 5525
			shBox.x0 = self.bracedShield.x - 15 -- 5527
			shBox.x1 = self.bracedShield.x + 15 -- 5528
			shBox.y0 = self.bracedShield.y -- 5529
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 5530
		end -- 5530
	end -- 5530
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x >= wr.minX + 160 and p.x < wr.minX + 330 and p.depth <= -24 then -- 5530
		self.run.route = "drygoods" -- 5536
		local ____self_run_157 = self.run -- 5537
		local ____opt_155 = self.run.props.s2_board -- 5537
		____self_run_157.joined = (____opt_155 and ____opt_155.broken) == true -- 5537
		self:flashSet(self.run.joined and "转布行线 · 小满同行" or "转布行线 · 放下窗板让小满汇合", 1.5) -- 5538
		self:log("转布行线") -- 5539
	end -- 5539
	if wr.key == "north_road" then -- 5539
		self.northSegment = p.x >= wr.minX + 3600 and 2 or (p.x >= wr.minX + 1900 and 1 or 0) -- 5543
		if not self.northCarryDone and not self.carryOn and p.x >= wr.minX + 760 then -- 5543
			self.northCarryDone = true -- 5545
			self.carryOn = true -- 5546
			self.run.story.carry = true -- 5547
			self:carryPose() -- 5548
			self.checkpoint = 760 -- 5549
			self:captureCheckpoint(760) -- 5550
			self:flashSet("背起小满 · 沿北山道突围", 1.8) -- 5551
			self:emit("carryStart", {x = p.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 5552
			if self.storyRoute == "soldier" then -- 5552
				self:triggerNorthRoadDraft("north_road_a") -- 5554
			end -- 5554
		end -- 5554
		if not self.northBenchRestDone and p.x >= wr.minX + 2460 then -- 5554
			self.northBenchRestDone = true -- 5558
			self.carryOn = false -- 5559
			self.run.story.carry = false -- 5560
			self:placeActorSafely(self.partner, 2508, 0, 14) -- 5561
			self.checkpoint = 2480 -- 5562
			self:captureCheckpoint(2480) -- 5563
			self:flashSet("山腰避风棚 · 放下小满歇口气", 1.8) -- 5564
			self:startStoryDialog("north_bench_rest", INTERACTIVE_STORY_SEQUENCES.north_bench_rest) -- 5565
		end -- 5565
		if input.interact.pressed and self:inCraftBenchReach() then -- 5565
			self:openCraftBench() -- 5568
			return -- 5569
		end -- 5569
		if self.northBenchRestDone and not self.carryOn and p.x >= wr.minX + 3080 then -- 5569
			self.carryOn = true -- 5572
			self.run.story.carry = true -- 5573
			self:carryPose() -- 5574
			self.checkpoint = 3140 -- 5575
			self:captureCheckpoint(3140) -- 5576
			self:flashSet("重新背起小满 · 破晓赴北塔", 1.6) -- 5577
			if self.storyRoute == "soldier" then -- 5577
				self:triggerNorthRoadDraft("north_road_b") -- 5579
			end -- 5579
		end -- 5579
		if p.x >= wr.minX + 3600 and self.run.story.segments.draft_north_road_c ~= true then -- 5579
			if self.checkpoint < 3600 then -- 5579
				self.checkpoint = 3620 -- 5584
				self:captureCheckpoint(3620) -- 5585
			end -- 5585
			if self.storyRoute == "soldier" then -- 5585
				self:triggerNorthRoadDraft("north_road_c") -- 5588
			end -- 5588
		end -- 5588
	end -- 5588
	if wr.key == "escort3" then -- 5588
		if input.interact.pressed and self:inCraftBenchReach() then -- 5588
			self:openCraftBench() -- 5594
			return -- 5595
		end -- 5595
		local ____temp_160 = self.storyRoute == "soldier" -- 5597
		if ____temp_160 then -- 5597
			local ____opt_158 = self.run.story.talents -- 5597
			____temp_160 = (____opt_158 and ____opt_158.deferred) == true -- 5597
		end -- 5597
		if ____temp_160 and p.x >= wr.minX + 940 then -- 5597
			self:triggerDeferredEscort3Draft() -- 5598
		end -- 5598
	end -- 5598
	local i = 0 -- 5602
	do -- 5602
		i = 0 -- 5603
		while i < #self.pickups do -- 5603
			do -- 5603
				local pk = self.pickups[i + 1] -- 5604
				if self.run.taken[pk.id] == true then -- 5604
					goto __continue890 -- 5606
				end -- 5606
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 18, max = (pk.depth or 0) + 18}, ACTOR_DEPTH_HALF) -- 5608
				local dy = math.abs(pk.y - p.y) -- 5609
				if math.abs(pk.x - p.x) >= 44 or dy >= 56 or not sameDepth then -- 5609
					__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5611
					goto __continue890 -- 5612
				end -- 5612
				if not self:addItem(pk.kind) then -- 5612
					if not self.rejectedPickupsInReach[pk.id] then -- 5612
						self.rejectedPickupsInReach[pk.id] = true -- 5617
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 5618
						self:log("满包拒绝 " .. pk.kind) -- 5619
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 5620
					end -- 5620
					goto __continue890 -- 5622
				end -- 5622
				__TS__Delete(self.rejectedPickupsInReach, pk.id) -- 5624
				self.run.taken[pk.id] = true -- 5625
				self:flashSet("拾取 " .. pk.label, 1) -- 5626
				self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 5627
				self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 5628
			end -- 5628
			::__continue890:: -- 5628
			i = i + 1 -- 5603
		end -- 5603
	end -- 5603
	self.calmConsumed = false -- 5631
	local ____temp_166 = self.partner.alive and self.run.joined -- 5632
	if ____temp_166 then -- 5632
		local ____opt_161 = self.room.campaign -- 5632
		local ____temp_165 = (____opt_161 and ____opt_161.chapter) == "S" -- 5633
		if not ____temp_165 then -- 5633
			local ____opt_163 = self.room.campaign -- 5633
			____temp_165 = (____opt_163 and ____opt_163.chapter) == "C" -- 5633
		end -- 5633
		____temp_166 = ____temp_165 or self:isCityExplore() -- 5632
	end -- 5632
	if ____temp_166 and (self.escort.fear > 0 or self.escort.state ~= "follow") then -- 5632
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 5635
		local hadK1 = self.escort.knock1 -- 5636
		local hadK2 = self.escort.knock2 -- 5637
		self.calmConsumed = self.escort:update( -- 5638
			input, -- 5638
			p.x, -- 5638
			p.facing, -- 5638
			self.partner.x, -- 5638
			dist, -- 5638
			p.depth, -- 5638
			self.partner.depth -- 5638
		) -- 5638
		if not hadK1 and self.escort.knock1 then -- 5638
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 5640
		end -- 5640
		if not hadK2 and self.escort.knock2 then -- 5640
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 5643
		end -- 5643
		self.partner.crouch = self.escort.crouchPose -- 5645
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 5646
	end -- 5646
	local cartOwnsInteract = self.room.cart.bodyW > 0 and not self.cartDocked and (self.gripping or self:cartHandleInReach()) -- 5648
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed and not cartOwnsInteract then -- 5648
		self:campaignInteract() -- 5650
	end -- 5650
	self:stepCampaignCart(dt, input) -- 5652
	self:stepCampaignGoal() -- 5653
	self:campaignCheckpoint() -- 5654
end -- 5515
function Play.prototype.campaignCheckpoint(self) -- 5658
	local i = 0 -- 5659
	do -- 5659
		i = 0 -- 5660
		while i < #self.room.marks do -- 5660
			do -- 5660
				local m = self.room.marks[i + 1] -- 5661
				if m.kind ~= 0 then -- 5661
					goto __continue901 -- 5663
				end -- 5663
				local dx = self.player.x - m.x -- 5665
				local dy = self.player.y - m.y -- 5666
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 5666
					self.checkpoint = m.x -- 5668
					self:captureCheckpoint(m.x) -- 5669
					self:flashSet("检查点", 1) -- 5670
				end -- 5670
			end -- 5670
			::__continue901:: -- 5670
			i = i + 1 -- 5660
		end -- 5660
	end -- 5660
end -- 5658
function Play.prototype.campaignInteract(self) -- 5676
	local b = self:nearbyCampaignMechanism() -- 5677
	if b ~= nil then -- 5677
		self:useInteract(b) -- 5679
		return -- 5680
	end -- 5680
	if self:useTacticalItem() then -- 5680
		return -- 5683
	end -- 5683
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 5685
end -- 5676
function Play.prototype.useInteract(self, b) -- 5688
	local kind = b.interact == nil and "" or b.interact.kind -- 5689
	local wr = self.room -- 5690
	if kind == "open_board" then -- 5690
		b.broken = true -- 5692
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 5693
		for ____, cover in ipairs(self.boxes) do -- 5694
			if cover.id == "s2_board_cover" then -- 5694
				cover.broken = false -- 5696
				cover.hidden = false -- 5697
			end -- 5697
		end -- 5697
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 5700
		self.run.joined = true -- 5701
		self:flashSet("放下窗板 · 小满跟上", 1.4) -- 5702
		self:log("放下窗板") -- 5703
		self:emit("interactUsed", {kind = "open_board", x = b.x0}) -- 5704
		return -- 5705
	end -- 5705
	if kind == "lower_curtain" then -- 5705
		for ____, curtain in ipairs(self.boxes) do -- 5708
			if curtain.id == "c2_curtain" then -- 5708
				curtain.broken = false -- 5710
				curtain.hidden = false -- 5711
			end -- 5711
		end -- 5711
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 5714
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 5715
		self:log("放下木帘") -- 5716
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 5717
		return -- 5718
	end -- 5718
	if kind == "raise_latch" then -- 5718
		local isGranaryLatch = wr.key == "c2-granary" or wr.key == "city_night" and b.id == "c2_latch" -- 5721
		if isGranaryLatch and not self.cartDocked then -- 5721
			self:flashSet("车轮还没入窝 · 先把红布板车推到底", 1.2) -- 5723
			return -- 5724
		end -- 5724
		b.broken = true -- 5726
		self.objectiveDone = true -- 5727
		if wr.key == "c1-yard" or wr.key == "city_night" and b.id == "c1_latch" then -- 5727
			self.run.c1Latch = true -- 5730
			self.run.joined = true -- 5731
			for ____, door in ipairs(self.boxes) do -- 5732
				if door.id == "c1_door" then -- 5732
					door.broken = true -- 5734
				end -- 5734
			end -- 5734
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 5737
		else -- 5737
			self.run.c2Latch = true -- 5739
			self.run.joined = true -- 5740
			for ____, door in ipairs(self.boxes) do -- 5741
				if door.id == "c2_gate_door" then -- 5741
					door.broken = true -- 5743
				end -- 5743
			end -- 5743
			self.run.props.c2_gate_door = {broken = true, hp = 0, wedge = false} -- 5746
		end -- 5746
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 5748
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 5749
		self:log("抬闩") -- 5750
		self:flashSet("抬闩 · 通路打开", 1.4) -- 5751
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 5752
	end -- 5752
end -- 5688
function Play.prototype.stepCampaignCart(self, dt, input) -- 5757
	local wr = self.room -- 5758
	local c = wr.cart -- 5759
	if c.bodyW <= 0 then -- 5759
		return -- 5761
	end -- 5761
	local p = self.player -- 5763
	local handleX = self.cartAxle + c.handleOffset -- 5764
	if not self.gripping then -- 5764
		local ____temp_167 -- 5766
		if wr.key == "city_night" then -- 5766
			____temp_167 = self.run.c2Latch == true -- 5766
		else -- 5766
			____temp_167 = self.objectiveDone -- 5766
		end -- 5766
		local cartBlocked = ____temp_167 -- 5766
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not cartBlocked then -- 5766
			self.gripping = true -- 5769
			self:flashSet("握住车柄 · 往右推车", 1) -- 5770
		end -- 5770
		return -- 5772
	end -- 5772
	if input.interact.pressed then -- 5772
		self.gripping = false -- 5775
		self:flashSet("松手", 0.5) -- 5776
		return -- 5777
	end -- 5777
	if not self.cartDocked then -- 5777
		if input.moveX ~= 0 and not self:stuckCart() then -- 5777
			self.cartAxle = math.max( -- 5781
				c.startX, -- 5781
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 5781
			) -- 5781
		end -- 5781
		local curtainBox = __TS__ArrayFind( -- 5785
			self.boxes, -- 5785
			function(____, b) return b.id == "c2_curtain" end -- 5785
		) -- 5785
		local cartSpan = math.max(1, c.endX - c.startX) -- 5786
		local expMin = curtainBox ~= nil and curtainBox.x0 or c.startX + cartSpan * 0.28 -- 5787
		local expMax = curtainBox ~= nil and curtainBox.x1 or c.startX + cartSpan * 0.65 -- 5788
		if not self.cartExposed and self.cartAxle >= expMin and self.cartAxle <= expMax then -- 5788
			self.cartExposed = true -- 5790
			local gun = nil -- 5791
			local gunIdx = -1 -- 5792
			local bestGunD = 1000000000 -- 5793
			local gi = 0 -- 5794
			do -- 5794
				gi = 0 -- 5795
				while gi < #self.enemies do -- 5795
					do -- 5795
						local e = self.enemies[gi + 1] -- 5796
						if not e.alive or e.kind ~= "gunner" then -- 5796
							goto __continue936 -- 5798
						end -- 5798
						local d = math.abs(e.x - p.x) -- 5800
						if d <= 720 and math.abs((e.depth or 0) - p.depth) <= 110 and d < bestGunD then -- 5800
							bestGunD = d -- 5802
							gun = e -- 5803
							gunIdx = gi -- 5804
						end -- 5804
					end -- 5804
					::__continue936:: -- 5804
					gi = gi + 1 -- 5795
				end -- 5795
			end -- 5795
			if gun ~= nil then -- 5795
				gun.awake = true -- 5808
				gun.facing = p.x >= gun.x and 1 or -1 -- 5809
				self:spawnEnemyProjectile(gun, gunIdx, CAMPAIGN_FIRE_COOLDOWN) -- 5810
			end -- 5810
		end -- 5810
		p.x = self.cartAxle + c.handleOffset -- 5813
		p.y = c.baseY -- 5814
		p.depth = c.depth or 0 -- 5815
		p.vx = 0 -- 5816
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 5816
			self.cartAxle = c.endX -- 5818
			self.cartDocked = true -- 5819
			self.gripping = false -- 5820
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 5821
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 5822
			self:flashSet("车轮入窝", 1.2) -- 5823
			self:log("车轮入窝") -- 5824
		end -- 5824
	end -- 5824
end -- 5757
function Play.prototype.stuckCart(self) -- 5830
	local i = 0 -- 5831
	do -- 5831
		i = 0 -- 5832
		while i < #self.boxes do -- 5832
			do -- 5832
				local b = self.boxes[i + 1] -- 5833
				if b.broken == true or b.breakable == nil or b.soft == true then -- 5833
					goto __continue943 -- 5835
				end -- 5835
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 5837
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 5837
					return true -- 5839
				end -- 5839
			end -- 5839
			::__continue943:: -- 5839
			i = i + 1 -- 5832
		end -- 5832
	end -- 5832
	return false -- 5842
end -- 5830
function Play.prototype.stepCampaignGoal(self) -- 5846
	local wr = self.room -- 5847
	local c = wr.campaign -- 5848
	if c == nil then -- 5848
		return -- 5850
	end -- 5850
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 5850
		self.objectiveDone = true -- 5853
	end -- 5853
	if c.goal == "reach_exit" then -- 5853
		self.objectiveDone = true -- 5856
	end -- 5856
	if not self.objectiveDone then -- 5856
		return -- 5859
	end -- 5859
	local p = self.player -- 5861
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 5862
	if p.x < c.exitX then -- 5862
		return -- 5864
	end -- 5864
	if not partnerOk then -- 5864
		if self.flash == "" then -- 5864
			self:flashSet(not self.run.joined and "先完成机关让小满汇合" or "等小满跟上一起出关", 1.2) -- 5868
		end -- 5868
		return -- 5870
	end -- 5870
	if self.run.story.segments[wr.key] ~= true then -- 5870
		self.run.story.segments[wr.key] = true -- 5874
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 5875
	end -- 5875
	if wr.key == "escort5" or wr.key == "north_road" then -- 5875
		self.run.story.segments.escort5 = true -- 5879
		self.escortDone = true -- 5880
		self.run.story.escortDone = true -- 5881
	end -- 5881
	if c.next ~= nil and c.next ~= "" then -- 5881
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 5884
		self:flashSet("过关 · " .. c.next, 1.2) -- 5885
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 5885
		self:requestRoom("gate", "军粮棚出口") -- 5888
		self:flashSet("出军粮棚 · 城门", 1.4) -- 5889
	elseif not self.run.finished then -- 5889
		self.run.finished = true -- 5891
		self:flashSet( -- 5892
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 5892
			2 -- 5892
		) -- 5892
		self:log("军粮棚清完 · 回城门") -- 5893
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 5894
	end -- 5894
end -- 5846
function Play.prototype.stepCampaignPartner(self, dt) -- 5899
	local a = self.partner -- 5900
	local wr = self.room -- 5901
	local cp = wr.companion -- 5902
	if not a.alive then -- 5902
		return -- 5904
	end -- 5904
	local p = self.player -- 5906
	if self.craftBench.active then -- 5906
		a.vx = 0 -- 5909
		a.depthSpeed = 0 -- 5910
		return -- 5911
	end -- 5911
	if self.escort.stopped or self.escort.state == "sheltered" then -- 5911
		a.vx = 0 -- 5915
		a.depthSpeed = 0 -- 5916
		a.crouch = true -- 5917
		a.h = CHILD_CROUCH_H -- 5918
		resetNavState(self.partnerNav) -- 5919
		self:fallY(a, dt) -- 5920
		return -- 5921
	end -- 5921
	local wait = false -- 5923
	local followFace = self:updatePartnerFollowFacing(dt) -- 5924
	local targetX = cp == nil and p.x - 70 or p.x - followFace * 70 -- 5925
	local targetDepth = p.depth -- 5926
	if self.escort.state == "seekCover" then -- 5926
		wait = true -- 5928
		targetX = self.escort.targetX -- 5929
		targetDepth = self.escort.targetDepth -- 5930
	elseif self.run.joined == false then -- 5930
		wait = true -- 5932
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5933
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5934
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 5934
		wait = true -- 5936
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5937
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5938
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 5938
		wait = true -- 5940
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 5941
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 5942
	end -- 5942
	local bypass = cp and cp.groundBypass -- 5944
	if bypass ~= nil then -- 5944
		if wait and not self.cartDocked and a.x < targetX - 18 then -- 5944
			targetX = math.min( -- 5948
				targetX, -- 5948
				math.max(a.x, p.x - 52) -- 5948
			) -- 5948
		end -- 5948
		local approachesBypass = a.x >= bypass.x0 - 80 and a.x <= bypass.x1 + 80 and math.max(a.x, targetX) >= bypass.x0 - a.w * 0.5 and math.min(a.x, targetX) <= bypass.x1 + a.w * 0.5 -- 5950
		local walkDepth = approachesBypass and (cp and cp.waitDepth or LANE_DEPTH.upper) or 0 -- 5953
		local depthStep = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 5954
		local lastDepth = a.depth -- 5955
		local lastX = a.x -- 5956
		a.h = CHILD_H -- 5957
		a.crouch = false -- 5958
		self:slideDepth( -- 5959
			a, -- 5959
			math.max( -- 5959
				-depthStep, -- 5959
				math.min(depthStep, walkDepth - lastDepth) -- 5959
			) -- 5959
		) -- 5959
		local dx = targetX - a.x -- 5960
		if math.abs(dx) > (wait and 18 or 74) then -- 5960
			local speed = not wait and math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5962
			a.facing = dx > 0 and 1 or -1 -- 5963
			self:slideX( -- 5964
				a, -- 5964
				a.facing * math.min( -- 5964
					math.abs(dx), -- 5964
					speed * dt -- 5964
				) -- 5964
			) -- 5964
		end -- 5964
		a.depthSpeed = dt > 0 and (a.depth - lastDepth) / dt or 0 -- 5966
		a.vx = dt > 0 and (a.x - lastX) / dt or 0 -- 5967
		self:fallY(a, dt) -- 5968
		return -- 5969
	end -- 5969
	local world = self:npcNavWorld(false) -- 5971
	local stopTol = wait and 18 or 74 -- 5972
	local goalX = targetX -- 5973
	local goalDepth = targetDepth -- 5974
	if not wait then -- 5974
		local safe = projectSafeTarget( -- 5976
			world, -- 5976
			targetX, -- 5976
			targetDepth, -- 5976
			p.x, -- 5976
			p.depth, -- 5976
			a.y, -- 5976
			a.w, -- 5976
			CHILD_H, -- 5976
			ACTOR_DEPTH_HALF -- 5976
		) -- 5976
		goalX = safe.x -- 5977
		goalDepth = safe.depth -- 5978
	end -- 5978
	local dx = goalX - a.x -- 5980
	local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 5981
	local res = stepNpcNav25D(world, { -- 5982
		x = a.x, -- 5983
		y = a.y, -- 5984
		depth = a.depth, -- 5985
		w = a.w, -- 5986
		h = CHILD_H, -- 5987
		halfD = ACTOR_DEPTH_HALF, -- 5988
		targetX = goalX, -- 5989
		targetDepth = goalDepth, -- 5990
		moveSpeed = speed, -- 5991
		depthSpeed = CHILD_SPEED * DEPTH_SPEED_RATIO, -- 5992
		dt = dt, -- 5993
		arriveX = stopTol, -- 5994
		arriveDepth = 2, -- 5995
		jumpableMaxH = 44, -- 5996
		allowJumpBlocked = true, -- 5997
		probeDist = 28, -- 5998
		stuckThreshold = 18 -- 5999
	}, self.partnerNav) -- 5999
	a.x = res.x -- 6001
	a.depth = res.depth -- 6002
	a.vx = res.vx -- 6003
	a.depthSpeed = res.depthSpeed -- 6004
	if res.movedDirX ~= 0 then -- 6004
		a.facing = res.movedDirX -- 6006
	end -- 6006
	if res.canJumpBlocker and a.onGround then -- 6006
		a.vy = CHILD_JUMP -- 6009
		a.onGround = false -- 6010
	end -- 6010
	self.partnerStuck = self.partnerNav.stuckTicks * dt -- 6012
	self.partnerLaneHold = 0 -- 6013
	a.h = CHILD_H -- 6014
	a.crouch = false -- 6015
	self:fallY(a, dt) -- 6016
end -- 5899
function Play.prototype.damagePlayer(self, enemyX, label, useGuardBonus) -- 6020
	if useGuardBonus == nil then -- 6020
		useGuardBonus = true -- 6020
	end -- 6020
	if self.invulnT > 0 then -- 6020
		return false -- 6022
	end -- 6022
	self.invulnT = INVULN_HIT_TICKS + (useGuardBonus and 15 * self:talentRank("guard") or 0) -- 6024
	self.craftT = 0 -- 6025
	self.hp = math.max(0, self.hp - 1) -- 6026
	self:emit("actorHit", { -- 6027
		target = "player", -- 6027
		amount = 1, -- 6027
		hp = self.hp, -- 6027
		maxHp = self.maxHp, -- 6027
		enemyX = enemyX -- 6027
	}) -- 6027
	if self.hp > 0 and (self.room.key == "city_night" or self.room.key == "gate") and self.hp * 100 < ____exports.GATE_ROUTE_PERCENT * self.maxHp and not self.gateWoundWarned then -- 6027
		self.gateWoundWarned = true -- 6030
		self:flashSet( -- 6031
			((("重伤预警 " .. tostring(self.hp)) .. "/") .. tostring(self.maxHp)) .. " · 低于80%将触发独行分流", -- 6031
			2 -- 6031
		) -- 6031
		self:emit("storyBeat", { -- 6032
			beat = "gate_wounded_alert", -- 6033
			hp = self.hp, -- 6034
			maxHp = self.maxHp, -- 6035
			x = self.player.x, -- 6036
			room = self.room.key -- 6037
		}) -- 6037
	else -- 6037
		self:flashSet( -- 6040
			(((label .. " ") .. tostring(self.hp)) .. "/") .. tostring(self.maxHp), -- 6040
			0.8 -- 6040
		) -- 6040
	end -- 6040
	if self.hp <= 0 then -- 6040
		self:handlePlayerDefeated() -- 6043
	end -- 6043
	return true -- 6045
end -- 6020
function Play.prototype.handlePlayerDefeated(self) -- 6049
	if self.room.key == "tutorial" then -- 6049
		self.hp = 1 -- 6051
		self:flashSet("演练保底未倒地 —— 贴石垒按 [SHIFT] 或空格翻滚躲弹", 1.5) -- 6052
		return -- 6053
	end -- 6053
	if self:isGateLike() and self.phase == "gate-hold" then -- 6053
		self:gateFailed() -- 6056
		return -- 6057
	end -- 6057
	self:campaignFailed() -- 6059
end -- 6049
function Play.prototype.spawnEnemyProjectile(self, e, enemyIndex, cooldown) -- 6063
	local p = self.player -- 6064
	e.fireCd = cooldown -- 6065
	local face = e.facing or (p.x >= e.x and 1 or -1) -- 6066
	local ox = e.x + face * 12 -- 6067
	local oy = e.y + e.h * 0.62 -- 6068
	local oz = e.depth or 0 -- 6069
	local tx = p.x -- 6070
	local ty = p.y + p.h * 0.54 -- 6071
	local tz = p.depth -- 6072
	local dx = tx - ox -- 6073
	local dy = ty - oy -- 6074
	local dz = tz - oz -- 6075
	local len = math.sqrt(dx * dx + dy * dy + dz * dz) -- 6076
	local inv = len > 0.001 and 1 / len or 1 -- 6077
	local vx = (len > 0.001 and dx * inv or face) * ____exports.ENEMY_PROJECTILE_SPEED -- 6078
	local vy = (len > 0.001 and dy * inv or 0) * ____exports.ENEMY_PROJECTILE_SPEED -- 6079
	local vDepth = (len > 0.001 and dz * inv or 0) * ____exports.ENEMY_PROJECTILE_SPEED -- 6080
	local id = self.nextProjectileId -- 6081
	self.nextProjectileId = self.nextProjectileId + 1 -- 6082
	local ____self_projectiles_172 = self.projectiles -- 6082
	____self_projectiles_172[#____self_projectiles_172 + 1] = { -- 6083
		id = id, -- 6084
		x = ox, -- 6085
		y = oy, -- 6086
		depth = oz, -- 6087
		vx = vx, -- 6088
		vy = vy, -- 6089
		vDepth = vDepth, -- 6090
		alive = true, -- 6091
		enemyIndex = enemyIndex, -- 6092
		originX = ox, -- 6093
		originY = oy, -- 6094
		originDepth = oz, -- 6095
		age = 0 -- 6096
	} -- 6096
	self:emit("enemyShot", { -- 6098
		id = id, -- 6099
		enemyIndex = enemyIndex, -- 6100
		x = ox, -- 6101
		y = oy, -- 6102
		depth = oz, -- 6103
		vx = vx, -- 6104
		vy = vy, -- 6105
		vDepth = vDepth, -- 6106
		targetX = tx, -- 6107
		targetY = ty, -- 6108
		targetDepth = tz -- 6109
	}) -- 6109
end -- 6063
function Play.prototype.stepProjectiles(self, dt, input) -- 6114
	if #self.projectiles == 0 or dt <= 0 then -- 6114
		return -- 6116
	end -- 6116
	local p = self.player -- 6118
	local wr = self.room -- 6119
	local hasDead = false -- 6120
	local i = 0 -- 6121
	do -- 6121
		i = 0 -- 6122
		while i < #self.projectiles do -- 6122
			do -- 6122
				local pr = self.projectiles[i + 1] -- 6123
				if not pr.alive then -- 6123
					hasDead = true -- 6125
					goto __continue985 -- 6126
				end -- 6126
				pr.age = pr.age + dt -- 6128
				if pr.age > 2.2 or pr.x < wr.minX - 120 or pr.x > wr.maxX + 120 or pr.y < -20 or pr.y > wr.height + 180 then -- 6128
					pr.alive = false -- 6130
					hasDead = true -- 6131
					goto __continue985 -- 6132
				end -- 6132
				local x0 = pr.x -- 6134
				local y0 = pr.y -- 6135
				local z0 = pr.depth -- 6136
				local stepX = pr.vx * dt -- 6137
				local stepY = pr.vy * dt -- 6138
				local stepZ = pr.vDepth * dt -- 6139
				local segLen = math.sqrt(stepX * stepX + stepY * stepY + stepZ * stepZ) -- 6140
				if segLen < 0.001 then -- 6140
					goto __continue985 -- 6142
				end -- 6142
				local dirX = stepX / segLen -- 6144
				local dirY = stepY / segLen -- 6145
				local dirZ = stepZ / segLen -- 6146
				local tShield = -1 -- 6149
				if self.bracedShield ~= nil then -- 6149
					local bs = self.bracedShield -- 6151
					tShield = ____exports.hitAABB3D( -- 6152
						x0, -- 6153
						y0, -- 6153
						z0, -- 6153
						dirX, -- 6153
						dirY, -- 6153
						dirZ, -- 6153
						bs.x - 16, -- 6154
						bs.x + 16, -- 6154
						bs.y, -- 6154
						bs.y + bs.h, -- 6154
						p.depth - 22, -- 6155
						p.depth + 22 -- 6155
					) -- 6155
					if tShield > segLen then -- 6155
						tShield = -1 -- 6158
					end -- 6158
				end -- 6158
				local solid = self:raycastSolid3D( -- 6163
					x0, -- 6163
					y0, -- 6163
					z0, -- 6163
					dirX, -- 6163
					dirY, -- 6163
					dirZ, -- 6163
					segLen, -- 6163
					true -- 6163
				) -- 6163
				local tSolid = solid.t -- 6164
				local tPlayer = -1 -- 6167
				if p.alive and pr.grazed ~= true then -- 6167
					local halfW = p.w * 0.52 -- 6169
					local halfD = ACTOR_DEPTH_HALF + 3 -- 6170
					tPlayer = ____exports.hitAABB3D( -- 6171
						x0, -- 6172
						y0, -- 6172
						z0, -- 6172
						dirX, -- 6172
						dirY, -- 6172
						dirZ, -- 6172
						p.x - halfW, -- 6173
						p.x + halfW, -- 6173
						p.y, -- 6173
						p.y + p.h, -- 6173
						p.depth - halfD, -- 6174
						p.depth + halfD -- 6174
					) -- 6174
					if tPlayer > segLen then -- 6174
						tPlayer = -1 -- 6177
					end -- 6177
				end -- 6177
				if tShield >= 0 and (tSolid < 0 or tShield <= tSolid) and (tPlayer < 0 or tShield <= tPlayer) and self.bracedShield ~= nil then -- 6177
					local ____self_bracedShield_173, ____hp_174 = self.bracedShield, "hp" -- 6177
					____self_bracedShield_173[____hp_174] = ____self_bracedShield_173[____hp_174] - 1 -- 6183
					if self.bracedShield.hp <= 0 then -- 6183
						self.boxes = __TS__ArrayFilter( -- 6185
							self.boxes, -- 6185
							function(____, b) return b.id ~= "braced_shield" end -- 6185
						) -- 6185
						self.bracedShield = nil -- 6186
						self:flashSet("残盾碎 · 挡下一发", 1) -- 6187
					else -- 6187
						self:flashSet( -- 6189
							"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 6189
							1 -- 6189
						) -- 6189
					end -- 6189
					self:emit("coverBlocked", {entity = "残盾", enemyX = pr.originX, hp = self.hp}) -- 6191
					pr.alive = false -- 6192
					hasDead = true -- 6193
					goto __continue985 -- 6194
				end -- 6194
				if tSolid >= 0 and (tPlayer < 0 or tSolid < tPlayer) then -- 6194
					pr.x = x0 + dirX * tSolid -- 6198
					pr.y = y0 + dirY * tSolid -- 6199
					pr.depth = z0 + dirZ * tSolid -- 6200
					pr.alive = false -- 6201
					hasDead = true -- 6202
					local b = solid.box -- 6203
					if b ~= nil and (b.soft == true or math.abs((b.x0 + b.x1) * 0.5 - p.x) <= 130) then -- 6203
						self.coveredFlash = math.max(self.coveredFlash, 0.35) -- 6205
						self:emit("coverBlocked", {entity = b.label == nil and "实体遮挡" or b.label, enemyX = pr.originX, hp = self.hp}) -- 6206
					end -- 6206
					goto __continue985 -- 6212
				end -- 6212
				if tPlayer >= 0 then -- 6212
					local cover = self:coverAt(p) -- 6216
					local coverGuards = cover ~= nil and self:coverGuardsFrom(cover, p, { -- 6217
						x = pr.originX, -- 6219
						y = pr.originY, -- 6219
						depth = pr.originDepth, -- 6219
						w = 0, -- 6220
						h = 0, -- 6220
						alive = true, -- 6220
						hitT = 0, -- 6220
						warnT = 0, -- 6220
						fireCd = 0 -- 6220
					}) -- 6220
					if coverGuards and (self.coverHug or input.cover.held) then -- 6220
						pr.alive = false -- 6223
						hasDead = true -- 6224
						self.coveredFlash = 0.5 -- 6225
						self:flashSet("掩体挡下", 0.5) -- 6226
						self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = pr.originX, hp = self.hp}) -- 6227
						goto __continue985 -- 6232
					end -- 6232
					if self.rollInvulnT > 0 then -- 6232
						pr.grazed = true -- 6236
						if self.reloadT > 0 then -- 6236
							self.reloadT = math.max(0, self.reloadT - 12) -- 6238
						end -- 6238
						self:flashSet("擦弹闪避！", 0.7) -- 6240
						self:emit("grazeDodge", { -- 6241
							source = "projectile", -- 6242
							projectileId = pr.id, -- 6243
							x = p.x, -- 6244
							y = p.y + p.h * 0.5, -- 6245
							depth = p.depth, -- 6246
							enemyX = pr.originX -- 6247
						}) -- 6247
						pr.x = x0 + stepX -- 6249
						pr.y = y0 + stepY -- 6250
						pr.depth = z0 + stepZ -- 6251
						goto __continue985 -- 6252
					end -- 6252
					pr.alive = false -- 6254
					hasDead = true -- 6255
					self:damagePlayer( -- 6256
						pr.originX, -- 6256
						"中弹", -- 6256
						self.isCampaign or self:isCityExplore() -- 6256
					) -- 6256
					if self.escortFailed or self.phase == "gate-idle" then -- 6256
						break -- 6258
					end -- 6258
					goto __continue985 -- 6260
				end -- 6260
				pr.x = x0 + stepX -- 6263
				pr.y = y0 + stepY -- 6264
				pr.depth = z0 + stepZ -- 6265
			end -- 6265
			::__continue985:: -- 6265
			i = i + 1 -- 6122
		end -- 6122
	end -- 6122
	if hasDead then -- 6122
		local kept = {} -- 6268
		do -- 6268
			i = 0 -- 6269
			while i < #self.projectiles do -- 6269
				if self.projectiles[i + 1].alive then -- 6269
					kept[#kept + 1] = self.projectiles[i + 1] -- 6271
				end -- 6271
				i = i + 1 -- 6269
			end -- 6269
		end -- 6269
		self.projectiles = kept -- 6274
	end -- 6274
end -- 6114
function Play.prototype.stepGunnerTacticalMove(self, e, dt) -- 6279
	if self.room.key == "tutorial" or self.room.key == "c2-granary" or e.kind == "target" then -- 6279
		e.peeking = false -- 6281
		return -- 6282
	end -- 6282
	local p = self.player -- 6284
	if not e.awake or e.warnT > 0 or e.fireCd <= 18 or math.abs(e.x - p.x) > ENEMY_RANGE then -- 6284
		e.depthSpeed = 0 -- 6286
		return -- 6287
	end -- 6287
	e.strafeT = (e.strafeT or 0) - dt -- 6289
	local curDepth = e.depth or 0 -- 6290
	if e.strafeGoalDepth == nil or e.strafeT <= 0 then -- 6290
		local world = self:npcNavWorld(true) -- 6292
		local sign = math.floor((e.homeX or e.x) / 97) + math.floor(self.ticks / 90) & 1 == 0 and 1 or -1 -- 6293
		local offset = sign * 32 -- 6294
		e.strafeGoalDepth = findTacticalStrafeDepth( -- 6295
			world, -- 6296
			e.x, -- 6296
			e.y, -- 6296
			curDepth, -- 6296
			p.depth, -- 6296
			e.w, -- 6296
			e.h, -- 6296
			ACTOR_DEPTH_HALF, -- 6296
			offset -- 6296
		) -- 6296
		e.strafeT = 1.45 + (e.squad or 1) % 3 * 0.35 -- 6298
	end -- 6298
	local dz = e.strafeGoalDepth - curDepth -- 6300
	if math.abs(dz) > 4 then -- 6300
		local world = self:npcNavWorld(true) -- 6302
		local step = math.max( -- 6303
			-56 * dt, -- 6303
			math.min(56 * dt, dz) -- 6303
		) -- 6303
		local res = moveNpcDepth( -- 6304
			world, -- 6304
			e.x, -- 6304
			e.y, -- 6304
			curDepth, -- 6304
			e.w, -- 6304
			e.h, -- 6304
			ACTOR_DEPTH_HALF, -- 6304
			step, -- 6304
			6 -- 6304
		) -- 6304
		e.depth = res.depth -- 6305
		e.depthSpeed = dt > 0 and (res.depth - curDepth) / dt or 0 -- 6306
		e.peeking = math.abs(res.depth - (e.homeDepth or 0)) > 12 -- 6307
	else -- 6307
		e.depthSpeed = 0 -- 6309
		e.peeking = math.abs(curDepth - (e.homeDepth or 0)) > 12 -- 6310
	end -- 6310
end -- 6279
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 6315
	local p = self.player -- 6316
	local i = 0 -- 6317
	do -- 6317
		i = 0 -- 6318
		while i < #self.enemies and not self.escortFailed do -- 6318
			do -- 6318
				local e = self.enemies[i + 1] -- 6319
				if e.kind == "target" then -- 6319
					if not e.alive then -- 6319
						if e.hitT > 0 then -- 6319
							e.hitT = e.hitT - dt -- 6324
						end -- 6324
						if e.hitT <= 0 then -- 6324
							e.alive = true -- 6327
							e.hitT = 0 -- 6328
						end -- 6328
					end -- 6328
					goto __continue1016 -- 6331
				end -- 6331
				if not e.alive then -- 6331
					e.vx = 0 -- 6334
					e.depthSpeed = 0 -- 6335
					e.knockVx = 0 -- 6336
					goto __continue1016 -- 6337
				end -- 6337
				if e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 6337
					local kw = self:npcNavWorld(true) -- 6341
					local resK = moveNpcX( -- 6342
						kw, -- 6342
						e.x, -- 6342
						e.y, -- 6342
						e.depth or 0, -- 6342
						e.w, -- 6342
						e.h, -- 6342
						ACTOR_DEPTH_HALF, -- 6342
						e.knockVx * dt -- 6342
					) -- 6342
					e.x = resK.x -- 6343
					e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 6344
					if math.abs(e.knockVx) <= 4 then -- 6344
						e.knockVx = 0 -- 6346
					end -- 6346
				end -- 6346
				if e.kind == "breaker" then -- 6346
					self:stepBreaker(e, dt) -- 6350
					goto __continue1016 -- 6351
				end -- 6351
				if e.kind == "shield" then -- 6351
					self:stepShield(e, dt, input) -- 6354
					goto __continue1016 -- 6355
				end -- 6355
				e.vx = 0 -- 6357
				e.depthSpeed = 0 -- 6358
				local dx = e.x - p.x -- 6360
				if not e.awake then -- 6360
					if math.abs(dx) > 540 then -- 6360
						goto __continue1016 -- 6363
					end -- 6363
					e.awake = true -- 6365
					e.fireCd = 48 -- 6366
					goto __continue1016 -- 6367
				end -- 6367
				if math.abs(dx) > 10 then -- 6367
					e.facing = p.x >= e.x and 1 or -1 -- 6370
				end -- 6370
				if math.abs(dx) > ENEMY_RANGE then -- 6370
					goto __continue1016 -- 6373
				end -- 6373
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 6373
					goto __continue1016 -- 6378
				end -- 6378
				self:stepGunnerTacticalMove(e, dt) -- 6380
				if math.abs((e.depth or 0) - p.depth) > 130 then -- 6380
					goto __continue1016 -- 6382
				end -- 6382
				if self:blockedShot(e, p) then -- 6382
					if e.warnT > 0 then -- 6382
						e.warnT = 0 -- 6387
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 6388
					end -- 6388
					goto __continue1016 -- 6390
				end -- 6390
				if e.warnT > 0 then -- 6390
					e.warnT = e.warnT - 1 -- 6393
					if e.warnT <= 0 then -- 6393
						self:spawnEnemyProjectile(e, i, CAMPAIGN_FIRE_COOLDOWN) -- 6395
					end -- 6395
				elseif e.fireCd > 0 then -- 6395
					e.fireCd = e.fireCd - 1 -- 6398
					if e.fireCd <= 0 then -- 6398
						e.warnT = WARN_TICKS -- 6400
					end -- 6400
				else -- 6400
					e.fireCd = 40 -- 6403
				end -- 6403
			end -- 6403
			::__continue1016:: -- 6403
			i = i + 1 -- 6318
		end -- 6318
	end -- 6318
	if not self.escortFailed then -- 6318
		self:applyMeleeEnemySeparation(dt) -- 6407
		self:stepProjectiles(dt, input) -- 6408
	end -- 6408
end -- 6315
function Play.prototype.blockedShot(self, e, p) -- 6413
	local ox = e.x -- 6414
	local oy = e.y + e.h * 0.62 -- 6415
	local oz = e.depth or 0 -- 6416
	local px = p.x -- 6417
	local py = p.y + p.h * 0.55 -- 6418
	local pz = p.depth -- 6419
	local dx = px - ox -- 6420
	local dy = py - oy -- 6421
	local dz = pz - oz -- 6422
	local len = math.sqrt(dx * dx + dy * dy + dz * dz) -- 6423
	if len < 1 then -- 6423
		return false -- 6425
	end -- 6425
	local solid = self:raycastSolid3D( -- 6427
		ox, -- 6427
		oy, -- 6427
		oz, -- 6427
		dx / len, -- 6427
		dy / len, -- 6427
		dz / len, -- 6427
		len - 2, -- 6427
		true -- 6427
	) -- 6427
	return solid.t >= 0 -- 6428
end -- 6413
function Play.prototype.campaignEnemyFire(self, e) -- 6431
	local idx = __TS__ArrayIndexOf(self.enemies, e) -- 6432
	self:spawnEnemyProjectile(e, idx, CAMPAIGN_FIRE_COOLDOWN) -- 6433
end -- 6431
function Play.prototype.stepShield(self, e, dt, input) -- 6437
	local p = self.player -- 6438
	local dx = p.x - e.x -- 6439
	local adx = math.abs(dx) -- 6440
	local world = self:npcNavWorld(true) -- 6441
	if e.nav == nil then -- 6441
		e.nav = createNavState() -- 6443
	end -- 6443
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 6447
	if e.awake ~= true then -- 6447
		if adx < 540 and not hasFullWidthBarrierBetween( -- 6447
			world, -- 6451
			e.x, -- 6451
			p.x, -- 6451
			e.y, -- 6451
			e.h, -- 6451
			ACTOR_DEPTH_HALF -- 6451
		) then -- 6451
			e.awake = true -- 6452
		else -- 6452
			e.vx = 0 -- 6454
			e.depthSpeed = 0 -- 6455
			if adx > 10 then -- 6455
				e.facing = dx > 0 and 1 or -1 -- 6457
			end -- 6457
			return -- 6459
		end -- 6459
	end -- 6459
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 6459
		e.vx = 0 -- 6465
		e.depthSpeed = 0 -- 6466
		return -- 6467
	end -- 6467
	local phase = e.attackPhase or "none" -- 6470
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 6471
	local sameHeight = math.abs(p.y - e.y) <= 44 -- 6472
	if phase == "windup" then -- 6472
		e.vx = 0 -- 6476
		e.depthSpeed = 0 -- 6477
		if adx > 8 then -- 6477
			e.facing = dx > 0 and 1 or -1 -- 6479
		end -- 6479
		e.warnT = math.max(0, e.warnT - 1) -- 6481
		if e.warnT <= 0 then -- 6481
			local inHit = math.abs(p.x - e.x) <= 56 and math.abs((e.depth or 0) - p.depth) <= 24 and math.abs(p.y - e.y) <= 44 -- 6483
			if inHit then -- 6483
				local fromFront = (e.x - p.x) * p.facing > 0 -- 6488
				local invulnRoll = self.rollInvulnT > 0 -- 6489
				local rollDodges = invulnRoll or p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 6490
				if rollDodges then -- 6490
					self:flashSet("擦弹闪避！", 0.7) -- 6492
					self:emit("grazeDodge", { -- 6493
						source = "shield", -- 6494
						x = p.x, -- 6495
						y = p.y + p.h * 0.5, -- 6496
						depth = p.depth, -- 6497
						enemyX = e.x -- 6498
					}) -- 6498
				elseif self.invulnT <= 0 then -- 6498
					self:damagePlayer(e.x, "盾手近身 ·", true) -- 6501
					if self.hp <= 0 then -- 6501
						return -- 6503
					end -- 6503
				end -- 6503
			end -- 6503
			e.attackPhase = "recover" -- 6507
			e.swingT = 54 -- 6508
		end -- 6508
		return -- 6510
	end -- 6510
	if phase == "recover" then -- 6510
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6514
		if e.swingT <= 0 then -- 6514
			e.attackPhase = "none" -- 6516
		end -- 6516
		if (e.swingT or 0) > 40 then -- 6516
			e.vx = 0 -- 6520
			e.depthSpeed = 0 -- 6521
			return -- 6522
		end -- 6522
	elseif (e.swingT or 0) > 0 then -- 6522
		e.swingT = (e.swingT or 0) - 1 -- 6525
	end -- 6525
	if adx <= 46 and sameLane and sameHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6525
		e.attackPhase = "windup" -- 6530
		e.warnT = 16 -- 6531
		e.swingT = 0 -- 6532
		e.vx = 0 -- 6533
		e.depthSpeed = 0 -- 6534
		if adx > 4 then -- 6534
			e.facing = dx > 0 and 1 or -1 -- 6536
		end -- 6536
		resetNavState(e.nav) -- 6538
		return -- 6539
	end -- 6539
	local standSide = dx >= 0 and -1 or 1 -- 6543
	local goalX = p.x + standSide * 38 -- 6544
	local goalDepth = guardLane and (e.depth or 0) or p.depth -- 6545
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6546
	local res = stepNpcNav25D(world, { -- 6547
		x = e.x, -- 6548
		y = e.y, -- 6549
		depth = e.depth or 0, -- 6550
		w = e.w, -- 6551
		h = e.h, -- 6552
		halfD = ACTOR_DEPTH_HALF, -- 6553
		targetX = goalX, -- 6554
		targetDepth = goalDepth, -- 6555
		moveSpeed = 60 * moveMul, -- 6556
		depthSpeed = 48 * moveMul, -- 6557
		dt = dt, -- 6558
		arriveX = 6, -- 6559
		arriveDepth = 10, -- 6560
		lockDepth = guardLane, -- 6561
		jumpableMaxH = 0, -- 6562
		probeDist = 26, -- 6563
		stuckThreshold = 18, -- 6564
		normalizeDiagonal = true -- 6565
	}, e.nav) -- 6565
	e.x = res.x -- 6568
	e.depth = res.depth -- 6569
	e.vx = res.vx -- 6570
	e.depthSpeed = res.depthSpeed -- 6571
	if res.movedDirX ~= 0 then -- 6571
		e.facing = res.movedDirX -- 6573
	elseif adx > 10 then -- 6573
		e.facing = dx > 0 and 1 or -1 -- 6575
	end -- 6575
end -- 6437
function Play.prototype.stepBreaker(self, e, dt) -- 6580
	local p = self.player -- 6581
	local world = self:npcNavWorld(true) -- 6582
	if e.nav == nil then -- 6582
		e.nav = createNavState() -- 6584
	end -- 6584
	if e.awake ~= true then -- 6584
		if math.abs(p.x - e.x) < 560 and not hasFullWidthBarrierBetween( -- 6584
			world, -- 6587
			e.x, -- 6587
			p.x, -- 6587
			e.y, -- 6587
			e.h, -- 6587
			ACTOR_DEPTH_HALF -- 6587
		) then -- 6587
			e.awake = true -- 6588
		else -- 6588
			e.vx = 0 -- 6590
			e.depthSpeed = 0 -- 6591
			if math.abs(p.x - e.x) > 10 then -- 6591
				e.facing = p.x >= e.x and 1 or -1 -- 6593
			end -- 6593
			return -- 6595
		end -- 6595
	end -- 6595
	if e.knockVx ~= nil and math.abs(e.knockVx) > 20 then -- 6595
		e.vx = 0 -- 6600
		e.depthSpeed = 0 -- 6601
		return -- 6602
	end -- 6602
	local target = nil -- 6606
	local bestD = 1000000000 -- 6607
	local i = 0 -- 6608
	do -- 6608
		i = 0 -- 6609
		while i < #self.boxes do -- 6609
			do -- 6609
				local b = self.boxes[i + 1] -- 6610
				if b.breakable == nil or b.broken == true or b.hidden == true then -- 6610
					goto __continue1073 -- 6612
				end -- 6612
				local cx = (b.x0 + b.x1) * 0.5 -- 6614
				local d = math.abs(cx - e.x) -- 6615
				if d > 680 or math.abs(cx - p.x) > 720 then -- 6615
					goto __continue1073 -- 6617
				end -- 6617
				if hasFullWidthBarrierBetween( -- 6617
					world, -- 6619
					e.x, -- 6619
					cx, -- 6619
					e.y, -- 6619
					e.h, -- 6619
					ACTOR_DEPTH_HALF, -- 6619
					0, -- 6619
					b -- 6619
				) then -- 6619
					goto __continue1073 -- 6620
				end -- 6620
				if d < bestD then -- 6620
					bestD = d -- 6623
					target = b -- 6624
				end -- 6624
			end -- 6624
			::__continue1073:: -- 6624
			i = i + 1 -- 6609
		end -- 6609
	end -- 6609
	local phase = e.attackPhase or "none" -- 6628
	if phase == "windup" then -- 6628
		e.vx = 0 -- 6631
		e.depthSpeed = 0 -- 6632
		e.warnT = math.max(0, e.warnT - 1) -- 6633
		if e.warnT <= 0 then -- 6633
			local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6635
			local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6636
			local targetReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 42 or 60 -- 6639
			if target ~= nil and math.abs(targetCx - e.x) <= targetReachX and math.abs((e.depth or 0) - targetDepth) <= 26 then -- 6639
				self:damageProp(target, 2) -- 6641
			elseif math.abs(p.x - e.x) <= 60 and math.abs((e.depth or 0) - p.depth) <= 28 and math.abs(p.y - e.y) <= 44 then -- 6641
				if self.rollInvulnT > 0 or p.rollT > 0 and self:talentRank("guard") > 0 then -- 6641
					self:flashSet("擦弹闪避！", 0.7) -- 6646
					self:emit("grazeDodge", { -- 6647
						source = "breaker", -- 6648
						x = p.x, -- 6649
						y = p.y + p.h * 0.5, -- 6650
						depth = p.depth, -- 6651
						enemyX = e.x -- 6652
					}) -- 6652
				elseif self.invulnT <= 0 then -- 6652
					self:damagePlayer(e.x, "破障手近身 ·", true) -- 6655
					if self.hp <= 0 then -- 6655
						return -- 6657
					end -- 6657
				end -- 6657
			end -- 6657
			e.attackPhase = "recover" -- 6661
			e.swingT = 46 -- 6662
		end -- 6662
		return -- 6664
	end -- 6664
	if phase == "recover" then -- 6664
		e.swingT = math.max(0, (e.swingT or 0) - 1) -- 6668
		if e.swingT <= 0 then -- 6668
			e.attackPhase = "none" -- 6670
		end -- 6670
		if (e.swingT or 0) > 24 then -- 6670
			e.vx = 0 -- 6674
			e.depthSpeed = 0 -- 6675
			return -- 6676
		end -- 6676
	elseif (e.swingT or 0) > 0 then -- 6676
		e.swingT = (e.swingT or 0) - 1 -- 6679
	end -- 6679
	local targetCx = target ~= nil and (target.x0 + target.x1) * 0.5 or p.x -- 6682
	local targetDepth = target ~= nil and (target.depth ~= nil and (target.depth.min + target.depth.max) * 0.5 or (e.depth or 0)) or p.depth -- 6683
	local side = e.x >= targetCx and 1 or -1 -- 6686
	local goalX = target ~= nil and (side > 0 and target.x1 + e.w * 0.5 + 4 or target.x0 - e.w * 0.5 - 4) or p.x + side * 38 -- 6687
	local attackReachX = target ~= nil and (target.x1 - target.x0) * 0.5 + 36 or 50 -- 6690
	local inAttackX = math.abs(targetCx - e.x) <= attackReachX -- 6691
	local inAttackDepth = math.abs((e.depth or 0) - targetDepth) <= (target ~= nil and 22 or 24) -- 6692
	local inAttackHeight = target ~= nil or math.abs(p.y - e.y) <= 44 -- 6693
	if inAttackX and inAttackDepth and inAttackHeight and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6693
		e.attackPhase = "windup" -- 6696
		e.warnT = 18 -- 6697
		e.swingT = 0 -- 6698
		e.vx = 0 -- 6699
		e.depthSpeed = 0 -- 6700
		if math.abs(targetCx - e.x) > 4 then -- 6700
			e.facing = targetCx >= e.x and 1 or -1 -- 6702
		end -- 6702
		resetNavState(e.nav) -- 6704
		return -- 6705
	end -- 6705
	local moveMul = e.attackPhase == "recover" and 0.45 or 1 -- 6708
	local res = stepNpcNav25D(world, { -- 6709
		x = e.x, -- 6710
		y = e.y, -- 6711
		depth = e.depth or 0, -- 6712
		w = e.w, -- 6713
		h = e.h, -- 6714
		halfD = ACTOR_DEPTH_HALF, -- 6715
		targetX = goalX, -- 6716
		targetDepth = targetDepth, -- 6717
		moveSpeed = 48 * moveMul, -- 6718
		depthSpeed = 44 * moveMul, -- 6719
		dt = dt, -- 6720
		arriveX = 8, -- 6721
		arriveDepth = 12, -- 6722
		jumpableMaxH = 0, -- 6723
		probeDist = 26, -- 6724
		stuckThreshold = 18, -- 6725
		ignoreBox = target, -- 6726
		normalizeDiagonal = true -- 6727
	}, e.nav) -- 6727
	e.x = res.x -- 6730
	e.depth = res.depth -- 6731
	e.vx = res.vx -- 6732
	e.depthSpeed = res.depthSpeed -- 6733
	if res.movedDirX ~= 0 then -- 6733
		e.facing = res.movedDirX -- 6735
	elseif math.abs(targetCx - e.x) > 10 then -- 6735
		e.facing = targetCx >= e.x and 1 or -1 -- 6737
	end -- 6737
	if res.blockedX and res.blockerX ~= nil and res.blockerX.breakable ~= nil and res.blockerX.broken ~= true and (e.swingT or 0) <= 0 and (e.attackPhase or "none") == "none" then -- 6737
		e.attackPhase = "windup" -- 6743
		e.warnT = 18 -- 6744
		e.vx = 0 -- 6745
		e.depthSpeed = 0 -- 6746
		local bcx = (res.blockerX.x0 + res.blockerX.x1) * 0.5 -- 6747
		e.facing = bcx >= e.x and 1 or -1 -- 6748
	end -- 6748
end -- 6580
function Play.prototype.applyMeleeEnemySeparation(self, dt) -- 6753
	if dt <= 0 or #self.enemies < 2 then -- 6753
		return -- 6755
	end -- 6755
	local world = self:npcNavWorld(true) -- 6757
	local step = 24 * dt -- 6758
	local i = 0 -- 6759
	local j = 0 -- 6760
	do -- 6760
		i = 0 -- 6761
		while i < #self.enemies do -- 6761
			do -- 6761
				local a = self.enemies[i + 1] -- 6762
				if not a.alive or a.awake ~= true or a.kind ~= "shield" and a.kind ~= "breaker" then -- 6762
					goto __continue1097 -- 6764
				end -- 6764
				if (a.attackPhase or "none") == "windup" then -- 6764
					goto __continue1097 -- 6767
				end -- 6767
				do -- 6767
					j = i + 1 -- 6769
					while j < #self.enemies do -- 6769
						do -- 6769
							local b = self.enemies[j + 1] -- 6770
							if not b.alive or b.awake ~= true or b.kind ~= "shield" and b.kind ~= "breaker" then -- 6770
								goto __continue1101 -- 6772
							end -- 6772
							local dx = b.x - a.x -- 6774
							local dd = (b.depth or 0) - (a.depth or 0) -- 6775
							if math.abs(dx) >= 28 or math.abs(dd) >= 14 then -- 6775
								goto __continue1101 -- 6777
							end -- 6777
							local pushDir = dx >= 0 and 1 or -1 -- 6779
							local aGuard = self.room.key == "c2-granary" and a.kind == "shield" and (a.depth or 0) >= 20 -- 6780
							local bGuard = self.room.key == "c2-granary" and b.kind == "shield" and (b.depth or 0) >= 20 -- 6781
							if not aGuard then -- 6781
								local ra = moveNpcX( -- 6783
									world, -- 6783
									a.x, -- 6783
									a.y, -- 6783
									a.depth or 0, -- 6783
									a.w, -- 6783
									a.h, -- 6783
									ACTOR_DEPTH_HALF, -- 6783
									-pushDir * step -- 6783
								) -- 6783
								a.x = ra.x -- 6784
							end -- 6784
							if not bGuard and (b.attackPhase or "none") ~= "windup" then -- 6784
								local rb = moveNpcX( -- 6787
									world, -- 6787
									b.x, -- 6787
									b.y, -- 6787
									b.depth or 0, -- 6787
									b.w, -- 6787
									b.h, -- 6787
									ACTOR_DEPTH_HALF, -- 6787
									pushDir * step -- 6787
								) -- 6787
								b.x = rb.x -- 6788
							end -- 6788
						end -- 6788
						::__continue1101:: -- 6788
						j = j + 1 -- 6769
					end -- 6769
				end -- 6769
			end -- 6769
			::__continue1097:: -- 6769
			i = i + 1 -- 6761
		end -- 6761
	end -- 6761
end -- 6753
function Play.prototype.applyEnemyKnockback(self, e, deltaX, immediateOnly) -- 6795
	if immediateOnly == nil then -- 6795
		immediateOnly = false -- 6795
	end -- 6795
	if math.abs(deltaX) <= 0.1 then -- 6795
		return -- 6797
	end -- 6797
	local world = self:npcNavWorld(true) -- 6799
	if immediateOnly or not e.alive then -- 6799
		local res = moveNpcX( -- 6801
			world, -- 6801
			e.x, -- 6801
			e.y, -- 6801
			e.depth or 0, -- 6801
			e.w, -- 6801
			e.h, -- 6801
			ACTOR_DEPTH_HALF, -- 6801
			deltaX -- 6801
		) -- 6801
		e.x = res.x -- 6802
		return -- 6803
	end -- 6803
	local sign = deltaX >= 0 and 1 or -1 -- 6805
	local instant = sign * math.min( -- 6806
		12, -- 6806
		math.abs(deltaX) -- 6806
	) -- 6806
	local res = moveNpcX( -- 6807
		world, -- 6807
		e.x, -- 6807
		e.y, -- 6807
		e.depth or 0, -- 6807
		e.w, -- 6807
		e.h, -- 6807
		ACTOR_DEPTH_HALF, -- 6807
		instant -- 6807
	) -- 6807
	e.x = res.x -- 6808
	local remain = deltaX - instant -- 6809
	if not res.blocked and math.abs(remain) > 1 then -- 6809
		e.knockVx = (e.knockVx or 0) + remain * 11 -- 6811
	end -- 6811
	if e.attackPhase == "windup" then -- 6811
		e.attackPhase = "none" -- 6815
		e.warnT = 0 -- 6816
	end -- 6816
	resetNavState(e.nav) -- 6818
end -- 6795
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 6822
	local world = self:npcNavWorld(true) -- 6823
	local res = moveNpcX( -- 6824
		world, -- 6824
		e.x, -- 6824
		e.y, -- 6824
		e.depth or 0, -- 6824
		e.w, -- 6824
		e.h, -- 6824
		ACTOR_DEPTH_HALF, -- 6824
		nextX - e.x -- 6824
	) -- 6824
	return res.blocked -- 6825
end -- 6822
function Play.prototype.respawnAtCheckpoint(self) -- 6829
	if self.room.key ~= "city_night" and self.room.key ~= "north_road" then -- 6829
		return false -- 6831
	end -- 6831
	local p = self.player -- 6833
	local respawnX = self.room.key == "city_night" and (self.checkpoint >= 3900 and 3940 or (self.checkpoint >= 2760 and 2780 or 980)) or (self.checkpoint >= 3600 and 3620 or (self.checkpoint >= 3080 and 3140 or (self.checkpoint >= 2460 and 2480 or (self.checkpoint >= 760 and 760 or 90)))) -- 6834
	self.escortFailed = false -- 6840
	self.escortSummary = nil -- 6841
	self.projectiles = {} -- 6842
	self.hp = self.maxHp -- 6843
	self.invulnT = INVULN_RESPAWN_TICKS -- 6844
	self.reloadT = 0 -- 6845
	self:closeReloadPuzzle() -- 6846
	self.gripping = false -- 6847
	self:flashSet("重整旗鼓 · 回到本区起势点", 1.8) -- 6848
	self:placeActorSafely(p, respawnX, 0, 0) -- 6849
	if not self.carryOn and self.partner.alive then -- 6849
		self:placeActorSafely( -- 6851
			self.partner, -- 6851
			math.max(self.room.minX + 30, respawnX - 46), -- 6851
			0, -- 6851
			0 -- 6851
		) -- 6851
	elseif self.carryOn then -- 6851
		self:carryPose() -- 6853
	end -- 6853
	self.cam.x = p.x -- 6855
	local ei = 0 -- 6856
	do -- 6856
		ei = 0 -- 6857
		while ei < #self.enemies do -- 6857
			do -- 6857
				local e = self.enemies[ei + 1] -- 6858
				if not e.alive or e.x < respawnX - 120 then -- 6858
					goto __continue1117 -- 6860
				end -- 6860
				e.x = e.homeX == nil and e.x or e.homeX -- 6862
				if e.homeDepth ~= nil then -- 6862
					e.depth = e.homeDepth -- 6864
				end -- 6864
				e.vx = 0 -- 6866
				e.depthSpeed = 0 -- 6867
				e.knockVx = 0 -- 6868
				e.attackPhase = "none" -- 6869
				e.warnT = 0 -- 6870
				e.fireCd = 45 -- 6871
				e.swingT = 0 -- 6872
				e.awake = false -- 6873
				resetNavState(e.nav) -- 6874
			end -- 6874
			::__continue1117:: -- 6874
			ei = ei + 1 -- 6857
		end -- 6857
	end -- 6857
	local ki = 0 -- 6876
	do -- 6876
		ki = 0 -- 6877
		while ki < #self.kegs do -- 6877
			local k = self.kegs[ki + 1] -- 6878
			if k.x >= respawnX - 80 then -- 6878
				k.exploded = false -- 6880
				__TS__Delete(self.run.props, "keg_" .. k.id) -- 6881
			end -- 6881
			ki = ki + 1 -- 6877
		end -- 6877
	end -- 6877
	resetNavState(self.partnerNav) -- 6884
	return true -- 6885
end -- 6829
function Play.prototype.campaignFailed(self) -- 6888
	if self.room.key == "city_night" then -- 6888
		self:respawnAtCheckpoint() -- 6891
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 6892
		return -- 6893
	end -- 6893
	if self.room.key == "north_road" then -- 6893
		if self.storyRoute == "soldier" and self.useEscortDeathSummary then -- 6893
			if self.escortFailed then -- 6893
				return -- 6898
			end -- 6898
			local story = self.run.story -- 6899
			local st = story.talents -- 6900
			local ranksCopy = { -- 6901
				vitality = st and st.ranks.vitality or 0, -- 6902
				guard = st and st.ranks.guard or 0, -- 6903
				stride = st and st.ranks.stride or 0, -- 6904
				focus = st and st.ranks.focus or 0, -- 6905
				push_force = st and st.ranks.push_force or 0, -- 6906
				echo_wide = st and st.ranks.echo_wide or 0, -- 6907
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 6908
				salvage = st and st.ranks.salvage or 0 -- 6909
			} -- 6909
			local cleared = (story.segments.draft_north_road_a == true and 1 or 0) + (self.northBenchRestDone and 1 or 0) + (story.segments.draft_north_road_c == true and 1 or 0) -- 6911
			self.escortFailed = true -- 6914
			self.escortFailedTicks = 0 -- 6915
			self.projectiles = {} -- 6916
			self.talentModalActive = false -- 6917
			self.craftBench.active = false -- 6918
			self.reloadT = 0 -- 6919
			self:closeReloadPuzzle() -- 6920
			self.gripping = false -- 6921
			self.escortSummary = { -- 6922
				roomKey = self.room.key, -- 6923
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 6924
				seed = st ~= nil and st.randomState or self.run.seed, -- 6925
				equippedWeapon = self.equippedWeapon, -- 6926
				segmentsCleared = math.max(self.northSegment, cleared), -- 6927
				ranks = ranksCopy -- 6928
			} -- 6928
			self:flashSet("折返北山道 · 可从检查点续战或折筹重开", 2) -- 6930
			self:log("北山道折返 · 展示小结（支持检查点或折筹重整）") -- 6931
			self:emit("campaignFailed", { -- 6932
				room = self.room.key, -- 6933
				hp = 0, -- 6933
				maxHp = self.maxHp, -- 6933
				reset = false, -- 6934
				to = "north_road", -- 6934
				route = self.storyRoute, -- 6934
				summary = true, -- 6934
				canCheckpoint = true -- 6934
			}) -- 6934
			return -- 6936
		end -- 6936
		self:respawnAtCheckpoint() -- 6938
		self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp, checkpoint = true}) -- 6939
		return -- 6940
	end -- 6940
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 6940
		if self.escortFailed then -- 6940
			return -- 6944
		end -- 6944
		if self.useEscortDeathSummary then -- 6944
			local story = self.run.story -- 6946
			local st = story.talents -- 6947
			local ranksCopy = { -- 6948
				vitality = st and st.ranks.vitality or 0, -- 6949
				guard = st and st.ranks.guard or 0, -- 6950
				stride = st and st.ranks.stride or 0, -- 6951
				focus = st and st.ranks.focus or 0, -- 6952
				push_force = st and st.ranks.push_force or 0, -- 6953
				echo_wide = st and st.ranks.echo_wide or 0, -- 6954
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 6955
				salvage = st and st.ranks.salvage or 0 -- 6956
			} -- 6956
			local cleared = 0 -- 6958
			local segKeys = { -- 6959
				"escort1", -- 6959
				"escort2", -- 6959
				"escort3", -- 6959
				"escort4", -- 6959
				"escort5" -- 6959
			} -- 6959
			local si = 0 -- 6960
			do -- 6960
				si = 0 -- 6961
				while si < #segKeys do -- 6961
					if story.segments[segKeys[si + 1]] == true then -- 6961
						cleared = cleared + 1 -- 6963
					end -- 6963
					si = si + 1 -- 6961
				end -- 6961
			end -- 6961
			self.escortFailed = true -- 6966
			self.escortFailedTicks = 0 -- 6967
			self.projectiles = {} -- 6968
			self.talentModalActive = false -- 6969
			self.craftBench.active = false -- 6970
			self.reloadT = 0 -- 6971
			self:closeReloadPuzzle() -- 6972
			self.gripping = false -- 6973
			self.escortSummary = { -- 6974
				roomKey = self.room.key, -- 6975
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 6976
				seed = st ~= nil and st.randomState or self.run.seed, -- 6977
				equippedWeapon = self.equippedWeapon, -- 6978
				segmentsCleared = cleared, -- 6979
				ranks = ranksCopy -- 6980
			} -- 6980
			self:resetEscortAttempt() -- 6982
			self:flashSet("折返山道 · 重整再赴", 2) -- 6983
			self:log("男主线折返 · 展示小结") -- 6984
			self:emit("campaignFailed", { -- 6985
				room = self.room.key, -- 6986
				hp = 0, -- 6986
				maxHp = self.maxHp, -- 6986
				reset = true, -- 6987
				to = "north_road", -- 6987
				route = self.storyRoute, -- 6987
				summary = true -- 6987
			}) -- 6987
			return -- 6989
		end -- 6989
		self:restartEscortRun() -- 6991
		return -- 6992
	end -- 6992
	local p = self.player -- 6994
	self.projectiles = {} -- 6995
	self.hp = self.maxHp -- 6996
	self.invulnT = INVULN_RESPAWN_TICKS -- 6997
	self.reloadT = 0 -- 6998
	self:closeReloadPuzzle() -- 6999
	self.gripping = false -- 7000
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 7001
	self:log("被击倒") -- 7002
	p.x = self.room.minX + 90 -- 7003
	p.y = 0 -- 7004
	p.depth = 0 -- 7005
	p.vx = 0 -- 7006
	p.vy = 0 -- 7007
	p.onGround = true -- 7008
	p.rollT = 0 -- 7009
	self.partner.x = p.x - 50 -- 7010
	self.partner.y = 0 -- 7011
	self.partner.depth = 0 -- 7012
	self.cam.x = p.x -- 7013
	local i = 0 -- 7014
	do -- 7014
		i = 0 -- 7015
		while i < #self.enemies do -- 7015
			do -- 7015
				local e = self.enemies[i + 1] -- 7016
				if not e.alive then -- 7016
					goto __continue1135 -- 7018
				end -- 7018
				e.x = e.homeX == nil and e.x or e.homeX -- 7020
				if e.homeDepth ~= nil then -- 7020
					e.depth = e.homeDepth -- 7022
				end -- 7022
				e.vx = 0 -- 7024
				e.depthSpeed = 0 -- 7025
				e.knockVx = 0 -- 7026
				e.attackPhase = "none" -- 7027
				e.warnT = 0 -- 7028
				e.fireCd = 40 -- 7029
				e.swingT = 0 -- 7030
				e.awake = false -- 7031
				resetNavState(e.nav) -- 7032
			end -- 7032
			::__continue1135:: -- 7032
			i = i + 1 -- 7015
		end -- 7015
	end -- 7015
	resetNavState(self.partnerNav) -- 7034
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 7035
end -- 6888
function Play.prototype.isEscortRoom(self) -- 7039
	return self.room.key == "north_road" or (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 7040
end -- 7039
function Play.prototype.confirmEscortRestart(self) -- 7044
	if not self.escortFailed then -- 7044
		return false -- 7046
	end -- 7046
	if self.room.key == "north_road" then -- 7046
		self:resetEscortAttempt() -- 7049
		self:requestRoom("north_road", "北山道折筹重开") -- 7050
		return true -- 7051
	end -- 7051
	self:requestRoom("north_road", "男主线失败重开") -- 7053
	return true -- 7054
end -- 7044
function Play.prototype.restartEscortRun(self) -- 7058
	self:resetEscortAttempt() -- 7059
	self:requestRoom("north_road", "男主线失败重开") -- 7060
end -- 7058
function Play.prototype.resetEscortAttempt(self) -- 7068
	local story = self.run.story -- 7069
	local inv = self.run.inventory -- 7070
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 7071
	local nextAttempt = prevAttempt + 1 -- 7072
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 7073
	if vitBonus > 0 then -- 7073
		self.maxHp = math.max(____exports.DEFAULT_SOLDIER_MAX_HP, self.maxHp - vitBonus) -- 7075
		story.maxHp = self.maxHp -- 7076
	end -- 7076
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 7078
	self.hp = self.maxHp -- 7079
	story.hp = self.maxHp -- 7080
	story.cp = nil -- 7081
	self.checkpointSnap = nil -- 7082
	story.carry = false -- 7083
	self.carryOn = false -- 7084
	story.craftedWeapon = "" -- 7085
	self.equippedWeapon = "standard_gun" -- 7086
	story.equippedWeapon = "standard_gun" -- 7087
	story.escortDone = false -- 7088
	self.escortDone = false -- 7089
	story.segments = {} -- 7090
	inv.wood = 0 -- 7091
	inv.bell = 0 -- 7092
	inv.scrap = 0 -- 7093
	inv.wedge = 0 -- 7094
	inv.ammo = 0 -- 7095
	inv.quickbelt = 0 -- 7096
	inv.shield = 0 -- 7097
	inv.pass = 0 -- 7098
	local taken = self.run.taken -- 7099
	local keys = __TS__ObjectKeys(taken) -- 7100
	local i = 0 -- 7101
	do -- 7101
		i = 0 -- 7102
		while i < #keys do -- 7102
			local k = keys[i + 1] -- 7103
			if (string.find(k, "nr_", nil, true) or 0) - 1 == 0 or (string.find(k, "north_road", nil, true) or 0) - 1 == 0 or (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 7103
				__TS__Delete(taken, k) -- 7106
			end -- 7106
			i = i + 1 -- 7102
		end -- 7102
	end -- 7102
	local propKeys = __TS__ObjectKeys(self.run.props) -- 7109
	do -- 7109
		i = 0 -- 7110
		while i < #propKeys do -- 7110
			local pk = propKeys[i + 1] -- 7111
			if (string.find(pk, "nr_", nil, true) or 0) - 1 == 0 or (string.find(pk, "keg_nr_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 7111
				__TS__Delete(self.run.props, pk) -- 7115
			end -- 7115
			i = i + 1 -- 7110
		end -- 7110
	end -- 7110
	self.projectiles = {} -- 7118
	self.bracedShield = nil -- 7119
	self.talentModalActive = false -- 7120
	self.run.joined = true -- 7121
	self.reloadT = 0 -- 7122
	self:closeReloadPuzzle() -- 7123
	self.gripping = false -- 7124
	self.sessionDirty = true -- 7125
	self:flashSet( -- 7126
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 7126
		2 -- 7126
	) -- 7126
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 north_road") -- 7127
	if not self.useEscortDeathSummary then -- 7127
		self:emit("campaignFailed", { -- 7129
			room = self.room.key, -- 7130
			hp = 0, -- 7130
			maxHp = self.maxHp, -- 7130
			reset = true, -- 7131
			to = "north_road", -- 7131
			route = self.storyRoute, -- 7131
			attempt = nextAttempt -- 7131
		}) -- 7131
	end -- 7131
end -- 7068
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 7137
	local i = 0 -- 7138
	do -- 7138
		i = 0 -- 7139
		while i < #self.enemies do -- 7139
			do -- 7139
				if i == skipIndex then -- 7139
					goto __continue1154 -- 7141
				end -- 7141
				local e = self.enemies[i + 1] -- 7143
				if not e.alive or math.abs(e.x - center.x) > radius then -- 7143
					goto __continue1154 -- 7145
				end -- 7145
				e.awake = true -- 7147
				e.fireCd = math.max(e.fireCd or 0, 150) -- 7148
				e.warnT = 0 -- 7149
			end -- 7149
			::__continue1154:: -- 7149
			i = i + 1 -- 7139
		end -- 7139
	end -- 7139
end -- 7137
function Play.prototype.stepEnemies(self, dt, input) -- 7153
	local i = 0 -- 7154
	do -- 7154
		i = 0 -- 7155
		while i < #self.enemies do -- 7155
			local e = self.enemies[i + 1] -- 7156
			if e.hitT > 0 then -- 7156
				e.hitT = e.hitT - dt -- 7158
			end -- 7158
			i = i + 1 -- 7155
		end -- 7155
	end -- 7155
	if self.coveredFlash > 0 then -- 7155
		self.coveredFlash = self.coveredFlash - dt -- 7162
	end -- 7162
	if self.isCampaign or self:isCityExplore() then -- 7162
		self:stepCampaignEnemies(dt, input) -- 7165
		return -- 7166
	end -- 7166
	local nonCampWorld = self:npcNavWorld(true) -- 7168
	do -- 7168
		i = 0 -- 7169
		while i < #self.enemies do -- 7169
			local e = self.enemies[i + 1] -- 7170
			e.vx = 0 -- 7171
			e.depthSpeed = 0 -- 7172
			if e.alive and e.knockVx ~= nil and math.abs(e.knockVx) > 2 then -- 7172
				local resK = moveNpcX( -- 7174
					nonCampWorld, -- 7174
					e.x, -- 7174
					e.y, -- 7174
					e.depth or 0, -- 7174
					e.w, -- 7174
					e.h, -- 7174
					ACTOR_DEPTH_HALF, -- 7174
					e.knockVx * dt -- 7174
				) -- 7174
				e.x = resK.x -- 7175
				e.knockVx = resK.blocked and 0 or e.knockVx * math.max(0, 1 - dt * 11) -- 7176
				if math.abs(e.knockVx) <= 4 then -- 7176
					e.knockVx = 0 -- 7178
				end -- 7178
			elseif not e.alive then -- 7178
				e.knockVx = 0 -- 7181
			end -- 7181
			i = i + 1 -- 7169
		end -- 7169
	end -- 7169
	local tutorialGunnerActive = self.room.key == "tutorial" and not self.childMode and self.player.x >= 350 and self.player.x <= 780 -- 7185
	if (not self:isGateLike() or self.phase ~= "gate-hold") and not tutorialGunnerActive then -- 7185
		if #self.projectiles > 0 then -- 7185
			self:stepProjectiles(dt, input) -- 7188
		end -- 7188
		return -- 7190
	end -- 7190
	do -- 7190
		i = 0 -- 7192
		while i < #self.enemies do -- 7192
			do -- 7192
				local e = self.enemies[i + 1] -- 7193
				if not e.alive or tutorialGunnerActive and e.kind ~= "gunner" then -- 7193
					goto __continue1171 -- 7195
				end -- 7195
				if not tutorialGunnerActive and e.kind == "breaker" then -- 7195
					self:stepBreaker(e, dt) -- 7198
					goto __continue1171 -- 7199
				end -- 7199
				if not tutorialGunnerActive and e.kind == "shield" then -- 7199
					self:stepShield(e, dt, input) -- 7202
					goto __continue1171 -- 7203
				end -- 7203
				local dx = self.player.x - e.x -- 7205
				if math.abs(dx) > 10 then -- 7205
					e.facing = dx >= 0 and 1 or -1 -- 7207
				end -- 7207
				if not tutorialGunnerActive then -- 7207
					e.awake = true -- 7210
					self:stepGunnerTacticalMove(e, dt) -- 7211
				end -- 7211
				if e.warnT > 0 then -- 7211
					e.warnT = e.warnT - 1 -- 7214
					if e.warnT <= 0 then -- 7214
						self:enemyFire(e, input, i) -- 7216
					end -- 7216
					goto __continue1171 -- 7218
				end -- 7218
				if e.fireCd > 0 then -- 7218
					e.fireCd = e.fireCd - 1 -- 7221
					if e.fireCd <= 0 then -- 7221
						e.warnT = WARN_TICKS -- 7223
					end -- 7223
				else -- 7223
					e.warnT = WARN_TICKS -- 7227
				end -- 7227
			end -- 7227
			::__continue1171:: -- 7227
			i = i + 1 -- 7192
		end -- 7192
	end -- 7192
	if not tutorialGunnerActive then -- 7192
		self:applyMeleeEnemySeparation(dt) -- 7231
	end -- 7231
	self:stepProjectiles(dt, input) -- 7233
end -- 7153
function Play.prototype.enemyFire(self, e, _input, enemyIndex) -- 7237
	if enemyIndex == nil then -- 7237
		enemyIndex = -1 -- 7237
	end -- 7237
	local p = self.player -- 7238
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 7238
		self:flashSet("枪声响在远处", 0.4) -- 7240
		e.fireCd = FIRE_COOLDOWN -- 7241
		return -- 7242
	end -- 7242
	local idx = enemyIndex >= 0 and enemyIndex or __TS__ArrayIndexOf(self.enemies, e) -- 7244
	self:spawnEnemyProjectile(e, idx, FIRE_COOLDOWN) -- 7245
end -- 7237
function Play.prototype.blockedByCover(self, enemy, p) -- 7249
	local b = self:coverAt(p) -- 7250
	if b == nil then -- 7250
		return nil -- 7252
	end -- 7252
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 7254
end -- 7249
function Play.prototype.gateFailed(self) -- 7258
	local ____temp_207 -- 7259
	if self.room.story == nil then -- 7259
		____temp_207 = nil -- 7259
	else -- 7259
		____temp_207 = self.room.story.gate -- 7259
	end -- 7259
	local g = ____temp_207 -- 7259
	self:flashSet("被击倒 · 回绞盘，重新就位再守", 2) -- 7260
	self.hp = self.gatePreviewHp > 0 and self.gatePreviewHp or self.maxHp -- 7261
	self.gateWoundWarned = false -- 7262
	self.gateTick = 0 -- 7263
	self.gateSpawned = 0 -- 7264
	self.enemies = {} -- 7265
	self.projectiles = {} -- 7266
	self:resetGateKegs() -- 7267
	self.gateFailCount = self.gateFailCount + 1 -- 7268
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 7270
	self.player.y = 0 -- 7271
	self.player.vy = 0 -- 7272
	self.player.depth = 0 -- 7273
	self.player.depthSpeed = 0 -- 7274
	self.player.onGround = true -- 7275
	self.player.crouch = false -- 7276
	self.player.h = SOLDIER_H -- 7277
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 7278
	self.partner.y = 0 -- 7279
	self.partner.vy = 0 -- 7280
	self.partner.depth = 0 -- 7281
	self.partner.depthSpeed = 0 -- 7282
	self.partner.onGround = true -- 7283
	self.cam.x = self.player.x -- 7284
	self.phase = "gate-idle" -- 7285
	self.phaseTick = 0 -- 7286
	self.coverHug = false -- 7287
	self.coverBlocking = false -- 7288
	self.coverEntity = "" -- 7289
	self.gateNeedConfirm = true -- 7290
	self.gateRestartArmed = false -- 7291
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 7292
end -- 7258
function Play.prototype.finishOutsideCart(self) -- 7296
	self.redCartMemoryT = 30 -- 7297
	if self.run.story ~= nil then -- 7297
		self.run.story.segments.outside_cart = true -- 7299
		self.run.story.segments.outside_memory = true -- 7300
	end -- 7300
	self.sessionDirty = true -- 7302
	self:emit("storyBeat", {beat = "red_cart_memory", x = self.player.x, room = "outside", durationTicks = 30}) -- 7303
end -- 7296
function Play.prototype.stepInteract(self, dt, input) -- 7306
	local p = self.player -- 7307
	self.redCartMemoryT = math.max(0, self.redCartMemoryT - 1) -- 7308
	local calmUsed = self.calmConsumed -- 7309
	self.calmConsumed = false -- 7310
	local calming = self.escort.state == "calming" -- 7312
	self.focusCart = false -- 7313
	if self.room.key == "outside" then -- 7313
		self.focusCart = not calmUsed and not calming and self:cartHandleInReach(p) -- 7315
	end -- 7315
	if not calmUsed and not calming then -- 7315
		self:stepCart(dt, input) -- 7319
	end -- 7319
	if calmUsed then -- 7319
		self:flashSet("安抚 · 敲两下", 0.8) -- 7324
	elseif not calming and input.interact.pressed and not self.gripping and not (self.room.key == "tutorial" and self.childMode) and self.room.key ~= "village" and self.room.key ~= "tower" and not self:isPrologueLike() and not self:isGateLike() and self.room.key ~= "museum" then -- 7324
		if self.knockT > 0 then -- 7324
			self.knocks = self.knocks + 1 -- 7330
		else -- 7330
			self.knocks = 1 -- 7332
		end -- 7332
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 7334
		self.knockT = 1.2 -- 7335
		if self.knocks >= 2 then -- 7335
			self:flashSet("敲两下", 0.8) -- 7337
			self.knocks = 0 -- 7338
		else -- 7338
			self:flashSet("敲一下", 0.5) -- 7340
		end -- 7340
	elseif self.knockT > 0 then -- 7340
		self.knockT = self.knockT - dt -- 7343
		if self.knockT <= 0 then -- 7343
			self.knocks = 0 -- 7345
		end -- 7345
	end -- 7345
	local i = 0 -- 7350
	do -- 7350
		i = 0 -- 7351
		while i < #self.room.marks do -- 7351
			do -- 7351
				local m = self.room.marks[i + 1] -- 7352
				if m.kind ~= 0 then -- 7352
					goto __continue1202 -- 7354
				end -- 7354
				local subjects = {self.partner, self.player} -- 7356
				local k = 0 -- 7357
				do -- 7357
					k = 0 -- 7358
					while k < #subjects do -- 7358
						do -- 7358
							local s = subjects[k + 1] -- 7359
							if not s.alive then -- 7359
								goto __continue1205 -- 7361
							end -- 7361
							local dx = s.x - m.x -- 7363
							local dy = s.y - m.y -- 7364
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 7364
								self.checkpoint = m.x -- 7366
								self.checkpointCartAxle = self.cartAxle -- 7367
								if self.isCampaign then -- 7367
									self:captureCheckpoint(m.x) -- 7370
								end -- 7370
								if self.room.cart.bodyW > 0 then -- 7370
									if self.cartDocked then -- 7370
										self:flashSet("检查点 · 车已落窝", 1) -- 7374
									else -- 7374
										self:flashSet("检查点 · 车还没到位", 1) -- 7376
									end -- 7376
								else -- 7376
									self:flashSet("检查点", 1) -- 7379
								end -- 7379
							end -- 7379
						end -- 7379
						::__continue1205:: -- 7379
						k = k + 1 -- 7358
					end -- 7358
				end -- 7358
			end -- 7358
			::__continue1202:: -- 7358
			i = i + 1 -- 7351
		end -- 7351
	end -- 7351
	self:checkCarryGate() -- 7385
end -- 7306
function Play.prototype.bottleAimHeld(self, input) -- 7388
	return input.aim.held or input:isKbmMode() and input.inside and input.fire.held -- 7389
end -- 7388
function Play.prototype.cancelBottleAim(self, input) -- 7393
	self.aimHold = 0 -- 7394
	self.bottleAimX = -1 -- 7395
	self.bottleAimCancelLatch = self.hasBottle and input ~= nil and self:bottleAimHeld(input) -- 7396
end -- 7393
function Play.prototype.bottleOnShelf(self) -- 7399
	return self.room.bottle ~= nil and not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 -- 7400
end -- 7399
function Play.prototype.canPickUpBottle(self) -- 7403
	local bottle = self.room.bottle -- 7404
	if bottle == nil or not self:bottleOnShelf() then -- 7404
		return false -- 7405
	end -- 7405
	local dx = self.player.x - bottle.x -- 7406
	local dy = self.player.y + self.player.h * 0.5 - bottle.y -- 7407
	local dz = self.player.depth -- 7408
	return dx * dx + dz * dz <= 53 * 53 and dx * dx + dy * dy < 56 * 56 -- 7409
end -- 7403
function Play.prototype.stepVillage(self, dt, input) -- 7413
	if self.room.key ~= "village" and not (self.room.key == "tutorial" and self.childMode) then -- 7413
		return -- 7415
	end -- 7415
	local p = self.player -- 7417
	local scav = self.room.scavenger -- 7418
	if input.interact.pressed and self:canPickUpBottle() then -- 7418
		self.hasBottle = true -- 7422
		self:flashSet("拾起瓶子", 0.8) -- 7423
	end -- 7423
	if self.hasBottle then -- 7423
		local kbmMouseAim = input:isKbmMode() and input.inside -- 7428
		local rawAimHeld = self:bottleAimHeld(input) -- 7429
		local rawAimReleased = input.aim.released or kbmMouseAim and input.fire.released -- 7430
		if input.bottleCanceled then -- 7430
			self:cancelBottleAim(input) -- 7432
		elseif self.bottleAimCancelLatch then -- 7432
			self.bottleAimCancelLatch = rawAimHeld -- 7434
		elseif rawAimHeld then -- 7434
			self.aimHold = self.aimHold + dt -- 7436
			if self.aimHold > 1.2 then -- 7436
				self.aimHold = 1.2 -- 7438
			end -- 7438
			local cached = self:bottleEnd() -- 7442
			if input:isTouchMode() and input.settings.aimAssist and not cached.hitBasin and self.room.basinX ~= nil then -- 7442
				local bx = self.room.basinX -- 7445
				local dBasin = math.sqrt((cached.x - bx) * (cached.x - bx) + (cached.depth - 18) * (cached.depth - 18)) -- 7446
				if dBasin <= 38 then -- 7446
					cached = {x = bx, y = 15, depth = 18, hitBasin = true} -- 7448
				end -- 7448
			end -- 7448
			self.bottleAimX = cached.x -- 7451
			self.bottleAimY = cached.y -- 7452
			self.bottleAimDepth = cached.depth -- 7453
			self.bottleAimHitBasin = cached.hitBasin -- 7454
		else -- 7454
			if rawAimReleased then -- 7454
				if self.aimHold < 0.12 then -- 7454
					self:flashSet( -- 7458
						input:isTouchMode() and "按住画面或「投瓶」拖瞄再松手" or (input:isKbmMode() and "按住 F 或左键瞄一下再松手" or "按住 F 瞄一下再松手"), -- 7459
						0.9 -- 7462
					) -- 7462
				else -- 7462
					local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY, depth = self.bottleAimDepth, hitBasin = self.bottleAimHitBasin}) or self:bottleEnd() -- 7465
					self:throwBottle(____end) -- 7468
				end -- 7468
			end -- 7468
			self:cancelBottleAim() -- 7471
		end -- 7471
	else -- 7471
		self.aimHold = 0 -- 7474
		self.bottleAimX = -1 -- 7475
		self.bottleAimCancelLatch = false -- 7476
	end -- 7476
	local fly = self.bottleFly -- 7481
	if fly ~= nil then -- 7481
		fly.t = fly.t + dt -- 7483
		fly.x = fly.x0 + fly.vx * fly.t -- 7484
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 7485
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 7486
		if fly.t >= ____exports.BOTTLE_FLY_TIME and falling then -- 7486
			self:landBottle(fly) -- 7488
		end -- 7488
	end -- 7488
	if self.bottleLandT > 0 then -- 7488
		self.bottleLandT = self.bottleLandT - dt -- 7492
	end -- 7492
	if scav ~= nil then -- 7492
		self:stepScav(dt, scav) -- 7496
	end -- 7496
	local line = self.room.passLine -- 7499
	if line ~= nil and not self.passed and p.x >= line then -- 7499
		self.passed = true -- 7501
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 7502
	end -- 7502
	local underTable = p.crouch and self:isUnderVillageTable(p) -- 7505
	if underTable then -- 7505
		self.footHintT = self.footHintT - 1 -- 7507
		if self.footHintT <= 0 then -- 7507
			self.footHintT = 90 -- 7509
			local sdx = self.scavX - p.x -- 7510
			local sdz = self.scavDepth - p.depth -- 7511
			local near = math.sqrt(sdx * sdx + sdz * sdz) < 120 -- 7512
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 7513
			local heard = self.scavState == "chase" or near and not walkingAway -- 7514
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 7515
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 7516
		end -- 7516
	else -- 7516
		self.footHintT = 0 -- 7519
	end -- 7519
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 7519
		self.ditchHinted = true -- 7523
		self:flashSet("暗渠口 · 面向后墙，蹲下向里走", 1.4) -- 7524
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 7525
	end -- 7525
	local inCulvert = p.x - p.w / 2 >= self.ox + CULVERT.left and p.x + p.w / 2 <= self.ox + CULVERT.right and p.depth >= CULVERT.front and p.onGround and p.y + p.h <= CULVERT.clearance -- 7528
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 7528
		self:requestRoom("forest", "蹲下钻过暗渠") -- 7531
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 7532
	end -- 7532
end -- 7413
function Play.prototype.bottleEnd(self) -- 7537
	if self.bottleMapper ~= nil then -- 7537
		local hit = self:bottleMapper(self.aimX, self.aimY) -- 7539
		hit.x = math.max( -- 7540
			self.room.minX + 12, -- 7540
			math.min(self.room.maxX - 12, hit.x) -- 7540
		) -- 7540
		return hit -- 7541
	end -- 7541
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 7543
	local clampedX = math.max( -- 7546
		self.room.minX + 12, -- 7546
		math.min(self.room.maxX - 12, aim.x) -- 7546
	) -- 7546
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 7547
	return {x = clampedX, y = g, depth = 0} -- 7548
end -- 7537
function Play.prototype.throwBottle(self, ____end) -- 7552
	local tx = ____end.x -- 7553
	local ty = ____end.y -- 7554
	local p = self.player -- 7555
	local dir = tx >= p.x and 1 or -1 -- 7557
	p.facing = dir -- 7558
	local x0 = p.x + dir * 10 -- 7559
	local y0 = p.y + p.h * 0.7 -- 7560
	self.bottleTargetX = tx -- 7561
	self.bottleTargetY = ty -- 7562
	self.bottleSurfaceY = ty -- 7563
	local vx = (tx - x0) / ____exports.BOTTLE_FLY_TIME -- 7564
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * ____exports.BOTTLE_FLY_TIME * ____exports.BOTTLE_FLY_TIME) / ____exports.BOTTLE_FLY_TIME -- 7565
	self.bottleFly = { -- 7566
		x = x0, -- 7566
		y = y0, -- 7566
		x0 = x0, -- 7566
		y0 = y0, -- 7566
		vx = vx, -- 7566
		vy = vy, -- 7566
		t = 0, -- 7566
		startDepth = p.depth, -- 7566
		target = ____end -- 7566
	} -- 7566
	self.hasBottle = false -- 7567
	self:flashSet("投出", 0.4) -- 7568
	self:emit( -- 7569
		"bottleThrown", -- 7569
		{ -- 7569
			fromX = x0, -- 7570
			fromY = y0, -- 7571
			targetX = tx, -- 7572
			targetY = ty, -- 7573
			flightTicks = math.floor(____exports.BOTTLE_FLY_TIME * 60 + 0.5) -- 7574
		} -- 7574
	) -- 7574
end -- 7552
function Play.prototype.bottleSurfaceAt(self, x, hitBasin) -- 7579
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 7579
		return "soft" -- 7581
	end -- 7581
	local ____hitBasin_208 = hitBasin -- 7583
	if ____hitBasin_208 == nil then -- 7583
		____hitBasin_208 = self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 -- 7583
	end -- 7583
	if ____hitBasin_208 then -- 7583
		return "iron" -- 7584
	end -- 7584
	return "brick" -- 7586
end -- 7579
function Play.prototype.landBottle(self, fly) -- 7590
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 7591
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 7592
	local s = self.room.scavenger -- 7593
	local surface = self:bottleSurfaceAt(x, fly.target.hitBasin) -- 7594
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 7595
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 7596
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 7597
	self.bottleFly = nil -- 7598
	self.bottleTargetX = -1 -- 7599
	self.bottleTargetY = 0 -- 7600
	self.bottleSurfaceY = -1 -- 7601
	self.bottleLandX = x -- 7602
	self.bottleLandY = y -- 7603
	self.bottleLandDepth = fly.target.depth -- 7604
	self.bottleLandSurface = surface -- 7605
	self.bottleLandT = 0.9 -- 7606
	self:emit("bottleLanded", { -- 7607
		x = x, -- 7608
		y = y, -- 7609
		surface = surface, -- 7610
		heard = heard, -- 7611
		resonance = surface == "iron", -- 7612
		stallTicks = heard and stallTicks or 0, -- 7613
		scavState = self.scavState -- 7614
	}) -- 7614
	self:hearBottle(x, surface, fly.target.depth) -- 7616
end -- 7590
function Play.prototype.hearBottle(self, x, surface, landDepth) -- 7620
	if surface == nil then -- 7620
		surface = "brick" -- 7620
	end -- 7620
	if landDepth == nil then -- 7620
		landDepth = SCAVENGER_DEPTH -- 7620
	end -- 7620
	local s = self.room.scavenger -- 7621
	if s == nil then -- 7621
		return -- 7623
	end -- 7623
	if surface == "soft" then -- 7623
		self:flashSet("落在软土 · 没出声", 0.8) -- 7626
		return -- 7627
	end -- 7627
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 7629
	if math.abs(x - self.scavX) > effRange then -- 7629
		self:flashSet("落地 · 他没听见", 0.6) -- 7631
		return -- 7632
	end -- 7632
	self.scavChase = false -- 7635
	self.scavSee = 0 -- 7636
	self.scavVx = 0 -- 7637
	self.scavDepthSpeed = 0 -- 7638
	self.scavState = "turn" -- 7639
	self.scavT = s.hearTicks -- 7640
	resetNavState(self.scavNav) -- 7641
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 7642
	if math.abs(self.scavTargetX - self.scavX) > 2 then -- 7642
		self.scavDir = self.scavTargetX >= self.scavX and 1 or -1 -- 7644
	end -- 7644
	local road = self.room.depth -- 7647
	local minD = road ~= nil and road.min + 12 or -40 -- 7648
	local maxD = math.min(road ~= nil and road.max - 12 or 40, CULVERT.front - 12) -- 7649
	self.scavTargetDepth = surface == "iron" and math.max( -- 7650
		minD, -- 7651
		math.min(maxD, 14) -- 7651
	) or math.max( -- 7651
		minD, -- 7652
		math.min(maxD, landDepth) -- 7652
	) -- 7652
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 7653
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 7654
end -- 7620
function Play.prototype.stepScav(self, dt, s) -- 7658
	if self.scavState == "chase" then -- 7658
		return -- 7661
	end -- 7661
	self.scavVx = 0 -- 7663
	self.scavDepthSpeed = 0 -- 7664
	if self.scavState == "turn" then -- 7664
		self.scavT = self.scavT - 1 -- 7666
		if self.scavT <= 0 then -- 7666
			self.scavState = "walk" -- 7668
			resetNavState(self.scavNav) -- 7669
		end -- 7669
		return -- 7671
	end -- 7671
	if self.scavState == "walk" then -- 7671
		local moved = self:moveNpcOnPlane( -- 7674
			self.scavX, -- 7674
			self.scavDepth, -- 7674
			self.scavTargetX, -- 7674
			self.scavTargetDepth, -- 7674
			s.approachSpeed, -- 7674
			dt, -- 7674
			14, -- 7674
			9, -- 7674
			s.h, -- 7674
			self.scavNav -- 7674
		) -- 7674
		self.scavX = moved.x -- 7675
		self.scavDepth = moved.depth -- 7676
		self.scavVx = moved.vx -- 7677
		self.scavDepthSpeed = moved.depthSpeed -- 7678
		if moved.movedDirX ~= 0 then -- 7678
			self.scavDir = moved.movedDirX -- 7680
		end -- 7680
		if moved.arrived or moved.blockedHold then -- 7680
			self.scavState = "stall" -- 7683
			self.scavT = s.stallTicks + self.scavStallBonus -- 7684
			self.scavStallBonus = 0 -- 7685
			self.scavVx = 0 -- 7686
			self.scavDepthSpeed = 0 -- 7687
			resetNavState(self.scavNav) -- 7688
			return -- 7689
		end -- 7689
		return -- 7691
	end -- 7691
	if self.scavState == "stall" then -- 7691
		self.scavT = self.scavT - 1 -- 7694
		if self.scavT <= 0 then -- 7694
			self.scavState = "back" -- 7696
			resetNavState(self.scavNav) -- 7697
		end -- 7697
		return -- 7699
	end -- 7699
	if self.scavState == "back" then -- 7699
		local homeX = math.max( -- 7702
			s.x0, -- 7702
			math.min(s.x1, self.scavX) -- 7702
		) -- 7702
		local moved = self:moveNpcOnPlane( -- 7703
			self.scavX, -- 7703
			self.scavDepth, -- 7703
			homeX, -- 7703
			SCAVENGER_DEPTH, -- 7703
			s.approachSpeed, -- 7703
			dt, -- 7703
			14, -- 7703
			9, -- 7703
			s.h, -- 7703
			self.scavNav -- 7703
		) -- 7703
		self.scavX = moved.x -- 7704
		self.scavDepth = moved.depth -- 7705
		self.scavVx = moved.vx -- 7706
		self.scavDepthSpeed = moved.depthSpeed -- 7707
		if moved.movedDirX ~= 0 then -- 7707
			self.scavDir = moved.movedDirX -- 7709
		end -- 7709
		if moved.arrived or moved.blockedHold then -- 7709
			if moved.arrived then -- 7709
				self.scavDepth = SCAVENGER_DEPTH -- 7713
			end -- 7713
			self.scavState = "patrol" -- 7715
			resetNavState(self.scavNav) -- 7716
			return -- 7717
		end -- 7717
		return -- 7719
	end -- 7719
	local world = self:npcNavWorld(false) -- 7721
	local prevX = self.scavX -- 7722
	local prevD = self.scavDepth -- 7723
	local resX = moveNpcX( -- 7724
		world, -- 7724
		self.scavX, -- 7724
		0, -- 7724
		self.scavDepth, -- 7724
		28, -- 7724
		s.h, -- 7724
		9, -- 7724
		self.scavDir * s.patrolSpeed * dt -- 7724
	) -- 7724
	self.scavX = resX.x -- 7725
	if resX.blocked or self.scavX >= s.x1 then -- 7725
		if self.scavX > s.x1 then -- 7725
			self.scavX = s.x1 -- 7727
		end -- 7727
		self.scavDir = -1 -- 7728
	elseif self.scavX <= s.x0 then -- 7728
		self.scavX = s.x0 -- 7730
		self.scavDir = 1 -- 7731
	end -- 7731
	local depthBack = SCAVENGER_DEPTH - self.scavDepth -- 7733
	if math.abs(depthBack) > 0.5 then -- 7733
		local maxD = s.patrolSpeed * 0.6 * dt -- 7735
		local resD = moveNpcDepth( -- 7736
			world, -- 7736
			self.scavX, -- 7736
			0, -- 7736
			self.scavDepth, -- 7736
			28, -- 7736
			s.h, -- 7736
			9, -- 7736
			math.max( -- 7736
				-maxD, -- 7736
				math.min(maxD, depthBack) -- 7736
			), -- 7736
			9 -- 7736
		) -- 7736
		self.scavDepth = resD.depth -- 7737
	end -- 7737
	self.scavVx = dt > 0 and (self.scavX - prevX) / dt or 0 -- 7739
	self.scavDepthSpeed = dt > 0 and (self.scavDepth - prevD) / dt or 0 -- 7740
end -- 7658
function Play.prototype.stepCart(self, dt, input) -- 7747
	local p = self.player -- 7748
	local c = self.room.cart -- 7749
	if self.gripping then -- 7749
		if not input.interact.held then -- 7749
			self.gripping = false -- 7753
			self:flashSet("松开车把", 0.4) -- 7754
			return -- 7755
		end -- 7755
	else -- 7755
		if not input.interact.pressed then -- 7755
			return -- 7759
		end -- 7759
		if not self:cartHandleInReach(p) then -- 7759
			return -- 7762
		end -- 7762
		local track = c.depth or 0 -- 7764
		if self:limitDepth(p, track) ~= track then -- 7764
			return -- 7766
		end -- 7766
		p.depth = track -- 7768
		p.depthSpeed = 0 -- 7769
		self.gripping = true -- 7770
		self:flashSet("握住车把", 0.4) -- 7771
		return -- 7772
	end -- 7772
	if self.cartDocked then -- 7772
		return -- 7776
	end -- 7776
	local dir = input.moveX -- 7778
	if dir == 0 then -- 7778
		return -- 7780
	end -- 7780
	local lo = math.min(c.startX, c.endX) -- 7782
	local hi = math.max(c.startX, c.endX) -- 7783
	local next = self.cartAxle + dir * CART_SPEED * dt -- 7784
	if next < lo then -- 7784
		next = lo -- 7786
	end -- 7786
	if next > hi then -- 7786
		next = hi -- 7789
	end -- 7789
	local delta = next - self.cartAxle -- 7791
	if delta == 0 then -- 7791
		return -- 7793
	end -- 7793
	self.cartAxle = next -- 7795
	p.x = p.x + delta -- 7796
	p.facing = dir > 0 and 1 or -1 -- 7797
	self:slideX(p, 0) -- 7798
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 7798
		self.gripping = false -- 7800
		self:flashSet("跟不上了，脱手", 0.6) -- 7801
		return -- 7802
	end -- 7802
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 7802
		self.cartDocked = true -- 7805
		self.gripping = false -- 7806
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 7807
		self:flashSet("车轮落窝", 1.2) -- 7808
		if self.room.key == "outside" then -- 7808
			self:finishOutsideCart() -- 7810
		end -- 7810
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 7810
		self:flashSet("车轮回到起点", 0.5) -- 7813
	end -- 7813
end -- 7747
function Play.prototype.requestRoom(self, key, reason) -- 7821
	if self.wantRoom ~= "" then -- 7821
		return -- 7825
	end -- 7825
	self.wantRoom = key -- 7827
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 7828
end -- 7821
function Play.prototype.checkCarryGate(self) -- 7835
	if self.room.key == "checkpoint" then -- 7835
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 7835
			self.carryCartAxle = self.cartAxle -- 7838
			self.carryCartDocked = self.cartDocked -- 7839
			self:requestRoom("gate", "检查站出口") -- 7840
			self:flashSet("出检查站 · 城门", 1.2) -- 7841
		end -- 7841
		return -- 7843
	end -- 7843
	if self.room.key == "outside" then -- 7843
		if self.cartDocked and self.checkpoint < 380 and self.player.x >= self.ox + 380 and self.player.y <= 56 then -- 7843
			self.checkpoint = 380 -- 7848
			self.checkpointCartAxle = self.cartAxle -- 7849
			self:flashSet("检查点 · 车已落窝", 1) -- 7850
		end -- 7850
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 7850
			self.carryCartAxle = self.cartAxle -- 7855
			self.carryCartDocked = self.cartDocked -- 7856
			self:requestRoom("village", "墙根走完") -- 7857
			self:flashSet("墙根走完 · 进村口", 1.2) -- 7858
		end -- 7858
	end -- 7858
end -- 7835
function Play.prototype.aimAt(self, wx, wy) -- 7865
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 7866
	self.aimX = s.x -- 7867
	self.aimY = s.y -- 7868
end -- 7865
function Play.prototype.queryAimHit(self, sx, sy) -- 7872
	local qx = sx == nil and self.aimX or sx -- 7873
	local qy = sy == nil and self.aimY or sy -- 7874
	local a = self.player -- 7875
	local AIM_TOL = 10 -- 7876
	local KEG_HALF = 14 + AIM_TOL -- 7877
	local KEG_H = 34 + AIM_TOL -- 7878
	if self.rayMapper ~= nil then -- 7878
		local r3 = self:rayMapper(qx, qy) -- 7881
		local rLen = math.sqrt(r3.dx * r3.dx + r3.dy * r3.dy + r3.dz * r3.dz) -- 7882
		local dx = rLen > 0.000001 and r3.dx / rLen or a.facing -- 7883
		local dy = rLen > 0.000001 and r3.dy / rLen or 0 -- 7884
		local dz = rLen > 0.000001 and r3.dz / rLen or 0 -- 7885
		local bestEnemyT = -1 -- 7887
		local bestEnemyIdx = -1 -- 7888
		local i = 0 -- 7889
		do -- 7889
			i = 0 -- 7890
			while i < #self.enemies do -- 7890
				do -- 7890
					local e = self.enemies[i + 1] -- 7891
					if not e.alive then -- 7891
						goto __continue1300 -- 7893
					end -- 7893
					local ez = e.depth or 0 -- 7895
					local halfW = e.w * 0.5 + AIM_TOL -- 7896
					local halfD = ACTOR_DEPTH_HALF + AIM_TOL -- 7897
					local t = ____exports.hitAABB3D( -- 7898
						r3.ox, -- 7899
						r3.oy, -- 7899
						r3.oz, -- 7899
						dx, -- 7899
						dy, -- 7899
						dz, -- 7899
						e.x - halfW, -- 7900
						e.x + halfW, -- 7900
						e.y - 4, -- 7901
						e.y + e.h + AIM_TOL, -- 7901
						ez - halfD, -- 7902
						ez + halfD -- 7902
					) -- 7902
					if t >= 0 and (bestEnemyT < 0 or t < bestEnemyT) then -- 7902
						bestEnemyT = t -- 7905
						bestEnemyIdx = i -- 7906
					end -- 7906
				end -- 7906
				::__continue1300:: -- 7906
				i = i + 1 -- 7890
			end -- 7890
		end -- 7890
		local bestKegT = -1 -- 7910
		local bestKegIdx = -1 -- 7911
		do -- 7911
			i = 0 -- 7912
			while i < #self.kegs do -- 7912
				do -- 7912
					local k = self.kegs[i + 1] -- 7913
					if k.exploded then -- 7913
						goto __continue1304 -- 7915
					end -- 7915
					local t = ____exports.hitAABB3D( -- 7917
						r3.ox, -- 7918
						r3.oy, -- 7918
						r3.oz, -- 7918
						dx, -- 7918
						dy, -- 7918
						dz, -- 7918
						k.x - KEG_HALF, -- 7919
						k.x + KEG_HALF, -- 7919
						k.y - 4, -- 7920
						k.y + KEG_H, -- 7920
						k.depth - KEG_HALF, -- 7921
						k.depth + KEG_HALF -- 7921
					) -- 7921
					if t >= 0 and (bestKegT < 0 or t < bestKegT) then -- 7921
						bestKegT = t -- 7924
						bestKegIdx = i -- 7925
					end -- 7925
				end -- 7925
				::__continue1304:: -- 7925
				i = i + 1 -- 7912
			end -- 7912
		end -- 7912
		local solid = self:raycastSolid3D( -- 7929
			r3.ox, -- 7929
			r3.oy, -- 7929
			r3.oz, -- 7929
			dx, -- 7929
			dy, -- 7929
			dz, -- 7929
			3000, -- 7929
			true -- 7929
		) -- 7929
		local tSolid = solid.t -- 7930
		local tGround = -1 -- 7931
		if dy < -0.0001 then -- 7931
			local tg = -r3.oy / dy -- 7933
			if tg >= 0 and tg <= 3000 then -- 7933
				tGround = tg -- 7935
			end -- 7935
		end -- 7935
		local kegValid = bestKegIdx >= 0 and (tSolid < 0 or bestKegT <= tSolid + 14) -- 7940
		local enemyValid = bestEnemyIdx >= 0 and (tSolid < 0 or bestEnemyT <= tSolid + 14) -- 7941
		if kegValid and (not enemyValid or bestKegT <= bestEnemyT) then -- 7941
			local k = self.kegs[bestKegIdx + 1] -- 7943
			local occluded = not self:isKegLineClear(bestKegIdx) -- 7944
			return { -- 7945
				kind = "keg", -- 7946
				x = k.x, -- 7947
				y = k.y + 18, -- 7948
				depth = k.depth, -- 7949
				enemyIndex = -1, -- 7950
				kegIndex = bestKegIdx, -- 7951
				shieldBlocked = false, -- 7952
				occluded = occluded, -- 7953
				distance = bestKegT -- 7954
			} -- 7954
		end -- 7954
		if enemyValid then -- 7954
			local e = self.enemies[bestEnemyIdx + 1] -- 7958
			local hx = r3.ox + dx * bestEnemyT -- 7959
			local hy = math.max( -- 7960
				e.y, -- 7960
				math.min(e.y + e.h, r3.oy + dy * bestEnemyT) -- 7960
			) -- 7960
			local hz = e.depth or 0 -- 7961
			local mx = a.x + (e.x >= a.x and 8 or -8) -- 7962
			local my = a.y + a.h * 0.72 -- 7963
			local mz = a.depth -- 7964
			local mdx = e.x - mx -- 7965
			local mdy = hy - my -- 7966
			local mdz = hz - mz -- 7967
			local mDist = math.sqrt(mdx * mdx + mdy * mdy + mdz * mdz) -- 7968
			local occluded = false -- 7969
			if self.reloadPendingEffect ~= "light" and mDist > 4 then -- 7969
				local mWall = self:raycastSolid3D( -- 7971
					mx, -- 7971
					my, -- 7971
					mz, -- 7971
					mdx / mDist, -- 7971
					mdy / mDist, -- 7971
					mdz / mDist, -- 7971
					mDist - 6, -- 7971
					true -- 7971
				) -- 7971
				occluded = mWall.t >= 0 -- 7972
			end -- 7972
			local fromFront = a.x < e.x and (e.facing or -1) <= 0 or a.x > e.x and (e.facing or 1) >= 0 -- 7974
			local shieldBlocked = e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and hy <= e.y + 64 -- 7975
			return { -- 7976
				kind = "enemy", -- 7977
				x = hx, -- 7978
				y = hy, -- 7979
				depth = hz, -- 7980
				enemyIndex = bestEnemyIdx, -- 7981
				kegIndex = -1, -- 7982
				shieldBlocked = shieldBlocked, -- 7983
				occluded = occluded, -- 7984
				distance = bestEnemyT -- 7985
			} -- 7985
		end -- 7985
		if tSolid >= 0 and (tGround < 0 or tSolid <= tGround) then -- 7985
			return { -- 7989
				kind = "solid", -- 7990
				x = r3.ox + dx * tSolid, -- 7991
				y = r3.oy + dy * tSolid, -- 7992
				depth = r3.oz + dz * tSolid, -- 7993
				enemyIndex = -1, -- 7994
				kegIndex = -1, -- 7995
				shieldBlocked = false, -- 7996
				occluded = false, -- 7997
				distance = tSolid -- 7998
			} -- 7998
		end -- 7998
		if tGround >= 0 then -- 7998
			return { -- 8002
				kind = "ground", -- 8003
				x = r3.ox + dx * tGround, -- 8004
				y = 0, -- 8005
				depth = r3.oz + dz * tGround, -- 8006
				enemyIndex = -1, -- 8007
				kegIndex = -1, -- 8008
				shieldBlocked = false, -- 8009
				occluded = false, -- 8010
				distance = tGround -- 8011
			} -- 8011
		end -- 8011
		return { -- 8014
			kind = "none", -- 8015
			x = r3.ox + dx * 700, -- 8016
			y = math.max(0, r3.oy + dy * 700), -- 8017
			depth = r3.oz + dz * 700, -- 8018
			enemyIndex = -1, -- 8019
			kegIndex = -1, -- 8020
			shieldBlocked = false, -- 8021
			occluded = false, -- 8022
			distance = 700 -- 8023
		} -- 8023
	end -- 8023
	local ox = a.x + a.facing * 8 -- 8028
	local muzzleY = a.y + a.h * 0.72 -- 8029
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 8030
	local aim = self.worldMapper ~= nil and self.worldMapper(qx, qy) or ____exports.screenToWorld(qx, qy, self.cam, self.view) -- 8031
	local dx = aim.x - ox -- 8034
	local dy = aim.y - oy -- 8035
	local len = math.sqrt(dx * dx + dy * dy) -- 8036
	if len < 0.001 then -- 8036
		dx = a.facing -- 8038
		dy = 0 -- 8039
	else -- 8039
		dx = dx / len -- 8041
		dy = dy / len -- 8042
	end -- 8042
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 8044
	local hitKeg = self:raycastKegsPlanar(ray) -- 8045
	local hitEnemy = self:raycastEnemies(ray) -- 8046
	if hitKeg.t >= 0 and (hitEnemy.t < 0 or hitKeg.t <= hitEnemy.t) then -- 8046
		local k = self.kegs[hitKeg.index + 1] -- 8048
		return { -- 8049
			kind = "keg", -- 8050
			x = k.x, -- 8051
			y = k.y + 18, -- 8052
			depth = k.depth, -- 8053
			enemyIndex = -1, -- 8054
			kegIndex = hitKeg.index, -- 8055
			shieldBlocked = false, -- 8056
			occluded = not self:isKegLineClear(hitKeg.index), -- 8057
			distance = hitKeg.t -- 8058
		} -- 8058
	end -- 8058
	if hitEnemy.t >= 0 then -- 8058
		local e = self.enemies[hitEnemy.index + 1] -- 8062
		local impactYWorld = math.max( -- 8063
			e.y, -- 8063
			math.min(e.y + e.h, oy + dy * hitEnemy.t - (e.depth or 0) * DEPTH_Y_SCALE) -- 8063
		) -- 8063
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 8064
		local shieldBlocked = e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactYWorld <= e.y + 64 -- 8065
		return { -- 8066
			kind = "enemy", -- 8067
			x = ox + dx * hitEnemy.t, -- 8068
			y = impactYWorld, -- 8069
			depth = e.depth or 0, -- 8070
			enemyIndex = hitEnemy.index, -- 8071
			kegIndex = -1, -- 8072
			shieldBlocked = shieldBlocked, -- 8073
			occluded = not self:isEnemyLineClear(hitEnemy.index), -- 8074
			distance = hitEnemy.t -- 8075
		} -- 8075
	end -- 8075
	return { -- 8078
		kind = "none", -- 8079
		x = aim.x, -- 8080
		y = math.max(0, aim.y - a.depth * DEPTH_Y_SCALE), -- 8081
		depth = a.depth, -- 8082
		enemyIndex = -1, -- 8083
		kegIndex = -1, -- 8084
		shieldBlocked = false, -- 8085
		occluded = false, -- 8086
		distance = len -- 8087
	} -- 8087
end -- 7872
function Play.prototype.detonateKeg(self, kegIndex) -- 8092
	local k = self.kegs[kegIndex + 1] -- 8093
	if k == nil or k.exploded then -- 8093
		return false -- 8095
	end -- 8095
	k.exploded = true -- 8097
	self.run.props["keg_" .. k.id] = {broken = true, hp = 0, wedge = false} -- 8098
	local r = k.radius > 0 and k.radius or ____exports.POWDER_KEG_DEFAULT_RADIUS -- 8099
	local ky = k.y + 18 -- 8100
	local killed = 0 -- 8101
	local staggered = 0 -- 8102
	local i = 0 -- 8103
	do -- 8103
		i = 0 -- 8104
		while i < #self.enemies do -- 8104
			do -- 8104
				local e = self.enemies[i + 1] -- 8105
				if not e.alive or e.kind == "target" then -- 8105
					goto __continue1321 -- 8107
				end -- 8107
				local dx = e.x - k.x -- 8109
				local dy = e.y + e.h * 0.45 - ky -- 8110
				local dz = (e.depth or 0) - k.depth -- 8111
				local dist = math.sqrt(dx * dx + dy * dy + dz * dz) -- 8112
				if dist > r then -- 8112
					goto __continue1321 -- 8114
				end -- 8114
				local pushDir = dx >= 0 and 1 or -1 -- 8116
				if e.kind == "shield" and (e.shieldHp or 0) > 0 and dist > r * 0.65 then -- 8116
					e.shieldHp = 0 -- 8118
					e.warnT = 0 -- 8119
					e.attackPhase = "none" -- 8120
					e.fireCd = 120 -- 8121
					e.hitT = 0.45 -- 8122
					self:applyEnemyKnockback(e, pushDir * 56, false) -- 8123
					staggered = staggered + 1 -- 8124
				else -- 8124
					e.alive = false -- 8126
					e.hitT = 0.5 -- 8127
					if e.kind == "shield" then -- 8127
						e.shieldHp = 0 -- 8129
					end -- 8129
					self:applyEnemyKnockback(e, pushDir * 36, true) -- 8131
					self:dropFor(e) -- 8132
					killed = killed + 1 -- 8133
				end -- 8133
			end -- 8133
			::__continue1321:: -- 8133
			i = i + 1 -- 8104
		end -- 8104
	end -- 8104
	do -- 8104
		i = 0 -- 8137
		while i < #self.boxes do -- 8137
			do -- 8137
				local b = self.boxes[i + 1] -- 8138
				if b.breakable == nil or b.broken == true or b.hidden == true then -- 8138
					goto __continue1328 -- 8140
				end -- 8140
				local bcx = (b.x0 + b.x1) * 0.5 -- 8142
				local bcy = (b.y0 + b.y1) * 0.5 -- 8143
				local bcz = b.depth ~= nil and (b.depth.min + b.depth.max) * 0.5 or k.depth -- 8144
				local bd = math.sqrt((bcx - k.x) * (bcx - k.x) + (bcy - ky) * (bcy - ky) + (bcz - k.depth) * (bcz - k.depth)) -- 8145
				if bd <= r * 0.78 then -- 8145
					self:damageProp(b, 2) -- 8147
				end -- 8147
			end -- 8147
			::__continue1328:: -- 8147
			i = i + 1 -- 8137
		end -- 8137
	end -- 8137
	self:emit("kegExplode", { -- 8150
		id = k.id, -- 8151
		kegIndex = kegIndex, -- 8152
		x = k.x, -- 8153
		y = ky, -- 8154
		depth = k.depth, -- 8155
		radius = r, -- 8156
		killed = killed, -- 8157
		staggered = staggered -- 8158
	}) -- 8158
	if killed > 0 then -- 8158
		self:flashSet( -- 8161
			("火药瓮引爆 · 炸倒 " .. tostring(killed)) .. " 名敌兵！", -- 8161
			1.2 -- 8161
		) -- 8161
	elseif staggered > 0 then -- 8161
		self:flashSet("火药瓮引爆 · 震碎敌盾！", 1.1) -- 8163
	else -- 8163
		self:flashSet("火药瓮轰然引爆！", 0.9) -- 8165
	end -- 8165
	self:log((("引爆火药瓮 " .. k.id) .. " killed=") .. tostring(killed)) -- 8167
	do -- 8167
		i = 0 -- 8169
		while i < #self.kegs do -- 8169
			do -- 8169
				local other = self.kegs[i + 1] -- 8170
				if other.exploded then -- 8170
					goto __continue1335 -- 8172
				end -- 8172
				local d = math.sqrt((other.x - k.x) * (other.x - k.x) + (other.y - k.y) * (other.y - k.y) + (other.depth - k.depth) * (other.depth - k.depth)) -- 8174
				if d <= r * 0.88 then -- 8174
					self:detonateKeg(i) -- 8180
				end -- 8180
			end -- 8180
			::__continue1335:: -- 8180
			i = i + 1 -- 8169
		end -- 8169
	end -- 8169
	return true -- 8183
end -- 8092
function Play.prototype.shoot(self, a) -- 8186
	if (self.isCampaign or self:isCityExplore()) and self.reloadT > 0 then -- 8186
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 8188
		return -- 8189
	end -- 8189
	local rawEffect = self:consumeReloadEffect() -- 8191
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 8192
	local reloadEffect = rawEffect -- 8193
	if self.rayMapper ~= nil then -- 8193
		local q = self:queryAimHit(self.aimX, self.aimY) -- 8197
		local tx = q.x -- 8198
		local ty = q.y -- 8199
		local tz = q.depth -- 8200
		if math.abs(tx - a.x) > 2 then -- 8200
			a.facing = tx >= a.x and 1 or -1 -- 8202
		end -- 8202
		local mx = a.x + a.facing * 8 -- 8204
		local my = a.y + a.h * 0.72 -- 8205
		local mz = a.depth -- 8206
		local vdx = tx - mx -- 8207
		local vdy = ty - my -- 8208
		local vdz = tz - mz -- 8209
		local targetDist = math.sqrt(vdx * vdx + vdy * vdy + vdz * vdz) -- 8210
		local ux = targetDist > 0.001 and vdx / targetDist or a.facing -- 8211
		local uy = targetDist > 0.001 and vdy / targetDist or 0 -- 8212
		local uz = targetDist > 0.001 and vdz / targetDist or 0 -- 8213
		local maxRayDist = math.max(targetDist, 760) -- 8214
		local wallHit = self:raycastSolid3D( -- 8216
			mx, -- 8216
			my, -- 8216
			mz, -- 8216
			ux, -- 8216
			uy, -- 8216
			uz, -- 8216
			maxRayDist, -- 8216
			true -- 8216
		) -- 8216
		local tWall = wallHit.t -- 8217
		local hitKegIdx = q.kind == "keg" and q.kegIndex or -1 -- 8220
		local tKeg = hitKegIdx >= 0 and targetDist or -1 -- 8221
		local hitEnemyIdx = q.kind == "enemy" and q.enemyIndex or -1 -- 8222
		local tEnemy = hitEnemyIdx >= 0 and targetDist or -1 -- 8223
		if hitKegIdx < 0 and hitEnemyIdx < 0 then -- 8223
			local mKeg = self:raycastKegs3D( -- 8226
				mx, -- 8226
				my, -- 8226
				mz, -- 8226
				ux, -- 8226
				uy, -- 8226
				uz, -- 8226
				maxRayDist, -- 8226
				10 -- 8226
			) -- 8226
			local mEnemy = self:raycastEnemies3D( -- 8227
				mx, -- 8227
				my, -- 8227
				mz, -- 8227
				ux, -- 8227
				uy, -- 8227
				uz, -- 8227
				maxRayDist, -- 8227
				10 -- 8227
			) -- 8227
			if mKeg.index >= 0 and (mEnemy.index < 0 or mKeg.t <= mEnemy.t) then -- 8227
				hitKegIdx = mKeg.index -- 8229
				tKeg = mKeg.t -- 8230
			elseif mEnemy.index >= 0 then -- 8230
				hitEnemyIdx = mEnemy.index -- 8232
				tEnemy = mEnemy.t -- 8233
			end -- 8233
		end -- 8233
		local oyLegacy = my + mz * DEPTH_Y_SCALE -- 8237
		self:applyFireDanger(mx) -- 8238
		if hitKegIdx >= 0 and (tWall < 0 or tKeg <= tWall + 6 or reloadEffect == "light") then -- 8238
			local k = self.kegs[hitKegIdx + 1] -- 8242
			local ix = k.x -- 8243
			local iyW = k.y + 18 -- 8244
			local iz = k.depth -- 8245
			self.trace = { -- 8246
				x0 = mx, -- 8247
				y0 = oyLegacy, -- 8247
				x1 = ix, -- 8248
				y1 = iyW + iz * DEPTH_Y_SCALE, -- 8248
				hit = true, -- 8249
				z0 = mz, -- 8250
				z1 = iz, -- 8250
				y0World = my, -- 8250
				y1World = iyW -- 8250
			} -- 8250
			self.traceT = 0.12 -- 8252
			self:detonateKeg(hitKegIdx) -- 8253
			if self.isCampaign or self:isCityExplore() then -- 8253
				self:beginReload() -- 8255
			end -- 8255
			self:emit("shotResolved", { -- 8257
				hit = true, -- 8258
				enemyIndex = -1, -- 8259
				enemyX = -1, -- 8260
				kegHit = true, -- 8261
				kegId = k.id, -- 8262
				aimX = tx, -- 8263
				aimY = ty, -- 8264
				impactX = ix, -- 8265
				impactY = iyW + iz * DEPTH_Y_SCALE, -- 8266
				impactYWorld = iyW, -- 8267
				impactDepth = iz -- 8268
			}) -- 8268
			return -- 8270
		end -- 8270
		local enemyHit = hitEnemyIdx >= 0 and (tWall < 0 or tEnemy <= tWall + 6 or reloadEffect == "light") -- 8274
		if enemyHit then -- 8274
			local e = self.enemies[hitEnemyIdx + 1] -- 8276
			local ix = q.kind == "enemy" and tx or mx + ux * tEnemy -- 8277
			local iyW = math.max( -- 8278
				e.y, -- 8278
				math.min(e.y + e.h, q.kind == "enemy" and ty or my + uy * tEnemy) -- 8278
			) -- 8278
			local iz = e.depth or 0 -- 8279
			self.trace = { -- 8280
				x0 = mx, -- 8281
				y0 = oyLegacy, -- 8281
				x1 = ix, -- 8282
				y1 = iyW + iz * DEPTH_Y_SCALE, -- 8282
				hit = true, -- 8283
				z0 = mz, -- 8284
				z1 = iz, -- 8284
				y0World = my, -- 8284
				y1World = iyW -- 8284
			} -- 8284
			self.traceT = 0.12 -- 8286
			local fromFront = a.x < e.x and ux > 0 or a.x > e.x and ux < 0 -- 8287
			local shieldTopWorld = e.y + 64 -- 8288
			if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and iyW <= shieldTopWorld then -- 8288
				local pushRank = self:talentRank("push_force") -- 8290
				local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 8291
				e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 8292
				e.hitT = 0.3 -- 8293
				if reloadEffect == "push" then -- 8293
					local kb = 46 + 24 * pushRank -- 8295
					self:applyEnemyKnockback(e, a.facing * kb, false) -- 8296
					if pushRank > 0 then -- 8296
						self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, hitEnemyIdx) -- 8298
					end -- 8298
					self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 8300
					self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 8301
				else -- 8301
					self:flashSet( -- 8303
						(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 8303
						0.8 -- 8303
					) -- 8303
				end -- 8303
				self:emit("shotResolved", { -- 8305
					hit = true, -- 8306
					enemyIndex = hitEnemyIdx, -- 8306
					enemyX = e.x, -- 8306
					aimX = tx, -- 8306
					aimY = ty, -- 8306
					impactX = ix, -- 8307
					impactY = iyW + iz * DEPTH_Y_SCALE, -- 8307
					impactYWorld = iyW, -- 8307
					impactDepth = iz, -- 8307
					shield = true -- 8307
				}) -- 8307
				if self.isCampaign or self:isCityExplore() then -- 8307
					self:beginReload() -- 8310
				end -- 8310
				return -- 8312
			end -- 8312
			e.alive = false -- 8314
			e.hitT = 0.4 -- 8315
			self:flashSet("命中", 0.6) -- 8316
			self:dropFor(e) -- 8317
			local lpRank = self:talentRank("lantern_pierce") -- 8318
			if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 8318
				local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 8320
				self:blindNearby(e, blindRadius, hitEnemyIdx) -- 8321
			end -- 8321
			if reloadEffect == "push" then -- 8321
				local pushRank = self:talentRank("push_force") -- 8324
				self:applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true) -- 8325
				if pushRank > 0 then -- 8325
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, hitEnemyIdx) -- 8327
				end -- 8327
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 8329
			elseif reloadEffect == "echo" then -- 8329
				local echoRank = self:talentRank("echo_wide") -- 8331
				self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 8332
				self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 8333
			elseif reloadEffect == "light" then -- 8333
				self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 8335
			end -- 8335
			if self.isCampaign or self:isCityExplore() then -- 8335
				self:beginReload() -- 8338
			end -- 8338
			self:emit("shotResolved", { -- 8340
				hit = true, -- 8341
				enemyIndex = hitEnemyIdx, -- 8342
				enemyX = e.x, -- 8343
				aimX = tx, -- 8344
				aimY = ty, -- 8345
				impactX = ix, -- 8346
				impactY = iyW + iz * DEPTH_Y_SCALE, -- 8347
				impactYWorld = iyW, -- 8348
				impactDepth = iz -- 8349
			}) -- 8349
			return -- 8351
		end -- 8351
		local tMiss = tWall >= 0 and tWall or math.min(targetDist, 700) -- 8355
		local ix = mx + ux * tMiss -- 8356
		local iyW = math.max(0, my + uy * tMiss) -- 8357
		local iz = mz + uz * tMiss -- 8358
		self.trace = { -- 8359
			x0 = mx, -- 8360
			y0 = oyLegacy, -- 8360
			x1 = ix, -- 8361
			y1 = iyW + iz * DEPTH_Y_SCALE, -- 8361
			hit = false, -- 8362
			z0 = mz, -- 8363
			z1 = iz, -- 8363
			y0World = my, -- 8363
			y1World = iyW -- 8363
		} -- 8363
		self.traceT = 0.12 -- 8365
		if wallHit.box ~= nil and wallHit.box.breakable ~= nil then -- 8365
			self:damageProp(wallHit.box, 1) -- 8367
		else -- 8367
			self:flashSet("打空", 0.35) -- 8369
		end -- 8369
		if self.isCampaign or self:isCityExplore() then -- 8369
			self:beginReload() -- 8372
		end -- 8372
		self:emit("shotResolved", { -- 8374
			hit = false, -- 8375
			enemyIndex = -1, -- 8376
			enemyX = -1, -- 8377
			aimX = tx, -- 8378
			aimY = ty, -- 8379
			impactX = ix, -- 8380
			impactY = iyW + iz * DEPTH_Y_SCALE, -- 8381
			impactYWorld = iyW, -- 8382
			impactDepth = iz -- 8383
		}) -- 8383
		return -- 8385
	end -- 8385
	local ox = a.x + a.facing * 8 -- 8389
	local muzzleY = a.y + a.h * 0.72 -- 8390
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 8391
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 8392
	local dx = aim.x - ox -- 8395
	local dy = aim.y - oy -- 8396
	local len = math.sqrt(dx * dx + dy * dy) -- 8397
	if len < 0.001 then -- 8397
		dx = a.facing -- 8399
		dy = 0 -- 8400
	else -- 8400
		dx = dx / len -- 8402
		dy = dy / len -- 8403
	end -- 8403
	if dx ~= 0 then -- 8403
		a.facing = dx > 0 and 1 or -1 -- 8406
	end -- 8406
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 8409
	local hitKeg = self:raycastKegsPlanar(ray) -- 8410
	local hitEnemy = self:raycastEnemies(ray) -- 8411
	local tEnemy = hitEnemy.t -- 8412
	local useKeg = hitKeg.t >= 0 and (tEnemy < 0 or hitKeg.t <= tEnemy) -- 8413
	local targetDistPlanar = useKeg and hitKeg.t or tEnemy -- 8414
	local targetDepth = useKeg and self.kegs[hitKeg.index + 1].depth or (tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth) -- 8415
	local dDepth = targetDistPlanar > 0.001 and (targetDepth - a.depth) / targetDistPlanar or 0 -- 8418
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 8419
	local tWall = solid.t -- 8420
	if useKeg and (tWall < 0 or hitKeg.t <= tWall or reloadEffect == "light") then -- 8420
		local k = self.kegs[hitKeg.index + 1] -- 8423
		local iyW = k.y + 18 -- 8424
		self.trace = { -- 8425
			x0 = ox, -- 8426
			y0 = oy, -- 8426
			x1 = k.x, -- 8427
			y1 = iyW + k.depth * DEPTH_Y_SCALE, -- 8427
			hit = true, -- 8428
			z0 = a.depth, -- 8429
			z1 = k.depth, -- 8429
			y0World = muzzleY, -- 8429
			y1World = iyW -- 8429
		} -- 8429
		self.traceT = 0.12 -- 8431
		self:applyFireDanger(ox) -- 8432
		self:detonateKeg(hitKeg.index) -- 8433
		if self.isCampaign or self:isCityExplore() then -- 8433
			self:beginReload() -- 8435
		end -- 8435
		self:emit("shotResolved", { -- 8437
			hit = true, -- 8438
			enemyIndex = -1, -- 8438
			enemyX = -1, -- 8438
			kegHit = true, -- 8438
			kegId = k.id, -- 8438
			aimX = aim.x, -- 8439
			aimY = aim.y, -- 8439
			impactX = k.x, -- 8440
			impactY = iyW + k.depth * DEPTH_Y_SCALE, -- 8440
			impactYWorld = iyW, -- 8440
			impactDepth = k.depth -- 8440
		}) -- 8440
		return -- 8442
	end -- 8442
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 8445
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 8446
	local endZ = a.depth + dDepth * t -- 8447
	local endYWorld = math.max(0, oy + dy * t - endZ * DEPTH_Y_SCALE) -- 8448
	self.trace = { -- 8450
		x0 = ox, -- 8451
		y0 = oy, -- 8451
		x1 = ox + dx * t, -- 8451
		y1 = oy + dy * t, -- 8451
		hit = hit, -- 8451
		z0 = a.depth, -- 8452
		z1 = endZ, -- 8452
		y0World = muzzleY, -- 8452
		y1World = endYWorld -- 8452
	} -- 8452
	self.traceT = 0.12 -- 8454
	self:applyFireDanger(ox) -- 8455
	if hit then -- 8455
		local i = hitEnemy.index -- 8457
		local e = self.enemies[i + 1] -- 8458
		local impactY = oy + dy * tEnemy -- 8459
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 8460
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 8461
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 8461
			local pushRank = self:talentRank("push_force") -- 8463
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 8464
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 8465
			e.hitT = 0.3 -- 8466
			if reloadEffect == "push" then -- 8466
				local kb = 46 + 24 * pushRank -- 8468
				self:applyEnemyKnockback(e, a.facing * kb, false) -- 8469
				if pushRank > 0 then -- 8469
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 8471
				end -- 8471
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 8473
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 8474
			else -- 8474
				self:flashSet( -- 8476
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 8476
					0.8 -- 8476
				) -- 8476
			end -- 8476
			self:emit("shotResolved", { -- 8478
				hit = true, -- 8479
				enemyIndex = i, -- 8479
				enemyX = e.x, -- 8479
				aimX = aim.x, -- 8479
				aimY = aim.y, -- 8479
				impactX = ox + dx * t, -- 8480
				impactY = oy + dy * t, -- 8480
				impactYWorld = endYWorld, -- 8480
				impactDepth = e.depth or 0, -- 8480
				shield = true -- 8480
			}) -- 8480
			self:beginReload() -- 8482
			return -- 8483
		end -- 8483
		e.alive = false -- 8485
		e.hitT = 0.4 -- 8486
		self:flashSet("命中", 0.6) -- 8487
		self:dropFor(e) -- 8488
		local lpRank = self:talentRank("lantern_pierce") -- 8489
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 8489
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 8491
			self:blindNearby(e, blindRadius, i) -- 8492
		end -- 8492
		if reloadEffect == "push" then -- 8492
			local pushRank = self:talentRank("push_force") -- 8495
			self:applyEnemyKnockback(e, a.facing * (46 + 24 * pushRank), true) -- 8496
			if pushRank > 0 then -- 8496
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 8498
			end -- 8498
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 8500
		elseif reloadEffect == "echo" then -- 8500
			local echoRank = self:talentRank("echo_wide") -- 8502
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 8503
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 8504
		elseif reloadEffect == "light" then -- 8504
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 8506
		end -- 8506
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 8506
		self:damageProp(solid.box, 1) -- 8509
	else -- 8509
		self:flashSet("打空", 0.35) -- 8511
	end -- 8511
	if self.isCampaign or self:isCityExplore() then -- 8511
		self:beginReload() -- 8514
	end -- 8514
	self:emit("shotResolved", { -- 8516
		hit = hit, -- 8517
		enemyIndex = hit and hitEnemy.index or -1, -- 8518
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 8519
		aimX = aim.x, -- 8520
		aimY = aim.y, -- 8521
		impactX = ox + dx * t, -- 8522
		impactY = oy + dy * t, -- 8523
		impactYWorld = endYWorld, -- 8524
		impactDepth = endZ -- 8525
	}) -- 8525
end -- 8186
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 8530
	local i = 0 -- 8531
	do -- 8531
		i = 0 -- 8532
		while i < #self.enemies do -- 8532
			do -- 8532
				if i == skipIndex then -- 8532
					goto __continue1382 -- 8534
				end -- 8534
				local e = self.enemies[i + 1] -- 8536
				if not e.alive or math.abs(e.x - center.x) > radius then -- 8536
					goto __continue1382 -- 8538
				end -- 8538
				e.warnT = 0 -- 8540
				e.attackPhase = "none" -- 8541
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 8542
				local pushDir = e.x >= center.x and 1 or -1 -- 8543
				self:applyEnemyKnockback(e, pushDir * 22, false) -- 8544
			end -- 8544
			::__continue1382:: -- 8544
			i = i + 1 -- 8532
		end -- 8532
	end -- 8532
end -- 8530
function Play.prototype.applyFireDanger(self, shotX) -- 8549
	local ____temp_214 = self.isCampaign and self.run.joined -- 8550
	if ____temp_214 then -- 8550
		local ____opt_209 = self.room.campaign -- 8550
		local ____temp_213 = (____opt_209 and ____opt_209.chapter) == "S" -- 8551
		if not ____temp_213 then -- 8551
			local ____opt_211 = self.room.campaign -- 8551
			____temp_213 = (____opt_211 and ____opt_211.chapter) == "C" -- 8551
		end -- 8551
		____temp_214 = ____temp_213 -- 8550
	end -- 8550
	local isStorySc = ____temp_214 or self:isCityExplore() and self.run.joined -- 8550
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 8550
		return -- 8554
	end -- 8554
	local dangerX = shotX -- 8556
	local best = -1 -- 8557
	local bestD = 1000000000 -- 8558
	local i = 0 -- 8559
	do -- 8559
		i = 0 -- 8560
		while i < #self.enemies do -- 8560
			do -- 8560
				local e = self.enemies[i + 1] -- 8561
				if not e.alive then -- 8561
					goto __continue1388 -- 8563
				end -- 8563
				local d = math.abs(e.x - self.partner.x) -- 8565
				if d < bestD then -- 8565
					bestD = d -- 8567
					best = i -- 8568
				end -- 8568
			end -- 8568
			::__continue1388:: -- 8568
			i = i + 1 -- 8560
		end -- 8560
	end -- 8560
	if best >= 0 then -- 8560
		dangerX = self.enemies[best + 1].x -- 8572
	end -- 8572
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 8572
		return -- 8576
	end -- 8576
	local exposed = self:childExposed(dangerX) -- 8578
	local ____exposed_215 -- 8579
	if exposed then -- 8579
		____exposed_215 = findCoverShelterPoint( -- 8580
			self:npcNavWorld(false), -- 8581
			self.partner.x, -- 8582
			self.partner.depth, -- 8583
			dangerX, -- 8584
			CHILD_W * 0.5, -- 8585
			ACTOR_DEPTH_HALF, -- 8586
			CHILD_H, -- 8587
			360 -- 8588
		) -- 8588
	else -- 8588
		____exposed_215 = nil -- 8590
	end -- 8590
	local shelter = ____exposed_215 -- 8579
	local before = self.escort.fear -- 8591
	local dangerId = self.nextDangerId -- 8592
	local after = self.escort:applyDanger( -- 8593
		dangerId, -- 8593
		exposed, -- 8593
		self.partner.x, -- 8593
		self.partner.depth, -- 8593
		shelter -- 8593
	) -- 8593
	self.nextDangerId = self.nextDangerId + 1 -- 8594
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 8595
	if after > before then -- 8595
		self:flashSet( -- 8597
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 8597
			1 -- 8597
		) -- 8597
	elseif not exposed then -- 8597
		self:flashSet("枪声没够到她", 0.5) -- 8599
	end -- 8599
end -- 8549
function Play.prototype.childExposed(self, dangerX) -- 8604
	local c = self.partner -- 8605
	if not c.alive then -- 8605
		return false -- 8607
	end -- 8607
	if self.room.key == "checkpoint" then -- 8607
		if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 8607
			self.boxes, -- 8612
			function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 8612
		) then -- 8612
			return false -- 8613
		end -- 8613
		if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 8613
			return false -- 8616
		end -- 8616
		local toDangerCp = dangerX - c.x -- 8618
		local toPlayerCp = self.player.x - c.x -- 8619
		if toDangerCp * toPlayerCp > 0 and math.abs(toPlayerCp) < math.abs(toDangerCp) and inReachDepth(self.player.depth, c.depth) then -- 8619
			return false -- 8622
		end -- 8622
		return true -- 8624
	end -- 8624
	local distToDanger = math.abs(dangerX - c.x) -- 8627
	if distToDanger > 280 then -- 8627
		return false -- 8629
	end -- 8629
	local threatRight = dangerX >= c.x -- 8631
	local i = 0 -- 8632
	do -- 8632
		i = 0 -- 8633
		while i < #self.boxes do -- 8633
			do -- 8633
				local b = self.boxes[i + 1] -- 8634
				if b.broken == true or b.hidden == true or b.passable == true then -- 8634
					goto __continue1404 -- 8636
				end -- 8636
				if b.y1 - b.y0 < 32 or b.y0 > 12 then -- 8636
					goto __continue1404 -- 8639
				end -- 8639
				if not overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF + 4) then -- 8639
					goto __continue1404 -- 8642
				end -- 8642
				local edge = threatRight and b.x0 or b.x1 -- 8644
				local ____threatRight_216 -- 8645
				if threatRight then -- 8645
					____threatRight_216 = edge >= c.x - 6 and edge <= dangerX and edge - c.x <= 72 -- 8646
				else -- 8646
					____threatRight_216 = edge <= c.x + 6 and edge >= dangerX and c.x - edge <= 72 -- 8647
				end -- 8647
				local between = ____threatRight_216 -- 8645
				if between then -- 8645
					return false -- 8649
				end -- 8649
			end -- 8649
			::__continue1404:: -- 8649
			i = i + 1 -- 8633
		end -- 8633
	end -- 8633
	local toDanger = dangerX - c.x -- 8652
	local toPlayer = self.player.x - c.x -- 8653
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 8653
		return false -- 8656
	end -- 8656
	return true -- 8658
end -- 8604
function Play.prototype.raycastSolid3D(self, ox, oy, oz, dx, dy, dz, maxDist, ignoreBracedShield) -- 8662
	if maxDist == nil then -- 8662
		maxDist = 2000 -- 8669
	end -- 8669
	if ignoreBracedShield == nil then -- 8669
		ignoreBracedShield = true -- 8670
	end -- 8670
	local best = -1 -- 8672
	local bestBox = nil -- 8673
	local i = 0 -- 8674
	do -- 8674
		i = 0 -- 8675
		while i < #self.boxes do -- 8675
			do -- 8675
				local b = self.boxes[i + 1] -- 8676
				if b.broken == true or b.hidden == true or b.passable == true then -- 8676
					goto __continue1412 -- 8678
				end -- 8678
				if ignoreBracedShield and b.id == "braced_shield" then -- 8678
					goto __continue1412 -- 8681
				end -- 8681
				local z0 = b.depth ~= nil and b.depth.min or -1000000 -- 8683
				local z1 = b.depth ~= nil and b.depth.max or 1000000 -- 8684
				local t = ____exports.hitAABB3D( -- 8685
					ox, -- 8685
					oy, -- 8685
					oz, -- 8685
					dx, -- 8685
					dy, -- 8685
					dz, -- 8685
					b.x0, -- 8685
					b.x1, -- 8685
					b.y0, -- 8685
					b.y1, -- 8685
					z0, -- 8685
					z1 -- 8685
				) -- 8685
				if t > 2 and t <= maxDist and (best < 0 or t < best) then -- 8685
					best = t -- 8687
					bestBox = b -- 8688
				end -- 8688
			end -- 8688
			::__continue1412:: -- 8688
			i = i + 1 -- 8675
		end -- 8675
	end -- 8675
	return {t = best, box = bestBox} -- 8691
end -- 8662
function Play.prototype.raycastEnemies3D(self, ox, oy, oz, dx, dy, dz, maxDist, tol) -- 8695
	if tol == nil then -- 8695
		tol = 10 -- 8703
	end -- 8703
	local best = -1 -- 8705
	local bestI = -1 -- 8706
	local i = 0 -- 8707
	do -- 8707
		i = 0 -- 8708
		while i < #self.enemies do -- 8708
			do -- 8708
				local e = self.enemies[i + 1] -- 8709
				if not e.alive then -- 8709
					goto __continue1418 -- 8711
				end -- 8711
				local ez = e.depth or 0 -- 8713
				local t = ____exports.hitAABB3D( -- 8714
					ox, -- 8715
					oy, -- 8715
					oz, -- 8715
					dx, -- 8715
					dy, -- 8715
					dz, -- 8715
					e.x - e.w * 0.5 - tol, -- 8716
					e.x + e.w * 0.5 + tol, -- 8716
					e.y - 4, -- 8717
					e.y + e.h + tol, -- 8717
					ez - ACTOR_DEPTH_HALF - tol, -- 8718
					ez + ACTOR_DEPTH_HALF + tol -- 8718
				) -- 8718
				if t >= 0 and t <= maxDist and (best < 0 or t < best) then -- 8718
					best = t -- 8721
					bestI = i -- 8722
				end -- 8722
			end -- 8722
			::__continue1418:: -- 8722
			i = i + 1 -- 8708
		end -- 8708
	end -- 8708
	return {t = best, index = bestI} -- 8725
end -- 8695
function Play.prototype.raycastKegs3D(self, ox, oy, oz, dx, dy, dz, maxDist, tol) -- 8729
	if tol == nil then -- 8729
		tol = 10 -- 8737
	end -- 8737
	local best = -1 -- 8739
	local bestI = -1 -- 8740
	local half = 14 + tol -- 8741
	local kh = 34 + tol -- 8742
	local i = 0 -- 8743
	do -- 8743
		i = 0 -- 8744
		while i < #self.kegs do -- 8744
			do -- 8744
				local k = self.kegs[i + 1] -- 8745
				if k.exploded then -- 8745
					goto __continue1423 -- 8747
				end -- 8747
				local t = ____exports.hitAABB3D( -- 8749
					ox, -- 8750
					oy, -- 8750
					oz, -- 8750
					dx, -- 8750
					dy, -- 8750
					dz, -- 8750
					k.x - half, -- 8751
					k.x + half, -- 8751
					k.y - 4, -- 8752
					k.y + kh, -- 8752
					k.depth - half, -- 8753
					k.depth + half -- 8753
				) -- 8753
				if t >= 0 and t <= maxDist and (best < 0 or t < best) then -- 8753
					best = t -- 8756
					bestI = i -- 8757
				end -- 8757
			end -- 8757
			::__continue1423:: -- 8757
			i = i + 1 -- 8744
		end -- 8744
	end -- 8744
	return {t = best, index = bestI} -- 8760
end -- 8729
function Play.prototype.raycastKegsPlanar(self, ray) -- 8764
	local best = -1 -- 8765
	local bestI = -1 -- 8766
	local i = 0 -- 8767
	do -- 8767
		i = 0 -- 8768
		while i < #self.kegs do -- 8768
			do -- 8768
				local k = self.kegs[i + 1] -- 8769
				if k.exploded then -- 8769
					goto __continue1428 -- 8771
				end -- 8771
				local y = k.y + k.depth * DEPTH_Y_SCALE -- 8773
				local t = hitBox(ray, {x0 = k.x - 18, x1 = k.x + 18, y0 = y, y1 = y + 38}) -- 8774
				if t >= 0 and (best < 0 or t < best) then -- 8774
					best = t -- 8776
					bestI = i -- 8777
				end -- 8777
			end -- 8777
			::__continue1428:: -- 8777
			i = i + 1 -- 8768
		end -- 8768
	end -- 8768
	return {t = best, index = bestI} -- 8780
end -- 8764
function Play.prototype.raycastEnemies(self, ray) -- 8784
	local best = -1 -- 8785
	local bestI = -1 -- 8786
	do -- 8786
		local i = 0 -- 8787
		while i < #self.enemies do -- 8787
			do -- 8787
				local e = self.enemies[i + 1] -- 8788
				if not e.alive then -- 8788
					goto __continue1433 -- 8790
				end -- 8790
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 8792
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 8793
				if t >= 0 and (best < 0 or t < best) then -- 8793
					best = t -- 8795
					bestI = i -- 8796
				end -- 8796
			end -- 8796
			::__continue1433:: -- 8796
			i = i + 1 -- 8787
		end -- 8787
	end -- 8787
	return {t = best, index = bestI} -- 8799
end -- 8784
function Play.prototype.raycastWorld(self, ray) -- 8802
	return self:raycastSolid(ray).t -- 8803
end -- 8802
function Play.prototype.raycastSolid(self, ray) -- 8807
	local best = -1 -- 8808
	local bestBox = nil -- 8809
	for ____, box in ipairs(self.boxes) do -- 8810
		do -- 8810
			if box.broken == true or box.hidden == true then -- 8810
				goto __continue1438 -- 8812
			end -- 8812
			local t = hitBox(ray, box) -- 8817
			if t > 2 and (best < 0 or t < best) then -- 8817
				best = t -- 8820
				bestBox = box -- 8821
			end -- 8821
		end -- 8821
		::__continue1438:: -- 8821
	end -- 8821
	if ray.dy < 0 then -- 8821
		local t = -ray.y / ray.dy -- 8825
		if t >= 0 and (best < 0 or t < best) then -- 8825
			best = t -- 8827
			bestBox = nil -- 8828
		end -- 8828
	end -- 8828
	return {t = best, box = bestBox} -- 8831
end -- 8807
function Play.prototype.dropFor(self, e) -- 8835
	if not self.isCampaign and not self:isCityExplore() or e.drop == nil or e.drop == "none" then -- 8835
		return -- 8837
	end -- 8837
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 8837
		return -- 8840
	end -- 8840
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 8842
	local ____self_pickups_217 = self.pickups -- 8842
	____self_pickups_217[#____self_pickups_217 + 1] = { -- 8843
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 8844
		kind = e.drop, -- 8844
		x = e.x, -- 8844
		y = e.y, -- 8844
		depth = e.depth, -- 8845
		label = label .. " ×1" -- 8845
	} -- 8845
	self:log("掉落 " .. label) -- 8847
end -- 8835
function Play.prototype.damageProp(self, b, amount) -- 8851
	if b.breakable == nil or b.broken == true then -- 8851
		return -- 8853
	end -- 8853
	local ____b_breakable_218, ____hp_219 = b.breakable, "hp" -- 8853
	____b_breakable_218[____hp_219] = ____b_breakable_218[____hp_219] - amount -- 8855
	if b.breakable.hp > 0 then -- 8855
		if b.id ~= nil then -- 8855
			local state = self.run.props[b.id] or ({broken = false, hp = 0, wedge = false}) -- 8858
			state.hp = b.breakable.hp -- 8859
			self.run.props[b.id] = state -- 8860
		end -- 8860
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 8862
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 8863
		return -- 8864
	end -- 8864
	b.broken = true -- 8866
	for ____, other in ipairs(self.boxes) do -- 8867
		if other.id ~= nil and other.id == b.id then -- 8867
			other.broken = true -- 8869
		end -- 8869
	end -- 8869
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 8872
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 8873
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 8874
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 8875
end -- 8851
function Play.prototype.slideDepth(self, a, distance) -- 8879
	a.depth = self:limitDepth(a, a.depth + distance) -- 8880
end -- 8879
function Play.prototype.limitDepth(self, a, target) -- 8883
	local road = self.room.depth -- 8884
	if road == nil or target == a.depth then -- 8884
		return a.depth -- 8886
	end -- 8886
	local next = math.max( -- 8888
		road.min, -- 8888
		math.min(road.max, target) -- 8888
	) -- 8888
	local half = a.w / 2 -- 8889
	for ____, b in ipairs(self.boxes) do -- 8890
		do -- 8890
			local footprint = b.depth -- 8891
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 8891
				goto __continue1457 -- 8896
			end -- 8896
			local front = footprint.min - ACTOR_DEPTH_HALF -- 8898
			local back = footprint.max + ACTOR_DEPTH_HALF -- 8899
			if a.depth <= front and next > front then -- 8899
				next = front -- 8901
			elseif a.depth >= back and next < back then -- 8901
				next = back -- 8903
			end -- 8903
		end -- 8903
		::__continue1457:: -- 8903
	end -- 8903
	return next -- 8906
end -- 8883
function Play.prototype.cartLatchBounds(self) -- 8910
	if self.room.key ~= "outside" or self.cartDocked then -- 8910
		return nil -- 8911
	end -- 8911
	local arch = self.room.arch -- 8912
	local halfWidth = self.room.cart.bodyW / 2 -- 8913
	local left = math.max(arch.x0, self.room.cart.startX - halfWidth) -- 8914
	local right = math.min(arch.x1, self.room.cart.startX + halfWidth) -- 8915
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 8916
end -- 8910
function Play.prototype.slideX(self, a, dx) -- 8920
	local nx = a.x + dx -- 8921
	local half = a.w / 2 -- 8922
	local room = self.room -- 8923
	nx = math.max( -- 8924
		room.minX + half, -- 8924
		math.min(room.maxX - half, nx) -- 8924
	) -- 8924
	local i = 0 -- 8925
	do -- 8925
		i = 0 -- 8926
		while i < #self.boxes do -- 8926
			do -- 8926
				local b = self.boxes[i + 1] -- 8927
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 8927
					goto __continue1466 -- 8929
				end -- 8929
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 8929
					goto __continue1466 -- 8932
				end -- 8932
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 8932
					goto __continue1466 -- 8935
				end -- 8935
				if nx + half > b.x0 and nx - half < b.x1 then -- 8935
					if a.x <= b.x0 then -- 8935
						nx = b.x0 - half -- 8939
					elseif a.x >= b.x1 then -- 8939
						nx = b.x1 + half -- 8941
					else -- 8941
						local canEscapeLeft = b.x0 - half >= room.minX -- 8943
						local canEscapeRight = b.x1 + half <= room.maxX -- 8944
						local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < (b.x0 + b.x1) * 0.5) -- 8945
						local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 8946
						if not movingOut then -- 8946
							nx = a.x -- 8948
						end -- 8948
					end -- 8948
				end -- 8948
			end -- 8948
			::__continue1466:: -- 8948
			i = i + 1 -- 8926
		end -- 8926
	end -- 8926
	local latch = self:cartLatchBounds() -- 8953
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and overlapsDepth(a.depth, OUTSIDE_ARCH_OPEN_DEPTH, ACTOR_DEPTH_HALF) and nx + half > latch.x and nx - half < latch.x + latch.width then -- 8953
		if a.x <= latch.x then -- 8953
			nx = latch.x - half -- 8958
		elseif a.x >= latch.x + latch.width then -- 8958
			nx = latch.x + latch.width + half -- 8960
		else -- 8960
			local canEscapeLeft = latch.x - half >= room.minX -- 8962
			local canEscapeRight = latch.x + latch.width + half <= room.maxX -- 8963
			local preferLeft = canEscapeLeft and (not canEscapeRight or a.x < latch.x + latch.width * 0.5) -- 8964
			local movingOut = preferLeft and dx < 0 or not preferLeft and canEscapeRight and dx > 0 -- 8965
			if not movingOut then -- 8965
				nx = a.x -- 8967
			end -- 8967
		end -- 8967
	end -- 8967
	a.x = nx -- 8971
end -- 8920
function Play.prototype.fallY(self, a, dt, usePlayerFeel) -- 8975
	local gMul = 1 -- 8976
	if usePlayerFeel == true then -- 8976
		if self.jumpCutActive and a.vy > 80 then -- 8976
			a.vy = a.vy - ____exports.GRAVITY * 1.45 * dt -- 8980
		end -- 8980
		if not a.onGround and self.playerJumped and math.abs(a.vy) < 55 then -- 8980
			gMul = 0.8 -- 8983
		elseif not a.onGround and a.vy < -55 then -- 8983
			gMul = 1.24 -- 8985
		end -- 8985
	end -- 8985
	a.vy = a.vy - ____exports.GRAVITY * gMul * dt -- 8988
	if a.vy < -900 then -- 8988
		a.vy = -900 -- 8990
	end -- 8990
	local ny = a.y + a.vy * dt -- 8992
	local half = a.w / 2 -- 8993
	if a.vy <= 0 then -- 8993
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 8996
		local crouchRise = a.onGround and a.crouch and STEP_UP or 0 -- 8997
		local ground = self:groundAt( -- 8998
			a.x, -- 8998
			a.y + 0.5 + reach, -- 8998
			half, -- 8998
			a.depth, -- 8998
			crouchRise -- 8998
		) -- 8998
		if ny <= ground then -- 8998
			ny = ground -- 9000
			a.vy = 0 -- 9001
			a.onGround = true -- 9002
		else -- 9002
			a.onGround = false -- 9004
		end -- 9004
	else -- 9004
		a.onGround = false -- 9007
		local i = 0 -- 9008
		do -- 9008
			i = 0 -- 9009
			while i < #self.boxes do -- 9009
				do -- 9009
					local b = self.boxes[i + 1] -- 9010
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 9010
						goto __continue1491 -- 9012
					end -- 9012
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 9012
						goto __continue1491 -- 9015
					end -- 9015
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 9015
						goto __continue1491 -- 9018
					end -- 9018
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 9018
						ny = b.y0 - a.h -- 9021
						a.vy = 0 -- 9022
					end -- 9022
				end -- 9022
				::__continue1491:: -- 9022
				i = i + 1 -- 9009
			end -- 9009
		end -- 9009
	end -- 9009
	a.y = ny -- 9026
end -- 8975
function Play.prototype.groundAt(self, x, ceiling, half, depth, crouchRise) -- 9030
	if depth == nil then -- 9030
		depth = 0 -- 9030
	end -- 9030
	if crouchRise == nil then -- 9030
		crouchRise = 0 -- 9030
	end -- 9030
	local g = -9999 -- 9031
	local i = 0 -- 9032
	do -- 9032
		i = 0 -- 9033
		while i < #self.floors do -- 9033
			local f = self.floors[i + 1] -- 9034
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g and overlapsDepth(depth, f.depth, ACTOR_DEPTH_HALF) then -- 9034
				g = f.y1 -- 9037
			end -- 9037
			i = i + 1 -- 9033
		end -- 9033
	end -- 9033
	do -- 9033
		i = 0 -- 9040
		while i < #self.boxes do -- 9040
			do -- 9040
				local b = self.boxes[i + 1] -- 9041
				if b.broken == true or b.hidden == true or b.soft == true then -- 9041
					goto __continue1501 -- 9043
				end -- 9043
				local maxY = b.crouchStep and ceiling + crouchRise or ceiling -- 9045
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= maxY and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 9045
					g = b.y1 -- 9048
				end -- 9048
			end -- 9048
			::__continue1501:: -- 9048
			i = i + 1 -- 9040
		end -- 9040
	end -- 9040
	return g -- 9051
end -- 9030
function Play.prototype.updateCamera(self, dt) -- 9054
	local p = self.player -- 9055
	local tx = p.x + p.facing * 30 -- 9056
	local ty = p.y + CAM_LOOK_UP -- 9057
	local k = math.min(1, CAM_FOLLOW * dt) -- 9058
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 9059
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 9060
end -- 9054
function Play.prototype.clampCamera(self, w, h) -- 9064
	local room = self.room -- 9065
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 9066
	local spanX = room.maxX - room.minX -- 9067
	if spanX <= halfW * 2 then -- 9067
		self.cam.x = (room.minX + room.maxX) / 2 -- 9069
	else -- 9069
		self.cam.x = math.max( -- 9071
			room.minX + halfW, -- 9071
			math.min(room.maxX - halfW, self.cam.x) -- 9071
		) -- 9071
	end -- 9071
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 9074
	local spanY = room.height -- 9075
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 9076
	if spanY <= halfH * 2 then -- 9076
		self.cam.y = camY -- 9078
	else -- 9078
		self.cam.y = math.max( -- 9080
			camY, -- 9080
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 9080
		) -- 9080
	end -- 9080
end -- 9064
function Play.prototype.flashSet(self, text, t) -- 9084
	self.flash = text -- 9085
	self.flashT = t -- 9086
end -- 9084
function Play.prototype.statusText(self) -- 9090
	local p = self.player -- 9091
	local parts = {} -- 9092
	local who = self.childMode and "小满" or "周戍" -- 9093
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 9094
	if self:isPrologueLike() then -- 9094
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 9097
		if self.phase == "prologue-wake" then -- 9097
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 9099
		elseif self.phase == "prologue-shadow" then -- 9099
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 9101
		elseif self.phase == "prologue-escape" then -- 9101
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 9103
		elseif self.phase == "prologue-hide" then -- 9103
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 9105
		elseif self.phase == "prologue-wait" then -- 9105
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 9107
		elseif self.phase == "prologue-give" then -- 9107
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 9109
		else -- 9109
			parts[#parts + 1] = "跟随" -- 9111
		end -- 9111
		if self.paused then -- 9111
			parts[#parts + 1] = "已暂停" -- 9114
		end -- 9114
		return table.concat(parts, " · ") -- 9116
	end -- 9116
	if self.room.key == "street" then -- 9116
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 9119
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 9120
		if self.paused then -- 9120
			parts[#parts + 1] = "已暂停" -- 9122
		end -- 9122
		return table.concat(parts, " · ") -- 9124
	end -- 9124
	if self:isGateLike() then -- 9124
		local ____temp_220 -- 9127
		if self.room.story == nil then -- 9127
			____temp_220 = nil -- 9127
		else -- 9127
			____temp_220 = self.room.story.gate -- 9127
		end -- 9127
		local g = ____temp_220 -- 9127
		if g ~= nil then -- 9127
			parts[#parts + 1] = self:gateLabel() -- 9129
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 9130
				0, -- 9131
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 9131
			))) .. " 秒" -- 9131
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 9132
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 9133
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 9134
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 9135
			if self.gateFailCount > 0 then -- 9135
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 9137
			end -- 9137
			if self.flash ~= "" then -- 9137
				parts[#parts + 1] = self.flash -- 9140
			end -- 9140
		end -- 9140
		if self.paused then -- 9140
			parts[#parts + 1] = "已暂停" -- 9144
		end -- 9144
		return table.concat(parts, " · ") -- 9146
	end -- 9146
	if self.room.key == "forest" then -- 9146
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 9149
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 9150
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 9151
		if self.caughtT > 0 then -- 9151
			parts[#parts + 1] = "复位中" -- 9153
		end -- 9153
		if self.paused then -- 9153
			parts[#parts + 1] = "已暂停" -- 9156
		end -- 9156
		return table.concat(parts, " · ") -- 9158
	end -- 9158
	if self.room.key == "tower" then -- 9158
		if self.phase == "tower-wait" then -- 9158
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 9162
		elseif self.phase == "tower-knock" then -- 9162
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 9164
		elseif self.phase == "tower-enter" then -- 9164
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 9166
		elseif self.phase == "tower-desk" then -- 9166
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 9168
		elseif self.phase == "tower-given" then -- 9168
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 9170
		else -- 9170
			parts[#parts + 1] = "片尾" -- 9172
		end -- 9172
		if self.paused then -- 9172
			parts[#parts + 1] = "已暂停" -- 9175
		end -- 9175
		return table.concat(parts, " · ") -- 9177
	end -- 9177
	if self.room.key == "village" then -- 9177
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 9180
		if self.hasBottle then -- 9180
			parts[#parts + 1] = "有瓶" -- 9182
		elseif self.bottleFly ~= nil then -- 9182
			parts[#parts + 1] = "瓶在飞" -- 9184
		else -- 9184
			parts[#parts + 1] = "空手" -- 9186
		end -- 9186
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 9188
		if self.scavChase then -- 9188
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 9190
		end -- 9190
		if self.passed then -- 9190
			parts[#parts + 1] = "已过通行线" -- 9193
		end -- 9193
		if self.paused then -- 9193
			parts[#parts + 1] = "已暂停" -- 9196
		end -- 9196
		return table.concat(parts, " · ") -- 9198
	end -- 9198
	local isChild = self.childMode -- 9201
	if isChild then -- 9201
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 9203
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 9204
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 9205
	else -- 9205
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 9207
		if p.rollT > 0 then -- 9207
			parts[#parts + 1] = "翻滚中" -- 9209
		end -- 9209
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 9211
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 9212
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 9213
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 9214
	end -- 9214
	if self.checkpoint >= 0 then -- 9214
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 9217
	end -- 9217
	if self.paused then -- 9217
		parts[#parts + 1] = "已暂停" -- 9220
	end -- 9220
	return table.concat(parts, " · ") -- 9222
end -- 9090
function Play.prototype.aliveEnemies(self) -- 9226
	local n = 0 -- 9227
	local i = 0 -- 9228
	do -- 9228
		i = 0 -- 9229
		while i < #self.enemies do -- 9229
			if self.enemies[i + 1].alive then -- 9229
				n = n + 1 -- 9231
			end -- 9231
			i = i + 1 -- 9229
		end -- 9229
	end -- 9229
	return n -- 9234
end -- 9226
function Play.prototype.threatened(self) -- 9239
	do -- 9239
		local i = 0 -- 9240
		while i < #self.enemies do -- 9240
			local e = self.enemies[i + 1] -- 9241
			if e.alive and e.warnT > 0 then -- 9241
				return true -- 9243
			end -- 9243
			i = i + 1 -- 9240
		end -- 9240
	end -- 9240
	return false -- 9246
end -- 9239
function Play.prototype.gateSecondsLeft(self) -- 9249
	local ____temp_221 -- 9250
	if self.room.story == nil then -- 9250
		____temp_221 = nil -- 9250
	else -- 9250
		____temp_221 = self.room.story.gate -- 9250
	end -- 9250
	local g = ____temp_221 -- 9250
	if g == nil then -- 9250
		return 0 -- 9252
	end -- 9252
	return math.max( -- 9254
		0, -- 9254
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 9254
	) -- 9254
end -- 9249
function Play.prototype.gateLabel(self) -- 9257
	if self.phase == "gate-idle" then -- 9257
		return "待就位" -- 9259
	end -- 9259
	if self.phase == "gate-hold" then -- 9259
		return "守点中" -- 9262
	end -- 9262
	if self.phase == "gate-send" then -- 9262
		return "送别" -- 9265
	end -- 9265
	if self.phase == "gate-farewell" then -- 9265
		return "嘱咐 " .. tostring(self.phaseTick) -- 9268
	end -- 9268
	if self.phase == "gate-count" then -- 9268
		return "数数 " .. tostring(self.countTick) -- 9271
	end -- 9271
	return "她走" -- 9273
end -- 9257
function Play.prototype.dogLabel(self) -- 9277
	if self.dogState == "ear" then -- 9277
		return "转耳" -- 9279
	end -- 9279
	if self.dogState == "chase" then -- 9279
		return "追" -- 9282
	end -- 9282
	if self.dogState == "sniff" then -- 9282
		return "停" -- 9285
	end -- 9285
	if self.dogState == "back" then -- 9285
		return "回线" -- 9288
	end -- 9288
	return "巡逻" -- 9290
end -- 9277
function Play.prototype.doorXOf(self) -- 9293
	local ____temp_222 -- 9294
	if self.room.story == nil then -- 9294
		____temp_222 = nil -- 9294
	else -- 9294
		____temp_222 = self.room.story.tower -- 9294
	end -- 9294
	local t = ____temp_222 -- 9294
	return t == nil and 0 or t.doorX -- 9295
end -- 9293
function Play.prototype.scavLabel(self) -- 9299
	if self.scavState == "chase" then -- 9299
		return "追" -- 9301
	end -- 9301
	if self.scavState == "turn" then -- 9301
		return "转头" -- 9304
	end -- 9304
	if self.scavState == "walk" then -- 9304
		return "赶来" -- 9307
	end -- 9307
	if self.scavState == "stall" then -- 9307
		return "停住" -- 9310
	end -- 9310
	if self.scavState == "back" then -- 9310
		return "回位" -- 9313
	end -- 9313
	return "巡逻" -- 9315
end -- 9299
function Play.prototype.hintText(self) -- 9319
	if self.paused then -- 9319
		return "Esc 继续 · R 重置" -- 9321
	end -- 9321
	if self:isGateLike() and self.phase == "gate-hold" and not self.paused then -- 9321
		if self:threatened() then -- 9321
			return "敌兵举枪（红线）· 贴掩体按 Shift、空格全向翻滚躲弹，或射击引爆火药瓮" -- 9327
		end -- 9327
		if self.coverHug then -- 9327
			return ("掩体中 · 左键/F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 9330
		end -- 9330
		if self.coverNear then -- 9330
			return "贴住了，按住 Shift 挡枪 · 左键/F 射击" -- 9333
		end -- 9333
		return "贴街垒按 Shift 或空格翻滚躲弹 · 左键/F 射击 · 守满 35 秒（保 4/5 血入团圆线）" -- 9335
	end -- 9335
	if self.flash ~= "" then -- 9335
		return self.flash -- 9338
	end -- 9338
	if self:isPrologueLike() then -- 9338
		if self.phase == "prologue-wake" then -- 9338
			return "父亲在门外唤 · 小满睁眼" -- 9342
		end -- 9342
		if self.phase == "prologue-shadow" then -- 9342
			return "墙上两道人影 · 碗滚到脚边" -- 9345
		end -- 9345
		if self.phase == "prologue-escape" then -- 9345
			return ("按 W 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 9348
		end -- 9348
		if self.phase == "prologue-hide" then -- 9348
			return "柜门合上 · 屏住呼吸" -- 9351
		end -- 9351
		if self.phase == "prologue-wait" then -- 9351
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 9354
			return near and "点 E 递出母亲红布荷包、铜腰牌与托孤短笺" or "走到倒柜后的小满身边再点 E" -- 9355
		end -- 9355
		if self.phase == "prologue-give" then -- 9355
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 9358
		end -- 9358
		return "她跟着你了 · 两人一起往右出院门" -- 9360
	end -- 9360
	if self.room.key == "street" then -- 9360
		if self:aliveEnemies() > 0 then -- 9360
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 9364
		end -- 9364
		return "清完了 · 两人一起走到右边检查站入口 900" -- 9366
	end -- 9366
	if self:isGateLike() then -- 9366
		local ____temp_223 -- 9369
		if self.room.story == nil then -- 9369
			____temp_223 = nil -- 9369
		else -- 9369
			____temp_223 = self.room.story.gate -- 9369
		end -- 9369
		local g = ____temp_223 -- 9369
		if g ~= nil then -- 9369
			if self.phase == "gate-idle" then -- 9369
				if self.gateNeedConfirm then -- 9369
					return self:isNearGateWinchZone() and "按 E 重新就位 · 这一轮从 0 秒重算" or "回到左侧绞盘按 E 重新就位 · 这一轮从 0 秒重算" -- 9373
				end -- 9373
				if self:isGatePartnerReady() then -- 9373
					return self:isNearGateWinchZone() and "小满已就位 · 走入绞盘中道或按 E 开启守点" or "小满已到门洞 · 回左侧绞盘开启守点" -- 9378
				end -- 9378
				return "小满正在去门洞 · 守在左侧绞盘，两人就位即开始守点" -- 9382
			end -- 9382
			if self.phase == "gate-hold" then -- 9382
				if self.coveredFlash > 0 then -- 9382
					return "掩体挡下了这一枪 · 别露头" -- 9386
				end -- 9386
				return "贴住街垒按 Shift 或空格翻滚躲弹 · 左键/F 射击 · 守满 35 秒去门边按 E" -- 9388
			end -- 9388
			if self.phase == "gate-send" then -- 9388
				return "去城门洞边按 E 送别 · 她已经站在门口" -- 9391
			end -- 9391
			if self.phase == "gate-farewell" then -- 9391
				return "城门送别 · 嘱咐她慢慢数到二十" -- 9394
			end -- 9394
			if self.phase == "gate-count" then -- 9394
				if self.countTick >= ____exports.GATE_COUNT_END then -- 9394
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 9398
				end -- 9398
				return ("数到二十（" .. tostring(____exports.gateCountAtTick(self.countTick))) .. "/20）· 按住 E 可贴耳听门后动静" -- 9400
			end -- 9400
			return "她自己走 · 向右走出城门" -- 9402
		end -- 9402
	end -- 9402
	if self.room.key == "forest" then -- 9402
		if self.dogState == "chase" then -- 9402
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 9407
		end -- 9407
		if self.dogState == "ear" then -- 9407
			return "狗转耳朵了 · 停下或蹲下别出声" -- 9410
		end -- 9410
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 9412
	end -- 9412
	if self.room.key == "tower" then -- 9412
		if self.phase == "tower-wait" then -- 9412
			return "走到门前 445 点一次 E 敲两下" -- 9416
		end -- 9416
		if self.phase == "tower-knock" then -- 9416
			return "敲两下 · 等门开" -- 9419
		end -- 9419
		if self.phase == "tower-given" then -- 9419
			return "递交母亲红布荷包、宁村所铜腰牌与托孤短笺 · 看登记簿最后一行" -- 9422
		end -- 9422
		return "片尾 · 点 E 再玩一次，回到宁村夜城" -- 9424
	end -- 9424
	if self.room.key == "village" then -- 9424
		if self.bottleFly ~= nil then -- 9424
			return "等瓶子落地 · 触地才发声" -- 9428
		end -- 9428
		if self.hasBottle then -- 9428
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 9431
		end -- 9431
		if self.passed then -- 9431
			return "右侧暗渠口 · 蹲下向后墙走" -- 9434
		end -- 9434
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 9436
	end -- 9436
	if self.room.key == "outside" then -- 9436
		if self.focusCart then -- 9436
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 9440
		end -- 9440
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 9442
	end -- 9442
	if self.escort.state == "frozen" then -- 9442
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 9442
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 9446
		end -- 9446
		return "小满吓住了 · 走过去，靠近再点 E" -- 9448
	end -- 9448
	if self.escort.state == "calming" then -- 9448
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 9451
	end -- 9451
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 9453
end -- 9319
__TS__SetDescriptor( -- 9319
	Play.prototype, -- 9319
	"paused", -- 9319
	{ -- 9319
		get = function(self) -- 9319
			return self.isPaused -- 899
		end, -- 899
		set = function(self, value) -- 899
			self.isPaused = value -- 901
			if value then -- 901
				self.jumpBufT = 0 -- 902
			end -- 902
		end -- 902
	}, -- 902
	true -- 902
) -- 902
return ____exports -- 902