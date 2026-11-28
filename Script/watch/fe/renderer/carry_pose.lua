-- [ts]: carry_pose.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local Color = ____Dora.Color -- 10
local Vec2 = ____Dora.Vec2 -- 10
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
				"assets/audio/combat/carry_start.wav", -- 243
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
		local duoH = cam:len(soldier.h * 1.03) * dScale -- 307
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
				facing = f, -- 319
				scaleXMul = math.max(0.78, turnSquish), -- 320
				scaleYMul = breathSquash, -- 321
				color = duoTint, -- 322
				layer = duoLayer -- 323
			} -- 323
		) then -- 323
			worldArt:tryPlace( -- 326
				"dp_shadow_contact", -- 326
				"carry_duo_hand_sh", -- 326
				sx + f * cam:len(26) * dScale, -- 326
				sy + 1, -- 326
				cam:len(28) * dScale, -- 326
				cam:len(8.5) * dScale, -- 326
				{layer = duoLayer - 1, opacity = 0.78} -- 326
			) -- 326
			self.childAnchorX = childWX -- 329
			self.childAnchorY = childWY -- 330
			return {player = true, partner = true} -- 331
		end -- 331
	end -- 331
	local partnerPlaced = false -- 335
	if not nearPartner then -- 335
		local lag = speed > 8 and math.sin(self.animTime * 13.5) * 2.4 or 0 -- 338
		childWX = soldier.x - f * 26 + lag -- 339
		childWY = soldier.y -- 340
		childDepth = soldier.depth -- 341
		local dScale = cam:depthScale(childDepth, depthEnabled) -- 343
		local scx = cam:sx(childWX) -- 344
		local scy = cam:sy(childWY, childDepth) -- 345
		local cW = cam:len(22) * dScale -- 346
		local cH = cam:len(64) * dScale -- 347
		local cLayer = depthEnabled and depthOrder(childDepth, 4) or 4 -- 348
		local pose = {facing = f, layer = cLayer} -- 349
		partnerPlaced = speed > 8 and worldArt:tryPlaceRun( -- 350
			"child", -- 350
			"carry_child_walk", -- 350
			scx, -- 350
			scy, -- 350
			cW, -- 350
			cH, -- 350
			self.animTime * 1.8, -- 350
			pose -- 350
		) or worldArt:tryPlace( -- 350
			"child_idle", -- 351
			"carry_child_walk", -- 351
			scx, -- 351
			scy, -- 351
			cW, -- 351
			cH, -- 351
			pose -- 351
		) -- 351
		worldArt:tryPlace( -- 352
			"dp_shadow_contact", -- 352
			"carry_child_walk_sh", -- 352
			scx, -- 352
			scy + 1, -- 352
			cW * 1.4, -- 352
			cam:len(8) * dScale, -- 352
			{layer = cLayer - 1, opacity = 0.8} -- 352
		) -- 352
	end -- 352
	self.childAnchorX = childWX -- 357
	self.childAnchorY = childWY -- 358
	local playerPlaced = false -- 361
	if speed <= 8 and soldier.rollT <= 0 then -- 361
		playerPlaced = worldArt:tryPlace( -- 363
			"fe_soldier_hand_hold", -- 364
			"carry_soldier_hold", -- 365
			cam:sx(soldier.x), -- 366
			cam:sy(soldier.y, soldier.depth), -- 367
			cam:len(36), -- 368
			cam:len(soldier.h), -- 369
			{ -- 370
				facing = f, -- 371
				layer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 372
			} -- 372
		) -- 372
	end -- 372
	local sHandX = cam:sx(soldier.x - f * 8) -- 376
	local sHandY = cam:sy(soldier.y + soldier.h * 0.46, soldier.depth) -- 377
	local cHandX = cam:sx(childWX + f * 7) -- 378
	local cHandY = cam:sy(childWY + 36, childDepth) -- 379
	local claspX = (sHandX + cHandX) * 0.5 -- 380
	local claspY = (sHandY + cHandY) * 0.5 -- 381
	fillRadialGlow( -- 382
		fgGlow, -- 382
		claspX, -- 382
		claspY, -- 382
		cam:len(10), -- 382
		cam:len(8), -- 382
		toColor(PALETTE.amberCore, 76), -- 382
		Color(244, 234, 214, 0), -- 382
		10 -- 382
	) -- 382
	return {player = playerPlaced, partner = partnerPlaced} -- 383
end -- 279
function CarryPosePlugin.prototype.drawCarriedOrMounting(self, fgGlow, worldArt, ctx) -- 387
	local p = ctx.p -- 392
	local cam = ctx.cam -- 393
	local soldier = p.player -- 394
	local depthEnabled = p.room.depth ~= nil -- 395
	local sf = self.smoothedFacing -- 396
	local faceSign = sf >= 0 and 1 or -1 -- 397
	local speed = math.max( -- 398
		math.abs(soldier.vx), -- 398
		math.abs(soldier.depthSpeed) -- 398
	) -- 398
	local kMount = self.mode == "mounting" and smoothStep(self.mountT) or 1 -- 401
	local crouchDip = self.mode == "mounting" and math.sin(kMount * math.pi) * 14 or ((soldier.covered or p.coverHug) and 10 or (soldier.rollT > 0 and 18 or 0)) -- 402
	local walking = speed > 8 and soldier.onGround -- 406
	local bob = walking and math.abs(math.sin(self.animTime * 10.5)) * 2 or math.sin(self.animTime * 2.5) * 0.8 -- 407
	local targetBackX = soldier.x - sf * 13 -- 412
	local targetBackY = soldier.y + 30 - crouchDip + bob -- 413
	local startGroundX = soldier.x - sf * 24 -- 414
	local startGroundY = soldier.y -- 415
	local arcLift = self.mode == "mounting" and math.sin(kMount * math.pi) * 8 or 0 -- 416
	local childWX = startGroundX + (targetBackX - startGroundX) * kMount -- 418
	local childWY = startGroundY + (targetBackY - startGroundY) * kMount + arcLift -- 419
	self.childAnchorX = childWX -- 420
	self.childAnchorY = childWY -- 421
	local scx = cam:sx(soldier.x) -- 423
	local scy = cam:sy(soldier.y, soldier.depth) -- 424
	local baseLayer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 425
	local dScale = cam:depthScale(soldier.depth, depthEnabled) -- 426
	local dShade = cam:depthShade(soldier.depth, depthEnabled) -- 427
	local tone = math.floor(255 * math.min(1, dShade + 0.06) + 0.5) -- 428
	local duoTint = depthEnabled and soldier.depth > 6 and Color( -- 429
		tone, -- 429
		tone, -- 429
		math.min(255, tone + 8), -- 429
		255 -- 429
	) or nil -- 429
	if self.mode == "mounting" and kMount < 0.96 then -- 429
		local mountFrame = kMount < 0.28 and 0 or (kMount < 0.56 and 1 or (kMount < 0.8 and 2 or 3)) -- 433
		local mountH = cam:len(soldier.h * 1.06) * dScale -- 434
		if worldArt:tryPlacePath( -- 434
			DUO_MOUNT_CLIPS[mountFrame + 1], -- 435
			"carry_duo_mount", -- 435
			scx, -- 435
			scy, -- 435
			mountH, -- 435
			mountH, -- 435
			{ -- 435
				anchorX = 0.5, -- 436
				anchorY = 0, -- 437
				preserveAspect = true, -- 438
				facing = faceSign, -- 439
				color = duoTint, -- 440
				layer = baseLayer -- 441
			} -- 441
		) then -- 441
			return {player = true, partner = true} -- 443
		end -- 443
		local playerPlaced = worldArt:tryPlace( -- 445
			"fe_soldier_kneel_mount", -- 445
			"carry_soldier_kneel", -- 445
			scx, -- 445
			scy, -- 445
			cam:len(42) * dScale, -- 445
			cam:len(soldier.h * 0.9) * dScale, -- 445
			{facing = faceSign, color = duoTint, layer = baseLayer} -- 445
		) -- 445
		local cx = cam:sx(childWX) -- 450
		local cy = cam:sy(childWY, soldier.depth) -- 451
		local partnerPlaced = worldArt:tryPlace( -- 452
			kMount < 0.45 and "child_crouch" or "child_peek", -- 452
			"carry_child", -- 452
			cx, -- 452
			cy, -- 452
			cam:len(22) * dScale, -- 452
			cam:len(42 + (1 - kMount) * 18) * dScale, -- 452
			{facing = faceSign, color = duoTint, layer = baseLayer + 1} -- 452
		) -- 452
		return {player = playerPlaced, partner = partnerPlaced} -- 457
	end -- 457
	if kMount >= 0.72 and soldier.rollT <= 0 and not p.gripping then -- 457
		local firing = p.ticks < self.shotUntil -- 462
		local duoPath = DUO_CARRY_IDLE_CLIPS[1] -- 463
		local duoFacing = faceSign -- 464
		local recoilOffsetX = 0 -- 465
		local turnScaleX = 1 - math.abs(math.abs(sf) - 1) * 0.24 -- 466
		if firing then -- 466
			local elapsed = math.max(0, p.ticks - self.shotStartTick) -- 468
			local fIdx = elapsed < 2 and 0 or (elapsed < 5 and 1 or (elapsed < 12 and 2 or 3)) -- 469
			duoPath = DUO_CARRY_FIRE_CLIPS[fIdx + 1] -- 470
			duoFacing = self.shotFacing -- 471
			if fIdx == 2 then -- 471
				recoilOffsetX = -duoFacing * cam:len(3.2) * dScale -- 473
			end -- 473
		elseif walking then -- 473
			local runIdx = math.floor(self.carryStride * 8) % 8 -- 476
			duoPath = DUO_CARRY_RUN_CLIPS[runIdx + 1] -- 477
		else -- 477
			local ping = { -- 479
				0, -- 479
				1, -- 479
				2, -- 479
				3, -- 479
				2, -- 479
				1 -- 479
			} -- 479
			local idleIdx = ping[math.floor(self.animTime * 5.2) % #ping + 1] -- 480
			duoPath = DUO_CARRY_IDLE_CLIPS[idleIdx + 1] -- 481
		end -- 481
		local duoLayer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 483
		local crouchScale = (soldier.covered or p.coverHug) and 0.88 or 1.06 -- 484
		local duoH = cam:len(soldier.h * crouchScale) * dScale -- 485
		local sx = cam:sx(soldier.x) + recoilOffsetX -- 486
		local sy = cam:sy(soldier.y, soldier.depth) -- 487
		if worldArt:tryPlacePath( -- 487
			duoPath, -- 488
			"carry_duo_sprite", -- 488
			sx, -- 488
			sy, -- 488
			duoH, -- 488
			duoH, -- 488
			{ -- 488
				anchorX = 0.5, -- 489
				anchorY = 0, -- 490
				preserveAspect = true, -- 491
				facing = duoFacing, -- 492
				scaleXMul = math.max(0.76, turnScaleX), -- 493
				color = duoTint, -- 494
				layer = duoLayer -- 495
			} -- 495
		) then -- 495
			if self.reachT > 0.05 then -- 495
				local reachFrac = smoothStep(self.reachT) -- 499
				local gx = sx + sf * cam:len(14 + reachFrac * 8) -- 500
				local gy = sy + duoH * 0.72 -- 501
				fillRadialGlow( -- 502
					fgGlow, -- 503
					gx, -- 504
					gy, -- 505
					cam:len(10 * reachFrac), -- 506
					cam:len(10 * reachFrac), -- 507
					toColor(PALETTE.amberCore, 82 * reachFrac), -- 508
					Color(244, 234, 214, 0), -- 509
					10 -- 510
				) -- 510
			end -- 510
			return {player = true, partner = true} -- 513
		end -- 513
	end -- 513
	local cx = cam:sx(childWX) -- 518
	local cy = cam:sy(childWY, soldier.depth) -- 519
	local partnerPlaced = worldArt:tryPlace( -- 520
		"child_peek", -- 520
		"carry_child", -- 520
		cx, -- 520
		cy, -- 520
		cam:len(22), -- 520
		cam:len(40), -- 520
		{ -- 520
			facing = faceSign, -- 521
			layer = depthEnabled and depthOrder(soldier.depth, 3) or 3 -- 522
		} -- 522
	) -- 522
	return {player = false, partner = partnerPlaced} -- 524
end -- 387
function CarryPosePlugin.prototype.drawAtBench(self, fgDraw, fgGlow, worldArt, ctx) -- 528
	local p = ctx.p -- 534
	local cam = ctx.cam -- 535
	local soldier = p.player -- 536
	local depthEnabled = p.room.depth ~= nil -- 537
	local f = soldier.facing >= 0 and 1 or -1 -- 538
	local dropK = smoothStep(self.benchDropT) -- 539
	local startX = soldier.x - f * 12 -- 542
	local startY = soldier.y + 26 -- 543
	local standX = soldier.x + f * 30 -- 544
	local standY = soldier.y -- 545
	local childWX = startX + (standX - startX) * dropK -- 546
	local childWY = startY + (standY - startY) * dropK -- 547
	self.childAnchorX = childWX -- 548
	self.childAnchorY = childWY -- 549
	local dScale = cam:depthScale(soldier.depth, depthEnabled) -- 551
	local dShade = cam:depthShade(soldier.depth, depthEnabled) -- 552
	local tone = math.floor(255 * math.min(1, dShade + 0.06) + 0.5) -- 553
	local depthTint = depthEnabled and soldier.depth > 6 and Color( -- 554
		tone, -- 554
		tone, -- 554
		math.min(255, tone + 6), -- 554
		255 -- 554
	) or nil -- 554
	local cx = cam:sx(childWX) -- 555
	local cy = cam:sy(childWY, soldier.depth) -- 556
	local cW = cam:len(22) * dScale -- 557
	local cH = cam:len(64) * dScale -- 558
	local handing = ctx.view.craftBench.justCraftedTimer > 0 -- 560
	local slot = handing and "child_offer" or "child_idle" -- 561
	local benchLayer = depthEnabled and depthOrder(soldier.depth, 5) or 5 -- 562
	local partnerPlaced = worldArt:tryPlace( -- 563
		slot, -- 563
		"carry_child_bench", -- 563
		cx, -- 563
		cy, -- 563
		cW, -- 563
		cH, -- 563
		{facing = -f, color = depthTint, layer = benchLayer} -- 563
	) -- 563
	worldArt:tryPlace( -- 568
		"dp_shadow_contact", -- 568
		"carry_child_bench_sh", -- 568
		cx, -- 568
		cam:sy(soldier.y, soldier.depth) + 1, -- 568
		cW * 1.45 * math.max(0.3, dropK), -- 568
		cam:len(8) * dScale, -- 568
		{layer = benchLayer - 1, opacity = 0.8} -- 568
	) -- 568
	if handing then -- 568
		local prog = clamp01(1 - ctx.view.craftBench.justCraftedTimer) -- 574
		local midX = cam:sx(soldier.x + f * (22 - prog * 10)) -- 575
		local midY = cam:sy( -- 576
			soldier.y + 44 + math.sin(prog * math.pi) * 5, -- 576
			soldier.depth -- 576
		) -- 576
		local gunClip = ctx.view.craftBench.equippedWeapon == "echo_gun" and "craft_echo_gun" or "craft_lantern_gun" -- 577
		local gunW = cam:len(38) -- 578
		local gunH = cam:len(14) -- 579
		if not worldArt:tryPlacePath( -- 579
			"assets/art/vfx_craft_art.clip|" .. gunClip, -- 580
			"carry_bench_gun", -- 580
			midX, -- 580
			midY, -- 580
			gunW, -- 580
			gunH, -- 580
			{ -- 580
				anchorX = 0.5, -- 581
				anchorY = 0.5, -- 582
				preserveAspect = true, -- 583
				facing = f, -- 584
				smooth = true, -- 585
				layer = depthEnabled and depthOrder(soldier.depth, 6) or 6 -- 586
			} -- 586
		) then -- 586
			local gunLen = cam:len(22) -- 588
			fgDraw:drawSegment( -- 589
				Vec2(midX - f * gunLen * 0.4, midY - 2), -- 589
				Vec2(midX + f * gunLen * 0.25, midY + 1), -- 589
				3.2, -- 589
				Color(108, 74, 52, 255) -- 589
			) -- 589
			fgDraw:drawSegment( -- 590
				Vec2(midX + f * gunLen * 0.1, midY + 1), -- 590
				Vec2(midX + f * gunLen * 0.65, midY + 3), -- 590
				1.8, -- 590
				Color(148, 144, 134, 245) -- 590
			) -- 590
		end -- 590
		fillRadialGlow( -- 592
			fgGlow, -- 592
			midX, -- 592
			midY, -- 592
			cam:len(15), -- 592
			cam:len(11), -- 592
			toColor(PALETTE.amberCore, 72), -- 592
			Color(244, 234, 214, 0), -- 592
			10 -- 592
		) -- 592
	end -- 592
	return partnerPlaced -- 594
end -- 528
function ____exports.createCarryPosePlugin() -- 598
	return __TS__New(____exports.CarryPosePlugin) -- 599
end -- 598
return ____exports -- 598