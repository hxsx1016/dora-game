-- [ts]: actors.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 3
local Color = ____Dora.Color -- 3
local Rect = ____Dora.Rect -- 3
local Vec2 = ____Dora.Vec2 -- 3
local ____play = require("Script.watch.play") -- 4
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 4
local ____escort = require("Script.watch.escort") -- 5
local FEAR_MAX = ____escort.FEAR_MAX -- 5
local ____clock = require("Script.watch.clock") -- 6
local STEP = ____clock.STEP -- 6
local ____depth = require("Script.watch.depth") -- 7
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 7
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 7
local overlapsDepth = ____depth.overlapsDepth -- 7
local ____occlusion = require("Script.watch.fe.occlusion") -- 8
local depthOrder = ____occlusion.depthOrder -- 8
local ____assets = require("Script.watch.fe.assets") -- 11
local CHILD_REF_H = ____assets.CHILD_REF_H -- 14
local DOG_REF_H = ____assets.DOG_REF_H -- 15
local ENEMY_BRK_REF_H = ____assets.ENEMY_BRK_REF_H -- 16
local ENEMY_GUN_REF_H = ____assets.ENEMY_GUN_REF_H -- 17
local ENEMY_LDR_REF_H = ____assets.ENEMY_LDR_REF_H -- 18
local ENEMY_SHD_REF_H = ____assets.ENEMY_SHD_REF_H -- 19
local SCAV_REF_H = ____assets.SCAV_REF_H -- 20
local SOLDIER_REF_H = ____assets.SOLDIER_REF_H -- 21
local ____anim_controller = require("Script.watch.fe.renderer.anim_controller") -- 23
local ActorAnimController = ____anim_controller.ActorAnimController -- 23
local ____cloth_ribbon = require("Script.watch.fe.renderer.cloth_ribbon") -- 24
local ClothRibbonSystem = ____cloth_ribbon.ClothRibbonSystem -- 24
local ____theme = require("Script.watch.fe.theme") -- 25
local PALETTE = ____theme.PALETTE -- 25
local drawDiamond = ____theme.drawDiamond -- 25
local fillRadialGlow = ____theme.fillRadialGlow -- 25
local toColor = ____theme.toColor -- 25
--- 视觉渲染站立基准高度（世界单位，与 play.ts SOLDIER_H/CHILD_H 对齐，与蹲伏碰撞箱高度解耦）
local SOLDIER_STAND_H = 88 -- 28
local CHILD_STAND_H = 56 -- 29
local function strideAt(actor) -- 50
	return { -- 51
		actor = actor, -- 51
		x = actor.x, -- 51
		depth = actor.depth, -- 51
		speed = 0, -- 51
		cycle = 0, -- 51
		sampledCycle = 0, -- 51
		sinceSample = 0, -- 51
		effort = 0 -- 51
	} -- 51
end -- 50
local RUN_START_T = 0.095 -- 54
local RUN_STOP_T = 0.125 -- 55
local function advanceStride(stride, steps, dt) -- 57
	local a = stride.actor -- 58
	local distance = 0 -- 59
	if steps > 0 then -- 60
		local dx = a.x - stride.x -- 61
		local depth = a.depth - stride.depth -- 62
		distance = math.sqrt(dx * dx + depth * depth) -- 63
		local speed = distance / (steps * STEP) -- 64
		stride.speed = speed <= 420 and speed or 0 -- 65
		stride.x = a.x -- 66
		stride.depth = a.depth -- 67
		stride.sinceSample = 0 -- 68
	else -- 68
		stride.sinceSample = math.min(STEP, stride.sinceSample + dt) -- 70
	end -- 70
	if not a.alive or not a.onGround or a.crouch or a.covered or a.rollT > 0 then -- 72
		stride.effort = 0 -- 73
		return -- 74
	end -- 74
	if stride.speed > 8 then -- 76
		stride.effort = math.min(1, stride.effort + dt / RUN_START_T) -- 77
		local strideLength = a.h * (a.w <= 28 and 1.4 or 1.32) -- 78
		stride.sampledCycle = (stride.sampledCycle + distance / strideLength) % 1 -- 79
		stride.cycle = (stride.sampledCycle + stride.speed * stride.sinceSample / strideLength) % 1 -- 81
	else -- 81
		stride.effort = math.max(0, stride.effort - dt / RUN_STOP_T) -- 83
	end -- 83
end -- 57
local DUST_LIFE = 0.24 -- 87
local ZS_IDLE_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_idle_0", "assets/art/actors_zhoushu_anim.clip|zs_idle_1", "assets/art/actors_zhoushu_anim.clip|zs_idle_2", "assets/art/actors_zhoushu_anim.clip|zs_idle_3"} -- 89
local ZS_JUMP_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_jump_0", "assets/art/actors_zhoushu_anim.clip|zs_jump_1", "assets/art/actors_zhoushu_anim.clip|zs_jump_2", "assets/art/actors_zhoushu_anim.clip|zs_jump_3"} -- 95
local ZS_LAND_RUN_CLIP = "assets/art/actors_zhoushu_anim.clip|zs_land_run" -- 101
local ZS_TURN_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_turn_0", "assets/art/actors_zhoushu_anim.clip|zs_turn_1"} -- 102
local ZS_FIRE_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_fire_0", "assets/art/actors_zhoushu_anim.clip|zs_fire_1", "assets/art/actors_zhoushu_anim.clip|zs_fire_2", "assets/art/actors_zhoushu_anim.clip|zs_fire_3"} -- 106
local ZS_AIM_STAND_BODY = "assets/art/actors_zhoushu_anim.clip|zs_aim_stand_body" -- 112
local ZS_AIM_LOWER_CLIPS = { -- 113
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_0", -- 114
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_1", -- 115
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_2", -- 116
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_3", -- 117
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_4", -- 118
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_5", -- 119
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_6", -- 120
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_7" -- 121
} -- 121
local ZS_AIM_ARMS_MUSKET = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_musket" -- 123
local ZS_AIM_ARMS_LANTERN = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_lantern" -- 124
local ZS_AIM_ARMS_ECHO = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_echo" -- 125
local ZS_COVER_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_cover_0", "assets/art/actors_zhoushu_anim.clip|zs_cover_1"} -- 127
local ZS_HIT_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_hit_0", "assets/art/actors_zhoushu_anim.clip|zs_hit_1"} -- 131
local ZS_PUSH_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_push_0", "assets/art/actors_zhoushu_anim.clip|zs_push_1", "assets/art/actors_zhoushu_anim.clip|zs_push_2", "assets/art/actors_zhoushu_anim.clip|zs_push_3"} -- 135
local XM_IDLE_CLIPS = {"assets/art/actors_xiaoman_anim.clip|xm_idle_0", "assets/art/actors_xiaoman_anim.clip|xm_idle_1", "assets/art/actors_xiaoman_anim.clip|xm_idle_2", "assets/art/actors_xiaoman_anim.clip|xm_idle_3"} -- 142
local XM_JUMP_CLIPS = {"assets/art/actors_xiaoman_anim.clip|xm_jump_0", "assets/art/actors_xiaoman_anim.clip|xm_jump_1", "assets/art/actors_xiaoman_anim.clip|xm_jump_2", "assets/art/actors_xiaoman_anim.clip|xm_jump_3"} -- 148
local XM_LAND_RUN_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_land_run" -- 154
local XM_TURN_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_turn_0" -- 155
local XM_CRAWL_CLIPS = { -- 156
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_0", -- 157
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_1", -- 158
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_2", -- 159
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_3", -- 160
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_4", -- 161
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_5" -- 162
} -- 162
local XM_PULL_MID_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_pull_mid" -- 164
local XM_THROW_REL_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_throw_rel" -- 165
local XM_FEAR_B_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_fear_b" -- 166
local XM_PEEK_B_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_peek_b" -- 167
local EN_GUN_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_idle_0" -- 169
local EN_GUN_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_gun_walk_0", "assets/art/actors_enemies_anim.clip|en_gun_walk_1", "assets/art/actors_enemies_anim.clip|en_gun_walk_2", "assets/art/actors_enemies_anim.clip|en_gun_walk_3"} -- 170
local EN_GUN_AIM_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_aim" -- 176
local EN_GUN_FIRE_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_fire" -- 177
local EN_GUN_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_hit" -- 178
local EN_GUN_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_gun_fall_0", "assets/art/actors_enemies_anim.clip|en_gun_fall_1"} -- 179
local EN_GUN_DOWN_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_down" -- 183
local EN_SHD_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_idle" -- 185
local EN_SHD_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_shd_walk_0", "assets/art/actors_enemies_anim.clip|en_shd_walk_1", "assets/art/actors_enemies_anim.clip|en_shd_walk_2", "assets/art/actors_enemies_anim.clip|en_shd_walk_3"} -- 186
local EN_SHD_BASH_ANTIC_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_bash_antic" -- 192
local EN_SHD_BASH_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_bash" -- 193
local EN_SHD_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_hit" -- 194
local EN_SHD_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_shd_fall_0", "assets/art/actors_enemies_anim.clip|en_shd_fall_1"} -- 195
local EN_BRK_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_brk_walk_0", "assets/art/actors_enemies_anim.clip|en_brk_walk_1", "assets/art/actors_enemies_anim.clip|en_brk_walk_2", "assets/art/actors_enemies_anim.clip|en_brk_walk_3"} -- 200
local EN_BRK_WINDUP_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_windup" -- 206
local EN_BRK_WINDUP_PEAK_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_windup_peak" -- 207
local EN_BRK_CLEAVE_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_cleave" -- 208
local EN_BRK_RECOVER_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_recover" -- 209
local EN_BRK_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_hit" -- 210
local EN_BRK_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_brk_fall_0", "assets/art/actors_enemies_anim.clip|en_brk_fall_1"} -- 211
local EN_LDR_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_idle" -- 216
local EN_LDR_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_ldr_walk_0", "assets/art/actors_enemies_anim.clip|en_ldr_walk_1", "assets/art/actors_enemies_anim.clip|en_ldr_walk_2", "assets/art/actors_enemies_anim.clip|en_ldr_walk_3"} -- 217
local EN_LDR_AIM_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_aim" -- 223
local EN_LDR_FIRE_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_fire" -- 224
local EN_LDR_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_hit" -- 225
local EN_LDR_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_ldr_fall_0", "assets/art/actors_enemies_anim.clip|en_ldr_fall_1"} -- 226
local SCAV_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|scav_walk_0", "assets/art/actors_enemies_anim.clip|scav_walk_1", "assets/art/actors_enemies_anim.clip|scav_walk_2", "assets/art/actors_enemies_anim.clip|scav_walk_3"} -- 231
local SCAV_TURN_CLIP = "assets/art/actors_enemies_anim.clip|scav_turn" -- 237
local SCAV_RUN_CLIPS = {"assets/art/actors_enemies_anim.clip|scav_run_0", "assets/art/actors_enemies_anim.clip|scav_run_1", "assets/art/actors_enemies_anim.clip|scav_run_2", "assets/art/actors_enemies_anim.clip|scav_run_3"} -- 238
local DOG_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|dog_walk_0", "assets/art/actors_enemies_anim.clip|dog_walk_1", "assets/art/actors_enemies_anim.clip|dog_walk_2", "assets/art/actors_enemies_anim.clip|dog_walk_3"} -- 245
local DOG_ALERT_CLIP = "assets/art/actors_enemies_anim.clip|dog_alert" -- 251
local DOG_RUN_CLIPS = { -- 252
	"assets/art/actors_enemies_anim.clip|dog_run_0", -- 253
	"assets/art/actors_enemies_anim.clip|dog_run_1", -- 254
	"assets/art/actors_enemies_anim.clip|dog_run_2", -- 255
	"assets/art/actors_enemies_anim.clip|dog_run_3", -- 256
	"assets/art/actors_enemies_anim.clip|dog_run_4", -- 257
	"assets/art/actors_enemies_anim.clip|dog_run_5" -- 258
} -- 258
local SLIDE_DUST_CLIPS = {"assets/art/vfx_ming_fx.clip|dust_0", "assets/art/vfx_ming_fx.clip|dust_1"} -- 261
local IDLE_PING_PONG = { -- 266
	-1, -- 266
	0, -- 266
	1, -- 266
	2, -- 266
	3, -- 266
	2, -- 266
	1, -- 266
	0 -- 266
} -- 266
____exports.ActorsRenderer = __TS__Class() -- 268
local ActorsRenderer = ____exports.ActorsRenderer -- 268
ActorsRenderer.name = "ActorsRenderer" -- 268
function ActorsRenderer.prototype.____constructor(self) -- 268
	self.slideDust = {} -- 269
	self.dustCooldown = 0 -- 270
	self.slideDuration = 0 -- 271
	self.slideRemainder = 0 -- 272
	self.strideTick = 0 -- 273
	self.anim = __TS__New(ActorAnimController) -- 276
	self.ribbons = __TS__New(ClothRibbonSystem) -- 277
	self.animTime = 0 -- 278
	self.lastRibbonDt = 0 -- 279
	self.previousAxle = 0 -- 280
	self.cartMoving = false -- 281
	self.previousBottle = false -- 282
	self.hitStartTick = 0 -- 284
	self.hitUntil = -1 -- 285
	self.throwStartTick = 0 -- 286
	self.throwUntil = -1 -- 287
	self.shotStartTick = 0 -- 288
	self.shotUntil = -1 -- 289
	self.muzzleWorldX = 0 -- 292
	self.muzzleWorldY = 0 -- 293
	self.muzzleValid = false -- 294
end -- 268
function ActorsRenderer.prototype.drainFootsteps(self) -- 296
	return self.anim:drainFootsteps() -- 297
end -- 296
function ActorsRenderer.prototype.previewShotMuzzle(self, p, trace) -- 302
	self.shotOrigin = not p.childMode and trace ~= nil and ({x = trace.x0, y = trace.y0}) or nil -- 303
	return self.shotOrigin -- 304
end -- 302
function ActorsRenderer.prototype.reset(self, p) -- 307
	self.slideDust = {} -- 308
	self.dustCooldown = 0 -- 309
	self.slideDuration = 0 -- 310
	self.slideRemainder = 0 -- 311
	self.strideTick = p.ticks -- 312
	self.playerStride = strideAt(p.player) -- 313
	self.partnerStride = strideAt(p.partner) -- 314
	self.anim:reset(p) -- 315
	self.ribbons:reset() -- 316
	self.shotOrigin = nil -- 317
	self.animTime = 0 -- 318
	self.lastRibbonDt = 0 -- 319
	self.previousAxle = p.cartAxle -- 320
	self.cartMoving = false -- 321
	self.previousBottle = p.hasBottle -- 322
	self.previousTrace = p.trace -- 323
	self.hitStartTick = 0 -- 324
	self.hitUntil = -1 -- 325
	self.throwStartTick = 0 -- 326
	self.throwUntil = -1 -- 327
	self.shotStartTick = 0 -- 328
	self.shotUntil = -1 -- 329
	self.muzzleValid = false -- 330
end -- 307
function ActorsRenderer.prototype.update(self, dt, p, cam, playerHit) -- 334
	self.lastRibbonDt = dt -- 335
	self.animTime = self.animTime + dt -- 336
	self.ribbons:advanceClock(dt) -- 337
	if playerHit then -- 339
		self.hitStartTick = p.ticks -- 340
		self.hitUntil = p.ticks + 16 -- 341
		self.anim.player:triggerHit(p.player.facing) -- 342
		self.ribbons:impulseSoldier(-p.player.facing * 220, 140) -- 343
	end -- 343
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 345
		self.throwStartTick = p.ticks -- 346
		self.throwUntil = p.ticks + 16 -- 347
		self.ribbons:impulseChild(-p.player.facing * 120, 80) -- 348
	end -- 348
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 350
		self.shotStartTick = p.ticks -- 351
		self.shotUntil = p.ticks + 18 -- 352
		local tdx = p.trace.x1 - p.trace.x0 -- 353
		local tdy = p.trace.y1 - p.trace.y0 -- 354
		local shotDir = tdx < 0 and -1 or 1 -- 355
		local aimDeg = math.atan( -- 356
			tdy, -- 356
			math.max( -- 356
				1, -- 356
				math.abs(tdx) -- 356
			) -- 356
		) * (180 / math.pi) -- 356
		self.anim.player:triggerShot(aimDeg, shotDir) -- 357
		self.ribbons:impulseSoldier(-shotDir * 165, 65) -- 358
	end -- 358
	if not p.childMode and self.anim.player.aimHoldTimer > 0 and dt > 0 then -- 361
		local aimW = cam:screenToWorld(p.aimX, p.aimY) -- 362
		local shX = p.player.x -- 363
		local shY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.72 -- 364
		local adx = aimW.x - shX -- 365
		local ady = aimW.y - shY -- 366
		if math.abs(adx) > 4 or math.abs(ady) > 4 then -- 367
			local af = adx < 0 and -1 or 1 -- 368
			local deg = math.atan( -- 369
				ady, -- 369
				math.max( -- 369
					8, -- 369
					math.abs(adx) -- 369
				) -- 369
			) * (180 / math.pi) -- 369
			self.anim.player:trackAimAngle(deg, af, dt) -- 370
		end -- 370
	end -- 370
	self.cartMoving = math.abs(p.cartAxle - self.previousAxle) > 0.01 -- 374
	self.previousAxle = p.cartAxle -- 375
	self.previousBottle = p.hasBottle -- 376
	self.previousTrace = p.trace -- 377
	local ____opt_0 = self.playerStride -- 378
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 378
		self.playerStride = strideAt(p.player) -- 379
	end -- 379
	local ____opt_2 = self.partnerStride -- 381
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 381
		self.partnerStride = strideAt(p.partner) -- 382
	end -- 382
	local steps = math.max(0, p.ticks - self.strideTick) -- 384
	advanceStride(self.playerStride, steps, dt) -- 385
	advanceStride(self.partnerStride, steps, dt) -- 386
	self.strideTick = p.ticks -- 387
	self:updateSlide(dt, steps, p, self.playerStride.speed) -- 388
	local wasGrounded = self.anim.player.wasOnGround -- 390
	self.anim.player:update( -- 391
		dt, -- 392
		p.player, -- 393
		self.playerStride.cycle, -- 394
		self.playerStride.speed, -- 395
		self.playerStride.effort, -- 396
		p.player.covered or p.coverHug, -- 397
		self.anim.footstepCues -- 398
	) -- 398
	if wasGrounded and not self.anim.player.wasOnGround and p.player.vy > 40 then -- 400
		if p.childMode then -- 401
			self.ribbons:impulseChild(-p.player.facing * 70, -140) -- 401
		else -- 401
			self.ribbons:impulseSoldier(-p.player.facing * 80, -150) -- 402
		end -- 402
	elseif not wasGrounded and self.anim.player.wasOnGround then -- 403
		if p.childMode then -- 404
			self.ribbons:impulseChild(-p.player.facing * 90, 120) -- 404
		else -- 404
			self.ribbons:impulseSoldier(-p.player.facing * 110, 135) -- 405
		end -- 405
	end -- 405
	self.anim.partner:update( -- 408
		dt, -- 409
		p.partner, -- 410
		self.partnerStride.cycle, -- 411
		self.partnerStride.speed, -- 412
		self.partnerStride.effort, -- 413
		p.partner.covered, -- 414
		self.anim.footstepCues -- 415
	) -- 415
	self.anim:updateEnemiesAndNpcs(dt, p) -- 417
end -- 334
function ActorsRenderer.prototype.slidePhase(self, a) -- 420
	local remaining = math.max(0, a.rollT - self.slideRemainder) -- 421
	return self.slideDuration > 0 and 1 - remaining / self.slideDuration or 0 -- 422
end -- 420
function ActorsRenderer.prototype.updateSlide(self, dt, steps, p, speed) -- 425
	local a = p.player -- 426
	local slidingActive = not p.childMode and a.rollT > 0 -- 427
	local progress = 0 -- 428
	if slidingActive then -- 429
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 430
			0, -- 431
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 431
		) -- 431
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 432
		progress = self:slidePhase(a) -- 433
		self.dustCooldown = self.dustCooldown - dt -- 434
		if a.onGround and speed > 8 and progress >= 0.14 and progress < 0.78 and self.dustCooldown <= 0 then -- 435
			local ____self_slideDust_4 = self.slideDust -- 436
			____self_slideDust_4[#____self_slideDust_4 + 1] = { -- 436
				x = a.x + a.facing * a.h * 0.34, -- 437
				y = a.y, -- 438
				depth = a.depth, -- 439
				facing = a.facing, -- 440
				life = DUST_LIFE -- 441
			} -- 441
			self.dustCooldown = 0.036 -- 443
		end -- 443
	else -- 443
		self.slideDuration = 0 -- 446
		self.slideRemainder = 0 -- 447
		self.dustCooldown = 0 -- 448
	end -- 448
	self.anim:updateSlideGhosts(dt, a, slidingActive, progress) -- 450
	local write = 0 -- 451
	for ____, dust in ipairs(self.slideDust) do -- 452
		dust.life = dust.life - dt -- 453
		if dust.life > 0 then -- 454
			self.slideDust[write + 1] = dust -- 455
			write = write + 1 -- 456
		end -- 456
	end -- 456
	__TS__ArraySetLength(self.slideDust, write) -- 459
end -- 425
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 462
	if p.paused then -- 470
		self.lastRibbonDt = 0 -- 470
	end -- 470
	self.muzzleValid = false -- 471
	self:drawSlideDust(fgGlow, assets, p, cam) -- 472
	self:drawSlideAfterimages(fgGlow, assets, p, cam) -- 473
	local i = 0 -- 475
	do -- 475
		i = 0 -- 476
		while i < #p.enemies do -- 476
			self:drawEnemy( -- 477
				fgDraw, -- 477
				fgGlow, -- 477
				assets, -- 477
				p.enemies[i + 1], -- 477
				i, -- 477
				p, -- 477
				cam -- 477
			) -- 477
			i = i + 1 -- 476
		end -- 476
	end -- 476
	if (p.room.key == "village" or p.room.key == "tutorial") and p.room.scavenger ~= nil then -- 480
		self:drawScavenger( -- 481
			fgDraw, -- 481
			fgGlow, -- 481
			assets, -- 481
			p, -- 481
			cam -- 481
		) -- 481
	end -- 481
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 484
		self:drawDog( -- 485
			fgDraw, -- 485
			fgGlow, -- 485
			assets, -- 485
			p, -- 485
			cam -- 485
		) -- 485
	end -- 485
	if p.partner.alive and not (pose and pose.partner) then -- 488
		local partnerIsChild = p.partner.w <= 28 -- 489
		if partnerIsChild then -- 490
			self:drawXiaoman( -- 491
				fgDraw, -- 491
				fgGlow, -- 491
				assets, -- 491
				p.partner, -- 491
				p, -- 491
				cam, -- 491
				false -- 491
			) -- 491
		else -- 491
			self:drawZhouShu( -- 493
				fgDraw, -- 493
				fgGlow, -- 493
				assets, -- 493
				p.partner, -- 493
				p, -- 493
				cam, -- 493
				false -- 493
			) -- 493
		end -- 493
	end -- 493
	if p.player.alive then -- 497
		if p.childMode then -- 498
			self:drawXiaoman( -- 499
				fgDraw, -- 499
				fgGlow, -- 499
				assets, -- 499
				p.player, -- 499
				p, -- 499
				cam, -- 499
				true -- 499
			) -- 499
		else -- 499
			self:drawZhouShu( -- 501
				fgDraw, -- 501
				fgGlow, -- 501
				assets, -- 501
				p.player, -- 501
				p, -- 501
				cam, -- 501
				true, -- 501
				pose and pose.player -- 501
			) -- 501
		end -- 501
	end -- 501
	self.lastRibbonDt = 0 -- 504
	self.shotOrigin = nil -- 505
end -- 462
function ActorsRenderer.prototype.drawSlideAfterimages(self, fgGlow, assets, p, cam) -- 509
	local ghosts = self.anim.slideGhosts -- 510
	if #ghosts == 0 then -- 511
		return -- 512
	end -- 512
	local depthEnabled = p.room.depth ~= nil -- 514
	local a = p.player -- 515
	do -- 515
		local i = 0 -- 516
		while i < #ghosts do -- 516
			local g = ghosts[i + 1] -- 517
			local k = g.life / g.maxLife -- 518
			local dScale = cam:depthScale(g.depth, depthEnabled) -- 519
			local gx = cam:sx(g.x) -- 520
			local gy = cam:sy(g.y, g.depth) -- 521
			local W = cam:len(a.w) * dScale -- 522
			local H = cam:len(SOLDIER_STAND_H) * dScale -- 523
			local layer = depthEnabled and depthOrder(g.depth, 3) or 3 -- 524
			assets:tryPlaceSlide( -- 525
				"actor_soldier_ghost_" .. tostring(i), -- 525
				gx, -- 525
				gy, -- 525
				W, -- 525
				H, -- 525
				g.progress, -- 525
				{ -- 525
					facing = g.facing, -- 526
					layer = layer, -- 527
					color = Color(138, 174, 212, 255), -- 528
					opacity = k * 0.36 -- 529
				} -- 529
			) -- 529
			if k > 0.45 then -- 532
				local sx = gx - g.facing * cam:len(10) * dScale -- 533
				local sy = gy + cam:len(5 + i % 2 * 8) * dScale -- 534
				fgGlow:drawSegment( -- 535
					Vec2(sx, sy), -- 536
					Vec2( -- 537
						sx - g.facing * cam:len(22 * k) * dScale, -- 537
						sy + cam:len(1.5) -- 537
					), -- 537
					1.2, -- 538
					Color( -- 539
						186, -- 539
						206, -- 539
						224, -- 539
						math.floor(92 * k + 0.5) -- 539
					) -- 539
				) -- 539
			end -- 539
			i = i + 1 -- 516
		end -- 516
	end -- 516
end -- 509
function ActorsRenderer.prototype.drawSlideDust(self, draw, assets, p, cam) -- 545
	local depthEnabled = p.room.depth ~= nil -- 546
	do -- 546
		local i = 0 -- 547
		while i < #self.slideDust do -- 547
			local dust = self.slideDust[i + 1] -- 548
			local alpha = dust.life / DUST_LIFE -- 549
			local spread = 1 - alpha -- 550
			local dScale = cam:depthScale(dust.depth, depthEnabled) -- 551
			local x = cam:sx(dust.x - dust.facing * spread * 17) -- 552
			local y = cam:sy(dust.y + 1.5 + spread * 2, dust.depth) -- 553
			local dustSz = cam:len(14 + spread * 16) * dScale -- 554
			local clip = SLIDE_DUST_CLIPS[(spread < 0.45 and 0 or 1) + 1] -- 555
			if not assets:tryPlacePath( -- 556
				clip, -- 556
				"slide_dust_" .. tostring(i), -- 556
				x, -- 556
				y, -- 556
				dustSz * 1.25, -- 556
				dustSz, -- 556
				{ -- 556
					anchorX = 0.5, -- 557
					anchorY = 0, -- 558
					preserveAspect = true, -- 559
					facing = dust.facing, -- 560
					opacity = alpha * 0.85, -- 561
					layer = depthEnabled and depthOrder(dust.depth, 5) or 6 -- 562
				} -- 562
			) then -- 562
				draw:drawEllipse( -- 564
					Vec2(x, y), -- 564
					cam:len(5 + spread * 7), -- 564
					cam:len(1.5 + spread * 2), -- 564
					Color(166, 147, 124, 170 * alpha) -- 565
				) -- 565
			end -- 565
			if spread < 0.45 then -- 567
				draw:drawDot( -- 569
					Vec2( -- 570
						x - dust.facing * cam:len(4 * spread), -- 570
						y + cam:len(2 + spread * 5) -- 570
					), -- 570
					1.3, -- 571
					Color( -- 572
						238, -- 572
						186, -- 572
						112, -- 572
						math.floor(148 * alpha + 0.5) -- 572
					) -- 572
				) -- 572
			end -- 572
			i = i + 1 -- 547
		end -- 547
	end -- 547
end -- 545
function ActorsRenderer.prototype.supportGroundY(self, p, a) -- 579
	local half = a.w * 0.5 -- 580
	local g = 0 -- 581
	local i = 0 -- 582
	do -- 582
		i = 0 -- 583
		while i < #p.room.floors do -- 583
			local f = p.room.floors[i + 1] -- 584
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) then -- 585
				g = f.y -- 587
			end -- 587
			i = i + 1 -- 583
		end -- 583
	end -- 583
	do -- 583
		i = 0 -- 590
		while i < #p.boxes do -- 590
			do -- 590
				local b = p.boxes[i + 1] -- 591
				if b.broken == true or b.hidden == true or b.soft == true then -- 592
					goto __continue62 -- 593
				end -- 593
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 595
					g = b.y1 -- 597
				end -- 597
			end -- 597
			::__continue62:: -- 597
			i = i + 1 -- 590
		end -- 590
	end -- 590
	return g -- 600
end -- 579
function ActorsRenderer.prototype.drawGroundedShadow(self, overlayDraw, assets, shadowKey, cx, by, shadowY, wPx, airHeightWorld, actorLayer, depthScale, isControlled) -- 603
	local airborne = airHeightWorld > 1.5 -- 616
	local heightShrink = airborne and math.max(0.54, 1 / (1 + airHeightWorld / 82)) or 1 -- 617
	local shW = math.max(16, wPx * 1.48 * heightShrink) -- 618
	local shH = math.max(6, wPx * 0.42 * heightShrink) -- 619
	assets:tryPlace( -- 620
		airborne and "dp_shadow_air" or "dp_shadow_contact", -- 620
		shadowKey, -- 620
		cx, -- 620
		shadowY + 1, -- 620
		shW, -- 620
		shH, -- 620
		{layer = actorLayer - 1, opacity = airborne and 0.88 or (isControlled and 0.92 or 0.82)} -- 620
	) -- 620
	if airborne then -- 624
		local tickTop = math.min( -- 625
			by - 2, -- 625
			shadowY + math.max(6, (by - shadowY) * 0.35) -- 625
		) -- 625
		if tickTop > shadowY + 3 then -- 626
			overlayDraw:drawSegment( -- 627
				Vec2(cx, shadowY + 2), -- 627
				Vec2(cx, tickTop), -- 627
				1.1, -- 627
				Color(148, 178, 202, 118) -- 627
			) -- 627
		end -- 627
	elseif isControlled then -- 629
		local rx = shW * 0.38 -- 630
		local ry = math.max(2.2, shH * 0.32) -- 631
		local ring = {} -- 632
		do -- 632
			local i = 0 -- 633
			while i < 12 do -- 633
				local ang = i / 12 * math.pi * 2 -- 634
				ring[#ring + 1] = Vec2( -- 635
					cx + math.cos(ang) * rx, -- 635
					shadowY + 1 + math.sin(ang) * ry -- 635
				) -- 635
				i = i + 1 -- 633
			end -- 633
		end -- 633
		overlayDraw:drawPolygon( -- 637
			ring, -- 637
			Color(0, 0, 0, 0), -- 637
			0.9, -- 637
			Color( -- 637
				146, -- 637
				178, -- 637
				200, -- 637
				math.floor(74 * depthScale + 0.5) -- 637
			) -- 637
		) -- 637
	end -- 637
end -- 603
function ActorsRenderer.prototype.drawZhouShu(self, fgDraw, fgGlow, assets, a, p, cam, isControlled, bodyPlaced) -- 642
	if bodyPlaced == nil then -- 650
		bodyPlaced = false -- 650
	end -- 650
	local cx = cam:sx(a.x) -- 652
	local by = cam:sy(a.y, a.depth) -- 653
	local depthEnabled = p.room.depth ~= nil -- 654
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 655
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 656
	local airH = math.max(0, a.y - groundY) -- 657
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 658
	local H = cam:len(SOLDIER_STAND_H) * dScale -- 659
	local W = cam:len(a.w) * dScale -- 660
	local f = a.facing -- 661
	local speed = math.max( -- 662
		math.abs(a.vx), -- 662
		math.abs(a.depthSpeed) -- 662
	) -- 662
	local motion = isControlled and self.anim.player or self.anim.partner -- 663
	local juice = motion:sampleJuice(cam.ppu) -- 664
	local drawX = cx + juice.offsetX * dScale -- 665
	local actorLayer = depthEnabled and depthOrder(a.depth, 4) or 4 -- 666
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 667
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 668
	local tone = math.floor(255 * shadeMul + 0.5) -- 669
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 670
		tone, -- 670
		tone, -- 670
		math.min(255, tone + 8), -- 670
		255 -- 670
	) or nil -- 670
	local hitTint = juice.hitFlash > 0.72 and Color(255, 246, 236, 255) or (juice.hitFlash > 0.12 and Color( -- 672
		255, -- 675
		math.floor(226 - 44 * juice.hitFlash + 0.5), -- 675
		math.floor(206 - 52 * juice.hitFlash + 0.5), -- 675
		255 -- 675
	) or depthTint) -- 676
	self:drawGroundedShadow( -- 678
		fgDraw, -- 678
		assets, -- 678
		"shadow_soldier", -- 678
		cx, -- 678
		by, -- 678
		shadowY, -- 678
		W, -- 678
		airH, -- 678
		actorLayer, -- 678
		dScale, -- 678
		isControlled -- 678
	) -- 678
	if bodyPlaced then -- 679
		self.ribbons:updateAndDrawSoldier( -- 681
			fgDraw, -- 682
			cam, -- 682
			self.lastRibbonDt, -- 682
			a.x, -- 682
			a.y, -- 682
			a.h, -- 682
			a.depth, -- 682
			f, -- 682
			dScale, -- 682
			shadeMul, -- 682
			(a.covered or p.coverHug) and 0.85 or 1 -- 683
		) -- 683
		return -- 685
	end -- 685
	local slot = "soldier_idle" -- 688
	local animClip = "" -- 689
	local frame = 0 -- 690
	local facing = f -- 691
	local extraScaleY = 1 -- 692
	local crouchRibbonMul = 1 -- 693
	local step = math.floor(self.animTime * 10) -- 694
	local ____isControlled_9 -- 695
	if isControlled then -- 695
		____isControlled_9 = self.playerStride -- 695
	else -- 695
		____isControlled_9 = self.partnerStride -- 695
	end -- 695
	local gait = ____isControlled_9 -- 695
	local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 697
	local canAimDecouple = isControlled and not peacefulRoom and p.ticks >= self.hitUntil and a.rollT <= 0 and not p.gripping and not (a.covered or p.coverHug) and p.escort.state ~= "calming" and p.phase ~= "prologue-give" and p.phase ~= "gate-send" and a.onGround and (p.ticks < self.shotUntil or motion.aimHoldTimer > 0.02) -- 698
	if canAimDecouple then -- 710
		local aimFace = motion.aimFacing -- 712
		local runningNow = (gait and gait.speed or 0) > 10 -- 713
		local rawCycle = gait ~= nil and gait.cycle or 0 -- 714
		local effCycle = motion.backpedaling and 1 - rawCycle % 1 or rawCycle % 1 -- 715
		local lowerIdx = math.floor(effCycle * 8) % 8 -- 716
		local bodyClip = runningNow and ZS_AIM_LOWER_CLIPS[lowerIdx + 1] or ZS_AIM_STAND_BODY -- 717
		local bodyPlacedOk = assets:tryPlacePath( -- 719
			bodyClip, -- 719
			"actor_soldier", -- 719
			drawX, -- 719
			by, -- 719
			H, -- 719
			H, -- 719
			{ -- 719
				anchorX = 0.5, -- 720
				anchorY = 0, -- 721
				preserveAspect = true, -- 722
				refHeight = SOLDIER_REF_H, -- 723
				facing = aimFace, -- 724
				angle = juice.angleOffset, -- 725
				scaleXMul = juice.scaleXMul, -- 726
				scaleYMul = juice.scaleYMul, -- 727
				color = hitTint, -- 728
				layer = actorLayer -- 729
			} -- 729
		) -- 729
		local wep = p.equippedWeapon -- 733
		local armsClip = wep == "lantern_gun" and ZS_AIM_ARMS_LANTERN or (wep == "echo_gun" and ZS_AIM_ARMS_ECHO or ZS_AIM_ARMS_MUSKET) -- 734
		local recoilK = motion.recoilSpring * motion.recoilSpring -- 737
		local pitchDeg = math.max( -- 738
			-45, -- 738
			math.min(55, motion.aimAngleDeg + recoilK * 7.5) -- 738
		) -- 738
		local pitchRad = pitchDeg * (math.pi / 180) -- 739
		local kickWorld = recoilK * 5.2 -- 740
		local bodyAngle = juice.angleOffset * (math.pi / 180) -- 743
		local shoulderX = -aimFace * cam:len(1.2) * dScale * juice.scaleXMul -- 744
		local shoulderY = H * 0.672 * juice.scaleYMul -- 745
		local kick = cam:len(kickWorld) * dScale -- 746
		local shScreenX = math.floor(drawX + 0.5) + shoulderX * math.cos(bodyAngle) + shoulderY * math.sin(bodyAngle) - aimFace * math.cos(pitchRad) * kick -- 747
		local shScreenY = math.floor(by + 0.5) + shoulderY * math.cos(bodyAngle) - shoulderX * math.sin(bodyAngle) - math.sin(pitchRad) * kick -- 749
		local armsTargetH = H * (76 / 198) -- 751
		local armsTargetW = armsTargetH * (172 / 76) -- 752
		local spriteAngle = aimFace > 0 and -pitchDeg or pitchDeg -- 754
		local armsPlaced = bodyPlacedOk and assets:tryPlacePath( -- 756
			armsClip, -- 756
			"actor_soldier_arms", -- 756
			shScreenX, -- 756
			shScreenY, -- 756
			armsTargetW, -- 756
			armsTargetH, -- 756
			{ -- 756
				anchorX = 38 / 172, -- 757
				anchorY = 34 / 76, -- 758
				preserveAspect = true, -- 759
				facing = aimFace, -- 760
				angle = spriteAngle, -- 761
				scaleXMul = juice.scaleXMul, -- 762
				scaleYMul = juice.scaleYMul, -- 763
				color = hitTint, -- 764
				layer = actorLayer + 1 -- 765
			} -- 765
		) -- 765
		if bodyPlacedOk and armsPlaced then -- 768
			local barrelX = H * (125 / 198) * juice.scaleXMul -- 770
			local barrelY = H * (13 / 198) * juice.scaleYMul -- 771
			local tipX = math.floor(shScreenX + 0.5) + aimFace * (math.cos(pitchRad) * barrelX - math.sin(pitchRad) * barrelY) -- 772
			local tipY = math.floor(shScreenY + 0.5) + math.sin(pitchRad) * barrelX + math.cos(pitchRad) * barrelY -- 773
			self.muzzleWorldX = a.x + (tipX - cx) / cam.ppu -- 774
			self.muzzleWorldY = a.y + (tipY - by) / cam.ppu -- 775
			self.muzzleValid = true -- 776
			if self.shotOrigin ~= nil then -- 777
				self.shotOrigin.x = self.muzzleWorldX -- 778
				self.shotOrigin.y = self.muzzleWorldY + a.depth * DEPTH_Y_SCALE -- 779
			end -- 779
			self.ribbons:updateAndDrawSoldier( -- 781
				fgDraw, -- 782
				cam, -- 782
				self.lastRibbonDt, -- 782
				a.x, -- 782
				a.y, -- 782
				a.h, -- 782
				a.depth, -- 782
				aimFace, -- 782
				dScale, -- 782
				shadeMul, -- 782
				1 -- 782
			) -- 782
			if juice.hitFlash > 0.35 then -- 784
				fillRadialGlow( -- 785
					fgGlow, -- 785
					drawX, -- 785
					by + H * 0.56, -- 785
					H * 0.38, -- 785
					H * 0.44, -- 785
					Color( -- 786
						255, -- 786
						232, -- 786
						208, -- 786
						math.floor(86 * juice.hitFlash + 0.5) -- 786
					), -- 786
					Color(214, 72, 56, 0), -- 786
					12 -- 786
				) -- 786
			end -- 786
			return -- 788
		end -- 788
	end -- 788
	if isControlled and p.ticks < self.hitUntil then -- 792
		slot = "soldier_hit" -- 793
		local elapsed = math.max(0, p.ticks - self.hitStartTick) -- 794
		animClip = ZS_HIT_CLIPS[(elapsed < 7 and 0 or 1) + 1] -- 795
	elseif a.rollT > 0 then -- 796
		slot = "soldier_slide" -- 797
		local progress = self:slidePhase(a) -- 798
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 799
		crouchRibbonMul = progress > 0.12 and progress < 0.82 and 0.58 or 0.82 -- 800
	elseif p.phase == "prologue-give" then -- 801
		slot = "soldier_offer" -- 802
		crouchRibbonMul = 0.74 -- 803
		facing = p.partner.x >= a.x and 1 or -1 -- 804
	elseif isControlled and p.gripping then -- 805
		slot = "soldier_push" -- 806
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 807
		local pushIdx = self.cartMoving and math.floor(motion.pushCycle * 4) % 4 or 0 -- 808
		animClip = ZS_PUSH_CLIPS[pushIdx + 1] -- 809
		frame = self.cartMoving and step or 0 -- 810
		crouchRibbonMul = 0.85 -- 811
	elseif isControlled and p.escort.state == "calming" then -- 812
		slot = "soldier_knock" -- 813
		local calm = p.escort.calmTick -- 814
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 815
		crouchRibbonMul = 0.65 -- 816
	else -- 816
		local ____temp_14 = p.phase == "gate-send" -- 817
		if ____temp_14 then -- 817
			local ____opt_12 = p.room.story -- 817
			____temp_14 = (____opt_12 and ____opt_12.gate) ~= nil -- 817
		end -- 817
		if ____temp_14 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 817
			slot = "soldier_hold" -- 819
		elseif isControlled and p.ticks < self.shotUntil then -- 820
			local running = speed > 8 -- 821
			slot = running and "soldier_fire_move" or "soldier_fire" -- 822
			frame = running and step or 0 -- 823
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 824
			if not running then -- 825
				local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 826
				local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 11 and 2 or 3)) -- 827
				animClip = ZS_FIRE_CLIPS[fIdx + 1] -- 828
			end -- 828
		elseif a.covered or isControlled and p.coverHug then -- 830
			slot = "soldier_cover" -- 831
			animClip = ZS_COVER_CLIPS[math.floor(motion.coverTime * 2.2) % 2 + 1] -- 832
			extraScaleY = 1 + math.sin(motion.coverTime * 3.1) * 0.012 -- 833
			crouchRibbonMul = 0.73 -- 834
		elseif not a.onGround then -- 835
			local jIdx = a.vy > 80 and 0 or (a.vy > -65 and 1 or 2) -- 836
			animClip = ZS_JUMP_CLIPS[jIdx + 1] -- 837
		elseif motion.landTimer > 0.03 then -- 838
			animClip = motion.landMoving and ZS_LAND_RUN_CLIP or ZS_JUMP_CLIPS[4] -- 839
			crouchRibbonMul = 0.88 -- 840
		elseif motion.locoState == "brake" then -- 841
			animClip = motion.brakeTimer > 0.075 and "assets/art/actors_zhoushu_anim.clip|zs_brake_0" or "assets/art/actors_zhoushu_anim.clip|zs_brake_1" -- 842
		elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 843
			animClip = ZS_TURN_CLIPS[(motion.turnSkidTimer > 0.055 and 0 or 1) + 1] -- 844
		elseif (gait and gait.speed or 0) > 8 then -- 845
			slot = "soldier_run" -- 846
			frame = step -- 847
		elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 848
			local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 849
			if beat >= 0 then -- 850
				animClip = ZS_IDLE_CLIPS[beat + 1] -- 851
			end -- 851
			extraScaleY = 1 + math.sin(motion.idleTime * 2.4) * 0.008 -- 853
		end -- 853
	end -- 853
	local slideProg = a.rollT > 0 and self:slidePhase(a) or 0 -- 856
	local slideSquashX = a.rollT > 0 and slideProg < 0.2 and 1.07 or 1 -- 857
	local slideSquashY = a.rollT > 0 and slideProg < 0.2 and 0.93 or 1 -- 858
	local gateWounded = isControlled and p.room.key == "gate" and (p.phase == "gate-hold" or p.phase == "gate-send") and p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 861
	local limpY = 0 -- 866
	local limpAngle = 0 -- 867
	if gateWounded and a.onGround and a.rollT <= 0 then -- 868
		local moving = (gait and gait.speed or 0) > 8 -- 869
		if moving and gait ~= nil then -- 870
			local phase = gait.cycle % 1 -- 871
			local dip = math.max( -- 872
				0, -- 872
				math.sin(phase * math.pi * 2) -- 872
			) -- 872
			limpY = -dip * cam:len(3.4) * dScale -- 873
			limpAngle = facing * (2.6 + dip * 3.8) -- 874
		else -- 874
			local gasp = math.sin(self.animTime * 5.2) -- 876
			limpAngle = facing * (3.2 + gasp * 1.1) -- 877
			extraScaleY = extraScaleY * (0.985 + gasp * 0.014) -- 878
		end -- 878
	end -- 878
	local drawY = by + limpY -- 881
	local pose = { -- 883
		facing = facing, -- 884
		frame = frame, -- 885
		layer = actorLayer, -- 886
		angle = juice.angleOffset + limpAngle, -- 887
		scaleXMul = juice.scaleXMul * slideSquashX, -- 888
		scaleYMul = juice.scaleYMul * extraScaleY * slideSquashY, -- 889
		color = hitTint -- 890
	} -- 890
	local sliding = slot == "soldier_slide" and assets:tryPlaceSlide( -- 892
		"actor_soldier", -- 893
		drawX, -- 893
		drawY, -- 893
		W, -- 893
		H, -- 893
		slideProg, -- 893
		pose -- 893
	) -- 893
	local running = animClip == "" and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 894
		"soldier", -- 896
		"actor_soldier", -- 896
		drawX, -- 896
		drawY, -- 896
		W, -- 896
		H, -- 896
		gait.cycle, -- 896
		pose, -- 896
		gait.effort -- 896
	) -- 896
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 897
		animClip, -- 897
		"actor_soldier", -- 897
		drawX, -- 897
		drawY, -- 897
		H, -- 897
		H, -- 897
		{ -- 897
			anchorX = 0.5, -- 898
			anchorY = 0, -- 899
			preserveAspect = true, -- 900
			refHeight = SOLDIER_REF_H, -- 901
			facing = facing, -- 902
			angle = juice.angleOffset + limpAngle, -- 903
			scaleXMul = juice.scaleXMul, -- 904
			scaleYMul = juice.scaleYMul * extraScaleY, -- 905
			color = hitTint, -- 906
			layer = actorLayer -- 907
		} -- 907
	) -- 907
	if sliding or running or placedAnim or assets:tryPlace( -- 909
		slot, -- 909
		"actor_soldier", -- 909
		drawX, -- 909
		drawY, -- 909
		W, -- 909
		H, -- 909
		pose -- 909
	) then -- 909
		local ribbonOpacity = (a.rollT > 0 or slot == "soldier_hit" or slot == "soldier_offer" or slot == "soldier_knock" or slot == "soldier_cover") and 0 or 1 -- 911
		self.ribbons:updateAndDrawSoldier( -- 914
			fgDraw, -- 915
			cam, -- 915
			self.lastRibbonDt, -- 915
			a.x, -- 915
			a.y, -- 915
			a.h, -- 915
			a.depth, -- 915
			facing, -- 915
			dScale, -- 915
			shadeMul, -- 915
			crouchRibbonMul, -- 915
			ribbonOpacity -- 915
		) -- 915
		if gateWounded and a.onGround then -- 917
			local dropPhase = self.animTime * 1.45 % 1 -- 918
			local legX = drawX - facing * W * 0.14 -- 919
			local legY = drawY + H * (0.28 - dropPhase * 0.24) -- 920
			local dropAlpha = math.floor(188 * (1 - dropPhase * 0.65) + 0.5) -- 921
			fgDraw:drawDot( -- 922
				Vec2(legX, legY), -- 922
				math.max(1.4, 2.2 * dScale), -- 922
				Color(156, 36, 38, dropAlpha) -- 922
			) -- 922
			fgDraw:drawEllipse( -- 923
				Vec2(cx - facing * W * 0.08, shadowY + 1), -- 923
				W * 0.24, -- 923
				math.max(1.5, W * 0.08), -- 923
				Color(118, 26, 30, 128) -- 923
			) -- 923
		end -- 923
		if juice.hitFlash > 0.35 then -- 925
			fillRadialGlow( -- 926
				fgGlow, -- 926
				drawX, -- 926
				drawY + H * 0.56, -- 926
				H * 0.38, -- 926
				H * 0.44, -- 926
				Color( -- 927
					255, -- 927
					232, -- 927
					208, -- 927
					math.floor(86 * juice.hitFlash + 0.5) -- 927
				), -- 927
				Color(214, 72, 56, 0), -- 927
				12 -- 927
			) -- 927
		end -- 927
		return -- 929
	end -- 929
	fgDraw:drawRect( -- 931
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 931
		Color(32, 46, 66, 220) -- 931
	) -- 931
end -- 642
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 935
	local cx = cam:sx(a.x) -- 944
	local by = cam:sy(a.y, a.depth) -- 945
	local depthEnabled = p.room.depth ~= nil -- 946
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 947
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 948
	local airH = math.max(0, a.y - groundY) -- 949
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 950
	local standH = cam:len(CHILD_STAND_H) * dScale -- 953
	local H = cam:len(a.h) * dScale -- 954
	local W = cam:len(a.w) * dScale -- 955
	local f = a.facing -- 956
	local speed = math.max( -- 957
		math.abs(a.vx), -- 957
		math.abs(a.depthSpeed) -- 957
	) -- 957
	local ____isControlled_23 -- 958
	if isControlled then -- 958
		____isControlled_23 = self.playerStride -- 958
	else -- 958
		____isControlled_23 = self.partnerStride -- 958
	end -- 958
	local gait = ____isControlled_23 -- 958
	local motion = isControlled and self.anim.player or self.anim.partner -- 959
	local juice = motion:sampleJuice(cam.ppu) -- 960
	local actorLayer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 961
	local afraid = not isControlled and p.escort.fear > 0 -- 963
	local gateWorried = not isControlled and p.room.key == "gate" and (p.phase == "gate-hold" or p.phase == "gate-send") and p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp and speed < 8 -- 964
	local slot = "child_idle" -- 970
	local animClip = "" -- 971
	local frame = 0 -- 972
	local extraScaleY = 1 -- 973
	local shiverX = 0 -- 974
	local step = math.floor(self.animTime * 10) -- 975
	local nearCover = __TS__ArraySome( -- 976
		p.room.solids, -- 976
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 976
			math.abs(a.x - solid.x), -- 979
			math.abs(a.x - solid.x - solid.w) -- 979
		) <= 30 end -- 979
	) -- 979
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 981
		slot = "child_knock" -- 982
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 983
		slot = "child_offer" -- 985
	elseif isControlled and p.ticks < self.throwUntil then -- 986
		slot = "child_throw" -- 987
		if p.ticks - self.throwStartTick < 7 then -- 988
			animClip = XM_THROW_REL_CLIP -- 989
		end -- 989
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 991
		slot = "child_aim" -- 992
	elseif isControlled and p.gripping then -- 993
		slot = "child_pull" -- 994
		if self.cartMoving then -- 995
			local pBeat = math.floor(motion.pushCycle * 4) % 4 -- 996
			if pBeat == 1 or pBeat == 3 then -- 997
				animClip = XM_PULL_MID_CLIP -- 998
			else -- 998
				frame = pBeat == 2 and 1 or 0 -- 1000
			end -- 1000
		end -- 1000
	elseif gateWorried then -- 1003
		slot = p.phase == "gate-send" and "child_peek" or "child_fear" -- 1005
		shiverX = math.sin(self.animTime * (p.phase == "gate-send" and 28 or 38)) * (p.phase == "gate-send" and 1.15 or 1.35) -- 1006
		if p.phase == "gate-send" then -- 1007
			animClip = math.floor(self.animTime * 4.5) % 2 == 1 and XM_PEEK_B_CLIP or "" -- 1008
		elseif math.floor(self.animTime * 6.5) % 2 == 1 then -- 1009
			animClip = XM_FEAR_B_CLIP -- 1010
		end -- 1010
		extraScaleY = 1 + math.sin(self.animTime * 6.2) * 0.016 -- 1012
	elseif afraid and p.escort.state == "frozen" then -- 1013
		slot = "child_fear" -- 1014
		shiverX = math.sin(self.animTime * 42) * 1.4 -- 1015
		if math.floor(self.animTime * 7) % 2 == 1 then -- 1016
			animClip = XM_FEAR_B_CLIP -- 1017
		end -- 1017
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 1019
		slot = "child_peek" -- 1021
		if math.floor(self.animTime * 2.2) % 2 == 1 then -- 1022
			animClip = XM_PEEK_B_CLIP -- 1023
		end -- 1023
	elseif a.crouch then -- 1025
		slot = "child_crouch" -- 1026
		local crawlIdx = speed > 6 and math.floor(motion.crouchCycle * 6) % 6 or 0 -- 1027
		animClip = XM_CRAWL_CLIPS[crawlIdx + 1] -- 1028
		frame = speed > 8 and step or 0 -- 1029
	elseif not a.onGround then -- 1030
		local jIdx = a.vy > 75 and 0 or (a.vy > -60 and 1 or 2) -- 1031
		animClip = XM_JUMP_CLIPS[jIdx + 1] -- 1032
	elseif motion.landTimer > 0.03 then -- 1033
		animClip = motion.landMoving and XM_LAND_RUN_CLIP or XM_JUMP_CLIPS[4] -- 1034
	elseif motion.locoState == "brake" then -- 1035
		animClip = "assets/art/actors_xiaoman_anim.clip|xm_brake_0" -- 1036
	elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 1037
		animClip = XM_TURN_CLIP -- 1038
	elseif (gait and gait.speed or 0) > 8 then -- 1039
		slot = "child_run" -- 1040
		frame = step -- 1041
	elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 1042
		local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 1043
		if beat >= 0 then -- 1044
			animClip = XM_IDLE_CLIPS[beat + 1] -- 1045
		end -- 1045
		extraScaleY = 1 + math.sin(motion.idleTime * 2.8) * 0.01 -- 1047
	end -- 1047
	local facing = gateWorried and (p.player.x < a.x and -1 or 1) or (slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f) -- 1050
	local drawX = cx + (juice.offsetX + shiverX) * dScale -- 1053
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 1054
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 1055
	local tone = math.floor(255 * shadeMul + 0.5) -- 1056
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 1057
		tone, -- 1057
		tone, -- 1057
		math.min(255, tone + 6), -- 1057
		255 -- 1057
	) or nil -- 1057
	local pose = { -- 1058
		facing = facing, -- 1059
		frame = frame, -- 1060
		layer = actorLayer, -- 1061
		angle = juice.angleOffset, -- 1062
		scaleXMul = juice.scaleXMul, -- 1063
		scaleYMul = juice.scaleYMul * extraScaleY, -- 1064
		color = depthTint -- 1065
	} -- 1065
	self:drawGroundedShadow( -- 1067
		fgDraw, -- 1067
		assets, -- 1067
		"shadow_child", -- 1067
		cx, -- 1067
		by, -- 1067
		shadowY, -- 1067
		W, -- 1067
		airH, -- 1067
		actorLayer, -- 1067
		dScale, -- 1067
		isControlled -- 1067
	) -- 1067
	local running = animClip == "" and (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 1068
		"child", -- 1070
		"actor_child", -- 1070
		drawX, -- 1070
		by, -- 1070
		W, -- 1070
		standH, -- 1070
		gait.cycle, -- 1070
		pose, -- 1070
		gait.effort -- 1070
	) -- 1070
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 1071
		animClip, -- 1071
		"actor_child", -- 1071
		drawX, -- 1071
		by, -- 1071
		standH, -- 1071
		standH, -- 1071
		{ -- 1071
			anchorX = 0.5, -- 1072
			anchorY = 0, -- 1073
			preserveAspect = true, -- 1074
			refHeight = CHILD_REF_H, -- 1075
			facing = facing, -- 1076
			angle = juice.angleOffset, -- 1077
			scaleXMul = juice.scaleXMul, -- 1078
			scaleYMul = juice.scaleYMul * extraScaleY, -- 1079
			color = depthTint, -- 1080
			layer = actorLayer -- 1081
		} -- 1081
	) -- 1081
	if running or placedAnim or assets:tryPlace( -- 1083
		slot, -- 1083
		"actor_child", -- 1083
		drawX, -- 1083
		by, -- 1083
		W, -- 1083
		standH, -- 1083
		pose -- 1083
	) then -- 1083
		local ribbonVisualH = a.crouch and 28 or ((slot == "child_fear" or slot == "child_peek") and 40 or CHILD_STAND_H) -- 1084
		self.ribbons:updateAndDrawChild( -- 1087
			fgDraw, -- 1088
			cam, -- 1088
			self.lastRibbonDt, -- 1088
			a.x, -- 1088
			a.y, -- 1088
			ribbonVisualH, -- 1088
			a.depth, -- 1088
			facing, -- 1088
			dScale, -- 1088
			shadeMul, -- 1088
			a.crouch -- 1088
		) -- 1088
		if afraid then -- 1090
			local px = math.max(0.5, cam.viewH / 720) -- 1091
			local fearTopH = slot == "child_fear" and standH * 0.72 or H -- 1092
			self:drawFear( -- 1093
				fgGlow, -- 1093
				p, -- 1093
				cx, -- 1093
				by + fearTopH + 14 * px, -- 1093
				px -- 1093
			) -- 1093
		end -- 1093
		return -- 1095
	end -- 1095
	fgDraw:drawRect( -- 1097
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1097
		Color(168, 126, 72, 220) -- 1097
	) -- 1097
	if afraid then -- 1098
		local px = math.max(0.5, cam.viewH / 720) -- 1099
		self:drawFear( -- 1100
			fgGlow, -- 1100
			p, -- 1100
			cx, -- 1100
			by + H + 16 * px, -- 1100
			px -- 1100
		) -- 1100
	end -- 1100
end -- 935
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y, px) -- 1104
	if px == nil then -- 1104
		px = 1 -- 1104
	end -- 1104
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 1105
	do -- 1105
		local i = 0 -- 1106
		while i < FEAR_MAX do -- 1106
			local lit = i < p.escort.fear -- 1107
			drawDiamond( -- 1108
				fgGlow, -- 1108
				x + (i - 1) * 13 * px, -- 1108
				y, -- 1108
				4 * px, -- 1108
				5 * px, -- 1108
				toColor(lit and tint or PALETTE.steelDark, 215), -- 1109
				math.max(1, px), -- 1109
				toColor(tint, lit and 235 or 100) -- 1109
			) -- 1109
			i = i + 1 -- 1106
		end -- 1106
	end -- 1106
end -- 1104
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 1113
	local x = cam:sx(e.x + f * 20) -- 1114
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 1115
	local dx = cam:sx(p.player.x) - x -- 1116
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 1117
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 1118
	do -- 1118
		local i = 0 -- 1119
		while i < 8 do -- 1119
			local a = length * i / 8 -- 1120
			local b = length * (i + 1) / 8 -- 1121
			fgGlow:drawSegment( -- 1122
				Vec2(x + dx * a, y + dy * a), -- 1122
				Vec2(x + dx * b, y + dy * b), -- 1122
				1.3, -- 1123
				Color(220, 120, 88, 210) -- 1123
			) -- 1123
			i = i + 2 -- 1119
		end -- 1119
	end -- 1119
	if e.warnT > 0 and e.warnT <= 10 then -- 1126
		local pulse = 1 - e.warnT / 10 -- 1127
		local sz = 6 + pulse * 10 -- 1128
		local col = Color( -- 1129
			255, -- 1129
			224, -- 1129
			148, -- 1129
			math.floor(235 * (0.4 + 0.6 * pulse) + 0.5) -- 1129
		) -- 1129
		fgGlow:drawSegment( -- 1130
			Vec2(x - sz, y), -- 1130
			Vec2(x + sz, y), -- 1130
			1.8, -- 1130
			col -- 1130
		) -- 1130
		fgGlow:drawSegment( -- 1131
			Vec2(x, y - sz * 0.85), -- 1131
			Vec2(x, y + sz * 0.85), -- 1131
			1.8, -- 1131
			col -- 1131
		) -- 1131
		fillRadialGlow( -- 1132
			fgGlow, -- 1132
			x, -- 1132
			y, -- 1132
			sz * 1.1, -- 1132
			sz * 1.1, -- 1132
			Color(255, 176, 88, 130), -- 1132
			Color(220, 68, 48, 0), -- 1132
			10 -- 1132
		) -- 1132
	end -- 1132
end -- 1113
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 1137
	local es = index < #self.anim.enemies and self.anim.enemies[index + 1] or nil -- 1146
	local slideOffsetWorld = not e.alive and es ~= nil and es.deathSlideX or 0 -- 1147
	local worldX = e.x + slideOffsetWorld -- 1148
	local cx = cam:sx(worldX) -- 1149
	local depth = e.depth or 0 -- 1150
	local depthEnabled = p.room.depth ~= nil -- 1151
	local dScale = cam:depthScale(depth, depthEnabled) -- 1152
	local by = cam:sy(e.y, depth) -- 1153
	local H = cam:len(e.h) * dScale -- 1154
	local W = cam:len(e.w) * dScale -- 1155
	local f = e.alive and (p.player.x >= e.x and 1 or -1) or (es ~= nil and es.facing or (p.player.x >= e.x and 1 or -1)) -- 1157
	if e.kind == "target" then -- 1161
		local targetLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1162
		self:drawGroundedShadow( -- 1163
			fgDraw, -- 1163
			assets, -- 1163
			"shadow_target_" .. tostring(index), -- 1163
			cx, -- 1163
			by, -- 1163
			by, -- 1163
			W * 1.1, -- 1163
			0, -- 1163
			targetLayer, -- 1163
			dScale, -- 1163
			false -- 1163
		) -- 1163
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 1164
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 1165
		assets:tryPlacePath( -- 1166
			"assets/art/props_ming.clip|target_dummy", -- 1166
			"actor_target_" .. tostring(index), -- 1166
			cx, -- 1166
			by, -- 1166
			H * 0.82, -- 1166
			H * 0.96, -- 1166
			{ -- 1166
				anchorX = 0.5, -- 1167
				anchorY = 0, -- 1168
				preserveAspect = true, -- 1169
				angle = angle, -- 1170
				color = tint, -- 1171
				opacity = e.alive and 1 or 0.76, -- 1172
				layer = targetLayer -- 1173
			} -- 1173
		) -- 1173
		return -- 1175
	end -- 1175
	local enemyLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1178
	if e.alive then -- 1179
		self:drawGroundedShadow( -- 1180
			fgDraw, -- 1180
			assets, -- 1180
			"shadow_enemy_" .. tostring(index), -- 1180
			cx, -- 1180
			by, -- 1180
			by, -- 1180
			W * 1.05, -- 1180
			0, -- 1180
			enemyLayer, -- 1180
			dScale, -- 1180
			false -- 1180
		) -- 1180
	else -- 1180
		assets:tryPlace( -- 1182
			"dp_shadow_contact", -- 1182
			"shadow_enemy_" .. tostring(index), -- 1182
			cx, -- 1182
			by + 1, -- 1182
			math.max(18, W * 1.65), -- 1182
			math.max(6, W * 0.42), -- 1182
			{layer = enemyLayer - 1, opacity = 0.56} -- 1182
		) -- 1182
	end -- 1182
	local moving = (es and es.speed or 0) > 5 -- 1188
	local walkStep4 = math.floor((es and es.walkCycle or 0) * 4) % 4 -- 1189
	local hitFlash = es ~= nil and es.hitFlash or 0 -- 1190
	local dtDeath = es and es.deathTime or 1 -- 1191
	local jitterX = (e.hitT > 0 or not e.alive and dtDeath < 0.12) and es ~= nil and math.sin(es.hitJitterPhase) * 2.2 * dScale or 0 -- 1192
	local breathY = e.alive and not moving and e.hitT <= 0 and 1 + math.sin(self.animTime * 2.4 + (es and es.idlePhase or index)) * 0.012 or 1 -- 1195
	local knockX = (e.hitT > 0 and -f * cam:len(3.8 * math.max(0.3, hitFlash)) * dScale or 0) + jitterX -- 1198
	local hitAngle = e.hitT > 0 and -f * 6 or 0 -- 1199
	local dShade = cam:depthShade(depth, depthEnabled) -- 1200
	local shadeMul = depthEnabled and depth > 6 and math.min(1, dShade + 0.06) or 1 -- 1201
	local baseTone = math.floor(255 * shadeMul + 0.5) -- 1202
	local enemyClip = "" -- 1203
	local enemyTint = hitFlash > 0.7 and Color(255, 248, 240, 255) or (hitFlash > 0.12 and Color( -- 1204
		255, -- 1207
		math.floor(218 - 44 * hitFlash + 0.5), -- 1207
		math.floor(192 - 52 * hitFlash + 0.5), -- 1207
		255 -- 1207
	) or Color( -- 1208
		baseTone, -- 1208
		baseTone, -- 1208
		math.min(255, baseTone + (depthEnabled and depth > 6 and 8 or 0)), -- 1208
		255 -- 1208
	)) -- 1208
	local drawHeight = H * 1.01 -- 1209
	local enemyRefH = ENEMY_GUN_REF_H -- 1210
	local cleaving = false -- 1211
	local cleaveFrac = 0 -- 1212
	local function pickDeathClip(hitClip, fallClips) -- 1215
		if dtDeath < 0.085 then -- 1216
			return hitClip -- 1216
		end -- 1216
		if dtDeath < 0.185 then -- 1217
			return fallClips[1] -- 1217
		end -- 1217
		if dtDeath < 0.295 then -- 1218
			return fallClips[2] -- 1218
		end -- 1218
		return EN_GUN_DOWN_CLIP -- 1219
	end -- 1215
	if e.kind == "shield" and ((e.shieldHp or 0) > 0 or not e.alive or e.hitT > 0) then -- 1222
		enemyRefH = ENEMY_SHD_REF_H -- 1223
		if not e.alive then -- 1224
			enemyClip = pickDeathClip(EN_SHD_HIT_CLIP, EN_SHD_FALL_CLIPS) -- 1225
		elseif e.hitT > 0 then -- 1226
			enemyClip = EN_SHD_HIT_CLIP -- 1227
		elseif e.warnT > 0 then -- 1228
			enemyClip = e.warnT > 14 and EN_SHD_BASH_ANTIC_CLIP or EN_SHD_BASH_CLIP -- 1229
		elseif moving then -- 1230
			enemyClip = EN_SHD_WALK_CLIPS[walkStep4 + 1] -- 1231
		else -- 1231
			enemyClip = EN_SHD_IDLE_CLIP -- 1233
		end -- 1233
		if e.alive and (e.shieldHp or 2) <= 1 and hitFlash <= 0.12 then -- 1235
			enemyTint = Color( -- 1236
				math.floor(238 * shadeMul + 0.5), -- 1236
				math.floor(198 * shadeMul + 0.5), -- 1236
				math.floor(174 * shadeMul + 0.5), -- 1236
				255 -- 1236
			) -- 1236
		end -- 1236
	elseif e.kind == "breaker" then -- 1238
		drawHeight = H * 1.03 -- 1239
		enemyRefH = ENEMY_BRK_REF_H -- 1240
		if not e.alive then -- 1241
			enemyClip = pickDeathClip(EN_BRK_HIT_CLIP, EN_BRK_FALL_CLIPS) -- 1242
		elseif e.hitT > 0 then -- 1243
			enemyClip = EN_BRK_HIT_CLIP -- 1244
		elseif (e.swingT or 0) > 0 then -- 1245
			local st = es and es.swingTime or 0 -- 1246
			if st < 0.09 then -- 1247
				enemyClip = EN_BRK_WINDUP_CLIP -- 1248
			elseif st < 0.17 then -- 1249
				enemyClip = EN_BRK_WINDUP_PEAK_CLIP -- 1250
			elseif st < 0.28 then -- 1251
				cleaving = true -- 1252
				cleaveFrac = math.min(1, (st - 0.17) / 0.11) -- 1253
				enemyClip = EN_BRK_CLEAVE_CLIP -- 1254
			else -- 1254
				enemyClip = EN_BRK_RECOVER_CLIP -- 1256
			end -- 1256
		elseif e.warnT > 0 then -- 1258
			enemyClip = e.warnT <= 12 and EN_BRK_WINDUP_PEAK_CLIP or EN_BRK_WINDUP_CLIP -- 1259
		elseif moving then -- 1260
			enemyClip = EN_BRK_WALK_CLIPS[walkStep4 + 1] -- 1261
		else -- 1261
			enemyClip = EN_BRK_WALK_CLIPS[1] -- 1263
		end -- 1263
	elseif e.kind == "leader" then -- 1265
		drawHeight = H * 1.04 -- 1266
		enemyRefH = ENEMY_LDR_REF_H -- 1267
		if not e.alive then -- 1268
			enemyClip = pickDeathClip(EN_LDR_HIT_CLIP, EN_LDR_FALL_CLIPS) -- 1269
		elseif e.hitT > 0 then -- 1270
			enemyClip = EN_LDR_HIT_CLIP -- 1271
		elseif e.warnT > 0 then -- 1272
			enemyClip = e.warnT <= 6 and EN_LDR_FIRE_CLIP or EN_LDR_AIM_CLIP -- 1273
		elseif moving then -- 1274
			enemyClip = EN_LDR_WALK_CLIPS[walkStep4 + 1] -- 1275
		else -- 1275
			enemyClip = EN_LDR_IDLE_CLIP -- 1277
		end -- 1277
	else -- 1277
		enemyRefH = ENEMY_GUN_REF_H -- 1280
		if not e.alive then -- 1281
			enemyClip = pickDeathClip(EN_GUN_HIT_CLIP, EN_GUN_FALL_CLIPS) -- 1282
		elseif e.hitT > 0 then -- 1283
			enemyClip = EN_GUN_HIT_CLIP -- 1284
		elseif e.warnT > 0 then -- 1285
			enemyClip = e.warnT <= 6 and EN_GUN_FIRE_CLIP or EN_GUN_AIM_CLIP -- 1286
		elseif moving then -- 1287
			enemyClip = EN_GUN_WALK_CLIPS[walkStep4 + 1] -- 1288
		else -- 1288
			enemyClip = EN_GUN_IDLE_CLIP -- 1290
		end -- 1290
	end -- 1290
	if enemyClip == EN_GUN_DOWN_CLIP then -- 1293
		enemyRefH = ENEMY_GUN_REF_H -- 1294
	end -- 1294
	if enemyClip ~= "" and assets:tryPlacePath( -- 1297
		enemyClip, -- 1298
		"actor_enemy_" .. tostring(index), -- 1299
		cx + knockX, -- 1300
		by, -- 1301
		drawHeight, -- 1302
		drawHeight, -- 1303
		{ -- 1304
			anchorX = 0.5, -- 1305
			anchorY = 0, -- 1306
			preserveAspect = true, -- 1307
			refHeight = enemyRefH, -- 1308
			facing = f, -- 1309
			angle = hitAngle, -- 1310
			scaleYMul = breathY, -- 1311
			color = enemyTint, -- 1312
			opacity = e.alive and 1 or (dtDeath > 0.3 and 0.78 or 0.94), -- 1313
			layer = enemyLayer -- 1314
		} -- 1314
	) then -- 1314
		if e.kind == "leader" and e.alive then -- 1317
			self.ribbons:updateAndDrawLeader( -- 1318
				fgDraw, -- 1319
				cam, -- 1319
				self.lastRibbonDt, -- 1319
				index, -- 1319
				worldX, -- 1319
				e.y, -- 1319
				e.h, -- 1319
				depth, -- 1319
				f, -- 1319
				dScale, -- 1319
				shadeMul, -- 1319
				1 -- 1319
			) -- 1319
		end -- 1319
		if hitFlash > 0.35 then -- 1322
			fillRadialGlow( -- 1323
				fgGlow, -- 1323
				cx + knockX, -- 1323
				by + H * 0.54, -- 1323
				H * 0.36, -- 1323
				H * 0.4, -- 1323
				Color( -- 1324
					255, -- 1324
					232, -- 1324
					198, -- 1324
					math.floor(92 * hitFlash + 0.5) -- 1324
				), -- 1324
				Color(214, 72, 52, 0), -- 1324
				12 -- 1324
			) -- 1324
		end -- 1324
		if cleaving then -- 1327
			local smFade = 1 - cleaveFrac * 0.65 -- 1328
			local arcX = cx + f * cam:len(14) * dScale -- 1329
			local arcY = by + H * 0.55 -- 1330
			local rOuter = cam:len(26) * dScale -- 1331
			local rInner = cam:len(20) * dScale -- 1332
			fgGlow:drawArc( -- 1333
				Vec2(arcX, arcY), -- 1333
				rOuter, -- 1333
				f > 0 and -56 or 124, -- 1333
				f > 0 and 64 or 244, -- 1333
				3.6 * smFade, -- 1333
				toColor(PALETTE.sealRedBright, 225 * smFade) -- 1333
			) -- 1333
			fgGlow:drawArc( -- 1334
				Vec2(arcX, arcY), -- 1334
				rInner, -- 1334
				f > 0 and -46 or 134, -- 1334
				f > 0 and 54 or 234, -- 1334
				2 * smFade, -- 1334
				toColor(PALETTE.amberCore, 210 * smFade) -- 1334
			) -- 1334
		end -- 1334
		if e.alive and e.warnT > 0 then -- 1336
			self:drawEnemyWarning( -- 1337
				fgGlow, -- 1337
				e, -- 1337
				p, -- 1337
				cam, -- 1337
				f -- 1337
			) -- 1337
		end -- 1337
		return -- 1339
	end -- 1339
	local slot = "enemy_idle" -- 1342
	if not e.alive then -- 1343
		slot = "enemy_down" -- 1343
	elseif e.hitT > 0 then -- 1344
		slot = "enemy_hit" -- 1344
	elseif e.warnT > 0 then -- 1345
		slot = "enemy_aim" -- 1345
	end -- 1345
	local height = e.alive and H or H * 0.24 -- 1346
	if assets:tryPlace( -- 1347
		slot, -- 1347
		"actor_enemy_" .. tostring(index), -- 1347
		cx, -- 1347
		by, -- 1347
		W, -- 1347
		height, -- 1347
		{facing = f, opacity = e.alive and 1 or 0.78, layer = enemyLayer} -- 1347
	) then -- 1347
		if e.alive then -- 1350
			self:drawEnemyArchetypeGear( -- 1351
				fgDraw, -- 1351
				fgGlow, -- 1351
				assets, -- 1351
				e, -- 1351
				index, -- 1351
				cx, -- 1351
				by, -- 1351
				H, -- 1351
				f, -- 1351
				cam, -- 1351
				enemyLayer + 1 -- 1351
			) -- 1351
			if e.warnT > 0 then -- 1352
				self:drawEnemyWarning( -- 1352
					fgGlow, -- 1352
					e, -- 1352
					p, -- 1352
					cam, -- 1352
					f -- 1352
				) -- 1352
			end -- 1352
		end -- 1352
		return -- 1354
	end -- 1354
	if e.alive then -- 1356
		fgDraw:drawRect( -- 1357
			Rect(cx - W * 0.4, by, W * 0.8, height), -- 1357
			Color(96, 56, 48, 220) -- 1357
		) -- 1357
	end -- 1357
end -- 1137
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 1361
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 1374
		local shX = cx + f * cam:len(13) -- 1375
		local cracked = (e.shieldHp or 2) <= 1 -- 1376
		if not assets:tryPlace( -- 1377
			"fe_gear_rattan_shield", -- 1377
			"enemy_shield_" .. tostring(index), -- 1377
			shX, -- 1377
			by + H * 0.44, -- 1377
			cam:len(22), -- 1377
			H * 0.64, -- 1377
			{ -- 1377
				facing = f, -- 1378
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 1379
				layer = layer -- 1380
			} -- 1380
		) then -- 1380
			local shW = math.max( -- 1382
				5, -- 1382
				cam:len(8) -- 1382
			) -- 1382
			fgDraw:drawRect( -- 1383
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 1383
				Color(96, 66, 42, 250), -- 1383
				1.3, -- 1383
				Color(168, 174, 180, 230) -- 1383
			) -- 1383
		end -- 1383
		if cracked then -- 1385
			fgDraw:drawSegment( -- 1386
				Vec2( -- 1386
					shX - cam:len(4), -- 1386
					by + H * 0.3 -- 1386
				), -- 1386
				Vec2( -- 1386
					shX + cam:len(4), -- 1386
					by + H * 0.56 -- 1386
				), -- 1386
				1.4, -- 1386
				Color(24, 18, 16, 235) -- 1386
			) -- 1386
		end -- 1386
	elseif e.kind == "breaker" then -- 1388
		local swing = (e.swingT or 0) > 0 -- 1389
		local handleX0 = cx - f * cam:len(4) -- 1390
		local handleY0 = by + H * 0.44 -- 1391
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 1392
		local tipY = by + H * (swing and 0.46 or 0.78) -- 1393
		fgDraw:drawSegment( -- 1394
			Vec2(handleX0, handleY0), -- 1394
			Vec2(tipX, tipY), -- 1394
			math.max( -- 1394
				2.2, -- 1394
				cam:len(3) -- 1394
			), -- 1394
			Color(98, 66, 44, 255) -- 1394
		) -- 1394
		fgDraw:drawPolygon( -- 1395
			{ -- 1395
				Vec2( -- 1396
					tipX - f * cam:len(3), -- 1396
					tipY - cam:len(4) -- 1396
				), -- 1396
				Vec2( -- 1397
					tipX + f * cam:len(9), -- 1397
					tipY - cam:len(1) -- 1397
				), -- 1397
				Vec2( -- 1398
					tipX + f * cam:len(7), -- 1398
					tipY + cam:len(9) -- 1398
				), -- 1398
				Vec2( -- 1399
					tipX - f * cam:len(2), -- 1399
					tipY + cam:len(6) -- 1399
				) -- 1399
			}, -- 1399
			Color(148, 154, 162, 250), -- 1400
			1, -- 1400
			Color(224, 228, 232, 220) -- 1400
		) -- 1400
		if swing then -- 1401
			fgGlow:drawArc( -- 1402
				Vec2( -- 1402
					cx + f * cam:len(10), -- 1402
					by + H * 0.56 -- 1402
				), -- 1402
				cam:len(18), -- 1402
				f > 0 and -40 or 140, -- 1402
				f > 0 and 50 or 230, -- 1402
				1.8, -- 1402
				toColor(PALETTE.rouge, 195) -- 1402
			) -- 1402
		end -- 1402
	elseif e.kind == "leader" then -- 1404
		local topY = by + H * 1.02 -- 1405
		fgDraw:drawSegment( -- 1406
			Vec2(cx, topY), -- 1406
			Vec2( -- 1406
				cx - f * cam:len(10), -- 1406
				topY + cam:len(9) -- 1406
			), -- 1406
			2.2, -- 1406
			toColor(PALETTE.rouge, 240) -- 1406
		) -- 1406
		fgDraw:drawDot( -- 1407
			Vec2( -- 1407
				cx - f * cam:len(10), -- 1407
				topY + cam:len(9) -- 1407
			), -- 1407
			2.6, -- 1407
			toColor(PALETTE.crimsonCore, 235) -- 1407
		) -- 1407
	end -- 1407
end -- 1361
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 1412
	local s = p.room.scavenger -- 1419
	if s == nil then -- 1420
		return -- 1420
	end -- 1420
	local cx = cam:sx(p.scavX) -- 1421
	local by = cam:sy(s.y) -- 1422
	local H = cam:len(s.h) -- 1423
	local W = cam:len(26) -- 1424
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 1425
	local alert = p.scavChase or p.scavSee > 0 -- 1427
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 1428
	local eyeY = by + H * 0.8 -- 1429
	local coneLen = cam:len(alert and 155 or 115) -- 1430
	fgGlow:drawVertices({ -- 1431
		{ -- 1432
			Vec2(cx + f * 6, eyeY), -- 1432
			toColor(coneCol, alert and 78 or 34) -- 1432
		}, -- 1432
		{ -- 1433
			Vec2(cx + f * coneLen, by + H * 1.05), -- 1433
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1433
		}, -- 1433
		{ -- 1434
			Vec2(cx + f * coneLen, by + 4), -- 1434
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1434
		} -- 1434
	}) -- 1434
	local scavClip = SCAV_WALK_CLIPS[1] -- 1437
	local frame = 0 -- 1438
	local beat4 = math.floor(self.anim.scavCycle * 4) % 4 -- 1439
	if p.scavState == "turn" then -- 1440
		scavClip = SCAV_TURN_CLIP -- 1441
		frame = 2 -- 1442
	elseif p.scavState == "chase" then -- 1443
		scavClip = SCAV_RUN_CLIPS[beat4 + 1] -- 1444
		frame = 3 -- 1445
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 1446
		scavClip = SCAV_WALK_CLIPS[beat4 + 1] -- 1447
		frame = beat4 % 2 -- 1448
	end -- 1448
	local scavBreath = (p.scavState == "stall" or p.scavState == "turn") and 1 + math.sin(self.animTime * 2.5) * 0.012 or 1 -- 1450
	self:drawGroundedShadow( -- 1453
		fgDraw, -- 1453
		assets, -- 1453
		"shadow_scav", -- 1453
		cx, -- 1453
		by, -- 1453
		by, -- 1453
		W * 0.96, -- 1453
		0, -- 1453
		3, -- 1453
		1, -- 1453
		false -- 1453
	) -- 1453
	if assets:tryPlacePath( -- 1454
		scavClip, -- 1454
		"actor_scav", -- 1454
		cx, -- 1454
		by, -- 1454
		H, -- 1454
		H, -- 1454
		{ -- 1454
			anchorX = 0.5, -- 1455
			anchorY = 0, -- 1456
			preserveAspect = true, -- 1457
			refHeight = SCAV_REF_H, -- 1458
			facing = f, -- 1459
			scaleYMul = scavBreath, -- 1460
			layer = 3 -- 1461
		} -- 1461
	) or assets:tryPlace( -- 1462
		"scavenger", -- 1462
		"actor_scav", -- 1462
		cx, -- 1462
		by, -- 1462
		W, -- 1462
		H, -- 1462
		{facing = f, frame = frame, layer = 3} -- 1462
	) then -- 1462
		local px = math.max(0.5, cam.viewH / 720) -- 1463
		local indY = by + H + 16 * px -- 1464
		if p.scavChase then -- 1465
			drawDiamond( -- 1466
				fgGlow, -- 1466
				cx, -- 1466
				indY, -- 1466
				8 * px, -- 1466
				11 * px, -- 1466
				toColor(PALETTE.crimson, 240), -- 1466
				1.4 * px, -- 1466
				toColor(PALETTE.crimsonCore) -- 1466
			) -- 1466
		elseif p.scavSee > 0 then -- 1467
			local frac = math.min(1, p.scavSee / 24) -- 1468
			fgGlow:drawArc( -- 1469
				Vec2(cx, indY), -- 1469
				10 * px, -- 1469
				90, -- 1469
				90 - 360 * frac, -- 1469
				2.2 * px, -- 1469
				toColor(PALETTE.crimson, 235) -- 1469
			) -- 1469
			fgGlow:drawDot( -- 1470
				Vec2(cx, indY), -- 1470
				2.8 * px, -- 1470
				toColor(PALETTE.amber) -- 1470
			) -- 1470
		elseif p.scavState == "turn" then -- 1471
			drawDiamond( -- 1472
				fgGlow, -- 1472
				cx, -- 1472
				indY, -- 1472
				5.5 * px, -- 1472
				7.5 * px, -- 1472
				toColor(PALETTE.amber, 220) -- 1472
			) -- 1472
		end -- 1472
		return -- 1474
	end -- 1474
	fgDraw:drawRect( -- 1476
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1476
		Color(56, 52, 46, 220) -- 1476
	) -- 1476
end -- 1412
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 1480
	local cx = cam:sx(p.dogX) -- 1487
	local by = cam:sy(0) -- 1488
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 1489
	local W = cam:len(34) -- 1490
	local H = cam:len(28) -- 1491
	local dogClip = DOG_WALK_CLIPS[1] -- 1493
	local frame = 0 -- 1494
	if p.dogState == "ear" then -- 1495
		dogClip = DOG_ALERT_CLIP -- 1496
		frame = 1 -- 1497
	elseif p.dogState == "sniff" then -- 1498
		dogClip = DOG_WALK_CLIPS[1] -- 1499
		frame = 3 -- 1500
	elseif p.dogState == "chase" then -- 1501
		local beat6 = math.floor(self.anim.dogCycle * 6) % 6 -- 1502
		dogClip = DOG_RUN_CLIPS[beat6 + 1] -- 1503
		frame = beat6 % 2 == 0 and 0 or 2 -- 1504
	elseif p.dogState == "patrol" or p.dogState == "back" then -- 1505
		local beat4 = math.floor(self.anim.dogCycle * 4) % 4 -- 1506
		dogClip = DOG_WALK_CLIPS[beat4 + 1] -- 1507
		frame = beat4 % 2 == 0 and 0 or 2 -- 1508
	end -- 1508
	self:drawGroundedShadow( -- 1510
		fgDraw, -- 1510
		assets, -- 1510
		"shadow_dog", -- 1510
		cx, -- 1510
		by, -- 1510
		by, -- 1510
		W * 0.92, -- 1510
		0, -- 1510
		3, -- 1510
		1, -- 1510
		false -- 1510
	) -- 1510
	if assets:tryPlacePath( -- 1511
		dogClip, -- 1511
		"actor_dog", -- 1511
		cx, -- 1511
		by, -- 1511
		H, -- 1511
		H, -- 1511
		{ -- 1511
			anchorX = 0.5, -- 1512
			anchorY = 0, -- 1513
			preserveAspect = true, -- 1514
			refHeight = DOG_REF_H, -- 1515
			facing = f, -- 1516
			layer = 3 -- 1517
		} -- 1517
	) or assets:tryPlace( -- 1518
		"dog", -- 1518
		"actor_dog", -- 1518
		cx, -- 1518
		by, -- 1518
		W, -- 1518
		H, -- 1518
		{facing = f, frame = frame, layer = 3} -- 1518
	) then -- 1518
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 1519
		if alert then -- 1520
			local px = math.max(0.5, cam.viewH / 720) -- 1521
			local hx = cx + f * W * 0.34 -- 1522
			local hy = by + H * 0.86 -- 1523
			local rBase = 10 + self.animTime * 40 % 22 -- 1524
			fgGlow:drawArc( -- 1525
				Vec2(hx, hy + 8 * px), -- 1525
				rBase * px, -- 1525
				35, -- 1525
				145, -- 1525
				1.6 * px, -- 1525
				toColor(PALETTE.crimson, 200 * (1 - rBase / 34)) -- 1525
			) -- 1525
		end -- 1525
		return -- 1527
	end -- 1527
	fgDraw:drawRect( -- 1529
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1529
		Color(38, 42, 48, 220) -- 1529
	) -- 1529
end -- 1480
return ____exports -- 1480
