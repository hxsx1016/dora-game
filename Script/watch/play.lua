-- [ts]: play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local makeActor, drawFigure, rayInterval, hitBox, drawCartShape, CHILD_W, CHILD_H, SOLDIER_W, SOLDIER_H, INK, CART_FILL, CLOTH -- 1
local ____Dora = require("Dora") -- 12
local Color = ____Dora.Color -- 12
local Rect = ____Dora.Rect -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____rooms = require("Script.watch.rooms") -- 13
local ESCORT_VARIANTS = ____rooms.ESCORT_VARIANTS -- 14
local withOrigin = ____rooms.withOrigin -- 15
local PROLOGUE_FEATURES = ____rooms.PROLOGUE_FEATURES -- 15
local DRYGOODS_WINDOW = ____rooms.DRYGOODS_WINDOW -- 15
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
local inReachDepth = ____depth.inReachDepth -- 24
local overlapsDepth = ____depth.overlapsDepth -- 24
local propFootprint = ____depth.propFootprint -- 24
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
function makeActor(room, index) -- 6446
	local sp = room.spawns -- 6447
	if index < 0 or index >= #sp then -- 6447
		return { -- 6449
			x = 0, -- 6449
			y = 0, -- 6449
			depth = 0, -- 6449
			depthSpeed = 0, -- 6449
			vx = 0, -- 6449
			vy = 0, -- 6449
			w = CHILD_W, -- 6449
			h = CHILD_H, -- 6449
			onGround = true, -- 6449
			facing = 1, -- 6449
			crouch = false, -- 6449
			rollT = 0, -- 6449
			covered = false, -- 6449
			alive = false -- 6449
		} -- 6449
	end -- 6449
	local s = sp[index + 1] -- 6451
	local child = s.h < SOLDIER_H -- 6452
	local ground = room.depth -- 6453
	local depth = ground == nil and 0 or math.max( -- 6454
		ground.min, -- 6454
		math.min(ground.max, s.depth or 0) -- 6454
	) -- 6454
	return { -- 6455
		x = s.x, -- 6456
		y = s.y, -- 6456
		depth = depth, -- 6456
		depthSpeed = 0, -- 6456
		vx = 0, -- 6456
		vy = 0, -- 6456
		w = child and CHILD_W or SOLDIER_W, -- 6457
		h = child and CHILD_H or SOLDIER_H, -- 6458
		onGround = true, -- 6459
		facing = 1, -- 6459
		crouch = false, -- 6459
		rollT = 0, -- 6459
		covered = false, -- 6459
		alive = true -- 6459
	} -- 6459
end -- 6459
function drawFigure(draw, play, w, h, a, body, head) -- 6463
	if not a.alive then -- 6463
		return -- 6465
	end -- 6465
	local x0 = a.x - a.w / 2 -- 6467
	local x1 = a.x + a.w / 2 -- 6468
	local y0 = a.y + a.depth * DEPTH_Y_SCALE -- 6469
	local y1 = y0 + a.h -- 6470
	play:drawBox( -- 6471
		draw, -- 6471
		w, -- 6471
		h, -- 6471
		x0, -- 6471
		x1, -- 6471
		y0, -- 6471
		y1 - a.h * 0.26, -- 6471
		body -- 6471
	) -- 6471
	play:drawBox( -- 6472
		draw, -- 6472
		w, -- 6472
		h, -- 6472
		x0 + 2, -- 6472
		x1 - 2, -- 6472
		y1 - a.h * 0.26, -- 6472
		y1, -- 6472
		head -- 6472
	) -- 6472
	local eyeX = a.facing > 0 and a.x + a.w * 0.16 or a.x - a.w * 0.28 -- 6474
	play:drawBox( -- 6475
		draw, -- 6475
		w, -- 6475
		h, -- 6475
		eyeX, -- 6475
		eyeX + 4, -- 6475
		y1 - a.h * 0.14, -- 6475
		y1 - a.h * 0.08, -- 6475
		INK -- 6475
	) -- 6475
end -- 6475
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6479
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6480
end -- 6479
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6487
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6488
end -- 6487
function rayInterval(origin, direction, min, max) -- 6495
	if direction == 0 then -- 6495
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6497
	end -- 6497
	local a = (min - origin) / direction -- 6499
	local b = (max - origin) / direction -- 6500
	return { -- 6501
		min = math.min(a, b), -- 6501
		max = math.max(a, b) -- 6501
	} -- 6501
end -- 6501
function hitBox(ray, box) -- 6505
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6506
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6507
	local enter = math.max(0, x.min, y.min) -- 6508
	local leave = math.min(99999, x.max, y.max) -- 6509
	if box.depth ~= nil then -- 6509
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6511
		enter = math.max(enter, depth.min) -- 6512
		leave = math.min(leave, depth.max) -- 6513
	end -- 6513
	return leave >= enter and enter or -1 -- 6515
end -- 6515
function drawCartShape(draw, play, w, h, c, axleX) -- 6518
	local half = c.bodyW / 2 -- 6519
	local x0 = axleX - half -- 6520
	local x1 = axleX + half -- 6521
	local axleY = c.baseY + (c.depth or 0) * DEPTH_Y_SCALE + c.wheelR -- 6522
	play:drawBox( -- 6523
		draw, -- 6523
		w, -- 6523
		h, -- 6523
		x0, -- 6523
		x1, -- 6523
		axleY, -- 6523
		axleY + c.bodyH, -- 6523
		CART_FILL -- 6523
	) -- 6523
	draw:drawCircle( -- 6524
		Vec2( -- 6524
			play:sx(x0 + c.bodyW * 0.28, w), -- 6524
			play:sy(axleY, h) -- 6524
		), -- 6524
		play:px(c.wheelR / ____exports.UNITS_PER_PX), -- 6524
		Color(52, 50, 48, 255) -- 6524
	) -- 6524
	draw:drawCircle( -- 6525
		Vec2( -- 6525
			play:sx(x1 - c.bodyW * 0.28, w), -- 6525
			play:sy(axleY, h) -- 6525
		), -- 6525
		play:px(c.wheelR / ____exports.UNITS_PER_PX), -- 6525
		Color(52, 50, 48, 255) -- 6525
	) -- 6525
	local cx = c.clothSide < 0 and x0 or x1 -- 6526
	play:drawBox( -- 6527
		draw, -- 6527
		w, -- 6527
		h, -- 6527
		cx - 10, -- 6527
		cx + 10, -- 6527
		axleY + c.bodyH, -- 6527
		axleY + c.bodyH + 18, -- 6527
		CLOTH -- 6527
	) -- 6527
end -- 6527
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
--- 投瓶的固定飞行时长（秒）：触地拍 = 松手拍 + 37 拍。
local BOTTLE_FLY_TIME = 0.62 -- 73
CHILD_W = 28 -- 148
CHILD_H = 56 -- 149
local CHILD_CROUCH_H = 34 -- 150
local CHILD_SPEED = 160 -- 151
local CHILD_SLOW = 80 -- 152
local CHILD_JUMP = 320 -- 153
SOLDIER_W = 30 -- 156
SOLDIER_H = 88 -- 157
local SOLDIER_SPEED = 264 -- 158
local ROLL_TIME = 0.35 -- 159
local ROLL_SPEED = 280 -- 160
--- 翻上矮台：贴着一人高的柜台/台阶时，空格改跳，不再翻滚。
local SOLDIER_JUMP = 340 -- 162
local LEDGE_RISE = 60 -- 163
--- 世界层画布：320×180 逻辑像素，1 美术像素 = 2 世界单位。
____exports.LOGIC_W = 320 -- 166
____exports.LOGIC_H = 180 -- 167
____exports.UNITS_PER_PX = 2 -- 168
--- 主地面（世界 y=0）落在画布从底往上 22% 处，上方留给天光与远景。
local GROUND_PX = 40 -- 170
local CAM_FOLLOW = 9 -- 171
local CAM_LOOK_UP = 46 -- 172
--- 拉车速度：规划初值 64 单位/秒。
local CART_SPEED = 64 -- 175
--- 握把触发半径。
____exports.CART_REACH = 70 -- 177
--- 城门敌兵：举枪预警 36 拍、开火冷却 150 拍、射程 480。
local WARN_TICKS = 36 -- 180
--- 战具格与消耗品格各只放一件；满包时新东西留在原地，不吞物。
local TOOL_CAP = 1 -- 182
local CONSUMABLE_CAP = 1 -- 183
--- 废木料制木楔要按住 E 的有效拍数。
local CRAFT_TICKS = 45 -- 185
--- 受伤后的保护拍数：t+41 仍在保护，t+42 可以再次扣血。
local INVULN_HIT_TICKS = 42 -- 187
--- 被击倒复活后的保护拍数（1.2 秒）。
local INVULN_RESPAWN_TICKS = 72 -- 189
local FIRE_COOLDOWN = 150 -- 190
--- 新版关卡火器手的装填周期：比基础值长，给握车柄的玩家留出看枪口、停手、再推的窗口。
local CAMPAIGN_FIRE_COOLDOWN = 240 -- 192
local ENEMY_RANGE = 760 -- 193
--- 洞后墙根小路的尽头：走到这里才切村口（D4 扩图后不再是 388）。
local WALL_ROAD_END = 1150 -- 195
--- 走路时能自动抬脚的高度：矮台阶直接走上去，柜台 44 仍要跳。
local STEP_UP = 24 -- 197
local DEPTH_SPEED_RATIO = 0.55 -- 198
local DIAGONAL_SCALE = 1 / math.sqrt(2) -- 199
INK = Color(232, 232, 228, 255) -- 201
local INK_DIM = Color(150, 152, 150, 255) -- 202
local BG_VOID = Color(8, 9, 10, 255) -- 203
local BG_FAR = Color(24, 26, 28, 255) -- 204
local BG_MID = Color(31, 34, 37, 255) -- 205
local GROUND = Color(112, 114, 112, 255) -- 206
local FLOOR_DECK = Color(66, 70, 72, 255) -- 207
local SOLID_FILL = Color(84, 86, 84, 255) -- 208
local SOLID_EDGE = Color(126, 130, 126, 255) -- 209
CART_FILL = Color(122, 78, 56, 255) -- 210
CLOTH = Color(178, 52, 46, 255) -- 211
local DANGER = Color(150, 54, 48, 46) -- 212
local DANGER_LINE = Color(178, 78, 64, 200) -- 213
local HOLE_FILL = Color(10, 11, 12, 255) -- 214
local SOLDIER_BODY = Color(96, 148, 196, 255) -- 215
local SOLDIER_HEAD = Color(206, 214, 220, 255) -- 216
local CHILD_BODY = Color(214, 168, 96, 255) -- 217
local CHILD_HEAD = Color(232, 214, 186, 255) -- 218
local ENEMY_BODY = Color(176, 92, 84, 255) -- 219
local ENEMY_DEAD = Color(86, 74, 74, 255) -- 220
local CHECK = Color(96, 186, 122, 255) -- 221
local STAND = Color(226, 186, 84, 255) -- 222
local AIM = Color(236, 236, 232, 230) -- 223
local AIM_HIT = Color(236, 96, 84, 255) -- 224
--- 村口：软土、砖地、通行线、瓶与拾荒者。
local SOFT = Color(96, 78, 58, 70) -- 226
local SOFT_LINE = Color(140, 112, 80, 190) -- 227
local BRICK = Color(126, 118, 110, 70) -- 228
local BRICK_LINE = Color(160, 152, 142, 200) -- 229
local PASS = Color(96, 186, 122, 40) -- 230
local PASS_LINE = Color(96, 186, 122, 200) -- 231
local BOTTLE = Color(120, 186, 160, 255) -- 232
local SCAV_BODY = Color(128, 118, 96, 255) -- 233
local SCAV_HEAD = Color(196, 182, 158, 255) -- 234
--- 取能容纳 320×180 画布的最大整数倍，并把画布居中。
function ____exports.computeViewport(w, h) -- 321
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 322
	if zoom < 1 then -- 322
		zoom = 1 -- 324
	end -- 324
	return { -- 326
		zoom = zoom, -- 327
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 328
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 329
	} -- 329
end -- 321
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 352
	if key == "prologue" then -- 352
		return "prologue-wait" -- 356
	end -- 356
	if key == "street" then -- 356
		return "street-run" -- 359
	end -- 359
	if key == "gate" then -- 359
		return "gate-idle" -- 362
	end -- 362
	if key == "gatepath" then -- 362
		return "gatepath-start" -- 365
	end -- 365
	if key == "forest" then -- 365
		return "forest-run" -- 368
	end -- 368
	if key == "tower" then -- 368
		return "tower-wait" -- 371
	end -- 371
	if key == "museum" then -- 371
		return "museum-cabinet" -- 374
	end -- 374
	return "run" -- 376
end -- 352
____exports.Play = __TS__Class() -- 379
local Play = ____exports.Play -- 379
Play.name = "Play" -- 379
function Play.prototype.____constructor(self, room, resume, run) -- 691
	self.enemies = {} -- 384
	self.boxes = {} -- 385
	self.floors = {} -- 386
	self.checkpoint = -1 -- 388
	self.flash = "" -- 390
	self.flashT = 0 -- 391
	self.traceT = 0 -- 394
	self.focusCart = false -- 396
	self.knocks = 0 -- 398
	self.knockT = 0 -- 399
	self.cartAxle = 0 -- 403
	self.cartDocked = false -- 405
	self.gripping = false -- 407
	self.gateOpen = false -- 409
	self.calmConsumed = false -- 411
	self.craftT = 0 -- 413
	self.nextDangerId = 1 -- 415
	self.wantRoom = "" -- 417
	self.carryCartAxle = -1 -- 419
	self.carryCartDocked = false -- 420
	self.checkpointCartAxle = -1 -- 422
	self.hasBottle = false -- 426
	self.bottleLandX = -1 -- 430
	self.bottleTargetX = -1 -- 431
	self.bottleTargetY = 0 -- 432
	self.bottleLandT = 0 -- 433
	self.aimHold = 0 -- 435
	self.redCartPulled = false -- 437
	self.redCartMemoryT = 0 -- 439
	self.footHintT = 0 -- 441
	self.ditchHinted = false -- 443
	self.forestPath = "" -- 445
	self.waterSeen = false -- 447
	self.scavStallBonus = 0 -- 449
	self.intentGateReunionHold = false -- 451
	self.pendingMuseumIntentTarget = "" -- 453
	self.scavX = 0 -- 455
	self.scavDir = 1 -- 456
	self.scavState = "patrol" -- 457
	self.scavT = 0 -- 458
	self.scavTargetX = 0 -- 459
	self.passed = false -- 461
	self.childMode = false -- 465
	self.phase = "" -- 467
	self.phaseTick = 0 -- 469
	self.gateTick = 0 -- 471
	self.countTick = 0 -- 473
	self.countArmed = false -- 475
	self.countPrevMove = 0 -- 477
	self.caughtT = 0 -- 479
	self.hp = 3 -- 481
	self.maxHp = 3 -- 482
	self.invulnT = 0 -- 488
	self.partnerStuck = 0 -- 490
	self.partnerLaneIdx = 0 -- 492
	self.partnerLaneHold = 0 -- 493
	self.coveredFlash = 0 -- 495
	self.coverHug = false -- 497
	self.coverNear = false -- 499
	self.coverEntity = "" -- 501
	self.coverBlocking = false -- 503
	self.gateNeedConfirm = false -- 505
	self.gateRestartArmed = true -- 507
	self.bottleAimX = -1 -- 509
	self.bottleAimY = 0 -- 510
	self.bottleSurfaceY = -1 -- 512
	self.bottleLandY = 0 -- 514
	self.events = {} -- 516
	self.eventSeq = 0 -- 518
	self.dogX = 0 -- 520
	self.dogDir = 1 -- 521
	self.dogState = "patrol" -- 522
	self.dogT = 0 -- 523
	self.dogTargetX = 0 -- 524
	self.scavSee = 0 -- 526
	self.scavChase = false -- 527
	self.gateSpawned = 0 -- 529
	self.gateFailCount = 0 -- 531
	self.isCampaign = false -- 535
	self.archiveDirty = false -- 543
	self.sessionDirty = false -- 545
	self.restartStory = false -- 547
	self.wellOpen = false -- 549
	self.wellX = PROLOGUE_FEATURES.well.x -- 551
	self.prologueFeatureUntil = {niche = 0, well = 0} -- 552
	self.wellTaken = false -- 555
	self.museumReturn = false -- 557
	self.endingLines = {"", ""} -- 559
	self.towerDoorOpen = false -- 561
	self.towerHanded = false -- 562
	self.deskHold = 0 -- 563
	self.towerEndMustRelease = false -- 565
	self.equippedWeapon = "standard_gun" -- 578
	self.craftBench = { -- 580
		active = false, -- 581
		firstCraftDone = false, -- 582
		justCraftedTimer = 0, -- 583
		inventory = {}, -- 584
		recipes = {}, -- 585
		equippedWeapon = "standard_gun" -- 586
	} -- 586
	self.handledCraftRequests = {} -- 589
	self.benchReach = 48 -- 591
	self.pickups = {} -- 595
	self.reloadT = 0 -- 597
	self.objectiveDone = false -- 601
	self.hint = "" -- 603
	self.roomStartTick = 0 -- 605
	self.cartHitT = 0 -- 607
	self.cartExposed = false -- 608
	self.storyRoute = "" -- 612
	self.storySettled = false -- 614
	self.hpAtGate = -1 -- 616
	self.maxHpAtGate = -1 -- 617
	self.handTicks = 0 -- 619
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 621
	self.handArmed = false -- 623
	self.handDone = false -- 625
	self.lineSaid = false -- 626
	self.tied = false -- 628
	self.pathDone = false -- 630
	self.carryOn = false -- 632
	self.escortDone = false -- 634
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 638
	self.escapeRemaining = 0 -- 640
	self.escapeRetryCount = 0 -- 642
	self.introTick = 0 -- 644
	self.reloadOpen = false -- 648
	self.reloadAnswerTicks = 0 -- 650
	self.reloadWorldTicks = 0 -- 652
	self.reloadPath = {RELOAD_START} -- 654
	self.reloadPendingEffect = "" -- 656
	self.reloadTryCount = 0 -- 658
	self.talentModalActive = false -- 661
	self.useEscortDeathSummary = false -- 662
	self.escortFailed = false -- 663
	self.escortFailedTicks = 0 -- 664
	self.escortSummary = nil -- 665
	self.fieldWedgeSeq = 0 -- 673
	self.paused = false -- 675
	self.ticks = 0 -- 677
	self.view = {zoom = 1, ox = 0, oy = 0} -- 679
	self.ox = 0 -- 681
	self.aimX = 0 -- 683
	self.aimY = 0 -- 684
	self.viewW = 0 -- 686
	self.viewH = 0 -- 687
	self.ox = room.originX -- 693
	self.room = withOrigin(room) -- 694
	local wr = self.room -- 695
	self.run = run or createRun() -- 696
	self.inventory = self.run.inventory -- 697
	self.archive = self.run.archive -- 698
	local story = self.run.story -- 699
	local savedEq = story.equippedWeapon -- 700
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 700
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 702
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 702
		self.equippedWeapon = savedEq -- 704
	else -- 704
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 706
	end -- 706
	self.isCampaign = wr.campaign ~= nil -- 708
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 709
	self:buildWorld() -- 710
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 713
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 715
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 716
	local soloRoom = wr.key == "museum" -- 718
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 719
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 720
	self.player = makeActor(wr, playerIdx) -- 721
	self.partner = makeActor(wr, partnerIdx) -- 722
	self.phase = phaseOf(wr.key) -- 723
	if soloRoom then -- 723
		local mp = self.archive.museumPhase -- 726
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 727
	end -- 727
	if wr.story ~= nil then -- 727
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 733
	end -- 733
	self.cam.x = self.player.x -- 735
	self.cam.y = self.player.y + CAM_LOOK_UP -- 736
	self.cartAxle = wr.cart.startX -- 737
	self.escort = __TS__New( -- 738
		Escort, -- 738
		safeAnchorX(wr.marks) -- 738
	) -- 738
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 739
	if self.isCampaign then -- 739
		self:setupCampaign() -- 741
	else -- 741
		self:buildEnemies() -- 743
	end -- 743
	if resume ~= nil and resume.checkpoint > 0 then -- 743
		self.checkpoint = resume.checkpoint -- 747
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 747
			self.cartAxle = self.room.cart.endX -- 749
			self.cartDocked = true -- 750
			self.player.x = self.ox + 380 -- 753
			self.player.y = 0 -- 754
			self.player.vy = 0 -- 755
			self.player.onGround = true -- 756
			self.cam.x = self.player.x -- 757
			self.cam.y = self.player.y + CAM_LOOK_UP -- 758
		end -- 758
	end -- 758
	self:restoreStory() -- 761
end -- 691
function Play.prototype.towerEndReady(self) -- 568
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 569
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 570
end -- 568
function Play.prototype.recipeViews(self) -- 774
	local out = {} -- 775
	local i = 0 -- 776
	do -- 776
		i = 0 -- 777
		while i < #CRAFT_RECIPES do -- 777
			local r = CRAFT_RECIPES[i + 1] -- 778
			local cost = {} -- 779
			if r.cost.wood ~= nil then -- 779
				cost.wood = r.cost.wood -- 781
			end -- 781
			if r.cost.bell ~= nil then -- 781
				cost.bell = r.cost.bell -- 784
			end -- 784
			out[#out + 1] = { -- 786
				id = r.id, -- 787
				name = r.name, -- 788
				desc = r.desc, -- 789
				enhancedEffect = r.enhancedEffect, -- 790
				cost = cost, -- 791
				crafted = self.run.story.craftedWeapon == r.id -- 792
			} -- 792
			i = i + 1 -- 777
		end -- 777
	end -- 777
	if self.archive.artifactOwned then -- 777
		out[#out + 1] = { -- 797
			id = ARTIFACT_WEAPON_ID, -- 798
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 799
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 800
			enhancedEffect = "light", -- 801
			cost = {}, -- 802
			crafted = true -- 803
		} -- 803
	end -- 803
	return out -- 806
end -- 774
function Play.prototype.syncCraftBench(self) -- 810
	local view = self.craftBench -- 811
	local inv = self.run.inventory -- 812
	view.inventory = { -- 813
		wood = inv.wood, -- 813
		bell = inv.bell, -- 813
		scrap = inv.scrap, -- 813
		wedge = inv.wedge, -- 813
		ammo = inv.ammo -- 813
	} -- 813
	view.recipes = self:recipeViews() -- 814
	view.equippedWeapon = self.equippedWeapon -- 815
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 816
	if view.justCraftedTimer > 0 then -- 816
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 818
	end -- 818
end -- 810
function Play.prototype.openCraftBench(self) -- 823
	if self.room.key ~= "escort3" or self.craftBench.active then -- 823
		return -- 825
	end -- 825
	self.craftBench.active = true -- 827
	self.carryOn = false -- 828
	self.run.story.carry = false -- 829
	self.player.vx = 0 -- 830
	self.player.vy = 0 -- 831
	self.craftBench.justCraftedTimer = 0 -- 832
	self:syncCraftBench() -- 833
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 834
	self:log("开工台") -- 835
	self:emit( -- 836
		"benchOpen", -- 836
		{ -- 836
			recipes = __TS__ArrayMap( -- 837
				self.craftBench.recipes, -- 837
				function(____, r) return r.id end -- 837
			), -- 837
			inventory = self.craftBench.inventory, -- 838
			carry = self.carryOn -- 839
		} -- 839
	) -- 839
end -- 823
function Play.prototype.closeCraftBench(self) -- 844
	if not self.craftBench.active then -- 844
		return -- 846
	end -- 846
	self.craftBench.active = false -- 848
	self.craftBench.justCraftedTimer = 0 -- 849
	self.carryOn = true -- 850
	self.run.story.carry = true -- 851
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 852
	self:log("离站背起") -- 853
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 854
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 854
		self:triggerDeferredEscort3Draft() -- 856
	end -- 856
end -- 844
function Play.prototype.triggerDeferredEscort3Draft(self) -- 861
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 861
		return false -- 863
	end -- 863
	if self.run.story.talents == nil then -- 863
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 866
	end -- 866
	local st = self.run.story.talents -- 868
	if not st.deferred and st.room == "escort3" then -- 868
		return false -- 870
	end -- 870
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 872
	if self.useEscortDeathSummary and #st.offers > 0 then -- 872
		self.talentModalActive = true -- 874
	end -- 874
	self.sessionDirty = true -- 876
	return #st.offers > 0 -- 877
end -- 861
function Play.prototype.openTalentDraft(self) -- 881
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 881
		self.talentModalActive = true -- 883
	end -- 883
end -- 881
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
		hasBottle = self.hasBottle, -- 1051
		villagePassed = self.passed -- 1052
	} -- 1052
end -- 957
function Play.prototype.submitFeIntent(self, intent) -- 1060
	local kind = intent == nil and "" or intent.kind -- 1061
	if kind == "gateReunionHold" then -- 1061
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1061
			return false -- 1064
		end -- 1064
		local holding = intent.holding == true -- 1066
		self.intentGateReunionHold = holding -- 1067
		if not holding and self.phase == "gate-wait" then -- 1067
			if self.handTicks > 0 then -- 1067
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1070
			end -- 1070
			self.handTicks = 0 -- 1072
			self.handArmed = true -- 1073
		end -- 1073
		return true -- 1075
	end -- 1075
	if kind == "reloadOpen" then -- 1075
		local camp = self.room.campaign -- 1078
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1078
			return false -- 1080
		end -- 1080
		self:beginReload() -- 1082
		return self.reloadOpen -- 1083
	end -- 1083
	if kind == "reloadPathPreview" then -- 1083
		local path = intent.path -- 1086
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1087
	end -- 1087
	if kind == "reloadTapNode" then -- 1087
		local node = intent.node -- 1090
		if type(node) == "number" then -- 1090
			self:reloadTapNode(node) -- 1092
			return true -- 1093
		end -- 1093
		return false -- 1095
	end -- 1095
	if kind == "reloadPathCommit" then -- 1095
		local path = intent.path -- 1098
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1098
			local list = path -- 1100
			local i = 0 -- 1101
			do -- 1101
				i = 0 -- 1102
				while i < #list do -- 1102
					do -- 1102
						if i == 0 and list[i + 1] == RELOAD_START then -- 1102
							goto __continue85 -- 1104
						end -- 1104
						self:reloadTapNode(list[i + 1]) -- 1106
					end -- 1106
					::__continue85:: -- 1106
					i = i + 1 -- 1102
				end -- 1102
			end -- 1102
			return true -- 1108
		end -- 1108
		return false -- 1110
	end -- 1110
	if kind == "reloadCancel" then -- 1110
		self:closeReloadPuzzle() -- 1113
		return true -- 1114
	end -- 1114
	if kind == "craftSubmit" then -- 1114
		local recipeId = intent.recipeId -- 1117
		local requestId = intent.requestId -- 1118
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1118
			return self:craftAtBench(recipeId, requestId) -- 1120
		end -- 1120
		return false -- 1122
	end -- 1122
	if kind == "craftEquip" then -- 1122
		local weaponId = intent.weaponId -- 1125
		if type(weaponId) == "string" then -- 1125
			return self:equipWeapon(weaponId) -- 1127
		end -- 1127
		return false -- 1129
	end -- 1129
	if kind == "craftClose" then -- 1129
		self:closeCraftBench() -- 1132
		return true -- 1133
	end -- 1133
	if kind == "chooseTalent" then -- 1133
		local slot = intent.slot -- 1136
		if type(slot) == "number" then -- 1136
			return self:chooseTalent(slot) -- 1138
		end -- 1138
		return false -- 1140
	end -- 1140
	if kind == "wellPick" then -- 1140
		return self:pickWell() -- 1143
	end -- 1143
	if kind == "museumInteract" then -- 1143
		local target = type(intent.target) == "string" and intent.target or "" -- 1146
		if target == "well_pickup" or target == "well" then -- 1146
			return self:pickWell() -- 1148
		end -- 1148
		if self.room.key ~= "museum" then -- 1148
			return false -- 1151
		end -- 1151
		return self:triggerMuseumIntent(target) -- 1153
	end -- 1153
	return false -- 1155
end -- 1060
function Play.prototype.triggerMuseumIntent(self, target) -- 1159
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1160
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1163
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1164
	if self.phase == "museum-cabinet" then -- 1164
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1164
			self.pendingMuseumIntentTarget = "cabinet" -- 1167
			return true -- 1168
		end -- 1168
	end -- 1168
	if self.phase == "museum-hall" then -- 1168
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1168
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1173
			return true -- 1174
		end -- 1174
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1174
			self.pendingMuseumIntentTarget = "hall" -- 1177
			return true -- 1178
		end -- 1178
	end -- 1178
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1178
		self.pendingMuseumIntentTarget = "lamp" -- 1184
		return true -- 1185
	end -- 1185
	if self.phase == "museum-return" then -- 1185
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1185
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1190
			return true -- 1191
		end -- 1191
	end -- 1191
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1191
		self.pendingMuseumIntentTarget = "done" -- 1195
		return true -- 1196
	end -- 1196
	return false -- 1198
end -- 1159
function Play.prototype.captureCheckpoint(self, id) -- 1202
	local inv = self.run.inventory -- 1203
	self.checkpointSnap = { -- 1204
		id = id, -- 1205
		wood = inv.wood, -- 1206
		bell = inv.bell, -- 1207
		scrap = inv.scrap, -- 1208
		wedge = inv.wedge, -- 1209
		ammo = inv.ammo, -- 1210
		shield = inv.shield, -- 1211
		pass = inv.pass, -- 1212
		quickbelt = inv.quickbelt, -- 1213
		crafted = self.run.story.craftedWeapon, -- 1214
		equipped = self.equippedWeapon, -- 1215
		carry = self.carryOn -- 1216
	} -- 1216
	self.run.story.cp = self.checkpointSnap -- 1218
end -- 1202
function Play.prototype.applyCheckpointSnap(self, id) -- 1222
	local snap = self.run.story.cp -- 1223
	if snap == nil or snap.id ~= id then -- 1223
		return false -- 1225
	end -- 1225
	self.checkpointSnap = snap -- 1227
	local inv = self.run.inventory -- 1228
	inv.wood = snap.wood -- 1229
	inv.bell = snap.bell -- 1230
	inv.scrap = snap.scrap -- 1231
	inv.wedge = snap.wedge -- 1232
	inv.ammo = snap.ammo -- 1233
	inv.shield = snap.shield -- 1234
	inv.pass = snap.pass -- 1235
	inv.quickbelt = snap.quickbelt -- 1236
	self.run.story.craftedWeapon = snap.crafted -- 1237
	self.equippedWeapon = snap.equipped -- 1238
	self.run.story.equippedWeapon = snap.equipped -- 1239
	self.carryOn = snap.carry -- 1240
	self.run.story.carry = snap.carry -- 1241
	self.craftBench.active = false -- 1242
	self:syncCraftBench() -- 1243
	return true -- 1244
end -- 1222
function Play.prototype.restoreStory(self) -- 1247
	local story = self.run.story -- 1248
	if story == nil then -- 1248
		return -- 1250
	end -- 1250
	if story.maxHp > 0 then -- 1250
		self.maxHp = story.maxHp -- 1253
		self.hp = math.max( -- 1254
			1, -- 1254
			math.min(story.hp, story.maxHp) -- 1254
		) -- 1254
	end -- 1254
	self.storyRoute = story.route -- 1256
	self.storySettled = story.settled -- 1257
	self.hpAtGate = story.hpAtGate -- 1258
	self.maxHpAtGate = story.maxHpAtGate -- 1259
	self.handDone = story.handDone -- 1260
	self.lineSaid = story.lineSaid -- 1261
	self.tied = story.handDone -- 1262
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1263
	self.museumReturn = story.museumReturn -- 1264
	story.museumReturn = false -- 1265
	self.escortDone = story.escortDone -- 1266
	self:syncCraftBench() -- 1267
	if story.segments.outside_cart == true then -- 1267
		self.redCartPulled = true -- 1270
		local redBox = __TS__ArrayFind( -- 1271
			self.boxes, -- 1271
			function(____, b) return b.id == "outside_red_cart" end -- 1271
		) -- 1271
		if redBox ~= nil then -- 1271
			redBox.x0 = 430 -- 1273
			redBox.x1 = 474 -- 1274
		end -- 1274
		if self.room.key == "outside" and self.room.cart.bodyW > 0 then -- 1274
			self.cartAxle = self.room.cart.endX -- 1277
			self.cartDocked = true -- 1278
		end -- 1278
	end -- 1278
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1281
	self.waterSeen = story.segments.water_lantern == true -- 1283
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1283
		self:applyCheckpointSnap(self.checkpoint) -- 1286
	end -- 1286
	if self.room.key == "tower" and story.route == "soldier" then -- 1286
		self.carryOn = false -- 1290
		self.run.story.carry = false -- 1291
		self.player.w = SOLDIER_W -- 1292
		self.player.h = SOLDIER_H -- 1293
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1294
		self.partner = { -- 1295
			x = math.max(self.ox + 408, self.player.x - 24), -- 1296
			y = 0, -- 1297
			depth = 0, -- 1298
			depthSpeed = 0, -- 1299
			vx = 0, -- 1300
			vy = 0, -- 1301
			w = CHILD_W, -- 1302
			h = CHILD_H, -- 1303
			onGround = true, -- 1304
			facing = 1, -- 1305
			crouch = false, -- 1306
			rollT = 0, -- 1307
			covered = false, -- 1308
			alive = true -- 1309
		} -- 1309
	end -- 1309
	if self.room.key == "tower" then -- 1309
		if story.segments.tower_door == true then -- 1309
			self:openTowerDoor() -- 1315
		end -- 1315
		self.towerHanded = story.segments.tower_handover == true -- 1317
		self.deskHold = 0 -- 1318
		if story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1318
			self.phase = story.phase -- 1320
			self.phaseTick = 0 -- 1321
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1321
				self.player.x = self.ox + 605 -- 1323
				self.player.y = 0 -- 1324
				if story.route == "soldier" and self.partner.alive then -- 1324
					self.partner.x = self.ox + 568 -- 1326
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
		self.gateSpawned = 4 -- 1370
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
	self.gateSpawned = 4 -- 1393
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
end -- 1247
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
				local ____self_boxes_66 = self.boxes -- 1428
				local ____s_x_57 = s.x -- 1429
				local ____temp_58 = s.x + s.w -- 1429
				local ____s_y_59 = s.y -- 1429
				local ____temp_60 = s.y + s.h -- 1429
				local ____temp_55 -- 1430
				if room.depth == nil then -- 1430
					____temp_55 = nil -- 1430
				else -- 1430
					local ____s_depth_54 = s.depth -- 1431
					if ____s_depth_54 == nil then -- 1431
						local ____s_sealsRoad_53 -- 1431
						if s.sealsRoad then -- 1431
							____s_sealsRoad_53 = nil -- 1431
						else -- 1431
							____s_sealsRoad_53 = propFootprint(room.depth) -- 1431
						end -- 1431
						____s_depth_54 = ____s_sealsRoad_53 -- 1431
					end -- 1431
					____temp_55 = ____s_depth_54 -- 1431
				end -- 1431
				local ____temp_61 = s.passable == true -- 1432
				local ____s_label_62 = s.label -- 1432
				local ____s_id_63 = s.id -- 1433
				local ____temp_64 = s.soft == true -- 1433
				local ____temp_65 = s.hidden == true -- 1433
				local ____temp_56 -- 1434
				if s.breakable == nil then -- 1434
					____temp_56 = nil -- 1434
				else -- 1434
					____temp_56 = __TS__ObjectAssign({}, s.breakable) -- 1434
				end -- 1434
				____self_boxes_66[#____self_boxes_66 + 1] = { -- 1428
					x0 = ____s_x_57, -- 1429
					x1 = ____temp_58, -- 1429
					y0 = ____s_y_59, -- 1429
					y1 = ____temp_60, -- 1429
					depth = ____temp_55, -- 1430
					passable = ____temp_61, -- 1432
					label = ____s_label_62, -- 1432
					id = ____s_id_63, -- 1433
					soft = ____temp_64, -- 1433
					hidden = ____temp_65, -- 1433
					breakable = ____temp_56, -- 1434
					interact = s.interact -- 1435
				} -- 1435
			end -- 1435
			i = i + 1 -- 1423
		end -- 1423
	end -- 1423
	do -- 1423
		i = 0 -- 1439
		while i < #room.stairs do -- 1439
			local st = room.stairs[i + 1] -- 1440
			local n = st.steps + 1 -- 1441
			local stepW = (st.x1 - st.x0) / n -- 1442
			local k = 0 -- 1443
			do -- 1443
				k = 0 -- 1444
				while k < n do -- 1444
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1445
					local x0 = st.x0 + stepW * k -- 1446
					local ____self_boxes_70 = self.boxes -- 1449
					local ____temp_68 = x0 + stepW -- 1450
					local ____temp_69 = -8 -- 1450
					local ____temp_67 -- 1451
					if room.depth == nil then -- 1451
						____temp_67 = nil -- 1451
					else -- 1451
						____temp_67 = st.depth -- 1451
					end -- 1451
					____self_boxes_70[#____self_boxes_70 + 1] = { -- 1449
						x0 = x0, -- 1450
						x1 = ____temp_68, -- 1450
						y0 = ____temp_69, -- 1450
						y1 = y, -- 1450
						depth = ____temp_67, -- 1451
						passable = true -- 1452
					} -- 1452
					k = k + 1 -- 1444
				end -- 1444
			end -- 1444
			i = i + 1 -- 1439
		end -- 1439
	end -- 1439
end -- 1414
function Play.prototype.setupCampaign(self) -- 1462
	local wr = self.room -- 1463
	local c = wr.campaign -- 1464
	if c == nil then -- 1464
		return -- 1466
	end -- 1466
	self.roomStartTick = self.run.ticks -- 1468
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1468
		self.run.joined = true -- 1472
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1472
		local ____self_run_75 = self.run -- 1475
		local ____temp_74 -- 1475
		if wr.key == "s2-drygoods" then -- 1475
			local ____temp_73 = self.run.route ~= "drygoods" -- 1476
			if not ____temp_73 then -- 1476
				local ____opt_71 = self.run.props.s2_board -- 1476
				____temp_73 = (____opt_71 and ____opt_71.broken) == true -- 1476
			end -- 1476
			____temp_74 = ____temp_73 -- 1476
		else -- 1476
			____temp_74 = wr.key == "c1-yard" and self.run.c1Latch -- 1477
		end -- 1477
		____self_run_75.joined = ____temp_74 -- 1475
	end -- 1475
	local x = wr.minX + 60 -- 1479
	local y = 0 -- 1480
	local depth = 0 -- 1481
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1481
		x = wr.minX + 210 -- 1483
		depth = -32 -- 1484
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1484
		x = wr.minX + 40 -- 1486
		y = 32 -- 1487
		depth = 32 -- 1488
	end -- 1488
	self.player = { -- 1490
		x = x, -- 1491
		y = y, -- 1491
		depth = depth, -- 1491
		depthSpeed = 0, -- 1491
		vx = 0, -- 1491
		vy = 0, -- 1491
		w = SOLDIER_W, -- 1492
		h = SOLDIER_H, -- 1492
		onGround = y <= 0, -- 1492
		facing = 1, -- 1492
		crouch = false, -- 1492
		rollT = 0, -- 1492
		covered = false, -- 1492
		alive = true -- 1492
	} -- 1492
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
					local ____temp_76 -- 1536
					if b.breakable == nil then -- 1536
						____temp_76 = nil -- 1536
					else -- 1536
						____temp_76 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1536
					end -- 1536
					b.breakable = ____temp_76 -- 1536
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
end -- 1462
function Play.prototype.log(self, line) -- 1556
	local ____self_run_log_77 = self.run.log -- 1556
	____self_run_log_77[#____self_run_log_77 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1557
	if #self.run.log > 120 then -- 1557
		table.remove(self.run.log, 1) -- 1559
	end -- 1559
end -- 1556
function Play.prototype.buildEnemies(self) -- 1563
	self.enemies = {} -- 1564
	if self.isCampaign then -- 1564
		local variants = ESCORT_VARIANTS[self.room.key] -- 1566
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1567
		local ____useVariant_81 -- 1572
		if useVariant then -- 1572
			local ____temp_80 = #variants - 1 -- 1573
			local ____opt_78 = self.run.story.talents -- 1573
			____useVariant_81 = math.max( -- 1573
				0, -- 1573
				math.min(____temp_80, ____opt_78 and ____opt_78.variant or 0) -- 1573
			) -- 1573
		else -- 1573
			____useVariant_81 = 0 -- 1574
		end -- 1574
		local vIdx = ____useVariant_81 -- 1572
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1575
		local i = 0 -- 1576
		do -- 1576
			i = 0 -- 1577
			while i < #spawnList do -- 1577
				local sp = spawnList[i + 1] -- 1578
				local kind = sp.kind or "gunner" -- 1579
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1580
				local sx = useVariant and self.ox + sp.x or sp.x -- 1581
				local ____self_enemies_82 = self.enemies -- 1581
				____self_enemies_82[#____self_enemies_82 + 1] = { -- 1582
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
		local ____self_enemies_83 = self.enemies -- 1588
		____self_enemies_83[#____self_enemies_83 + 1] = { -- 1591
			x = self.ox + 430, -- 1591
			y = 0, -- 1591
			w = 26, -- 1591
			h = 84, -- 1591
			alive = true, -- 1591
			hitT = 0, -- 1591
			warnT = 0, -- 1591
			fireCd = 0 -- 1591
		} -- 1591
		local ____self_enemies_84 = self.enemies -- 1591
		____self_enemies_84[#____self_enemies_84 + 1] = { -- 1592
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
		local ____self_enemies_85 = self.enemies -- 1593
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1597
			x = self.ox + 340, -- 1597
			y = 0, -- 1597
			w = 26, -- 1597
			h = 84, -- 1597
			alive = true, -- 1597
			hitT = 0, -- 1597
			warnT = 0, -- 1597
			fireCd = 0 -- 1597
		} -- 1597
		local ____self_enemies_86 = self.enemies -- 1597
		____self_enemies_86[#____self_enemies_86 + 1] = { -- 1598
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
	local ____self_events_87 = self.events -- 1604
	____self_events_87[#____self_events_87 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1605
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
	self.reloadOpen = true -- 1734
	self.reloadAnswerTicks = 0 -- 1735
	self.reloadWorldTicks = 0 -- 1736
	self.reloadPath = {RELOAD_START} -- 1737
	self.reloadPendingEffect = "" -- 1738
	self.reloadTryCount = self.reloadTryCount + 1 -- 1739
	self:emit( -- 1740
		"reloadOpen", -- 1740
		{ -- 1740
			tryCount = self.reloadTryCount, -- 1740
			needTicks = self:reloadNeedTicks() -- 1740
		} -- 1740
	) -- 1740
end -- 1733
function Play.prototype.closeReloadPuzzle(self) -- 1744
	self.reloadOpen = false -- 1745
	self.reloadAnswerTicks = 0 -- 1746
	self.reloadWorldTicks = 0 -- 1747
	self.reloadPath = {RELOAD_START} -- 1748
	self.reloadPendingEffect = "" -- 1749
end -- 1744
function Play.prototype.reloadTapNode(self, node) -- 1756
	if not self.reloadOpen then -- 1756
		return -- 1758
	end -- 1758
	local path = self.reloadPath -- 1760
	local last = path[#path] -- 1761
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1761
		self.reloadPath = {RELOAD_START} -- 1763
		self:emit("reloadInvalid", {node = node, at = last}) -- 1764
		return -- 1765
	end -- 1765
	path[#path + 1] = node -- 1767
	if node ~= RELOAD_TARGET then -- 1767
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1769
		return -- 1770
	end -- 1770
	if not reloadPathValid(path) then -- 1770
		self.reloadPath = {RELOAD_START} -- 1773
		self:emit("reloadInvalid", {node = node, at = last}) -- 1774
		return -- 1775
	end -- 1775
	self.reloadPendingEffect = reloadEffectOf(path) -- 1777
	self.reloadOpen = false -- 1778
	self.reloadT = 0 -- 1779
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1780
	self:flashSet( -- 1783
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1783
		1.4 -- 1783
	) -- 1783
end -- 1756
function Play.prototype.consumeReloadEffect(self) -- 1787
	local e = self.reloadPendingEffect -- 1788
	if e ~= "" then -- 1788
		self.reloadPendingEffect = "" -- 1790
	end -- 1790
	return e -- 1792
end -- 1787
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1799
	if count == nil then -- 1799
		count = 1 -- 1799
	end -- 1799
	if delayTicks == nil then -- 1799
		delayTicks = 60 -- 1799
	end -- 1799
	local best = -1 -- 1800
	local bestD = 1000000000 -- 1801
	local i = 0 -- 1802
	local woken = {} -- 1803
	local n = 0 -- 1804
	while n < count do -- 1804
		best = -1 -- 1806
		bestD = 1000000000 -- 1807
		do -- 1807
			i = 0 -- 1808
			while i < #self.enemies do -- 1808
				do -- 1808
					if woken[i] == true then -- 1808
						goto __continue215 -- 1810
					end -- 1810
					local e = self.enemies[i + 1] -- 1812
					if not e.alive then -- 1812
						goto __continue215 -- 1814
					end -- 1814
					local d = math.abs(e.x - from.x) -- 1816
					if d < bestD then -- 1816
						bestD = d -- 1818
						best = i -- 1819
					end -- 1819
				end -- 1819
				::__continue215:: -- 1819
				i = i + 1 -- 1808
			end -- 1808
		end -- 1808
		if best < 0 then -- 1808
			break -- 1823
		end -- 1823
		woken[best] = true -- 1825
		local e = self.enemies[best + 1] -- 1826
		e.awake = true -- 1827
		e.warnT = 0 -- 1828
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1829
		n = n + 1 -- 1830
	end -- 1830
	if n == 0 then -- 1830
		return -- 1833
	end -- 1833
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1835
end -- 1799
function Play.prototype.reloadTicks(self) -- 1838
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1839
end -- 1838
function Play.prototype.update(self, dt, input) -- 1842
	self:syncCraftBench() -- 1843
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1843
		self:closeCraftBench() -- 1845
		return -- 1846
	end -- 1846
	if input.pause.pressed then -- 1846
		self.paused = not self.paused -- 1849
	end -- 1849
	if self.flashT > 0 then -- 1849
		self.flashT = self.flashT - dt -- 1852
		if self.flashT <= 0 then -- 1852
			self.flash = "" -- 1854
		end -- 1854
	end -- 1854
	if self.traceT > 0 then -- 1854
		self.traceT = self.traceT - dt -- 1858
		if self.traceT <= 0 then -- 1858
			self.trace = nil -- 1860
		end -- 1860
	end -- 1860
	if self.paused then -- 1860
		self:updateCamera(dt) -- 1864
		return -- 1865
	end -- 1865
	if self.escortFailed then -- 1865
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1869
		self:updateCamera(dt) -- 1870
		return -- 1871
	end -- 1871
	if self.craftBench.active then -- 1871
		self:updateCamera(dt) -- 1876
		return -- 1877
	end -- 1877
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1877
		self:updateCamera(dt) -- 1881
		return -- 1882
	end -- 1882
	if self.reloadOpen then -- 1882
		local needTicks = self:reloadNeedTicks() -- 1888
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1889
		if self.reloadAnswerTicks > needTicks then -- 1889
			self.reloadOpen = false -- 1891
			self.reloadPendingEffect = "" -- 1892
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1893
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1894
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1894
			self:updateCamera(dt) -- 1896
			return -- 1897
		else -- 1897
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1899
		end -- 1899
	end -- 1899
	self.ticks = self.ticks + 1 -- 1903
	if self.invulnT > 0 then -- 1903
		self.invulnT = self.invulnT - 1 -- 1907
	end -- 1907
	if self.isCampaign then -- 1907
		local ____self_run_88, ____ticks_89 = self.run, "ticks" -- 1907
		____self_run_88[____ticks_89] = ____self_run_88[____ticks_89] + 1 -- 1910
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1911
	end -- 1911
	local p = self.player -- 1913
	self:stepPlayer(p, dt, input) -- 1914
	self:refreshCover(p, input) -- 1916
	if self.carryOn then -- 1916
		self:carryPose() -- 1918
	end -- 1918
	if self.isCampaign then -- 1918
		self:stepCampaign(dt, input) -- 1921
		if not self.carryOn then -- 1921
			self:stepCampaignPartner(dt) -- 1923
		end -- 1923
	end -- 1923
	self:stepEnemies(dt, input) -- 1928
	if not self.isCampaign then -- 1928
		self:stepStory(dt, input) -- 1930
		self:stepEscort(dt, input) -- 1931
		self:stepVillage(dt, input) -- 1932
		self:stepChase(dt, input) -- 1933
		self:stepInteract(dt, input) -- 1934
	end -- 1934
	self:updateGate() -- 1936
	self:updateCamera(dt) -- 1937
	self:syncStory() -- 1939
end -- 1842
function Play.prototype.underLowArch(self, a) -- 1946
	local arch = self.room.arch -- 1947
	if arch.h <= 0 then -- 1947
		return false -- 1949
	end -- 1949
	if a.x + a.w / 2 <= arch.x0 or a.x - a.w / 2 >= arch.x1 then -- 1949
		return false -- 1952
	end -- 1952
	local top = arch.y + arch.h -- 1954
	return a.y + CHILD_H > top and a.y + CHILD_CROUCH_H <= top -- 1955
end -- 1946
function Play.prototype.coverAt(self, a) -- 1962
	local best = nil -- 1963
	local bestGap = 24 -- 1964
	local half = a.w / 2 -- 1965
	local i = 0 -- 1966
	do -- 1966
		i = 0 -- 1967
		while i < #self.boxes do -- 1967
			do -- 1967
				local b = self.boxes[i + 1] -- 1968
				if b.passable == true or b.y1 - b.y0 < 44 or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 1968
					goto __continue248 -- 1970
				end -- 1970
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1970
					goto __continue248 -- 1973
				end -- 1973
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1975
				if gap < bestGap then -- 1975
					bestGap = gap -- 1977
					best = b -- 1978
				end -- 1978
			end -- 1978
			::__continue248:: -- 1978
			i = i + 1 -- 1967
		end -- 1967
	end -- 1967
	return best -- 1981
end -- 1962
function Play.prototype.nearCover(self, a) -- 1984
	return self:coverAt(a) ~= nil -- 1985
end -- 1984
function Play.prototype.coverGuardsFrom(self, b, a, enemy) -- 1989
	if enemy == nil then -- 1989
		return false -- 1991
	end -- 1991
	local fromRight = enemy.x >= a.x -- 1993
	local edge = fromRight and b.x0 or b.x1 -- 1994
	local ____fromRight_90 -- 1995
	if fromRight then -- 1995
		____fromRight_90 = edge >= a.x - 0.001 and edge <= enemy.x -- 1995
	else -- 1995
		____fromRight_90 = edge <= a.x + 0.001 and edge >= enemy.x -- 1996
	end -- 1996
	local between = ____fromRight_90 -- 1995
	local separation = enemy.x - a.x -- 1997
	local fraction = separation == 0 and 0 or (edge - a.x) / separation -- 1998
	local depthAtEdge = a.depth + ((enemy.depth or 0) - a.depth) * fraction -- 1999
	return between and overlapsDepth(depthAtEdge, b.depth, 0) -- 2000
end -- 1989
function Play.prototype.nearestEnemy(self, a) -- 2003
	local best -- 2004
	local bestD = 1000000000 -- 2005
	local i = 0 -- 2006
	do -- 2006
		i = 0 -- 2007
		while i < #self.enemies do -- 2007
			do -- 2007
				local e = self.enemies[i + 1] -- 2008
				if not e.alive then -- 2008
					goto __continue257 -- 2010
				end -- 2010
				local d = math.abs(e.x - a.x) -- 2012
				if d < bestD then -- 2012
					bestD = d -- 2014
					best = e -- 2015
				end -- 2015
			end -- 2015
			::__continue257:: -- 2015
			i = i + 1 -- 2007
		end -- 2007
	end -- 2007
	return best -- 2018
end -- 2003
function Play.prototype.refreshCover(self, a, input) -- 2022
	if self.childMode then -- 2022
		self.coverNear = false -- 2024
		self.coverHug = false -- 2025
		self.coverEntity = "" -- 2026
		self.coverBlocking = false -- 2027
		a.covered = false -- 2028
		return -- 2029
	end -- 2029
	local b = self:coverAt(a) -- 2031
	self.coverNear = b ~= nil -- 2032
	a.covered = self.coverNear and input.cover.held -- 2033
	self.coverHug = a.covered -- 2034
	self.coverEntity = b == nil and "" or (b.label == nil and "一人高实体" or b.label) -- 2035
	self.coverBlocking = b ~= nil and self:coverGuardsFrom( -- 2036
		b, -- 2036
		a, -- 2036
		self:nearestEnemy(a) -- 2036
	) -- 2036
end -- 2022
function Play.prototype.cartHandleInReach(self, a) -- 2040
	if a == nil then -- 2040
		a = self.player -- 2040
	end -- 2040
	local c = self.room.cart -- 2041
	if self.cartDocked or c.bodyW <= 0 or c.endX == c.startX then -- 2041
		return false -- 2043
	end -- 2043
	local handleX = self.cartAxle + c.handleOffset -- 2045
	local ____table_childMode_91 -- 2046
	if self.childMode then -- 2046
		____table_childMode_91 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2047
	else -- 2047
		____table_childMode_91 = inReachDepth(a.depth, c.depth or 0) -- 2048
	end -- 2048
	local depthOk = ____table_childMode_91 -- 2046
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2049
end -- 2040
function Play.prototype.nearLowLedge(self, a) -- 2054
	local reach = 26 -- 2055
	local x0 = a.facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2056
	local x1 = x0 + reach -- 2057
	local i = 0 -- 2058
	do -- 2058
		i = 0 -- 2059
		while i < #self.boxes do -- 2059
			do -- 2059
				local b = self.boxes[i + 1] -- 2060
				if b.x1 <= x0 or b.x0 >= x1 or b.soft or b.hidden or b.broken or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2060
					goto __continue266 -- 2062
				end -- 2062
				local rise = b.y1 - a.y -- 2064
				if rise > 0 and rise <= LEDGE_RISE then -- 2064
					return true -- 2066
				end -- 2066
			end -- 2066
			::__continue266:: -- 2066
			i = i + 1 -- 2059
		end -- 2059
	end -- 2059
	return false -- 2069
end -- 2054
function Play.prototype.stepPlayer(self, a, dt, input) -- 2072
	a.depthSpeed = 0 -- 2073
	if not a.alive then -- 2073
		return -- 2075
	end -- 2075
	local isChild = self.childMode -- 2077
	local lowArch = isChild and self:underLowArch(a) -- 2079
	if self:storyLocked() then -- 2079
		a.vx = 0 -- 2082
		a.crouch = isChild and lowArch -- 2083
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2084
		self:fallY(a, dt) -- 2085
		return -- 2086
	end -- 2086
	if not isChild and self.escort.state == "calming" then -- 2086
		a.crouch = false -- 2090
		a.h = SOLDIER_H -- 2091
		a.vx = 0 -- 2092
		self:fallY(a, dt) -- 2093
		return -- 2094
	end -- 2094
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2096
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2097
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2098
	local nearCover = not isChild and self:nearCover(a) -- 2099
	a.covered = nearCover and input.cover.held -- 2100
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2102
	if a.rollT > 0 then -- 2102
		a.rollT = a.rollT - dt -- 2106
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2107
		a.vx = a.facing * rollSpd -- 2108
		self:slideX(a, a.vx * dt) -- 2109
		self:fallY(a, dt) -- 2110
		if a.rollT <= 0 then -- 2110
			self:flashSet("翻滚结束", 0.5) -- 2112
		end -- 2112
		return -- 2114
	end -- 2114
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2117
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and input.jump.pressed and a.onGround then -- 2117
		if input.moveX ~= 0 then -- 2117
			a.facing = input.moveX > 0 and 1 or -1 -- 2120
		end -- 2120
		if self:nearLowLedge(a) then -- 2120
			a.vy = SOLDIER_JUMP -- 2124
			a.onGround = false -- 2125
			self:flashSet("翻上去", 0.3) -- 2126
			return -- 2127
		end -- 2127
		a.rollT = ROLL_TIME -- 2129
		self:flashSet("翻滚", 0.3) -- 2130
		return -- 2131
	end -- 2131
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2134
	if isChild then -- 2134
		if input.cover.held then -- 2134
			speed = CHILD_SLOW -- 2137
		end -- 2137
		if a.crouch then -- 2137
			speed = CHILD_SLOW -- 2140
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2140
			speed = CHILD_SPEED * 1.22 -- 2144
		end -- 2144
	else -- 2144
		if self:isEscortRoom() then -- 2144
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2148
		end -- 2148
		if a.covered then -- 2148
			speed = speed * 0.45 -- 2151
		end -- 2151
	end -- 2151
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2156
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2157
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2159
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2160
	if dir ~= 0 then -- 2160
		a.facing = dir > 0 and 1 or -1 -- 2162
	end -- 2162
	a.vx = dir * speed * diagonal -- 2164
	if isChild and not self.gripping and not gripIntent and input.jump.pressed and a.onGround and not a.crouch then -- 2164
		a.vy = CHILD_JUMP -- 2168
		a.onGround = false -- 2169
		self:flashSet("跳", 0.25) -- 2170
	end -- 2170
	local previousDepth = a.depth -- 2174
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2175
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2176
	self:slideX(a, a.vx * dt) -- 2177
	self:fallY(a, dt) -- 2178
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2178
		self:shoot(a) -- 2182
	end -- 2182
	local ____temp_94 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2185
	if ____temp_94 then -- 2185
		local ____opt_92 = self.room.campaign -- 2185
		____temp_94 = (____opt_92 and ____opt_92.reloadPuzzle) == true -- 2185
	end -- 2185
	if ____temp_94 and input.flare.pressed then -- 2185
		self:beginReload() -- 2187
	end -- 2187
end -- 2072
function Play.prototype.stepPartner(self, p, dt) -- 2192
	local a = self.partner -- 2193
	if not a.alive then -- 2193
		return -- 2195
	end -- 2195
	a.crouch = false -- 2197
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2198
	a.vx = 0 -- 2199
	a.depthSpeed = 0 -- 2200
	self:fallY(a, dt) -- 2201
end -- 2192
function Play.prototype.stepEscort(self, dt, input) -- 2208
	local a = self.partner -- 2209
	a.depthSpeed = 0 -- 2210
	if not a.alive then -- 2210
		return -- 2212
	end -- 2212
	if self.room.key == "gatepath" then -- 2212
		if self.carryOn then -- 2212
			return -- 2217
		end -- 2217
		local p = self.player -- 2220
		a.depth = p.depth -- 2221
		a.facing = p.facing -- 2222
		a.crouch = false -- 2223
		a.h = CHILD_H -- 2224
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2225
		a.y = p.y -- 2226
		a.vy = 0 -- 2227
		a.vx = p.vx -- 2228
		a.onGround = p.onGround -- 2229
		return -- 2230
	end -- 2230
	if not self:escortOn() then -- 2230
		a.vx = 0 -- 2233
		self:fallY(a, dt) -- 2234
		return -- 2235
	end -- 2235
	local p = self.player -- 2237
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2238
	local hadKnock1 = self.escort.knock1 -- 2239
	local hadKnock2 = self.escort.knock2 -- 2240
	self.calmConsumed = self.escort:update( -- 2241
		input, -- 2241
		p.x, -- 2241
		p.facing, -- 2241
		a.x, -- 2241
		dist -- 2241
	) -- 2241
	if not hadKnock1 and self.escort.knock1 then -- 2241
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2244
	end -- 2244
	if not hadKnock2 and self.escort.knock2 then -- 2244
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2247
	end -- 2247
	a.crouch = self.escort.crouchPose -- 2249
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2250
	if not self.escort.stopped then -- 2250
		local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2252
		local previousDepth = a.depth -- 2253
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2254
		local distance = math.max( -- 2255
			-travel, -- 2255
			math.min(travel, targetDepth - previousDepth) -- 2255
		) -- 2255
		self:slideDepth(a, distance) -- 2256
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2257
		if math.abs(distance) > 0.5 and a.depth == previousDepth and a.onGround then -- 2257
			a.vy = CHILD_JUMP -- 2259
			a.onGround = false -- 2260
		end -- 2260
	end -- 2260
	local dir = self.escort:moveDir(a.x) -- 2263
	a.vx = dir * CHILD_SPEED -- 2264
	if dir ~= 0 then -- 2264
		a.facing = dir -- 2266
		local before = a.x -- 2267
		self:slideX(a, dir * CHILD_SPEED * dt) -- 2268
		if a.onGround and math.abs(a.x - before) < 0.4 then -- 2268
			a.vy = CHILD_JUMP -- 2271
			a.onGround = false -- 2272
		end -- 2272
	end -- 2272
	self:fallY(a, dt) -- 2275
end -- 2208
function Play.prototype.escortOn(self) -- 2279
	if self.room.key == "checkpoint" then -- 2279
		return true -- 2281
	end -- 2281
	if self.room.key == "gatepath" then -- 2281
		return true -- 2284
	end -- 2284
	if self.room.key == "prologue" then -- 2284
		return self.phase == "prologue-follow" -- 2287
	end -- 2287
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2287
		return true -- 2291
	end -- 2291
	return self.room.key == "street" -- 2293
end -- 2279
function Play.prototype.storyLocked(self) -- 2297
	if self.caughtT > 0 then -- 2297
		return true -- 2299
	end -- 2299
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2299
		return true -- 2303
	end -- 2303
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2303
		return true -- 2306
	end -- 2306
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2306
		return true -- 2309
	end -- 2309
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2309
		return true -- 2312
	end -- 2312
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2312
		return true -- 2315
	end -- 2315
	if self.craftBench.active then -- 2315
		return true -- 2319
	end -- 2319
	return false -- 2321
end -- 2297
function Play.prototype.swapToChild(self, x) -- 2325
	local tmp = self.player -- 2326
	self.player = self.partner -- 2327
	self.partner = tmp -- 2328
	self.childMode = true -- 2329
	self.player.alive = true -- 2330
	self.player.x = self.ox + x -- 2331
	self.player.y = 0 -- 2332
	self.player.depth = 0 -- 2333
	self.player.depthSpeed = 0 -- 2334
	self.player.vy = 0 -- 2335
	self.player.vx = 0 -- 2336
	self.player.onGround = true -- 2337
	self.player.crouch = false -- 2338
	self.player.h = CHILD_H -- 2339
	self.player.facing = 1 -- 2340
	self.partner.alive = true -- 2341
	self.cam.x = self.player.x -- 2342
end -- 2325
function Play.prototype.swapToSoldier(self, x, childX) -- 2346
	local tmp = self.player -- 2347
	self.player = self.partner -- 2348
	self.partner = tmp -- 2349
	self.childMode = false -- 2350
	self.player.alive = true -- 2351
	self.player.x = self.ox + x -- 2352
	self.player.y = 0 -- 2353
	self.player.depth = 0 -- 2354
	self.player.depthSpeed = 0 -- 2355
	self.player.vy = 0 -- 2356
	self.player.vx = 0 -- 2357
	self.player.onGround = true -- 2358
	self.player.crouch = false -- 2359
	self.player.h = SOLDIER_H -- 2360
	self.player.facing = 1 -- 2361
	self.partner.alive = true -- 2362
	self.partner.x = self.ox + childX -- 2363
	self.partner.y = 0 -- 2364
	self.partner.depth = 0 -- 2365
	self.partner.depthSpeed = 0 -- 2366
	self.partner.vx = 0 -- 2367
	self.partner.vy = 0 -- 2368
	self.partner.onGround = true -- 2369
	self.partner.crouch = true -- 2370
	self.partner.h = CHILD_CROUCH_H -- 2371
	self.cam.x = self.player.x -- 2372
end -- 2346
function Play.prototype.stepStory(self, dt, input) -- 2376
	if self.room.key == "prologue" then -- 2376
		self:stepPrologue(dt, input) -- 2378
	elseif self.room.key == "street" then -- 2378
		self:stepStreet(dt, input) -- 2380
	elseif self.room.key == "gate" then -- 2380
		self:stepGate(dt, input) -- 2382
	elseif self.room.key == "gatepath" then -- 2382
		self:stepGatePath() -- 2384
	elseif self.room.key == "tower" then -- 2384
		self:stepTower(dt, input) -- 2386
	elseif self.room.key == "museum" then -- 2386
		self:stepMuseum(dt, input) -- 2388
	end -- 2388
end -- 2376
function Play.prototype.canPersistProgress(self) -- 2394
	return not self.isCampaign and self.run.source == "official" -- 2395
end -- 2394
function Play.prototype.wellWindow(self) -- 2399
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2400
end -- 2399
function Play.prototype.nearWell(self) -- 2405
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2406
end -- 2405
function Play.prototype.nearbyPrologueFeature(self) -- 2410
	if self.room.key ~= "prologue" or self.phase ~= "prologue-follow" or self.paused or self.childMode or self.escort.stopped or not self.player.alive or not self.player.onGround or self.player.y >= 20 then -- 2410
		return nil -- 2413
	end -- 2413
	for ____, kind in ipairs({"niche", "well"}) do -- 2415
		local feature = PROLOGUE_FEATURES[kind] -- 2416
		if self.ticks >= self.prologueFeatureUntil[kind] and math.abs(self.player.x - (self.ox + feature.x)) <= feature.reach and inReachDepth(self.player.depth, feature.depth) then -- 2416
			return kind -- 2420
		end -- 2420
	end -- 2420
	return nil -- 2423
end -- 2410
function Play.prototype.pickWell(self) -- 2430
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2430
		return false -- 2432
	end -- 2432
	self.phase = "prologue-well" -- 2434
	self.phaseTick = 0 -- 2435
	self.wellOpen = false -- 2436
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2437
	self:log("旧井拾取") -- 2438
	return true -- 2439
end -- 2430
function Play.prototype.stepPrologue(self, dt, input) -- 2442
	local child = self.partner -- 2443
	if self.museumReturn then -- 2443
		self.museumReturn = false -- 2446
		self.phase = "prologue-wait" -- 2447
		self.phaseTick = 0 -- 2448
		self.player.x = self.ox + 260 -- 2449
		self.player.y = 0 -- 2450
		self.player.depth = 0 -- 2451
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2452
	end -- 2452
	if self.phase == "prologue-wake" then -- 2452
		self.introTick = self.introTick + 1 -- 2456
		if self.introTick == 60 then -- 2456
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2458
		end -- 2458
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2458
			self.phase = "prologue-shadow" -- 2461
			self.introTick = 0 -- 2462
			self:flashSet("门缝里两道影子", 1.2) -- 2463
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2464
		end -- 2464
		return -- 2466
	end -- 2466
	if self.phase == "prologue-shadow" then -- 2466
		self.introTick = self.introTick + 1 -- 2469
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2469
			self.phase = "prologue-escape" -- 2472
			self.introTick = 0 -- 2473
			self.escapeRemaining = self.escapeDuration -- 2474
			self.escapeRetryCount = 0 -- 2475
			self:swapToChild(100) -- 2476
			self:flashSet( -- 2477
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2477
				1.6 -- 2477
			) -- 2477
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2478
		end -- 2478
		return -- 2482
	end -- 2482
	if self.phase == "prologue-escape" then -- 2482
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2485
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2485
			self.phase = "prologue-hide" -- 2488
			self.introTick = 0 -- 2489
			self.player.vx = 0 -- 2490
			self.player.crouch = true -- 2491
			self.player.h = CHILD_CROUCH_H -- 2492
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2493
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2494
			return -- 2498
		end -- 2498
		if self.escapeRemaining <= 0 then -- 2498
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2502
			self.player.x = self.ox + 100 -- 2503
			self.player.y = 0 -- 2504
			self.player.depth = 0 -- 2505
			self.player.vx = 0 -- 2506
			self.player.vy = 0 -- 2507
			self.escapeRemaining = self.escapeDuration -- 2508
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2509
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2510
			return -- 2511
		end -- 2511
		return -- 2513
	end -- 2513
	if self.phase == "prologue-hide" then -- 2513
		self.introTick = self.introTick + 1 -- 2516
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2516
			self.phase = "prologue-wait" -- 2519
			self.phaseTick = 0 -- 2520
			self.introTick = 0 -- 2521
			self:swapToSoldier(260, 300) -- 2522
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2523
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2524
		end -- 2524
		return -- 2526
	end -- 2526
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2529
	if self.phase == "prologue-wait" then -- 2529
		child.crouch = true -- 2531
		child.h = CHILD_CROUCH_H -- 2532
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2532
			self:pickWell() -- 2534
			return -- 2535
		end -- 2535
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2535
			self.archive.museumPhase = "well_reflect" -- 2540
			self.archiveDirty = true -- 2541
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2542
			return -- 2543
		end -- 2543
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2545
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2547
		if near and input.interact.pressed then -- 2547
			self.phase = "prologue-give" -- 2549
			self.phaseTick = 0 -- 2550
			self:flashSet("递出针套", 1) -- 2551
		end -- 2551
		return -- 2553
	end -- 2553
	if self.phase == "prologue-well" then -- 2553
		self.phaseTick = self.phaseTick + 1 -- 2557
		if self.phaseTick == 12 then -- 2557
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2559
		elseif self.phaseTick >= 30 then -- 2559
			self.phase = "prologue-wait" -- 2561
			self.phaseTick = 0 -- 2562
			self.wellTaken = true -- 2563
			self.wellOpen = false -- 2564
			self.run.archive.artifactOwned = true -- 2565
			self.archiveDirty = true -- 2566
			self:emit("artifactFound", { -- 2567
				x = self.ox + self.wellX, -- 2568
				y = 0, -- 2568
				room = "prologue", -- 2568
				once = true, -- 2568
				source = self.run.source -- 2569
			}) -- 2569
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2571
			self:log("井底取到时间穿梭器") -- 2572
		end -- 2572
		return -- 2574
	end -- 2574
	if self.phase == "prologue-give" then -- 2574
		self.phaseTick = self.phaseTick + 1 -- 2577
		if self.phaseTick == 36 then -- 2577
			self:flashSet("针套递过去", 0.9) -- 2579
		elseif self.phaseTick == 108 then -- 2579
			self:flashSet("纸条塞进针套", 1) -- 2581
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2581
			self.phase = "prologue-follow" -- 2583
			self.phaseTick = 0 -- 2584
			child.crouch = false -- 2585
			child.h = CHILD_H -- 2586
			self:flashSet("她跟上了", 1.2) -- 2587
		end -- 2587
		return -- 2589
	end -- 2589
	if input.interact.pressed then -- 2589
		local kind = self:nearbyPrologueFeature() -- 2592
		if kind ~= nil then -- 2592
			local feature = PROLOGUE_FEATURES[kind] -- 2594
			self.prologueFeatureUntil[kind] = self.ticks + feature.duration -- 2595
			self:emit("interactUsed", {kind = kind == "niche" and "yard_pinwheel" or "yard_bucket", x = self.ox + feature.x}) -- 2596
		end -- 2596
	end -- 2596
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2596
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2601
		self:requestRoom(next, "序章跟到门口") -- 2602
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2603
	end -- 2603
end -- 2442
function Play.prototype.stepStreet(self, dt, input) -- 2608
	local p = self.player -- 2609
	local c = self.partner -- 2610
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2610
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2612
		self:requestRoom(next, "两人都到街尾") -- 2613
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2614
	end -- 2614
end -- 2608
function Play.prototype.stepGate(self, dt, input) -- 2619
	local ____temp_95 -- 2620
	if self.room.story == nil then -- 2620
		____temp_95 = nil -- 2620
	else -- 2620
		____temp_95 = self.room.story.gate -- 2620
	end -- 2620
	local g = ____temp_95 -- 2620
	if g == nil then -- 2620
		return -- 2622
	end -- 2622
	local p = self.player -- 2624
	if self.phase == "gate-idle" then -- 2624
		local a = self.partner -- 2627
		local gap = g.waitX - a.x -- 2628
		if math.abs(gap) > 3 then -- 2628
			a.facing = gap > 0 and 1 or -1 -- 2630
			a.vx = a.facing * CHILD_SPEED -- 2631
			local beforeX = a.x -- 2632
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2633
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2633
				a.vy = CHILD_JUMP -- 2635
				a.onGround = false -- 2636
			end -- 2636
			self:fallY(a, dt) -- 2638
		else -- 2638
			a.vx = 0 -- 2640
			a.x = g.waitX -- 2641
		end -- 2641
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2644
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2645
		if self.gateNeedConfirm then -- 2645
			if not input.interact.held then -- 2645
				self.gateRestartArmed = true -- 2650
			end -- 2650
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2650
				self.gateNeedConfirm = false -- 2653
				self.gateRestartArmed = true -- 2654
				self.phase = "gate-hold" -- 2655
				self.gateTick = 0 -- 2656
				self.gateSpawned = 0 -- 2657
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2658
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2659
			end -- 2659
			return -- 2661
		end -- 2661
		if atWinch and atWait then -- 2661
			self.phase = "gate-hold" -- 2664
			self.gateTick = 0 -- 2665
			self.gateSpawned = 0 -- 2666
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2667
		end -- 2667
		return -- 2669
	end -- 2669
	if self.phase == "gate-hold" then -- 2669
		self.gateTick = self.gateTick + 1 -- 2672
		local marks = {0, 540, 900, 1500} -- 2674
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2674
			local idx = self.gateSpawned -- 2676
			local ____self_enemies_96 = self.enemies -- 2676
			____self_enemies_96[#____self_enemies_96 + 1] = { -- 2677
				x = self.ox + 620 + idx * 62, -- 2678
				y = 0, -- 2678
				w = 26, -- 2678
				h = 84, -- 2678
				alive = true, -- 2679
				hitT = 0, -- 2679
				warnT = 0, -- 2679
				fireCd = 90 + idx * 45 -- 2679
			} -- 2679
			self.gateSpawned = self.gateSpawned + 1 -- 2681
			self:flashSet( -- 2682
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2682
				0.9 -- 2682
			) -- 2682
		end -- 2682
		if self.gateTick == 900 then -- 2682
			self:flashSet("棚布落下", 1) -- 2685
		elseif self.gateTick == 2100 then -- 2685
			self:flashSet("门底透进冷光了", 1) -- 2687
		end -- 2687
		if self.gateTick >= g.holdTicks then -- 2687
			self:captureGateBlood() -- 2692
			self.phase = "gate-send" -- 2693
			self.phaseTick = 0 -- 2694
			self.enemies = {} -- 2696
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2697
		end -- 2697
		return -- 2699
	end -- 2699
	if self.phase == "gate-send" then -- 2699
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2702
		if near and input.interact.pressed then -- 2702
			self:commitRoute() -- 2706
			self:swapToChild(g.doorX + 30) -- 2707
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2708
			self.phaseTick = 0 -- 2709
			self.countTick = 0 -- 2710
			self.countArmed = false -- 2712
			self.countPrevMove = input.moveX -- 2713
			self:flashSet("门开了 · 送她出去", 1.8) -- 2714
		end -- 2714
		return -- 2716
	end -- 2716
	if self.phase == "gate-farewell" then -- 2716
		self.phaseTick = self.phaseTick + 1 -- 2719
		self.countPrevMove = input.moveX -- 2720
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2720
			self.phase = "gate-count" -- 2722
			self.phaseTick = 0 -- 2723
			self.countTick = 0 -- 2724
			self.countArmed = false -- 2725
		end -- 2725
		return -- 2727
	end -- 2727
	if self.phase == "gate-count" then -- 2727
		self.countTick = self.countTick + 1 -- 2730
		if self.countTick == 360 then -- 2730
			self:flashSet("门关上", 0.9) -- 2732
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2732
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2734
			if self.storyRoute == "soldier" then -- 2734
				self.phase = "gate-wait" -- 2740
				self.phaseTick = 0 -- 2741
				self.knocks = 1 -- 2742
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2743
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2745
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2746
			else -- 2746
				self:flashSet("数到二十", 2.2) -- 2748
			end -- 2748
		end -- 2748
		local prevMove = self.countPrevMove -- 2753
		self.countPrevMove = input.moveX -- 2754
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2754
			if prevMove <= 0 and input.moveX > 0 then -- 2754
				self.countArmed = true -- 2757
			end -- 2757
			if self.countArmed and input.moveX > 0 then -- 2757
				self.phase = "gate-walk" -- 2760
				self.phaseTick = 0 -- 2761
				self:flashSet("她迈出第一步", 1.4) -- 2762
				self:emit("storyExit", { -- 2763
					route = "child", -- 2763
					via = "walk", -- 2763
					countTick = self.countTick, -- 2763
					hp = self.hp, -- 2763
					maxHp = self.maxHp -- 2763
				}) -- 2763
			end -- 2763
		end -- 2763
		return -- 2766
	end -- 2766
	if self.phase == "gate-wait" then -- 2766
		self.phaseTick = self.phaseTick + 1 -- 2770
		if self.phaseTick == 12 then -- 2770
			self.knocks = 2 -- 2772
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2773
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2774
		end -- 2774
		local held = input.interact.held or self.intentGateReunionHold -- 2776
		if not held then -- 2776
			if self.handTicks > 0 then -- 2776
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2779
			end -- 2779
			self.handTicks = 0 -- 2781
			self.handArmed = true -- 2782
			return -- 2783
		end -- 2783
		if self.handArmed then -- 2783
			self.handTicks = self.handTicks + 1 -- 2786
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2786
				self.intentGateReunionHold = false -- 2788
				self.phase = "gate-hand" -- 2789
				self.phaseTick = 0 -- 2790
				self.handDone = true -- 2791
				self.tied = true -- 2792
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2793
				if not self.lineSaid then -- 2793
					self.lineSaid = true -- 2795
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2796
				end -- 2796
				self:flashSet("我们走吧。", 3) -- 2798
			end -- 2798
		end -- 2798
		return -- 2801
	end -- 2801
	if self.phase == "gate-hand" then -- 2801
		self.phaseTick = self.phaseTick + 1 -- 2805
		if self.phaseTick == 30 then -- 2805
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2807
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2807
			self:emit("storyExit", { -- 2809
				route = "soldier", -- 2809
				via = "hand", -- 2809
				handTicks = self.handTicks, -- 2809
				hp = self.hp, -- 2809
				maxHp = self.maxHp -- 2809
			}) -- 2809
			self:requestRoom("gatepath", "牵手同行") -- 2810
		end -- 2810
		return -- 2812
	end -- 2812
	if self.phase == "gate-walk" then -- 2812
		if self.player.x >= g.exitX then -- 2812
			self:requestRoom("outside", "走出城门") -- 2817
			self:flashSet("出城门 · 城外", 1.4) -- 2818
		end -- 2818
	end -- 2818
end -- 2619
function Play.prototype.captureGateBlood(self) -- 2827
	self.hpAtGate = self.hp -- 2828
	self.maxHpAtGate = self.maxHp -- 2829
end -- 2827
function Play.prototype.commitRoute(self) -- 2836
	if self.storySettled then -- 2836
		return -- 2838
	end -- 2838
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2840
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2841
	self.hpAtGate = hp -- 2842
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2843
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2844
	self.storySettled = true -- 2845
	self.sessionDirty = true -- 2846
	self:emit("storyRouteLocked", { -- 2847
		route = self.storyRoute, -- 2848
		hp = self.hp, -- 2848
		maxHp = self.maxHp, -- 2848
		hpAtGate = self.hpAtGate, -- 2849
		maxHpAtGate = self.maxHpAtGate -- 2849
	}) -- 2849
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2851
end -- 2836
function Play.prototype.syncStory(self) -- 2855
	local s = self.run.story -- 2856
	if s == nil then -- 2856
		return -- 2858
	end -- 2858
	s.hp = self.hp -- 2860
	s.maxHp = self.maxHp -- 2861
	s.route = self.storyRoute -- 2862
	s.settled = self.storySettled -- 2863
	s.hpAtGate = self.hpAtGate -- 2864
	s.maxHpAtGate = self.maxHpAtGate -- 2865
	s.handDone = self.handDone -- 2866
	s.lineSaid = self.lineSaid -- 2867
	s.tied = self.tied -- 2868
	s.carry = self.carryOn -- 2869
	s.museumReturn = self.museumReturn -- 2870
	s.escortDone = self.escortDone -- 2871
	s.craftedWeapon = self.run.story.craftedWeapon -- 2872
	s.equippedWeapon = self.equippedWeapon -- 2873
	s.ending = self.run.story.ending -- 2874
	if self.room.key == "gate" then -- 2874
		s.phase = self.phase -- 2876
		s.countTick = self.countTick -- 2877
		s.phaseTick = self.phaseTick -- 2878
		s.handTicks = self.handTicks -- 2879
	end -- 2879
	if self.room.key == "prologue" then -- 2879
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2879
			s.phase = self.phase -- 2884
			s.phaseTick = self.phaseTick -- 2885
		end -- 2885
	end -- 2885
	if self.room.key == "tower" then -- 2885
		if self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2885
			s.phase = self.phase -- 2891
			s.phaseTick = self.phaseTick -- 2892
		end -- 2892
	end -- 2892
end -- 2855
function Play.prototype.stepGatePath(self) -- 2898
	local ____temp_97 -- 2899
	if self.room.story == nil then -- 2899
		____temp_97 = nil -- 2899
	else -- 2899
		____temp_97 = self.room.story.gatepath -- 2899
	end -- 2899
	local gp = ____temp_97 -- 2899
	if self.phase == "gatepath-start" then -- 2899
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2899
			self.carryOn = true -- 2902
			self.phase = "gatepath-carry" -- 2903
			self.phaseTick = 0 -- 2904
			self.pathDone = true -- 2905
			self.escortDone = false -- 2906
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2907
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2908
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2909
		end -- 2909
		return -- 2911
	end -- 2911
	if self.phase == "gatepath-carry" then -- 2911
		self.phaseTick = self.phaseTick + 1 -- 2914
		if self.phaseTick == 20 then -- 2914
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2916
		end -- 2916
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2916
			self:requestRoom(gp.next, "背负进首战") -- 2919
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2920
		end -- 2920
	end -- 2920
end -- 2898
function Play.prototype.carryPose(self) -- 2929
	local p = self.player -- 2930
	local a = self.partner -- 2931
	a.alive = true -- 2932
	a.x = p.x - p.facing * 12 -- 2933
	a.y = p.y + 26 -- 2934
	a.depth = p.depth -- 2935
	a.vx = p.vx -- 2936
	a.vy = 0 -- 2937
	a.onGround = true -- 2938
	a.crouch = false -- 2939
	a.h = CHILD_CROUCH_H -- 2940
	a.facing = p.facing -- 2941
end -- 2929
function Play.prototype.stepMuseum(self, dt, input) -- 2949
	self.partner.alive = false -- 2950
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 2951
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 2954
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 2955
	local intentTarget = self.pendingMuseumIntentTarget -- 2956
	self.pendingMuseumIntentTarget = "" -- 2957
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 2958
	if self.phase == "museum-cabinet" then -- 2958
		if atCase and interactHit or intentTarget == "cabinet" then -- 2958
			self.phase = "museum-hall" -- 2961
			self.phaseTick = 0 -- 2962
			if self:canPersistProgress() then -- 2962
				self.archive.museumPhase = "hall_walk" -- 2964
				self.archiveDirty = true -- 2965
			end -- 2965
			self:emit( -- 2967
				"museumStep", -- 2967
				{ -- 2967
					step = "cabinet", -- 2967
					x = self.ox + mu.cabinetX, -- 2967
					persisted = self:canPersistProgress() -- 2967
				} -- 2967
			) -- 2967
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 2968
		end -- 2968
		return -- 2970
	end -- 2970
	if self.phase == "museum-hall" then -- 2970
		if intentTarget == "lamp_direct" and nearLamp then -- 2970
			self:emit( -- 2974
				"museumStep", -- 2974
				{ -- 2974
					step = "hall", -- 2974
					x = self.ox + mu.hallX, -- 2974
					persisted = self:canPersistProgress() -- 2974
				} -- 2974
			) -- 2974
			self.phase = "museum-return" -- 2975
			self.phaseTick = 0 -- 2976
			if self:canPersistProgress() then -- 2976
				self.archive.museumPhase = "return_cabinet" -- 2978
				self.archiveDirty = true -- 2979
			end -- 2979
			self:emit( -- 2981
				"museumStep", -- 2981
				{ -- 2981
					step = "lamp", -- 2981
					x = self.ox + mu.lampX, -- 2981
					persisted = self:canPersistProgress() -- 2981
				} -- 2981
			) -- 2981
			self:flashSet("灯 · 转向西窗", 1.8) -- 2982
			return -- 2983
		end -- 2983
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 2983
			self.phase = "museum-lamp" -- 2986
			self.phaseTick = 0 -- 2987
			if self:canPersistProgress() then -- 2987
				self.archive.museumPhase = "lamp_turn" -- 2989
				self.archiveDirty = true -- 2990
			end -- 2990
			self:emit( -- 2992
				"museumStep", -- 2992
				{ -- 2992
					step = "hall", -- 2992
					x = self.ox + mu.hallX, -- 2992
					persisted = self:canPersistProgress() -- 2992
				} -- 2992
			) -- 2992
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 2993
		end -- 2993
		return -- 2995
	end -- 2995
	if self.phase == "museum-lamp" then -- 2995
		if nearLamp and interactHit then -- 2995
			self.phase = "museum-return" -- 2999
			self.phaseTick = 0 -- 3000
			if self:canPersistProgress() then -- 3000
				self.archive.museumPhase = "return_cabinet" -- 3002
				self.archiveDirty = true -- 3003
			end -- 3003
			self:emit( -- 3005
				"museumStep", -- 3005
				{ -- 3005
					step = "lamp", -- 3005
					x = self.ox + mu.lampX, -- 3005
					persisted = self:canPersistProgress() -- 3005
				} -- 3005
			) -- 3005
			self:flashSet("灯 · 转向西窗", 1.8) -- 3006
		end -- 3006
		return -- 3008
	end -- 3008
	if self.phase == "museum-return" then -- 3008
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3008
			self.phase = "museum-knock" -- 3012
			self.phaseTick = 0 -- 3013
			self:emit( -- 3014
				"museumStep", -- 3014
				{ -- 3014
					step = "knock", -- 3014
					count = 1, -- 3014
					x = self.ox + mu.cabinetX, -- 3014
					persisted = self:canPersistProgress() -- 3014
				} -- 3014
			) -- 3014
			self:flashSet("回柜边 · 第一下", 0.8) -- 3015
		end -- 3015
		return -- 3017
	end -- 3017
	if self.phase == "museum-knock" then -- 3017
		self.phaseTick = self.phaseTick + 1 -- 3020
		if self.phaseTick == 8 then -- 3020
			self:emit( -- 3022
				"museumStep", -- 3022
				{ -- 3022
					step = "knock", -- 3022
					count = 2, -- 3022
					x = self.ox + mu.cabinetX, -- 3022
					persisted = self:canPersistProgress() -- 3022
				} -- 3022
			) -- 3022
			self:flashSet("回柜边 · 第二下", 0.8) -- 3023
		elseif self.phaseTick >= 36 then -- 3023
			self.phase = "museum-done" -- 3025
			self.phaseTick = 0 -- 3026
			if self:canPersistProgress() then -- 3026
				self.archive.museumSeen = true -- 3028
				self.archive.museumPhase = "done" -- 3029
				self.archiveDirty = true -- 3030
			end -- 3030
			self:emit( -- 3032
				"museumDone", -- 3032
				{ -- 3032
					steps = 4, -- 3032
					museumSeen = self.archive.museumSeen, -- 3032
					persisted = self:canPersistProgress() -- 3032
				} -- 3032
			) -- 3032
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3033
			self:log("博物馆 · 回柜边") -- 3034
		end -- 3034
		return -- 3036
	end -- 3036
	if interactHit then -- 3036
		self.museumReturn = true -- 3039
		self:requestRoom("prologue", "回柜边") -- 3040
	end -- 3040
end -- 2949
function Play.prototype.openTowerDoor(self) -- 3044
	self.towerDoorOpen = true -- 3045
	do -- 3045
		local i = 0 -- 3046
		while i < #self.boxes do -- 3046
			if self.boxes[i + 1].id == "tower_door" then -- 3046
				self.boxes[i + 1].hidden = true -- 3048
			end -- 3048
			i = i + 1 -- 3046
		end -- 3046
	end -- 3046
	self.run.story.segments.tower_door = true -- 3051
end -- 3044
function Play.prototype.stepTower(self, dt, input) -- 3054
	local ____temp_98 -- 3055
	if self.room.story == nil then -- 3055
		____temp_98 = nil -- 3055
	else -- 3055
		____temp_98 = self.room.story.tower -- 3055
	end -- 3055
	local t = ____temp_98 -- 3055
	if t == nil then -- 3055
		return -- 3057
	end -- 3057
	if self.storyRoute == "soldier" and self.partner.alive then -- 3057
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3061
		local gap = targetX - self.partner.x -- 3062
		if math.abs(gap) > 2 then -- 3062
			local dir = gap > 0 and 1 or -1 -- 3064
			local stepDist = math.min( -- 3065
				math.abs(gap), -- 3065
				SOLDIER_SPEED * dt -- 3065
			) -- 3065
			self.partner.facing = dir -- 3066
			self.partner.vx = dir * SOLDIER_SPEED -- 3067
			local ____self_partner_99, ____x_100 = self.partner, "x" -- 3067
			____self_partner_99[____x_100] = ____self_partner_99[____x_100] + dir * stepDist -- 3068
		else -- 3068
			self.partner.vx = 0 -- 3070
			self.partner.facing = 1 -- 3071
		end -- 3071
	end -- 3071
	if self.phase == "tower-wait" then -- 3071
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3075
		if near and input.interact.pressed then -- 3075
			self.phase = "tower-knock" -- 3077
			self.phaseTick = 0 -- 3078
			self.knocks = 1 -- 3079
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3080
			self:flashSet("叩两下 · 第一声", 0.6) -- 3081
		end -- 3081
		return -- 3083
	end -- 3083
	if self.phase == "tower-knock" then -- 3083
		self.phaseTick = self.phaseTick + 1 -- 3086
		if self.phaseTick == 12 then -- 3086
			self.knocks = 2 -- 3088
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3089
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3090
		elseif self.phaseTick >= t.knockTicks then -- 3090
			self:openTowerDoor() -- 3092
			self.phase = "tower-enter" -- 3093
			self.phaseTick = 0 -- 3094
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3095
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3096
		end -- 3096
		return -- 3098
	end -- 3098
	if self.phase == "tower-enter" then -- 3098
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3098
			self.phase = "tower-desk" -- 3102
			self.phaseTick = 0 -- 3103
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3104
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3105
		end -- 3105
		return -- 3107
	end -- 3107
	if self.phase == "tower-desk" then -- 3107
		local deskX = self.ox + 605 -- 3110
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3111
		if not near or not input.interact.held then -- 3111
			self.deskHold = 0 -- 3113
			return -- 3114
		end -- 3114
		self.deskHold = self.deskHold + 1 -- 3116
		if self.deskHold == 12 then -- 3116
			self:flashSet("针套 · 放在桌上", 1) -- 3118
		elseif self.deskHold == 24 then -- 3118
			self:flashSet("指南针 · 压住纸条", 1) -- 3120
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3120
			self.towerHanded = true -- 3122
			self.deskHold = 0 -- 3123
			self.run.story.segments.tower_handover = true -- 3124
			self.phase = "tower-given" -- 3125
			self.phaseTick = 0 -- 3126
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3127
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3132
		end -- 3132
		return -- 3134
	end -- 3134
	if self.phase == "tower-given" then -- 3134
		local soldier = self.storyRoute == "soldier" -- 3139
		self.phaseTick = self.phaseTick + 1 -- 3140
		if self.phaseTick == 60 then -- 3140
			self.endingLines = soldier and ({"小满", "周戍"}) or ({"小满", ""}) -- 3142
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3143
		elseif self.phaseTick == 120 then -- 3143
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3145
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3145
			self.phase = "tower-end" -- 3147
			self.phaseTick = 0 -- 3148
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3149
			if not self.run.finished then -- 3149
				self.run.finished = true -- 3151
				local ending = soldier and "reunion" or "lamp" -- 3152
				self.run.story.ending = ending -- 3153
				local ____soldier_101 -- 3156
				if soldier then -- 3156
					____soldier_101 = self.run.story.segments.escort5 == true -- 3157
				else -- 3157
					____soldier_101 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3158
				end -- 3158
				local played = ____soldier_101 -- 3156
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3159
				if official then -- 3159
					if soldier then -- 3159
						self.run.archive.soldierCleared = true -- 3163
					else -- 3163
						self.run.archive.childCleared = true -- 3165
					end -- 3165
					self.archiveDirty = true -- 3167
				end -- 3167
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3169
				self:emit("endingReached", { -- 3170
					route = soldier and "soldier" or "child", -- 3171
					ending = ending, -- 3172
					official = official, -- 3173
					source = self.run.source, -- 3174
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3175
					childCleared = self.run.archive.childCleared, -- 3176
					soldierCleared = self.run.archive.soldierCleared, -- 3177
					artifactOwned = self.run.archive.artifactOwned, -- 3178
					equipped = self.equippedWeapon -- 3179
				}) -- 3179
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3181
			end -- 3181
		end -- 3181
		return -- 3184
	end -- 3184
	self.phaseTick = self.phaseTick + 1 -- 3186
	local held = input.interact.held or input.retry.held -- 3187
	if self.towerEndMustRelease then -- 3187
		if not held then -- 3187
			self.towerEndMustRelease = false -- 3190
		end -- 3190
		return -- 3192
	end -- 3192
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3194
	if self.phaseTick < waitTicks then -- 3194
		if input.interact.pressed or input.retry.pressed then -- 3194
			self.towerEndMustRelease = held -- 3197
		end -- 3197
		return -- 3199
	end -- 3199
	if input.interact.pressed or input.retry.pressed then -- 3199
		self.restartStory = true -- 3203
		self:requestRoom("prologue", "片尾再玩") -- 3204
		self:flashSet("回到序章", 1.4) -- 3205
	end -- 3205
end -- 3054
function Play.prototype.stepChase(self, dt, input) -- 3210
	if self.caughtT > 0 then -- 3210
		self.caughtT = self.caughtT - dt -- 3212
		if self.caughtT <= 0 then -- 3212
			self:recoverFromCaught() -- 3214
		end -- 3214
		return -- 3216
	end -- 3216
	if self.room.key == "village" then -- 3216
		self:stepScavChase() -- 3219
	elseif self.room.key == "forest" then -- 3219
		self:stepForestRoute() -- 3221
		self:stepDog(dt) -- 3222
		if self.player.x >= self.ox + 1450 then -- 3222
			self:requestRoom("tower", "到林缘北塔") -- 3225
			self:flashSet("林缘 · 北塔", 1.4) -- 3226
		end -- 3226
	end -- 3226
end -- 3210
function Play.prototype.stepScavChase(self) -- 3232
	local s = self.room.scavenger -- 3233
	if s == nil then -- 3233
		return -- 3235
	end -- 3235
	local p = self.player -- 3237
	if self.passed and p.x > self.ox + 440 then -- 3237
		if self.scavChase then -- 3237
			self.scavChase = false -- 3241
			self.scavState = "back" -- 3242
			self.scavT = 0 -- 3243
		end -- 3243
		return -- 3245
	end -- 3245
	local dx = p.x - self.scavX -- 3247
	local dist = math.abs(dx) -- 3248
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3249
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3250
	if not self.scavChase then -- 3250
		if visible then -- 3250
			self.scavSee = self.scavSee + 1 -- 3253
			if self.scavSee >= 24 then -- 3253
				self.scavChase = true -- 3255
				self.scavState = "chase" -- 3256
				self.scavTargetX = p.x -- 3257
				self:flashSet("他看见你了", 1.2) -- 3258
			end -- 3258
		else -- 3258
			self.scavSee = 0 -- 3261
		end -- 3261
		return -- 3263
	end -- 3263
	if hidden then -- 3263
		self.scavSee = 0 -- 3267
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3268
		self.scavT = self.scavT - 1 -- 3269
		if self.scavT <= 0 then -- 3269
			self.scavChase = false -- 3271
			self.scavState = "patrol" -- 3272
			self:flashSet("他失去了目标", 1) -- 3273
		end -- 3273
		return -- 3275
	end -- 3275
	local dir = p.x > self.scavX and 1 or -1 -- 3278
	self.scavX = self.scavX + dir * 96 / 60 -- 3279
	if math.abs(p.x - self.scavX) < 18 and math.abs(p.y - s.y) < 40 then -- 3279
		self:caught() -- 3281
		return -- 3282
	end -- 3282
end -- 3232
function Play.prototype.stepDog(self, dt) -- 3287
	local ____temp_102 -- 3288
	if self.room.story == nil then -- 3288
		____temp_102 = nil -- 3288
	else -- 3288
		____temp_102 = self.room.story.dog -- 3288
	end -- 3288
	local dog = ____temp_102 -- 3288
	if dog == nil then -- 3288
		return -- 3290
	end -- 3290
	local p = self.player -- 3292
	local ox = self.ox -- 3293
	local dist = math.abs(p.x - self.dogX) -- 3294
	local inBurrowCover = p.crouch and p.x >= ox + 300 and p.x <= ox + 460 -- 3295
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3296
	local sheltered = inBurrowCover or inBrushCover -- 3300
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3301
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3302
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3303
	if self.dogState == "patrol" then -- 3303
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3305
		if self.dogX < dog.x0 then -- 3305
			self.dogX = dog.x0 -- 3307
			self.dogDir = 1 -- 3308
		elseif self.dogX > dog.x1 then -- 3308
			self.dogX = dog.x1 -- 3310
			self.dogDir = -1 -- 3311
		end -- 3311
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3313
		local twigOffsets = {235, 455, 865, 1115} -- 3314
		local nearTwig = false -- 3315
		local ti = 0 -- 3316
		do -- 3316
			ti = 0 -- 3317
			while ti < #twigOffsets do -- 3317
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3317
					nearTwig = true -- 3319
					break -- 3320
				end -- 3320
				ti = ti + 1 -- 3317
			end -- 3317
		end -- 3317
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3323
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3323
			self.dogState = "ear" -- 3325
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3326
			self.dogTargetX = p.x -- 3327
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3328
		end -- 3328
		return -- 3330
	end -- 3330
	if self.dogState == "ear" then -- 3330
		if sheltered then -- 3330
			self.dogState = "sniff" -- 3334
			self.dogT = 45 -- 3335
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3336
			return -- 3337
		end -- 3337
		self.dogT = self.dogT - 1 -- 3339
		if self.dogT <= 0 then -- 3339
			self.dogState = "chase" -- 3341
			self.dogTargetX = p.x -- 3342
			self:flashSet("狗追来了", 1.4) -- 3343
		end -- 3343
		return -- 3345
	end -- 3345
	if self.dogState == "chase" then -- 3345
		local dir = p.x > self.dogX and 1 or -1 -- 3348
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3349
		if not sheltered and math.abs(p.x - self.dogX) < 18 and math.abs(p.y) < 40 then -- 3349
			self:caught() -- 3351
			self.dogState = "sniff" -- 3352
			self.dogT = 60 -- 3353
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3353
			self.dogState = "sniff" -- 3355
			self.dogT = 60 -- 3356
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3357
		end -- 3357
		return -- 3359
	end -- 3359
	if self.dogState == "sniff" then -- 3359
		self.dogT = self.dogT - 1 -- 3362
		if self.dogT <= 0 then -- 3362
			self.dogState = "back" -- 3364
		end -- 3364
		return -- 3366
	end -- 3366
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3369
	self.dogX = self.dogX + dir * dog.speed * dt -- 3370
	if math.abs(self.dogX - dog.x0) < 2 then -- 3370
		self.dogX = dog.x0 -- 3372
		self.dogState = "patrol" -- 3373
	end -- 3373
end -- 3287
function Play.prototype.stepForestRoute(self) -- 3378
	local p = self.player -- 3379
	local ox = self.ox -- 3380
	if self.forestPath == "" then -- 3380
		if p.crouch and p.x >= ox + 300 and p.x <= ox + 380 then -- 3380
			self.forestPath = "burrow" -- 3383
			self.run.story.segments.forest_burrow = true -- 3384
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3385
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3386
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3386
			self.forestPath = "ditch" -- 3388
			self.run.story.segments.forest_ditch = true -- 3389
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3390
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3391
		end -- 3391
	end -- 3391
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3391
		self.waterSeen = true -- 3395
		self.run.story.segments.water_lantern = true -- 3396
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3397
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3398
	end -- 3398
end -- 3378
function Play.prototype.caught(self) -- 3402
	self.caughtT = 1 -- 3403
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3404
end -- 3402
function Play.prototype.recoverFromCaught(self) -- 3408
	local p = self.player -- 3409
	p.x = self.ox + 140 -- 3410
	p.y = 0 -- 3411
	p.vy = 0 -- 3412
	p.vx = 0 -- 3413
	p.onGround = true -- 3414
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3414
		self.scavX = self.room.scavenger.x0 -- 3416
		self.scavState = "patrol" -- 3417
		self.scavSee = 0 -- 3418
		self.scavChase = false -- 3419
		self.scavT = 0 -- 3420
	end -- 3420
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3420
		self.dogX = self.room.story.dog.x0 -- 3423
		self.dogState = "patrol" -- 3424
		self.dogT = 0 -- 3425
	end -- 3425
	self.cam.x = p.x -- 3427
	self.cam.y = p.y + CAM_LOOK_UP -- 3428
	self:flashSet("回到安全点", 1.2) -- 3429
end -- 3408
function Play.prototype.updateGate(self) -- 3433
	if self.room.key ~= "checkpoint" then -- 3433
		self.gateOpen = false -- 3435
		return -- 3436
	end -- 3436
	local function inZone(x) -- 3438
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3438
	end -- 3438
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3439
end -- 3433
function Play.prototype.addItem(self, kind) -- 3445
	local inv = self.run.inventory -- 3446
	if kind == "shield" then -- 3446
		if inv.shield >= TOOL_CAP then -- 3446
			return false -- 3449
		end -- 3449
		inv.shield = inv.shield + 1 -- 3451
		return true -- 3452
	end -- 3452
	if kind == "wedge" then -- 3452
		if inv.wedge >= CONSUMABLE_CAP then -- 3452
			return false -- 3456
		end -- 3456
		inv.wedge = inv.wedge + 1 -- 3458
		return true -- 3459
	end -- 3459
	if kind == "ammo" then -- 3459
		if inv.ammo >= CONSUMABLE_CAP then -- 3459
			return false -- 3463
		end -- 3463
		inv.ammo = inv.ammo + 1 -- 3465
		return true -- 3466
	end -- 3466
	if kind == "scrap" then -- 3466
		inv.scrap = inv.scrap + 1 -- 3470
		return true -- 3471
	end -- 3471
	if kind == "wood" then -- 3471
		inv.wood = inv.wood + 1 -- 3474
		return true -- 3475
	end -- 3475
	if kind == "bell" then -- 3475
		inv.bell = inv.bell + 1 -- 3478
		return true -- 3479
	end -- 3479
	if kind == "pass" then -- 3479
		inv.pass = inv.pass + 1 -- 3482
		return true -- 3483
	end -- 3483
	if kind == "quickbelt" then -- 3483
		inv.quickbelt = inv.quickbelt + 1 -- 3486
		return true -- 3487
	end -- 3487
	return false -- 3489
end -- 3445
function Play.prototype.findBox(self, id) -- 3492
	local i = 0 -- 3493
	do -- 3493
		i = 0 -- 3494
		while i < #self.boxes do -- 3494
			if self.boxes[i + 1].id == id then -- 3494
				return self.boxes[i + 1] -- 3496
			end -- 3496
			i = i + 1 -- 3494
		end -- 3494
	end -- 3494
	return nil -- 3499
end -- 3492
function Play.prototype.findWedgeTarget(self) -- 3503
	local best = nil -- 3504
	local bestD = 0 -- 3505
	local i = 0 -- 3506
	do -- 3506
		i = 0 -- 3507
		while i < #self.boxes do -- 3507
			do -- 3507
				local b = self.boxes[i + 1] -- 3508
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3508
					goto __continue536 -- 3510
				end -- 3510
				if not self:nearBox(b, 26) then -- 3510
					goto __continue536 -- 3513
				end -- 3513
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3515
				if best == nil or d < bestD then -- 3515
					best = b -- 3517
					bestD = d -- 3518
				end -- 3518
			end -- 3518
			::__continue536:: -- 3518
			i = i + 1 -- 3507
		end -- 3507
	end -- 3507
	return best -- 3521
end -- 3503
function Play.prototype.stepCraft(self, input) -- 3529
	local inv = self.run.inventory -- 3530
	local required = math.max( -- 3531
		6, -- 3531
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3531
	) -- 3531
	if self.craftT > 0 then -- 3531
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3531
			self.craftT = 0 -- 3535
			self:flashSet("制作中断", 0.8) -- 3536
			return true -- 3537
		end -- 3537
		self.craftT = self.craftT + 1 -- 3539
		if self.craftT >= required then -- 3539
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3539
				inv.scrap = inv.scrap - 1 -- 3542
				inv.wedge = inv.wedge + 1 -- 3543
				self:flashSet("制得木楔", 1.2) -- 3544
				self:log("制木楔") -- 3545
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3546
			end -- 3546
			self.craftT = 0 -- 3548
		end -- 3548
		return true -- 3550
	end -- 3550
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:findInteract() == nil then -- 3550
		self.craftT = 1 -- 3553
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3554
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3555
		return true -- 3556
	end -- 3556
	return false -- 3558
end -- 3529
function Play.prototype.nearBox(self, b, reach) -- 3561
	local p = self.player -- 3562
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3563
end -- 3561
function Play.prototype.findInteract(self) -- 3569
	local p = self.player -- 3570
	local best = nil -- 3571
	local bestD = 1000000000 -- 3572
	local i = 0 -- 3573
	do -- 3573
		i = 0 -- 3574
		while i < #self.boxes do -- 3574
			do -- 3574
				local b = self.boxes[i + 1] -- 3575
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3575
					goto __continue549 -- 3577
				end -- 3577
				if not self:nearBox(b, b.interact.reach or 27) then -- 3577
					goto __continue549 -- 3580
				end -- 3580
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3582
				if d < bestD then -- 3582
					bestD = d -- 3584
					best = b -- 3585
				end -- 3585
			end -- 3585
			::__continue549:: -- 3585
			i = i + 1 -- 3574
		end -- 3574
	end -- 3574
	return best -- 3588
end -- 3569
function Play.prototype.stepCampaign(self, dt, input) -- 3592
	local wr = self.room -- 3593
	local p = self.player -- 3594
	if self.drygoodsBoardDropTick ~= nil then -- 3594
		local cover = __TS__ArrayFind( -- 3596
			self.boxes, -- 3596
			function(____, b) return b.id == "s2_board_cover" end -- 3596
		) -- 3596
		if cover ~= nil then -- 3596
			self:alignDrygoodsBoardCover(cover) -- 3597
		end -- 3597
		if self.ticks - self.drygoodsBoardDropTick >= DRYGOODS_WINDOW.dropTicks then -- 3597
			self.drygoodsBoardDropTick = nil -- 3599
			self.run.joined = true -- 3600
			self:flashSet("窗板落稳 · 小满跟上", 1.4) -- 3601
			self:emit("interactUsed", {kind = "open_board", x = self.ox + DRYGOODS_WINDOW.x}) -- 3602
		end -- 3602
	end -- 3602
	if self.reloadT > 0 then -- 3602
		self.reloadT = self.reloadT - 1 -- 3606
	end -- 3606
	if self.bracedShield ~= nil then -- 3606
		self.bracedShield.x = p.x + p.facing * 26 -- 3610
		self.bracedShield.y = p.y -- 3611
		local shBox = __TS__ArrayFind( -- 3612
			self.boxes, -- 3612
			function(____, b) return b.id == "braced_shield" end -- 3612
		) -- 3612
		if shBox ~= nil then -- 3612
			shBox.x0 = self.bracedShield.x - 15 -- 3614
			shBox.x1 = self.bracedShield.x + 15 -- 3615
			shBox.y0 = self.bracedShield.y -- 3616
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3617
		end -- 3617
	end -- 3617
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3617
		self.run.route = "drygoods" -- 3623
		self.run.joined = false -- 3624
		self:flashSet("转布行线 · 小满到窗板后等", 1.3) -- 3625
		self:log("转布行线") -- 3626
	end -- 3626
	if wr.key == "escort3" then -- 3626
		local nearBench = p.x >= wr.minX + 472 and p.x <= wr.minX + 710 and p.y < 60 -- 3631
		if nearBench and input.interact.pressed then -- 3631
			self:openCraftBench() -- 3633
			return -- 3634
		end -- 3634
		local ____temp_105 = self.storyRoute == "soldier" -- 3636
		if ____temp_105 then -- 3636
			local ____opt_103 = self.run.story.talents -- 3636
			____temp_105 = (____opt_103 and ____opt_103.deferred) == true -- 3636
		end -- 3636
		if ____temp_105 and p.x >= wr.minX + 940 then -- 3636
			self:triggerDeferredEscort3Draft() -- 3637
		end -- 3637
	end -- 3637
	local i = 0 -- 3641
	do -- 3641
		i = 0 -- 3642
		while i < #self.pickups do -- 3642
			do -- 3642
				local pk = self.pickups[i + 1] -- 3643
				if self.run.taken[pk.id] == true then -- 3643
					goto __continue567 -- 3645
				end -- 3645
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3647
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3648
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3648
					if not self:addItem(pk.kind) then -- 3648
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3652
						self:log("满包拒绝 " .. pk.kind) -- 3653
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3654
						goto __continue567 -- 3655
					end -- 3655
					self.run.taken[pk.id] = true -- 3657
					self:flashSet("拾取 " .. pk.label, 1) -- 3658
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3659
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3660
				end -- 3660
			end -- 3660
			::__continue567:: -- 3660
			i = i + 1 -- 3642
		end -- 3642
	end -- 3642
	self.calmConsumed = false -- 3664
	local ____temp_111 = self.partner.alive and self.run.joined -- 3665
	if ____temp_111 then -- 3665
		local ____opt_106 = self.room.campaign -- 3665
		local ____temp_110 = (____opt_106 and ____opt_106.chapter) == "S" -- 3666
		if not ____temp_110 then -- 3666
			local ____opt_108 = self.room.campaign -- 3666
			____temp_110 = (____opt_108 and ____opt_108.chapter) == "C" -- 3666
		end -- 3666
		____temp_111 = ____temp_110 -- 3665
	end -- 3665
	if ____temp_111 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3665
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3668
		local hadK1 = self.escort.knock1 -- 3669
		local hadK2 = self.escort.knock2 -- 3670
		self.calmConsumed = self.escort:update( -- 3671
			input, -- 3671
			p.x, -- 3671
			p.facing, -- 3671
			self.partner.x, -- 3671
			dist -- 3671
		) -- 3671
		if not hadK1 and self.escort.knock1 then -- 3671
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3673
		end -- 3673
		if not hadK2 and self.escort.knock2 then -- 3673
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3676
		end -- 3676
		self.partner.crouch = self.escort.crouchPose -- 3678
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3679
	end -- 3679
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3679
		self:campaignInteract() -- 3682
	end -- 3682
	self:stepCampaignCart(dt, input) -- 3684
	self:stepCampaignGoal() -- 3685
	self:campaignCheckpoint() -- 3686
end -- 3592
function Play.prototype.campaignCheckpoint(self) -- 3690
	local i = 0 -- 3691
	do -- 3691
		i = 0 -- 3692
		while i < #self.room.marks do -- 3692
			do -- 3692
				local m = self.room.marks[i + 1] -- 3693
				if m.kind ~= 0 then -- 3693
					goto __continue577 -- 3695
				end -- 3695
				local dx = self.player.x - m.x -- 3697
				local dy = self.player.y - m.y -- 3698
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3698
					self.checkpoint = m.x -- 3700
					self:captureCheckpoint(m.x) -- 3701
					self:flashSet("检查点", 1) -- 3702
				end -- 3702
			end -- 3702
			::__continue577:: -- 3702
			i = i + 1 -- 3692
		end -- 3692
	end -- 3692
end -- 3690
function Play.prototype.campaignInteract(self) -- 3708
	local b = self:findInteract() -- 3709
	if b ~= nil then -- 3709
		self:useInteract(b) -- 3711
		return -- 3712
	end -- 3712
	local inv = self.run.inventory -- 3714
	if inv.wedge > 0 then -- 3714
		local w = self:findWedgeTarget() -- 3716
		if w ~= nil then -- 3716
			local ____opt_112 = w.breakable -- 3716
			local extraHp = (____opt_112 and ____opt_112.wedgeHp or 1) + self:talentRank("salvage") -- 3718
			if w.breakable ~= nil then -- 3718
				local ____w_breakable_114, ____hp_115 = w.breakable, "hp" -- 3718
				____w_breakable_114[____hp_115] = ____w_breakable_114[____hp_115] + extraHp -- 3720
			end -- 3720
			inv.wedge = inv.wedge - 1 -- 3722
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3723
			self:flashSet( -- 3725
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3725
				1.2 -- 3725
			) -- 3725
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3726
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3727
			return -- 3728
		end -- 3728
		if self:isEscortRoom() then -- 3728
			local p = self.player -- 3731
			local wx = math.max( -- 3732
				self.room.minX + 64, -- 3732
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3732
			) -- 3732
			local hp = 1 + self:talentRank("salvage") -- 3733
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3734
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3735
			local ____self_boxes_121 = self.boxes -- 3736
			local ____temp_117 = wx - 12 -- 3737
			local ____temp_118 = wx + 12 -- 3738
			local ____p_y_119 = p.y -- 3739
			local ____temp_120 = p.y + 48 -- 3740
			local ____temp_116 -- 3741
			if self.room.depth == nil then -- 3741
				____temp_116 = nil -- 3741
			else -- 3741
				____temp_116 = propFootprint(self.room.depth, {min = p.depth - 20, max = p.depth + 20}) -- 3742
			end -- 3742
			____self_boxes_121[#____self_boxes_121 + 1] = { -- 3736
				x0 = ____temp_117, -- 3737
				x1 = ____temp_118, -- 3738
				y0 = ____p_y_119, -- 3739
				y1 = ____temp_120, -- 3740
				depth = ____temp_116, -- 3741
				label = "立起的木楔掩体", -- 3743
				id = wid, -- 3744
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3745
			} -- 3745
			inv.wedge = inv.wedge - 1 -- 3747
			self:flashSet( -- 3748
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3748
				1.2 -- 3748
			) -- 3748
			self:log("立木楔掩体") -- 3749
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3750
			return -- 3751
		end -- 3751
	end -- 3751
	if inv.ammo > 0 and self.reloadT > 0 then -- 3751
		self.reloadT = 0 -- 3756
		self:closeReloadPuzzle() -- 3757
		inv.ammo = inv.ammo - 1 -- 3758
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3759
		self:log("用备用弹包") -- 3760
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3761
		return -- 3762
	end -- 3762
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3764
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3764
		local p = self.player -- 3768
		local shHp = 1 + self:talentRank("salvage") -- 3769
		self.bracedShield = { -- 3770
			x = p.x + p.facing * 26, -- 3770
			y = p.y, -- 3770
			w = 30, -- 3770
			h = 64, -- 3770
			hp = shHp -- 3770
		} -- 3770
		local ____self_boxes_122 = self.boxes -- 3770
		____self_boxes_122[#____self_boxes_122 + 1] = { -- 3771
			x0 = self.bracedShield.x - 15, -- 3772
			x1 = self.bracedShield.x + 15, -- 3772
			y0 = p.y, -- 3773
			y1 = p.y + 64, -- 3773
			depth = {min = -46, max = 46}, -- 3773
			label = "架起的残盾", -- 3773
			id = "braced_shield", -- 3773
			soft = true -- 3774
		} -- 3774
		inv.shield = inv.shield - 1 -- 3776
		self:flashSet( -- 3777
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3777
			1.2 -- 3777
		) -- 3777
		self:log("架残盾") -- 3778
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3779
		return -- 3780
	end -- 3780
	if inv.pass > 0 and self.run.joined == false then -- 3780
		inv.pass = inv.pass - 1 -- 3783
		self.run.joined = true -- 3784
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3785
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3786
		return -- 3787
	end -- 3787
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3789
end -- 3708
function Play.prototype.drygoodsBoardLift(self) -- 3793
	local ____opt_123 = self.run.props.s2_board -- 3793
	if (____opt_123 and ____opt_123.broken) ~= true then -- 3793
		return DRYGOODS_WINDOW.lift -- 3794
	end -- 3794
	if self.drygoodsBoardDropTick == nil then -- 3794
		return 0 -- 3795
	end -- 3795
	local u = math.min(1, (self.ticks - self.drygoodsBoardDropTick) / DRYGOODS_WINDOW.dropTicks) -- 3796
	return DRYGOODS_WINDOW.lift * (1 - u * u) -- 3797
end -- 3793
function Play.prototype.canLowerDrygoodsBoard(self) -- 3800
	local ____temp_129 = self.room.key == "s2-drygoods" and not self.paused and not self.reloadOpen and self.player.alive and not self.escort.stopped -- 3801
	if ____temp_129 then -- 3801
		local ____opt_127 = self:findInteract() -- 3801
		local ____opt_125 = ____opt_127 and ____opt_127.interact -- 3801
		____temp_129 = (____opt_125 and ____opt_125.kind) == "open_board" -- 3801
	end -- 3801
	return ____temp_129 -- 3801
end -- 3800
function Play.prototype.nearbyCampaignMechanism(self) -- 3806
	if not self.isCampaign or self.paused or not self.player.alive or self.escort.stopped or self.reloadOpen or self.craftBench.active then -- 3806
		return nil -- 3808
	end -- 3808
	return self:findInteract() -- 3809
end -- 3806
function Play.prototype.alignDrygoodsBoardCover(self, cover) -- 3812
	cover.y0 = DRYGOODS_WINDOW.sill + self:drygoodsBoardLift() -- 3813
	cover.y1 = cover.y0 + DRYGOODS_WINDOW.height -- 3814
end -- 3812
function Play.prototype.useInteract(self, b) -- 3817
	local kind = b.interact == nil and "" or b.interact.kind -- 3818
	local wr = self.room -- 3819
	if kind == "open_board" then -- 3819
		b.broken = true -- 3821
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3822
		self.drygoodsBoardDropTick = self.ticks -- 3823
		for ____, cover in ipairs(self.boxes) do -- 3824
			if cover.id == "s2_board_cover" then -- 3824
				cover.broken = false -- 3826
				cover.hidden = false -- 3827
				self:alignDrygoodsBoardCover(cover) -- 3828
			end -- 3828
		end -- 3828
		self.run.props.s2_board_cover = {broken = false, hp = 0, wedge = false, revealed = true} -- 3831
		self:log("放下窗板") -- 3832
		return -- 3833
	end -- 3833
	if kind == "lower_curtain" then -- 3833
		for ____, curtain in ipairs(self.boxes) do -- 3836
			if curtain.id == "c2_curtain" then -- 3836
				curtain.broken = false -- 3838
				curtain.hidden = false -- 3839
			end -- 3839
		end -- 3839
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3842
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3843
		self:log("放下木帘") -- 3844
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3845
		return -- 3846
	end -- 3846
	if kind == "raise_latch" then -- 3846
		if wr.key == "c2-granary" and not self.cartDocked then -- 3846
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3850
			return -- 3851
		end -- 3851
		b.broken = true -- 3853
		self.objectiveDone = true -- 3854
		if wr.key == "c1-yard" then -- 3854
			self.run.c1Latch = true -- 3857
			self.run.joined = true -- 3858
			for ____, door in ipairs(self.boxes) do -- 3859
				if door.id == "c1_door" then -- 3859
					door.broken = true -- 3861
				end -- 3861
			end -- 3861
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3864
		else -- 3864
			self.run.c2Latch = true -- 3866
			self.run.joined = true -- 3867
		end -- 3867
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3869
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3870
		self:log("抬闩") -- 3871
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3872
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3873
	end -- 3873
end -- 3817
function Play.prototype.stepCampaignCart(self, dt, input) -- 3878
	local wr = self.room -- 3879
	local c = wr.cart -- 3880
	if c.bodyW <= 0 then -- 3880
		return -- 3882
	end -- 3882
	local p = self.player -- 3884
	local handleX = self.cartAxle + c.handleOffset -- 3885
	if not self.gripping then -- 3885
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3885
			self.gripping = true -- 3889
			self:flashSet("握住车柄 · A/D 推", 1) -- 3890
		end -- 3890
		return -- 3892
	end -- 3892
	if input.interact.pressed then -- 3892
		self.gripping = false -- 3895
		self:flashSet("松手", 0.5) -- 3896
		return -- 3897
	end -- 3897
	if not self.cartDocked then -- 3897
		if input.moveX ~= 0 and not self:stuckCart() then -- 3897
			self.cartAxle = math.max( -- 3901
				c.startX, -- 3901
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3901
			) -- 3901
		end -- 3901
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3901
			self.cartExposed = true -- 3906
			local gun = nil -- 3907
			local gi = 0 -- 3908
			do -- 3908
				gi = 0 -- 3909
				while gi < #self.enemies do -- 3909
					local e = self.enemies[gi + 1] -- 3910
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3910
						gun = e -- 3912
						break -- 3913
					end -- 3913
					gi = gi + 1 -- 3909
				end -- 3909
			end -- 3909
			if gun ~= nil then -- 3909
				self:campaignEnemyFire(gun) -- 3917
			end -- 3917
		end -- 3917
		p.x = self.cartAxle + c.handleOffset -- 3920
		p.y = c.baseY -- 3921
		p.depth = c.depth or 0 -- 3922
		p.vx = 0 -- 3923
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3923
			self.cartAxle = c.endX -- 3925
			self.cartDocked = true -- 3926
			self.gripping = false -- 3927
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3928
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3929
			self:flashSet("车轮入窝", 1.2) -- 3930
			self:log("车轮入窝") -- 3931
		end -- 3931
	end -- 3931
end -- 3878
function Play.prototype.stuckCart(self) -- 3937
	local i = 0 -- 3938
	do -- 3938
		i = 0 -- 3939
		while i < #self.boxes do -- 3939
			do -- 3939
				local b = self.boxes[i + 1] -- 3940
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3940
					goto __continue627 -- 3942
				end -- 3942
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3944
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3944
					return true -- 3946
				end -- 3946
			end -- 3946
			::__continue627:: -- 3946
			i = i + 1 -- 3939
		end -- 3939
	end -- 3939
	return false -- 3949
end -- 3937
function Play.prototype.stepCampaignGoal(self) -- 3953
	local wr = self.room -- 3954
	local c = wr.campaign -- 3955
	if c == nil then -- 3955
		return -- 3957
	end -- 3957
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 3957
		self.objectiveDone = true -- 3960
	end -- 3960
	if c.goal == "reach_exit" then -- 3960
		self.objectiveDone = true -- 3963
	end -- 3963
	if not self.objectiveDone then -- 3963
		return -- 3966
	end -- 3966
	local p = self.player -- 3968
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 3969
	if p.x < c.exitX or not partnerOk then -- 3969
		return -- 3971
	end -- 3971
	if self.run.story.segments[wr.key] ~= true then -- 3971
		self.run.story.segments[wr.key] = true -- 3975
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 3976
	end -- 3976
	if wr.key == "escort5" then -- 3976
		self.escortDone = true -- 3980
		self.run.story.escortDone = true -- 3981
	end -- 3981
	if c.next ~= nil and c.next ~= "" then -- 3981
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 3984
		self:flashSet("过关 · " .. c.next, 1.2) -- 3985
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 3985
		self:requestRoom("gate", "军粮棚出口") -- 3988
		self:flashSet("出军粮棚 · 城门", 1.4) -- 3989
	elseif not self.run.finished then -- 3989
		self.run.finished = true -- 3991
		self:flashSet( -- 3992
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 3992
			2 -- 3992
		) -- 3992
		self:log("军粮棚清完 · 回城门") -- 3993
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 3994
	end -- 3994
end -- 3953
function Play.prototype.stepCampaignPartner(self, dt) -- 3999
	local a = self.partner -- 4000
	local wr = self.room -- 4001
	local cp = wr.companion -- 4002
	if not a.alive then -- 4002
		return -- 4004
	end -- 4004
	local p = self.player -- 4006
	if self.craftBench.active then -- 4006
		a.vx = 0 -- 4009
		return -- 4010
	end -- 4010
	local wait = false -- 4012
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4013
	local targetDepth = p.depth -- 4014
	if self.run.joined == false then -- 4014
		wait = true -- 4016
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4017
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4018
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4018
		wait = true -- 4020
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4021
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4022
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4022
		wait = true -- 4024
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4025
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4026
	end -- 4026
	if self.partnerStuck > 0.3 then -- 4026
		a.x = a.x + a.facing * 44 -- 4030
		self.partnerLaneIdx = (self.partnerLaneIdx + 1) % 3 -- 4031
		a.depth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4032
		self.partnerLaneHold = 1.1 -- 4033
		self.partnerStuck = 0 -- 4034
	end -- 4034
	if self.partnerLaneHold > 0 then -- 4034
		self.partnerLaneHold = self.partnerLaneHold - dt -- 4037
		targetDepth = self.partnerLaneIdx == 0 and 0 or (self.partnerLaneIdx == 1 and 32 or -32) -- 4038
	end -- 4038
	local dx = targetX - a.x -- 4040
	local stopTol = wait and 18 or 74 -- 4041
	if math.abs(dx) > stopTol then -- 4041
		local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4043
		local before = a.x -- 4044
		a.vx = dx > 0 and speed or -speed -- 4045
		a.facing = dx > 0 and 1 or -1 -- 4046
		self:slideX(a, a.vx * dt) -- 4047
		if a.onGround and math.abs(a.x - before) < 0.5 then -- 4047
			a.vy = CHILD_JUMP -- 4050
			a.onGround = false -- 4051
		end -- 4051
		self.partnerStuck = math.abs(a.x - before) < 0.5 and self.partnerStuck + dt or 0 -- 4053
	else -- 4053
		a.vx = 0 -- 4055
		self.partnerStuck = 0 -- 4056
	end -- 4056
	local dz = targetDepth - a.depth -- 4058
	if math.abs(dz) > 6 then -- 4058
		local step = math.max( -- 4060
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4060
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4060
		) -- 4060
		a.depth = a.depth + step -- 4061
	end -- 4061
	a.depthSpeed = 0 -- 4063
	a.h = CHILD_H -- 4064
	a.crouch = false -- 4065
	self:fallY(a, dt) -- 4066
end -- 3999
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4070
	local p = self.player -- 4071
	local i = 0 -- 4072
	do -- 4072
		i = 0 -- 4073
		while i < #self.enemies and not self.escortFailed do -- 4073
			do -- 4073
				local e = self.enemies[i + 1] -- 4074
				if e.kind == "target" then -- 4074
					if not e.alive then -- 4074
						if e.hitT > 0 then -- 4074
							e.hitT = e.hitT - dt -- 4079
						end -- 4079
						if e.hitT <= 0 then -- 4079
							e.alive = true -- 4082
							e.hitT = 0 -- 4083
						end -- 4083
					end -- 4083
					goto __continue655 -- 4086
				end -- 4086
				if not e.alive then -- 4086
					goto __continue655 -- 4089
				end -- 4089
				if e.kind == "breaker" then -- 4089
					self:stepBreaker(e, dt) -- 4092
					goto __continue655 -- 4093
				end -- 4093
				if e.kind == "shield" then -- 4093
					self:stepShield(e, dt, input) -- 4096
					goto __continue655 -- 4097
				end -- 4097
				local dx = e.x - p.x -- 4100
				if not e.awake then -- 4100
					if math.abs(dx) > 520 then -- 4100
						goto __continue655 -- 4103
					end -- 4103
					e.awake = true -- 4105
					e.fireCd = 48 -- 4106
					goto __continue655 -- 4107
				end -- 4107
				if math.abs(dx) > ENEMY_RANGE then -- 4107
					goto __continue655 -- 4110
				end -- 4110
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4110
					goto __continue655 -- 4115
				end -- 4115
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4115
					goto __continue655 -- 4118
				end -- 4118
				if self:blockedShot(e, p) then -- 4118
					if e.warnT > 0 then -- 4118
						e.warnT = 0 -- 4124
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4125
					end -- 4125
					goto __continue655 -- 4127
				end -- 4127
				if e.warnT > 0 then -- 4127
					e.warnT = e.warnT - 1 -- 4130
					if e.warnT <= 0 then -- 4130
						self:campaignEnemyFire(e) -- 4132
					end -- 4132
				elseif e.fireCd > 0 then -- 4132
					e.fireCd = e.fireCd - 1 -- 4135
					if e.fireCd <= 0 then -- 4135
						e.warnT = WARN_TICKS -- 4137
					end -- 4137
				else -- 4137
					e.fireCd = 40 -- 4140
				end -- 4140
			end -- 4140
			::__continue655:: -- 4140
			i = i + 1 -- 4073
		end -- 4073
	end -- 4073
end -- 4070
function Play.prototype.blockedShot(self, e, p) -- 4146
	local eDepth = e.depth or 0 -- 4147
	local ex = e.x -- 4148
	local ey = e.y + e.h * 0.62 -- 4150
	local px = p.x -- 4151
	local py = p.y + p.h * 0.55 -- 4152
	local dx = px - ex -- 4153
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4154
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4155
	if len < 0.01 then -- 4155
		return false -- 4157
	end -- 4157
	local ray = { -- 4161
		x = ex, -- 4162
		y = ey, -- 4162
		dx = dx / len, -- 4163
		dy = (py - ey) / len, -- 4163
		depth = eDepth, -- 4164
		dDepth = (p.depth - eDepth) / len -- 4164
	} -- 4164
	local best = -1 -- 4166
	local j = 0 -- 4167
	do -- 4167
		j = 0 -- 4168
		while j < #self.boxes do -- 4168
			do -- 4168
				local b = self.boxes[j + 1] -- 4169
				if b.broken == true or b.passable == true or b.hidden == true then -- 4169
					goto __continue678 -- 4171
				end -- 4171
				if b.id == "braced_shield" then -- 4171
					goto __continue678 -- 4176
				end -- 4176
				local t = hitBox(ray, b) -- 4178
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4178
					best = t -- 4182
				end -- 4182
			end -- 4182
			::__continue678:: -- 4182
			j = j + 1 -- 4168
		end -- 4168
	end -- 4168
	return best >= 0 -- 4185
end -- 4146
function Play.prototype.campaignEnemyFire(self, e) -- 4188
	local p = self.player -- 4189
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4190
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4190
		local ____self_bracedShield_130, ____hp_131 = self.bracedShield, "hp" -- 4190
		____self_bracedShield_130[____hp_131] = ____self_bracedShield_130[____hp_131] - 1 -- 4192
		if self.bracedShield.hp <= 0 then -- 4192
			self.boxes = __TS__ArrayFilter( -- 4194
				self.boxes, -- 4194
				function(____, b) return b.id ~= "braced_shield" end -- 4194
			) -- 4194
			self.bracedShield = nil -- 4195
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4196
		else -- 4196
			self:flashSet( -- 4198
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4198
				1 -- 4198
			) -- 4198
		end -- 4198
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4200
		return -- 4201
	end -- 4201
	if self:blockedShot(e, p) then -- 4201
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4204
		return -- 4205
	end -- 4205
	local cover = self:blockedByCover(e, p) -- 4207
	if cover ~= nil and self.coverHug then -- 4207
		self.coveredFlash = 0.5 -- 4209
		self:flashSet("掩体挡下", 0.6) -- 4210
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4211
		return -- 4216
	end -- 4216
	if self.invulnT > 0 then -- 4216
		return -- 4219
	end -- 4219
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4221
	self.craftT = 0 -- 4222
	self.hp = self.hp - 1 -- 4223
	self:emit("actorHit", { -- 4224
		target = "player", -- 4224
		amount = 1, -- 4224
		hp = self.hp, -- 4224
		maxHp = self.maxHp, -- 4224
		enemyX = e.x -- 4224
	}) -- 4224
	self:flashSet( -- 4225
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4225
		0.8 -- 4225
	) -- 4225
	if self.hp <= 0 then -- 4225
		self:campaignFailed() -- 4227
	end -- 4227
end -- 4188
function Play.prototype.stepShield(self, e, dt, input) -- 4232
	local p = self.player -- 4233
	local dx = p.x - e.x -- 4234
	local adx = math.abs(dx) -- 4235
	local guardLane = self.room.key == "c2-granary" and (e.depth or 0) >= 20 -- 4238
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4239
	if adx > 44 then -- 4239
		local before = e.x -- 4241
		local stepX = (dx > 0 and 1 or -1) * 60 * dt -- 4242
		local nextX = math.max( -- 4243
			self.room.minX + 16, -- 4243
			math.min(self.room.maxX - 16, e.x + stepX) -- 4243
		) -- 4243
		if not self:enemyBlockedAtX(e, nextX) then -- 4243
			e.x = nextX -- 4245
		end -- 4245
		if not guardLane and math.abs(e.x - before) < 0.3 then -- 4245
			e.depth = math.max( -- 4249
				-32, -- 4249
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4249
			) -- 4249
		end -- 4249
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4249
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4254
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4255
		if not rollDodges and self.invulnT <= 0 then -- 4255
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4257
			self.craftT = 0 -- 4258
			self.hp = self.hp - 1 -- 4259
			self:emit("actorHit", { -- 4260
				target = "player", -- 4260
				amount = 1, -- 4260
				hp = self.hp, -- 4260
				maxHp = self.maxHp, -- 4260
				enemyX = e.x -- 4260
			}) -- 4260
			self:flashSet( -- 4261
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4261
				0.8 -- 4261
			) -- 4261
			if self.hp <= 0 then -- 4261
				self:campaignFailed() -- 4263
				return -- 4264
			end -- 4264
		end -- 4264
		e.swingT = 70 -- 4267
	end -- 4267
	if (e.swingT or 0) > 0 then -- 4267
		e.swingT = (e.swingT or 0) - 1 -- 4270
	end -- 4270
	if not guardLane and math.abs((e.depth or 0) - p.depth) > 20 then -- 4270
		local dd = p.depth - (e.depth or 0) -- 4273
		e.depth = (e.depth or 0) + (dd > 0 and 1 or -1) * 30 * dt -- 4274
	end -- 4274
end -- 4232
function Play.prototype.stepBreaker(self, e, dt) -- 4279
	local p = self.player -- 4280
	if e.awake ~= true then -- 4280
		if math.abs(p.x - e.x) < 560 then -- 4280
			e.awake = true -- 4283
		else -- 4283
			return -- 4285
		end -- 4285
	end -- 4285
	local target = nil -- 4288
	local bestD = 1000000000 -- 4289
	local i = 0 -- 4290
	do -- 4290
		i = 0 -- 4291
		while i < #self.boxes do -- 4291
			do -- 4291
				local b = self.boxes[i + 1] -- 4292
				if b.breakable == nil or b.broken == true then -- 4292
					goto __continue705 -- 4294
				end -- 4294
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4296
				if d < bestD then -- 4296
					bestD = d -- 4298
					target = b -- 4299
				end -- 4299
			end -- 4299
			::__continue705:: -- 4299
			i = i + 1 -- 4291
		end -- 4291
	end -- 4291
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4302
	local dx = tx - e.x -- 4303
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4304
	if math.abs(dx) > reach then -- 4304
		local before = e.x -- 4306
		local nextX = math.max( -- 4307
			self.room.minX + 16, -- 4307
			math.min(self.room.maxX - 16, e.x + (dx > 0 and 1 or -1) * 48 * dt) -- 4307
		) -- 4307
		if not self:enemyBlockedAtX(e, nextX) then -- 4307
			e.x = nextX -- 4309
		end -- 4309
		if math.abs(e.x - before) < 0.3 then -- 4309
			e.depth = math.max( -- 4312
				-32, -- 4312
				math.min(32, (e.depth or 0) + (p.depth >= (e.depth or 0) and 16 or -16)) -- 4312
			) -- 4312
		end -- 4312
	elseif (e.swingT or 0) <= 0 then -- 4312
		e.swingT = 64 -- 4315
		if target ~= nil then -- 4315
			self:damageProp(target, 2) -- 4317
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4317
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4320
			self.craftT = 0 -- 4321
			self.hp = self.hp - 1 -- 4322
			self:emit("actorHit", { -- 4323
				target = "player", -- 4323
				amount = 1, -- 4323
				hp = self.hp, -- 4323
				maxHp = self.maxHp, -- 4323
				enemyX = e.x -- 4323
			}) -- 4323
			self:flashSet("破障手近身", 0.8) -- 4324
			if self.hp <= 0 then -- 4324
				self:campaignFailed() -- 4326
				return -- 4327
			end -- 4327
		end -- 4327
	end -- 4327
	if (e.swingT or 0) > 0 then -- 4327
		e.swingT = (e.swingT or 0) - 1 -- 4332
	end -- 4332
end -- 4279
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4337
	local half = e.w * 0.5 -- 4338
	local d = e.depth or 0 -- 4339
	local i = 0 -- 4340
	do -- 4340
		i = 0 -- 4341
		while i < #self.boxes do -- 4341
			do -- 4341
				local b = self.boxes[i + 1] -- 4342
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4342
					goto __continue718 -- 4344
				end -- 4344
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4344
					goto __continue718 -- 4347
				end -- 4347
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4347
					return true -- 4350
				end -- 4350
			end -- 4350
			::__continue718:: -- 4350
			i = i + 1 -- 4341
		end -- 4341
	end -- 4341
	return false -- 4353
end -- 4337
function Play.prototype.campaignFailed(self) -- 4356
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4356
		if self.escortFailed then -- 4356
			return -- 4361
		end -- 4361
		if self.useEscortDeathSummary then -- 4361
			local story = self.run.story -- 4363
			local st = story.talents -- 4364
			local ranksCopy = { -- 4365
				vitality = st and st.ranks.vitality or 0, -- 4366
				guard = st and st.ranks.guard or 0, -- 4367
				stride = st and st.ranks.stride or 0, -- 4368
				focus = st and st.ranks.focus or 0, -- 4369
				push_force = st and st.ranks.push_force or 0, -- 4370
				echo_wide = st and st.ranks.echo_wide or 0, -- 4371
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4372
				salvage = st and st.ranks.salvage or 0 -- 4373
			} -- 4373
			local cleared = 0 -- 4375
			local segKeys = { -- 4376
				"escort1", -- 4376
				"escort2", -- 4376
				"escort3", -- 4376
				"escort4", -- 4376
				"escort5" -- 4376
			} -- 4376
			local si = 0 -- 4377
			do -- 4377
				si = 0 -- 4378
				while si < #segKeys do -- 4378
					if story.segments[segKeys[si + 1]] == true then -- 4378
						cleared = cleared + 1 -- 4380
					end -- 4380
					si = si + 1 -- 4378
				end -- 4378
			end -- 4378
			self.escortFailed = true -- 4383
			self.escortFailedTicks = 0 -- 4384
			self.talentModalActive = false -- 4385
			self.craftBench.active = false -- 4386
			self.reloadT = 0 -- 4387
			self:closeReloadPuzzle() -- 4388
			self.gripping = false -- 4389
			self.escortSummary = { -- 4390
				roomKey = self.room.key, -- 4391
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4392
				seed = st ~= nil and st.randomState or self.run.seed, -- 4393
				equippedWeapon = self.equippedWeapon, -- 4394
				segmentsCleared = cleared, -- 4395
				ranks = ranksCopy -- 4396
			} -- 4396
			self:resetEscortAttempt() -- 4398
			self:flashSet("折返山道 · 重整再赴", 2) -- 4399
			self:log("男主线折返 · 展示小结") -- 4400
			self:emit("campaignFailed", { -- 4401
				room = self.room.key, -- 4402
				hp = 0, -- 4402
				maxHp = self.maxHp, -- 4402
				reset = true, -- 4403
				to = "escort1", -- 4403
				route = self.storyRoute, -- 4403
				summary = true -- 4403
			}) -- 4403
			return -- 4405
		end -- 4405
		self:restartEscortRun() -- 4407
		return -- 4408
	end -- 4408
	local p = self.player -- 4410
	self.hp = self.maxHp -- 4411
	self.invulnT = INVULN_RESPAWN_TICKS -- 4412
	self.reloadT = 0 -- 4413
	self:closeReloadPuzzle() -- 4414
	self.gripping = false -- 4415
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4416
	self:log("被击倒") -- 4417
	p.x = self.room.minX + 90 -- 4418
	p.y = 0 -- 4419
	p.depth = 0 -- 4420
	p.vx = 0 -- 4421
	p.vy = 0 -- 4422
	p.onGround = true -- 4423
	p.rollT = 0 -- 4424
	self.partner.x = p.x - 50 -- 4425
	self.partner.y = 0 -- 4426
	self.partner.depth = 0 -- 4427
	self.cam.x = p.x -- 4428
	local i = 0 -- 4429
	do -- 4429
		i = 0 -- 4430
		while i < #self.enemies do -- 4430
			do -- 4430
				local e = self.enemies[i + 1] -- 4431
				if not e.alive then -- 4431
					goto __continue730 -- 4433
				end -- 4433
				e.x = e.homeX == nil and e.x or e.homeX -- 4435
				e.warnT = 0 -- 4436
				e.fireCd = 40 -- 4437
				e.swingT = 0 -- 4438
				e.awake = false -- 4439
			end -- 4439
			::__continue730:: -- 4439
			i = i + 1 -- 4430
		end -- 4430
	end -- 4430
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4441
end -- 4356
function Play.prototype.isEscortRoom(self) -- 4445
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4446
end -- 4445
function Play.prototype.confirmEscortRestart(self) -- 4450
	if not self.escortFailed then -- 4450
		return false -- 4452
	end -- 4452
	self:requestRoom("escort1", "男主线失败重开") -- 4454
	return true -- 4455
end -- 4450
function Play.prototype.restartEscortRun(self) -- 4459
	self:resetEscortAttempt() -- 4460
	self:requestRoom("escort1", "男主线失败重开") -- 4461
end -- 4459
function Play.prototype.resetEscortAttempt(self) -- 4469
	local story = self.run.story -- 4470
	local inv = self.run.inventory -- 4471
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4472
	local nextAttempt = prevAttempt + 1 -- 4473
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4474
	if vitBonus > 0 then -- 4474
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4476
		story.maxHp = self.maxHp -- 4477
	end -- 4477
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4479
	self.hp = self.maxHp -- 4480
	story.hp = self.maxHp -- 4481
	story.cp = nil -- 4482
	self.checkpointSnap = nil -- 4483
	story.carry = false -- 4484
	self.carryOn = false -- 4485
	story.craftedWeapon = "" -- 4486
	self.equippedWeapon = "standard_gun" -- 4487
	story.equippedWeapon = "standard_gun" -- 4488
	story.escortDone = false -- 4489
	self.escortDone = false -- 4490
	story.segments = {} -- 4491
	inv.wood = 0 -- 4492
	inv.bell = 0 -- 4493
	inv.scrap = 0 -- 4494
	inv.wedge = 0 -- 4495
	inv.ammo = 0 -- 4496
	inv.quickbelt = 0 -- 4497
	inv.shield = 0 -- 4498
	inv.pass = 0 -- 4499
	local taken = self.run.taken -- 4500
	local keys = __TS__ObjectKeys(taken) -- 4501
	local i = 0 -- 4502
	do -- 4502
		i = 0 -- 4503
		while i < #keys do -- 4503
			local k = keys[i + 1] -- 4504
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4504
				__TS__Delete(taken, k) -- 4506
			end -- 4506
			i = i + 1 -- 4503
		end -- 4503
	end -- 4503
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4509
	do -- 4509
		i = 0 -- 4510
		while i < #propKeys do -- 4510
			local pk = propKeys[i + 1] -- 4511
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4511
				__TS__Delete(self.run.props, pk) -- 4514
			end -- 4514
			i = i + 1 -- 4510
		end -- 4510
	end -- 4510
	self.bracedShield = nil -- 4517
	self.talentModalActive = false -- 4518
	self.run.joined = true -- 4519
	self.reloadT = 0 -- 4520
	self:closeReloadPuzzle() -- 4521
	self.gripping = false -- 4522
	self.sessionDirty = true -- 4523
	self:flashSet( -- 4524
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4524
		2 -- 4524
	) -- 4524
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4525
	if not self.useEscortDeathSummary then -- 4525
		self:emit("campaignFailed", { -- 4527
			room = self.room.key, -- 4528
			hp = 0, -- 4528
			maxHp = self.maxHp, -- 4528
			reset = true, -- 4529
			to = "escort1", -- 4529
			route = self.storyRoute, -- 4529
			attempt = nextAttempt -- 4529
		}) -- 4529
	end -- 4529
end -- 4469
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4535
	local i = 0 -- 4536
	do -- 4536
		i = 0 -- 4537
		while i < #self.enemies do -- 4537
			do -- 4537
				if i == skipIndex then -- 4537
					goto __continue747 -- 4539
				end -- 4539
				local e = self.enemies[i + 1] -- 4541
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4541
					goto __continue747 -- 4543
				end -- 4543
				e.awake = true -- 4545
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4546
				e.warnT = 0 -- 4547
			end -- 4547
			::__continue747:: -- 4547
			i = i + 1 -- 4537
		end -- 4537
	end -- 4537
end -- 4535
function Play.prototype.stepEnemies(self, dt, input) -- 4551
	local i = 0 -- 4552
	do -- 4552
		i = 0 -- 4553
		while i < #self.enemies do -- 4553
			local e = self.enemies[i + 1] -- 4554
			if e.hitT > 0 then -- 4554
				e.hitT = e.hitT - dt -- 4556
			end -- 4556
			i = i + 1 -- 4553
		end -- 4553
	end -- 4553
	if self.coveredFlash > 0 then -- 4553
		self.coveredFlash = self.coveredFlash - dt -- 4560
	end -- 4560
	if self.isCampaign then -- 4560
		self:stepCampaignEnemies(dt, input) -- 4563
		return -- 4564
	end -- 4564
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4564
		return -- 4568
	end -- 4568
	do -- 4568
		i = 0 -- 4570
		while i < #self.enemies do -- 4570
			do -- 4570
				local e = self.enemies[i + 1] -- 4571
				if not e.alive then -- 4571
					goto __continue758 -- 4573
				end -- 4573
				if e.warnT > 0 then -- 4573
					e.warnT = e.warnT - 1 -- 4576
					if e.warnT <= 0 then -- 4576
						self:enemyFire(e, input) -- 4578
					end -- 4578
					goto __continue758 -- 4580
				end -- 4580
				if e.fireCd > 0 then -- 4580
					e.fireCd = e.fireCd - 1 -- 4583
					if e.fireCd <= 0 then -- 4583
						e.warnT = WARN_TICKS -- 4585
					end -- 4585
				else -- 4585
					e.warnT = WARN_TICKS -- 4589
				end -- 4589
			end -- 4589
			::__continue758:: -- 4589
			i = i + 1 -- 4570
		end -- 4570
	end -- 4570
end -- 4551
function Play.prototype.enemyFire(self, e, input) -- 4595
	local p = self.player -- 4596
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4596
		self:flashSet("枪声响在远处", 0.4) -- 4598
		e.fireCd = FIRE_COOLDOWN -- 4599
		return -- 4600
	end -- 4600
	if self:blockedShot(e, p) then -- 4600
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4603
		e.fireCd = FIRE_COOLDOWN -- 4604
		return -- 4605
	end -- 4605
	local cover = self:blockedByCover(e, p) -- 4608
	local hugging = cover ~= nil -- 4609
	self.coverBlocking = hugging -- 4610
	local covered = hugging and input.cover.held -- 4611
	if covered then -- 4611
		self.coveredFlash = 0.5 -- 4613
		self:flashSet("掩体挡下", 0.5) -- 4614
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4615
		e.fireCd = FIRE_COOLDOWN -- 4620
		return -- 4621
	end -- 4621
	if self.invulnT > 0 then -- 4621
		e.fireCd = FIRE_COOLDOWN -- 4624
		return -- 4625
	end -- 4625
	self.invulnT = INVULN_HIT_TICKS -- 4627
	self.hp = self.hp - 1 -- 4628
	self:emit("actorHit", { -- 4629
		target = "player", -- 4629
		amount = 1, -- 4629
		hp = self.hp, -- 4629
		maxHp = self.maxHp, -- 4629
		enemyX = e.x -- 4629
	}) -- 4629
	self:flashSet( -- 4630
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4630
		0.7 -- 4630
	) -- 4630
	e.fireCd = FIRE_COOLDOWN -- 4631
	if self.hp <= 0 then -- 4631
		self:gateFailed() -- 4633
	end -- 4633
end -- 4595
function Play.prototype.blockedByCover(self, enemy, p) -- 4638
	local b = self:coverAt(p) -- 4639
	if b == nil then -- 4639
		return nil -- 4641
	end -- 4641
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4643
end -- 4638
function Play.prototype.gateFailed(self) -- 4647
	local ____temp_148 -- 4648
	if self.room.story == nil then -- 4648
		____temp_148 = nil -- 4648
	else -- 4648
		____temp_148 = self.room.story.gate -- 4648
	end -- 4648
	local g = ____temp_148 -- 4648
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4649
	self.hp = self.maxHp -- 4650
	self.gateTick = 0 -- 4651
	self.gateSpawned = 0 -- 4652
	self.enemies = {} -- 4653
	self.gateFailCount = self.gateFailCount + 1 -- 4654
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4656
	self.player.y = 0 -- 4657
	self.player.vy = 0 -- 4658
	self.player.depth = 0 -- 4659
	self.player.depthSpeed = 0 -- 4660
	self.player.onGround = true -- 4661
	self.player.crouch = false -- 4662
	self.player.h = SOLDIER_H -- 4663
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4664
	self.partner.y = 0 -- 4665
	self.partner.vy = 0 -- 4666
	self.partner.depth = 0 -- 4667
	self.partner.depthSpeed = 0 -- 4668
	self.partner.onGround = true -- 4669
	self.cam.x = self.player.x -- 4670
	self.phase = "gate-idle" -- 4671
	self.phaseTick = 0 -- 4672
	self.coverHug = false -- 4673
	self.coverBlocking = false -- 4674
	self.coverEntity = "" -- 4675
	self.gateNeedConfirm = true -- 4676
	self.gateRestartArmed = false -- 4677
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4678
end -- 4647
function Play.prototype.stepRedCart(self, input) -- 4682
	if self.redCartMemoryT > 0 then -- 4682
		self.redCartMemoryT = self.redCartMemoryT - 1 -- 4684
	end -- 4684
	if self.room.key ~= "outside" or self.redCartPulled then -- 4684
		return -- 4687
	end -- 4687
	local box = __TS__ArrayFind( -- 4689
		self.boxes, -- 4689
		function(____, b) return b.id == "outside_red_cart" end -- 4689
	) -- 4689
	if box == nil then -- 4689
		self.redCartPulled = true -- 4691
		return -- 4692
	end -- 4692
	local cx = (box.x0 + box.x1) * 0.5 -- 4694
	local p = self.player -- 4695
	if math.abs(p.x - cx) > 70 or math.abs(p.y - 96) > 26 then -- 4695
		return -- 4697
	end -- 4697
	if not input.interact.pressed then -- 4697
		return -- 4700
	end -- 4700
	box.x0 = 430 -- 4702
	box.x1 = 474 -- 4703
	self.cartAxle = self.room.cart.endX -- 4705
	self.cartDocked = true -- 4706
	self.redCartPulled = true -- 4707
	self.redCartMemoryT = 30 -- 4708
	if self.run.story ~= nil then -- 4708
		self.run.story.segments.outside_cart = true -- 4710
		self.run.story.segments.outside_memory = true -- 4711
	end -- 4711
	self.sessionDirty = true -- 4713
	self:flashSet("红布补丁 · 想起家里那一针 · 石阶口露出来", 1.8) -- 4714
	self:emit("storyBeat", {beat = "red_cart", x = p.x, room = "outside"}) -- 4715
	self:emit("storyBeat", {beat = "red_cart_memory", x = p.x, room = "outside", durationTicks = 30}) -- 4716
end -- 4682
function Play.prototype.stepInteract(self, dt, input) -- 4719
	local p = self.player -- 4720
	self:stepRedCart(input) -- 4721
	local calmUsed = self.calmConsumed -- 4722
	self.calmConsumed = false -- 4723
	local calming = self.escort.state == "calming" -- 4725
	self.focusCart = false -- 4726
	if self.room.key == "outside" then -- 4726
		local c = self.room.cart -- 4728
		local dx = p.x - (self.cartAxle + c.handleOffset) -- 4729
		local dy = p.y - c.baseY -- 4730
		self.focusCart = not calmUsed and not calming and dx * dx + dy * dy < ____exports.CART_REACH * ____exports.CART_REACH -- 4731
	end -- 4731
	if not calmUsed and not calming then -- 4731
		self:stepCart(dt, input) -- 4735
	end -- 4735
	if calmUsed then -- 4735
		self:flashSet("安抚 · 敲两下", 0.8) -- 4740
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4740
		if self.knockT > 0 then -- 4740
			self.knocks = self.knocks + 1 -- 4744
		else -- 4744
			self.knocks = 1 -- 4746
		end -- 4746
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4748
		self.knockT = 1.2 -- 4749
		if self.knocks >= 2 then -- 4749
			self:flashSet("敲两下", 0.8) -- 4751
			self.knocks = 0 -- 4752
		else -- 4752
			self:flashSet("敲一下", 0.5) -- 4754
		end -- 4754
	elseif self.knockT > 0 then -- 4754
		self.knockT = self.knockT - dt -- 4757
		if self.knockT <= 0 then -- 4757
			self.knocks = 0 -- 4759
		end -- 4759
	end -- 4759
	local i = 0 -- 4764
	do -- 4764
		i = 0 -- 4765
		while i < #self.room.marks do -- 4765
			do -- 4765
				local m = self.room.marks[i + 1] -- 4766
				if m.kind ~= 0 then -- 4766
					goto __continue794 -- 4768
				end -- 4768
				local subjects = {self.partner, self.player} -- 4770
				local k = 0 -- 4771
				do -- 4771
					k = 0 -- 4772
					while k < #subjects do -- 4772
						do -- 4772
							local s = subjects[k + 1] -- 4773
							if not s.alive then -- 4773
								goto __continue797 -- 4775
							end -- 4775
							local dx = s.x - m.x -- 4777
							local dy = s.y - m.y -- 4778
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4778
								self.checkpoint = m.x -- 4780
								self.checkpointCartAxle = self.cartAxle -- 4781
								if self.isCampaign then -- 4781
									self:captureCheckpoint(m.x) -- 4784
								end -- 4784
								if self.room.cart.bodyW > 0 then -- 4784
									if self.cartDocked then -- 4784
										self:flashSet("检查点 · 车已落窝", 1) -- 4788
									else -- 4788
										self:flashSet("检查点 · 车还没到位", 1) -- 4790
									end -- 4790
								else -- 4790
									self:flashSet("检查点", 1) -- 4793
								end -- 4793
							end -- 4793
						end -- 4793
						::__continue797:: -- 4793
						k = k + 1 -- 4772
					end -- 4772
				end -- 4772
			end -- 4772
			::__continue794:: -- 4772
			i = i + 1 -- 4765
		end -- 4765
	end -- 4765
	self:checkCarryGate() -- 4799
end -- 4719
function Play.prototype.stepVillage(self, dt, input) -- 4803
	if self.room.key ~= "village" then -- 4803
		return -- 4805
	end -- 4805
	local p = self.player -- 4807
	local bottle = self.room.bottle -- 4808
	local scav = self.room.scavenger -- 4809
	if not self.hasBottle and bottle ~= nil then -- 4809
		local dx = p.x - bottle.x -- 4813
		local dy = p.y + p.h * 0.5 - bottle.y -- 4814
		if dx * dx + dy * dy < 56 * 56 and input.interact.pressed then -- 4814
			self.hasBottle = true -- 4816
			self:flashSet("拾起瓶子", 0.8) -- 4817
		end -- 4817
	end -- 4817
	if self.hasBottle then -- 4817
		if input.bottleCanceled then -- 4817
			self.aimHold = 0 -- 4824
			self.bottleAimX = -1 -- 4825
		elseif input.aim.held then -- 4825
			self.aimHold = self.aimHold + dt -- 4827
			if self.aimHold > 1.2 then -- 4827
				self.aimHold = 1.2 -- 4829
			end -- 4829
			local cached = self:bottleEnd() -- 4832
			self.bottleAimX = cached.x -- 4833
			self.bottleAimY = cached.y -- 4834
		elseif input.aim.released then -- 4834
			if self.aimHold < 0.12 then -- 4834
				self:flashSet("按住 F 瞄一下再松手", 0.9) -- 4838
				self.aimHold = 0 -- 4839
			else -- 4839
				local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY}) or self:bottleEnd() -- 4841
				self:throwBottle(____end.x, ____end.y) -- 4842
				self.aimHold = 0 -- 4843
			end -- 4843
		end -- 4843
	else -- 4843
		self.aimHold = 0 -- 4847
		self.bottleAimX = -1 -- 4848
	end -- 4848
	local fly = self.bottleFly -- 4853
	if fly ~= nil then -- 4853
		fly.t = fly.t + dt -- 4855
		fly.x = fly.x0 + fly.vx * fly.t -- 4856
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4857
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4858
		if fly.t >= BOTTLE_FLY_TIME and falling then -- 4858
			self:landBottle(fly) -- 4860
		end -- 4860
	end -- 4860
	if self.bottleLandT > 0 then -- 4860
		self.bottleLandT = self.bottleLandT - dt -- 4864
	end -- 4864
	if scav ~= nil then -- 4864
		self:stepScav(dt, scav) -- 4868
	end -- 4868
	local line = self.room.passLine -- 4871
	if line ~= nil and not self.passed and p.x >= line then -- 4871
		self.passed = true -- 4873
		self:flashSet("过了第一院 · 通行线 440", 1.4) -- 4874
	end -- 4874
	local underTable = p.crouch and p.x >= self.ox + 304 and p.x <= self.ox + 416 -- 4877
	if underTable then -- 4877
		self.footHintT = self.footHintT - 1 -- 4879
		if self.footHintT <= 0 then -- 4879
			self.footHintT = 90 -- 4881
			local scavX = self.scavX -- 4882
			local near = math.abs(scavX - p.x) < 120 -- 4883
			local walkingAway = self.scavState == "walk" and math.abs(self.scavTargetX - p.x) >= 120 -- 4884
			local heard = self.scavState == "chase" or near and not walkingAway -- 4885
			self:flashSet(heard and "桌下 · 脚步近了，别出声" or "桌下 · 脚步远了，趁现在钻", 1.2) -- 4886
			self:emit("storyBeat", {beat = heard and "footstep_near" or "footstep_far", x = p.x, room = "village"}) -- 4887
		end -- 4887
	else -- 4887
		self.footHintT = 0 -- 4890
	end -- 4890
	if self.passed and not self.ditchHinted and p.x >= self.ox + 560 then -- 4890
		self.ditchHinted = true -- 4894
		self:flashSet("暗渠口 · 蹲下钻过去", 1.4) -- 4895
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4896
	end -- 4896
	local inCulvert = p.x >= self.ox + 560 and p.x <= self.ox + 640 -- 4899
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4899
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4901
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4902
	end -- 4902
end -- 4803
function Play.prototype.bottleEnd(self) -- 4907
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4908
	local clampedX = math.max( -- 4911
		self.room.minX + 12, -- 4911
		math.min(self.room.maxX - 12, aim.x) -- 4911
	) -- 4911
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4912
	return {x = clampedX, y = g} -- 4913
end -- 4907
function Play.prototype.throwBottle(self, tx, ty) -- 4917
	local p = self.player -- 4918
	local dir = tx >= p.x and 1 or -1 -- 4920
	p.facing = dir -- 4921
	local x0 = p.x + dir * 10 -- 4922
	local y0 = p.y + p.h * 0.7 -- 4923
	self.bottleTargetX = tx -- 4924
	self.bottleTargetY = ty -- 4925
	self.bottleSurfaceY = ty -- 4926
	local vx = (tx - x0) / BOTTLE_FLY_TIME -- 4927
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * BOTTLE_FLY_TIME * BOTTLE_FLY_TIME) / BOTTLE_FLY_TIME -- 4928
	self.bottleFly = { -- 4929
		x = x0, -- 4929
		y = y0, -- 4929
		x0 = x0, -- 4929
		y0 = y0, -- 4929
		vx = vx, -- 4929
		vy = vy, -- 4929
		t = 0 -- 4929
	} -- 4929
	self.hasBottle = false -- 4930
	self:flashSet("投出", 0.4) -- 4931
	self:emit( -- 4932
		"bottleThrown", -- 4932
		{ -- 4932
			fromX = x0, -- 4933
			fromY = y0, -- 4934
			targetX = tx, -- 4935
			targetY = ty, -- 4936
			flightTicks = math.floor(BOTTLE_FLY_TIME * 60 + 0.5) -- 4937
		} -- 4937
	) -- 4937
end -- 4917
function Play.prototype.bottleSurfaceAt(self, x) -- 4942
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 4942
		return "soft" -- 4944
	end -- 4944
	if self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 then -- 4944
		return "iron" -- 4947
	end -- 4947
	return "brick" -- 4949
end -- 4942
function Play.prototype.landBottle(self, fly) -- 4953
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 4954
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 4955
	local s = self.room.scavenger -- 4956
	local surface = self:bottleSurfaceAt(x) -- 4957
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 4958
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 4959
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 4960
	self.bottleFly = nil -- 4961
	self.bottleTargetX = -1 -- 4962
	self.bottleTargetY = 0 -- 4963
	self.bottleSurfaceY = -1 -- 4964
	self.bottleLandX = x -- 4965
	self.bottleLandY = y -- 4966
	self.bottleLandT = 0.9 -- 4967
	self:emit("bottleLanded", { -- 4968
		x = x, -- 4969
		y = y, -- 4970
		surface = surface, -- 4971
		heard = heard, -- 4972
		resonance = surface == "iron", -- 4973
		stallTicks = heard and stallTicks or 0, -- 4974
		scavState = self.scavState -- 4975
	}) -- 4975
	self:hearBottle(x, surface) -- 4977
end -- 4953
function Play.prototype.hearBottle(self, x, surface) -- 4981
	if surface == nil then -- 4981
		surface = "brick" -- 4981
	end -- 4981
	local s = self.room.scavenger -- 4982
	if s == nil then -- 4982
		return -- 4984
	end -- 4984
	if surface == "soft" then -- 4984
		self:flashSet("落在软土 · 没出声", 0.8) -- 4987
		return -- 4988
	end -- 4988
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 4990
	if math.abs(x - self.scavX) > effRange then -- 4990
		self:flashSet("落地 · 他没听见", 0.6) -- 4992
		return -- 4993
	end -- 4993
	self.scavState = "turn" -- 4995
	self.scavT = s.hearTicks -- 4996
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 4997
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 4998
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 4999
end -- 4981
function Play.prototype.stepScav(self, dt, s) -- 5003
	if self.scavState == "chase" then -- 5003
		return -- 5006
	end -- 5006
	if self.scavState == "turn" then -- 5006
		self.scavT = self.scavT - 1 -- 5009
		if self.scavT <= 0 then -- 5009
			self.scavState = "walk" -- 5011
		end -- 5011
		return -- 5013
	end -- 5013
	if self.scavState == "walk" then -- 5013
		local d = self.scavTargetX - self.scavX -- 5016
		if math.abs(d) < 4 then -- 5016
			self.scavState = "stall" -- 5018
			self.scavT = s.stallTicks + self.scavStallBonus -- 5019
			self.scavStallBonus = 0 -- 5020
			return -- 5021
		end -- 5021
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5023
		return -- 5024
	end -- 5024
	if self.scavState == "stall" then -- 5024
		self.scavT = self.scavT - 1 -- 5027
		if self.scavT <= 0 then -- 5027
			self.scavState = "back" -- 5029
		end -- 5029
		return -- 5031
	end -- 5031
	if self.scavState == "back" then -- 5031
		local home = math.max( -- 5034
			s.x0, -- 5034
			math.min(s.x1, self.scavX) -- 5034
		) -- 5034
		if math.abs(home - self.scavX) < 2 then -- 5034
			self.scavState = "patrol" -- 5036
			return -- 5037
		end -- 5037
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5039
		return -- 5040
	end -- 5040
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5042
	if self.scavX >= s.x1 then -- 5042
		self.scavX = s.x1 -- 5044
		self.scavDir = -1 -- 5045
	elseif self.scavX <= s.x0 then -- 5045
		self.scavX = s.x0 -- 5047
		self.scavDir = 1 -- 5048
	end -- 5048
end -- 5003
function Play.prototype.stepCart(self, dt, input) -- 5056
	local p = self.player -- 5057
	local c = self.room.cart -- 5058
	if self.gripping then -- 5058
		if not input.interact.held then -- 5058
			self.gripping = false -- 5062
			self:flashSet("松开车把", 0.4) -- 5063
			return -- 5064
		end -- 5064
	else -- 5064
		if not input.interact.pressed then -- 5064
			return -- 5068
		end -- 5068
		if not self:cartHandleInReach(p) then -- 5068
			return -- 5071
		end -- 5071
		local track = c.depth or 0 -- 5073
		if self:limitDepth(p, track) ~= track then -- 5073
			return -- 5075
		end -- 5075
		p.depth = track -- 5077
		p.depthSpeed = 0 -- 5078
		self.gripping = true -- 5079
		self:flashSet("握住车把", 0.4) -- 5080
		return -- 5081
	end -- 5081
	if self.cartDocked then -- 5081
		return -- 5085
	end -- 5085
	local dir = input.moveX -- 5087
	if dir == 0 then -- 5087
		return -- 5089
	end -- 5089
	local lo = math.min(c.startX, c.endX) -- 5091
	local hi = math.max(c.startX, c.endX) -- 5092
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5093
	if next < lo then -- 5093
		next = lo -- 5095
	end -- 5095
	if next > hi then -- 5095
		next = hi -- 5098
	end -- 5098
	local delta = next - self.cartAxle -- 5100
	if delta == 0 then -- 5100
		return -- 5102
	end -- 5102
	self.cartAxle = next -- 5104
	p.x = p.x + delta -- 5105
	p.facing = dir > 0 and 1 or -1 -- 5106
	self:slideX(p, 0) -- 5107
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5107
		self.gripping = false -- 5109
		self:flashSet("跟不上了，脱手", 0.6) -- 5110
		return -- 5111
	end -- 5111
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5111
		self.cartDocked = true -- 5114
		self.gripping = false -- 5115
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5116
		self:flashSet("车轮落窝", 1.2) -- 5117
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5117
		self:flashSet("车轮回到起点", 0.5) -- 5119
	end -- 5119
end -- 5056
function Play.prototype.requestRoom(self, key, reason) -- 5127
	if self.wantRoom ~= "" then -- 5127
		return -- 5131
	end -- 5131
	self.wantRoom = key -- 5133
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5134
end -- 5127
function Play.prototype.checkCarryGate(self) -- 5141
	if self.room.key == "checkpoint" then -- 5141
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5141
			self.carryCartAxle = self.cartAxle -- 5144
			self.carryCartDocked = self.cartDocked -- 5145
			self:requestRoom("gate", "检查站出口") -- 5146
			self:flashSet("出检查站 · 城门", 1.2) -- 5147
		end -- 5147
		return -- 5149
	end -- 5149
	if self.room.key == "outside" then -- 5149
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5149
			self.carryCartAxle = self.cartAxle -- 5155
			self.carryCartDocked = self.cartDocked -- 5156
			self:requestRoom("village", "墙根走完") -- 5157
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5158
		end -- 5158
	end -- 5158
end -- 5141
function Play.prototype.aimAt(self, wx, wy) -- 5165
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5166
	self.aimX = s.x -- 5167
	self.aimY = s.y -- 5168
end -- 5165
function Play.prototype.shoot(self, a) -- 5171
	if self.isCampaign and self.reloadT > 0 then -- 5171
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5173
		return -- 5174
	end -- 5174
	local ox = a.x + a.facing * 8 -- 5176
	local muzzleY = a.y + a.h * 0.72 -- 5177
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5178
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5180
	local dx = aim.x - ox -- 5183
	local dy = aim.y - oy -- 5184
	local len = math.sqrt(dx * dx + dy * dy) -- 5185
	if len < 0.001 then -- 5185
		dx = a.facing -- 5187
		dy = 0 -- 5188
	else -- 5188
		dx = dx / len -- 5190
		dy = dy / len -- 5191
	end -- 5191
	if dx ~= 0 then -- 5191
		a.facing = dx > 0 and 1 or -1 -- 5194
	end -- 5194
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5197
	local hitEnemy = self:raycastEnemies(ray) -- 5198
	local tEnemy = hitEnemy.t -- 5199
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5200
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5201
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5202
	local tWall = solid.t -- 5203
	local rawEffect = self:consumeReloadEffect() -- 5205
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5206
	local reloadEffect = rawEffect -- 5207
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5209
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5210
	self.trace = { -- 5212
		x0 = ox, -- 5212
		y0 = oy, -- 5212
		x1 = ox + dx * t, -- 5212
		y1 = oy + dy * t, -- 5212
		hit = hit -- 5212
	} -- 5212
	self.traceT = 0.12 -- 5213
	self:applyFireDanger(ox) -- 5214
	local killed = false -- 5215
	if hit then -- 5215
		local i = hitEnemy.index -- 5217
		local e = self.enemies[i + 1] -- 5218
		local impactY = oy + dy * tEnemy -- 5219
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5220
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5221
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5221
			local pushRank = self:talentRank("push_force") -- 5223
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5224
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5225
			e.hitT = 0.3 -- 5226
			if reloadEffect == "push" then -- 5226
				local kb = 46 + 24 * pushRank -- 5228
				e.x = math.max( -- 5229
					self.room.minX + 20, -- 5229
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5229
				) -- 5229
				if pushRank > 0 then -- 5229
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5231
				end -- 5231
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5233
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5234
			else -- 5234
				self:flashSet( -- 5236
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5236
					0.8 -- 5236
				) -- 5236
			end -- 5236
			self:emit("shotResolved", { -- 5238
				hit = true, -- 5239
				enemyIndex = i, -- 5239
				enemyX = e.x, -- 5239
				aimX = aim.x, -- 5239
				aimY = aim.y, -- 5239
				impactX = ox + dx * t, -- 5240
				impactY = oy + dy * t, -- 5240
				shield = true -- 5240
			}) -- 5240
			self:beginReload() -- 5242
			return -- 5243
		end -- 5243
		e.alive = false -- 5245
		e.hitT = 0.4 -- 5246
		killed = true -- 5247
		self:flashSet("命中", 0.6) -- 5248
		self:dropFor(e) -- 5249
		local lpRank = self:talentRank("lantern_pierce") -- 5250
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5250
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5252
			self:blindNearby(e, blindRadius, i) -- 5253
		end -- 5253
		if reloadEffect == "push" then -- 5253
			local pushRank = self:talentRank("push_force") -- 5256
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5257
			if pushRank > 0 then -- 5257
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5259
			end -- 5259
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5261
		elseif reloadEffect == "echo" then -- 5261
			local echoRank = self:talentRank("echo_wide") -- 5263
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5264
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5265
		elseif reloadEffect == "light" then -- 5265
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5267
		end -- 5267
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5267
		self:damageProp(solid.box, 1) -- 5270
	else -- 5270
		self:flashSet("打空", 0.35) -- 5272
	end -- 5272
	if self.isCampaign then -- 5272
		self:beginReload() -- 5275
	end -- 5275
	self:emit("shotResolved", { -- 5277
		hit = hit, -- 5278
		enemyIndex = hit and hitEnemy.index or -1, -- 5279
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5280
		aimX = aim.x, -- 5281
		aimY = aim.y, -- 5282
		impactX = ox + dx * t, -- 5283
		impactY = oy + dy * t -- 5284
	}) -- 5284
end -- 5171
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5289
	local i = 0 -- 5290
	do -- 5290
		i = 0 -- 5291
		while i < #self.enemies do -- 5291
			do -- 5291
				if i == skipIndex then -- 5291
					goto __continue892 -- 5293
				end -- 5293
				local e = self.enemies[i + 1] -- 5295
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5295
					goto __continue892 -- 5297
				end -- 5297
				e.warnT = 0 -- 5299
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5300
				local pushDir = e.x >= center.x and 1 or -1 -- 5301
				e.x = math.max( -- 5302
					self.room.minX + 20, -- 5302
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5302
				) -- 5302
			end -- 5302
			::__continue892:: -- 5302
			i = i + 1 -- 5291
		end -- 5291
	end -- 5291
end -- 5289
function Play.prototype.applyFireDanger(self, shotX) -- 5307
	local ____temp_154 = self.isCampaign and self.run.joined -- 5308
	if ____temp_154 then -- 5308
		local ____opt_149 = self.room.campaign -- 5308
		local ____temp_153 = (____opt_149 and ____opt_149.chapter) == "S" -- 5309
		if not ____temp_153 then -- 5309
			local ____opt_151 = self.room.campaign -- 5309
			____temp_153 = (____opt_151 and ____opt_151.chapter) == "C" -- 5309
		end -- 5309
		____temp_154 = ____temp_153 -- 5308
	end -- 5308
	local isStorySc = ____temp_154 -- 5308
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5308
		return -- 5311
	end -- 5311
	local dangerX = shotX -- 5313
	local best = -1 -- 5314
	local bestD = 1000000000 -- 5315
	local i = 0 -- 5316
	do -- 5316
		i = 0 -- 5317
		while i < #self.enemies do -- 5317
			do -- 5317
				local e = self.enemies[i + 1] -- 5318
				if not e.alive then -- 5318
					goto __continue898 -- 5320
				end -- 5320
				local d = math.abs(e.x - self.partner.x) -- 5322
				if d < bestD then -- 5322
					bestD = d -- 5324
					best = i -- 5325
				end -- 5325
			end -- 5325
			::__continue898:: -- 5325
			i = i + 1 -- 5317
		end -- 5317
	end -- 5317
	if best >= 0 then -- 5317
		dangerX = self.enemies[best + 1].x -- 5329
	end -- 5329
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5329
		return -- 5333
	end -- 5333
	local exposed = self:childExposed(dangerX) -- 5335
	local before = self.escort.fear -- 5336
	local dangerId = self.nextDangerId -- 5337
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5338
	self.nextDangerId = self.nextDangerId + 1 -- 5339
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5340
	if after > before then -- 5340
		self:flashSet( -- 5342
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5342
			1 -- 5342
		) -- 5342
	elseif not exposed then -- 5342
		self:flashSet("枪声没够到她", 0.5) -- 5344
	end -- 5344
end -- 5307
function Play.prototype.childExposed(self, dangerX) -- 5349
	local c = self.partner -- 5350
	if not c.alive then -- 5350
		return false -- 5352
	end -- 5352
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5352
		self.boxes, -- 5355
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5355
	) then -- 5355
		return false -- 5356
	end -- 5356
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5356
		return false -- 5359
	end -- 5359
	local toDanger = dangerX - c.x -- 5361
	local toPlayer = self.player.x - c.x -- 5362
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5362
		return false -- 5365
	end -- 5365
	return true -- 5367
end -- 5349
function Play.prototype.raycastEnemies(self, ray) -- 5371
	local best = -1 -- 5372
	local bestI = -1 -- 5373
	do -- 5373
		local i = 0 -- 5374
		while i < #self.enemies do -- 5374
			do -- 5374
				local e = self.enemies[i + 1] -- 5375
				if not e.alive then -- 5375
					goto __continue913 -- 5377
				end -- 5377
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5379
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5380
				if t >= 0 and (best < 0 or t < best) then -- 5380
					best = t -- 5382
					bestI = i -- 5383
				end -- 5383
			end -- 5383
			::__continue913:: -- 5383
			i = i + 1 -- 5374
		end -- 5374
	end -- 5374
	return {t = best, index = bestI} -- 5386
end -- 5371
function Play.prototype.raycastWorld(self, ray) -- 5389
	return self:raycastSolid(ray).t -- 5390
end -- 5389
function Play.prototype.raycastSolid(self, ray) -- 5394
	local best = -1 -- 5395
	local bestBox = nil -- 5396
	for ____, box in ipairs(self.boxes) do -- 5397
		do -- 5397
			local ____temp_157 = box.broken == true or box.hidden == true -- 5398
			if not ____temp_157 then -- 5398
				local ____opt_155 = box.interact -- 5398
				____temp_157 = (____opt_155 and ____opt_155.kind) == "open_board" -- 5398
			end -- 5398
			if ____temp_157 then -- 5398
				goto __continue918 -- 5399
			end -- 5399
			local t = hitBox(ray, box) -- 5404
			if t > 2 and (best < 0 or t < best) then -- 5404
				best = t -- 5407
				bestBox = box -- 5408
			end -- 5408
		end -- 5408
		::__continue918:: -- 5408
	end -- 5408
	if ray.dy < 0 then -- 5408
		local t = -ray.y / ray.dy -- 5412
		if t >= 0 and (best < 0 or t < best) then -- 5412
			best = t -- 5414
			bestBox = nil -- 5415
		end -- 5415
	end -- 5415
	return {t = best, box = bestBox} -- 5418
end -- 5394
function Play.prototype.dropFor(self, e) -- 5422
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5422
		return -- 5424
	end -- 5424
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5424
		return -- 5427
	end -- 5427
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5429
	local ____self_pickups_158 = self.pickups -- 5429
	____self_pickups_158[#____self_pickups_158 + 1] = { -- 5430
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5431
		kind = e.drop, -- 5431
		x = e.x, -- 5431
		y = e.y, -- 5431
		depth = e.depth, -- 5432
		label = label .. " ×1" -- 5432
	} -- 5432
	self:log("掉落 " .. label) -- 5434
end -- 5422
function Play.prototype.damageProp(self, b, amount) -- 5438
	if b.breakable == nil or b.broken == true then -- 5438
		return -- 5440
	end -- 5440
	local ____b_breakable_159, ____hp_160 = b.breakable, "hp" -- 5440
	____b_breakable_159[____hp_160] = ____b_breakable_159[____hp_160] - amount -- 5442
	if b.breakable.hp > 0 then -- 5442
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5444
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5445
		return -- 5446
	end -- 5446
	b.broken = true -- 5448
	for ____, other in ipairs(self.boxes) do -- 5449
		if other.id ~= nil and other.id == b.id then -- 5449
			other.broken = true -- 5451
		end -- 5451
	end -- 5451
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5454
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5455
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5456
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5457
end -- 5438
function Play.prototype.slideDepth(self, a, distance) -- 5461
	a.depth = self:limitDepth(a, a.depth + distance) -- 5462
end -- 5461
function Play.prototype.limitDepth(self, a, target) -- 5465
	local road = self.room.depth -- 5466
	if road == nil or target == a.depth then -- 5466
		return a.depth -- 5468
	end -- 5468
	local next = math.max( -- 5470
		road.min, -- 5470
		math.min(road.max, target) -- 5470
	) -- 5470
	local half = a.w / 2 -- 5471
	for ____, b in ipairs(self.boxes) do -- 5472
		do -- 5472
			local footprint = b.depth -- 5473
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or a.x + half <= b.x0 or a.x - half >= b.x1 or a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5473
				goto __continue936 -- 5478
			end -- 5478
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5480
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5481
			if a.depth <= front and next > front then -- 5481
				next = front -- 5483
			elseif a.depth >= back and next < back then -- 5483
				next = back -- 5485
			end -- 5485
		end -- 5485
		::__continue936:: -- 5485
	end -- 5485
	return next -- 5488
end -- 5465
function Play.prototype.cartLatchBounds(self) -- 5492
	if self.room.key ~= "outside" or self.cartDocked then -- 5492
		return nil -- 5493
	end -- 5493
	local arch = self.room.arch -- 5494
	local halfWidth = self.room.cart.bodyW / 2 -- 5495
	local left = math.max(arch.x0, self.cartAxle - halfWidth) -- 5496
	local right = math.min(arch.x1, self.cartAxle + halfWidth) -- 5497
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5498
end -- 5492
function Play.prototype.slideX(self, a, dx) -- 5502
	local nx = a.x + dx -- 5503
	local half = a.w / 2 -- 5504
	local room = self.room -- 5505
	nx = math.max( -- 5506
		room.minX + half, -- 5506
		math.min(room.maxX - half, nx) -- 5506
	) -- 5506
	local i = 0 -- 5507
	do -- 5507
		i = 0 -- 5508
		while i < #self.boxes do -- 5508
			do -- 5508
				local b = self.boxes[i + 1] -- 5509
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5509
					goto __continue945 -- 5511
				end -- 5511
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5511
					goto __continue945 -- 5514
				end -- 5514
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5514
					goto __continue945 -- 5517
				end -- 5517
				if nx + half > b.x0 and nx - half < b.x1 then -- 5517
					if a.x <= b.x0 then -- 5517
						nx = b.x0 - half -- 5521
					elseif a.x >= b.x1 then -- 5521
						nx = b.x1 + half -- 5523
					else -- 5523
						nx = a.x -- 5525
					end -- 5525
				end -- 5525
			end -- 5525
			::__continue945:: -- 5525
			i = i + 1 -- 5508
		end -- 5508
	end -- 5508
	local latch = self:cartLatchBounds() -- 5529
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5529
		if a.x <= latch.x then -- 5529
			nx = latch.x - half -- 5533
		elseif a.x >= latch.x + latch.width then -- 5533
			nx = latch.x + latch.width + half -- 5535
		else -- 5535
			nx = a.x -- 5537
		end -- 5537
	end -- 5537
	local arch = room.arch -- 5544
	if arch.h > 0 and a.y < arch.y + arch.h - 0.001 and a.y + a.h > arch.y + arch.h + 0.001 then -- 5544
		local insideNow = a.x > arch.x0 and a.x < arch.x1 -- 5546
		if not insideNow and nx + half > arch.x0 and nx - half < arch.x1 then -- 5546
			if a.x <= arch.x0 then -- 5546
				nx = arch.x0 - half -- 5549
			elseif a.x >= arch.x1 then -- 5549
				nx = arch.x1 + half -- 5551
			end -- 5551
		end -- 5551
	end -- 5551
	a.x = nx -- 5555
end -- 5502
function Play.prototype.fallY(self, a, dt) -- 5559
	a.vy = a.vy - ____exports.GRAVITY * dt -- 5560
	if a.vy < -900 then -- 5560
		a.vy = -900 -- 5562
	end -- 5562
	local ny = a.y + a.vy * dt -- 5564
	local half = a.w / 2 -- 5565
	if a.vy <= 0 then -- 5565
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5568
		local ground = self:groundAt(a.x, a.y + 0.5 + reach, half, a.depth) -- 5569
		if ny <= ground then -- 5569
			ny = ground -- 5571
			a.vy = 0 -- 5572
			a.onGround = true -- 5573
		else -- 5573
			a.onGround = false -- 5575
		end -- 5575
	else -- 5575
		a.onGround = false -- 5578
		local i = 0 -- 5579
		do -- 5579
			i = 0 -- 5580
			while i < #self.boxes do -- 5580
				do -- 5580
					local b = self.boxes[i + 1] -- 5581
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5581
						goto __continue968 -- 5583
					end -- 5583
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5583
						goto __continue968 -- 5586
					end -- 5586
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5586
						goto __continue968 -- 5589
					end -- 5589
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5589
						ny = b.y0 - a.h -- 5592
						a.vy = 0 -- 5593
					end -- 5593
				end -- 5593
				::__continue968:: -- 5593
				i = i + 1 -- 5580
			end -- 5580
		end -- 5580
	end -- 5580
	a.y = ny -- 5597
end -- 5559
function Play.prototype.groundAt(self, x, ceiling, half, depth) -- 5601
	if depth == nil then -- 5601
		depth = 0 -- 5601
	end -- 5601
	local g = -9999 -- 5602
	local i = 0 -- 5603
	do -- 5603
		i = 0 -- 5604
		while i < #self.floors do -- 5604
			local f = self.floors[i + 1] -- 5605
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5605
				g = f.y1 -- 5607
			end -- 5607
			i = i + 1 -- 5604
		end -- 5604
	end -- 5604
	do -- 5604
		i = 0 -- 5610
		while i < #self.boxes do -- 5610
			do -- 5610
				local b = self.boxes[i + 1] -- 5611
				if b.broken == true or b.hidden == true or b.soft == true then -- 5611
					goto __continue978 -- 5613
				end -- 5613
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= ceiling and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5613
					g = b.y1 -- 5617
				end -- 5617
			end -- 5617
			::__continue978:: -- 5617
			i = i + 1 -- 5610
		end -- 5610
	end -- 5610
	return g -- 5620
end -- 5601
function Play.prototype.updateCamera(self, dt) -- 5623
	local p = self.player -- 5624
	local tx = p.x + p.facing * 30 -- 5625
	local ty = p.y + CAM_LOOK_UP -- 5626
	local k = math.min(1, CAM_FOLLOW * dt) -- 5627
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5628
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5629
end -- 5623
function Play.prototype.clampCamera(self, w, h) -- 5633
	local room = self.room -- 5634
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5635
	local spanX = room.maxX - room.minX -- 5636
	if spanX <= halfW * 2 then -- 5636
		self.cam.x = (room.minX + room.maxX) / 2 -- 5638
	else -- 5638
		self.cam.x = math.max( -- 5640
			room.minX + halfW, -- 5640
			math.min(room.maxX - halfW, self.cam.x) -- 5640
		) -- 5640
	end -- 5640
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5643
	local spanY = room.height -- 5644
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5645
	if spanY <= halfH * 2 then -- 5645
		self.cam.y = camY -- 5647
	else -- 5647
		self.cam.y = math.max( -- 5649
			camY, -- 5649
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5649
		) -- 5649
	end -- 5649
end -- 5633
function Play.prototype.flashSet(self, text, t) -- 5653
	self.flash = text -- 5654
	self.flashT = t -- 5655
end -- 5653
function Play.prototype.statusText(self) -- 5659
	local p = self.player -- 5660
	local parts = {} -- 5661
	local who = self.childMode and "小满" or "周戍" -- 5662
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5663
	if self.room.key == "prologue" then -- 5663
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5666
		if self.phase == "prologue-wake" then -- 5666
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5668
		elseif self.phase == "prologue-shadow" then -- 5668
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5670
		elseif self.phase == "prologue-escape" then -- 5670
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5672
		elseif self.phase == "prologue-hide" then -- 5672
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5674
		elseif self.phase == "prologue-wait" then -- 5674
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5676
		elseif self.phase == "prologue-give" then -- 5676
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5678
		else -- 5678
			parts[#parts + 1] = "跟随" -- 5680
		end -- 5680
		if self.paused then -- 5680
			parts[#parts + 1] = "已暂停" -- 5683
		end -- 5683
		return table.concat(parts, " · ") -- 5685
	end -- 5685
	if self.room.key == "street" then -- 5685
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5688
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5689
		if self.paused then -- 5689
			parts[#parts + 1] = "已暂停" -- 5691
		end -- 5691
		return table.concat(parts, " · ") -- 5693
	end -- 5693
	if self.room.key == "gate" then -- 5693
		local ____temp_161 -- 5696
		if self.room.story == nil then -- 5696
			____temp_161 = nil -- 5696
		else -- 5696
			____temp_161 = self.room.story.gate -- 5696
		end -- 5696
		local g = ____temp_161 -- 5696
		if g ~= nil then -- 5696
			parts[#parts + 1] = self:gateLabel() -- 5698
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5699
				0, -- 5700
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5700
			))) .. " 秒" -- 5700
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5701
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5702
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5703
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5704
			if self.gateFailCount > 0 then -- 5704
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5706
			end -- 5706
			if self.flash ~= "" then -- 5706
				parts[#parts + 1] = self.flash -- 5709
			end -- 5709
		end -- 5709
		if self.paused then -- 5709
			parts[#parts + 1] = "已暂停" -- 5713
		end -- 5713
		return table.concat(parts, " · ") -- 5715
	end -- 5715
	if self.room.key == "forest" then -- 5715
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5718
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5719
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5720
		if self.caughtT > 0 then -- 5720
			parts[#parts + 1] = "复位中" -- 5722
		end -- 5722
		if self.paused then -- 5722
			parts[#parts + 1] = "已暂停" -- 5725
		end -- 5725
		return table.concat(parts, " · ") -- 5727
	end -- 5727
	if self.room.key == "tower" then -- 5727
		if self.phase == "tower-wait" then -- 5727
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5731
		elseif self.phase == "tower-knock" then -- 5731
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5733
		elseif self.phase == "tower-enter" then -- 5733
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5735
		elseif self.phase == "tower-desk" then -- 5735
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5737
		elseif self.phase == "tower-given" then -- 5737
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5739
		else -- 5739
			parts[#parts + 1] = "片尾" -- 5741
		end -- 5741
		if self.paused then -- 5741
			parts[#parts + 1] = "已暂停" -- 5744
		end -- 5744
		return table.concat(parts, " · ") -- 5746
	end -- 5746
	if self.room.key == "village" then -- 5746
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5749
		if self.hasBottle then -- 5749
			parts[#parts + 1] = "有瓶" -- 5751
		elseif self.bottleFly ~= nil then -- 5751
			parts[#parts + 1] = "瓶在飞" -- 5753
		else -- 5753
			parts[#parts + 1] = "空手" -- 5755
		end -- 5755
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5757
		if self.scavChase then -- 5757
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5759
		end -- 5759
		if self.passed then -- 5759
			parts[#parts + 1] = "已过通行线" -- 5762
		end -- 5762
		if self.paused then -- 5762
			parts[#parts + 1] = "已暂停" -- 5765
		end -- 5765
		return table.concat(parts, " · ") -- 5767
	end -- 5767
	local isChild = self.childMode -- 5770
	if isChild then -- 5770
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5772
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5773
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5774
	else -- 5774
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5776
		if p.rollT > 0 then -- 5776
			parts[#parts + 1] = "翻滚中" -- 5778
		end -- 5778
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5780
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5781
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5782
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5783
	end -- 5783
	if self.checkpoint >= 0 then -- 5783
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5786
	end -- 5786
	if self.paused then -- 5786
		parts[#parts + 1] = "已暂停" -- 5789
	end -- 5789
	return table.concat(parts, " · ") -- 5791
end -- 5659
function Play.prototype.aliveEnemies(self) -- 5795
	local n = 0 -- 5796
	local i = 0 -- 5797
	do -- 5797
		i = 0 -- 5798
		while i < #self.enemies do -- 5798
			if self.enemies[i + 1].alive then -- 5798
				n = n + 1 -- 5800
			end -- 5800
			i = i + 1 -- 5798
		end -- 5798
	end -- 5798
	return n -- 5803
end -- 5795
function Play.prototype.threatened(self) -- 5808
	do -- 5808
		local i = 0 -- 5809
		while i < #self.enemies do -- 5809
			local e = self.enemies[i + 1] -- 5810
			if e.alive and e.warnT > 0 then -- 5810
				return true -- 5812
			end -- 5812
			i = i + 1 -- 5809
		end -- 5809
	end -- 5809
	return false -- 5815
end -- 5808
function Play.prototype.gateSecondsLeft(self) -- 5818
	local ____temp_162 -- 5819
	if self.room.story == nil then -- 5819
		____temp_162 = nil -- 5819
	else -- 5819
		____temp_162 = self.room.story.gate -- 5819
	end -- 5819
	local g = ____temp_162 -- 5819
	if g == nil then -- 5819
		return 0 -- 5821
	end -- 5821
	return math.max( -- 5823
		0, -- 5823
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5823
	) -- 5823
end -- 5818
function Play.prototype.gateLabel(self) -- 5826
	if self.phase == "gate-idle" then -- 5826
		return "待就位" -- 5828
	end -- 5828
	if self.phase == "gate-hold" then -- 5828
		return "守点中" -- 5831
	end -- 5831
	if self.phase == "gate-send" then -- 5831
		return "送别" -- 5834
	end -- 5834
	if self.phase == "gate-farewell" then -- 5834
		return "嘱咐 " .. tostring(self.phaseTick) -- 5837
	end -- 5837
	if self.phase == "gate-count" then -- 5837
		return "数数 " .. tostring(self.countTick) -- 5840
	end -- 5840
	return "她走" -- 5842
end -- 5826
function Play.prototype.dogLabel(self) -- 5846
	if self.dogState == "ear" then -- 5846
		return "转耳" -- 5848
	end -- 5848
	if self.dogState == "chase" then -- 5848
		return "追" -- 5851
	end -- 5851
	if self.dogState == "sniff" then -- 5851
		return "停" -- 5854
	end -- 5854
	if self.dogState == "back" then -- 5854
		return "回线" -- 5857
	end -- 5857
	return "巡逻" -- 5859
end -- 5846
function Play.prototype.doorXOf(self) -- 5862
	local ____temp_163 -- 5863
	if self.room.story == nil then -- 5863
		____temp_163 = nil -- 5863
	else -- 5863
		____temp_163 = self.room.story.tower -- 5863
	end -- 5863
	local t = ____temp_163 -- 5863
	return t == nil and 0 or t.doorX -- 5864
end -- 5862
function Play.prototype.scavLabel(self) -- 5868
	if self.scavState == "chase" then -- 5868
		return "追" -- 5870
	end -- 5870
	if self.scavState == "turn" then -- 5870
		return "转头" -- 5873
	end -- 5873
	if self.scavState == "walk" then -- 5873
		return "赶来" -- 5876
	end -- 5876
	if self.scavState == "stall" then -- 5876
		return "停住" -- 5879
	end -- 5879
	if self.scavState == "back" then -- 5879
		return "回位" -- 5882
	end -- 5882
	return "巡逻" -- 5884
end -- 5868
function Play.prototype.hintText(self) -- 5888
	if self.paused then -- 5888
		return "Esc 继续 · R 重置" -- 5890
	end -- 5890
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 5890
		if self:threatened() then -- 5890
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 5896
		end -- 5896
		if self.coverHug then -- 5896
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 5899
		end -- 5899
		if self.coverNear then -- 5899
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 5902
		end -- 5902
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 5904
	end -- 5904
	if self.flash ~= "" then -- 5904
		return self.flash -- 5907
	end -- 5907
	if self.room.key == "prologue" then -- 5907
		if self.phase == "prologue-wake" then -- 5907
			return "父亲在门外唤 · 小满睁眼" -- 5911
		end -- 5911
		if self.phase == "prologue-shadow" then -- 5911
			return "墙上两道人影 · 碗滚到脚边" -- 5914
		end -- 5914
		if self.phase == "prologue-escape" then -- 5914
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 5917
		end -- 5917
		if self.phase == "prologue-hide" then -- 5917
			return "柜门合上 · 屏住呼吸" -- 5920
		end -- 5920
		if self.phase == "prologue-wait" then -- 5920
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 5923
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 5924
		end -- 5924
		if self.phase == "prologue-give" then -- 5924
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 5927
		end -- 5927
		return "她跟着你了 · 两人一起走到门口 680" -- 5929
	end -- 5929
	if self.room.key == "street" then -- 5929
		if self:aliveEnemies() > 0 then -- 5929
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 5933
		end -- 5933
		return "清完了 · 两人一起走到右边检查站入口 900" -- 5935
	end -- 5935
	if self.room.key == "gate" then -- 5935
		local ____temp_164 -- 5938
		if self.room.story == nil then -- 5938
			____temp_164 = nil -- 5938
		else -- 5938
			____temp_164 = self.room.story.gate -- 5938
		end -- 5938
		local g = ____temp_164 -- 5938
		if g ~= nil then -- 5938
			if self.phase == "gate-idle" then -- 5938
				if self.gateNeedConfirm then -- 5938
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 5942
				end -- 5942
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 5944
			end -- 5944
			if self.phase == "gate-hold" then -- 5944
				if self.coveredFlash > 0 then -- 5944
					return "掩体挡下了这一枪 · 别露头" -- 5948
				end -- 5948
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 5950
			end -- 5950
			if self.phase == "gate-send" then -- 5950
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 5953
			end -- 5953
			if self.phase == "gate-farewell" then -- 5953
				return "城门送别 · 嘱咐她慢慢数到二十" -- 5956
			end -- 5956
			if self.phase == "gate-count" then -- 5956
				if self.countTick >= ____exports.GATE_COUNT_END then -- 5956
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 5960
				end -- 5960
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 5962
			end -- 5962
			return "她自己走 · 跟着出城门 1120" -- 5964
		end -- 5964
	end -- 5964
	if self.room.key == "forest" then -- 5964
		if self.dogState == "chase" then -- 5964
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 5969
		end -- 5969
		if self.dogState == "ear" then -- 5969
			return "狗转耳朵了 · 停下或蹲下别出声" -- 5972
		end -- 5972
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 5974
	end -- 5974
	if self.room.key == "tower" then -- 5974
		if self.phase == "tower-wait" then -- 5974
			return "走到门前 445 点一次 E 敲两下" -- 5978
		end -- 5978
		if self.phase == "tower-knock" then -- 5978
			return "敲两下 · 等门开" -- 5981
		end -- 5981
		if self.phase == "tower-given" then -- 5981
			return "递交针套和纸条 · 看登记簿最后一行" -- 5984
		end -- 5984
		return "片尾 · 点 E 再玩一次，回到序章" -- 5986
	end -- 5986
	if self.room.key == "village" then -- 5986
		if self.bottleFly ~= nil then -- 5986
			return "等瓶子落地 · 触地才发声" -- 5990
		end -- 5990
		if self.hasBottle then -- 5990
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 5993
		end -- 5993
		if self.passed then -- 5993
			return "已过第一院 · R 重置可再来一遍" -- 5996
		end -- 5996
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 5998
	end -- 5998
	if self.room.key == "outside" then -- 5998
		if self.focusCart then -- 5998
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6002
		end -- 6002
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6004
	end -- 6004
	if self.escort.state == "frozen" then -- 6004
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6004
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6008
		end -- 6008
		return "小满吓住了 · 走过去，靠近再点 E" -- 6010
	end -- 6010
	if self.escort.state == "calming" then -- 6010
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6013
	end -- 6013
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6015
end -- 5888
function Play.prototype.isPartyActorVisible(self, actor) -- 6021
	if self.room.key ~= "prologue" then -- 6021
		return true -- 6023
	end -- 6023
	repeat -- 6023
		local ____switch1100 = self.phase -- 6023
		local ____cond1100 = ____switch1100 == "prologue-wake" or ____switch1100 == "prologue-shadow" or ____switch1100 == "prologue-escape" -- 6023
		if ____cond1100 then -- 6023
			return actor ~= (self.childMode and self.partner or self.player) -- 6029
		end -- 6029
		____cond1100 = ____cond1100 or ____switch1100 == "prologue-hide" -- 6029
		if ____cond1100 then -- 6029
			return false -- 6031
		end -- 6031
		____cond1100 = ____cond1100 or (____switch1100 == "prologue-wait" or ____switch1100 == "prologue-well" or ____switch1100 == "prologue-give") -- 6031
		if ____cond1100 then -- 6031
			return actor ~= (self.childMode and self.player or self.partner) -- 6035
		end -- 6035
		do -- 6035
			return true -- 6037
		end -- 6037
	until true -- 6037
end -- 6021
function Play.prototype.draw(self, draw, w, h) -- 6041
	self.viewW = w -- 6042
	self.viewH = h -- 6043
	self.view = ____exports.computeViewport(w, h) -- 6044
	self:clampCamera(w, h) -- 6045
	draw:clear() -- 6046
	draw:drawRect( -- 6048
		Rect(0, 0, w, h), -- 6048
		BG_VOID -- 6048
	) -- 6048
	local box = self:canvasRect(w, h) -- 6049
	draw:drawRect(box, BG_FAR) -- 6050
	draw:drawRect( -- 6051
		Rect(box.x, box.y + box.height * 0.38, box.width, box.height * 0.62), -- 6051
		BG_MID -- 6051
	) -- 6051
	self:drawFloors(draw, w, h) -- 6053
	self:drawSolids(draw, w, h) -- 6054
	self:drawZones(draw, w, h) -- 6055
	self:drawArch(draw, w, h) -- 6056
	self:drawCart(draw, w, h) -- 6057
	self:drawCampaignProps(draw, w, h) -- 6058
	self:drawActors(draw, w, h) -- 6059
	self:drawTrace(draw, w, h) -- 6060
	self:drawAim(draw, w, h) -- 6061
end -- 6041
function Play.prototype.canvasRect(self, w, h) -- 6065
	local v = self.view -- 6066
	return Rect(v.ox, v.oy, ____exports.LOGIC_W * v.zoom, ____exports.LOGIC_H * v.zoom) -- 6067
end -- 6065
function Play.prototype.px(self, n) -- 6071
	return n * self.view.zoom -- 6072
end -- 6071
function Play.prototype.sx(self, wx, w) -- 6076
	local v = self.view -- 6077
	local lx = math.floor((wx - self.cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2 + 0.5) -- 6078
	return v.ox + lx * v.zoom -- 6079
end -- 6076
function Play.prototype.sy(self, wy, h) -- 6083
	local v = self.view -- 6084
	local ly = math.floor((wy - self.cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2 + 0.5) -- 6085
	return v.oy + ly * v.zoom -- 6086
end -- 6083
function Play.prototype.drawBox(self, draw, w, h, x0, x1, y0, y1, color) -- 6089
	local px0 = self:sx(x0, w) -- 6090
	local px1 = self:sx(x1, w) -- 6091
	local py0 = self:sy(y0, h) -- 6092
	local py1 = self:sy(y1, h) -- 6093
	if px1 <= px0 or py1 <= py0 then -- 6093
		return -- 6095
	end -- 6095
	draw:drawRect( -- 6097
		Rect(px0, py0, px1 - px0, py1 - py0), -- 6097
		color -- 6097
	) -- 6097
end -- 6089
function Play.prototype.drawFloors(self, draw, w, h) -- 6100
	local i = 0 -- 6101
	do -- 6101
		i = 0 -- 6102
		while i < #self.room.floors do -- 6102
			local f = self.room.floors[i + 1] -- 6103
			local ____temp_165 -- 6104
			if f.y == 0 then -- 6104
				____temp_165 = self.room.depth -- 6104
			else -- 6104
				____temp_165 = nil -- 6104
			end -- 6104
			local road = ____temp_165 -- 6104
			local y = self:sy(f.y + (road and road.min or 0), h) -- 6105
			local x0 = self:sx(f.x0, w) -- 6106
			local x1 = self:sx(f.x1, w) -- 6107
			local deck = self:px(5) -- 6108
			if road ~= nil then -- 6108
				local back = self:sy(f.y + road.max, h) -- 6110
				draw:drawRect( -- 6111
					Rect(x0, y, x1 - x0, back - y), -- 6111
					FLOOR_DECK, -- 6111
					self:px(1), -- 6111
					SOLID_EDGE -- 6111
				) -- 6111
			end -- 6111
			draw:drawRect( -- 6113
				Rect(x0, y - deck, x1 - x0, deck), -- 6113
				FLOOR_DECK -- 6113
			) -- 6113
			draw:drawSegment( -- 6114
				Vec2(x0, y), -- 6114
				Vec2(x1, y), -- 6114
				self:px(1), -- 6114
				GROUND -- 6114
			) -- 6114
			i = i + 1 -- 6102
		end -- 6102
	end -- 6102
end -- 6100
function Play.prototype.drawSolids(self, draw, w, h) -- 6118
	local i = 0 -- 6119
	do -- 6119
		i = 0 -- 6120
		while i < #self.boxes do -- 6120
			do -- 6120
				local b = self.boxes[i + 1] -- 6121
				local ____temp_170 = b.id == "braced_shield" or b.hidden == true -- 6122
				if not ____temp_170 then -- 6122
					local ____opt_168 = b.interact -- 6122
					____temp_170 = (____opt_168 and ____opt_168.kind) == "open_board" -- 6122
				end -- 6122
				if ____temp_170 then -- 6122
					goto __continue1114 -- 6123
				end -- 6123
				if b.broken == true then -- 6123
					if b.breakable ~= nil then -- 6123
						local gy = self:sy(b.y0, h) -- 6128
						local rgb = b.breakable.kind == "basket_wall" and Color(0.52, 0.42, 0.28, 1) or Color(0.46, 0.34, 0.22, 1) -- 6129
						local k = 0 -- 6130
						do -- 6130
							k = 0 -- 6131
							while k < 3 do -- 6131
								local gx = self:sx(b.x0 + (b.x1 - b.x0) * (0.2 + k * 0.3), w) -- 6132
								draw:drawSegment( -- 6133
									Vec2( -- 6133
										gx - self:px(4), -- 6133
										gy + self:px(k % 2) -- 6133
									), -- 6133
									Vec2( -- 6133
										gx + self:px(5), -- 6133
										gy + self:px(k % 2) -- 6133
									), -- 6133
									self:px(1), -- 6133
									rgb -- 6133
								) -- 6133
								k = k + 1 -- 6131
							end -- 6131
						end -- 6131
					end -- 6131
					goto __continue1114 -- 6136
				end -- 6136
				local ____opt_171 = b.depth -- 6136
				local front = ____opt_171 and ____opt_171.min or 0 -- 6138
				local ____opt_173 = b.depth -- 6138
				local back = ____opt_173 and ____opt_173.max or 0 -- 6139
				local fill = SOLID_FILL -- 6140
				local line = SOLID_EDGE -- 6141
				if b.soft == true then -- 6141
					fill = SOFT -- 6143
					line = SOFT_LINE -- 6144
				elseif b.breakable ~= nil then -- 6144
					line = DANGER_LINE -- 6146
					fill = Color(0.3, 0.24, 0.16, 1) -- 6147
				elseif b.interact ~= nil then -- 6147
					line = PASS_LINE -- 6149
				end -- 6149
				self:drawBox( -- 6151
					draw, -- 6151
					w, -- 6151
					h, -- 6151
					b.x0, -- 6151
					b.x1, -- 6151
					b.y0 + front, -- 6151
					b.y1 + back, -- 6151
					fill -- 6151
				) -- 6151
				draw:drawSegment( -- 6152
					Vec2( -- 6152
						self:sx(b.x0, w), -- 6152
						self:sy(b.y1 + front, h) -- 6152
					), -- 6152
					Vec2( -- 6153
						self:sx(b.x1, w), -- 6153
						self:sy(b.y1 + front, h) -- 6153
					), -- 6153
					self:px(1), -- 6153
					line -- 6153
				) -- 6153
				if b.breakable ~= nil then -- 6153
					local cxp = self:sx((b.x0 + b.x1) / 2, w) -- 6156
					local cyp = self:sy(b.y1 + front, h) -- 6157
					draw:drawSegment( -- 6158
						Vec2( -- 6158
							cxp - self:px(4), -- 6158
							cyp + self:px(1) -- 6158
						), -- 6158
						Vec2( -- 6158
							cxp + self:px(3), -- 6158
							cyp + self:px(5) -- 6158
						), -- 6158
						self:px(1), -- 6158
						line -- 6158
					) -- 6158
				end -- 6158
			end -- 6158
			::__continue1114:: -- 6158
			i = i + 1 -- 6120
		end -- 6120
	end -- 6120
end -- 6118
function Play.prototype.drawCampaignProps(self, draw, w, h) -- 6164
	local i = 0 -- 6165
	do -- 6165
		i = 0 -- 6166
		while i < #self.pickups do -- 6166
			do -- 6166
				local pk = self.pickups[i + 1] -- 6167
				if self.run.taken[pk.id] == true then -- 6167
					goto __continue1126 -- 6169
				end -- 6169
				local gy = pk.y + (pk.depth or 0) -- 6171
				local bob = math.sin((self.run.ticks + pk.x) * 0.12) * 2 -- 6172
				draw:drawRect( -- 6173
					Rect( -- 6173
						self:sx(pk.x - 5, w), -- 6173
						self:sy(gy + 12 + bob, h), -- 6173
						self:px(10), -- 6173
						self:px(10) -- 6173
					), -- 6173
					Color(0.84, 0.7, 0.3, 1) -- 6174
				) -- 6174
				draw:drawSegment( -- 6175
					Vec2( -- 6175
						self:sx(pk.x - 5, w), -- 6175
						self:sy(gy + 12 + bob, h) -- 6175
					), -- 6175
					Vec2( -- 6176
						self:sx(pk.x + 5, w), -- 6176
						self:sy(gy + 12 + bob, h) -- 6176
					), -- 6176
					self:px(1), -- 6176
					Color(0.95, 0.86, 0.52, 1) -- 6176
				) -- 6176
			end -- 6176
			::__continue1126:: -- 6176
			i = i + 1 -- 6166
		end -- 6166
	end -- 6166
	if self.bracedShield ~= nil then -- 6166
		local sh = self.bracedShield -- 6179
		draw:drawRect( -- 6180
			Rect( -- 6180
				self:sx(sh.x - sh.w / 2, w), -- 6180
				self:sy(sh.y, h), -- 6180
				self:px(sh.w), -- 6180
				self:px(sh.h) -- 6180
			), -- 6180
			Color(0.42, 0.4, 0.34, 1) -- 6181
		) -- 6181
		draw:drawSegment( -- 6182
			Vec2( -- 6182
				self:sx(sh.x - sh.w / 2, w), -- 6182
				self:sy(sh.y + sh.h, h) -- 6182
			), -- 6182
			Vec2( -- 6183
				self:sx(sh.x + sh.w / 2, w), -- 6183
				self:sy(sh.y + sh.h, h) -- 6183
			), -- 6183
			self:px(1), -- 6183
			Color(0.74, 0.72, 0.62, 1) -- 6183
		) -- 6183
	end -- 6183
end -- 6164
function Play.prototype.drawZones(self, draw, w, h) -- 6187
	local i = 0 -- 6188
	do -- 6188
		i = 0 -- 6189
		while i < #self.room.zones do -- 6189
			local z = self.room.zones[i + 1] -- 6190
			local fill = DANGER -- 6191
			local line = DANGER_LINE -- 6192
			if z.tint == 2 then -- 6192
				fill = SOFT -- 6194
				line = SOFT_LINE -- 6195
			elseif z.tint == 3 then -- 6195
				fill = BRICK -- 6197
				line = BRICK_LINE -- 6198
			elseif z.tint == 4 then -- 6198
				fill = PASS -- 6200
				line = PASS_LINE -- 6201
			end -- 6201
			self:drawBox( -- 6203
				draw, -- 6203
				w, -- 6203
				h, -- 6203
				z.x0, -- 6203
				z.x1, -- 6203
				z.y, -- 6203
				z.y + z.h, -- 6203
				fill -- 6203
			) -- 6203
			draw:drawSegment( -- 6204
				Vec2( -- 6204
					self:sx(z.x0, w), -- 6204
					self:sy(z.y, h) -- 6204
				), -- 6204
				Vec2( -- 6204
					self:sx(z.x0, w), -- 6204
					self:sy(z.y + z.h, h) -- 6204
				), -- 6204
				self:px(1), -- 6204
				line -- 6204
			) -- 6204
			draw:drawSegment( -- 6205
				Vec2( -- 6205
					self:sx(z.x1, w), -- 6205
					self:sy(z.y, h) -- 6205
				), -- 6205
				Vec2( -- 6205
					self:sx(z.x1, w), -- 6205
					self:sy(z.y + z.h, h) -- 6205
				), -- 6205
				self:px(1), -- 6205
				line -- 6205
			) -- 6205
			i = i + 1 -- 6189
		end -- 6189
	end -- 6189
end -- 6187
function Play.prototype.drawArch(self, draw, w, h) -- 6209
	local a = self.room.arch -- 6210
	if a.h <= 0 then -- 6210
		return -- 6212
	end -- 6212
	self:drawBox( -- 6214
		draw, -- 6214
		w, -- 6214
		h, -- 6214
		a.x0, -- 6214
		a.x1, -- 6214
		a.y, -- 6214
		a.y + a.h, -- 6214
		HOLE_FILL -- 6214
	) -- 6214
	draw:drawSegment( -- 6215
		Vec2( -- 6215
			self:sx(a.x0, w), -- 6215
			self:sy(a.y + a.h, h) -- 6215
		), -- 6215
		Vec2( -- 6215
			self:sx(a.x1, w), -- 6215
			self:sy(a.y + a.h, h) -- 6215
		), -- 6215
		self:px(1), -- 6215
		SOLID_EDGE -- 6215
	) -- 6215
	draw:drawSegment( -- 6216
		Vec2( -- 6216
			self:sx(a.x0, w), -- 6216
			self:sy(a.y, h) -- 6216
		), -- 6216
		Vec2( -- 6216
			self:sx(a.x0, w), -- 6216
			self:sy(a.y + a.h, h) -- 6216
		), -- 6216
		self:px(1), -- 6216
		SOLID_EDGE -- 6216
	) -- 6216
	draw:drawSegment( -- 6217
		Vec2( -- 6217
			self:sx(a.x1, w), -- 6217
			self:sy(a.y, h) -- 6217
		), -- 6217
		Vec2( -- 6217
			self:sx(a.x1, w), -- 6217
			self:sy(a.y + a.h, h) -- 6217
		), -- 6217
		self:px(1), -- 6217
		SOLID_EDGE -- 6217
	) -- 6217
end -- 6209
function Play.prototype.drawCart(self, draw, w, h) -- 6220
	local c = self.room.cart -- 6221
	if c.bodyW <= 0 then -- 6221
		return -- 6223
	end -- 6223
	drawCartShape( -- 6225
		draw, -- 6225
		self, -- 6225
		w, -- 6225
		h, -- 6225
		c, -- 6225
		self.cartAxle -- 6225
	) -- 6225
	draw:drawRect( -- 6226
		Rect( -- 6226
			self:sx(self.cartAxle + c.handleOffset, w) - self:px(1), -- 6226
			self:sy(c.baseY + (c.depth or 0) + 40, h), -- 6226
			self:px(2), -- 6226
			self:px(40) -- 6226
		), -- 6226
		STAND -- 6226
	) -- 6226
end -- 6220
function Play.prototype.drawActors(self, draw, w, h) -- 6229
	local p = self.player -- 6230
	local isChild = self.childMode -- 6231
	local footY = p.y + p.depth * DEPTH_Y_SCALE -- 6232
	if self:isPartyActorVisible(p) then -- 6232
		if p.covered then -- 6232
			local edge = p.x + p.facing * (p.w / 2 + 2) -- 6236
			draw:drawSegment( -- 6237
				Vec2( -- 6237
					self:sx(edge, w), -- 6237
					self:sy(footY + 8, h) -- 6237
				), -- 6237
				Vec2( -- 6237
					self:sx(edge, w), -- 6237
					self:sy(footY + p.h * 0.62, h) -- 6237
				), -- 6237
				self:px(2), -- 6237
				STAND -- 6237
			) -- 6237
			draw:drawSegment( -- 6239
				Vec2( -- 6239
					self:sx(p.x - 8, w), -- 6239
					self:sy(footY + p.h + 3, h) -- 6239
				), -- 6239
				Vec2( -- 6239
					self:sx(p.x + 8, w), -- 6239
					self:sy(footY + p.h + 3, h) -- 6239
				), -- 6239
				self:px(2), -- 6239
				STAND -- 6239
			) -- 6239
		elseif self.coverNear and not isChild then -- 6239
			draw:drawRect( -- 6242
				Rect( -- 6242
					self:sx(p.x - 3, w), -- 6242
					self:sy(footY + 1, h), -- 6242
					self:px(3), -- 6242
					self:px(3) -- 6242
				), -- 6242
				STAND -- 6242
			) -- 6242
		end -- 6242
		drawFigure( -- 6244
			draw, -- 6244
			self, -- 6244
			w, -- 6244
			h, -- 6244
			p, -- 6244
			isChild and CHILD_BODY or SOLDIER_BODY, -- 6244
			isChild and CHILD_HEAD or SOLDIER_HEAD -- 6244
		) -- 6244
	end -- 6244
	local q = self.partner -- 6246
	if q.alive and self:isPartyActorVisible(q) then -- 6246
		local childPartner = q.w == CHILD_W -- 6248
		drawFigure( -- 6249
			draw, -- 6249
			self, -- 6249
			w, -- 6249
			h, -- 6249
			q, -- 6249
			childPartner and CHILD_BODY or SOLDIER_BODY, -- 6249
			childPartner and CHILD_HEAD or SOLDIER_HEAD -- 6249
		) -- 6249
	end -- 6249
	local i = 0 -- 6251
	do -- 6251
		i = 0 -- 6252
		while i < #self.enemies do -- 6252
			local e = self.enemies[i + 1] -- 6253
			local col = e.alive and ENEMY_BODY or ENEMY_DEAD -- 6254
			local enemyY = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6255
			self:drawBox( -- 6256
				draw, -- 6256
				w, -- 6256
				h, -- 6256
				e.x - e.w / 2, -- 6256
				e.x + e.w / 2, -- 6256
				enemyY, -- 6256
				enemyY + e.h, -- 6256
				col -- 6256
			) -- 6256
			if e.alive then -- 6256
				local ef = p.x >= e.x and 1 or -1 -- 6258
				if e.kind == "shield" then -- 6258
					local sh = (e.shieldHp or 0) > 0 -- 6260
					draw:drawRect( -- 6261
						Rect( -- 6261
							self:sx(e.x + ef * (e.w / 2 + 2) - 3, w), -- 6261
							self:sy(enemyY, h), -- 6261
							self:px(6), -- 6261
							self:px(64) -- 6261
						), -- 6261
						sh and Color(0.46, 0.44, 0.38, 1) or Color(0.28, 0.26, 0.22, 1) -- 6262
					) -- 6262
				elseif e.kind == "breaker" then -- 6262
					draw:drawSegment( -- 6264
						Vec2( -- 6264
							self:sx(e.x + ef * 12, w), -- 6264
							self:sy(enemyY + 8, h) -- 6264
						), -- 6264
						Vec2( -- 6265
							self:sx(e.x + ef * 22, w), -- 6265
							self:sy(enemyY + 46, h) -- 6265
						), -- 6265
						self:px(3), -- 6265
						Color(0.5, 0.36, 0.22, 1) -- 6265
					) -- 6265
				end -- 6265
			end -- 6265
			if e.alive and e.warnT > 0 then -- 6265
				local gunX = self:sx(e.x, w) -- 6270
				local gunY = self:sy(enemyY + e.h * 0.72, h) -- 6271
				local aimX = self:sx(p.x, w) -- 6272
				local aimY = self:sy(footY + p.h * 0.55, h) -- 6273
				local seg = 8 -- 6274
				local s = 0 -- 6275
				do -- 6275
					s = 0 -- 6276
					while s < seg do -- 6276
						local t0 = s / seg -- 6277
						local t1 = (s + 1) / seg -- 6278
						draw:drawSegment( -- 6279
							Vec2(gunX + (aimX - gunX) * t0, gunY + (aimY - gunY) * t0), -- 6280
							Vec2(gunX + (aimX - gunX) * t1, gunY + (aimY - gunY) * t1), -- 6281
							self:px(1), -- 6282
							DANGER -- 6282
						) -- 6282
						s = s + 2 -- 6276
					end -- 6276
				end -- 6276
			end -- 6276
			i = i + 1 -- 6252
		end -- 6252
	end -- 6252
	local k = 0 -- 6287
	do -- 6287
		k = 0 -- 6288
		while k < #self.room.marks do -- 6288
			do -- 6288
				local m = self.room.marks[k + 1] -- 6289
				if m.kind ~= 0 then -- 6289
					goto __continue1153 -- 6291
				end -- 6291
				local on = self.checkpoint == m.x -- 6293
				local x = self:sx(m.x, w) -- 6294
				local y = self:sy(m.y, h) -- 6295
				draw:drawSegment( -- 6296
					Vec2(x, y), -- 6296
					Vec2( -- 6296
						x, -- 6296
						y + self:px(35) -- 6296
					), -- 6296
					self:px(1), -- 6296
					on and CHECK or INK_DIM -- 6296
				) -- 6296
				draw:drawDot( -- 6297
					Vec2( -- 6297
						x, -- 6297
						y + self:px(35) -- 6297
					), -- 6297
					self:px(2), -- 6297
					on and CHECK or INK_DIM -- 6297
				) -- 6297
			end -- 6297
			::__continue1153:: -- 6297
			k = k + 1 -- 6288
		end -- 6288
	end -- 6288
	local j = 0 -- 6301
	do -- 6301
		j = 0 -- 6302
		while j < #self.room.marks do -- 6302
			do -- 6302
				local m = self.room.marks[j + 1] -- 6303
				if m.kind ~= 1 and m.kind ~= 4 and m.kind ~= 5 then -- 6303
					goto __continue1156 -- 6305
				end -- 6305
				if m.kind == 1 and self.room.key ~= "checkpoint" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "tower" then -- 6305
					goto __continue1156 -- 6309
				end -- 6309
				local col = STAND -- 6311
				if m.kind == 4 then -- 6311
					col = PASS_LINE -- 6313
				elseif m.kind == 5 then -- 6313
					col = BRICK_LINE -- 6315
				end -- 6315
				local mx = self:sx(m.x, w) -- 6317
				local my = self:sy(m.y, h) -- 6318
				draw:drawSegment( -- 6319
					Vec2(mx, my), -- 6319
					Vec2( -- 6319
						mx, -- 6319
						my + self:px(24) -- 6319
					), -- 6319
					self:px(1), -- 6319
					col -- 6319
				) -- 6319
			end -- 6319
			::__continue1156:: -- 6319
			j = j + 1 -- 6302
		end -- 6302
	end -- 6302
	local t = 0 -- 6322
	do -- 6322
		t = 0 -- 6323
		while t < #self.room.marks do -- 6323
			do -- 6323
				local m = self.room.marks[t + 1] -- 6324
				if m.kind ~= 6 then -- 6324
					goto __continue1162 -- 6326
				end -- 6326
				local mx = self:sx(m.x, w) -- 6328
				local my = self:sy(m.y, h) -- 6329
				draw:drawSegment( -- 6330
					Vec2(mx, my), -- 6330
					Vec2( -- 6330
						mx, -- 6330
						my + self:px(30) -- 6330
					), -- 6330
					self:px(1), -- 6330
					INK_DIM -- 6330
				) -- 6330
				self:drawBox( -- 6331
					draw, -- 6331
					w, -- 6331
					h, -- 6331
					m.x - 5, -- 6331
					m.x + 5, -- 6331
					m.y + 30, -- 6331
					m.y + 40, -- 6331
					CHECK -- 6331
				) -- 6331
			end -- 6331
			::__continue1162:: -- 6331
			t = t + 1 -- 6323
		end -- 6323
	end -- 6323
	if self.room.key == "village" then -- 6323
		self:drawVillage(draw, w, h) -- 6334
	end -- 6334
	if self.room.key == "forest" then -- 6334
		self:drawDog(draw, w, h) -- 6337
	end -- 6337
end -- 6229
function Play.prototype.drawDog(self, draw, w, h) -- 6342
	local x = self.dogX -- 6343
	self:drawBox( -- 6344
		draw, -- 6344
		w, -- 6344
		h, -- 6344
		x - 14, -- 6344
		x + 14, -- 6344
		0, -- 6344
		20, -- 6344
		SCAV_BODY -- 6344
	) -- 6344
	self:drawBox( -- 6345
		draw, -- 6345
		w, -- 6345
		h, -- 6345
		x - 10, -- 6345
		x - 2, -- 6345
		20, -- 6345
		30, -- 6345
		SCAV_BODY -- 6345
	) -- 6345
	self:drawBox( -- 6346
		draw, -- 6346
		w, -- 6346
		h, -- 6346
		x + 2, -- 6346
		x + 10, -- 6346
		20, -- 6346
		30, -- 6346
		SCAV_HEAD -- 6346
	) -- 6346
	if self.dogState == "ear" or self.dogState == "chase" then -- 6346
		draw:drawSegment( -- 6348
			Vec2( -- 6348
				self:sx(x, w), -- 6348
				self:sy(30, h) -- 6348
			), -- 6348
			Vec2( -- 6349
				self:sx(x, w), -- 6349
				self:sy(40, h) -- 6349
			), -- 6349
			self:px(1), -- 6349
			DANGER -- 6349
		) -- 6349
	end -- 6349
end -- 6342
function Play.prototype.drawVillage(self, draw, w, h) -- 6354
	local bottle = self.room.bottle -- 6355
	if bottle ~= nil then -- 6355
		self:drawBox( -- 6357
			draw, -- 6357
			w, -- 6357
			h, -- 6357
			bottle.x - 14, -- 6357
			bottle.x + 14, -- 6357
			0, -- 6357
			64, -- 6357
			SOLID_FILL -- 6357
		) -- 6357
		if not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 then -- 6357
			self:drawBottle( -- 6359
				draw, -- 6359
				w, -- 6359
				h, -- 6359
				bottle.x, -- 6359
				64 -- 6359
			) -- 6359
		end -- 6359
	end -- 6359
	self:drawBox( -- 6363
		draw, -- 6363
		w, -- 6363
		h, -- 6363
		300, -- 6363
		420, -- 6363
		44, -- 6363
		50, -- 6363
		FLOOR_DECK -- 6363
	) -- 6363
	self:drawBox( -- 6364
		draw, -- 6364
		w, -- 6364
		h, -- 6364
		300, -- 6364
		306, -- 6364
		0, -- 6364
		44, -- 6364
		FLOOR_DECK -- 6364
	) -- 6364
	self:drawBox( -- 6365
		draw, -- 6365
		w, -- 6365
		h, -- 6365
		414, -- 6365
		420, -- 6365
		0, -- 6365
		44, -- 6365
		FLOOR_DECK -- 6365
	) -- 6365
	local s = self.room.scavenger -- 6367
	if s ~= nil then -- 6367
		local sx0 = self.scavX -- 6369
		self:drawBox( -- 6370
			draw, -- 6370
			w, -- 6370
			h, -- 6370
			sx0 - 12, -- 6370
			sx0 + 12, -- 6370
			0, -- 6370
			s.h - 14, -- 6370
			SCAV_BODY -- 6370
		) -- 6370
		self:drawBox( -- 6371
			draw, -- 6371
			w, -- 6371
			h, -- 6371
			sx0 - 7, -- 6371
			sx0 + 7, -- 6371
			s.h - 14, -- 6371
			s.h, -- 6371
			SCAV_HEAD -- 6371
		) -- 6371
		if self.scavState == "turn" then -- 6371
			local fx = sx0 + (self.scavDir > 0 and 12 or -12) -- 6373
			draw:drawSegment( -- 6374
				Vec2( -- 6374
					self:sx(sx0, w), -- 6374
					self:sy(s.h - 6, h) -- 6374
				), -- 6374
				Vec2( -- 6374
					self:sx(fx, w), -- 6374
					self:sy(s.h - 6, h) -- 6374
				), -- 6374
				self:px(1), -- 6374
				INK -- 6374
			) -- 6374
		end -- 6374
	end -- 6374
	if self.hasBottle then -- 6374
		local p = self.player -- 6379
		self:drawBottle( -- 6380
			draw, -- 6380
			w, -- 6380
			h, -- 6380
			p.x + p.facing * 10, -- 6380
			p.y + p.h * 0.62 -- 6380
		) -- 6380
	end -- 6380
	if self.bottleFly ~= nil then -- 6380
		self:drawBottle( -- 6383
			draw, -- 6383
			w, -- 6383
			h, -- 6383
			self.bottleFly.x, -- 6383
			self.bottleFly.y -- 6383
		) -- 6383
	end -- 6383
	if self.bottleLandT > 0 and self.bottleLandX >= 0 then -- 6383
		local r = (1 - self.bottleLandT / 0.9) * 28 -- 6386
		draw:drawCircle( -- 6387
			Vec2( -- 6387
				self:sx(self.bottleLandX, w), -- 6387
				self:sy(0, h) -- 6387
			), -- 6387
			self:px(r / ____exports.UNITS_PER_PX), -- 6387
			BRICK_LINE -- 6387
		) -- 6387
	end -- 6387
end -- 6354
function Play.prototype.drawBottle(self, draw, w, h, x, y) -- 6391
	self:drawBox( -- 6392
		draw, -- 6392
		w, -- 6392
		h, -- 6392
		x - 3, -- 6392
		x + 3, -- 6392
		y - 10, -- 6392
		y, -- 6392
		BOTTLE -- 6392
	) -- 6392
end -- 6391
function Play.prototype.drawTrace(self, draw, w, h) -- 6395
	local t = self.trace -- 6396
	if t == nil or self.traceT <= 0 then -- 6396
		return -- 6398
	end -- 6398
	draw:drawSegment( -- 6400
		Vec2( -- 6401
			self:sx(t.x0, w), -- 6401
			self:sy(t.y0, h) -- 6401
		), -- 6401
		Vec2( -- 6402
			self:sx(t.x1, w), -- 6402
			self:sy(t.y1, h) -- 6402
		), -- 6402
		self:px(1), -- 6403
		t.hit and AIM_HIT or INK_DIM -- 6403
	) -- 6403
end -- 6395
function Play.prototype.drawAim(self, draw, w, h) -- 6406
	local v = self.view -- 6408
	local gx = v.ox + math.floor((self.aimX - v.ox) / v.zoom + 0.5) * v.zoom -- 6409
	local gy = v.oy + math.floor((self.aimY - v.oy) / v.zoom + 0.5) * v.zoom -- 6410
	local dot = self:px(1) -- 6411
	local arm = self:px(3) -- 6412
	local gap = self:px(1) -- 6413
	draw:drawSegment( -- 6414
		Vec2(gx - arm - gap, gy), -- 6414
		Vec2(gx - gap, gy), -- 6414
		dot / 2, -- 6414
		AIM -- 6414
	) -- 6414
	draw:drawSegment( -- 6415
		Vec2(gx + gap, gy), -- 6415
		Vec2(gx + arm + gap, gy), -- 6415
		dot / 2, -- 6415
		AIM -- 6415
	) -- 6415
	draw:drawSegment( -- 6416
		Vec2(gx, gy - arm - gap), -- 6416
		Vec2(gx, gy - gap), -- 6416
		dot / 2, -- 6416
		AIM -- 6416
	) -- 6416
	draw:drawSegment( -- 6417
		Vec2(gx, gy + gap), -- 6417
		Vec2(gx, gy + arm + gap), -- 6417
		dot / 2, -- 6417
		AIM -- 6417
	) -- 6417
	if self.room.key == "village" and self.hasBottle then -- 6417
		local p = self.player -- 6421
		local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY}) or self:bottleEnd() -- 6423
		local dir = ____end.x >= p.x and 1 or -1 -- 6424
		local x0 = p.x + dir * 10 -- 6425
		local y0 = p.y + p.h * 0.7 -- 6426
		local T = BOTTLE_FLY_TIME -- 6427
		local vx = (____end.x - x0) / T -- 6428
		local vy = (____end.y - y0 + 0.5 * ____exports.GRAVITY * T * T) / T -- 6429
		local pxr = x0 -- 6430
		local pyr = y0 -- 6431
		local t = 1 -- 6432
		do -- 6432
			t = 1 -- 6433
			while t <= 12 do -- 6433
				local tt = t / 12 * T -- 6434
				local nx = x0 + vx * tt -- 6435
				local ny = y0 + vy * tt - 0.5 * ____exports.GRAVITY * tt * tt -- 6436
				draw:drawSegment( -- 6437
					Vec2( -- 6437
						self:sx(pxr, w), -- 6437
						self:sy(pyr, h) -- 6437
					), -- 6437
					Vec2( -- 6437
						self:sx(nx, w), -- 6437
						self:sy(ny, h) -- 6437
					), -- 6437
					self:px(1) / 2, -- 6437
					BOTTLE -- 6437
				) -- 6437
				pxr = nx -- 6438
				pyr = ny -- 6439
				t = t + 1 -- 6433
			end -- 6433
		end -- 6433
		draw:drawCircle( -- 6441
			Vec2( -- 6441
				self:sx(____end.x, w), -- 6441
				self:sy(____end.y + 2, h) -- 6441
			), -- 6441
			self:px(2), -- 6441
			BOTTLE -- 6441
		) -- 6441
	end -- 6441
end -- 6406
return ____exports -- 6406