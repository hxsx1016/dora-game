-- [ts]: actors.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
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
local overlapsDepth = ____depth.overlapsDepth -- 7
local ____occlusion = require("Script.watch.fe.occlusion") -- 8
local depthOrder = ____occlusion.depthOrder -- 8
local ____theme = require("Script.watch.fe.theme") -- 12
local PALETTE = ____theme.PALETTE -- 12
local drawDiamond = ____theme.drawDiamond -- 12
local fillRadialGlow = ____theme.fillRadialGlow -- 12
local toColor = ____theme.toColor -- 12
local function strideAt(actor) -- 38
	return { -- 39
		actor = actor, -- 39
		x = actor.x, -- 39
		depth = actor.depth, -- 39
		speed = 0, -- 39
		cycle = 0, -- 39
		sampledCycle = 0, -- 39
		sinceSample = 0, -- 39
		effort = 0 -- 39
	} -- 39
end -- 38
local RUN_START_T = 0.1 -- 42
local RUN_STOP_T = 0.13 -- 43
local function advanceStride(stride, steps, dt) -- 45
	local a = stride.actor -- 46
	local distance = 0 -- 47
	if steps > 0 then -- 47
		local dx = a.x - stride.x -- 49
		local depth = a.depth - stride.depth -- 50
		distance = math.sqrt(dx * dx + depth * depth) -- 51
		local speed = distance / (steps * STEP) -- 52
		stride.speed = speed <= 380 and speed or 0 -- 53
		stride.x = a.x -- 54
		stride.depth = a.depth -- 55
		stride.sinceSample = 0 -- 56
	else -- 56
		stride.sinceSample = math.min(STEP, stride.sinceSample + dt) -- 58
	end -- 58
	if not a.alive or not a.onGround or a.crouch or a.covered or a.rollT > 0 then -- 58
		stride.effort = 0 -- 61
		return -- 62
	end -- 62
	if stride.speed > 8 then -- 62
		stride.effort = math.min(1, stride.effort + dt / RUN_START_T) -- 65
		local strideLength = a.h * (a.w <= 28 and 1.4 or 1.32) -- 66
		stride.sampledCycle = (stride.sampledCycle + distance / strideLength) % 1 -- 67
		stride.cycle = (stride.sampledCycle + stride.speed * stride.sinceSample / strideLength) % 1 -- 69
	else -- 69
		stride.effort = math.max(0, stride.effort - dt / RUN_STOP_T) -- 71
	end -- 71
end -- 45
local DUST_LIFE = 0.23 -- 75
local FALL_KNEES_T = 0.063 -- 76
local FALL_BRACE_T = 0.168 -- 77
local FALL_SHOULDER_T = 0.245 -- 78
local FALL_REST_T = 0.365 -- 79
local FALL_DUST_T = 0.24 -- 80
local FALL_SETTLED_T = FALL_SHOULDER_T + FALL_DUST_T -- 81
____exports.ActorsRenderer = __TS__Class() -- 83
local ActorsRenderer = ____exports.ActorsRenderer -- 83
ActorsRenderer.name = "ActorsRenderer" -- 83
function ActorsRenderer.prototype.____constructor(self) -- 83
	self.slideDust = {} -- 84
	self.dustCooldown = 0 -- 85
	self.slideDuration = 0 -- 86
	self.slideRemainder = 0 -- 87
	self.strideTick = 0 -- 88
	self.animTime = 0 -- 91
	self.previousHp = 3 -- 92
	self.previousAxle = 0 -- 93
	self.cartMoving = false -- 94
	self.previousBottle = false -- 95
	self.hitUntil = -1 -- 97
	self.throwUntil = -1 -- 98
	self.shotUntil = -1 -- 99
	self.enemyLastX = {} -- 101
	self.enemyFalls = {} -- 102
end -- 83
function ActorsRenderer.prototype.reset(self, p) -- 104
	self.slideDust = {} -- 105
	self.dustCooldown = 0 -- 106
	self.slideDuration = 0 -- 107
	self.slideRemainder = 0 -- 108
	self.strideTick = p.ticks -- 109
	self.playerStride = strideAt(p.player) -- 110
	self.partnerStride = strideAt(p.partner) -- 111
	self.animTime = 0 -- 112
	self.previousHp = p.hp -- 113
	self.previousAxle = p.cartAxle -- 114
	self.cartMoving = false -- 115
	self.previousBottle = p.hasBottle -- 116
	self.previousTrace = p.trace -- 117
	self.hitUntil = -1 -- 118
	self.throwUntil = -1 -- 119
	self.shotUntil = -1 -- 120
	self.enemyLastX = {} -- 121
	self.enemyFalls = {} -- 122
end -- 104
function ActorsRenderer.prototype.update(self, dt, p, events) -- 126
	self.animTime = self.animTime + dt -- 127
	self:startEnemyFalls(p, events) -- 128
	if p.hp < self.previousHp or p.gateNeedConfirm then -- 128
		self.hitUntil = p.ticks + 14 -- 130
	end -- 130
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 130
		self.throwUntil = p.ticks + 12 -- 133
	end -- 133
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 133
		self.shotUntil = p.ticks + 7 -- 136
	end -- 136
	self.cartMoving = math.abs(p.cartAxle - self.previousAxle) > 0.01 -- 138
	self.previousAxle = p.cartAxle -- 139
	self.previousHp = p.hp -- 140
	self.previousBottle = p.hasBottle -- 141
	self.previousTrace = p.trace -- 142
	local ____opt_0 = self.playerStride -- 142
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 142
		self.playerStride = strideAt(p.player) -- 144
	end -- 144
	local ____opt_2 = self.partnerStride -- 144
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 144
		self.partnerStride = strideAt(p.partner) -- 147
	end -- 147
	local steps = math.max(0, p.ticks - self.strideTick) -- 149
	advanceStride(self.playerStride, steps, dt) -- 150
	advanceStride(self.partnerStride, steps, dt) -- 151
	self.strideTick = p.ticks -- 152
	self:updateSlide(dt, steps, p, self.playerStride.speed) -- 153
end -- 126
function ActorsRenderer.prototype.startEnemyFalls(self, p, events) -- 156
	for ____, event in ipairs(events) do -- 157
		do -- 157
			if event.name ~= "shotResolved" or event.data.hit ~= true or event.data.shield == true then -- 157
				goto __continue18 -- 159
			end -- 159
			local index = event.data.enemyIndex -- 161
			if type(index) ~= "number" or index < 0 or index >= #p.enemies then -- 161
				goto __continue18 -- 163
			end -- 163
			local enemy = p.enemies[index + 1] -- 165
			if not enemy.alive and enemy.kind ~= "target" then -- 165
				enemy.facing = enemy.facing or (p.player.x >= enemy.x and 1 or -1) -- 167
				self.enemyFalls[index] = {enemy = enemy, startedAt = self.animTime} -- 168
			end -- 168
		end -- 168
		::__continue18:: -- 168
	end -- 168
end -- 156
function ActorsRenderer.prototype.slidePhase(self, a) -- 173
	local remaining = math.max(0, a.rollT - self.slideRemainder) -- 174
	return self.slideDuration > 0 and 1 - remaining / self.slideDuration or 0 -- 175
end -- 173
function ActorsRenderer.prototype.updateSlide(self, dt, steps, p, speed) -- 178
	local a = p.player -- 179
	if not p.childMode and a.rollT > 0 then -- 179
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 182
			0, -- 183
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 183
		) -- 183
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 184
		local progress = self:slidePhase(a) -- 185
		self.dustCooldown = self.dustCooldown - dt -- 186
		if a.onGround and speed > 8 and progress >= 0.16 and progress < 0.77 and self.dustCooldown <= 0 then -- 186
			local ____self_slideDust_4 = self.slideDust -- 186
			____self_slideDust_4[#____self_slideDust_4 + 1] = { -- 188
				x = a.x + a.facing * a.h * 0.34, -- 189
				y = a.y, -- 190
				depth = a.depth, -- 191
				facing = a.facing, -- 192
				life = DUST_LIFE -- 193
			} -- 193
			self.dustCooldown = 0.038 -- 195
		end -- 195
	else -- 195
		self.slideDuration = 0 -- 198
		self.slideRemainder = 0 -- 199
		self.dustCooldown = 0 -- 200
	end -- 200
	local write = 0 -- 202
	for ____, dust in ipairs(self.slideDust) do -- 203
		dust.life = dust.life - dt -- 204
		if dust.life > 0 then -- 204
			self.slideDust[write + 1] = dust -- 206
			write = write + 1 -- 207
		end -- 207
	end -- 207
	__TS__ArraySetLength(self.slideDust, write) -- 207
end -- 178
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 213
	self:drawSlideDust(fgGlow, cam) -- 221
	local i = 0 -- 224
	do -- 224
		i = 0 -- 225
		while i < #p.enemies do -- 225
			self:drawEnemy( -- 226
				fgDraw, -- 226
				fgGlow, -- 226
				assets, -- 226
				p.enemies[i + 1], -- 226
				i, -- 226
				p, -- 226
				cam -- 226
			) -- 226
			i = i + 1 -- 225
		end -- 225
	end -- 225
	if p.room.key == "village" and p.room.scavenger ~= nil then -- 225
		self:drawScavenger( -- 231
			fgDraw, -- 231
			fgGlow, -- 231
			assets, -- 231
			p, -- 231
			cam -- 231
		) -- 231
	end -- 231
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 231
		self:drawDog( -- 236
			fgDraw, -- 236
			fgGlow, -- 236
			assets, -- 236
			p, -- 236
			cam -- 236
		) -- 236
	end -- 236
	if p.partner.alive and p:isPartyActorVisible(p.partner) and not (pose and pose.partner) then -- 236
		local partnerIsChild = p.partner.w <= 28 -- 241
		if partnerIsChild then -- 241
			self:drawXiaoman( -- 243
				fgDraw, -- 243
				fgGlow, -- 243
				assets, -- 243
				p.partner, -- 243
				p, -- 243
				cam, -- 243
				false -- 243
			) -- 243
		else -- 243
			self:drawZhouShu( -- 245
				fgDraw, -- 245
				fgGlow, -- 245
				assets, -- 245
				p.partner, -- 245
				p, -- 245
				cam, -- 245
				false -- 245
			) -- 245
		end -- 245
	end -- 245
	if p.player.alive and p:isPartyActorVisible(p.player) then -- 245
		if p.childMode then -- 245
			self:drawXiaoman( -- 252
				fgDraw, -- 252
				fgGlow, -- 252
				assets, -- 252
				p.player, -- 252
				p, -- 252
				cam, -- 252
				true -- 252
			) -- 252
		else -- 252
			self:drawZhouShu( -- 254
				fgDraw, -- 254
				fgGlow, -- 254
				assets, -- 254
				p.player, -- 254
				p, -- 254
				cam, -- 254
				true, -- 254
				pose and pose.player -- 254
			) -- 254
		end -- 254
	end -- 254
end -- 213
function ActorsRenderer.prototype.drawSlideDust(self, draw, cam) -- 259
	for ____, dust in ipairs(self.slideDust) do -- 260
		local alpha = dust.life / DUST_LIFE -- 261
		local spread = 1 - alpha -- 262
		local x = cam:sx(dust.x - dust.facing * spread * 17) -- 263
		local y = cam:sy(dust.y + 1.5 + spread * 2, dust.depth) -- 264
		draw:drawEllipse( -- 265
			Vec2(x, y), -- 265
			cam:len(5 + spread * 7), -- 265
			cam:len(1.5 + spread * 2), -- 265
			Color(166, 147, 124, 170 * alpha) -- 266
		) -- 266
		draw:drawDot( -- 267
			Vec2( -- 267
				x - dust.facing * cam:len(3), -- 267
				y + cam:len(4) -- 267
			), -- 267
			cam:len(1.1), -- 268
			Color(195, 174, 148, 135 * alpha) -- 268
		) -- 268
	end -- 268
end -- 259
function ActorsRenderer.prototype.supportGroundY(self, p, a) -- 273
	local half = a.w * 0.5 -- 274
	local g = 0 -- 275
	local i = 0 -- 276
	do -- 276
		i = 0 -- 277
		while i < #p.room.floors do -- 277
			local f = p.room.floors[i + 1] -- 278
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g then -- 278
				g = f.y -- 280
			end -- 280
			i = i + 1 -- 277
		end -- 277
	end -- 277
	do -- 277
		i = 0 -- 283
		while i < #p.boxes do -- 283
			do -- 283
				local b = p.boxes[i + 1] -- 284
				if b.broken == true or b.hidden == true or b.soft == true then -- 284
					goto __continue50 -- 286
				end -- 286
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 286
					g = b.y1 -- 290
				end -- 290
			end -- 290
			::__continue50:: -- 290
			i = i + 1 -- 283
		end -- 283
	end -- 283
	return g -- 293
end -- 273
function ActorsRenderer.prototype.drawZhouShu(self, fgDraw, fgGlow, assets, a, p, cam, isControlled, bodyPlaced) -- 297
	if bodyPlaced == nil then -- 297
		bodyPlaced = false -- 305
	end -- 305
	local cx = cam:sx(a.x) -- 307
	local by = cam:sy(a.y, a.depth) -- 308
	local depthEnabled = p.room.depth ~= nil -- 309
	local shadowY = depthEnabled and not a.onGround and cam:sy( -- 310
		self:supportGroundY(p, a), -- 310
		a.depth -- 310
	) or by -- 310
	local H = cam:len(a.h) -- 311
	local W = cam:len(a.w) -- 312
	local f = a.facing -- 313
	local speed = math.max( -- 314
		math.abs(a.vx), -- 314
		math.abs(a.depthSpeed) -- 314
	) -- 314
	local slot = "soldier_idle" -- 316
	local height = H -- 317
	local frame = 0 -- 318
	local facing = f -- 319
	local step = math.floor(self.animTime * 10) -- 320
	local ____isControlled_9 -- 321
	if isControlled then -- 321
		____isControlled_9 = self.playerStride -- 321
	else -- 321
		____isControlled_9 = self.partnerStride -- 321
	end -- 321
	local gait = ____isControlled_9 -- 321
	if isControlled and p.ticks < self.hitUntil then -- 321
		slot = "soldier_hit" -- 323
	elseif a.rollT > 0 then -- 323
		slot = "soldier_slide" -- 325
		local progress = self:slidePhase(a) -- 326
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 327
	elseif p.phase == "prologue-give" then -- 327
		slot = "soldier_offer" -- 329
		height = height * 0.75 -- 330
		facing = p.partner.x >= a.x and 1 or -1 -- 331
	elseif isControlled and p.gripping then -- 331
		slot = "soldier_push" -- 333
		frame = self.cartMoving and step or 0 -- 334
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 335
		height = height * 0.91 -- 336
	elseif isControlled and p.escort.state == "calming" then -- 336
		slot = "soldier_knock" -- 338
		local calm = p.escort.calmTick -- 339
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 340
		height = height * 0.76 -- 341
	else -- 341
		local ____temp_12 = p.phase == "gate-send" -- 342
		if ____temp_12 then -- 342
			local ____opt_10 = p.room.story -- 342
			____temp_12 = (____opt_10 and ____opt_10.gate) ~= nil -- 342
		end -- 342
		if ____temp_12 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 342
			slot = "soldier_hold" -- 344
			height = height * 1.11 -- 345
		elseif isControlled and p.ticks < self.shotUntil then -- 345
			local running = speed > 8 -- 347
			slot = running and "soldier_fire_move" or "soldier_fire" -- 348
			frame = running and step or 0 -- 349
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 350
		elseif a.covered or isControlled and p.coverHug then -- 350
			slot = "soldier_cover" -- 352
			height = height * 0.77 -- 353
		elseif (gait and gait.speed or 0) > 8 then -- 353
			slot = "soldier_run" -- 355
			frame = step -- 356
		end -- 356
	end -- 356
	local pose = { -- 358
		facing = facing, -- 359
		frame = frame, -- 359
		layer = depthEnabled and depthOrder(a.depth, 4) or 4 -- 359
	} -- 359
	local sliding = not bodyPlaced and slot == "soldier_slide" and assets:tryPlaceSlide( -- 361
		"actor_soldier", -- 362
		cx, -- 362
		by, -- 362
		W, -- 362
		height, -- 362
		self:slidePhase(a), -- 362
		pose -- 362
	) -- 362
	local running = not bodyPlaced and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 363
		"soldier", -- 365
		"actor_soldier", -- 365
		cx, -- 365
		by, -- 365
		W, -- 365
		height, -- 365
		gait.cycle, -- 365
		pose, -- 365
		gait.effort -- 365
	) -- 365
	if bodyPlaced or sliding or running or assets:tryPlace( -- 365
		slot, -- 366
		"actor_soldier", -- 366
		cx, -- 366
		by, -- 366
		W, -- 366
		height, -- 366
		pose -- 366
	) then -- 366
		if p:isPartyActorVisible(a) then -- 366
			fgDraw:drawEllipse( -- 368
				Vec2(cx, shadowY + 1), -- 368
				W * 0.54, -- 368
				4, -- 368
				Color(12, 11, 13, 145) -- 368
			) -- 368
		end -- 368
		return -- 370
	end -- 370
	if p:isPartyActorVisible(a) then -- 370
		fgDraw:drawEllipse( -- 375
			Vec2(cx, shadowY + 1), -- 375
			H * 0.24, -- 375
			4.5, -- 375
			Color(3, 5, 10, 175) -- 375
		) -- 375
	end -- 375
	local walking = speed > 10 and a.onGround -- 378
	local stride = walking and math.sin(self.animTime * 12.5) or 0 -- 379
	local bob = walking and math.abs(math.cos(self.animTime * 12.5)) * 3.5 or math.sin(self.animTime * 2.6) * 1.4 -- 380
	local calming = not p.childMode and p.escort.state == "calming" -- 381
	local rolling = a.rollT > 0 -- 382
	local crouching = a.covered or calming or rolling -- 383
	local bodyH = rolling and H * 0.62 or (crouching and H * 0.82 or H) -- 386
	local lean = rolling and f * H * 0.14 or (p.gripping and f * H * 0.1 or (walking and f * 6 or f * 2)) -- 387
	local sw = H * 0.115 -- 388
	local hipY = by + bodyH * 0.44 + bob * 0.4 -- 391
	local kneeY = by + bodyH * 0.23 -- 392
	local stepX = stride * H * 0.15 -- 393
	local legDark = Color(14, 21, 34, 255) -- 394
	local legFront = Color(26, 38, 58, 255) -- 395
	local bkX = cx - f * 4 - stepX * 0.5 -- 397
	local bfX = cx - f * 8 - stepX -- 398
	fgDraw:drawSegment( -- 399
		Vec2(cx - f * 3, hipY), -- 399
		Vec2(bkX, kneeY), -- 399
		H * 0.044, -- 399
		legDark -- 399
	) -- 399
	fgDraw:drawSegment( -- 400
		Vec2(bkX, kneeY), -- 400
		Vec2(bfX, by + 3), -- 400
		H * 0.038, -- 400
		legDark -- 400
	) -- 400
	local fkX = cx + f * 6 + stepX * 0.55 -- 402
	local ffX = cx + f * 7 + stepX -- 403
	fgDraw:drawSegment( -- 404
		Vec2(cx + f * 3, hipY), -- 404
		Vec2(fkX, kneeY), -- 404
		H * 0.048, -- 404
		legFront -- 404
	) -- 404
	fgDraw:drawSegment( -- 405
		Vec2(fkX, kneeY), -- 405
		Vec2(ffX, by + 3), -- 405
		H * 0.042, -- 405
		legFront -- 405
	) -- 405
	fgDraw:drawSegment( -- 407
		Vec2(ffX - f * 2, by + 3), -- 407
		Vec2(ffX + f * 9, by + 3), -- 407
		3.4, -- 407
		Color(42, 60, 86, 255) -- 407
	) -- 407
	local shY = by + bodyH * 0.8 + bob -- 410
	local coatDrag = -f * (walking and 24 or (rolling and 34 or 14)) + math.sin(self.animTime * 4.4) * 4 -- 411
	fgDraw:drawPolygon( -- 412
		{ -- 412
			Vec2(cx - f * sw * 0.75 + lean * 0.5, shY - 6), -- 413
			Vec2(cx + f * sw * 0.35 + lean * 0.5, hipY + 4), -- 414
			Vec2(cx - f * sw * 0.25 + coatDrag * 0.45, by + bodyH * 0.16), -- 415
			Vec2(cx - f * sw * 1.15 + coatDrag, by + bodyH * 0.22) -- 416
		}, -- 416
		Color(16, 26, 42, 248), -- 417
		1.2, -- 417
		Color(64, 118, 164, 195) -- 417
	) -- 417
	fgDraw:drawPolygon( -- 420
		{ -- 420
			Vec2(cx - sw * 0.62 + lean * 0.45, hipY), -- 421
			Vec2(cx + sw * 0.62 + lean * 0.45, hipY), -- 422
			Vec2(cx + sw * 1.05 + lean, shY), -- 423
			Vec2(cx - sw * 0.98 + lean, shY) -- 424
		}, -- 424
		Color(24, 38, 60, 255), -- 425
		1.3, -- 425
		toColor(PALETTE.rimSilver, 190) -- 425
	) -- 425
	fgDraw:drawSegment( -- 427
		Vec2(cx - sw * 0.7 + lean, shY - 2), -- 428
		Vec2(cx + sw * 0.5 + lean * 0.5, hipY + 6), -- 429
		2.4, -- 430
		Color(173, 155, 125, 225) -- 431
	) -- 431
	fgDraw:drawPolygon( -- 433
		{ -- 433
			Vec2(cx - sw * 1.18 + lean, shY - 6), -- 434
			Vec2(cx + sw * 1.12 + lean, shY - 3), -- 435
			Vec2(cx + sw * 0.9 + lean, shY + 5), -- 436
			Vec2(cx - sw * 0.95 + lean, shY + 4) -- 437
		}, -- 437
		Color(99, 105, 103, 248) -- 438
	) -- 438
	local headR = H * 0.088 -- 441
	local headX = cx + lean + f * 3 -- 442
	local headY = shY + headR * 1.35 -- 443
	fgDraw:drawCircle( -- 444
		Vec2(headX, headY - headR * 0.12), -- 444
		headR * 0.86, -- 444
		Color(181, 139, 106, 255) -- 444
	) -- 444
	fgDraw:drawEllipse( -- 445
		Vec2(headX, headY + headR * 0.5), -- 445
		headR * 1.12, -- 445
		headR * 0.72, -- 445
		Color(66, 73, 76, 255) -- 445
	) -- 445
	fgDraw:drawSegment( -- 446
		Vec2(headX - headR, headY + 1), -- 446
		Vec2(headX + headR, headY + 1), -- 446
		1.6, -- 447
		Color(97, 103, 101, 255) -- 447
	) -- 447
	fgDraw:drawSegment( -- 448
		Vec2(headX, headY + headR), -- 448
		Vec2(headX - f * headR * 0.38, headY + headR * 1.48), -- 448
		1.6, -- 449
		Color(177, 78, 51, 255) -- 449
	) -- 449
	if isControlled and not calming and not rolling and not p.gripping then -- 449
		local gunPivotX = cx + lean + f * sw * 0.35 -- 453
		local gunPivotY = shY - bodyH * 0.1 -- 454
		local aimDx = f -- 455
		local aimDy = 0 -- 456
		if p.aimX > 0 or p.aimY > 0 then -- 456
			aimDx = p.aimX - gunPivotX -- 458
			aimDy = p.aimY - gunPivotY -- 459
			local dLen = math.sqrt(aimDx * aimDx + aimDy * aimDy) -- 460
			if dLen > 4 then -- 460
				aimDx = aimDx / dLen -- 462
				aimDy = aimDy / dLen -- 463
			end -- 463
		end -- 463
		local barrelLen = H * 0.34 -- 466
		local tipX = gunPivotX + aimDx * barrelLen -- 467
		local tipY = gunPivotY + aimDy * barrelLen -- 468
		local stockX = gunPivotX - aimDx * (H * 0.08) -- 469
		local stockY = gunPivotY - aimDy * (H * 0.08) -- 470
		fgDraw:drawSegment( -- 472
			Vec2(cx + lean, shY - 5), -- 472
			Vec2(gunPivotX + aimDx * 14, gunPivotY + aimDy * 14 - 4), -- 472
			3.6, -- 472
			Color(26, 40, 62, 255) -- 472
		) -- 472
		fgDraw:drawSegment( -- 473
			Vec2(stockX, stockY), -- 473
			Vec2(gunPivotX + aimDx * barrelLen * 0.62, gunPivotY + aimDy * barrelLen * 0.62), -- 473
			3.8, -- 473
			Color(105, 71, 50, 255) -- 473
		) -- 473
		fgDraw:drawSegment( -- 474
			Vec2(gunPivotX, gunPivotY), -- 474
			Vec2(tipX, tipY), -- 474
			1.8, -- 474
			Color(145, 140, 128, 245) -- 474
		) -- 474
	elseif calming then -- 474
		fgDraw:drawSegment( -- 476
			Vec2(cx + lean, shY - 6), -- 476
			Vec2(cx + f * sw * 2.1, shY - 14), -- 476
			3, -- 476
			Color(196, 222, 240, 235) -- 476
		) -- 476
		fgGlow:drawDot( -- 477
			Vec2(cx + f * sw * 2.15, shY - 14), -- 477
			3.6, -- 477
			toColor(PALETTE.amber, 225) -- 477
		) -- 477
	end -- 477
end -- 297
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 483
	local cx = cam:sx(a.x) -- 492
	local by = cam:sy(a.y, a.depth) -- 493
	local depthEnabled = p.room.depth ~= nil -- 494
	local shadowY = depthEnabled and not a.onGround and cam:sy( -- 495
		self:supportGroundY(p, a), -- 495
		a.depth -- 495
	) or by -- 495
	local H = cam:len(a.h) -- 496
	local W = cam:len(a.w) -- 497
	local f = a.facing -- 498
	local speed = math.max( -- 499
		math.abs(a.vx), -- 499
		math.abs(a.depthSpeed) -- 499
	) -- 499
	local ____isControlled_15 -- 500
	if isControlled then -- 500
		____isControlled_15 = self.playerStride -- 500
	else -- 500
		____isControlled_15 = self.partnerStride -- 500
	end -- 500
	local gait = ____isControlled_15 -- 500
	local afraid = not isControlled and p.escort.fear > 0 -- 502
	local slot = "child_idle" -- 503
	local height = H -- 504
	local frame = 0 -- 505
	local step = math.floor(self.animTime * 10) -- 506
	local nearCover = __TS__ArraySome( -- 507
		p.room.solids, -- 507
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 507
			math.abs(a.x - solid.x), -- 510
			math.abs(a.x - solid.x - solid.w) -- 510
		) <= 30 end -- 510
	) -- 510
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 510
		slot = "child_knock" -- 513
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 513
		slot = "child_offer" -- 516
	elseif isControlled and p.ticks < self.throwUntil then -- 516
		slot = "child_throw" -- 518
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 518
		slot = "child_aim" -- 520
	elseif isControlled and p.gripping then -- 520
		slot = "child_pull" -- 522
		frame = self.cartMoving and step or 0 -- 523
	elseif afraid and p.escort.state == "frozen" then -- 523
		slot = "child_fear" -- 525
		height = height * 0.74 -- 526
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 526
		slot = "child_peek" -- 529
		height = height * 0.83 -- 530
	elseif a.crouch then -- 530
		slot = "child_crouch" -- 532
		frame = speed > 8 and step or 0 -- 533
	elseif (gait and gait.speed or 0) > 8 then -- 533
		slot = "child_run" -- 535
		frame = step -- 536
	end -- 536
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 538
	local pose = { -- 539
		facing = facing, -- 540
		frame = frame, -- 540
		layer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 540
	} -- 540
	local running = (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 542
		"child", -- 544
		"actor_child", -- 544
		cx, -- 544
		by, -- 544
		W, -- 544
		height, -- 544
		gait.cycle, -- 544
		pose, -- 544
		gait.effort -- 544
	) -- 544
	if running or assets:tryPlace( -- 544
		slot, -- 545
		"actor_child", -- 545
		cx, -- 545
		by, -- 545
		W, -- 545
		height, -- 545
		pose -- 545
	) then -- 545
		fgDraw:drawEllipse( -- 546
			Vec2(cx, shadowY + 1), -- 546
			W * 0.48, -- 546
			3, -- 546
			Color(12, 11, 13, 125) -- 546
		) -- 546
		if afraid then -- 546
			self:drawFear(fgGlow, p, cx, by + height + 14) -- 548
		end -- 548
		return -- 550
	end -- 550
	local jitter = not isControlled and p.escort.state == "frozen" and math.sin(self.animTime * 42) * 2.2 or 0 -- 553
	local x = cx + jitter -- 554
	local fullRef = a.crouch and H * 1.35 or H -- 556
	local cw = fullRef * 0.16 -- 557
	fgDraw:drawEllipse( -- 560
		Vec2(x, shadowY + 1), -- 560
		cw * 1.15, -- 560
		3.6, -- 560
		Color(4, 6, 10, 155) -- 560
	) -- 560
	local walking = speed > 6 and a.onGround -- 562
	local stride = walking and math.sin(self.animTime * 11) or 0 -- 563
	local bob = walking and math.abs(math.cos(self.animTime * 11)) * 2.8 or math.sin(self.animTime * 2.8) * 1.1 -- 564
	local hipY = by + H * 0.3 -- 567
	local legSwing = stride * cw * 0.85 -- 568
	fgDraw:drawSegment( -- 569
		Vec2(x - 2, hipY), -- 569
		Vec2(x - legSwing, by + 2), -- 569
		math.max(2.6, cw * 0.22), -- 569
		Color(34, 30, 38, 255) -- 569
	) -- 569
	fgDraw:drawSegment( -- 570
		Vec2(x + 2, hipY), -- 570
		Vec2(x + legSwing, by + 2), -- 570
		math.max(2.8, cw * 0.24), -- 570
		Color(52, 46, 56, 255) -- 570
	) -- 570
	local cloakTopY = by + H * (a.crouch and 0.68 or 0.74) + bob -- 573
	local cloakBotY = by + H * 0.2 -- 574
	local cloakDrag = -f * (walking and 14 or 6) + math.sin(self.animTime * 3.8) * 2.8 -- 575
	fgDraw:drawPolygon( -- 576
		{ -- 576
			Vec2(x - cw * 1.05 + cloakDrag * 0.45, cloakBotY), -- 577
			Vec2(x + cw * 0.92, cloakBotY), -- 578
			Vec2(x + cw * 0.62, cloakTopY), -- 579
			Vec2(x - cw * 0.68, cloakTopY) -- 580
		}, -- 580
		Color(214, 166, 94, 255), -- 581
		1.3, -- 581
		Color(252, 232, 192, 225) -- 581
	) -- 581
	fgDraw:drawPolygon( -- 582
		{ -- 582
			Vec2(x - cw * 0.92 + cloakDrag * 0.38, cloakBotY + 2), -- 583
			Vec2(x - f * cw * 0.12, cloakBotY + 2), -- 584
			Vec2(x - f * cw * 0.18, cloakTopY - 3), -- 585
			Vec2(x - cw * 0.6, cloakTopY - 2) -- 586
		}, -- 586
		Color(148, 108, 56, 215) -- 587
	) -- 587
	fgDraw:drawSegment( -- 588
		Vec2(x - cw * 0.98 + cloakDrag * 0.42, cloakBotY + 3), -- 588
		Vec2(x + cw * 0.88, cloakBotY + 3), -- 588
		1.8, -- 588
		toColor(PALETTE.amberCore, 200) -- 588
	) -- 588
	local scarfY = cloakTopY - 2 -- 591
	local smidX = x - f * cw * 0.95 + cloakDrag * 0.55 -- 592
	local smidY = scarfY - 6 + math.sin(self.animTime * 4.5) * 2.5 -- 593
	local sendX = x - f * cw * 1.65 + cloakDrag -- 594
	local sendY = scarfY - 12 + math.cos(self.animTime * 4.8) * 3.5 -- 595
	fgDraw:drawQuadraticBezier( -- 596
		Vec2(x - f * cw * 0.3, scarfY), -- 596
		Vec2(smidX, smidY), -- 596
		Vec2(sendX, sendY), -- 596
		2.8, -- 596
		toColor(PALETTE.amberCore, 235) -- 596
	) -- 596
	local headR = fullRef * (a.crouch and 0.118 or 0.126) -- 599
	local headX = x + f * (a.crouch and 5 or 2) -- 600
	local headY = math.min(by + H - headR - 1, cloakTopY + headR * 0.92) -- 601
	fgDraw:drawCircle( -- 602
		Vec2(headX, headY), -- 602
		headR, -- 602
		Color(240, 222, 198, 255) -- 602
	) -- 602
	fgDraw:drawPolygon( -- 604
		{ -- 604
			Vec2(headX - f * headR * 1.28, headY - headR * 0.72), -- 605
			Vec2(headX - f * headR * 1.48, headY + headR * 0.35), -- 606
			Vec2(headX - f * headR * 0.25, headY + headR * 1.15), -- 607
			Vec2(headX + f * headR * 0.68, headY + headR * 0.82), -- 608
			Vec2(headX - f * headR * 0.18, headY + headR * 0.15), -- 609
			Vec2(headX - f * headR * 0.35, headY - headR * 0.78) -- 610
		}, -- 610
		Color(156, 114, 62, 248), -- 611
		1.1, -- 611
		Color(244, 214, 162, 200) -- 611
	) -- 611
	fgGlow:drawDot( -- 613
		Vec2(headX + f * headR * 0.45, headY + 1), -- 613
		2.2, -- 613
		toColor(PALETTE.amberCore) -- 613
	) -- 613
	local hasCompass = isControlled or p.room.key ~= "prologue" or p.phase ~= "prologue-wait" -- 616
	if hasCompass then -- 616
		local compX = x + f * cw * 0.65 -- 618
		local compY = by + H * 0.48 -- 619
		local glowPulse = 0.78 + 0.22 * math.sin(self.animTime * 3.2) -- 620
		fgGlow:drawDot( -- 621
			Vec2(compX, compY), -- 621
			2.6, -- 621
			toColor(PALETTE.amberCore, 250) -- 621
		) -- 621
		fillRadialGlow( -- 622
			fgGlow, -- 622
			compX, -- 622
			compY, -- 622
			26 * glowPulse, -- 622
			26 * glowPulse, -- 622
			Color(248, 206, 120, 78 * glowPulse), -- 622
			Color(248, 180, 72, 0), -- 622
			14 -- 622
		) -- 622
	end -- 622
	if afraid then -- 622
		self:drawFear(fgGlow, p, x, by + H + 16) -- 626
	end -- 626
	if isControlled and walking and not a.crouch and speed > 100 then -- 626
		local r = 10 + self.animTime * 32 % 24 -- 631
		fgGlow:drawRing( -- 632
			Vec2(x, by + 3), -- 632
			r, -- 632
			r + 1.5, -- 632
			Color(0, 0, 0, 0), -- 632
			1.1, -- 632
			toColor(PALETTE.amber, 95 * (1 - r / 36)) -- 632
		) -- 632
	end -- 632
end -- 483
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y) -- 636
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 637
	do -- 637
		local i = 0 -- 638
		while i < FEAR_MAX do -- 638
			local lit = i < p.escort.fear -- 639
			drawDiamond( -- 640
				fgGlow, -- 640
				x + (i - 1) * 13, -- 640
				y, -- 640
				4, -- 640
				5, -- 640
				toColor(lit and tint or PALETTE.steelDark, 215), -- 641
				1, -- 641
				toColor(tint, lit and 235 or 100) -- 641
			) -- 641
			i = i + 1 -- 638
		end -- 638
	end -- 638
end -- 636
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 645
	local x = cam:sx(e.x + f * 20) -- 646
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 647
	local dx = cam:sx(p.player.x) - x -- 648
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 649
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 650
	do -- 650
		local i = 0 -- 651
		while i < 8 do -- 651
			local a = length * i / 8 -- 652
			local b = length * (i + 1) / 8 -- 653
			fgGlow:drawSegment( -- 654
				Vec2(x + dx * a, y + dy * a), -- 654
				Vec2(x + dx * b, y + dy * b), -- 654
				1.3, -- 655
				Color(220, 120, 88, 210) -- 655
			) -- 655
			i = i + 2 -- 651
		end -- 651
	end -- 651
end -- 645
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 660
	if not e.alive and e.kind ~= "target" then -- 660
		self:drawEnemyFall( -- 670
			fgDraw, -- 670
			assets, -- 670
			e, -- 670
			index, -- 670
			p, -- 670
			cam -- 670
		) -- 670
		return -- 671
	end -- 671
	local cx = cam:sx(e.x) -- 674
	local depth = e.depth or 0 -- 675
	local by = cam:sy(e.y, depth) -- 676
	local H = cam:len(e.h) -- 677
	local W = cam:len(e.w) -- 678
	local f = e.alive and (p.player.x >= e.x and 1 or -1) or (e.facing or 1) -- 680
	if e.alive then -- 680
		e.facing = f -- 682
	end -- 682
	if e.kind == "target" then -- 682
		local targetLayer = p.room.depth == nil and 3 or depthOrder(depth, 3) -- 687
		fgDraw:drawEllipse( -- 688
			Vec2(cx, by + 1), -- 688
			W * 0.56, -- 688
			3.6, -- 688
			Color(12, 11, 13, 140) -- 688
		) -- 688
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 689
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 690
		if assets:tryPlacePath( -- 690
			"assets/art/props_ming.clip|target_dummy", -- 691
			"actor_target_" .. tostring(index), -- 691
			cx, -- 691
			by, -- 691
			H * 0.82, -- 691
			H * 0.96, -- 691
			{ -- 691
				anchorX = 0.5, -- 692
				anchorY = 0, -- 693
				preserveAspect = true, -- 694
				angle = angle, -- 695
				color = tint, -- 696
				opacity = e.alive and 1 or 0.76, -- 697
				layer = targetLayer -- 698
			} -- 698
		) then -- 698
			return -- 700
		end -- 700
		local lean = not e.alive and f * cam:len(16) or (e.hitT > 0 and f * cam:len(8) or 0) -- 702
		local postTopY = by + H * (e.alive and 0.78 or 0.42) -- 703
		fgDraw:drawSegment( -- 704
			Vec2( -- 704
				cx - cam:len(9), -- 704
				by -- 704
			), -- 704
			Vec2(cx + lean * 0.4, postTopY), -- 704
			math.max( -- 704
				2, -- 704
				cam:len(3.2) -- 704
			), -- 704
			Color(92, 64, 42, 255) -- 704
		) -- 704
		fgDraw:drawSegment( -- 705
			Vec2( -- 705
				cx + cam:len(9), -- 705
				by -- 705
			), -- 705
			Vec2(cx + lean * 0.4, postTopY), -- 705
			math.max( -- 705
				2, -- 705
				cam:len(3.2) -- 705
			), -- 705
			Color(76, 52, 34, 255) -- 705
		) -- 705
		local discX = cx + lean -- 706
		local discY = by + H * (e.alive and 0.56 or 0.3) -- 707
		local discR = math.max( -- 708
			7, -- 708
			cam:len(13) -- 708
		) -- 708
		local hitTint = e.hitT > 0 or not e.alive -- 709
		fgDraw:drawCircle( -- 710
			Vec2(discX, discY), -- 710
			discR, -- 710
			hitTint and Color(214, 152, 116, 245) or Color(196, 174, 134, 250) -- 710
		) -- 710
		fgDraw:drawRing( -- 711
			Vec2(discX, discY), -- 711
			discR * 0.62, -- 711
			discR * 0.76, -- 711
			Color(0, 0, 0, 0), -- 711
			1.4, -- 711
			Color(62, 46, 34, 230) -- 711
		) -- 711
		fgDraw:drawCircle( -- 712
			Vec2(discX, discY), -- 712
			discR * 0.3, -- 712
			toColor(PALETTE.rouge, hitTint and 255 or 220) -- 712
		) -- 712
		return -- 713
	end -- 713
	local enemyLayer = p.room.depth == nil and 3 or depthOrder(depth, 3) -- 716
	local lastX = self.enemyLastX[index + 1] -- 719
	local moving = lastX ~= nil and math.abs(e.x - lastX) > 0.45 -- 720
	self.enemyLastX[index + 1] = e.x -- 721
	local slot = "enemy_hd_idle" -- 722
	local frame = 0 -- 723
	if e.hitT > 0 then -- 723
		slot = "enemy_hd_hit" -- 725
	elseif e.warnT > 0 and (e.kind == "gunner" or e.kind == "leader" or e.kind == nil) then -- 725
		slot = "enemy_hd_fire" -- 727
	elseif moving then -- 727
		slot = "enemy_hd_run" -- 729
		frame = math.floor(self.animTime * 9) % 2 -- 730
	end -- 730
	local tint = e.kind == "leader" and Color(255, 226, 214, 255) or (e.kind == "shield" and Color(240, 234, 226, 255) or Color(255, 255, 255, 255)) -- 732
	if assets:tryPlace( -- 732
		slot, -- 735
		"actor_enemy_" .. tostring(index), -- 735
		cx, -- 735
		by, -- 735
		W, -- 735
		H, -- 735
		{facing = f, frame = frame, layer = enemyLayer, color = tint} -- 735
	) then -- 735
		fgDraw:drawEllipse( -- 738
			Vec2(cx, by + 1), -- 738
			W * 0.58, -- 738
			3.8, -- 738
			Color(12, 11, 13, 145) -- 738
		) -- 738
		self:drawEnemyArchetypeGear( -- 739
			fgDraw, -- 739
			fgGlow, -- 739
			assets, -- 739
			e, -- 739
			index, -- 739
			cx, -- 739
			by, -- 739
			H, -- 739
			f, -- 739
			cam, -- 739
			enemyLayer + 1 -- 739
		) -- 739
		if e.warnT > 0 then -- 739
			self:drawEnemyWarning( -- 741
				fgGlow, -- 741
				e, -- 741
				p, -- 741
				cam, -- 741
				f -- 741
			) -- 741
		end -- 741
		return -- 743
	end -- 743
	local sw = H * 0.112 -- 746
	fgDraw:drawEllipse( -- 747
		Vec2(cx, by + 1), -- 747
		sw * 1.9, -- 747
		4, -- 747
		Color(4, 6, 10, 165) -- 747
	) -- 747
	local hipY = by + H * 0.44 -- 750
	local kneeY = by + H * 0.23 -- 751
	local shY = by + H * 0.79 -- 752
	fgDraw:drawSegment( -- 753
		Vec2(cx - 5, hipY), -- 753
		Vec2(cx - 7, kneeY), -- 753
		H * 0.044, -- 753
		Color(20, 16, 26, 255) -- 753
	) -- 753
	fgDraw:drawSegment( -- 754
		Vec2(cx - 7, kneeY), -- 754
		Vec2(cx - 8, by + 2), -- 754
		H * 0.038, -- 754
		Color(20, 16, 26, 255) -- 754
	) -- 754
	fgDraw:drawSegment( -- 755
		Vec2(cx + 5, hipY), -- 755
		Vec2(cx + 7, kneeY), -- 755
		H * 0.046, -- 755
		Color(28, 22, 36, 255) -- 755
	) -- 755
	fgDraw:drawSegment( -- 756
		Vec2(cx + 7, kneeY), -- 756
		Vec2(cx + 8, by + 2), -- 756
		H * 0.04, -- 756
		Color(28, 22, 36, 255) -- 756
	) -- 756
	fgDraw:drawPolygon( -- 758
		{ -- 758
			Vec2(cx - sw * 0.68, hipY), -- 759
			Vec2(cx + sw * 0.68, hipY), -- 760
			Vec2(cx + sw * 1.12, shY), -- 761
			Vec2(cx - sw * 1.12, shY) -- 762
		}, -- 762
		Color(111, 68, 55, 255), -- 763
		1.3, -- 763
		Color(143, 101, 66, 220) -- 763
	) -- 763
	fgDraw:drawPolygon( -- 764
		{ -- 764
			Vec2(cx - sw * 1.26, shY - 6), -- 765
			Vec2(cx + sw * 1.26, shY - 6), -- 766
			Vec2(cx + sw * 0.96, shY + 5), -- 767
			Vec2(cx - sw * 0.96, shY + 5) -- 768
		}, -- 768
		Color(98, 82, 62, 255) -- 769
	) -- 769
	local headR = H * 0.086 -- 771
	local headY = shY + headR * 1.32 -- 772
	fgDraw:drawCircle( -- 773
		Vec2(cx, headY), -- 773
		headR * 0.82, -- 773
		Color(187, 142, 103, 255) -- 773
	) -- 773
	fgDraw:drawPolygon( -- 774
		{ -- 774
			Vec2(cx - headR * 1.65, headY + headR * 0.22), -- 775
			Vec2(cx + headR * 1.65, headY + headR * 0.22), -- 776
			Vec2(cx - f * headR * 0.18, headY + headR * 1.22) -- 777
		}, -- 777
		Color(136, 105, 65, 255), -- 778
		1.1, -- 778
		Color(177, 145, 91, 220) -- 778
	) -- 778
	local gunX = cx + f * H * 0.34 -- 780
	local gunY = by + H * 0.69 -- 781
	fgDraw:drawSegment( -- 782
		Vec2(cx - f * 6, gunY - 2), -- 782
		Vec2(gunX, gunY), -- 782
		2.8, -- 782
		Color(118, 87, 61, 255) -- 782
	) -- 782
	self:drawEnemyArchetypeGear( -- 783
		fgDraw, -- 783
		fgGlow, -- 783
		assets, -- 783
		e, -- 783
		index, -- 783
		cx, -- 783
		by, -- 783
		H, -- 783
		f, -- 783
		cam, -- 783
		enemyLayer + 1 -- 783
	) -- 783
	if e.warnT > 0 then -- 783
		self:drawEnemyWarning( -- 785
			fgGlow, -- 785
			e, -- 785
			p, -- 785
			cam, -- 785
			f -- 785
		) -- 785
	end -- 785
end -- 660
function ActorsRenderer.prototype.drawEnemyFall(self, draw, assets, e, index, p, cam) -- 789
	local H = cam:len(e.h) -- 797
	local W = cam:len(e.w) -- 798
	local facing = e.facing or 1 -- 799
	local fall = self.enemyFalls[index] -- 800
	local elapsed = (fall and fall.enemy) == e and math.min(FALL_SETTLED_T, self.animTime - fall.startedAt) or FALL_SETTLED_T -- 801
	local depth = e.depth or 0 -- 802
	local road = p.room.depth -- 803
	local inset = road == nil and 0 or math.min(ACTOR_DEPTH_HALF, (road.max - road.min) * 0.5) -- 805
	local innerDepth = road == nil and depth or math.max( -- 806
		road.min + inset, -- 806
		math.min(road.max - inset, depth) -- 806
	) -- 806
	local brace = math.max( -- 807
		0, -- 807
		math.min(1, (elapsed - FALL_KNEES_T) / (FALL_BRACE_T - FALL_KNEES_T)) -- 807
	) -- 807
	local groundDepth = depth + (innerDepth - depth) * brace -- 808
	local groundY = cam:sy(e.y, groundDepth) -- 809
	local layer = road == nil and 2 or depthOrder(groundDepth, 2) -- 810
	local recoil = math.sin(math.pi * math.min(1, elapsed / FALL_KNEES_T)) * H * 0.035 -- 812
	local drift = math.max(0, (elapsed - FALL_KNEES_T) / (FALL_SETTLED_T - FALL_KNEES_T)) -- 813
	local x = cam:sx(e.x) + facing * (H * 0.093 * drift * (2 - drift) - recoil) -- 814
	local weight = math.max( -- 815
		0, -- 815
		math.min(1, (elapsed - FALL_KNEES_T) / (FALL_REST_T - FALL_KNEES_T)) -- 815
	) -- 815
	local shadowW = W * 0.53 * (1 - weight) + H * 0.43 * weight -- 816
	local shadowH = H * (0.045 - 0.01 * weight) -- 817
	draw:drawEllipse( -- 818
		Vec2(x, groundY + 1), -- 818
		shadowW, -- 818
		shadowH, -- 818
		Color(9, 10, 14, 115 + 50 * weight) -- 818
	) -- 818
	if elapsed >= FALL_SHOULDER_T then -- 818
		draw:drawEllipse( -- 820
			Vec2(x + facing * H * 0.1, groundY + 1), -- 820
			H * 0.23, -- 820
			H * 0.022, -- 820
			Color(8, 9, 12, 88) -- 820
		) -- 820
	end -- 820
	local key = "actor_enemy_" .. tostring(index) -- 823
	if elapsed < FALL_KNEES_T and assets:tryPlace( -- 823
		"enemy_hd_hit", -- 824
		key, -- 824
		x, -- 824
		groundY, -- 824
		W, -- 824
		H, -- 824
		{ -- 824
			facing = facing, -- 825
			layer = layer, -- 825
			color = Color(255, 239, 223, 255) -- 825
		} -- 825
	) then -- 825
		return -- 827
	end -- 827
	local frame = elapsed < FALL_BRACE_T and 0 or (elapsed < FALL_SHOULDER_T and 1 or (elapsed < FALL_REST_T and 2 or 3)) -- 830
	local tint = Color(255 - 30 * weight, 255 - 37 * weight, 255 - 45 * weight, 255) -- 831
	if not assets:tryPlace( -- 831
		"enemy_hd_fall", -- 832
		key, -- 832
		x, -- 832
		groundY, -- 832
		W, -- 832
		H, -- 832
		{frame = frame, facing = facing, layer = layer, color = tint} -- 832
	) and not assets:tryPlace( -- 832
		"enemy_hd_down", -- 833
		key, -- 833
		x, -- 833
		groundY, -- 833
		H * 0.88, -- 833
		H * 0.18, -- 833
		{facing = facing, layer = layer, color = tint} -- 833
	) then -- 833
		draw:drawEllipse( -- 834
			Vec2(x, groundY + H * 0.09), -- 834
			H * 0.43, -- 834
			H * 0.08, -- 834
			Color(42, 35, 38, 230) -- 834
		) -- 834
	end -- 834
	self:drawEnemyLandingDust( -- 836
		draw, -- 836
		x + facing * H * 0.32, -- 836
		groundY, -- 836
		H, -- 836
		facing, -- 836
		(elapsed - FALL_BRACE_T) / 0.14, -- 836
		0.45 -- 836
	) -- 836
	self:drawEnemyLandingDust( -- 837
		draw, -- 837
		x + facing * H * 0.34, -- 837
		groundY, -- 837
		H, -- 837
		facing, -- 837
		(elapsed - FALL_SHOULDER_T) / FALL_DUST_T, -- 837
		1 -- 837
	) -- 837
end -- 789
function ActorsRenderer.prototype.drawEnemyLandingDust(self, draw, x, y, H, facing, t, strength) -- 840
	if t < 0 or t >= 1 then -- 840
		return -- 842
	end -- 842
	local alpha = strength * (1 - t) * (1 - t) -- 844
	do -- 844
		local i = 0 -- 845
		while i < 4 do -- 845
			local side = i % 2 == 0 and facing or -facing -- 846
			local px = x + side * H * (0.13 + i * 0.036 + t * (0.25 + i * 0.033)) -- 847
			local py = y + H * (0.016 + t * (1 - 0.7 * t) * (0.12 + 0.035 * i)) -- 848
			local radius = H * (0.034 + 0.026 * t - i * 0.004) -- 849
			draw:drawEllipse( -- 850
				Vec2(px, py), -- 850
				radius, -- 850
				radius * 0.41, -- 850
				Color(163, 147, 126, (134 - i * 13) * alpha) -- 850
			) -- 850
			i = i + 1 -- 845
		end -- 845
	end -- 845
end -- 840
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 855
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 855
		local shX = cx + f * cam:len(13) -- 869
		local cracked = (e.shieldHp or 2) <= 1 -- 870
		if not assets:tryPlace( -- 870
			"fe_gear_rattan_shield", -- 871
			"enemy_shield_" .. tostring(index), -- 871
			shX, -- 871
			by + H * 0.44, -- 871
			cam:len(22), -- 871
			H * 0.64, -- 871
			{ -- 871
				facing = f, -- 872
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 873
				layer = layer -- 874
			} -- 874
		) then -- 874
			local shW = math.max( -- 876
				5, -- 876
				cam:len(8) -- 876
			) -- 876
			fgDraw:drawRect( -- 877
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 877
				Color(96, 66, 42, 250), -- 877
				1.3, -- 877
				Color(168, 174, 180, 230) -- 877
			) -- 877
		end -- 877
		if cracked then -- 877
			fgDraw:drawSegment( -- 880
				Vec2( -- 880
					shX - cam:len(4), -- 880
					by + H * 0.3 -- 880
				), -- 880
				Vec2( -- 880
					shX + cam:len(4), -- 880
					by + H * 0.56 -- 880
				), -- 880
				1.4, -- 880
				Color(24, 18, 16, 235) -- 880
			) -- 880
		end -- 880
	elseif e.kind == "breaker" then -- 880
		local swing = (e.swingT or 0) > 0 -- 883
		local handleX0 = cx - f * cam:len(4) -- 884
		local handleY0 = by + H * 0.44 -- 885
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 886
		local tipY = by + H * (swing and 0.46 or 0.78) -- 887
		fgDraw:drawSegment( -- 888
			Vec2(handleX0, handleY0), -- 888
			Vec2(tipX, tipY), -- 888
			math.max( -- 888
				2.2, -- 888
				cam:len(3) -- 888
			), -- 888
			Color(98, 66, 44, 255) -- 888
		) -- 888
		fgDraw:drawPolygon( -- 889
			{ -- 889
				Vec2( -- 890
					tipX - f * cam:len(3), -- 890
					tipY - cam:len(4) -- 890
				), -- 890
				Vec2( -- 891
					tipX + f * cam:len(9), -- 891
					tipY - cam:len(1) -- 891
				), -- 891
				Vec2( -- 892
					tipX + f * cam:len(7), -- 892
					tipY + cam:len(9) -- 892
				), -- 892
				Vec2( -- 893
					tipX - f * cam:len(2), -- 893
					tipY + cam:len(6) -- 893
				) -- 893
			}, -- 893
			Color(148, 154, 162, 250), -- 894
			1, -- 894
			Color(224, 228, 232, 220) -- 894
		) -- 894
		if swing then -- 894
			fgGlow:drawArc( -- 896
				Vec2( -- 896
					cx + f * cam:len(10), -- 896
					by + H * 0.56 -- 896
				), -- 896
				cam:len(18), -- 896
				f > 0 and -40 or 140, -- 896
				f > 0 and 50 or 230, -- 896
				1.8, -- 896
				toColor(PALETTE.rouge, 195) -- 896
			) -- 896
		end -- 896
	elseif e.kind == "leader" then -- 896
		local topY = by + H * 1.02 -- 900
		fgDraw:drawSegment( -- 901
			Vec2(cx, topY), -- 901
			Vec2( -- 901
				cx - f * cam:len(10), -- 901
				topY + cam:len(9) -- 901
			), -- 901
			2.2, -- 901
			toColor(PALETTE.rouge, 240) -- 901
		) -- 901
		fgDraw:drawDot( -- 902
			Vec2( -- 902
				cx - f * cam:len(10), -- 902
				topY + cam:len(9) -- 902
			), -- 902
			2.6, -- 902
			toColor(PALETTE.crimsonCore, 235) -- 902
		) -- 902
	end -- 902
end -- 855
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 907
	local s = p.room.scavenger -- 914
	if s == nil then -- 914
		return -- 916
	end -- 916
	local cx = cam:sx(p.scavX) -- 918
	local by = cam:sy(s.y) -- 919
	local H = cam:len(s.h) -- 920
	local W = cam:len(26) -- 921
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 922
	local alert = p.scavChase or p.scavSee > 0 -- 925
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 926
	local eyeY = by + H * 0.8 -- 927
	local coneLen = cam:len(alert and 155 or 115) -- 928
	fgGlow:drawVertices({ -- 929
		{ -- 930
			Vec2(cx + f * 6, eyeY), -- 930
			toColor(coneCol, alert and 78 or 34) -- 930
		}, -- 930
		{ -- 931
			Vec2(cx + f * coneLen, by + H * 1.05), -- 931
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 931
		}, -- 931
		{ -- 932
			Vec2(cx + f * coneLen, by + 4), -- 932
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 932
		} -- 932
	}) -- 932
	local frame = 0 -- 935
	if p.scavState == "turn" then -- 935
		frame = 2 -- 937
	elseif p.scavState == "chase" then -- 937
		frame = math.floor(self.animTime * 12) % 2 == 0 and 3 or 1 -- 939
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 939
		frame = math.floor(self.animTime * 8) % 2 -- 941
	end -- 941
	if assets:tryPlace( -- 941
		"scavenger", -- 943
		"actor_scav", -- 943
		cx, -- 943
		by, -- 943
		W, -- 943
		H, -- 943
		{facing = f, frame = frame, layer = 3} -- 943
	) then -- 943
		return -- 944
	end -- 944
	fgDraw:drawEllipse( -- 947
		Vec2(cx, by + 1), -- 947
		W * 0.62, -- 947
		4, -- 947
		Color(4, 6, 10, 155) -- 947
	) -- 947
	local walk = p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" -- 948
	local stride = walk and math.sin(self.animTime * (p.scavState == "chase" and 13 or 7)) * W * 0.36 or 0 -- 949
	fgDraw:drawSegment( -- 951
		Vec2(cx - 4, by + H * 0.4), -- 951
		Vec2(cx - stride, by + 2), -- 951
		W * 0.16, -- 951
		Color(32, 30, 28, 255) -- 951
	) -- 951
	fgDraw:drawSegment( -- 952
		Vec2(cx + 4, by + H * 0.4), -- 952
		Vec2(cx + stride, by + 2), -- 952
		W * 0.16, -- 952
		Color(44, 40, 36, 255) -- 952
	) -- 952
	fgDraw:drawPolygon( -- 954
		{ -- 954
			Vec2(cx - W * 0.45, by + H * 0.25), -- 955
			Vec2(cx + W * 0.42, by + H * 0.25), -- 956
			Vec2(cx + f * W * 0.22 + W * 0.32, by + H * 0.78), -- 957
			Vec2(cx + f * W * 0.22 - W * 0.34, by + H * 0.74) -- 958
		}, -- 958
		Color(56, 52, 46, 255), -- 959
		1.2, -- 959
		Color(128, 118, 100, 180) -- 959
	) -- 959
	local headX = cx + f * 5 -- 961
	local headY = by + H * 0.88 -- 962
	fgDraw:drawCircle( -- 963
		Vec2(headX, headY), -- 963
		W * 0.3, -- 963
		Color(42, 38, 34, 255) -- 963
	) -- 963
	fgGlow:drawDot( -- 964
		Vec2(headX + f * 6, headY), -- 964
		3, -- 964
		toColor(coneCol, 245) -- 964
	) -- 964
	local indY = by + H + 18 -- 967
	if p.scavChase then -- 967
		drawDiamond( -- 969
			fgGlow, -- 969
			cx, -- 969
			indY, -- 969
			9, -- 969
			12, -- 969
			toColor(PALETTE.crimson, 240), -- 969
			1.5, -- 969
			toColor(PALETTE.crimsonCore) -- 969
		) -- 969
	elseif p.scavSee > 0 then -- 969
		local frac = math.min(1, p.scavSee / 24) -- 971
		fgGlow:drawArc( -- 972
			Vec2(cx, indY), -- 972
			11, -- 972
			90, -- 972
			90 - 360 * frac, -- 972
			2.4, -- 972
			toColor(PALETTE.crimson, 235) -- 972
		) -- 972
		fgGlow:drawDot( -- 973
			Vec2(cx, indY), -- 973
			3, -- 973
			toColor(PALETTE.amber) -- 973
		) -- 973
	elseif p.scavState == "turn" or p.scavState == "walk" then -- 973
		drawDiamond( -- 975
			fgGlow, -- 975
			cx, -- 975
			indY, -- 975
			6, -- 975
			8, -- 975
			toColor(PALETTE.amber, 220) -- 975
		) -- 975
	end -- 975
end -- 907
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 980
	local cx = cam:sx(p.dogX) -- 987
	local by = cam:sy(0) -- 988
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 989
	local W = cam:len(34) -- 990
	local H = cam:len(28) -- 991
	local frame = 0 -- 993
	if p.dogState == "ear" then -- 993
		frame = 1 -- 995
	elseif p.dogState == "sniff" then -- 995
		frame = 3 -- 997
	elseif p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back" then -- 997
		frame = math.floor(self.animTime * (p.dogState == "chase" and 14 or 8)) % 2 == 0 and 0 or 2 -- 999
	end -- 999
	if assets:tryPlace( -- 999
		"dog", -- 1001
		"actor_dog", -- 1001
		cx, -- 1001
		by, -- 1001
		W, -- 1001
		H, -- 1001
		{facing = f, frame = frame, layer = 3} -- 1001
	) then -- 1001
		return -- 1002
	end -- 1002
	fgDraw:drawEllipse( -- 1005
		Vec2(cx, by + 1), -- 1005
		W * 0.56, -- 1005
		3.5, -- 1005
		Color(4, 8, 10, 155) -- 1005
	) -- 1005
	local running = p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back" -- 1006
	local gallop = running and math.sin(self.animTime * (p.dogState == "chase" and 18 or 10)) * 9 or 0 -- 1007
	fgDraw:drawSegment( -- 1010
		Vec2(cx - f * W * 0.28, by + H * 0.48), -- 1010
		Vec2(cx - f * W * 0.36 - gallop, by + 2), -- 1010
		2.8, -- 1010
		Color(26, 30, 34, 255) -- 1010
	) -- 1010
	fgDraw:drawSegment( -- 1011
		Vec2(cx + f * W * 0.28, by + H * 0.48), -- 1011
		Vec2(cx + f * W * 0.34 + gallop, by + 2), -- 1011
		2.8, -- 1011
		Color(36, 40, 44, 255) -- 1011
	) -- 1011
	fgDraw:drawPolygon( -- 1013
		{ -- 1013
			Vec2(cx - W * 0.42, by + H * 0.36), -- 1014
			Vec2(cx + W * 0.38, by + H * 0.42), -- 1015
			Vec2(cx + W * 0.34, by + H * 0.78), -- 1016
			Vec2(cx - W * 0.38, by + H * 0.72) -- 1017
		}, -- 1017
		Color(38, 42, 48, 255), -- 1018
		1.2, -- 1018
		Color(102, 118, 126, 175) -- 1018
	) -- 1018
	local hx = cx + f * W * 0.42 -- 1019
	local hy = by + H * 0.84 -- 1020
	fgDraw:drawPolygon( -- 1021
		{ -- 1021
			Vec2(hx - f * 8, hy - 6), -- 1022
			Vec2(hx + f * 12, hy - 2), -- 1023
			Vec2(hx + f * 4, hy + 8), -- 1024
			Vec2(hx - f * 6, hy + 14) -- 1025
		}, -- 1025
		Color(44, 48, 54, 255) -- 1026
	) -- 1026
	local alert = p.dogState == "ear" or p.dogState == "chase" -- 1028
	local eyeCol = alert and PALETTE.crimson or PALETTE.amber -- 1029
	fgGlow:drawDot( -- 1030
		Vec2(hx + f * 4, hy + 2), -- 1030
		2.8, -- 1030
		toColor(eyeCol, 250) -- 1030
	) -- 1030
	fillRadialGlow( -- 1031
		fgGlow, -- 1031
		hx + f * 4, -- 1031
		hy + 2, -- 1031
		16, -- 1031
		16, -- 1031
		toColor(eyeCol, alert and 135 or 70), -- 1031
		Color(eyeCol.r, eyeCol.g, eyeCol.b, 0), -- 1031
		12 -- 1031
	) -- 1031
	if alert then -- 1031
		local r = 12 + self.animTime * 42 % 24 -- 1034
		fgGlow:drawArc( -- 1035
			Vec2(hx, hy + 12), -- 1035
			r, -- 1035
			35, -- 1035
			145, -- 1035
			1.8, -- 1035
			toColor(PALETTE.crimson, 210 * (1 - r / 38)) -- 1035
		) -- 1035
	end -- 1035
end -- 980
return ____exports -- 980