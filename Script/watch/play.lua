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
function makeActor(room, index) -- 6611
	local sp = room.spawns -- 6612
	if index < 0 or index >= #sp then -- 6612
		return { -- 6614
			x = 0, -- 6614
			y = 0, -- 6614
			depth = 0, -- 6614
			depthSpeed = 0, -- 6614
			vx = 0, -- 6614
			vy = 0, -- 6614
			w = CHILD_W, -- 6614
			h = CHILD_H, -- 6614
			onGround = true, -- 6614
			facing = 1, -- 6614
			crouch = false, -- 6614
			rollT = 0, -- 6614
			covered = false, -- 6614
			alive = false -- 6614
		} -- 6614
	end -- 6614
	local s = sp[index + 1] -- 6616
	local child = s.h < SOLDIER_H -- 6617
	local ground = room.depth -- 6618
	local depth = ground == nil and 0 or math.max( -- 6619
		ground.min, -- 6619
		math.min(ground.max, s.depth or 0) -- 6619
	) -- 6619
	return { -- 6620
		x = s.x, -- 6621
		y = s.y, -- 6621
		depth = depth, -- 6621
		depthSpeed = 0, -- 6621
		vx = 0, -- 6621
		vy = 0, -- 6621
		w = child and CHILD_W or SOLDIER_W, -- 6622
		h = child and CHILD_H or SOLDIER_H, -- 6623
		onGround = true, -- 6624
		facing = 1, -- 6624
		crouch = false, -- 6624
		rollT = 0, -- 6624
		covered = false, -- 6624
		alive = true -- 6624
	} -- 6624
end -- 6624
function drawFigure(draw, play, w, h, a, body, head) -- 6628
	if not a.alive then -- 6628
		return -- 6630
	end -- 6630
	local x0 = a.x - a.w / 2 -- 6632
	local x1 = a.x + a.w / 2 -- 6633
	local y0 = a.y + a.depth * DEPTH_Y_SCALE -- 6634
	local y1 = y0 + a.h -- 6635
	play:drawBox( -- 6636
		draw, -- 6636
		w, -- 6636
		h, -- 6636
		x0, -- 6636
		x1, -- 6636
		y0, -- 6636
		y1 - a.h * 0.26, -- 6636
		body -- 6636
	) -- 6636
	play:drawBox( -- 6637
		draw, -- 6637
		w, -- 6637
		h, -- 6637
		x0 + 2, -- 6637
		x1 - 2, -- 6637
		y1 - a.h * 0.26, -- 6637
		y1, -- 6637
		head -- 6637
	) -- 6637
	local eyeX = a.facing > 0 and a.x + a.w * 0.16 or a.x - a.w * 0.28 -- 6639
	play:drawBox( -- 6640
		draw, -- 6640
		w, -- 6640
		h, -- 6640
		eyeX, -- 6640
		eyeX + 4, -- 6640
		y1 - a.h * 0.14, -- 6640
		y1 - a.h * 0.08, -- 6640
		INK -- 6640
	) -- 6640
end -- 6640
--- 窗口坐标（局部、左下原点）→ 世界。用实际画面原点、显示倍数与相机反算。
function ____exports.screenToWorld(sx, sy, cam, view) -- 6644
	return {x = cam.x + ((sx - view.ox) / view.zoom - ____exports.LOGIC_W / 2) * ____exports.UNITS_PER_PX, y = cam.y + ((sy - view.oy) / view.zoom - ____exports.LOGIC_H / 2) * ____exports.UNITS_PER_PX} -- 6645
end -- 6644
--- screenToWorld 的反函数：给回放和调试把世界坐标换成准星屏幕坐标。
function ____exports.worldToScreen(wx, wy, cam, view) -- 6652
	return {x = ((wx - cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2) * view.zoom + view.ox, y = ((wy - cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2) * view.zoom + view.oy} -- 6653
end -- 6652
function rayInterval(origin, direction, min, max) -- 6660
	if direction == 0 then -- 6660
		return (origin < min or origin > max) and ({min = 1, max = 0}) or ({min = -math.huge, max = math.huge}) -- 6662
	end -- 6662
	local a = (min - origin) / direction -- 6664
	local b = (max - origin) / direction -- 6665
	return { -- 6666
		min = math.min(a, b), -- 6666
		max = math.max(a, b) -- 6666
	} -- 6666
end -- 6666
function hitBox(ray, box) -- 6670
	local x = rayInterval(ray.x, ray.dx, box.x0, box.x1) -- 6671
	local y = rayInterval(ray.y, ray.dy, box.y0, box.y1) -- 6672
	local enter = math.max(0, x.min, y.min) -- 6673
	local leave = math.min(99999, x.max, y.max) -- 6674
	if box.depth ~= nil then -- 6674
		local depth = rayInterval(ray.depth or 0, ray.dDepth or 0, box.depth.min, box.depth.max) -- 6676
		enter = math.max(enter, depth.min) -- 6677
		leave = math.min(leave, depth.max) -- 6678
	end -- 6678
	return leave >= enter and enter or -1 -- 6680
end -- 6680
function drawCartShape(draw, play, w, h, c, axleX) -- 6683
	local half = c.bodyW / 2 -- 6684
	local x0 = axleX - half -- 6685
	local x1 = axleX + half -- 6686
	local axleY = c.baseY + (c.depth or 0) * DEPTH_Y_SCALE + c.wheelR -- 6687
	play:drawBox( -- 6688
		draw, -- 6688
		w, -- 6688
		h, -- 6688
		x0, -- 6688
		x1, -- 6688
		axleY, -- 6688
		axleY + c.bodyH, -- 6688
		CART_FILL -- 6688
	) -- 6688
	draw:drawCircle( -- 6689
		Vec2( -- 6689
			play:sx(x0 + c.bodyW * 0.28, w), -- 6689
			play:sy(axleY, h) -- 6689
		), -- 6689
		play:px(c.wheelR / ____exports.UNITS_PER_PX), -- 6689
		Color(52, 50, 48, 255) -- 6689
	) -- 6689
	draw:drawCircle( -- 6690
		Vec2( -- 6690
			play:sx(x1 - c.bodyW * 0.28, w), -- 6690
			play:sy(axleY, h) -- 6690
		), -- 6690
		play:px(c.wheelR / ____exports.UNITS_PER_PX), -- 6690
		Color(52, 50, 48, 255) -- 6690
	) -- 6690
	local cx = c.clothSide < 0 and x0 or x1 -- 6691
	play:drawBox( -- 6692
		draw, -- 6692
		w, -- 6692
		h, -- 6692
		cx - 10, -- 6692
		cx + 10, -- 6692
		axleY + c.bodyH, -- 6692
		axleY + c.bodyH + 18, -- 6692
		CLOTH -- 6692
	) -- 6692
end -- 6692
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
function ____exports.computeViewport(w, h) -- 323
	local zoom = math.floor(math.min(w / ____exports.LOGIC_W, h / ____exports.LOGIC_H)) -- 324
	if zoom < 1 then -- 324
		zoom = 1 -- 326
	end -- 326
	return { -- 328
		zoom = zoom, -- 329
		ox = math.floor((w - ____exports.LOGIC_W * zoom) / 2), -- 330
		oy = math.floor((h - ____exports.LOGIC_H * zoom) / 2) -- 331
	} -- 331
end -- 323
--- 每个房间进入时的剧情初态。
local function phaseOf(key) -- 354
	if key == "prologue" then -- 354
		return "prologue-wait" -- 358
	end -- 358
	if key == "street" then -- 358
		return "street-run" -- 361
	end -- 361
	if key == "gate" then -- 361
		return "gate-idle" -- 364
	end -- 364
	if key == "gatepath" then -- 364
		return "gatepath-start" -- 367
	end -- 367
	if key == "forest" then -- 367
		return "forest-run" -- 370
	end -- 370
	if key == "tower" then -- 370
		return "tower-wait" -- 373
	end -- 373
	if key == "museum" then -- 373
		return "museum-cabinet" -- 376
	end -- 376
	return "run" -- 378
end -- 354
____exports.Play = __TS__Class() -- 381
local Play = ____exports.Play -- 381
Play.name = "Play" -- 381
function Play.prototype.____constructor(self, room, resume, run) -- 697
	self.enemies = {} -- 386
	self.boxes = {} -- 387
	self.floors = {} -- 388
	self.checkpoint = -1 -- 390
	self.flash = "" -- 392
	self.flashT = 0 -- 393
	self.traceT = 0 -- 396
	self.focusCart = false -- 398
	self.knocks = 0 -- 400
	self.knockT = 0 -- 401
	self.cartAxle = 0 -- 405
	self.cartDocked = false -- 407
	self.gripping = false -- 409
	self.gateOpen = false -- 411
	self.calmConsumed = false -- 413
	self.craftT = 0 -- 415
	self.nextDangerId = 1 -- 417
	self.wantRoom = "" -- 419
	self.carryCartAxle = -1 -- 421
	self.carryCartDocked = false -- 422
	self.checkpointCartAxle = -1 -- 424
	self.hasBottle = false -- 428
	self.bottleLandX = -1 -- 432
	self.bottleTargetX = -1 -- 433
	self.bottleTargetY = 0 -- 434
	self.bottleLandT = 0 -- 435
	self.aimHold = 0 -- 437
	self.redCartPulled = false -- 439
	self.redCartMemoryT = 0 -- 441
	self.footHintT = 0 -- 443
	self.ditchHinted = false -- 445
	self.forestPath = "" -- 447
	self.waterSeen = false -- 449
	self.scavStallBonus = 0 -- 451
	self.intentGateReunionHold = false -- 453
	self.pendingMuseumIntentTarget = "" -- 455
	self.scavX = 0 -- 457
	self.scavDir = 1 -- 458
	self.scavState = "patrol" -- 459
	self.scavT = 0 -- 460
	self.scavTargetX = 0 -- 461
	self.passed = false -- 463
	self.childMode = false -- 467
	self.phase = "" -- 469
	self.phaseTick = 0 -- 471
	self.gateTick = 0 -- 473
	self.countTick = 0 -- 475
	self.countArmed = false -- 477
	self.countPrevMove = 0 -- 479
	self.caughtT = 0 -- 481
	self.hp = 3 -- 483
	self.maxHp = 3 -- 484
	self.invulnT = 0 -- 490
	self.partnerStuck = 0 -- 492
	self.partnerLaneIdx = 0 -- 494
	self.partnerLaneHold = 0 -- 495
	self.coveredFlash = 0 -- 497
	self.shadowDiscOn = false -- 499
	self.shadowDiscT = 0 -- 501
	self.coverHug = false -- 503
	self.coverNear = false -- 505
	self.coverEntity = "" -- 507
	self.coverBlocking = false -- 509
	self.gateNeedConfirm = false -- 511
	self.gateRestartArmed = true -- 513
	self.bottleAimX = -1 -- 515
	self.bottleAimY = 0 -- 516
	self.bottleSurfaceY = -1 -- 518
	self.bottleLandY = 0 -- 520
	self.events = {} -- 522
	self.eventSeq = 0 -- 524
	self.dogX = 0 -- 526
	self.dogDir = 1 -- 527
	self.dogState = "patrol" -- 528
	self.dogT = 0 -- 529
	self.dogTargetX = 0 -- 530
	self.scavSee = 0 -- 532
	self.scavChase = false -- 533
	self.gateSpawned = 0 -- 535
	self.gateFailCount = 0 -- 537
	self.isCampaign = false -- 541
	self.archiveDirty = false -- 549
	self.sessionDirty = false -- 551
	self.restartStory = false -- 553
	self.wellOpen = false -- 555
	self.wellX = PROLOGUE_FEATURES.well.x -- 557
	self.prologueFeatureUntil = {niche = 0, well = 0} -- 558
	self.wellTaken = false -- 561
	self.museumReturn = false -- 563
	self.endingLines = {"", ""} -- 565
	self.towerDoorOpen = false -- 567
	self.towerHanded = false -- 568
	self.deskHold = 0 -- 569
	self.towerEndMustRelease = false -- 571
	self.equippedWeapon = "standard_gun" -- 584
	self.craftBench = { -- 586
		active = false, -- 587
		firstCraftDone = false, -- 588
		justCraftedTimer = 0, -- 589
		inventory = {}, -- 590
		recipes = {}, -- 591
		equippedWeapon = "standard_gun" -- 592
	} -- 592
	self.handledCraftRequests = {} -- 595
	self.benchReach = 48 -- 597
	self.pickups = {} -- 601
	self.reloadT = 0 -- 603
	self.objectiveDone = false -- 607
	self.hint = "" -- 609
	self.roomStartTick = 0 -- 611
	self.cartHitT = 0 -- 613
	self.cartExposed = false -- 614
	self.storyRoute = "" -- 618
	self.storySettled = false -- 620
	self.hpAtGate = -1 -- 622
	self.maxHpAtGate = -1 -- 623
	self.handTicks = 0 -- 625
	self.handNeedTicks = ____exports.GATE_HAND_TICKS -- 627
	self.handArmed = false -- 629
	self.handDone = false -- 631
	self.lineSaid = false -- 632
	self.tied = false -- 634
	self.pathDone = false -- 636
	self.carryOn = false -- 638
	self.escortDone = false -- 640
	self.escapeDuration = ____exports.PROLOGUE_ESCAPE_TICKS / 60 -- 644
	self.escapeRemaining = 0 -- 646
	self.escapeRetryCount = 0 -- 648
	self.introTick = 0 -- 650
	self.reloadOpen = false -- 654
	self.reloadAnswerTicks = 0 -- 656
	self.reloadWorldTicks = 0 -- 658
	self.reloadPath = {RELOAD_START} -- 660
	self.reloadPendingEffect = "" -- 662
	self.reloadTryCount = 0 -- 664
	self.talentModalActive = false -- 667
	self.useEscortDeathSummary = false -- 668
	self.escortFailed = false -- 669
	self.escortFailedTicks = 0 -- 670
	self.escortSummary = nil -- 671
	self.fieldWedgeSeq = 0 -- 679
	self.paused = false -- 681
	self.ticks = 0 -- 683
	self.view = {zoom = 1, ox = 0, oy = 0} -- 685
	self.ox = 0 -- 687
	self.aimX = 0 -- 689
	self.aimY = 0 -- 690
	self.viewW = 0 -- 692
	self.viewH = 0 -- 693
	self.ox = room.originX -- 699
	self.room = withOrigin(room) -- 700
	local wr = self.room -- 701
	self.run = run or createRun() -- 702
	self.inventory = self.run.inventory -- 703
	self.archive = self.run.archive -- 704
	local story = self.run.story -- 705
	local savedEq = story.equippedWeapon -- 706
	if savedEq == ARTIFACT_WEAPON_ID and self.archive.artifactOwned then -- 706
		self.equippedWeapon = ARTIFACT_WEAPON_ID -- 708
	elseif savedEq == "standard_gun" or savedEq ~= "" and savedEq == story.craftedWeapon then -- 708
		self.equippedWeapon = savedEq -- 710
	else -- 710
		self.equippedWeapon = story.craftedWeapon == "" and "standard_gun" or story.craftedWeapon -- 712
	end -- 712
	self.isCampaign = wr.campaign ~= nil -- 714
	self.cam = {x = (wr.minX + wr.maxX) / 2, y = wr.height / 2} -- 715
	self:buildWorld() -- 716
	local lockedRoute = self.run.story == nil and "" or self.run.story.route -- 719
	local soldierRoom = (wr.key == "outside" or wr.key == "tower") and lockedRoute == "soldier" -- 721
	self.childMode = not soldierRoom and (wr.key == "outside" or wr.key == "village" or wr.key == "forest" or wr.key == "tower") -- 722
	local soloRoom = wr.key == "museum" -- 724
	local playerIdx = wr.key == "checkpoint" and 1 or 0 -- 725
	local partnerIdx = soloRoom and -1 or (wr.key == "checkpoint" and 0 or (self.childMode and -1 or 1)) -- 726
	self.player = makeActor(wr, playerIdx) -- 727
	self.partner = makeActor(wr, partnerIdx) -- 728
	self.phase = phaseOf(wr.key) -- 729
	if soloRoom then -- 729
		local mp = self.archive.museumPhase -- 732
		self.phase = mp == "hall_walk" and "museum-hall" or (mp == "lamp_turn" and "museum-lamp" or (mp == "return_cabinet" and "museum-return" or (mp == "done" and "museum-done" or "museum-cabinet"))) -- 733
	end -- 733
	if wr.story ~= nil then -- 733
		self.dogX = wr.story.dog == nil and 0 or wr.story.dog.x0 -- 739
	end -- 739
	self.cam.x = self.player.x -- 741
	self.cam.y = self.player.y + CAM_LOOK_UP -- 742
	self.cartAxle = wr.cart.startX -- 743
	self.escort = __TS__New( -- 744
		Escort, -- 744
		safeAnchorX(wr.marks) -- 744
	) -- 744
	self.scavX = wr.scavenger ~= nil and wr.scavenger.x0 or 0 -- 745
	if self.isCampaign then -- 745
		self:setupCampaign() -- 747
	else -- 747
		self:buildEnemies() -- 749
	end -- 749
	if resume ~= nil and resume.checkpoint > 0 then -- 749
		self.checkpoint = resume.checkpoint -- 753
		if self.room.key == "outside" and resume.checkpoint >= 380 then -- 753
			self.cartAxle = self.room.cart.endX -- 755
			self.cartDocked = true -- 756
			self.player.x = self.ox + 380 -- 759
			self.player.y = 0 -- 760
			self.player.vy = 0 -- 761
			self.player.onGround = true -- 762
			self.cam.x = self.player.x -- 763
			self.cam.y = self.player.y + CAM_LOOK_UP -- 764
		end -- 764
	end -- 764
	self:restoreStory() -- 767
end -- 697
function Play.prototype.towerEndReady(self) -- 574
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 575
	return self.room.key == "tower" and self.phase == "tower-end" and self.phaseTick >= waitTicks and not self.towerEndMustRelease -- 576
end -- 574
function Play.prototype.recipeViews(self) -- 780
	local out = {} -- 781
	local i = 0 -- 782
	do -- 782
		i = 0 -- 783
		while i < #CRAFT_RECIPES do -- 783
			local r = CRAFT_RECIPES[i + 1] -- 784
			local cost = {} -- 785
			if r.cost.wood ~= nil then -- 785
				cost.wood = r.cost.wood -- 787
			end -- 787
			if r.cost.bell ~= nil then -- 787
				cost.bell = r.cost.bell -- 790
			end -- 790
			out[#out + 1] = { -- 792
				id = r.id, -- 793
				name = r.name, -- 794
				desc = r.desc, -- 795
				enhancedEffect = r.enhancedEffect, -- 796
				cost = cost, -- 797
				crafted = self.run.story.craftedWeapon == r.id -- 798
			} -- 798
			i = i + 1 -- 783
		end -- 783
	end -- 783
	if self.archive.artifactOwned then -- 783
		out[#out + 1] = { -- 803
			id = ARTIFACT_WEAPON_ID, -- 804
			name = weaponNameOf(ARTIFACT_WEAPON_ID), -- 805
			desc = "井底拾取彩蛋 · 男主线移动留下冷白微金轨迹残影", -- 806
			enhancedEffect = "light", -- 807
			cost = {}, -- 808
			crafted = true -- 809
		} -- 809
	end -- 809
	return out -- 812
end -- 780
function Play.prototype.syncCraftBench(self) -- 816
	local view = self.craftBench -- 817
	local inv = self.run.inventory -- 818
	view.inventory = { -- 819
		wood = inv.wood, -- 819
		bell = inv.bell, -- 819
		scrap = inv.scrap, -- 819
		wedge = inv.wedge, -- 819
		ammo = inv.ammo -- 819
	} -- 819
	view.recipes = self:recipeViews() -- 820
	view.equippedWeapon = self.equippedWeapon -- 821
	view.firstCraftDone = self.run.story.craftedWeapon ~= "" -- 822
	if view.justCraftedTimer > 0 then -- 822
		view.justCraftedTimer = math.max(0, view.justCraftedTimer - STEP) -- 824
	end -- 824
end -- 816
function Play.prototype.openCraftBench(self) -- 829
	if self.room.key ~= "escort3" or self.craftBench.active then -- 829
		return -- 831
	end -- 831
	self.craftBench.active = true -- 833
	self.carryOn = false -- 834
	self.run.story.carry = false -- 835
	self.player.vx = 0 -- 836
	self.player.vy = 0 -- 837
	self.craftBench.justCraftedTimer = 0 -- 838
	self:syncCraftBench() -- 839
	self:flashSet("放下小满 · 工台按 E 选一件改制", 1.6) -- 840
	self:log("开工台") -- 841
	self:emit( -- 842
		"benchOpen", -- 842
		{ -- 842
			recipes = __TS__ArrayMap( -- 843
				self.craftBench.recipes, -- 843
				function(____, r) return r.id end -- 843
			), -- 843
			inventory = self.craftBench.inventory, -- 844
			carry = self.carryOn -- 845
		} -- 845
	) -- 845
end -- 829
function Play.prototype.closeCraftBench(self) -- 850
	if not self.craftBench.active then -- 850
		return -- 852
	end -- 852
	self.craftBench.active = false -- 854
	self.craftBench.justCraftedTimer = 0 -- 855
	self.carryOn = true -- 856
	self.run.story.carry = true -- 857
	self:flashSet("重新背起小满 · 往山道", 1.4) -- 858
	self:log("离站背起") -- 859
	self:emit("benchClose", {equipped = self.equippedWeapon, crafted = self.run.story.craftedWeapon}) -- 860
	if self.room.key == "escort3" and self.storyRoute == "soldier" then -- 860
		self:triggerDeferredEscort3Draft() -- 862
	end -- 862
end -- 850
function Play.prototype.triggerDeferredEscort3Draft(self) -- 867
	if self.room.key ~= "escort3" or self.storyRoute ~= "soldier" or self.run.finished then -- 867
		return false -- 869
	end -- 869
	if self.run.story.talents == nil then -- 869
		self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 872
	end -- 872
	local st = self.run.story.talents -- 874
	if not st.deferred and st.room == "escort3" then -- 874
		return false -- 876
	end -- 876
	draftTalentOffers(st, "escort3", self.equippedWeapon) -- 878
	if self.useEscortDeathSummary and #st.offers > 0 then -- 878
		self.talentModalActive = true -- 880
	end -- 880
	self.sessionDirty = true -- 882
	return #st.offers > 0 -- 883
end -- 867
function Play.prototype.openTalentDraft(self) -- 887
	if #self:getStoryTalentOffers() > 0 and not self.craftBench.active and not self.escortFailed then -- 887
		self.talentModalActive = true -- 889
	end -- 889
end -- 887
function Play.prototype.craftAtBench(self, recipeId, requestId) -- 897
	if not self.craftBench.active or self.handledCraftRequests[requestId] == true then -- 897
		return false -- 899
	end -- 899
	local recipe = findRecipe(recipeId) -- 901
	if recipe == nil or self.run.story.craftedWeapon ~= "" then -- 901
		self:flashSet(self.run.story.craftedWeapon == "" and "没有这件配方" or "这一件已经做了 · 只能二选一", 1.4) -- 903
		self:emit("benchRejected", {recipeId = recipeId, reason = self.run.story.craftedWeapon == "" and "unknown" or "crafted"}) -- 904
		return false -- 905
	end -- 905
	local missing = missingMaterials(self.run.inventory, recipe) -- 907
	if #missing > 0 then -- 907
		self:flashSet( -- 909
			"缺料 · " .. table.concat(missing, " / "), -- 909
			1.6 -- 909
		) -- 909
		self:emit("benchRejected", {recipeId = recipeId, reason = "materials", missing = missing}) -- 910
		return false -- 911
	end -- 911
	payMaterials(self.run.inventory, recipe) -- 913
	self.handledCraftRequests[requestId] = true -- 914
	self.run.story.craftedWeapon = recipe.id -- 915
	self.run.story.equippedWeapon = recipe.id -- 916
	self.equippedWeapon = recipe.id -- 917
	self.sessionDirty = true -- 918
	self.craftBench.justCraftedTimer = self.craftBench.firstCraftDone and 0.45 or 1 -- 919
	self.craftBench.firstCraftDone = true -- 920
	self:syncCraftBench() -- 921
	self:flashSet(("改制完成 · " .. recipe.name) .. " · 已装备", 2) -- 922
	self:log("改制 " .. recipe.id) -- 923
	self:emit("benchCraft", { -- 924
		recipeId = recipe.id, -- 925
		weapon = recipe.id, -- 926
		effect = recipe.enhancedEffect, -- 927
		wood = self.run.inventory.wood, -- 928
		bell = self.run.inventory.bell -- 929
	}) -- 929
	return true -- 931
end -- 897
function Play.prototype.equipWeapon(self, weaponId) -- 935
	local artifactOk = weaponId == ARTIFACT_WEAPON_ID and self.archive.artifactOwned -- 936
	if weaponId ~= "standard_gun" and self.run.story.craftedWeapon ~= weaponId and not artifactOk then -- 936
		self:emit("benchRejected", {recipeId = weaponId, reason = "unknown"}) -- 938
		return false -- 939
	end -- 939
	self.equippedWeapon = weaponId -- 941
	self.run.story.equippedWeapon = weaponId -- 942
	self.sessionDirty = true -- 943
	self:syncCraftBench() -- 944
	self:flashSet( -- 945
		"已装备 " .. weaponNameOf(weaponId), -- 945
		1 -- 945
	) -- 945
	self:emit("benchEquip", {weapon = weaponId}) -- 946
	return true -- 947
end -- 935
function Play.prototype.toggleArtifactWeapon(self) -- 951
	if not self.archive.artifactOwned or self.childMode then -- 951
		return false -- 953
	end -- 953
	if self.equippedWeapon == ARTIFACT_WEAPON_ID then -- 953
		local fallback = self.run.story.craftedWeapon ~= "" and self.run.story.craftedWeapon or "standard_gun" -- 956
		return self:equipWeapon(fallback) -- 957
	end -- 957
	return self:equipWeapon(ARTIFACT_WEAPON_ID) -- 959
end -- 951
function Play.prototype.exportSession(self) -- 963
	self:syncStory() -- 964
	local story = self.run.story -- 965
	local inv = self.run.inventory -- 966
	local taken = {} -- 967
	for k in pairs(self.run.taken) do -- 968
		if self.run.taken[k] == true then -- 968
			taken[#taken + 1] = k -- 970
		end -- 970
	end -- 970
	local segments = {} -- 973
	for k in pairs(story.segments) do -- 974
		if story.segments[k] == true then -- 974
			segments[#segments + 1] = k -- 976
		end -- 976
	end -- 976
	local props = {} -- 979
	for k in pairs(self.run.props) do -- 980
		local st = self.run.props[k] -- 981
		if st ~= nil then -- 981
			props[#props + 1] = (((((((k .. ":") .. (st.broken and "1" or "0")) .. ":") .. tostring(math.floor(st.hp + 0.5))) .. ":") .. (st.wedge and "1" or "0")) .. ":") .. (st.revealed == true and "1" or "0") -- 983
		end -- 983
	end -- 983
	local talentRanks = {} -- 992
	if story.talents ~= nil then -- 992
		local ti = 0 -- 994
		do -- 994
			ti = 0 -- 995
			while ti < #ALL_TALENTS do -- 995
				local tid = ALL_TALENTS[ti + 1] -- 996
				local rk = story.talents.ranks[tid] or 0 -- 997
				if rk > 0 then -- 997
					talentRanks[#talentRanks + 1] = (tid .. ":") .. tostring(rk) -- 999
				end -- 999
				ti = ti + 1 -- 995
			end -- 995
		end -- 995
	end -- 995
	local ____temp_4 = self.escortFailed and "escort1" or self.room.key -- 1005
	local ____temp_5 = self.escortFailed and 0 or self.checkpoint -- 1006
	local ____self_run_seed_6 = self.run.seed -- 1007
	local ____story_route_7 = story.route -- 1008
	local ____story_hp_8 = story.hp -- 1009
	local ____story_maxHp_9 = story.maxHp -- 1010
	local ____story_hpAtGate_10 = story.hpAtGate -- 1011
	local ____story_maxHpAtGate_11 = story.maxHpAtGate -- 1012
	local ____story_settled_12 = story.settled -- 1013
	local ____self_phase_13 = self.phase -- 1014
	local ____story_countTick_14 = story.countTick -- 1015
	local ____story_phaseTick_15 = story.phaseTick -- 1016
	local ____story_handTicks_16 = story.handTicks -- 1017
	local ____story_handDone_17 = story.handDone -- 1018
	local ____story_lineSaid_18 = story.lineSaid -- 1019
	local ____story_tied_19 = story.tied -- 1020
	local ____story_carry_20 = story.carry -- 1021
	local ____story_escortDone_21 = story.escortDone -- 1022
	local ____story_craftedWeapon_22 = story.craftedWeapon -- 1023
	local ____self_equippedWeapon_23 = self.equippedWeapon -- 1024
	local ____inv_wood_24 = inv.wood -- 1025
	local ____inv_bell_25 = inv.bell -- 1026
	local ____inv_scrap_26 = inv.scrap -- 1027
	local ____inv_wedge_27 = inv.wedge -- 1028
	local ____inv_ammo_28 = inv.ammo -- 1029
	local ____inv_shield_29 = inv.shield -- 1030
	local ____inv_pass_30 = inv.pass -- 1031
	local ____inv_quickbelt_31 = inv.quickbelt -- 1032
	local ____taken_32 = taken -- 1033
	local ____segments_33 = segments -- 1034
	local ____self_cartAxle_34 = self.cartAxle -- 1035
	local ____self_cartDocked_35 = self.cartDocked -- 1036
	local ____self_run_route_36 = self.run.route -- 1037
	local ____self_run_joined_37 = self.run.joined -- 1038
	local ____self_run_c1Latch_38 = self.run.c1Latch -- 1039
	local ____self_run_c2Latch_39 = self.run.c2Latch -- 1040
	local ____temp_40 = story.talents ~= nil and story.talents.randomState or 0 -- 1041
	local ____temp_41 = story.talents ~= nil and story.talents.room or "" -- 1042
	local ____temp_42 = story.talents ~= nil and __TS__ArraySlice(story.talents.offers) or ({}) -- 1043
	local ____talentRanks_43 = talentRanks -- 1044
	local ____temp_44 = story.talents ~= nil and story.talents.attempt or 1 -- 1045
	local ____temp_45 = story.talents ~= nil and story.talents.variant or 0 -- 1046
	local ____temp_0 -- 1047
	if story.talents ~= nil then -- 1047
		____temp_0 = story.talents.deferred -- 1047
	else -- 1047
		____temp_0 = false -- 1047
	end -- 1047
	local ____temp_46 = story.talents ~= nil and story.talents.ranks.vitality or 0 -- 1048
	local ____temp_47 = story.talents ~= nil and story.talents.ranks.focus or 0 -- 1049
	local ____temp_48 = story.talents ~= nil and story.talents.ranks.guard or 0 -- 1050
	local ____temp_49 = story.talents ~= nil and story.talents.ranks.salvage or 0 -- 1051
	local ____props_50 = props -- 1052
	local ____table_escortFailed_1 -- 1053
	if self.escortFailed then -- 1053
		____table_escortFailed_1 = nil -- 1053
	else -- 1053
		____table_escortFailed_1 = self.player.x -- 1053
	end -- 1053
	local ____table_escortFailed_2 -- 1054
	if self.escortFailed then -- 1054
		____table_escortFailed_2 = nil -- 1054
	else -- 1054
		____table_escortFailed_2 = self.player.y -- 1054
	end -- 1054
	local ____table_escortFailed_3 -- 1055
	if self.escortFailed then -- 1055
		____table_escortFailed_3 = nil -- 1055
	else -- 1055
		____table_escortFailed_3 = self.player.depth -- 1055
	end -- 1055
	return { -- 1003
		roomKey = ____temp_4, -- 1005
		checkpoint = ____temp_5, -- 1006
		seed = ____self_run_seed_6, -- 1007
		route = ____story_route_7, -- 1008
		hp = ____story_hp_8, -- 1009
		maxHp = ____story_maxHp_9, -- 1010
		hpAtGate = ____story_hpAtGate_10, -- 1011
		maxHpAtGate = ____story_maxHpAtGate_11, -- 1012
		settled = ____story_settled_12, -- 1013
		phase = ____self_phase_13, -- 1014
		countTick = ____story_countTick_14, -- 1015
		phaseTick = ____story_phaseTick_15, -- 1016
		handTicks = ____story_handTicks_16, -- 1017
		handDone = ____story_handDone_17, -- 1018
		lineSaid = ____story_lineSaid_18, -- 1019
		tied = ____story_tied_19, -- 1020
		carry = ____story_carry_20, -- 1021
		escortDone = ____story_escortDone_21, -- 1022
		craftedWeapon = ____story_craftedWeapon_22, -- 1023
		equippedWeapon = ____self_equippedWeapon_23, -- 1024
		wood = ____inv_wood_24, -- 1025
		bell = ____inv_bell_25, -- 1026
		scrap = ____inv_scrap_26, -- 1027
		wedge = ____inv_wedge_27, -- 1028
		ammo = ____inv_ammo_28, -- 1029
		shield = ____inv_shield_29, -- 1030
		pass = ____inv_pass_30, -- 1031
		quickbelt = ____inv_quickbelt_31, -- 1032
		taken = ____taken_32, -- 1033
		segments = ____segments_33, -- 1034
		cartAxle = ____self_cartAxle_34, -- 1035
		cartDocked = ____self_cartDocked_35, -- 1036
		campaignRoute = ____self_run_route_36, -- 1037
		joined = ____self_run_joined_37, -- 1038
		c1Latch = ____self_run_c1Latch_38, -- 1039
		c2Latch = ____self_run_c2Latch_39, -- 1040
		talentSeed = ____temp_40, -- 1041
		talentRoom = ____temp_41, -- 1042
		talentOffers = ____temp_42, -- 1043
		talentRanks = ____talentRanks_43, -- 1044
		escortAttempt = ____temp_44, -- 1045
		escortVariant = ____temp_45, -- 1046
		talentDeferred = ____temp_0, -- 1047
		talentVitality = ____temp_46, -- 1048
		talentReload = ____temp_47, -- 1049
		talentGuard = ____temp_48, -- 1050
		talentCraft = ____temp_49, -- 1051
		props = ____props_50, -- 1052
		playerX = ____table_escortFailed_1, -- 1053
		playerY = ____table_escortFailed_2, -- 1054
		playerDepth = ____table_escortFailed_3, -- 1055
		gateTick = self.gateTick, -- 1056
		hasBottle = self.hasBottle, -- 1057
		villagePassed = self.passed -- 1058
	} -- 1058
end -- 963
function Play.prototype.submitFeIntent(self, intent) -- 1066
	local kind = intent == nil and "" or intent.kind -- 1067
	if kind == "gateReunionHold" then -- 1067
		if self.room.key ~= "gate" or self.phase ~= "gate-wait" and self.phase ~= "gate-count" then -- 1067
			return false -- 1070
		end -- 1070
		local holding = intent.holding == true -- 1072
		self.intentGateReunionHold = holding -- 1073
		if not holding and self.phase == "gate-wait" then -- 1073
			if self.handTicks > 0 then -- 1073
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 1076
			end -- 1076
			self.handTicks = 0 -- 1078
			self.handArmed = true -- 1079
		end -- 1079
		return true -- 1081
	end -- 1081
	if kind == "reloadOpen" then -- 1081
		local camp = self.room.campaign -- 1084
		if camp == nil or camp.reloadPuzzle ~= true or self.reloadOpen then -- 1084
			return false -- 1086
		end -- 1086
		self:beginReload() -- 1088
		return self.reloadOpen -- 1089
	end -- 1089
	if kind == "reloadPathPreview" then -- 1089
		local path = intent.path -- 1092
		return type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) -- 1093
	end -- 1093
	if kind == "reloadTapNode" then -- 1093
		local node = intent.node -- 1096
		if type(node) == "number" then -- 1096
			self:reloadTapNode(node) -- 1098
			return true -- 1099
		end -- 1099
		return false -- 1101
	end -- 1101
	if kind == "reloadPathCommit" then -- 1101
		local path = intent.path -- 1104
		if type(path) == "table" and path ~= nil and __TS__ArrayIsArray(path) then -- 1104
			local list = path -- 1106
			local i = 0 -- 1107
			do -- 1107
				i = 0 -- 1108
				while i < #list do -- 1108
					do -- 1108
						if i == 0 and list[i + 1] == RELOAD_START then -- 1108
							goto __continue85 -- 1110
						end -- 1110
						self:reloadTapNode(list[i + 1]) -- 1112
					end -- 1112
					::__continue85:: -- 1112
					i = i + 1 -- 1108
				end -- 1108
			end -- 1108
			return true -- 1114
		end -- 1114
		return false -- 1116
	end -- 1116
	if kind == "reloadCancel" then -- 1116
		self:closeReloadPuzzle() -- 1119
		return true -- 1120
	end -- 1120
	if kind == "craftSubmit" then -- 1120
		local recipeId = intent.recipeId -- 1123
		local requestId = intent.requestId -- 1124
		if type(recipeId) == "string" and type(requestId) == "string" then -- 1124
			return self:craftAtBench(recipeId, requestId) -- 1126
		end -- 1126
		return false -- 1128
	end -- 1128
	if kind == "craftEquip" then -- 1128
		local weaponId = intent.weaponId -- 1131
		if type(weaponId) == "string" then -- 1131
			return self:equipWeapon(weaponId) -- 1133
		end -- 1133
		return false -- 1135
	end -- 1135
	if kind == "craftClose" then -- 1135
		self:closeCraftBench() -- 1138
		return true -- 1139
	end -- 1139
	if kind == "chooseTalent" then -- 1139
		local slot = intent.slot -- 1142
		if type(slot) == "number" then -- 1142
			return self:chooseTalent(slot) -- 1144
		end -- 1144
		return false -- 1146
	end -- 1146
	if kind == "wellPick" then -- 1146
		return self:pickWell() -- 1149
	end -- 1149
	if kind == "museumInteract" then -- 1149
		local target = type(intent.target) == "string" and intent.target or "" -- 1152
		if target == "well_pickup" or target == "well" then -- 1152
			return self:pickWell() -- 1154
		end -- 1154
		if self.room.key ~= "museum" then -- 1154
			return false -- 1157
		end -- 1157
		return self:triggerMuseumIntent(target) -- 1159
	end -- 1159
	return false -- 1161
end -- 1066
function Play.prototype.triggerMuseumIntent(self, target) -- 1165
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 1166
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 1169
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 1170
	if self.phase == "museum-cabinet" then -- 1170
		if target == "enter_hall" or (target == "" or target == "cabinet" or target == "weapon_case") and atCase then -- 1170
			self.pendingMuseumIntentTarget = "cabinet" -- 1173
			return true -- 1174
		end -- 1174
	end -- 1174
	if self.phase == "museum-hall" then -- 1174
		if (target == "lamp_turn" or target == "lamp" or target == "west_lamp") and nearLamp then -- 1174
			self.pendingMuseumIntentTarget = "lamp_direct" -- 1179
			return true -- 1180
		end -- 1180
		if (target == "" or target == "hall" or target == "corridor") and self.player.x >= self.ox + mu.hallX then -- 1180
			self.pendingMuseumIntentTarget = "hall" -- 1183
			return true -- 1184
		end -- 1184
	end -- 1184
	if self.phase == "museum-lamp" and (target == "" or target == "lamp" or target == "west_lamp" or target == "lamp_turn") and nearLamp then -- 1184
		self.pendingMuseumIntentTarget = "lamp" -- 1190
		return true -- 1191
	end -- 1191
	if self.phase == "museum-return" then -- 1191
		if target == "begin_return_cabinet" or (target == "" or target == "return_cabinet" or target == "cabinet" or target == "return") and atCase then -- 1191
			self.pendingMuseumIntentTarget = "return_cabinet" -- 1196
			return true -- 1197
		end -- 1197
	end -- 1197
	if self.phase == "museum-done" and (target == "" or target == "return_cabinet" or target == "return") then -- 1197
		self.pendingMuseumIntentTarget = "done" -- 1201
		return true -- 1202
	end -- 1202
	return false -- 1204
end -- 1165
function Play.prototype.captureCheckpoint(self, id) -- 1208
	local inv = self.run.inventory -- 1209
	self.checkpointSnap = { -- 1210
		id = id, -- 1211
		wood = inv.wood, -- 1212
		bell = inv.bell, -- 1213
		scrap = inv.scrap, -- 1214
		wedge = inv.wedge, -- 1215
		ammo = inv.ammo, -- 1216
		shield = inv.shield, -- 1217
		pass = inv.pass, -- 1218
		quickbelt = inv.quickbelt, -- 1219
		crafted = self.run.story.craftedWeapon, -- 1220
		equipped = self.equippedWeapon, -- 1221
		carry = self.carryOn -- 1222
	} -- 1222
	self.run.story.cp = self.checkpointSnap -- 1224
end -- 1208
function Play.prototype.applyCheckpointSnap(self, id) -- 1228
	local snap = self.run.story.cp -- 1229
	if snap == nil or snap.id ~= id then -- 1229
		return false -- 1231
	end -- 1231
	self.checkpointSnap = snap -- 1233
	local inv = self.run.inventory -- 1234
	inv.wood = snap.wood -- 1235
	inv.bell = snap.bell -- 1236
	inv.scrap = snap.scrap -- 1237
	inv.wedge = snap.wedge -- 1238
	inv.ammo = snap.ammo -- 1239
	inv.shield = snap.shield -- 1240
	inv.pass = snap.pass -- 1241
	inv.quickbelt = snap.quickbelt -- 1242
	self.run.story.craftedWeapon = snap.crafted -- 1243
	self.equippedWeapon = snap.equipped -- 1244
	self.run.story.equippedWeapon = snap.equipped -- 1245
	self.carryOn = snap.carry -- 1246
	self.run.story.carry = snap.carry -- 1247
	self.craftBench.active = false -- 1248
	self:syncCraftBench() -- 1249
	return true -- 1250
end -- 1228
function Play.prototype.restoreStory(self) -- 1253
	local story = self.run.story -- 1254
	if story == nil then -- 1254
		return -- 1256
	end -- 1256
	if story.maxHp > 0 then -- 1256
		self.maxHp = story.maxHp -- 1259
		self.hp = math.max( -- 1260
			1, -- 1260
			math.min(story.hp, story.maxHp) -- 1260
		) -- 1260
	end -- 1260
	self.storyRoute = story.route -- 1262
	self.storySettled = story.settled -- 1263
	self.hpAtGate = story.hpAtGate -- 1264
	self.maxHpAtGate = story.maxHpAtGate -- 1265
	self.handDone = story.handDone -- 1266
	self.lineSaid = story.lineSaid -- 1267
	self.tied = story.handDone -- 1268
	self.carryOn = story.carry or story.route == "soldier" and (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 1269
	self.museumReturn = story.museumReturn -- 1270
	story.museumReturn = false -- 1271
	self.escortDone = story.escortDone -- 1272
	self:syncCraftBench() -- 1273
	if story.segments.outside_cart == true then -- 1273
		self.redCartPulled = true -- 1276
		local redBox = __TS__ArrayFind( -- 1277
			self.boxes, -- 1277
			function(____, b) return b.id == "outside_red_cart" end -- 1277
		) -- 1277
		if redBox ~= nil then -- 1277
			redBox.x0 = 430 -- 1279
			redBox.x1 = 474 -- 1280
		end -- 1280
		if self.room.key == "outside" and self.room.cart.bodyW > 0 then -- 1280
			self.cartAxle = self.room.cart.endX -- 1283
			self.cartDocked = true -- 1284
		end -- 1284
	end -- 1284
	self.forestPath = story.segments.forest_burrow == true and "burrow" or (story.segments.forest_ditch == true and "ditch" or "") -- 1287
	self.waterSeen = story.segments.water_lantern == true -- 1289
	if self.checkpoint > 0 and story.cp ~= nil and story.cp.id == self.checkpoint then -- 1289
		self:applyCheckpointSnap(self.checkpoint) -- 1292
	end -- 1292
	if self.room.key == "tower" and story.route == "soldier" then -- 1292
		self.carryOn = false -- 1296
		self.run.story.carry = false -- 1297
		self.player.w = SOLDIER_W -- 1298
		self.player.h = SOLDIER_H -- 1299
		self.player.x = math.max(self.ox + 422, self.player.x) -- 1300
		self.partner = { -- 1301
			x = math.max(self.ox + 408, self.player.x - 24), -- 1302
			y = 0, -- 1303
			depth = 0, -- 1304
			depthSpeed = 0, -- 1305
			vx = 0, -- 1306
			vy = 0, -- 1307
			w = CHILD_W, -- 1308
			h = CHILD_H, -- 1309
			onGround = true, -- 1310
			facing = 1, -- 1311
			crouch = false, -- 1312
			rollT = 0, -- 1313
			covered = false, -- 1314
			alive = true -- 1315
		} -- 1315
	end -- 1315
	if self.room.key == "tower" then -- 1315
		if story.segments.tower_door == true then -- 1315
			self:openTowerDoor() -- 1321
		end -- 1321
		self.towerHanded = story.segments.tower_handover == true -- 1323
		self.deskHold = 0 -- 1324
		if story.phase == "tower-enter" or story.phase == "tower-desk" or story.phase == "tower-given" then -- 1324
			self.phase = story.phase -- 1326
			self.phaseTick = 0 -- 1327
			if story.phase == "tower-desk" or story.phase == "tower-given" then -- 1327
				self.player.x = self.ox + 605 -- 1329
				self.player.y = 0 -- 1330
				if story.route == "soldier" and self.partner.alive then -- 1330
					self.partner.x = self.ox + 568 -- 1332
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
		self.gateSpawned = 4 -- 1376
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
	self.gateSpawned = 4 -- 1399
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
end -- 1253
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
				local ____self_boxes_66 = self.boxes -- 1434
				local ____s_x_57 = s.x -- 1435
				local ____temp_58 = s.x + s.w -- 1435
				local ____s_y_59 = s.y -- 1435
				local ____temp_60 = s.y + s.h -- 1435
				local ____temp_55 -- 1436
				if room.depth == nil then -- 1436
					____temp_55 = nil -- 1436
				else -- 1436
					local ____s_depth_54 = s.depth -- 1437
					if ____s_depth_54 == nil then -- 1437
						local ____s_sealsRoad_53 -- 1437
						if s.sealsRoad then -- 1437
							____s_sealsRoad_53 = nil -- 1437
						else -- 1437
							____s_sealsRoad_53 = propFootprint(room.depth) -- 1437
						end -- 1437
						____s_depth_54 = ____s_sealsRoad_53 -- 1437
					end -- 1437
					____temp_55 = ____s_depth_54 -- 1437
				end -- 1437
				local ____temp_61 = s.passable == true -- 1438
				local ____s_label_62 = s.label -- 1438
				local ____s_id_63 = s.id -- 1439
				local ____temp_64 = s.soft == true -- 1439
				local ____temp_65 = s.hidden == true -- 1439
				local ____temp_56 -- 1440
				if s.breakable == nil then -- 1440
					____temp_56 = nil -- 1440
				else -- 1440
					____temp_56 = __TS__ObjectAssign({}, s.breakable) -- 1440
				end -- 1440
				____self_boxes_66[#____self_boxes_66 + 1] = { -- 1434
					x0 = ____s_x_57, -- 1435
					x1 = ____temp_58, -- 1435
					y0 = ____s_y_59, -- 1435
					y1 = ____temp_60, -- 1435
					depth = ____temp_55, -- 1436
					passable = ____temp_61, -- 1438
					label = ____s_label_62, -- 1438
					id = ____s_id_63, -- 1439
					soft = ____temp_64, -- 1439
					hidden = ____temp_65, -- 1439
					breakable = ____temp_56, -- 1440
					interact = s.interact -- 1441
				} -- 1441
			end -- 1441
			i = i + 1 -- 1429
		end -- 1429
	end -- 1429
	do -- 1429
		i = 0 -- 1445
		while i < #room.stairs do -- 1445
			local st = room.stairs[i + 1] -- 1446
			local n = st.steps + 1 -- 1447
			local stepW = (st.x1 - st.x0) / n -- 1448
			local k = 0 -- 1449
			do -- 1449
				k = 0 -- 1450
				while k < n do -- 1450
					local y = st.y0 + (st.y1 - st.y0) * k / (n - 1) -- 1451
					local x0 = st.x0 + stepW * k -- 1452
					local ____self_boxes_70 = self.boxes -- 1455
					local ____temp_68 = x0 + stepW -- 1456
					local ____temp_69 = -8 -- 1456
					local ____temp_67 -- 1457
					if room.depth == nil then -- 1457
						____temp_67 = nil -- 1457
					else -- 1457
						____temp_67 = st.depth -- 1457
					end -- 1457
					____self_boxes_70[#____self_boxes_70 + 1] = { -- 1455
						x0 = x0, -- 1456
						x1 = ____temp_68, -- 1456
						y0 = ____temp_69, -- 1456
						y1 = y, -- 1456
						depth = ____temp_67, -- 1457
						passable = true -- 1458
					} -- 1458
					k = k + 1 -- 1450
				end -- 1450
			end -- 1450
			i = i + 1 -- 1445
		end -- 1445
	end -- 1445
end -- 1420
function Play.prototype.setupCampaign(self) -- 1468
	local wr = self.room -- 1469
	local c = wr.campaign -- 1470
	if c == nil then -- 1470
		return -- 1472
	end -- 1472
	self.roomStartTick = self.run.ticks -- 1474
	local ____opt_71 = self.run.props.opt_shadowdisc -- 1474
	if (____opt_71 and ____opt_71.broken) == true then -- 1474
		self.shadowDiscOn = true -- 1477
		self.shadowDiscT = 99 -- 1478
	end -- 1478
	if wr.key == "s1-crossroad" or wr.key == "escort1" or wr.key == "escort2" or wr.key == "escort3" or wr.key == "escort4" or wr.key == "escort5" then -- 1478
		self.run.joined = true -- 1483
	elseif wr.companion ~= nil and wr.companion.followAfter ~= nil then -- 1483
		local ____self_run_77 = self.run -- 1486
		local ____temp_76 -- 1486
		if wr.key == "s2-drygoods" then -- 1486
			local ____temp_75 = self.run.route ~= "drygoods" -- 1487
			if not ____temp_75 then -- 1487
				local ____opt_73 = self.run.props.s2_board -- 1487
				____temp_75 = (____opt_73 and ____opt_73.broken) == true -- 1487
			end -- 1487
			____temp_76 = ____temp_75 -- 1487
		else -- 1487
			____temp_76 = wr.key == "c1-yard" and self.run.c1Latch -- 1488
		end -- 1488
		____self_run_77.joined = ____temp_76 -- 1486
	end -- 1486
	local x = wr.minX + 60 -- 1490
	local y = 0 -- 1491
	local depth = 0 -- 1492
	if wr.key == "s2-drygoods" and self.run.route == "drygoods" then -- 1492
		x = wr.minX + 210 -- 1494
		depth = -32 -- 1495
	elseif wr.key == "s3-archway" and self.run.route == "drygoods" then -- 1495
		x = wr.minX + 40 -- 1497
		y = 32 -- 1498
		depth = 32 -- 1499
	end -- 1499
	self.player = { -- 1501
		x = x, -- 1502
		y = y, -- 1502
		depth = depth, -- 1502
		depthSpeed = 0, -- 1502
		vx = 0, -- 1502
		vy = 0, -- 1502
		w = SOLDIER_W, -- 1503
		h = SOLDIER_H, -- 1503
		onGround = y <= 0, -- 1503
		facing = 1, -- 1503
		crouch = false, -- 1503
		rollT = 0, -- 1503
		covered = false, -- 1503
		alive = true -- 1503
	} -- 1503
	self.partner = { -- 1505
		x = x + 60, -- 1506
		y = y, -- 1506
		depth = depth, -- 1506
		depthSpeed = 0, -- 1506
		vx = 0, -- 1506
		vy = 0, -- 1506
		w = CHILD_W, -- 1507
		h = CHILD_H, -- 1507
		onGround = y <= 0, -- 1507
		facing = 1, -- 1507
		crouch = false, -- 1507
		rollT = 0, -- 1507
		covered = false, -- 1507
		alive = true -- 1507
	} -- 1507
	self.cam.x = x -- 1509
	self.cam.y = y + CAM_LOOK_UP -- 1510
	self.phase = "run" -- 1511
	self.hp = self.maxHp -- 1512
	if self:isEscortRoom() and self.run.story.route == "soldier" then -- 1512
		if self.run.story.talents == nil then -- 1512
			self.run.story.talents = createStoryTalents(self.run.seed, 1) -- 1515
		end -- 1515
		local st = self.run.story.talents -- 1517
		local variants = ESCORT_VARIANTS[wr.key] -- 1518
		if self.run.source ~= "debug" and variants ~= nil and #variants > 0 then -- 1518
			st.variant = pickEscortVariant(self.run.seed, st.attempt, wr.key, #variants) -- 1520
		else -- 1520
			st.variant = 0 -- 1522
		end -- 1522
		if wr.key == "escort3" then -- 1522
			if st.room ~= "escort3" then -- 1522
				st.room = "escort3" -- 1528
				st.deferred = true -- 1529
				st.offers = {} -- 1530
			end -- 1530
		else -- 1530
			draftTalentOffers(st, wr.key, self.equippedWeapon) -- 1533
		end -- 1533
	end -- 1533
	self:buildEnemies() -- 1536
	self.pickups = wr.pickups == nil and ({}) or __TS__ArraySlice(wr.pickups) -- 1537
	local i = 0 -- 1538
	do -- 1538
		i = 0 -- 1539
		while i < #self.boxes do -- 1539
			do -- 1539
				local b = self.boxes[i + 1] -- 1540
				if b.id == nil then -- 1540
					goto __continue161 -- 1542
				end -- 1542
				local st = self.run.props[b.id] -- 1544
				if st ~= nil then -- 1544
					b.broken = st.broken -- 1546
					local ____temp_78 -- 1547
					if b.breakable == nil then -- 1547
						____temp_78 = nil -- 1547
					else -- 1547
						____temp_78 = __TS__ObjectAssign({}, b.breakable, {hp = st.hp}) -- 1547
					end -- 1547
					b.breakable = ____temp_78 -- 1547
					b.hidden = b.hidden == true and st.revealed ~= true -- 1548
					if b.hidden then -- 1548
						b.broken = true -- 1550
					end -- 1550
				elseif b.hidden == true then -- 1550
					b.broken = true -- 1554
				end -- 1554
			end -- 1554
			::__continue161:: -- 1554
			i = i + 1 -- 1539
		end -- 1539
	end -- 1539
	if wr.cart.bodyW > 0 then -- 1539
		self.cartAxle = wr.cart.startX -- 1558
		if self.run.props.c2_cart ~= nil and self.run.props.c2_cart.broken then -- 1558
			self.cartAxle = wr.cart.endX -- 1560
			self.cartDocked = true -- 1561
		end -- 1561
	end -- 1561
	self:log((("进入 " .. wr.name) .. " · ") .. self.run.route) -- 1564
end -- 1468
function Play.prototype.log(self, line) -- 1567
	local ____self_run_log_79 = self.run.log -- 1567
	____self_run_log_79[#____self_run_log_79 + 1] = (("[" .. tostring(self.run.ticks)) .. "] ") .. line -- 1568
	if #self.run.log > 120 then -- 1568
		table.remove(self.run.log, 1) -- 1570
	end -- 1570
end -- 1567
function Play.prototype.buildEnemies(self) -- 1574
	self.enemies = {} -- 1575
	if self.isCampaign then -- 1575
		local variants = ESCORT_VARIANTS[self.room.key] -- 1577
		local useVariant = self:isEscortRoom() and self.run.story.route == "soldier" and self.run.source ~= "debug" and variants ~= nil and #variants > 0 -- 1578
		local ____useVariant_83 -- 1583
		if useVariant then -- 1583
			local ____temp_82 = #variants - 1 -- 1584
			local ____opt_80 = self.run.story.talents -- 1584
			____useVariant_83 = math.max( -- 1584
				0, -- 1584
				math.min(____temp_82, ____opt_80 and ____opt_80.variant or 0) -- 1584
			) -- 1584
		else -- 1584
			____useVariant_83 = 0 -- 1585
		end -- 1585
		local vIdx = ____useVariant_83 -- 1583
		local spawnList = useVariant and variants[vIdx + 1] or self.room.spawns -- 1586
		local i = 0 -- 1587
		do -- 1587
			i = 0 -- 1588
			while i < #spawnList do -- 1588
				local sp = spawnList[i + 1] -- 1589
				local kind = sp.kind or "gunner" -- 1590
				local hp = sp.shieldHp or (kind == "shield" and 2 or 0) -- 1591
				local sx = useVariant and self.ox + sp.x or sp.x -- 1592
				local ____self_enemies_84 = self.enemies -- 1592
				____self_enemies_84[#____self_enemies_84 + 1] = { -- 1593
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
		local ____self_enemies_85 = self.enemies -- 1599
		____self_enemies_85[#____self_enemies_85 + 1] = { -- 1602
			x = self.ox + 430, -- 1602
			y = 0, -- 1602
			w = 26, -- 1602
			h = 84, -- 1602
			alive = true, -- 1602
			hitT = 0, -- 1602
			warnT = 0, -- 1602
			fireCd = 0 -- 1602
		} -- 1602
		local ____self_enemies_86 = self.enemies -- 1602
		____self_enemies_86[#____self_enemies_86 + 1] = { -- 1603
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
		local ____self_enemies_87 = self.enemies -- 1604
		____self_enemies_87[#____self_enemies_87 + 1] = { -- 1608
			x = self.ox + 340, -- 1608
			y = 0, -- 1608
			w = 26, -- 1608
			h = 84, -- 1608
			alive = true, -- 1608
			hitT = 0, -- 1608
			warnT = 0, -- 1608
			fireCd = 0 -- 1608
		} -- 1608
		local ____self_enemies_88 = self.enemies -- 1608
		____self_enemies_88[#____self_enemies_88 + 1] = { -- 1609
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
	local ____self_events_89 = self.events -- 1615
	____self_events_89[#____self_events_89 + 1] = {seq = self.eventSeq, tick = self.ticks, name = name, data = data} -- 1616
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
					goto __continue182 -- 1648
				end -- 1648
				keep[#keep + 1] = e -- 1650
			end -- 1650
			::__continue182:: -- 1650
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
	self.reloadOpen = true -- 1745
	self.reloadAnswerTicks = 0 -- 1746
	self.reloadWorldTicks = 0 -- 1747
	self.reloadPath = {RELOAD_START} -- 1748
	self.reloadPendingEffect = "" -- 1749
	self.reloadTryCount = self.reloadTryCount + 1 -- 1750
	self:emit( -- 1751
		"reloadOpen", -- 1751
		{ -- 1751
			tryCount = self.reloadTryCount, -- 1751
			needTicks = self:reloadNeedTicks() -- 1751
		} -- 1751
	) -- 1751
end -- 1744
function Play.prototype.closeReloadPuzzle(self) -- 1755
	self.reloadOpen = false -- 1756
	self.reloadAnswerTicks = 0 -- 1757
	self.reloadWorldTicks = 0 -- 1758
	self.reloadPath = {RELOAD_START} -- 1759
	self.reloadPendingEffect = "" -- 1760
end -- 1755
function Play.prototype.reloadTapNode(self, node) -- 1767
	if not self.reloadOpen then -- 1767
		return -- 1769
	end -- 1769
	local path = self.reloadPath -- 1771
	local last = path[#path] -- 1772
	if __TS__ArrayIndexOf(path, node) >= 0 or not reloadAdjacent(last, node) then -- 1772
		self.reloadPath = {RELOAD_START} -- 1774
		self:emit("reloadInvalid", {node = node, at = last}) -- 1775
		return -- 1776
	end -- 1776
	path[#path + 1] = node -- 1778
	if node ~= RELOAD_TARGET then -- 1778
		self:emit("reloadNode", {node = node, pathLength = #path}) -- 1780
		return -- 1781
	end -- 1781
	if not reloadPathValid(path) then -- 1781
		self.reloadPath = {RELOAD_START} -- 1784
		self:emit("reloadInvalid", {node = node, at = last}) -- 1785
		return -- 1786
	end -- 1786
	self.reloadPendingEffect = reloadEffectOf(path) -- 1788
	self.reloadOpen = false -- 1789
	self.reloadT = 0 -- 1790
	self:emit("reloadSolved", {effect = self.reloadPendingEffect, answerTicks = self.reloadAnswerTicks, pathLength = #path}) -- 1791
	self:flashSet( -- 1794
		"枪机复位 · " .. reloadEffectName(self.reloadPendingEffect), -- 1794
		1.4 -- 1794
	) -- 1794
end -- 1767
function Play.prototype.consumeReloadEffect(self) -- 1798
	local e = self.reloadPendingEffect -- 1799
	if e ~= "" then -- 1799
		self.reloadPendingEffect = "" -- 1801
	end -- 1801
	return e -- 1803
end -- 1798
function Play.prototype.echoToSource(self, from, count, delayTicks) -- 1810
	if count == nil then -- 1810
		count = 1 -- 1810
	end -- 1810
	if delayTicks == nil then -- 1810
		delayTicks = 60 -- 1810
	end -- 1810
	local best = -1 -- 1811
	local bestD = 1000000000 -- 1812
	local i = 0 -- 1813
	local woken = {} -- 1814
	local n = 0 -- 1815
	while n < count do -- 1815
		best = -1 -- 1817
		bestD = 1000000000 -- 1818
		do -- 1818
			i = 0 -- 1819
			while i < #self.enemies do -- 1819
				do -- 1819
					if woken[i] == true then -- 1819
						goto __continue216 -- 1821
					end -- 1821
					local e = self.enemies[i + 1] -- 1823
					if not e.alive then -- 1823
						goto __continue216 -- 1825
					end -- 1825
					local d = math.abs(e.x - from.x) -- 1827
					if d < bestD then -- 1827
						bestD = d -- 1829
						best = i -- 1830
					end -- 1830
				end -- 1830
				::__continue216:: -- 1830
				i = i + 1 -- 1819
			end -- 1819
		end -- 1819
		if best < 0 then -- 1819
			break -- 1834
		end -- 1834
		woken[best] = true -- 1836
		local e = self.enemies[best + 1] -- 1837
		e.awake = true -- 1838
		e.warnT = 0 -- 1839
		e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 1840
		n = n + 1 -- 1841
	end -- 1841
	if n == 0 then -- 1841
		return -- 1844
	end -- 1844
	self:flashSet(n > 1 and "回声引到多处声源 · 敌群同时抬枪" or "回声引到声源 · 他先抬枪", 1) -- 1846
end -- 1810
function Play.prototype.reloadTicks(self) -- 1849
	return math.max(6, self.run.inventory.quickbelt > 0 and 36 or 54) -- 1850
end -- 1849
function Play.prototype.update(self, dt, input) -- 1853
	self:syncCraftBench() -- 1854
	if not self.paused and self.craftBench.active and input.pause.pressed then -- 1854
		self:closeCraftBench() -- 1856
		return -- 1857
	end -- 1857
	if input.pause.pressed then -- 1857
		self.paused = not self.paused -- 1860
	end -- 1860
	if self.flashT > 0 then -- 1860
		self.flashT = self.flashT - dt -- 1863
		if self.flashT <= 0 then -- 1863
			self.flash = "" -- 1865
		end -- 1865
	end -- 1865
	if self.traceT > 0 then -- 1865
		self.traceT = self.traceT - dt -- 1869
		if self.traceT <= 0 then -- 1869
			self.trace = nil -- 1871
		end -- 1871
	end -- 1871
	if self.paused then -- 1871
		self:updateCamera(dt) -- 1875
		return -- 1876
	end -- 1876
	if self.escortFailed then -- 1876
		self.escortFailedTicks = self.escortFailedTicks + 1 -- 1880
		self:updateCamera(dt) -- 1881
		return -- 1882
	end -- 1882
	if self.craftBench.active then -- 1882
		self:updateCamera(dt) -- 1887
		return -- 1888
	end -- 1888
	if self.talentModalActive and #self:getStoryTalentOffers() > 0 and not self.reloadOpen then -- 1888
		self:updateCamera(dt) -- 1892
		return -- 1893
	end -- 1893
	if self.reloadOpen then -- 1893
		local needTicks = self:reloadNeedTicks() -- 1899
		self.reloadAnswerTicks = self.reloadAnswerTicks + 1 -- 1900
		if self.reloadAnswerTicks > needTicks then -- 1900
			self.reloadOpen = false -- 1902
			self.reloadPendingEffect = "" -- 1903
			self:emit("reloadTimeout", {answerTicks = self.reloadAnswerTicks, needTicks = needTicks}) -- 1904
			self:flashSet("换弹超时 · 普通装填", 1.2) -- 1905
		elseif self.reloadAnswerTicks % RELOAD_ANSWER_PER_WORLD ~= 0 then -- 1905
			self:updateCamera(dt) -- 1907
			return -- 1908
		else -- 1908
			self.reloadWorldTicks = self.reloadWorldTicks + 1 -- 1910
		end -- 1910
	end -- 1910
	self.ticks = self.ticks + 1 -- 1914
	if self.shadowDiscOn and self.shadowDiscT < 5 then -- 1914
		self.shadowDiscT = self.shadowDiscT + dt -- 1917
	end -- 1917
	if self.invulnT > 0 then -- 1917
		self.invulnT = self.invulnT - 1 -- 1922
	end -- 1922
	if self.isCampaign then -- 1922
		local ____self_run_90, ____ticks_91 = self.run, "ticks" -- 1922
		____self_run_90[____ticks_91] = ____self_run_90[____ticks_91] + 1 -- 1925
		self.run.roomTicks[self.room.key] = (self.run.roomTicks[self.room.key] or 0) + 1 -- 1926
	end -- 1926
	local p = self.player -- 1928
	self:stepPlayer(p, dt, input) -- 1929
	self:refreshCover(p, input) -- 1931
	if self.carryOn then -- 1931
		self:carryPose() -- 1933
	end -- 1933
	if self.isCampaign then -- 1933
		self:stepCampaign(dt, input) -- 1936
		if not self.carryOn then -- 1936
			self:stepCampaignPartner(dt) -- 1938
		end -- 1938
	end -- 1938
	self:stepEnemies(dt, input) -- 1943
	if not self.isCampaign then -- 1943
		self:stepStory(dt, input) -- 1945
		self:stepEscort(dt, input) -- 1946
		self:stepVillage(dt, input) -- 1947
		self:stepChase(dt, input) -- 1948
		self:stepInteract(dt, input) -- 1949
	end -- 1949
	self:updateGate() -- 1951
	self:updateCamera(dt) -- 1952
	self:syncStory() -- 1954
end -- 1853
function Play.prototype.underLowArch(self, a) -- 1961
	local arch = self.room.arch -- 1962
	if arch.h <= 0 then -- 1962
		return false -- 1964
	end -- 1964
	if a.x + a.w / 2 <= arch.x0 or a.x - a.w / 2 >= arch.x1 then -- 1964
		return false -- 1967
	end -- 1967
	local top = arch.y + arch.h -- 1969
	return a.y + CHILD_H > top and a.y + CHILD_CROUCH_H <= top -- 1970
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
					goto __continue250 -- 1985
				end -- 1985
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 1985
					goto __continue250 -- 1988
				end -- 1988
				local gap = math.max(b.x0 - (a.x + half), a.x - half - b.x1, 0) -- 1990
				if gap < bestGap then -- 1990
					bestGap = gap -- 1992
					best = b -- 1993
				end -- 1993
			end -- 1993
			::__continue250:: -- 1993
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
	local ____fromRight_92 -- 2010
	if fromRight then -- 2010
		____fromRight_92 = edge >= a.x - 0.001 and edge <= enemy.x -- 2010
	else -- 2010
		____fromRight_92 = edge <= a.x + 0.001 and edge >= enemy.x -- 2011
	end -- 2011
	local between = ____fromRight_92 -- 2010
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
					goto __continue259 -- 2025
				end -- 2025
				local d = math.abs(e.x - a.x) -- 2027
				if d < bestD then -- 2027
					bestD = d -- 2029
					best = e -- 2030
				end -- 2030
			end -- 2030
			::__continue259:: -- 2030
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
	local ____table_childMode_93 -- 2061
	if self.childMode then -- 2061
		____table_childMode_93 = math.abs(a.depth - (c.depth or 0)) <= 48 -- 2062
	else -- 2062
		____table_childMode_93 = inReachDepth(a.depth, c.depth or 0) -- 2063
	end -- 2063
	local depthOk = ____table_childMode_93 -- 2061
	return math.abs(a.x - handleX) <= ____exports.CART_REACH and math.abs(a.y - c.baseY) <= 40 and depthOk -- 2064
end -- 2055
function Play.prototype.nearLowLedge(self, a) -- 2069
	local reach = 26 -- 2070
	local x0 = a.facing > 0 and a.x + a.w / 2 or a.x - a.w / 2 - reach -- 2071
	local x1 = x0 + reach -- 2072
	local i = 0 -- 2073
	do -- 2073
		i = 0 -- 2074
		while i < #self.boxes do -- 2074
			do -- 2074
				local b = self.boxes[i + 1] -- 2075
				if b.x1 <= x0 or b.x0 >= x1 or b.soft or b.hidden or b.broken or not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 2075
					goto __continue268 -- 2077
				end -- 2077
				local rise = b.y1 - a.y -- 2079
				if rise > 0 and rise <= LEDGE_RISE then -- 2079
					return true -- 2081
				end -- 2081
			end -- 2081
			::__continue268:: -- 2081
			i = i + 1 -- 2074
		end -- 2074
	end -- 2074
	return false -- 2084
end -- 2069
function Play.prototype.stepPlayer(self, a, dt, input) -- 2087
	a.depthSpeed = 0 -- 2088
	if not a.alive then -- 2088
		return -- 2090
	end -- 2090
	local isChild = self.childMode -- 2092
	local lowArch = isChild and self:underLowArch(a) -- 2094
	if self:storyLocked() then -- 2094
		a.vx = 0 -- 2097
		a.crouch = isChild and lowArch -- 2098
		a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2099
		self:fallY(a, dt) -- 2100
		return -- 2101
	end -- 2101
	if not isChild and self.escort.state == "calming" then -- 2101
		a.crouch = false -- 2105
		a.h = SOLDIER_H -- 2106
		a.vx = 0 -- 2107
		self:fallY(a, dt) -- 2108
		return -- 2109
	end -- 2109
	local downCrouch = self.room.depth == nil and input.moveY > 0 -- 2111
	a.crouch = isChild and (input.crouch.held or downCrouch or lowArch) and a.onGround -- 2112
	a.h = a.crouch and CHILD_CROUCH_H or (isChild and CHILD_H or SOLDIER_H) -- 2113
	local nearCover = not isChild and self:nearCover(a) -- 2114
	a.covered = nearCover and input.cover.held -- 2115
	local gripIntent = not self.gripping and input.interact.pressed and self:cartHandleInReach(a) -- 2117
	if a.rollT > 0 then -- 2117
		a.rollT = a.rollT - dt -- 2121
		local rollSpd = self:isEscortRoom() and ROLL_SPEED * (1 + 0.08 * self:talentRank("stride")) or ROLL_SPEED -- 2122
		a.vx = a.facing * rollSpd -- 2123
		self:slideX(a, a.vx * dt) -- 2124
		self:fallY(a, dt) -- 2125
		if a.rollT <= 0 then -- 2125
			self:flashSet("翻滚结束", 0.5) -- 2127
		end -- 2127
		return -- 2129
	end -- 2129
	local peacefulRoom = self.room.key == "museum" or self.room.key == "tower" -- 2132
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and input.jump.pressed and a.onGround then -- 2132
		if input.moveX ~= 0 then -- 2132
			a.facing = input.moveX > 0 and 1 or -1 -- 2135
		end -- 2135
		if self:nearLowLedge(a) then -- 2135
			a.vy = SOLDIER_JUMP -- 2139
			a.onGround = false -- 2140
			self:flashSet("翻上去", 0.3) -- 2141
			return -- 2142
		end -- 2142
		a.rollT = ROLL_TIME -- 2144
		self:flashSet("翻滚", 0.3) -- 2145
		return -- 2146
	end -- 2146
	local speed = isChild and CHILD_SPEED or SOLDIER_SPEED -- 2149
	if isChild then -- 2149
		if input.cover.held then -- 2149
			speed = CHILD_SLOW -- 2152
		end -- 2152
		if a.crouch then -- 2152
			speed = CHILD_SLOW -- 2155
		elseif self.room.key == "forest" and self.forestPath == "ditch" and a.x >= self.ox + 700 and a.x <= self.ox + 1140 then -- 2155
			speed = CHILD_SPEED * 1.22 -- 2159
		end -- 2159
	else -- 2159
		if self:isEscortRoom() then -- 2159
			speed = speed * (1 + 0.1 * self:talentRank("stride")) -- 2163
		end -- 2163
		if a.covered then -- 2163
			speed = speed * 0.45 -- 2166
		end -- 2166
	end -- 2166
	local handsBusy = self.gripping or gripIntent or self.reloadOpen -- 2171
	local dir = (self.gripping or self.reloadOpen) and 0 or input.moveX -- 2172
	local depthDir = self.room.depth ~= nil and not handsBusy and -input.moveY or 0 -- 2174
	local diagonal = dir ~= 0 and depthDir ~= 0 and DIAGONAL_SCALE or 1 -- 2175
	if dir ~= 0 then -- 2175
		a.facing = dir > 0 and 1 or -1 -- 2177
	end -- 2177
	a.vx = dir * speed * diagonal -- 2179
	if isChild and not self.gripping and not gripIntent and input.jump.pressed and a.onGround and not a.crouch then -- 2179
		a.vy = CHILD_JUMP -- 2183
		a.onGround = false -- 2184
		self:flashSet("跳", 0.25) -- 2185
	end -- 2185
	local previousDepth = a.depth -- 2189
	self:slideDepth(a, depthDir * speed * DEPTH_SPEED_RATIO * diagonal * dt) -- 2190
	a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2191
	self:slideX(a, a.vx * dt) -- 2192
	self:fallY(a, dt) -- 2193
	if not isChild and not peacefulRoom and not self.gripping and not gripIntent and not self.reloadOpen and input.fire.pressed then -- 2193
		self:shoot(a) -- 2197
	end -- 2197
	local ____temp_96 = not isChild and not peacefulRoom and not self.gripping and not self.reloadOpen and self.reloadPendingEffect == "" -- 2200
	if ____temp_96 then -- 2200
		local ____opt_94 = self.room.campaign -- 2200
		____temp_96 = (____opt_94 and ____opt_94.reloadPuzzle) == true -- 2200
	end -- 2200
	if ____temp_96 and input.flare.pressed then -- 2200
		self:beginReload() -- 2202
	end -- 2202
end -- 2087
function Play.prototype.stepPartner(self, p, dt) -- 2207
	local a = self.partner -- 2208
	if not a.alive then -- 2208
		return -- 2210
	end -- 2210
	a.crouch = false -- 2212
	a.h = a.w == CHILD_W and CHILD_H or SOLDIER_H -- 2213
	a.vx = 0 -- 2214
	a.depthSpeed = 0 -- 2215
	self:fallY(a, dt) -- 2216
end -- 2207
function Play.prototype.stepEscort(self, dt, input) -- 2223
	local a = self.partner -- 2224
	a.depthSpeed = 0 -- 2225
	if not a.alive then -- 2225
		return -- 2227
	end -- 2227
	if self.room.key == "gatepath" then -- 2227
		if self.carryOn then -- 2227
			return -- 2232
		end -- 2232
		local p = self.player -- 2235
		a.depth = p.depth -- 2236
		a.facing = p.facing -- 2237
		a.crouch = false -- 2238
		a.h = CHILD_H -- 2239
		a.x = p.x - p.facing * (CHILD_W / 2 + 8) -- 2240
		a.y = p.y -- 2241
		a.vy = 0 -- 2242
		a.vx = p.vx -- 2243
		a.onGround = p.onGround -- 2244
		return -- 2245
	end -- 2245
	if not self:escortOn() then -- 2245
		a.vx = 0 -- 2248
		self:fallY(a, dt) -- 2249
		return -- 2250
	end -- 2250
	local p = self.player -- 2252
	local dist = inReachDepth(p.depth, a.depth) and math.abs(p.x - a.x) or 1000000000 -- 2253
	local hadKnock1 = self.escort.knock1 -- 2254
	local hadKnock2 = self.escort.knock2 -- 2255
	self.calmConsumed = self.escort:update( -- 2256
		input, -- 2256
		p.x, -- 2256
		p.facing, -- 2256
		a.x, -- 2256
		dist -- 2256
	) -- 2256
	if not hadKnock1 and self.escort.knock1 then -- 2256
		self:emit("knock", {count = 1, x = a.x, room = self.room.key}) -- 2259
	end -- 2259
	if not hadKnock2 and self.escort.knock2 then -- 2259
		self:emit("knock", {count = 2, x = a.x, room = self.room.key}) -- 2262
	end -- 2262
	a.crouch = self.escort.crouchPose -- 2264
	a.h = a.crouch and CHILD_CROUCH_H or CHILD_H -- 2265
	local dir = self.escort:moveDir(a.x) -- 2266
	local road = self.room.depth -- 2267
	local targetDepth = self.escort.state == "follow" and p.depth or 0 -- 2268
	local desiredDepth = road == nil and targetDepth or math.max( -- 2269
		road.min, -- 2269
		math.min(road.max, targetDepth) -- 2269
	) -- 2269
	local budget = dir == 0 and 0 or self:pathBudget( -- 2270
		a.x, -- 2270
		a.y, -- 2270
		a.h, -- 2270
		a.w, -- 2270
		a.depth, -- 2270
		dir, -- 2270
		54 -- 2270
	) -- 2270
	local targetBudget = dir == 0 and 0 or self:pathBudget( -- 2271
		a.x, -- 2271
		a.y, -- 2271
		a.h, -- 2271
		a.w, -- 2271
		desiredDepth, -- 2271
		dir, -- 2271
		54 -- 2271
	) -- 2271
	if dir ~= 0 then -- 2271
		if budget <= 1 then -- 2271
			if targetBudget <= 1 then -- 2271
				local lane = self:detourLane( -- 2276
					a.x, -- 2276
					a.y, -- 2276
					a.h, -- 2276
					a.w, -- 2276
					a.depth, -- 2276
					dir, -- 2276
					desiredDepth, -- 2276
					64 -- 2276
				) -- 2276
				desiredDepth = lane ~= nil and lane or a.depth -- 2277
			end -- 2277
		elseif targetBudget <= 1 then -- 2277
			desiredDepth = a.depth -- 2281
		end -- 2281
	end -- 2281
	if not self.escort.stopped then -- 2281
		local previousDepth = a.depth -- 2285
		local travel = CHILD_SPEED * DEPTH_SPEED_RATIO * dt -- 2286
		local distance = math.max( -- 2287
			-travel, -- 2287
			math.min(travel, desiredDepth - previousDepth) -- 2287
		) -- 2287
		self:slideDepth(a, distance) -- 2288
		a.depthSpeed = dt > 0 and (a.depth - previousDepth) / dt or 0 -- 2289
	end -- 2289
	if dir ~= 0 and budget > 1 then -- 2289
		a.facing = dir -- 2292
		a.vx = dir * CHILD_SPEED -- 2293
		self:slideX( -- 2294
			a, -- 2294
			dir * math.min(CHILD_SPEED * dt, budget) -- 2294
		) -- 2294
	else -- 2294
		a.vx = 0 -- 2296
	end -- 2296
	self:fallY(a, dt) -- 2298
end -- 2223
function Play.prototype.escortOn(self) -- 2302
	if self.room.key == "checkpoint" then -- 2302
		return true -- 2304
	end -- 2304
	if self.room.key == "gatepath" then -- 2304
		return true -- 2307
	end -- 2307
	if self.room.key == "prologue" then -- 2307
		return self.phase == "prologue-follow" -- 2310
	end -- 2310
	if self.room.key == "escort1" or self.room.key == "escort2" or self.room.key == "escort3" or self.room.key == "escort4" or self.room.key == "escort5" then -- 2310
		return true -- 2314
	end -- 2314
	return self.room.key == "street" -- 2316
end -- 2302
function Play.prototype.storyLocked(self) -- 2320
	if self.caughtT > 0 then -- 2320
		return true -- 2322
	end -- 2322
	if self.room.key == "prologue" and (self.phase == "prologue-wake" or self.phase == "prologue-shadow" or self.phase == "prologue-hide") then -- 2322
		return true -- 2326
	end -- 2326
	if self.room.key == "prologue" and self.phase == "prologue-give" then -- 2326
		return true -- 2329
	end -- 2329
	if self.room.key == "gate" and (self.phase == "gate-farewell" or self.phase == "gate-count" or self.phase == "gate-wait" or self.phase == "gate-hand") then -- 2329
		return true -- 2332
	end -- 2332
	if self.room.key == "tower" and (self.phase == "tower-knock" or self.phase == "tower-given") then -- 2332
		return true -- 2335
	end -- 2335
	if self.room.key == "museum" and self.phase == "museum-knock" then -- 2335
		return true -- 2338
	end -- 2338
	if self.craftBench.active then -- 2338
		return true -- 2342
	end -- 2342
	return false -- 2344
end -- 2320
function Play.prototype.swapToChild(self, x) -- 2348
	local tmp = self.player -- 2349
	self.player = self.partner -- 2350
	self.partner = tmp -- 2351
	self.childMode = true -- 2352
	self.player.alive = true -- 2353
	self.player.x = self.ox + x -- 2354
	self.player.y = 0 -- 2355
	self.player.depth = 0 -- 2356
	self.player.depthSpeed = 0 -- 2357
	self.player.vy = 0 -- 2358
	self.player.vx = 0 -- 2359
	self.player.onGround = true -- 2360
	self.player.crouch = false -- 2361
	self.player.h = CHILD_H -- 2362
	self.player.facing = 1 -- 2363
	self.partner.alive = true -- 2364
	self.cam.x = self.player.x -- 2365
end -- 2348
function Play.prototype.swapToSoldier(self, x, childX) -- 2369
	local tmp = self.player -- 2370
	self.player = self.partner -- 2371
	self.partner = tmp -- 2372
	self.childMode = false -- 2373
	self.player.alive = true -- 2374
	self.player.x = self.ox + x -- 2375
	self.player.y = 0 -- 2376
	self.player.depth = 0 -- 2377
	self.player.depthSpeed = 0 -- 2378
	self.player.vy = 0 -- 2379
	self.player.vx = 0 -- 2380
	self.player.onGround = true -- 2381
	self.player.crouch = false -- 2382
	self.player.h = SOLDIER_H -- 2383
	self.player.facing = 1 -- 2384
	self.partner.alive = true -- 2385
	self.partner.x = self.ox + childX -- 2386
	self.partner.y = 0 -- 2387
	self.partner.depth = 0 -- 2388
	self.partner.depthSpeed = 0 -- 2389
	self.partner.vx = 0 -- 2390
	self.partner.vy = 0 -- 2391
	self.partner.onGround = true -- 2392
	self.partner.crouch = true -- 2393
	self.partner.h = CHILD_CROUCH_H -- 2394
	self.cam.x = self.player.x -- 2395
end -- 2369
function Play.prototype.stepStory(self, dt, input) -- 2399
	if self.room.key == "prologue" then -- 2399
		self:stepPrologue(dt, input) -- 2401
	elseif self.room.key == "street" then -- 2401
		self:stepStreet(dt, input) -- 2403
	elseif self.room.key == "gate" then -- 2403
		self:stepGate(dt, input) -- 2405
	elseif self.room.key == "gatepath" then -- 2405
		self:stepGatePath() -- 2407
	elseif self.room.key == "tower" then -- 2407
		self:stepTower(dt, input) -- 2409
	elseif self.room.key == "museum" then -- 2409
		self:stepMuseum(dt, input) -- 2411
	end -- 2411
end -- 2399
function Play.prototype.canPersistProgress(self) -- 2417
	return not self.isCampaign and self.run.source == "official" -- 2418
end -- 2417
function Play.prototype.wellWindow(self) -- 2422
	return self:canPersistProgress() and not self.archive.artifactOwned and self.archive.childCleared and self.archive.soldierCleared -- 2423
end -- 2422
function Play.prototype.nearWell(self) -- 2428
	return math.abs(self.player.x - (self.ox + self.wellX)) <= 44 and self.player.y < 20 and inReachDepth(self.player.depth, 0) -- 2429
end -- 2428
function Play.prototype.nearbyPrologueFeature(self) -- 2433
	if self.room.key ~= "prologue" or self.phase ~= "prologue-follow" or self.paused or self.childMode or self.escort.stopped or not self.player.alive or not self.player.onGround or self.player.y >= 20 then -- 2433
		return nil -- 2436
	end -- 2436
	for ____, kind in ipairs({"niche", "well"}) do -- 2438
		local feature = PROLOGUE_FEATURES[kind] -- 2439
		if self.ticks >= self.prologueFeatureUntil[kind] and math.abs(self.player.x - (self.ox + feature.x)) <= feature.reach and inReachDepth(self.player.depth, feature.depth) then -- 2439
			return kind -- 2443
		end -- 2443
	end -- 2443
	return nil -- 2446
end -- 2433
function Play.prototype.pickWell(self) -- 2453
	if not self:wellWindow() or self.wellTaken or self.phase ~= "prologue-wait" or not self:nearWell() then -- 2453
		return false -- 2455
	end -- 2455
	self.phase = "prologue-well" -- 2457
	self.phaseTick = 0 -- 2458
	self.wellOpen = false -- 2459
	self:flashSet("井沿 · 伸手下去", 1.4) -- 2460
	self:log("旧井拾取") -- 2461
	return true -- 2462
end -- 2453
function Play.prototype.stepPrologue(self, dt, input) -- 2465
	local child = self.partner -- 2466
	if self.museumReturn then -- 2466
		self.museumReturn = false -- 2469
		self.phase = "prologue-wait" -- 2470
		self.phaseTick = 0 -- 2471
		self.player.x = self.ox + 260 -- 2472
		self.player.y = 0 -- 2473
		self.player.depth = 0 -- 2474
		self:flashSet("回到柜边 · 小满还在柜后", 1.6) -- 2475
	end -- 2475
	if self.phase == "prologue-wake" then -- 2475
		self.introTick = self.introTick + 1 -- 2479
		if self.introTick == 60 then -- 2479
			self:flashSet("门外有人唤 · 小满", 1.2) -- 2481
		end -- 2481
		if self.introTick >= ____exports.PROLOGUE_WAKE_TICKS then -- 2481
			self.phase = "prologue-shadow" -- 2484
			self.introTick = 0 -- 2485
			self:flashSet("门缝里两道影子", 1.2) -- 2486
			self:emit("prologueBeat", {beat = "wake", ticks = ____exports.PROLOGUE_WAKE_TICKS}) -- 2487
		end -- 2487
		return -- 2489
	end -- 2489
	if self.phase == "prologue-shadow" then -- 2489
		self.introTick = self.introTick + 1 -- 2492
		if self.introTick >= ____exports.PROLOGUE_SHADOW_TICKS then -- 2492
			self.phase = "prologue-escape" -- 2495
			self.introTick = 0 -- 2496
			self.escapeRemaining = self.escapeDuration -- 2497
			self.escapeRetryCount = 0 -- 2498
			self:swapToChild(100) -- 2499
			self:flashSet( -- 2500
				("逃进倒柜 · 限时 " .. __TS__NumberToFixed(self.escapeDuration, 1)) .. " 秒", -- 2500
				1.6 -- 2500
			) -- 2500
			self:emit("prologueBeat", {beat = "escape", ticks = ____exports.PROLOGUE_SHADOW_TICKS, duration = self.escapeDuration}) -- 2501
		end -- 2501
		return -- 2505
	end -- 2505
	if self.phase == "prologue-escape" then -- 2505
		self.escapeRemaining = math.max(0, self.escapeRemaining - STEP) -- 2508
		if self.player.x >= self.ox + ____exports.PROLOGUE_CABINET_X then -- 2508
			self.phase = "prologue-hide" -- 2511
			self.introTick = 0 -- 2512
			self.player.vx = 0 -- 2513
			self.player.crouch = true -- 2514
			self.player.h = CHILD_CROUCH_H -- 2515
			self:flashSet("柜门合上 · 屏住呼吸", 1.4) -- 2516
			self:emit("prologueBeat", {beat = "hide", x = self.player.x, delay = self.escapeDuration - self.escapeRemaining}) -- 2517
			return -- 2521
		end -- 2521
		if self.escapeRemaining <= 0 then -- 2521
			self.escapeRetryCount = self.escapeRetryCount + 1 -- 2525
			self.player.x = self.ox + 100 -- 2526
			self.player.y = 0 -- 2527
			self.player.depth = 0 -- 2528
			self.player.vx = 0 -- 2529
			self.player.vy = 0 -- 2530
			self.escapeRemaining = self.escapeDuration -- 2531
			self:flashSet("再快一点 · 退回门口", 1.4) -- 2532
			self:emit("prologueBeat", {beat = "escapeRetry", attempt = self.escapeRetryCount}) -- 2533
			return -- 2534
		end -- 2534
		return -- 2536
	end -- 2536
	if self.phase == "prologue-hide" then -- 2536
		self.introTick = self.introTick + 1 -- 2539
		if self.introTick >= ____exports.PROLOGUE_HIDE_TICKS then -- 2539
			self.phase = "prologue-wait" -- 2542
			self.phaseTick = 0 -- 2543
			self.introTick = 0 -- 2544
			self:swapToSoldier(260, 300) -- 2545
			self:flashSet("周戍蹲到柜边 · 点 E 递针套", 1.6) -- 2546
			self:emit("prologueBeat", {beat = "wait", ticks = ____exports.PROLOGUE_HIDE_TICKS}) -- 2547
		end -- 2547
		return -- 2549
	end -- 2549
	self.wellOpen = self.phase == "prologue-wait" and self:wellWindow() and not self.wellTaken -- 2552
	if self.phase == "prologue-wait" then -- 2552
		child.crouch = true -- 2554
		child.h = CHILD_CROUCH_H -- 2555
		if self.wellOpen and input.interact.pressed and self:nearWell() then -- 2555
			self:pickWell() -- 2557
			return -- 2558
		end -- 2558
		if not self.wellOpen and self:canPersistProgress() and self.archive.artifactOwned and not self.archive.museumSeen and self:nearWell() and input.interact.pressed then -- 2558
			self.archive.museumPhase = "well_reflect" -- 2563
			self.archiveDirty = true -- 2564
			self:requestRoom("museum", "初次使用 · 时间穿梭器") -- 2565
			return -- 2566
		end -- 2566
		local reach = (self.room.story == nil or self.room.story.prologue == nil) and 46 or self.room.story.prologue.giveReach -- 2568
		local near = math.abs(self.player.x - child.x) <= reach and inReachDepth(self.player.depth, child.depth) -- 2570
		if near and input.interact.pressed then -- 2570
			self.phase = "prologue-give" -- 2572
			self.phaseTick = 0 -- 2573
			self:flashSet("递出针套", 1) -- 2574
		end -- 2574
		return -- 2576
	end -- 2576
	if self.phase == "prologue-well" then -- 2576
		self.phaseTick = self.phaseTick + 1 -- 2580
		if self.phaseTick == 12 then -- 2580
			self:flashSet("井底有光 · 一截铁柄", 1.2) -- 2582
		elseif self.phaseTick >= 30 then -- 2582
			self.phase = "prologue-wait" -- 2584
			self.phaseTick = 0 -- 2585
			self.wellTaken = true -- 2586
			self.wellOpen = false -- 2587
			self.run.archive.artifactOwned = true -- 2588
			self.archiveDirty = true -- 2589
			self:emit("artifactFound", { -- 2590
				x = self.ox + self.wellX, -- 2591
				y = 0, -- 2591
				room = "prologue", -- 2591
				once = true, -- 2591
				source = self.run.source -- 2592
			}) -- 2592
			self:flashSet("时间穿梭器 · 收进袖口", 2) -- 2594
			self:log("井底取到时间穿梭器") -- 2595
		end -- 2595
		return -- 2597
	end -- 2597
	if self.phase == "prologue-give" then -- 2597
		self.phaseTick = self.phaseTick + 1 -- 2600
		if self.phaseTick == 36 then -- 2600
			self:flashSet("针套递过去", 0.9) -- 2602
		elseif self.phaseTick == 108 then -- 2602
			self:flashSet("纸条塞进针套", 1) -- 2604
		elseif self.phaseTick >= ____exports.PROLOGUE_GIVE_TICKS then -- 2604
			self.phase = "prologue-follow" -- 2606
			self.phaseTick = 0 -- 2607
			child.crouch = false -- 2608
			child.h = CHILD_H -- 2609
			self:flashSet("她跟上了", 1.2) -- 2610
		end -- 2610
		return -- 2612
	end -- 2612
	if input.interact.pressed then -- 2612
		local kind = self:nearbyPrologueFeature() -- 2615
		if kind ~= nil then -- 2615
			local feature = PROLOGUE_FEATURES[kind] -- 2617
			self.prologueFeatureUntil[kind] = self.ticks + feature.duration -- 2618
			self:emit("interactUsed", {kind = kind == "niche" and "yard_pinwheel" or "yard_bucket", x = self.ox + feature.x}) -- 2619
		end -- 2619
	end -- 2619
	if self.player.x >= self.ox + 660 and child.x >= self.ox + 620 then -- 2619
		local next = self.run.source == "debug" and "street" or "s1-crossroad" -- 2624
		self:requestRoom(next, "序章跟到门口") -- 2625
		self:flashSet(next == "s1-crossroad" and "进十字街" or "进街道", 1.2) -- 2626
	end -- 2626
end -- 2465
function Play.prototype.stepStreet(self, dt, input) -- 2631
	local p = self.player -- 2632
	local c = self.partner -- 2633
	if p.x >= self.ox + 900 and c.x >= self.ox + 860 then -- 2633
		local next = self.run.source == "debug" and "checkpoint" or "s1-crossroad" -- 2635
		self:requestRoom(next, "两人都到街尾") -- 2636
		self:flashSet(next == "s1-crossroad" and "进十字街" or "到检查站", 1.2) -- 2637
	end -- 2637
end -- 2631
function Play.prototype.stepGate(self, dt, input) -- 2642
	local ____temp_97 -- 2643
	if self.room.story == nil then -- 2643
		____temp_97 = nil -- 2643
	else -- 2643
		____temp_97 = self.room.story.gate -- 2643
	end -- 2643
	local g = ____temp_97 -- 2643
	if g == nil then -- 2643
		return -- 2645
	end -- 2645
	local p = self.player -- 2647
	if self.phase == "gate-idle" then -- 2647
		local a = self.partner -- 2650
		local gap = g.waitX - a.x -- 2651
		if math.abs(gap) > 3 then -- 2651
			a.facing = gap > 0 and 1 or -1 -- 2653
			a.vx = a.facing * CHILD_SPEED -- 2654
			local beforeX = a.x -- 2655
			self:slideX(a, a.facing * CHILD_SPEED * dt) -- 2656
			if math.abs(a.x - beforeX) < 0.4 and a.onGround then -- 2656
				a.vy = CHILD_JUMP -- 2658
				a.onGround = false -- 2659
			end -- 2659
			self:fallY(a, dt) -- 2661
		else -- 2661
			a.vx = 0 -- 2663
			a.x = g.waitX -- 2664
		end -- 2664
		local atWinch = math.abs(p.x - g.winchX) <= 24 and p.y < 20 and inReachDepth(p.depth) -- 2667
		local atWait = self.partner.alive and math.abs(self.partner.x - g.waitX) <= 60 -- 2668
		if self.gateNeedConfirm then -- 2668
			if not input.interact.held then -- 2668
				self.gateRestartArmed = true -- 2673
			end -- 2673
			if self.gateRestartArmed and atWinch and atWait and input.interact.pressed then -- 2673
				self.gateNeedConfirm = false -- 2676
				self.gateRestartArmed = true -- 2677
				self.phase = "gate-hold" -- 2678
				self.gateTick = 0 -- 2679
				self.gateSpawned = 0 -- 2680
				self:flashSet("重新就位 · 守点开始", 1.4) -- 2681
				self:emit("gateRestart", {failCount = self.gateFailCount}) -- 2682
			end -- 2682
			return -- 2684
		end -- 2684
		if atWinch and atWait then -- 2684
			self.phase = "gate-hold" -- 2687
			self.gateTick = 0 -- 2688
			self.gateSpawned = 0 -- 2689
			self:flashSet("两人就位 · 守点开始", 1.4) -- 2690
		end -- 2690
		return -- 2692
	end -- 2692
	if self.phase == "gate-hold" then -- 2692
		self.gateTick = self.gateTick + 1 -- 2695
		local marks = {0, 540, 900, 1500} -- 2697
		while self.gateSpawned < #marks and self.gateTick - 1 >= marks[self.gateSpawned + 1] do -- 2697
			local idx = self.gateSpawned -- 2699
			local ____self_enemies_98 = self.enemies -- 2699
			____self_enemies_98[#____self_enemies_98 + 1] = { -- 2700
				x = self.ox + 620 + idx * 62, -- 2701
				y = 0, -- 2701
				w = 26, -- 2701
				h = 84, -- 2701
				alive = true, -- 2702
				hitT = 0, -- 2702
				warnT = 0, -- 2702
				fireCd = 90 + idx * 45 -- 2702
			} -- 2702
			self.gateSpawned = self.gateSpawned + 1 -- 2704
			self:flashSet( -- 2705
				("敌兵出现 · 第 " .. tostring(idx + 1)) .. " 批", -- 2705
				0.9 -- 2705
			) -- 2705
		end -- 2705
		if self.gateTick == 900 then -- 2705
			self:flashSet("棚布落下", 1) -- 2708
		elseif self.gateTick == 2100 then -- 2708
			self:flashSet("门底透进冷光了", 1) -- 2710
		end -- 2710
		if self.gateTick >= g.holdTicks then -- 2710
			self:captureGateBlood() -- 2715
			self.phase = "gate-send" -- 2716
			self.phaseTick = 0 -- 2717
			self.enemies = {} -- 2719
			self:flashSet("守满了 · 到门边按 E 送她", 2) -- 2720
		end -- 2720
		return -- 2722
	end -- 2722
	if self.phase == "gate-send" then -- 2722
		local near = math.abs(p.x - g.doorX) <= 60 and inReachDepth(p.depth) -- 2725
		if near and input.interact.pressed then -- 2725
			self:commitRoute() -- 2729
			self:swapToChild(g.doorX + 30) -- 2730
			self.phase = self.run.source == "debug" and "gate-count" or "gate-farewell" -- 2731
			self.phaseTick = 0 -- 2732
			self.countTick = 0 -- 2733
			self.countArmed = false -- 2735
			self.countPrevMove = input.moveX -- 2736
			self:flashSet("门开了 · 送她出去", 1.8) -- 2737
		end -- 2737
		return -- 2739
	end -- 2739
	if self.phase == "gate-farewell" then -- 2739
		self.phaseTick = self.phaseTick + 1 -- 2742
		self.countPrevMove = input.moveX -- 2743
		if self.phaseTick >= ____exports.GATE_FAREWELL_TICKS then -- 2743
			self.phase = "gate-count" -- 2745
			self.phaseTick = 0 -- 2746
			self.countTick = 0 -- 2747
			self.countArmed = false -- 2748
		end -- 2748
		return -- 2750
	end -- 2750
	if self.phase == "gate-count" then -- 2750
		self.countTick = self.countTick + 1 -- 2753
		if self.countTick == 360 then -- 2753
			self:flashSet("门关上", 0.9) -- 2755
		elseif self.countTick == ____exports.GATE_COUNT_END then -- 2755
			self:emit("gateCountDone", {route = self.storyRoute, countTick = self.countTick, hpAtGate = self.hpAtGate, maxHpAtGate = self.maxHpAtGate}) -- 2757
			if self.storyRoute == "soldier" then -- 2757
				self.phase = "gate-wait" -- 2763
				self.phaseTick = 0 -- 2764
				self.knocks = 1 -- 2765
				self:emit("knock", {count = 1, x = self.ox + g.doorX + 70, room = "gate"}) -- 2766
				self.handArmed = not input.interact.held and not self.intentGateReunionHold -- 2768
				self:flashSet("两下轻叩 · 按住 E 牵起她", 2.4) -- 2769
			else -- 2769
				self:flashSet("数到二十", 2.2) -- 2771
			end -- 2771
		end -- 2771
		local prevMove = self.countPrevMove -- 2776
		self.countPrevMove = input.moveX -- 2777
		if self.countTick >= ____exports.GATE_COUNT_END and self.storyRoute ~= "soldier" then -- 2777
			if prevMove <= 0 and input.moveX > 0 then -- 2777
				self.countArmed = true -- 2780
			end -- 2780
			if self.countArmed and input.moveX > 0 then -- 2780
				self.phase = "gate-walk" -- 2783
				self.phaseTick = 0 -- 2784
				self:flashSet("她迈出第一步", 1.4) -- 2785
				self:emit("storyExit", { -- 2786
					route = "child", -- 2786
					via = "walk", -- 2786
					countTick = self.countTick, -- 2786
					hp = self.hp, -- 2786
					maxHp = self.maxHp -- 2786
				}) -- 2786
			end -- 2786
		end -- 2786
		return -- 2789
	end -- 2789
	if self.phase == "gate-wait" then -- 2789
		self.phaseTick = self.phaseTick + 1 -- 2793
		if self.phaseTick == 12 then -- 2793
			self.knocks = 2 -- 2795
			self:emit("knock", {count = 2, x = self.ox + g.doorX + 70, room = "gate"}) -- 2796
			self:flashSet("第二下 · 她抬手了", 1.6) -- 2797
		end -- 2797
		local held = input.interact.held or self.intentGateReunionHold -- 2799
		if not held then -- 2799
			if self.handTicks > 0 then -- 2799
				self:emit("handRelease", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2802
			end -- 2802
			self.handTicks = 0 -- 2804
			self.handArmed = true -- 2805
			return -- 2806
		end -- 2806
		if self.handArmed then -- 2806
			self.handTicks = self.handTicks + 1 -- 2809
			if self.handTicks >= ____exports.GATE_HAND_TICKS then -- 2809
				self.intentGateReunionHold = false -- 2811
				self.phase = "gate-hand" -- 2812
				self.phaseTick = 0 -- 2813
				self.handDone = true -- 2814
				self.tied = true -- 2815
				self:emit("handHeld", {handTicks = self.handTicks, handNeedTicks = ____exports.GATE_HAND_TICKS}) -- 2816
				if not self.lineSaid then -- 2816
					self.lineSaid = true -- 2818
					self:emit("storyLine", {who = "周戍", text = "我们走吧。"}) -- 2819
				end -- 2819
				self:flashSet("我们走吧。", 3) -- 2821
			end -- 2821
		end -- 2821
		return -- 2824
	end -- 2824
	if self.phase == "gate-hand" then -- 2824
		self.phaseTick = self.phaseTick + 1 -- 2828
		if self.phaseTick == 30 then -- 2828
			self:flashSet("袖口先入画 · 她抓住了", 1.8) -- 2830
		elseif self.phaseTick >= 90 and self.wantRoom == "" then -- 2830
			self:emit("storyExit", { -- 2832
				route = "soldier", -- 2832
				via = "hand", -- 2832
				handTicks = self.handTicks, -- 2832
				hp = self.hp, -- 2832
				maxHp = self.maxHp -- 2832
			}) -- 2832
			self:requestRoom("gatepath", "牵手同行") -- 2833
		end -- 2833
		return -- 2835
	end -- 2835
	if self.phase == "gate-walk" then -- 2835
		if self.player.x >= g.exitX then -- 2835
			self:requestRoom("outside", "走出城门") -- 2840
			self:flashSet("出城门 · 城外", 1.4) -- 2841
		end -- 2841
	end -- 2841
end -- 2642
function Play.prototype.captureGateBlood(self) -- 2850
	self.hpAtGate = self.hp -- 2851
	self.maxHpAtGate = self.maxHp -- 2852
end -- 2850
function Play.prototype.commitRoute(self) -- 2859
	if self.storySettled then -- 2859
		return -- 2861
	end -- 2861
	local maxHp = self.maxHpAtGate > 0 and self.maxHpAtGate or (self.maxHp > 0 and self.maxHp or 1) -- 2863
	local hp = self.hpAtGate >= 0 and self.hpAtGate or self.hp -- 2864
	self.hpAtGate = hp -- 2865
	self.maxHpAtGate = self.maxHpAtGate > 0 and self.maxHpAtGate or self.maxHp -- 2866
	self.storyRoute = 100 * hp >= ____exports.GATE_ROUTE_PERCENT * maxHp and "soldier" or "child" -- 2867
	self.storySettled = true -- 2868
	self.sessionDirty = true -- 2869
	self:emit("storyRouteLocked", { -- 2870
		route = self.storyRoute, -- 2871
		hp = self.hp, -- 2871
		maxHp = self.maxHp, -- 2871
		hpAtGate = self.hpAtGate, -- 2872
		maxHpAtGate = self.maxHpAtGate -- 2872
	}) -- 2872
	self:flashSet(self.storyRoute == "soldier" and "她还够得着你 · 牵手" or "她替你数完 · 出门", 2.4) -- 2874
end -- 2859
function Play.prototype.syncStory(self) -- 2878
	local s = self.run.story -- 2879
	if s == nil then -- 2879
		return -- 2881
	end -- 2881
	s.hp = self.hp -- 2883
	s.maxHp = self.maxHp -- 2884
	s.route = self.storyRoute -- 2885
	s.settled = self.storySettled -- 2886
	s.hpAtGate = self.hpAtGate -- 2887
	s.maxHpAtGate = self.maxHpAtGate -- 2888
	s.handDone = self.handDone -- 2889
	s.lineSaid = self.lineSaid -- 2890
	s.tied = self.tied -- 2891
	s.carry = self.carryOn -- 2892
	s.museumReturn = self.museumReturn -- 2893
	s.escortDone = self.escortDone -- 2894
	s.craftedWeapon = self.run.story.craftedWeapon -- 2895
	s.equippedWeapon = self.equippedWeapon -- 2896
	s.ending = self.run.story.ending -- 2897
	if self.room.key == "gate" then -- 2897
		s.phase = self.phase -- 2899
		s.countTick = self.countTick -- 2900
		s.phaseTick = self.phaseTick -- 2901
		s.handTicks = self.handTicks -- 2902
	end -- 2902
	if self.room.key == "prologue" then -- 2902
		if self.phase == "prologue-wait" or self.phase == "prologue-give" or self.phase == "prologue-follow" then -- 2902
			s.phase = self.phase -- 2907
			s.phaseTick = self.phaseTick -- 2908
		end -- 2908
	end -- 2908
	if self.room.key == "tower" then -- 2908
		if self.phase == "tower-enter" or self.phase == "tower-desk" or self.phase == "tower-given" then -- 2908
			s.phase = self.phase -- 2914
			s.phaseTick = self.phaseTick -- 2915
		end -- 2915
	end -- 2915
end -- 2878
function Play.prototype.stepGatePath(self) -- 2921
	local ____temp_99 -- 2922
	if self.room.story == nil then -- 2922
		____temp_99 = nil -- 2922
	else -- 2922
		____temp_99 = self.room.story.gatepath -- 2922
	end -- 2922
	local gp = ____temp_99 -- 2922
	if self.phase == "gatepath-start" then -- 2922
		if gp ~= nil and self.player.onGround and self.player.x >= gp.carryX and not self.carryOn then -- 2922
			self.carryOn = true -- 2925
			self.phase = "gatepath-carry" -- 2926
			self.phaseTick = 0 -- 2927
			self.pathDone = true -- 2928
			self.escortDone = false -- 2929
			self:emit("gatePathEnd", {x = self.player.x, tied = self.tied, ticks = self.ticks}) -- 2930
			self:emit("carryStart", {x = self.player.x, tied = self.tied, route = self.storyRoute, ticks = self.ticks}) -- 2931
			self:flashSet("蹲下 · 背起小满", 2.6) -- 2932
		end -- 2932
		return -- 2934
	end -- 2934
	if self.phase == "gatepath-carry" then -- 2934
		self.phaseTick = self.phaseTick + 1 -- 2937
		if self.phaseTick == 20 then -- 2937
			self:flashSet("她已经趴稳 · 走慢一点", 2) -- 2939
		end -- 2939
		if gp ~= nil and self.player.x >= gp.exitX and self.player.onGround then -- 2939
			self:requestRoom(gp.next, "背负进首战") -- 2942
			self:flashSet("背上她 · 巷口有脚步", 2) -- 2943
		end -- 2943
	end -- 2943
end -- 2921
function Play.prototype.carryPose(self) -- 2952
	local p = self.player -- 2953
	local a = self.partner -- 2954
	a.alive = true -- 2955
	a.x = p.x - p.facing * 12 -- 2956
	a.y = p.y + 26 -- 2957
	a.depth = p.depth -- 2958
	a.vx = p.vx -- 2959
	a.vy = 0 -- 2960
	a.onGround = true -- 2961
	a.crouch = false -- 2962
	a.h = CHILD_CROUCH_H -- 2963
	a.facing = p.facing -- 2964
end -- 2952
function Play.prototype.stepMuseum(self, dt, input) -- 2972
	self.partner.alive = false -- 2973
	local mu = (self.room.story == nil or self.room.story.museum == nil) and ({cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}) or self.room.story.museum -- 2974
	local atCase = self.player.x <= self.ox + mu.cabinetX + 60 -- 2977
	local nearLamp = self.player.x >= self.ox + mu.lampX - 72 -- 2978
	local intentTarget = self.pendingMuseumIntentTarget -- 2979
	self.pendingMuseumIntentTarget = "" -- 2980
	local interactHit = input.interact.pressed or intentTarget ~= "" -- 2981
	if self.phase == "museum-cabinet" then -- 2981
		if atCase and interactHit or intentTarget == "cabinet" then -- 2981
			self.phase = "museum-hall" -- 2984
			self.phaseTick = 0 -- 2985
			if self:canPersistProgress() then -- 2985
				self.archive.museumPhase = "hall_walk" -- 2987
				self.archiveDirty = true -- 2988
			end -- 2988
			self:emit( -- 2990
				"museumStep", -- 2990
				{ -- 2990
					step = "cabinet", -- 2990
					x = self.ox + mu.cabinetX, -- 2990
					persisted = self:canPersistProgress() -- 2990
				} -- 2990
			) -- 2990
			self:flashSet("玻璃柜前 · 收枪入袖", 1.8) -- 2991
		end -- 2991
		return -- 2993
	end -- 2993
	if self.phase == "museum-hall" then -- 2993
		if intentTarget == "lamp_direct" and nearLamp then -- 2993
			self:emit( -- 2997
				"museumStep", -- 2997
				{ -- 2997
					step = "hall", -- 2997
					x = self.ox + mu.hallX, -- 2997
					persisted = self:canPersistProgress() -- 2997
				} -- 2997
			) -- 2997
			self.phase = "museum-return" -- 2998
			self.phaseTick = 0 -- 2999
			if self:canPersistProgress() then -- 2999
				self.archive.museumPhase = "return_cabinet" -- 3001
				self.archiveDirty = true -- 3002
			end -- 3002
			self:emit( -- 3004
				"museumStep", -- 3004
				{ -- 3004
					step = "lamp", -- 3004
					x = self.ox + mu.lampX, -- 3004
					persisted = self:canPersistProgress() -- 3004
				} -- 3004
			) -- 3004
			self:flashSet("灯 · 转向西窗", 1.8) -- 3005
			return -- 3006
		end -- 3006
		if self.player.x >= self.ox + mu.hallX and interactHit then -- 3006
			self.phase = "museum-lamp" -- 3009
			self.phaseTick = 0 -- 3010
			if self:canPersistProgress() then -- 3010
				self.archive.museumPhase = "lamp_turn" -- 3012
				self.archiveDirty = true -- 3013
			end -- 3013
			self:emit( -- 3015
				"museumStep", -- 3015
				{ -- 3015
					step = "hall", -- 3015
					x = self.ox + mu.hallX, -- 3015
					persisted = self:canPersistProgress() -- 3015
				} -- 3015
			) -- 3015
			self:flashSet("孩子的脚步 · 从西窗那头", 1.8) -- 3016
		end -- 3016
		return -- 3018
	end -- 3018
	if self.phase == "museum-lamp" then -- 3018
		if nearLamp and interactHit then -- 3018
			self.phase = "museum-return" -- 3022
			self.phaseTick = 0 -- 3023
			if self:canPersistProgress() then -- 3023
				self.archive.museumPhase = "return_cabinet" -- 3025
				self.archiveDirty = true -- 3026
			end -- 3026
			self:emit( -- 3028
				"museumStep", -- 3028
				{ -- 3028
					step = "lamp", -- 3028
					x = self.ox + mu.lampX, -- 3028
					persisted = self:canPersistProgress() -- 3028
				} -- 3028
			) -- 3028
			self:flashSet("灯 · 转向西窗", 1.8) -- 3029
		end -- 3029
		return -- 3031
	end -- 3031
	if self.phase == "museum-return" then -- 3031
		if atCase and interactHit or intentTarget == "return_cabinet" then -- 3031
			self.phase = "museum-knock" -- 3035
			self.phaseTick = 0 -- 3036
			self:emit( -- 3037
				"museumStep", -- 3037
				{ -- 3037
					step = "knock", -- 3037
					count = 1, -- 3037
					x = self.ox + mu.cabinetX, -- 3037
					persisted = self:canPersistProgress() -- 3037
				} -- 3037
			) -- 3037
			self:flashSet("回柜边 · 第一下", 0.8) -- 3038
		end -- 3038
		return -- 3040
	end -- 3040
	if self.phase == "museum-knock" then -- 3040
		self.phaseTick = self.phaseTick + 1 -- 3043
		if self.phaseTick == 8 then -- 3043
			self:emit( -- 3045
				"museumStep", -- 3045
				{ -- 3045
					step = "knock", -- 3045
					count = 2, -- 3045
					x = self.ox + mu.cabinetX, -- 3045
					persisted = self:canPersistProgress() -- 3045
				} -- 3045
			) -- 3045
			self:flashSet("回柜边 · 第二下", 0.8) -- 3046
		elseif self.phaseTick >= 36 then -- 3046
			self.phase = "museum-done" -- 3048
			self.phaseTick = 0 -- 3049
			if self:canPersistProgress() then -- 3049
				self.archive.museumSeen = true -- 3051
				self.archive.museumPhase = "done" -- 3052
				self.archiveDirty = true -- 3053
			end -- 3053
			self:emit( -- 3055
				"museumDone", -- 3055
				{ -- 3055
					steps = 4, -- 3055
					museumSeen = self.archive.museumSeen, -- 3055
					persisted = self:canPersistProgress() -- 3055
				} -- 3055
			) -- 3055
			self:flashSet("回柜边 · 灯还亮着", 2) -- 3056
			self:log("博物馆 · 回柜边") -- 3057
		end -- 3057
		return -- 3059
	end -- 3059
	if interactHit then -- 3059
		self.museumReturn = true -- 3062
		self:requestRoom("prologue", "回柜边") -- 3063
	end -- 3063
end -- 2972
function Play.prototype.openTowerDoor(self) -- 3067
	self.towerDoorOpen = true -- 3068
	do -- 3068
		local i = 0 -- 3069
		while i < #self.boxes do -- 3069
			if self.boxes[i + 1].id == "tower_door" then -- 3069
				self.boxes[i + 1].hidden = true -- 3071
			end -- 3071
			i = i + 1 -- 3069
		end -- 3069
	end -- 3069
	self.run.story.segments.tower_door = true -- 3074
end -- 3067
function Play.prototype.stepTower(self, dt, input) -- 3077
	local ____temp_100 -- 3078
	if self.room.story == nil then -- 3078
		____temp_100 = nil -- 3078
	else -- 3078
		____temp_100 = self.room.story.tower -- 3078
	end -- 3078
	local t = ____temp_100 -- 3078
	if t == nil then -- 3078
		return -- 3080
	end -- 3080
	if self.storyRoute == "soldier" and self.partner.alive then -- 3080
		local targetX = math.max(self.ox + 408, self.player.x - 28) -- 3084
		local gap = targetX - self.partner.x -- 3085
		if math.abs(gap) > 2 then -- 3085
			local dir = gap > 0 and 1 or -1 -- 3087
			local stepDist = math.min( -- 3088
				math.abs(gap), -- 3088
				SOLDIER_SPEED * dt -- 3088
			) -- 3088
			self.partner.facing = dir -- 3089
			self.partner.vx = dir * SOLDIER_SPEED -- 3090
			local ____self_partner_101, ____x_102 = self.partner, "x" -- 3090
			____self_partner_101[____x_102] = ____self_partner_101[____x_102] + dir * stepDist -- 3091
		else -- 3091
			self.partner.vx = 0 -- 3093
			self.partner.facing = 1 -- 3094
		end -- 3094
	end -- 3094
	if self.phase == "tower-wait" then -- 3094
		local near = math.abs(self.player.x - t.doorX) <= 50 -- 3098
		if near and input.interact.pressed then -- 3098
			self.phase = "tower-knock" -- 3100
			self.phaseTick = 0 -- 3101
			self.knocks = 1 -- 3102
			self:emit("knock", {count = 1, x = self.player.x, room = "tower"}) -- 3103
			self:flashSet("叩两下 · 第一声", 0.6) -- 3104
		end -- 3104
		return -- 3106
	end -- 3106
	if self.phase == "tower-knock" then -- 3106
		self.phaseTick = self.phaseTick + 1 -- 3109
		if self.phaseTick == 12 then -- 3109
			self.knocks = 2 -- 3111
			self:emit("knock", {count = 2, x = self.player.x, room = "tower"}) -- 3112
			self:flashSet("门里回叩两下 · 守卒应门", 1.2) -- 3113
		elseif self.phaseTick >= t.knockTicks then -- 3113
			self:openTowerDoor() -- 3115
			self.phase = "tower-enter" -- 3116
			self.phaseTick = 0 -- 3117
			self:emit("storyBeat", {beat = "tower_door", x = self.player.x, item = ""}) -- 3118
			self:flashSet("门开了 · 跨过门槛", 1.4) -- 3119
		end -- 3119
		return -- 3121
	end -- 3121
	if self.phase == "tower-enter" then -- 3121
		if self.player.x >= self.ox + TOWER_THRESHOLD_X then -- 3121
			self.phase = "tower-desk" -- 3125
			self.phaseTick = 0 -- 3126
			self:emit("storyBeat", {beat = "tower_threshold", x = self.player.x, item = ""}) -- 3127
			self:flashSet("跨过门槛 · 值夜室", 1.2) -- 3128
		end -- 3128
		return -- 3130
	end -- 3130
	if self.phase == "tower-desk" then -- 3130
		local deskX = self.ox + 605 -- 3133
		local near = math.abs(self.player.x - deskX) <= 80 and self.player.y < 20 -- 3134
		if not near or not input.interact.held then -- 3134
			self.deskHold = 0 -- 3136
			return -- 3137
		end -- 3137
		self.deskHold = self.deskHold + 1 -- 3139
		if self.deskHold == 12 then -- 3139
			self:flashSet("针套 · 放在桌上", 1) -- 3141
		elseif self.deskHold == 24 then -- 3141
			self:flashSet("指南针 · 压住纸条", 1) -- 3143
		elseif self.deskHold >= TOWER_HANDOVER_TICKS then -- 3143
			self.towerHanded = true -- 3145
			self.deskHold = 0 -- 3146
			self.run.story.segments.tower_handover = true -- 3147
			self.phase = "tower-given" -- 3148
			self.phaseTick = 0 -- 3149
			self:emit("storyBeat", {beat = "tower_handover", x = self.player.x, item = "针套、指南针、纸条"}) -- 3150
			self:flashSet("三样都放在桌上 · 看登记簿", 1.6) -- 3155
		end -- 3155
		return -- 3157
	end -- 3157
	if self.phase == "tower-given" then -- 3157
		local soldier = self.storyRoute == "soldier" -- 3162
		self.phaseTick = self.phaseTick + 1 -- 3163
		if self.phaseTick == 60 then -- 3163
			self.endingLines = soldier and ({"小满", "周戍"}) or ({"小满", ""}) -- 3165
			self:flashSet("登记簿 · 第一行 小满", 1.6) -- 3166
		elseif self.phaseTick == 120 then -- 3166
			self:flashSet(soldier and "第二行 · 周戍 · 兄妹同行" or "第二行留白 · 西窗一盏灯", 2.4) -- 3168
		elseif self.phaseTick >= TOWER_REGISTER_TICKS then -- 3168
			self.phase = "tower-end" -- 3170
			self.phaseTick = 0 -- 3171
			self.towerEndMustRelease = input.interact.held or input.retry.held -- 3172
			if not self.run.finished then -- 3172
				self.run.finished = true -- 3174
				local ending = soldier and "reunion" or "lamp" -- 3175
				self.run.story.ending = ending -- 3176
				local ____soldier_103 -- 3179
				if soldier then -- 3179
					____soldier_103 = self.run.story.segments.escort5 == true -- 3180
				else -- 3180
					____soldier_103 = self.countTick >= ____exports.GATE_COUNT_END or self.run.story.countTick >= ____exports.GATE_COUNT_END -- 3181
				end -- 3181
				local played = ____soldier_103 -- 3179
				local official = self.run.source == "official" and self.run.story.settled and self.storyRoute ~= "" and played -- 3182
				if official then -- 3182
					if soldier then -- 3182
						self.run.archive.soldierCleared = true -- 3186
					else -- 3186
						self.run.archive.childCleared = true -- 3188
					end -- 3188
					self.archiveDirty = true -- 3190
				end -- 3190
				self:log(("结局 " .. ending) .. (official and " · 正式" or " · 预览")) -- 3192
				self:emit("endingReached", { -- 3193
					route = soldier and "soldier" or "child", -- 3194
					ending = ending, -- 3195
					official = official, -- 3196
					source = self.run.source, -- 3197
					lines = {self.endingLines[1], self.endingLines[2]}, -- 3198
					childCleared = self.run.archive.childCleared, -- 3199
					soldierCleared = self.run.archive.soldierCleared, -- 3200
					artifactOwned = self.run.archive.artifactOwned, -- 3201
					equipped = self.equippedWeapon -- 3202
				}) -- 3202
				self:flashSet(soldier and "北塔团圆 · 片尾" or "小满留灯 · 片尾", 3) -- 3204
			end -- 3204
		end -- 3204
		return -- 3207
	end -- 3207
	self.phaseTick = self.phaseTick + 1 -- 3209
	local held = input.interact.held or input.retry.held -- 3210
	if self.towerEndMustRelease then -- 3210
		if not held then -- 3210
			self.towerEndMustRelease = false -- 3213
		end -- 3213
		return -- 3215
	end -- 3215
	local waitTicks = math.max(0, ____exports.TOWER_CONFIRM_TICKS - TOWER_REGISTER_TICKS) -- 3217
	if self.phaseTick < waitTicks then -- 3217
		if input.interact.pressed or input.retry.pressed then -- 3217
			self.towerEndMustRelease = held -- 3220
		end -- 3220
		return -- 3222
	end -- 3222
	if input.interact.pressed or input.retry.pressed then -- 3222
		self.restartStory = true -- 3226
		self:requestRoom("prologue", "片尾再玩") -- 3227
		self:flashSet("回到序章", 1.4) -- 3228
	end -- 3228
end -- 3077
function Play.prototype.stepChase(self, dt, input) -- 3233
	if self.caughtT > 0 then -- 3233
		self.caughtT = self.caughtT - dt -- 3235
		if self.caughtT <= 0 then -- 3235
			self:recoverFromCaught() -- 3237
		end -- 3237
		return -- 3239
	end -- 3239
	if self.room.key == "village" then -- 3239
		self:stepScavChase() -- 3242
	elseif self.room.key == "forest" then -- 3242
		self:stepForestRoute() -- 3244
		self:stepDog(dt) -- 3245
		if self.player.x >= self.ox + 1450 then -- 3245
			self:requestRoom("tower", "到林缘北塔") -- 3248
			self:flashSet("林缘 · 北塔", 1.4) -- 3249
		end -- 3249
	end -- 3249
end -- 3233
function Play.prototype.stepScavChase(self) -- 3255
	local s = self.room.scavenger -- 3256
	if s == nil then -- 3256
		return -- 3258
	end -- 3258
	local p = self.player -- 3260
	if self.passed and p.x > self.ox + 440 then -- 3260
		if self.scavChase then -- 3260
			self.scavChase = false -- 3264
			self.scavState = "back" -- 3265
			self.scavT = 0 -- 3266
		end -- 3266
		return -- 3268
	end -- 3268
	local dx = p.x - self.scavX -- 3270
	local dist = math.abs(dx) -- 3271
	local hidden = p.crouch or self.room.arch.h > 0 and p.x > self.room.arch.x0 and p.x < self.room.arch.x1 -- 3272
	local visible = not hidden and dist < 240 and math.abs(p.y - s.y) < 40 -- 3273
	if not self.scavChase then -- 3273
		if visible then -- 3273
			self.scavSee = self.scavSee + 1 -- 3276
			if self.scavSee >= 24 then -- 3276
				self.scavChase = true -- 3278
				self.scavState = "chase" -- 3279
				self.scavTargetX = p.x -- 3280
				self:flashSet("他看见你了", 1.2) -- 3281
			end -- 3281
		else -- 3281
			self.scavSee = 0 -- 3284
		end -- 3284
		return -- 3286
	end -- 3286
	if hidden then -- 3286
		self.scavSee = 0 -- 3290
		self.scavT = self.scavT > 0 and self.scavT or 60 -- 3291
		self.scavT = self.scavT - 1 -- 3292
		if self.scavT <= 0 then -- 3292
			self.scavChase = false -- 3294
			self.scavState = "patrol" -- 3295
			self:flashSet("他失去了目标", 1) -- 3296
		end -- 3296
		return -- 3298
	end -- 3298
	local dir = p.x > self.scavX and 1 or -1 -- 3301
	self.scavX = self.scavX + dir * 96 / 60 -- 3302
	if math.abs(p.x - self.scavX) < 18 and math.abs(p.y - s.y) < 40 then -- 3302
		self:caught() -- 3304
		return -- 3305
	end -- 3305
end -- 3255
function Play.prototype.stepDog(self, dt) -- 3310
	local ____temp_104 -- 3311
	if self.room.story == nil then -- 3311
		____temp_104 = nil -- 3311
	else -- 3311
		____temp_104 = self.room.story.dog -- 3311
	end -- 3311
	local dog = ____temp_104 -- 3311
	if dog == nil then -- 3311
		return -- 3313
	end -- 3313
	local p = self.player -- 3315
	local ox = self.ox -- 3316
	local dist = math.abs(p.x - self.dogX) -- 3317
	local inBurrowCover = p.crouch and p.x >= ox + 300 and p.x <= ox + 460 -- 3318
	local inBrushCover = p.crouch and (p.x >= ox + 700 and p.x <= ox + 790 or p.x >= ox + 1150 and p.x <= ox + 1240) -- 3319
	local sheltered = inBurrowCover or inBrushCover -- 3323
	local inDitchSprint = not p.crouch and self.forestPath == "ditch" and p.x >= ox + 700 and p.x <= ox + 1140 -- 3324
	local effectiveRange = inDitchSprint and dog.range * 1.25 or dog.range -- 3325
	local earNeedTicks = inDitchSprint and 12 or 18 -- 3326
	if self.dogState == "patrol" then -- 3326
		self.dogX = self.dogX + self.dogDir * dog.speed * dt -- 3328
		if self.dogX < dog.x0 then -- 3328
			self.dogX = dog.x0 -- 3330
			self.dogDir = 1 -- 3331
		elseif self.dogX > dog.x1 then -- 3331
			self.dogX = dog.x1 -- 3333
			self.dogDir = -1 -- 3334
		end -- 3334
		local moving = math.abs(p.vx) > 1 or not p.onGround -- 3336
		local twigOffsets = {235, 455, 865, 1115} -- 3337
		local nearTwig = false -- 3338
		local ti = 0 -- 3339
		do -- 3339
			ti = 0 -- 3340
			while ti < #twigOffsets do -- 3340
				if math.abs(p.x - (ox + twigOffsets[ti + 1])) <= 18 and p.y <= 8 then -- 3340
					nearTwig = true -- 3342
					break -- 3343
				end -- 3343
				ti = ti + 1 -- 3340
			end -- 3340
		end -- 3340
		local twigRange = nearTwig and math.max(effectiveRange, 400) or effectiveRange -- 3346
		if not sheltered and not p.crouch and moving and dist < twigRange then -- 3346
			self.dogState = "ear" -- 3348
			self.dogT = nearTwig and math.min(earNeedTicks, 12) or earNeedTicks -- 3349
			self.dogTargetX = p.x -- 3350
			self:flashSet(inDitchSprint and "旧渠枯枝响 · 狗立刻转耳" or (nearTwig and "踩断枯枝 · 狗立刻转耳" or "狗转耳朵"), 0.8) -- 3351
		end -- 3351
		return -- 3353
	end -- 3353
	if self.dogState == "ear" then -- 3353
		if sheltered then -- 3353
			self.dogState = "sniff" -- 3357
			self.dogT = 45 -- 3358
			self:flashSet("钻进遮蔽 · 狗顿住了", 0.9) -- 3359
			return -- 3360
		end -- 3360
		self.dogT = self.dogT - 1 -- 3362
		if self.dogT <= 0 then -- 3362
			self.dogState = "chase" -- 3364
			self.dogTargetX = p.x -- 3365
			self:flashSet("狗追来了", 1.4) -- 3366
		end -- 3366
		return -- 3368
	end -- 3368
	if self.dogState == "chase" then -- 3368
		local dir = p.x > self.dogX and 1 or -1 -- 3371
		self.dogX = self.dogX + dir * dog.speed * 1.4 * dt -- 3372
		if not sheltered and math.abs(p.x - self.dogX) < 18 and math.abs(p.y) < 40 then -- 3372
			self:caught() -- 3374
			self.dogState = "sniff" -- 3375
			self.dogT = 60 -- 3376
		elseif dist > effectiveRange * 1.5 or sheltered then -- 3376
			self.dogState = "sniff" -- 3378
			self.dogT = 60 -- 3379
			self:flashSet(inBurrowCover and "树根窄洞遮住身形 · 狗停下了" or "狗停下了", 0.9) -- 3380
		end -- 3380
		return -- 3382
	end -- 3382
	if self.dogState == "sniff" then -- 3382
		self.dogT = self.dogT - 1 -- 3385
		if self.dogT <= 0 then -- 3385
			self.dogState = "back" -- 3387
		end -- 3387
		return -- 3389
	end -- 3389
	local dir = dog.x0 > self.dogX and 1 or -1 -- 3392
	self.dogX = self.dogX + dir * dog.speed * dt -- 3393
	if math.abs(self.dogX - dog.x0) < 2 then -- 3393
		self.dogX = dog.x0 -- 3395
		self.dogState = "patrol" -- 3396
	end -- 3396
end -- 3310
function Play.prototype.stepForestRoute(self) -- 3401
	local p = self.player -- 3402
	local ox = self.ox -- 3403
	if self.forestPath == "" then -- 3403
		if p.crouch and p.x >= ox + 300 and p.x <= ox + 380 then -- 3403
			self.forestPath = "burrow" -- 3406
			self.run.story.segments.forest_burrow = true -- 3407
			self:flashSet("树根窄洞 · 蹲着钻过去", 1.5) -- 3408
			self:emit("storyBeat", {beat = "path_burrow", x = p.x, room = "forest"}) -- 3409
		elseif not p.crouch and p.x >= ox + 700 and p.x <= ox + 790 then -- 3409
			self.forestPath = "ditch" -- 3411
			self.run.story.segments.forest_ditch = true -- 3412
			self:flashSet("旧渠 · 顺着渠底跑", 1.5) -- 3413
			self:emit("storyBeat", {beat = "path_ditch", x = p.x, room = "forest"}) -- 3414
		end -- 3414
	end -- 3414
	if not self.waterSeen and p.x >= ox + 1180 and p.x <= ox + 1260 then -- 3414
		self.waterSeen = true -- 3418
		self.run.story.segments.water_lantern = true -- 3419
		self:flashSet("溪湾 · 水里那盏灯，和塔上一个方向", 1.8) -- 3420
		self:emit("storyBeat", {beat = "water_lantern", x = p.x, room = "forest"}) -- 3421
	end -- 3421
end -- 3401
function Play.prototype.caught(self) -- 3425
	self.caughtT = 1 -- 3426
	self:flashSet("被抓 · 回到安全点", 1.6) -- 3427
end -- 3425
function Play.prototype.recoverFromCaught(self) -- 3431
	local p = self.player -- 3432
	p.x = self.ox + 140 -- 3433
	p.y = 0 -- 3434
	p.vy = 0 -- 3435
	p.vx = 0 -- 3436
	p.onGround = true -- 3437
	if self.room.key == "village" and self.room.scavenger ~= nil then -- 3437
		self.scavX = self.room.scavenger.x0 -- 3439
		self.scavState = "patrol" -- 3440
		self.scavSee = 0 -- 3441
		self.scavChase = false -- 3442
		self.scavT = 0 -- 3443
	end -- 3443
	if self.room.key == "forest" and self.room.story ~= nil and self.room.story.dog ~= nil then -- 3443
		self.dogX = self.room.story.dog.x0 -- 3446
		self.dogState = "patrol" -- 3447
		self.dogT = 0 -- 3448
	end -- 3448
	self.cam.x = p.x -- 3450
	self.cam.y = p.y + CAM_LOOK_UP -- 3451
	self:flashSet("回到安全点", 1.2) -- 3452
end -- 3431
function Play.prototype.updateGate(self) -- 3456
	if self.room.key ~= "checkpoint" then -- 3456
		self.gateOpen = false -- 3458
		return -- 3459
	end -- 3459
	local function inZone(x) -- 3461
		return x >= self.ox + 792 and x <= self.ox + 928 -- 3461
	end -- 3461
	self.gateOpen = self.cartDocked and inZone(self.player.x) and inZone(self.partner.x) -- 3462
end -- 3456
function Play.prototype.addItem(self, kind) -- 3468
	local inv = self.run.inventory -- 3469
	if kind == "shield" then -- 3469
		if inv.shield >= TOOL_CAP then -- 3469
			return false -- 3472
		end -- 3472
		inv.shield = inv.shield + 1 -- 3474
		return true -- 3475
	end -- 3475
	if kind == "wedge" then -- 3475
		if inv.wedge >= CONSUMABLE_CAP then -- 3475
			return false -- 3479
		end -- 3479
		inv.wedge = inv.wedge + 1 -- 3481
		return true -- 3482
	end -- 3482
	if kind == "ammo" then -- 3482
		if inv.ammo >= CONSUMABLE_CAP then -- 3482
			return false -- 3486
		end -- 3486
		inv.ammo = inv.ammo + 1 -- 3488
		return true -- 3489
	end -- 3489
	if kind == "scrap" then -- 3489
		inv.scrap = inv.scrap + 1 -- 3493
		return true -- 3494
	end -- 3494
	if kind == "wood" then -- 3494
		inv.wood = inv.wood + 1 -- 3497
		return true -- 3498
	end -- 3498
	if kind == "bell" then -- 3498
		inv.bell = inv.bell + 1 -- 3501
		return true -- 3502
	end -- 3502
	if kind == "pass" then -- 3502
		inv.pass = inv.pass + 1 -- 3505
		return true -- 3506
	end -- 3506
	if kind == "quickbelt" then -- 3506
		inv.quickbelt = inv.quickbelt + 1 -- 3509
		return true -- 3510
	end -- 3510
	return false -- 3512
end -- 3468
function Play.prototype.findBox(self, id) -- 3515
	local i = 0 -- 3516
	do -- 3516
		i = 0 -- 3517
		while i < #self.boxes do -- 3517
			if self.boxes[i + 1].id == id then -- 3517
				return self.boxes[i + 1] -- 3519
			end -- 3519
			i = i + 1 -- 3517
		end -- 3517
	end -- 3517
	return nil -- 3522
end -- 3515
function Play.prototype.findWedgeTarget(self) -- 3526
	local best = nil -- 3527
	local bestD = 0 -- 3528
	local i = 0 -- 3529
	do -- 3529
		i = 0 -- 3530
		while i < #self.boxes do -- 3530
			do -- 3530
				local b = self.boxes[i + 1] -- 3531
				if b.breakable == nil or b.broken == true or b.breakable.wedgeable == false then -- 3531
					goto __continue541 -- 3533
				end -- 3533
				if not self:nearBox(b, 26) then -- 3533
					goto __continue541 -- 3536
				end -- 3536
				local d = math.abs(b.x0 - self.player.x) + math.abs(b.x1 - self.player.x) -- 3538
				if best == nil or d < bestD then -- 3538
					best = b -- 3540
					bestD = d -- 3541
				end -- 3541
			end -- 3541
			::__continue541:: -- 3541
			i = i + 1 -- 3530
		end -- 3530
	end -- 3530
	return best -- 3544
end -- 3526
function Play.prototype.stepCraft(self, input) -- 3552
	local inv = self.run.inventory -- 3553
	local required = math.max( -- 3554
		6, -- 3554
		CRAFT_TICKS - 6 * self:talentRank("salvage") -- 3554
	) -- 3554
	if self.craftT > 0 then -- 3554
		if not input.interact.held or self.gripping or self.player.rollT > 0 or self.escort.state == "calming" or self.paused then -- 3554
			self.craftT = 0 -- 3558
			self:flashSet("制作中断", 0.8) -- 3559
			return true -- 3560
		end -- 3560
		self.craftT = self.craftT + 1 -- 3562
		if self.craftT >= required then -- 3562
			if inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP then -- 3562
				inv.scrap = inv.scrap - 1 -- 3565
				inv.wedge = inv.wedge + 1 -- 3566
				self:flashSet("制得木楔", 1.2) -- 3567
				self:log("制木楔") -- 3568
				self:emit("craftDone", {item = "wedge", ticks = required}) -- 3569
			end -- 3569
			self.craftT = 0 -- 3571
		end -- 3571
		return true -- 3573
	end -- 3573
	if input.interact.pressed and inv.scrap > 0 and inv.wedge < CONSUMABLE_CAP and self:findInteract() == nil then -- 3573
		self.craftT = 1 -- 3576
		self:flashSet("握住废木料 · 按住 E 削木楔", 1) -- 3577
		self:emit("craftStart", {item = "wedge", ticks = required}) -- 3578
		return true -- 3579
	end -- 3579
	return false -- 3581
end -- 3552
function Play.prototype.nearBox(self, b, reach) -- 3584
	local p = self.player -- 3585
	return p.x + p.w / 2 >= b.x0 - reach and p.x - p.w / 2 <= b.x1 + reach and p.y <= b.y1 + 12 and p.y + p.h >= b.y0 - 12 and overlapsDepth(p.depth, b.depth, INTERACT_DEPTH_REACH) -- 3586
end -- 3584
function Play.prototype.findInteract(self) -- 3592
	local p = self.player -- 3593
	local best = nil -- 3594
	local bestD = 1000000000 -- 3595
	local i = 0 -- 3596
	do -- 3596
		i = 0 -- 3597
		while i < #self.boxes do -- 3597
			do -- 3597
				local b = self.boxes[i + 1] -- 3598
				if b.interact == nil or b.broken == true or b.hidden == true then -- 3598
					goto __continue554 -- 3600
				end -- 3600
				if not self:nearBox(b, b.interact.reach or 27) then -- 3600
					goto __continue554 -- 3603
				end -- 3603
				local d = math.abs(p.x - (b.x0 + b.x1) / 2) -- 3605
				if d < bestD then -- 3605
					bestD = d -- 3607
					best = b -- 3608
				end -- 3608
			end -- 3608
			::__continue554:: -- 3608
			i = i + 1 -- 3597
		end -- 3597
	end -- 3597
	return best -- 3611
end -- 3592
function Play.prototype.stepCampaign(self, dt, input) -- 3615
	local wr = self.room -- 3616
	local p = self.player -- 3617
	if self.drygoodsBoardDropTick ~= nil and self.ticks - self.drygoodsBoardDropTick >= DRYGOODS_WINDOW.dropTicks then -- 3617
		self.drygoodsBoardDropTick = nil -- 3620
		self:flashSet("门板拉开 · 小满跟上", 1.4) -- 3621
		self:emit("interactUsed", {kind = "open_board", x = self.ox + DRYGOODS_WINDOW.x}) -- 3622
	end -- 3622
	if self.reloadT > 0 then -- 3622
		self.reloadT = self.reloadT - 1 -- 3625
	end -- 3625
	if self.bracedShield ~= nil then -- 3625
		self.bracedShield.x = p.x + p.facing * 26 -- 3629
		self.bracedShield.y = p.y -- 3630
		local shBox = __TS__ArrayFind( -- 3631
			self.boxes, -- 3631
			function(____, b) return b.id == "braced_shield" end -- 3631
		) -- 3631
		if shBox ~= nil then -- 3631
			shBox.x0 = self.bracedShield.x - 15 -- 3633
			shBox.x1 = self.bracedShield.x + 15 -- 3634
			shBox.y0 = self.bracedShield.y -- 3635
			shBox.y1 = self.bracedShield.y + self.bracedShield.h -- 3636
		end -- 3636
	end -- 3636
	if wr.key == "s2-drygoods" and self.run.route ~= "drygoods" and p.x < wr.minX + 330 and p.depth <= -16 then -- 3636
		self.run.route = "drygoods" -- 3642
		self.run.joined = false -- 3643
		self:flashSet("转布行线 · 小满到窗板后等", 1.3) -- 3644
		self:log("转布行线") -- 3645
	end -- 3645
	if wr.key == "escort3" then -- 3645
		local nearBench = p.x >= wr.minX + 472 and p.x <= wr.minX + 710 and p.y < 60 -- 3650
		if nearBench and input.interact.pressed then -- 3650
			self:openCraftBench() -- 3652
			return -- 3653
		end -- 3653
		local ____temp_107 = self.storyRoute == "soldier" -- 3655
		if ____temp_107 then -- 3655
			local ____opt_105 = self.run.story.talents -- 3655
			____temp_107 = (____opt_105 and ____opt_105.deferred) == true -- 3655
		end -- 3655
		if ____temp_107 and p.x >= wr.minX + 940 then -- 3655
			self:triggerDeferredEscort3Draft() -- 3656
		end -- 3656
	end -- 3656
	local i = 0 -- 3660
	do -- 3660
		i = 0 -- 3661
		while i < #self.pickups do -- 3661
			do -- 3661
				local pk = self.pickups[i + 1] -- 3662
				if self.run.taken[pk.id] == true then -- 3662
					goto __continue569 -- 3664
				end -- 3664
				local sameDepth = overlapsDepth(p.depth, {min = (pk.depth or 0) - 10, max = (pk.depth or 0) + 10}, 10) -- 3666
				local dy = math.abs(pk.y + (pk.depth or 0) - (p.y + p.depth)) -- 3667
				if math.abs(pk.x - p.x) < 44 and dy < 60 and sameDepth then -- 3667
					if not self:addItem(pk.kind) then -- 3667
						self:flashSet(("背包满了 · " .. pk.label) .. " 留在原地", 1) -- 3671
						self:log("满包拒绝 " .. pk.kind) -- 3672
						self:emit("pickupRejected", {kind = pk.kind, x = pk.x, y = pk.y}) -- 3673
						goto __continue569 -- 3674
					end -- 3674
					self.run.taken[pk.id] = true -- 3676
					self:flashSet("拾取 " .. pk.label, 1) -- 3677
					self:log((("拾取 " .. pk.kind) .. " ") .. pk.label) -- 3678
					self:emit("pickup", {kind = pk.kind, x = pk.x, y = pk.y, label = pk.label}) -- 3679
				end -- 3679
			end -- 3679
			::__continue569:: -- 3679
			i = i + 1 -- 3661
		end -- 3661
	end -- 3661
	self.calmConsumed = false -- 3683
	local ____temp_113 = self.partner.alive and self.run.joined -- 3684
	if ____temp_113 then -- 3684
		local ____opt_108 = self.room.campaign -- 3684
		local ____temp_112 = (____opt_108 and ____opt_108.chapter) == "S" -- 3685
		if not ____temp_112 then -- 3685
			local ____opt_110 = self.room.campaign -- 3685
			____temp_112 = (____opt_110 and ____opt_110.chapter) == "C" -- 3685
		end -- 3685
		____temp_113 = ____temp_112 -- 3684
	end -- 3684
	if ____temp_113 and (self.escort.fear > 0 or self.escort.state == "frozen" or self.escort.state == "calming") then -- 3684
		local dist = inReachDepth(p.depth, self.partner.depth) and math.abs(p.x - self.partner.x) or 1000000000 -- 3687
		local hadK1 = self.escort.knock1 -- 3688
		local hadK2 = self.escort.knock2 -- 3689
		self.calmConsumed = self.escort:update( -- 3690
			input, -- 3690
			p.x, -- 3690
			p.facing, -- 3690
			self.partner.x, -- 3690
			dist -- 3690
		) -- 3690
		if not hadK1 and self.escort.knock1 then -- 3690
			self:emit("knock", {count = 1, x = self.partner.x, room = self.room.key}) -- 3692
		end -- 3692
		if not hadK2 and self.escort.knock2 then -- 3692
			self:emit("knock", {count = 2, x = self.partner.x, room = self.room.key}) -- 3695
		end -- 3695
		self.partner.crouch = self.escort.crouchPose -- 3697
		self.partner.h = self.partner.crouch and CHILD_CROUCH_H or CHILD_H -- 3698
	end -- 3698
	if not self.calmConsumed and not self:stepCraft(input) and input.interact.pressed then -- 3698
		self:campaignInteract() -- 3701
	end -- 3701
	self:stepCampaignCart(dt, input) -- 3703
	self:stepCampaignGoal() -- 3704
	self:campaignCheckpoint() -- 3705
end -- 3615
function Play.prototype.campaignCheckpoint(self) -- 3709
	local i = 0 -- 3710
	do -- 3710
		i = 0 -- 3711
		while i < #self.room.marks do -- 3711
			do -- 3711
				local m = self.room.marks[i + 1] -- 3712
				if m.kind ~= 0 then -- 3712
					goto __continue579 -- 3714
				end -- 3714
				local dx = self.player.x - m.x -- 3716
				local dy = self.player.y - m.y -- 3717
				if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 3717
					self.checkpoint = m.x -- 3719
					self:captureCheckpoint(m.x) -- 3720
					self:flashSet("检查点", 1) -- 3721
				end -- 3721
			end -- 3721
			::__continue579:: -- 3721
			i = i + 1 -- 3711
		end -- 3711
	end -- 3711
end -- 3709
function Play.prototype.campaignInteract(self) -- 3727
	local b = self:findInteract() -- 3728
	if b ~= nil then -- 3728
		self:useInteract(b) -- 3730
		return -- 3731
	end -- 3731
	local inv = self.run.inventory -- 3733
	if inv.wedge > 0 then -- 3733
		local w = self:findWedgeTarget() -- 3735
		if w ~= nil then -- 3735
			local ____opt_114 = w.breakable -- 3735
			local extraHp = (____opt_114 and ____opt_114.wedgeHp or 1) + self:talentRank("salvage") -- 3737
			if w.breakable ~= nil then -- 3737
				local ____w_breakable_116, ____hp_117 = w.breakable, "hp" -- 3737
				____w_breakable_116[____hp_117] = ____w_breakable_116[____hp_117] + extraHp -- 3739
			end -- 3739
			inv.wedge = inv.wedge - 1 -- 3741
			self.run.props[w.id == nil and "wedge" or w.id] = {broken = w.broken == true, hp = w.breakable == nil and 0 or w.breakable.hp, wedge = true} -- 3742
			self:flashSet( -- 3744
				extraHp > 1 and ("钉木楔 · 多承" .. tostring(extraHp)) .. "次" or "钉木楔 · 多承一次", -- 3744
				1.2 -- 3744
			) -- 3744
			self:log("加固 " .. (w.label == nil and "木件" or w.label)) -- 3745
			self:emit("interactUsed", {kind = "wedge", x = w.x0}) -- 3746
			return -- 3747
		end -- 3747
		if self:isEscortRoom() then -- 3747
			local p = self.player -- 3750
			local wx = math.max( -- 3751
				self.room.minX + 64, -- 3751
				math.min(self.room.maxX - 64, p.x + p.facing * 32) -- 3751
			) -- 3751
			local hp = 1 + self:talentRank("salvage") -- 3752
			self.fieldWedgeSeq = self.fieldWedgeSeq + 1 -- 3753
			local wid = "field_wedge_" .. tostring(self.fieldWedgeSeq) -- 3754
			local ____self_boxes_123 = self.boxes -- 3755
			local ____temp_119 = wx - 12 -- 3756
			local ____temp_120 = wx + 12 -- 3757
			local ____p_y_121 = p.y -- 3758
			local ____temp_122 = p.y + 48 -- 3759
			local ____temp_118 -- 3760
			if self.room.depth == nil then -- 3760
				____temp_118 = nil -- 3760
			else -- 3760
				____temp_118 = propFootprint(self.room.depth, {min = p.depth - 20, max = p.depth + 20}) -- 3761
			end -- 3761
			____self_boxes_123[#____self_boxes_123 + 1] = { -- 3755
				x0 = ____temp_119, -- 3756
				x1 = ____temp_120, -- 3757
				y0 = ____p_y_121, -- 3758
				y1 = ____temp_122, -- 3759
				depth = ____temp_118, -- 3760
				label = "立起的木楔掩体", -- 3762
				id = wid, -- 3763
				breakable = {hp = hp, kind = "thin_wood", wedgeable = true} -- 3764
			} -- 3764
			inv.wedge = inv.wedge - 1 -- 3766
			self:flashSet( -- 3767
				"立木楔 · 临时挡弹" .. (hp > 1 and ("(" .. tostring(hp)) .. "击)" or ""), -- 3767
				1.2 -- 3767
			) -- 3767
			self:log("立木楔掩体") -- 3768
			self:emit("interactUsed", {kind = "wedge", x = wx}) -- 3769
			return -- 3770
		end -- 3770
	end -- 3770
	if inv.ammo > 0 and self.reloadT > 0 then -- 3770
		self.reloadT = 0 -- 3775
		self:closeReloadPuzzle() -- 3776
		inv.ammo = inv.ammo - 1 -- 3777
		self:flashSet("备用弹包 · 膛内补满", 1) -- 3778
		self:log("用备用弹包") -- 3779
		self:emit("interactUsed", {kind = "ammo", x = self.player.x}) -- 3780
		return -- 3781
	end -- 3781
	local canBraceHere = self.room.key == "c2-granary" and self.player.x >= self.room.minX + 960 and self.player.x <= self.room.minX + 1320 or self:isEscortRoom() -- 3783
	if inv.shield > 0 and self.bracedShield == nil and canBraceHere then -- 3783
		local p = self.player -- 3787
		local shHp = 1 + self:talentRank("salvage") -- 3788
		self.bracedShield = { -- 3789
			x = p.x + p.facing * 26, -- 3789
			y = p.y, -- 3789
			w = 30, -- 3789
			h = 64, -- 3789
			hp = shHp -- 3789
		} -- 3789
		local ____self_boxes_124 = self.boxes -- 3789
		____self_boxes_124[#____self_boxes_124 + 1] = { -- 3790
			x0 = self.bracedShield.x - 15, -- 3791
			x1 = self.bracedShield.x + 15, -- 3791
			y0 = p.y, -- 3792
			y1 = p.y + 64, -- 3792
			depth = {min = -46, max = 46}, -- 3792
			label = "架起的残盾", -- 3792
			id = "braced_shield", -- 3792
			soft = true -- 3793
		} -- 3793
		inv.shield = inv.shield - 1 -- 3795
		self:flashSet( -- 3796
			shHp > 1 and ("架残盾 · 可挡" .. tostring(shHp)) .. "发" or "架残盾 · 挡一发", -- 3796
			1.2 -- 3796
		) -- 3796
		self:log("架残盾") -- 3797
		self:emit("interactUsed", {kind = "shield", x = p.x}) -- 3798
		return -- 3799
	end -- 3799
	if inv.pass > 0 and self.run.joined == false then -- 3799
		inv.pass = inv.pass - 1 -- 3802
		self.run.joined = true -- 3803
		self:flashSet("护送号牌 · 小满跟上", 1.2) -- 3804
		self:emit("interactUsed", {kind = "pass", x = self.player.x}) -- 3805
		return -- 3806
	end -- 3806
	self:flashSet(self.hint == "" and "这里没有可用的机关" or self.hint, 0.8) -- 3808
end -- 3727
function Play.prototype.drygoodsBoardLift(self) -- 3812
	local ____opt_125 = self.run.props.s2_board -- 3812
	if (____opt_125 and ____opt_125.broken) ~= true then -- 3812
		return 0 -- 3813
	end -- 3813
	if self.drygoodsBoardDropTick == nil then -- 3813
		return DRYGOODS_WINDOW.lift -- 3814
	end -- 3814
	local u = math.min(1, (self.ticks - self.drygoodsBoardDropTick) / DRYGOODS_WINDOW.dropTicks) -- 3815
	return DRYGOODS_WINDOW.lift * u * u -- 3816
end -- 3812
function Play.prototype.canOpenDrygoodsGate(self) -- 3819
	local ____temp_131 = self.room.key == "s2-drygoods" and not self.paused and not self.reloadOpen and self.player.alive and not self.escort.stopped -- 3820
	if ____temp_131 then -- 3820
		local ____opt_129 = self:findInteract() -- 3820
		local ____opt_127 = ____opt_129 and ____opt_129.interact -- 3820
		____temp_131 = (____opt_127 and ____opt_127.kind) == "open_board" -- 3820
	end -- 3820
	return ____temp_131 -- 3820
end -- 3819
function Play.prototype.turnShadowDisc(self) -- 3825
	if self.shadowDiscOn or self.room.key ~= "s2-drygoods" then -- 3825
		return -- 3827
	end -- 3827
	self.shadowDiscOn = true -- 3829
	self.shadowDiscT = 0 -- 3830
	self.run.props.opt_shadowdisc = {broken = true, hp = 0, wedge = false} -- 3831
	self:emit("interactUsed", {kind = "shadow_disc", x = self.ox + 730}) -- 3832
	self:log("转动影戏盘") -- 3833
end -- 3825
function Play.prototype.nearbyCampaignMechanism(self) -- 3837
	if not self.isCampaign or self.paused or not self.player.alive or self.escort.stopped or self.reloadOpen or self.craftBench.active then -- 3837
		return nil -- 3839
	end -- 3839
	return self:findInteract() -- 3840
end -- 3837
function Play.prototype.useInteract(self, b) -- 3843
	local kind = b.interact == nil and "" or b.interact.kind -- 3844
	local wr = self.room -- 3845
	if kind == "open_board" then -- 3845
		b.broken = true -- 3848
		self.run.props.s2_board = {broken = true, hp = 0, wedge = false} -- 3849
		self.drygoodsBoardDropTick = self.ticks -- 3850
		self.run.joined = true -- 3851
		self:log("拉开布行门牌") -- 3852
		return -- 3853
	end -- 3853
	if kind == "lower_curtain" then -- 3853
		for ____, curtain in ipairs(self.boxes) do -- 3856
			if curtain.id == "c2_curtain" then -- 3856
				curtain.broken = false -- 3858
				curtain.hidden = false -- 3859
			end -- 3859
		end -- 3859
		self.run.props.c2_curtain = {broken = false, hp = 0, wedge = false, revealed = true} -- 3862
		self:flashSet("放下木帘 · 暴露轨段有遮挡", 1.4) -- 3863
		self:log("放下木帘") -- 3864
		self:emit("interactUsed", {kind = "lower_curtain", x = b.x0}) -- 3865
		return -- 3866
	end -- 3866
	if kind == "raise_latch" then -- 3866
		if wr.key == "c2-granary" and not self.cartDocked then -- 3866
			self:flashSet("车轮还没入窝 · 先把车推到底", 1) -- 3870
			return -- 3871
		end -- 3871
		b.broken = true -- 3873
		self.objectiveDone = true -- 3874
		if wr.key == "c1-yard" then -- 3874
			self.run.c1Latch = true -- 3877
			self.run.joined = true -- 3878
			for ____, door in ipairs(self.boxes) do -- 3879
				if door.id == "c1_door" then -- 3879
					door.broken = true -- 3881
				end -- 3881
			end -- 3881
			self.run.props.c1_door = {broken = true, hp = 0, wedge = false} -- 3884
		else -- 3884
			self.run.c2Latch = true -- 3886
			self.run.joined = true -- 3887
		end -- 3887
		self.run.props[b.id or "latch"] = {broken = true, hp = 0, wedge = false} -- 3889
		self:emit("objectiveDone", {goal = "raise_latch", room = wr.key}) -- 3890
		self:log("抬闩") -- 3891
		self:flashSet("抬闩 · 通路打开", 1.4) -- 3892
		self:emit("interactUsed", {kind = "raise_latch", x = b.x0}) -- 3893
	end -- 3893
end -- 3843
function Play.prototype.stepCampaignCart(self, dt, input) -- 3898
	local wr = self.room -- 3899
	local c = wr.cart -- 3900
	if c.bodyW <= 0 then -- 3900
		return -- 3902
	end -- 3902
	local p = self.player -- 3904
	local handleX = self.cartAxle + c.handleOffset -- 3905
	if not self.gripping then -- 3905
		if input.interact.pressed and not self.cartDocked and math.abs(p.x - handleX) <= ____exports.CART_REACH and math.abs(p.y - c.baseY) <= 40 and inReachDepth(p.depth, c.depth or 0) and not self.objectiveDone then -- 3905
			self.gripping = true -- 3909
			self:flashSet("握住车柄 · A/D 推", 1) -- 3910
		end -- 3910
		return -- 3912
	end -- 3912
	if input.interact.pressed then -- 3912
		self.gripping = false -- 3915
		self:flashSet("松手", 0.5) -- 3916
		return -- 3917
	end -- 3917
	if not self.cartDocked then -- 3917
		if input.moveX ~= 0 and not self:stuckCart() then -- 3917
			self.cartAxle = math.max( -- 3921
				c.startX, -- 3921
				math.min(c.endX, self.cartAxle + input.moveX * CART_SPEED * dt) -- 3921
			) -- 3921
		end -- 3921
		if not self.cartExposed and self.cartAxle >= wr.minX + 1240 and self.cartAxle <= wr.minX + 1360 then -- 3921
			self.cartExposed = true -- 3926
			local gun = nil -- 3927
			local gi = 0 -- 3928
			do -- 3928
				gi = 0 -- 3929
				while gi < #self.enemies do -- 3929
					local e = self.enemies[gi + 1] -- 3930
					if e.alive and e.kind == "gunner" and math.abs((e.depth or 0) - p.depth) <= 44 then -- 3930
						gun = e -- 3932
						break -- 3933
					end -- 3933
					gi = gi + 1 -- 3929
				end -- 3929
			end -- 3929
			if gun ~= nil then -- 3929
				self:campaignEnemyFire(gun) -- 3937
			end -- 3937
		end -- 3937
		p.x = self.cartAxle + c.handleOffset -- 3940
		p.y = c.baseY -- 3941
		p.depth = c.depth or 0 -- 3942
		p.vx = 0 -- 3943
		if math.abs(self.cartAxle - c.endX) < 0.5 then -- 3943
			self.cartAxle = c.endX -- 3945
			self.cartDocked = true -- 3946
			self.gripping = false -- 3947
			self.run.props.c2_cart = {broken = true, hp = 0, wedge = false} -- 3948
			self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = wr.key}) -- 3949
			self:flashSet("车轮入窝", 1.2) -- 3950
			self:log("车轮入窝") -- 3951
		end -- 3951
	end -- 3951
end -- 3898
function Play.prototype.stuckCart(self) -- 3957
	local i = 0 -- 3958
	do -- 3958
		i = 0 -- 3959
		while i < #self.boxes do -- 3959
			do -- 3959
				local b = self.boxes[i + 1] -- 3960
				if b.broken == true or b.breakable == nil or b.soft == true then -- 3960
					goto __continue627 -- 3962
				end -- 3962
				local front = self.cartAxle + self.room.cart.bodyW / 2 -- 3964
				if b.y0 < 40 and b.x0 < front + 10 and b.x1 > front - 10 then -- 3964
					return true -- 3966
				end -- 3966
			end -- 3966
			::__continue627:: -- 3966
			i = i + 1 -- 3959
		end -- 3959
	end -- 3959
	return false -- 3969
end -- 3957
function Play.prototype.stepCampaignGoal(self) -- 3973
	local wr = self.room -- 3974
	local c = wr.campaign -- 3975
	if c == nil then -- 3975
		return -- 3977
	end -- 3977
	if wr.key == "c2-granary" and self.cartDocked and self.run.c2Latch == true then -- 3977
		self.objectiveDone = true -- 3980
	end -- 3980
	if c.goal == "reach_exit" then -- 3980
		self.objectiveDone = true -- 3983
	end -- 3983
	if not self.objectiveDone then -- 3983
		return -- 3986
	end -- 3986
	local p = self.player -- 3988
	local partnerOk = self.run.joined and self.partner.x >= c.exitX - 220 -- 3989
	if p.x < c.exitX or not partnerOk then -- 3989
		return -- 3991
	end -- 3991
	if self.run.story.segments[wr.key] ~= true then -- 3991
		self.run.story.segments[wr.key] = true -- 3995
		self:emit("segmentDone", {room = wr.key, act = c.act, next = c.next or "", ticks = self.ticks}) -- 3996
	end -- 3996
	if wr.key == "escort5" then -- 3996
		self.escortDone = true -- 4000
		self.run.story.escortDone = true -- 4001
	end -- 4001
	if c.next ~= nil and c.next ~= "" then -- 4001
		self:requestRoom(c.next, "段出口 " .. wr.key) -- 4004
		self:flashSet("过关 · " .. c.next, 1.2) -- 4005
	elseif wr.key == "c2-granary" and (self.run.source == "official" or self.run.source == "chapter") then -- 4005
		self:requestRoom("gate", "军粮棚出口") -- 4008
		self:flashSet("出军粮棚 · 城门", 1.4) -- 4009
	elseif not self.run.finished then -- 4009
		self.run.finished = true -- 4011
		self:flashSet( -- 4012
			"军粮棚清完 · 回城门 · " .. mmss(self.run.roomTicks[wr.key] or 0), -- 4012
			2 -- 4012
		) -- 4012
		self:log("军粮棚清完 · 回城门") -- 4013
		self:emit("objectiveDone", {goal = "dock_cart", room = wr.key}) -- 4014
	end -- 4014
end -- 3973
function Play.prototype.stepCampaignPartner(self, dt) -- 4019
	local a = self.partner -- 4020
	local wr = self.room -- 4021
	local cp = wr.companion -- 4022
	if not a.alive then -- 4022
		return -- 4024
	end -- 4024
	local p = self.player -- 4026
	if self.craftBench.active then -- 4026
		a.vx = 0 -- 4029
		return -- 4030
	end -- 4030
	local wait = false -- 4032
	local targetX = cp == nil and p.x - 70 or p.x - (p.facing > 0 and 70 or -70) -- 4033
	local targetDepth = p.depth -- 4034
	if self.run.joined == false then -- 4034
		wait = true -- 4036
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4037
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4038
	elseif wr.key == "c1-yard" and not self.run.c1Latch then -- 4038
		wait = true -- 4040
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4041
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4042
	elseif wr.key == "c2-granary" and not self.cartDocked then -- 4042
		wait = true -- 4044
		targetX = cp == nil and a.x or (cp.waitX or a.x) -- 4045
		targetDepth = cp == nil and a.depth or (cp.waitDepth or 0) -- 4046
	end -- 4046
	local road = self.room.depth -- 4048
	local desiredDepth = road == nil and targetDepth or math.max( -- 4049
		road.min, -- 4049
		math.min(road.max, targetDepth) -- 4049
	) -- 4049
	local dx = targetX - a.x -- 4050
	local dir = dx >= 0 and 1 or -1 -- 4051
	local stopTol = wait and 18 or 74 -- 4052
	local probe = math.max( -- 4053
		26, -- 4053
		math.min( -- 4053
			64, -- 4053
			math.abs(dx) -- 4053
		) -- 4053
	) -- 4053
	local advancing = false -- 4054
	if math.abs(dx) > stopTol then -- 4054
		local budgetHere = self:pathBudget( -- 4056
			a.x, -- 4056
			a.y, -- 4056
			a.h, -- 4056
			a.w, -- 4056
			a.depth, -- 4056
			dir, -- 4056
			probe -- 4056
		) -- 4056
		local budgetTarget = self:pathBudget( -- 4057
			a.x, -- 4057
			a.y, -- 4057
			a.h, -- 4057
			a.w, -- 4057
			desiredDepth, -- 4057
			dir, -- 4057
			probe -- 4057
		) -- 4057
		if budgetHere > 1 then -- 4057
			local speed = math.abs(dx) > 260 and CHILD_SPEED * 1.4 or CHILD_SPEED -- 4059
			local before = a.x -- 4060
			a.vx = dir * speed -- 4061
			a.facing = dir -- 4062
			self:slideX( -- 4063
				a, -- 4063
				dir * math.min(speed * dt, budgetHere) -- 4063
			) -- 4063
			advancing = math.abs(a.x - before) > 0.4 -- 4064
			self.partnerStuck = advancing and 0 or self.partnerStuck + dt -- 4065
			if budgetTarget > 1 then -- 4065
				desiredDepth = road == nil and targetDepth or math.max( -- 4068
					road.min, -- 4068
					math.min(road.max, targetDepth) -- 4068
				) -- 4068
			else -- 4068
				desiredDepth = a.depth -- 4070
			end -- 4070
		else -- 4070
			a.vx = 0 -- 4073
			self.partnerStuck = self.partnerStuck + dt -- 4074
		end -- 4074
		if not advancing then -- 4074
			if budgetTarget > 1 or self:pathClear( -- 4074
				a.x, -- 4078
				a.y, -- 4078
				a.h, -- 4078
				a.w, -- 4078
				desiredDepth, -- 4078
				a.x, -- 4078
				a.x + dir * probe -- 4078
			) then -- 4078
				desiredDepth = road == nil and targetDepth or math.max( -- 4079
					road.min, -- 4079
					math.min(road.max, targetDepth) -- 4079
				) -- 4079
			else -- 4079
				local lane = self:detourLane( -- 4081
					a.x, -- 4081
					a.y, -- 4081
					a.h, -- 4081
					a.w, -- 4081
					a.depth, -- 4081
					dir, -- 4081
					desiredDepth, -- 4081
					math.max(probe, 72) -- 4081
				) -- 4081
				if lane ~= nil then -- 4081
					desiredDepth = lane -- 4083
					self.partnerStuck = math.min(self.partnerStuck, 0.3) -- 4084
				end -- 4084
			end -- 4084
		end -- 4084
	else -- 4084
		a.vx = 0 -- 4089
		self.partnerStuck = 0 -- 4090
	end -- 4090
	local dz = desiredDepth - a.depth -- 4092
	if math.abs(dz) > 3 then -- 4092
		local step = math.max( -- 4094
			-CHILD_SPEED * DEPTH_SPEED_RATIO * dt, -- 4094
			math.min(CHILD_SPEED * DEPTH_SPEED_RATIO * dt, dz) -- 4094
		) -- 4094
		self:slideDepth(a, step) -- 4095
	end -- 4095
	a.depthSpeed = 0 -- 4097
	a.h = CHILD_H -- 4098
	a.crouch = false -- 4099
	self:fallY(a, dt) -- 4100
end -- 4019
function Play.prototype.stepCampaignEnemies(self, dt, input) -- 4104
	local p = self.player -- 4105
	local i = 0 -- 4106
	do -- 4106
		i = 0 -- 4107
		while i < #self.enemies and not self.escortFailed do -- 4107
			do -- 4107
				local e = self.enemies[i + 1] -- 4108
				if e.kind == "target" then -- 4108
					if not e.alive then -- 4108
						if e.hitT > 0 then -- 4108
							e.hitT = e.hitT - dt -- 4113
						end -- 4113
						if e.hitT <= 0 then -- 4113
							e.alive = true -- 4116
							e.hitT = 0 -- 4117
						end -- 4117
					end -- 4117
					goto __continue660 -- 4120
				end -- 4120
				if not e.alive then -- 4120
					goto __continue660 -- 4123
				end -- 4123
				if e.kind == "breaker" then -- 4123
					self:stepBreaker(e, dt) -- 4126
					goto __continue660 -- 4127
				end -- 4127
				if e.kind == "shield" then -- 4127
					self:stepShield(e, dt, input) -- 4130
					goto __continue660 -- 4131
				end -- 4131
				local dx = e.x - p.x -- 4134
				if not e.awake then -- 4134
					if math.abs(dx) > 520 then -- 4134
						goto __continue660 -- 4137
					end -- 4137
					e.awake = true -- 4139
					e.fireCd = 48 -- 4140
					goto __continue660 -- 4141
				end -- 4141
				if math.abs(dx) > ENEMY_RANGE then -- 4141
					goto __continue660 -- 4144
				end -- 4144
				if self.room.key == "c2-granary" and p.x > self.room.minX + 1450 then -- 4144
					goto __continue660 -- 4149
				end -- 4149
				if math.abs((e.depth or 0) - p.depth) > 44 then -- 4149
					goto __continue660 -- 4152
				end -- 4152
				if self:blockedShot(e, p) then -- 4152
					if e.warnT > 0 then -- 4152
						e.warnT = 0 -- 4158
						e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4159
					end -- 4159
					goto __continue660 -- 4161
				end -- 4161
				if e.warnT > 0 then -- 4161
					e.warnT = e.warnT - 1 -- 4164
					if e.warnT <= 0 then -- 4164
						self:campaignEnemyFire(e) -- 4166
					end -- 4166
				elseif e.fireCd > 0 then -- 4166
					e.fireCd = e.fireCd - 1 -- 4169
					if e.fireCd <= 0 then -- 4169
						e.warnT = WARN_TICKS -- 4171
					end -- 4171
				else -- 4171
					e.fireCd = 40 -- 4174
				end -- 4174
			end -- 4174
			::__continue660:: -- 4174
			i = i + 1 -- 4107
		end -- 4107
	end -- 4107
end -- 4104
function Play.prototype.blockedShot(self, e, p) -- 4180
	local eDepth = e.depth or 0 -- 4181
	local ex = e.x -- 4182
	local ey = e.y + e.h * 0.62 -- 4184
	local px = p.x -- 4185
	local py = p.y + p.h * 0.55 -- 4186
	local dx = px - ex -- 4187
	local dyScreen = py + p.depth * DEPTH_Y_SCALE - (ey + eDepth * DEPTH_Y_SCALE) -- 4188
	local len = math.sqrt(dx * dx + dyScreen * dyScreen) -- 4189
	if len < 0.01 then -- 4189
		return false -- 4191
	end -- 4191
	local ray = { -- 4195
		x = ex, -- 4196
		y = ey, -- 4196
		dx = dx / len, -- 4197
		dy = (py - ey) / len, -- 4197
		depth = eDepth, -- 4198
		dDepth = (p.depth - eDepth) / len -- 4198
	} -- 4198
	local best = -1 -- 4200
	local j = 0 -- 4201
	do -- 4201
		j = 0 -- 4202
		while j < #self.boxes do -- 4202
			do -- 4202
				local b = self.boxes[j + 1] -- 4203
				if b.broken == true or b.passable == true or b.hidden == true then -- 4203
					goto __continue683 -- 4205
				end -- 4205
				if b.id == "braced_shield" then -- 4205
					goto __continue683 -- 4210
				end -- 4210
				local t = hitBox(ray, b) -- 4212
				if t > 2 and t < len - 2 and (best < 0 or t < best) then -- 4212
					best = t -- 4216
				end -- 4216
			end -- 4216
			::__continue683:: -- 4216
			j = j + 1 -- 4202
		end -- 4202
	end -- 4202
	return best >= 0 -- 4219
end -- 4180
function Play.prototype.campaignEnemyFire(self, e) -- 4222
	local p = self.player -- 4223
	e.fireCd = CAMPAIGN_FIRE_COOLDOWN -- 4224
	if self.bracedShield ~= nil and math.abs(self.bracedShield.x - p.x) < 50 then -- 4224
		local ____self_bracedShield_132, ____hp_133 = self.bracedShield, "hp" -- 4224
		____self_bracedShield_132[____hp_133] = ____self_bracedShield_132[____hp_133] - 1 -- 4226
		if self.bracedShield.hp <= 0 then -- 4226
			self.boxes = __TS__ArrayFilter( -- 4228
				self.boxes, -- 4228
				function(____, b) return b.id ~= "braced_shield" end -- 4228
			) -- 4228
			self.bracedShield = nil -- 4229
			self:flashSet("残盾碎 · 挡下一发", 1) -- 4230
		else -- 4230
			self:flashSet( -- 4232
				"残盾挡下一发 · 余" .. tostring(self.bracedShield.hp), -- 4232
				1 -- 4232
			) -- 4232
		end -- 4232
		self:emit("coverBlocked", {entity = "残盾", enemyX = e.x, hp = self.hp}) -- 4234
		return -- 4235
	end -- 4235
	if self:blockedShot(e, p) then -- 4235
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4238
		return -- 4239
	end -- 4239
	local cover = self:blockedByCover(e, p) -- 4241
	if cover ~= nil and self.coverHug then -- 4241
		self.coveredFlash = 0.5 -- 4243
		self:flashSet("掩体挡下", 0.6) -- 4244
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4245
		return -- 4250
	end -- 4250
	if self.invulnT > 0 then -- 4250
		return -- 4253
	end -- 4253
	self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4255
	self.craftT = 0 -- 4256
	self.hp = self.hp - 1 -- 4257
	self:emit("actorHit", { -- 4258
		target = "player", -- 4258
		amount = 1, -- 4258
		hp = self.hp, -- 4258
		maxHp = self.maxHp, -- 4258
		enemyX = e.x -- 4258
	}) -- 4258
	self:flashSet( -- 4259
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4259
		0.8 -- 4259
	) -- 4259
	if self.hp <= 0 then -- 4259
		self:campaignFailed() -- 4261
	end -- 4261
end -- 4222
function Play.prototype.stepShield(self, e, dt, input) -- 4266
	local p = self.player -- 4267
	local dx = p.x - e.x -- 4268
	local adx = math.abs(dx) -- 4269
	local baseDepth = e.depth or 0 -- 4272
	local guardLane = self.room.key == "c2-granary" and baseDepth >= 20 -- 4273
	local sameLane = math.abs((e.depth or 0) - p.depth) <= 20 -- 4274
	local desiredDepth = guardLane and baseDepth or p.depth -- 4275
	local blockedThisFrame = false -- 4276
	if adx > 44 then -- 4276
		local dir = dx > 0 and 1 or -1 -- 4278
		local stepX = dir * 60 * dt -- 4279
		local nextX = math.max( -- 4280
			self.room.minX + 16, -- 4280
			math.min(self.room.maxX - 16, e.x + stepX) -- 4280
		) -- 4280
		if not self:enemyBlockedAtX(e, nextX) then -- 4280
			e.x = nextX -- 4282
		else -- 4282
			blockedThisFrame = true -- 4285
			local lane = self:detourLane( -- 4286
				e.x, -- 4286
				e.y, -- 4286
				e.h, -- 4286
				e.w, -- 4286
				baseDepth, -- 4286
				dir, -- 4286
				desiredDepth, -- 4286
				40 -- 4286
			) -- 4286
			if lane ~= nil then -- 4286
				desiredDepth = lane -- 4288
			end -- 4288
		end -- 4288
		local dd = desiredDepth - baseDepth -- 4291
		if math.abs(dd) > 1 then -- 4291
			self:slideEnemyDepth( -- 4293
				e, -- 4293
				(dd > 0 and 1 or -1) * math.min( -- 4293
					math.abs(dd), -- 4293
					30 * dt -- 4293
				) -- 4293
			) -- 4293
		end -- 4293
	elseif adx <= 48 and sameLane and (e.swingT or 0) <= 0 then -- 4293
		local fromFront = (e.x - p.x) * p.facing > 0 -- 4298
		local rollDodges = p.rollT > 0 and (fromFront or self:talentRank("guard") > 0) -- 4299
		if not rollDodges and self.invulnT <= 0 then -- 4299
			self.invulnT = INVULN_HIT_TICKS + 15 * self:talentRank("guard") -- 4301
			self.craftT = 0 -- 4302
			self.hp = self.hp - 1 -- 4303
			self:emit("actorHit", { -- 4304
				target = "player", -- 4304
				amount = 1, -- 4304
				hp = self.hp, -- 4304
				maxHp = self.maxHp, -- 4304
				enemyX = e.x -- 4304
			}) -- 4304
			self:flashSet( -- 4305
				(("盾手近身 · " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4305
				0.8 -- 4305
			) -- 4305
			if self.hp <= 0 then -- 4305
				self:campaignFailed() -- 4307
				return -- 4308
			end -- 4308
		end -- 4308
		e.swingT = 70 -- 4311
	end -- 4311
	if (e.swingT or 0) > 0 then -- 4311
		e.swingT = (e.swingT or 0) - 1 -- 4314
	end -- 4314
	if not blockedThisFrame then -- 4314
		local dd = (guardLane and baseDepth or p.depth) - (e.depth or 0) -- 4318
		if math.abs(dd) > 2 then -- 4318
			self:slideEnemyDepth( -- 4320
				e, -- 4320
				(dd > 0 and 1 or -1) * math.min( -- 4320
					math.abs(dd), -- 4320
					30 * dt -- 4320
				) -- 4320
			) -- 4320
		end -- 4320
	end -- 4320
end -- 4266
function Play.prototype.stepBreaker(self, e, dt) -- 4326
	local p = self.player -- 4327
	if e.awake ~= true then -- 4327
		if math.abs(p.x - e.x) < 560 then -- 4327
			e.awake = true -- 4330
		else -- 4330
			return -- 4332
		end -- 4332
	end -- 4332
	local target = nil -- 4335
	local bestD = 1000000000 -- 4336
	local i = 0 -- 4337
	do -- 4337
		i = 0 -- 4338
		while i < #self.boxes do -- 4338
			do -- 4338
				local b = self.boxes[i + 1] -- 4339
				if b.breakable == nil or b.broken == true then -- 4339
					goto __continue713 -- 4341
				end -- 4341
				local d = math.abs((b.x0 + b.x1) / 2 - e.x) -- 4343
				if d < bestD then -- 4343
					bestD = d -- 4345
					target = b -- 4346
				end -- 4346
			end -- 4346
			::__continue713:: -- 4346
			i = i + 1 -- 4338
		end -- 4338
	end -- 4338
	local tx = target == nil and p.x or (target.x0 + target.x1) / 2 -- 4349
	local dx = tx - e.x -- 4350
	local reach = target == nil and 46 or (target.x1 - target.x0) / 2 + 40 -- 4351
	if math.abs(dx) > reach then -- 4351
		local dir = dx > 0 and 1 or -1 -- 4353
		local before = e.x -- 4354
		local nextX = math.max( -- 4355
			self.room.minX + 16, -- 4355
			math.min(self.room.maxX - 16, e.x + dir * 48 * dt) -- 4355
		) -- 4355
		if not self:enemyBlockedAtX(e, nextX) then -- 4355
			e.x = nextX -- 4357
		else -- 4357
			local lane = self:detourLane( -- 4360
				e.x, -- 4360
				e.y, -- 4360
				e.h, -- 4360
				e.w, -- 4360
				e.depth or 0, -- 4360
				dir, -- 4360
				p.depth, -- 4360
				48 -- 4360
			) -- 4360
			if lane ~= nil then -- 4360
				local dd = lane - (e.depth or 0) -- 4362
				self:slideEnemyDepth( -- 4363
					e, -- 4363
					(dd > 0 and 1 or -1) * math.min( -- 4363
						math.abs(dd), -- 4363
						40 * dt -- 4363
					) -- 4363
				) -- 4363
			end -- 4363
		end -- 4363
		if math.abs(e.x - before) < 0.3 then -- 4363
			local dd = p.depth - (e.depth or 0) -- 4367
			if math.abs(dd) > 2 then -- 4367
				self:slideEnemyDepth( -- 4369
					e, -- 4369
					(dd > 0 and 1 or -1) * math.min( -- 4369
						math.abs(dd), -- 4369
						24 * dt -- 4369
					) -- 4369
				) -- 4369
			end -- 4369
		end -- 4369
	elseif (e.swingT or 0) <= 0 then -- 4369
		e.swingT = 64 -- 4373
		if target ~= nil then -- 4373
			self:damageProp(target, 2) -- 4375
		elseif math.abs(p.x - e.x) < 60 and math.abs((e.depth or 0) - p.depth) <= 26 and not (p.rollT > 0 and self:talentRank("guard") > 0) and self.invulnT <= 0 then -- 4375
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
			self:flashSet("破障手近身", 0.8) -- 4382
			if self.hp <= 0 then -- 4382
				self:campaignFailed() -- 4384
				return -- 4385
			end -- 4385
		end -- 4385
	end -- 4385
	if (e.swingT or 0) > 0 then -- 4385
		e.swingT = (e.swingT or 0) - 1 -- 4390
	end -- 4390
end -- 4326
function Play.prototype.enemyBlockedAtX(self, e, nextX) -- 4395
	local half = e.w * 0.5 -- 4396
	local d = e.depth or 0 -- 4397
	local i = 0 -- 4398
	do -- 4398
		i = 0 -- 4399
		while i < #self.boxes do -- 4399
			do -- 4399
				local b = self.boxes[i + 1] -- 4400
				if b.broken == true or b.passable == true or b.soft == true or b.hidden == true or b.y0 >= e.y + e.h or b.y1 <= e.y + 4 then -- 4400
					goto __continue729 -- 4402
				end -- 4402
				if b.depth ~= nil and (d < b.depth.min - 8 or d > b.depth.max + 8) then -- 4402
					goto __continue729 -- 4405
				end -- 4405
				if nextX + half > b.x0 and nextX - half < b.x1 then -- 4405
					return true -- 4408
				end -- 4408
			end -- 4408
			::__continue729:: -- 4408
			i = i + 1 -- 4399
		end -- 4399
	end -- 4399
	return false -- 4411
end -- 4395
function Play.prototype.campaignFailed(self) -- 4414
	if self.isCampaign and self.storyRoute == "soldier" and self:isEscortRoom() then -- 4414
		if self.escortFailed then -- 4414
			return -- 4419
		end -- 4419
		if self.useEscortDeathSummary then -- 4419
			local story = self.run.story -- 4421
			local st = story.talents -- 4422
			local ranksCopy = { -- 4423
				vitality = st and st.ranks.vitality or 0, -- 4424
				guard = st and st.ranks.guard or 0, -- 4425
				stride = st and st.ranks.stride or 0, -- 4426
				focus = st and st.ranks.focus or 0, -- 4427
				push_force = st and st.ranks.push_force or 0, -- 4428
				echo_wide = st and st.ranks.echo_wide or 0, -- 4429
				lantern_pierce = st and st.ranks.lantern_pierce or 0, -- 4430
				salvage = st and st.ranks.salvage or 0 -- 4431
			} -- 4431
			local cleared = 0 -- 4433
			local segKeys = { -- 4434
				"escort1", -- 4434
				"escort2", -- 4434
				"escort3", -- 4434
				"escort4", -- 4434
				"escort5" -- 4434
			} -- 4434
			local si = 0 -- 4435
			do -- 4435
				si = 0 -- 4436
				while si < #segKeys do -- 4436
					if story.segments[segKeys[si + 1]] == true then -- 4436
						cleared = cleared + 1 -- 4438
					end -- 4438
					si = si + 1 -- 4436
				end -- 4436
			end -- 4436
			self.escortFailed = true -- 4441
			self.escortFailedTicks = 0 -- 4442
			self.talentModalActive = false -- 4443
			self.craftBench.active = false -- 4444
			self.reloadT = 0 -- 4445
			self:closeReloadPuzzle() -- 4446
			self.gripping = false -- 4447
			self.escortSummary = { -- 4448
				roomKey = self.room.key, -- 4449
				attempt = st ~= nil and math.max(1, st.attempt) or 1, -- 4450
				seed = st ~= nil and st.randomState or self.run.seed, -- 4451
				equippedWeapon = self.equippedWeapon, -- 4452
				segmentsCleared = cleared, -- 4453
				ranks = ranksCopy -- 4454
			} -- 4454
			self:resetEscortAttempt() -- 4456
			self:flashSet("折返山道 · 重整再赴", 2) -- 4457
			self:log("男主线折返 · 展示小结") -- 4458
			self:emit("campaignFailed", { -- 4459
				room = self.room.key, -- 4460
				hp = 0, -- 4460
				maxHp = self.maxHp, -- 4460
				reset = true, -- 4461
				to = "escort1", -- 4461
				route = self.storyRoute, -- 4461
				summary = true -- 4461
			}) -- 4461
			return -- 4463
		end -- 4463
		self:restartEscortRun() -- 4465
		return -- 4466
	end -- 4466
	local p = self.player -- 4468
	self.hp = self.maxHp -- 4469
	self.invulnT = INVULN_RESPAWN_TICKS -- 4470
	self.reloadT = 0 -- 4471
	self:closeReloadPuzzle() -- 4472
	self.gripping = false -- 4473
	self:flashSet("被击倒 · 回到本段起点，破坏与拾取保留", 2) -- 4474
	self:log("被击倒") -- 4475
	p.x = self.room.minX + 90 -- 4476
	p.y = 0 -- 4477
	p.depth = 0 -- 4478
	p.vx = 0 -- 4479
	p.vy = 0 -- 4480
	p.onGround = true -- 4481
	p.rollT = 0 -- 4482
	self.partner.x = p.x - 50 -- 4483
	self.partner.y = 0 -- 4484
	self.partner.depth = 0 -- 4485
	self.cam.x = p.x -- 4486
	local i = 0 -- 4487
	do -- 4487
		i = 0 -- 4488
		while i < #self.enemies do -- 4488
			do -- 4488
				local e = self.enemies[i + 1] -- 4489
				if not e.alive then -- 4489
					goto __continue741 -- 4491
				end -- 4491
				e.x = e.homeX == nil and e.x or e.homeX -- 4493
				e.warnT = 0 -- 4494
				e.fireCd = 40 -- 4495
				e.swingT = 0 -- 4496
				e.awake = false -- 4497
			end -- 4497
			::__continue741:: -- 4497
			i = i + 1 -- 4488
		end -- 4488
	end -- 4488
	self:emit("campaignFailed", {room = self.room.key, hp = 0, maxHp = self.maxHp}) -- 4499
end -- 4414
function Play.prototype.isEscortRoom(self) -- 4503
	return (string.find(self.room.key, "escort", nil, true) or 0) - 1 == 0 -- 4504
end -- 4503
function Play.prototype.confirmEscortRestart(self) -- 4508
	if not self.escortFailed then -- 4508
		return false -- 4510
	end -- 4510
	self:requestRoom("escort1", "男主线失败重开") -- 4512
	return true -- 4513
end -- 4508
function Play.prototype.restartEscortRun(self) -- 4517
	self:resetEscortAttempt() -- 4518
	self:requestRoom("escort1", "男主线失败重开") -- 4519
end -- 4517
function Play.prototype.resetEscortAttempt(self) -- 4527
	local story = self.run.story -- 4528
	local inv = self.run.inventory -- 4529
	local prevAttempt = story.talents ~= nil and math.max(1, story.talents.attempt) or 1 -- 4530
	local nextAttempt = prevAttempt + 1 -- 4531
	local vitBonus = story.talents ~= nil and (story.talents.ranks.vitality or 0) or 0 -- 4532
	if vitBonus > 0 then -- 4532
		self.maxHp = math.max(3, self.maxHp - vitBonus) -- 4534
		story.maxHp = self.maxHp -- 4535
	end -- 4535
	story.talents = createStoryTalents(self.run.seed, nextAttempt) -- 4537
	self.hp = self.maxHp -- 4538
	story.hp = self.maxHp -- 4539
	story.cp = nil -- 4540
	self.checkpointSnap = nil -- 4541
	story.carry = false -- 4542
	self.carryOn = false -- 4543
	story.craftedWeapon = "" -- 4544
	self.equippedWeapon = "standard_gun" -- 4545
	story.equippedWeapon = "standard_gun" -- 4546
	story.escortDone = false -- 4547
	self.escortDone = false -- 4548
	story.segments = {} -- 4549
	inv.wood = 0 -- 4550
	inv.bell = 0 -- 4551
	inv.scrap = 0 -- 4552
	inv.wedge = 0 -- 4553
	inv.ammo = 0 -- 4554
	inv.quickbelt = 0 -- 4555
	inv.shield = 0 -- 4556
	inv.pass = 0 -- 4557
	local taken = self.run.taken -- 4558
	local keys = __TS__ObjectKeys(taken) -- 4559
	local i = 0 -- 4560
	do -- 4560
		i = 0 -- 4561
		while i < #keys do -- 4561
			local k = keys[i + 1] -- 4562
			if (string.find(k, "e2_", nil, true) or 0) - 1 == 0 or (string.find(k, "e3_", nil, true) or 0) - 1 == 0 or (string.find(k, "escort", nil, true) or 0) - 1 == 0 then -- 4562
				__TS__Delete(taken, k) -- 4564
			end -- 4564
			i = i + 1 -- 4561
		end -- 4561
	end -- 4561
	local propKeys = __TS__ObjectKeys(self.run.props) -- 4567
	do -- 4567
		i = 0 -- 4568
		while i < #propKeys do -- 4568
			local pk = propKeys[i + 1] -- 4569
			if (string.find(pk, "e1_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e2_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e3_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e4_", nil, true) or 0) - 1 == 0 or (string.find(pk, "e5_", nil, true) or 0) - 1 == 0 or (string.find(pk, "field_wedge_", nil, true) or 0) - 1 == 0 then -- 4569
				__TS__Delete(self.run.props, pk) -- 4572
			end -- 4572
			i = i + 1 -- 4568
		end -- 4568
	end -- 4568
	self.bracedShield = nil -- 4575
	self.talentModalActive = false -- 4576
	self.run.joined = true -- 4577
	self.reloadT = 0 -- 4578
	self:closeReloadPuzzle() -- 4579
	self.gripping = false -- 4580
	self.sessionDirty = true -- 4581
	self:flashSet( -- 4582
		("重整启程 · 第" .. tostring(nextAttempt)) .. "轮护送", -- 4582
		2 -- 4582
	) -- 4582
	self:log(("男主线重开 · 第" .. tostring(nextAttempt)) .. "轮回 escort1") -- 4583
	if not self.useEscortDeathSummary then -- 4583
		self:emit("campaignFailed", { -- 4585
			room = self.room.key, -- 4586
			hp = 0, -- 4586
			maxHp = self.maxHp, -- 4586
			reset = true, -- 4587
			to = "escort1", -- 4587
			route = self.storyRoute, -- 4587
			attempt = nextAttempt -- 4587
		}) -- 4587
	end -- 4587
end -- 4527
function Play.prototype.blindNearby(self, center, radius, skipIndex) -- 4593
	local i = 0 -- 4594
	do -- 4594
		i = 0 -- 4595
		while i < #self.enemies do -- 4595
			do -- 4595
				if i == skipIndex then -- 4595
					goto __continue758 -- 4597
				end -- 4597
				local e = self.enemies[i + 1] -- 4599
				if not e.alive or math.abs(e.x - center.x) > radius then -- 4599
					goto __continue758 -- 4601
				end -- 4601
				e.awake = true -- 4603
				e.fireCd = math.max(e.fireCd or 0, 150) -- 4604
				e.warnT = 0 -- 4605
			end -- 4605
			::__continue758:: -- 4605
			i = i + 1 -- 4595
		end -- 4595
	end -- 4595
end -- 4593
function Play.prototype.stepEnemies(self, dt, input) -- 4609
	local i = 0 -- 4610
	do -- 4610
		i = 0 -- 4611
		while i < #self.enemies do -- 4611
			local e = self.enemies[i + 1] -- 4612
			if e.hitT > 0 then -- 4612
				e.hitT = e.hitT - dt -- 4614
			end -- 4614
			i = i + 1 -- 4611
		end -- 4611
	end -- 4611
	if self.coveredFlash > 0 then -- 4611
		self.coveredFlash = self.coveredFlash - dt -- 4618
	end -- 4618
	if self.isCampaign then -- 4618
		self:stepCampaignEnemies(dt, input) -- 4621
		return -- 4622
	end -- 4622
	if self.room.key ~= "gate" or self.phase ~= "gate-hold" then -- 4622
		return -- 4626
	end -- 4626
	do -- 4626
		i = 0 -- 4628
		while i < #self.enemies do -- 4628
			do -- 4628
				local e = self.enemies[i + 1] -- 4629
				if not e.alive then -- 4629
					goto __continue769 -- 4631
				end -- 4631
				if e.warnT > 0 then -- 4631
					e.warnT = e.warnT - 1 -- 4634
					if e.warnT <= 0 then -- 4634
						self:enemyFire(e, input) -- 4636
					end -- 4636
					goto __continue769 -- 4638
				end -- 4638
				if e.fireCd > 0 then -- 4638
					e.fireCd = e.fireCd - 1 -- 4641
					if e.fireCd <= 0 then -- 4641
						e.warnT = WARN_TICKS -- 4643
					end -- 4643
				else -- 4643
					e.warnT = WARN_TICKS -- 4647
				end -- 4647
			end -- 4647
			::__continue769:: -- 4647
			i = i + 1 -- 4628
		end -- 4628
	end -- 4628
end -- 4609
function Play.prototype.enemyFire(self, e, input) -- 4653
	local p = self.player -- 4654
	if math.abs(e.x - p.x) > ENEMY_RANGE then -- 4654
		self:flashSet("枪声响在远处", 0.4) -- 4656
		e.fireCd = FIRE_COOLDOWN -- 4657
		return -- 4658
	end -- 4658
	if self:blockedShot(e, p) then -- 4658
		self:emit("coverBlocked", {entity = "实体遮挡", enemyX = e.x, hp = self.hp}) -- 4661
		e.fireCd = FIRE_COOLDOWN -- 4662
		return -- 4663
	end -- 4663
	local cover = self:blockedByCover(e, p) -- 4666
	local hugging = cover ~= nil -- 4667
	self.coverBlocking = hugging -- 4668
	local covered = hugging and input.cover.held -- 4669
	if covered then -- 4669
		self.coveredFlash = 0.5 -- 4671
		self:flashSet("掩体挡下", 0.5) -- 4672
		self:emit("coverBlocked", {entity = cover.label == nil and "一人高实体" or cover.label, enemyX = e.x, hp = self.hp}) -- 4673
		e.fireCd = FIRE_COOLDOWN -- 4678
		return -- 4679
	end -- 4679
	if self.invulnT > 0 then -- 4679
		e.fireCd = FIRE_COOLDOWN -- 4682
		return -- 4683
	end -- 4683
	self.invulnT = INVULN_HIT_TICKS -- 4685
	self.hp = self.hp - 1 -- 4686
	self:emit("actorHit", { -- 4687
		target = "player", -- 4687
		amount = 1, -- 4687
		hp = self.hp, -- 4687
		maxHp = self.maxHp, -- 4687
		enemyX = e.x -- 4687
	}) -- 4687
	self:flashSet( -- 4688
		(("中弹 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp), -- 4688
		0.7 -- 4688
	) -- 4688
	e.fireCd = FIRE_COOLDOWN -- 4689
	if self.hp <= 0 then -- 4689
		self:gateFailed() -- 4691
	end -- 4691
end -- 4653
function Play.prototype.blockedByCover(self, enemy, p) -- 4696
	local b = self:coverAt(p) -- 4697
	if b == nil then -- 4697
		return nil -- 4699
	end -- 4699
	return self:coverGuardsFrom(b, p, enemy) and b or nil -- 4701
end -- 4696
function Play.prototype.gateFailed(self) -- 4705
	local ____temp_150 -- 4706
	if self.room.story == nil then -- 4706
		____temp_150 = nil -- 4706
	else -- 4706
		____temp_150 = self.room.story.gate -- 4706
	end -- 4706
	local g = ____temp_150 -- 4706
	self:flashSet("被击倒 · 回绞盘 118，重新就位再守", 2) -- 4707
	self.hp = self.maxHp -- 4708
	self.gateTick = 0 -- 4709
	self.gateSpawned = 0 -- 4710
	self.enemies = {} -- 4711
	self.gateFailCount = self.gateFailCount + 1 -- 4712
	self.player.x = self.ox + (g == nil and 118 or g.winchX) -- 4714
	self.player.y = 0 -- 4715
	self.player.vy = 0 -- 4716
	self.player.depth = 0 -- 4717
	self.player.depthSpeed = 0 -- 4718
	self.player.onGround = true -- 4719
	self.player.crouch = false -- 4720
	self.player.h = SOLDIER_H -- 4721
	self.partner.x = self.ox + (g == nil and 900 or g.waitX) -- 4722
	self.partner.y = 0 -- 4723
	self.partner.vy = 0 -- 4724
	self.partner.depth = 0 -- 4725
	self.partner.depthSpeed = 0 -- 4726
	self.partner.onGround = true -- 4727
	self.cam.x = self.player.x -- 4728
	self.phase = "gate-idle" -- 4729
	self.phaseTick = 0 -- 4730
	self.coverHug = false -- 4731
	self.coverBlocking = false -- 4732
	self.coverEntity = "" -- 4733
	self.gateNeedConfirm = true -- 4734
	self.gateRestartArmed = false -- 4735
	self:emit("gateFailed", {failCount = self.gateFailCount, hp = 0, maxHp = self.maxHp}) -- 4736
end -- 4705
function Play.prototype.stepRedCart(self, input) -- 4740
	if self.redCartMemoryT > 0 then -- 4740
		self.redCartMemoryT = self.redCartMemoryT - 1 -- 4742
	end -- 4742
	if self.room.key ~= "outside" or self.redCartPulled then -- 4742
		return -- 4745
	end -- 4745
	local box = __TS__ArrayFind( -- 4747
		self.boxes, -- 4747
		function(____, b) return b.id == "outside_red_cart" end -- 4747
	) -- 4747
	if box == nil then -- 4747
		self.redCartPulled = true -- 4749
		return -- 4750
	end -- 4750
	local cx = (box.x0 + box.x1) * 0.5 -- 4752
	local p = self.player -- 4753
	if math.abs(p.x - cx) > 70 or math.abs(p.y - 96) > 26 then -- 4753
		return -- 4755
	end -- 4755
	if not input.interact.pressed then -- 4755
		return -- 4758
	end -- 4758
	box.x0 = 430 -- 4760
	box.x1 = 474 -- 4761
	self.cartAxle = self.room.cart.endX -- 4763
	self.cartDocked = true -- 4764
	self.redCartPulled = true -- 4765
	self.redCartMemoryT = 30 -- 4766
	if self.run.story ~= nil then -- 4766
		self.run.story.segments.outside_cart = true -- 4768
		self.run.story.segments.outside_memory = true -- 4769
	end -- 4769
	self.sessionDirty = true -- 4771
	self:flashSet("红布补丁 · 想起家里那一针 · 石阶口露出来", 1.8) -- 4772
	self:emit("storyBeat", {beat = "red_cart", x = p.x, room = "outside"}) -- 4773
	self:emit("storyBeat", {beat = "red_cart_memory", x = p.x, room = "outside", durationTicks = 30}) -- 4774
end -- 4740
function Play.prototype.stepInteract(self, dt, input) -- 4777
	local p = self.player -- 4778
	self:stepRedCart(input) -- 4779
	local calmUsed = self.calmConsumed -- 4780
	self.calmConsumed = false -- 4781
	local calming = self.escort.state == "calming" -- 4783
	self.focusCart = false -- 4784
	if self.room.key == "outside" then -- 4784
		local c = self.room.cart -- 4786
		local dx = p.x - (self.cartAxle + c.handleOffset) -- 4787
		local dy = p.y - c.baseY -- 4788
		self.focusCart = not calmUsed and not calming and dx * dx + dy * dy < ____exports.CART_REACH * ____exports.CART_REACH -- 4789
	end -- 4789
	if not calmUsed and not calming then -- 4789
		self:stepCart(dt, input) -- 4793
	end -- 4793
	if calmUsed then -- 4793
		self:flashSet("安抚 · 敲两下", 0.8) -- 4798
	elseif not calming and input.interact.pressed and not self.gripping and self.room.key ~= "village" and self.room.key ~= "tower" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "museum" then -- 4798
		if self.knockT > 0 then -- 4798
			self.knocks = self.knocks + 1 -- 4802
		else -- 4802
			self.knocks = 1 -- 4804
		end -- 4804
		self:emit("knock", {count = self.knocks, x = p.x, room = self.room.key}) -- 4806
		self.knockT = 1.2 -- 4807
		if self.knocks >= 2 then -- 4807
			self:flashSet("敲两下", 0.8) -- 4809
			self.knocks = 0 -- 4810
		else -- 4810
			self:flashSet("敲一下", 0.5) -- 4812
		end -- 4812
	elseif self.knockT > 0 then -- 4812
		self.knockT = self.knockT - dt -- 4815
		if self.knockT <= 0 then -- 4815
			self.knocks = 0 -- 4817
		end -- 4817
	end -- 4817
	local i = 0 -- 4822
	do -- 4822
		i = 0 -- 4823
		while i < #self.room.marks do -- 4823
			do -- 4823
				local m = self.room.marks[i + 1] -- 4824
				if m.kind ~= 0 then -- 4824
					goto __continue805 -- 4826
				end -- 4826
				local subjects = {self.partner, self.player} -- 4828
				local k = 0 -- 4829
				do -- 4829
					k = 0 -- 4830
					while k < #subjects do -- 4830
						do -- 4830
							local s = subjects[k + 1] -- 4831
							if not s.alive then -- 4831
								goto __continue808 -- 4833
							end -- 4833
							local dx = s.x - m.x -- 4835
							local dy = s.y - m.y -- 4836
							if dx * dx + dy * dy < 26 * 26 and self.checkpoint ~= m.x then -- 4836
								self.checkpoint = m.x -- 4838
								self.checkpointCartAxle = self.cartAxle -- 4839
								if self.isCampaign then -- 4839
									self:captureCheckpoint(m.x) -- 4842
								end -- 4842
								if self.room.cart.bodyW > 0 then -- 4842
									if self.cartDocked then -- 4842
										self:flashSet("检查点 · 车已落窝", 1) -- 4846
									else -- 4846
										self:flashSet("检查点 · 车还没到位", 1) -- 4848
									end -- 4848
								else -- 4848
									self:flashSet("检查点", 1) -- 4851
								end -- 4851
							end -- 4851
						end -- 4851
						::__continue808:: -- 4851
						k = k + 1 -- 4830
					end -- 4830
				end -- 4830
			end -- 4830
			::__continue805:: -- 4830
			i = i + 1 -- 4823
		end -- 4823
	end -- 4823
	self:checkCarryGate() -- 4857
end -- 4777
function Play.prototype.stepVillage(self, dt, input) -- 4861
	if self.room.key ~= "village" then -- 4861
		return -- 4863
	end -- 4863
	local p = self.player -- 4865
	local bottle = self.room.bottle -- 4866
	local scav = self.room.scavenger -- 4867
	if not self.hasBottle and bottle ~= nil then -- 4867
		local dx = p.x - bottle.x -- 4871
		local dy = p.y + p.h * 0.5 - bottle.y -- 4872
		if dx * dx + dy * dy < 56 * 56 and input.interact.pressed then -- 4872
			self.hasBottle = true -- 4874
			self:flashSet("拾起瓶子", 0.8) -- 4875
		end -- 4875
	end -- 4875
	if self.hasBottle then -- 4875
		if input.bottleCanceled then -- 4875
			self.aimHold = 0 -- 4882
			self.bottleAimX = -1 -- 4883
		elseif input.aim.held then -- 4883
			self.aimHold = self.aimHold + dt -- 4885
			if self.aimHold > 1.2 then -- 4885
				self.aimHold = 1.2 -- 4887
			end -- 4887
			local cached = self:bottleEnd() -- 4890
			self.bottleAimX = cached.x -- 4891
			self.bottleAimY = cached.y -- 4892
		elseif input.aim.released then -- 4892
			if self.aimHold < 0.12 then -- 4892
				self:flashSet("按住 F 瞄一下再松手", 0.9) -- 4896
				self.aimHold = 0 -- 4897
			else -- 4897
				local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY}) or self:bottleEnd() -- 4899
				self:throwBottle(____end.x, ____end.y) -- 4900
				self.aimHold = 0 -- 4901
			end -- 4901
		end -- 4901
	else -- 4901
		self.aimHold = 0 -- 4905
		self.bottleAimX = -1 -- 4906
	end -- 4906
	local fly = self.bottleFly -- 4911
	if fly ~= nil then -- 4911
		fly.t = fly.t + dt -- 4913
		fly.x = fly.x0 + fly.vx * fly.t -- 4914
		fly.y = fly.y0 + fly.vy * fly.t - 0.5 * ____exports.GRAVITY * fly.t * fly.t -- 4915
		local falling = fly.vy - ____exports.GRAVITY * fly.t <= 0 -- 4916
		if fly.t >= BOTTLE_FLY_TIME and falling then -- 4916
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
		self:flashSet("暗渠口 · 蹲下钻过去", 1.4) -- 4953
		self:emit("storyBeat", {beat = "ditch", x = p.x, room = "village"}) -- 4954
	end -- 4954
	local inCulvert = p.x >= self.ox + 560 and p.x <= self.ox + 640 -- 4957
	if self.passed and inCulvert and p.crouch and self.wantRoom == "" then -- 4957
		self:requestRoom("forest", "蹲下钻过暗渠") -- 4959
		self:flashSet("钻进暗渠 · 北塔森林", 1.4) -- 4960
	end -- 4960
end -- 4861
function Play.prototype.bottleEnd(self) -- 4965
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 4966
	local clampedX = math.max( -- 4969
		self.room.minX + 12, -- 4969
		math.min(self.room.maxX - 12, aim.x) -- 4969
	) -- 4969
	local g = self:groundAt(clampedX, aim.y + 240, 3) -- 4970
	return {x = clampedX, y = g} -- 4971
end -- 4965
function Play.prototype.throwBottle(self, tx, ty) -- 4975
	local p = self.player -- 4976
	local dir = tx >= p.x and 1 or -1 -- 4978
	p.facing = dir -- 4979
	local x0 = p.x + dir * 10 -- 4980
	local y0 = p.y + p.h * 0.7 -- 4981
	self.bottleTargetX = tx -- 4982
	self.bottleTargetY = ty -- 4983
	self.bottleSurfaceY = ty -- 4984
	local vx = (tx - x0) / BOTTLE_FLY_TIME -- 4985
	local vy = (ty - y0 + 0.5 * ____exports.GRAVITY * BOTTLE_FLY_TIME * BOTTLE_FLY_TIME) / BOTTLE_FLY_TIME -- 4986
	self.bottleFly = { -- 4987
		x = x0, -- 4987
		y = y0, -- 4987
		x0 = x0, -- 4987
		y0 = y0, -- 4987
		vx = vx, -- 4987
		vy = vy, -- 4987
		t = 0 -- 4987
	} -- 4987
	self.hasBottle = false -- 4988
	self:flashSet("投出", 0.4) -- 4989
	self:emit( -- 4990
		"bottleThrown", -- 4990
		{ -- 4990
			fromX = x0, -- 4991
			fromY = y0, -- 4992
			targetX = tx, -- 4993
			targetY = ty, -- 4994
			flightTicks = math.floor(BOTTLE_FLY_TIME * 60 + 0.5) -- 4995
		} -- 4995
	) -- 4995
end -- 4975
function Play.prototype.bottleSurfaceAt(self, x) -- 5000
	if self.room.softX ~= nil and math.abs(x - self.room.softX) <= 34 then -- 5000
		return "soft" -- 5002
	end -- 5002
	if self.room.basinX ~= nil and math.abs(x - self.room.basinX) <= 24 then -- 5002
		return "iron" -- 5005
	end -- 5005
	return "brick" -- 5007
end -- 5000
function Play.prototype.landBottle(self, fly) -- 5011
	local x = self.bottleTargetX >= 0 and self.bottleTargetX or fly.x -- 5012
	local y = self.bottleSurfaceY >= 0 and self.bottleSurfaceY or fly.y -- 5013
	local s = self.room.scavenger -- 5014
	local surface = self:bottleSurfaceAt(x) -- 5015
	local effRange = s == nil and 0 or (surface == "iron" and s.range * 1.25 or s.range) -- 5016
	local heard = surface ~= "soft" and s ~= nil and math.abs(x - self.scavX) <= effRange -- 5017
	local stallTicks = s == nil and 0 or (surface == "iron" and s.stallTicks + 90 or s.stallTicks) -- 5018
	self.bottleFly = nil -- 5019
	self.bottleTargetX = -1 -- 5020
	self.bottleTargetY = 0 -- 5021
	self.bottleSurfaceY = -1 -- 5022
	self.bottleLandX = x -- 5023
	self.bottleLandY = y -- 5024
	self.bottleLandT = 0.9 -- 5025
	self:emit("bottleLanded", { -- 5026
		x = x, -- 5027
		y = y, -- 5028
		surface = surface, -- 5029
		heard = heard, -- 5030
		resonance = surface == "iron", -- 5031
		stallTicks = heard and stallTicks or 0, -- 5032
		scavState = self.scavState -- 5033
	}) -- 5033
	self:hearBottle(x, surface) -- 5035
end -- 5011
function Play.prototype.hearBottle(self, x, surface) -- 5039
	if surface == nil then -- 5039
		surface = "brick" -- 5039
	end -- 5039
	local s = self.room.scavenger -- 5040
	if s == nil then -- 5040
		return -- 5042
	end -- 5042
	if surface == "soft" then -- 5042
		self:flashSet("落在软土 · 没出声", 0.8) -- 5045
		return -- 5046
	end -- 5046
	local effRange = surface == "iron" and s.range * 1.25 or s.range -- 5048
	if math.abs(x - self.scavX) > effRange then -- 5048
		self:flashSet("落地 · 他没听见", 0.6) -- 5050
		return -- 5051
	end -- 5051
	self.scavState = "turn" -- 5053
	self.scavT = s.hearTicks -- 5054
	self.scavTargetX = surface == "iron" and self.room.basinX ~= nil and self.room.basinX or x -- 5055
	self.scavStallBonus = surface == "iron" and 90 or 0 -- 5056
	self:flashSet(surface == "iron" and "铁盆余振两响 · 他停下来细听" or "砖地一响 · 他转头", 1.1) -- 5057
end -- 5039
function Play.prototype.stepScav(self, dt, s) -- 5061
	if self.scavState == "chase" then -- 5061
		return -- 5064
	end -- 5064
	if self.scavState == "turn" then -- 5064
		self.scavT = self.scavT - 1 -- 5067
		if self.scavT <= 0 then -- 5067
			self.scavState = "walk" -- 5069
		end -- 5069
		return -- 5071
	end -- 5071
	if self.scavState == "walk" then -- 5071
		local d = self.scavTargetX - self.scavX -- 5074
		if math.abs(d) < 4 then -- 5074
			self.scavState = "stall" -- 5076
			self.scavT = s.stallTicks + self.scavStallBonus -- 5077
			self.scavStallBonus = 0 -- 5078
			return -- 5079
		end -- 5079
		self.scavX = self.scavX + (d > 0 and 1 or -1) * s.approachSpeed * dt -- 5081
		return -- 5082
	end -- 5082
	if self.scavState == "stall" then -- 5082
		self.scavT = self.scavT - 1 -- 5085
		if self.scavT <= 0 then -- 5085
			self.scavState = "back" -- 5087
		end -- 5087
		return -- 5089
	end -- 5089
	if self.scavState == "back" then -- 5089
		local home = math.max( -- 5092
			s.x0, -- 5092
			math.min(s.x1, self.scavX) -- 5092
		) -- 5092
		if math.abs(home - self.scavX) < 2 then -- 5092
			self.scavState = "patrol" -- 5094
			return -- 5095
		end -- 5095
		self.scavX = self.scavX + (home > self.scavX and 1 or -1) * s.approachSpeed * dt -- 5097
		return -- 5098
	end -- 5098
	self.scavX = self.scavX + self.scavDir * s.patrolSpeed * dt -- 5100
	if self.scavX >= s.x1 then -- 5100
		self.scavX = s.x1 -- 5102
		self.scavDir = -1 -- 5103
	elseif self.scavX <= s.x0 then -- 5103
		self.scavX = s.x0 -- 5105
		self.scavDir = 1 -- 5106
	end -- 5106
end -- 5061
function Play.prototype.stepCart(self, dt, input) -- 5114
	local p = self.player -- 5115
	local c = self.room.cart -- 5116
	if self.gripping then -- 5116
		if not input.interact.held then -- 5116
			self.gripping = false -- 5120
			self:flashSet("松开车把", 0.4) -- 5121
			return -- 5122
		end -- 5122
	else -- 5122
		if not input.interact.pressed then -- 5122
			return -- 5126
		end -- 5126
		if not self:cartHandleInReach(p) then -- 5126
			return -- 5129
		end -- 5129
		local track = c.depth or 0 -- 5131
		if self:limitDepth(p, track) ~= track then -- 5131
			return -- 5133
		end -- 5133
		p.depth = track -- 5135
		p.depthSpeed = 0 -- 5136
		self.gripping = true -- 5137
		self:flashSet("握住车把", 0.4) -- 5138
		return -- 5139
	end -- 5139
	if self.cartDocked then -- 5139
		return -- 5143
	end -- 5143
	local dir = input.moveX -- 5145
	if dir == 0 then -- 5145
		return -- 5147
	end -- 5147
	local lo = math.min(c.startX, c.endX) -- 5149
	local hi = math.max(c.startX, c.endX) -- 5150
	local next = self.cartAxle + dir * CART_SPEED * dt -- 5151
	if next < lo then -- 5151
		next = lo -- 5153
	end -- 5153
	if next > hi then -- 5153
		next = hi -- 5156
	end -- 5156
	local delta = next - self.cartAxle -- 5158
	if delta == 0 then -- 5158
		return -- 5160
	end -- 5160
	self.cartAxle = next -- 5162
	p.x = p.x + delta -- 5163
	p.facing = dir > 0 and 1 or -1 -- 5164
	self:slideX(p, 0) -- 5165
	if math.abs(p.x - (self.cartAxle + c.handleOffset)) > ____exports.CART_REACH then -- 5165
		self.gripping = false -- 5167
		self:flashSet("跟不上了，脱手", 0.6) -- 5168
		return -- 5169
	end -- 5169
	if math.abs(self.cartAxle - c.endX) < 0.01 then -- 5169
		self.cartDocked = true -- 5172
		self.gripping = false -- 5173
		self:emit("cartDocked", {axle = self.cartAxle, playerX = p.x, room = self.room.key}) -- 5174
		self:flashSet("车轮落窝", 1.2) -- 5175
	elseif math.abs(self.cartAxle - c.startX) < 0.01 then -- 5175
		self:flashSet("车轮回到起点", 0.5) -- 5177
	end -- 5177
end -- 5114
function Play.prototype.requestRoom(self, key, reason) -- 5185
	if self.wantRoom ~= "" then -- 5185
		return -- 5189
	end -- 5189
	self.wantRoom = key -- 5191
	self:emit("roomChange", {from = self.room.key, to = key, reason = reason}) -- 5192
end -- 5185
function Play.prototype.checkCarryGate(self) -- 5199
	if self.room.key == "checkpoint" then -- 5199
		if self.gateOpen and self.player.x >= self.ox + 900 then -- 5199
			self.carryCartAxle = self.cartAxle -- 5202
			self.carryCartDocked = self.cartDocked -- 5203
			self:requestRoom("gate", "检查站出口") -- 5204
			self:flashSet("出检查站 · 城门", 1.2) -- 5205
		end -- 5205
		return -- 5207
	end -- 5207
	if self.room.key == "outside" then -- 5207
		if self.checkpoint >= 380 and self.player.x >= WALL_ROAD_END then -- 5207
			self.carryCartAxle = self.cartAxle -- 5213
			self.carryCartDocked = self.cartDocked -- 5214
			self:requestRoom("village", "墙根走完") -- 5215
			self:flashSet("墙根走完 · 进村口", 1.2) -- 5216
		end -- 5216
	end -- 5216
end -- 5199
function Play.prototype.aimAt(self, wx, wy) -- 5223
	local s = ____exports.worldToScreen(wx, wy, self.cam, self.view) -- 5224
	self.aimX = s.x -- 5225
	self.aimY = s.y -- 5226
end -- 5223
function Play.prototype.shoot(self, a) -- 5229
	if self.isCampaign and self.reloadT > 0 then -- 5229
		self:flashSet("装填中 · 等枪机复位", 0.35) -- 5231
		return -- 5232
	end -- 5232
	local ox = a.x + a.facing * 8 -- 5234
	local muzzleY = a.y + a.h * 0.72 -- 5235
	local oy = muzzleY + a.depth * DEPTH_Y_SCALE -- 5236
	local aim = self.worldMapper ~= nil and self.worldMapper(self.aimX, self.aimY) or ____exports.screenToWorld(self.aimX, self.aimY, self.cam, self.view) -- 5238
	local dx = aim.x - ox -- 5241
	local dy = aim.y - oy -- 5242
	local len = math.sqrt(dx * dx + dy * dy) -- 5243
	if len < 0.001 then -- 5243
		dx = a.facing -- 5245
		dy = 0 -- 5246
	else -- 5246
		dx = dx / len -- 5248
		dy = dy / len -- 5249
	end -- 5249
	if dx ~= 0 then -- 5249
		a.facing = dx > 0 and 1 or -1 -- 5252
	end -- 5252
	local ray = {x = ox, y = oy, dx = dx, dy = dy} -- 5255
	local hitEnemy = self:raycastEnemies(ray) -- 5256
	local tEnemy = hitEnemy.t -- 5257
	local targetDepth = tEnemy > 0.001 and (self.enemies[hitEnemy.index + 1].depth or 0) or a.depth -- 5258
	local dDepth = tEnemy > 0.001 and (targetDepth - a.depth) / tEnemy or 0 -- 5259
	local solid = self:raycastSolid(__TS__ObjectAssign({}, ray, {y = muzzleY, dy = dy - dDepth * DEPTH_Y_SCALE, depth = a.depth, dDepth = dDepth})) -- 5260
	local tWall = solid.t -- 5261
	local rawEffect = self:consumeReloadEffect() -- 5263
	local weaponFx = weaponEffectOf(self.equippedWeapon) -- 5264
	local reloadEffect = rawEffect -- 5265
	local hit = tEnemy >= 0 and (tWall < 0 or tEnemy <= tWall or reloadEffect == "light") -- 5267
	local t = hit and tEnemy or (tWall >= 0 and tWall or 700) -- 5268
	self.trace = { -- 5270
		x0 = ox, -- 5270
		y0 = oy, -- 5270
		x1 = ox + dx * t, -- 5270
		y1 = oy + dy * t, -- 5270
		hit = hit -- 5270
	} -- 5270
	self.traceT = 0.12 -- 5271
	self:applyFireDanger(ox) -- 5272
	local killed = false -- 5273
	if hit then -- 5273
		local i = hitEnemy.index -- 5275
		local e = self.enemies[i + 1] -- 5276
		local impactY = oy + dy * tEnemy -- 5277
		local fromFront = a.x < e.x and dx > 0 or a.x > e.x and dx < 0 -- 5278
		local shieldTop = e.y + (e.depth or 0) * DEPTH_Y_SCALE + 64 -- 5279
		if e.kind == "shield" and (e.shieldHp or 0) > 0 and fromFront and impactY <= shieldTop then -- 5279
			local pushRank = self:talentRank("push_force") -- 5281
			local dmg = reloadEffect == "push" and 2 + pushRank or 1 -- 5282
			e.shieldHp = math.max(0, (e.shieldHp or 0) - dmg) -- 5283
			e.hitT = 0.3 -- 5284
			if reloadEffect == "push" then -- 5284
				local kb = 46 + 24 * pushRank -- 5286
				e.x = math.max( -- 5287
					self.room.minX + 20, -- 5287
					math.min(self.room.maxX - 20, e.x + a.facing * kb) -- 5287
				) -- 5287
				if pushRank > 0 then -- 5287
					self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5289
				end -- 5289
				self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5291
				self:flashSet(e.shieldHp <= 0 and "推退破盾！" or "推退震退持盾手", 0.9) -- 5292
			else -- 5292
				self:flashSet( -- 5294
					(("盾面挡下 · 盾 " .. tostring(e.shieldHp)) .. "/") .. tostring(e.shieldHpMax or 2), -- 5294
					0.8 -- 5294
				) -- 5294
			end -- 5294
			self:emit("shotResolved", { -- 5296
				hit = true, -- 5297
				enemyIndex = i, -- 5297
				enemyX = e.x, -- 5297
				aimX = aim.x, -- 5297
				aimY = aim.y, -- 5297
				impactX = ox + dx * t, -- 5298
				impactY = oy + dy * t, -- 5298
				shield = true -- 5298
			}) -- 5298
			self:beginReload() -- 5300
			return -- 5301
		end -- 5301
		e.alive = false -- 5303
		e.hitT = 0.4 -- 5304
		killed = true -- 5305
		self:flashSet("命中", 0.6) -- 5306
		self:dropFor(e) -- 5307
		local lpRank = self:talentRank("lantern_pierce") -- 5308
		if reloadEffect == "light" and (weaponFx == "light" or lpRank > 0) then -- 5308
			local blindRadius = (weaponFx == "light" and 160 or 110) + 50 * lpRank -- 5310
			self:blindNearby(e, blindRadius, i) -- 5311
		end -- 5311
		if reloadEffect == "push" then -- 5311
			local pushRank = self:talentRank("push_force") -- 5314
			e.x = e.x + a.facing * (46 + 24 * pushRank) -- 5315
			if pushRank > 0 then -- 5315
				self:staggerNearby(e, 140 + 30 * pushRank, 90 + 30 * pushRank, i) -- 5317
			end -- 5317
			self:emit("reloadApplied", {effect = "push", weapon = self.equippedWeapon, enemyX = e.x}) -- 5319
		elseif reloadEffect == "echo" then -- 5319
			local echoRank = self:talentRank("echo_wide") -- 5321
			self:echoToSource(a, (weaponFx == "echo" and 2 or 1) + echoRank, 60 + 30 * echoRank) -- 5322
			self:emit("reloadApplied", {effect = "echo", weapon = self.equippedWeapon, enemyX = e.x}) -- 5323
		elseif reloadEffect == "light" then -- 5323
			self:emit("reloadApplied", {effect = "light", weapon = self.equippedWeapon, enemyX = e.x}) -- 5325
		end -- 5325
	elseif solid.box ~= nil and solid.box.breakable ~= nil then -- 5325
		self:damageProp(solid.box, 1) -- 5328
	else -- 5328
		self:flashSet("打空", 0.35) -- 5330
	end -- 5330
	if self.isCampaign then -- 5330
		self:beginReload() -- 5333
	end -- 5333
	self:emit("shotResolved", { -- 5335
		hit = hit, -- 5336
		enemyIndex = hit and hitEnemy.index or -1, -- 5337
		enemyX = hit and self.enemies[hitEnemy.index + 1].x or -1, -- 5338
		aimX = aim.x, -- 5339
		aimY = aim.y, -- 5340
		impactX = ox + dx * t, -- 5341
		impactY = oy + dy * t -- 5342
	}) -- 5342
end -- 5229
function Play.prototype.staggerNearby(self, center, radius, delayTicks, skipIndex) -- 5347
	local i = 0 -- 5348
	do -- 5348
		i = 0 -- 5349
		while i < #self.enemies do -- 5349
			do -- 5349
				if i == skipIndex then -- 5349
					goto __continue903 -- 5351
				end -- 5351
				local e = self.enemies[i + 1] -- 5353
				if not e.alive or math.abs(e.x - center.x) > radius then -- 5353
					goto __continue903 -- 5355
				end -- 5355
				e.warnT = 0 -- 5357
				e.fireCd = math.max(e.fireCd or 0, delayTicks) -- 5358
				local pushDir = e.x >= center.x and 1 or -1 -- 5359
				e.x = math.max( -- 5360
					self.room.minX + 20, -- 5360
					math.min(self.room.maxX - 20, e.x + pushDir * 22) -- 5360
				) -- 5360
			end -- 5360
			::__continue903:: -- 5360
			i = i + 1 -- 5349
		end -- 5349
	end -- 5349
end -- 5347
function Play.prototype.applyFireDanger(self, shotX) -- 5365
	local ____temp_156 = self.isCampaign and self.run.joined -- 5366
	if ____temp_156 then -- 5366
		local ____opt_151 = self.room.campaign -- 5366
		local ____temp_155 = (____opt_151 and ____opt_151.chapter) == "S" -- 5367
		if not ____temp_155 then -- 5367
			local ____opt_153 = self.room.campaign -- 5367
			____temp_155 = (____opt_153 and ____opt_153.chapter) == "C" -- 5367
		end -- 5367
		____temp_156 = ____temp_155 -- 5366
	end -- 5366
	local isStorySc = ____temp_156 -- 5366
	if self.room.key ~= "checkpoint" and not isStorySc or not self.partner.alive then -- 5366
		return -- 5369
	end -- 5369
	local dangerX = shotX -- 5371
	local best = -1 -- 5372
	local bestD = 1000000000 -- 5373
	local i = 0 -- 5374
	do -- 5374
		i = 0 -- 5375
		while i < #self.enemies do -- 5375
			do -- 5375
				local e = self.enemies[i + 1] -- 5376
				if not e.alive then -- 5376
					goto __continue909 -- 5378
				end -- 5378
				local d = math.abs(e.x - self.partner.x) -- 5380
				if d < bestD then -- 5380
					bestD = d -- 5382
					best = i -- 5383
				end -- 5383
			end -- 5383
			::__continue909:: -- 5383
			i = i + 1 -- 5375
		end -- 5375
	end -- 5375
	if best >= 0 then -- 5375
		dangerX = self.enemies[best + 1].x -- 5387
	end -- 5387
	if isStorySc and math.abs(dangerX - self.partner.x) > 260 then -- 5387
		return -- 5391
	end -- 5391
	local exposed = self:childExposed(dangerX) -- 5393
	local before = self.escort.fear -- 5394
	local dangerId = self.nextDangerId -- 5395
	local after = self.escort:applyDanger(dangerId, exposed, self.partner.x) -- 5396
	self.nextDangerId = self.nextDangerId + 1 -- 5397
	self:emit("fearChanged", {fear = after, max = FEAR_MAX, exposed = exposed, dangerId = dangerId}) -- 5398
	if after > before then -- 5398
		self:flashSet( -- 5400
			(("小满受惊 " .. tostring(after)) .. "/") .. tostring(FEAR_MAX), -- 5400
			1 -- 5400
		) -- 5400
	elseif not exposed then -- 5400
		self:flashSet("枪声没够到她", 0.5) -- 5402
	end -- 5402
end -- 5365
function Play.prototype.childExposed(self, dangerX) -- 5407
	local c = self.partner -- 5408
	if not c.alive then -- 5408
		return false -- 5410
	end -- 5410
	if c.x > self.ox + 240 and c.x < self.ox + 340 and __TS__ArraySome( -- 5410
		self.boxes, -- 5413
		function(____, b) return b.x0 == self.ox + 240 and overlapsDepth(c.depth, b.depth, ACTOR_DEPTH_HALF) end -- 5413
	) then -- 5413
		return false -- 5414
	end -- 5414
	if c.x < self.ox + 380 or c.x > self.ox + 560 then -- 5414
		return false -- 5417
	end -- 5417
	local toDanger = dangerX - c.x -- 5419
	local toPlayer = self.player.x - c.x -- 5420
	if toDanger * toPlayer > 0 and math.abs(toPlayer) < math.abs(toDanger) and inReachDepth(self.player.depth, c.depth) then -- 5420
		return false -- 5423
	end -- 5423
	return true -- 5425
end -- 5407
function Play.prototype.raycastEnemies(self, ray) -- 5429
	local best = -1 -- 5430
	local bestI = -1 -- 5431
	do -- 5431
		local i = 0 -- 5432
		while i < #self.enemies do -- 5432
			do -- 5432
				local e = self.enemies[i + 1] -- 5433
				if not e.alive then -- 5433
					goto __continue924 -- 5435
				end -- 5435
				local y = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 5437
				local t = hitBox(ray, {x0 = e.x - e.w / 2, x1 = e.x + e.w / 2, y0 = y, y1 = y + e.h}) -- 5438
				if t >= 0 and (best < 0 or t < best) then -- 5438
					best = t -- 5440
					bestI = i -- 5441
				end -- 5441
			end -- 5441
			::__continue924:: -- 5441
			i = i + 1 -- 5432
		end -- 5432
	end -- 5432
	return {t = best, index = bestI} -- 5444
end -- 5429
function Play.prototype.raycastWorld(self, ray) -- 5447
	return self:raycastSolid(ray).t -- 5448
end -- 5447
function Play.prototype.raycastSolid(self, ray) -- 5452
	local best = -1 -- 5453
	local bestBox = nil -- 5454
	for ____, box in ipairs(self.boxes) do -- 5455
		do -- 5455
			if box.broken == true or box.hidden == true then -- 5455
				goto __continue929 -- 5457
			end -- 5457
			local t = hitBox(ray, box) -- 5462
			if t > 2 and (best < 0 or t < best) then -- 5462
				best = t -- 5465
				bestBox = box -- 5466
			end -- 5466
		end -- 5466
		::__continue929:: -- 5466
	end -- 5466
	if ray.dy < 0 then -- 5466
		local t = -ray.y / ray.dy -- 5470
		if t >= 0 and (best < 0 or t < best) then -- 5470
			best = t -- 5472
			bestBox = nil -- 5473
		end -- 5473
	end -- 5473
	return {t = best, box = bestBox} -- 5476
end -- 5452
function Play.prototype.dropFor(self, e) -- 5480
	if not self.isCampaign or e.drop == nil or e.drop == "none" then -- 5480
		return -- 5482
	end -- 5482
	if e.drop == "shield" and (e.shieldHp or 0) <= 0 then -- 5482
		return -- 5485
	end -- 5485
	local label = e.drop == "shield" and "残盾" or (e.drop == "wedge" and "木楔" or (e.drop == "ammo" and "备用弹包" or e.drop)) -- 5487
	local ____self_pickups_157 = self.pickups -- 5487
	____self_pickups_157[#____self_pickups_157 + 1] = { -- 5488
		id = (self.room.key .. "_drop_") .. tostring(e.squad or 0), -- 5489
		kind = e.drop, -- 5489
		x = e.x, -- 5489
		y = e.y, -- 5489
		depth = e.depth, -- 5490
		label = label .. " ×1" -- 5490
	} -- 5490
	self:log("掉落 " .. label) -- 5492
end -- 5480
function Play.prototype.damageProp(self, b, amount) -- 5496
	if b.breakable == nil or b.broken == true then -- 5496
		return -- 5498
	end -- 5498
	local ____b_breakable_158, ____hp_159 = b.breakable, "hp" -- 5498
	____b_breakable_158[____hp_159] = ____b_breakable_158[____hp_159] - amount -- 5500
	if b.breakable.hp > 0 then -- 5500
		self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡裂开 · 再一下" or "围挡松了 · 再一下", 0.9) -- 5502
		self:emit("propBroken", {id = b.id or "", phase = "crack", hp = b.breakable.hp, x = b.x0}) -- 5503
		return -- 5504
	end -- 5504
	b.broken = true -- 5506
	for ____, other in ipairs(self.boxes) do -- 5507
		if other.id ~= nil and other.id == b.id then -- 5507
			other.broken = true -- 5509
		end -- 5509
	end -- 5509
	self.run.props[b.id or ""] = {broken = true, hp = 0, wedge = false} -- 5512
	self:flashSet(b.breakable.kind == "thin_wood" and "薄木挡碎了 · 通路打开" or "空筐散了 · 短口打开", 1.2) -- 5513
	self:log((("破坏 " .. (b.id or "")) .. " ") .. b.breakable.kind) -- 5514
	self:emit("propBroken", {id = b.id or "", phase = "broken", hp = 0, x = b.x0}) -- 5515
end -- 5496
function Play.prototype.slideDepth(self, a, distance) -- 5519
	a.depth = self:limitDepth(a, a.depth + distance) -- 5520
end -- 5519
function Play.prototype.limitDepth(self, a, target) -- 5523
	return self:depthClamp( -- 5524
		a.x, -- 5524
		a.y, -- 5524
		a.h, -- 5524
		a.w, -- 5524
		a.depth, -- 5524
		target -- 5524
	) -- 5524
end -- 5523
function Play.prototype.depthClamp(self, x, y, h, w, current, target) -- 5528
	local road = self.room.depth -- 5529
	if road == nil or target == current then -- 5529
		return current -- 5531
	end -- 5531
	local next = math.max( -- 5533
		road.min, -- 5533
		math.min(road.max, target) -- 5533
	) -- 5533
	local half = w / 2 -- 5534
	for ____, b in ipairs(self.boxes) do -- 5535
		do -- 5535
			local footprint = b.depth -- 5536
			if footprint == nil or b.passable == true or b.broken == true or b.hidden == true or b.soft == true or x + half <= b.x0 or x - half >= b.x1 or y + h <= b.y0 + 0.001 or y >= b.y1 - 0.001 then -- 5536
				goto __continue948 -- 5541
			end -- 5541
			local front = footprint.min - ACTOR_DEPTH_HALF -- 5543
			local back = footprint.max + ACTOR_DEPTH_HALF -- 5544
			if current <= front and next > front then -- 5544
				next = front -- 5546
			elseif current >= back and next < back then -- 5546
				next = back -- 5548
			end -- 5548
		end -- 5548
		::__continue948:: -- 5548
	end -- 5548
	return next -- 5551
end -- 5528
function Play.prototype.pathClear(self, x, y, h, w, depth, fromX, toX) -- 5555
	local half = w / 2 -- 5556
	local minX = math.min(fromX, toX) - half -- 5557
	local maxX = math.max(fromX, toX) + half -- 5558
	for ____, b in ipairs(self.boxes) do -- 5559
		do -- 5559
			if b.broken == true or b.hidden == true or b.soft == true or b.passable == true then -- 5559
				goto __continue954 -- 5561
			end -- 5561
			if not overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5561
				goto __continue954 -- 5564
			end -- 5564
			if y + h <= b.y0 + 0.001 or y >= b.y1 - 0.001 then -- 5564
				goto __continue954 -- 5567
			end -- 5567
			if maxX > b.x0 and minX < b.x1 then -- 5567
				return false -- 5570
			end -- 5570
		end -- 5570
		::__continue954:: -- 5570
	end -- 5570
	local arch = self.room.arch -- 5573
	if arch.h > 0 and y < arch.y + arch.h - 0.001 and y + h > arch.y + arch.h + 0.001 and maxX > arch.x0 and minX < arch.x1 then -- 5573
		return false -- 5576
	end -- 5576
	local latch = self:cartLatchBounds() -- 5578
	if latch ~= nil and y < latch.y + latch.height - 0.001 and maxX > latch.x and minX < latch.x + latch.width then -- 5578
		return false -- 5581
	end -- 5581
	return true -- 5583
end -- 5555
function Play.prototype.pathBudget(self, x, y, h, w, depth, dir, limit) -- 5590
	local half = w / 2 -- 5591
	local edge = x + dir * half -- 5592
	local budget = math.max(0, limit) -- 5593
	local function consider(x0, x1) -- 5594
		if dir > 0 and x0 >= edge - 0.5 then -- 5594
			budget = math.min(budget, x0 - half - x) -- 5596
		elseif dir < 0 and x1 <= edge + 0.5 then -- 5596
			budget = math.min(budget, x - (x1 + half)) -- 5598
		end -- 5598
	end -- 5594
	for ____, b in ipairs(self.boxes) do -- 5601
		do -- 5601
			if b.broken == true or b.hidden == true or b.soft == true or b.passable == true then -- 5601
				goto __continue966 -- 5603
			end -- 5603
			if not overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5603
				goto __continue966 -- 5606
			end -- 5606
			if y + h <= b.y0 + 0.001 or y >= b.y1 - 0.001 then -- 5606
				goto __continue966 -- 5609
			end -- 5609
			consider(b.x0, b.x1) -- 5611
		end -- 5611
		::__continue966:: -- 5611
	end -- 5611
	local arch = self.room.arch -- 5613
	if arch.h > 0 and y < arch.y + arch.h - 0.001 and y + h > arch.y + arch.h + 0.001 then -- 5613
		consider(arch.x0, arch.x1) -- 5615
	end -- 5615
	local latch = self:cartLatchBounds() -- 5617
	if latch ~= nil and y < latch.y + latch.height - 0.001 then -- 5617
		consider(latch.x, latch.x + latch.width) -- 5619
	end -- 5619
	return math.max(0, budget) -- 5621
end -- 5590
function Play.prototype.detourLane(self, x, y, h, w, depth, dir, targetDepth, probe) -- 5625
	local road = self.room.depth -- 5627
	if road == nil then -- 5627
		return nil -- 5629
	end -- 5629
	local candidates = { -- 5631
		0, -- 5631
		32, -- 5631
		-32, -- 5631
		16, -- 5631
		-16, -- 5631
		depth -- 5631
	} -- 5631
	local best -- 5632
	local bestScore = 1000000000 -- 5633
	for ____, lane in ipairs(candidates) do -- 5634
		do -- 5634
			local target = math.max( -- 5635
				road.min, -- 5635
				math.min(road.max, lane) -- 5635
			) -- 5635
			if math.abs(target - depth) < 1 then -- 5635
				goto __continue975 -- 5637
			end -- 5637
			if not self:pathClear( -- 5637
				x, -- 5639
				y, -- 5639
				h, -- 5639
				w, -- 5639
				target, -- 5639
				x - 2, -- 5639
				x + dir * probe + dir * 8 -- 5639
			) then -- 5639
				goto __continue975 -- 5640
			end -- 5640
			local score = math.abs(target - targetDepth) + math.abs(target - depth) * 0.4 -- 5642
			if score < bestScore then -- 5642
				bestScore = score -- 5644
				best = target -- 5645
			end -- 5645
		end -- 5645
		::__continue975:: -- 5645
	end -- 5645
	return best -- 5648
end -- 5625
function Play.prototype.slideEnemyDepth(self, e, distance) -- 5651
	local current = e.depth or 0 -- 5652
	e.depth = self:depthClamp( -- 5653
		e.x, -- 5653
		e.y, -- 5653
		e.h, -- 5653
		e.w, -- 5653
		current, -- 5653
		current + distance -- 5653
	) -- 5653
end -- 5651
function Play.prototype.cartLatchBounds(self) -- 5657
	if self.room.key ~= "outside" or self.cartDocked then -- 5657
		return nil -- 5658
	end -- 5658
	local arch = self.room.arch -- 5659
	local halfWidth = self.room.cart.bodyW / 2 -- 5660
	local left = math.max(arch.x0, self.cartAxle - halfWidth) -- 5661
	local right = math.min(arch.x1, self.cartAxle + halfWidth) -- 5662
	return right > left and Rect(left, arch.y, right - left, arch.h) or nil -- 5663
end -- 5657
function Play.prototype.slideX(self, a, dx) -- 5667
	local nx = a.x + dx -- 5668
	local half = a.w / 2 -- 5669
	local room = self.room -- 5670
	nx = math.max( -- 5671
		room.minX + half, -- 5671
		math.min(room.maxX - half, nx) -- 5671
	) -- 5671
	local i = 0 -- 5672
	do -- 5672
		i = 0 -- 5673
		while i < #self.boxes do -- 5673
			do -- 5673
				local b = self.boxes[i + 1] -- 5674
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5674
					goto __continue985 -- 5676
				end -- 5676
				if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5676
					goto __continue985 -- 5679
				end -- 5679
				if a.y + a.h <= b.y0 + 0.001 or a.y >= b.y1 - 0.001 then -- 5679
					goto __continue985 -- 5682
				end -- 5682
				if nx + half > b.x0 and nx - half < b.x1 then -- 5682
					if a.x <= b.x0 then -- 5682
						nx = b.x0 - half -- 5686
					elseif a.x >= b.x1 then -- 5686
						nx = b.x1 + half -- 5688
					else -- 5688
						nx = a.x -- 5690
					end -- 5690
				end -- 5690
			end -- 5690
			::__continue985:: -- 5690
			i = i + 1 -- 5673
		end -- 5673
	end -- 5673
	local latch = self:cartLatchBounds() -- 5694
	if latch ~= nil and a.y < latch.y + latch.height - 0.001 and nx + half > latch.x and nx - half < latch.x + latch.width then -- 5694
		if a.x <= latch.x then -- 5694
			nx = latch.x - half -- 5698
		elseif a.x >= latch.x + latch.width then -- 5698
			nx = latch.x + latch.width + half -- 5700
		else -- 5700
			nx = a.x -- 5702
		end -- 5702
	end -- 5702
	local arch = room.arch -- 5709
	if arch.h > 0 and a.y < arch.y + arch.h - 0.001 and a.y + a.h > arch.y + arch.h + 0.001 then -- 5709
		local insideNow = a.x > arch.x0 and a.x < arch.x1 -- 5711
		if not insideNow and nx + half > arch.x0 and nx - half < arch.x1 then -- 5711
			if a.x <= arch.x0 then -- 5711
				nx = arch.x0 - half -- 5714
			elseif a.x >= arch.x1 then -- 5714
				nx = arch.x1 + half -- 5716
			end -- 5716
		end -- 5716
	end -- 5716
	a.x = nx -- 5720
end -- 5667
function Play.prototype.fallY(self, a, dt) -- 5724
	a.vy = a.vy - ____exports.GRAVITY * dt -- 5725
	if a.vy < -900 then -- 5725
		a.vy = -900 -- 5727
	end -- 5727
	local ny = a.y + a.vy * dt -- 5729
	local half = a.w / 2 -- 5730
	if a.vy <= 0 then -- 5730
		local reach = a.onGround and not a.crouch and STEP_UP or 0 -- 5733
		local ground = self:groundAt(a.x, a.y + 0.5 + reach, half, a.depth) -- 5734
		if ny <= ground then -- 5734
			ny = ground -- 5736
			a.vy = 0 -- 5737
			a.onGround = true -- 5738
		else -- 5738
			a.onGround = false -- 5740
		end -- 5740
	else -- 5740
		a.onGround = false -- 5743
		local i = 0 -- 5744
		do -- 5744
			i = 0 -- 5745
			while i < #self.boxes do -- 5745
				do -- 5745
					local b = self.boxes[i + 1] -- 5746
					if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 5746
						goto __continue1008 -- 5748
					end -- 5748
					if not overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 5748
						goto __continue1008 -- 5751
					end -- 5751
					if a.x + half <= b.x0 or a.x - half >= b.x1 then -- 5751
						goto __continue1008 -- 5754
					end -- 5754
					if b.y0 >= a.y + a.h - 0.5 and ny + a.h > b.y0 then -- 5754
						ny = b.y0 - a.h -- 5757
						a.vy = 0 -- 5758
					end -- 5758
				end -- 5758
				::__continue1008:: -- 5758
				i = i + 1 -- 5745
			end -- 5745
		end -- 5745
	end -- 5745
	a.y = ny -- 5762
end -- 5724
function Play.prototype.groundAt(self, x, ceiling, half, depth) -- 5766
	if depth == nil then -- 5766
		depth = 0 -- 5766
	end -- 5766
	local g = -9999 -- 5767
	local i = 0 -- 5768
	do -- 5768
		i = 0 -- 5769
		while i < #self.floors do -- 5769
			local f = self.floors[i + 1] -- 5770
			if x + half > f.x0 and x - half < f.x1 and f.y1 <= ceiling and f.y1 > g then -- 5770
				g = f.y1 -- 5772
			end -- 5772
			i = i + 1 -- 5769
		end -- 5769
	end -- 5769
	do -- 5769
		i = 0 -- 5775
		while i < #self.boxes do -- 5775
			do -- 5775
				local b = self.boxes[i + 1] -- 5776
				if b.broken == true or b.hidden == true or b.soft == true then -- 5776
					goto __continue1018 -- 5778
				end -- 5778
				if x + half > b.x0 and x - half < b.x1 and b.y1 <= ceiling and b.y1 > g and overlapsDepth(depth, b.depth, ACTOR_DEPTH_HALF) then -- 5778
					g = b.y1 -- 5782
				end -- 5782
			end -- 5782
			::__continue1018:: -- 5782
			i = i + 1 -- 5775
		end -- 5775
	end -- 5775
	return g -- 5785
end -- 5766
function Play.prototype.updateCamera(self, dt) -- 5788
	local p = self.player -- 5789
	local tx = p.x + p.facing * 30 -- 5790
	local ty = p.y + CAM_LOOK_UP -- 5791
	local k = math.min(1, CAM_FOLLOW * dt) -- 5792
	self.cam.x = self.cam.x + (tx - self.cam.x) * k -- 5793
	self.cam.y = self.cam.y + (ty - self.cam.y) * k -- 5794
end -- 5788
function Play.prototype.clampCamera(self, w, h) -- 5798
	local room = self.room -- 5799
	local halfW = ____exports.LOGIC_W * ____exports.UNITS_PER_PX / 2 -- 5800
	local spanX = room.maxX - room.minX -- 5801
	if spanX <= halfW * 2 then -- 5801
		self.cam.x = (room.minX + room.maxX) / 2 -- 5803
	else -- 5803
		self.cam.x = math.max( -- 5805
			room.minX + halfW, -- 5805
			math.min(room.maxX - halfW, self.cam.x) -- 5805
		) -- 5805
	end -- 5805
	local camY = (____exports.LOGIC_H / 2 - GROUND_PX) * ____exports.UNITS_PER_PX -- 5808
	local spanY = room.height -- 5809
	local halfH = ____exports.LOGIC_H * ____exports.UNITS_PER_PX / 2 -- 5810
	if spanY <= halfH * 2 then -- 5810
		self.cam.y = camY -- 5812
	else -- 5812
		self.cam.y = math.max( -- 5814
			camY, -- 5814
			math.min(camY + (spanY - halfH * 2), self.cam.y) -- 5814
		) -- 5814
	end -- 5814
end -- 5798
function Play.prototype.flashSet(self, text, t) -- 5818
	self.flash = text -- 5819
	self.flashT = t -- 5820
end -- 5818
function Play.prototype.statusText(self) -- 5824
	local p = self.player -- 5825
	local parts = {} -- 5826
	local who = self.childMode and "小满" or "周戍" -- 5827
	parts[#parts + 1] = (((who .. " x=") .. tostring(math.floor(p.x + 0.5))) .. " y=") .. tostring(math.floor(p.y + 0.5)) -- 5828
	if self.room.key == "prologue" then -- 5828
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5831
		if self.phase == "prologue-wake" then -- 5831
			parts[#parts + 1] = (("叫醒 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_WAKE_TICKS) -- 5833
		elseif self.phase == "prologue-shadow" then -- 5833
			parts[#parts + 1] = (("墙影 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_SHADOW_TICKS) -- 5835
		elseif self.phase == "prologue-escape" then -- 5835
			parts[#parts + 1] = ("逃柜 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. "s" -- 5837
		elseif self.phase == "prologue-hide" then -- 5837
			parts[#parts + 1] = (("入柜 " .. tostring(self.introTick)) .. "/") .. tostring(____exports.PROLOGUE_HIDE_TICKS) -- 5839
		elseif self.phase == "prologue-wait" then -- 5839
			parts[#parts + 1] = "待递 " .. tostring(math.floor(math.abs(p.x - self.partner.x) + 0.5)) -- 5841
		elseif self.phase == "prologue-give" then -- 5841
			parts[#parts + 1] = (("递物 " .. tostring(self.phaseTick)) .. "/") .. tostring(____exports.PROLOGUE_GIVE_TICKS) -- 5843
		else -- 5843
			parts[#parts + 1] = "跟随" -- 5845
		end -- 5845
		if self.paused then -- 5845
			parts[#parts + 1] = "已暂停" -- 5848
		end -- 5848
		return table.concat(parts, " · ") -- 5850
	end -- 5850
	if self.room.key == "street" then -- 5850
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5853
		parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5854
		if self.paused then -- 5854
			parts[#parts + 1] = "已暂停" -- 5856
		end -- 5856
		return table.concat(parts, " · ") -- 5858
	end -- 5858
	if self.room.key == "gate" then -- 5858
		local ____temp_160 -- 5861
		if self.room.story == nil then -- 5861
			____temp_160 = nil -- 5861
		else -- 5861
			____temp_160 = self.room.story.gate -- 5861
		end -- 5861
		local g = ____temp_160 -- 5861
		if g ~= nil then -- 5861
			parts[#parts + 1] = self:gateLabel() -- 5863
			parts[#parts + 1] = ((((("守点 " .. tostring(self.gateTick)) .. "/") .. tostring(g.holdTicks)) .. " · 剩 ") .. tostring(math.max( -- 5864
				0, -- 5865
				math.ceil((g.holdTicks - self.gateTick) / 60) -- 5865
			))) .. " 秒" -- 5865
			parts[#parts + 1] = "小满 " .. tostring(math.floor(self.partner.x + 0.5)) -- 5866
			parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5867
			parts[#parts + 1] = (("血 " .. tostring(math.max(0, self.hp))) .. "/") .. tostring(self.maxHp) -- 5868
			parts[#parts + 1] = self.coverHug and "掩体 已贴住" or (self.coverNear and "掩体 可贴·按 Shift" or "掩体 无") -- 5869
			if self.gateFailCount > 0 then -- 5869
				parts[#parts + 1] = "倒 " .. tostring(self.gateFailCount) -- 5871
			end -- 5871
			if self.flash ~= "" then -- 5871
				parts[#parts + 1] = self.flash -- 5874
			end -- 5874
		end -- 5874
		if self.paused then -- 5874
			parts[#parts + 1] = "已暂停" -- 5878
		end -- 5878
		return table.concat(parts, " · ") -- 5880
	end -- 5880
	if self.room.key == "forest" then -- 5880
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5883
		parts[#parts + 1] = (("狗 " .. self:dogLabel()) .. " @") .. tostring(math.floor(self.dogX + 0.5)) -- 5884
		parts[#parts + 1] = "距 " .. tostring(math.floor(math.abs(p.x - self.dogX) + 0.5)) -- 5885
		if self.caughtT > 0 then -- 5885
			parts[#parts + 1] = "复位中" -- 5887
		end -- 5887
		if self.paused then -- 5887
			parts[#parts + 1] = "已暂停" -- 5890
		end -- 5890
		return table.concat(parts, " · ") -- 5892
	end -- 5892
	if self.room.key == "tower" then -- 5892
		if self.phase == "tower-wait" then -- 5892
			parts[#parts + 1] = "门前 " .. tostring(math.floor(math.abs(p.x - self:doorXOf()) + 0.5)) -- 5896
		elseif self.phase == "tower-knock" then -- 5896
			parts[#parts + 1] = ("敲 " .. tostring(self.phaseTick)) .. " 拍" -- 5898
		elseif self.phase == "tower-enter" then -- 5898
			parts[#parts + 1] = "跨门槛 " .. tostring(math.floor(p.x - (self.ox + TOWER_THRESHOLD_X) + 0.5)) -- 5900
		elseif self.phase == "tower-desk" then -- 5900
			parts[#parts + 1] = (("交物 " .. tostring(self.deskHold)) .. "/") .. tostring(TOWER_HANDOVER_TICKS) -- 5902
		elseif self.phase == "tower-given" then -- 5902
			parts[#parts + 1] = "递交 " .. tostring(self.phaseTick) -- 5904
		else -- 5904
			parts[#parts + 1] = "片尾" -- 5906
		end -- 5906
		if self.paused then -- 5906
			parts[#parts + 1] = "已暂停" -- 5909
		end -- 5909
		return table.concat(parts, " · ") -- 5911
	end -- 5911
	if self.room.key == "village" then -- 5911
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5914
		if self.hasBottle then -- 5914
			parts[#parts + 1] = "有瓶" -- 5916
		elseif self.bottleFly ~= nil then -- 5916
			parts[#parts + 1] = "瓶在飞" -- 5918
		else -- 5918
			parts[#parts + 1] = "空手" -- 5920
		end -- 5920
		parts[#parts + 1] = (("拾荒者 " .. self:scavLabel()) .. " @") .. tostring(math.floor(self.scavX + 0.5)) -- 5922
		if self.scavChase then -- 5922
			parts[#parts + 1] = "追 " .. tostring(self.scavSee) -- 5924
		end -- 5924
		if self.passed then -- 5924
			parts[#parts + 1] = "已过通行线" -- 5927
		end -- 5927
		if self.paused then -- 5927
			parts[#parts + 1] = "已暂停" -- 5930
		end -- 5930
		return table.concat(parts, " · ") -- 5932
	end -- 5932
	local isChild = self.childMode -- 5935
	if isChild then -- 5935
		parts[#parts + 1] = p.crouch and "蹲" or "站" -- 5937
		parts[#parts + 1] = "高 " .. tostring(math.floor(p.h + 0.5)) -- 5938
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5939
	else -- 5939
		parts[#parts + 1] = p.covered and "贴掩体" or "无掩体" -- 5941
		if p.rollT > 0 then -- 5941
			parts[#parts + 1] = "翻滚中" -- 5943
		end -- 5943
		parts[#parts + 1] = (("敌 " .. tostring(self:aliveEnemies())) .. "/") .. tostring(#self.enemies) -- 5945
		parts[#parts + 1] = "车轴 " .. tostring(math.floor(self.cartAxle + 0.5)) -- 5946
		parts[#parts + 1] = self.gateOpen and "出口开" or "出口关" -- 5947
		parts[#parts + 1] = (("恐惧 " .. tostring(self.escort.fear)) .. "/") .. tostring(FEAR_MAX) -- 5948
	end -- 5948
	if self.checkpoint >= 0 then -- 5948
		parts[#parts + 1] = "检查点 " .. tostring(math.floor(self.checkpoint + 0.5)) -- 5951
	end -- 5951
	if self.paused then -- 5951
		parts[#parts + 1] = "已暂停" -- 5954
	end -- 5954
	return table.concat(parts, " · ") -- 5956
end -- 5824
function Play.prototype.aliveEnemies(self) -- 5960
	local n = 0 -- 5961
	local i = 0 -- 5962
	do -- 5962
		i = 0 -- 5963
		while i < #self.enemies do -- 5963
			if self.enemies[i + 1].alive then -- 5963
				n = n + 1 -- 5965
			end -- 5965
			i = i + 1 -- 5963
		end -- 5963
	end -- 5963
	return n -- 5968
end -- 5960
function Play.prototype.threatened(self) -- 5973
	do -- 5973
		local i = 0 -- 5974
		while i < #self.enemies do -- 5974
			local e = self.enemies[i + 1] -- 5975
			if e.alive and e.warnT > 0 then -- 5975
				return true -- 5977
			end -- 5977
			i = i + 1 -- 5974
		end -- 5974
	end -- 5974
	return false -- 5980
end -- 5973
function Play.prototype.gateSecondsLeft(self) -- 5983
	local ____temp_161 -- 5984
	if self.room.story == nil then -- 5984
		____temp_161 = nil -- 5984
	else -- 5984
		____temp_161 = self.room.story.gate -- 5984
	end -- 5984
	local g = ____temp_161 -- 5984
	if g == nil then -- 5984
		return 0 -- 5986
	end -- 5986
	return math.max( -- 5988
		0, -- 5988
		math.ceil((g.holdTicks - self.gateTick) / 60) -- 5988
	) -- 5988
end -- 5983
function Play.prototype.gateLabel(self) -- 5991
	if self.phase == "gate-idle" then -- 5991
		return "待就位" -- 5993
	end -- 5993
	if self.phase == "gate-hold" then -- 5993
		return "守点中" -- 5996
	end -- 5996
	if self.phase == "gate-send" then -- 5996
		return "送别" -- 5999
	end -- 5999
	if self.phase == "gate-farewell" then -- 5999
		return "嘱咐 " .. tostring(self.phaseTick) -- 6002
	end -- 6002
	if self.phase == "gate-count" then -- 6002
		return "数数 " .. tostring(self.countTick) -- 6005
	end -- 6005
	return "她走" -- 6007
end -- 5991
function Play.prototype.dogLabel(self) -- 6011
	if self.dogState == "ear" then -- 6011
		return "转耳" -- 6013
	end -- 6013
	if self.dogState == "chase" then -- 6013
		return "追" -- 6016
	end -- 6016
	if self.dogState == "sniff" then -- 6016
		return "停" -- 6019
	end -- 6019
	if self.dogState == "back" then -- 6019
		return "回线" -- 6022
	end -- 6022
	return "巡逻" -- 6024
end -- 6011
function Play.prototype.doorXOf(self) -- 6027
	local ____temp_162 -- 6028
	if self.room.story == nil then -- 6028
		____temp_162 = nil -- 6028
	else -- 6028
		____temp_162 = self.room.story.tower -- 6028
	end -- 6028
	local t = ____temp_162 -- 6028
	return t == nil and 0 or t.doorX -- 6029
end -- 6027
function Play.prototype.scavLabel(self) -- 6033
	if self.scavState == "chase" then -- 6033
		return "追" -- 6035
	end -- 6035
	if self.scavState == "turn" then -- 6035
		return "转头" -- 6038
	end -- 6038
	if self.scavState == "walk" then -- 6038
		return "赶来" -- 6041
	end -- 6041
	if self.scavState == "stall" then -- 6041
		return "停住" -- 6044
	end -- 6044
	if self.scavState == "back" then -- 6044
		return "回位" -- 6047
	end -- 6047
	return "巡逻" -- 6049
end -- 6033
function Play.prototype.hintText(self) -- 6053
	if self.paused then -- 6053
		return "Esc 继续 · R 重置" -- 6055
	end -- 6055
	if self.room.key == "gate" and self.phase == "gate-hold" and not self.paused then -- 6055
		if self:threatened() then -- 6055
			return "敌兵举枪（红线）· 贴住街垒 520 按 Shift，或 F 打掉他" -- 6061
		end -- 6061
		if self.coverHug then -- 6061
			return ("掩体中 · F 射击 · 守点剩 " .. tostring(self:gateSecondsLeft())) .. " 秒" -- 6064
		end -- 6064
		if self.coverNear then -- 6064
			return "贴住了，按住 Shift 才挡枪 · F 射击" -- 6067
		end -- 6067
		return "到街垒左侧 505 贴住（空地挡不住）· F 射击 · 守满 45 秒" -- 6069
	end -- 6069
	if self.flash ~= "" then -- 6069
		return self.flash -- 6072
	end -- 6072
	if self.room.key == "prologue" then -- 6072
		if self.phase == "prologue-wake" then -- 6072
			return "父亲在门外唤 · 小满睁眼" -- 6076
		end -- 6076
		if self.phase == "prologue-shadow" then -- 6076
			return "墙上两道人影 · 碗滚到脚边" -- 6079
		end -- 6079
		if self.phase == "prologue-escape" then -- 6079
			return ("按 ↑ 贴里道、再按 D 跑向倒柜 · 剩 " .. __TS__NumberToFixed(self.escapeRemaining, 1)) .. " 秒" -- 6082
		end -- 6082
		if self.phase == "prologue-hide" then -- 6082
			return "柜门合上 · 屏住呼吸" -- 6085
		end -- 6085
		if self.phase == "prologue-wait" then -- 6085
			local near = math.abs(self.player.x - self.partner.x) <= 46 -- 6088
			return near and "点 E 递出针套 · 纸条一起塞进去" or "走到倒柜后的小满身边（x≈214）再点 E" -- 6089
		end -- 6089
		if self.phase == "prologue-give" then -- 6089
			return ((("递物 " .. tostring(self.phaseTick)) .. " / ") .. tostring(____exports.PROLOGUE_GIVE_TICKS)) .. " 拍 · 站着别动" -- 6092
		end -- 6092
		return "她跟着你了 · 两人一起走到门口 680" -- 6094
	end -- 6094
	if self.room.key == "street" then -- 6094
		if self:aliveEnemies() > 0 then -- 6094
			return "左键点射清街心敌兵 · A / D 走，空格贴柜台翻上去" -- 6098
		end -- 6098
		return "清完了 · 两人一起走到右边检查站入口 900" -- 6100
	end -- 6100
	if self.room.key == "gate" then -- 6100
		local ____temp_163 -- 6103
		if self.room.story == nil then -- 6103
			____temp_163 = nil -- 6103
		else -- 6103
			____temp_163 = self.room.story.gate -- 6103
		end -- 6103
		local g = ____temp_163 -- 6103
		if g ~= nil then -- 6103
			if self.phase == "gate-idle" then -- 6103
				if self.gateNeedConfirm then -- 6103
					return "回到绞盘 118 按 E 重新就位 · 这一轮从 0 秒重算" -- 6107
				end -- 6107
				return "小满到门洞 960、周戍贴住绞盘 118，两人就位才开始守点" -- 6109
			end -- 6109
			if self.phase == "gate-hold" then -- 6109
				if self.coveredFlash > 0 then -- 6109
					return "掩体挡下了这一枪 · 别露头" -- 6113
				end -- 6113
				return "红灯是预警 · 贴住街垒/柜台再按 Shift 才挡枪 · F 射击 · 守满去门边 860 按 E" -- 6115
			end -- 6115
			if self.phase == "gate-send" then -- 6115
				return "去门边 860 按 E 送别 · 她已经站在门口" -- 6118
			end -- 6118
			if self.phase == "gate-farewell" then -- 6118
				return "城门送别 · 嘱咐她慢慢数到二十" -- 6121
			end -- 6121
			if self.phase == "gate-count" then -- 6121
				if self.countTick >= ____exports.GATE_COUNT_END then -- 6121
					return self.countPrevMove > 0 and "先松开方向键，再按 D" or "按 D · 让她迈出第一步" -- 6125
				end -- 6125
				return ("数到二十 " .. tostring(self.countTick)) .. " / 1440 拍 · 门正在关" -- 6127
			end -- 6127
			return "她自己走 · 跟着出城门 1120" -- 6129
		end -- 6129
	end -- 6129
	if self.room.key == "forest" then -- 6129
		if self.dogState == "chase" then -- 6129
			return "狗在追 · 蹲下或拉开距离，等它停下" -- 6134
		end -- 6134
		if self.dogState == "ear" then -- 6134
			return "狗转耳朵了 · 停下或蹲下别出声" -- 6137
		end -- 6137
		return "草后等、Shift 慢走、Ctrl 蹲 · 林缘 1450 走到灯下" -- 6139
	end -- 6139
	if self.room.key == "tower" then -- 6139
		if self.phase == "tower-wait" then -- 6139
			return "走到门前 445 点一次 E 敲两下" -- 6143
		end -- 6143
		if self.phase == "tower-knock" then -- 6143
			return "敲两下 · 等门开" -- 6146
		end -- 6146
		if self.phase == "tower-given" then -- 6146
			return "递交针套和纸条 · 看登记簿最后一行" -- 6149
		end -- 6149
		return "片尾 · 点 E 再玩一次，回到序章" -- 6151
	end -- 6151
	if self.room.key == "village" then -- 6151
		if self.bottleFly ~= nil then -- 6151
			return "等瓶子落地 · 触地才发声" -- 6155
		end -- 6155
		if self.hasBottle then -- 6155
			return "按住 F 瞄，准星圈就是落点，松手投 · 往右投到砖地 608" -- 6158
		end -- 6158
		if self.passed then -- 6158
			return "已过第一院 · R 重置可再来一遍" -- 6161
		end -- 6161
		return "走到瓶架旁点 E 拾瓶 · Ctrl 蹲下钻过桌下 44" -- 6163
	end -- 6163
	if self.room.key == "outside" then -- 6163
		if self.focusCart then -- 6163
			return "按住 E 抓住车把 · A / D 推拉 · 松手就停" -- 6167
		end -- 6167
		return "A / D 走 · Ctrl 蹲 · 空格跳 · 车要拉到 432 才让开拱洞" -- 6169
	end -- 6169
	if self.escort.state == "frozen" then -- 6169
		if math.abs(self.player.x - self.partner.x) <= CALM_REACH then -- 6169
			return "点 E 蹲下安抚 · 第 12 / 36 拍各敲一次，60 拍后她起身" -- 6173
		end -- 6173
		return "小满吓住了 · 走过去，靠近再点 E" -- 6175
	end -- 6175
	if self.escort.state == "calming" then -- 6175
		return ("安抚中 " .. tostring(self.escort.calmTick)) .. " / 60 拍 · 别动" -- 6178
	end -- 6178
	return "A / D 移动 · 左键点射 · Shift 贴掩体 · 空格翻滚 · E 敲两下 · 两人到出口才开门" -- 6180
end -- 6053
function Play.prototype.isPartyActorVisible(self, actor) -- 6186
	if self.room.key ~= "prologue" then -- 6186
		return true -- 6188
	end -- 6188
	repeat -- 6188
		local ____switch1140 = self.phase -- 6188
		local ____cond1140 = ____switch1140 == "prologue-wake" or ____switch1140 == "prologue-shadow" or ____switch1140 == "prologue-escape" -- 6188
		if ____cond1140 then -- 6188
			return actor ~= (self.childMode and self.partner or self.player) -- 6194
		end -- 6194
		____cond1140 = ____cond1140 or ____switch1140 == "prologue-hide" -- 6194
		if ____cond1140 then -- 6194
			return false -- 6196
		end -- 6196
		____cond1140 = ____cond1140 or (____switch1140 == "prologue-wait" or ____switch1140 == "prologue-well" or ____switch1140 == "prologue-give") -- 6196
		if ____cond1140 then -- 6196
			return actor ~= (self.childMode and self.player or self.partner) -- 6200
		end -- 6200
		do -- 6200
			return true -- 6202
		end -- 6202
	until true -- 6202
end -- 6186
function Play.prototype.draw(self, draw, w, h) -- 6206
	self.viewW = w -- 6207
	self.viewH = h -- 6208
	self.view = ____exports.computeViewport(w, h) -- 6209
	self:clampCamera(w, h) -- 6210
	draw:clear() -- 6211
	draw:drawRect( -- 6213
		Rect(0, 0, w, h), -- 6213
		BG_VOID -- 6213
	) -- 6213
	local box = self:canvasRect(w, h) -- 6214
	draw:drawRect(box, BG_FAR) -- 6215
	draw:drawRect( -- 6216
		Rect(box.x, box.y + box.height * 0.38, box.width, box.height * 0.62), -- 6216
		BG_MID -- 6216
	) -- 6216
	self:drawFloors(draw, w, h) -- 6218
	self:drawSolids(draw, w, h) -- 6219
	self:drawZones(draw, w, h) -- 6220
	self:drawArch(draw, w, h) -- 6221
	self:drawCart(draw, w, h) -- 6222
	self:drawCampaignProps(draw, w, h) -- 6223
	self:drawActors(draw, w, h) -- 6224
	self:drawTrace(draw, w, h) -- 6225
	self:drawAim(draw, w, h) -- 6226
end -- 6206
function Play.prototype.canvasRect(self, w, h) -- 6230
	local v = self.view -- 6231
	return Rect(v.ox, v.oy, ____exports.LOGIC_W * v.zoom, ____exports.LOGIC_H * v.zoom) -- 6232
end -- 6230
function Play.prototype.px(self, n) -- 6236
	return n * self.view.zoom -- 6237
end -- 6236
function Play.prototype.sx(self, wx, w) -- 6241
	local v = self.view -- 6242
	local lx = math.floor((wx - self.cam.x) / ____exports.UNITS_PER_PX + ____exports.LOGIC_W / 2 + 0.5) -- 6243
	return v.ox + lx * v.zoom -- 6244
end -- 6241
function Play.prototype.sy(self, wy, h) -- 6248
	local v = self.view -- 6249
	local ly = math.floor((wy - self.cam.y) / ____exports.UNITS_PER_PX + ____exports.LOGIC_H / 2 + 0.5) -- 6250
	return v.oy + ly * v.zoom -- 6251
end -- 6248
function Play.prototype.drawBox(self, draw, w, h, x0, x1, y0, y1, color) -- 6254
	local px0 = self:sx(x0, w) -- 6255
	local px1 = self:sx(x1, w) -- 6256
	local py0 = self:sy(y0, h) -- 6257
	local py1 = self:sy(y1, h) -- 6258
	if px1 <= px0 or py1 <= py0 then -- 6258
		return -- 6260
	end -- 6260
	draw:drawRect( -- 6262
		Rect(px0, py0, px1 - px0, py1 - py0), -- 6262
		color -- 6262
	) -- 6262
end -- 6254
function Play.prototype.drawFloors(self, draw, w, h) -- 6265
	local i = 0 -- 6266
	do -- 6266
		i = 0 -- 6267
		while i < #self.room.floors do -- 6267
			local f = self.room.floors[i + 1] -- 6268
			local ____temp_164 -- 6269
			if f.y == 0 then -- 6269
				____temp_164 = self.room.depth -- 6269
			else -- 6269
				____temp_164 = nil -- 6269
			end -- 6269
			local road = ____temp_164 -- 6269
			local y = self:sy(f.y + (road and road.min or 0), h) -- 6270
			local x0 = self:sx(f.x0, w) -- 6271
			local x1 = self:sx(f.x1, w) -- 6272
			local deck = self:px(5) -- 6273
			if road ~= nil then -- 6273
				local back = self:sy(f.y + road.max, h) -- 6275
				draw:drawRect( -- 6276
					Rect(x0, y, x1 - x0, back - y), -- 6276
					FLOOR_DECK, -- 6276
					self:px(1), -- 6276
					SOLID_EDGE -- 6276
				) -- 6276
			end -- 6276
			draw:drawRect( -- 6278
				Rect(x0, y - deck, x1 - x0, deck), -- 6278
				FLOOR_DECK -- 6278
			) -- 6278
			draw:drawSegment( -- 6279
				Vec2(x0, y), -- 6279
				Vec2(x1, y), -- 6279
				self:px(1), -- 6279
				GROUND -- 6279
			) -- 6279
			i = i + 1 -- 6267
		end -- 6267
	end -- 6267
end -- 6265
function Play.prototype.drawSolids(self, draw, w, h) -- 6283
	local i = 0 -- 6284
	do -- 6284
		i = 0 -- 6285
		while i < #self.boxes do -- 6285
			do -- 6285
				local b = self.boxes[i + 1] -- 6286
				local ____temp_169 = b.id == "braced_shield" or b.hidden == true -- 6287
				if not ____temp_169 then -- 6287
					local ____opt_167 = b.interact -- 6287
					____temp_169 = (____opt_167 and ____opt_167.kind) == "open_board" -- 6287
				end -- 6287
				if ____temp_169 then -- 6287
					goto __continue1154 -- 6288
				end -- 6288
				if b.broken == true then -- 6288
					if b.breakable ~= nil then -- 6288
						local gy = self:sy(b.y0, h) -- 6293
						local rgb = b.breakable.kind == "basket_wall" and Color(0.52, 0.42, 0.28, 1) or Color(0.46, 0.34, 0.22, 1) -- 6294
						local k = 0 -- 6295
						do -- 6295
							k = 0 -- 6296
							while k < 3 do -- 6296
								local gx = self:sx(b.x0 + (b.x1 - b.x0) * (0.2 + k * 0.3), w) -- 6297
								draw:drawSegment( -- 6298
									Vec2( -- 6298
										gx - self:px(4), -- 6298
										gy + self:px(k % 2) -- 6298
									), -- 6298
									Vec2( -- 6298
										gx + self:px(5), -- 6298
										gy + self:px(k % 2) -- 6298
									), -- 6298
									self:px(1), -- 6298
									rgb -- 6298
								) -- 6298
								k = k + 1 -- 6296
							end -- 6296
						end -- 6296
					end -- 6296
					goto __continue1154 -- 6301
				end -- 6301
				local ____opt_170 = b.depth -- 6301
				local front = ____opt_170 and ____opt_170.min or 0 -- 6303
				local ____opt_172 = b.depth -- 6303
				local back = ____opt_172 and ____opt_172.max or 0 -- 6304
				local fill = SOLID_FILL -- 6305
				local line = SOLID_EDGE -- 6306
				if b.soft == true then -- 6306
					fill = SOFT -- 6308
					line = SOFT_LINE -- 6309
				elseif b.breakable ~= nil then -- 6309
					line = DANGER_LINE -- 6311
					fill = Color(0.3, 0.24, 0.16, 1) -- 6312
				elseif b.interact ~= nil then -- 6312
					line = PASS_LINE -- 6314
				end -- 6314
				self:drawBox( -- 6316
					draw, -- 6316
					w, -- 6316
					h, -- 6316
					b.x0, -- 6316
					b.x1, -- 6316
					b.y0 + front, -- 6316
					b.y1 + back, -- 6316
					fill -- 6316
				) -- 6316
				draw:drawSegment( -- 6317
					Vec2( -- 6317
						self:sx(b.x0, w), -- 6317
						self:sy(b.y1 + front, h) -- 6317
					), -- 6317
					Vec2( -- 6318
						self:sx(b.x1, w), -- 6318
						self:sy(b.y1 + front, h) -- 6318
					), -- 6318
					self:px(1), -- 6318
					line -- 6318
				) -- 6318
				if b.breakable ~= nil then -- 6318
					local cxp = self:sx((b.x0 + b.x1) / 2, w) -- 6321
					local cyp = self:sy(b.y1 + front, h) -- 6322
					draw:drawSegment( -- 6323
						Vec2( -- 6323
							cxp - self:px(4), -- 6323
							cyp + self:px(1) -- 6323
						), -- 6323
						Vec2( -- 6323
							cxp + self:px(3), -- 6323
							cyp + self:px(5) -- 6323
						), -- 6323
						self:px(1), -- 6323
						line -- 6323
					) -- 6323
				end -- 6323
			end -- 6323
			::__continue1154:: -- 6323
			i = i + 1 -- 6285
		end -- 6285
	end -- 6285
end -- 6283
function Play.prototype.drawCampaignProps(self, draw, w, h) -- 6329
	local i = 0 -- 6330
	do -- 6330
		i = 0 -- 6331
		while i < #self.pickups do -- 6331
			do -- 6331
				local pk = self.pickups[i + 1] -- 6332
				if self.run.taken[pk.id] == true then -- 6332
					goto __continue1166 -- 6334
				end -- 6334
				local gy = pk.y + (pk.depth or 0) -- 6336
				local bob = math.sin((self.run.ticks + pk.x) * 0.12) * 2 -- 6337
				draw:drawRect( -- 6338
					Rect( -- 6338
						self:sx(pk.x - 5, w), -- 6338
						self:sy(gy + 12 + bob, h), -- 6338
						self:px(10), -- 6338
						self:px(10) -- 6338
					), -- 6338
					Color(0.84, 0.7, 0.3, 1) -- 6339
				) -- 6339
				draw:drawSegment( -- 6340
					Vec2( -- 6340
						self:sx(pk.x - 5, w), -- 6340
						self:sy(gy + 12 + bob, h) -- 6340
					), -- 6340
					Vec2( -- 6341
						self:sx(pk.x + 5, w), -- 6341
						self:sy(gy + 12 + bob, h) -- 6341
					), -- 6341
					self:px(1), -- 6341
					Color(0.95, 0.86, 0.52, 1) -- 6341
				) -- 6341
			end -- 6341
			::__continue1166:: -- 6341
			i = i + 1 -- 6331
		end -- 6331
	end -- 6331
	if self.bracedShield ~= nil then -- 6331
		local sh = self.bracedShield -- 6344
		draw:drawRect( -- 6345
			Rect( -- 6345
				self:sx(sh.x - sh.w / 2, w), -- 6345
				self:sy(sh.y, h), -- 6345
				self:px(sh.w), -- 6345
				self:px(sh.h) -- 6345
			), -- 6345
			Color(0.42, 0.4, 0.34, 1) -- 6346
		) -- 6346
		draw:drawSegment( -- 6347
			Vec2( -- 6347
				self:sx(sh.x - sh.w / 2, w), -- 6347
				self:sy(sh.y + sh.h, h) -- 6347
			), -- 6347
			Vec2( -- 6348
				self:sx(sh.x + sh.w / 2, w), -- 6348
				self:sy(sh.y + sh.h, h) -- 6348
			), -- 6348
			self:px(1), -- 6348
			Color(0.74, 0.72, 0.62, 1) -- 6348
		) -- 6348
	end -- 6348
end -- 6329
function Play.prototype.drawZones(self, draw, w, h) -- 6352
	local i = 0 -- 6353
	do -- 6353
		i = 0 -- 6354
		while i < #self.room.zones do -- 6354
			local z = self.room.zones[i + 1] -- 6355
			local fill = DANGER -- 6356
			local line = DANGER_LINE -- 6357
			if z.tint == 2 then -- 6357
				fill = SOFT -- 6359
				line = SOFT_LINE -- 6360
			elseif z.tint == 3 then -- 6360
				fill = BRICK -- 6362
				line = BRICK_LINE -- 6363
			elseif z.tint == 4 then -- 6363
				fill = PASS -- 6365
				line = PASS_LINE -- 6366
			end -- 6366
			self:drawBox( -- 6368
				draw, -- 6368
				w, -- 6368
				h, -- 6368
				z.x0, -- 6368
				z.x1, -- 6368
				z.y, -- 6368
				z.y + z.h, -- 6368
				fill -- 6368
			) -- 6368
			draw:drawSegment( -- 6369
				Vec2( -- 6369
					self:sx(z.x0, w), -- 6369
					self:sy(z.y, h) -- 6369
				), -- 6369
				Vec2( -- 6369
					self:sx(z.x0, w), -- 6369
					self:sy(z.y + z.h, h) -- 6369
				), -- 6369
				self:px(1), -- 6369
				line -- 6369
			) -- 6369
			draw:drawSegment( -- 6370
				Vec2( -- 6370
					self:sx(z.x1, w), -- 6370
					self:sy(z.y, h) -- 6370
				), -- 6370
				Vec2( -- 6370
					self:sx(z.x1, w), -- 6370
					self:sy(z.y + z.h, h) -- 6370
				), -- 6370
				self:px(1), -- 6370
				line -- 6370
			) -- 6370
			i = i + 1 -- 6354
		end -- 6354
	end -- 6354
end -- 6352
function Play.prototype.drawArch(self, draw, w, h) -- 6374
	local a = self.room.arch -- 6375
	if a.h <= 0 then -- 6375
		return -- 6377
	end -- 6377
	self:drawBox( -- 6379
		draw, -- 6379
		w, -- 6379
		h, -- 6379
		a.x0, -- 6379
		a.x1, -- 6379
		a.y, -- 6379
		a.y + a.h, -- 6379
		HOLE_FILL -- 6379
	) -- 6379
	draw:drawSegment( -- 6380
		Vec2( -- 6380
			self:sx(a.x0, w), -- 6380
			self:sy(a.y + a.h, h) -- 6380
		), -- 6380
		Vec2( -- 6380
			self:sx(a.x1, w), -- 6380
			self:sy(a.y + a.h, h) -- 6380
		), -- 6380
		self:px(1), -- 6380
		SOLID_EDGE -- 6380
	) -- 6380
	draw:drawSegment( -- 6381
		Vec2( -- 6381
			self:sx(a.x0, w), -- 6381
			self:sy(a.y, h) -- 6381
		), -- 6381
		Vec2( -- 6381
			self:sx(a.x0, w), -- 6381
			self:sy(a.y + a.h, h) -- 6381
		), -- 6381
		self:px(1), -- 6381
		SOLID_EDGE -- 6381
	) -- 6381
	draw:drawSegment( -- 6382
		Vec2( -- 6382
			self:sx(a.x1, w), -- 6382
			self:sy(a.y, h) -- 6382
		), -- 6382
		Vec2( -- 6382
			self:sx(a.x1, w), -- 6382
			self:sy(a.y + a.h, h) -- 6382
		), -- 6382
		self:px(1), -- 6382
		SOLID_EDGE -- 6382
	) -- 6382
end -- 6374
function Play.prototype.drawCart(self, draw, w, h) -- 6385
	local c = self.room.cart -- 6386
	if c.bodyW <= 0 then -- 6386
		return -- 6388
	end -- 6388
	drawCartShape( -- 6390
		draw, -- 6390
		self, -- 6390
		w, -- 6390
		h, -- 6390
		c, -- 6390
		self.cartAxle -- 6390
	) -- 6390
	draw:drawRect( -- 6391
		Rect( -- 6391
			self:sx(self.cartAxle + c.handleOffset, w) - self:px(1), -- 6391
			self:sy(c.baseY + (c.depth or 0) + 40, h), -- 6391
			self:px(2), -- 6391
			self:px(40) -- 6391
		), -- 6391
		STAND -- 6391
	) -- 6391
end -- 6385
function Play.prototype.drawActors(self, draw, w, h) -- 6394
	local p = self.player -- 6395
	local isChild = self.childMode -- 6396
	local footY = p.y + p.depth * DEPTH_Y_SCALE -- 6397
	if self:isPartyActorVisible(p) then -- 6397
		if p.covered then -- 6397
			local edge = p.x + p.facing * (p.w / 2 + 2) -- 6401
			draw:drawSegment( -- 6402
				Vec2( -- 6402
					self:sx(edge, w), -- 6402
					self:sy(footY + 8, h) -- 6402
				), -- 6402
				Vec2( -- 6402
					self:sx(edge, w), -- 6402
					self:sy(footY + p.h * 0.62, h) -- 6402
				), -- 6402
				self:px(2), -- 6402
				STAND -- 6402
			) -- 6402
			draw:drawSegment( -- 6404
				Vec2( -- 6404
					self:sx(p.x - 8, w), -- 6404
					self:sy(footY + p.h + 3, h) -- 6404
				), -- 6404
				Vec2( -- 6404
					self:sx(p.x + 8, w), -- 6404
					self:sy(footY + p.h + 3, h) -- 6404
				), -- 6404
				self:px(2), -- 6404
				STAND -- 6404
			) -- 6404
		elseif self.coverNear and not isChild then -- 6404
			draw:drawRect( -- 6407
				Rect( -- 6407
					self:sx(p.x - 3, w), -- 6407
					self:sy(footY + 1, h), -- 6407
					self:px(3), -- 6407
					self:px(3) -- 6407
				), -- 6407
				STAND -- 6407
			) -- 6407
		end -- 6407
		drawFigure( -- 6409
			draw, -- 6409
			self, -- 6409
			w, -- 6409
			h, -- 6409
			p, -- 6409
			isChild and CHILD_BODY or SOLDIER_BODY, -- 6409
			isChild and CHILD_HEAD or SOLDIER_HEAD -- 6409
		) -- 6409
	end -- 6409
	local q = self.partner -- 6411
	if q.alive and self:isPartyActorVisible(q) then -- 6411
		local childPartner = q.w == CHILD_W -- 6413
		drawFigure( -- 6414
			draw, -- 6414
			self, -- 6414
			w, -- 6414
			h, -- 6414
			q, -- 6414
			childPartner and CHILD_BODY or SOLDIER_BODY, -- 6414
			childPartner and CHILD_HEAD or SOLDIER_HEAD -- 6414
		) -- 6414
	end -- 6414
	local i = 0 -- 6416
	do -- 6416
		i = 0 -- 6417
		while i < #self.enemies do -- 6417
			local e = self.enemies[i + 1] -- 6418
			local col = e.alive and ENEMY_BODY or ENEMY_DEAD -- 6419
			local enemyY = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 6420
			self:drawBox( -- 6421
				draw, -- 6421
				w, -- 6421
				h, -- 6421
				e.x - e.w / 2, -- 6421
				e.x + e.w / 2, -- 6421
				enemyY, -- 6421
				enemyY + e.h, -- 6421
				col -- 6421
			) -- 6421
			if e.alive then -- 6421
				local ef = p.x >= e.x and 1 or -1 -- 6423
				if e.kind == "shield" then -- 6423
					local sh = (e.shieldHp or 0) > 0 -- 6425
					draw:drawRect( -- 6426
						Rect( -- 6426
							self:sx(e.x + ef * (e.w / 2 + 2) - 3, w), -- 6426
							self:sy(enemyY, h), -- 6426
							self:px(6), -- 6426
							self:px(64) -- 6426
						), -- 6426
						sh and Color(0.46, 0.44, 0.38, 1) or Color(0.28, 0.26, 0.22, 1) -- 6427
					) -- 6427
				elseif e.kind == "breaker" then -- 6427
					draw:drawSegment( -- 6429
						Vec2( -- 6429
							self:sx(e.x + ef * 12, w), -- 6429
							self:sy(enemyY + 8, h) -- 6429
						), -- 6429
						Vec2( -- 6430
							self:sx(e.x + ef * 22, w), -- 6430
							self:sy(enemyY + 46, h) -- 6430
						), -- 6430
						self:px(3), -- 6430
						Color(0.5, 0.36, 0.22, 1) -- 6430
					) -- 6430
				end -- 6430
			end -- 6430
			if e.alive and e.warnT > 0 then -- 6430
				local gunX = self:sx(e.x, w) -- 6435
				local gunY = self:sy(enemyY + e.h * 0.72, h) -- 6436
				local aimX = self:sx(p.x, w) -- 6437
				local aimY = self:sy(footY + p.h * 0.55, h) -- 6438
				local seg = 8 -- 6439
				local s = 0 -- 6440
				do -- 6440
					s = 0 -- 6441
					while s < seg do -- 6441
						local t0 = s / seg -- 6442
						local t1 = (s + 1) / seg -- 6443
						draw:drawSegment( -- 6444
							Vec2(gunX + (aimX - gunX) * t0, gunY + (aimY - gunY) * t0), -- 6445
							Vec2(gunX + (aimX - gunX) * t1, gunY + (aimY - gunY) * t1), -- 6446
							self:px(1), -- 6447
							DANGER -- 6447
						) -- 6447
						s = s + 2 -- 6441
					end -- 6441
				end -- 6441
			end -- 6441
			i = i + 1 -- 6417
		end -- 6417
	end -- 6417
	local k = 0 -- 6452
	do -- 6452
		k = 0 -- 6453
		while k < #self.room.marks do -- 6453
			do -- 6453
				local m = self.room.marks[k + 1] -- 6454
				if m.kind ~= 0 then -- 6454
					goto __continue1193 -- 6456
				end -- 6456
				local on = self.checkpoint == m.x -- 6458
				local x = self:sx(m.x, w) -- 6459
				local y = self:sy(m.y, h) -- 6460
				draw:drawSegment( -- 6461
					Vec2(x, y), -- 6461
					Vec2( -- 6461
						x, -- 6461
						y + self:px(35) -- 6461
					), -- 6461
					self:px(1), -- 6461
					on and CHECK or INK_DIM -- 6461
				) -- 6461
				draw:drawDot( -- 6462
					Vec2( -- 6462
						x, -- 6462
						y + self:px(35) -- 6462
					), -- 6462
					self:px(2), -- 6462
					on and CHECK or INK_DIM -- 6462
				) -- 6462
			end -- 6462
			::__continue1193:: -- 6462
			k = k + 1 -- 6453
		end -- 6453
	end -- 6453
	local j = 0 -- 6466
	do -- 6466
		j = 0 -- 6467
		while j < #self.room.marks do -- 6467
			do -- 6467
				local m = self.room.marks[j + 1] -- 6468
				if m.kind ~= 1 and m.kind ~= 4 and m.kind ~= 5 then -- 6468
					goto __continue1196 -- 6470
				end -- 6470
				if m.kind == 1 and self.room.key ~= "checkpoint" and self.room.key ~= "prologue" and self.room.key ~= "gate" and self.room.key ~= "tower" then -- 6470
					goto __continue1196 -- 6474
				end -- 6474
				local col = STAND -- 6476
				if m.kind == 4 then -- 6476
					col = PASS_LINE -- 6478
				elseif m.kind == 5 then -- 6478
					col = BRICK_LINE -- 6480
				end -- 6480
				local mx = self:sx(m.x, w) -- 6482
				local my = self:sy(m.y, h) -- 6483
				draw:drawSegment( -- 6484
					Vec2(mx, my), -- 6484
					Vec2( -- 6484
						mx, -- 6484
						my + self:px(24) -- 6484
					), -- 6484
					self:px(1), -- 6484
					col -- 6484
				) -- 6484
			end -- 6484
			::__continue1196:: -- 6484
			j = j + 1 -- 6467
		end -- 6467
	end -- 6467
	local t = 0 -- 6487
	do -- 6487
		t = 0 -- 6488
		while t < #self.room.marks do -- 6488
			do -- 6488
				local m = self.room.marks[t + 1] -- 6489
				if m.kind ~= 6 then -- 6489
					goto __continue1202 -- 6491
				end -- 6491
				local mx = self:sx(m.x, w) -- 6493
				local my = self:sy(m.y, h) -- 6494
				draw:drawSegment( -- 6495
					Vec2(mx, my), -- 6495
					Vec2( -- 6495
						mx, -- 6495
						my + self:px(30) -- 6495
					), -- 6495
					self:px(1), -- 6495
					INK_DIM -- 6495
				) -- 6495
				self:drawBox( -- 6496
					draw, -- 6496
					w, -- 6496
					h, -- 6496
					m.x - 5, -- 6496
					m.x + 5, -- 6496
					m.y + 30, -- 6496
					m.y + 40, -- 6496
					CHECK -- 6496
				) -- 6496
			end -- 6496
			::__continue1202:: -- 6496
			t = t + 1 -- 6488
		end -- 6488
	end -- 6488
	if self.room.key == "village" then -- 6488
		self:drawVillage(draw, w, h) -- 6499
	end -- 6499
	if self.room.key == "forest" then -- 6499
		self:drawDog(draw, w, h) -- 6502
	end -- 6502
end -- 6394
function Play.prototype.drawDog(self, draw, w, h) -- 6507
	local x = self.dogX -- 6508
	self:drawBox( -- 6509
		draw, -- 6509
		w, -- 6509
		h, -- 6509
		x - 14, -- 6509
		x + 14, -- 6509
		0, -- 6509
		20, -- 6509
		SCAV_BODY -- 6509
	) -- 6509
	self:drawBox( -- 6510
		draw, -- 6510
		w, -- 6510
		h, -- 6510
		x - 10, -- 6510
		x - 2, -- 6510
		20, -- 6510
		30, -- 6510
		SCAV_BODY -- 6510
	) -- 6510
	self:drawBox( -- 6511
		draw, -- 6511
		w, -- 6511
		h, -- 6511
		x + 2, -- 6511
		x + 10, -- 6511
		20, -- 6511
		30, -- 6511
		SCAV_HEAD -- 6511
	) -- 6511
	if self.dogState == "ear" or self.dogState == "chase" then -- 6511
		draw:drawSegment( -- 6513
			Vec2( -- 6513
				self:sx(x, w), -- 6513
				self:sy(30, h) -- 6513
			), -- 6513
			Vec2( -- 6514
				self:sx(x, w), -- 6514
				self:sy(40, h) -- 6514
			), -- 6514
			self:px(1), -- 6514
			DANGER -- 6514
		) -- 6514
	end -- 6514
end -- 6507
function Play.prototype.drawVillage(self, draw, w, h) -- 6519
	local bottle = self.room.bottle -- 6520
	if bottle ~= nil then -- 6520
		self:drawBox( -- 6522
			draw, -- 6522
			w, -- 6522
			h, -- 6522
			bottle.x - 14, -- 6522
			bottle.x + 14, -- 6522
			0, -- 6522
			64, -- 6522
			SOLID_FILL -- 6522
		) -- 6522
		if not self.hasBottle and self.bottleFly == nil and self.bottleLandT <= 0 then -- 6522
			self:drawBottle( -- 6524
				draw, -- 6524
				w, -- 6524
				h, -- 6524
				bottle.x, -- 6524
				64 -- 6524
			) -- 6524
		end -- 6524
	end -- 6524
	self:drawBox( -- 6528
		draw, -- 6528
		w, -- 6528
		h, -- 6528
		300, -- 6528
		420, -- 6528
		44, -- 6528
		50, -- 6528
		FLOOR_DECK -- 6528
	) -- 6528
	self:drawBox( -- 6529
		draw, -- 6529
		w, -- 6529
		h, -- 6529
		300, -- 6529
		306, -- 6529
		0, -- 6529
		44, -- 6529
		FLOOR_DECK -- 6529
	) -- 6529
	self:drawBox( -- 6530
		draw, -- 6530
		w, -- 6530
		h, -- 6530
		414, -- 6530
		420, -- 6530
		0, -- 6530
		44, -- 6530
		FLOOR_DECK -- 6530
	) -- 6530
	local s = self.room.scavenger -- 6532
	if s ~= nil then -- 6532
		local sx0 = self.scavX -- 6534
		self:drawBox( -- 6535
			draw, -- 6535
			w, -- 6535
			h, -- 6535
			sx0 - 12, -- 6535
			sx0 + 12, -- 6535
			0, -- 6535
			s.h - 14, -- 6535
			SCAV_BODY -- 6535
		) -- 6535
		self:drawBox( -- 6536
			draw, -- 6536
			w, -- 6536
			h, -- 6536
			sx0 - 7, -- 6536
			sx0 + 7, -- 6536
			s.h - 14, -- 6536
			s.h, -- 6536
			SCAV_HEAD -- 6536
		) -- 6536
		if self.scavState == "turn" then -- 6536
			local fx = sx0 + (self.scavDir > 0 and 12 or -12) -- 6538
			draw:drawSegment( -- 6539
				Vec2( -- 6539
					self:sx(sx0, w), -- 6539
					self:sy(s.h - 6, h) -- 6539
				), -- 6539
				Vec2( -- 6539
					self:sx(fx, w), -- 6539
					self:sy(s.h - 6, h) -- 6539
				), -- 6539
				self:px(1), -- 6539
				INK -- 6539
			) -- 6539
		end -- 6539
	end -- 6539
	if self.hasBottle then -- 6539
		local p = self.player -- 6544
		self:drawBottle( -- 6545
			draw, -- 6545
			w, -- 6545
			h, -- 6545
			p.x + p.facing * 10, -- 6545
			p.y + p.h * 0.62 -- 6545
		) -- 6545
	end -- 6545
	if self.bottleFly ~= nil then -- 6545
		self:drawBottle( -- 6548
			draw, -- 6548
			w, -- 6548
			h, -- 6548
			self.bottleFly.x, -- 6548
			self.bottleFly.y -- 6548
		) -- 6548
	end -- 6548
	if self.bottleLandT > 0 and self.bottleLandX >= 0 then -- 6548
		local r = (1 - self.bottleLandT / 0.9) * 28 -- 6551
		draw:drawCircle( -- 6552
			Vec2( -- 6552
				self:sx(self.bottleLandX, w), -- 6552
				self:sy(0, h) -- 6552
			), -- 6552
			self:px(r / ____exports.UNITS_PER_PX), -- 6552
			BRICK_LINE -- 6552
		) -- 6552
	end -- 6552
end -- 6519
function Play.prototype.drawBottle(self, draw, w, h, x, y) -- 6556
	self:drawBox( -- 6557
		draw, -- 6557
		w, -- 6557
		h, -- 6557
		x - 3, -- 6557
		x + 3, -- 6557
		y - 10, -- 6557
		y, -- 6557
		BOTTLE -- 6557
	) -- 6557
end -- 6556
function Play.prototype.drawTrace(self, draw, w, h) -- 6560
	local t = self.trace -- 6561
	if t == nil or self.traceT <= 0 then -- 6561
		return -- 6563
	end -- 6563
	draw:drawSegment( -- 6565
		Vec2( -- 6566
			self:sx(t.x0, w), -- 6566
			self:sy(t.y0, h) -- 6566
		), -- 6566
		Vec2( -- 6567
			self:sx(t.x1, w), -- 6567
			self:sy(t.y1, h) -- 6567
		), -- 6567
		self:px(1), -- 6568
		t.hit and AIM_HIT or INK_DIM -- 6568
	) -- 6568
end -- 6560
function Play.prototype.drawAim(self, draw, w, h) -- 6571
	local v = self.view -- 6573
	local gx = v.ox + math.floor((self.aimX - v.ox) / v.zoom + 0.5) * v.zoom -- 6574
	local gy = v.oy + math.floor((self.aimY - v.oy) / v.zoom + 0.5) * v.zoom -- 6575
	local dot = self:px(1) -- 6576
	local arm = self:px(3) -- 6577
	local gap = self:px(1) -- 6578
	draw:drawSegment( -- 6579
		Vec2(gx - arm - gap, gy), -- 6579
		Vec2(gx - gap, gy), -- 6579
		dot / 2, -- 6579
		AIM -- 6579
	) -- 6579
	draw:drawSegment( -- 6580
		Vec2(gx + gap, gy), -- 6580
		Vec2(gx + arm + gap, gy), -- 6580
		dot / 2, -- 6580
		AIM -- 6580
	) -- 6580
	draw:drawSegment( -- 6581
		Vec2(gx, gy - arm - gap), -- 6581
		Vec2(gx, gy - gap), -- 6581
		dot / 2, -- 6581
		AIM -- 6581
	) -- 6581
	draw:drawSegment( -- 6582
		Vec2(gx, gy + gap), -- 6582
		Vec2(gx, gy + arm + gap), -- 6582
		dot / 2, -- 6582
		AIM -- 6582
	) -- 6582
	if self.room.key == "village" and self.hasBottle then -- 6582
		local p = self.player -- 6586
		local ____end = self.bottleAimX >= 0 and ({x = self.bottleAimX, y = self.bottleAimY}) or self:bottleEnd() -- 6588
		local dir = ____end.x >= p.x and 1 or -1 -- 6589
		local x0 = p.x + dir * 10 -- 6590
		local y0 = p.y + p.h * 0.7 -- 6591
		local T = BOTTLE_FLY_TIME -- 6592
		local vx = (____end.x - x0) / T -- 6593
		local vy = (____end.y - y0 + 0.5 * ____exports.GRAVITY * T * T) / T -- 6594
		local pxr = x0 -- 6595
		local pyr = y0 -- 6596
		local t = 1 -- 6597
		do -- 6597
			t = 1 -- 6598
			while t <= 12 do -- 6598
				local tt = t / 12 * T -- 6599
				local nx = x0 + vx * tt -- 6600
				local ny = y0 + vy * tt - 0.5 * ____exports.GRAVITY * tt * tt -- 6601
				draw:drawSegment( -- 6602
					Vec2( -- 6602
						self:sx(pxr, w), -- 6602
						self:sy(pyr, h) -- 6602
					), -- 6602
					Vec2( -- 6602
						self:sx(nx, w), -- 6602
						self:sy(ny, h) -- 6602
					), -- 6602
					self:px(1) / 2, -- 6602
					BOTTLE -- 6602
				) -- 6602
				pxr = nx -- 6603
				pyr = ny -- 6604
				t = t + 1 -- 6598
			end -- 6598
		end -- 6598
		draw:drawCircle( -- 6606
			Vec2( -- 6606
				self:sx(____end.x, w), -- 6606
				self:sy(____end.y + 2, h) -- 6606
			), -- 6606
			self:px(2), -- 6606
			BOTTLE -- 6606
		) -- 6606
	end -- 6606
end -- 6571
return ____exports -- 6571