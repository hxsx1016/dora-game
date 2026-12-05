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
local EMPTY_CUE = {tower = {active = false, seqElapsed = 0, doorOpenFrac = 0, knockFlash = 0}, gate = { -- 50
	active = false, -- 52
	morph = 0, -- 52
	effectiveMorph = 0, -- 52
	countTick = 0, -- 52
	reunionPixelReturn = 0 -- 52
}, outside = {clothMemoryT = 0, latchOpenT = 0}} -- 53
local function getView3D() -- 56
	return Director.entry -- 57
end -- 56
local function rayInterval(origin, slope, low, high) -- 60
	if math.abs(slope) < 0.000001 then -- 61
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 62
	end -- 62
	local first = (low - origin) / slope -- 64
	local last = (high - origin) / slope -- 65
	return { -- 66
		min = math.min(first, last), -- 66
		max = math.max(first, last) -- 66
	} -- 66
end -- 60
--- GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play.
____exports.Xiaoman3DScene = __TS__Class() -- 70
local Xiaoman3DScene = ____exports.Xiaoman3DScene -- 70
Xiaoman3DScene.name = "Xiaoman3DScene" -- 70
function Xiaoman3DScene.prototype.____constructor(self, host) -- 95
	self.root = Node3D() -- 71
	self.cam3d = __TS__New(Xiaoman3DCamera, "xiaoman-follow") -- 72
	self.room = "" -- 76
	self.active = false -- 77
	self.envConfigured = false -- 78
	self.glow = DrawNode() -- 85
	self.groundFx = DrawNode() -- 87
	self.surfacesReady = false -- 89
	self.shadows = {} -- 90
	self.time = 0 -- 93
	self.villageBottlePoint = function(____, sx, sy) -- 417
		local p = self.p -- 418
		local mid = self:screenToWorld(sx, sy, 0) -- 419
		local far = self:screenToWorld(sx, sy, 100) -- 420
		local dx = (far.x - mid.x) / 100 -- 421
		local dy = (far.y - mid.y) / 100 -- 422
		local depth = dy < -0.000001 and math.max( -- 423
			-200, -- 423
			math.min(200, -mid.y / dy) -- 423
		) or 200 -- 423
		local height = 0 -- 424
		local hitBasin = false -- 425
		local brickX = p.room.brickX -- 426
		if brickX ~= nil then -- 427
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 428
			local ys = rayInterval(mid.y, dy, 0, 2) -- 429
			local near = math.max(-90, xs.min, ys.min) -- 430
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 431
				depth = near -- 432
				height = math.max( -- 433
					0, -- 433
					math.min(2, mid.y + dy * depth) -- 433
				) -- 433
			end -- 433
		end -- 433
		local bx = p.room.basinX -- 436
		if bx ~= nil then -- 437
			local ox = mid.x - bx -- 438
			local a = dx * dx + 1 -- 439
			local b = ox * dx - BASIN_DEPTH -- 440
			local function intersectBasin(radius, bottom, top) -- 441
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 442
				if disc < 0 then -- 443
					return -- 443
				end -- 443
				local span = math.sqrt(disc) -- 444
				local ys = rayInterval(mid.y, dy, bottom, top) -- 445
				local near = math.max((-b - span) / a, ys.min) -- 446
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 447
					depth = near -- 448
					height = math.max( -- 449
						bottom, -- 449
						math.min(top, mid.y + dy * depth) -- 449
					) -- 449
					hitBasin = true -- 450
				end -- 450
			end -- 441
			intersectBasin(19, 0, 10) -- 453
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 454
		end -- 454
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 456
	end -- 417
	self.camera = self.cam3d.camera -- 96
	Director.entry:addChild(self.root) -- 97
	self.root.visible = false -- 98
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 100
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 101
	self.vfx3d = __TS__New(Xiaoman3DVfx, self.root) -- 102
	host:onCleanup(function() -- 104
		self:hide() -- 105
		self.root:removeFromParent() -- 106
	end) -- 104
end -- 95
function Xiaoman3DScene.prototype.ensureSurfaces(self) -- 111
	if self.surfacesReady then -- 112
		return -- 113
	end -- 113
	self.surfacesReady = true -- 115
	local mobile = isMobilePlatform() -- 116
	local texScale = mobile and 0.5 or 1 -- 117
	do -- 117
		local function ____catch() -- 117
			self.effects = nil -- 135
		end -- 135
		local ____try = pcall(function() -- 135
			local content = Node() -- 120
			content.scaleX = texScale -- 121
			content.scaleY = texScale -- 122
			content:addChild(self.glow) -- 123
			local effects = Surface3D( -- 124
				content, -- 125
				Size(20, 5), -- 126
				Size( -- 127
					math.floor(2000 * texScale + 0.5), -- 127
					math.floor(500 * texScale + 0.5) -- 127
				) -- 127
			) -- 127
			if effects ~= nil then -- 129
				effects.scaleX = -1 -- 130
				self.effects = effects -- 131
				self.root:addChild(effects) -- 132
			end -- 132
		end) -- 132
		if not ____try then -- 132
			____catch() -- 132
		end -- 132
	end -- 132
	do -- 132
		local function ____catch() -- 132
			self.groundSurface = nil -- 155
		end -- 155
		local ____try = pcall(function() -- 155
			local gContent = Node() -- 139
			gContent.scaleX = texScale -- 140
			gContent.scaleY = texScale -- 141
			gContent:addChild(self.groundFx) -- 142
			local gSurf = Surface3D( -- 143
				gContent, -- 144
				Size(20, 4), -- 145
				Size( -- 146
					math.floor(2000 * texScale + 0.5), -- 146
					math.floor(400 * texScale + 0.5) -- 146
				) -- 146
			) -- 146
			if gSurf ~= nil then -- 148
				gSurf.angles = Vec3(90, 0, 0) -- 149
				gSurf.scaleX = -1 -- 150
				self.groundSurface = gSurf -- 151
				self.root:addChild(gSurf) -- 152
			end -- 152
		end) -- 152
		if not ____try then -- 152
			____catch() -- 152
		end -- 152
	end -- 152
end -- 111
function Xiaoman3DScene.prototype.supports(self, p, visualMode, view, gateReunionReturn) -- 165
	if gateReunionReturn == nil then -- 165
		gateReunionReturn = 0 -- 165
	end -- 165
	if p.room.key == "gate" or p.room.key == "city_night" then -- 166
		if view ~= nil and view.dataSource == "rehearsal" then -- 167
			return false -- 168
		end -- 168
		if p.phase == "gate-count" or p.phase == "gate-wait" then -- 170
			return gateReunionReturn < 0.96 -- 171
		end -- 171
		if p.phase == "gate-walk" then -- 173
			return (view ~= nil and view.storyRoute or p.storyRoute) ~= "soldier" -- 174
		end -- 174
		if p.phase == "gate-hand" then -- 176
			return gateReunionReturn < 0.96 -- 177
		end -- 177
		return false -- 179
	end -- 179
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 181
end -- 165
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 184
	if self.envConfigured then -- 185
		return -- 186
	end -- 186
	local v3 = getView3D() -- 188
	if v3.setEnvironmentMap ~= nil then -- 189
		v3:setEnvironmentMap("") -- 190
	end -- 190
	if v3.setEnvironmentIntensity ~= nil then -- 192
		v3:setEnvironmentIntensity(0.38, 0.26, 1.08) -- 193
	end -- 193
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 195
	self.envConfigured = true -- 196
end -- 184
function Xiaoman3DScene.prototype.updateDynamicEnvironment(self, p, cue) -- 200
	local v3 = getView3D() -- 201
	if v3.setEnvironmentIntensity == nil then -- 202
		return -- 203
	end -- 203
	local key = p.room.key -- 205
	local diff = 0.34 -- 206
	local spec = 0.24 -- 207
	local exp = 0.96 -- 208
	if key == "gate" or key == "city_night" then -- 210
		local m = math.max( -- 211
			0, -- 211
			math.min(1, cue.gate.effectiveMorph) -- 211
		) -- 211
		local silent = cue.gate.behindGateSilent == true -- 212
		local imp = math.max( -- 213
			0, -- 213
			math.min(1, cue.gate.behindGateImpulse or 0) -- 213
		) -- 213
		diff = 0.38 - 0.08 * m -- 214
		spec = 0.26 - 0.04 * m -- 215
		exp = 1.05 - (silent and 0.16 or 0.11) * m + imp * 0.06 -- 216
	elseif key == "outside" then -- 217
		local memW = math.sin(math.max( -- 218
			0, -- 218
			math.min(1, cue.outside.clothMemoryT) -- 218
		) * math.pi) -- 218
		diff = 0.3 + memW * 0.08 -- 219
		spec = 0.22 + memW * 0.05 -- 220
		exp = 0.92 + memW * 0.12 -- 221
	elseif key == "village" then -- 222
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 223
		diff = underTable and 0.24 or 0.28 -- 224
		spec = 0.2 -- 225
		exp = underTable and 0.82 or 0.86 -- 226
	elseif key == "forest" then -- 227
		local dawn = math.max( -- 228
			0, -- 228
			math.min(1, (p.player.x - (p.ox + 1140)) / 310) -- 228
		) -- 228
		diff = 0.29 + dawn * 0.07 -- 229
		spec = 0.21 + dawn * 0.05 -- 230
		exp = 0.89 + dawn * 0.1 -- 231
	elseif key == "tower" then -- 232
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 233
		local warm = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or math.max( -- 234
			0, -- 235
			math.min(1, (p.player.x - (p.ox + 455)) / 105) -- 235
		)) or 0 -- 236
		diff = 0.33 + warm * 0.07 -- 237
		spec = 0.24 + warm * 0.05 -- 238
		exp = 0.94 + warm * 0.14 -- 239
	end -- 239
	v3:setEnvironmentIntensity(diff, spec, exp) -- 241
end -- 200
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 244
	if not self.envConfigured then -- 245
		return -- 246
	end -- 246
	local v3 = getView3D() -- 248
	if v3.setEnvironmentIntensity ~= nil then -- 249
		v3:setEnvironmentIntensity(1, 1, 1) -- 250
	end -- 250
	self.envConfigured = false -- 252
end -- 244
function Xiaoman3DScene.prototype.hide(self) -- 255
	if self.p ~= nil then -- 256
		self.p.bottleMapper = nil -- 256
	end -- 256
	self.root.visible = false -- 257
	self.actor:hide() -- 258
	self.entities:hide() -- 259
	self.vfx3d:hideAll() -- 260
	self.cam3d:reset() -- 261
	self:restoreEnvironment() -- 262
	if self.active then -- 263
		Director:removeCamera(self.camera) -- 264
		self.active = false -- 265
	end -- 265
end -- 255
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, _overlay, cue) -- 269
	if cue == nil then -- 278
		cue = EMPTY_CUE -- 278
	end -- 278
	self.p = p -- 280
	local safeDt = p.paused and 0 or dt -- 281
	self.time = self.time + safeDt -- 282
	if self.room ~= p.room.key then -- 284
		if self.model ~= nil then -- 285
			self.root:removeChild(self.model) -- 286
			self.model = nil -- 287
		end -- 287
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 289
		if loaded.parent ~= nil then -- 290
			loaded:removeFromParent(false) -- 291
		end -- 291
		self.model = loaded -- 293
		self.root:addChild(loaded) -- 294
		self.room = p.room.key -- 295
	end -- 295
	self:ensureSurfaces() -- 298
	local ____temp_2 = p.room.key == "city_night" -- 300
	if ____temp_2 then -- 300
		local ____opt_0 = p.room.story -- 300
		____temp_2 = (____opt_0 and ____opt_0.gate) ~= nil -- 300
	end -- 300
	local isCityGate = ____temp_2 -- 300
	local gateDoorOffset = isCityGate and p.room.story.gate.doorX - 860 or 0 -- 301
	local centerX = isCityGate and gateDoorOffset + 600 or (p.room.minX + p.room.maxX) / 2 -- 302
	self.glow.x = -centerX -- 303
	if self.effects ~= nil then -- 304
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 305
	end -- 305
	self.groundFx.x = -centerX -- 307
	self.groundFx.y = 0 -- 308
	if self.groundSurface ~= nil then -- 309
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 310
	end -- 310
	if self.model ~= nil then -- 313
		self.model.position = Vec3((p.ox + gateDoorOffset) / 100, 0, 0) -- 314
	end -- 314
	self:configureEnvironment() -- 317
	if not self.active then -- 318
		Director:pushCamera(self.camera) -- 319
		self.active = true -- 320
	end -- 320
	self.root.visible = true -- 322
	local richCue = { -- 325
		tower = { -- 326
			active = cue.tower.active, -- 327
			seqElapsed = cue.tower.seqElapsed, -- 328
			doorOpenFrac = self.entities:getTowerDoorOpenFrac(), -- 329
			knockFlash = cue.tower.knockFlash -- 330
		}, -- 330
		gate = cue.gate, -- 332
		outside = { -- 333
			clothMemoryT = cue.outside.clothMemoryT, -- 334
			latchOpenT = self.entities:getLatchLiftFrac() -- 335
		} -- 335
	} -- 335
	self.cam3d:update( -- 339
		p, -- 339
		cam, -- 339
		safeDt, -- 339
		w, -- 339
		h, -- 339
		vp, -- 339
		richCue -- 339
	) -- 339
	cam.projection = self -- 340
	if p.room.key == "village" then -- 341
		p.bottleMapper = self.villageBottlePoint -- 341
	end -- 341
	self.glow:clear() -- 343
	self.groundFx:clear() -- 344
	for key in pairs(self.shadows) do -- 347
		self.shadows[key].visible = false -- 348
	end -- 348
	local a = p.player -- 350
	if a.alive then -- 351
		local ground = actors:supportGroundY(p, a) -- 352
		self:placeShadow( -- 353
			"child", -- 353
			a.x, -- 353
			ground, -- 353
			a.depth, -- 353
			a.w * 0.56, -- 353
			10, -- 353
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 354
		) -- 354
	end -- 354
	if p.room.scavenger ~= nil then -- 356
		self:placeShadow( -- 357
			"scavenger", -- 357
			p.scavX, -- 357
			p.room.scavenger.y, -- 357
			p.scavDepth, -- 357
			17, -- 357
			10, -- 357
			0.85 -- 357
		) -- 357
	end -- 357
	if p.room.key == "forest" then -- 359
		self:placeShadow( -- 360
			"dog", -- 360
			p.dogX, -- 360
			0, -- 360
			p.dogDepth, -- 360
			20, -- 360
			9, -- 360
			0.82 -- 360
		) -- 360
	end -- 360
	self:updateDynamicEnvironment(p, richCue) -- 363
	local eye = self.cam3d:getEye() -- 364
	self.actor:update(p, safeDt, richCue) -- 365
	self.entities:update( -- 366
		p, -- 367
		safeDt, -- 368
		eye.x, -- 369
		eye.z, -- 370
		self.glow, -- 371
		self.groundFx, -- 372
		self.vfx3d, -- 373
		richCue, -- 374
		function(trauma) -- 375
			self.cam3d:addShake(trauma) -- 376
		end -- 375
	) -- 375
	self.vfx3d:update(p, safeDt, eye.x) -- 379
end -- 269
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 382
	if opacity == nil then -- 382
		opacity = 1 -- 382
	end -- 382
	local surface = self.shadows[key] -- 383
	if surface == nil then -- 384
		do -- 384
			local function ____catch() -- 384
				return true -- 395
			end -- 395
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 395
				local content = DrawNode() -- 386
				content:drawCircle( -- 387
					Vec2(0, 0), -- 387
					50, -- 387
					Color(8, 10, 14, 138) -- 387
				) -- 387
				local created = Surface3D( -- 388
					content, -- 388
					Size(1, 1), -- 388
					Size(100, 100) -- 388
				) -- 388
				if created == nil then -- 389
					return true -- 389
				end -- 389
				surface = created -- 390
				surface.angles = Vec3(90, 0, 0) -- 391
				self.root:addChild(surface) -- 392
				self.shadows[key] = surface -- 393
			end) -- 393
			if not ____try then -- 393
				____hasReturned, ____returnValue = ____catch() -- 393
			end -- 393
			if ____hasReturned then -- 393
				return ____returnValue -- 385
			end -- 385
		end -- 385
	end -- 385
	surface.visible = true -- 398
	surface.content.opacity = opacity -- 399
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 400
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 401
end -- 382
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 404
	if depth == nil then -- 404
		depth = 0 -- 404
	end -- 404
	return self.cam3d:worldToScreen(x, y, depth) -- 405
end -- 404
function Xiaoman3DScene.prototype.worldToScreenEx(self, x, y, depth) -- 408
	if depth == nil then -- 408
		depth = 0 -- 408
	end -- 408
	return self.cam3d:worldToScreenEx(x, y, depth) -- 409
end -- 408
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 412
	if depth == nil then -- 412
		local ____opt_3 = self.p -- 412
		depth = ____opt_3 and ____opt_3.player.depth or 0 -- 412
	end -- 412
	return self.cam3d:screenToWorld(x, y, depth) -- 413
end -- 412
function Xiaoman3DScene.prototype.getDebugState(self) -- 459
	local v3 = getView3D() -- 460
	local stats = v3.stats -- 461
	return { -- 462
		active = self.active, -- 463
		room = self.room, -- 464
		cameraShot = self.cam3d:getShotName(), -- 465
		actor = self.actor:getDebugState(self.p), -- 466
		entities = self.entities:getDebugState(), -- 467
		cameraPos = self.cam3d:getEye(), -- 468
		cameraTarget = self.cam3d:getTarget(), -- 469
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 470
		visibleModels = stats ~= nil and stats.visibleModels or 0 -- 471
	} -- 471
end -- 459
return ____exports -- 459
