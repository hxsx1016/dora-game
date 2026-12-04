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
local ____anim_controller = require("Script.watch.fe.renderer.anim_controller") -- 12
local ActorAnimController = ____anim_controller.ActorAnimController -- 12
local ____cloth_ribbon = require("Script.watch.fe.renderer.cloth_ribbon") -- 13
local ClothRibbonSystem = ____cloth_ribbon.ClothRibbonSystem -- 13
local ____theme = require("Script.watch.fe.theme") -- 14
local PALETTE = ____theme.PALETTE -- 14
local drawDiamond = ____theme.drawDiamond -- 14
local fillRadialGlow = ____theme.fillRadialGlow -- 14
local toColor = ____theme.toColor -- 14
local function strideAt(actor) -- 35
	return { -- 36
		actor = actor, -- 36
		x = actor.x, -- 36
		depth = actor.depth, -- 36
		speed = 0, -- 36
		cycle = 0, -- 36
		sampledCycle = 0, -- 36
		sinceSample = 0, -- 36
		effort = 0 -- 36
	} -- 36
end -- 35
local RUN_START_T = 0.095 -- 39
local RUN_STOP_T = 0.125 -- 40
local function advanceStride(stride, steps, dt) -- 42
	local a = stride.actor -- 43
	local distance = 0 -- 44
	if steps > 0 then -- 45
		local dx = a.x - stride.x -- 46
		local depth = a.depth - stride.depth -- 47
		distance = math.sqrt(dx * dx + depth * depth) -- 48
		local speed = distance / (steps * STEP) -- 49
		stride.speed = speed <= 420 and speed or 0 -- 50
		stride.x = a.x -- 51
		stride.depth = a.depth -- 52
		stride.sinceSample = 0 -- 53
	else -- 53
		stride.sinceSample = math.min(STEP, stride.sinceSample + dt) -- 55
	end -- 55
	if not a.alive or not a.onGround or a.crouch or a.covered or a.rollT > 0 then -- 57
		stride.effort = 0 -- 58
		return -- 59
	end -- 59
	if stride.speed > 8 then -- 61
		stride.effort = math.min(1, stride.effort + dt / RUN_START_T) -- 62
		local strideLength = a.h * (a.w <= 28 and 1.4 or 1.32) -- 63
		stride.sampledCycle = (stride.sampledCycle + distance / strideLength) % 1 -- 64
		stride.cycle = (stride.sampledCycle + stride.speed * stride.sinceSample / strideLength) % 1 -- 66
	else -- 66
		stride.effort = math.max(0, stride.effort - dt / RUN_STOP_T) -- 68
	end -- 68
end -- 42
local DUST_LIFE = 0.24 -- 72
local ZS_IDLE_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_idle_0", "assets/art/actors_zhoushu_anim.clip|zs_idle_1", "assets/art/actors_zhoushu_anim.clip|zs_idle_2", "assets/art/actors_zhoushu_anim.clip|zs_idle_3"} -- 74
local ZS_JUMP_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_jump_0", "assets/art/actors_zhoushu_anim.clip|zs_jump_1", "assets/art/actors_zhoushu_anim.clip|zs_jump_2", "assets/art/actors_zhoushu_anim.clip|zs_jump_3"} -- 80
local ZS_LAND_RUN_CLIP = "assets/art/actors_zhoushu_anim.clip|zs_land_run" -- 86
local ZS_TURN_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_turn_0", "assets/art/actors_zhoushu_anim.clip|zs_turn_1"} -- 87
local ZS_FIRE_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_fire_0", "assets/art/actors_zhoushu_anim.clip|zs_fire_1", "assets/art/actors_zhoushu_anim.clip|zs_fire_2", "assets/art/actors_zhoushu_anim.clip|zs_fire_3"} -- 91
local ZS_AIM_STAND_BODY = "assets/art/actors_zhoushu_anim.clip|zs_aim_stand_body" -- 97
local ZS_AIM_LOWER_CLIPS = { -- 98
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_0", -- 99
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_1", -- 100
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_2", -- 101
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_3", -- 102
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_4", -- 103
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_5", -- 104
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_6", -- 105
	"assets/art/actors_zhoushu_anim.clip|zs_aim_lower_7" -- 106
} -- 106
local ZS_AIM_ARMS_MUSKET = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_musket" -- 108
local ZS_AIM_ARMS_LANTERN = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_lantern" -- 109
local ZS_AIM_ARMS_ECHO = "assets/art/actors_zhoushu_anim.clip|zs_aim_arms_echo" -- 110
local ZS_COVER_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_cover_0", "assets/art/actors_zhoushu_anim.clip|zs_cover_1"} -- 112
local ZS_HIT_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_hit_0", "assets/art/actors_zhoushu_anim.clip|zs_hit_1"} -- 116
local ZS_PUSH_CLIPS = {"assets/art/actors_zhoushu_anim.clip|zs_push_0", "assets/art/actors_zhoushu_anim.clip|zs_push_1", "assets/art/actors_zhoushu_anim.clip|zs_push_2", "assets/art/actors_zhoushu_anim.clip|zs_push_3"} -- 120
local XM_IDLE_CLIPS = {"assets/art/actors_xiaoman_anim.clip|xm_idle_0", "assets/art/actors_xiaoman_anim.clip|xm_idle_1", "assets/art/actors_xiaoman_anim.clip|xm_idle_2", "assets/art/actors_xiaoman_anim.clip|xm_idle_3"} -- 127
local XM_JUMP_CLIPS = {"assets/art/actors_xiaoman_anim.clip|xm_jump_0", "assets/art/actors_xiaoman_anim.clip|xm_jump_1", "assets/art/actors_xiaoman_anim.clip|xm_jump_2", "assets/art/actors_xiaoman_anim.clip|xm_jump_3"} -- 133
local XM_LAND_RUN_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_land_run" -- 139
local XM_TURN_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_turn_0" -- 140
local XM_CRAWL_CLIPS = { -- 141
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_0", -- 142
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_1", -- 143
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_2", -- 144
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_3", -- 145
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_4", -- 146
	"assets/art/actors_xiaoman_anim.clip|xm_crawl_5" -- 147
} -- 147
local XM_PULL_MID_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_pull_mid" -- 149
local XM_THROW_REL_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_throw_rel" -- 150
local XM_FEAR_B_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_fear_b" -- 151
local XM_PEEK_B_CLIP = "assets/art/actors_xiaoman_anim.clip|xm_peek_b" -- 152
local EN_GUN_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_idle_0" -- 154
local EN_GUN_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_gun_walk_0", "assets/art/actors_enemies_anim.clip|en_gun_walk_1", "assets/art/actors_enemies_anim.clip|en_gun_walk_2", "assets/art/actors_enemies_anim.clip|en_gun_walk_3"} -- 155
local EN_GUN_AIM_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_aim" -- 161
local EN_GUN_FIRE_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_fire" -- 162
local EN_GUN_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_hit" -- 163
local EN_GUN_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_gun_fall_0", "assets/art/actors_enemies_anim.clip|en_gun_fall_1"} -- 164
local EN_GUN_DOWN_CLIP = "assets/art/actors_enemies_anim.clip|en_gun_down" -- 168
local EN_SHD_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_idle" -- 170
local EN_SHD_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_shd_walk_0", "assets/art/actors_enemies_anim.clip|en_shd_walk_1", "assets/art/actors_enemies_anim.clip|en_shd_walk_2", "assets/art/actors_enemies_anim.clip|en_shd_walk_3"} -- 171
local EN_SHD_BASH_ANTIC_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_bash_antic" -- 177
local EN_SHD_BASH_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_bash" -- 178
local EN_SHD_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_shd_hit" -- 179
local EN_SHD_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_shd_fall_0", "assets/art/actors_enemies_anim.clip|en_shd_fall_1"} -- 180
local EN_BRK_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_brk_walk_0", "assets/art/actors_enemies_anim.clip|en_brk_walk_1", "assets/art/actors_enemies_anim.clip|en_brk_walk_2", "assets/art/actors_enemies_anim.clip|en_brk_walk_3"} -- 185
local EN_BRK_WINDUP_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_windup" -- 191
local EN_BRK_WINDUP_PEAK_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_windup_peak" -- 192
local EN_BRK_CLEAVE_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_cleave" -- 193
local EN_BRK_RECOVER_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_recover" -- 194
local EN_BRK_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_brk_hit" -- 195
local EN_BRK_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_brk_fall_0", "assets/art/actors_enemies_anim.clip|en_brk_fall_1"} -- 196
local EN_LDR_IDLE_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_idle" -- 201
local EN_LDR_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|en_ldr_walk_0", "assets/art/actors_enemies_anim.clip|en_ldr_walk_1", "assets/art/actors_enemies_anim.clip|en_ldr_walk_2", "assets/art/actors_enemies_anim.clip|en_ldr_walk_3"} -- 202
local EN_LDR_AIM_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_aim" -- 208
local EN_LDR_FIRE_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_fire" -- 209
local EN_LDR_HIT_CLIP = "assets/art/actors_enemies_anim.clip|en_ldr_hit" -- 210
local EN_LDR_FALL_CLIPS = {"assets/art/actors_enemies_anim.clip|en_ldr_fall_0", "assets/art/actors_enemies_anim.clip|en_ldr_fall_1"} -- 211
local SCAV_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|scav_walk_0", "assets/art/actors_enemies_anim.clip|scav_walk_1", "assets/art/actors_enemies_anim.clip|scav_walk_2", "assets/art/actors_enemies_anim.clip|scav_walk_3"} -- 216
local SCAV_TURN_CLIP = "assets/art/actors_enemies_anim.clip|scav_turn" -- 222
local SCAV_RUN_CLIPS = {"assets/art/actors_enemies_anim.clip|scav_run_0", "assets/art/actors_enemies_anim.clip|scav_run_1", "assets/art/actors_enemies_anim.clip|scav_run_2", "assets/art/actors_enemies_anim.clip|scav_run_3"} -- 223
local DOG_WALK_CLIPS = {"assets/art/actors_enemies_anim.clip|dog_walk_0", "assets/art/actors_enemies_anim.clip|dog_walk_1", "assets/art/actors_enemies_anim.clip|dog_walk_2", "assets/art/actors_enemies_anim.clip|dog_walk_3"} -- 230
local DOG_ALERT_CLIP = "assets/art/actors_enemies_anim.clip|dog_alert" -- 236
local DOG_RUN_CLIPS = { -- 237
	"assets/art/actors_enemies_anim.clip|dog_run_0", -- 238
	"assets/art/actors_enemies_anim.clip|dog_run_1", -- 239
	"assets/art/actors_enemies_anim.clip|dog_run_2", -- 240
	"assets/art/actors_enemies_anim.clip|dog_run_3", -- 241
	"assets/art/actors_enemies_anim.clip|dog_run_4", -- 242
	"assets/art/actors_enemies_anim.clip|dog_run_5" -- 243
} -- 243
local SLIDE_DUST_CLIPS = {"assets/art/vfx_ming_fx.clip|dust_0", "assets/art/vfx_ming_fx.clip|dust_1"} -- 246
local IDLE_PING_PONG = { -- 251
	-1, -- 251
	0, -- 251
	1, -- 251
	2, -- 251
	3, -- 251
	2, -- 251
	1, -- 251
	0 -- 251
} -- 251
____exports.ActorsRenderer = __TS__Class() -- 253
local ActorsRenderer = ____exports.ActorsRenderer -- 253
ActorsRenderer.name = "ActorsRenderer" -- 253
function ActorsRenderer.prototype.____constructor(self) -- 253
	self.slideDust = {} -- 254
	self.dustCooldown = 0 -- 255
	self.slideDuration = 0 -- 256
	self.slideRemainder = 0 -- 257
	self.strideTick = 0 -- 258
	self.anim = __TS__New(ActorAnimController) -- 261
	self.ribbons = __TS__New(ClothRibbonSystem) -- 262
	self.animTime = 0 -- 263
	self.lastRibbonDt = 0 -- 264
	self.previousAxle = 0 -- 265
	self.cartMoving = false -- 266
	self.previousBottle = false -- 267
	self.hitStartTick = 0 -- 269
	self.hitUntil = -1 -- 270
	self.throwStartTick = 0 -- 271
	self.throwUntil = -1 -- 272
	self.shotStartTick = 0 -- 273
	self.shotUntil = -1 -- 274
	self.muzzleWorldX = 0 -- 277
	self.muzzleWorldY = 0 -- 278
	self.muzzleValid = false -- 279
end -- 253
function ActorsRenderer.prototype.drainFootsteps(self) -- 281
	return self.anim:drainFootsteps() -- 282
end -- 281
function ActorsRenderer.prototype.previewShotMuzzle(self, p, trace) -- 287
	self.shotOrigin = not p.childMode and trace ~= nil and ({x = trace.x0, y = trace.y0}) or nil -- 288
	return self.shotOrigin -- 289
end -- 287
function ActorsRenderer.prototype.reset(self, p) -- 292
	self.slideDust = {} -- 293
	self.dustCooldown = 0 -- 294
	self.slideDuration = 0 -- 295
	self.slideRemainder = 0 -- 296
	self.strideTick = p.ticks -- 297
	self.playerStride = strideAt(p.player) -- 298
	self.partnerStride = strideAt(p.partner) -- 299
	self.anim:reset(p) -- 300
	self.ribbons:reset() -- 301
	self.shotOrigin = nil -- 302
	self.animTime = 0 -- 303
	self.lastRibbonDt = 0 -- 304
	self.previousAxle = p.cartAxle -- 305
	self.cartMoving = false -- 306
	self.previousBottle = p.hasBottle -- 307
	self.previousTrace = p.trace -- 308
	self.hitStartTick = 0 -- 309
	self.hitUntil = -1 -- 310
	self.throwStartTick = 0 -- 311
	self.throwUntil = -1 -- 312
	self.shotStartTick = 0 -- 313
	self.shotUntil = -1 -- 314
	self.muzzleValid = false -- 315
end -- 292
function ActorsRenderer.prototype.update(self, dt, p, cam, playerHit) -- 319
	self.lastRibbonDt = dt -- 320
	self.animTime = self.animTime + dt -- 321
	self.ribbons:advanceClock(dt) -- 322
	if playerHit then -- 324
		self.hitStartTick = p.ticks -- 325
		self.hitUntil = p.ticks + 16 -- 326
		self.anim.player:triggerHit(p.player.facing) -- 327
		self.ribbons:impulseSoldier(-p.player.facing * 220, 140) -- 328
	end -- 328
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 330
		self.throwStartTick = p.ticks -- 331
		self.throwUntil = p.ticks + 16 -- 332
		self.ribbons:impulseChild(-p.player.facing * 120, 80) -- 333
	end -- 333
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 335
		self.shotStartTick = p.ticks -- 336
		self.shotUntil = p.ticks + 18 -- 337
		local tdx = p.trace.x1 - p.trace.x0 -- 338
		local tdy = p.trace.y1 - p.trace.y0 -- 339
		local shotDir = tdx < 0 and -1 or 1 -- 340
		local aimDeg = math.atan( -- 341
			tdy, -- 341
			math.max( -- 341
				1, -- 341
				math.abs(tdx) -- 341
			) -- 341
		) * (180 / math.pi) -- 341
		self.anim.player:triggerShot(aimDeg, shotDir) -- 342
		self.ribbons:impulseSoldier(-shotDir * 165, 65) -- 343
	end -- 343
	if not p.childMode and self.anim.player.aimHoldTimer > 0 and dt > 0 then -- 346
		local aimW = cam:screenToWorld(p.aimX, p.aimY) -- 347
		local shX = p.player.x -- 348
		local shY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.72 -- 349
		local adx = aimW.x - shX -- 350
		local ady = aimW.y - shY -- 351
		if math.abs(adx) > 4 or math.abs(ady) > 4 then -- 352
			local af = adx < 0 and -1 or 1 -- 353
			local deg = math.atan( -- 354
				ady, -- 354
				math.max( -- 354
					8, -- 354
					math.abs(adx) -- 354
				) -- 354
			) * (180 / math.pi) -- 354
			self.anim.player:trackAimAngle(deg, af, dt) -- 355
		end -- 355
	end -- 355
	self.cartMoving = math.abs(p.cartAxle - self.previousAxle) > 0.01 -- 359
	self.previousAxle = p.cartAxle -- 360
	self.previousBottle = p.hasBottle -- 361
	self.previousTrace = p.trace -- 362
	local ____opt_0 = self.playerStride -- 363
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 363
		self.playerStride = strideAt(p.player) -- 364
	end -- 364
	local ____opt_2 = self.partnerStride -- 366
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 366
		self.partnerStride = strideAt(p.partner) -- 367
	end -- 367
	local steps = math.max(0, p.ticks - self.strideTick) -- 369
	advanceStride(self.playerStride, steps, dt) -- 370
	advanceStride(self.partnerStride, steps, dt) -- 371
	self.strideTick = p.ticks -- 372
	self:updateSlide(dt, steps, p, self.playerStride.speed) -- 373
	local wasGrounded = self.anim.player.wasOnGround -- 375
	self.anim.player:update( -- 376
		dt, -- 377
		p.player, -- 378
		self.playerStride.cycle, -- 379
		self.playerStride.speed, -- 380
		self.playerStride.effort, -- 381
		p.player.covered or p.coverHug, -- 382
		self.anim.footstepCues -- 383
	) -- 383
	if wasGrounded and not self.anim.player.wasOnGround and p.player.vy > 40 then -- 385
		if p.childMode then -- 386
			self.ribbons:impulseChild(-p.player.facing * 70, -140) -- 386
		else -- 386
			self.ribbons:impulseSoldier(-p.player.facing * 80, -150) -- 387
		end -- 387
	elseif not wasGrounded and self.anim.player.wasOnGround then -- 388
		if p.childMode then -- 389
			self.ribbons:impulseChild(-p.player.facing * 90, 120) -- 389
		else -- 389
			self.ribbons:impulseSoldier(-p.player.facing * 110, 135) -- 390
		end -- 390
	end -- 390
	self.anim.partner:update( -- 393
		dt, -- 394
		p.partner, -- 395
		self.partnerStride.cycle, -- 396
		self.partnerStride.speed, -- 397
		self.partnerStride.effort, -- 398
		p.partner.covered, -- 399
		self.anim.footstepCues -- 400
	) -- 400
	self.anim:updateEnemiesAndNpcs(dt, p) -- 402
end -- 319
function ActorsRenderer.prototype.slidePhase(self, a) -- 405
	local remaining = math.max(0, a.rollT - self.slideRemainder) -- 406
	return self.slideDuration > 0 and 1 - remaining / self.slideDuration or 0 -- 407
end -- 405
function ActorsRenderer.prototype.updateSlide(self, dt, steps, p, speed) -- 410
	local a = p.player -- 411
	local slidingActive = not p.childMode and a.rollT > 0 -- 412
	local progress = 0 -- 413
	if slidingActive then -- 414
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 415
			0, -- 416
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 416
		) -- 416
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 417
		progress = self:slidePhase(a) -- 418
		self.dustCooldown = self.dustCooldown - dt -- 419
		if a.onGround and speed > 8 and progress >= 0.14 and progress < 0.78 and self.dustCooldown <= 0 then -- 420
			local ____self_slideDust_4 = self.slideDust -- 421
			____self_slideDust_4[#____self_slideDust_4 + 1] = { -- 421
				x = a.x + a.facing * a.h * 0.34, -- 422
				y = a.y, -- 423
				depth = a.depth, -- 424
				facing = a.facing, -- 425
				life = DUST_LIFE -- 426
			} -- 426
			self.dustCooldown = 0.036 -- 428
		end -- 428
	else -- 428
		self.slideDuration = 0 -- 431
		self.slideRemainder = 0 -- 432
		self.dustCooldown = 0 -- 433
	end -- 433
	self.anim:updateSlideGhosts(dt, a, slidingActive, progress) -- 435
	local write = 0 -- 436
	for ____, dust in ipairs(self.slideDust) do -- 437
		dust.life = dust.life - dt -- 438
		if dust.life > 0 then -- 439
			self.slideDust[write + 1] = dust -- 440
			write = write + 1 -- 441
		end -- 441
	end -- 441
	__TS__ArraySetLength(self.slideDust, write) -- 444
end -- 410
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 447
	if p.paused then -- 455
		self.lastRibbonDt = 0 -- 455
	end -- 455
	self.muzzleValid = false -- 456
	self:drawSlideDust(fgGlow, assets, p, cam) -- 457
	self:drawSlideAfterimages(fgGlow, assets, p, cam) -- 458
	local i = 0 -- 460
	do -- 460
		i = 0 -- 461
		while i < #p.enemies do -- 461
			self:drawEnemy( -- 462
				fgDraw, -- 462
				fgGlow, -- 462
				assets, -- 462
				p.enemies[i + 1], -- 462
				i, -- 462
				p, -- 462
				cam -- 462
			) -- 462
			i = i + 1 -- 461
		end -- 461
	end -- 461
	if p.room.key == "village" and p.room.scavenger ~= nil then -- 465
		self:drawScavenger( -- 466
			fgDraw, -- 466
			fgGlow, -- 466
			assets, -- 466
			p, -- 466
			cam -- 466
		) -- 466
	end -- 466
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 469
		self:drawDog( -- 470
			fgDraw, -- 470
			fgGlow, -- 470
			assets, -- 470
			p, -- 470
			cam -- 470
		) -- 470
	end -- 470
	if p.partner.alive and not (pose and pose.partner) then -- 473
		local partnerIsChild = p.partner.w <= 28 -- 474
		if partnerIsChild then -- 475
			self:drawXiaoman( -- 476
				fgDraw, -- 476
				fgGlow, -- 476
				assets, -- 476
				p.partner, -- 476
				p, -- 476
				cam, -- 476
				false -- 476
			) -- 476
		else -- 476
			self:drawZhouShu( -- 478
				fgDraw, -- 478
				fgGlow, -- 478
				assets, -- 478
				p.partner, -- 478
				p, -- 478
				cam, -- 478
				false -- 478
			) -- 478
		end -- 478
	end -- 478
	if p.player.alive then -- 482
		if p.childMode then -- 483
			self:drawXiaoman( -- 484
				fgDraw, -- 484
				fgGlow, -- 484
				assets, -- 484
				p.player, -- 484
				p, -- 484
				cam, -- 484
				true -- 484
			) -- 484
		else -- 484
			self:drawZhouShu( -- 486
				fgDraw, -- 486
				fgGlow, -- 486
				assets, -- 486
				p.player, -- 486
				p, -- 486
				cam, -- 486
				true, -- 486
				pose and pose.player -- 486
			) -- 486
		end -- 486
	end -- 486
	self.lastRibbonDt = 0 -- 489
	self.shotOrigin = nil -- 490
end -- 447
function ActorsRenderer.prototype.drawSlideAfterimages(self, fgGlow, assets, p, cam) -- 494
	local ghosts = self.anim.slideGhosts -- 495
	if #ghosts == 0 then -- 496
		return -- 497
	end -- 497
	local depthEnabled = p.room.depth ~= nil -- 499
	local a = p.player -- 500
	do -- 500
		local i = 0 -- 501
		while i < #ghosts do -- 501
			local g = ghosts[i + 1] -- 502
			local k = g.life / g.maxLife -- 503
			local dScale = cam:depthScale(g.depth, depthEnabled) -- 504
			local gx = cam:sx(g.x) -- 505
			local gy = cam:sy(g.y, g.depth) -- 506
			local W = cam:len(a.w) * dScale -- 507
			local H = cam:len(a.h) * dScale -- 508
			local layer = depthEnabled and depthOrder(g.depth, 3) or 3 -- 509
			assets:tryPlaceSlide( -- 510
				"actor_soldier_ghost_" .. tostring(i), -- 510
				gx, -- 510
				gy, -- 510
				W, -- 510
				H, -- 510
				g.progress, -- 510
				{ -- 510
					facing = g.facing, -- 511
					layer = layer, -- 512
					color = Color(138, 174, 212, 255), -- 513
					opacity = k * 0.36 -- 514
				} -- 514
			) -- 514
			if k > 0.45 then -- 517
				local sx = gx - g.facing * cam:len(10) * dScale -- 518
				local sy = gy + cam:len(5 + i % 2 * 8) * dScale -- 519
				fgGlow:drawSegment( -- 520
					Vec2(sx, sy), -- 521
					Vec2( -- 522
						sx - g.facing * cam:len(22 * k) * dScale, -- 522
						sy + cam:len(1.5) -- 522
					), -- 522
					1.2, -- 523
					Color( -- 524
						186, -- 524
						206, -- 524
						224, -- 524
						math.floor(92 * k + 0.5) -- 524
					) -- 524
				) -- 524
			end -- 524
			i = i + 1 -- 501
		end -- 501
	end -- 501
end -- 494
function ActorsRenderer.prototype.drawSlideDust(self, draw, assets, p, cam) -- 530
	local depthEnabled = p.room.depth ~= nil -- 531
	do -- 531
		local i = 0 -- 532
		while i < #self.slideDust do -- 532
			local dust = self.slideDust[i + 1] -- 533
			local alpha = dust.life / DUST_LIFE -- 534
			local spread = 1 - alpha -- 535
			local dScale = cam:depthScale(dust.depth, depthEnabled) -- 536
			local x = cam:sx(dust.x - dust.facing * spread * 17) -- 537
			local y = cam:sy(dust.y + 1.5 + spread * 2, dust.depth) -- 538
			local dustSz = cam:len(14 + spread * 16) * dScale -- 539
			local clip = SLIDE_DUST_CLIPS[(spread < 0.45 and 0 or 1) + 1] -- 540
			if not assets:tryPlacePath( -- 541
				clip, -- 541
				"slide_dust_" .. tostring(i), -- 541
				x, -- 541
				y, -- 541
				dustSz * 1.25, -- 541
				dustSz, -- 541
				{ -- 541
					anchorX = 0.5, -- 542
					anchorY = 0, -- 543
					preserveAspect = true, -- 544
					facing = dust.facing, -- 545
					opacity = alpha * 0.85, -- 546
					layer = depthEnabled and depthOrder(dust.depth, 5) or 6 -- 547
				} -- 547
			) then -- 547
				draw:drawEllipse( -- 549
					Vec2(x, y), -- 549
					cam:len(5 + spread * 7), -- 549
					cam:len(1.5 + spread * 2), -- 549
					Color(166, 147, 124, 170 * alpha) -- 550
				) -- 550
			end -- 550
			if spread < 0.45 then -- 552
				draw:drawDot( -- 554
					Vec2( -- 555
						x - dust.facing * cam:len(4 * spread), -- 555
						y + cam:len(2 + spread * 5) -- 555
					), -- 555
					1.3, -- 556
					Color( -- 557
						238, -- 557
						186, -- 557
						112, -- 557
						math.floor(148 * alpha + 0.5) -- 557
					) -- 557
				) -- 557
			end -- 557
			i = i + 1 -- 532
		end -- 532
	end -- 532
end -- 530
function ActorsRenderer.prototype.supportGroundY(self, p, a) -- 564
	local half = a.w * 0.5 -- 565
	local g = 0 -- 566
	local i = 0 -- 567
	do -- 567
		i = 0 -- 568
		while i < #p.room.floors do -- 568
			local f = p.room.floors[i + 1] -- 569
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g and overlapsDepth(a.depth, f.depth, ACTOR_DEPTH_HALF) then -- 570
				g = f.y -- 572
			end -- 572
			i = i + 1 -- 568
		end -- 568
	end -- 568
	do -- 568
		i = 0 -- 575
		while i < #p.boxes do -- 575
			do -- 575
				local b = p.boxes[i + 1] -- 576
				if b.broken == true or b.hidden == true or b.soft == true then -- 577
					goto __continue62 -- 578
				end -- 578
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 580
					g = b.y1 -- 582
				end -- 582
			end -- 582
			::__continue62:: -- 582
			i = i + 1 -- 575
		end -- 575
	end -- 575
	return g -- 585
end -- 564
function ActorsRenderer.prototype.drawGroundedShadow(self, overlayDraw, assets, shadowKey, cx, by, shadowY, wPx, airHeightWorld, actorLayer, depthScale, isControlled) -- 588
	local airborne = airHeightWorld > 1.5 -- 601
	local heightShrink = airborne and math.max(0.54, 1 / (1 + airHeightWorld / 82)) or 1 -- 602
	local shW = math.max(16, wPx * 1.48 * heightShrink) -- 603
	local shH = math.max(6, wPx * 0.42 * heightShrink) -- 604
	assets:tryPlace( -- 605
		airborne and "dp_shadow_air" or "dp_shadow_contact", -- 605
		shadowKey, -- 605
		cx, -- 605
		shadowY + 1, -- 605
		shW, -- 605
		shH, -- 605
		{layer = actorLayer - 1, opacity = airborne and 0.88 or (isControlled and 0.92 or 0.82)} -- 605
	) -- 605
	if airborne then -- 609
		local tickTop = math.min( -- 610
			by - 2, -- 610
			shadowY + math.max(6, (by - shadowY) * 0.35) -- 610
		) -- 610
		if tickTop > shadowY + 3 then -- 611
			overlayDraw:drawSegment( -- 612
				Vec2(cx, shadowY + 2), -- 612
				Vec2(cx, tickTop), -- 612
				1.1, -- 612
				Color(148, 178, 202, 118) -- 612
			) -- 612
		end -- 612
	elseif isControlled then -- 614
		local rx = shW * 0.38 -- 615
		local ry = math.max(2.2, shH * 0.32) -- 616
		local ring = {} -- 617
		do -- 617
			local i = 0 -- 618
			while i < 12 do -- 618
				local ang = i / 12 * math.pi * 2 -- 619
				ring[#ring + 1] = Vec2( -- 620
					cx + math.cos(ang) * rx, -- 620
					shadowY + 1 + math.sin(ang) * ry -- 620
				) -- 620
				i = i + 1 -- 618
			end -- 618
		end -- 618
		overlayDraw:drawPolygon( -- 622
			ring, -- 622
			Color(0, 0, 0, 0), -- 622
			0.9, -- 622
			Color( -- 622
				146, -- 622
				178, -- 622
				200, -- 622
				math.floor(74 * depthScale + 0.5) -- 622
			) -- 622
		) -- 622
	end -- 622
end -- 588
function ActorsRenderer.prototype.drawZhouShu(self, fgDraw, fgGlow, assets, a, p, cam, isControlled, bodyPlaced) -- 627
	if bodyPlaced == nil then -- 635
		bodyPlaced = false -- 635
	end -- 635
	local cx = cam:sx(a.x) -- 637
	local by = cam:sy(a.y, a.depth) -- 638
	local depthEnabled = p.room.depth ~= nil -- 639
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 640
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 641
	local airH = math.max(0, a.y - groundY) -- 642
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 643
	local H = cam:len(a.h) * dScale -- 644
	local W = cam:len(a.w) * dScale -- 645
	local f = a.facing -- 646
	local speed = math.max( -- 647
		math.abs(a.vx), -- 647
		math.abs(a.depthSpeed) -- 647
	) -- 647
	local motion = isControlled and self.anim.player or self.anim.partner -- 648
	local juice = motion:sampleJuice(cam.ppu) -- 649
	local drawX = cx + juice.offsetX * dScale -- 650
	local actorLayer = depthEnabled and depthOrder(a.depth, 4) or 4 -- 651
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 652
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 653
	local tone = math.floor(255 * shadeMul + 0.5) -- 654
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 655
		tone, -- 655
		tone, -- 655
		math.min(255, tone + 8), -- 655
		255 -- 655
	) or nil -- 655
	local hitTint = juice.hitFlash > 0.72 and Color(255, 246, 236, 255) or (juice.hitFlash > 0.12 and Color( -- 657
		255, -- 660
		math.floor(226 - 44 * juice.hitFlash + 0.5), -- 660
		math.floor(206 - 52 * juice.hitFlash + 0.5), -- 660
		255 -- 660
	) or depthTint) -- 661
	self:drawGroundedShadow( -- 663
		fgDraw, -- 663
		assets, -- 663
		"shadow_soldier", -- 663
		cx, -- 663
		by, -- 663
		shadowY, -- 663
		W, -- 663
		airH, -- 663
		actorLayer, -- 663
		dScale, -- 663
		isControlled -- 663
	) -- 663
	if bodyPlaced then -- 664
		self.ribbons:updateAndDrawSoldier( -- 666
			fgDraw, -- 667
			cam, -- 667
			self.lastRibbonDt, -- 667
			a.x, -- 667
			a.y, -- 667
			a.h, -- 667
			a.depth, -- 667
			f, -- 667
			dScale, -- 667
			shadeMul, -- 667
			(a.covered or p.coverHug) and 0.85 or 1 -- 668
		) -- 668
		return -- 670
	end -- 670
	local slot = "soldier_idle" -- 673
	local animClip = "" -- 674
	local height = H -- 675
	local frame = 0 -- 676
	local facing = f -- 677
	local extraScaleY = 1 -- 678
	local crouchRibbonMul = 1 -- 679
	local step = math.floor(self.animTime * 10) -- 680
	local ____isControlled_9 -- 681
	if isControlled then -- 681
		____isControlled_9 = self.playerStride -- 681
	else -- 681
		____isControlled_9 = self.partnerStride -- 681
	end -- 681
	local gait = ____isControlled_9 -- 681
	local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 683
	local canAimDecouple = isControlled and not peacefulRoom and p.ticks >= self.hitUntil and a.rollT <= 0 and not p.gripping and not (a.covered or p.coverHug) and p.escort.state ~= "calming" and p.phase ~= "prologue-give" and p.phase ~= "gate-send" and a.onGround and (p.ticks < self.shotUntil or motion.aimHoldTimer > 0.02) -- 684
	if canAimDecouple then -- 696
		local aimFace = motion.aimFacing -- 698
		local runningNow = (gait and gait.speed or 0) > 10 -- 699
		local rawCycle = gait ~= nil and gait.cycle or 0 -- 700
		local effCycle = motion.backpedaling and 1 - rawCycle % 1 or rawCycle % 1 -- 701
		local lowerIdx = math.floor(effCycle * 8) % 8 -- 702
		local bodyClip = runningNow and ZS_AIM_LOWER_CLIPS[lowerIdx + 1] or ZS_AIM_STAND_BODY -- 703
		local bodyPlacedOk = assets:tryPlacePath( -- 705
			bodyClip, -- 705
			"actor_soldier", -- 705
			drawX, -- 705
			by, -- 705
			H, -- 705
			H, -- 705
			{ -- 705
				anchorX = 0.5, -- 706
				anchorY = 0, -- 707
				preserveAspect = true, -- 708
				facing = aimFace, -- 709
				angle = juice.angleOffset, -- 710
				scaleXMul = juice.scaleXMul, -- 711
				scaleYMul = juice.scaleYMul, -- 712
				color = hitTint, -- 713
				layer = actorLayer -- 714
			} -- 714
		) -- 714
		local wep = p.equippedWeapon -- 718
		local armsClip = wep == "lantern_gun" and ZS_AIM_ARMS_LANTERN or (wep == "echo_gun" and ZS_AIM_ARMS_ECHO or ZS_AIM_ARMS_MUSKET) -- 719
		local recoilK = motion.recoilSpring * motion.recoilSpring -- 722
		local pitchDeg = math.max( -- 723
			-45, -- 723
			math.min(55, motion.aimAngleDeg + recoilK * 7.5) -- 723
		) -- 723
		local pitchRad = pitchDeg * (math.pi / 180) -- 724
		local kickWorld = recoilK * 5.2 -- 725
		local bodyAngle = juice.angleOffset * (math.pi / 180) -- 728
		local shoulderX = -aimFace * cam:len(1.2) * dScale * juice.scaleXMul -- 729
		local shoulderY = H * 0.672 * juice.scaleYMul -- 730
		local kick = cam:len(kickWorld) * dScale -- 731
		local shScreenX = math.floor(drawX + 0.5) + shoulderX * math.cos(bodyAngle) + shoulderY * math.sin(bodyAngle) - aimFace * math.cos(pitchRad) * kick -- 732
		local shScreenY = math.floor(by + 0.5) + shoulderY * math.cos(bodyAngle) - shoulderX * math.sin(bodyAngle) - math.sin(pitchRad) * kick -- 734
		local armsTargetH = H * (76 / 198) -- 736
		local armsTargetW = armsTargetH * (172 / 76) -- 737
		local spriteAngle = aimFace > 0 and -pitchDeg or pitchDeg -- 739
		local armsPlaced = bodyPlacedOk and assets:tryPlacePath( -- 741
			armsClip, -- 741
			"actor_soldier_arms", -- 741
			shScreenX, -- 741
			shScreenY, -- 741
			armsTargetW, -- 741
			armsTargetH, -- 741
			{ -- 741
				anchorX = 38 / 172, -- 742
				anchorY = 34 / 76, -- 743
				preserveAspect = true, -- 744
				facing = aimFace, -- 745
				angle = spriteAngle, -- 746
				scaleXMul = juice.scaleXMul, -- 747
				scaleYMul = juice.scaleYMul, -- 748
				color = hitTint, -- 749
				layer = actorLayer + 1 -- 750
			} -- 750
		) -- 750
		if bodyPlacedOk and armsPlaced then -- 753
			local barrelX = H * (125 / 198) * juice.scaleXMul -- 755
			local barrelY = H * (13 / 198) * juice.scaleYMul -- 756
			local tipX = math.floor(shScreenX + 0.5) + aimFace * (math.cos(pitchRad) * barrelX - math.sin(pitchRad) * barrelY) -- 757
			local tipY = math.floor(shScreenY + 0.5) + math.sin(pitchRad) * barrelX + math.cos(pitchRad) * barrelY -- 758
			self.muzzleWorldX = a.x + (tipX - cx) / cam.ppu -- 759
			self.muzzleWorldY = a.y + (tipY - by) / cam.ppu -- 760
			self.muzzleValid = true -- 761
			if self.shotOrigin ~= nil then -- 762
				self.shotOrigin.x = self.muzzleWorldX -- 763
				self.shotOrigin.y = self.muzzleWorldY + a.depth * DEPTH_Y_SCALE -- 764
			end -- 764
			self.ribbons:updateAndDrawSoldier( -- 766
				fgDraw, -- 767
				cam, -- 767
				self.lastRibbonDt, -- 767
				a.x, -- 767
				a.y, -- 767
				a.h, -- 767
				a.depth, -- 767
				aimFace, -- 767
				dScale, -- 767
				shadeMul, -- 767
				1 -- 767
			) -- 767
			if juice.hitFlash > 0.35 then -- 769
				fillRadialGlow( -- 770
					fgGlow, -- 770
					drawX, -- 770
					by + H * 0.56, -- 770
					H * 0.38, -- 770
					H * 0.44, -- 770
					Color( -- 771
						255, -- 771
						232, -- 771
						208, -- 771
						math.floor(86 * juice.hitFlash + 0.5) -- 771
					), -- 771
					Color(214, 72, 56, 0), -- 771
					12 -- 771
				) -- 771
			end -- 771
			return -- 773
		end -- 773
	end -- 773
	if isControlled and p.ticks < self.hitUntil then -- 777
		slot = "soldier_hit" -- 778
		local elapsed = math.max(0, p.ticks - self.hitStartTick) -- 779
		animClip = ZS_HIT_CLIPS[(elapsed < 7 and 0 or 1) + 1] -- 780
	elseif a.rollT > 0 then -- 781
		slot = "soldier_slide" -- 782
		local progress = self:slidePhase(a) -- 783
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 784
		crouchRibbonMul = progress > 0.12 and progress < 0.82 and 0.58 or 0.82 -- 785
	elseif p.phase == "prologue-give" then -- 786
		slot = "soldier_offer" -- 787
		height = height * 0.75 -- 788
		crouchRibbonMul = 0.75 -- 789
		facing = p.partner.x >= a.x and 1 or -1 -- 790
	elseif isControlled and p.gripping then -- 791
		slot = "soldier_push" -- 792
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 793
		local pushIdx = self.cartMoving and math.floor(motion.pushCycle * 4) % 4 or 0 -- 794
		animClip = ZS_PUSH_CLIPS[pushIdx + 1] -- 795
		frame = self.cartMoving and step or 0 -- 796
		height = height * 0.91 -- 797
		crouchRibbonMul = 0.88 -- 798
	elseif isControlled and p.escort.state == "calming" then -- 799
		slot = "soldier_knock" -- 800
		local calm = p.escort.calmTick -- 801
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 802
		height = height * 0.76 -- 803
		crouchRibbonMul = 0.72 -- 804
	else -- 804
		local ____temp_14 = p.phase == "gate-send" -- 805
		if ____temp_14 then -- 805
			local ____opt_12 = p.room.story -- 805
			____temp_14 = (____opt_12 and ____opt_12.gate) ~= nil -- 805
		end -- 805
		if ____temp_14 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 805
			slot = "soldier_hold" -- 807
		elseif isControlled and p.ticks < self.shotUntil then -- 808
			local running = speed > 8 -- 809
			slot = running and "soldier_fire_move" or "soldier_fire" -- 810
			frame = running and step or 0 -- 811
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 812
			if not running then -- 813
				local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 814
				local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 11 and 2 or 3)) -- 815
				animClip = ZS_FIRE_CLIPS[fIdx + 1] -- 816
			end -- 816
		elseif a.covered or isControlled and p.coverHug then -- 818
			slot = "soldier_cover" -- 819
			animClip = ZS_COVER_CLIPS[math.floor(motion.coverTime * 2.2) % 2 + 1] -- 820
			extraScaleY = 1 + math.sin(motion.coverTime * 3.1) * 0.012 -- 821
			height = height * 0.77 -- 822
			crouchRibbonMul = 0.74 -- 823
		elseif not a.onGround then -- 824
			local jIdx = a.vy > 80 and 0 or (a.vy > -65 and 1 or 2) -- 825
			animClip = ZS_JUMP_CLIPS[jIdx + 1] -- 826
		elseif motion.landTimer > 0.03 then -- 827
			animClip = motion.landMoving and ZS_LAND_RUN_CLIP or ZS_JUMP_CLIPS[4] -- 828
			crouchRibbonMul = 0.88 -- 829
		elseif motion.locoState == "brake" then -- 830
			animClip = motion.brakeTimer > 0.075 and "assets/art/actors_zhoushu_anim.clip|zs_brake_0" or "assets/art/actors_zhoushu_anim.clip|zs_brake_1" -- 831
		elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 832
			animClip = ZS_TURN_CLIPS[(motion.turnSkidTimer > 0.055 and 0 or 1) + 1] -- 833
		elseif (gait and gait.speed or 0) > 8 then -- 834
			slot = "soldier_run" -- 835
			frame = step -- 836
		elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 837
			local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 838
			if beat >= 0 then -- 839
				animClip = ZS_IDLE_CLIPS[beat + 1] -- 840
			end -- 840
			extraScaleY = 1 + math.sin(motion.idleTime * 2.4) * 0.008 -- 842
		end -- 842
	end -- 842
	local slideProg = a.rollT > 0 and self:slidePhase(a) or 0 -- 845
	local slideSquashX = a.rollT > 0 and slideProg < 0.2 and 1.07 or 1 -- 846
	local slideSquashY = a.rollT > 0 and slideProg < 0.2 and 0.93 or 1 -- 847
	local pose = { -- 849
		facing = facing, -- 850
		frame = frame, -- 851
		layer = actorLayer, -- 852
		angle = juice.angleOffset, -- 853
		scaleXMul = juice.scaleXMul * slideSquashX, -- 854
		scaleYMul = juice.scaleYMul * extraScaleY * slideSquashY, -- 855
		color = hitTint -- 856
	} -- 856
	local sliding = slot == "soldier_slide" and assets:tryPlaceSlide( -- 858
		"actor_soldier", -- 859
		drawX, -- 859
		by, -- 859
		W, -- 859
		height, -- 859
		slideProg, -- 859
		pose -- 859
	) -- 859
	local running = animClip == "" and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 860
		"soldier", -- 862
		"actor_soldier", -- 862
		drawX, -- 862
		by, -- 862
		W, -- 862
		height, -- 862
		gait.cycle, -- 862
		pose, -- 862
		gait.effort -- 862
	) -- 862
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 863
		animClip, -- 863
		"actor_soldier", -- 863
		drawX, -- 863
		by, -- 863
		H, -- 863
		H, -- 863
		{ -- 863
			anchorX = 0.5, -- 864
			anchorY = 0, -- 865
			preserveAspect = true, -- 866
			facing = facing, -- 867
			angle = juice.angleOffset, -- 868
			scaleXMul = juice.scaleXMul, -- 869
			scaleYMul = juice.scaleYMul * extraScaleY, -- 870
			color = hitTint, -- 871
			layer = actorLayer -- 872
		} -- 872
	) -- 872
	if sliding or running or placedAnim or assets:tryPlace( -- 874
		slot, -- 874
		"actor_soldier", -- 874
		drawX, -- 874
		by, -- 874
		W, -- 874
		height, -- 874
		pose -- 874
	) then -- 874
		local ribbonOpacity = (a.rollT > 0 or slot == "soldier_hit" or slot == "soldier_offer" or slot == "soldier_knock") and 0 or 1 -- 876
		self.ribbons:updateAndDrawSoldier( -- 878
			fgDraw, -- 879
			cam, -- 879
			self.lastRibbonDt, -- 879
			a.x, -- 879
			a.y, -- 879
			a.h, -- 879
			a.depth, -- 879
			facing, -- 879
			dScale, -- 879
			shadeMul, -- 879
			crouchRibbonMul, -- 879
			ribbonOpacity -- 879
		) -- 879
		if juice.hitFlash > 0.35 then -- 881
			fillRadialGlow( -- 882
				fgGlow, -- 882
				drawX, -- 882
				by + H * 0.56, -- 882
				H * 0.38, -- 882
				H * 0.44, -- 882
				Color( -- 883
					255, -- 883
					232, -- 883
					208, -- 883
					math.floor(86 * juice.hitFlash + 0.5) -- 883
				), -- 883
				Color(214, 72, 56, 0), -- 883
				12 -- 883
			) -- 883
		end -- 883
		return -- 885
	end -- 885
	fgDraw:drawRect( -- 887
		Rect(cx - W * 0.4, by, W * 0.8, height), -- 887
		Color(32, 46, 66, 220) -- 887
	) -- 887
end -- 627
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 891
	local cx = cam:sx(a.x) -- 900
	local by = cam:sy(a.y, a.depth) -- 901
	local depthEnabled = p.room.depth ~= nil -- 902
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 903
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 904
	local airH = math.max(0, a.y - groundY) -- 905
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 906
	local H = cam:len(a.h) * dScale -- 907
	local W = cam:len(a.w) * dScale -- 908
	local f = a.facing -- 909
	local speed = math.max( -- 910
		math.abs(a.vx), -- 910
		math.abs(a.depthSpeed) -- 910
	) -- 910
	local ____isControlled_21 -- 911
	if isControlled then -- 911
		____isControlled_21 = self.playerStride -- 911
	else -- 911
		____isControlled_21 = self.partnerStride -- 911
	end -- 911
	local gait = ____isControlled_21 -- 911
	local motion = isControlled and self.anim.player or self.anim.partner -- 912
	local juice = motion:sampleJuice(cam.ppu) -- 913
	local actorLayer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 914
	local afraid = not isControlled and p.escort.fear > 0 -- 916
	local slot = "child_idle" -- 917
	local animClip = "" -- 918
	local height = H -- 919
	local frame = 0 -- 920
	local extraScaleY = 1 -- 921
	local shiverX = 0 -- 922
	local step = math.floor(self.animTime * 10) -- 923
	local nearCover = __TS__ArraySome( -- 924
		p.room.solids, -- 924
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 924
			math.abs(a.x - solid.x), -- 927
			math.abs(a.x - solid.x - solid.w) -- 927
		) <= 30 end -- 927
	) -- 927
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 929
		slot = "child_knock" -- 930
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 931
		slot = "child_offer" -- 933
	elseif isControlled and p.ticks < self.throwUntil then -- 934
		slot = "child_throw" -- 935
		if p.ticks - self.throwStartTick < 7 then -- 936
			animClip = XM_THROW_REL_CLIP -- 937
		end -- 937
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 939
		slot = "child_aim" -- 940
	elseif isControlled and p.gripping then -- 941
		slot = "child_pull" -- 942
		if self.cartMoving then -- 943
			local pBeat = math.floor(motion.pushCycle * 4) % 4 -- 944
			if pBeat == 1 or pBeat == 3 then -- 945
				animClip = XM_PULL_MID_CLIP -- 946
			else -- 946
				frame = pBeat == 2 and 1 or 0 -- 948
			end -- 948
		end -- 948
	elseif afraid and p.escort.state == "frozen" then -- 951
		slot = "child_fear" -- 952
		height = height * 0.74 -- 953
		shiverX = math.sin(self.animTime * 42) * 1.4 -- 954
		if math.floor(self.animTime * 7) % 2 == 1 then -- 955
			animClip = XM_FEAR_B_CLIP -- 956
		end -- 956
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 958
		slot = "child_peek" -- 960
		height = height * 0.83 -- 961
		if math.floor(self.animTime * 2.2) % 2 == 1 then -- 962
			animClip = XM_PEEK_B_CLIP -- 963
		end -- 963
	elseif a.crouch then -- 965
		slot = "child_crouch" -- 966
		local crawlIdx = speed > 6 and math.floor(motion.crouchCycle * 6) % 6 or 0 -- 967
		animClip = XM_CRAWL_CLIPS[crawlIdx + 1] -- 968
		frame = speed > 8 and step or 0 -- 969
	elseif not a.onGround then -- 970
		local jIdx = a.vy > 75 and 0 or (a.vy > -60 and 1 or 2) -- 971
		animClip = XM_JUMP_CLIPS[jIdx + 1] -- 972
	elseif motion.landTimer > 0.03 then -- 973
		animClip = motion.landMoving and XM_LAND_RUN_CLIP or XM_JUMP_CLIPS[4] -- 974
	elseif motion.locoState == "brake" then -- 975
		animClip = "assets/art/actors_xiaoman_anim.clip|xm_brake_0" -- 976
	elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 977
		animClip = XM_TURN_CLIP -- 978
	elseif (gait and gait.speed or 0) > 8 then -- 979
		slot = "child_run" -- 980
		frame = step -- 981
	elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 982
		local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 983
		if beat >= 0 then -- 984
			animClip = XM_IDLE_CLIPS[beat + 1] -- 985
		end -- 985
		extraScaleY = 1 + math.sin(motion.idleTime * 2.8) * 0.01 -- 987
	end -- 987
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 990
	local drawX = cx + (juice.offsetX + shiverX) * dScale -- 991
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 992
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 993
	local tone = math.floor(255 * shadeMul + 0.5) -- 994
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 995
		tone, -- 995
		tone, -- 995
		math.min(255, tone + 6), -- 995
		255 -- 995
	) or nil -- 995
	local pose = { -- 996
		facing = facing, -- 997
		frame = frame, -- 998
		layer = actorLayer, -- 999
		angle = juice.angleOffset, -- 1000
		scaleXMul = juice.scaleXMul, -- 1001
		scaleYMul = juice.scaleYMul * extraScaleY, -- 1002
		color = depthTint -- 1003
	} -- 1003
	self:drawGroundedShadow( -- 1005
		fgDraw, -- 1005
		assets, -- 1005
		"shadow_child", -- 1005
		cx, -- 1005
		by, -- 1005
		shadowY, -- 1005
		W, -- 1005
		airH, -- 1005
		actorLayer, -- 1005
		dScale, -- 1005
		isControlled -- 1005
	) -- 1005
	local running = animClip == "" and (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 1006
		"child", -- 1008
		"actor_child", -- 1008
		drawX, -- 1008
		by, -- 1008
		W, -- 1008
		height, -- 1008
		gait.cycle, -- 1008
		pose, -- 1008
		gait.effort -- 1008
	) -- 1008
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 1009
		animClip, -- 1009
		"actor_child", -- 1009
		drawX, -- 1009
		by, -- 1009
		H, -- 1009
		H, -- 1009
		{ -- 1009
			anchorX = 0.5, -- 1010
			anchorY = 0, -- 1011
			preserveAspect = true, -- 1012
			facing = facing, -- 1013
			angle = juice.angleOffset, -- 1014
			scaleXMul = juice.scaleXMul, -- 1015
			scaleYMul = juice.scaleYMul * extraScaleY, -- 1016
			color = depthTint, -- 1017
			layer = actorLayer -- 1018
		} -- 1018
	) -- 1018
	if running or placedAnim or assets:tryPlace( -- 1020
		slot, -- 1020
		"actor_child", -- 1020
		drawX, -- 1020
		by, -- 1020
		W, -- 1020
		height, -- 1020
		pose -- 1020
	) then -- 1020
		self.ribbons:updateAndDrawChild( -- 1021
			fgDraw, -- 1022
			cam, -- 1022
			self.lastRibbonDt, -- 1022
			a.x, -- 1022
			a.y, -- 1022
			a.h, -- 1022
			a.depth, -- 1022
			facing, -- 1022
			dScale, -- 1022
			shadeMul, -- 1022
			a.crouch -- 1022
		) -- 1022
		if afraid then -- 1024
			local px = math.max(0.5, cam.viewH / 720) -- 1025
			self:drawFear( -- 1026
				fgGlow, -- 1026
				p, -- 1026
				cx, -- 1026
				by + H + 14 * px, -- 1026
				px -- 1026
			) -- 1026
		end -- 1026
		return -- 1028
	end -- 1028
	fgDraw:drawRect( -- 1030
		Rect(cx - W * 0.4, by, W * 0.8, height), -- 1030
		Color(168, 126, 72, 220) -- 1030
	) -- 1030
	if afraid then -- 1031
		local px = math.max(0.5, cam.viewH / 720) -- 1032
		self:drawFear( -- 1033
			fgGlow, -- 1033
			p, -- 1033
			cx, -- 1033
			by + H + 16 * px, -- 1033
			px -- 1033
		) -- 1033
	end -- 1033
end -- 891
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y, px) -- 1037
	if px == nil then -- 1037
		px = 1 -- 1037
	end -- 1037
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 1038
	do -- 1038
		local i = 0 -- 1039
		while i < FEAR_MAX do -- 1039
			local lit = i < p.escort.fear -- 1040
			drawDiamond( -- 1041
				fgGlow, -- 1041
				x + (i - 1) * 13 * px, -- 1041
				y, -- 1041
				4 * px, -- 1041
				5 * px, -- 1041
				toColor(lit and tint or PALETTE.steelDark, 215), -- 1042
				math.max(1, px), -- 1042
				toColor(tint, lit and 235 or 100) -- 1042
			) -- 1042
			i = i + 1 -- 1039
		end -- 1039
	end -- 1039
end -- 1037
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 1046
	local x = cam:sx(e.x + f * 20) -- 1047
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 1048
	local dx = cam:sx(p.player.x) - x -- 1049
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 1050
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 1051
	do -- 1051
		local i = 0 -- 1052
		while i < 8 do -- 1052
			local a = length * i / 8 -- 1053
			local b = length * (i + 1) / 8 -- 1054
			fgGlow:drawSegment( -- 1055
				Vec2(x + dx * a, y + dy * a), -- 1055
				Vec2(x + dx * b, y + dy * b), -- 1055
				1.3, -- 1056
				Color(220, 120, 88, 210) -- 1056
			) -- 1056
			i = i + 2 -- 1052
		end -- 1052
	end -- 1052
	if e.warnT > 0 and e.warnT <= 10 then -- 1059
		local pulse = 1 - e.warnT / 10 -- 1060
		local sz = 6 + pulse * 10 -- 1061
		local col = Color( -- 1062
			255, -- 1062
			224, -- 1062
			148, -- 1062
			math.floor(235 * (0.4 + 0.6 * pulse) + 0.5) -- 1062
		) -- 1062
		fgGlow:drawSegment( -- 1063
			Vec2(x - sz, y), -- 1063
			Vec2(x + sz, y), -- 1063
			1.8, -- 1063
			col -- 1063
		) -- 1063
		fgGlow:drawSegment( -- 1064
			Vec2(x, y - sz * 0.85), -- 1064
			Vec2(x, y + sz * 0.85), -- 1064
			1.8, -- 1064
			col -- 1064
		) -- 1064
		fillRadialGlow( -- 1065
			fgGlow, -- 1065
			x, -- 1065
			y, -- 1065
			sz * 1.1, -- 1065
			sz * 1.1, -- 1065
			Color(255, 176, 88, 130), -- 1065
			Color(220, 68, 48, 0), -- 1065
			10 -- 1065
		) -- 1065
	end -- 1065
end -- 1046
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 1070
	local es = index < #self.anim.enemies and self.anim.enemies[index + 1] or nil -- 1079
	local slideOffsetWorld = not e.alive and es ~= nil and es.deathSlideX or 0 -- 1080
	local worldX = e.x + slideOffsetWorld -- 1081
	local cx = cam:sx(worldX) -- 1082
	local depth = e.depth or 0 -- 1083
	local depthEnabled = p.room.depth ~= nil -- 1084
	local dScale = cam:depthScale(depth, depthEnabled) -- 1085
	local by = cam:sy(e.y, depth) -- 1086
	local H = cam:len(e.h) * dScale -- 1087
	local W = cam:len(e.w) * dScale -- 1088
	local f = p.player.x >= e.x and 1 or -1 -- 1089
	if e.kind == "target" then -- 1091
		local targetLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1092
		self:drawGroundedShadow( -- 1093
			fgDraw, -- 1093
			assets, -- 1093
			"shadow_target_" .. tostring(index), -- 1093
			cx, -- 1093
			by, -- 1093
			by, -- 1093
			W * 1.1, -- 1093
			0, -- 1093
			targetLayer, -- 1093
			dScale, -- 1093
			false -- 1093
		) -- 1093
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 1094
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 1095
		assets:tryPlacePath( -- 1096
			"assets/art/props_ming.clip|target_dummy", -- 1096
			"actor_target_" .. tostring(index), -- 1096
			cx, -- 1096
			by, -- 1096
			H * 0.82, -- 1096
			H * 0.96, -- 1096
			{ -- 1096
				anchorX = 0.5, -- 1097
				anchorY = 0, -- 1098
				preserveAspect = true, -- 1099
				angle = angle, -- 1100
				color = tint, -- 1101
				opacity = e.alive and 1 or 0.76, -- 1102
				layer = targetLayer -- 1103
			} -- 1103
		) -- 1103
		return -- 1105
	end -- 1105
	local enemyLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1108
	if e.alive then -- 1109
		self:drawGroundedShadow( -- 1110
			fgDraw, -- 1110
			assets, -- 1110
			"shadow_enemy_" .. tostring(index), -- 1110
			cx, -- 1110
			by, -- 1110
			by, -- 1110
			W * 1.05, -- 1110
			0, -- 1110
			enemyLayer, -- 1110
			dScale, -- 1110
			false -- 1110
		) -- 1110
	else -- 1110
		assets:tryPlace( -- 1112
			"dp_shadow_contact", -- 1112
			"shadow_enemy_" .. tostring(index), -- 1112
			cx, -- 1112
			by + 1, -- 1112
			math.max(18, W * 1.65), -- 1112
			math.max(6, W * 0.42), -- 1112
			{layer = enemyLayer - 1, opacity = 0.56} -- 1112
		) -- 1112
	end -- 1112
	local moving = (es and es.speed or 0) > 5 -- 1118
	local walkStep4 = math.floor((es and es.walkCycle or 0) * 4) % 4 -- 1119
	local hitFlash = es ~= nil and es.hitFlash or 0 -- 1120
	local dtDeath = es and es.deathTime or 1 -- 1121
	local jitterX = (e.hitT > 0 or not e.alive and dtDeath < 0.12) and es ~= nil and math.sin(es.hitJitterPhase) * 2.2 * dScale or 0 -- 1122
	local breathY = e.alive and not moving and e.hitT <= 0 and 1 + math.sin(self.animTime * 2.4 + (es and es.idlePhase or index)) * 0.012 or 1 -- 1125
	local knockX = (e.hitT > 0 and -f * cam:len(3.8 * math.max(0.3, hitFlash)) * dScale or 0) + jitterX -- 1128
	local hitAngle = e.hitT > 0 and -f * 6 or 0 -- 1129
	local dShade = cam:depthShade(depth, depthEnabled) -- 1130
	local shadeMul = depthEnabled and depth > 6 and math.min(1, dShade + 0.06) or 1 -- 1131
	local baseTone = math.floor(255 * shadeMul + 0.5) -- 1132
	local enemyClip = "" -- 1133
	local enemyTint = hitFlash > 0.7 and Color(255, 248, 240, 255) or (hitFlash > 0.12 and Color( -- 1134
		255, -- 1137
		math.floor(218 - 44 * hitFlash + 0.5), -- 1137
		math.floor(192 - 52 * hitFlash + 0.5), -- 1137
		255 -- 1137
	) or Color( -- 1138
		baseTone, -- 1138
		baseTone, -- 1138
		math.min(255, baseTone + (depthEnabled and depth > 6 and 8 or 0)), -- 1138
		255 -- 1138
	)) -- 1138
	local drawHeight = H * 1.01 -- 1139
	local cleaving = false -- 1140
	local cleaveFrac = 0 -- 1141
	local function pickDeathClip(hitClip, fallClips) -- 1144
		if dtDeath < 0.085 then -- 1145
			return hitClip -- 1145
		end -- 1145
		if dtDeath < 0.185 then -- 1146
			return fallClips[1] -- 1146
		end -- 1146
		if dtDeath < 0.295 then -- 1147
			return fallClips[2] -- 1147
		end -- 1147
		return EN_GUN_DOWN_CLIP -- 1148
	end -- 1144
	if e.kind == "shield" and ((e.shieldHp or 0) > 0 or not e.alive or e.hitT > 0) then -- 1151
		if not e.alive then -- 1152
			enemyClip = pickDeathClip(EN_SHD_HIT_CLIP, EN_SHD_FALL_CLIPS) -- 1153
		elseif e.hitT > 0 then -- 1154
			enemyClip = EN_SHD_HIT_CLIP -- 1155
		elseif e.warnT > 0 then -- 1156
			enemyClip = e.warnT > 14 and EN_SHD_BASH_ANTIC_CLIP or EN_SHD_BASH_CLIP -- 1157
		elseif moving then -- 1158
			enemyClip = EN_SHD_WALK_CLIPS[walkStep4 + 1] -- 1159
		else -- 1159
			enemyClip = EN_SHD_IDLE_CLIP -- 1161
		end -- 1161
		if e.alive and (e.shieldHp or 2) <= 1 and hitFlash <= 0.12 then -- 1163
			enemyTint = Color( -- 1164
				math.floor(238 * shadeMul + 0.5), -- 1164
				math.floor(198 * shadeMul + 0.5), -- 1164
				math.floor(174 * shadeMul + 0.5), -- 1164
				255 -- 1164
			) -- 1164
		end -- 1164
	elseif e.kind == "breaker" then -- 1166
		drawHeight = H * 1.03 -- 1167
		if not e.alive then -- 1168
			enemyClip = pickDeathClip(EN_BRK_HIT_CLIP, EN_BRK_FALL_CLIPS) -- 1169
		elseif e.hitT > 0 then -- 1170
			enemyClip = EN_BRK_HIT_CLIP -- 1171
		elseif (e.swingT or 0) > 0 then -- 1172
			local st = es and es.swingTime or 0 -- 1173
			if st < 0.09 then -- 1174
				enemyClip = EN_BRK_WINDUP_CLIP -- 1175
			elseif st < 0.17 then -- 1176
				enemyClip = EN_BRK_WINDUP_PEAK_CLIP -- 1177
			elseif st < 0.28 then -- 1178
				cleaving = true -- 1179
				cleaveFrac = math.min(1, (st - 0.17) / 0.11) -- 1180
				enemyClip = EN_BRK_CLEAVE_CLIP -- 1181
			else -- 1181
				enemyClip = EN_BRK_RECOVER_CLIP -- 1183
			end -- 1183
		elseif e.warnT > 0 then -- 1185
			enemyClip = e.warnT <= 12 and EN_BRK_WINDUP_PEAK_CLIP or EN_BRK_WINDUP_CLIP -- 1186
		elseif moving then -- 1187
			enemyClip = EN_BRK_WALK_CLIPS[walkStep4 + 1] -- 1188
		else -- 1188
			enemyClip = EN_BRK_WALK_CLIPS[1] -- 1190
		end -- 1190
	elseif e.kind == "leader" then -- 1192
		drawHeight = H * 1.04 -- 1193
		if not e.alive then -- 1194
			enemyClip = pickDeathClip(EN_LDR_HIT_CLIP, EN_LDR_FALL_CLIPS) -- 1195
		elseif e.hitT > 0 then -- 1196
			enemyClip = EN_LDR_HIT_CLIP -- 1197
		elseif e.warnT > 0 then -- 1198
			enemyClip = e.warnT <= 6 and EN_LDR_FIRE_CLIP or EN_LDR_AIM_CLIP -- 1199
		elseif moving then -- 1200
			enemyClip = EN_LDR_WALK_CLIPS[walkStep4 + 1] -- 1201
		else -- 1201
			enemyClip = EN_LDR_IDLE_CLIP -- 1203
		end -- 1203
	else -- 1203
		if not e.alive then -- 1206
			enemyClip = pickDeathClip(EN_GUN_HIT_CLIP, EN_GUN_FALL_CLIPS) -- 1207
		elseif e.hitT > 0 then -- 1208
			enemyClip = EN_GUN_HIT_CLIP -- 1209
		elseif e.warnT > 0 then -- 1210
			enemyClip = e.warnT <= 6 and EN_GUN_FIRE_CLIP or EN_GUN_AIM_CLIP -- 1211
		elseif moving then -- 1212
			enemyClip = EN_GUN_WALK_CLIPS[walkStep4 + 1] -- 1213
		else -- 1213
			enemyClip = EN_GUN_IDLE_CLIP -- 1215
		end -- 1215
	end -- 1215
	if enemyClip ~= "" and assets:tryPlacePath( -- 1219
		enemyClip, -- 1220
		"actor_enemy_" .. tostring(index), -- 1221
		cx + knockX, -- 1222
		by, -- 1223
		drawHeight, -- 1224
		drawHeight, -- 1225
		{ -- 1226
			anchorX = 0.5, -- 1227
			anchorY = 0, -- 1228
			preserveAspect = true, -- 1229
			facing = f, -- 1230
			angle = hitAngle, -- 1231
			scaleYMul = breathY, -- 1232
			color = enemyTint, -- 1233
			opacity = e.alive and 1 or (dtDeath > 0.3 and 0.78 or 0.94), -- 1234
			layer = enemyLayer -- 1235
		} -- 1235
	) then -- 1235
		if e.kind == "leader" and e.alive then -- 1238
			self.ribbons:updateAndDrawLeader( -- 1239
				fgDraw, -- 1240
				cam, -- 1240
				self.lastRibbonDt, -- 1240
				index, -- 1240
				worldX, -- 1240
				e.y, -- 1240
				e.h, -- 1240
				depth, -- 1240
				f, -- 1240
				dScale, -- 1240
				shadeMul, -- 1240
				1 -- 1240
			) -- 1240
		end -- 1240
		if hitFlash > 0.35 then -- 1243
			fillRadialGlow( -- 1244
				fgGlow, -- 1244
				cx + knockX, -- 1244
				by + H * 0.54, -- 1244
				H * 0.36, -- 1244
				H * 0.4, -- 1244
				Color( -- 1245
					255, -- 1245
					232, -- 1245
					198, -- 1245
					math.floor(92 * hitFlash + 0.5) -- 1245
				), -- 1245
				Color(214, 72, 52, 0), -- 1245
				12 -- 1245
			) -- 1245
		end -- 1245
		if cleaving then -- 1248
			local smFade = 1 - cleaveFrac * 0.65 -- 1249
			local arcX = cx + f * cam:len(14) * dScale -- 1250
			local arcY = by + H * 0.55 -- 1251
			local rOuter = cam:len(26) * dScale -- 1252
			local rInner = cam:len(20) * dScale -- 1253
			fgGlow:drawArc( -- 1254
				Vec2(arcX, arcY), -- 1254
				rOuter, -- 1254
				f > 0 and -56 or 124, -- 1254
				f > 0 and 64 or 244, -- 1254
				3.6 * smFade, -- 1254
				toColor(PALETTE.sealRedBright, 225 * smFade) -- 1254
			) -- 1254
			fgGlow:drawArc( -- 1255
				Vec2(arcX, arcY), -- 1255
				rInner, -- 1255
				f > 0 and -46 or 134, -- 1255
				f > 0 and 54 or 234, -- 1255
				2 * smFade, -- 1255
				toColor(PALETTE.amberCore, 210 * smFade) -- 1255
			) -- 1255
		end -- 1255
		if e.alive and e.warnT > 0 then -- 1257
			self:drawEnemyWarning( -- 1258
				fgGlow, -- 1258
				e, -- 1258
				p, -- 1258
				cam, -- 1258
				f -- 1258
			) -- 1258
		end -- 1258
		return -- 1260
	end -- 1260
	local slot = "enemy_idle" -- 1263
	if not e.alive then -- 1264
		slot = "enemy_down" -- 1264
	elseif e.hitT > 0 then -- 1265
		slot = "enemy_hit" -- 1265
	elseif e.warnT > 0 then -- 1266
		slot = "enemy_aim" -- 1266
	end -- 1266
	local height = e.alive and H or H * 0.24 -- 1267
	if assets:tryPlace( -- 1268
		slot, -- 1268
		"actor_enemy_" .. tostring(index), -- 1268
		cx, -- 1268
		by, -- 1268
		W, -- 1268
		height, -- 1268
		{facing = f, opacity = e.alive and 1 or 0.78, layer = enemyLayer} -- 1268
	) then -- 1268
		if e.alive then -- 1271
			self:drawEnemyArchetypeGear( -- 1272
				fgDraw, -- 1272
				fgGlow, -- 1272
				assets, -- 1272
				e, -- 1272
				index, -- 1272
				cx, -- 1272
				by, -- 1272
				H, -- 1272
				f, -- 1272
				cam, -- 1272
				enemyLayer + 1 -- 1272
			) -- 1272
			if e.warnT > 0 then -- 1273
				self:drawEnemyWarning( -- 1273
					fgGlow, -- 1273
					e, -- 1273
					p, -- 1273
					cam, -- 1273
					f -- 1273
				) -- 1273
			end -- 1273
		end -- 1273
		return -- 1275
	end -- 1275
	if e.alive then -- 1277
		fgDraw:drawRect( -- 1278
			Rect(cx - W * 0.4, by, W * 0.8, height), -- 1278
			Color(96, 56, 48, 220) -- 1278
		) -- 1278
	end -- 1278
end -- 1070
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 1282
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 1295
		local shX = cx + f * cam:len(13) -- 1296
		local cracked = (e.shieldHp or 2) <= 1 -- 1297
		if not assets:tryPlace( -- 1298
			"fe_gear_rattan_shield", -- 1298
			"enemy_shield_" .. tostring(index), -- 1298
			shX, -- 1298
			by + H * 0.44, -- 1298
			cam:len(22), -- 1298
			H * 0.64, -- 1298
			{ -- 1298
				facing = f, -- 1299
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 1300
				layer = layer -- 1301
			} -- 1301
		) then -- 1301
			local shW = math.max( -- 1303
				5, -- 1303
				cam:len(8) -- 1303
			) -- 1303
			fgDraw:drawRect( -- 1304
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 1304
				Color(96, 66, 42, 250), -- 1304
				1.3, -- 1304
				Color(168, 174, 180, 230) -- 1304
			) -- 1304
		end -- 1304
		if cracked then -- 1306
			fgDraw:drawSegment( -- 1307
				Vec2( -- 1307
					shX - cam:len(4), -- 1307
					by + H * 0.3 -- 1307
				), -- 1307
				Vec2( -- 1307
					shX + cam:len(4), -- 1307
					by + H * 0.56 -- 1307
				), -- 1307
				1.4, -- 1307
				Color(24, 18, 16, 235) -- 1307
			) -- 1307
		end -- 1307
	elseif e.kind == "breaker" then -- 1309
		local swing = (e.swingT or 0) > 0 -- 1310
		local handleX0 = cx - f * cam:len(4) -- 1311
		local handleY0 = by + H * 0.44 -- 1312
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 1313
		local tipY = by + H * (swing and 0.46 or 0.78) -- 1314
		fgDraw:drawSegment( -- 1315
			Vec2(handleX0, handleY0), -- 1315
			Vec2(tipX, tipY), -- 1315
			math.max( -- 1315
				2.2, -- 1315
				cam:len(3) -- 1315
			), -- 1315
			Color(98, 66, 44, 255) -- 1315
		) -- 1315
		fgDraw:drawPolygon( -- 1316
			{ -- 1316
				Vec2( -- 1317
					tipX - f * cam:len(3), -- 1317
					tipY - cam:len(4) -- 1317
				), -- 1317
				Vec2( -- 1318
					tipX + f * cam:len(9), -- 1318
					tipY - cam:len(1) -- 1318
				), -- 1318
				Vec2( -- 1319
					tipX + f * cam:len(7), -- 1319
					tipY + cam:len(9) -- 1319
				), -- 1319
				Vec2( -- 1320
					tipX - f * cam:len(2), -- 1320
					tipY + cam:len(6) -- 1320
				) -- 1320
			}, -- 1320
			Color(148, 154, 162, 250), -- 1321
			1, -- 1321
			Color(224, 228, 232, 220) -- 1321
		) -- 1321
		if swing then -- 1322
			fgGlow:drawArc( -- 1323
				Vec2( -- 1323
					cx + f * cam:len(10), -- 1323
					by + H * 0.56 -- 1323
				), -- 1323
				cam:len(18), -- 1323
				f > 0 and -40 or 140, -- 1323
				f > 0 and 50 or 230, -- 1323
				1.8, -- 1323
				toColor(PALETTE.rouge, 195) -- 1323
			) -- 1323
		end -- 1323
	elseif e.kind == "leader" then -- 1325
		local topY = by + H * 1.02 -- 1326
		fgDraw:drawSegment( -- 1327
			Vec2(cx, topY), -- 1327
			Vec2( -- 1327
				cx - f * cam:len(10), -- 1327
				topY + cam:len(9) -- 1327
			), -- 1327
			2.2, -- 1327
			toColor(PALETTE.rouge, 240) -- 1327
		) -- 1327
		fgDraw:drawDot( -- 1328
			Vec2( -- 1328
				cx - f * cam:len(10), -- 1328
				topY + cam:len(9) -- 1328
			), -- 1328
			2.6, -- 1328
			toColor(PALETTE.crimsonCore, 235) -- 1328
		) -- 1328
	end -- 1328
end -- 1282
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 1333
	local s = p.room.scavenger -- 1340
	if s == nil then -- 1341
		return -- 1341
	end -- 1341
	local cx = cam:sx(p.scavX) -- 1342
	local by = cam:sy(s.y) -- 1343
	local H = cam:len(s.h) -- 1344
	local W = cam:len(26) -- 1345
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 1346
	local alert = p.scavChase or p.scavSee > 0 -- 1348
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 1349
	local eyeY = by + H * 0.8 -- 1350
	local coneLen = cam:len(alert and 155 or 115) -- 1351
	fgGlow:drawVertices({ -- 1352
		{ -- 1353
			Vec2(cx + f * 6, eyeY), -- 1353
			toColor(coneCol, alert and 78 or 34) -- 1353
		}, -- 1353
		{ -- 1354
			Vec2(cx + f * coneLen, by + H * 1.05), -- 1354
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1354
		}, -- 1354
		{ -- 1355
			Vec2(cx + f * coneLen, by + 4), -- 1355
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1355
		} -- 1355
	}) -- 1355
	local scavClip = SCAV_WALK_CLIPS[1] -- 1358
	local frame = 0 -- 1359
	local beat4 = math.floor(self.anim.scavCycle * 4) % 4 -- 1360
	if p.scavState == "turn" then -- 1361
		scavClip = SCAV_TURN_CLIP -- 1362
		frame = 2 -- 1363
	elseif p.scavState == "chase" then -- 1364
		scavClip = SCAV_RUN_CLIPS[beat4 + 1] -- 1365
		frame = 3 -- 1366
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 1367
		scavClip = SCAV_WALK_CLIPS[beat4 + 1] -- 1368
		frame = beat4 % 2 -- 1369
	end -- 1369
	local scavBreath = (p.scavState == "stall" or p.scavState == "turn") and 1 + math.sin(self.animTime * 2.5) * 0.012 or 1 -- 1371
	self:drawGroundedShadow( -- 1374
		fgDraw, -- 1374
		assets, -- 1374
		"shadow_scav", -- 1374
		cx, -- 1374
		by, -- 1374
		by, -- 1374
		W * 0.96, -- 1374
		0, -- 1374
		3, -- 1374
		1, -- 1374
		false -- 1374
	) -- 1374
	if assets:tryPlacePath( -- 1375
		scavClip, -- 1375
		"actor_scav", -- 1375
		cx, -- 1375
		by, -- 1375
		H, -- 1375
		H, -- 1375
		{ -- 1375
			anchorX = 0.5, -- 1376
			anchorY = 0, -- 1377
			preserveAspect = true, -- 1378
			facing = f, -- 1379
			scaleYMul = scavBreath, -- 1380
			layer = 3 -- 1381
		} -- 1381
	) or assets:tryPlace( -- 1382
		"scavenger", -- 1382
		"actor_scav", -- 1382
		cx, -- 1382
		by, -- 1382
		W, -- 1382
		H, -- 1382
		{facing = f, frame = frame, layer = 3} -- 1382
	) then -- 1382
		local px = math.max(0.5, cam.viewH / 720) -- 1383
		local indY = by + H + 16 * px -- 1384
		if p.scavChase then -- 1385
			drawDiamond( -- 1386
				fgGlow, -- 1386
				cx, -- 1386
				indY, -- 1386
				8 * px, -- 1386
				11 * px, -- 1386
				toColor(PALETTE.crimson, 240), -- 1386
				1.4 * px, -- 1386
				toColor(PALETTE.crimsonCore) -- 1386
			) -- 1386
		elseif p.scavSee > 0 then -- 1387
			local frac = math.min(1, p.scavSee / 24) -- 1388
			fgGlow:drawArc( -- 1389
				Vec2(cx, indY), -- 1389
				10 * px, -- 1389
				90, -- 1389
				90 - 360 * frac, -- 1389
				2.2 * px, -- 1389
				toColor(PALETTE.crimson, 235) -- 1389
			) -- 1389
			fgGlow:drawDot( -- 1390
				Vec2(cx, indY), -- 1390
				2.8 * px, -- 1390
				toColor(PALETTE.amber) -- 1390
			) -- 1390
		elseif p.scavState == "turn" then -- 1391
			drawDiamond( -- 1392
				fgGlow, -- 1392
				cx, -- 1392
				indY, -- 1392
				5.5 * px, -- 1392
				7.5 * px, -- 1392
				toColor(PALETTE.amber, 220) -- 1392
			) -- 1392
		end -- 1392
		return -- 1394
	end -- 1394
	fgDraw:drawRect( -- 1396
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1396
		Color(56, 52, 46, 220) -- 1396
	) -- 1396
end -- 1333
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 1400
	local cx = cam:sx(p.dogX) -- 1407
	local by = cam:sy(0) -- 1408
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 1409
	local W = cam:len(34) -- 1410
	local H = cam:len(28) -- 1411
	local dogClip = DOG_WALK_CLIPS[1] -- 1413
	local frame = 0 -- 1414
	if p.dogState == "ear" then -- 1415
		dogClip = DOG_ALERT_CLIP -- 1416
		frame = 1 -- 1417
	elseif p.dogState == "sniff" then -- 1418
		dogClip = DOG_WALK_CLIPS[1] -- 1419
		frame = 3 -- 1420
	elseif p.dogState == "chase" then -- 1421
		local beat6 = math.floor(self.anim.dogCycle * 6) % 6 -- 1422
		dogClip = DOG_RUN_CLIPS[beat6 + 1] -- 1423
		frame = beat6 % 2 == 0 and 0 or 2 -- 1424
	elseif p.dogState == "patrol" or p.dogState == "back" then -- 1425
		local beat4 = math.floor(self.anim.dogCycle * 4) % 4 -- 1426
		dogClip = DOG_WALK_CLIPS[beat4 + 1] -- 1427
		frame = beat4 % 2 == 0 and 0 or 2 -- 1428
	end -- 1428
	local dogH = H * 1.12 -- 1430
	self:drawGroundedShadow( -- 1431
		fgDraw, -- 1431
		assets, -- 1431
		"shadow_dog", -- 1431
		cx, -- 1431
		by, -- 1431
		by, -- 1431
		W * 0.92, -- 1431
		0, -- 1431
		3, -- 1431
		1, -- 1431
		false -- 1431
	) -- 1431
	if assets:tryPlacePath( -- 1432
		dogClip, -- 1432
		"actor_dog", -- 1432
		cx, -- 1432
		by, -- 1432
		dogH, -- 1432
		dogH, -- 1432
		{ -- 1432
			anchorX = 0.5, -- 1433
			anchorY = 0, -- 1434
			preserveAspect = true, -- 1435
			facing = f, -- 1436
			layer = 3 -- 1437
		} -- 1437
	) or assets:tryPlace( -- 1438
		"dog", -- 1438
		"actor_dog", -- 1438
		cx, -- 1438
		by, -- 1438
		W, -- 1438
		H, -- 1438
		{facing = f, frame = frame, layer = 3} -- 1438
	) then -- 1438
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 1439
		if alert then -- 1440
			local px = math.max(0.5, cam.viewH / 720) -- 1441
			local hx = cx + f * W * 0.34 -- 1442
			local hy = by + H * 0.86 -- 1443
			local rBase = 10 + self.animTime * 40 % 22 -- 1444
			fgGlow:drawArc( -- 1445
				Vec2(hx, hy + 8 * px), -- 1445
				rBase * px, -- 1445
				35, -- 1445
				145, -- 1445
				1.6 * px, -- 1445
				toColor(PALETTE.crimson, 200 * (1 - rBase / 34)) -- 1445
			) -- 1445
		end -- 1445
		return -- 1447
	end -- 1447
	fgDraw:drawRect( -- 1449
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1449
		Color(38, 42, 48, 220) -- 1449
	) -- 1449
end -- 1400
return ____exports -- 1400
