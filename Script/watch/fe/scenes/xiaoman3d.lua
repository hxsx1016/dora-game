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
}, outside = {clothMemoryT = 0, latchOpenT = 0}} -- 52
local function getView3D() -- 55
	return Director.entry -- 56
end -- 55
local function rayInterval(origin, slope, low, high) -- 59
	if math.abs(slope) < 0.000001 then -- 60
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
	self.villageBottlePoint = function(____, sx, sy) -- 414
		local p = self.p -- 415
		local mid = self:screenToWorld(sx, sy, 0) -- 416
		local far = self:screenToWorld(sx, sy, 100) -- 417
		local dx = (far.x - mid.x) / 100 -- 418
		local dy = (far.y - mid.y) / 100 -- 419
		local depth = dy < -0.000001 and math.max( -- 420
			-200, -- 420
			math.min(200, -mid.y / dy) -- 420
		) or 200 -- 420
		local height = 0 -- 421
		local hitBasin = false -- 422
		local brickX = p.room.brickX -- 423
		if brickX ~= nil then -- 424
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 425
			local ys = rayInterval(mid.y, dy, 0, 2) -- 426
			local near = math.max(-90, xs.min, ys.min) -- 427
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 428
				depth = near -- 429
				height = math.max( -- 430
					0, -- 430
					math.min(2, mid.y + dy * depth) -- 430
				) -- 430
			end -- 430
		end -- 430
		local bx = p.room.basinX -- 433
		if bx ~= nil then -- 434
			local ox = mid.x - bx -- 435
			local a = dx * dx + 1 -- 436
			local b = ox * dx - BASIN_DEPTH -- 437
			local function intersectBasin(radius, bottom, top) -- 438
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 439
				if disc < 0 then -- 440
					return -- 440
				end -- 440
				local span = math.sqrt(disc) -- 441
				local ys = rayInterval(mid.y, dy, bottom, top) -- 442
				local near = math.max((-b - span) / a, ys.min) -- 443
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 444
					depth = near -- 445
					height = math.max( -- 446
						bottom, -- 446
						math.min(top, mid.y + dy * depth) -- 446
					) -- 446
					hitBasin = true -- 447
				end -- 447
			end -- 438
			intersectBasin(19, 0, 10) -- 450
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 451
		end -- 451
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 453
	end -- 414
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
	if self.surfacesReady then -- 111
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
			if effects ~= nil then -- 128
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
			if gSurf ~= nil then -- 147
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
	if p.room.key == "gate" then -- 165
		if view ~= nil and view.dataSource == "rehearsal" then -- 166
			return false -- 167
		end -- 167
		if p.phase == "gate-count" or p.phase == "gate-wait" then -- 169
			return gateReunionReturn < 0.96 -- 170
		end -- 170
		if p.phase == "gate-walk" then -- 172
			return (view ~= nil and view.storyRoute or p.storyRoute) ~= "soldier" -- 173
		end -- 173
		if p.phase == "gate-hand" then -- 175
			return gateReunionReturn < 0.96 -- 176
		end -- 176
		return false -- 178
	end -- 178
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 180
end -- 164
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 183
	if self.envConfigured then -- 184
		return -- 185
	end -- 185
	local v3 = getView3D() -- 187
	if v3.setEnvironmentMap ~= nil then -- 188
		v3:setEnvironmentMap("") -- 189
	end -- 189
	if v3.setEnvironmentIntensity ~= nil then -- 191
		v3:setEnvironmentIntensity(0.38, 0.26, 1.08) -- 192
	end -- 192
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 194
	self.envConfigured = true -- 195
end -- 183
function Xiaoman3DScene.prototype.updateDynamicEnvironment(self, p, cue) -- 199
	local v3 = getView3D() -- 200
	if v3.setEnvironmentIntensity == nil then -- 201
		return -- 202
	end -- 202
	local key = p.room.key -- 204
	local diff = 0.34 -- 205
	local spec = 0.24 -- 206
	local exp = 0.96 -- 207
	if key == "gate" then -- 209
		local m = math.max( -- 210
			0, -- 210
			math.min(1, cue.gate.effectiveMorph) -- 210
		) -- 210
		local silent = cue.gate.behindGateSilent == true -- 211
		local imp = math.max( -- 212
			0, -- 212
			math.min(1, cue.gate.behindGateImpulse or 0) -- 212
		) -- 212
		diff = 0.38 - 0.08 * m -- 213
		spec = 0.26 - 0.04 * m -- 214
		exp = 1.05 - (silent and 0.16 or 0.11) * m + imp * 0.06 -- 215
	elseif key == "outside" then -- 216
		local memW = math.sin(math.max( -- 217
			0, -- 217
			math.min(1, cue.outside.clothMemoryT) -- 217
		) * math.pi) -- 217
		diff = 0.3 + memW * 0.08 -- 218
		spec = 0.22 + memW * 0.05 -- 219
		exp = 0.92 + memW * 0.12 -- 220
	elseif key == "village" then -- 221
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 222
		diff = underTable and 0.24 or 0.28 -- 223
		spec = 0.2 -- 224
		exp = underTable and 0.82 or 0.86 -- 225
	elseif key == "forest" then -- 226
		local dawn = math.max( -- 227
			0, -- 227
			math.min(1, (p.player.x - (p.ox + 1140)) / 310) -- 227
		) -- 227
		diff = 0.29 + dawn * 0.07 -- 228
		spec = 0.21 + dawn * 0.05 -- 229
		exp = 0.89 + dawn * 0.1 -- 230
	elseif key == "tower" then -- 231
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 232
		local warm = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or math.max( -- 233
			0, -- 234
			math.min(1, (p.player.x - (p.ox + 455)) / 105) -- 234
		)) or 0 -- 235
		diff = 0.33 + warm * 0.07 -- 236
		spec = 0.24 + warm * 0.05 -- 237
		exp = 0.94 + warm * 0.14 -- 238
	end -- 238
	v3:setEnvironmentIntensity(diff, spec, exp) -- 240
end -- 199
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 243
	if not self.envConfigured then -- 244
		return -- 245
	end -- 245
	local v3 = getView3D() -- 247
	if v3.setEnvironmentIntensity ~= nil then -- 248
		v3:setEnvironmentIntensity(1, 1, 1) -- 249
	end -- 249
	self.envConfigured = false -- 251
end -- 243
function Xiaoman3DScene.prototype.hide(self) -- 254
	if self.p ~= nil then -- 255
		self.p.bottleMapper = nil -- 255
	end -- 255
	self.root.visible = false -- 256
	self.actor:hide() -- 257
	self.entities:hide() -- 258
	self.vfx3d:hideAll() -- 259
	self.cam3d:reset() -- 260
	self:restoreEnvironment() -- 261
	if self.active then -- 262
		Director:removeCamera(self.camera) -- 263
		self.active = false -- 264
	end -- 264
end -- 254
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, _overlay, cue) -- 268
	if cue == nil then -- 277
		cue = EMPTY_CUE -- 277
	end -- 277
	self.p = p -- 279
	local safeDt = p.paused and 0 or dt -- 280
	self.time = self.time + safeDt -- 281
	if self.room ~= p.room.key then -- 283
		if self.model ~= nil then -- 284
			self.root:removeChild(self.model) -- 285
			self.model = nil -- 286
		end -- 286
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 288
		if loaded.parent ~= nil then -- 289
			loaded:removeFromParent(false) -- 290
		end -- 290
		self.model = loaded -- 292
		self.root:addChild(loaded) -- 293
		self.room = p.room.key -- 294
	end -- 294
	self:ensureSurfaces() -- 297
	local centerX = (p.room.minX + p.room.maxX) / 2 -- 299
	self.glow.x = -centerX -- 300
	if self.effects ~= nil then -- 301
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 302
	end -- 302
	self.groundFx.x = -centerX -- 304
	self.groundFx.y = 0 -- 305
	if self.groundSurface ~= nil then -- 306
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 307
	end -- 307
	if self.model ~= nil then -- 310
		self.model.position = Vec3(p.ox / 100, 0, 0) -- 311
	end -- 311
	self:configureEnvironment() -- 314
	if not self.active then -- 315
		Director:pushCamera(self.camera) -- 316
		self.active = true -- 317
	end -- 317
	self.root.visible = true -- 319
	local richCue = { -- 322
		tower = { -- 323
			active = cue.tower.active, -- 324
			seqElapsed = cue.tower.seqElapsed, -- 325
			doorOpenFrac = self.entities:getTowerDoorOpenFrac(), -- 326
			knockFlash = cue.tower.knockFlash -- 327
		}, -- 327
		gate = cue.gate, -- 329
		outside = { -- 330
			clothMemoryT = cue.outside.clothMemoryT, -- 331
			latchOpenT = self.entities:getLatchLiftFrac() -- 332
		} -- 332
	} -- 332
	self.cam3d:update( -- 336
		p, -- 336
		cam, -- 336
		safeDt, -- 336
		w, -- 336
		h, -- 336
		vp, -- 336
		richCue -- 336
	) -- 336
	cam.projection = self -- 337
	if p.room.key == "village" then -- 338
		p.bottleMapper = self.villageBottlePoint -- 338
	end -- 338
	self.glow:clear() -- 340
	self.groundFx:clear() -- 341
	for key in pairs(self.shadows) do -- 344
		self.shadows[key].visible = false -- 345
	end -- 345
	local a = p.player -- 347
	if a.alive then -- 348
		local ground = actors:supportGroundY(p, a) -- 349
		self:placeShadow( -- 350
			"child", -- 350
			a.x, -- 350
			ground, -- 350
			a.depth, -- 350
			a.w * 0.56, -- 350
			10, -- 350
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 351
		) -- 351
	end -- 351
	if p.room.scavenger ~= nil then -- 353
		self:placeShadow( -- 354
			"scavenger", -- 354
			p.scavX, -- 354
			p.room.scavenger.y, -- 354
			p.scavDepth, -- 354
			17, -- 354
			10, -- 354
			0.85 -- 354
		) -- 354
	end -- 354
	if p.room.key == "forest" then -- 356
		self:placeShadow( -- 357
			"dog", -- 357
			p.dogX, -- 357
			0, -- 357
			p.dogDepth, -- 357
			20, -- 357
			9, -- 357
			0.82 -- 357
		) -- 357
	end -- 357
	self:updateDynamicEnvironment(p, richCue) -- 360
	local eye = self.cam3d:getEye() -- 361
	self.actor:update(p, safeDt, richCue) -- 362
	self.entities:update( -- 363
		p, -- 364
		safeDt, -- 365
		eye.x, -- 366
		eye.z, -- 367
		self.glow, -- 368
		self.groundFx, -- 369
		self.vfx3d, -- 370
		richCue, -- 371
		function(trauma) -- 372
			self.cam3d:addShake(trauma) -- 373
		end -- 372
	) -- 372
	self.vfx3d:update(p, safeDt, eye.x) -- 376
end -- 268
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 379
	if opacity == nil then -- 379
		opacity = 1 -- 379
	end -- 379
	local surface = self.shadows[key] -- 380
	if surface == nil then -- 381
		do -- 381
			local function ____catch() -- 381
				return true -- 392
			end -- 392
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 392
				local content = DrawNode() -- 383
				content:drawCircle( -- 384
					Vec2(0, 0), -- 384
					50, -- 384
					Color(8, 10, 14, 138) -- 384
				) -- 384
				local created = Surface3D( -- 385
					content, -- 385
					Size(1, 1), -- 385
					Size(100, 100) -- 385
				) -- 385
				if created == nil then -- 386
					return true -- 386
				end -- 386
				surface = created -- 387
				surface.angles = Vec3(90, 0, 0) -- 388
				self.root:addChild(surface) -- 389
				self.shadows[key] = surface -- 390
			end) -- 390
			if not ____try then -- 390
				____hasReturned, ____returnValue = ____catch() -- 390
			end -- 390
			if ____hasReturned then -- 390
				return ____returnValue -- 382
			end -- 382
		end -- 382
	end -- 382
	surface.visible = true -- 395
	surface.content.opacity = opacity -- 396
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 397
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 398
end -- 379
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 401
	if depth == nil then -- 401
		depth = 0 -- 401
	end -- 401
	return self.cam3d:worldToScreen(x, y, depth) -- 402
end -- 401
function Xiaoman3DScene.prototype.worldToScreenEx(self, x, y, depth) -- 405
	if depth == nil then -- 405
		depth = 0 -- 405
	end -- 405
	return self.cam3d:worldToScreenEx(x, y, depth) -- 406
end -- 405
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 409
	if depth == nil then -- 409
		local ____opt_0 = self.p -- 409
		depth = ____opt_0 and ____opt_0.player.depth or 0 -- 409
	end -- 409
	return self.cam3d:screenToWorld(x, y, depth) -- 410
end -- 409
function Xiaoman3DScene.prototype.getDebugState(self) -- 456
	local v3 = getView3D() -- 457
	local stats = v3.stats -- 458
	return { -- 459
		active = self.active, -- 460
		room = self.room, -- 461
		cameraShot = self.cam3d:getShotName(), -- 462
		actor = self.actor:getDebugState(self.p), -- 463
		entities = self.entities:getDebugState(), -- 464
		cameraPos = self.cam3d:getEye(), -- 465
		cameraTarget = self.cam3d:getTarget(), -- 466
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 467
		visibleModels = stats ~= nil and stats.visibleModels or 0 -- 468
	} -- 468
end -- 456
return ____exports -- 456
