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
	gate = "assets/xiaoman3d/gate.glb", -- 23
	outside = "assets/xiaoman3d/outside.glb", -- 24
	village = "assets/xiaoman3d/village.glb", -- 25
	forest = "assets/xiaoman3d/forest.glb", -- 26
	tower = "assets/xiaoman3d/tower.glb" -- 27
} -- 27
local EMPTY_CUE = {tower = {active = false, seqElapsed = 0, doorOpenFrac = 0, knockFlash = 0}, gate = { -- 49
	active = false, -- 51
	morph = 0, -- 51
	effectiveMorph = 0, -- 51
	countTick = 0, -- 51
	reunionPixelReturn = 0 -- 51
}, outside = {clothMemoryT = 0, latchOpenT = 0}} -- 51
local function getView3D() -- 55
	return Director.entry -- 56
end -- 55
local function rayInterval(origin, slope, low, high) -- 59
	if math.abs(slope) < 0.000001 then -- 59
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 61
	end -- 61
	local first = (low - origin) / slope -- 63
	local last = (high - origin) / slope -- 64
	return { -- 65
		min = math.min(first, last), -- 65
		max = math.max(first, last) -- 65
	} -- 65
end -- 59
--- GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play.
____exports.Xiaoman3DScene = __TS__Class() -- 69
local Xiaoman3DScene = ____exports.Xiaoman3DScene -- 69
Xiaoman3DScene.name = "Xiaoman3DScene" -- 69
function Xiaoman3DScene.prototype.____constructor(self, host) -- 94
	self.root = Node3D() -- 70
	self.cam3d = __TS__New(Xiaoman3DCamera, "xiaoman-follow") -- 71
	self.room = "" -- 75
	self.active = false -- 76
	self.envConfigured = false -- 77
	self.glow = DrawNode() -- 84
	self.groundFx = DrawNode() -- 86
	self.surfacesReady = false -- 88
	self.shadows = {} -- 89
	self.time = 0 -- 92
	self.villageBottlePoint = function(____, sx, sy) -- 368
		local p = self.p -- 369
		local mid = self:screenToWorld(sx, sy, 0) -- 370
		local far = self:screenToWorld(sx, sy, 100) -- 371
		local dx = (far.x - mid.x) / 100 -- 372
		local dy = (far.y - mid.y) / 100 -- 373
		local depth = dy < -0.000001 and math.max( -- 374
			-200, -- 374
			math.min(200, -mid.y / dy) -- 374
		) or 200 -- 374
		local height = 0 -- 375
		local hitBasin = false -- 376
		local brickX = p.room.brickX -- 377
		if brickX ~= nil then -- 377
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 379
			local ys = rayInterval(mid.y, dy, 0, 2) -- 380
			local near = math.max(-90, xs.min, ys.min) -- 381
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 381
				depth = near -- 383
				height = math.max( -- 384
					0, -- 384
					math.min(2, mid.y + dy * depth) -- 384
				) -- 384
			end -- 384
		end -- 384
		local bx = p.room.basinX -- 387
		if bx ~= nil then -- 387
			local ox = mid.x - bx -- 389
			local a = dx * dx + 1 -- 390
			local b = ox * dx - BASIN_DEPTH -- 391
			local function intersectBasin(radius, bottom, top) -- 392
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 393
				if disc < 0 then -- 393
					return -- 394
				end -- 394
				local span = math.sqrt(disc) -- 395
				local ys = rayInterval(mid.y, dy, bottom, top) -- 396
				local near = math.max((-b - span) / a, ys.min) -- 397
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 397
					depth = near -- 399
					height = math.max( -- 400
						bottom, -- 400
						math.min(top, mid.y + dy * depth) -- 400
					) -- 400
					hitBasin = true -- 401
				end -- 401
			end -- 392
			intersectBasin(19, 0, 10) -- 404
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 405
		end -- 405
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 407
	end -- 368
	self.camera = self.cam3d.camera -- 95
	Director.entry:addChild(self.root) -- 96
	self.root.visible = false -- 97
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 99
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 100
	self.vfx3d = __TS__New(Xiaoman3DVfx, self.root) -- 101
	host:onCleanup(function() -- 103
		self:hide() -- 104
		self.root:removeFromParent() -- 105
	end) -- 103
end -- 94
function Xiaoman3DScene.prototype.ensureSurfaces(self) -- 110
	if self.surfacesReady then -- 110
		return -- 112
	end -- 112
	self.surfacesReady = true -- 114
	local mobile = isMobilePlatform() -- 115
	local texScale = mobile and 0.5 or 1 -- 116
	do -- 116
		local function ____catch() -- 116
			self.effects = nil -- 134
		end -- 134
		local ____try = pcall(function() -- 134
			local content = Node() -- 119
			content.scaleX = texScale -- 120
			content.scaleY = texScale -- 121
			content:addChild(self.glow) -- 122
			local effects = Surface3D( -- 123
				content, -- 124
				Size(20, 5), -- 125
				Size( -- 126
					math.floor(2000 * texScale + 0.5), -- 126
					math.floor(500 * texScale + 0.5) -- 126
				) -- 126
			) -- 126
			if effects ~= nil then -- 126
				effects.scaleX = -1 -- 129
				self.effects = effects -- 130
				self.root:addChild(effects) -- 131
			end -- 131
		end) -- 131
		if not ____try then -- 131
			____catch() -- 131
		end -- 131
	end -- 131
	do -- 131
		local function ____catch() -- 131
			self.groundSurface = nil -- 154
		end -- 154
		local ____try = pcall(function() -- 154
			local gContent = Node() -- 138
			gContent.scaleX = texScale -- 139
			gContent.scaleY = texScale -- 140
			gContent:addChild(self.groundFx) -- 141
			local gSurf = Surface3D( -- 142
				gContent, -- 143
				Size(20, 4), -- 144
				Size( -- 145
					math.floor(2000 * texScale + 0.5), -- 145
					math.floor(400 * texScale + 0.5) -- 145
				) -- 145
			) -- 145
			if gSurf ~= nil then -- 145
				gSurf.angles = Vec3(90, 0, 0) -- 148
				gSurf.scaleX = -1 -- 149
				self.groundSurface = gSurf -- 150
				self.root:addChild(gSurf) -- 151
			end -- 151
		end) -- 151
		if not ____try then -- 151
			____catch() -- 151
		end -- 151
	end -- 151
end -- 110
function Xiaoman3DScene.prototype.supports(self, p, visualMode, view, gateReunionReturn) -- 164
	if gateReunionReturn == nil then -- 164
		gateReunionReturn = 0 -- 164
	end -- 164
	if p.room.key == "gate" then -- 164
		if view ~= nil and view.dataSource == "rehearsal" then -- 164
			return false -- 167
		end -- 167
		if p.phase == "gate-count" or p.phase == "gate-wait" then -- 167
			return gateReunionReturn < 0.96 -- 170
		end -- 170
		if p.phase == "gate-walk" then -- 170
			return (view ~= nil and view.storyRoute or p.storyRoute) ~= "soldier" -- 173
		end -- 173
		if p.phase == "gate-hand" then -- 173
			return gateReunionReturn < 0.96 -- 176
		end -- 176
		return false -- 178
	end -- 178
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 180
end -- 164
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 183
	if self.envConfigured then -- 183
		return -- 185
	end -- 185
	local v3 = getView3D() -- 187
	if v3.setEnvironmentMap ~= nil then -- 187
		v3:setEnvironmentMap("") -- 189
	end -- 189
	if v3.setEnvironmentIntensity ~= nil then -- 189
		v3:setEnvironmentIntensity(0.38, 0.26, 1.08) -- 192
	end -- 192
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 194
	self.envConfigured = true -- 195
end -- 183
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 198
	if not self.envConfigured then -- 198
		return -- 200
	end -- 200
	local v3 = getView3D() -- 202
	if v3.setEnvironmentIntensity ~= nil then -- 202
		v3:setEnvironmentIntensity(1, 1, 1) -- 204
	end -- 204
	self.envConfigured = false -- 206
end -- 198
function Xiaoman3DScene.prototype.hide(self) -- 209
	if self.p ~= nil then -- 209
		self.p.bottleMapper = nil -- 210
	end -- 210
	self.root.visible = false -- 211
	self.actor:hide() -- 212
	self.entities:hide() -- 213
	self.vfx3d:hideAll() -- 214
	self.cam3d:reset() -- 215
	self:restoreEnvironment() -- 216
	if self.active then -- 216
		Director:removeCamera(self.camera) -- 218
		self.active = false -- 219
	end -- 219
end -- 209
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, _overlay, cue) -- 223
	if cue == nil then -- 223
		cue = EMPTY_CUE -- 232
	end -- 232
	self.p = p -- 234
	local safeDt = p.paused and 0 or dt -- 235
	self.time = self.time + safeDt -- 236
	if self.room ~= p.room.key then -- 236
		if self.model ~= nil then -- 236
			self.root:removeChild(self.model) -- 240
			self.model = nil -- 241
		end -- 241
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 243
		if loaded.parent ~= nil then -- 243
			loaded:removeFromParent(false) -- 245
		end -- 245
		self.model = loaded -- 247
		self.root:addChild(loaded) -- 248
		self.room = p.room.key -- 249
	end -- 249
	self:ensureSurfaces() -- 252
	local centerX = (p.room.minX + p.room.maxX) / 2 -- 254
	self.glow.x = -centerX -- 255
	if self.effects ~= nil then -- 255
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 257
	end -- 257
	self.groundFx.x = -centerX -- 259
	self.groundFx.y = 0 -- 260
	if self.groundSurface ~= nil then -- 260
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 262
	end -- 262
	if self.model ~= nil then -- 262
		self.model.position = Vec3(p.ox / 100, 0, 0) -- 266
	end -- 266
	self:configureEnvironment() -- 269
	if not self.active then -- 269
		Director:pushCamera(self.camera) -- 271
		self.active = true -- 272
	end -- 272
	self.root.visible = true -- 274
	local richCue = { -- 277
		tower = { -- 278
			active = cue.tower.active, -- 279
			seqElapsed = cue.tower.seqElapsed, -- 280
			doorOpenFrac = self.entities:getTowerDoorOpenFrac(), -- 281
			knockFlash = cue.tower.knockFlash -- 282
		}, -- 282
		gate = cue.gate, -- 284
		outside = { -- 285
			clothMemoryT = cue.outside.clothMemoryT, -- 286
			latchOpenT = self.entities:getLatchLiftFrac() -- 287
		} -- 287
	} -- 287
	self.cam3d:update( -- 291
		p, -- 291
		cam, -- 291
		safeDt, -- 291
		w, -- 291
		h, -- 291
		vp, -- 291
		richCue -- 291
	) -- 291
	cam.projection = self -- 292
	if p.room.key == "village" then -- 292
		p.bottleMapper = self.villageBottlePoint -- 293
	end -- 293
	self.glow:clear() -- 295
	self.groundFx:clear() -- 296
	for key in pairs(self.shadows) do -- 299
		self.shadows[key].visible = false -- 300
	end -- 300
	local a = p.player -- 302
	if a.alive then -- 302
		local ground = actors:supportGroundY(p, a) -- 304
		self:placeShadow( -- 305
			"child", -- 305
			a.x, -- 305
			ground, -- 305
			a.depth, -- 305
			a.w * 0.56, -- 305
			10, -- 305
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 306
		) -- 306
	end -- 306
	if p.room.scavenger ~= nil then -- 306
		self:placeShadow( -- 309
			"scavenger", -- 309
			p.scavX, -- 309
			p.room.scavenger.y, -- 309
			p.scavDepth, -- 309
			17, -- 309
			10, -- 309
			0.85 -- 309
		) -- 309
	end -- 309
	if p.room.key == "forest" then -- 309
		self:placeShadow( -- 312
			"dog", -- 312
			p.dogX, -- 312
			0, -- 312
			p.dogDepth, -- 312
			20, -- 312
			9, -- 312
			0.82 -- 312
		) -- 312
	end -- 312
	local eye = self.cam3d:getEye() -- 315
	self.actor:update(p, safeDt) -- 316
	self.entities:update( -- 317
		p, -- 318
		safeDt, -- 319
		eye.x, -- 320
		eye.z, -- 321
		self.glow, -- 322
		self.groundFx, -- 323
		self.vfx3d, -- 324
		richCue, -- 325
		function(trauma) -- 326
			self.cam3d:addShake(trauma) -- 327
		end -- 326
	) -- 326
	self.vfx3d:update(p, safeDt, eye.x) -- 330
end -- 223
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 333
	if opacity == nil then -- 333
		opacity = 1 -- 333
	end -- 333
	local surface = self.shadows[key] -- 334
	if surface == nil then -- 334
		do -- 334
			local function ____catch() -- 334
				return true -- 346
			end -- 346
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 346
				local content = DrawNode() -- 337
				content:drawCircle( -- 338
					Vec2(0, 0), -- 338
					50, -- 338
					Color(8, 10, 14, 138) -- 338
				) -- 338
				local created = Surface3D( -- 339
					content, -- 339
					Size(1, 1), -- 339
					Size(100, 100) -- 339
				) -- 339
				if created == nil then -- 339
					return true -- 340
				end -- 340
				surface = created -- 341
				surface.angles = Vec3(90, 0, 0) -- 342
				self.root:addChild(surface) -- 343
				self.shadows[key] = surface -- 344
			end) -- 344
			if not ____try then -- 344
				____hasReturned, ____returnValue = ____catch() -- 344
			end -- 344
			if ____hasReturned then -- 344
				return ____returnValue -- 336
			end -- 336
		end -- 336
	end -- 336
	surface.visible = true -- 349
	surface.content.opacity = opacity -- 350
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 351
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 352
end -- 333
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 355
	if depth == nil then -- 355
		depth = 0 -- 355
	end -- 355
	return self.cam3d:worldToScreen(x, y, depth) -- 356
end -- 355
function Xiaoman3DScene.prototype.worldToScreenEx(self, x, y, depth) -- 359
	if depth == nil then -- 359
		depth = 0 -- 359
	end -- 359
	return self.cam3d:worldToScreenEx(x, y, depth) -- 360
end -- 359
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 363
	if depth == nil then -- 363
		local ____opt_0 = self.p -- 363
		depth = ____opt_0 and ____opt_0.player.depth or 0 -- 363
	end -- 363
	return self.cam3d:screenToWorld(x, y, depth) -- 364
end -- 363
function Xiaoman3DScene.prototype.getDebugState(self) -- 410
	local v3 = getView3D() -- 411
	local stats = v3.stats -- 412
	return { -- 413
		active = self.active, -- 414
		room = self.room, -- 415
		cameraShot = self.cam3d:getShotName(), -- 416
		actor = self.actor:getDebugState(self.p), -- 417
		entities = self.entities:getDebugState(), -- 418
		cameraPos = self.cam3d:getEye(), -- 419
		cameraTarget = self.cam3d:getTarget(), -- 420
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 421
		visibleModels = stats ~= nil and stats.visibleModels or 0 -- 422
	} -- 422
end -- 410
return ____exports -- 410