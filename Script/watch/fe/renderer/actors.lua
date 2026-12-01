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
	self.enemyLastX = {} -- 90
end -- 72
function ActorsRenderer.prototype.reset(self, p) -- 92
	self.slideDust = {} -- 93
	self.dustCooldown = 0 -- 94
	self.slideDuration = 0 -- 95
	self.slideRemainder = 0 -- 96
	self.strideTick = p.ticks -- 97
	self.playerStride = strideAt(p.player) -- 98
	self.partnerStride = strideAt(p.partner) -- 99
	self.animTime = 0 -- 100
	self.previousHp = p.hp -- 101
	self.previousAxle = p.cartAxle -- 102
	self.cartMoving = false -- 103
	self.previousBottle = p.hasBottle -- 104
	self.previousTrace = p.trace -- 105
	self.hitUntil = -1 -- 106
	self.throwUntil = -1 -- 107
	self.shotUntil = -1 -- 108
	self.enemyLastX = {} -- 109
end -- 92
function ActorsRenderer.prototype.update(self, dt, p) -- 113
	self.animTime = self.animTime + dt -- 114
	if p.hp < self.previousHp or p.gateNeedConfirm then -- 114
		self.hitUntil = p.ticks + 14 -- 116
	end -- 116
	if self.previousBottle and not p.hasBottle and p.bottleFly ~= nil then -- 116
		self.throwUntil = p.ticks + 12 -- 119
	end -- 119
	if p.trace ~= nil and p.trace ~= self.previousTrace then -- 119
		self.shotUntil = p.ticks + 7 -- 122
	end -- 122
	self.cartMoving = math.abs(p.cartAxle - self.previousAxle) > 0.01 -- 124
	self.previousAxle = p.cartAxle -- 125
	self.previousHp = p.hp -- 126
	self.previousBottle = p.hasBottle -- 127
	self.previousTrace = p.trace -- 128
	local ____opt_0 = self.playerStride -- 128
	if (____opt_0 and ____opt_0.actor) ~= p.player then -- 128
		self.playerStride = strideAt(p.player) -- 130
	end -- 130
	local ____opt_2 = self.partnerStride -- 130
	if (____opt_2 and ____opt_2.actor) ~= p.partner then -- 130
		self.partnerStride = strideAt(p.partner) -- 133
	end -- 133
	local steps = math.max(0, p.ticks - self.strideTick) -- 135
	advanceStride(self.playerStride, steps, dt) -- 136
	advanceStride(self.partnerStride, steps, dt) -- 137
	self.strideTick = p.ticks -- 138
	self:updateSlide(dt, steps, p, self.playerStride.speed) -- 139
end -- 113
function ActorsRenderer.prototype.slidePhase(self, a) -- 142
	local remaining = math.max(0, a.rollT - self.slideRemainder) -- 143
	return self.slideDuration > 0 and 1 - remaining / self.slideDuration or 0 -- 144
end -- 142
function ActorsRenderer.prototype.updateSlide(self, dt, steps, p, speed) -- 147
	local a = p.player -- 148
	if not p.childMode and a.rollT > 0 then -- 148
		self.slideRemainder = self.slideDuration == 0 and 0 or math.max( -- 151
			0, -- 152
			math.min(STEP, self.slideRemainder + dt - steps * STEP) -- 152
		) -- 152
		self.slideDuration = math.max(self.slideDuration, a.rollT) -- 153
		local progress = self:slidePhase(a) -- 154
		self.dustCooldown = self.dustCooldown - dt -- 155
		if a.onGround and speed > 8 and progress >= 0.16 and progress < 0.77 and self.dustCooldown <= 0 then -- 155
			local ____self_slideDust_4 = self.slideDust -- 155
			____self_slideDust_4[#____self_slideDust_4 + 1] = { -- 157
				x = a.x + a.facing * a.h * 0.34, -- 158
				y = a.y, -- 159
				depth = a.depth, -- 160
				facing = a.facing, -- 161
				life = DUST_LIFE -- 162
			} -- 162
			self.dustCooldown = 0.038 -- 164
		end -- 164
	else -- 164
		self.slideDuration = 0 -- 167
		self.slideRemainder = 0 -- 168
		self.dustCooldown = 0 -- 169
	end -- 169
	local write = 0 -- 171
	for ____, dust in ipairs(self.slideDust) do -- 172
		dust.life = dust.life - dt -- 173
		if dust.life > 0 then -- 173
			self.slideDust[write + 1] = dust -- 175
			write = write + 1 -- 176
		end -- 176
	end -- 176
	__TS__ArraySetLength(self.slideDust, write) -- 176
end -- 147
function ActorsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, pose) -- 182
	self:drawSlideDust(fgGlow, cam) -- 190
	local i = 0 -- 193
	do -- 193
		i = 0 -- 194
		while i < #p.enemies do -- 194
			self:drawEnemy( -- 195
				fgDraw, -- 195
				fgGlow, -- 195
				assets, -- 195
				p.enemies[i + 1], -- 195
				i, -- 195
				p, -- 195
				cam -- 195
			) -- 195
			i = i + 1 -- 194
		end -- 194
	end -- 194
	if p.room.key == "village" and p.room.scavenger ~= nil then -- 194
		self:drawScavenger( -- 200
			fgDraw, -- 200
			fgGlow, -- 200
			assets, -- 200
			p, -- 200
			cam -- 200
		) -- 200
	end -- 200
	if p.room.key == "forest" and p.room.story ~= nil and p.room.story.dog ~= nil then -- 200
		self:drawDog( -- 205
			fgDraw, -- 205
			fgGlow, -- 205
			assets, -- 205
			p, -- 205
			cam -- 205
		) -- 205
	end -- 205
	if p.partner.alive and p:isPartyActorVisible(p.partner) and not (pose and pose.partner) then -- 205
		local partnerIsChild = p.partner.w <= 28 -- 210
		if partnerIsChild then -- 210
			self:drawXiaoman( -- 212
				fgDraw, -- 212
				fgGlow, -- 212
				assets, -- 212
				p.partner, -- 212
				p, -- 212
				cam, -- 212
				false -- 212
			) -- 212
		else -- 212
			self:drawZhouShu( -- 214
				fgDraw, -- 214
				fgGlow, -- 214
				assets, -- 214
				p.partner, -- 214
				p, -- 214
				cam, -- 214
				false -- 214
			) -- 214
		end -- 214
	end -- 214
	if p.player.alive and p:isPartyActorVisible(p.player) then -- 214
		if p.childMode then -- 214
			self:drawXiaoman( -- 221
				fgDraw, -- 221
				fgGlow, -- 221
				assets, -- 221
				p.player, -- 221
				p, -- 221
				cam, -- 221
				true -- 221
			) -- 221
		else -- 221
			self:drawZhouShu( -- 223
				fgDraw, -- 223
				fgGlow, -- 223
				assets, -- 223
				p.player, -- 223
				p, -- 223
				cam, -- 223
				true, -- 223
				pose and pose.player -- 223
			) -- 223
		end -- 223
	end -- 223
end -- 182
function ActorsRenderer.prototype.drawSlideDust(self, draw, cam) -- 228
	for ____, dust in ipairs(self.slideDust) do -- 229
		local alpha = dust.life / DUST_LIFE -- 230
		local spread = 1 - alpha -- 231
		local x = cam:sx(dust.x - dust.facing * spread * 17) -- 232
		local y = cam:sy(dust.y + 1.5 + spread * 2, dust.depth) -- 233
		draw:drawEllipse( -- 234
			Vec2(x, y), -- 234
			cam:len(5 + spread * 7), -- 234
			cam:len(1.5 + spread * 2), -- 234
			Color(166, 147, 124, 170 * alpha) -- 235
		) -- 235
		draw:drawDot( -- 236
			Vec2( -- 236
				x - dust.facing * cam:len(3), -- 236
				y + cam:len(4) -- 236
			), -- 236
			cam:len(1.1), -- 237
			Color(195, 174, 148, 135 * alpha) -- 237
		) -- 237
	end -- 237
end -- 228
function ActorsRenderer.prototype.supportGroundY(self, p, a) -- 242
	local half = a.w * 0.5 -- 243
	local g = 0 -- 244
	local i = 0 -- 245
	do -- 245
		i = 0 -- 246
		while i < #p.room.floors do -- 246
			local f = p.room.floors[i + 1] -- 247
			if a.x + half > f.x0 and a.x - half < f.x1 and f.y <= a.y + 0.5 and f.y > g then -- 247
				g = f.y -- 249
			end -- 249
			i = i + 1 -- 246
		end -- 246
	end -- 246
	do -- 246
		i = 0 -- 252
		while i < #p.boxes do -- 252
			do -- 252
				local b = p.boxes[i + 1] -- 253
				if b.broken == true or b.hidden == true or b.soft == true then -- 253
					goto __continue44 -- 255
				end -- 255
				if a.x + half > b.x0 and a.x - half < b.x1 and b.y1 <= a.y + 0.5 and b.y1 > g and overlapsDepth(a.depth, b.depth, ACTOR_DEPTH_HALF) then -- 255
					g = b.y1 -- 259
				end -- 259
			end -- 259
			::__continue44:: -- 259
			i = i + 1 -- 252
		end -- 252
	end -- 252
	return g -- 262
end -- 242
function ActorsRenderer.prototype.drawZhouShu(self, fgDraw, fgGlow, assets, a, p, cam, isControlled, bodyPlaced) -- 266
	if bodyPlaced == nil then -- 266
		bodyPlaced = false -- 274
	end -- 274
	local cx = cam:sx(a.x) -- 276
	local by = cam:sy(a.y, a.depth) -- 277
	local depthEnabled = p.room.depth ~= nil -- 278
	local shadowY = depthEnabled and not a.onGround and cam:sy( -- 279
		self:supportGroundY(p, a), -- 279
		a.depth -- 279
	) or by -- 279
	local H = cam:len(a.h) -- 280
	local W = cam:len(a.w) -- 281
	local f = a.facing -- 282
	local speed = math.max( -- 283
		math.abs(a.vx), -- 283
		math.abs(a.depthSpeed) -- 283
	) -- 283
	local slot = "soldier_idle" -- 285
	local height = H -- 286
	local frame = 0 -- 287
	local facing = f -- 288
	local step = math.floor(self.animTime * 10) -- 289
	local ____isControlled_9 -- 290
	if isControlled then -- 290
		____isControlled_9 = self.playerStride -- 290
	else -- 290
		____isControlled_9 = self.partnerStride -- 290
	end -- 290
	local gait = ____isControlled_9 -- 290
	if isControlled and p.ticks < self.hitUntil then -- 290
		slot = "soldier_hit" -- 292
	elseif a.rollT > 0 then -- 292
		slot = "soldier_slide" -- 294
		local progress = self:slidePhase(a) -- 295
		frame = progress < 0.16 and 0 or (progress < 0.64 and 1 or (progress < 0.82 and 2 or 3)) -- 296
	elseif p.phase == "prologue-give" then -- 296
		slot = "soldier_offer" -- 298
		height = height * 0.75 -- 299
		facing = p.partner.x >= a.x and 1 or -1 -- 300
	elseif isControlled and p.gripping then -- 300
		slot = "soldier_push" -- 302
		frame = self.cartMoving and step or 0 -- 303
		facing = p.room.cart.handleOffset < 0 and 1 or -1 -- 304
		height = height * 0.91 -- 305
	elseif isControlled and p.escort.state == "calming" then -- 305
		slot = "soldier_knock" -- 307
		local calm = p.escort.calmTick -- 308
		frame = (calm >= 12 and calm < 18 or calm >= 36 and calm < 42) and 1 or 0 -- 309
		height = height * 0.76 -- 310
	else -- 310
		local ____temp_12 = p.phase == "gate-send" -- 311
		if ____temp_12 then -- 311
			local ____opt_10 = p.room.story -- 311
			____temp_12 = (____opt_10 and ____opt_10.gate) ~= nil -- 311
		end -- 311
		if ____temp_12 and math.abs(a.x - p.room.story.gate.doorX) <= 60 and speed <= 8 then -- 311
			slot = "soldier_hold" -- 313
			height = height * 1.11 -- 314
		elseif isControlled and p.ticks < self.shotUntil then -- 314
			local running = speed > 8 -- 316
			slot = running and "soldier_fire_move" or "soldier_fire" -- 317
			frame = running and step or 0 -- 318
			facing = p.trace ~= nil and p.trace.x1 < p.trace.x0 and -1 or 1 -- 319
		elseif a.covered or isControlled and p.coverHug then -- 319
			slot = "soldier_cover" -- 321
			height = height * 0.77 -- 322
		elseif (gait and gait.speed or 0) > 8 then -- 322
			slot = "soldier_run" -- 324
			frame = step -- 325
		end -- 325
	end -- 325
	local pose = { -- 327
		facing = facing, -- 328
		frame = frame, -- 328
		layer = depthEnabled and depthOrder(a.depth, 4) or 4 -- 328
	} -- 328
	local sliding = not bodyPlaced and slot == "soldier_slide" and assets:tryPlaceSlide( -- 330
		"actor_soldier", -- 331
		cx, -- 331
		by, -- 331
		W, -- 331
		height, -- 331
		self:slidePhase(a), -- 331
		pose -- 331
	) -- 331
	local running = not bodyPlaced and (slot == "soldier_run" or slot == "soldier_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 332
		"soldier", -- 334
		"actor_soldier", -- 334
		cx, -- 334
		by, -- 334
		W, -- 334
		height, -- 334
		gait.cycle, -- 334
		pose, -- 334
		gait.effort -- 334
	) -- 334
	if bodyPlaced or sliding or running or assets:tryPlace( -- 334
		slot, -- 335
		"actor_soldier", -- 335
		cx, -- 335
		by, -- 335
		W, -- 335
		height, -- 335
		pose -- 335
	) then -- 335
		if p:isPartyActorVisible(a) then -- 335
			fgDraw:drawEllipse( -- 337
				Vec2(cx, shadowY + 1), -- 337
				W * 0.54, -- 337
				4, -- 337
				Color(12, 11, 13, 145) -- 337
			) -- 337
		end -- 337
		return -- 339
	end -- 339
	if p:isPartyActorVisible(a) then -- 339
		fgDraw:drawEllipse( -- 344
			Vec2(cx, shadowY + 1), -- 344
			H * 0.24, -- 344
			4.5, -- 344
			Color(3, 5, 10, 175) -- 344
		) -- 344
	end -- 344
	local walking = speed > 10 and a.onGround -- 347
	local stride = walking and math.sin(self.animTime * 12.5) or 0 -- 348
	local bob = walking and math.abs(math.cos(self.animTime * 12.5)) * 3.5 or math.sin(self.animTime * 2.6) * 1.4 -- 349
	local calming = not p.childMode and p.escort.state == "calming" -- 350
	local rolling = a.rollT > 0 -- 351
	local crouching = a.covered or calming or rolling -- 352
	local bodyH = rolling and H * 0.62 or (crouching and H * 0.82 or H) -- 355
	local lean = rolling and f * H * 0.14 or (p.gripping and f * H * 0.1 or (walking and f * 6 or f * 2)) -- 356
	local sw = H * 0.115 -- 357
	local hipY = by + bodyH * 0.44 + bob * 0.4 -- 360
	local kneeY = by + bodyH * 0.23 -- 361
	local stepX = stride * H * 0.15 -- 362
	local legDark = Color(14, 21, 34, 255) -- 363
	local legFront = Color(26, 38, 58, 255) -- 364
	local bkX = cx - f * 4 - stepX * 0.5 -- 366
	local bfX = cx - f * 8 - stepX -- 367
	fgDraw:drawSegment( -- 368
		Vec2(cx - f * 3, hipY), -- 368
		Vec2(bkX, kneeY), -- 368
		H * 0.044, -- 368
		legDark -- 368
	) -- 368
	fgDraw:drawSegment( -- 369
		Vec2(bkX, kneeY), -- 369
		Vec2(bfX, by + 3), -- 369
		H * 0.038, -- 369
		legDark -- 369
	) -- 369
	local fkX = cx + f * 6 + stepX * 0.55 -- 371
	local ffX = cx + f * 7 + stepX -- 372
	fgDraw:drawSegment( -- 373
		Vec2(cx + f * 3, hipY), -- 373
		Vec2(fkX, kneeY), -- 373
		H * 0.048, -- 373
		legFront -- 373
	) -- 373
	fgDraw:drawSegment( -- 374
		Vec2(fkX, kneeY), -- 374
		Vec2(ffX, by + 3), -- 374
		H * 0.042, -- 374
		legFront -- 374
	) -- 374
	fgDraw:drawSegment( -- 376
		Vec2(ffX - f * 2, by + 3), -- 376
		Vec2(ffX + f * 9, by + 3), -- 376
		3.4, -- 376
		Color(42, 60, 86, 255) -- 376
	) -- 376
	local shY = by + bodyH * 0.8 + bob -- 379
	local coatDrag = -f * (walking and 24 or (rolling and 34 or 14)) + math.sin(self.animTime * 4.4) * 4 -- 380
	fgDraw:drawPolygon( -- 381
		{ -- 381
			Vec2(cx - f * sw * 0.75 + lean * 0.5, shY - 6), -- 382
			Vec2(cx + f * sw * 0.35 + lean * 0.5, hipY + 4), -- 383
			Vec2(cx - f * sw * 0.25 + coatDrag * 0.45, by + bodyH * 0.16), -- 384
			Vec2(cx - f * sw * 1.15 + coatDrag, by + bodyH * 0.22) -- 385
		}, -- 385
		Color(16, 26, 42, 248), -- 386
		1.2, -- 386
		Color(64, 118, 164, 195) -- 386
	) -- 386
	fgDraw:drawPolygon( -- 389
		{ -- 389
			Vec2(cx - sw * 0.62 + lean * 0.45, hipY), -- 390
			Vec2(cx + sw * 0.62 + lean * 0.45, hipY), -- 391
			Vec2(cx + sw * 1.05 + lean, shY), -- 392
			Vec2(cx - sw * 0.98 + lean, shY) -- 393
		}, -- 393
		Color(24, 38, 60, 255), -- 394
		1.3, -- 394
		toColor(PALETTE.rimSilver, 190) -- 394
	) -- 394
	fgDraw:drawSegment( -- 396
		Vec2(cx - sw * 0.7 + lean, shY - 2), -- 397
		Vec2(cx + sw * 0.5 + lean * 0.5, hipY + 6), -- 398
		2.4, -- 399
		Color(173, 155, 125, 225) -- 400
	) -- 400
	fgDraw:drawPolygon( -- 402
		{ -- 402
			Vec2(cx - sw * 1.18 + lean, shY - 6), -- 403
			Vec2(cx + sw * 1.12 + lean, shY - 3), -- 404
			Vec2(cx + sw * 0.9 + lean, shY + 5), -- 405
			Vec2(cx - sw * 0.95 + lean, shY + 4) -- 406
		}, -- 406
		Color(99, 105, 103, 248) -- 407
	) -- 407
	local headR = H * 0.088 -- 410
	local headX = cx + lean + f * 3 -- 411
	local headY = shY + headR * 1.35 -- 412
	fgDraw:drawCircle( -- 413
		Vec2(headX, headY - headR * 0.12), -- 413
		headR * 0.86, -- 413
		Color(181, 139, 106, 255) -- 413
	) -- 413
	fgDraw:drawEllipse( -- 414
		Vec2(headX, headY + headR * 0.5), -- 414
		headR * 1.12, -- 414
		headR * 0.72, -- 414
		Color(66, 73, 76, 255) -- 414
	) -- 414
	fgDraw:drawSegment( -- 415
		Vec2(headX - headR, headY + 1), -- 415
		Vec2(headX + headR, headY + 1), -- 415
		1.6, -- 416
		Color(97, 103, 101, 255) -- 416
	) -- 416
	fgDraw:drawSegment( -- 417
		Vec2(headX, headY + headR), -- 417
		Vec2(headX - f * headR * 0.38, headY + headR * 1.48), -- 417
		1.6, -- 418
		Color(177, 78, 51, 255) -- 418
	) -- 418
	if isControlled and not calming and not rolling and not p.gripping then -- 418
		local gunPivotX = cx + lean + f * sw * 0.35 -- 422
		local gunPivotY = shY - bodyH * 0.1 -- 423
		local aimDx = f -- 424
		local aimDy = 0 -- 425
		if p.aimX > 0 or p.aimY > 0 then -- 425
			aimDx = p.aimX - gunPivotX -- 427
			aimDy = p.aimY - gunPivotY -- 428
			local dLen = math.sqrt(aimDx * aimDx + aimDy * aimDy) -- 429
			if dLen > 4 then -- 429
				aimDx = aimDx / dLen -- 431
				aimDy = aimDy / dLen -- 432
			end -- 432
		end -- 432
		local barrelLen = H * 0.34 -- 435
		local tipX = gunPivotX + aimDx * barrelLen -- 436
		local tipY = gunPivotY + aimDy * barrelLen -- 437
		local stockX = gunPivotX - aimDx * (H * 0.08) -- 438
		local stockY = gunPivotY - aimDy * (H * 0.08) -- 439
		fgDraw:drawSegment( -- 441
			Vec2(cx + lean, shY - 5), -- 441
			Vec2(gunPivotX + aimDx * 14, gunPivotY + aimDy * 14 - 4), -- 441
			3.6, -- 441
			Color(26, 40, 62, 255) -- 441
		) -- 441
		fgDraw:drawSegment( -- 442
			Vec2(stockX, stockY), -- 442
			Vec2(gunPivotX + aimDx * barrelLen * 0.62, gunPivotY + aimDy * barrelLen * 0.62), -- 442
			3.8, -- 442
			Color(105, 71, 50, 255) -- 442
		) -- 442
		fgDraw:drawSegment( -- 443
			Vec2(gunPivotX, gunPivotY), -- 443
			Vec2(tipX, tipY), -- 443
			1.8, -- 443
			Color(145, 140, 128, 245) -- 443
		) -- 443
	elseif calming then -- 443
		fgDraw:drawSegment( -- 445
			Vec2(cx + lean, shY - 6), -- 445
			Vec2(cx + f * sw * 2.1, shY - 14), -- 445
			3, -- 445
			Color(196, 222, 240, 235) -- 445
		) -- 445
		fgGlow:drawDot( -- 446
			Vec2(cx + f * sw * 2.15, shY - 14), -- 446
			3.6, -- 446
			toColor(PALETTE.amber, 225) -- 446
		) -- 446
	end -- 446
end -- 266
function ActorsRenderer.prototype.drawXiaoman(self, fgDraw, fgGlow, assets, a, p, cam, isControlled) -- 452
	local cx = cam:sx(a.x) -- 461
	local by = cam:sy(a.y, a.depth) -- 462
	local depthEnabled = p.room.depth ~= nil -- 463
	local shadowY = depthEnabled and not a.onGround and cam:sy( -- 464
		self:supportGroundY(p, a), -- 464
		a.depth -- 464
	) or by -- 464
	local H = cam:len(a.h) -- 465
	local W = cam:len(a.w) -- 466
	local f = a.facing -- 467
	local speed = math.max( -- 468
		math.abs(a.vx), -- 468
		math.abs(a.depthSpeed) -- 468
	) -- 468
	local ____isControlled_15 -- 469
	if isControlled then -- 469
		____isControlled_15 = self.playerStride -- 469
	else -- 469
		____isControlled_15 = self.partnerStride -- 469
	end -- 469
	local gait = ____isControlled_15 -- 469
	local afraid = not isControlled and p.escort.fear > 0 -- 471
	local slot = "child_idle" -- 472
	local height = H -- 473
	local frame = 0 -- 474
	local step = math.floor(self.animTime * 10) -- 475
	local nearCover = __TS__ArraySome( -- 476
		p.room.solids, -- 476
		function(____, solid) return not solid.decorative and solid.h <= 64 and solid.y <= 2 and overlapsDepth(a.depth, solid.depth, ACTOR_DEPTH_HALF) and math.min( -- 476
			math.abs(a.x - solid.x), -- 479
			math.abs(a.x - solid.x - solid.w) -- 479
		) <= 30 end -- 479
	) -- 479
	if p.phase == "tower-knock" and (p.phaseTick < 6 or p.phaseTick >= 12 and p.phaseTick < 18) then -- 479
		slot = "child_knock" -- 482
	elseif p.phase == "tower-given" and p.phaseTick >= 60 and p.phaseTick < 120 or p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 482
		slot = "child_offer" -- 485
	elseif isControlled and p.ticks < self.throwUntil then -- 485
		slot = "child_throw" -- 487
	elseif isControlled and p.hasBottle and p.aimHold > 0 then -- 487
		slot = "child_aim" -- 489
	elseif isControlled and p.gripping then -- 489
		slot = "child_pull" -- 491
		frame = self.cartMoving and step or 0 -- 492
	elseif afraid and p.escort.state == "frozen" then -- 492
		slot = "child_fear" -- 494
		height = height * 0.74 -- 495
	elseif not isControlled and nearCover and (p.room.key == "street" or p.room.key == "checkpoint") and speed < 8 then -- 495
		slot = "child_peek" -- 498
		height = height * 0.83 -- 499
	elseif a.crouch then -- 499
		slot = "child_crouch" -- 501
		frame = speed > 8 and step or 0 -- 502
	elseif (gait and gait.speed or 0) > 8 then -- 502
		slot = "child_run" -- 504
		frame = step -- 505
	end -- 505
	local facing = slot == "child_pull" and (p.room.cart.handleOffset < 0 and 1 or -1) or f -- 507
	local pose = { -- 508
		facing = facing, -- 509
		frame = frame, -- 509
		layer = depthEnabled and depthOrder(a.depth, 5) or 5 -- 509
	} -- 509
	local running = (slot == "child_run" or slot == "child_idle") and a.onGround and gait ~= nil and gait.effort > 0 and assets:tryPlaceRun( -- 511
		"child", -- 513
		"actor_child", -- 513
		cx, -- 513
		by, -- 513
		W, -- 513
		height, -- 513
		gait.cycle, -- 513
		pose, -- 513
		gait.effort -- 513
	) -- 513
	if running or assets:tryPlace( -- 513
		slot, -- 514
		"actor_child", -- 514
		cx, -- 514
		by, -- 514
		W, -- 514
		height, -- 514
		pose -- 514
	) then -- 514
		fgDraw:drawEllipse( -- 515
			Vec2(cx, shadowY + 1), -- 515
			W * 0.48, -- 515
			3, -- 515
			Color(12, 11, 13, 125) -- 515
		) -- 515
		if afraid then -- 515
			self:drawFear(fgGlow, p, cx, by + height + 14) -- 517
		end -- 517
		return -- 519
	end -- 519
	local jitter = not isControlled and p.escort.state == "frozen" and math.sin(self.animTime * 42) * 2.2 or 0 -- 522
	local x = cx + jitter -- 523
	local fullRef = a.crouch and H * 1.35 or H -- 525
	local cw = fullRef * 0.16 -- 526
	fgDraw:drawEllipse( -- 529
		Vec2(x, shadowY + 1), -- 529
		cw * 1.15, -- 529
		3.6, -- 529
		Color(4, 6, 10, 155) -- 529
	) -- 529
	local walking = speed > 6 and a.onGround -- 531
	local stride = walking and math.sin(self.animTime * 11) or 0 -- 532
	local bob = walking and math.abs(math.cos(self.animTime * 11)) * 2.8 or math.sin(self.animTime * 2.8) * 1.1 -- 533
	local hipY = by + H * 0.3 -- 536
	local legSwing = stride * cw * 0.85 -- 537
	fgDraw:drawSegment( -- 538
		Vec2(x - 2, hipY), -- 538
		Vec2(x - legSwing, by + 2), -- 538
		math.max(2.6, cw * 0.22), -- 538
		Color(34, 30, 38, 255) -- 538
	) -- 538
	fgDraw:drawSegment( -- 539
		Vec2(x + 2, hipY), -- 539
		Vec2(x + legSwing, by + 2), -- 539
		math.max(2.8, cw * 0.24), -- 539
		Color(52, 46, 56, 255) -- 539
	) -- 539
	local cloakTopY = by + H * (a.crouch and 0.68 or 0.74) + bob -- 542
	local cloakBotY = by + H * 0.2 -- 543
	local cloakDrag = -f * (walking and 14 or 6) + math.sin(self.animTime * 3.8) * 2.8 -- 544
	fgDraw:drawPolygon( -- 545
		{ -- 545
			Vec2(x - cw * 1.05 + cloakDrag * 0.45, cloakBotY), -- 546
			Vec2(x + cw * 0.92, cloakBotY), -- 547
			Vec2(x + cw * 0.62, cloakTopY), -- 548
			Vec2(x - cw * 0.68, cloakTopY) -- 549
		}, -- 549
		Color(214, 166, 94, 255), -- 550
		1.3, -- 550
		Color(252, 232, 192, 225) -- 550
	) -- 550
	fgDraw:drawPolygon( -- 551
		{ -- 551
			Vec2(x - cw * 0.92 + cloakDrag * 0.38, cloakBotY + 2), -- 552
			Vec2(x - f * cw * 0.12, cloakBotY + 2), -- 553
			Vec2(x - f * cw * 0.18, cloakTopY - 3), -- 554
			Vec2(x - cw * 0.6, cloakTopY - 2) -- 555
		}, -- 555
		Color(148, 108, 56, 215) -- 556
	) -- 556
	fgDraw:drawSegment( -- 557
		Vec2(x - cw * 0.98 + cloakDrag * 0.42, cloakBotY + 3), -- 557
		Vec2(x + cw * 0.88, cloakBotY + 3), -- 557
		1.8, -- 557
		toColor(PALETTE.amberCore, 200) -- 557
	) -- 557
	local scarfY = cloakTopY - 2 -- 560
	local smidX = x - f * cw * 0.95 + cloakDrag * 0.55 -- 561
	local smidY = scarfY - 6 + math.sin(self.animTime * 4.5) * 2.5 -- 562
	local sendX = x - f * cw * 1.65 + cloakDrag -- 563
	local sendY = scarfY - 12 + math.cos(self.animTime * 4.8) * 3.5 -- 564
	fgDraw:drawQuadraticBezier( -- 565
		Vec2(x - f * cw * 0.3, scarfY), -- 565
		Vec2(smidX, smidY), -- 565
		Vec2(sendX, sendY), -- 565
		2.8, -- 565
		toColor(PALETTE.amberCore, 235) -- 565
	) -- 565
	local headR = fullRef * (a.crouch and 0.118 or 0.126) -- 568
	local headX = x + f * (a.crouch and 5 or 2) -- 569
	local headY = math.min(by + H - headR - 1, cloakTopY + headR * 0.92) -- 570
	fgDraw:drawCircle( -- 571
		Vec2(headX, headY), -- 571
		headR, -- 571
		Color(240, 222, 198, 255) -- 571
	) -- 571
	fgDraw:drawPolygon( -- 573
		{ -- 573
			Vec2(headX - f * headR * 1.28, headY - headR * 0.72), -- 574
			Vec2(headX - f * headR * 1.48, headY + headR * 0.35), -- 575
			Vec2(headX - f * headR * 0.25, headY + headR * 1.15), -- 576
			Vec2(headX + f * headR * 0.68, headY + headR * 0.82), -- 577
			Vec2(headX - f * headR * 0.18, headY + headR * 0.15), -- 578
			Vec2(headX - f * headR * 0.35, headY - headR * 0.78) -- 579
		}, -- 579
		Color(156, 114, 62, 248), -- 580
		1.1, -- 580
		Color(244, 214, 162, 200) -- 580
	) -- 580
	fgGlow:drawDot( -- 582
		Vec2(headX + f * headR * 0.45, headY + 1), -- 582
		2.2, -- 582
		toColor(PALETTE.amberCore) -- 582
	) -- 582
	local hasCompass = isControlled or p.room.key ~= "prologue" or p.phase ~= "prologue-wait" -- 585
	if hasCompass then -- 585
		local compX = x + f * cw * 0.65 -- 587
		local compY = by + H * 0.48 -- 588
		local glowPulse = 0.78 + 0.22 * math.sin(self.animTime * 3.2) -- 589
		fgGlow:drawDot( -- 590
			Vec2(compX, compY), -- 590
			2.6, -- 590
			toColor(PALETTE.amberCore, 250) -- 590
		) -- 590
		fillRadialGlow( -- 591
			fgGlow, -- 591
			compX, -- 591
			compY, -- 591
			26 * glowPulse, -- 591
			26 * glowPulse, -- 591
			Color(248, 206, 120, 78 * glowPulse), -- 591
			Color(248, 180, 72, 0), -- 591
			14 -- 591
		) -- 591
	end -- 591
	if afraid then -- 591
		self:drawFear(fgGlow, p, x, by + H + 16) -- 595
	end -- 595
	if isControlled and walking and not a.crouch and speed > 100 then -- 595
		local r = 10 + self.animTime * 32 % 24 -- 600
		fgGlow:drawRing( -- 601
			Vec2(x, by + 3), -- 601
			r, -- 601
			r + 1.5, -- 601
			Color(0, 0, 0, 0), -- 601
			1.1, -- 601
			toColor(PALETTE.amber, 95 * (1 - r / 36)) -- 601
		) -- 601
	end -- 601
end -- 452
function ActorsRenderer.prototype.drawFear(self, fgGlow, p, x, y) -- 605
	local tint = p.escort.state == "frozen" and PALETTE.crimson or PALETTE.amber -- 606
	do -- 606
		local i = 0 -- 607
		while i < FEAR_MAX do -- 607
			local lit = i < p.escort.fear -- 608
			drawDiamond( -- 609
				fgGlow, -- 609
				x + (i - 1) * 13, -- 609
				y, -- 609
				4, -- 609
				5, -- 609
				toColor(lit and tint or PALETTE.steelDark, 215), -- 610
				1, -- 610
				toColor(tint, lit and 235 or 100) -- 610
			) -- 610
			i = i + 1 -- 607
		end -- 607
	end -- 607
end -- 605
function ActorsRenderer.prototype.drawEnemyWarning(self, fgGlow, e, p, cam, f) -- 614
	local x = cam:sx(e.x + f * 20) -- 615
	local y = cam:sy(e.y + e.h * 0.69, e.depth or 0) -- 616
	local dx = cam:sx(p.player.x) - x -- 617
	local dy = cam:sy(p.player.y + p.player.h * 0.56, p.player.depth) - y -- 618
	local length = 0.4 + 0.6 * math.min(1, e.warnT / 36) -- 619
	do -- 619
		local i = 0 -- 620
		while i < 8 do -- 620
			local a = length * i / 8 -- 621
			local b = length * (i + 1) / 8 -- 622
			fgGlow:drawSegment( -- 623
				Vec2(x + dx * a, y + dy * a), -- 623
				Vec2(x + dx * b, y + dy * b), -- 623
				1.3, -- 624
				Color(220, 120, 88, 210) -- 624
			) -- 624
			i = i + 2 -- 620
		end -- 620
	end -- 620
end -- 614
function ActorsRenderer.prototype.drawEnemy(self, fgDraw, fgGlow, assets, e, index, p, cam) -- 629
	local cx = cam:sx(e.x) -- 638
	local depth = e.depth or 0 -- 639
	local by = cam:sy(e.y, depth) -- 640
	local H = cam:len(e.h) -- 641
	local W = cam:len(e.w) -- 642
	local f = e.alive and (p.player.x >= e.x and 1 or -1) or (e.facing or 1) -- 644
	if e.alive then -- 644
		e.facing = f -- 646
	end -- 646
	if e.kind == "target" then -- 646
		local targetLayer = p.room.depth == nil and 3 or depthOrder(depth, 3) -- 651
		fgDraw:drawEllipse( -- 652
			Vec2(cx, by + 1), -- 652
			W * 0.56, -- 652
			3.6, -- 652
			Color(12, 11, 13, 140) -- 652
		) -- 652
		local angle = not e.alive and f * 62 or (e.hitT > 0 and f * 18 or 0) -- 653
		local tint = (e.hitT > 0 or not e.alive) and Color(238, 196, 174, 255) or Color(255, 255, 255, 255) -- 654
		if assets:tryPlacePath( -- 654
			"assets/art/props_ming.clip|target_dummy", -- 655
			"actor_target_" .. tostring(index), -- 655
			cx, -- 655
			by, -- 655
			H * 0.82, -- 655
			H * 0.96, -- 655
			{ -- 655
				anchorX = 0.5, -- 656
				anchorY = 0, -- 657
				preserveAspect = true, -- 658
				angle = angle, -- 659
				color = tint, -- 660
				opacity = e.alive and 1 or 0.76, -- 661
				layer = targetLayer -- 662
			} -- 662
		) then -- 662
			return -- 664
		end -- 664
		local lean = not e.alive and f * cam:len(16) or (e.hitT > 0 and f * cam:len(8) or 0) -- 666
		local postTopY = by + H * (e.alive and 0.78 or 0.42) -- 667
		fgDraw:drawSegment( -- 668
			Vec2( -- 668
				cx - cam:len(9), -- 668
				by -- 668
			), -- 668
			Vec2(cx + lean * 0.4, postTopY), -- 668
			math.max( -- 668
				2, -- 668
				cam:len(3.2) -- 668
			), -- 668
			Color(92, 64, 42, 255) -- 668
		) -- 668
		fgDraw:drawSegment( -- 669
			Vec2( -- 669
				cx + cam:len(9), -- 669
				by -- 669
			), -- 669
			Vec2(cx + lean * 0.4, postTopY), -- 669
			math.max( -- 669
				2, -- 669
				cam:len(3.2) -- 669
			), -- 669
			Color(76, 52, 34, 255) -- 669
		) -- 669
		local discX = cx + lean -- 670
		local discY = by + H * (e.alive and 0.56 or 0.3) -- 671
		local discR = math.max( -- 672
			7, -- 672
			cam:len(13) -- 672
		) -- 672
		local hitTint = e.hitT > 0 or not e.alive -- 673
		fgDraw:drawCircle( -- 674
			Vec2(discX, discY), -- 674
			discR, -- 674
			hitTint and Color(214, 152, 116, 245) or Color(196, 174, 134, 250) -- 674
		) -- 674
		fgDraw:drawRing( -- 675
			Vec2(discX, discY), -- 675
			discR * 0.62, -- 675
			discR * 0.76, -- 675
			Color(0, 0, 0, 0), -- 675
			1.4, -- 675
			Color(62, 46, 34, 230) -- 675
		) -- 675
		fgDraw:drawCircle( -- 676
			Vec2(discX, discY), -- 676
			discR * 0.3, -- 676
			toColor(PALETTE.rouge, hitTint and 255 or 220) -- 676
		) -- 676
		return -- 677
	end -- 677
	local enemyLayer = p.room.depth == nil and 3 or depthOrder(depth, 3) -- 680
	if not e.alive then -- 680
		local road = p.room.depth -- 683
		local inset = road == nil and 0 or math.min(ACTOR_DEPTH_HALF, (road.max - road.min) * 0.5) -- 685
		local groundDepth = road == nil and depth or math.max( -- 686
			road.min + inset, -- 686
			math.min(road.max - inset, depth) -- 686
		) -- 686
		local groundY = cam:sy(e.y, groundDepth) -- 687
		local bodyW = H * 0.88 -- 688
		local bodyH = H * 0.18 -- 689
		fgDraw:drawEllipse( -- 690
			Vec2(cx, groundY), -- 690
			bodyW * 0.47, -- 690
			bodyH * 0.28, -- 690
			Color(9, 10, 14, 164) -- 690
		) -- 690
		if not assets:tryPlace( -- 690
			"enemy_hd_down", -- 691
			"actor_enemy_" .. tostring(index), -- 691
			cx, -- 691
			groundY, -- 691
			bodyW, -- 691
			bodyH, -- 691
			{ -- 691
				facing = f, -- 692
				opacity = 0.9, -- 692
				layer = enemyLayer, -- 692
				color = Color(214, 204, 192, 255) -- 692
			} -- 692
		) then -- 692
			local flash = e.hitT > 0 and math.min(1, e.hitT / 0.4) or 0 -- 694
			fgDraw:drawPolygon( -- 695
				{ -- 695
					Vec2(cx - bodyW * 0.42, groundY), -- 696
					Vec2(cx + bodyW * 0.42, groundY), -- 697
					Vec2(cx + bodyW * 0.31, groundY + bodyH * 0.7), -- 698
					Vec2(cx - bodyW * 0.31, groundY + bodyH * 0.56) -- 699
				}, -- 699
				flash > 0.2 and Color(220, 120, 130, 220) or Color(28, 22, 34, 215) -- 700
			) -- 700
			if flash > 0 then -- 700
				fillRadialGlow( -- 702
					fgGlow, -- 702
					cx, -- 702
					groundY + bodyH * 0.5, -- 702
					34 * flash, -- 702
					18 * flash, -- 702
					toColor(PALETTE.crimson, 180 * flash), -- 703
					Color(255, 48, 82, 0), -- 703
					12 -- 703
				) -- 703
			end -- 703
		end -- 703
		return -- 706
	end -- 706
	local lastX = self.enemyLastX[index + 1] -- 710
	local moving = lastX ~= nil and math.abs(e.x - lastX) > 0.45 -- 711
	self.enemyLastX[index + 1] = e.x -- 712
	local slot = "enemy_hd_idle" -- 713
	local frame = 0 -- 714
	if e.hitT > 0 then -- 714
		slot = "enemy_hd_hit" -- 716
	elseif e.warnT > 0 and (e.kind == "gunner" or e.kind == "leader" or e.kind == nil) then -- 716
		slot = "enemy_hd_fire" -- 718
	elseif moving then -- 718
		slot = "enemy_hd_run" -- 720
		frame = math.floor(self.animTime * 9) % 2 -- 721
	end -- 721
	local tint = e.kind == "leader" and Color(255, 226, 214, 255) or (e.kind == "shield" and Color(240, 234, 226, 255) or Color(255, 255, 255, 255)) -- 723
	if assets:tryPlace( -- 723
		slot, -- 726
		"actor_enemy_" .. tostring(index), -- 726
		cx, -- 726
		by, -- 726
		W, -- 726
		H, -- 726
		{facing = f, frame = frame, layer = enemyLayer, color = tint} -- 726
	) then -- 726
		fgDraw:drawEllipse( -- 729
			Vec2(cx, by + 1), -- 729
			W * 0.58, -- 729
			3.8, -- 729
			Color(12, 11, 13, 145) -- 729
		) -- 729
		self:drawEnemyArchetypeGear( -- 730
			fgDraw, -- 730
			fgGlow, -- 730
			assets, -- 730
			e, -- 730
			index, -- 730
			cx, -- 730
			by, -- 730
			H, -- 730
			f, -- 730
			cam, -- 730
			enemyLayer + 1 -- 730
		) -- 730
		if e.warnT > 0 then -- 730
			self:drawEnemyWarning( -- 732
				fgGlow, -- 732
				e, -- 732
				p, -- 732
				cam, -- 732
				f -- 732
			) -- 732
		end -- 732
		return -- 734
	end -- 734
	local sw = H * 0.112 -- 737
	fgDraw:drawEllipse( -- 738
		Vec2(cx, by + 1), -- 738
		sw * 1.9, -- 738
		4, -- 738
		Color(4, 6, 10, 165) -- 738
	) -- 738
	local hipY = by + H * 0.44 -- 741
	local kneeY = by + H * 0.23 -- 742
	local shY = by + H * 0.79 -- 743
	fgDraw:drawSegment( -- 744
		Vec2(cx - 5, hipY), -- 744
		Vec2(cx - 7, kneeY), -- 744
		H * 0.044, -- 744
		Color(20, 16, 26, 255) -- 744
	) -- 744
	fgDraw:drawSegment( -- 745
		Vec2(cx - 7, kneeY), -- 745
		Vec2(cx - 8, by + 2), -- 745
		H * 0.038, -- 745
		Color(20, 16, 26, 255) -- 745
	) -- 745
	fgDraw:drawSegment( -- 746
		Vec2(cx + 5, hipY), -- 746
		Vec2(cx + 7, kneeY), -- 746
		H * 0.046, -- 746
		Color(28, 22, 36, 255) -- 746
	) -- 746
	fgDraw:drawSegment( -- 747
		Vec2(cx + 7, kneeY), -- 747
		Vec2(cx + 8, by + 2), -- 747
		H * 0.04, -- 747
		Color(28, 22, 36, 255) -- 747
	) -- 747
	fgDraw:drawPolygon( -- 749
		{ -- 749
			Vec2(cx - sw * 0.68, hipY), -- 750
			Vec2(cx + sw * 0.68, hipY), -- 751
			Vec2(cx + sw * 1.12, shY), -- 752
			Vec2(cx - sw * 1.12, shY) -- 753
		}, -- 753
		Color(111, 68, 55, 255), -- 754
		1.3, -- 754
		Color(143, 101, 66, 220) -- 754
	) -- 754
	fgDraw:drawPolygon( -- 755
		{ -- 755
			Vec2(cx - sw * 1.26, shY - 6), -- 756
			Vec2(cx + sw * 1.26, shY - 6), -- 757
			Vec2(cx + sw * 0.96, shY + 5), -- 758
			Vec2(cx - sw * 0.96, shY + 5) -- 759
		}, -- 759
		Color(98, 82, 62, 255) -- 760
	) -- 760
	local headR = H * 0.086 -- 762
	local headY = shY + headR * 1.32 -- 763
	fgDraw:drawCircle( -- 764
		Vec2(cx, headY), -- 764
		headR * 0.82, -- 764
		Color(187, 142, 103, 255) -- 764
	) -- 764
	fgDraw:drawPolygon( -- 765
		{ -- 765
			Vec2(cx - headR * 1.65, headY + headR * 0.22), -- 766
			Vec2(cx + headR * 1.65, headY + headR * 0.22), -- 767
			Vec2(cx - f * headR * 0.18, headY + headR * 1.22) -- 768
		}, -- 768
		Color(136, 105, 65, 255), -- 769
		1.1, -- 769
		Color(177, 145, 91, 220) -- 769
	) -- 769
	local gunX = cx + f * H * 0.34 -- 771
	local gunY = by + H * 0.69 -- 772
	fgDraw:drawSegment( -- 773
		Vec2(cx - f * 6, gunY - 2), -- 773
		Vec2(gunX, gunY), -- 773
		2.8, -- 773
		Color(118, 87, 61, 255) -- 773
	) -- 773
	self:drawEnemyArchetypeGear( -- 774
		fgDraw, -- 774
		fgGlow, -- 774
		assets, -- 774
		e, -- 774
		index, -- 774
		cx, -- 774
		by, -- 774
		H, -- 774
		f, -- 774
		cam, -- 774
		enemyLayer + 1 -- 774
	) -- 774
	if e.warnT > 0 then -- 774
		self:drawEnemyWarning( -- 776
			fgGlow, -- 776
			e, -- 776
			p, -- 776
			cam, -- 776
			f -- 776
		) -- 776
	end -- 776
end -- 629
function ActorsRenderer.prototype.drawEnemyArchetypeGear(self, fgDraw, fgGlow, assets, e, index, cx, by, H, f, cam, layer) -- 781
	if e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 781
		local shX = cx + f * cam:len(13) -- 795
		local cracked = (e.shieldHp or 2) <= 1 -- 796
		if not assets:tryPlace( -- 796
			"fe_gear_rattan_shield", -- 797
			"enemy_shield_" .. tostring(index), -- 797
			shX, -- 797
			by + H * 0.44, -- 797
			cam:len(22), -- 797
			H * 0.64, -- 797
			{ -- 797
				facing = f, -- 798
				color = cracked and Color(224, 178, 146, 255) or Color(255, 255, 255, 255), -- 799
				layer = layer -- 800
			} -- 800
		) then -- 800
			local shW = math.max( -- 802
				5, -- 802
				cam:len(8) -- 802
			) -- 802
			fgDraw:drawRect( -- 803
				Rect(shX - shW * 0.5, by + H * 0.08, shW, H * 0.72), -- 803
				Color(96, 66, 42, 250), -- 803
				1.3, -- 803
				Color(168, 174, 180, 230) -- 803
			) -- 803
		end -- 803
		if cracked then -- 803
			fgDraw:drawSegment( -- 806
				Vec2( -- 806
					shX - cam:len(4), -- 806
					by + H * 0.3 -- 806
				), -- 806
				Vec2( -- 806
					shX + cam:len(4), -- 806
					by + H * 0.56 -- 806
				), -- 806
				1.4, -- 806
				Color(24, 18, 16, 235) -- 806
			) -- 806
		end -- 806
	elseif e.kind == "breaker" then -- 806
		local swing = (e.swingT or 0) > 0 -- 809
		local handleX0 = cx - f * cam:len(4) -- 810
		local handleY0 = by + H * 0.44 -- 811
		local tipX = cx + f * cam:len(swing and 26 or 19) -- 812
		local tipY = by + H * (swing and 0.46 or 0.78) -- 813
		fgDraw:drawSegment( -- 814
			Vec2(handleX0, handleY0), -- 814
			Vec2(tipX, tipY), -- 814
			math.max( -- 814
				2.2, -- 814
				cam:len(3) -- 814
			), -- 814
			Color(98, 66, 44, 255) -- 814
		) -- 814
		fgDraw:drawPolygon( -- 815
			{ -- 815
				Vec2( -- 816
					tipX - f * cam:len(3), -- 816
					tipY - cam:len(4) -- 816
				), -- 816
				Vec2( -- 817
					tipX + f * cam:len(9), -- 817
					tipY - cam:len(1) -- 817
				), -- 817
				Vec2( -- 818
					tipX + f * cam:len(7), -- 818
					tipY + cam:len(9) -- 818
				), -- 818
				Vec2( -- 819
					tipX - f * cam:len(2), -- 819
					tipY + cam:len(6) -- 819
				) -- 819
			}, -- 819
			Color(148, 154, 162, 250), -- 820
			1, -- 820
			Color(224, 228, 232, 220) -- 820
		) -- 820
		if swing then -- 820
			fgGlow:drawArc( -- 822
				Vec2( -- 822
					cx + f * cam:len(10), -- 822
					by + H * 0.56 -- 822
				), -- 822
				cam:len(18), -- 822
				f > 0 and -40 or 140, -- 822
				f > 0 and 50 or 230, -- 822
				1.8, -- 822
				toColor(PALETTE.rouge, 195) -- 822
			) -- 822
		end -- 822
	elseif e.kind == "leader" then -- 822
		local topY = by + H * 1.02 -- 826
		fgDraw:drawSegment( -- 827
			Vec2(cx, topY), -- 827
			Vec2( -- 827
				cx - f * cam:len(10), -- 827
				topY + cam:len(9) -- 827
			), -- 827
			2.2, -- 827
			toColor(PALETTE.rouge, 240) -- 827
		) -- 827
		fgDraw:drawDot( -- 828
			Vec2( -- 828
				cx - f * cam:len(10), -- 828
				topY + cam:len(9) -- 828
			), -- 828
			2.6, -- 828
			toColor(PALETTE.crimsonCore, 235) -- 828
		) -- 828
	end -- 828
end -- 781
function ActorsRenderer.prototype.drawScavenger(self, fgDraw, fgGlow, assets, p, cam) -- 833
	local s = p.room.scavenger -- 840
	if s == nil then -- 840
		return -- 842
	end -- 842
	local cx = cam:sx(p.scavX) -- 844
	local by = cam:sy(s.y) -- 845
	local H = cam:len(s.h) -- 846
	local W = cam:len(26) -- 847
	local f = p.scavState == "chase" and (p.player.x >= p.scavX and 1 or -1) or p.scavDir -- 848
	local alert = p.scavChase or p.scavSee > 0 -- 851
	local coneCol = alert and PALETTE.crimson or PALETTE.amber -- 852
	local eyeY = by + H * 0.8 -- 853
	local coneLen = cam:len(alert and 155 or 115) -- 854
	fgGlow:drawVertices({ -- 855
		{ -- 856
			Vec2(cx + f * 6, eyeY), -- 856
			toColor(coneCol, alert and 78 or 34) -- 856
		}, -- 856
		{ -- 857
			Vec2(cx + f * coneLen, by + H * 1.05), -- 857
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 857
		}, -- 857
		{ -- 858
			Vec2(cx + f * coneLen, by + 4), -- 858
			Color(coneCol.r, coneCol.g, coneCol.b, 0) -- 858
		} -- 858
	}) -- 858
	local frame = 0 -- 861
	if p.scavState == "turn" then -- 861
		frame = 2 -- 863
	elseif p.scavState == "chase" then -- 863
		frame = math.floor(self.animTime * 12) % 2 == 0 and 3 or 1 -- 865
	elseif p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" then -- 865
		frame = math.floor(self.animTime * 8) % 2 -- 867
	end -- 867
	if assets:tryPlace( -- 867
		"scavenger", -- 869
		"actor_scav", -- 869
		cx, -- 869
		by, -- 869
		W, -- 869
		H, -- 869
		{facing = f, frame = frame, layer = 3} -- 869
	) then -- 869
		return -- 870
	end -- 870
	fgDraw:drawEllipse( -- 873
		Vec2(cx, by + 1), -- 873
		W * 0.62, -- 873
		4, -- 873
		Color(4, 6, 10, 155) -- 873
	) -- 873
	local walk = p.scavState == "patrol" or p.scavState == "walk" or p.scavState == "back" or p.scavState == "chase" -- 874
	local stride = walk and math.sin(self.animTime * (p.scavState == "chase" and 13 or 7)) * W * 0.36 or 0 -- 875
	fgDraw:drawSegment( -- 877
		Vec2(cx - 4, by + H * 0.4), -- 877
		Vec2(cx - stride, by + 2), -- 877
		W * 0.16, -- 877
		Color(32, 30, 28, 255) -- 877
	) -- 877
	fgDraw:drawSegment( -- 878
		Vec2(cx + 4, by + H * 0.4), -- 878
		Vec2(cx + stride, by + 2), -- 878
		W * 0.16, -- 878
		Color(44, 40, 36, 255) -- 878
	) -- 878
	fgDraw:drawPolygon( -- 880
		{ -- 880
			Vec2(cx - W * 0.45, by + H * 0.25), -- 881
			Vec2(cx + W * 0.42, by + H * 0.25), -- 882
			Vec2(cx + f * W * 0.22 + W * 0.32, by + H * 0.78), -- 883
			Vec2(cx + f * W * 0.22 - W * 0.34, by + H * 0.74) -- 884
		}, -- 884
		Color(56, 52, 46, 255), -- 885
		1.2, -- 885
		Color(128, 118, 100, 180) -- 885
	) -- 885
	local headX = cx + f * 5 -- 887
	local headY = by + H * 0.88 -- 888
	fgDraw:drawCircle( -- 889
		Vec2(headX, headY), -- 889
		W * 0.3, -- 889
		Color(42, 38, 34, 255) -- 889
	) -- 889
	fgGlow:drawDot( -- 890
		Vec2(headX + f * 6, headY), -- 890
		3, -- 890
		toColor(coneCol, 245) -- 890
	) -- 890
	local indY = by + H + 18 -- 893
	if p.scavChase then -- 893
		drawDiamond( -- 895
			fgGlow, -- 895
			cx, -- 895
			indY, -- 895
			9, -- 895
			12, -- 895
			toColor(PALETTE.crimson, 240), -- 895
			1.5, -- 895
			toColor(PALETTE.crimsonCore) -- 895
		) -- 895
	elseif p.scavSee > 0 then -- 895
		local frac = math.min(1, p.scavSee / 24) -- 897
		fgGlow:drawArc( -- 898
			Vec2(cx, indY), -- 898
			11, -- 898
			90, -- 898
			90 - 360 * frac, -- 898
			2.4, -- 898
			toColor(PALETTE.crimson, 235) -- 898
		) -- 898
		fgGlow:drawDot( -- 899
			Vec2(cx, indY), -- 899
			3, -- 899
			toColor(PALETTE.amber) -- 899
		) -- 899
	elseif p.scavState == "turn" or p.scavState == "walk" then -- 899
		drawDiamond( -- 901
			fgGlow, -- 901
			cx, -- 901
			indY, -- 901
			6, -- 901
			8, -- 901
			toColor(PALETTE.amber, 220) -- 901
		) -- 901
	end -- 901
end -- 833
function ActorsRenderer.prototype.drawDog(self, fgDraw, fgGlow, assets, p, cam) -- 906
	local cx = cam:sx(p.dogX) -- 913
	local by = cam:sy(0) -- 914
	local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 915
	local W = cam:len(34) -- 916
	local H = cam:len(28) -- 917
	local frame = 0 -- 919
	if p.dogState == "ear" then -- 919
		frame = 1 -- 921
	elseif p.dogState == "sniff" then -- 921
		frame = 3 -- 923
	elseif p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back" then -- 923
		frame = math.floor(self.animTime * (p.dogState == "chase" and 14 or 8)) % 2 == 0 and 0 or 2 -- 925
	end -- 925
	if assets:tryPlace( -- 925
		"dog", -- 927
		"actor_dog", -- 927
		cx, -- 927
		by, -- 927
		W, -- 927
		H, -- 927
		{facing = f, frame = frame, layer = 3} -- 927
	) then -- 927
		return -- 928
	end -- 928
	fgDraw:drawEllipse( -- 931
		Vec2(cx, by + 1), -- 931
		W * 0.56, -- 931
		3.5, -- 931
		Color(4, 8, 10, 155) -- 931
	) -- 931
	local running = p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back" -- 932
	local gallop = running and math.sin(self.animTime * (p.dogState == "chase" and 18 or 10)) * 9 or 0 -- 933
	fgDraw:drawSegment( -- 936
		Vec2(cx - f * W * 0.28, by + H * 0.48), -- 936
		Vec2(cx - f * W * 0.36 - gallop, by + 2), -- 936
		2.8, -- 936
		Color(26, 30, 34, 255) -- 936
	) -- 936
	fgDraw:drawSegment( -- 937
		Vec2(cx + f * W * 0.28, by + H * 0.48), -- 937
		Vec2(cx + f * W * 0.34 + gallop, by + 2), -- 937
		2.8, -- 937
		Color(36, 40, 44, 255) -- 937
	) -- 937
	fgDraw:drawPolygon( -- 939
		{ -- 939
			Vec2(cx - W * 0.42, by + H * 0.36), -- 940
			Vec2(cx + W * 0.38, by + H * 0.42), -- 941
			Vec2(cx + W * 0.34, by + H * 0.78), -- 942
			Vec2(cx - W * 0.38, by + H * 0.72) -- 943
		}, -- 943
		Color(38, 42, 48, 255), -- 944
		1.2, -- 944
		Color(102, 118, 126, 175) -- 944
	) -- 944
	local hx = cx + f * W * 0.42 -- 945
	local hy = by + H * 0.84 -- 946
	fgDraw:drawPolygon( -- 947
		{ -- 947
			Vec2(hx - f * 8, hy - 6), -- 948
			Vec2(hx + f * 12, hy - 2), -- 949
			Vec2(hx + f * 4, hy + 8), -- 950
			Vec2(hx - f * 6, hy + 14) -- 951
		}, -- 951
		Color(44, 48, 54, 255) -- 952
	) -- 952
	local alert = p.dogState == "ear" or p.dogState == "chase" -- 954
	local eyeCol = alert and PALETTE.crimson or PALETTE.amber -- 955
	fgGlow:drawDot( -- 956
		Vec2(hx + f * 4, hy + 2), -- 956
		2.8, -- 956
		toColor(eyeCol, 250) -- 956
	) -- 956
	fillRadialGlow( -- 957
		fgGlow, -- 957
		hx + f * 4, -- 957
		hy + 2, -- 957
		16, -- 957
		16, -- 957
		toColor(eyeCol, alert and 135 or 70), -- 957
		Color(eyeCol.r, eyeCol.g, eyeCol.b, 0), -- 957
		12 -- 957
	) -- 957
	if alert then -- 957
		local r = 12 + self.animTime * 42 % 24 -- 960
		fgGlow:drawArc( -- 961
			Vec2(hx, hy + 12), -- 961
			r, -- 961
			35, -- 961
			145, -- 961
			1.8, -- 961
			toColor(PALETTE.crimson, 210 * (1 - r / 38)) -- 961
		) -- 961
	end -- 961
end -- 906
return ____exports -- 906