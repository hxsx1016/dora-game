-- [ts]: xiaoman3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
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
local ____platform = require("Script.watch.platform") -- 13
local isMobilePlatform = ____platform.isMobilePlatform -- 13
local ____xiaoman3d_actor = require("Script.watch.fe.scenes.xiaoman3d_actor") -- 17
local Xiaoman3DActor = ____xiaoman3d_actor.Xiaoman3DActor -- 17
local ____xiaoman3d_camera = require("Script.watch.fe.scenes.xiaoman3d_camera") -- 18
local Xiaoman3DCamera = ____xiaoman3d_camera.Xiaoman3DCamera -- 18
local ____xiaoman3d_entities = require("Script.watch.fe.scenes.xiaoman3d_entities") -- 19
local BASIN_DEPTH = ____xiaoman3d_entities.BASIN_DEPTH -- 19
local BASIN_BASE_HEIGHT = ____xiaoman3d_entities.BASIN_BASE_HEIGHT -- 19
local Xiaoman3DEntities = ____xiaoman3d_entities.Xiaoman3DEntities -- 19
local ____xiaoman3d_vfx = require("Script.watch.fe.scenes.xiaoman3d_vfx") -- 20
local Xiaoman3DVfx = ____xiaoman3d_vfx.Xiaoman3DVfx -- 20
local ROOM_MODELS = { -- 22
	city_night = "assets/xiaoman3d/gate.glb", -- 23
	gate = "assets/xiaoman3d/gate.glb", -- 24
	outside = "assets/xiaoman3d/outside.glb", -- 25
	village = "assets/xiaoman3d/village.glb", -- 26
	forest = "assets/xiaoman3d/forest.glb", -- 27
	tower = "assets/xiaoman3d/tower.glb" -- 28
} -- 28
local EMPTY_CUE = {tower = {active = false, seqElapsed = 0, doorOpenFrac = 0, knockFlash = 0}, gate = { -- 52
	active = false, -- 54
	morph = 0, -- 54
	effectiveMorph = 0, -- 54
	countTick = 0, -- 54
	reunionPixelReturn = 0 -- 54
}, outside = {clothMemoryT = 0, latchOpenT = 0}} -- 54
local function getView3D() -- 58
	return Director.entry -- 59
end -- 58
local function rayInterval(origin, slope, low, high) -- 62
	if math.abs(slope) < 0.000001 then -- 62
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 64
	end -- 64
	local first = (low - origin) / slope -- 66
	local last = (high - origin) / slope -- 67
	return { -- 68
		min = math.min(first, last), -- 68
		max = math.max(first, last) -- 68
	} -- 68
end -- 62
--- GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play.
____exports.Xiaoman3DScene = __TS__Class() -- 72
local Xiaoman3DScene = ____exports.Xiaoman3DScene -- 72
Xiaoman3DScene.name = "Xiaoman3DScene" -- 72
function Xiaoman3DScene.prototype.____constructor(self, host) -- 98
	self.root = Node3D() -- 73
	self.cam3d = __TS__New(Xiaoman3DCamera, "xiaoman-follow") -- 74
	self.room = "" -- 78
	self.active = false -- 79
	self.envConfigured = false -- 80
	self.surfacesReady = false -- 92
	self.shadows = {} -- 93
	self.time = 0 -- 96
	self.villageBottlePoint = function(____, sx, sy) -- 459
		local p = self.p -- 460
		local mid = self:screenToWorld(sx, sy, 0) -- 461
		local far = self:screenToWorld(sx, sy, 100) -- 462
		local dx = (far.x - mid.x) / 100 -- 463
		local dy = (far.y - mid.y) / 100 -- 464
		local depth = dy < -0.000001 and math.max( -- 465
			-200, -- 465
			math.min(200, -mid.y / dy) -- 465
		) or 200 -- 465
		local height = 0 -- 466
		local hitBasin = false -- 467
		local brickX = p.room.brickX -- 468
		if brickX ~= nil then -- 468
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 470
			local ys = rayInterval(mid.y, dy, 0, 2) -- 471
			local near = math.max(-90, xs.min, ys.min) -- 472
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 472
				depth = near -- 474
				height = math.max( -- 475
					0, -- 475
					math.min(2, mid.y + dy * depth) -- 475
				) -- 475
			end -- 475
		end -- 475
		local bx = p.room.basinX -- 478
		if bx ~= nil then -- 478
			local ox = mid.x - bx -- 480
			local a = dx * dx + 1 -- 481
			local b = ox * dx - BASIN_DEPTH -- 482
			local function intersectBasin(radius, bottom, top) -- 483
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 484
				if disc < 0 then -- 484
					return -- 485
				end -- 485
				local span = math.sqrt(disc) -- 486
				local ys = rayInterval(mid.y, dy, bottom, top) -- 487
				local near = math.max((-b - span) / a, ys.min) -- 488
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 488
					depth = near -- 490
					height = math.max( -- 491
						bottom, -- 491
						math.min(top, mid.y + dy * depth) -- 491
					) -- 491
					hitBasin = true -- 492
				end -- 492
			end -- 483
			intersectBasin(19, 0, 10) -- 495
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 496
		end -- 496
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 498
	end -- 459
	self.host = host -- 99
	self.camera = self.cam3d.camera -- 100
	Director.entry:addChild(self.root) -- 101
	self.root.visible = false -- 102
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 104
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 105
	self.vfx3d = __TS__New(Xiaoman3DVfx, self.root) -- 106
	host:onCleanup(function() -- 108
		self:hide() -- 109
		self.root:removeFromParent() -- 110
	end) -- 108
end -- 98
function Xiaoman3DScene.prototype.ensureSurfaces(self) -- 115
	if self.surfacesReady then -- 115
		return -- 117
	end -- 117
	self.surfacesReady = true -- 119
	local mobile = isMobilePlatform() -- 120
	local texScale = mobile and 0.5 or 1 -- 121
	local content -- 123
	do -- 123
		local function ____catch() -- 123
			if content ~= nil then -- 123
				content:cleanup() -- 146
			end -- 146
			self.glow = nil -- 147
			self.effects = nil -- 148
		end -- 148
		local ____try = pcall(function() -- 148
			content = Node() -- 125
			content.scaleX = texScale -- 126
			content.scaleY = texScale -- 127
			local glow = DrawNode() -- 128
			content:addChild(glow) -- 129
			local effects = Surface3D( -- 130
				content, -- 131
				Size(20, 5), -- 132
				Size( -- 133
					math.floor(2000 * texScale + 0.5), -- 133
					math.floor(500 * texScale + 0.5) -- 133
				) -- 133
			) -- 133
			if effects ~= nil then -- 133
				effects.scaleX = -1 -- 136
				self.glow = glow -- 137
				self.effects = effects -- 138
				self.root:addChild(effects) -- 139
			else -- 139
				content:cleanup() -- 141
				self.glow = nil -- 142
				self.effects = nil -- 143
			end -- 143
		end) -- 143
		if not ____try then -- 143
			____catch() -- 143
		end -- 143
	end -- 143
	local gContent -- 151
	do -- 151
		local function ____catch() -- 151
			if gContent ~= nil then -- 151
				gContent:cleanup() -- 175
			end -- 175
			self.groundFx = nil -- 176
			self.groundSurface = nil -- 177
		end -- 177
		local ____try = pcall(function() -- 177
			gContent = Node() -- 153
			gContent.scaleX = texScale -- 154
			gContent.scaleY = texScale -- 155
			local groundFx = DrawNode() -- 156
			gContent:addChild(groundFx) -- 157
			local gSurf = Surface3D( -- 158
				gContent, -- 159
				Size(20, 4), -- 160
				Size( -- 161
					math.floor(2000 * texScale + 0.5), -- 161
					math.floor(400 * texScale + 0.5) -- 161
				) -- 161
			) -- 161
			if gSurf ~= nil then -- 161
				gSurf.angles = Vec3(90, 0, 0) -- 164
				gSurf.scaleX = -1 -- 165
				self.groundFx = groundFx -- 166
				self.groundSurface = gSurf -- 167
				self.root:addChild(gSurf) -- 168
			else -- 168
				gContent:cleanup() -- 170
				self.groundFx = nil -- 171
				self.groundSurface = nil -- 172
			end -- 172
		end) -- 172
		if not ____try then -- 172
			____catch() -- 172
		end -- 172
	end -- 172
end -- 115
function Xiaoman3DScene.prototype.ensureFallbackDraw(self, existing) -- 182
	if existing ~= nil then -- 182
		return existing -- 184
	end -- 184
	local dummy = DrawNode() -- 186
	dummy.visible = false -- 187
	self.host:addChild(dummy) -- 188
	return dummy -- 189
end -- 182
function Xiaoman3DScene.prototype.supports(self, p, visualMode, view, gateReunionReturn) -- 198
	if gateReunionReturn == nil then -- 198
		gateReunionReturn = 0 -- 198
	end -- 198
	if p.room.key == "gate" or p.room.key == "city_night" then -- 198
		if view ~= nil and view.dataSource == "rehearsal" then -- 198
			return false -- 201
		end -- 201
		if p.phase == "gate-count" or p.phase == "gate-wait" then -- 201
			return gateReunionReturn < 0.96 -- 204
		end -- 204
		if p.phase == "gate-walk" then -- 204
			return (view ~= nil and view.storyRoute or p.storyRoute) ~= "soldier" -- 207
		end -- 207
		if p.phase == "gate-hand" then -- 207
			return gateReunionReturn < 0.96 -- 210
		end -- 210
		return false -- 212
	end -- 212
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 214
end -- 198
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 217
	if self.envConfigured then -- 217
		return -- 219
	end -- 219
	local v3 = getView3D() -- 221
	if v3.setEnvironmentMap ~= nil then -- 221
		v3:setEnvironmentMap("") -- 223
	end -- 223
	if v3.setEnvironmentIntensity ~= nil then -- 223
		v3:setEnvironmentIntensity(0.38, 0.26, 1.08) -- 226
	end -- 226
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 228
	self.envConfigured = true -- 229
end -- 217
function Xiaoman3DScene.prototype.updateDynamicEnvironment(self, p, cue) -- 233
	local v3 = getView3D() -- 234
	if v3.setEnvironmentIntensity == nil then -- 234
		return -- 236
	end -- 236
	local key = p.room.key -- 238
	local diff = 0.34 -- 239
	local spec = 0.24 -- 240
	local exp = 0.96 -- 241
	if key == "gate" or key == "city_night" then -- 241
		local m = math.max( -- 244
			0, -- 244
			math.min(1, cue.gate.effectiveMorph) -- 244
		) -- 244
		local silent = cue.gate.behindGateSilent == true -- 245
		local imp = math.max( -- 246
			0, -- 246
			math.min(1, cue.gate.behindGateImpulse or 0) -- 246
		) -- 246
		diff = 0.38 - 0.08 * m -- 247
		spec = 0.26 - 0.04 * m -- 248
		exp = 1.05 - (silent and 0.16 or 0.11) * m + imp * 0.06 -- 249
	elseif key == "outside" then -- 249
		local memW = math.sin(math.max( -- 251
			0, -- 251
			math.min(1, cue.outside.clothMemoryT) -- 251
		) * math.pi) -- 251
		diff = 0.3 + memW * 0.08 -- 252
		spec = 0.22 + memW * 0.05 -- 253
		exp = 0.92 + memW * 0.12 -- 254
	elseif key == "village" then -- 254
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 256
		diff = underTable and 0.24 or 0.28 -- 257
		spec = 0.2 -- 258
		exp = underTable and 0.82 or 0.86 -- 259
	elseif key == "forest" then -- 259
		local dawn = math.max( -- 261
			0, -- 261
			math.min(1, (p.player.x - (p.ox + 1140)) / 310) -- 261
		) -- 261
		diff = 0.29 + dawn * 0.07 -- 262
		spec = 0.21 + dawn * 0.05 -- 263
		exp = 0.89 + dawn * 0.1 -- 264
	elseif key == "tower" then -- 264
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 266
		local warm = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or math.max( -- 267
			0, -- 268
			math.min(1, (p.player.x - (p.ox + 455)) / 105) -- 268
		)) or 0 -- 268
		diff = 0.33 + warm * 0.07 -- 270
		spec = 0.24 + warm * 0.05 -- 271
		exp = 0.94 + warm * 0.14 -- 272
	end -- 272
	v3:setEnvironmentIntensity(diff, spec, exp) -- 274
end -- 233
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 277
	if not self.envConfigured then -- 277
		return -- 279
	end -- 279
	local v3 = getView3D() -- 281
	if v3.setEnvironmentIntensity ~= nil then -- 281
		v3:setEnvironmentIntensity(1, 1, 1) -- 283
	end -- 283
	self.envConfigured = false -- 285
end -- 277
function Xiaoman3DScene.prototype.hide(self) -- 288
	if self.p ~= nil then -- 288
		self.p.bottleMapper = nil -- 289
	end -- 289
	self.root.visible = false -- 290
	self.actor:hide() -- 291
	self.entities:hide() -- 292
	self.vfx3d:hideAll() -- 293
	self.cam3d:reset() -- 294
	self:restoreEnvironment() -- 295
	if self.active then -- 295
		Director:removeCamera(self.camera) -- 297
		self.active = false -- 298
	end -- 298
end -- 288
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, _overlay, cue) -- 302
	if cue == nil then -- 302
		cue = EMPTY_CUE -- 311
	end -- 311
	self.p = p -- 313
	local safeDt = p.paused and 0 or dt -- 314
	self.time = self.time + safeDt -- 315
	if self.room ~= p.room.key then -- 315
		if self.model ~= nil then -- 315
			self.root:removeChild(self.model) -- 319
			self.model = nil -- 320
		end -- 320
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 322
		if loaded.parent ~= nil then -- 322
			loaded:removeFromParent(false) -- 324
		end -- 324
		self.model = loaded -- 326
		self.root:addChild(loaded) -- 327
		self.room = p.room.key -- 328
	end -- 328
	self:ensureSurfaces() -- 331
	local glow = self:ensureFallbackDraw(self.glow) -- 332
	self.glow = glow -- 333
	local groundFx = self:ensureFallbackDraw(self.groundFx) -- 334
	self.groundFx = groundFx -- 335
	local ____temp_6 = p.room.key == "city_night" -- 337
	if ____temp_6 then -- 337
		local ____opt_4 = p.room.story -- 337
		____temp_6 = (____opt_4 and ____opt_4.gate) ~= nil -- 337
	end -- 337
	local isCityGate = ____temp_6 -- 337
	local gateDoorOffset = isCityGate and p.room.story.gate.doorX - 860 or 0 -- 338
	local centerX = isCityGate and gateDoorOffset + 600 or (p.room.minX + p.room.maxX) / 2 -- 339
	glow.x = -centerX -- 340
	if self.effects ~= nil then -- 340
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 342
	end -- 342
	groundFx.x = -centerX -- 344
	groundFx.y = 0 -- 345
	if self.groundSurface ~= nil then -- 345
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 347
	end -- 347
	if self.model ~= nil then -- 347
		self.model.position = Vec3((p.ox + gateDoorOffset) / 100, 0, 0) -- 351
	end -- 351
	self:configureEnvironment() -- 354
	if not self.active then -- 354
		Director:pushCamera(self.camera) -- 356
		self.active = true -- 357
	end -- 357
	self.root.visible = true -- 359
	local richCue = { -- 362
		tower = { -- 363
			active = cue.tower.active, -- 364
			seqElapsed = cue.tower.seqElapsed, -- 365
			doorOpenFrac = self.entities:getTowerDoorOpenFrac(), -- 366
			knockFlash = cue.tower.knockFlash -- 367
		}, -- 367
		gate = cue.gate, -- 369
		outside = { -- 370
			clothMemoryT = cue.outside.clothMemoryT, -- 371
			latchOpenT = self.entities:getLatchLiftFrac() -- 372
		} -- 372
	} -- 372
	self.cam3d:update( -- 376
		p, -- 376
		cam, -- 376
		safeDt, -- 376
		w, -- 376
		h, -- 376
		vp, -- 376
		richCue -- 376
	) -- 376
	cam.projection = self -- 377
	if p.room.key == "village" then -- 377
		p.bottleMapper = self.villageBottlePoint -- 378
	end -- 378
	glow:clear() -- 380
	groundFx:clear() -- 381
	for key in pairs(self.shadows) do -- 384
		self.shadows[key].visible = false -- 385
	end -- 385
	local a = p.player -- 387
	if a.alive then -- 387
		local ground = actors:supportGroundY(p, a) -- 389
		self:placeShadow( -- 390
			"child", -- 390
			a.x, -- 390
			ground, -- 390
			a.depth, -- 390
			a.w * 0.56, -- 390
			10, -- 390
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 391
		) -- 391
	end -- 391
	if p.room.scavenger ~= nil then -- 391
		self:placeShadow( -- 394
			"scavenger", -- 394
			p.scavX, -- 394
			p.room.scavenger.y, -- 394
			p.scavDepth, -- 394
			17, -- 394
			10, -- 394
			0.85 -- 394
		) -- 394
	end -- 394
	if p.room.key == "forest" then -- 394
		self:placeShadow( -- 397
			"dog", -- 397
			p.dogX, -- 397
			0, -- 397
			p.dogDepth, -- 397
			20, -- 397
			9, -- 397
			0.82 -- 397
		) -- 397
	end -- 397
	self:updateDynamicEnvironment(p, richCue) -- 400
	local eye = self.cam3d:getEye() -- 401
	self.actor:update(p, safeDt, richCue) -- 402
	self.entities:update( -- 403
		p, -- 404
		safeDt, -- 405
		eye.x, -- 406
		eye.z, -- 407
		glow, -- 408
		groundFx, -- 409
		self.vfx3d, -- 410
		richCue, -- 411
		function(trauma) -- 412
			self.cam3d:addShake(trauma) -- 413
		end -- 412
	) -- 412
	self.vfx3d:update(p, safeDt, eye.x) -- 416
end -- 302
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 419
	if opacity == nil then -- 419
		opacity = 1 -- 419
	end -- 419
	local surface = self.shadows[key] -- 420
	if surface == nil then -- 420
		local content -- 422
		do -- 422
			local function ____catch() -- 422
				if content ~= nil then -- 422
					content:cleanup() -- 436
				end -- 436
				return true -- 437
			end -- 437
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 437
				content = DrawNode() -- 424
				content:drawCircle( -- 425
					Vec2(0, 0), -- 425
					50, -- 425
					Color(8, 10, 14, 138) -- 425
				) -- 425
				local created = Surface3D( -- 426
					content, -- 426
					Size(1, 1), -- 426
					Size(100, 100) -- 426
				) -- 426
				if created == nil then -- 426
					content:cleanup() -- 428
					return true -- 429
				end -- 429
				surface = created -- 431
				surface.angles = Vec3(90, 0, 0) -- 432
				self.root:addChild(surface) -- 433
				self.shadows[key] = surface -- 434
			end) -- 434
			if not ____try then -- 434
				____hasReturned, ____returnValue = ____catch() -- 434
			end -- 434
			if ____hasReturned then -- 434
				return ____returnValue -- 423
			end -- 423
		end -- 423
	end -- 423
	surface.visible = true -- 440
	surface.content.opacity = opacity -- 441
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 442
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 443
end -- 419
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 446
	if depth == nil then -- 446
		depth = 0 -- 446
	end -- 446
	return self.cam3d:worldToScreen(x, y, depth) -- 447
end -- 446
function Xiaoman3DScene.prototype.worldToScreenEx(self, x, y, depth) -- 450
	if depth == nil then -- 450
		depth = 0 -- 450
	end -- 450
	return self.cam3d:worldToScreenEx(x, y, depth) -- 451
end -- 450
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 454
	if depth == nil then -- 454
		local ____opt_9 = self.p -- 454
		depth = ____opt_9 and ____opt_9.player.depth or 0 -- 454
	end -- 454
	return self.cam3d:screenToWorld(x, y, depth) -- 455
end -- 454
function Xiaoman3DScene.prototype.getDebugState(self) -- 501
	local v3 = getView3D() -- 502
	local stats = v3.stats -- 503
	return { -- 504
		active = self.active, -- 505
		room = self.room, -- 506
		cameraShot = self.cam3d:getShotName(), -- 507
		actor = self.actor:getDebugState(self.p), -- 508
		entities = self.entities:getDebugState(), -- 509
		cameraPos = self.cam3d:getEye(), -- 510
		cameraTarget = self.cam3d:getTarget(), -- 511
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 512
		visibleModels = stats ~= nil and stats.visibleModels or 0, -- 513
		effectsReady = self.effects ~= nil, -- 514
		groundSurfaceReady = self.groundSurface ~= nil -- 515
	} -- 515
end -- 501
return ____exports -- 501