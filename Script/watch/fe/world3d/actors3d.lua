-- [ts]: actors3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 13
local Color = ____Dora.Color -- 13
local Color3 = ____Dora.Color3 -- 13
local Content = ____Dora.Content -- 13
local Model3D = ____Dora.Model3D -- 13
local Node3D = ____Dora.Node3D -- 13
local Vec3 = ____Dora.Vec3 -- 13
local ____play = require("Script.watch.play") -- 14
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 14
local ____depth = require("Script.watch.depth") -- 15
local U2M = ____depth.U2M -- 15
local function clamp(v, lo, hi) -- 18
	if v < lo then -- 18
		return lo -- 19
	end -- 19
	if v > hi then -- 19
		return hi -- 20
	end -- 20
	return v -- 21
end -- 18
local function lerp(a, b, t) -- 24
	return a + (b - a) * t -- 25
end -- 24
local function lerpAngle(cur, target, alpha) -- 28
	local diff = (target - cur + 540) % 360 - 180 -- 29
	return cur + diff * alpha -- 30
end -- 28
local function safeMount(parent, paths) -- 33
	for ____, p in ipairs(paths) do -- 34
		if Content:exist(p) then -- 34
			local mounted -- 36
			do -- 36
				local function ____catch() -- 36
					mounted = nil -- 46
				end -- 46
				local ____try = pcall(function() -- 46
					local m = Model3D(p) -- 38
					if m ~= nil then -- 38
						if m.parent ~= nil then -- 38
							m:removeFromParent(false) -- 40
						end -- 40
						parent:addChild(m) -- 41
						m.visible = false -- 42
						mounted = m -- 43
					end -- 43
				end) -- 43
				if not ____try then -- 43
					____catch() -- 43
				end -- 43
			end -- 43
			if mounted ~= nil then -- 43
				return mounted -- 49
			end -- 49
		end -- 49
	end -- 49
	return nil -- 53
end -- 33
____exports.World3DActorsPool = __TS__Class() -- 66
local World3DActorsPool = ____exports.World3DActorsPool -- 66
World3DActorsPool.name = "World3DActorsPool" -- 66
function World3DActorsPool.prototype.____constructor(self, root) -- 105
	self.loaded = false -- 68
	self.zhouPivot = Node3D() -- 71
	self.zhouAnim = "" -- 73
	self.zhouYaw = 90 -- 74
	self.zhouHitFlash = 0 -- 75
	self.weaponSlots = {} -- 76
	self.activeWeaponKey = "" -- 77
	self.xiaoPivot = Node3D() -- 80
	self.xiaoAnim = "" -- 82
	self.xiaoYaw = 90 -- 83
	self.xiaoCarried = false -- 86
	self.scavPivot = Node3D() -- 89
	self.scavAnim = "" -- 92
	self.scavYaw = -90 -- 93
	self.dogPivot = Node3D() -- 95
	self.dogAnim = "" -- 97
	self.dogYaw = -90 -- 98
	self.enemySlots = {} -- 101
	self.animatedModels = {} -- 102
	self.time = 0 -- 103
	self.root = root -- 106
	root:addChild(self.zhouPivot) -- 107
	root:addChild(self.xiaoPivot) -- 108
	root:addChild(self.scavPivot) -- 109
	root:addChild(self.dogPivot) -- 110
	self.zhouPivot.visible = false -- 111
	self.xiaoPivot.visible = false -- 112
	self.scavPivot.visible = false -- 113
	self.dogPivot.visible = false -- 114
end -- 105
function World3DActorsPool.prototype.ensureLoaded(self) -- 117
	if self.loaded then -- 117
		return -- 118
	end -- 118
	self.loaded = true -- 119
	self.zhouModel = safeMount(self.zhouPivot, {"assets/models3d/chars/zhoushu.glb"}) -- 121
	if self.zhouModel ~= nil then -- 121
		local ____self_animatedModels_0 = self.animatedModels -- 121
		____self_animatedModels_0[#____self_animatedModels_0 + 1] = self.zhouModel -- 123
		local function attachWeapon(key, paths) -- 124
			local w = safeMount(self.zhouPivot, paths) -- 125
			if w ~= nil then -- 125
				if self.zhouModel:hasNode("hand_R_socket") then -- 125
					w:removeFromParent(false) -- 128
					self.zhouModel:attachToNode("hand_R_socket", w) -- 129
				end -- 129
				w.visible = false -- 131
				self.weaponSlots[key] = w -- 132
			end -- 132
		end -- 124
		attachWeapon("standard", {"assets/models3d/props/musket_standard.glb"}) -- 135
		attachWeapon("guide_lantern_gun", {"assets/models3d/props/musket_lantern.glb", "assets/models3d/props/musket_standard.glb"}) -- 136
		attachWeapon("echo_gun", {"assets/models3d/props/musket_echo.glb", "assets/models3d/props/musket_standard.glb"}) -- 137
		attachWeapon("time_shuttler", {"assets/models3d/props/time_shuttler.glb"}) -- 138
	end -- 138
	self.xiaoModel = safeMount(self.xiaoPivot, {"assets/models3d/chars/xiaoman.glb"}) -- 141
	if self.xiaoModel ~= nil then -- 141
		local ____self_animatedModels_1 = self.animatedModels -- 141
		____self_animatedModels_1[#____self_animatedModels_1 + 1] = self.xiaoModel -- 143
		local bot = safeMount(self.xiaoPivot, {"assets/models3d/props/ceramic_bottle.glb"}) -- 144
		if bot ~= nil then -- 144
			if self.xiaoModel:hasNode("hand_R_socket") then -- 144
				bot:removeFromParent(false) -- 147
				self.xiaoModel:attachToNode("hand_R_socket", bot) -- 148
			end -- 148
			bot.visible = false -- 150
			self.xiaoBottle = bot -- 151
		end -- 151
		local pch = safeMount(self.xiaoPivot, {"assets/models3d/props/copper_tally_pouch.glb"}) -- 153
		if pch ~= nil then -- 153
			if self.xiaoModel:hasNode("hand_R_socket") then -- 153
				pch:removeFromParent(false) -- 156
				self.xiaoModel:attachToNode("hand_R_socket", pch) -- 157
			end -- 157
			pch.visible = false -- 159
			self.xiaoPouch = pch -- 160
		end -- 160
	end -- 160
	self.scavModel = safeMount(self.scavPivot, {"assets/models3d/chars/scavenger.glb"}) -- 164
	if self.scavModel ~= nil then -- 164
		local ____self_animatedModels_2 = self.animatedModels -- 164
		____self_animatedModels_2[#____self_animatedModels_2 + 1] = self.scavModel -- 166
		local lan = safeMount(self.scavPivot, {"assets/models3d/props/lantern_ming.glb"}) -- 167
		if lan ~= nil then -- 167
			if self.scavModel:hasNode("hand_R_socket") then -- 167
				lan:removeFromParent(false) -- 170
				self.scavModel:attachToNode("hand_R_socket", lan) -- 171
			end -- 171
			lan.visible = true -- 173
			self.scavLantern = lan -- 174
		end -- 174
	end -- 174
	self.dogModel = safeMount(self.dogPivot, {"assets/models3d/chars/dog.glb"}) -- 178
	if self.dogModel ~= nil then -- 178
		local ____self_animatedModels_3 = self.animatedModels -- 178
		____self_animatedModels_3[#____self_animatedModels_3 + 1] = self.dogModel -- 180
	end -- 180
end -- 117
function World3DActorsPool.prototype.hide(self) -- 184
	self.zhouPivot.visible = false -- 185
	self.xiaoPivot.visible = false -- 186
	self.scavPivot.visible = false -- 187
	self.dogPivot.visible = false -- 188
	for k in pairs(self.enemySlots) do -- 189
		self.enemySlots[k].pivot.visible = false -- 190
	end -- 190
end -- 184
function World3DActorsPool.prototype.resetRoom(self) -- 194
	for k in pairs(self.enemySlots) do -- 195
		local slot = self.enemySlots[k] -- 196
		slot.pivot.visible = false -- 197
		slot.hitFlash = 0 -- 198
	end -- 198
	self.zhouHitFlash = 0 -- 200
	self:detachXiaomanFromBack() -- 201
end -- 194
function World3DActorsPool.prototype.setPaused(self, paused) -- 204
	for ____, m in ipairs(self.animatedModels) do -- 205
		if paused then -- 205
			if not m.paused then -- 205
				m:pause() -- 207
			end -- 207
		elseif m.paused then -- 207
			m:resume() -- 209
		end -- 209
	end -- 209
end -- 204
function World3DActorsPool.prototype.triggerPlayerHitFlash(self) -- 214
	self.zhouHitFlash = 0.14 -- 215
end -- 214
function World3DActorsPool.prototype.playClip(self, m, cur, next, loop, speed) -- 218
	if speed == nil then -- 218
		speed = 1 -- 218
	end -- 218
	if m == nil then -- 218
		return cur -- 219
	end -- 219
	m.speed = speed -- 220
	if cur ~= next then -- 220
		m:play(next, loop) -- 222
		return next -- 223
	end -- 223
	return cur -- 225
end -- 218
function World3DActorsPool.prototype.attachXiaomanToBack(self) -- 228
	if self.xiaoCarried or self.zhouModel == nil or self.xiaoModel == nil then -- 228
		return -- 229
	end -- 229
	if self.zhouModel:hasNode("back_socket") then -- 229
		self.xiaoPivot:removeFromParent(false) -- 231
		self.zhouModel:attachToNode("back_socket", self.xiaoPivot) -- 232
		self.xiaoPivot.position = Vec3(0, 0, 0) -- 233
		self.xiaoPivot.angles = Vec3(0, 0, 0) -- 234
		self.xiaoCarried = true -- 235
	end -- 235
end -- 228
function World3DActorsPool.prototype.detachXiaomanFromBack(self) -- 239
	if not self.xiaoCarried then -- 239
		return -- 240
	end -- 240
	self.xiaoPivot:removeFromParent(false) -- 241
	self.root:addChild(self.xiaoPivot) -- 242
	self.xiaoCarried = false -- 243
end -- 239
function World3DActorsPool.prototype.resolveWeaponKey(self, p) -- 246
	if p.room.key == "museum" or p.childMode then -- 246
		return "" -- 247
	end -- 247
	local eq = p.run.story.equippedWeapon -- 248
	if eq == "guide_lantern_gun" or eq == "echo_gun" or eq == "time_shuttler" then -- 248
		return eq -- 250
	end -- 250
	return "standard" -- 252
end -- 246
function World3DActorsPool.prototype.ensureEnemySlot(self, idx, e) -- 255
	local eKind = e.kind or "gunner" -- 256
	local existing = self.enemySlots[idx] -- 257
	if existing ~= nil and existing.kind == eKind then -- 257
		return existing -- 259
	end -- 259
	if existing ~= nil then -- 259
		existing.pivot:removeFromParent() -- 262
	end -- 262
	local pivot = Node3D() -- 264
	self.root:addChild(pivot) -- 265
	local paths = {"assets/models3d/chars/enemy_gunner.glb"} -- 266
	if eKind == "shield" then -- 266
		paths = {"assets/models3d/chars/enemy_shield.glb", "assets/models3d/chars/enemy_gunner.glb"} -- 268
	elseif eKind == "breaker" then -- 268
		paths = {"assets/models3d/chars/enemy_breaker.glb", "assets/models3d/chars/enemy_gunner.glb"} -- 270
	elseif eKind == "target" then -- 270
		paths = {"assets/models3d/props/straw_target.glb"} -- 272
	end -- 272
	local model = safeMount(pivot, paths) -- 274
	if model ~= nil then -- 274
		local ____self_animatedModels_4 = self.animatedModels -- 274
		____self_animatedModels_4[#____self_animatedModels_4 + 1] = model -- 276
	end -- 276
	local warnOrb = safeMount(pivot, {"assets/models3d/props/vfx_orb.glb"}) -- 278
	local slot = { -- 279
		kind = eKind, -- 279
		pivot = pivot, -- 279
		model = model, -- 279
		warnOrb = warnOrb, -- 279
		anim = "", -- 279
		yaw = -90, -- 279
		hitFlash = 0 -- 279
	} -- 279
	self.enemySlots[idx] = slot -- 280
	return slot -- 281
end -- 255
function World3DActorsPool.prototype.update(self, p, dt, cue, isHitstopped) -- 284
	self:ensureLoaded() -- 285
	local safeDt = (p.paused or isHitstopped) and 0 or math.min( -- 286
		0.05, -- 286
		math.max(0, dt) -- 286
	) -- 286
	self.time = self.time + safeDt -- 287
	local alpha = 1 - math.exp(-12 * math.max(0.001, safeDt)) -- 288
	local showZhou = not p.childMode or p.room.key == "tower" and cue.tower.route == "soldier" -- 291
	local carryActive = not p.childMode and p.carryOn == true -- 292
	local pushingCart = p.room.cart.bodyW > 0 and not p.cartDocked and math.abs(p.player.x - p.cartAxle) < 92 and math.abs(p.player.vx) > 4 -- 293
	if showZhou and self.zhouModel ~= nil then -- 293
		self.zhouPivot.visible = true -- 296
		self.zhouModel.visible = true -- 297
		local z = p.player -- 298
		local gx = z.x * U2M -- 299
		local gy = z.y * U2M -- 300
		local gz = -z.depth * U2M -- 301
		local speed = math.sqrt(z.vx * z.vx + z.depthSpeed * z.depthSpeed) -- 303
		local rolling = z.rollT > 0 -- 304
		local wounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 305
		local targetYaw = z.facing >= 0 and 90 or -90 -- 307
		if rolling and (math.abs(p.rollDirX or 0) > 0.05 or math.abs(p.rollDirDepth or 0) > 0.05) then -- 307
			targetYaw = math.atan(p.rollDirX or z.facing, -(p.rollDirDepth or 0)) * 180 / math.pi -- 309
		elseif speed > 12 then -- 309
			targetYaw = math.atan(z.vx, -z.depthSpeed) * 180 / math.pi -- 311
		end -- 311
		self.zhouYaw = lerpAngle(self.zhouYaw, targetYaw, alpha) -- 313
		local rollPitch = rolling and math.sin(clamp(z.rollT / 0.36, 0, 1) * math.pi) * 58 or 0 -- 315
		local limpRoll = wounded and speed > 15 and math.sin(self.time * 7.2) * 7.5 or 0 -- 316
		self.zhouPivot.position = Vec3(gx, gy, gz) -- 317
		self.zhouPivot.angles = Vec3(rollPitch, self.zhouYaw, limpRoll) -- 318
		local wantWeapon = self:resolveWeaponKey(p) -- 321
		if wantWeapon ~= self.activeWeaponKey then -- 321
			for wk in pairs(self.weaponSlots) do -- 323
				local wm = self.weaponSlots[wk] -- 324
				if wm ~= nil then -- 324
					wm.visible = wk == wantWeapon -- 325
				end -- 325
			end -- 325
			self.activeWeaponKey = wantWeapon -- 327
		end -- 327
		local nextAnim = "idle" -- 331
		local animLoop = true -- 332
		local animSpd = 1 -- 333
		if not z.alive then -- 333
			nextAnim = "down" -- 335
			animLoop = false -- 335
		elseif rolling then -- 335
			nextAnim = "roll" -- 337
			animLoop = false -- 337
			animSpd = 1.3 -- 337
		elseif pushingCart then -- 337
			nextAnim = "push" -- 339
			animSpd = 1 -- 339
		elseif p.coverHug then -- 339
			nextAnim = "cover" -- 341
		elseif p.phase == "prologue-give" or p.phase == "tower-desk" then -- 341
			nextAnim = "offer" -- 343
		elseif p.escort.state == "calming" or p.phase == "tower-knock" then -- 343
			nextAnim = "knock" -- 345
		elseif p.traceT > 0 then -- 345
			nextAnim = carryActive and "carry_fire" or "fire" -- 347
			animLoop = false -- 347
		elseif carryActive then -- 347
			nextAnim = speed > 12 and "carry_run" or "carry_idle" -- 349
			animSpd = speed > 12 and clamp(speed / 190, 0.75, 1.4) or 1 -- 350
		elseif wounded and speed > 12 and p.room.key == "city_night" then -- 350
			nextAnim = "limp" -- 352
			animSpd = clamp(speed / 160, 0.75, 1.3) -- 352
		elseif speed > 135 then -- 352
			nextAnim = "run" -- 354
			animSpd = clamp(speed / 210, 0.85, 1.45) -- 354
		elseif speed > 10 then -- 354
			nextAnim = "walk" -- 356
			animSpd = clamp(speed / 115, 0.75, 1.35) -- 356
		end -- 356
		self.zhouAnim = self:playClip( -- 358
			self.zhouModel, -- 358
			self.zhouAnim, -- 358
			nextAnim, -- 358
			animLoop, -- 358
			animSpd -- 358
		) -- 358
		if self.zhouHitFlash > 0 then -- 358
			self.zhouHitFlash = math.max(0, self.zhouHitFlash - safeDt) -- 362
			local mat = self.zhouModel:getMaterial(0) -- 363
			if mat ~= nil then -- 363
				local f = math.floor(clamp(self.zhouHitFlash / 0.14, 0, 1) * 210 + 0.5) -- 365
				mat.emissive = Color3(f << 16 | math.floor(f * 0.35 + 0.5) << 8 | math.floor(f * 0.35 + 0.5)) -- 366
			end -- 366
		end -- 366
	else -- 366
		self.zhouPivot.visible = false -- 370
	end -- 370
	local showXiao = p.room.key ~= "museum" and (p.childMode or p.partner.alive or carryActive) -- 374
	if showXiao and self.xiaoModel ~= nil then -- 374
		self.xiaoPivot.visible = true -- 376
		self.xiaoModel.visible = true -- 377
		if carryActive then -- 377
			self:attachXiaomanToBack() -- 380
			self.xiaoAnim = self:playClip( -- 381
				self.xiaoModel, -- 381
				self.xiaoAnim, -- 381
				"back_ride", -- 381
				true, -- 381
				1 -- 381
			) -- 381
			if self.xiaoBottle ~= nil then -- 381
				self.xiaoBottle.visible = false -- 382
			end -- 382
			if self.xiaoPouch ~= nil then -- 382
				self.xiaoPouch.visible = false -- 383
			end -- 383
		else -- 383
			self:detachXiaomanFromBack() -- 385
			local xm = p.childMode and p.player or p.partner -- 386
			local speed = math.sqrt(xm.vx * xm.vx + xm.depthSpeed * xm.depthSpeed) -- 387
			local targetYaw = xm.facing >= 0 and 90 or -90 -- 388
			if speed > 10 then -- 388
				targetYaw = math.atan(xm.vx, -xm.depthSpeed) * 180 / math.pi -- 390
			elseif p.room.key == "city_night" and p.phase == "gate-count" then -- 390
				targetYaw = -90 -- 392
			end -- 392
			self.xiaoYaw = lerpAngle(self.xiaoYaw, targetYaw, alpha) -- 394
			local inGateCount = p.room.key == "city_night" and p.phase == "gate-count" -- 397
			local emotionPitch = inGateCount and cue.gate.behindGateSilent and 16 or (inGateCount and cue.gate.listeningDoor and 12 or 0) -- 398
			local shiverZ = inGateCount and cue.gate.behindGateImpulse > 0.05 and math.sin(self.time * 48) * cue.gate.behindGateImpulse * 8.5 or (not p.childMode and p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp and p.phase == "gate-hold" and math.sin(self.time * 28) * 4 or 0) -- 399
			self.xiaoPivot.position = Vec3(xm.x * U2M, xm.y * U2M, -xm.depth * U2M) -- 404
			self.xiaoPivot.angles = Vec3(emotionPitch, self.xiaoYaw, shiverZ) -- 405
			if self.xiaoBottle ~= nil then -- 405
				self.xiaoBottle.visible = p.childMode and p.hasBottle and p.bottleFly == nil -- 408
			end -- 408
			if self.xiaoPouch ~= nil then -- 408
				self.xiaoPouch.visible = p.phase == "tower-desk" or p.phase == "prologue-give" -- 411
			end -- 411
			local nextAnim = "idle" -- 414
			local loop = true -- 415
			local spd = 1 -- 416
			if inGateCount and (cue.gate.listeningDoor or cue.gate.effectiveMorph > 0.65) then -- 416
				nextAnim = "listen" -- 418
			elseif inGateCount and cue.gate.behindGateImpulse > 0.15 then -- 418
				nextAnim = "shiver" -- 420
			elseif not p.childMode and p.escort.fear >= 2 then -- 420
				nextAnim = "fear" -- 422
			elseif p.childMode and pushingCart then -- 422
				nextAnim = speed > 6 and "pull_walk" or "pull_idle" -- 424
			elseif p.childMode and p.hasBottle and p.aimHold > 0 then -- 424
				nextAnim = "aim" -- 426
			elseif p.phase == "tower-knock" then -- 426
				nextAnim = "knock" -- 428
			elseif p.phase == "tower-desk" then -- 428
				nextAnim = "offer" -- 430
			elseif xm.crouch then -- 430
				nextAnim = speed > 8 and "crouch_walk" or "crouch_idle" -- 432
			elseif not xm.onGround and xm.vy > 20 then -- 432
				nextAnim = "jump" -- 434
				loop = false -- 434
			elseif speed > 110 then -- 434
				nextAnim = "run" -- 436
				spd = clamp(speed / 155, 0.85, 1.35) -- 436
			elseif speed > 8 then -- 436
				nextAnim = "walk" -- 438
				spd = clamp(speed / 90, 0.75, 1.3) -- 438
			end -- 438
			self.xiaoAnim = self:playClip( -- 440
				self.xiaoModel, -- 440
				self.xiaoAnim, -- 440
				nextAnim, -- 440
				loop, -- 440
				spd -- 440
			) -- 440
		end -- 440
	else -- 440
		self:detachXiaomanFromBack() -- 443
		self.xiaoPivot.visible = false -- 444
	end -- 444
	local ei = 0 -- 448
	do -- 448
		ei = 0 -- 449
		while ei < #p.enemies do -- 449
			do -- 449
				local e = p.enemies[ei + 1] -- 450
				local slot = self:ensureEnemySlot(ei, e) -- 451
				slot.pivot.visible = true -- 452
				if slot.model ~= nil then -- 452
					slot.model.visible = true -- 453
				end -- 453
				local ex = e.x * U2M -- 455
				local ey = e.y * U2M -- 456
				local ed = e.depth or 0 -- 457
				local evx = e.vx or 0 -- 458
				local eds = e.depthSpeed or 0 -- 459
				local eFace = e.facing or -1 -- 460
				local ez = -ed * U2M -- 461
				local eSpd = math.sqrt(evx * evx + eds * eds) -- 462
				local eYaw = eSpd > 10 and math.atan(evx, -eds) * 180 / math.pi or (eFace >= 0 and 90 or -90) -- 463
				slot.yaw = lerpAngle(slot.yaw, eYaw, alpha) -- 464
				slot.pivot.position = Vec3(ex, ey, ez) -- 465
				slot.pivot.angles = Vec3(0, slot.yaw, 0) -- 466
				if e.kind == "target" then -- 466
					if slot.warnOrb ~= nil then -- 466
						slot.warnOrb.visible = false -- 469
					end -- 469
					if not e.alive then -- 469
						slot.pivot.angles = Vec3(-82, slot.yaw, 0) -- 470
					end -- 470
					goto __continue107 -- 471
				end -- 471
				local eAnim = "idle" -- 474
				local eLoop = true -- 475
				if not e.alive then -- 475
					eAnim = "down" -- 477
					eLoop = false -- 477
				elseif e.hitT > 0 then -- 477
					eAnim = "stagger" -- 479
				elseif e.kind == "breaker" and (e.warnT > 0 or e.attackPhase == "windup") then -- 479
					eAnim = "swing" -- 481
				elseif e.kind == "breaker" and eSpd > 65 then -- 481
					eAnim = "charge" -- 483
				elseif e.kind == "shield" and (e.shieldHp or 0) > 0 then -- 483
					eAnim = eSpd > 10 and "walk" or "guard" -- 485
				elseif e.warnT > 0 then -- 485
					eAnim = "aim" -- 487
				elseif eSpd > 10 then -- 487
					eAnim = "walk" -- 489
				end -- 489
				slot.anim = self:playClip( -- 491
					slot.model, -- 491
					slot.anim, -- 491
					eAnim, -- 491
					eLoop, -- 491
					1 -- 491
				) -- 491
				if slot.warnOrb ~= nil then -- 491
					local showWarn = e.alive and e.warnT > 0 -- 495
					slot.warnOrb.visible = showWarn -- 496
					if showWarn then -- 496
						local pulse = 0.065 + 0.03 * math.sin(self.time * 34) -- 498
						slot.warnOrb.position = Vec3(0, 1.38, 0.42) -- 499
						slot.warnOrb.scale = Vec3(pulse, pulse, pulse) -- 500
						local mat = slot.warnOrb:getMaterial(0) -- 501
						if mat ~= nil then -- 501
							mat.baseColor = Color(255, 86, 42, 240) -- 503
							mat.emissive = Color3(16728600) -- 504
						end -- 504
					end -- 504
				end -- 504
			end -- 504
			::__continue107:: -- 504
			ei = ei + 1 -- 449
		end -- 449
	end -- 449
	for k in pairs(self.enemySlots) do -- 510
		local idx = __TS__Number(k) -- 511
		if idx >= #p.enemies then -- 511
			self.enemySlots[idx].pivot.visible = false -- 513
		end -- 513
	end -- 513
	if p.room.scavenger ~= nil and self.scavModel ~= nil then -- 513
		self.scavPivot.visible = true -- 519
		self.scavModel.visible = true -- 520
		if self.scavLantern ~= nil then -- 520
			self.scavLantern.visible = true -- 521
		end -- 521
		local sSpd = math.sqrt(p.scavVx * p.scavVx + p.scavDepthSpeed * p.scavDepthSpeed) -- 522
		local sYaw = sSpd > 6 and math.atan(p.scavVx, -p.scavDepthSpeed) * 180 / math.pi or (p.scavDir >= 0 and 90 or -90) -- 523
		self.scavYaw = lerpAngle(self.scavYaw, sYaw, alpha) -- 524
		self.scavPivot.position = Vec3(p.scavX * U2M, p.room.scavenger.y * U2M, -p.scavDepth * U2M) -- 525
		self.scavPivot.angles = Vec3(0, self.scavYaw, 0) -- 526
		local sa = (p.scavChase or p.scavState == "chase") and "chase" or (sSpd > 8 and "walk" or "idle") -- 527
		self.scavAnim = self:playClip( -- 528
			self.scavModel, -- 528
			self.scavAnim, -- 528
			sa, -- 528
			true, -- 528
			1 -- 528
		) -- 528
	else -- 528
		self.scavPivot.visible = false -- 530
	end -- 530
	if p.room.key == "forest" and self.dogModel ~= nil then -- 530
		self.dogPivot.visible = true -- 534
		self.dogModel.visible = true -- 535
		local dSpd = math.sqrt(p.dogVx * p.dogVx + p.dogDepthSpeed * p.dogDepthSpeed) -- 536
		local dYaw = dSpd > 6 and math.atan(p.dogVx, -p.dogDepthSpeed) * 180 / math.pi or (p.dogDir >= 0 and 90 or -90) -- 537
		self.dogYaw = lerpAngle(self.dogYaw, dYaw, alpha) -- 538
		self.dogPivot.position = Vec3(p.dogX * U2M, 0, -p.dogDepth * U2M) -- 539
		self.dogPivot.angles = Vec3(0, self.dogYaw, 0) -- 540
		local da = p.dogState == "chase" and "chase" or (p.dogState == "ear" and "ear" or (dSpd > 8 and "walk" or "sniff")) -- 541
		self.dogAnim = self:playClip( -- 542
			self.dogModel, -- 542
			self.dogAnim, -- 542
			da, -- 542
			true, -- 542
			1 -- 542
		) -- 542
	else -- 542
		self.dogPivot.visible = false -- 544
	end -- 544
end -- 284
return ____exports -- 284