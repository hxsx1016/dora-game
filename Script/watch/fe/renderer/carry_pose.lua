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
local function clamp01(v) -- 31
	return math.max( -- 32
		0, -- 32
		math.min(1, v) -- 32
	) -- 32
end -- 31
local function smoothStep(t) -- 35
	local k = clamp01(t) -- 36
	return k * k * (3 - 2 * k) -- 37
end -- 35
____exports.CarryPosePlugin = __TS__Class() -- 40
local CarryPosePlugin = ____exports.CarryPosePlugin -- 40
CarryPosePlugin.name = "CarryPosePlugin" -- 40
function CarryPosePlugin.prototype.____constructor(self) -- 40
	self.id = "fe-02-carry-pose" -- 41
	self.animTime = 0 -- 43
	self.smoothedFacing = 1 -- 44
	self.mountT = 0 -- 45
	self.benchDropT = 0 -- 46
	self.reachT = 0 -- 47
	self.mode = "none" -- 48
	self.childAnchorX = 0 -- 49
	self.childAnchorY = 0 -- 50
	self.handoverActive = false -- 51
	self.carryAudioRoomSession = -1 -- 52
	self.shotUntil = -1 -- 54
	self.shotFacing = 1 -- 55
end -- 40
function CarryPosePlugin.prototype.getPoseState(self) -- 57
	return { -- 58
		mode = self.mode, -- 59
		smoothedFacing = self.smoothedFacing, -- 60
		mountT = self.mountT, -- 61
		benchDropT = self.benchDropT, -- 62
		reachT = self.reachT, -- 63
		childAnchorX = self.childAnchorX, -- 64
		childAnchorY = self.childAnchorY, -- 65
		handoverActive = self.handoverActive -- 66
	} -- 66
end -- 57
function CarryPosePlugin.prototype.onBindPlay(self, p, view) -- 70
	self.animTime = 0 -- 71
	self.smoothedFacing = p.player.facing >= 0 and 1 or -1 -- 72
	self.mountT = view.backCarry.active and not view.backCarry.mounting and 1 or 0 -- 73
	self.benchDropT = view.backCarry.atBench and 1 or 0 -- 74
	self.reachT = 0 -- 75
	self.mode = self:resolveMode(view) -- 76
	self.childAnchorX = p.player.x -- 77
	self.childAnchorY = p.player.y -- 78
	self.handoverActive = false -- 79
	self.carryAudioRoomSession = -1 -- 80
	self.shotUntil = -1 -- 81
	self.shotFacing = self.smoothedFacing -- 82
end -- 70
function CarryPosePlugin.prototype.resolveMode(self, view) -- 85
	local bc = view.backCarry -- 86
	if bc.atBench or view.craftBench.active then -- 86
		return "atBench" -- 88
	end -- 88
	if bc.mounting then -- 88
		return "mounting" -- 91
	end -- 91
	if bc.active then -- 91
		return "carrying" -- 94
	end -- 94
	if bc.handInHand then -- 94
		return "handInHand" -- 97
	end -- 97
	return "none" -- 99
end -- 85
function CarryPosePlugin.prototype.update(self, ctx) -- 102
	local view = ctx.view -- 103
	local p = ctx.p -- 104
	self.mode = self:resolveMode(view) -- 105
	self.handoverActive = view.craftBench.justCraftedTimer > 0 -- 106
	if view.visualMode ~= "pixel" or p.childMode or not p.player.alive then -- 106
		return -- 109
	end -- 109
	if ctx.paused then -- 109
		return -- 112
	end -- 112
	local wdt = math.max(0, ctx.worldDt) -- 115
	local udt = math.max(0, ctx.uiDt) -- 116
	if ctx.events.shotFired then -- 116
		self.shotUntil = p.ticks + 10 -- 119
		if ctx.events.shotTrace ~= nil then -- 119
			self.shotFacing = ctx.events.shotTrace.x1 < ctx.events.shotTrace.x0 and -1 or 1 -- 121
		else -- 121
			self.shotFacing = p.player.facing >= 0 and 1 or -1 -- 123
		end -- 123
	end -- 123
	if wdt > 0 then -- 123
		self.animTime = self.animTime + wdt -- 128
		local targetF = p.player.facing >= 0 and 1 or -1 -- 131
		local turnK = math.min(1, wdt * 15) -- 132
		self.smoothedFacing = self.smoothedFacing + (targetF - self.smoothedFacing) * turnK -- 133
		if math.abs(targetF - self.smoothedFacing) < 0.005 then -- 133
			self.smoothedFacing = targetF -- 135
		end -- 135
		if self.mode == "mounting" then -- 135
			self.mountT = clamp01(self.mountT + wdt / 0.45) -- 140
		elseif self.mode == "carrying" then -- 140
			self.mountT = clamp01(self.mountT + wdt / 0.22) -- 142
		elseif self.mode == "handInHand" or self.mode == "none" then -- 142
			self.mountT = clamp01(self.mountT - wdt / 0.28) -- 144
		end -- 144
		local dropTarget = self.mode == "atBench" and 1 or 0 -- 148
		self.benchDropT = self.benchDropT + (dropTarget - self.benchDropT) * math.min(1, wdt * 11) -- 149
		if math.abs(dropTarget - self.benchDropT) < 0.005 then -- 149
			self.benchDropT = dropTarget -- 151
		end -- 151
	end -- 151
	if udt > 0 then -- 151
		local reachTarget = view.reloadSession.active and 1 or 0 -- 157
		local speed = view.reloadSession.active and (view.reloadSession.firstTime and 4.4 or 9.2) or 5.5 -- 158
		self.reachT = self.reachT + (reachTarget - self.reachT) * math.min(1, udt * speed) -- 161
		if math.abs(reachTarget - self.reachT) < 0.005 then -- 161
			self.reachT = reachTarget -- 163
		end -- 163
	end -- 163
	if (self.mode == "mounting" or self.mode == "carrying") and self.carryAudioRoomSession ~= ctx.events.roomSessionId then -- 163
		local hasBackendEvent = false -- 170
		local i = 0 -- 171
		do -- 171
			i = 0 -- 172
			while i < #ctx.events.rawEvents do -- 172
				if ctx.events.rawEvents[i + 1].name == "carryStart" then -- 172
					hasBackendEvent = true -- 174
					break -- 175
				end -- 175
				i = i + 1 -- 172
			end -- 172
		end -- 172
		self.carryAudioRoomSession = ctx.events.roomSessionId -- 178
		if not hasBackendEvent then -- 178
			ctx.audio:playOnce( -- 180
				"fe02:carry_start:r" .. tostring(ctx.events.roomSessionId), -- 181
				"sfx", -- 182
				"assets/audio/combat/carry_start.wav", -- 183
				0.82, -- 184
				"combat:carry_start", -- 185
				p.ticks -- 186
			) -- 186
		end -- 186
	end -- 186
end -- 102
function CarryPosePlugin.prototype.drawPartyPose(self, fgDraw, fgGlow, worldArt, ctx) -- 192
	local view = ctx.view -- 198
	local p = ctx.p -- 199
	if view.visualMode ~= "pixel" or p.childMode or not p.player.alive then -- 199
		return -- 201
	end -- 201
	if self.mode == "none" and self.mountT <= 0.01 and self.benchDropT <= 0.01 then -- 201
		return -- 204
	end -- 204
	if self.mode == "handInHand" then -- 204
		return self:drawHandInHand(fgDraw, fgGlow, worldArt, ctx) -- 208
	end -- 208
	if self.mode == "atBench" or self.benchDropT > 0.5 then -- 208
		return { -- 212
			player = false, -- 212
			partner = self:drawAtBench(fgDraw, fgGlow, worldArt, ctx) -- 212
		} -- 212
	end -- 212
	return self:drawCarriedOrMounting(fgGlow, worldArt, ctx) -- 215
end -- 192
function CarryPosePlugin.prototype.drawHandInHand(self, fgDraw, fgGlow, worldArt, ctx) -- 219
	local p = ctx.p -- 225
	local cam = ctx.cam -- 226
	local soldier = p.player -- 227
	local partner = p.partner -- 228
	local depthEnabled = p.room.depth ~= nil -- 229
	local f = soldier.facing >= 0 and 1 or -1 -- 230
	local speed = math.max( -- 231
		math.abs(soldier.vx), -- 231
		math.abs(soldier.depthSpeed) -- 231
	) -- 231
	local nearPartner = partner.alive and math.abs(partner.x - soldier.x) <= 56 and math.abs(partner.y - soldier.y) <= 24 -- 234
	local childWX = partner.x -- 235
	local childWY = partner.y -- 236
	local childDepth = partner.depth -- 237
	local partnerPlaced = false -- 242
	if not nearPartner then -- 242
		local lag = speed > 8 and math.sin(self.animTime * 13.5) * 2.4 or 0 -- 245
		childWX = soldier.x - f * 26 + lag -- 246
		childWY = soldier.y -- 247
		childDepth = soldier.depth -- 248
		local scx = cam:sx(childWX) -- 250
		local scy = cam:sy(childWY, childDepth) -- 251
		local cW = cam:len(22) -- 252
		local cH = cam:len(64) -- 253
		local pose = { -- 254
			facing = f, -- 254
			layer = depthEnabled and depthOrder(childDepth, 4) or 4 -- 254
		} -- 254
		partnerPlaced = speed > 8 and worldArt:tryPlaceRun( -- 255
			"child", -- 255
			"carry_child_walk", -- 255
			scx, -- 255
			scy, -- 255
			cW, -- 255
			cH, -- 255
			self.animTime * 1.8, -- 255
			pose -- 255
		) or worldArt:tryPlace( -- 255
			"child_idle", -- 256
			"carry_child_walk", -- 256
			scx, -- 256
			scy, -- 256
			cW, -- 256
			cH, -- 256
			pose -- 256
		) -- 256
		fgDraw:drawEllipse( -- 257
			Vec2(scx, scy + 1), -- 257
			cW * 0.46, -- 257
			3.2, -- 257
			Color(10, 10, 12, 130) -- 257
		) -- 257
	end -- 257
	self.childAnchorX = childWX -- 260
	self.childAnchorY = childWY -- 261
	local playerPlaced = false -- 264
	if speed <= 8 and soldier.rollT <= 0 then -- 264
		playerPlaced = worldArt:tryPlace( -- 266
			"fe_soldier_hand_hold", -- 267
			"carry_soldier_hold", -- 268
			cam:sx(soldier.x), -- 269
			cam:sy(soldier.y, soldier.depth), -- 270
			cam:len(36), -- 271
			cam:len(soldier.h), -- 272
			{ -- 273
				facing = f, -- 274
				layer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 275
			} -- 275
		) -- 275
	end -- 275
	local sHandX = cam:sx(soldier.x - f * 8) -- 279
	local sHandY = cam:sy(soldier.y + soldier.h * 0.46, soldier.depth) -- 280
	local cHandX = cam:sx(childWX + f * 7) -- 281
	local cHandY = cam:sy(childWY + 36, childDepth) -- 282
	local claspX = (sHandX + cHandX) * 0.5 -- 283
	local claspY = (sHandY + cHandY) * 0.5 -- 284
	fillRadialGlow( -- 285
		fgGlow, -- 285
		claspX, -- 285
		claspY, -- 285
		cam:len(10), -- 285
		cam:len(8), -- 285
		toColor(PALETTE.amberCore, 76), -- 285
		Color(244, 234, 214, 0), -- 285
		10 -- 285
	) -- 285
	return {player = playerPlaced, partner = partnerPlaced} -- 286
end -- 219
function CarryPosePlugin.prototype.drawCarriedOrMounting(self, fgGlow, worldArt, ctx) -- 290
	local p = ctx.p -- 295
	local cam = ctx.cam -- 296
	local soldier = p.player -- 297
	local depthEnabled = p.room.depth ~= nil -- 298
	local sf = self.smoothedFacing -- 299
	local faceSign = sf >= 0 and 1 or -1 -- 300
	local speed = math.max( -- 301
		math.abs(soldier.vx), -- 301
		math.abs(soldier.depthSpeed) -- 301
	) -- 301
	local kMount = self.mode == "mounting" and smoothStep(self.mountT) or 1 -- 304
	local crouchDip = self.mode == "mounting" and math.sin(kMount * math.pi) * 14 or ((soldier.covered or p.coverHug) and 10 or (soldier.rollT > 0 and 18 or 0)) -- 305
	local walking = speed > 8 and soldier.onGround -- 309
	local bob = walking and math.abs(math.sin(self.animTime * 10.5)) * 2 or math.sin(self.animTime * 2.5) * 0.8 -- 310
	local targetBackX = soldier.x - sf * 13 -- 315
	local targetBackY = soldier.y + 30 - crouchDip + bob -- 316
	local startGroundX = soldier.x - sf * 24 -- 317
	local startGroundY = soldier.y -- 318
	local arcLift = self.mode == "mounting" and math.sin(kMount * math.pi) * 8 or 0 -- 319
	local childWX = startGroundX + (targetBackX - startGroundX) * kMount -- 321
	local childWY = startGroundY + (targetBackY - startGroundY) * kMount + arcLift -- 322
	self.childAnchorX = childWX -- 323
	self.childAnchorY = childWY -- 324
	local scx = cam:sx(soldier.x) -- 326
	local scy = cam:sy(soldier.y, soldier.depth) -- 327
	local baseLayer = depthEnabled and depthOrder(soldier.depth, 4) or 4 -- 328
	if self.mode == "mounting" and kMount < 0.72 then -- 328
		local playerPlaced = worldArt:tryPlace( -- 332
			"fe_soldier_kneel_mount", -- 332
			"carry_soldier_kneel", -- 332
			scx, -- 332
			scy, -- 332
			cam:len(42), -- 332
			cam:len(soldier.h * 0.9), -- 332
			{facing = faceSign, layer = baseLayer} -- 332
		) -- 332
		local cx = cam:sx(childWX) -- 336
		local cy = cam:sy(childWY, soldier.depth) -- 337
		local partnerPlaced = worldArt:tryPlace( -- 338
			kMount < 0.45 and "child_crouch" or "child_peek", -- 338
			"carry_child", -- 338
			cx, -- 338
			cy, -- 338
			cam:len(22), -- 338
			cam:len(42 + (1 - kMount) * 18), -- 338
			{facing = faceSign, layer = baseLayer + 1} -- 338
		) -- 338
		return {player = playerPlaced, partner = partnerPlaced} -- 342
	end -- 342
	local cx = cam:sx(childWX) -- 348
	local cy = cam:sy(childWY, soldier.depth) -- 349
	local partnerPlaced = worldArt:tryPlace( -- 350
		"child_peek", -- 350
		"carry_child", -- 350
		cx, -- 350
		cy, -- 350
		cam:len(22), -- 350
		cam:len(40), -- 350
		{ -- 350
			facing = faceSign, -- 351
			layer = depthEnabled and depthOrder(soldier.depth, 3) or 3 -- 352
		} -- 352
	) -- 352
	return {player = false, partner = partnerPlaced} -- 354
end -- 290
function CarryPosePlugin.prototype.drawAtBench(self, fgDraw, fgGlow, worldArt, ctx) -- 358
	local p = ctx.p -- 364
	local cam = ctx.cam -- 365
	local soldier = p.player -- 366
	local depthEnabled = p.room.depth ~= nil -- 367
	local f = soldier.facing >= 0 and 1 or -1 -- 368
	local dropK = smoothStep(self.benchDropT) -- 369
	local startX = soldier.x - f * 12 -- 372
	local startY = soldier.y + 26 -- 373
	local standX = soldier.x + f * 30 -- 374
	local standY = soldier.y -- 375
	local childWX = startX + (standX - startX) * dropK -- 376
	local childWY = startY + (standY - startY) * dropK -- 377
	self.childAnchorX = childWX -- 378
	self.childAnchorY = childWY -- 379
	local cx = cam:sx(childWX) -- 381
	local cy = cam:sy(childWY, soldier.depth) -- 382
	local cW = cam:len(22) -- 383
	local cH = cam:len(64) -- 384
	local handing = ctx.view.craftBench.justCraftedTimer > 0 -- 386
	local slot = handing and "child_offer" or "child_idle" -- 387
	local partnerPlaced = worldArt:tryPlace( -- 388
		slot, -- 388
		"carry_child_bench", -- 388
		cx, -- 388
		cy, -- 388
		cW, -- 388
		cH, -- 388
		{ -- 388
			facing = -f, -- 389
			layer = depthEnabled and depthOrder(soldier.depth, 5) or 5 -- 390
		} -- 390
	) -- 390
	fgDraw:drawEllipse( -- 392
		Vec2( -- 392
			cx, -- 392
			cam:sy(soldier.y, soldier.depth) + 1 -- 392
		), -- 392
		cW * 0.48 * dropK, -- 392
		3.2, -- 392
		Color(10, 10, 12, 130) -- 392
	) -- 392
	if handing then -- 392
		local prog = clamp01(1 - ctx.view.craftBench.justCraftedTimer) -- 396
		local midX = cam:sx(soldier.x + f * (22 - prog * 10)) -- 397
		local midY = cam:sy( -- 398
			soldier.y + 44 + math.sin(prog * math.pi) * 5, -- 398
			soldier.depth -- 398
		) -- 398
		local gunClip = ctx.view.craftBench.equippedWeapon == "echo_gun" and "craft_echo_gun" or "craft_lantern_gun" -- 399
		local gunW = cam:len(38) -- 400
		local gunH = cam:len(14) -- 401
		if not worldArt:tryPlacePath( -- 401
			"assets/art/vfx_craft_art.clip|" .. gunClip, -- 402
			"carry_bench_gun", -- 402
			midX, -- 402
			midY, -- 402
			gunW, -- 402
			gunH, -- 402
			{ -- 402
				anchorX = 0.5, -- 403
				anchorY = 0.5, -- 404
				preserveAspect = true, -- 405
				facing = f, -- 406
				smooth = true, -- 407
				layer = depthEnabled and depthOrder(soldier.depth, 6) or 6 -- 408
			} -- 408
		) then -- 408
			local gunLen = cam:len(22) -- 410
			fgDraw:drawSegment( -- 411
				Vec2(midX - f * gunLen * 0.4, midY - 2), -- 411
				Vec2(midX + f * gunLen * 0.25, midY + 1), -- 411
				3.2, -- 411
				Color(108, 74, 52, 255) -- 411
			) -- 411
			fgDraw:drawSegment( -- 412
				Vec2(midX + f * gunLen * 0.1, midY + 1), -- 412
				Vec2(midX + f * gunLen * 0.65, midY + 3), -- 412
				1.8, -- 412
				Color(148, 144, 134, 245) -- 412
			) -- 412
		end -- 412
		fillRadialGlow( -- 414
			fgGlow, -- 414
			midX, -- 414
			midY, -- 414
			cam:len(15), -- 414
			cam:len(11), -- 414
			toColor(PALETTE.amberCore, 72), -- 414
			Color(244, 234, 214, 0), -- 414
			10 -- 414
		) -- 414
	end -- 414
	return partnerPlaced -- 416
end -- 358
function ____exports.createCarryPosePlugin() -- 420
	return __TS__New(____exports.CarryPosePlugin) -- 421
end -- 420
return ____exports -- 420