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
	if steps > 0 then -- 44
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
	if not a.alive or not a.onGround or a.crouch or a.covered or a.rollT > 0 then -- 55
		stride.effort = 0 -- 58
		return -- 59
	end -- 59
	if stride.speed > 8 then -- 59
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
	if playerHit then -- 322
		self.hitStartTick = p.ticks -- 325
		self.hitUntil = p.ticks + 16 -- 326
		self.anim.player:triggerHit(p.player.facing) -- 327
		self.ribbons:impulseSoldier(-p.player.facing * 220, 140) -- 328
	end -- 328
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 328
		self.throwStartTick = p.ticks -- 331
		self.throwUntil = p.ticks + 16 -- 332
		self.ribbons:impulseChild(-p.player.facing * 120, 80) -- 333
	end -- 333
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 333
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
	if not p.childMode and self.anim.player.aimHoldTimer > 0 and dt > 0 then -- 343
		local aimW = cam:screenToWorld(p.aimX, p.aimY) -- 347
		local shX = p.player.x -- 348
		local shY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.72 -- 349
		local adx = aimW.x - shX -- 350
		local ady = aimW.y - shY -- 351
		if math.abs(adx) > 4 or math.abs(ady) > 4 then -- 351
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
	local ____opt_0 = self.playerStride -- 362
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 362
		self.playerStride = strideAt(p.player) -- 364
	end -- 364
	local ____opt_2 = self.partnerStride -- 364
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 364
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
	if wasGrounded and not self.anim.player.wasOnGround and p.player.vy > 40 then -- 383
		if p.childMode then -- 383
			self.ribbons:impulseChild(-p.player.facing * 70, -140) -- 386
		else -- 386
			self.ribbons:impulseSoldier(-p.player.facing * 80, -150) -- 387
		end -- 387
	elseif not wasGrounded and self.anim.player.wasOnGround then -- 387
		if p.childMode then -- 387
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
	if slidingActive then -- 413
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 415
			0, -- 416
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 416
		) -- 416
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 417
		progress = self:slidePhase(a) -- 418
		self.dustCooldown = self.dustCooldown - dt -- 419
		if a.onGround and speed > 8 and progress >= 0.14 and progress < 0.78 and self.dustCooldown <= 0 then -- 419
			local ____self_slideDust_4 = self.slideDust -- 419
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
		if dust.life > 0 then -- 438
			self.slideDust[write + 1] = dust -- 440
			write = write + 1 -- 441
		end -- 441
	end -- 441
	__TS__ArraySetLength(self.slideDust, write) -- 441
end -- 410
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 447
	if p.paused then -- 447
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
	if p.room.key == "village" and p.room.scavenger ~= nil then -- 461
		self:drawScavenger( -- 466
			fgDraw, -- 466
			fgGlow, -- 466
			assets, -- 466
			p, -- 466
			cam -- 466
		) -- 466
	end -- 466
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 466
		self:drawDog( -- 470
			fgDraw, -- 470
			fgGlow, -- 470
			assets, -- 470
			p, -- 470
			cam -- 470
		) -- 470
	end -- 470
	if p.partner.alive and not (pose and pose.partner) then -- 470
		local partnerIsChild = p.partner.w <= 28 -- 474
		if partnerIsChild then -- 474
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
	if p.player.alive then -- 478
		if p.childMode then -- 478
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
	if #ghosts == 0 then -- 495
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
			if k > 0.45 then -- 514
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
			if not assets:tryPlacePath( -- 540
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
			if spread < 0.45 then -- 550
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
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g then -- 569
				g = f.y -- 571
			end -- 571
			i = i + 1 -- 568
		end -- 568
	end -- 568
	do -- 568
		i = 0 -- 574
		while i < #p.boxes do -- 574
			do -- 574
				local b = p.boxes[i + 1] -- 575
				if b.broken == true or b.hidden == true or b.soft == true then -- 575
					goto __continue62 -- 577
				end -- 577
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 577
					g = b.y1 -- 581
				end -- 581
			end -- 581
			::__continue62:: -- 581
			i = i + 1 -- 574
		end -- 574
	end -- 574
	return g -- 584
end -- 564
function ActorsRenderer.prototype.drawGroundedShadow(self, overlayDraw, assets, shadowKey, cx, by, shadowY, wPx, airHeightWorld, actorLayer, depthScale, isControlled) -- 587
	local airborne = airHeightWorld > 1.5 -- 600
	local heightShrink = airborne and math.max(0.54, 1 / (1 + airHeightWorld / 82)) or 1 -- 601
	local shW = math.max(16, wPx * 1.48 * heightShrink) -- 602
	local shH = math.max(6, wPx * 0.42 * heightShrink) -- 603
	assets:tryPlace( -- 604
		airborne and "dp_shadow_air" or "dp_shadow_contact", -- 604
		shadowKey, -- 604
		cx, -- 604
		shadowY + 1, -- 604
		shW, -- 604
		shH, -- 604
		{layer = actorLayer - 1, opacity = airborne and 0.88 or (isControlled and 0.92 or 0.82)} -- 604
	) -- 604
	if airborne then -- 604
		local tickTop = math.min( -- 609
			by - 2, -- 609
			shadowY + math.max(6, (by - shadowY) * 0.35) -- 609
		) -- 609
		if tickTop > shadowY + 3 then -- 609
			overlayDraw:drawSegment( -- 611
				Vec2(cx, shadowY + 2), -- 611
				Vec2(cx, tickTop), -- 611
				1.1, -- 611
				Color(148, 178, 202, 118) -- 611
			) -- 611
		end -- 611
	elseif isControlled then -- 611
		local rx = shW * 0.38 -- 614
		local ry = math.max(2.2, shH * 0.32) -- 615
		local ring = {} -- 616
		do -- 616
			local i = 0 -- 617
			while i < 12 do -- 617
				local ang = i / 12 * math.pi * 2 -- 618
				ring[#ring + 1] = Vec2( -- 619
					cx + math.cos(ang) * rx, -- 619
					shadowY + 1 + math.sin(ang) * ry -- 619
				) -- 619
				i = i + 1 -- 617
			end -- 617
		end -- 617
		overlayDraw:drawPolygon( -- 621
			ring, -- 621
			Color(0, 0, 0, 0), -- 621
			0.9, -- 621
			Color( -- 621
				146, -- 621
				178, -- 621
				200, -- 621
				math.floor(74 * depthScale + 0.5) -- 621
			) -- 621
		) -- 621
	end -- 621
end -- 587
function ActorsRenderer.prototype.drawZhouShu(self, fgDraw, fgGlow, assets, a, p, cam, isControlled, bodyPlaced) -- 626
	if bodyPlaced == nil then -- 626
		bodyPlaced = false -- 634
	end -- 634
	local cx = cam:sx(a.x) -- 636
	local by = cam:sy(a.y, a.depth) -- 637
	local depthEnabled = p.room.depth ~= nil -- 638
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 639
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 640
	local airH = math.max(0, a.y - groundY) -- 641
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 642
	local H = cam:len(a.h) * dScale -- 643
	local W = cam:len(a.w) * dScale -- 644
	local f = a.facing -- 645
	local speed = math.max( -- 646
		math.abs(a.vx), -- 646
		math.abs(a.depthSpeed) -- 646
	) -- 646
	local motion = isControlled and self.anim.player or self.anim.partner -- 647
	local juice = motion:sampleJuice(cam.ppu) -- 648
	local drawX = cx + juice.offsetX * dScale -- 649
	local actorLayer = depthEnabled and depthOrder(a.depth, 4) or 4 -- 650
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 651
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 652
	local tone = math.floor(255 * shadeMul + 0.5) -- 653
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 654
		tone, -- 654
		tone, -- 654
		math.min(255, tone + 8), -- 654
		255 -- 654
	) or nil -- 654
	local hitTint = juice.hitFlash > 0.72 and Color(255, 246, 236, 255) or (juice.hitFlash > 0.12 and Color( -- 656
		255, -- 659
		math.floor(226 - 44 * juice.hitFlash + 0.5), -- 659
		math.floor(206 - 52 * juice.hitFlash + 0.5), -- 659
		255 -- 659
	) or depthTint) -- 659
	self:drawGroundedShadow( -- 662
		fgDraw, -- 662
		assets, -- 662
		"shadow_soldier", -- 662
		cx, -- 662
		by, -- 662
		shadowY, -- 662
		W, -- 662
		airH, -- 662
		actorLayer, -- 662
		dScale, -- 662
		isControlled -- 662
	) -- 662
	if bodyPlaced then -- 662
		self.ribbons:updateAndDrawSoldier( -- 665
			fgDraw, -- 666
			cam, -- 666
			self.lastRibbonDt, -- 666
			a.x, -- 666
			a.y, -- 666
			a.h, -- 666
			a.depth, -- 666
			f, -- 666
			dScale, -- 666
			shadeMul, -- 666
			(a.covered or p.coverHug) and 0.85 or 1 -- 667
		) -- 667
		return -- 669
	end -- 669
	local slot = "soldier_idle" -- 672
	local animClip = "" -- 673
	local height = H -- 674
	local frame = 0 -- 675
	local facing = f -- 676
	local extraScaleY = 1 -- 677
	local crouchRibbonMul = 1 -- 678
	local step = math.floor(self.animTime * 10) -- 679
	local ____isControlled_9 -- 680
	if isControlled then -- 680
		____isControlled_9 = self.playerStride -- 680
	else -- 680
		____isControlled_9 = self.partnerStride -- 680
	end -- 680
	local gait = ____isControlled_9 -- 680
	local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 682
	local canAimDecouple = isControlled and not peacefulRoom and p.ticks >= self.hitUntil and a.rollT <= 0 and not p.gripping and not (a.covered or p.coverHug) and p.escort.state ~= "calming" and p.phase ~= "prologue-give" and p.phase ~= "gate-send" and a.onGround and (p.ticks < self.shotUntil or motion.aimHoldTimer > 0.02) -- 683
	if canAimDecouple then -- 683
		local aimFace = motion.aimFacing -- 697
		local runningNow = (gait and gait.speed or 0) > 10 -- 698
		local rawCycle = gait ~= nil and gait.cycle or 0 -- 699
		local effCycle = motion.backpedaling and 1 - rawCycle % 1 or rawCycle % 1 -- 700
		local lowerIdx = math.floor(effCycle * 8) % 8 -- 701
		local bodyClip = runningNow and ZS_AIM_LOWER_CLIPS[lowerIdx + 1] or ZS_AIM_STAND_BODY -- 702
		local bodyPlacedOk = assets:tryPlacePath( -- 704
			bodyClip, -- 704
			"actor_soldier", -- 704
			drawX, -- 704
			by, -- 704
			H, -- 704
			H, -- 704
			{ -- 704
				anchorX = 0.5, -- 705
				anchorY = 0, -- 706
				preserveAspect = true, -- 707
				facing = aimFace, -- 708
				angle = juice.angleOffset, -- 709
				scaleXMul = juice.scaleXMul, -- 710
				scaleYMul = juice.scaleYMul, -- 711
				color = hitTint, -- 712
				layer = actorLayer -- 713
			} -- 713
		) -- 713
		local wep = p.equippedWeapon -- 717
		local armsClip = wep == "lantern_gun" and ZS_AIM_ARMS_LANTERN or (wep == "echo_gun" and ZS_AIM_ARMS_ECHO or ZS_AIM_ARMS_MUSKET) -- 718
		local recoilK = motion.recoilSpring * motion.recoilSpring -- 721
		local pitchDeg = math.max( -- 722
			-45, -- 722
			math.min(55, motion.aimAngleDeg + recoilK * 7.5) -- 722
		) -- 722
		local pitchRad = pitchDeg * (math.pi / 180) -- 723
		local kickWorld = recoilK * 5.2 -- 724
		local bodyAngle = juice.angleOffset * (math.pi / 180) -- 727
		local shoulderX = -aimFace * cam:len(1.2) * dScale * juice.scaleXMul -- 728
		local shoulderY = H * 0.672 * juice.scaleYMul -- 729
		local kick = cam:len(kickWorld) * dScale -- 730
		local shScreenX = math.floor(drawX + 0.5) + shoulderX * math.cos(bodyAngle) + shoulderY * math.sin(bodyAngle) - aimFace * math.cos(pitchRad) * kick -- 731
		local shScreenY = math.floor(by + 0.5) + shoulderY * math.cos(bodyAngle) - shoulderX * math.sin(bodyAngle) - math.sin(pitchRad) * kick -- 733
		local armsTargetH = H * (76 / 198) -- 735
		local armsTargetW = armsTargetH * (172 / 76) -- 736
		local spriteAngle = aimFace > 0 and -pitchDeg or pitchDeg -- 738
		local armsPlaced = bodyPlacedOk and assets:tryPlacePath( -- 740
			armsClip, -- 740
			"actor_soldier_arms", -- 740
			shScreenX, -- 740
			shScreenY, -- 740
			armsTargetW, -- 740
			armsTargetH, -- 740
			{ -- 740
				anchorX = 38 / 172, -- 741
				anchorY = 34 / 76, -- 742
				preserveAspect = true, -- 743
				facing = aimFace, -- 744
				angle = spriteAngle, -- 745
				scaleXMul = juice.scaleXMul, -- 746
				scaleYMul = juice.scaleYMul, -- 747
				color = hitTint, -- 748
				layer = actorLayer + 1 -- 749
			} -- 749
		) -- 749
		if bodyPlacedOk and armsPlaced then -- 749
			local barrelX = H * (125 / 198) * juice.scaleXMul -- 754
			local barrelY = H * (13 / 198) * juice.scaleYMul -- 755
			local tipX = math.floor(shScreenX + 0.5) + aimFace * (math.cos(pitchRad) * barrelX - math.sin(pitchRad) * barrelY) -- 756
			local tipY = math.floor(shScreenY + 0.5) + math.sin(pitchRad) * barrelX + math.cos(pitchRad) * barrelY -- 757
			self.muzzleWorldX = a.x + (tipX - cx) / cam.ppu -- 758
			self.muzzleWorldY = a.y + (tipY - by) / cam.ppu -- 759
			self.muzzleValid = true -- 760
			if self.shotOrigin ~= nil then -- 760
				self.shotOrigin.x = self.muzzleWorldX -- 762
				self.shotOrigin.y = self.muzzleWorldY + a.depth * DEPTH_Y_SCALE -- 763
			end -- 763
			self.ribbons:updateAndDrawSoldier( -- 765
				fgDraw, -- 766
				cam, -- 766
				self.lastRibbonDt, -- 766
				a.x, -- 766
				a.y, -- 766
				a.h, -- 766
				a.depth, -- 766
				aimFace, -- 766
				dScale, -- 766
				shadeMul, -- 766
				1 -- 766
			) -- 766
			if juice.hitFlash > 0.35 then -- 766
				fillRadialGlow( -- 769
					fgGlow, -- 769
					drawX, -- 769
					by + H * 0.56, -- 769
					H * 0.38, -- 769
					H * 0.44, -- 769
					Color( -- 770
						255, -- 770
						232, -- 770
						208, -- 770
						math.floor(86 * juice.hitFlash + 0.5) -- 770
					), -- 770
					Color(214, 72, 56, 0), -- 770
					12 -- 770
				) -- 770
			end -- 770
			return -- 772
		end -- 772
	end -- 772
	if isControlled and p.ticks < self.hitUntil then -- 772
		slot = "soldier_hit" -- 777
		local elapsed = math.max(0, p.ticks - self.hitStartTick) -- 778
		animClip = ZS_HIT_CLIPS[(elapsed < 7 and 0 or 1) + 1] -- 779
	elseif a.rollT > 0 then -- 779
		slot = "soldier_slide" -- 781
		local progress = self:slidePhase(a) -- 782
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 783
		crouchRibbonMul = progress > 0.12 and progress < 0.82 and 0.58 or 0.82 -- 784
	elseif p.phase == "prologue-give" then -- 784
		slot = "soldier_offer" -- 786
		height = height * 0.75 -- 787
		crouchRibbonMul = 0.75 -- 788
		facing = p.partner.x >= a.x and 1 or -1 -- 789
	elseif isControlled and p.gripping then -- 789
		slot = "soldier_push" -- 791
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 792
		local pushIdx = self.cartMoving and math.floor(motion.pushCycle * 4) % 4 or 0 -- 793
		animClip = ZS_PUSH_CLIPS[pushIdx + 1] -- 794
		frame = self.cartMoving and step or 0 -- 795
		height = height * 0.91 -- 796
		crouchRibbonMul = 0.88 -- 797
	elseif isControlled and p.escort.state == "calming" then -- 797
		slot = "soldier_knock" -- 799
		local calm = p.escort.calmTick -- 800
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 801
		height = height * 0.76 -- 802
		crouchRibbonMul = 0.72 -- 803
	else -- 803
		local ____temp_14 = p.phase == "gate-send" -- 804
		if ____temp_14 then -- 804
			local ____opt_12 = p.room.story -- 804
			____temp_14 = (____opt_12 and ____opt_12.gate) ~= nil -- 804
		end -- 804
		if ____temp_14 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 804
			slot = "soldier_hold" -- 806
		elseif isControlled and p.ticks < self.shotUntil then -- 806
			local running = speed > 8 -- 808
			slot = running and "soldier_fire_move" or "soldier_fire" -- 809
			frame = running and step or 0 -- 810
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 811
			if not running then -- 811
				local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 813
				local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 11 and 2 or 3)) -- 814
				animClip = ZS_FIRE_CLIPS[fIdx + 1] -- 815
			end -- 815
		elseif a.covered or isControlled and p.coverHug then -- 815
			slot = "soldier_cover" -- 818
			animClip = ZS_COVER_CLIPS[math.floor(motion.coverTime * 2.2) % 2 + 1] -- 819
			extraScaleY = 1 + math.sin(motion.coverTime * 3.1) * 0.012 -- 820
			height = height * 0.77 -- 821
			crouchRibbonMul = 0.74 -- 822
		elseif not a.onGround then -- 822
			local jIdx = a.vy > 80 and 0 or (a.vy > -65 and 1 or 2) -- 824
			animClip = ZS_JUMP_CLIPS[jIdx + 1] -- 825
		elseif motion.landTimer > 0.03 then -- 825
			animClip = motion.landMoving and ZS_LAND_RUN_CLIP or ZS_JUMP_CLIPS[4] -- 827
			crouchRibbonMul = 0.88 -- 828
		elseif motion.locoState == "brake" then -- 828
			animClip = motion.brakeTimer > 0.075 and "assets/art/actors_zhoushu_anim.clip|zs_brake_0" or "assets/art/actors_zhoushu_anim.clip|zs_brake_1" -- 830
		elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 830
			animClip = ZS_TURN_CLIPS[(motion.turnSkidTimer > 0.055 and 0 or 1) + 1] -- 832
		elseif (gait and gait.speed or 0) > 8 then -- 832
			slot = "soldier_run" -- 834
			frame = step -- 835
		elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 835
			local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 837
			if beat >= 0 then -- 837
				animClip = ZS_IDLE_CLIPS[beat + 1] -- 839
			end -- 839
			extraScaleY = 1 + math.sin(motion.idleTime * 2.4) * 0.008 -- 841
		end -- 841
	end -- 841
	local slideProg = a.rollT > 0 and self:slidePhase(a) or 0 -- 844
	local slideSquashX = a.rollT > 0 and slideProg < 0.2 and 1.07 or 1 -- 845
	local slideSquashY = a.rollT > 0 and slideProg < 0.2 and 0.93 or 1 -- 846
	local pose = { -- 848
		facing = facing, -- 849
		frame = frame, -- 850
		layer = actorLayer, -- 851
		angle = juice.angleOffset, -- 852
		scaleXMul = juice.scaleXMul * slideSquashX, -- 853
		scaleYMul = juice.scaleYMul * extraScaleY * slideSquashY, -- 854
		color = hitTint -- 855
	} -- 855
	local sliding = slot == "soldier_slide" and assets:tryPlaceSlide( -- 857
		"actor_soldier", -- 858
		drawX, -- 858
		by, -- 858
		W, -- 858
		height, -- 858
		slideProg, -- 858
		pose -- 858
	) -- 858
	local running = animClip == "" and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 859
		"soldier", -- 861
		"actor_soldier", -- 861
		drawX, -- 861
		by, -- 861
		W, -- 861
		height, -- 861
		gait.cycle, -- 861
		pose, -- 861
		gait.effort -- 861
	) -- 861
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 862
		animClip, -- 862
		"actor_soldier", -- 862
		drawX, -- 862
		by, -- 862
		H, -- 862
		H, -- 862
		{ -- 862
			anchorX = 0.5, -- 863
			anchorY = 0, -- 864
			preserveAspect = true, -- 865
			facing = facing, -- 866
			angle = juice.angleOffset, -- 867
			scaleXMul = juice.scaleXMul, -- 868
			scaleYMul = juice.scaleYMul * extraScaleY, -- 869
			color = hitTint, -- 870
			layer = actorLayer -- 871
		} -- 871
	) -- 871
	if sliding or running or placedAnim or assets:tryPlace( -- 871
		slot, -- 873
		"actor_soldier", -- 873
		drawX, -- 873
		by, -- 873
		W, -- 873
		height, -- 873
		pose -- 873
	) then -- 873
		local ribbonOpacity = (a.rollT > 0 or slot == "soldier_hit" or slot == "soldier_offer" or slot == "soldier_knock") and 0 or 1 -- 875
		self.ribbons:updateAndDrawSoldier( -- 877
			fgDraw, -- 878
			cam, -- 878
			self.lastRibbonDt, -- 878
			a.x, -- 878
			a.y, -- 878
			a.h, -- 878
			a.depth, -- 878
			facing, -- 878
			dScale, -- 878
			shadeMul, -- 878
			crouchRibbonMul, -- 878
			ribbonOpacity -- 878
		) -- 878
		if juice.hitFlash > 0.35 then -- 878
			fillRadialGlow( -- 881
				fgGlow, -- 881
				drawX, -- 881
				by + H * 0.56, -- 881
				H * 0.38, -- 881
				H * 0.44, -- 881
				Color( -- 882
					255, -- 882
					232, -- 882
					208, -- 882
					math.floor(86 * juice.hitFlash + 0.5) -- 882
				), -- 882
				Color(214, 72, 56, 0), -- 882
				12 -- 882
			) -- 882
		end -- 882
		return -- 884
	end -- 884
	fgDraw:drawRect( -- 886
		Rect(cx - W * 0.4, by, W * 0.8, height), -- 886
		Color(32, 46, 66, 220) -- 886
	) -- 886
end -- 626
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 890
	local cx = cam:sx(a.x) -- 899
	local by = cam:sy(a.y, a.depth) -- 900
	local depthEnabled = p.room.depth ~= nil -- 901
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 902
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 903
	local airH = math.max(0, a.y - groundY) -- 904
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 905
	local H = cam:len(a.h) * dScale -- 906
	local W = cam:len(a.w) * dScale -- 907
	local f = a.facing -- 908
	local speed = math.max( -- 909
		math.abs(a.vx), -- 909
		math.abs(a.depthSpeed) -- 909
	) -- 909
	local ____isControlled_21 -- 910
	if isControlled then -- 910
		____isControlled_21 = self.playerStride -- 910
	else -- 910
		____isControlled_21 = self.partnerStride -- 910
	end -- 910
	local gait = ____isControlled_21 -- 910
	local motion = isControlled and self.anim.player or self.anim.partner -- 911
	local juice = motion:sampleJuice(cam.ppu) -- 912
	local actorLayer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 913
	local afraid = not isControlled and p.escort.fear > 0 -- 915
	local slot = "child_idle" -- 916
	local animClip = "" -- 917
	local height = H -- 918
	local frame = 0 -- 919
	local extraScaleY = 1 -- 920
	local shiverX = 0 -- 921
	local step = math.floor(self.animTime * 10) -- 922
	local nearCover = __TS__ArraySome( -- 923
		p.room.solids, -- 923
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 923
			math.abs(a.x - solid.x), -- 926
			math.abs(a.x - solid.x - solid.w) -- 926
		) <= 30 end -- 926
	) -- 926
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 926
		slot = "child_knock" -- 929
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 929
		slot = "child_offer" -- 932
	elseif isControlled and p.ticks < self.throwUntil then -- 932
		slot = "child_throw" -- 934
		if p.ticks - self.throwStartTick < 7 then -- 934
			animClip = XM_THROW_REL_CLIP -- 936
		end -- 936
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 936
		slot = "child_aim" -- 939
	elseif isControlled and p.gripping then -- 939
		slot = "child_pull" -- 941
		if self.cartMoving then -- 941
			local pBeat = math.floor(motion.pushCycle * 4) % 4 -- 943
			if pBeat == 1 or pBeat == 3 then -- 943
				animClip = XM_PULL_MID_CLIP -- 945
			else -- 945
				frame = pBeat == 2 and 1 or 0 -- 947
			end -- 947
		end -- 947
	elseif afraid and p.escort.state == "frozen" then -- 947
		slot = "child_fear" -- 951
		height = height * 0.74 -- 952
		shiverX = math.sin(self.animTime * 42) * 1.4 -- 953
		if math.floor(self.animTime * 7) % 2 == 1 then -- 953
			animClip = XM_FEAR_B_CLIP -- 955
		end -- 955
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 955
		slot = "child_peek" -- 959
		height = height * 0.83 -- 960
		if math.floor(self.animTime * 2.2) % 2 == 1 then -- 960
			animClip = XM_PEEK_B_CLIP -- 962
		end -- 962
	elseif a.crouch then -- 962
		slot = "child_crouch" -- 965
		local crawlIdx = speed > 6 and math.floor(motion.crouchCycle * 6) % 6 or 0 -- 966
		animClip = XM_CRAWL_CLIPS[crawlIdx + 1] -- 967
		frame = speed > 8 and step or 0 -- 968
	elseif not a.onGround then -- 968
		local jIdx = a.vy > 75 and 0 or (a.vy > -60 and 1 or 2) -- 970
		animClip = XM_JUMP_CLIPS[jIdx + 1] -- 971
	elseif motion.landTimer > 0.03 then -- 971
		animClip = motion.landMoving and XM_LAND_RUN_CLIP or XM_JUMP_CLIPS[4] -- 973
	elseif motion.locoState == "brake" then -- 973
		animClip = "assets/art/actors_xiaoman_anim.clip|xm_brake_0" -- 975
	elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 975
		animClip = XM_TURN_CLIP -- 977
	elseif (gait and gait.speed or 0) > 8 then -- 977
		slot = "child_run" -- 979
		frame = step -- 980
	elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 980
		local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 982
		if beat >= 0 then -- 982
			animClip = XM_IDLE_CLIPS[beat + 1] -- 984
		end -- 984
		extraScaleY = 1 + math.sin(motion.idleTime * 2.8) * 0.01 -- 986
	end -- 986
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 989
	local drawX = cx + (juice.offsetX + shiverX) * dScale -- 990
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 991
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 992
	local tone = math.floor(255 * shadeMul + 0.5) -- 993
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 994
		tone, -- 994
		tone, -- 994
		math.min(255, tone + 6), -- 994
		255 -- 994
	) or nil -- 994
	local pose = { -- 995
		facing = facing, -- 996
		frame = frame, -- 997
		layer = actorLayer, -- 998
		angle = juice.angleOffset, -- 999
		scaleXMul = juice.scaleXMul, -- 1000
		scaleYMul = juice.scaleYMul * extraScaleY, -- 1001
		color = depthTint -- 1002
	} -- 1002
	self:drawGroundedShadow( -- 1004
		fgDraw, -- 1004
		assets, -- 1004
		"shadow_child", -- 1004
		cx, -- 1004
		by, -- 1004
		shadowY, -- 1004
		W, -- 1004
		airH, -- 1004
		actorLayer, -- 1004
		dScale, -- 1004
		isControlled -- 1004
	) -- 1004
	local running = animClip == "" and (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 1005
		"child", -- 1007
		"actor_child", -- 1007
		drawX, -- 1007
		by, -- 1007
		W, -- 1007
		height, -- 1007
		gait.cycle, -- 1007
		pose, -- 1007
		gait.effort -- 1007
	) -- 1007
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 1008
		animClip, -- 1008
		"actor_child", -- 1008
		drawX, -- 1008
		by, -- 1008
		H, -- 1008
		H, -- 1008
		{ -- 1008
			anchorX = 0.5, -- 1009
			anchorY = 0, -- 1010
			preserveAspect = true, -- 1011
			facing = facing, -- 1012
			angle = juice.angleOffset, -- 1013
			scaleXMul = juice.scaleXMul, -- 1014
			scaleYMul = juice.scaleYMul * extraScaleY, -- 1015
			color = depthTint, -- 1016
			layer = actorLayer -- 1017
		} -- 1017
	) -- 1017
	if running or placedAnim or assets:tryPlace( -- 1017
		slot, -- 1019
		"actor_child", -- 1019
		drawX, -- 1019
		by, -- 1019
		W, -- 1019
		height, -- 1019
		pose -- 1019
	) then -- 1019
		self.ribbons:updateAndDrawChild( -- 1020
			fgDraw, -- 1021
			cam, -- 1021
			self.lastRibbonDt, -- 1021
			a.x, -- 1021
			a.y, -- 1021
			a.h, -- 1021
			a.depth, -- 1021
			facing, -- 1021
			dScale, -- 1021
			shadeMul, -- 1021
			a.crouch -- 1021
		) -- 1021
		if afraid then -- 1021
			local px = math.max(0.5, cam.viewH / 720) -- 1024
			self:drawFear( -- 1025
				fgGlow, -- 1025
				p, -- 1025
				cx, -- 1025
				by + H + 14 * px, -- 1025
				px -- 1025
			) -- 1025
		end -- 1025
		return -- 1027
	end -- 1027
	fgDraw:drawRect( -- 1029
		Rect(cx - W * 0.4, by, W * 0.8, height), -- 1029
		Color(168, 126, 72, 220) -- 1029
	) -- 1029
	if afraid then -- 1029
		local px = math.max(0.5, cam.viewH / 720) -- 1031
		self:drawFear( -- 1032
			fgGlow, -- 1032
			p, -- 1032
			cx, -- 1032
			by + H + 16 * px, -- 1032
			px -- 1032
		) -- 1032
	end -- 1032
end -- 890
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y, px) -- 1036
	if px == nil then -- 1036
		px = 1 -- 1036
	end -- 1036
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 1037
	do -- 1037
		local i = 0 -- 1038
		while i < FEAR_MAX do -- 1038
			local lit = i < p.escort.fear -- 1039
			drawDiamond( -- 1040
				fgGlow, -- 1040
				x + (i - 1) * 13 * px, -- 1040
				y, -- 1040
				4 * px, -- 1040
				5 * px, -- 1040
				toColor(lit and tint or PALETTE.steelDark, 215), -- 1041
				math.max(1, px), -- 1041
				toColor(tint, lit and 235 or 100) -- 1041
			) -- 1041
			i = i + 1 -- 1038
		end -- 1038
	end -- 1038
end -- 1036
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 1045
	local x = cam:sx(e.x + f * 20) -- 1046
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 1047
	local dx = cam:sx(p.player.x) - x -- 1048
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 1049
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 1050
	do -- 1050
		local i = 0 -- 1051
		while i < 8 do -- 1051
			local a = length * i / 8 -- 1052
			local b = length * (i + 1) / 8 -- 1053
			fgGlow:drawSegment( -- 1054
				Vec2(x + dx * a, y + dy * a), -- 1054
				Vec2(x + dx * b, y + dy * b), -- 1054
				1.3, -- 1055
				Color(220, 120, 88, 210) -- 1055
			) -- 1055
			i = i + 2 -- 1051
		end -- 1051
	end -- 1051
	if e.warnT > 0 and e.warnT <= 10 then -- 1051
		local pulse = 1 - e.warnT / 10 -- 1059
		local sz = 6 + pulse * 10 -- 1060
		local col = Color( -- 1061
			255, -- 1061
			224, -- 1061
			148, -- 1061
			math.floor(235 * (0.4 + 0.6 * pulse) + 0.5) -- 1061
		) -- 1061
		fgGlow:drawSegment( -- 1062
			Vec2(x - sz, y), -- 1062
			Vec2(x + sz, y), -- 1062
			1.8, -- 1062
			col -- 1062
		) -- 1062
		fgGlow:drawSegment( -- 1063
			Vec2(x, y - sz * 0.85), -- 1063
			Vec2(x, y + sz * 0.85), -- 1063
			1.8, -- 1063
			col -- 1063
		) -- 1063
		fillRadialGlow( -- 1064
			fgGlow, -- 1064
			x, -- 1064
			y, -- 1064
			sz * 1.1, -- 1064
			sz * 1.1, -- 1064
			Color(255, 176, 88, 130), -- 1064
			Color(220, 68, 48, 0), -- 1064
			10 -- 1064
		) -- 1064
	end -- 1064
end -- 1045
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 1069
	local es = index < #self.anim.enemies and self.anim.enemies[index + 1] or nil -- 1078
	local slideOffsetWorld = not e.alive and es ~= nil and es.deathSlideX or 0 -- 1079
	local worldX = e.x + slideOffsetWorld -- 1080
	local cx = cam:sx(worldX) -- 1081
	local depth = e.depth or 0 -- 1082
	local depthEnabled = p.room.depth ~= nil -- 1083
	local dScale = cam:depthScale(depth, depthEnabled) -- 1084
	local by = cam:sy(e.y, depth) -- 1085
	local H = cam:len(e.h) * dScale -- 1086
	local W = cam:len(e.w) * dScale -- 1087
	local f = p.player.x >= e.x and 1 or -1 -- 1088
	if e.kind == "target" then -- 1088
		local targetLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1091
		self:drawGroundedShadow( -- 1092
			fgDraw, -- 1092
			assets, -- 1092
			"shadow_target_" .. tostring(index), -- 1092
			cx, -- 1092
			by, -- 1092
			by, -- 1092
			W * 1.1, -- 1092
			0, -- 1092
			targetLayer, -- 1092
			dScale, -- 1092
			false -- 1092
		) -- 1092
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 1093
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 1094
		assets:tryPlacePath( -- 1095
			"assets/art/props_ming.clip|target_dummy", -- 1095
			"actor_target_" .. tostring(index), -- 1095
			cx, -- 1095
			by, -- 1095
			H * 0.82, -- 1095
			H * 0.96, -- 1095
			{ -- 1095
				anchorX = 0.5, -- 1096
				anchorY = 0, -- 1097
				preserveAspect = true, -- 1098
				angle = angle, -- 1099
				color = tint, -- 1100
				opacity = e.alive and 1 or 0.76, -- 1101
				layer = targetLayer -- 1102
			} -- 1102
		) -- 1102
		return -- 1104
	end -- 1104
	local enemyLayer = depthEnabled and depthOrder(depth, 3) or 3 -- 1107
	if e.alive then -- 1107
		self:drawGroundedShadow( -- 1109
			fgDraw, -- 1109
			assets, -- 1109
			"shadow_enemy_" .. tostring(index), -- 1109
			cx, -- 1109
			by, -- 1109
			by, -- 1109
			W * 1.05, -- 1109
			0, -- 1109
			enemyLayer, -- 1109
			dScale, -- 1109
			false -- 1109
		) -- 1109
	else -- 1109
		assets:tryPlace( -- 1111
			"dp_shadow_contact", -- 1111
			"shadow_enemy_" .. tostring(index), -- 1111
			cx, -- 1111
			by + 1, -- 1111
			math.max(18, W * 1.65), -- 1111
			math.max(6, W * 0.42), -- 1111
			{layer = enemyLayer - 1, opacity = 0.56} -- 1111
		) -- 1111
	end -- 1111
	local moving = (es and es.speed or 0) > 5 -- 1117
	local walkStep4 = math.floor((es and es.walkCycle or 0) * 4) % 4 -- 1118
	local hitFlash = es ~= nil and es.hitFlash or 0 -- 1119
	local dtDeath = es and es.deathTime or 1 -- 1120
	local jitterX = (e.hitT > 0 or not e.alive and dtDeath < 0.12) and es ~= nil and math.sin(es.hitJitterPhase) * 2.2 * dScale or 0 -- 1121
	local breathY = e.alive and not moving and e.hitT <= 0 and 1 + math.sin(self.animTime * 2.4 + (es and es.idlePhase or index)) * 0.012 or 1 -- 1124
	local knockX = (e.hitT > 0 and -f * cam:len(3.8 * math.max(0.3, hitFlash)) * dScale or 0) + jitterX -- 1127
	local hitAngle = e.hitT > 0 and -f * 6 or 0 -- 1128
	local dShade = cam:depthShade(depth, depthEnabled) -- 1129
	local shadeMul = depthEnabled and depth > 6 and math.min(1, dShade + 0.06) or 1 -- 1130
	local baseTone = math.floor(255 * shadeMul + 0.5) -- 1131
	local enemyClip = "" -- 1132
	local enemyTint = hitFlash > 0.7 and Color(255, 248, 240, 255) or (hitFlash > 0.12 and Color( -- 1133
		255, -- 1136
		math.floor(218 - 44 * hitFlash + 0.5), -- 1136
		math.floor(192 - 52 * hitFlash + 0.5), -- 1136
		255 -- 1136
	) or Color( -- 1136
		baseTone, -- 1137
		baseTone, -- 1137
		math.min(255, baseTone + (depthEnabled and depth > 6 and 8 or 0)), -- 1137
		255 -- 1137
	)) -- 1137
	local drawHeight = H * 1.01 -- 1138
	local cleaving = false -- 1139
	local cleaveFrac = 0 -- 1140
	local function pickDeathClip(hitClip, fallClips) -- 1143
		if dtDeath < 0.085 then -- 1143
			return hitClip -- 1144
		end -- 1144
		if dtDeath < 0.185 then -- 1144
			return fallClips[1] -- 1145
		end -- 1145
		if dtDeath < 0.295 then -- 1145
			return fallClips[2] -- 1146
		end -- 1146
		return EN_GUN_DOWN_CLIP -- 1147
	end -- 1143
	if e.kind == "shield" and ((e.shieldHp or 0) > 0 or not e.alive or e.hitT > 0) then -- 1143
		if not e.alive then -- 1143
			enemyClip = pickDeathClip(EN_SHD_HIT_CLIP, EN_SHD_FALL_CLIPS) -- 1152
		elseif e.hitT > 0 then -- 1152
			enemyClip = EN_SHD_HIT_CLIP -- 1154
		elseif e.warnT > 0 then -- 1154
			enemyClip = e.warnT > 14 and EN_SHD_BASH_ANTIC_CLIP or EN_SHD_BASH_CLIP -- 1156
		elseif moving then -- 1156
			enemyClip = EN_SHD_WALK_CLIPS[walkStep4 + 1] -- 1158
		else -- 1158
			enemyClip = EN_SHD_IDLE_CLIP -- 1160
		end -- 1160
		if e.alive and (e.shieldHp or 2) <= 1 and hitFlash <= 0.12 then -- 1160
			enemyTint = Color( -- 1163
				math.floor(238 * shadeMul + 0.5), -- 1163
				math.floor(198 * shadeMul + 0.5), -- 1163
				math.floor(174 * shadeMul + 0.5), -- 1163
				255 -- 1163
			) -- 1163
		end -- 1163
	elseif e.kind == "breaker" then -- 1163
		drawHeight = H * 1.03 -- 1166
		if not e.alive then -- 1166
			enemyClip = pickDeathClip(EN_BRK_HIT_CLIP, EN_BRK_FALL_CLIPS) -- 1168
		elseif e.hitT > 0 then -- 1168
			enemyClip = EN_BRK_HIT_CLIP -- 1170
		elseif (e.swingT or 0) > 0 then -- 1170
			local st = es and es.swingTime or 0 -- 1172
			if st < 0.09 then -- 1172
				enemyClip = EN_BRK_WINDUP_CLIP -- 1174
			elseif st < 0.17 then -- 1174
				enemyClip = EN_BRK_WINDUP_PEAK_CLIP -- 1176
			elseif st < 0.28 then -- 1176
				cleaving = true -- 1178
				cleaveFrac = math.min(1, (st - 0.17) / 0.11) -- 1179
				enemyClip = EN_BRK_CLEAVE_CLIP -- 1180
			else -- 1180
				enemyClip = EN_BRK_RECOVER_CLIP -- 1182
			end -- 1182
		elseif e.warnT > 0 then -- 1182
			enemyClip = e.warnT <= 12 and EN_BRK_WINDUP_PEAK_CLIP or EN_BRK_WINDUP_CLIP -- 1185
		elseif moving then -- 1185
			enemyClip = EN_BRK_WALK_CLIPS[walkStep4 + 1] -- 1187
		else -- 1187
			enemyClip = EN_BRK_WALK_CLIPS[1] -- 1189
		end -- 1189
	elseif e.kind == "leader" then -- 1189
		drawHeight = H * 1.04 -- 1192
		if not e.alive then -- 1192
			enemyClip = pickDeathClip(EN_LDR_HIT_CLIP, EN_LDR_FALL_CLIPS) -- 1194
		elseif e.hitT > 0 then -- 1194
			enemyClip = EN_LDR_HIT_CLIP -- 1196
		elseif e.warnT > 0 then -- 1196
			enemyClip = e.warnT <= 6 and EN_LDR_FIRE_CLIP or EN_LDR_AIM_CLIP -- 1198
		elseif moving then -- 1198
			enemyClip = EN_LDR_WALK_CLIPS[walkStep4 + 1] -- 1200
		else -- 1200
			enemyClip = EN_LDR_IDLE_CLIP -- 1202
		end -- 1202
	else -- 1202
		if not e.alive then -- 1202
			enemyClip = pickDeathClip(EN_GUN_HIT_CLIP, EN_GUN_FALL_CLIPS) -- 1206
		elseif e.hitT > 0 then -- 1206
			enemyClip = EN_GUN_HIT_CLIP -- 1208
		elseif e.warnT > 0 then -- 1208
			enemyClip = e.warnT <= 6 and EN_GUN_FIRE_CLIP or EN_GUN_AIM_CLIP -- 1210
		elseif moving then -- 1210
			enemyClip = EN_GUN_WALK_CLIPS[walkStep4 + 1] -- 1212
		else -- 1212
			enemyClip = EN_GUN_IDLE_CLIP -- 1214
		end -- 1214
	end -- 1214
	if enemyClip ~= "" and assets:tryPlacePath( -- 1214
		enemyClip, -- 1219
		"actor_enemy_" .. tostring(index), -- 1220
		cx + knockX, -- 1221
		by, -- 1222
		drawHeight, -- 1223
		drawHeight, -- 1224
		{ -- 1225
			anchorX = 0.5, -- 1226
			anchorY = 0, -- 1227
			preserveAspect = true, -- 1228
			facing = f, -- 1229
			angle = hitAngle, -- 1230
			scaleYMul = breathY, -- 1231
			color = enemyTint, -- 1232
			opacity = e.alive and 1 or (dtDeath > 0.3 and 0.78 or 0.94), -- 1233
			layer = enemyLayer -- 1234
		} -- 1234
	) then -- 1234
		if e.kind == "leader" and e.alive then -- 1234
			self.ribbons:updateAndDrawLeader( -- 1238
				fgDraw, -- 1239
				cam, -- 1239
				self.lastRibbonDt, -- 1239
				index, -- 1239
				worldX, -- 1239
				e.y, -- 1239
				e.h, -- 1239
				depth, -- 1239
				f, -- 1239
				dScale, -- 1239
				shadeMul, -- 1239
				1 -- 1239
			) -- 1239
		end -- 1239
		if hitFlash > 0.35 then -- 1239
			fillRadialGlow( -- 1243
				fgGlow, -- 1243
				cx + knockX, -- 1243
				by + H * 0.54, -- 1243
				H * 0.36, -- 1243
				H * 0.4, -- 1243
				Color( -- 1244
					255, -- 1244
					232, -- 1244
					198, -- 1244
					math.floor(92 * hitFlash + 0.5) -- 1244
				), -- 1244
				Color(214, 72, 52, 0), -- 1244
				12 -- 1244
			) -- 1244
		end -- 1244
		if cleaving then -- 1244
			local smFade = 1 - cleaveFrac * 0.65 -- 1248
			local arcX = cx + f * cam:len(14) * dScale -- 1249
			local arcY = by + H * 0.55 -- 1250
			local rOuter = cam:len(26) * dScale -- 1251
			local rInner = cam:len(20) * dScale -- 1252
			fgGlow:drawArc( -- 1253
				Vec2(arcX, arcY), -- 1253
				rOuter, -- 1253
				f > 0 and -56 or 124, -- 1253
				f > 0 and 64 or 244, -- 1253
				3.6 * smFade, -- 1253
				toColor(PALETTE.sealRedBright, 225 * smFade) -- 1253
			) -- 1253
			fgGlow:drawArc( -- 1254
				Vec2(arcX, arcY), -- 1254
				rInner, -- 1254
				f > 0 and -46 or 134, -- 1254
				f > 0 and 54 or 234, -- 1254
				2 * smFade, -- 1254
				toColor(PALETTE.amberCore, 210 * smFade) -- 1254
			) -- 1254
		end -- 1254
		if e.alive and e.warnT > 0 then -- 1254
			self:drawEnemyWarning( -- 1257
				fgGlow, -- 1257
				e, -- 1257
				p, -- 1257
				cam, -- 1257
				f -- 1257
			) -- 1257
		end -- 1257
		return -- 1259
	end -- 1259
	local slot = "enemy_idle" -- 1262
	if not e.alive then -- 1262
		slot = "enemy_down" -- 1263
	elseif e.hitT > 0 then -- 1263
		slot = "enemy_hit" -- 1264
	elseif e.warnT > 0 then -- 1264
		slot = "enemy_aim" -- 1265
	end -- 1265
	local height = e.alive and H or H * 0.24 -- 1266
	if assets:tryPlace( -- 1266
		slot, -- 1267
		"actor_enemy_" .. tostring(index), -- 1267
		cx, -- 1267
		by, -- 1267
		W, -- 1267
		height, -- 1267
		{facing = f, opacity = e.alive and 1 or 0.78, layer = enemyLayer} -- 1267
	) then -- 1267
		if e.alive then -- 1267
			self:drawEnemyArchetypeGear( -- 1271
				fgDraw, -- 1271
				fgGlow, -- 1271
				assets, -- 1271
				e, -- 1271
				index, -- 1271
				cx, -- 1271
				by, -- 1271
				H, -- 1271
				f, -- 1271
				cam, -- 1271
				enemyLayer + 1 -- 1271
			) -- 1271
			if e.warnT > 0 then -- 1271
				self:drawEnemyWarning( -- 1272
					fgGlow, -- 1272
					e, -- 1272
					p, -- 1272
					cam, -- 1272
					f -- 1272
				) -- 1272
			end -- 1272
		end -- 1272
		return -- 1274
	end -- 1274
	if e.alive then -- 1274
		fgDraw:drawRect( -- 1277
			Rect(cx - W * 0.4, by, W * 0.8, height), -- 1277
			Color(96, 56, 48, 220) -- 1277
		) -- 1277
	end -- 1277
end -- 1069
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 1281
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 1281
		local shX = cx + f * cam:len(13) -- 1295
		local cracked = (e.shieldHp or 2) <= 1 -- 1296
		if not assets:tryPlace( -- 1296
			"fe_gear_rattan_shield", -- 1297
			"enemy_shield_" .. tostring(index), -- 1297
			shX, -- 1297
			by + H * 0.44, -- 1297
			cam:len(22), -- 1297
			H * 0.64, -- 1297
			{ -- 1297
				facing = f, -- 1298
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 1299
				layer = layer -- 1300
			} -- 1300
		) then -- 1300
			local shW = math.max( -- 1302
				5, -- 1302
				cam:len(8) -- 1302
			) -- 1302
			fgDraw:drawRect( -- 1303
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 1303
				Color(96, 66, 42, 250), -- 1303
				1.3, -- 1303
				Color(168, 174, 180, 230) -- 1303
			) -- 1303
		end -- 1303
		if cracked then -- 1303
			fgDraw:drawSegment( -- 1306
				Vec2( -- 1306
					shX - cam:len(4), -- 1306
					by + H * 0.3 -- 1306
				), -- 1306
				Vec2( -- 1306
					shX + cam:len(4), -- 1306
					by + H * 0.56 -- 1306
				), -- 1306
				1.4, -- 1306
				Color(24, 18, 16, 235) -- 1306
			) -- 1306
		end -- 1306
	elseif e.kind == "breaker" then -- 1306
		local swing = (e.swingT or 0) > 0 -- 1309
		local handleX0 = cx - f * cam:len(4) -- 1310
		local handleY0 = by + H * 0.44 -- 1311
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 1312
		local tipY = by + H * (swing and 0.46 or 0.78) -- 1313
		fgDraw:drawSegment( -- 1314
			Vec2(handleX0, handleY0), -- 1314
			Vec2(tipX, tipY), -- 1314
			math.max( -- 1314
				2.2, -- 1314
				cam:len(3) -- 1314
			), -- 1314
			Color(98, 66, 44, 255) -- 1314
		) -- 1314
		fgDraw:drawPolygon( -- 1315
			{ -- 1315
				Vec2( -- 1316
					tipX - f * cam:len(3), -- 1316
					tipY - cam:len(4) -- 1316
				), -- 1316
				Vec2( -- 1317
					tipX + f * cam:len(9), -- 1317
					tipY - cam:len(1) -- 1317
				), -- 1317
				Vec2( -- 1318
					tipX + f * cam:len(7), -- 1318
					tipY + cam:len(9) -- 1318
				), -- 1318
				Vec2( -- 1319
					tipX - f * cam:len(2), -- 1319
					tipY + cam:len(6) -- 1319
				) -- 1319
			}, -- 1319
			Color(148, 154, 162, 250), -- 1320
			1, -- 1320
			Color(224, 228, 232, 220) -- 1320
		) -- 1320
		if swing then -- 1320
			fgGlow:drawArc( -- 1322
				Vec2( -- 1322
					cx + f * cam:len(10), -- 1322
					by + H * 0.56 -- 1322
				), -- 1322
				cam:len(18), -- 1322
				f > 0 and -40 or 140, -- 1322
				f > 0 and 50 or 230, -- 1322
				1.8, -- 1322
				toColor(PALETTE.rouge, 195) -- 1322
			) -- 1322
		end -- 1322
	elseif e.kind == "leader" then -- 1322
		local topY = by + H * 1.02 -- 1325
		fgDraw:drawSegment( -- 1326
			Vec2(cx, topY), -- 1326
			Vec2( -- 1326
				cx - f * cam:len(10), -- 1326
				topY + cam:len(9) -- 1326
			), -- 1326
			2.2, -- 1326
			toColor(PALETTE.rouge, 240) -- 1326
		) -- 1326
		fgDraw:drawDot( -- 1327
			Vec2( -- 1327
				cx - f * cam:len(10), -- 1327
				topY + cam:len(9) -- 1327
			), -- 1327
			2.6, -- 1327
			toColor(PALETTE.crimsonCore, 235) -- 1327
		) -- 1327
	end -- 1327
end -- 1281
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 1332
	local s = p.room.scavenger -- 1339
	if s == nil then -- 1339
		return -- 1340
	end -- 1340
	local cx = cam:sx(p.scavX) -- 1341
	local by = cam:sy(s.y) -- 1342
	local H = cam:len(s.h) -- 1343
	local W = cam:len(26) -- 1344
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 1345
	local alert = p.scavChase or p.scavSee > 0 -- 1347
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 1348
	local eyeY = by + H * 0.8 -- 1349
	local coneLen = cam:len(alert and 155 or 115) -- 1350
	fgGlow:drawVertices({ -- 1351
		{ -- 1352
			Vec2(cx + f * 6, eyeY), -- 1352
			toColor(coneCol, alert and 78 or 34) -- 1352
		}, -- 1352
		{ -- 1353
			Vec2(cx + f * coneLen, by + H * 1.05), -- 1353
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1353
		}, -- 1353
		{ -- 1354
			Vec2(cx + f * coneLen, by + 4), -- 1354
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 1354
		} -- 1354
	}) -- 1354
	local scavClip = SCAV_WALK_CLIPS[1] -- 1357
	local frame = 0 -- 1358
	local beat4 = math.floor(self.anim.scavCycle * 4) % 4 -- 1359
	if p.scavState == "turn" then -- 1359
		scavClip = SCAV_TURN_CLIP -- 1361
		frame = 2 -- 1362
	elseif p.scavState == "chase" then -- 1362
		scavClip = SCAV_RUN_CLIPS[beat4 + 1] -- 1364
		frame = 3 -- 1365
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 1365
		scavClip = SCAV_WALK_CLIPS[beat4 + 1] -- 1367
		frame = beat4 % 2 -- 1368
	end -- 1368
	local scavBreath = (p.scavState == "stall" or p.scavState == "turn") and 1 + math.sin(self.animTime * 2.5) * 0.012 or 1 -- 1370
	self:drawGroundedShadow( -- 1373
		fgDraw, -- 1373
		assets, -- 1373
		"shadow_scav", -- 1373
		cx, -- 1373
		by, -- 1373
		by, -- 1373
		W * 0.96, -- 1373
		0, -- 1373
		3, -- 1373
		1, -- 1373
		false -- 1373
	) -- 1373
	if assets:tryPlacePath( -- 1373
		scavClip, -- 1374
		"actor_scav", -- 1374
		cx, -- 1374
		by, -- 1374
		H, -- 1374
		H, -- 1374
		{ -- 1374
			anchorX = 0.5, -- 1375
			anchorY = 0, -- 1376
			preserveAspect = true, -- 1377
			facing = f, -- 1378
			scaleYMul = scavBreath, -- 1379
			layer = 3 -- 1380
		} -- 1380
	) or assets:tryPlace( -- 1380
		"scavenger", -- 1381
		"actor_scav", -- 1381
		cx, -- 1381
		by, -- 1381
		W, -- 1381
		H, -- 1381
		{facing = f, frame = frame, layer = 3} -- 1381
	) then -- 1381
		local px = math.max(0.5, cam.viewH / 720) -- 1382
		local indY = by + H + 16 * px -- 1383
		if p.scavChase then -- 1383
			drawDiamond( -- 1385
				fgGlow, -- 1385
				cx, -- 1385
				indY, -- 1385
				8 * px, -- 1385
				11 * px, -- 1385
				toColor(PALETTE.crimson, 240), -- 1385
				1.4 * px, -- 1385
				toColor(PALETTE.crimsonCore) -- 1385
			) -- 1385
		elseif p.scavSee > 0 then -- 1385
			local frac = math.min(1, p.scavSee / 24) -- 1387
			fgGlow:drawArc( -- 1388
				Vec2(cx, indY), -- 1388
				10 * px, -- 1388
				90, -- 1388
				90 - 360 * frac, -- 1388
				2.2 * px, -- 1388
				toColor(PALETTE.crimson, 235) -- 1388
			) -- 1388
			fgGlow:drawDot( -- 1389
				Vec2(cx, indY), -- 1389
				2.8 * px, -- 1389
				toColor(PALETTE.amber) -- 1389
			) -- 1389
		elseif p.scavState == "turn" then -- 1389
			drawDiamond( -- 1391
				fgGlow, -- 1391
				cx, -- 1391
				indY, -- 1391
				5.5 * px, -- 1391
				7.5 * px, -- 1391
				toColor(PALETTE.amber, 220) -- 1391
			) -- 1391
		end -- 1391
		return -- 1393
	end -- 1393
	fgDraw:drawRect( -- 1395
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1395
		Color(56, 52, 46, 220) -- 1395
	) -- 1395
end -- 1332
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 1399
	local cx = cam:sx(p.dogX) -- 1406
	local by = cam:sy(0) -- 1407
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 1408
	local W = cam:len(34) -- 1409
	local H = cam:len(28) -- 1410
	local dogClip = DOG_WALK_CLIPS[1] -- 1412
	local frame = 0 -- 1413
	if p.dogState == "ear" then -- 1413
		dogClip = DOG_ALERT_CLIP -- 1415
		frame = 1 -- 1416
	elseif p.dogState == "sniff" then -- 1416
		dogClip = DOG_WALK_CLIPS[1] -- 1418
		frame = 3 -- 1419
	elseif p.dogState == "chase" then -- 1419
		local beat6 = math.floor(self.anim.dogCycle * 6) % 6 -- 1421
		dogClip = DOG_RUN_CLIPS[beat6 + 1] -- 1422
		frame = beat6 % 2 == 0 and 0 or 2 -- 1423
	elseif p.dogState == "patrol" or p.dogState == "back" then -- 1423
		local beat4 = math.floor(self.anim.dogCycle * 4) % 4 -- 1425
		dogClip = DOG_WALK_CLIPS[beat4 + 1] -- 1426
		frame = beat4 % 2 == 0 and 0 or 2 -- 1427
	end -- 1427
	local dogH = H * 1.12 -- 1429
	self:drawGroundedShadow( -- 1430
		fgDraw, -- 1430
		assets, -- 1430
		"shadow_dog", -- 1430
		cx, -- 1430
		by, -- 1430
		by, -- 1430
		W * 0.92, -- 1430
		0, -- 1430
		3, -- 1430
		1, -- 1430
		false -- 1430
	) -- 1430
	if assets:tryPlacePath( -- 1430
		dogClip, -- 1431
		"actor_dog", -- 1431
		cx, -- 1431
		by, -- 1431
		dogH, -- 1431
		dogH, -- 1431
		{ -- 1431
			anchorX = 0.5, -- 1432
			anchorY = 0, -- 1433
			preserveAspect = true, -- 1434
			facing = f, -- 1435
			layer = 3 -- 1436
		} -- 1436
	) or assets:tryPlace( -- 1436
		"dog", -- 1437
		"actor_dog", -- 1437
		cx, -- 1437
		by, -- 1437
		W, -- 1437
		H, -- 1437
		{facing = f, frame = frame, layer = 3} -- 1437
	) then -- 1437
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 1438
		if alert then -- 1438
			local px = math.max(0.5, cam.viewH / 720) -- 1440
			local hx = cx + f * W * 0.34 -- 1441
			local hy = by + H * 0.86 -- 1442
			local rBase = 10 + self.animTime * 40 % 22 -- 1443
			fgGlow:drawArc( -- 1444
				Vec2(hx, hy + 8 * px), -- 1444
				rBase * px, -- 1444
				35, -- 1444
				145, -- 1444
				1.6 * px, -- 1444
				toColor(PALETTE.crimson, 200 * (1 - rBase / 34)) -- 1444
			) -- 1444
		end -- 1444
		return -- 1446
	end -- 1446
	fgDraw:drawRect( -- 1448
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1448
		Color(38, 42, 48, 220) -- 1448
	) -- 1448
end -- 1399
return ____exports -- 1399