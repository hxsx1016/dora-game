-- [ts]: xiaoman3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Director = ____Dora.Director -- 11
local DrawNode = ____Dora.DrawNode -- 11
local Model3D = ____Dora.Model3D -- 11
local Node = ____Dora.Node -- 11
local Node3D = ____Dora.Node3D -- 11
local Size = ____Dora.Size -- 11
local Surface3D = ____Dora.Surface3D -- 11
local Vec2 = ____Dora.Vec2 -- 11
local Vec3 = ____Dora.Vec3 -- 11
local ____rooms = require("Script.watch.rooms") -- 13
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 13
local ____platform = require("Script.watch.platform") -- 14
local isMobilePlatform = ____platform.isMobilePlatform -- 14
local ____xiaoman3d_actor = require("Script.watch.fe.scenes.xiaoman3d_actor") -- 18
local Xiaoman3DActor = ____xiaoman3d_actor.Xiaoman3DActor -- 18
local ____xiaoman3d_camera = require("Script.watch.fe.scenes.xiaoman3d_camera") -- 19
local Xiaoman3DCamera = ____xiaoman3d_camera.Xiaoman3DCamera -- 19
local ____xiaoman3d_entities = require("Script.watch.fe.scenes.xiaoman3d_entities") -- 20
local BASIN_DEPTH = ____xiaoman3d_entities.BASIN_DEPTH -- 20
local BASIN_BASE_HEIGHT = ____xiaoman3d_entities.BASIN_BASE_HEIGHT -- 20
local Xiaoman3DEntities = ____xiaoman3d_entities.Xiaoman3DEntities -- 20
local ____xiaoman3d_vfx = require("Script.watch.fe.scenes.xiaoman3d_vfx") -- 21
local Xiaoman3DVfx = ____xiaoman3d_vfx.Xiaoman3DVfx -- 21
local ROOM_MODELS = { -- 23
	city_night = "assets/xiaoman3d/gate.glb", -- 24
	gate = "assets/xiaoman3d/gate.glb", -- 25
	outside = "assets/xiaoman3d/outside.glb", -- 26
	village = "assets/xiaoman3d/village.glb", -- 27
	forest = "assets/xiaoman3d/forest.glb", -- 28
	tower = "assets/xiaoman3d/tower.glb" -- 29
} -- 29
local WORLD_CHUNKS = { -- 32
	{path = "assets/xiaoman3d/xm_world_0.glb", minX = -3, maxX = 18.5}, -- 33
	{path = "assets/xiaoman3d/xm_world_1.glb", minX = 18.5, maxX = 29.6}, -- 34
	{path = "assets/xiaoman3d/xm_world_2.glb", minX = 29.6, maxX = 39}, -- 35
	{path = "assets/xiaoman3d/xm_world_3.glb", minX = 39, maxX = 49.2}, -- 36
	{path = "assets/xiaoman3d/xm_world_4.glb", minX = 49.2, maxX = 56.8} -- 37
} -- 37
local EMPTY_CUE = {tower = {active = false, seqElapsed = 0, doorOpenFrac = 0, knockFlash = 0}, gate = { -- 61
	active = false, -- 63
	morph = 0, -- 63
	effectiveMorph = 0, -- 63
	countTick = 0, -- 63
	reunionPixelReturn = 0 -- 63
}, outside = {clothMemoryT = 0, latchOpenT = 0}} -- 63
local function getView3D() -- 67
	return Director.entry -- 68
end -- 67
local function rayInterval(origin, slope, low, high) -- 71
	if math.abs(slope) < 0.000001 then -- 71
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 73
	end -- 73
	local first = (low - origin) / slope -- 75
	local last = (high - origin) / slope -- 76
	return { -- 77
		min = math.min(first, last), -- 77
		max = math.max(first, last) -- 77
	} -- 77
end -- 71
--- GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play.
____exports.Xiaoman3DScene = __TS__Class() -- 81
local Xiaoman3DScene = ____exports.Xiaoman3DScene -- 81
Xiaoman3DScene.name = "Xiaoman3DScene" -- 81
function Xiaoman3DScene.prototype.____constructor(self, host) -- 108
	self.root = Node3D() -- 82
	self.cam3d = __TS__New(Xiaoman3DCamera, "xiaoman-follow") -- 83
	self.worldChunks = {} -- 87
	self.room = "" -- 88
	self.active = false -- 89
	self.envConfigured = false -- 90
	self.surfacesReady = false -- 102
	self.shadows = {} -- 103
	self.time = 0 -- 106
	self.villageBottlePoint = function(____, sx, sy) -- 554
		local p = self.p -- 555
		local mid = self:screenToWorld(sx, sy, 0) -- 556
		local far = self:screenToWorld(sx, sy, 100) -- 557
		local dx = (far.x - mid.x) / 100 -- 558
		local dy = (far.y - mid.y) / 100 -- 559
		local depth = dy < -0.000001 and math.max( -- 560
			-200, -- 560
			math.min(200, -mid.y / dy) -- 560
		) or 200 -- 560
		local height = 0 -- 561
		local hitBasin = false -- 562
		local brickX = p.room.brickX -- 563
		if brickX ~= nil then -- 563
			local brickX0 = p.room.brickRange ~= nil and p.room.brickRange.x0 or brickX -- 565
			local brickX1 = p.room.brickRange ~= nil and p.room.brickRange.x1 or p.room.maxX -- 566
			local xs = rayInterval(mid.x, dx, brickX0, brickX1) -- 567
			local ys = rayInterval(mid.y, dy, 0, 2) -- 568
			local near = math.max(-90, xs.min, ys.min) -- 569
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 569
				depth = near -- 571
				height = math.max( -- 572
					0, -- 572
					math.min(2, mid.y + dy * depth) -- 572
				) -- 572
			end -- 572
		end -- 572
		local bx = p.room.basinX -- 575
		if bx ~= nil then -- 575
			local ox = mid.x - bx -- 577
			local a = dx * dx + 1 -- 578
			local b = ox * dx - BASIN_DEPTH -- 579
			local function intersectBasin(radius, bottom, top) -- 580
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 581
				if disc < 0 then -- 581
					return -- 582
				end -- 582
				local span = math.sqrt(disc) -- 583
				local ys = rayInterval(mid.y, dy, bottom, top) -- 584
				local near = math.max((-b - span) / a, ys.min) -- 585
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 585
					depth = near -- 587
					height = math.max( -- 588
						bottom, -- 588
						math.min(top, mid.y + dy * depth) -- 588
					) -- 588
					hitBasin = true -- 589
				end -- 589
			end -- 580
			intersectBasin(19, 0, 10) -- 592
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 593
		end -- 593
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 595
	end -- 554
	self.host = host -- 109
	self.camera = self.cam3d.camera -- 110
	Director.entry:addChild(self.root) -- 111
	self.root.visible = false -- 112
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 114
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 115
	self.vfx3d = __TS__New(Xiaoman3DVfx, self.root) -- 116
	host:onCleanup(function() -- 118
		self:hide() -- 119
		self.root:removeFromParent() -- 120
	end) -- 118
end -- 108
function Xiaoman3DScene.prototype.ensureSurfaces(self) -- 125
	if self.surfacesReady then -- 125
		return -- 127
	end -- 127
	self.surfacesReady = true -- 129
	local mobile = isMobilePlatform() -- 130
	local texScale = mobile and 0.5 or 1 -- 131
	local content -- 133
	do -- 133
		local function ____catch() -- 133
			if content ~= nil then -- 133
				content:cleanup() -- 156
			end -- 156
			self.glow = nil -- 157
			self.effects = nil -- 158
		end -- 158
		local ____try = pcall(function() -- 158
			content = Node() -- 135
			content.scaleX = texScale -- 136
			content.scaleY = texScale -- 137
			local glow = DrawNode() -- 138
			content:addChild(glow) -- 139
			local effects = Surface3D( -- 140
				content, -- 141
				Size(20, 5), -- 142
				Size( -- 143
					math.floor(2000 * texScale + 0.5), -- 143
					math.floor(500 * texScale + 0.5) -- 143
				) -- 143
			) -- 143
			if effects ~= nil then -- 143
				effects.scaleX = -1 -- 146
				self.glow = glow -- 147
				self.effects = effects -- 148
				self.root:addChild(effects) -- 149
			else -- 149
				content:cleanup() -- 151
				self.glow = nil -- 152
				self.effects = nil -- 153
			end -- 153
		end) -- 153
		if not ____try then -- 153
			____catch() -- 153
		end -- 153
	end -- 153
	local gContent -- 161
	do -- 161
		local function ____catch() -- 161
			if gContent ~= nil then -- 161
				gContent:cleanup() -- 185
			end -- 185
			self.groundFx = nil -- 186
			self.groundSurface = nil -- 187
		end -- 187
		local ____try = pcall(function() -- 187
			gContent = Node() -- 163
			gContent.scaleX = texScale -- 164
			gContent.scaleY = texScale -- 165
			local groundFx = DrawNode() -- 166
			gContent:addChild(groundFx) -- 167
			local gSurf = Surface3D( -- 168
				gContent, -- 169
				Size(20, 4), -- 170
				Size( -- 171
					math.floor(2000 * texScale + 0.5), -- 171
					math.floor(400 * texScale + 0.5) -- 171
				) -- 171
			) -- 171
			if gSurf ~= nil then -- 171
				gSurf.angles = Vec3(90, 0, 0) -- 174
				gSurf.scaleX = -1 -- 175
				self.groundFx = groundFx -- 176
				self.groundSurface = gSurf -- 177
				self.root:addChild(gSurf) -- 178
			else -- 178
				gContent:cleanup() -- 180
				self.groundFx = nil -- 181
				self.groundSurface = nil -- 182
			end -- 182
		end) -- 182
		if not ____try then -- 182
			____catch() -- 182
		end -- 182
	end -- 182
end -- 125
function Xiaoman3DScene.prototype.ensureFallbackDraw(self, existing) -- 192
	if existing ~= nil then -- 192
		return existing -- 194
	end -- 194
	local dummy = DrawNode() -- 196
	dummy.visible = false -- 197
	self.host:addChild(dummy) -- 198
	return dummy -- 199
end -- 192
function Xiaoman3DScene.prototype.supports(self, p, visualMode, view, gateReunionReturn) -- 208
	if gateReunionReturn == nil then -- 208
		gateReunionReturn = 0 -- 208
	end -- 208
	if p.room.key == "gate" or p.room.key == "city_night" then -- 208
		if view ~= nil and view.dataSource == "rehearsal" then -- 208
			return false -- 211
		end -- 211
		if p.phase == "gate-count" or p.phase == "gate-wait" then -- 211
			return gateReunionReturn < 0.96 -- 214
		end -- 214
		if p.phase == "gate-walk" then -- 214
			return (view ~= nil and view.storyRoute or p.storyRoute) ~= "soldier" -- 217
		end -- 217
		if p.phase == "gate-hand" then -- 217
			return gateReunionReturn < 0.96 -- 220
		end -- 220
		return false -- 222
	end -- 222
	return visualMode == "lowpoly" and (p.room.key == "xiaoman_journey" or ROOM_MODELS[p.room.key] ~= nil) -- 224
end -- 208
function Xiaoman3DScene.prototype.unmountWorldChunks(self) -- 227
	local i = 0 -- 228
	do -- 228
		i = 0 -- 229
		while i < #WORLD_CHUNKS do -- 229
			local c = self.worldChunks[i] -- 230
			if c ~= nil then -- 230
				self.root:removeChild(c) -- 232
				__TS__Delete(self.worldChunks, i) -- 233
			end -- 233
			i = i + 1 -- 229
		end -- 229
	end -- 229
end -- 227
function Xiaoman3DScene.prototype.syncWorldChunks(self, camX) -- 239
	local i = 0 -- 240
	do -- 240
		i = 0 -- 241
		while i < #WORLD_CHUNKS do -- 241
			local spec = WORLD_CHUNKS[i + 1] -- 242
			local forceTowerView = i == 4 and camX >= 39.5 -- 243
			local shouldLoad = forceTowerView or camX >= spec.minX - 24 and camX <= spec.maxX + 24 -- 244
			local shouldShow = forceTowerView or camX >= spec.minX - 18 and camX <= spec.maxX + 18 -- 245
			local m = self.worldChunks[i] -- 246
			if m == nil and shouldLoad then -- 246
				m = Model3D(spec.path) -- 248
				if m.parent ~= nil then -- 248
					m:removeFromParent(false) -- 250
				end -- 250
				m.position = Vec3(0, 0, 0) -- 252
				self.root:addChild(m) -- 253
				self.worldChunks[i] = m -- 254
			end -- 254
			if m ~= nil then -- 254
				m.visible = shouldShow -- 257
			end -- 257
			i = i + 1 -- 241
		end -- 241
	end -- 241
end -- 239
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 262
	if self.envConfigured then -- 262
		return -- 264
	end -- 264
	local v3 = getView3D() -- 266
	if v3.setEnvironmentMap ~= nil then -- 266
		v3:setEnvironmentMap("") -- 268
	end -- 268
	if v3.setEnvironmentIntensity ~= nil then -- 268
		v3:setEnvironmentIntensity(0.38, 0.26, 1.08) -- 271
	end -- 271
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 273
	self.envConfigured = true -- 274
end -- 262
function Xiaoman3DScene.prototype.updateDynamicEnvironment(self, p, cue) -- 278
	local v3 = getView3D() -- 279
	if v3.setEnvironmentIntensity == nil then -- 279
		return -- 281
	end -- 281
	local key = p.room.key -- 283
	local diff = 0.34 -- 284
	local spec = 0.24 -- 285
	local exp = 0.96 -- 286
	if key == "xiaoman_journey" then -- 286
		local px = p.player.x -- 289
		local memW = math.sin(math.max( -- 290
			0, -- 290
			math.min(1, cue.outside.clothMemoryT) -- 290
		) * math.pi) -- 290
		if px >= XIAOMAN_WORLD.towerApproachX or (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 290
			local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 292
			local warm = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or math.max( -- 293
				0, -- 294
				math.min(1, (px - (XIAOMAN_WORLD.towerOffset + 455)) / 105) -- 294
			)) or 0 -- 294
			diff = 0.33 + warm * 0.07 -- 296
			spec = 0.24 + warm * 0.05 -- 297
			exp = 0.94 + warm * 0.14 -- 298
		elseif px >= XIAOMAN_WORLD.culvertX1 then -- 298
			local dawn = math.max( -- 300
				0, -- 300
				math.min(1, (px - (XIAOMAN_WORLD.forestOffset + 1140)) / 310) -- 300
			) -- 300
			diff = 0.29 + dawn * 0.07 -- 301
			spec = 0.21 + dawn * 0.05 -- 302
			exp = 0.89 + dawn * 0.1 -- 303
		elseif px >= XIAOMAN_WORLD.outsideEndX then -- 303
			local underTable = p.player.crouch and px >= XIAOMAN_WORLD.villageTableX0 - 18 and px <= XIAOMAN_WORLD.villageTableX1 + 16 -- 305
			diff = underTable and 0.24 or 0.28 -- 306
			spec = 0.2 -- 307
			exp = underTable and 0.82 or 0.86 -- 308
		else -- 308
			diff = 0.3 + memW * 0.08 -- 310
			spec = 0.22 + memW * 0.05 -- 311
			exp = 0.92 + memW * 0.12 -- 312
		end -- 312
	elseif key == "gate" or key == "city_night" then -- 312
		local m = math.max( -- 315
			0, -- 315
			math.min(1, cue.gate.effectiveMorph) -- 315
		) -- 315
		local silent = cue.gate.behindGateSilent == true -- 316
		local imp = math.max( -- 317
			0, -- 317
			math.min(1, cue.gate.behindGateImpulse or 0) -- 317
		) -- 317
		diff = 0.38 - 0.08 * m -- 318
		spec = 0.26 - 0.04 * m -- 319
		exp = 1.05 - (silent and 0.16 or 0.11) * m + imp * 0.06 -- 320
	elseif key == "outside" then -- 320
		local memW = math.sin(math.max( -- 322
			0, -- 322
			math.min(1, cue.outside.clothMemoryT) -- 322
		) * math.pi) -- 322
		diff = 0.3 + memW * 0.08 -- 323
		spec = 0.22 + memW * 0.05 -- 324
		exp = 0.92 + memW * 0.12 -- 325
	elseif key == "village" then -- 325
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 327
		diff = underTable and 0.24 or 0.28 -- 328
		spec = 0.2 -- 329
		exp = underTable and 0.82 or 0.86 -- 330
	elseif key == "forest" then -- 330
		local dawn = math.max( -- 332
			0, -- 332
			math.min(1, (p.player.x - (p.ox + 1140)) / 310) -- 332
		) -- 332
		diff = 0.29 + dawn * 0.07 -- 333
		spec = 0.21 + dawn * 0.05 -- 334
		exp = 0.89 + dawn * 0.1 -- 335
	elseif key == "tower" then -- 335
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 337
		local warm = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or math.max( -- 338
			0, -- 339
			math.min(1, (p.player.x - (p.ox + 455)) / 105) -- 339
		)) or 0 -- 339
		diff = 0.33 + warm * 0.07 -- 341
		spec = 0.24 + warm * 0.05 -- 342
		exp = 0.94 + warm * 0.14 -- 343
	end -- 343
	v3:setEnvironmentIntensity(diff, spec, exp) -- 345
end -- 278
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 348
	if not self.envConfigured then -- 348
		return -- 350
	end -- 350
	local v3 = getView3D() -- 352
	if v3.setEnvironmentIntensity ~= nil then -- 352
		v3:setEnvironmentIntensity(1, 1, 1) -- 354
	end -- 354
	self.envConfigured = false -- 356
end -- 348
function Xiaoman3DScene.prototype.hide(self) -- 359
	if self.p ~= nil then -- 359
		self.p.bottleMapper = nil -- 360
	end -- 360
	self.root.visible = false -- 361
	self.actor:hide() -- 362
	self.entities:hide() -- 363
	self.vfx3d:hideAll() -- 364
	self.cam3d:reset() -- 365
	self:restoreEnvironment() -- 366
	if self.active then -- 366
		Director:removeCamera(self.camera) -- 368
		self.active = false -- 369
	end -- 369
end -- 359
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, _overlay, cue) -- 373
	if cue == nil then -- 373
		cue = EMPTY_CUE -- 382
	end -- 382
	self.p = p -- 384
	local safeDt = p.paused and 0 or dt -- 385
	self.time = self.time + safeDt -- 386
	local isWorld = p.room.key == "xiaoman_journey" -- 388
	if self.room ~= p.room.key then -- 388
		if self.model ~= nil then -- 388
			self.root:removeChild(self.model) -- 391
			self.model = nil -- 392
		end -- 392
		if not isWorld then -- 392
			self:unmountWorldChunks() -- 395
			local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 396
			if loaded.parent ~= nil then -- 396
				loaded:removeFromParent(false) -- 398
			end -- 398
			self.model = loaded -- 400
			self.root:addChild(loaded) -- 401
		end -- 401
		self.room = p.room.key -- 403
	end -- 403
	local ____temp_6 = p.room.key == "city_night" -- 406
	if ____temp_6 then -- 406
		local ____opt_4 = p.room.story -- 406
		____temp_6 = (____opt_4 and ____opt_4.gate) ~= nil -- 406
	end -- 406
	local isCityGate = ____temp_6 -- 406
	local gateDoorOffset = isCityGate and p.room.story.gate.doorX - 860 or 0 -- 407
	if self.model ~= nil then -- 407
		self.model.position = Vec3((p.ox + gateDoorOffset) / 100, 0, 0) -- 410
	end -- 410
	self:configureEnvironment() -- 413
	if not self.active then -- 413
		Director:pushCamera(self.camera) -- 415
		self.active = true -- 416
	end -- 416
	self.root.visible = true -- 418
	local richCue = { -- 421
		tower = { -- 422
			active = cue.tower.active, -- 423
			seqElapsed = cue.tower.seqElapsed, -- 424
			doorOpenFrac = self.entities:getTowerDoorOpenFrac(), -- 425
			knockFlash = cue.tower.knockFlash -- 426
		}, -- 426
		gate = cue.gate, -- 428
		outside = { -- 429
			clothMemoryT = cue.outside.clothMemoryT, -- 430
			latchOpenT = self.entities:getLatchLiftFrac() -- 431
		} -- 431
	} -- 431
	self.cam3d:update( -- 435
		p, -- 435
		cam, -- 435
		safeDt, -- 435
		w, -- 435
		h, -- 435
		vp, -- 435
		richCue -- 435
	) -- 435
	cam.projection = self -- 436
	if p.room.key == "village" or isWorld then -- 436
		p.bottleMapper = self.villageBottlePoint -- 437
	end -- 437
	local eye = self.cam3d:getEye() -- 439
	if isWorld then -- 439
		self:syncWorldChunks(eye.x) -- 441
	end -- 441
	self:ensureSurfaces() -- 444
	local glow = self:ensureFallbackDraw(self.glow) -- 445
	self.glow = glow -- 446
	local groundFx = self:ensureFallbackDraw(self.groundFx) -- 447
	self.groundFx = groundFx -- 448
	local centerX = isWorld and math.floor(eye.x + 0.5) * 100 or (isCityGate and gateDoorOffset + 600 or (p.room.minX + p.room.maxX) / 2) -- 451
	glow.x = -centerX -- 454
	if self.effects ~= nil then -- 454
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 456
	end -- 456
	groundFx.x = -centerX -- 458
	groundFx.y = 0 -- 459
	if self.groundSurface ~= nil then -- 459
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 461
	end -- 461
	glow:clear() -- 464
	groundFx:clear() -- 465
	for key in pairs(self.shadows) do -- 468
		self.shadows[key].visible = false -- 469
	end -- 469
	local a = p.player -- 471
	if a.alive then -- 471
		local ground = actors:supportGroundY(p, a) -- 473
		self:placeShadow( -- 474
			"child", -- 474
			a.x, -- 474
			ground, -- 474
			a.depth, -- 474
			a.w * 0.56, -- 474
			10, -- 474
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 475
		) -- 475
	end -- 475
	if p.room.scavenger ~= nil and (not isWorld or math.abs(p.scavX / 100 - eye.x) < 22) then -- 475
		self:placeShadow( -- 478
			"scavenger", -- 478
			p.scavX, -- 478
			p.room.scavenger.y, -- 478
			p.scavDepth, -- 478
			17, -- 478
			10, -- 478
			0.85 -- 478
		) -- 478
	end -- 478
	local ____temp_9 = p.room.key == "forest" or isWorld -- 480
	if ____temp_9 then -- 480
		local ____opt_7 = p.room.story -- 480
		____temp_9 = (____opt_7 and ____opt_7.dog) ~= nil -- 480
	end -- 480
	if ____temp_9 and (not isWorld or math.abs(p.dogX / 100 - eye.x) < 22) then -- 480
		local dogGround = 0 -- 481
		for ____, st in ipairs(p.room.stairs) do -- 482
			if st.y0 == st.y1 and st.y0 > 0 and st.y0 <= 32 then -- 482
				local dOk = st.depth == nil or p.dogDepth >= st.depth.min - 18 and p.dogDepth <= st.depth.max + 18 -- 484
				if dOk and p.dogX >= st.x0 - 24 and p.dogX <= st.x1 + 24 then -- 484
					local rampL = p.dogX < st.x0 and math.max(0, (p.dogX - (st.x0 - 24)) / 24) or 1 -- 486
					local rampR = p.dogX > st.x1 and math.max(0, (st.x1 + 24 - p.dogX) / 24) or 1 -- 487
					local gy = st.y0 * math.min(rampL, rampR) -- 488
					if gy > dogGround then -- 488
						dogGround = gy -- 489
					end -- 489
				end -- 489
			end -- 489
		end -- 489
		self:placeShadow( -- 493
			"dog", -- 493
			p.dogX, -- 493
			dogGround, -- 493
			p.dogDepth, -- 493
			20, -- 493
			9, -- 493
			0.82 -- 493
		) -- 493
	end -- 493
	self:updateDynamicEnvironment(p, richCue) -- 496
	self.actor:update(p, safeDt, richCue) -- 497
	self.entities:update( -- 498
		p, -- 499
		safeDt, -- 500
		eye.x, -- 501
		eye.z, -- 502
		glow, -- 503
		groundFx, -- 504
		self.vfx3d, -- 505
		richCue, -- 506
		function(trauma) -- 507
			self.cam3d:addShake(trauma) -- 508
		end -- 507
	) -- 507
	self.vfx3d:update(p, safeDt, eye.x) -- 511
end -- 373
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 514
	if opacity == nil then -- 514
		opacity = 1 -- 514
	end -- 514
	local surface = self.shadows[key] -- 515
	if surface == nil then -- 515
		local content -- 517
		do -- 517
			local function ____catch() -- 517
				if content ~= nil then -- 517
					content:cleanup() -- 531
				end -- 531
				return true -- 532
			end -- 532
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 532
				content = DrawNode() -- 519
				content:drawCircle( -- 520
					Vec2(0, 0), -- 520
					50, -- 520
					Color(8, 10, 14, 138) -- 520
				) -- 520
				local created = Surface3D( -- 521
					content, -- 521
					Size(1, 1), -- 521
					Size(100, 100) -- 521
				) -- 521
				if created == nil then -- 521
					content:cleanup() -- 523
					return true -- 524
				end -- 524
				surface = created -- 526
				surface.angles = Vec3(90, 0, 0) -- 527
				self.root:addChild(surface) -- 528
				self.shadows[key] = surface -- 529
			end) -- 529
			if not ____try then -- 529
				____hasReturned, ____returnValue = ____catch() -- 529
			end -- 529
			if ____hasReturned then -- 529
				return ____returnValue -- 518
			end -- 518
		end -- 518
	end -- 518
	surface.visible = true -- 535
	surface.content.opacity = opacity -- 536
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 537
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 538
end -- 514
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 541
	if depth == nil then -- 541
		depth = 0 -- 541
	end -- 541
	return self.cam3d:worldToScreen(x, y, depth) -- 542
end -- 541
function Xiaoman3DScene.prototype.worldToScreenEx(self, x, y, depth) -- 545
	if depth == nil then -- 545
		depth = 0 -- 545
	end -- 545
	return self.cam3d:worldToScreenEx(x, y, depth) -- 546
end -- 545
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 549
	if depth == nil then -- 549
		local ____opt_12 = self.p -- 549
		depth = ____opt_12 and ____opt_12.player.depth or 0 -- 549
	end -- 549
	return self.cam3d:screenToWorld(x, y, depth) -- 550
end -- 549
function Xiaoman3DScene.prototype.getDebugState(self) -- 598
	local v3 = getView3D() -- 599
	local stats = v3.stats -- 600
	return { -- 601
		active = self.active, -- 602
		room = self.room, -- 603
		cameraShot = self.cam3d:getShotName(), -- 604
		actor = self.actor:getDebugState(self.p), -- 605
		entities = self.entities:getDebugState(), -- 606
		cameraPos = self.cam3d:getEye(), -- 607
		cameraTarget = self.cam3d:getTarget(), -- 608
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 609
		visibleModels = stats ~= nil and stats.visibleModels or 0, -- 610
		effectsReady = self.effects ~= nil, -- 611
		groundSurfaceReady = self.groundSurface ~= nil -- 612
	} -- 612
end -- 598
return ____exports -- 598