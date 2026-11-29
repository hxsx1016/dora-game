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
local function strideAt(actor) -- 33
	return { -- 34
		actor = actor, -- 34
		x = actor.x, -- 34
		depth = actor.depth, -- 34
		speed = 0, -- 34
		cycle = 0, -- 34
		sampledCycle = 0, -- 34
		sinceSample = 0, -- 34
		effort = 0 -- 34
	} -- 34
end -- 33
local RUN_START_T = 0.1 -- 37
local RUN_STOP_T = 0.13 -- 38
local function advanceStride(stride, steps, dt) -- 40
	local a = stride.actor -- 41
	local distance = 0 -- 42
	if steps > 0 then -- 42
		local dx = a.x - stride.x -- 44
		local depth = a.depth - stride.depth -- 45
		distance = math.sqrt(dx * dx + depth * depth) -- 46
		local speed = distance / (steps * STEP) -- 47
		stride.speed = speed <= 380 and speed or 0 -- 48
		stride.x = a.x -- 49
		stride.depth = a.depth -- 50
		stride.sinceSample = 0 -- 51
	else -- 51
		stride.sinceSample = math.min(STEP, stride.sinceSample + dt) -- 53
	end -- 53
	if not a.alive or not a.onGround or a.crouch or a.covered or a.rollT > 0 then -- 53
		stride.effort = 0 -- 56
		return -- 57
	end -- 57
	if stride.speed > 8 then -- 57
		stride.effort = math.min(1, stride.effort + dt / RUN_START_T) -- 60
		local strideLength = a.h * (a.w <= 28 and 1.4 or 1.32) -- 61
		stride.sampledCycle = (stride.sampledCycle + distance / strideLength) % 1 -- 62
		stride.cycle = (stride.sampledCycle + stride.speed * stride.sinceSample / strideLength) % 1 -- 64
	else -- 64
		stride.effort = math.max(0, stride.effort - dt / RUN_STOP_T) -- 66
	end -- 66
end -- 40
local DUST_LIFE = 0.23 -- 70
____exports.ActorsRenderer = __TS__Class() -- 72
local ActorsRenderer = ____exports.ActorsRenderer -- 72
ActorsRenderer.name = "ActorsRenderer" -- 72
function ActorsRenderer.prototype.____constructor(self) -- 72
	self.slideDust = {} -- 73
	self.dustCooldown = 0 -- 74
	self.slideDuration = 0 -- 75
	self.slideRemainder = 0 -- 76
	self.strideTick = 0 -- 77
	self.animTime = 0 -- 80
	self.previousHp = 3 -- 81
	self.previousAxle = 0 -- 82
	self.cartMoving = false -- 83
	self.previousBottle = false -- 84
	self.hitUntil = -1 -- 86
	self.throwUntil = -1 -- 87
	self.shotUntil = -1 -- 88
end -- 72
function ActorsRenderer.prototype.reset(self, p) -- 90
	self.slideDust = {} -- 91
	self.dustCooldown = 0 -- 92
	self.slideDuration = 0 -- 93
	self.slideRemainder = 0 -- 94
	self.strideTick = p.ticks -- 95
	self.playerStride = strideAt(p.player) -- 96
	self.partnerStride = strideAt(p.partner) -- 97
	self.animTime = 0 -- 98
	self.previousHp = p.hp -- 99
	self.previousAxle = p.cartAxle -- 100
	self.cartMoving = false -- 101
	self.previousBottle = p.hasBottle -- 102
	self.previousTrace = p.trace -- 103
	self.hitUntil = -1 -- 104
	self.throwUntil = -1 -- 105
	self.shotUntil = -1 -- 106
end -- 90
function ActorsRenderer.prototype.update(self, dt, p) -- 110
	self.animTime = self.animTime + dt -- 111
	if p.hp < self.previousHp or p.gateNeedConfirm then -- 111
		self.hitUntil = p.ticks + 14 -- 113
	end -- 113
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 113
		self.throwUntil = p.ticks + 12 -- 116
	end -- 116
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 116
		self.shotUntil = p.ticks + 7 -- 119
	end -- 119
	self.cartMoving = math.abs(p.cartAxle - self.previousAxle) > 0.01 -- 121
	self.previousAxle = p.cartAxle -- 122
	self.previousHp = p.hp -- 123
	self.previousBottle = p.hasBottle -- 124
	self.previousTrace = p.trace -- 125
	local ____opt_0 = self.playerStride -- 125
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 125
		self.playerStride = strideAt(p.player) -- 127
	end -- 127
	local ____opt_2 = self.partnerStride -- 127
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 127
		self.partnerStride = strideAt(p.partner) -- 130
	end -- 130
	local steps = math.max(0, p.ticks - self.strideTick) -- 132
	advanceStride(self.playerStride, steps, dt) -- 133
	advanceStride(self.partnerStride, steps, dt) -- 134
	self.strideTick = p.ticks -- 135
	self:updateSlide(dt, steps, p, self.playerStride.speed) -- 136
end -- 110
function ActorsRenderer.prototype.slidePhase(self, a) -- 139
	local remaining = math.max(0, a.rollT - self.slideRemainder) -- 140
	return self.slideDuration > 0 and 1 - remaining / self.slideDuration or 0 -- 141
end -- 139
function ActorsRenderer.prototype.updateSlide(self, dt, steps, p, speed) -- 144
	local a = p.player -- 145
	if not p.childMode and a.rollT > 0 then -- 145
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 148
			0, -- 149
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 149
		) -- 149
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 150
		local progress = self:slidePhase(a) -- 151
		self.dustCooldown = self.dustCooldown - dt -- 152
		if a.onGround and speed > 8 and progress >= 0.16 and progress < 0.77 and self.dustCooldown <= 0 then -- 152
			local ____self_slideDust_4 = self.slideDust -- 152
			____self_slideDust_4[#____self_slideDust_4 + 1] = { -- 154
				x = a.x + a.facing * a.h * 0.34, -- 155
				y = a.y, -- 156
				depth = a.depth, -- 157
				facing = a.facing, -- 158
				life = DUST_LIFE -- 159
			} -- 159
			self.dustCooldown = 0.038 -- 161
		end -- 161
	else -- 161
		self.slideDuration = 0 -- 164
		self.slideRemainder = 0 -- 165
		self.dustCooldown = 0 -- 166
	end -- 166
	local write = 0 -- 168
	for ____, dust in ipairs(self.slideDust) do -- 169
		dust.life = dust.life - dt -- 170
		if dust.life > 0 then -- 170
			self.slideDust[write + 1] = dust -- 172
			write = write + 1 -- 173
		end -- 173
	end -- 173
	__TS__ArraySetLength(self.slideDust, write) -- 173
end -- 144
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 179
	self:drawSlideDust(fgGlow, cam) -- 187
	local i = 0 -- 190
	do -- 190
		i = 0 -- 191
		while i < #p.enemies do -- 191
			self:drawEnemy( -- 192
				fgDraw, -- 192
				fgGlow, -- 192
				assets, -- 192
				p.enemies[i + 1], -- 192
				i, -- 192
				p, -- 192
				cam -- 192
			) -- 192
			i = i + 1 -- 191
		end -- 191
	end -- 191
	if p.room.key == "village" and p.room.scavenger ~= nil then -- 191
		self:drawScavenger( -- 197
			fgDraw, -- 197
			fgGlow, -- 197
			assets, -- 197
			p, -- 197
			cam -- 197
		) -- 197
	end -- 197
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 197
		self:drawDog( -- 202
			fgDraw, -- 202
			fgGlow, -- 202
			assets, -- 202
			p, -- 202
			cam -- 202
		) -- 202
	end -- 202
	if p.partner.alive and p:isPartyActorVisible(p.partner) and not (pose and pose.partner) then -- 202
		local partnerIsChild = p.partner.w <= 28 -- 207
		if partnerIsChild then -- 207
			self:drawXiaoman( -- 209
				fgDraw, -- 209
				fgGlow, -- 209
				assets, -- 209
				p.partner, -- 209
				p, -- 209
				cam, -- 209
				false -- 209
			) -- 209
		else -- 209
			self:drawZhouShu( -- 211
				fgDraw, -- 211
				fgGlow, -- 211
				assets, -- 211
				p.partner, -- 211
				p, -- 211
				cam, -- 211
				false -- 211
			) -- 211
		end -- 211
	end -- 211
	if p.player.alive and p:isPartyActorVisible(p.player) then -- 211
		if p.childMode then -- 211
			self:drawXiaoman( -- 218
				fgDraw, -- 218
				fgGlow, -- 218
				assets, -- 218
				p.player, -- 218
				p, -- 218
				cam, -- 218
				true -- 218
			) -- 218
		else -- 218
			self:drawZhouShu( -- 220
				fgDraw, -- 220
				fgGlow, -- 220
				assets, -- 220
				p.player, -- 220
				p, -- 220
				cam, -- 220
				true, -- 220
				pose and pose.player -- 220
			) -- 220
		end -- 220
	end -- 220
end -- 179
function ActorsRenderer.prototype.drawSlideDust(self, draw, cam) -- 225
	for ____, dust in ipairs(self.slideDust) do -- 226
		local alpha = dust.life / DUST_LIFE -- 227
		local spread = 1 - alpha -- 228
		local x = cam:sx(dust.x - dust.facing * spread * 17) -- 229
		local y = cam:sy(dust.y + 1.5 + spread * 2, dust.depth) -- 230
		draw:drawEllipse( -- 231
			Vec2(x, y), -- 231
			cam:len(5 + spread * 7), -- 231
			cam:len(1.5 + spread * 2), -- 231
			Color(166, 147, 124, 170 * alpha) -- 232
		) -- 232
		draw:drawDot( -- 233
			Vec2( -- 233
				x - dust.facing * cam:len(3), -- 233
				y + cam:len(4) -- 233
			), -- 233
			cam:len(1.1), -- 234
			Color(195, 174, 148, 135 * alpha) -- 234
		) -- 234
	end -- 234
end -- 225
function ActorsRenderer.prototype.supportGroundY(self, p, a) -- 239
	local half = a.w * 0.5 -- 240
	local g = 0 -- 241
	local i = 0 -- 242
	do -- 242
		i = 0 -- 243
		while i < #p.room.floors do -- 243
			local f = p.room.floors[i + 1] -- 244
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g then -- 244
				g = f.y -- 246
			end -- 246
			i = i + 1 -- 243
		end -- 243
	end -- 243
	do -- 243
		i = 0 -- 249
		while i < #p.boxes do -- 249
			do -- 249
				local b = p.boxes[i + 1] -- 250
				if b.broken == true or b.hidden == true or b.soft == true then -- 250
					goto __continue44 -- 252
				end -- 252
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 252
					g = b.y1 -- 256
				end -- 256
			end -- 256
			::__continue44:: -- 256
			i = i + 1 -- 249
		end -- 249
	end -- 249
	return g -- 259
end -- 239
function ActorsRenderer.prototype.drawZhouShu(self, fgDraw, fgGlow, assets, a, p, cam, isControlled, bodyPlaced) -- 263
	if bodyPlaced == nil then -- 263
		bodyPlaced = false -- 271
	end -- 271
	local cx = cam:sx(a.x) -- 273
	local by = cam:sy(a.y, a.depth) -- 274
	local depthEnabled = p.room.depth ~= nil -- 275
	local shadowY = depthEnabled and not a.onGround and cam:sy( -- 276
		self:supportGroundY(p, a), -- 276
		a.depth -- 276
	) or by -- 276
	local H = cam:len(a.h) -- 277
	local W = cam:len(a.w) -- 278
	local f = a.facing -- 279
	local speed = math.max( -- 280
		math.abs(a.vx), -- 280
		math.abs(a.depthSpeed) -- 280
	) -- 280
	local slot = "soldier_idle" -- 282
	local height = H -- 283
	local frame = 0 -- 284
	local facing = f -- 285
	local step = math.floor(self.animTime * 10) -- 286
	local ____isControlled_9 -- 287
	if isControlled then -- 287
		____isControlled_9 = self.playerStride -- 287
	else -- 287
		____isControlled_9 = self.partnerStride -- 287
	end -- 287
	local gait = ____isControlled_9 -- 287
	if isControlled and p.ticks < self.hitUntil then -- 287
		slot = "soldier_hit" -- 289
	elseif a.rollT > 0 then -- 289
		slot = "soldier_slide" -- 291
		local progress = self:slidePhase(a) -- 292
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 293
	elseif p.phase == "prologue-give" then -- 293
		slot = "soldier_offer" -- 295
		height = height * 0.75 -- 296
		facing = p.partner.x >= a.x and 1 or -1 -- 297
	elseif isControlled and p.gripping then -- 297
		slot = "soldier_push" -- 299
		frame = self.cartMoving and step or 0 -- 300
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 301
		height = height * 0.91 -- 302
	elseif isControlled and p.escort.state == "calming" then -- 302
		slot = "soldier_knock" -- 304
		local calm = p.escort.calmTick -- 305
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 306
		height = height * 0.76 -- 307
	else -- 307
		local ____temp_12 = p.phase == "gate-send" -- 308
		if ____temp_12 then -- 308
			local ____opt_10 = p.room.story -- 308
			____temp_12 = (____opt_10 and ____opt_10.gate) ~= nil -- 308
		end -- 308
		if ____temp_12 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 308
			slot = "soldier_hold" -- 310
			height = height * 1.11 -- 311
		elseif isControlled and p.ticks < self.shotUntil then -- 311
			local running = speed > 8 -- 313
			slot = running and "soldier_fire_move" or "soldier_fire" -- 314
			frame = running and step or 0 -- 315
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 316
		elseif a.covered or isControlled and p.coverHug then -- 316
			slot = "soldier_cover" -- 318
			height = height * 0.77 -- 319
		elseif (gait and gait.speed or 0) > 8 then -- 319
			slot = "soldier_run" -- 321
			frame = step -- 322
		end -- 322
	end -- 322
	local pose = { -- 324
		facing = facing, -- 325
		frame = frame, -- 325
		layer = depthEnabled and depthOrder(a.depth, 4) or 4 -- 325
	} -- 325
	local sliding = not bodyPlaced and slot == "soldier_slide" and assets:tryPlaceSlide( -- 327
		"actor_soldier", -- 328
		cx, -- 328
		by, -- 328
		W, -- 328
		height, -- 328
		self:slidePhase(a), -- 328
		pose -- 328
	) -- 328
	local running = not bodyPlaced and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 329
		"soldier", -- 331
		"actor_soldier", -- 331
		cx, -- 331
		by, -- 331
		W, -- 331
		height, -- 331
		gait.cycle, -- 331
		pose, -- 331
		gait.effort -- 331
	) -- 331
	if bodyPlaced or sliding or running or assets:tryPlace( -- 331
		slot, -- 332
		"actor_soldier", -- 332
		cx, -- 332
		by, -- 332
		W, -- 332
		height, -- 332
		pose -- 332
	) then -- 332
		if p:isPartyActorVisible(a) then -- 332
			fgDraw:drawEllipse( -- 334
				Vec2(cx, shadowY + 1), -- 334
				W * 0.54, -- 334
				4, -- 334
				Color(12, 11, 13, 145) -- 334
			) -- 334
		end -- 334
		return -- 336
	end -- 336
	if p:isPartyActorVisible(a) then -- 336
		fgDraw:drawEllipse( -- 341
			Vec2(cx, shadowY + 1), -- 341
			H * 0.24, -- 341
			4.5, -- 341
			Color(3, 5, 10, 175) -- 341
		) -- 341
	end -- 341
	local walking = speed > 10 and a.onGround -- 344
	local stride = walking and math.sin(self.animTime * 12.5) or 0 -- 345
	local bob = walking and math.abs(math.cos(self.animTime * 12.5)) * 3.5 or math.sin(self.animTime * 2.6) * 1.4 -- 346
	local calming = not p.childMode and p.escort.state == "calming" -- 347
	local rolling = a.rollT > 0 -- 348
	local crouching = a.covered or calming or rolling -- 349
	local bodyH = rolling and H * 0.62 or (crouching and H * 0.82 or H) -- 352
	local lean = rolling and f * H * 0.14 or (p.gripping and f * H * 0.1 or (walking and f * 6 or f * 2)) -- 353
	local sw = H * 0.115 -- 354
	local hipY = by + bodyH * 0.44 + bob * 0.4 -- 357
	local kneeY = by + bodyH * 0.23 -- 358
	local stepX = stride * H * 0.15 -- 359
	local legDark = Color(14, 21, 34, 255) -- 360
	local legFront = Color(26, 38, 58, 255) -- 361
	local bkX = cx - f * 4 - stepX * 0.5 -- 363
	local bfX = cx - f * 8 - stepX -- 364
	fgDraw:drawSegment( -- 365
		Vec2(cx - f * 3, hipY), -- 365
		Vec2(bkX, kneeY), -- 365
		H * 0.044, -- 365
		legDark -- 365
	) -- 365
	fgDraw:drawSegment( -- 366
		Vec2(bkX, kneeY), -- 366
		Vec2(bfX, by + 3), -- 366
		H * 0.038, -- 366
		legDark -- 366
	) -- 366
	local fkX = cx + f * 6 + stepX * 0.55 -- 368
	local ffX = cx + f * 7 + stepX -- 369
	fgDraw:drawSegment( -- 370
		Vec2(cx + f * 3, hipY), -- 370
		Vec2(fkX, kneeY), -- 370
		H * 0.048, -- 370
		legFront -- 370
	) -- 370
	fgDraw:drawSegment( -- 371
		Vec2(fkX, kneeY), -- 371
		Vec2(ffX, by + 3), -- 371
		H * 0.042, -- 371
		legFront -- 371
	) -- 371
	fgDraw:drawSegment( -- 373
		Vec2(ffX - f * 2, by + 3), -- 373
		Vec2(ffX + f * 9, by + 3), -- 373
		3.4, -- 373
		Color(42, 60, 86, 255) -- 373
	) -- 373
	local shY = by + bodyH * 0.8 + bob -- 376
	local coatDrag = -f * (walking and 24 or (rolling and 34 or 14)) + math.sin(self.animTime * 4.4) * 4 -- 377
	fgDraw:drawPolygon( -- 378
		{ -- 378
			Vec2(cx - f * sw * 0.75 + lean * 0.5, shY - 6), -- 379
			Vec2(cx + f * sw * 0.35 + lean * 0.5, hipY + 4), -- 380
			Vec2(cx - f * sw * 0.25 + coatDrag * 0.45, by + bodyH * 0.16), -- 381
			Vec2(cx - f * sw * 1.15 + coatDrag, by + bodyH * 0.22) -- 382
		}, -- 382
		Color(16, 26, 42, 248), -- 383
		1.2, -- 383
		Color(64, 118, 164, 195) -- 383
	) -- 383
	fgDraw:drawPolygon( -- 386
		{ -- 386
			Vec2(cx - sw * 0.62 + lean * 0.45, hipY), -- 387
			Vec2(cx + sw * 0.62 + lean * 0.45, hipY), -- 388
			Vec2(cx + sw * 1.05 + lean, shY), -- 389
			Vec2(cx - sw * 0.98 + lean, shY) -- 390
		}, -- 390
		Color(24, 38, 60, 255), -- 391
		1.3, -- 391
		toColor(PALETTE.rimSilver, 190) -- 391
	) -- 391
	fgDraw:drawSegment( -- 393
		Vec2(cx - sw * 0.7 + lean, shY - 2), -- 394
		Vec2(cx + sw * 0.5 + lean * 0.5, hipY + 6), -- 395
		2.4, -- 396
		Color(173, 155, 125, 225) -- 397
	) -- 397
	fgDraw:drawPolygon( -- 399
		{ -- 399
			Vec2(cx - sw * 1.18 + lean, shY - 6), -- 400
			Vec2(cx + sw * 1.12 + lean, shY - 3), -- 401
			Vec2(cx + sw * 0.9 + lean, shY + 5), -- 402
			Vec2(cx - sw * 0.95 + lean, shY + 4) -- 403
		}, -- 403
		Color(99, 105, 103, 248) -- 404
	) -- 404
	local headR = H * 0.088 -- 407
	local headX = cx + lean + f * 3 -- 408
	local headY = shY + headR * 1.35 -- 409
	fgDraw:drawCircle( -- 410
		Vec2(headX, headY - headR * 0.12), -- 410
		headR * 0.86, -- 410
		Color(181, 139, 106, 255) -- 410
	) -- 410
	fgDraw:drawEllipse( -- 411
		Vec2(headX, headY + headR * 0.5), -- 411
		headR * 1.12, -- 411
		headR * 0.72, -- 411
		Color(66, 73, 76, 255) -- 411
	) -- 411
	fgDraw:drawSegment( -- 412
		Vec2(headX - headR, headY + 1), -- 412
		Vec2(headX + headR, headY + 1), -- 412
		1.6, -- 413
		Color(97, 103, 101, 255) -- 413
	) -- 413
	fgDraw:drawSegment( -- 414
		Vec2(headX, headY + headR), -- 414
		Vec2(headX - f * headR * 0.38, headY + headR * 1.48), -- 414
		1.6, -- 415
		Color(177, 78, 51, 255) -- 415
	) -- 415
	if isControlled and not calming and not rolling and not p.gripping then -- 415
		local gunPivotX = cx + lean + f * sw * 0.35 -- 419
		local gunPivotY = shY - bodyH * 0.1 -- 420
		local aimDx = f -- 421
		local aimDy = 0 -- 422
		if p.aimX > 0 or p.aimY > 0 then -- 422
			aimDx = p.aimX - gunPivotX -- 424
			aimDy = p.aimY - gunPivotY -- 425
			local dLen = math.sqrt(aimDx * aimDx + aimDy * aimDy) -- 426
			if dLen > 4 then -- 426
				aimDx = aimDx / dLen -- 428
				aimDy = aimDy / dLen -- 429
			end -- 429
		end -- 429
		local barrelLen = H * 0.34 -- 432
		local tipX = gunPivotX + aimDx * barrelLen -- 433
		local tipY = gunPivotY + aimDy * barrelLen -- 434
		local stockX = gunPivotX - aimDx * (H * 0.08) -- 435
		local stockY = gunPivotY - aimDy * (H * 0.08) -- 436
		fgDraw:drawSegment( -- 438
			Vec2(cx + lean, shY - 5), -- 438
			Vec2(gunPivotX + aimDx * 14, gunPivotY + aimDy * 14 - 4), -- 438
			3.6, -- 438
			Color(26, 40, 62, 255) -- 438
		) -- 438
		fgDraw:drawSegment( -- 439
			Vec2(stockX, stockY), -- 439
			Vec2(gunPivotX + aimDx * barrelLen * 0.62, gunPivotY + aimDy * barrelLen * 0.62), -- 439
			3.8, -- 439
			Color(105, 71, 50, 255) -- 439
		) -- 439
		fgDraw:drawSegment( -- 440
			Vec2(gunPivotX, gunPivotY), -- 440
			Vec2(tipX, tipY), -- 440
			1.8, -- 440
			Color(145, 140, 128, 245) -- 440
		) -- 440
	elseif calming then -- 440
		fgDraw:drawSegment( -- 442
			Vec2(cx + lean, shY - 6), -- 442
			Vec2(cx + f * sw * 2.1, shY - 14), -- 442
			3, -- 442
			Color(196, 222, 240, 235) -- 442
		) -- 442
		fgGlow:drawDot( -- 443
			Vec2(cx + f * sw * 2.15, shY - 14), -- 443
			3.6, -- 443
			toColor(PALETTE.amber, 225) -- 443
		) -- 443
	end -- 443
end -- 263
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 449
	local cx = cam:sx(a.x) -- 458
	local by = cam:sy(a.y, a.depth) -- 459
	local depthEnabled = p.room.depth ~= nil -- 460
	local shadowY = depthEnabled and not a.onGround and cam:sy( -- 461
		self:supportGroundY(p, a), -- 461
		a.depth -- 461
	) or by -- 461
	local H = cam:len(a.h) -- 462
	local W = cam:len(a.w) -- 463
	local f = a.facing -- 464
	local speed = math.max( -- 465
		math.abs(a.vx), -- 465
		math.abs(a.depthSpeed) -- 465
	) -- 465
	local ____isControlled_15 -- 466
	if isControlled then -- 466
		____isControlled_15 = self.playerStride -- 466
	else -- 466
		____isControlled_15 = self.partnerStride -- 466
	end -- 466
	local gait = ____isControlled_15 -- 466
	local afraid = not isControlled and p.escort.fear > 0 -- 468
	local slot = "child_idle" -- 469
	local height = H -- 470
	local frame = 0 -- 471
	local step = math.floor(self.animTime * 10) -- 472
	local nearCover = __TS__ArraySome( -- 473
		p.room.solids, -- 473
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 473
			math.abs(a.x - solid.x), -- 476
			math.abs(a.x - solid.x - solid.w) -- 476
		) <= 30 end -- 476
	) -- 476
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 476
		slot = "child_knock" -- 479
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 479
		slot = "child_offer" -- 482
	elseif isControlled and p.ticks < self.throwUntil then -- 482
		slot = "child_throw" -- 484
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 484
		slot = "child_aim" -- 486
	elseif isControlled and p.gripping then -- 486
		slot = "child_pull" -- 488
		frame = self.cartMoving and step or 0 -- 489
	elseif afraid and p.escort.state == "frozen" then -- 489
		slot = "child_fear" -- 491
		height = height * 0.74 -- 492
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 492
		slot = "child_peek" -- 495
		height = height * 0.83 -- 496
	elseif a.crouch then -- 496
		slot = "child_crouch" -- 498
		frame = speed > 8 and step or 0 -- 499
	elseif (gait and gait.speed or 0) > 8 then -- 499
		slot = "child_run" -- 501
		frame = step -- 502
	end -- 502
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 504
	local pose = { -- 505
		facing = facing, -- 506
		frame = frame, -- 506
		layer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 506
	} -- 506
	local running = (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 508
		"child", -- 510
		"actor_child", -- 510
		cx, -- 510
		by, -- 510
		W, -- 510
		height, -- 510
		gait.cycle, -- 510
		pose, -- 510
		gait.effort -- 510
	) -- 510
	if running or assets:tryPlace( -- 510
		slot, -- 511
		"actor_child", -- 511
		cx, -- 511
		by, -- 511
		W, -- 511
		height, -- 511
		pose -- 511
	) then -- 511
		fgDraw:drawEllipse( -- 512
			Vec2(cx, shadowY + 1), -- 512
			W * 0.48, -- 512
			3, -- 512
			Color(12, 11, 13, 125) -- 512
		) -- 512
		if afraid then -- 512
			self:drawFear(fgGlow, p, cx, by + height + 14) -- 514
		end -- 514
		return -- 516
	end -- 516
	local jitter = not isControlled and p.escort.state == "frozen" and math.sin(self.animTime * 42) * 2.2 or 0 -- 519
	local x = cx + jitter -- 520
	local fullRef = a.crouch and H * 1.35 or H -- 522
	local cw = fullRef * 0.16 -- 523
	fgDraw:drawEllipse( -- 526
		Vec2(x, shadowY + 1), -- 526
		cw * 1.15, -- 526
		3.6, -- 526
		Color(4, 6, 10, 155) -- 526
	) -- 526
	local walking = speed > 6 and a.onGround -- 528
	local stride = walking and math.sin(self.animTime * 11) or 0 -- 529
	local bob = walking and math.abs(math.cos(self.animTime * 11)) * 2.8 or math.sin(self.animTime * 2.8) * 1.1 -- 530
	local hipY = by + H * 0.3 -- 533
	local legSwing = stride * cw * 0.85 -- 534
	fgDraw:drawSegment( -- 535
		Vec2(x - 2, hipY), -- 535
		Vec2(x - legSwing, by + 2), -- 535
		math.max(2.6, cw * 0.22), -- 535
		Color(34, 30, 38, 255) -- 535
	) -- 535
	fgDraw:drawSegment( -- 536
		Vec2(x + 2, hipY), -- 536
		Vec2(x + legSwing, by + 2), -- 536
		math.max(2.8, cw * 0.24), -- 536
		Color(52, 46, 56, 255) -- 536
	) -- 536
	local cloakTopY = by + H * (a.crouch and 0.68 or 0.74) + bob -- 539
	local cloakBotY = by + H * 0.2 -- 540
	local cloakDrag = -f * (walking and 14 or 6) + math.sin(self.animTime * 3.8) * 2.8 -- 541
	fgDraw:drawPolygon( -- 542
		{ -- 542
			Vec2(x - cw * 1.05 + cloakDrag * 0.45, cloakBotY), -- 543
			Vec2(x + cw * 0.92, cloakBotY), -- 544
			Vec2(x + cw * 0.62, cloakTopY), -- 545
			Vec2(x - cw * 0.68, cloakTopY) -- 546
		}, -- 546
		Color(214, 166, 94, 255), -- 547
		1.3, -- 547
		Color(252, 232, 192, 225) -- 547
	) -- 547
	fgDraw:drawPolygon( -- 548
		{ -- 548
			Vec2(x - cw * 0.92 + cloakDrag * 0.38, cloakBotY + 2), -- 549
			Vec2(x - f * cw * 0.12, cloakBotY + 2), -- 550
			Vec2(x - f * cw * 0.18, cloakTopY - 3), -- 551
			Vec2(x - cw * 0.6, cloakTopY - 2) -- 552
		}, -- 552
		Color(148, 108, 56, 215) -- 553
	) -- 553
	fgDraw:drawSegment( -- 554
		Vec2(x - cw * 0.98 + cloakDrag * 0.42, cloakBotY + 3), -- 554
		Vec2(x + cw * 0.88, cloakBotY + 3), -- 554
		1.8, -- 554
		toColor(PALETTE.amberCore, 200) -- 554
	) -- 554
	local scarfY = cloakTopY - 2 -- 557
	local smidX = x - f * cw * 0.95 + cloakDrag * 0.55 -- 558
	local smidY = scarfY - 6 + math.sin(self.animTime * 4.5) * 2.5 -- 559
	local sendX = x - f * cw * 1.65 + cloakDrag -- 560
	local sendY = scarfY - 12 + math.cos(self.animTime * 4.8) * 3.5 -- 561
	fgDraw:drawQuadraticBezier( -- 562
		Vec2(x - f * cw * 0.3, scarfY), -- 562
		Vec2(smidX, smidY), -- 562
		Vec2(sendX, sendY), -- 562
		2.8, -- 562
		toColor(PALETTE.amberCore, 235) -- 562
	) -- 562
	local headR = fullRef * (a.crouch and 0.118 or 0.126) -- 565
	local headX = x + f * (a.crouch and 5 or 2) -- 566
	local headY = math.min(by + H - headR - 1, cloakTopY + headR * 0.92) -- 567
	fgDraw:drawCircle( -- 568
		Vec2(headX, headY), -- 568
		headR, -- 568
		Color(240, 222, 198, 255) -- 568
	) -- 568
	fgDraw:drawPolygon( -- 570
		{ -- 570
			Vec2(headX - f * headR * 1.28, headY - headR * 0.72), -- 571
			Vec2(headX - f * headR * 1.48, headY + headR * 0.35), -- 572
			Vec2(headX - f * headR * 0.25, headY + headR * 1.15), -- 573
			Vec2(headX + f * headR * 0.68, headY + headR * 0.82), -- 574
			Vec2(headX - f * headR * 0.18, headY + headR * 0.15), -- 575
			Vec2(headX - f * headR * 0.35, headY - headR * 0.78) -- 576
		}, -- 576
		Color(156, 114, 62, 248), -- 577
		1.1, -- 577
		Color(244, 214, 162, 200) -- 577
	) -- 577
	fgGlow:drawDot( -- 579
		Vec2(headX + f * headR * 0.45, headY + 1), -- 579
		2.2, -- 579
		toColor(PALETTE.amberCore) -- 579
	) -- 579
	local hasCompass = isControlled or p.room.key ~= "prologue" or p.phase ~= "prologue-wait" -- 582
	if hasCompass then -- 582
		local compX = x + f * cw * 0.65 -- 584
		local compY = by + H * 0.48 -- 585
		local glowPulse = 0.78 + 0.22 * math.sin(self.animTime * 3.2) -- 586
		fgGlow:drawDot( -- 587
			Vec2(compX, compY), -- 587
			2.6, -- 587
			toColor(PALETTE.amberCore, 250) -- 587
		) -- 587
		fillRadialGlow( -- 588
			fgGlow, -- 588
			compX, -- 588
			compY, -- 588
			26 * glowPulse, -- 588
			26 * glowPulse, -- 588
			Color(248, 206, 120, 78 * glowPulse), -- 588
			Color(248, 180, 72, 0), -- 588
			14 -- 588
		) -- 588
	end -- 588
	if afraid then -- 588
		self:drawFear(fgGlow, p, x, by + H + 16) -- 592
	end -- 592
	if isControlled and walking and not a.crouch and speed > 100 then -- 592
		local r = 10 + self.animTime * 32 % 24 -- 597
		fgGlow:drawRing( -- 598
			Vec2(x, by + 3), -- 598
			r, -- 598
			r + 1.5, -- 598
			Color(0, 0, 0, 0), -- 598
			1.1, -- 598
			toColor(PALETTE.amber, 95 * (1 - r / 36)) -- 598
		) -- 598
	end -- 598
end -- 449
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y) -- 602
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 603
	do -- 603
		local i = 0 -- 604
		while i < FEAR_MAX do -- 604
			local lit = i < p.escort.fear -- 605
			drawDiamond( -- 606
				fgGlow, -- 606
				x + (i - 1) * 13, -- 606
				y, -- 606
				4, -- 606
				5, -- 606
				toColor(lit and tint or PALETTE.steelDark, 215), -- 607
				1, -- 607
				toColor(tint, lit and 235 or 100) -- 607
			) -- 607
			i = i + 1 -- 604
		end -- 604
	end -- 604
end -- 602
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 611
	local x = cam:sx(e.x + f * 20) -- 612
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 613
	local dx = cam:sx(p.player.x) - x -- 614
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 615
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 616
	do -- 616
		local i = 0 -- 617
		while i < 8 do -- 617
			local a = length * i / 8 -- 618
			local b = length * (i + 1) / 8 -- 619
			fgGlow:drawSegment( -- 620
				Vec2(x + dx * a, y + dy * a), -- 620
				Vec2(x + dx * b, y + dy * b), -- 620
				1.3, -- 621
				Color(220, 120, 88, 210) -- 621
			) -- 621
			i = i + 2 -- 617
		end -- 617
	end -- 617
end -- 611
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 626
	local cx = cam:sx(e.x) -- 635
	local depth = e.depth or 0 -- 636
	local by = cam:sy(e.y, depth) -- 637
	local H = cam:len(e.h) -- 638
	local W = cam:len(e.w) -- 639
	local f = p.player.x >= e.x and 1 or -1 -- 640
	if e.kind == "target" then -- 640
		local targetLayer = p.room.depth == nil and 3 or depthOrder(depth, 3) -- 644
		fgDraw:drawEllipse( -- 645
			Vec2(cx, by + 1), -- 645
			W * 0.56, -- 645
			3.6, -- 645
			Color(12, 11, 13, 140) -- 645
		) -- 645
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 646
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 647
		if assets:tryPlacePath( -- 647
			"assets/art/props_ming.clip|target_dummy", -- 648
			"actor_target_" .. tostring(index), -- 648
			cx, -- 648
			by, -- 648
			H * 0.82, -- 648
			H * 0.96, -- 648
			{ -- 648
				anchorX = 0.5, -- 649
				anchorY = 0, -- 650
				preserveAspect = true, -- 651
				angle = angle, -- 652
				color = tint, -- 653
				opacity = e.alive and 1 or 0.76, -- 654
				layer = targetLayer -- 655
			} -- 655
		) then -- 655
			return -- 657
		end -- 657
		local lean = not e.alive and f * cam:len(16) or (e.hitT > 0 and f * cam:len(8) or 0) -- 659
		local postTopY = by + H * (e.alive and 0.78 or 0.42) -- 660
		fgDraw:drawSegment( -- 661
			Vec2( -- 661
				cx - cam:len(9), -- 661
				by -- 661
			), -- 661
			Vec2(cx + lean * 0.4, postTopY), -- 661
			math.max( -- 661
				2, -- 661
				cam:len(3.2) -- 661
			), -- 661
			Color(92, 64, 42, 255) -- 661
		) -- 661
		fgDraw:drawSegment( -- 662
			Vec2( -- 662
				cx + cam:len(9), -- 662
				by -- 662
			), -- 662
			Vec2(cx + lean * 0.4, postTopY), -- 662
			math.max( -- 662
				2, -- 662
				cam:len(3.2) -- 662
			), -- 662
			Color(76, 52, 34, 255) -- 662
		) -- 662
		local discX = cx + lean -- 663
		local discY = by + H * (e.alive and 0.56 or 0.3) -- 664
		local discR = math.max( -- 665
			7, -- 665
			cam:len(13) -- 665
		) -- 665
		local hitTint = e.hitT > 0 or not e.alive -- 666
		fgDraw:drawCircle( -- 667
			Vec2(discX, discY), -- 667
			discR, -- 667
			hitTint and Color(214, 152, 116, 245) or Color(196, 174, 134, 250) -- 667
		) -- 667
		fgDraw:drawRing( -- 668
			Vec2(discX, discY), -- 668
			discR * 0.62, -- 668
			discR * 0.76, -- 668
			Color(0, 0, 0, 0), -- 668
			1.4, -- 668
			Color(62, 46, 34, 230) -- 668
		) -- 668
		fgDraw:drawCircle( -- 669
			Vec2(discX, discY), -- 669
			discR * 0.3, -- 669
			toColor(PALETTE.rouge, hitTint and 255 or 220) -- 669
		) -- 669
		return -- 670
	end -- 670
	local enemyLayer = p.room.depth == nil and 3 or depthOrder(depth, 3) -- 673
	if e.alive and e.hitT <= 0 then -- 673
		local extraClip = "" -- 676
		local extraAnchorX = 0.5 -- 677
		local extraHeight = H * 0.96 -- 678
		local extraTint = Color(255, 255, 255, 255) -- 679
		if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 679
			extraClip = e.warnT > 0 and "enemy_shield_aim" or "enemy_shield_idle" -- 681
			extraAnchorX = e.warnT > 0 and 0.45 or 0.5 -- 682
			extraHeight = H * 0.94 -- 683
			if (e.shieldHp or 2) <= 1 then -- 683
				extraTint = Color(234, 198, 178, 255) -- 685
			end -- 685
		elseif e.kind == "breaker" then -- 685
			local swing = (e.swingT or 0) > 0 or e.warnT > 0 -- 688
			extraClip = swing and "enemy_breaker_aim" or "enemy_breaker_idle" -- 689
			extraAnchorX = swing and 0.52 or 0.38 -- 690
			extraHeight = H * (swing and 0.98 or 0.94) -- 691
		elseif e.kind == "leader" then -- 691
			extraClip = e.warnT > 0 and "enemy_leader_aim" or "enemy_leader_idle" -- 693
			extraAnchorX = e.warnT > 0 and 0.38 or 0.44 -- 694
			extraHeight = H * 1 -- 695
		end -- 695
		if extraClip ~= "" and assets:tryPlacePath( -- 695
			"assets/art/actors_extra.clip|" .. extraClip, -- 698
			"actor_enemy_" .. tostring(index), -- 699
			cx, -- 700
			by, -- 701
			W * 1.8, -- 702
			extraHeight, -- 703
			{ -- 704
				anchorX = extraAnchorX, -- 705
				anchorY = 0, -- 706
				preserveAspect = true, -- 707
				facing = f, -- 708
				color = extraTint, -- 709
				layer = enemyLayer -- 710
			} -- 710
		) then -- 710
			fgDraw:drawEllipse( -- 713
				Vec2(cx, by + 1), -- 713
				W * 0.58, -- 713
				3.8, -- 713
				Color(12, 11, 13, 145) -- 713
			) -- 713
			if e.kind == "breaker" and (e.swingT or 0) > 0 then -- 713
				fgGlow:drawArc( -- 715
					Vec2( -- 715
						cx + f * cam:len(10), -- 715
						by + H * 0.56 -- 715
					), -- 715
					cam:len(18), -- 715
					f > 0 and -40 or 140, -- 715
					f > 0 and 50 or 230, -- 715
					1.8, -- 715
					toColor(PALETTE.rouge, 195) -- 715
				) -- 715
			end -- 715
			if e.warnT > 0 then -- 715
				self:drawEnemyWarning( -- 718
					fgGlow, -- 718
					e, -- 718
					p, -- 718
					cam, -- 718
					f -- 718
				) -- 718
			end -- 718
			return -- 720
		end -- 720
	end -- 720
	local slot = "enemy_idle" -- 724
	if not e.alive then -- 724
		slot = "enemy_down" -- 726
	elseif e.hitT > 0 then -- 726
		slot = "enemy_hit" -- 728
	elseif e.warnT > 0 then -- 728
		slot = "enemy_aim" -- 730
	end -- 730
	local height = e.alive and H or H * 0.24 -- 732
	if assets:tryPlace( -- 732
		slot, -- 733
		"actor_enemy_" .. tostring(index), -- 733
		cx, -- 733
		by, -- 733
		W, -- 733
		height, -- 733
		{facing = f, opacity = e.alive and 1 or 0.78, layer = enemyLayer} -- 733
	) then -- 733
		if e.alive then -- 733
			self:drawEnemyArchetypeGear( -- 737
				fgDraw, -- 737
				fgGlow, -- 737
				assets, -- 737
				e, -- 737
				index, -- 737
				cx, -- 737
				by, -- 737
				H, -- 737
				f, -- 737
				cam, -- 737
				enemyLayer + 1 -- 737
			) -- 737
			if e.warnT > 0 then -- 737
				self:drawEnemyWarning( -- 739
					fgGlow, -- 739
					e, -- 739
					p, -- 739
					cam, -- 739
					f -- 739
				) -- 739
			end -- 739
		end -- 739
		return -- 742
	end -- 742
	if not e.alive then -- 742
		local flash = e.hitT > 0 and math.min(1, e.hitT / 0.4) or 0 -- 746
		fgDraw:drawPolygon( -- 747
			{ -- 747
				Vec2(cx - H * 0.3, by), -- 748
				Vec2(cx + H * 0.28, by), -- 749
				Vec2(cx + H * 0.2, by + H * 0.14), -- 750
				Vec2(cx - H * 0.24, by + H * 0.11) -- 751
			}, -- 751
			flash > 0.2 and Color(220, 120, 130, 220) or Color(28, 22, 34, 215) -- 752
		) -- 752
		if flash > 0 then -- 752
			fillRadialGlow( -- 754
				fgGlow, -- 754
				cx, -- 754
				by + 12, -- 754
				34 * flash, -- 754
				18 * flash, -- 754
				toColor(PALETTE.crimson, 180 * flash), -- 754
				Color(255, 48, 82, 0), -- 754
				12 -- 754
			) -- 754
		end -- 754
		return -- 756
	end -- 756
	local sw = H * 0.112 -- 759
	fgDraw:drawEllipse( -- 760
		Vec2(cx, by + 1), -- 760
		sw * 1.9, -- 760
		4, -- 760
		Color(4, 6, 10, 165) -- 760
	) -- 760
	local hipY = by + H * 0.44 -- 763
	local kneeY = by + H * 0.23 -- 764
	local shY = by + H * 0.79 -- 765
	fgDraw:drawSegment( -- 766
		Vec2(cx - 5, hipY), -- 766
		Vec2(cx - 7, kneeY), -- 766
		H * 0.044, -- 766
		Color(20, 16, 26, 255) -- 766
	) -- 766
	fgDraw:drawSegment( -- 767
		Vec2(cx - 7, kneeY), -- 767
		Vec2(cx - 8, by + 2), -- 767
		H * 0.038, -- 767
		Color(20, 16, 26, 255) -- 767
	) -- 767
	fgDraw:drawSegment( -- 768
		Vec2(cx + 5, hipY), -- 768
		Vec2(cx + 7, kneeY), -- 768
		H * 0.046, -- 768
		Color(28, 22, 36, 255) -- 768
	) -- 768
	fgDraw:drawSegment( -- 769
		Vec2(cx + 7, kneeY), -- 769
		Vec2(cx + 8, by + 2), -- 769
		H * 0.04, -- 769
		Color(28, 22, 36, 255) -- 769
	) -- 769
	fgDraw:drawPolygon( -- 771
		{ -- 771
			Vec2(cx - sw * 0.68, hipY), -- 772
			Vec2(cx + sw * 0.68, hipY), -- 773
			Vec2(cx + sw * 1.12, shY), -- 774
			Vec2(cx - sw * 1.12, shY) -- 775
		}, -- 775
		Color(111, 68, 55, 255), -- 776
		1.3, -- 776
		Color(143, 101, 66, 220) -- 776
	) -- 776
	fgDraw:drawPolygon( -- 777
		{ -- 777
			Vec2(cx - sw * 1.26, shY - 6), -- 778
			Vec2(cx + sw * 1.26, shY - 6), -- 779
			Vec2(cx + sw * 0.96, shY + 5), -- 780
			Vec2(cx - sw * 0.96, shY + 5) -- 781
		}, -- 781
		Color(98, 82, 62, 255) -- 782
	) -- 782
	local headR = H * 0.086 -- 784
	local headY = shY + headR * 1.32 -- 785
	fgDraw:drawCircle( -- 786
		Vec2(cx, headY), -- 786
		headR * 0.82, -- 786
		Color(187, 142, 103, 255) -- 786
	) -- 786
	fgDraw:drawPolygon( -- 787
		{ -- 787
			Vec2(cx - headR * 1.65, headY + headR * 0.22), -- 788
			Vec2(cx + headR * 1.65, headY + headR * 0.22), -- 789
			Vec2(cx - f * headR * 0.18, headY + headR * 1.22) -- 790
		}, -- 790
		Color(136, 105, 65, 255), -- 791
		1.1, -- 791
		Color(177, 145, 91, 220) -- 791
	) -- 791
	local gunX = cx + f * H * 0.34 -- 793
	local gunY = by + H * 0.69 -- 794
	fgDraw:drawSegment( -- 795
		Vec2(cx - f * 6, gunY - 2), -- 795
		Vec2(gunX, gunY), -- 795
		2.8, -- 795
		Color(118, 87, 61, 255) -- 795
	) -- 795
	self:drawEnemyArchetypeGear( -- 796
		fgDraw, -- 796
		fgGlow, -- 796
		assets, -- 796
		e, -- 796
		index, -- 796
		cx, -- 796
		by, -- 796
		H, -- 796
		f, -- 796
		cam, -- 796
		enemyLayer + 1 -- 796
	) -- 796
	if e.warnT > 0 then -- 796
		self:drawEnemyWarning( -- 798
			fgGlow, -- 798
			e, -- 798
			p, -- 798
			cam, -- 798
			f -- 798
		) -- 798
	end -- 798
end -- 626
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 803
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 803
		local shX = cx + f * cam:len(13) -- 817
		local cracked = (e.shieldHp or 2) <= 1 -- 818
		if not assets:tryPlace( -- 818
			"fe_gear_rattan_shield", -- 819
			"enemy_shield_" .. tostring(index), -- 819
			shX, -- 819
			by + H * 0.44, -- 819
			cam:len(22), -- 819
			H * 0.64, -- 819
			{ -- 819
				facing = f, -- 820
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 821
				layer = layer -- 822
			} -- 822
		) then -- 822
			local shW = math.max( -- 824
				5, -- 824
				cam:len(8) -- 824
			) -- 824
			fgDraw:drawRect( -- 825
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 825
				Color(96, 66, 42, 250), -- 825
				1.3, -- 825
				Color(168, 174, 180, 230) -- 825
			) -- 825
		end -- 825
		if cracked then -- 825
			fgDraw:drawSegment( -- 828
				Vec2( -- 828
					shX - cam:len(4), -- 828
					by + H * 0.3 -- 828
				), -- 828
				Vec2( -- 828
					shX + cam:len(4), -- 828
					by + H * 0.56 -- 828
				), -- 828
				1.4, -- 828
				Color(24, 18, 16, 235) -- 828
			) -- 828
		end -- 828
	elseif e.kind == "breaker" then -- 828
		local swing = (e.swingT or 0) > 0 -- 831
		local handleX0 = cx - f * cam:len(4) -- 832
		local handleY0 = by + H * 0.44 -- 833
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 834
		local tipY = by + H * (swing and 0.46 or 0.78) -- 835
		fgDraw:drawSegment( -- 836
			Vec2(handleX0, handleY0), -- 836
			Vec2(tipX, tipY), -- 836
			math.max( -- 836
				2.2, -- 836
				cam:len(3) -- 836
			), -- 836
			Color(98, 66, 44, 255) -- 836
		) -- 836
		fgDraw:drawPolygon( -- 837
			{ -- 837
				Vec2( -- 838
					tipX - f * cam:len(3), -- 838
					tipY - cam:len(4) -- 838
				), -- 838
				Vec2( -- 839
					tipX + f * cam:len(9), -- 839
					tipY - cam:len(1) -- 839
				), -- 839
				Vec2( -- 840
					tipX + f * cam:len(7), -- 840
					tipY + cam:len(9) -- 840
				), -- 840
				Vec2( -- 841
					tipX - f * cam:len(2), -- 841
					tipY + cam:len(6) -- 841
				) -- 841
			}, -- 841
			Color(148, 154, 162, 250), -- 842
			1, -- 842
			Color(224, 228, 232, 220) -- 842
		) -- 842
		if swing then -- 842
			fgGlow:drawArc( -- 844
				Vec2( -- 844
					cx + f * cam:len(10), -- 844
					by + H * 0.56 -- 844
				), -- 844
				cam:len(18), -- 844
				f > 0 and -40 or 140, -- 844
				f > 0 and 50 or 230, -- 844
				1.8, -- 844
				toColor(PALETTE.rouge, 195) -- 844
			) -- 844
		end -- 844
	elseif e.kind == "leader" then -- 844
		local topY = by + H * 1.02 -- 848
		fgDraw:drawSegment( -- 849
			Vec2(cx, topY), -- 849
			Vec2( -- 849
				cx - f * cam:len(10), -- 849
				topY + cam:len(9) -- 849
			), -- 849
			2.2, -- 849
			toColor(PALETTE.rouge, 240) -- 849
		) -- 849
		fgDraw:drawDot( -- 850
			Vec2( -- 850
				cx - f * cam:len(10), -- 850
				topY + cam:len(9) -- 850
			), -- 850
			2.6, -- 850
			toColor(PALETTE.crimsonCore, 235) -- 850
		) -- 850
	end -- 850
end -- 803
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 855
	local s = p.room.scavenger -- 862
	if s == nil then -- 862
		return -- 864
	end -- 864
	local cx = cam:sx(p.scavX) -- 866
	local by = cam:sy(s.y) -- 867
	local H = cam:len(s.h) -- 868
	local W = cam:len(26) -- 869
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 870
	local alert = p.scavChase or p.scavSee > 0 -- 873
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 874
	local eyeY = by + H * 0.8 -- 875
	local coneLen = cam:len(alert and 155 or 115) -- 876
	fgGlow:drawVertices({ -- 877
		{ -- 878
			Vec2(cx + f * 6, eyeY), -- 878
			toColor(coneCol, alert and 78 or 34) -- 878
		}, -- 878
		{ -- 879
			Vec2(cx + f * coneLen, by + H * 1.05), -- 879
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 879
		}, -- 879
		{ -- 880
			Vec2(cx + f * coneLen, by + 4), -- 880
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 880
		} -- 880
	}) -- 880
	local frame = 0 -- 883
	if p.scavState == "turn" then -- 883
		frame = 2 -- 885
	elseif p.scavState == "chase" then -- 885
		frame = math.floor(self.animTime * 12) % 2 == 0 and 3 or 1 -- 887
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 887
		frame = math.floor(self.animTime * 8) % 2 -- 889
	end -- 889
	if assets:tryPlace( -- 889
		"scavenger", -- 891
		"actor_scav", -- 891
		cx, -- 891
		by, -- 891
		W, -- 891
		H, -- 891
		{facing = f, frame = frame, layer = 3} -- 891
	) then -- 891
		return -- 892
	end -- 892
	fgDraw:drawEllipse( -- 895
		Vec2(cx, by + 1), -- 895
		W * 0.62, -- 895
		4, -- 895
		Color(4, 6, 10, 155) -- 895
	) -- 895
	local walk = p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" -- 896
	local stride = walk and math.sin(self.animTime * (p.scavState == "chase" and 13 or 7)) * W * 0.36 or 0 -- 897
	fgDraw:drawSegment( -- 899
		Vec2(cx - 4, by + H * 0.4), -- 899
		Vec2(cx - stride, by + 2), -- 899
		W * 0.16, -- 899
		Color(32, 30, 28, 255) -- 899
	) -- 899
	fgDraw:drawSegment( -- 900
		Vec2(cx + 4, by + H * 0.4), -- 900
		Vec2(cx + stride, by + 2), -- 900
		W * 0.16, -- 900
		Color(44, 40, 36, 255) -- 900
	) -- 900
	fgDraw:drawPolygon( -- 902
		{ -- 902
			Vec2(cx - W * 0.45, by + H * 0.25), -- 903
			Vec2(cx + W * 0.42, by + H * 0.25), -- 904
			Vec2(cx + f * W * 0.22 + W * 0.32, by + H * 0.78), -- 905
			Vec2(cx + f * W * 0.22 - W * 0.34, by + H * 0.74) -- 906
		}, -- 906
		Color(56, 52, 46, 255), -- 907
		1.2, -- 907
		Color(128, 118, 100, 180) -- 907
	) -- 907
	local headX = cx + f * 5 -- 909
	local headY = by + H * 0.88 -- 910
	fgDraw:drawCircle( -- 911
		Vec2(headX, headY), -- 911
		W * 0.3, -- 911
		Color(42, 38, 34, 255) -- 911
	) -- 911
	fgGlow:drawDot( -- 912
		Vec2(headX + f * 6, headY), -- 912
		3, -- 912
		toColor(coneCol, 245) -- 912
	) -- 912
	local indY = by + H + 18 -- 915
	if p.scavChase then -- 915
		drawDiamond( -- 917
			fgGlow, -- 917
			cx, -- 917
			indY, -- 917
			9, -- 917
			12, -- 917
			toColor(PALETTE.crimson, 240), -- 917
			1.5, -- 917
			toColor(PALETTE.crimsonCore) -- 917
		) -- 917
	elseif p.scavSee > 0 then -- 917
		local frac = math.min(1, p.scavSee / 24) -- 919
		fgGlow:drawArc( -- 920
			Vec2(cx, indY), -- 920
			11, -- 920
			90, -- 920
			90 - 360 * frac, -- 920
			2.4, -- 920
			toColor(PALETTE.crimson, 235) -- 920
		) -- 920
		fgGlow:drawDot( -- 921
			Vec2(cx, indY), -- 921
			3, -- 921
			toColor(PALETTE.amber) -- 921
		) -- 921
	elseif p.scavState == "turn" or p.scavState == "walk" then -- 921
		drawDiamond( -- 923
			fgGlow, -- 923
			cx, -- 923
			indY, -- 923
			6, -- 923
			8, -- 923
			toColor(PALETTE.amber, 220) -- 923
		) -- 923
	end -- 923
end -- 855
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 928
	local cx = cam:sx(p.dogX) -- 935
	local by = cam:sy(0) -- 936
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 937
	local W = cam:len(34) -- 938
	local H = cam:len(28) -- 939
	local frame = 0 -- 941
	if p.dogState == "ear" then -- 941
		frame = 1 -- 943
	elseif p.dogState == "sniff" then -- 943
		frame = 3 -- 945
	elseif p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back" then -- 945
		frame = math.floor(self.animTime * (p.dogState == "chase" and 14 or 8)) % 2 == 0 and 0 or 2 -- 947
	end -- 947
	if assets:tryPlace( -- 947
		"dog", -- 949
		"actor_dog", -- 949
		cx, -- 949
		by, -- 949
		W, -- 949
		H, -- 949
		{facing = f, frame = frame, layer = 3} -- 949
	) then -- 949
		return -- 950
	end -- 950
	fgDraw:drawEllipse( -- 953
		Vec2(cx, by + 1), -- 953
		W * 0.56, -- 953
		3.5, -- 953
		Color(4, 8, 10, 155) -- 953
	) -- 953
	local running = p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back" -- 954
	local gallop = running and math.sin(self.animTime * (p.dogState == "chase" and 18 or 10)) * 9 or 0 -- 955
	fgDraw:drawSegment( -- 958
		Vec2(cx - f * W * 0.28, by + H * 0.48), -- 958
		Vec2(cx - f * W * 0.36 - gallop, by + 2), -- 958
		2.8, -- 958
		Color(26, 30, 34, 255) -- 958
	) -- 958
	fgDraw:drawSegment( -- 959
		Vec2(cx + f * W * 0.28, by + H * 0.48), -- 959
		Vec2(cx + f * W * 0.34 + gallop, by + 2), -- 959
		2.8, -- 959
		Color(36, 40, 44, 255) -- 959
	) -- 959
	fgDraw:drawPolygon( -- 961
		{ -- 961
			Vec2(cx - W * 0.42, by + H * 0.36), -- 962
			Vec2(cx + W * 0.38, by + H * 0.42), -- 963
			Vec2(cx + W * 0.34, by + H * 0.78), -- 964
			Vec2(cx - W * 0.38, by + H * 0.72) -- 965
		}, -- 965
		Color(38, 42, 48, 255), -- 966
		1.2, -- 966
		Color(102, 118, 126, 175) -- 966
	) -- 966
	local hx = cx + f * W * 0.42 -- 967
	local hy = by + H * 0.84 -- 968
	fgDraw:drawPolygon( -- 969
		{ -- 969
			Vec2(hx - f * 8, hy - 6), -- 970
			Vec2(hx + f * 12, hy - 2), -- 971
			Vec2(hx + f * 4, hy + 8), -- 972
			Vec2(hx - f * 6, hy + 14) -- 973
		}, -- 973
		Color(44, 48, 54, 255) -- 974
	) -- 974
	local alert = p.dogState == "ear" or p.dogState == "chase" -- 976
	local eyeCol = alert and PALETTE.crimson or PALETTE.amber -- 977
	fgGlow:drawDot( -- 978
		Vec2(hx + f * 4, hy + 2), -- 978
		2.8, -- 978
		toColor(eyeCol, 250) -- 978
	) -- 978
	fillRadialGlow( -- 979
		fgGlow, -- 979
		hx + f * 4, -- 979
		hy + 2, -- 979
		16, -- 979
		16, -- 979
		toColor(eyeCol, alert and 135 or 70), -- 979
		Color(eyeCol.r, eyeCol.g, eyeCol.b, 0), -- 979
		12 -- 979
	) -- 979
	if alert then -- 979
		local r = 12 + self.animTime * 42 % 24 -- 982
		fgGlow:drawArc( -- 983
			Vec2(hx, hy + 12), -- 983
			r, -- 983
			35, -- 983
			145, -- 983
			1.8, -- 983
			toColor(PALETTE.crimson, 210 * (1 - r / 38)) -- 983
		) -- 983
	end -- 983
end -- 928
return ____exports -- 928