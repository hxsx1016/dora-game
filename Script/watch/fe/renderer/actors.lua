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
	self.previousHp = 3 -- 265
	self.previousAxle = 0 -- 266
	self.cartMoving = false -- 267
	self.previousBottle = false -- 268
	self.hitStartTick = 0 -- 270
	self.hitUntil = -1 -- 271
	self.throwStartTick = 0 -- 272
	self.throwUntil = -1 -- 273
	self.shotStartTick = 0 -- 274
	self.shotUntil = -1 -- 275
	self.muzzleWorldX = 0 -- 278
	self.muzzleWorldY = 0 -- 279
	self.muzzleValid = false -- 280
end -- 253
function ActorsRenderer.prototype.drainFootsteps(self) -- 282
	return self.anim:drainFootsteps() -- 283
end -- 282
function ActorsRenderer.prototype.previewShotMuzzle(self, p, trace) -- 287
	if p.childMode or trace == nil then -- 287
		return nil -- 289
	end -- 289
	local a = p.player -- 291
	local tdx = trace.x1 - trace.x0 -- 292
	local tdy = trace.y1 - trace.y0 -- 293
	local aimFace = tdx < 0 and -1 or 1 -- 294
	local rawDeg = math.atan( -- 295
		tdy, -- 295
		math.max( -- 295
			1, -- 295
			math.abs(tdx) -- 295
		) -- 295
	) * (180 / math.pi) -- 295
	local pitchDeg = math.max( -- 296
		-45, -- 296
		math.min(55, rawDeg) -- 296
	) -- 296
	local pitchRad = pitchDeg * (math.pi / 180) -- 297
	local shWorldX = a.x - aimFace * 1.2 -- 298
	local shWorldY = a.y + a.h * 0.672 -- 299
	local barrelLen = a.h * (117 / 198) -- 300
	local barrelUp = a.h * (12 / 198) -- 301
	local mx = shWorldX + aimFace * (math.cos(pitchRad) * barrelLen - math.sin(pitchRad) * barrelUp) -- 302
	local my = shWorldY + math.sin(pitchRad) * barrelLen + math.cos(pitchRad) * barrelUp -- 303
	self.muzzleWorldX = mx -- 304
	self.muzzleWorldY = my -- 305
	self.muzzleValid = true -- 306
	return {x = mx, y = my + a.depth * DEPTH_Y_SCALE} -- 307
end -- 287
function ActorsRenderer.prototype.reset(self, p) -- 310
	self.slideDust = {} -- 311
	self.dustCooldown = 0 -- 312
	self.slideDuration = 0 -- 313
	self.slideRemainder = 0 -- 314
	self.strideTick = p.ticks -- 315
	self.playerStride = strideAt(p.player) -- 316
	self.partnerStride = strideAt(p.partner) -- 317
	self.anim:reset(p) -- 318
	self.ribbons:reset() -- 319
	self.animTime = 0 -- 320
	self.lastRibbonDt = 0 -- 321
	self.previousHp = p.hp -- 322
	self.previousAxle = p.cartAxle -- 323
	self.cartMoving = false -- 324
	self.previousBottle = p.hasBottle -- 325
	self.previousTrace = p.trace -- 326
	self.hitStartTick = 0 -- 327
	self.hitUntil = -1 -- 328
	self.throwStartTick = 0 -- 329
	self.throwUntil = -1 -- 330
	self.shotStartTick = 0 -- 331
	self.shotUntil = -1 -- 332
	self.muzzleValid = false -- 333
end -- 310
function ActorsRenderer.prototype.update(self, dt, p, cam) -- 337
	self.lastRibbonDt = dt -- 338
	self.animTime = self.animTime + dt -- 339
	self.ribbons:advanceClock(dt) -- 340
	if p.hp < self.previousHp or p.gateNeedConfirm then -- 340
		self.hitStartTick = p.ticks -- 343
		self.hitUntil = p.ticks + 16 -- 344
		self.anim.player:triggerHit(p.player.facing) -- 345
		self.ribbons:impulseSoldier(-p.player.facing * 220, 140) -- 346
	end -- 346
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 346
		self.throwStartTick = p.ticks -- 349
		self.throwUntil = p.ticks + 16 -- 350
		self.ribbons:impulseChild(-p.player.facing * 120, 80) -- 351
	end -- 351
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 351
		self.shotStartTick = p.ticks -- 354
		self.shotUntil = p.ticks + 18 -- 355
		local tdx = p.trace.x1 - p.trace.x0 -- 356
		local tdy = p.trace.y1 - p.trace.y0 -- 357
		local shotDir = tdx < 0 and -1 or 1 -- 358
		local aimDeg = math.atan( -- 359
			tdy, -- 359
			math.max( -- 359
				1, -- 359
				math.abs(tdx) -- 359
			) -- 359
		) * (180 / math.pi) -- 359
		self.anim.player:triggerShot(aimDeg, shotDir) -- 360
		self.ribbons:impulseSoldier(-shotDir * 165, 65) -- 361
	end -- 361
	if not p.childMode and self.anim.player.aimHoldTimer > 0 and cam ~= nil and dt > 0 then -- 361
		local aimW = cam:screenToWorld(p.aimX, p.aimY) -- 365
		local shX = p.player.x -- 366
		local shY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.72 -- 367
		local adx = aimW.x - shX -- 368
		local ady = aimW.y - shY -- 369
		if math.abs(adx) > 4 or math.abs(ady) > 4 then -- 369
			local af = adx < 0 and -1 or 1 -- 371
			local deg = math.atan( -- 372
				ady, -- 372
				math.max( -- 372
					8, -- 372
					math.abs(adx) -- 372
				) -- 372
			) * (180 / math.pi) -- 372
			self.anim.player:trackAimAngle(deg, af, dt) -- 373
		end -- 373
	end -- 373
	self.cartMoving = math.abs(p.cartAxle - self.previousAxle) > 0.01 -- 377
	self.previousAxle = p.cartAxle -- 378
	self.previousHp = p.hp -- 379
	self.previousBottle = p.hasBottle -- 380
	self.previousTrace = p.trace -- 381
	local ____opt_0 = self.playerStride -- 381
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 381
		self.playerStride = strideAt(p.player) -- 383
	end -- 383
	local ____opt_2 = self.partnerStride -- 383
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 383
		self.partnerStride = strideAt(p.partner) -- 386
	end -- 386
	local steps = math.max(0, p.ticks - self.strideTick) -- 388
	advanceStride(self.playerStride, steps, dt) -- 389
	advanceStride(self.partnerStride, steps, dt) -- 390
	self.strideTick = p.ticks -- 391
	self:updateSlide(dt, steps, p, self.playerStride.speed) -- 392
	local wasGrounded = self.anim.player.wasOnGround -- 394
	self.anim.player:update( -- 395
		dt, -- 396
		p.player, -- 397
		self.playerStride.cycle, -- 398
		self.playerStride.speed, -- 399
		self.playerStride.effort, -- 400
		p.player.covered or p.coverHug, -- 401
		self.anim.footstepCues -- 402
	) -- 402
	if wasGrounded and not p.player.onGround and p.player.vy > 40 then -- 402
		if p.childMode then -- 402
			self.ribbons:impulseChild(-p.player.facing * 70, -140) -- 405
		else -- 405
			self.ribbons:impulseSoldier(-p.player.facing * 80, -150) -- 406
		end -- 406
	elseif not wasGrounded and p.player.onGround then -- 406
		if p.childMode then -- 406
			self.ribbons:impulseChild(-p.player.facing * 90, 120) -- 408
		else -- 408
			self.ribbons:impulseSoldier(-p.player.facing * 110, 135) -- 409
		end -- 409
	end -- 409
	self.anim.partner:update( -- 412
		dt, -- 413
		p.partner, -- 414
		self.partnerStride.cycle, -- 415
		self.partnerStride.speed, -- 416
		self.partnerStride.effort, -- 417
		p.partner.covered, -- 418
		self.anim.footstepCues -- 419
	) -- 419
	self.anim:updateEnemiesAndNpcs(dt, p) -- 421
end -- 337
function ActorsRenderer.prototype.slidePhase(self, a) -- 424
	local remaining = math.max(0, a.rollT - self.slideRemainder) -- 425
	return self.slideDuration > 0 and 1 - remaining / self.slideDuration or 0 -- 426
end -- 424
function ActorsRenderer.prototype.updateSlide(self, dt, steps, p, speed) -- 429
	local a = p.player -- 430
	local slidingActive = not p.childMode and a.rollT > 0 -- 431
	local progress = 0 -- 432
	if slidingActive then -- 432
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 434
			0, -- 435
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 435
		) -- 435
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 436
		progress = self:slidePhase(a) -- 437
		self.dustCooldown = self.dustCooldown - dt -- 438
		if a.onGround and speed > 8 and progress >= 0.14 and progress < 0.78 and self.dustCooldown <= 0 then -- 438
			local ____self_slideDust_4 = self.slideDust -- 438
			____self_slideDust_4[#____self_slideDust_4 + 1] = { -- 440
				x = a.x + a.facing * a.h * 0.34, -- 441
				y = a.y, -- 442
				depth = a.depth, -- 443
				facing = a.facing, -- 444
				life = DUST_LIFE -- 445
			} -- 445
			self.dustCooldown = 0.036 -- 447
		end -- 447
	else -- 447
		self.slideDuration = 0 -- 450
		self.slideRemainder = 0 -- 451
		self.dustCooldown = 0 -- 452
	end -- 452
	self.anim:updateSlideGhosts(dt, a, slidingActive, progress) -- 454
	local write = 0 -- 455
	for ____, dust in ipairs(self.slideDust) do -- 456
		dust.life = dust.life - dt -- 457
		if dust.life > 0 then -- 457
			self.slideDust[write + 1] = dust -- 459
			write = write + 1 -- 460
		end -- 460
	end -- 460
	__TS__ArraySetLength(self.slideDust, write) -- 460
end -- 429
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 466
	self.muzzleValid = false -- 474
	self:drawSlideDust(fgGlow, assets, p, cam) -- 475
	self:drawSlideAfterimages(fgGlow, assets, p, cam) -- 476
	local i = 0 -- 478
	do -- 478
		i = 0 -- 479
		while i < #p.enemies do -- 479
			self:drawEnemy( -- 480
				fgDraw, -- 480
				fgGlow, -- 480
				assets, -- 480
				p.enemies[i + 1], -- 480
				i, -- 480
				p, -- 480
				cam -- 480
			) -- 480
			i = i + 1 -- 479
		end -- 479
	end -- 479
	if p.room.key == "village" and p.room.scavenger ~= nil then -- 479
		self:drawScavenger( -- 484
			fgDraw, -- 484
			fgGlow, -- 484
			assets, -- 484
			p, -- 484
			cam -- 484
		) -- 484
	end -- 484
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 484
		self:drawDog( -- 488
			fgDraw, -- 488
			fgGlow, -- 488
			assets, -- 488
			p, -- 488
			cam -- 488
		) -- 488
	end -- 488
	if p.partner.alive and not (pose and pose.partner) then -- 488
		local partnerIsChild = p.partner.w <= 28 -- 492
		if partnerIsChild then -- 492
			self:drawXiaoman( -- 494
				fgDraw, -- 494
				fgGlow, -- 494
				assets, -- 494
				p.partner, -- 494
				p, -- 494
				cam, -- 494
				false -- 494
			) -- 494
		else -- 494
			self:drawZhouShu( -- 496
				fgDraw, -- 496
				fgGlow, -- 496
				assets, -- 496
				p.partner, -- 496
				p, -- 496
				cam, -- 496
				false -- 496
			) -- 496
		end -- 496
	end -- 496
	if p.player.alive then -- 496
		if p.childMode then -- 496
			self:drawXiaoman( -- 502
				fgDraw, -- 502
				fgGlow, -- 502
				assets, -- 502
				p.player, -- 502
				p, -- 502
				cam, -- 502
				true -- 502
			) -- 502
		else -- 502
			self:drawZhouShu( -- 504
				fgDraw, -- 504
				fgGlow, -- 504
				assets, -- 504
				p.player, -- 504
				p, -- 504
				cam, -- 504
				true, -- 504
				pose and pose.player -- 504
			) -- 504
		end -- 504
	end -- 504
end -- 466
function ActorsRenderer.prototype.drawSlideAfterimages(self, fgGlow, assets, p, cam) -- 510
	local ghosts = self.anim.slideGhosts -- 511
	if #ghosts == 0 then -- 511
		return -- 513
	end -- 513
	local depthEnabled = p.room.depth ~= nil -- 515
	local a = p.player -- 516
	do -- 516
		local i = 0 -- 517
		while i < #ghosts do -- 517
			local g = ghosts[i + 1] -- 518
			local k = g.life / g.maxLife -- 519
			local dScale = cam:depthScale(g.depth, depthEnabled) -- 520
			local gx = cam:sx(g.x) -- 521
			local gy = cam:sy(g.y, g.depth) -- 522
			local W = cam:len(a.w) * dScale -- 523
			local H = cam:len(a.h) * dScale -- 524
			local layer = depthEnabled and depthOrder(g.depth, 3) or 3 -- 525
			assets:tryPlaceSlide( -- 526
				"actor_soldier_ghost_" .. tostring(i), -- 526
				gx, -- 526
				gy, -- 526
				W, -- 526
				H, -- 526
				g.progress, -- 526
				{ -- 526
					facing = g.facing, -- 527
					layer = layer, -- 528
					color = Color(138, 174, 212, 255), -- 529
					opacity = k * 0.36 -- 530
				} -- 530
			) -- 530
			if k > 0.45 then -- 530
				local sx = gx - g.facing * cam:len(10) * dScale -- 534
				local sy = gy + cam:len(5 + i % 2 * 8) * dScale -- 535
				fgGlow:drawSegment( -- 536
					Vec2(sx, sy), -- 537
					Vec2( -- 538
						sx - g.facing * cam:len(22 * k) * dScale, -- 538
						sy + cam:len(1.5) -- 538
					), -- 538
					1.2, -- 539
					Color( -- 540
						186, -- 540
						206, -- 540
						224, -- 540
						math.floor(92 * k + 0.5) -- 540
					) -- 540
				) -- 540
			end -- 540
			i = i + 1 -- 517
		end -- 517
	end -- 517
end -- 510
function ActorsRenderer.prototype.drawSlideDust(self, draw, assets, p, cam) -- 546
	local depthEnabled = p.room.depth ~= nil -- 547
	do -- 547
		local i = 0 -- 548
		while i < #self.slideDust do -- 548
			local dust = self.slideDust[i + 1] -- 549
			local alpha = dust.life / DUST_LIFE -- 550
			local spread = 1 - alpha -- 551
			local dScale = cam:depthScale(dust.depth, depthEnabled) -- 552
			local x = cam:sx(dust.x - dust.facing * spread * 17) -- 553
			local y = cam:sy(dust.y + 1.5 + spread * 2, dust.depth) -- 554
			local dustSz = cam:len(14 + spread * 16) * dScale -- 555
			local clip = SLIDE_DUST_CLIPS[(spread < 0.45 and 0 or 1) + 1] -- 556
			if not assets:tryPlacePath( -- 556
				clip, -- 557
				"slide_dust_" .. tostring(i), -- 557
				x, -- 557
				y, -- 557
				dustSz * 1.25, -- 557
				dustSz, -- 557
				{ -- 557
					anchorX = 0.5, -- 558
					anchorY = 0, -- 559
					preserveAspect = true, -- 560
					facing = dust.facing, -- 561
					opacity = alpha * 0.85, -- 562
					layer = depthEnabled and depthOrder(dust.depth, 5) or 6 -- 563
				} -- 563
			) then -- 563
				draw:drawEllipse( -- 565
					Vec2(x, y), -- 565
					cam:len(5 + spread * 7), -- 565
					cam:len(1.5 + spread * 2), -- 565
					Color(166, 147, 124, 170 * alpha) -- 566
				) -- 566
			end -- 566
			if spread < 0.45 then -- 566
				draw:drawDot( -- 570
					Vec2( -- 571
						x - dust.facing * cam:len(4 * spread), -- 571
						y + cam:len(2 + spread * 5) -- 571
					), -- 571
					1.3, -- 572
					Color( -- 573
						238, -- 573
						186, -- 573
						112, -- 573
						math.floor(148 * alpha + 0.5) -- 573
					) -- 573
				) -- 573
			end -- 573
			i = i + 1 -- 548
		end -- 548
	end -- 548
end -- 546
function ActorsRenderer.prototype.supportGroundY(self, p, a) -- 580
	local half = a.w * 0.5 -- 581
	local g = 0 -- 582
	local i = 0 -- 583
	do -- 583
		i = 0 -- 584
		while i < #p.room.floors do -- 584
			local f = p.room.floors[i + 1] -- 585
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g then -- 585
				g = f.y -- 587
			end -- 587
			i = i + 1 -- 584
		end -- 584
	end -- 584
	do -- 584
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
end -- 580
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
	local H = cam:len(a.h) * dScale -- 659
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
	local height = H -- 690
	local frame = 0 -- 691
	local facing = f -- 692
	local extraScaleY = 1 -- 693
	local crouchRibbonMul = 1 -- 694
	local step = math.floor(self.animTime * 10) -- 695
	local ____isControlled_9 -- 696
	if isControlled then -- 696
		____isControlled_9 = self.playerStride -- 696
	else -- 696
		____isControlled_9 = self.partnerStride -- 696
	end -- 696
	local gait = ____isControlled_9 -- 696
	local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 698
	local canAimDecouple = isControlled and not peacefulRoom and p.ticks >= self.hitUntil and a.rollT <= 0 and not p.gripping and not (a.covered or p.coverHug) and p.escort.state ~= "calming" and p.phase ~= "prologue-give" and p.phase ~= "gate-send" and a.onGround and (p.ticks < self.shotUntil or motion.aimHoldTimer > 0.02) -- 699
	if canAimDecouple then -- 699
		local aimFace = motion.aimFacing -- 713
		local runningNow = (gait and gait.speed or 0) > 10 -- 714
		local rawCycle = gait ~= nil and gait.cycle or 0 -- 715
		local effCycle = motion.backpedaling and 1 - rawCycle % 1 or rawCycle % 1 -- 716
		local lowerIdx = math.floor(effCycle * 8) % 8 -- 717
		local bodyClip = runningNow and ZS_AIM_LOWER_CLIPS[lowerIdx + 1] or ZS_AIM_STAND_BODY -- 718
		local bodyPlacedOk = assets:tryPlacePath( -- 720
			bodyClip, -- 720
			"actor_soldier", -- 720
			drawX, -- 720
			by, -- 720
			H, -- 720
			H, -- 720
			{ -- 720
				anchorX = 0.5, -- 721
				anchorY = 0, -- 722
				preserveAspect = true, -- 723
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
		local shWorldX = a.x - aimFace * 1.2 - aimFace * math.cos(pitchRad) * kickWorld -- 743
		local shWorldY = a.y + a.h * 0.672 - math.sin(pitchRad) * kickWorld -- 744
		local shScreenX = cam:sx(shWorldX) + juice.offsetX * dScale -- 745
		local shScreenY = cam:sy(shWorldY, a.depth) -- 746
		local armsTargetH = H * (76 / 198) -- 747
		local armsTargetW = armsTargetH * (172 / 76) -- 748
		local spriteAngle = aimFace > 0 and -pitchDeg or pitchDeg -- 750
		assets:tryPlacePath( -- 752
			armsClip, -- 752
			"actor_soldier_arms", -- 752
			shScreenX, -- 752
			shScreenY, -- 752
			armsTargetW, -- 752
			armsTargetH, -- 752
			{ -- 752
				anchorX = 0.221, -- 753
				anchorY = 0.447, -- 754
				preserveAspect = true, -- 755
				facing = aimFace, -- 756
				angle = spriteAngle, -- 757
				scaleXMul = juice.scaleXMul, -- 758
				scaleYMul = juice.scaleYMul, -- 759
				color = hitTint, -- 760
				layer = actorLayer + 1 -- 761
			} -- 761
		) -- 761
		local barrelLen = a.h * (117 / 198) -- 765
		local barrelUp = a.h * (12 / 198) -- 766
		self.muzzleWorldX = shWorldX + aimFace * (math.cos(pitchRad) * barrelLen - math.sin(pitchRad) * barrelUp) -- 767
		self.muzzleWorldY = shWorldY + math.sin(pitchRad) * barrelLen + math.cos(pitchRad) * barrelUp -- 768
		self.muzzleValid = true -- 769
		if bodyPlacedOk then -- 769
			self.ribbons:updateAndDrawSoldier( -- 772
				fgDraw, -- 773
				cam, -- 773
				self.lastRibbonDt, -- 773
				a.x, -- 773
				a.y, -- 773
				a.h, -- 773
				a.depth, -- 773
				aimFace, -- 773
				dScale, -- 773
				shadeMul, -- 773
				1 -- 773
			) -- 773
			if juice.hitFlash > 0.35 then -- 773
				fillRadialGlow( -- 776
					fgGlow, -- 776
					drawX, -- 776
					by + H * 0.56, -- 776
					H * 0.38, -- 776
					H * 0.44, -- 776
					Color( -- 777
						255, -- 777
						232, -- 777
						208, -- 777
						math.floor(86 * juice.hitFlash + 0.5) -- 777
					), -- 777
					Color(214, 72, 56, 0), -- 777
					12 -- 777
				) -- 777
			end -- 777
			return -- 779
		end -- 779
	end -- 779
	if isControlled and p.ticks < self.hitUntil then -- 779
		slot = "soldier_hit" -- 784
		local elapsed = math.max(0, p.ticks - self.hitStartTick) -- 785
		animClip = ZS_HIT_CLIPS[(elapsed < 7 and 0 or 1) + 1] -- 786
	elseif a.rollT > 0 then -- 786
		slot = "soldier_slide" -- 788
		local progress = self:slidePhase(a) -- 789
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 790
		crouchRibbonMul = progress > 0.12 and progress < 0.82 and 0.58 or 0.82 -- 791
	elseif p.phase == "prologue-give" then -- 791
		slot = "soldier_offer" -- 793
		height = height * 0.75 -- 794
		crouchRibbonMul = 0.75 -- 795
		facing = p.partner.x >= a.x and 1 or -1 -- 796
	elseif isControlled and p.gripping then -- 796
		slot = "soldier_push" -- 798
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 799
		local pushIdx = self.cartMoving and math.floor(motion.pushCycle * 4) % 4 or 0 -- 800
		animClip = ZS_PUSH_CLIPS[pushIdx + 1] -- 801
		frame = self.cartMoving and step or 0 -- 802
		height = height * 0.91 -- 803
		crouchRibbonMul = 0.88 -- 804
	elseif isControlled and p.escort.state == "calming" then -- 804
		slot = "soldier_knock" -- 806
		local calm = p.escort.calmTick -- 807
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 808
		height = height * 0.76 -- 809
		crouchRibbonMul = 0.72 -- 810
	else -- 810
		local ____temp_14 = p.phase == "gate-send" -- 811
		if ____temp_14 then -- 811
			local ____opt_12 = p.room.story -- 811
			____temp_14 = (____opt_12 and ____opt_12.gate) ~= nil -- 811
		end -- 811
		if ____temp_14 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 811
			slot = "soldier_hold" -- 813
		elseif isControlled and p.ticks < self.shotUntil then -- 813
			local running = speed > 8 -- 815
			slot = running and "soldier_fire_move" or "soldier_fire" -- 816
			frame = running and step or 0 -- 817
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 818
			if not running then -- 818
				local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 820
				local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 11 and 2 or 3)) -- 821
				animClip = ZS_FIRE_CLIPS[fIdx + 1] -- 822
			end -- 822
		elseif a.covered or isControlled and p.coverHug then -- 822
			slot = "soldier_cover" -- 825
			animClip = ZS_COVER_CLIPS[math.floor(motion.coverTime * 2.2) % 2 + 1] -- 826
			extraScaleY = 1 + math.sin(motion.coverTime * 3.1) * 0.012 -- 827
			height = height * 0.77 -- 828
			crouchRibbonMul = 0.74 -- 829
		elseif not a.onGround then -- 829
			local jIdx = a.vy > 80 and 0 or (a.vy > -65 and 1 or 2) -- 831
			animClip = ZS_JUMP_CLIPS[jIdx + 1] -- 832
		elseif motion.landTimer > 0.03 then -- 832
			animClip = motion.landMoving and ZS_LAND_RUN_CLIP or ZS_JUMP_CLIPS[4] -- 834
			crouchRibbonMul = 0.88 -- 835
		elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 835
			animClip = ZS_TURN_CLIPS[(motion.turnSkidTimer > 0.055 and 0 or 1) + 1] -- 837
		elseif (gait and gait.speed or 0) > 8 then -- 837
			slot = "soldier_run" -- 839
			frame = step -- 840
		elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 840
			local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 842
			if beat >= 0 then -- 842
				animClip = ZS_IDLE_CLIPS[beat + 1] -- 844
			end -- 844
			extraScaleY = 1 + math.sin(motion.idleTime * 2.4) * 0.008 -- 846
		end -- 846
	end -- 846
	local slideProg = a.rollT > 0 and self:slidePhase(a) or 0 -- 849
	local slideSquashX = a.rollT > 0 and slideProg < 0.2 and 1.07 or 1 -- 850
	local slideSquashY = a.rollT > 0 and slideProg < 0.2 and 0.93 or 1 -- 851
	local pose = { -- 853
		facing = facing, -- 854
		frame = frame, -- 855
		layer = actorLayer, -- 856
		angle = juice.angleOffset, -- 857
		scaleXMul = juice.scaleXMul * slideSquashX, -- 858
		scaleYMul = juice.scaleYMul * extraScaleY * slideSquashY, -- 859
		color = hitTint -- 860
	} -- 860
	local sliding = slot == "soldier_slide" and assets:tryPlaceSlide( -- 862
		"actor_soldier", -- 863
		drawX, -- 863
		by, -- 863
		W, -- 863
		height, -- 863
		slideProg, -- 863
		pose -- 863
	) -- 863
	local running = animClip == "" and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 864
		"soldier", -- 866
		"actor_soldier", -- 866
		drawX, -- 866
		by, -- 866
		W, -- 866
		height, -- 866
		gait.cycle, -- 866
		pose, -- 866
		gait.effort -- 866
	) -- 866
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 867
		animClip, -- 867
		"actor_soldier", -- 867
		drawX, -- 867
		by, -- 867
		H, -- 867
		H, -- 867
		{ -- 867
			anchorX = 0.5, -- 868
			anchorY = 0, -- 869
			preserveAspect = true, -- 870
			facing = facing, -- 871
			angle = juice.angleOffset, -- 872
			scaleXMul = juice.scaleXMul, -- 873
			scaleYMul = juice.scaleYMul * extraScaleY, -- 874
			color = hitTint, -- 875
			layer = actorLayer -- 876
		} -- 876
	) -- 876
	if sliding or running or placedAnim or assets:tryPlace( -- 876
		slot, -- 878
		"actor_soldier", -- 878
		drawX, -- 878
		by, -- 878
		W, -- 878
		height, -- 878
		pose -- 878
	) then -- 878
		local ribbonOpacity = (a.rollT > 0 or slot == "soldier_hit" or slot == "soldier_offer" or slot == "soldier_knock") and 0 or 1 -- 880
		self.ribbons:updateAndDrawSoldier( -- 882
			fgDraw, -- 883
			cam, -- 883
			self.lastRibbonDt, -- 883
			a.x, -- 883
			a.y, -- 883
			a.h, -- 883
			a.depth, -- 883
			facing, -- 883
			dScale, -- 883
			shadeMul, -- 883
			crouchRibbonMul, -- 883
			ribbonOpacity -- 883
		) -- 883
		if juice.hitFlash > 0.35 then -- 883
			fillRadialGlow( -- 886
				fgGlow, -- 886
				drawX, -- 886
				by + H * 0.56, -- 886
				H * 0.38, -- 886
				H * 0.44, -- 886
				Color( -- 887
					255, -- 887
					232, -- 887
					208, -- 887
					math.floor(86 * juice.hitFlash + 0.5) -- 887
				), -- 887
				Color(214, 72, 56, 0), -- 887
				12 -- 887
			) -- 887
		end -- 887
		return -- 889
	end -- 889
	fgDraw:drawRect( -- 891
		Rect(cx - W * 0.4, by, W * 0.8, height), -- 891
		Color(32, 46, 66, 220) -- 891
	) -- 891
end -- 642
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 895
	local cx = cam:sx(a.x) -- 904
	local by = cam:sy(a.y, a.depth) -- 905
	local depthEnabled = p.room.depth ~= nil -- 906
	local groundY = not a.onGround and self:supportGroundY(p, a) or a.y -- 907
	local shadowY = not a.onGround and cam:sy(groundY, a.depth) or by -- 908
	local airH = math.max(0, a.y - groundY) -- 909
	local dScale = cam:depthScale(a.depth, depthEnabled) -- 910
	local H = cam:len(a.h) * dScale -- 911
	local W = cam:len(a.w) * dScale -- 912
	local f = a.facing -- 913
	local speed = math.max( -- 914
		math.abs(a.vx), -- 914
		math.abs(a.depthSpeed) -- 914
	) -- 914
	local ____isControlled_21 -- 915
	if isControlled then -- 915
		____isControlled_21 = self.playerStride -- 915
	else -- 915
		____isControlled_21 = self.partnerStride -- 915
	end -- 915
	local gait = ____isControlled_21 -- 915
	local motion = isControlled and self.anim.player or self.anim.partner -- 916
	local juice = motion:sampleJuice(cam.ppu) -- 917
	local actorLayer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 918
	local afraid = not isControlled and p.escort.fear > 0 -- 920
	local slot = "child_idle" -- 921
	local animClip = "" -- 922
	local height = H -- 923
	local frame = 0 -- 924
	local extraScaleY = 1 -- 925
	local shiverX = 0 -- 926
	local step = math.floor(self.animTime * 10) -- 927
	local nearCover = __TS__ArraySome( -- 928
		p.room.solids, -- 928
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 928
			math.abs(a.x - solid.x), -- 931
			math.abs(a.x - solid.x - solid.w) -- 931
		) <= 30 end -- 931
	) -- 931
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 931
		slot = "child_knock" -- 934
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 934
		slot = "child_offer" -- 937
	elseif isControlled and p.ticks < self.throwUntil then -- 937
		slot = "child_throw" -- 939
		if p.ticks - self.throwStartTick < 7 then -- 939
			animClip = XM_THROW_REL_CLIP -- 941
		end -- 941
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 941
		slot = "child_aim" -- 944
	elseif isControlled and p.gripping then -- 944
		slot = "child_pull" -- 946
		if self.cartMoving then -- 946
			local pBeat = math.floor(motion.pushCycle * 4) % 4 -- 948
			if pBeat == 1 or pBeat == 3 then -- 948
				animClip = XM_PULL_MID_CLIP -- 950
			else -- 950
				frame = pBeat == 2 and 1 or 0 -- 952
			end -- 952
		end -- 952
	elseif afraid and p.escort.state == "frozen" then -- 952
		slot = "child_fear" -- 956
		height = height * 0.74 -- 957
		shiverX = math.sin(self.animTime * 42) * 1.4 -- 958
		if math.floor(self.animTime * 7) % 2 == 1 then -- 958
			animClip = XM_FEAR_B_CLIP -- 960
		end -- 960
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 960
		slot = "child_peek" -- 964
		height = height * 0.83 -- 965
		if math.floor(self.animTime * 2.2) % 2 == 1 then -- 965
			animClip = XM_PEEK_B_CLIP -- 967
		end -- 967
	elseif a.crouch then -- 967
		slot = "child_crouch" -- 970
		local crawlIdx = speed > 6 and math.floor(motion.crouchCycle * 6) % 6 or 0 -- 971
		animClip = XM_CRAWL_CLIPS[crawlIdx + 1] -- 972
		frame = speed > 8 and step or 0 -- 973
	elseif not a.onGround then -- 973
		local jIdx = a.vy > 75 and 0 or (a.vy > -60 and 1 or 2) -- 975
		animClip = XM_JUMP_CLIPS[jIdx + 1] -- 976
	elseif motion.landTimer > 0.03 then -- 976
		animClip = motion.landMoving and XM_LAND_RUN_CLIP or XM_JUMP_CLIPS[4] -- 978
	elseif motion.turnSkidTimer > 0.02 and (gait and gait.speed or 0) > 12 then -- 978
		animClip = XM_TURN_CLIP -- 980
	elseif (gait and gait.speed or 0) > 8 then -- 980
		slot = "child_run" -- 982
		frame = step -- 983
	elseif motion.idleTime >= 0.14 and (gait and gait.effort or 0) <= 0.001 then -- 983
		local beat = IDLE_PING_PONG[math.floor((motion.idleTime - 0.14) * 3.2) % #IDLE_PING_PONG + 1] -- 985
		if beat >= 0 then -- 985
			animClip = XM_IDLE_CLIPS[beat + 1] -- 987
		end -- 987
		extraScaleY = 1 + math.sin(motion.idleTime * 2.8) * 0.01 -- 989
	end -- 989
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 992
	local drawX = cx + (juice.offsetX + shiverX) * dScale -- 993
	local dShade = cam:depthShade(a.depth, depthEnabled) -- 994
	local shadeMul = depthEnabled and a.depth > 6 and math.min(1, dShade + 0.06) or 1 -- 995
	local tone = math.floor(255 * shadeMul + 0.5) -- 996
	local depthTint = depthEnabled and a.depth > 6 and Color( -- 997
		tone, -- 997
		tone, -- 997
		math.min(255, tone + 6), -- 997
		255 -- 997
	) or nil -- 997
	local pose = { -- 998
		facing = facing, -- 999
		frame = frame, -- 1000
		layer = actorLayer, -- 1001
		angle = juice.angleOffset, -- 1002
		scaleXMul = juice.scaleXMul, -- 1003
		scaleYMul = juice.scaleYMul * extraScaleY, -- 1004
		color = depthTint -- 1005
	} -- 1005
	self:drawGroundedShadow( -- 1007
		fgDraw, -- 1007
		assets, -- 1007
		"shadow_child", -- 1007
		cx, -- 1007
		by, -- 1007
		shadowY, -- 1007
		W, -- 1007
		airH, -- 1007
		actorLayer, -- 1007
		dScale, -- 1007
		isControlled -- 1007
	) -- 1007
	local running = animClip == "" and (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 1008
		"child", -- 1010
		"actor_child", -- 1010
		drawX, -- 1010
		by, -- 1010
		W, -- 1010
		height, -- 1010
		gait.cycle, -- 1010
		pose, -- 1010
		gait.effort -- 1010
	) -- 1010
	local placedAnim = animClip ~= "" and assets:tryPlacePath( -- 1011
		animClip, -- 1011
		"actor_child", -- 1011
		drawX, -- 1011
		by, -- 1011
		H, -- 1011
		H, -- 1011
		{ -- 1011
			anchorX = 0.5, -- 1012
			anchorY = 0, -- 1013
			preserveAspect = true, -- 1014
			facing = facing, -- 1015
			angle = juice.angleOffset, -- 1016
			scaleXMul = juice.scaleXMul, -- 1017
			scaleYMul = juice.scaleYMul * extraScaleY, -- 1018
			color = depthTint, -- 1019
			layer = actorLayer -- 1020
		} -- 1020
	) -- 1020
	if running or placedAnim or assets:tryPlace( -- 1020
		slot, -- 1022
		"actor_child", -- 1022
		drawX, -- 1022
		by, -- 1022
		W, -- 1022
		height, -- 1022
		pose -- 1022
	) then -- 1022
		self.ribbons:updateAndDrawChild( -- 1023
			fgDraw, -- 1024
			cam, -- 1024
			self.lastRibbonDt, -- 1024
			a.x, -- 1024
			a.y, -- 1024
			a.h, -- 1024
			a.depth, -- 1024
			facing, -- 1024
			dScale, -- 1024
			shadeMul, -- 1024
			a.crouch -- 1024
		) -- 1024
		if afraid then -- 1024
			self:drawFear(fgGlow, p, cx, by + H + 14) -- 1027
		end -- 1027
		return -- 1029
	end -- 1029
	fgDraw:drawRect( -- 1031
		Rect(cx - W * 0.4, by, W * 0.8, height), -- 1031
		Color(168, 126, 72, 220) -- 1031
	) -- 1031
	if afraid then -- 1031
		self:drawFear(fgGlow, p, cx, by + H + 16) -- 1033
	end -- 1033
end -- 895
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y) -- 1037
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 1038
	do -- 1038
		local i = 0 -- 1039
		while i < FEAR_MAX do -- 1039
			local lit = i < p.escort.fear -- 1040
			drawDiamond( -- 1041
				fgGlow, -- 1041
				x + (i - 1) * 13, -- 1041
				y, -- 1041
				4, -- 1041
				5, -- 1041
				toColor(lit and tint or PALETTE.steelDark, 215), -- 1042
				1, -- 1042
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
	if e.warnT > 0 and e.warnT <= 10 then -- 1052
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
	if e.kind == "target" then -- 1089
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
	if e.alive then -- 1108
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
	) or Color( -- 1137
		baseTone, -- 1138
		baseTone, -- 1138
		math.min(255, baseTone + (depthEnabled and depth > 6 and 8 or 0)), -- 1138
		255 -- 1138
	)) -- 1138
	local drawHeight = H * 1.01 -- 1139
	local cleaving = false -- 1140
	local cleaveFrac = 0 -- 1141
	local function pickDeathClip(hitClip, fallClips) -- 1144
		if dtDeath < 0.085 then -- 1144
			return hitClip -- 1145
		end -- 1145
		if dtDeath < 0.185 then -- 1145
			return fallClips[1] -- 1146
		end -- 1146
		if dtDeath < 0.295 then -- 1146
			return fallClips[2] -- 1147
		end -- 1147
		return EN_GUN_DOWN_CLIP -- 1148
	end -- 1144
	if e.kind == "shield" and ((e.shieldHp or 0) > 0 or not e.alive or e.hitT > 0) then -- 1144
		if not e.alive then -- 1144
			enemyClip = pickDeathClip(EN_SHD_HIT_CLIP, EN_SHD_FALL_CLIPS) -- 1153
		elseif e.hitT > 0 then -- 1153
			enemyClip = EN_SHD_HIT_CLIP -- 1155
		elseif e.warnT > 0 then -- 1155
			enemyClip = e.warnT > 14 and EN_SHD_BASH_ANTIC_CLIP or EN_SHD_BASH_CLIP -- 1157
		elseif moving then -- 1157
			enemyClip = EN_SHD_WALK_CLIPS[walkStep4 + 1] -- 1159
		else -- 1159
			enemyClip = EN_SHD_IDLE_CLIP -- 1161
		end -- 1161
		if e.alive and (e.shieldHp or 2) <= 1 and hitFlash <= 0.12 then -- 1161
			enemyTint = Color( -- 1164
				math.floor(238 * shadeMul + 0.5), -- 1164
				math.floor(198 * shadeMul + 0.5), -- 1164
				math.floor(174 * shadeMul + 0.5), -- 1164
				255 -- 1164
			) -- 1164
		end -- 1164
	elseif e.kind == "breaker" then -- 1164
		drawHeight = H * 1.03 -- 1167
		if not e.alive then -- 1167
			enemyClip = pickDeathClip(EN_BRK_HIT_CLIP, EN_BRK_FALL_CLIPS) -- 1169
		elseif e.hitT > 0 then -- 1169
			enemyClip = EN_BRK_HIT_CLIP -- 1171
		elseif (e.swingT or 0) > 0 then -- 1171
			local st = es and es.swingTime or 0 -- 1173
			if st < 0.09 then -- 1173
				enemyClip = EN_BRK_WINDUP_CLIP -- 1175
			elseif st < 0.17 then -- 1175
				enemyClip = EN_BRK_WINDUP_PEAK_CLIP -- 1177
			elseif st < 0.28 then -- 1177
				cleaving = true -- 1179
				cleaveFrac = math.min(1, (st - 0.17) / 0.11) -- 1180
				enemyClip = EN_BRK_CLEAVE_CLIP -- 1181
			else -- 1181
				enemyClip = EN_BRK_RECOVER_CLIP -- 1183
			end -- 1183
		elseif e.warnT > 0 then -- 1183
			enemyClip = e.warnT <= 12 and EN_BRK_WINDUP_PEAK_CLIP or EN_BRK_WINDUP_CLIP -- 1186
		elseif moving then -- 1186
			enemyClip = EN_BRK_WALK_CLIPS[walkStep4 + 1] -- 1188
		else -- 1188
			enemyClip = EN_BRK_WALK_CLIPS[1] -- 1190
		end -- 1190
	elseif e.kind == "leader" then -- 1190
		drawHeight = H * 1.04 -- 1193
		if not e.alive then -- 1193
			enemyClip = pickDeathClip(EN_LDR_HIT_CLIP, EN_LDR_FALL_CLIPS) -- 1195
		elseif e.hitT > 0 then -- 1195
			enemyClip = EN_LDR_HIT_CLIP -- 1197
		elseif e.warnT > 0 then -- 1197
			enemyClip = e.warnT <= 6 and EN_LDR_FIRE_CLIP or EN_LDR_AIM_CLIP -- 1199
		elseif moving then -- 1199
			enemyClip = EN_LDR_WALK_CLIPS[walkStep4 + 1] -- 1201
		else -- 1201
			enemyClip = EN_LDR_IDLE_CLIP -- 1203
		end -- 1203
	else -- 1203
		if not e.alive then -- 1203
			enemyClip = pickDeathClip(EN_GUN_HIT_CLIP, EN_GUN_FALL_CLIPS) -- 1207
		elseif e.hitT > 0 then -- 1207
			enemyClip = EN_GUN_HIT_CLIP -- 1209
		elseif e.warnT > 0 then -- 1209
			enemyClip = e.warnT <= 6 and EN_GUN_FIRE_CLIP or EN_GUN_AIM_CLIP -- 1211
		elseif moving then -- 1211
			enemyClip = EN_GUN_WALK_CLIPS[walkStep4 + 1] -- 1213
		else -- 1213
			enemyClip = EN_GUN_IDLE_CLIP -- 1215
		end -- 1215
	end -- 1215
	if enemyClip ~= "" and assets:tryPlacePath( -- 1215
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
		if e.kind == "leader" and e.alive then -- 1235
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
		if hitFlash > 0.35 then -- 1240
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
		if cleaving then -- 1245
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
		if e.alive and e.warnT > 0 then -- 1255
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
	if not e.alive then -- 1263
		slot = "enemy_down" -- 1264
	elseif e.hitT > 0 then -- 1264
		slot = "enemy_hit" -- 1265
	elseif e.warnT > 0 then -- 1265
		slot = "enemy_aim" -- 1266
	end -- 1266
	local height = e.alive and H or H * 0.24 -- 1267
	if assets:tryPlace( -- 1267
		slot, -- 1268
		"actor_enemy_" .. tostring(index), -- 1268
		cx, -- 1268
		by, -- 1268
		W, -- 1268
		height, -- 1268
		{facing = f, opacity = e.alive and 1 or 0.78, layer = enemyLayer} -- 1268
	) then -- 1268
		if e.alive then -- 1268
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
			if e.warnT > 0 then -- 1272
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
	if e.alive then -- 1275
		fgDraw:drawRect( -- 1278
			Rect(cx - W * 0.4, by, W * 0.8, height), -- 1278
			Color(96, 56, 48, 220) -- 1278
		) -- 1278
	end -- 1278
end -- 1070
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 1282
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 1282
		local shX = cx + f * cam:len(13) -- 1296
		local cracked = (e.shieldHp or 2) <= 1 -- 1297
		if not assets:tryPlace( -- 1297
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
		if cracked then -- 1304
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
	elseif e.kind == "breaker" then -- 1307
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
		if swing then -- 1321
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
	elseif e.kind == "leader" then -- 1323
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
	if s == nil then -- 1340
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
	if p.scavState == "turn" then -- 1360
		scavClip = SCAV_TURN_CLIP -- 1362
		frame = 2 -- 1363
	elseif p.scavState == "chase" then -- 1363
		scavClip = SCAV_RUN_CLIPS[beat4 + 1] -- 1365
		frame = 3 -- 1366
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 1366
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
	if assets:tryPlacePath( -- 1374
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
	) or assets:tryPlace( -- 1381
		"scavenger", -- 1382
		"actor_scav", -- 1382
		cx, -- 1382
		by, -- 1382
		W, -- 1382
		H, -- 1382
		{facing = f, frame = frame, layer = 3} -- 1382
	) then -- 1382
		local indY = by + H + 16 -- 1383
		if p.scavChase then -- 1383
			drawDiamond( -- 1385
				fgGlow, -- 1385
				cx, -- 1385
				indY, -- 1385
				8, -- 1385
				11, -- 1385
				toColor(PALETTE.crimson, 240), -- 1385
				1.4, -- 1385
				toColor(PALETTE.crimsonCore) -- 1385
			) -- 1385
		elseif p.scavSee > 0 then -- 1385
			local frac = math.min(1, p.scavSee / 24) -- 1387
			fgGlow:drawArc( -- 1388
				Vec2(cx, indY), -- 1388
				10, -- 1388
				90, -- 1388
				90 - 360 * frac, -- 1388
				2.2, -- 1388
				toColor(PALETTE.crimson, 235) -- 1388
			) -- 1388
			fgGlow:drawDot( -- 1389
				Vec2(cx, indY), -- 1389
				2.8, -- 1389
				toColor(PALETTE.amber) -- 1389
			) -- 1389
		elseif p.scavState == "turn" then -- 1389
			drawDiamond( -- 1391
				fgGlow, -- 1391
				cx, -- 1391
				indY, -- 1391
				5.5, -- 1391
				7.5, -- 1391
				toColor(PALETTE.amber, 220) -- 1391
			) -- 1391
		end -- 1391
		return -- 1393
	end -- 1393
	fgDraw:drawRect( -- 1395
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1395
		Color(56, 52, 46, 220) -- 1395
	) -- 1395
end -- 1333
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
			local hx = cx + f * W * 0.34 -- 1440
			local hy = by + H * 0.86 -- 1441
			local r = 10 + self.animTime * 40 % 22 -- 1442
			fgGlow:drawArc( -- 1443
				Vec2(hx, hy + 8), -- 1443
				r, -- 1443
				35, -- 1443
				145, -- 1443
				1.6, -- 1443
				toColor(PALETTE.crimson, 200 * (1 - r / 34)) -- 1443
			) -- 1443
		end -- 1443
		return -- 1445
	end -- 1445
	fgDraw:drawRect( -- 1447
		Rect(cx - W * 0.4, by, W * 0.8, H), -- 1447
		Color(38, 42, 48, 220) -- 1447
	) -- 1447
end -- 1399
return ____exports -- 1399