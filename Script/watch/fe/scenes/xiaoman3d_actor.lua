-- [ts]: xiaoman3d_actor.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Color3 = ____Dora.Color3 -- 12
local Model3D = ____Dora.Model3D -- 12
local Node3D = ____Dora.Node3D -- 12
local PointLight3D = ____Dora.PointLight3D -- 12
local Vec3 = ____Dora.Vec3 -- 12
local XIAOMAN_MODEL_PATH = "assets/xiaoman3d/xiaoman.glb" -- 15
local BOTTLE_MODEL_PATH = "assets/xiaoman3d/bottle.glb" -- 16
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 17
--- 朝向符号（glTF +Z 正面，绕 +Y 逆时针旋转 +90° 朝 +X 右侧）。
local YAW_SIGN = 1 -- 20
local function mountModel(parent, path) -- 36
	local m = Model3D(path) -- 37
	if m.parent ~= nil then -- 37
		m:removeFromParent(false) -- 39
	end -- 39
	parent:addChild(m) -- 41
	return m -- 42
end -- 36
local function wrapAngleDeg(deg) -- 45
	local a = deg % 360 -- 46
	if a > 180 then -- 46
		a = a - 360 -- 48
	elseif a < -180 then -- 48
		a = a + 360 -- 50
	end -- 50
	return a -- 52
end -- 45
local function shortestDeltaDeg(fromDeg, toDeg) -- 55
	return wrapAngleDeg(toDeg - fromDeg) -- 56
end -- 55
____exports.Xiaoman3DActor = __TS__Class() -- 59
local Xiaoman3DActor = ____exports.Xiaoman3DActor -- 59
Xiaoman3DActor.name = "Xiaoman3DActor" -- 59
function Xiaoman3DActor.prototype.____constructor(self, root) -- 85
	self.pivot = Node3D() -- 60
	self.personalLight = PointLight3D() -- 63
	self.hasSocket = false -- 64
	self.yawDeg = 58 -- 66
	self.targetYawDeg = 58 -- 67
	self.rollDeg = 0 -- 68
	self.pitchDeg = 0 -- 69
	self.scaleY = 1 -- 70
	self.scaleVel = 0 -- 71
	self.wasOnGround = true -- 72
	self.prevHorizSpeed = 0 -- 73
	self.currentAnim = "" -- 74
	self.animLoop = true -- 75
	self.lastRoomKey = "" -- 76
	self.throwTimer = 0 -- 78
	self.listenTimer = 0 -- 79
	self.prevBottleFly = false -- 80
	self.prevDogState = "" -- 81
	self.prevCartAxle = 0 -- 82
	self.lastTwigIdx = -1 -- 83
	root:addChild(self.pivot) -- 86
	self.pivot.visible = false -- 87
	self.personalLight.color = Color3(255, 232, 196) -- 90
	self.personalLight.intensity = 0.92 -- 91
	self.personalLight.range = 1.25 -- 92
	self.personalLight.position = Vec3(0, 0.42, 0.36) -- 93
	self.pivot:addChild(self.personalLight) -- 94
end -- 85
function Xiaoman3DActor.prototype.ensureLoaded(self) -- 97
	if self.model ~= nil then -- 97
		return -- 99
	end -- 99
	local m = mountModel(self.pivot, XIAOMAN_MODEL_PATH) -- 101
	self.model = m -- 102
	self.hasSocket = m:hasNode("hand_R_socket") -- 103
	if self.hasSocket then -- 103
		local bottle = Model3D(BOTTLE_MODEL_PATH) -- 106
		if bottle.parent ~= nil then -- 106
			bottle:removeFromParent(false) -- 108
		end -- 108
		bottle.position = Vec3(0, -0.02, 0.025) -- 110
		bottle.scale = Vec3(0.92, 0.92, 0.92) -- 111
		bottle.visible = false -- 112
		m:attachToNode("hand_R_socket", bottle) -- 113
		self.heldBottle = bottle -- 114
	end -- 114
	self:playAnim("idle", true, 1) -- 116
end -- 97
function Xiaoman3DActor.prototype.hide(self) -- 119
	self.pivot.visible = false -- 120
	if self.model ~= nil and not self.model.paused then -- 120
		self.model:pause() -- 122
	end -- 122
end -- 119
function Xiaoman3DActor.prototype.update(self, p, dt) -- 126
	self:ensureLoaded() -- 127
	local a = p.player -- 128
	if not a.alive then -- 128
		self.pivot.visible = false -- 130
		return -- 131
	end -- 131
	self.pivot.visible = true -- 133
	if self.lastRoomKey ~= p.room.key then -- 133
		self.lastRoomKey = p.room.key -- 137
		self.throwTimer = 0 -- 138
		self.listenTimer = 0 -- 139
		self.prevBottleFly = p.bottleFly ~= nil -- 140
		self.prevDogState = p.dogState -- 141
		self.prevCartAxle = p.cartAxle -- 142
		self.lastTwigIdx = -1 -- 143
		self.yawDeg = a.facing >= 0 and 58 or -58 -- 145
		self.targetYawDeg = self.yawDeg -- 146
		self.rollDeg = 0 -- 147
		self.pitchDeg = 0 -- 148
		self.scaleY = 1 -- 149
		self.scaleVel = 0 -- 150
		self.wasOnGround = a.onGround -- 151
		self.prevHorizSpeed = 0 -- 152
	end -- 152
	local paused = p.paused or dt <= 0 -- 155
	local safeDt = paused and 0 or math.min(0.05, dt) -- 156
	if self.model ~= nil then -- 156
		if paused then -- 156
			if not self.model.paused then -- 156
				self.model:pause() -- 161
			end -- 161
		elseif self.model.paused then -- 161
			self.model:resume() -- 164
		end -- 164
	end -- 164
	local flying = p.bottleFly ~= nil -- 169
	if flying and not self.prevBottleFly then -- 169
		self.throwTimer = 0.44 -- 171
	end -- 171
	self.prevBottleFly = flying -- 173
	if not paused then -- 173
		if self.throwTimer > 0 then -- 173
			self.throwTimer = math.max(0, self.throwTimer - safeDt) -- 177
		end -- 177
		if self.listenTimer > 0 then -- 177
			self.listenTimer = math.max(0, self.listenTimer - safeDt) -- 180
		end -- 180
	end -- 180
	local horizSpeed = math.sqrt(a.vx * a.vx + a.depthSpeed * a.depthSpeed) -- 184
	if p.room.key == "forest" then -- 184
		if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 184
			self.listenTimer = 0.72 -- 187
		end -- 187
		local curTwig = -1 -- 189
		if not a.crouch and a.y <= 8 and horizSpeed > 12 then -- 189
			local i = 0 -- 191
			do -- 191
				i = 0 -- 192
				while i < #TWIG_OFFSETS do -- 192
					if math.abs(a.x - (p.ox + TWIG_OFFSETS[i + 1])) <= 18 then -- 192
						curTwig = i -- 194
						break -- 195
					end -- 195
					i = i + 1 -- 192
				end -- 192
			end -- 192
		end -- 192
		if curTwig >= 0 and curTwig ~= self.lastTwigIdx then -- 192
			self.listenTimer = 0.65 -- 200
		end -- 200
		self.lastTwigIdx = curTwig -- 202
	end -- 202
	self.prevDogState = p.dogState -- 204
	self.targetYawDeg = self:computeTargetYaw(p, horizSpeed) -- 207
	if not paused then -- 207
		local diff = shortestDeltaDeg(self.yawDeg, self.targetYawDeg) -- 209
		local turnRate = math.min(1, safeDt * 13.5) -- 210
		local stepYaw = diff * turnRate -- 211
		self.yawDeg = wrapAngleDeg(self.yawDeg + stepYaw) -- 212
		local yawVel = safeDt > 0.0005 and stepYaw / safeDt or 0 -- 215
		local speedGain = math.min(1, horizSpeed / 120) -- 216
		local targetRoll = math.max( -- 217
			-9, -- 217
			math.min(9, -yawVel * 0.032 * speedGain) -- 217
		) -- 217
		self.rollDeg = self.rollDeg + (targetRoll - self.rollDeg) * math.min(1, safeDt * 14) -- 218
		local accel = safeDt > 0.0005 and (horizSpeed - self.prevHorizSpeed) / safeDt or 0 -- 221
		local targetPitch = a.onGround and not p.gripping and not a.crouch and math.max( -- 222
			-6, -- 222
			math.min(5, accel * 0.008) -- 223
		) or 0 -- 223
		self.pitchDeg = self.pitchDeg + (targetPitch - self.pitchDeg) * math.min(1, safeDt * 12) -- 225
		self.prevHorizSpeed = horizSpeed -- 226
		if self.wasOnGround and not a.onGround and a.vy > 30 then -- 226
			self.scaleY = 1.12 -- 230
			self.scaleVel = 0.6 -- 231
		elseif not self.wasOnGround and a.onGround then -- 231
			self.scaleY = 0.86 -- 233
			self.scaleVel = -1.2 -- 234
		end -- 234
		self.wasOnGround = a.onGround -- 236
		local spForce = (1 - self.scaleY) * 190 - self.scaleVel * 22 -- 237
		self.scaleVel = self.scaleVel + spForce * safeDt -- 238
		self.scaleY = math.max( -- 239
			0.82, -- 239
			math.min(1.16, self.scaleY + self.scaleVel * safeDt) -- 239
		) -- 239
		if math.abs(self.scaleY - 1) < 0.002 and math.abs(self.scaleVel) < 0.01 then -- 239
			self.scaleY = 1 -- 241
			self.scaleVel = 0 -- 242
		end -- 242
	end -- 242
	self.pivot.position = Vec3(a.x / 100, a.y / 100, -a.depth / 100) -- 247
	if self.model ~= nil then -- 247
		self.model.angles = Vec3(self.pitchDeg, self.yawDeg * YAW_SIGN, self.rollDeg) -- 249
		local xzScale = 1 / math.sqrt(math.max(0.75, self.scaleY)) -- 250
		self.model.scale = Vec3(xzScale, self.scaleY, xzScale) -- 251
	end -- 251
	local inShadowCover = a.crouch or p.room.key == "village" and a.x >= p.ox + 290 and a.x <= p.ox + 430 or p.room.key == "outside" and a.y < 60 and a.x >= p.ox + 250 and a.x <= p.ox + 400 -- 255
	self.personalLight.intensity = inShadowCover and 1.18 or 0.9 -- 258
	self.personalLight.position = Vec3(0, a.crouch and 0.28 or 0.42, 0.34) -- 259
	if self.heldBottle ~= nil then -- 259
		self.heldBottle.visible = p.room.key == "village" and p.hasBottle and not flying -- 263
	end -- 263
	local cartDelta = math.abs(p.cartAxle - self.prevCartAxle) -- 267
	if not paused then -- 267
		self.prevCartAxle = p.cartAxle -- 269
	end -- 269
	self:selectAnimation(p, horizSpeed, cartDelta) -- 271
end -- 126
function Xiaoman3DActor.prototype.computeTargetYaw(self, p, horizSpeed) -- 274
	local a = p.player -- 275
	if p.room.key == "tower" then -- 275
		if p.phase == "tower-knock" or p.phase == "tower-open" then -- 275
			return 162 -- 279
		end -- 279
		if p.deskHold > 0 or p.phase == "tower-given" then -- 279
			return 118 -- 282
		end -- 282
	end -- 282
	if p.gripping then -- 282
		local axleX = p.cartAxle -- 286
		return axleX <= a.x and -76 or 76 -- 287
	end -- 287
	if p.hasBottle and p.aimHold > 0 and p.bottleAimX >= 0 then -- 287
		local dx = p.bottleAimX - a.x -- 290
		local dz = a.depth - p.bottleAimDepth -- 291
		return wrapAngleDeg(math.atan(dx, dz) * (180 / math.pi)) -- 292
	end -- 292
	if self.throwTimer > 0 and p.bottleFly ~= nil then -- 292
		local flight = p.bottleFly -- 295
		return wrapAngleDeg(math.atan(flight.target.x - flight.x0, flight.startDepth - flight.target.depth) * (180 / math.pi)) -- 296
	end -- 296
	if horizSpeed > 2.5 then -- 296
		local velX = a.vx -- 302
		local velZ = -a.depthSpeed -- 303
		return wrapAngleDeg(math.atan(velX, velZ) * (180 / math.pi)) -- 304
	end -- 304
	return self.targetYawDeg -- 307
end -- 274
function Xiaoman3DActor.prototype.selectAnimation(self, p, horizSpeed, cartDelta) -- 310
	local a = p.player -- 311
	local next = "idle" -- 312
	local loop = true -- 313
	local speed = 1 -- 314
	if p.room.key == "tower" and p.phase == "tower-knock" then -- 314
		next = "knock" -- 317
		loop = true -- 318
		speed = 1.05 -- 319
	elseif p.room.key == "tower" and (p.deskHold > 0 or p.phase == "tower-given") then -- 319
		next = "offer" -- 321
		loop = true -- 322
		speed = 0.95 -- 323
	elseif self.throwTimer > 0 then -- 323
		next = "throw" -- 325
		loop = false -- 326
		speed = 1.15 -- 327
	elseif p.hasBottle and p.aimHold > 0 then -- 327
		next = "aim" -- 329
		loop = true -- 330
		speed = 1 -- 331
	elseif p.gripping then -- 331
		next = cartDelta > 0.05 and "pull_walk" or "pull_idle" -- 333
		loop = true -- 334
		speed = cartDelta > 0.05 and 1.05 or 0.9 -- 335
	elseif not a.onGround then -- 335
		next = "jump" -- 337
		loop = true -- 338
		speed = 1 -- 339
	elseif a.crouch then -- 339
		next = horizSpeed > 8 and "crouch_walk" or "crouch_idle" -- 341
		loop = true -- 342
		speed = horizSpeed > 8 and math.max( -- 343
			0.75, -- 343
			math.min(1.25, horizSpeed / 78) -- 343
		) or 1 -- 343
	elseif self.listenTimer > 0 and horizSpeed <= 8 then -- 343
		next = "listen" -- 345
		loop = true -- 346
		speed = 1 -- 347
	elseif horizSpeed > 135 then -- 347
		next = "run" -- 349
		loop = true -- 350
		speed = math.max( -- 351
			0.95, -- 351
			math.min(1.3, horizSpeed / 160) -- 351
		) -- 351
	elseif horizSpeed > 8 then -- 351
		next = "walk" -- 353
		loop = true -- 354
		speed = math.max( -- 355
			0.72, -- 355
			math.min(1.18, horizSpeed / 112) -- 355
		) -- 355
	else -- 355
		next = "idle" -- 357
		loop = true -- 358
		speed = 1 -- 359
	end -- 359
	self:playAnim(next, loop, speed) -- 362
end -- 310
function Xiaoman3DActor.prototype.playAnim(self, name, loop, speed) -- 365
	local m = self.model -- 366
	if m == nil then -- 366
		return -- 368
	end -- 368
	m.speed = speed -- 370
	if self.currentAnim ~= name or self.animLoop ~= loop then -- 370
		self.currentAnim = name -- 372
		self.animLoop = loop -- 373
		m:play(name, loop) -- 374
	end -- 374
end -- 365
function Xiaoman3DActor.prototype.getDebugState(self, p) -- 378
	local pos = self.pivot.position -- 379
	return { -- 380
		loaded = self.model ~= nil, -- 381
		visible = self.pivot.visible, -- 382
		yawDeg = self.yawDeg, -- 383
		targetYawDeg = self.targetYawDeg, -- 384
		animName = self.currentAnim, -- 385
		animCount = self.model ~= nil and self.model.animationCount or 0, -- 386
		hasHandSocket = self.hasSocket, -- 387
		bottleInHand = self.heldBottle ~= nil and self.heldBottle.visible, -- 388
		worldX = p ~= nil and p.player.x or pos.x * 100, -- 389
		worldY = p ~= nil and p.player.y or pos.y * 100, -- 390
		worldZ = p ~= nil and -p.player.depth or pos.z * 100 -- 391
	} -- 391
end -- 378
return ____exports -- 378