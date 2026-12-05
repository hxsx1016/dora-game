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
	if steps > 0 then -- 59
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
	if not a.alive or not a.onGround or a.crouch or a.covered or a.rollT > 0 then -- 70
		stride.effort = 0 -- 73
		return -- 74
	end -- 74
	if stride.speed > 8 then -- 74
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
	if playerHit then -- 337
		self.hitStartTick = p.ticks -- 340
		self.hitUntil = p.ticks + 16 -- 341
		self.anim.player:triggerHit(p.player.facing) -- 342
		self.ribbons:impulseSoldier(-p.player.facing * 220, 140) -- 343
	end -- 343
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 343
		self.throwStartTick = p.ticks -- 346
		self.throwUntil = p.ticks + 16 -- 347
		self.ribbons:impulseChild(-p.player.facing * 120, 80) -- 348
	end -- 348
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 348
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
	if not p.childMode and self.anim.player.aimHoldTimer > 0 and dt > 0 then -- 358
		local aimW = cam:screenToWorld(p.aimX, p.aimY) -- 362
		local shX = p.player.x -- 363
		local shY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.72 -- 364
		local adx = aimW.x - shX -- 365
		local ady = aimW.y - shY -- 366
		if math.abs(adx) > 4 or math.abs(ady) > 4 then -- 366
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
	local ____opt_0 = self.playerStride -- 377
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 377
		self.playerStride = strideAt(p.player) -- 379
	end -- 379
	local ____opt_2 = self.partnerStride -- 379
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 379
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
	if wasGrounded and not self.anim.player.wasOnGround and p.player.vy > 40 then -- 398
		if p.childMode then -- 398
			self.ribbons:impulseChild(-p.player.facing * 70, -140) -- 401
		else -- 401
			self.ribbons:impulseSoldier(-p.player.facing * 80, -150) -- 402
		end -- 402
	elseif not wasGrounded and self.anim.player.wasOnGround then -- 402
		if p.childMode then -- 402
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
	if slidingActive then -- 428
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 430
			0, -- 431
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 431
		) -- 431
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 432
		progress = self:slidePhase(a) -- 433
		self.dustCooldown = self.dustCooldown - dt -- 434
		if a.onGround and speed > 8 and progress >= 0.14 and progress < 0.78 and self.dustCooldown <= 0 then -- 434
			local ____self_slideDust_4 = self.slideDust -- 434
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
		if dust.life > 0 then -- 453
			self.slideDust[write + 1] = dust -- 455
			write = write + 1 -- 456
		end -- 456
	end -- 456
	__TS__ArraySetLength(self.slideDust, write) -- 456
end -- 425
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 462
	if p.paused then -- 462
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
	if (p.room.key == "village" or p.room.key == "tutorial") and p.room.scavenger ~= nil then -- 476
		self:drawScavenger( -- 481
			fgDraw, -- 481
			fgGlow, -- 481
			assets, -- 481
			p, -- 481
			cam -- 481
		) -- 481
	end -- 481
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 481
		self:drawDog( -- 485
			fgDraw, -- 485
			fgGlow, -- 485
			assets, -- 485
			p, -- 485
			cam -- 485
		) -- 485
	end -- 485
	if p.partner.alive and not (pose and pose.partner) then -- 485
		local partnerIsChild = p.partner.w <= 28 -- 489
		if partnerIsChild then -- 489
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
	if p.player.alive then -- 493
		if p.childMode then -- 493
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
	if #ghosts == 0 then -- 510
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
			if k > 0.45 then -- 529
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
			if not assets:tryPlacePath( -- 555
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
			if spread < 0.45 then -- 565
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
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) then -- 584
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
				if b.broken == true or b.hidden == true or b.soft == true then -- 591
					goto __continue62 -- 593
				end -- 593
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 593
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
	if airborne then -- 620
		local tickTop = math.min( -- 625
			by - 2, -- 625
			shadowY + math.max(6, (by - shadowY) * 0.35) -- 625
		) -- 625
		if tickTop > shadowY + 3 then -- 625
			overlayDraw:drawSegment( -- 627
				Vec2(cx, shadowY + 2), -- 627
				Vec2(cx, tickTop), -- 627
				1.1, -- 627
				Color(148, 178, 202, 118) -- 627
			) -- 627
		end -- 627
	elseif isControlled then -- 627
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
	if bodyPlaced == nil then -- 642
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
	) or depthTint) -- 675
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
	if bodyPlaced then -- 678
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
	if canAimDecouple then -- 698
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
		if bodyPlacedOk and armsPlaced then -- 765
			local barrelX = H * (125 / 198) * juice.scaleXMul -- 770
			local barrelY = H * (13 / 198) * juice.scaleYMul -- 771
			local tipX = math.floor(shScreenX + 0.5) + aimFace * (math.cos(pitchRad) * barrelX - math.sin(pitchRad) * barrelY) -- 772
			local tipY = math.floor(shScreenY + 0.5) + math.sin(pitchRad) * barrelX + math.cos(pitchRad) * barrelY -- 773
			self.muzzleWorldX = a.x + (tipX - cx) / cam.ppu -- 774
			self.muzzleWorldY = a.y + (tipY - by) / cam.ppu -- 775
			self.muzzleValid = true -- 776
			if self.shotOrigin ~= nil then -- 776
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
			if juice.hitFlash > 0.35 then -- 782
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
	if isControlled and p.ticks < self.hitUntil then -- 788
		slot = "soldier_hit" -- 793
		local elapsed = math.max(0, p.ticks - self.hitStartTick) -- 794
		animClip = ZS_HIT_CLIPS[(elapsed < 7 and 0 or 1) + 1] -- 795
	elseif a.rollT > 0 then -- 795
		slot = "soldier_slide" -- 797
		local progress = self:slidePhase(a) -- 798
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 799
		crouchRibbonMul = progress > 0.12 and progress < 0.82 and 0.58 or 0.82 -- 800
	elseif p.phase == "prologue-give" then -- 800
		slot = "soldier_offer" -- 802
		crouchRibbonMul = 0.74 -- 803
		facing = p.partner.x >= a.x and 1 or -1 -- 804
	elseif isControlled and p.gripping then -- 804
		slot = "soldier_push" -- 806
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 807
		local pushIdx = self.cartMoving and math.floor(motion.pushCycle * 4) % 4 or 0 -- 808
		animClip = ZS_PUSH_CLIPS[pushIdx + 1] -- 809
		frame = self.cartMoving and step or 0 -- 810
		crouchRibbonMul = 0.85 -- 811
	elseif isControlled and p.escort.state == "calming" then -- 811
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
		elseif isControlled and p.ticks < self.shotUntil then -- 819
			local running = speed > 8 -- 821
			slot = running and "soldier_fire_move" or "soldier_fire" -- 822
			frame = running and step or 0 -- 823
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 824
			if not running then -- 824
				local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 826
				local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 11 and 2 or 3)) -- 827
				animClip = ZS_FIRE_CLIPS[fIdx + 1] -- 828
			end -- 828
		elseif a.covered or isControlled and p.coverHug then -- 828
			slot = "soldier_cover" -- 831
			animClip = ZS_COVER_CLIPS[math.floor(motion.coverTime * 2.2) % 2 + 1] -- 832
			extraScaleY = 1 + math.sin(motion.coverTime * 3.1) * 0.012 -- 833
			crouchRibbonMul = 0.73 -- 834
		elseif not a.onGround then -- 834
			local jIdx = a.vy > 80 and 0 or (a.vy > -65 and 1 or 2) -- 836
			animClip = ZS_JUMP_CLIPS[jIdx + 1] -- 837
		elseif motion.landTimer > 0.03 then -- 837
			animClip = motion.landMoving and ZS_LAND_RUN_CLIP or ZS_JUMP_CLIPS[4] -- 839
			crouchRibbonMul = 0.88 -- 840
		elseif motion.locoState == "brake" then -- 840
			animClip = motion.brakeTimer > 0.075 and "assets/art/actors_zhoushu_anim.clip|zs_brake_0" or "assets/art/actors_zhoushu_anim.clip|zs_brake_1" -- 842
		elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 842
			animClip = ZS_TURN_CLIPS[(motion.turnSkidTimer > 0.055 and 0 or 1) + 1] -- 844
		elseif (gait and gait.speed or 0) > 8 then -- 844
			slot = "soldier_run" -- 846
			frame = step -- 847
		elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 847
			local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 849
			if beat >= 0 then -- 849
				animClip = ZS_IDLE_CLIPS[beat + 1] -- 851
			end -- 851
			extraScaleY = 1 + math.sin(motion.idleTime * 2.4) * 0.008 -- 853
		end -- 853
	end -- 853
	local slideProg = a.rollT > 0 and self:slidePhase(a) or 0 -- 856
	local slideSquashX = a.rollT > 0 and slideProg < 0.2 and 1.07 or 1 -- 857
	local slideSquashY = a.rollT > 0 and slideProg < 0.2 and 0.93 or 1 -- 858
	local pose = { -- 860
		facing = facing, -- 861
		frame = frame, -- 862
		layer = actorLayer, -- 863
		angle = juice.angleOffset, -- 864
		scaleXMul = juice.scaleXMul * slideSquashX, -- 865
		scaleYMul = juice.scaleYMul * extraScaleY * slideSquashY, -- 866
		color = hitTint -- 867
	} -- 867
	local sliding = slot == "soldier_slide" and assets:tryPlaceSlide( -- 869
		"actor_soldier", -- 870
		drawX, -- 870
		by, -- 870
		W, -- 870
		H, -- 870
		slideProg, -- 870
		pose -- 870
	) -- 870
	local running = animClip == "" and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 871
		"soldier", -- 873
		"actor_soldier", -- 873
		drawX, -- 873
		by, -- 873
		W, -- 873
		H, -- 873
		gait.cycle, -- 873
		pose, -- 873
		gait.effort -- 873
	) -- 873
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 874
		animClip, -- 874
		"actor_soldier", -- 874
		drawX, -- 874
		by, -- 874
		H, -- 874
		H, -- 874
		{ -- 874
			anchorX = 0.5, -- 875
			anchorY = 0, -- 876
			preserveAspect = true, -- 877
			refHeight = SOLDIER_REF_H, -- 878
			facing = facing, -- 879
			angle = juice.angleOffset, -- 880
			scaleXMul = juice.scaleXMul, -- 881
			scaleYMul = juice.scaleYMul * extraScaleY, -- 882
			color = hitTint, -- 883
			layer = actorLayer -- 884
		} -- 884
	) -- 884
	if sliding or running or placedAnim or assets:tryPlace( -- 884
		slot, -- 886
		"actor_soldier", -- 886
		drawX, -- 886
		by, -- 886
		W, -- 886
		H, -- 886
		pose -- 886
	) then -- 886
		local ribbonOpacity = (a.rollT > 0 or slot == "soldier_hit" or slot == "soldier_offer" or slot == "soldier_knock" or slot == "soldier_cover") and 0 or 1 -- 888
		self.ribbons:updateAndDrawSoldier( -- 891
			fgDraw, -- 892
			cam, -- 892
			self.lastRibbonDt, -- 892
			a.x, -- 892
			a.y, -- 892
			a.h, -- 892
			a.depth, -- 892
			facing, -- 892
			dScale, -- 892
			shadeMul, -- 892
			crouchRibbonMul, -- 892
			ribbonOpacity -- 892
		) -- 892
		if juice.hitFlash > 0.35 then -- 892
			fillRadialGlow( -- 895
				fgGlow, -- 895
				drawX, -- 895
				by + H * 0.56, -- 895
				H * 0.38, -- 895
				H * 0.44, -- 895
				Color( -- 896
					255, -- 896
					232, -- 896
					208, -- 896
					math.floor(86 * juice.hitFlash + 0.5) -- 896
				), -- 896
				Color(214, 72, 56, 0), -- 896
				12 -- 896
			) -- 896
		end -- 896
		return -- 898
	end -- 898
	fgDraw:drawRect( -- 900
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 900
		Color(32, 46, 66, 220) -- 900
	) -- 900
end -- 642
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 904
	local cx = cam:sx(a.x) -- 913
	local by = cam:sy(a.y, a.depth) -- 914
	local depthEnabled = p.room.depth ~= nil -- 915
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 916
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 917
	local airH = math.max(0, a.y - groundY) -- 918
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 919
	local standH = cam:len(CHILD_STAND_H) * dScale -- 922
	local H = cam:len(a.h) * dScale -- 923
	local W = cam:len(a.w) * dScale -- 924
	local f = a.facing -- 925
	local speed = math.max( -- 926
		math.abs(a.vx), -- 926
		math.abs(a.depthSpeed) -- 926
	) -- 926
	local ____isControlled_21 -- 927
	if isControlled then -- 927
		____isControlled_21 = self.playerStride -- 927
	else -- 927
		____isControlled_21 = self.partnerStride -- 927
	end -- 927
	local gait = ____isControlled_21 -- 927
	local motion = isControlled and self.anim.player or self.anim.partner -- 928
	local juice = motion:sampleJuice(cam.ppu) -- 929
	local actorLayer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 930
	local afraid = not isControlled and p.escort.fear > 0 -- 932
	local slot = "child_idle" -- 933
	local animClip = "" -- 934
	local frame = 0 -- 935
	local extraScaleY = 1 -- 936
	local shiverX = 0 -- 937
	local step = math.floor(self.animTime * 10) -- 938
	local nearCover = __TS__ArraySome( -- 939
		p.room.solids, -- 939
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 939
			math.abs(a.x - solid.x), -- 942
			math.abs(a.x - solid.x - solid.w) -- 942
		) <= 30 end -- 942
	) -- 942
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 942
		slot = "child_knock" -- 945
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 945
		slot = "child_offer" -- 948
	elseif isControlled and p.ticks < self.throwUntil then -- 948
		slot = "child_throw" -- 950
		if p.ticks - self.throwStartTick < 7 then -- 950
			animClip = XM_THROW_REL_CLIP -- 952
		end -- 952
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 952
		slot = "child_aim" -- 955
	elseif isControlled and p.gripping then -- 955
		slot = "child_pull" -- 957
		if self.cartMoving then -- 957
			local pBeat = math.floor(motion.pushCycle * 4) % 4 -- 959
			if pBeat == 1 or pBeat == 3 then -- 959
				animClip = XM_PULL_MID_CLIP -- 961
			else -- 961
				frame = pBeat == 2 and 1 or 0 -- 963
			end -- 963
		end -- 963
	elseif afraid and p.escort.state == "frozen" then -- 963
		slot = "child_fear" -- 967
		shiverX = math.sin(self.animTime * 42) * 1.4 -- 968
		if math.floor(self.animTime * 7) % 2 == 1 then -- 968
			animClip = XM_FEAR_B_CLIP -- 970
		end -- 970
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 970
		slot = "child_peek" -- 974
		if math.floor(self.animTime * 2.2) % 2 == 1 then -- 974
			animClip = XM_PEEK_B_CLIP -- 976
		end -- 976
	elseif a.crouch then -- 976
		slot = "child_crouch" -- 979
		local crawlIdx = speed > 6 and math.floor(motion.crouchCycle * 6) % 6 or 0 -- 980
		animClip = XM_CRAWL_CLIPS[crawlIdx + 1] -- 981
		frame = speed > 8 and step or 0 -- 982
	elseif not a.onGround then -- 982
		local jIdx = a.vy > 75 and 0 or (a.vy > -60 and 1 or 2) -- 984
		animClip = XM_JUMP_CLIPS[jIdx + 1] -- 985
	elseif motion.landTimer > 0.03 then -- 985
		animClip = motion.landMoving and XM_LAND_RUN_CLIP or XM_JUMP_CLIPS[4] -- 987
	elseif motion.locoState == "brake" then -- 987
		animClip = "assets/art/actors_xiaoman_anim.clip|xm_brake_0" -- 989
	elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 989
		animClip = XM_TURN_CLIP -- 991
	elseif (gait and gait.speed or 0) > 8 then -- 991
		slot = "child_run" -- 993
		frame = step -- 994
	elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 994
		local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 996
		if beat >= 0 then -- 996
			animClip = XM_IDLE_CLIPS[beat + 1] -- 998
		end -- 998
		extraScaleY = 1 + math.sin(motion.idleTime * 2.8) * 0.01 -- 1000
	end -- 1000
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 1003
	local drawX = cx + (juice.offsetX + shiverX) * dScale -- 1004
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 1005
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 1006
	local tone = math.floor(255 * shadeMul + 0.5) -- 1007
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 1008
		tone, -- 1008
		tone, -- 1008
		math.min(255, tone + 6), -- 1008
		255 -- 1008
	) or nil -- 1008
	local pose = { -- 1009
		facing = facing, -- 1010
		frame = frame, -- 1011
		layer = actorLayer, -- 1012
		angle = juice.angleOffset, -- 1013
		scaleXMul = juice.scaleXMul, -- 1014
		scaleYMul = juice.scaleYMul * extraScaleY, -- 1015
		color = depthTint -- 1016
	} -- 1016
	self:drawGroundedShadow( -- 1018
		fgDraw, -- 1018
		assets, -- 1018
		"shadow_child", -- 1018
		cx, -- 1018
		by, -- 1018
		shadowY, -- 1018
		W, -- 1018
		airH, -- 1018
		actorLayer, -- 1018
		dScale, -- 1018
		isControlled -- 1018
	) -- 1018
	local running = animClip == "" and (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 1019
		"child", -- 1021
		"actor_child", -- 1021
		drawX, -- 1021
		by, -- 1021
		W, -- 1021
		standH, -- 1021
		gait.cycle, -- 1021
		pose, -- 1021
		gait.effort -- 1021
	) -- 1021
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 1022
		animClip, -- 1022
		"actor_child", -- 1022
		drawX, -- 1022
		by, -- 1022
		standH, -- 1022
		standH, -- 1022
		{ -- 1022
			anchorX = 0.5, -- 1023
			anchorY = 0, -- 1024
			preserveAspect = true, -- 1025
			refHeight = CHILD_REF_H, -- 1026
			facing = facing, -- 1027
			angle = juice.angleOffset, -- 1028
			scaleXMul = juice.scaleXMul, -- 1029
			scaleYMul = juice.scaleYMul * extraScaleY, -- 1030
			color = depthTint, -- 1031
			layer = actorLayer -- 1032
		} -- 1032
	) -- 1032
	if running or placedAnim or assets:tryPlace( -- 1032
		slot, -- 1034
		"actor_child", -- 1034
		drawX, -- 1034
		by, -- 1034
		W, -- 1034
		standH, -- 1034
		pose -- 1034
	) then -- 1034
		local ribbonVisualH = a.crouch and 28 or ((slot == "child_fear" or slot == "child_peek") and 40 or CHILD_STAND_H) -- 1035
		self.ribbons:updateAndDrawChild( -- 1038
			fgDraw, -- 1039
			cam, -- 1039
			self.lastRibbonDt, -- 1039
			a.x, -- 1039
			a.y, -- 1039
			ribbonVisualH, -- 1039
			a.depth, -- 1039
			facing, -- 1039
			dScale, -- 1039
			shadeMul, -- 1039
			a.crouch -- 1039
		) -- 1039
		if afraid then -- 1039
			local px = math.max(0.5, cam.viewH / 720) -- 1042
			local fearTopH = slot == "child_fear" and standH * 0.72 or H -- 1043
			self:drawFear( -- 1044
				fgGlow, -- 1044
				p, -- 1044
				cx, -- 1044
				by + fearTopH + 14 * px, -- 1044
				px -- 1044
			) -- 1044
		end -- 1044
		return -- 1046
	end -- 1046
	fgDraw:drawRect( -- 1048
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1048
		Color(168, 126, 72, 220) -- 1048
	) -- 1048
	if afraid then -- 1048
		local px = math.max(0.5, cam.viewH / 720) -- 1050
		self:drawFear( -- 1051
			fgGlow, -- 1051
			p, -- 1051
			cx, -- 1051
			by + H + 16 * px, -- 1051
			px -- 1051
		) -- 1051
	end -- 1051
end -- 904
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y, px) -- 1055
	if px == nil then -- 1055
		px = 1 -- 1055
	end -- 1055
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 1056
	do -- 1056
		local i = 0 -- 1057
		while i < FEAR_MAX do -- 1057
			local lit = i < p.escort.fear -- 1058
			drawDiamond( -- 1059
				fgGlow, -- 1059
				x + (i - 1) * 13 * px, -- 1059
				y, -- 1059
				4 * px, -- 1059
				5 * px, -- 1059
				toColor(lit and tint or PALETTE.steelDark, 215), -- 1060
				math.max(1, px), -- 1060
				toColor(tint, lit and 235 or 100) -- 1060
			) -- 1060
			i = i + 1 -- 1057
		end -- 1057
	end -- 1057
end -- 1055
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 1064
	local x = cam:sx(e.x + f * 20) -- 1065
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 1066
	local dx = cam:sx(p.player.x) - x -- 1067
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 1068
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 1069
	do -- 1069
		local i = 0 -- 1070
		while i < 8 do -- 1070
			local a = length * i / 8 -- 1071
			local b = length * (i + 1) / 8 -- 1072
			fgGlow:drawSegment( -- 1073
				Vec2(x + dx * a, y + dy * a), -- 1073
				Vec2(x + dx * b, y + dy * b), -- 1073
				1.3, -- 1074
				Color(220, 120, 88, 210) -- 1074
			) -- 1074
			i = i + 2 -- 1070
		end -- 1070
	end -- 1070
	if e.warnT > 0 and e.warnT <= 10 then -- 1070
		local pulse = 1 - e.warnT / 10 -- 1078
		local sz = 6 + pulse * 10 -- 1079
		local col = Color( -- 1080
			255, -- 1080
			224, -- 1080
			148, -- 1080
			math.floor(235 * (0.4 + 0.6 * pulse) + 0.5) -- 1080
		) -- 1080
		fgGlow:drawSegment( -- 1081
			Vec2(x - sz, y), -- 1081
			Vec2(x + sz, y), -- 1081
			1.8, -- 1081
			col -- 1081
		) -- 1081
		fgGlow:drawSegment( -- 1082
			Vec2(x, y - sz * 0.85), -- 1082
			Vec2(x, y + sz * 0.85), -- 1082
			1.8, -- 1082
			col -- 1082
		) -- 1082
		fillRadialGlow( -- 1083
			fgGlow, -- 1083
			x, -- 1083
			y, -- 1083
			sz * 1.1, -- 1083
			sz * 1.1, -- 1083
			Color(255, 176, 88, 130), -- 1083
			Color(220, 68, 48, 0), -- 1083
			10 -- 1083
		) -- 1083
	end -- 1083
end -- 1064
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 1088
	local es = index < #self.anim.enemies and self.anim.enemies[index + 1] or nil -- 1097
	local slideOffsetWorld = not e.alive and es ~= nil and es.deathSlideX or 0 -- 1098
	local worldX = e.x + slideOffsetWorld -- 1099
	local cx = cam:sx(worldX) -- 1100
	local depth = e.depth or 0 -- 1101
	local depthEnabled = p.room.depth ~= nil -- 1102
	local dScale = cam:depthScale(depth, depthEnabled) -- 1103
	local by = cam:sy(e.y, depth) -- 1104
	local H = cam:len(e.h) * dScale -- 1105
	local W = cam:len(e.w) * dScale -- 1106
	local f = e.alive and (p.player.x >= e.x and 1 or -1) or (es ~= nil and es.facing or (p.player.x >= e.x and 1 or -1)) -- 1108
	if e.kind == "target" then -- 1108
		local targetLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1113
		self:drawGroundedShadow( -- 1114
			fgDraw, -- 1114
			assets, -- 1114
			"shadow_target_" .. tostring(index), -- 1114
			cx, -- 1114
			by, -- 1114
			by, -- 1114
			W * 1.1, -- 1114
			0, -- 1114
			targetLayer, -- 1114
			dScale, -- 1114
			false -- 1114
		) -- 1114
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 1115
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 1116
		assets:tryPlacePath( -- 1117
			"assets/art/props_ming.clip|target_dummy", -- 1117
			"actor_target_" .. tostring(index), -- 1117
			cx, -- 1117
			by, -- 1117
			H * 0.82, -- 1117
			H * 0.96, -- 1117
			{ -- 1117
				anchorX = 0.5, -- 1118
				anchorY = 0, -- 1119
				preserveAspect = true, -- 1120
				angle = angle, -- 1121
				color = tint, -- 1122
				opacity = e.alive and 1 or 0.76, -- 1123
				layer = targetLayer -- 1124
			} -- 1124
		) -- 1124
		return -- 1126
	end -- 1126
	local enemyLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1129
	if e.alive then -- 1129
		self:drawGroundedShadow( -- 1131
			fgDraw, -- 1131
			assets, -- 1131
			"shadow_enemy_" .. tostring(index), -- 1131
			cx, -- 1131
			by, -- 1131
			by, -- 1131
			W * 1.05, -- 1131
			0, -- 1131
			enemyLayer, -- 1131
			dScale, -- 1131
			false -- 1131
		) -- 1131
	else -- 1131
		assets:tryPlace( -- 1133
			"dp_shadow_contact", -- 1133
			"shadow_enemy_" .. tostring(index), -- 1133
			cx, -- 1133
			by + 1, -- 1133
			math.max(18, W * 1.65), -- 1133
			math.max(6, W * 0.42), -- 1133
			{layer = enemyLayer - 1, opacity = 0.56} -- 1133
		) -- 1133
	end -- 1133
	local moving = (es and es.speed or 0) > 5 -- 1139
	local walkStep4 = math.floor((es and es.walkCycle or 0) * 4) % 4 -- 1140
	local hitFlash = es ~= nil and es.hitFlash or 0 -- 1141
	local dtDeath = es and es.deathTime or 1 -- 1142
	local jitterX = (e.hitT > 0 or not e.alive and dtDeath < 0.12) and es ~= nil and math.sin(es.hitJitterPhase) * 2.2 * dScale or 0 -- 1143
	local breathY = e.alive and not moving and e.hitT <= 0 and 1 + math.sin(self.animTime * 2.4 + (es and es.idlePhase or index)) * 0.012 or 1 -- 1146
	local knockX = (e.hitT > 0 and -f * cam:len(3.8 * math.max(0.3, hitFlash)) * dScale or 0) + jitterX -- 1149
	local hitAngle = e.hitT > 0 and -f * 6 or 0 -- 1150
	local dShade = cam:depthShade(depth, depthEnabled) -- 1151
	local shadeMul = depthEnabled and depth > 6 and math.min(1, dShade + 0.06) or 1 -- 1152
	local baseTone = math.floor(255 * shadeMul + 0.5) -- 1153
	local enemyClip = "" -- 1154
	local enemyTint = hitFlash > 0.7 and Color(255, 248, 240, 255) or (hitFlash > 0.12 and Color( -- 1155
		255, -- 1158
		math.floor(218 - 44 * hitFlash + 0.5), -- 1158
		math.floor(192 - 52 * hitFlash + 0.5), -- 1158
		255 -- 1158
	) or Color( -- 1158
		baseTone, -- 1159
		baseTone, -- 1159
		math.min(255, baseTone + (depthEnabled and depth > 6 and 8 or 0)), -- 1159
		255 -- 1159
	)) -- 1159
	local drawHeight = H * 1.01 -- 1160
	local enemyRefH = ENEMY_GUN_REF_H -- 1161
	local cleaving = false -- 1162
	local cleaveFrac = 0 -- 1163
	local function pickDeathClip(hitClip, fallClips) -- 1166
		if dtDeath < 0.085 then -- 1166
			return hitClip -- 1167
		end -- 1167
		if dtDeath < 0.185 then -- 1167
			return fallClips[1] -- 1168
		end -- 1168
		if dtDeath < 0.295 then -- 1168
			return fallClips[2] -- 1169
		end -- 1169
		return EN_GUN_DOWN_CLIP -- 1170
	end -- 1166
	if e.kind == "shield" and ((e.shieldHp or 0) > 0 or not e.alive or e.hitT > 0) then -- 1166
		enemyRefH = ENEMY_SHD_REF_H -- 1174
		if not e.alive then -- 1174
			enemyClip = pickDeathClip(EN_SHD_HIT_CLIP, EN_SHD_FALL_CLIPS) -- 1176
		elseif e.hitT > 0 then -- 1176
			enemyClip = EN_SHD_HIT_CLIP -- 1178
		elseif e.warnT > 0 then -- 1178
			enemyClip = e.warnT > 14 and EN_SHD_BASH_ANTIC_CLIP or EN_SHD_BASH_CLIP -- 1180
		elseif moving then -- 1180
			enemyClip = EN_SHD_WALK_CLIPS[walkStep4 + 1] -- 1182
		else -- 1182
			enemyClip = EN_SHD_IDLE_CLIP -- 1184
		end -- 1184
		if e.alive and (e.shieldHp or 2) <= 1 and hitFlash <= 0.12 then -- 1184
			enemyTint = Color( -- 1187
				math.floor(238 * shadeMul + 0.5), -- 1187
				math.floor(198 * shadeMul + 0.5), -- 1187
				math.floor(174 * shadeMul + 0.5), -- 1187
				255 -- 1187
			) -- 1187
		end -- 1187
	elseif e.kind == "breaker" then -- 1187
		drawHeight = H * 1.03 -- 1190
		enemyRefH = ENEMY_BRK_REF_H -- 1191
		if not e.alive then -- 1191
			enemyClip = pickDeathClip(EN_BRK_HIT_CLIP, EN_BRK_FALL_CLIPS) -- 1193
		elseif e.hitT > 0 then -- 1193
			enemyClip = EN_BRK_HIT_CLIP -- 1195
		elseif (e.swingT or 0) > 0 then -- 1195
			local st = es and es.swingTime or 0 -- 1197
			if st < 0.09 then -- 1197
				enemyClip = EN_BRK_WINDUP_CLIP -- 1199
			elseif st < 0.17 then -- 1199
				enemyClip = EN_BRK_WINDUP_PEAK_CLIP -- 1201
			elseif st < 0.28 then -- 1201
				cleaving = true -- 1203
				cleaveFrac = math.min(1, (st - 0.17) / 0.11) -- 1204
				enemyClip = EN_BRK_CLEAVE_CLIP -- 1205
			else -- 1205
				enemyClip = EN_BRK_RECOVER_CLIP -- 1207
			end -- 1207
		elseif e.warnT > 0 then -- 1207
			enemyClip = e.warnT <= 12 and EN_BRK_WINDUP_PEAK_CLIP or EN_BRK_WINDUP_CLIP -- 1210
		elseif moving then -- 1210
			enemyClip = EN_BRK_WALK_CLIPS[walkStep4 + 1] -- 1212
		else -- 1212
			enemyClip = EN_BRK_WALK_CLIPS[1] -- 1214
		end -- 1214
	elseif e.kind == "leader" then -- 1214
		drawHeight = H * 1.04 -- 1217
		enemyRefH = ENEMY_LDR_REF_H -- 1218
		if not e.alive then -- 1218
			enemyClip = pickDeathClip(EN_LDR_HIT_CLIP, EN_LDR_FALL_CLIPS) -- 1220
		elseif e.hitT > 0 then -- 1220
			enemyClip = EN_LDR_HIT_CLIP -- 1222
		elseif e.warnT > 0 then -- 1222
			enemyClip = e.warnT <= 6 and EN_LDR_FIRE_CLIP or EN_LDR_AIM_CLIP -- 1224
		elseif moving then -- 1224
			enemyClip = EN_LDR_WALK_CLIPS[walkStep4 + 1] -- 1226
		else -- 1226
			enemyClip = EN_LDR_IDLE_CLIP -- 1228
		end -- 1228
	else -- 1228
		enemyRefH = ENEMY_GUN_REF_H -- 1231
		if not e.alive then -- 1231
			enemyClip = pickDeathClip(EN_GUN_HIT_CLIP, EN_GUN_FALL_CLIPS) -- 1233
		elseif e.hitT > 0 then -- 1233
			enemyClip = EN_GUN_HIT_CLIP -- 1235
		elseif e.warnT > 0 then -- 1235
			enemyClip = e.warnT <= 6 and EN_GUN_FIRE_CLIP or EN_GUN_AIM_CLIP -- 1237
		elseif moving then -- 1237
			enemyClip = EN_GUN_WALK_CLIPS[walkStep4 + 1] -- 1239
		else -- 1239
			enemyClip = EN_GUN_IDLE_CLIP -- 1241
		end -- 1241
	end -- 1241
	if enemyClip == EN_GUN_DOWN_CLIP then -- 1241
		enemyRefH = ENEMY_GUN_REF_H -- 1245
	end -- 1245
	if enemyClip ~= "" and assets:tryPlacePath( -- 1245
		enemyClip, -- 1249
		"actor_enemy_" .. tostring(index), -- 1250
		cx + knockX, -- 1251
		by, -- 1252
		drawHeight, -- 1253
		drawHeight, -- 1254
		{ -- 1255
			anchorX = 0.5, -- 1256
			anchorY = 0, -- 1257
			preserveAspect = true, -- 1258
			refHeight = enemyRefH, -- 1259
			facing = f, -- 1260
			angle = hitAngle, -- 1261
			scaleYMul = breathY, -- 1262
			color = enemyTint, -- 1263
			opacity = e.alive and 1 or (dtDeath > 0.3 and 0.78 or 0.94), -- 1264
			layer = enemyLayer -- 1265
		} -- 1265
	) then -- 1265
		if e.kind == "leader" and e.alive then -- 1265
			self.ribbons:updateAndDrawLeader( -- 1269
				fgDraw, -- 1270
				cam, -- 1270
				self.lastRibbonDt, -- 1270
				index, -- 1270
				worldX, -- 1270
				e.y, -- 1270
				e.h, -- 1270
				depth, -- 1270
				f, -- 1270
				dScale, -- 1270
				shadeMul, -- 1270
				1 -- 1270
			) -- 1270
		end -- 1270
		if hitFlash > 0.35 then -- 1270
			fillRadialGlow( -- 1274
				fgGlow, -- 1274
				cx + knockX, -- 1274
				by + H * 0.54, -- 1274
				H * 0.36, -- 1274
				H * 0.4, -- 1274
				Color( -- 1275
					255, -- 1275
					232, -- 1275
					198, -- 1275
					math.floor(92 * hitFlash + 0.5) -- 1275
				), -- 1275
				Color(214, 72, 52, 0), -- 1275
				12 -- 1275
			) -- 1275
		end -- 1275
		if cleaving then -- 1275
			local smFade = 1 - cleaveFrac * 0.65 -- 1279
			local arcX = cx + f * cam:len(14) * dScale -- 1280
			local arcY = by + H * 0.55 -- 1281
			local rOuter = cam:len(26) * dScale -- 1282
			local rInner = cam:len(20) * dScale -- 1283
			fgGlow:drawArc( -- 1284
				Vec2(arcX, arcY), -- 1284
				rOuter, -- 1284
				f > 0 and -56 or 124, -- 1284
				f > 0 and 64 or 244, -- 1284
				3.6 * smFade, -- 1284
				toColor(PALETTE.sealRedBright, 225 * smFade) -- 1284
			) -- 1284
			fgGlow:drawArc( -- 1285
				Vec2(arcX, arcY), -- 1285
				rInner, -- 1285
				f > 0 and -46 or 134, -- 1285
				f > 0 and 54 or 234, -- 1285
				2 * smFade, -- 1285
				toColor(PALETTE.amberCore, 210 * smFade) -- 1285
			) -- 1285
		end -- 1285
		if e.alive and e.warnT > 0 then -- 1285
			self:drawEnemyWarning( -- 1288
				fgGlow, -- 1288
				e, -- 1288
				p, -- 1288
				cam, -- 1288
				f -- 1288
			) -- 1288
		end -- 1288
		return -- 1290
	end -- 1290
	local slot = "enemy_idle" -- 1293
	if not e.alive then -- 1293
		slot = "enemy_down" -- 1294
	elseif e.hitT > 0 then -- 1294
		slot = "enemy_hit" -- 1295
	elseif e.warnT > 0 then -- 1295
		slot = "enemy_aim" -- 1296
	end -- 1296
	local height = e.alive and H or H * 0.24 -- 1297
	if assets:tryPlace( -- 1297
		slot, -- 1298
		"actor_enemy_" .. tostring(index), -- 1298
		cx, -- 1298
		by, -- 1298
		W, -- 1298
		height, -- 1298
		{facing = f, opacity = e.alive and 1 or 0.78, layer = enemyLayer} -- 1298
	) then -- 1298
		if e.alive then -- 1298
			self:drawEnemyArchetypeGear( -- 1302
				fgDraw, -- 1302
				fgGlow, -- 1302
				assets, -- 1302
				e, -- 1302
				index, -- 1302
				cx, -- 1302
				by, -- 1302
				H, -- 1302
				f, -- 1302
				cam, -- 1302
				enemyLayer + 1 -- 1302
			) -- 1302
			if e.warnT > 0 then -- 1302
				self:drawEnemyWarning( -- 1303
					fgGlow, -- 1303
					e, -- 1303
					p, -- 1303
					cam, -- 1303
					f -- 1303
				) -- 1303
			end -- 1303
		end -- 1303
		return -- 1305
	end -- 1305
	if e.alive then -- 1305
		fgDraw:drawRect( -- 1308
			Rect(cx - W * 0.4, by, W * 0.8, height), -- 1308
			Color(96, 56, 48, 220) -- 1308
		) -- 1308
	end -- 1308
end -- 1088
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 1312
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 1312
		local shX = cx + f * cam:len(13) -- 1326
		local cracked = (e.shieldHp or 2) <= 1 -- 1327
		if not assets:tryPlace( -- 1327
			"fe_gear_rattan_shield", -- 1328
			"enemy_shield_" .. tostring(index), -- 1328
			shX, -- 1328
			by + H * 0.44, -- 1328
			cam:len(22), -- 1328
			H * 0.64, -- 1328
			{ -- 1328
				facing = f, -- 1329
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 1330
				layer = layer -- 1331
			} -- 1331
		) then -- 1331
			local shW = math.max( -- 1333
				5, -- 1333
				cam:len(8) -- 1333
			) -- 1333
			fgDraw:drawRect( -- 1334
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 1334
				Color(96, 66, 42, 250), -- 1334
				1.3, -- 1334
				Color(168, 174, 180, 230) -- 1334
			) -- 1334
		end -- 1334
		if cracked then -- 1334
			fgDraw:drawSegment( -- 1337
				Vec2( -- 1337
					shX - cam:len(4), -- 1337
					by + H * 0.3 -- 1337
				), -- 1337
				Vec2( -- 1337
					shX + cam:len(4), -- 1337
					by + H * 0.56 -- 1337
				), -- 1337
				1.4, -- 1337
				Color(24, 18, 16, 235) -- 1337
			) -- 1337
		end -- 1337
	elseif e.kind == "breaker" then -- 1337
		local swing = (e.swingT or 0) > 0 -- 1340
		local handleX0 = cx - f * cam:len(4) -- 1341
		local handleY0 = by + H * 0.44 -- 1342
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 1343
		local tipY = by + H * (swing and 0.46 or 0.78) -- 1344
		fgDraw:drawSegment( -- 1345
			Vec2(handleX0, handleY0), -- 1345
			Vec2(tipX, tipY), -- 1345
			math.max( -- 1345
				2.2, -- 1345
				cam:len(3) -- 1345
			), -- 1345
			Color(98, 66, 44, 255) -- 1345
		) -- 1345
		fgDraw:drawPolygon( -- 1346
			{ -- 1346
				Vec2( -- 1347
					tipX - f * cam:len(3), -- 1347
					tipY - cam:len(4) -- 1347
				), -- 1347
				Vec2( -- 1348
					tipX + f * cam:len(9), -- 1348
					tipY - cam:len(1) -- 1348
				), -- 1348
				Vec2( -- 1349
					tipX + f * cam:len(7), -- 1349
					tipY + cam:len(9) -- 1349
				), -- 1349
				Vec2( -- 1350
					tipX - f * cam:len(2), -- 1350
					tipY + cam:len(6) -- 1350
				) -- 1350
			}, -- 1350
			Color(148, 154, 162, 250), -- 1351
			1, -- 1351
			Color(224, 228, 232, 220) -- 1351
		) -- 1351
		if swing then -- 1351
			fgGlow:drawArc( -- 1353
				Vec2( -- 1353
					cx + f * cam:len(10), -- 1353
					by + H * 0.56 -- 1353
				), -- 1353
				cam:len(18), -- 1353
				f > 0 and -40 or 140, -- 1353
				f > 0 and 50 or 230, -- 1353
				1.8, -- 1353
				toColor(PALETTE.rouge, 195) -- 1353
			) -- 1353
		end -- 1353
	elseif e.kind == "leader" then -- 1353
		local topY = by + H * 1.02 -- 1356
		fgDraw:drawSegment( -- 1357
			Vec2(cx, topY), -- 1357
			Vec2( -- 1357
				cx - f * cam:len(10), -- 1357
				topY + cam:len(9) -- 1357
			), -- 1357
			2.2, -- 1357
			toColor(PALETTE.rouge, 240) -- 1357
		) -- 1357
		fgDraw:drawDot( -- 1358
			Vec2( -- 1358
				cx - f * cam:len(10), -- 1358
				topY + cam:len(9) -- 1358
			), -- 1358
			2.6, -- 1358
			toColor(PALETTE.crimsonCore, 235) -- 1358
		) -- 1358
	end -- 1358
end -- 1312
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 1363
	local s = p.room.scavenger -- 1370
	if s == nil then -- 1370
		return -- 1371
	end -- 1371
	local cx = cam:sx(p.scavX) -- 1372
	local by = cam:sy(s.y) -- 1373
	local H = cam:len(s.h) -- 1374
	local W = cam:len(26) -- 1375
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 1376
	local alert = p.scavChase or p.scavSee > 0 -- 1378
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 1379
	local eyeY = by + H * 0.8 -- 1380
	local coneLen = cam:len(alert and 155 or 115) -- 1381
	fgGlow:drawVertices({ -- 1382
		{ -- 1383
			Vec2(cx + f * 6, eyeY), -- 1383
			toColor(coneCol, alert and 78 or 34) -- 1383
		}, -- 1383
		{ -- 1384
			Vec2(cx + f * coneLen, by + H * 1.05), -- 1384
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1384
		}, -- 1384
		{ -- 1385
			Vec2(cx + f * coneLen, by + 4), -- 1385
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1385
		} -- 1385
	}) -- 1385
	local scavClip = SCAV_WALK_CLIPS[1] -- 1388
	local frame = 0 -- 1389
	local beat4 = math.floor(self.anim.scavCycle * 4) % 4 -- 1390
	if p.scavState == "turn" then -- 1390
		scavClip = SCAV_TURN_CLIP -- 1392
		frame = 2 -- 1393
	elseif p.scavState == "chase" then -- 1393
		scavClip = SCAV_RUN_CLIPS[beat4 + 1] -- 1395
		frame = 3 -- 1396
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 1396
		scavClip = SCAV_WALK_CLIPS[beat4 + 1] -- 1398
		frame = beat4 % 2 -- 1399
	end -- 1399
	local scavBreath = (p.scavState == "stall" or p.scavState == "turn") and 1 + math.sin(self.animTime * 2.5) * 0.012 or 1 -- 1401
	self:drawGroundedShadow( -- 1404
		fgDraw, -- 1404
		assets, -- 1404
		"shadow_scav", -- 1404
		cx, -- 1404
		by, -- 1404
		by, -- 1404
		W * 0.96, -- 1404
		0, -- 1404
		3, -- 1404
		1, -- 1404
		false -- 1404
	) -- 1404
	if assets:tryPlacePath( -- 1404
		scavClip, -- 1405
		"actor_scav", -- 1405
		cx, -- 1405
		by, -- 1405
		H, -- 1405
		H, -- 1405
		{ -- 1405
			anchorX = 0.5, -- 1406
			anchorY = 0, -- 1407
			preserveAspect = true, -- 1408
			refHeight = SCAV_REF_H, -- 1409
			facing = f, -- 1410
			scaleYMul = scavBreath, -- 1411
			layer = 3 -- 1412
		} -- 1412
	) or assets:tryPlace( -- 1412
		"scavenger", -- 1413
		"actor_scav", -- 1413
		cx, -- 1413
		by, -- 1413
		W, -- 1413
		H, -- 1413
		{facing = f, frame = frame, layer = 3} -- 1413
	) then -- 1413
		local px = math.max(0.5, cam.viewH / 720) -- 1414
		local indY = by + H + 16 * px -- 1415
		if p.scavChase then -- 1415
			drawDiamond( -- 1417
				fgGlow, -- 1417
				cx, -- 1417
				indY, -- 1417
				8 * px, -- 1417
				11 * px, -- 1417
				toColor(PALETTE.crimson, 240), -- 1417
				1.4 * px, -- 1417
				toColor(PALETTE.crimsonCore) -- 1417
			) -- 1417
		elseif p.scavSee > 0 then -- 1417
			local frac = math.min(1, p.scavSee / 24) -- 1419
			fgGlow:drawArc( -- 1420
				Vec2(cx, indY), -- 1420
				10 * px, -- 1420
				90, -- 1420
				90 - 360 * frac, -- 1420
				2.2 * px, -- 1420
				toColor(PALETTE.crimson, 235) -- 1420
			) -- 1420
			fgGlow:drawDot( -- 1421
				Vec2(cx, indY), -- 1421
				2.8 * px, -- 1421
				toColor(PALETTE.amber) -- 1421
			) -- 1421
		elseif p.scavState == "turn" then -- 1421
			drawDiamond( -- 1423
				fgGlow, -- 1423
				cx, -- 1423
				indY, -- 1423
				5.5 * px, -- 1423
				7.5 * px, -- 1423
				toColor(PALETTE.amber, 220) -- 1423
			) -- 1423
		end -- 1423
		return -- 1425
	end -- 1425
	fgDraw:drawRect( -- 1427
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1427
		Color(56, 52, 46, 220) -- 1427
	) -- 1427
end -- 1363
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 1431
	local cx = cam:sx(p.dogX) -- 1438
	local by = cam:sy(0) -- 1439
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 1440
	local W = cam:len(34) -- 1441
	local H = cam:len(28) -- 1442
	local dogClip = DOG_WALK_CLIPS[1] -- 1444
	local frame = 0 -- 1445
	if p.dogState == "ear" then -- 1445
		dogClip = DOG_ALERT_CLIP -- 1447
		frame = 1 -- 1448
	elseif p.dogState == "sniff" then -- 1448
		dogClip = DOG_WALK_CLIPS[1] -- 1450
		frame = 3 -- 1451
	elseif p.dogState == "chase" then -- 1451
		local beat6 = math.floor(self.anim.dogCycle * 6) % 6 -- 1453
		dogClip = DOG_RUN_CLIPS[beat6 + 1] -- 1454
		frame = beat6 % 2 == 0 and 0 or 2 -- 1455
	elseif p.dogState == "patrol" or p.dogState == "back" then -- 1455
		local beat4 = math.floor(self.anim.dogCycle * 4) % 4 -- 1457
		dogClip = DOG_WALK_CLIPS[beat4 + 1] -- 1458
		frame = beat4 % 2 == 0 and 0 or 2 -- 1459
	end -- 1459
	self:drawGroundedShadow( -- 1461
		fgDraw, -- 1461
		assets, -- 1461
		"shadow_dog", -- 1461
		cx, -- 1461
		by, -- 1461
		by, -- 1461
		W * 0.92, -- 1461
		0, -- 1461
		3, -- 1461
		1, -- 1461
		false -- 1461
	) -- 1461
	if assets:tryPlacePath( -- 1461
		dogClip, -- 1462
		"actor_dog", -- 1462
		cx, -- 1462
		by, -- 1462
		H, -- 1462
		H, -- 1462
		{ -- 1462
			anchorX = 0.5, -- 1463
			anchorY = 0, -- 1464
			preserveAspect = true, -- 1465
			refHeight = DOG_REF_H, -- 1466
			facing = f, -- 1467
			layer = 3 -- 1468
		} -- 1468
	) or assets:tryPlace( -- 1468
		"dog", -- 1469
		"actor_dog", -- 1469
		cx, -- 1469
		by, -- 1469
		W, -- 1469
		H, -- 1469
		{facing = f, frame = frame, layer = 3} -- 1469
	) then -- 1469
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 1470
		if alert then -- 1470
			local px = math.max(0.5, cam.viewH / 720) -- 1472
			local hx = cx + f * W * 0.34 -- 1473
			local hy = by + H * 0.86 -- 1474
			local rBase = 10 + self.animTime * 40 % 22 -- 1475
			fgGlow:drawArc( -- 1476
				Vec2(hx, hy + 8 * px), -- 1476
				rBase * px, -- 1476
				35, -- 1476
				145, -- 1476
				1.6 * px, -- 1476
				toColor(PALETTE.crimson, 200 * (1 - rBase / 34)) -- 1476
			) -- 1476
		end -- 1476
		return -- 1478
	end -- 1478
	fgDraw:drawRect( -- 1480
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1480
		Color(38, 42, 48, 220) -- 1480
	) -- 1480
end -- 1431
return ____exports -- 1431