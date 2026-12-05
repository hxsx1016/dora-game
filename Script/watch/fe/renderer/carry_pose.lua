-- [ts]: carry_pose.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local Color = ____Dora.Color -- 10
local Vec2 = ____Dora.Vec2 -- 10
local ____assets = require("Script.watch.fe.assets") -- 12
local SOLDIER_REF_H = ____assets.SOLDIER_REF_H -- 12
local ____occlusion = require("Script.watch.fe.occlusion") -- 14
local depthOrder = ____occlusion.depthOrder -- 14
local ____theme = require("Script.watch.fe.theme") -- 16
local PALETTE = ____theme.PALETTE -- 16
local fillRadialGlow = ____theme.fillRadialGlow -- 16
local toColor = ____theme.toColor -- 16
local DUO_HAND_IDLE_CLIPS = {"assets/art/actors_duo_anim.clip|duo_hand_idle_0", "assets/art/actors_duo_anim.clip|duo_hand_idle_1"} -- 20
local DUO_HAND_CLIPS = { -- 24
	"assets/art/actors_duo_anim.clip|duo_hand_walk_0", -- 25
	"assets/art/actors_duo_anim.clip|duo_hand_walk_1", -- 26
	"assets/art/actors_duo_anim.clip|duo_hand_walk_2", -- 27
	"assets/art/actors_duo_anim.clip|duo_hand_walk_3", -- 28
	"assets/art/actors_duo_anim.clip|duo_hand_walk_4", -- 29
	"assets/art/actors_duo_anim.clip|duo_hand_walk_5", -- 30
	"assets/art/actors_duo_anim.clip|duo_hand_walk_6", -- 31
	"assets/art/actors_duo_anim.clip|duo_hand_walk_7" -- 32
} -- 32
local DUO_MOUNT_CLIPS = {"assets/art/actors_duo_anim.clip|duo_mount_0", "assets/art/actors_duo_anim.clip|duo_mount_1", "assets/art/actors_duo_anim.clip|duo_mount_2", "assets/art/actors_duo_anim.clip|duo_mount_3"} -- 34
local DUO_CARRY_RUN_CLIPS = { -- 40
	"assets/art/actors_duo_anim.clip|duo_carry_run_0", -- 41
	"assets/art/actors_duo_anim.clip|duo_carry_run_1", -- 42
	"assets/art/actors_duo_anim.clip|duo_carry_run_2", -- 43
	"assets/art/actors_duo_anim.clip|duo_carry_run_3", -- 44
	"assets/art/actors_duo_anim.clip|duo_carry_run_4", -- 45
	"assets/art/actors_duo_anim.clip|duo_carry_run_5", -- 46
	"assets/art/actors_duo_anim.clip|duo_carry_run_6", -- 47
	"assets/art/actors_duo_anim.clip|duo_carry_run_7" -- 48
} -- 48
local DUO_CARRY_IDLE_CLIPS = {"assets/art/actors_duo_anim.clip|duo_carry_idle_0", "assets/art/actors_duo_anim.clip|duo_carry_idle_1", "assets/art/actors_duo_anim.clip|duo_carry_idle_2", "assets/art/actors_duo_anim.clip|duo_carry_idle_3"} -- 50
local DUO_CARRY_FIRE_CLIPS = {"assets/art/actors_duo_anim.clip|duo_carry_fire_0", "assets/art/actors_duo_anim.clip|duo_carry_fire_1", "assets/art/actors_duo_anim.clip|duo_carry_fire_2", "assets/art/actors_duo_anim.clip|duo_carry_fire_3"} -- 56
local function clamp01(v) -- 74
	return math.max( -- 75
		0, -- 75
		math.min(1, v) -- 75
	) -- 75
end -- 74
local function smoothStep(t) -- 78
	local k = clamp01(t) -- 79
	return k * k * (3 - 2 * k) -- 80
end -- 78
____exports.CarryPosePlugin = __TS__Class() -- 83
local CarryPosePlugin = ____exports.CarryPosePlugin -- 83
CarryPosePlugin.name = "CarryPosePlugin" -- 83
function CarryPosePlugin.prototype.____constructor(self) -- 83
	self.id = "fe-02-carry-pose" -- 84
	self.animTime = 0 -- 86
	self.smoothedFacing = 1 -- 87
	self.mountT = 0 -- 88
	self.benchDropT = 0 -- 89
	self.reachT = 0 -- 90
	self.mode = "none" -- 91
	self.childAnchorX = 0 -- 92
	self.childAnchorY = 0 -- 93
	self.handoverActive = false -- 94
	self.carryAudioRoomSession = -1 -- 95
	self.shotUntil = -1 -- 97
	self.shotStartTick = 0 -- 98
	self.shotFacing = 1 -- 99
	self.carryStride = 0 -- 100
	self.prevSoldierX = 0 -- 101
	self.prevSoldierDepth = 0 -- 102
end -- 83
function CarryPosePlugin.prototype.getPoseState(self) -- 104
	return { -- 105
		mode = self.mode, -- 106
		smoothedFacing = self.smoothedFacing, -- 107
		mountT = self.mountT, -- 108
		benchDropT = self.benchDropT, -- 109
		reachT = self.reachT, -- 110
		childAnchorX = self.childAnchorX, -- 111
		childAnchorY = self.childAnchorY, -- 112
		handoverActive = self.handoverActive -- 113
	} -- 113
end -- 104
function CarryPosePlugin.prototype.onBindPlay(self, p, view) -- 117
	self.animTime = 0 -- 118
	self.smoothedFacing = p.player.facing >= 0 and 1 or -1 -- 119
	self.mountT = view.backCarry.active and not view.backCarry.mounting and 1 or 0 -- 120
	self.benchDropT = view.backCarry.atBench and 1 or 0 -- 121
	self.reachT = 0 -- 122
	self.mode = self:resolveMode(view) -- 123
	self.childAnchorX = p.player.x -- 124
	self.childAnchorY = p.player.y -- 125
	self.handoverActive = false -- 126
	self.carryAudioRoomSession = -1 -- 127
	self.shotUntil = -1 -- 128
	self.shotStartTick = 0 -- 129
	self.shotFacing = self.smoothedFacing -- 130
	self.carryStride = 0 -- 131
	self.prevSoldierX = p.player.x -- 132
	self.prevSoldierDepth = p.player.depth -- 133
end -- 117
function CarryPosePlugin.prototype.resolveMode(self, view) -- 136
	local bc = view.backCarry -- 137
	if bc.atBench or view.craftBench.active then -- 137
		return "atBench" -- 139
	end -- 139
	if bc.mounting then -- 139
		return "mounting" -- 142
	end -- 142
	if bc.active then -- 142
		return "carrying" -- 145
	end -- 145
	if bc.handInHand then -- 145
		return "handInHand" -- 148
	end -- 148
	return "none" -- 150
end -- 136
function CarryPosePlugin.prototype.update(self, ctx) -- 153
	local view = ctx.view -- 154
	local p = ctx.p -- 155
	self.mode = self:resolveMode(view) -- 156
	self.handoverActive = view.craftBench.justCraftedTimer > 0 -- 157
	if view.visualMode ~= "pixel" or p.childMode or not p.player.alive then -- 157
		return -- 160
	end -- 160
	if ctx.paused then -- 160
		return -- 163
	end -- 163
	local wdt = math.max(0, ctx.worldDt) -- 166
	local udt = math.max(0, ctx.uiDt) -- 167
	if ctx.events.shotFired then -- 167
		self.shotStartTick = p.ticks -- 170
		self.shotUntil = p.ticks + 18 -- 171
		if ctx.events.shotTrace ~= nil then -- 171
			self.shotFacing = ctx.events.shotTrace.x1 < ctx.events.shotTrace.x0 and -1 or 1 -- 173
		else -- 173
			self.shotFacing = p.player.facing >= 0 and 1 or -1 -- 175
		end -- 175
	end -- 175
	if wdt > 0 then -- 175
		self.animTime = self.animTime + wdt -- 180
		local dx = p.player.x - self.prevSoldierX -- 181
		local dd = p.player.depth - self.prevSoldierDepth -- 182
		local stepDist = math.sqrt(dx * dx + dd * dd) -- 183
		self.prevSoldierX = p.player.x -- 184
		self.prevSoldierDepth = p.player.depth -- 185
		if stepDist > 0.05 and stepDist < 80 then -- 185
			self.carryStride = (self.carryStride + stepDist / math.max(40, p.player.h * 1.28)) % 1 -- 187
		end -- 187
		local targetF = p.player.facing >= 0 and 1 or -1 -- 191
		local turnK = math.min(1, wdt * 15) -- 192
		self.smoothedFacing = self.smoothedFacing + (targetF - self.smoothedFacing) * turnK -- 193
		if math.abs(targetF - self.smoothedFacing) < 0.005 then -- 193
			self.smoothedFacing = targetF -- 195
		end -- 195
		if self.mode == "mounting" then -- 195
			self.mountT = clamp01(self.mountT + wdt / 0.45) -- 200
		elseif self.mode == "carrying" then -- 200
			self.mountT = clamp01(self.mountT + wdt / 0.22) -- 202
		elseif self.mode == "handInHand" or self.mode == "none" then -- 202
			self.mountT = clamp01(self.mountT - wdt / 0.28) -- 204
		end -- 204
		local dropTarget = self.mode == "atBench" and 1 or 0 -- 208
		self.benchDropT = self.benchDropT + (dropTarget - self.benchDropT) * math.min(1, wdt * 11) -- 209
		if math.abs(dropTarget - self.benchDropT) < 0.005 then -- 209
			self.benchDropT = dropTarget -- 211
		end -- 211
	end -- 211
	if udt > 0 then -- 211
		local reachTarget = view.reloadSession.active and 1 or 0 -- 217
		local speed = view.reloadSession.active and (view.reloadSession.firstTime and 4.4 or 9.2) or 5.5 -- 218
		self.reachT = self.reachT + (reachTarget - self.reachT) * math.min(1, udt * speed) -- 221
		if math.abs(reachTarget - self.reachT) < 0.005 then -- 221
			self.reachT = reachTarget -- 223
		end -- 223
	end -- 223
	if (self.mode == "mounting" or self.mode == "carrying") and self.carryAudioRoomSession ~= ctx.events.roomSessionId then -- 223
		local hasBackendEvent = false -- 230
		local i = 0 -- 231
		do -- 231
			i = 0 -- 232
			while i < #ctx.events.rawEvents do -- 232
				if ctx.events.rawEvents[i + 1].name == "carryStart" then -- 232
					hasBackendEvent = true -- 234
					break -- 235
				end -- 235
				i = i + 1 -- 232
			end -- 232
		end -- 232
		self.carryAudioRoomSession = ctx.events.roomSessionId -- 238
		if not hasBackendEvent then -- 238
			ctx.audio:playOnce( -- 240
				"fe02:carry_start:r" .. tostring(ctx.events.roomSessionId), -- 241
				"sfx", -- 242
				"assets/audio/combat/carry_start.ogg", -- 243
				0.82, -- 244
				"combat:carry_start", -- 245
				p.ticks -- 246
			) -- 246
		end -- 246
	end -- 246
end -- 153
function CarryPosePlugin.prototype.drawPartyPose(self, fgDraw, fgGlow, worldArt, ctx) -- 252
	local view = ctx.view -- 258
	local p = ctx.p -- 259
	if view.visualMode ~= "pixel" or p.childMode or not p.player.alive then -- 259
		return -- 261
	end -- 261
	if self.mode == "none" and self.mountT <= 0.01 and self.benchDropT <= 0.01 then -- 261
		return -- 264
	end -- 264
	if self.mode == "handInHand" then -- 264
		return self:drawHandInHand(fgDraw, fgGlow, worldArt, ctx) -- 268
	end -- 268
	if self.mode == "atBench" or self.benchDropT > 0.5 then -- 268
		return { -- 272
			player = false, -- 272
			partner = self:drawAtBench(fgDraw, fgGlow, worldArt, ctx) -- 272
		} -- 272
	end -- 272
	return self:drawCarriedOrMounting(fgGlow, worldArt, ctx) -- 275
end -- 252
function CarryPosePlugin.prototype.drawHandInHand(self, fgDraw, fgGlow, worldArt, ctx) -- 279
	local p = ctx.p -- 285
	local cam = ctx.cam -- 286
	local soldier = p.player -- 287
	local partner = p.partner -- 288
	local depthEnabled = p.room.depth ~= nil -- 289
	local f = soldier.facing >= 0 and 1 or -1 -- 290
	local speed = math.max( -- 291
		math.abs(soldier.vx), -- 291
		math.abs(soldier.depthSpeed) -- 291
	) -- 291
	local nearPartner = partner.alive and math.abs(partner.x - soldier.x) <= 56 and math.abs(partner.y - soldier.y) <= 24 -- 294
	local childWX = partner.x -- 295
	local childWY = partner.y -- 296
	local childDepth = partner.depth -- 297
	if soldier.rollT <= 0 and not p.gripping then -- 297
		local dScale = cam:depthScale(soldier.depth, depthEnabled) -- 301
		local dShade = cam:depthShade(soldier.depth, depthEnabled) -- 302
		local tone = math.floor(255 * math.min(1, dShade + 0.06) + 0.5) -- 303
		local duoTint = depthEnabled and soldier.depth > 6 and Color( -- 304
			tone, -- 304
			tone, -- 304
			math.min(255, tone + 8), -- 304
			255 -- 304
		) or nil -- 304
		local sx = cam:sx(soldier.x) -- 305
		local sy = cam:sy(soldier.y, soldier.depth) -- 306
		local duoH = cam:len(88) * dScale -- 307
		local duoLayer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 308
		local walking = speed > 8 and soldier.onGround -- 309
		local handClip = walking and DUO_HAND_CLIPS[math.floor(self.carryStride * 8) % #DUO_HAND_CLIPS + 1] or DUO_HAND_IDLE_CLIPS[math.floor(self.animTime * 2) % #DUO_HAND_IDLE_CLIPS + 1] -- 310
		local breathSquash = walking and 1 or 1 + math.sin(self.animTime * 2.4) * 0.012 -- 313
		local turnSquish = 1 - math.abs(math.abs(self.smoothedFacing) - 1) * 0.22 -- 314
		if worldArt:tryPlacePath( -- 314
			handClip, -- 315
			"carry_duo_hand", -- 315
			sx, -- 315
			sy, -- 315
			duoH, -- 315
			duoH, -- 315
			{ -- 315
				anchorX = 0.5, -- 316
				anchorY = 0, -- 317
				preserveAspect = true, -- 318
				refHeight = SOLDIER_REF_H, -- 319
				facing = f, -- 320
				scaleXMul = math.max(0.78, turnSquish), -- 321
				scaleYMul = breathSquash, -- 322
				color = duoTint, -- 323
				layer = duoLayer -- 324
			} -- 324
		) then -- 324
			worldArt:tryPlace( -- 327
				"dp_shadow_contact", -- 327
				"carry_duo_hand_sh", -- 327
				sx + f * cam:len(26) * dScale, -- 327
				sy + 1, -- 327
				cam:len(28) * dScale, -- 327
				cam:len(8.5) * dScale, -- 327
				{layer = duoLayer - 1, opacity = 0.78} -- 327
			) -- 327
			self.childAnchorX = childWX -- 330
			self.childAnchorY = childWY -- 331
			return {player = true, partner = true} -- 332
		end -- 332
	end -- 332
	local partnerPlaced = false -- 336
	if not nearPartner then -- 336
		local lag = speed > 8 and math.sin(self.animTime * 13.5) * 2.4 or 0 -- 339
		childWX = soldier.x - f * 26 + lag -- 340
		childWY = soldier.y -- 341
		childDepth = soldier.depth -- 342
		local dScale = cam:depthScale(childDepth, depthEnabled) -- 344
		local scx = cam:sx(childWX) -- 345
		local scy = cam:sy(childWY, childDepth) -- 346
		local cW = cam:len(22) * dScale -- 347
		local cH = cam:len(56) * dScale -- 348
		local cLayer = depthEnabled and depthOrder(childDepth, 4) or 4 -- 349
		local pose = {facing = f, layer = cLayer} -- 350
		partnerPlaced = speed > 8 and worldArt:tryPlaceRun( -- 351
			"child", -- 351
			"carry_child_walk", -- 351
			scx, -- 351
			scy, -- 351
			cW, -- 351
			cH, -- 351
			self.animTime * 1.8, -- 351
			pose -- 351
		) or worldArt:tryPlace( -- 351
			"child_idle", -- 352
			"carry_child_walk", -- 352
			scx, -- 352
			scy, -- 352
			cW, -- 352
			cH, -- 352
			pose -- 352
		) -- 352
		worldArt:tryPlace( -- 353
			"dp_shadow_contact", -- 353
			"carry_child_walk_sh", -- 353
			scx, -- 353
			scy + 1, -- 353
			cW * 1.4, -- 353
			cam:len(8) * dScale, -- 353
			{layer = cLayer - 1, opacity = 0.8} -- 353
		) -- 353
	end -- 353
	self.childAnchorX = childWX -- 358
	self.childAnchorY = childWY -- 359
	local playerPlaced = false -- 362
	if speed <= 8 and soldier.rollT <= 0 then -- 362
		playerPlaced = worldArt:tryPlace( -- 364
			"fe_soldier_hand_hold", -- 365
			"carry_soldier_hold", -- 366
			cam:sx(soldier.x), -- 367
			cam:sy(soldier.y, soldier.depth), -- 368
			cam:len(36), -- 369
			cam:len(soldier.h), -- 370
			{ -- 371
				facing = f, -- 372
				layer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 373
			} -- 373
		) -- 373
	end -- 373
	local sHandX = cam:sx(soldier.x - f * 8) -- 377
	local sHandY = cam:sy(soldier.y + soldier.h * 0.46, soldier.depth) -- 378
	local cHandX = cam:sx(childWX + f * 7) -- 379
	local cHandY = cam:sy(childWY + 36, childDepth) -- 380
	local claspX = (sHandX + cHandX) * 0.5 -- 381
	local claspY = (sHandY + cHandY) * 0.5 -- 382
	fillRadialGlow( -- 383
		fgGlow, -- 383
		claspX, -- 383
		claspY, -- 383
		cam:len(10), -- 383
		cam:len(8), -- 383
		toColor(PALETTE.amberCore, 76), -- 383
		Color(244, 234, 214, 0), -- 383
		10 -- 383
	) -- 383
	return {player = playerPlaced, partner = partnerPlaced} -- 384
end -- 279
function CarryPosePlugin.prototype.drawCarriedOrMounting(self, fgGlow, worldArt, ctx) -- 388
	local p = ctx.p -- 393
	local cam = ctx.cam -- 394
	local soldier = p.player -- 395
	local depthEnabled = p.room.depth ~= nil -- 396
	local sf = self.smoothedFacing -- 397
	local faceSign = sf >= 0 and 1 or -1 -- 398
	local speed = math.max( -- 399
		math.abs(soldier.vx), -- 399
		math.abs(soldier.depthSpeed) -- 399
	) -- 399
	local kMount = self.mode == "mounting" and smoothStep(self.mountT) or 1 -- 402
	local crouchDip = self.mode == "mounting" and math.sin(kMount * math.pi) * 14 or ((soldier.covered or p.coverHug) and 10 or (soldier.rollT > 0 and 18 or 0)) -- 403
	local walking = speed > 8 and soldier.onGround -- 407
	local bob = walking and math.abs(math.sin(self.animTime * 10.5)) * 2 or math.sin(self.animTime * 2.5) * 0.8 -- 408
	local targetBackX = soldier.x - sf * 13 -- 413
	local targetBackY = soldier.y + 30 - crouchDip + bob -- 414
	local startGroundX = soldier.x - sf * 24 -- 415
	local startGroundY = soldier.y -- 416
	local arcLift = self.mode == "mounting" and math.sin(kMount * math.pi) * 8 or 0 -- 417
	local childWX = startGroundX + (targetBackX - startGroundX) * kMount -- 419
	local childWY = startGroundY + (targetBackY - startGroundY) * kMount + arcLift -- 420
	self.childAnchorX = childWX -- 421
	self.childAnchorY = childWY -- 422
	local scx = cam:sx(soldier.x) -- 424
	local scy = cam:sy(soldier.y, soldier.depth) -- 425
	local baseLayer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 426
	local dScale = cam:depthScale(soldier.depth, depthEnabled) -- 427
	local dShade = cam:depthShade(soldier.depth, depthEnabled) -- 428
	local tone = math.floor(255 * math.min(1, dShade + 0.06) + 0.5) -- 429
	local duoTint = depthEnabled and soldier.depth > 6 and Color( -- 430
		tone, -- 430
		tone, -- 430
		math.min(255, tone + 8), -- 430
		255 -- 430
	) or nil -- 430
	if self.mode == "mounting" and kMount < 0.96 then -- 430
		local mountFrame = kMount < 0.28 and 0 or (kMount < 0.56 and 1 or (kMount < 0.8 and 2 or 3)) -- 434
		local mountH = cam:len(88) * dScale -- 435
		if worldArt:tryPlacePath( -- 435
			DUO_MOUNT_CLIPS[mountFrame + 1], -- 436
			"carry_duo_mount", -- 436
			scx, -- 436
			scy, -- 436
			mountH, -- 436
			mountH, -- 436
			{ -- 436
				anchorX = 0.5, -- 437
				anchorY = 0, -- 438
				preserveAspect = true, -- 439
				refHeight = SOLDIER_REF_H, -- 440
				facing = faceSign, -- 441
				color = duoTint, -- 442
				layer = baseLayer -- 443
			} -- 443
		) then -- 443
			return {player = true, partner = true} -- 445
		end -- 445
		local playerPlaced = worldArt:tryPlace( -- 447
			"fe_soldier_kneel_mount", -- 447
			"carry_soldier_kneel", -- 447
			scx, -- 447
			scy, -- 447
			cam:len(42) * dScale, -- 447
			cam:len(88 * 0.9) * dScale, -- 447
			{facing = faceSign, color = duoTint, layer = baseLayer} -- 447
		) -- 447
		local cx = cam:sx(childWX) -- 452
		local cy = cam:sy(childWY, soldier.depth) -- 453
		local partnerPlaced = worldArt:tryPlace( -- 454
			kMount < 0.45 and "child_crouch" or "child_peek", -- 454
			"carry_child", -- 454
			cx, -- 454
			cy, -- 454
			cam:len(22) * dScale, -- 454
			cam:len(56) * dScale, -- 454
			{facing = faceSign, color = duoTint, layer = baseLayer + 1} -- 454
		) -- 454
		return {player = playerPlaced, partner = partnerPlaced} -- 459
	end -- 459
	if kMount >= 0.72 and soldier.rollT <= 0 and not p.gripping then -- 459
		local firing = p.ticks < self.shotUntil -- 464
		local duoPath = DUO_CARRY_IDLE_CLIPS[1] -- 465
		local duoFacing = faceSign -- 466
		local recoilOffsetX = 0 -- 467
		local turnScaleX = 1 - math.abs(math.abs(sf) - 1) * 0.24 -- 468
		if firing then -- 468
			local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 470
			local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 12 and 2 or 3)) -- 471
			duoPath = DUO_CARRY_FIRE_CLIPS[fIdx + 1] -- 472
			duoFacing = self.shotFacing -- 473
			if fIdx == 2 then -- 473
				recoilOffsetX = -duoFacing * cam:len(3.2) * dScale -- 475
			end -- 475
		elseif walking then -- 475
			local runIdx = math.floor(self.carryStride * 8) % 8 -- 478
			duoPath = DUO_CARRY_RUN_CLIPS[runIdx + 1] -- 479
		else -- 479
			local ping = { -- 481
				0, -- 481
				1, -- 481
				2, -- 481
				3, -- 481
				2, -- 481
				1 -- 481
			} -- 481
			local idleIdx = ping[math.floor(self.animTime * 5.2) % #ping + 1] -- 482
			duoPath = DUO_CARRY_IDLE_CLIPS[idleIdx + 1] -- 483
		end -- 483
		local duoLayer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 485
		local covering = soldier.covered or p.coverHug -- 486
		local duoH = cam:len(88) * dScale -- 487
		local sx = cam:sx(soldier.x) + recoilOffsetX -- 488
		local sy = cam:sy(soldier.y, soldier.depth) -- 489
		if worldArt:tryPlacePath( -- 489
			duoPath, -- 490
			"carry_duo_sprite", -- 490
			sx, -- 490
			sy, -- 490
			duoH, -- 490
			duoH, -- 490
			{ -- 490
				anchorX = 0.5, -- 491
				anchorY = 0, -- 492
				preserveAspect = true, -- 493
				refHeight = SOLDIER_REF_H, -- 494
				facing = duoFacing, -- 495
				scaleXMul = math.max(0.76, turnScaleX) * (covering and 1.04 or 1), -- 496
				scaleYMul = covering and 0.9 or 1, -- 497
				color = duoTint, -- 498
				layer = duoLayer -- 499
			} -- 499
		) then -- 499
			if self.reachT > 0.05 then -- 499
				local reachFrac = smoothStep(self.reachT) -- 503
				local gx = sx + sf * cam:len(14 + reachFrac * 8) -- 504
				local gy = sy + duoH * 0.72 -- 505
				fillRadialGlow( -- 506
					fgGlow, -- 507
					gx, -- 508
					gy, -- 509
					cam:len(10 * reachFrac), -- 510
					cam:len(10 * reachFrac), -- 511
					toColor(PALETTE.amberCore, 82 * reachFrac), -- 512
					Color(244, 234, 214, 0), -- 513
					10 -- 514
				) -- 514
			end -- 514
			return {player = true, partner = true} -- 517
		end -- 517
	end -- 517
	local cx = cam:sx(childWX) -- 522
	local cy = cam:sy(childWY, soldier.depth) -- 523
	local partnerPlaced = worldArt:tryPlace( -- 524
		"child_peek", -- 524
		"carry_child", -- 524
		cx, -- 524
		cy, -- 524
		cam:len(22) * dScale, -- 524
		cam:len(56) * dScale, -- 524
		{ -- 524
			facing = faceSign, -- 525
			layer = depthEnabled and depthOrder(soldier.depth, 3) or 3 -- 526
		} -- 526
	) -- 526
	return {player = false, partner = partnerPlaced} -- 528
end -- 388
function CarryPosePlugin.prototype.drawAtBench(self, fgDraw, fgGlow, worldArt, ctx) -- 532
	local p = ctx.p -- 538
	local cam = ctx.cam -- 539
	local soldier = p.player -- 540
	local depthEnabled = p.room.depth ~= nil -- 541
	local f = soldier.facing >= 0 and 1 or -1 -- 542
	local dropK = smoothStep(self.benchDropT) -- 543
	local startX = soldier.x - f * 12 -- 546
	local startY = soldier.y + 26 -- 547
	local standX = soldier.x + f * 30 -- 548
	local standY = soldier.y -- 549
	local childWX = startX + (standX - startX) * dropK -- 550
	local childWY = startY + (standY - startY) * dropK -- 551
	self.childAnchorX = childWX -- 552
	self.childAnchorY = childWY -- 553
	local dScale = cam:depthScale(soldier.depth, depthEnabled) -- 555
	local dShade = cam:depthShade(soldier.depth, depthEnabled) -- 556
	local tone = math.floor(255 * math.min(1, dShade + 0.06) + 0.5) -- 557
	local depthTint = depthEnabled and soldier.depth > 6 and Color( -- 558
		tone, -- 558
		tone, -- 558
		math.min(255, tone + 6), -- 558
		255 -- 558
	) or nil -- 558
	local cx = cam:sx(childWX) -- 559
	local cy = cam:sy(childWY, soldier.depth) -- 560
	local cW = cam:len(22) * dScale -- 561
	local cH = cam:len(56) * dScale -- 562
	local handing = ctx.view.craftBench.justCraftedTimer > 0 -- 564
	local slot = handing and "child_offer" or "child_idle" -- 565
	local benchLayer = depthEnabled and depthOrder(soldier.depth, 5) or 5 -- 566
	local partnerPlaced = worldArt:tryPlace( -- 567
		slot, -- 567
		"carry_child_bench", -- 567
		cx, -- 567
		cy, -- 567
		cW, -- 567
		cH, -- 567
		{facing = -f, color = depthTint, layer = benchLayer} -- 567
	) -- 567
	worldArt:tryPlace( -- 572
		"dp_shadow_contact", -- 572
		"carry_child_bench_sh", -- 572
		cx, -- 572
		cam:sy(soldier.y, soldier.depth) + 1, -- 572
		cW * 1.45 * math.max(0.3, dropK), -- 572
		cam:len(8) * dScale, -- 572
		{layer = benchLayer - 1, opacity = 0.8} -- 572
	) -- 572
	if handing then -- 572
		local prog = clamp01(1 - ctx.view.craftBench.justCraftedTimer) -- 578
		local midX = cam:sx(soldier.x + f * (22 - prog * 10)) -- 579
		local midY = cam:sy( -- 580
			soldier.y + 44 + math.sin(prog * math.pi) * 5, -- 580
			soldier.depth -- 580
		) -- 580
		local gunClip = ctx.view.craftBench.equippedWeapon == "echo_gun" and "craft_echo_gun" or "craft_lantern_gun" -- 581
		local gunW = cam:len(38) -- 582
		local gunH = cam:len(14) -- 583
		if not worldArt:tryPlacePath( -- 583
			"assets/art/vfx_craft_art.clip|" .. gunClip, -- 584
			"carry_bench_gun", -- 584
			midX, -- 584
			midY, -- 584
			gunW, -- 584
			gunH, -- 584
			{ -- 584
				anchorX = 0.5, -- 585
				anchorY = 0.5, -- 586
				preserveAspect = true, -- 587
				facing = f, -- 588
				smooth = true, -- 589
				layer = depthEnabled and depthOrder(soldier.depth, 6) or 6 -- 590
			} -- 590
		) then -- 590
			local gunLen = cam:len(22) -- 592
			fgDraw:drawSegment( -- 593
				Vec2(midX - f * gunLen * 0.4, midY - 2), -- 593
				Vec2(midX + f * gunLen * 0.25, midY + 1), -- 593
				3.2, -- 593
				Color(108, 74, 52, 255) -- 593
			) -- 593
			fgDraw:drawSegment( -- 594
				Vec2(midX + f * gunLen * 0.1, midY + 1), -- 594
				Vec2(midX + f * gunLen * 0.65, midY + 3), -- 594
				1.8, -- 594
				Color(148, 144, 134, 245) -- 594
			) -- 594
		end -- 594
		fillRadialGlow( -- 596
			fgGlow, -- 596
			midX, -- 596
			midY, -- 596
			cam:len(15), -- 596
			cam:len(11), -- 596
			toColor(PALETTE.amberCore, 72), -- 596
			Color(244, 234, 214, 0), -- 596
			10 -- 596
		) -- 596
	end -- 596
	return partnerPlaced -- 598
end -- 532
function ____exports.createCarryPosePlugin() -- 602
	return __TS__New(____exports.CarryPosePlugin) -- 603
end -- 602
return ____exports -- 602