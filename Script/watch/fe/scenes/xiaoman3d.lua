-- [ts]: xiaoman3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local Camera3D = ____Dora.Camera3D -- 10
local Color = ____Dora.Color -- 10
local Director = ____Dora.Director -- 10
local DrawNode = ____Dora.DrawNode -- 10
local Model3D = ____Dora.Model3D -- 10
local Node = ____Dora.Node -- 10
local Node3D = ____Dora.Node3D -- 10
local Size = ____Dora.Size -- 10
local Surface3D = ____Dora.Surface3D -- 10
local Vec2 = ____Dora.Vec2 -- 10
local Vec3 = ____Dora.Vec3 -- 10
local View = ____Dora.View -- 10
local ____play = require("Script.watch.play") -- 11
local BOTTLE_FLY_TIME = ____play.BOTTLE_FLY_TIME -- 11
local GRAVITY = ____play.GRAVITY -- 11
local ____rooms = require("Script.watch.rooms") -- 12
local DOG_DEPTH = ____rooms.DOG_DEPTH -- 12
local SCAVENGER_DEPTH = ____rooms.SCAVENGER_DEPTH -- 12
local ____platform = require("Script.watch.platform") -- 13
local isMobilePlatform = ____platform.isMobilePlatform -- 13
local ____xiaoman3d_actor = require("Script.watch.fe.scenes.xiaoman3d_actor") -- 16
local Xiaoman3DActor = ____xiaoman3d_actor.Xiaoman3DActor -- 16
local ____xiaoman3d_entities = require("Script.watch.fe.scenes.xiaoman3d_entities") -- 17
local BASIN_DEPTH = ____xiaoman3d_entities.BASIN_DEPTH -- 17
local BASIN_BASE_HEIGHT = ____xiaoman3d_entities.BASIN_BASE_HEIGHT -- 17
local Xiaoman3DEntities = ____xiaoman3d_entities.Xiaoman3DEntities -- 17
local ROOM_MODELS = {outside = "assets/xiaoman3d/outside.glb", village = "assets/xiaoman3d/village.glb", forest = "assets/xiaoman3d/forest.glb", tower = "assets/xiaoman3d/tower.glb"} -- 19
local function getView3D() -- 43
	return Director.entry -- 44
end -- 43
local function rayInterval(origin, slope, low, high) -- 47
	if math.abs(slope) < 0.000001 then -- 47
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 49
	end -- 49
	local first = (low - origin) / slope -- 51
	local last = (high - origin) / slope -- 52
	return { -- 53
		min = math.min(first, last), -- 53
		max = math.max(first, last) -- 53
	} -- 53
end -- 47
--- GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play.
____exports.Xiaoman3DScene = __TS__Class() -- 57
local Xiaoman3DScene = ____exports.Xiaoman3DScene -- 57
Xiaoman3DScene.name = "Xiaoman3DScene" -- 57
function Xiaoman3DScene.prototype.____constructor(self, host) -- 88
	self.root = Node3D() -- 58
	self.camera = Camera3D("xiaoman-follow") -- 59
	self.room = "" -- 61
	self.active = false -- 62
	self.envConfigured = false -- 63
	self.glow = DrawNode() -- 68
	self.groundFx = DrawNode() -- 70
	self.surfacesReady = false -- 72
	self.shadows = {} -- 73
	self.focal = 1 -- 76
	self.stageX = 0 -- 77
	self.stageY = 0 -- 78
	self.fullW = 1280 -- 79
	self.fullH = 720 -- 80
	self.pitchSin = 0 -- 81
	self.pitchCos = 1 -- 82
	self.cameraX = 0 -- 83
	self.cameraY = 0 -- 84
	self.cameraZ = 0 -- 85
	self.time = 0 -- 86
	self.villageBottlePoint = function(____, sx, sy) -- 383
		local p = self.p -- 384
		local mid = self:screenToWorld(sx, sy, 0) -- 385
		local far = self:screenToWorld(sx, sy, 100) -- 386
		local dx = (far.x - mid.x) / 100 -- 387
		local dy = (far.y - mid.y) / 100 -- 388
		local depth = dy < -0.000001 and math.max( -- 390
			-200, -- 390
			math.min(200, -mid.y / dy) -- 390
		) or 200 -- 390
		local height = 0 -- 391
		local hitBasin = false -- 392
		local brickX = p.room.brickX -- 393
		if brickX ~= nil then -- 393
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 396
			local ys = rayInterval(mid.y, dy, 0, 2) -- 397
			local near = math.max(-90, xs.min, ys.min) -- 398
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 398
				depth = near -- 400
				height = math.max( -- 401
					0, -- 401
					math.min(2, mid.y + dy * depth) -- 401
				) -- 401
			end -- 401
		end -- 401
		local bx = p.room.basinX -- 404
		if bx ~= nil then -- 404
			local ox = mid.x - bx -- 407
			local a = dx * dx + 1 -- 408
			local b = ox * dx - BASIN_DEPTH -- 409
			local function intersectBasin(radius, bottom, top) -- 410
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 411
				if disc < 0 then -- 411
					return -- 412
				end -- 412
				local span = math.sqrt(disc) -- 413
				local ys = rayInterval(mid.y, dy, bottom, top) -- 414
				local near = math.max((-b - span) / a, ys.min) -- 415
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 415
					depth = near -- 417
					height = math.max( -- 418
						bottom, -- 418
						math.min(top, mid.y + dy * depth) -- 418
					) -- 418
					hitBasin = true -- 419
				end -- 419
			end -- 410
			intersectBasin(19, 0, 10) -- 422
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 423
		end -- 423
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 425
	end -- 383
	Director.entry:addChild(self.root) -- 89
	self.root.visible = false -- 90
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 92
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 93
	host:onCleanup(function() -- 95
		self:hide() -- 96
		self.root:removeFromParent() -- 97
	end) -- 95
end -- 88
function Xiaoman3DScene.prototype.ensureSurfaces(self) -- 102
	if self.surfacesReady then -- 102
		return -- 104
	end -- 104
	self.surfacesReady = true -- 106
	local mobile = isMobilePlatform() -- 107
	local texScale = mobile and 0.5 or 1 -- 108
	do -- 108
		local function ____catch() -- 108
			self.effects = nil -- 127
		end -- 127
		local ____try = pcall(function() -- 127
			local content = Node() -- 112
			content.scaleX = texScale -- 113
			content.scaleY = texScale -- 114
			content:addChild(self.glow) -- 115
			local effects = Surface3D( -- 116
				content, -- 117
				Size(20, 5), -- 118
				Size( -- 119
					math.floor(2000 * texScale + 0.5), -- 119
					math.floor(500 * texScale + 0.5) -- 119
				) -- 119
			) -- 119
			if effects ~= nil then -- 119
				effects.scaleX = -1 -- 122
				self.effects = effects -- 123
				self.root:addChild(effects) -- 124
			end -- 124
		end) -- 124
		if not ____try then -- 124
			____catch() -- 124
		end -- 124
	end -- 124
	do -- 124
		local function ____catch() -- 124
			self.groundSurface = nil -- 148
		end -- 148
		local ____try = pcall(function() -- 148
			local gContent = Node() -- 132
			gContent.scaleX = texScale -- 133
			gContent.scaleY = texScale -- 134
			gContent:addChild(self.groundFx) -- 135
			local gSurf = Surface3D( -- 136
				gContent, -- 137
				Size(20, 4), -- 138
				Size( -- 139
					math.floor(2000 * texScale + 0.5), -- 139
					math.floor(400 * texScale + 0.5) -- 139
				) -- 139
			) -- 139
			if gSurf ~= nil then -- 139
				gSurf.angles = Vec3(90, 0, 0) -- 142
				gSurf.scaleX = -1 -- 143
				self.groundSurface = gSurf -- 144
				self.root:addChild(gSurf) -- 145
			end -- 145
		end) -- 145
		if not ____try then -- 145
			____catch() -- 145
		end -- 145
	end -- 145
end -- 102
function Xiaoman3DScene.prototype.supports(self, p, visualMode) -- 152
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 153
end -- 152
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 156
	if self.envConfigured then -- 156
		return -- 158
	end -- 158
	local v3 = getView3D() -- 160
	if v3.setEnvironmentMap ~= nil then -- 160
		v3:setEnvironmentMap("") -- 162
	end -- 162
	if v3.setEnvironmentIntensity ~= nil then -- 162
		v3:setEnvironmentIntensity(0.24, 0.18, 1.02) -- 166
	end -- 166
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 168
	self.envConfigured = true -- 169
end -- 156
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 172
	if not self.envConfigured then -- 172
		return -- 174
	end -- 174
	local v3 = getView3D() -- 176
	if v3.setEnvironmentIntensity ~= nil then -- 176
		v3:setEnvironmentIntensity(1, 1, 1) -- 178
	end -- 178
	self.envConfigured = false -- 180
end -- 172
function Xiaoman3DScene.prototype.hide(self) -- 183
	if self.p ~= nil then -- 183
		self.p.bottleMapper = nil -- 184
	end -- 184
	self.root.visible = false -- 185
	self.actor:hide() -- 186
	self.entities:hide() -- 187
	self:restoreEnvironment() -- 188
	if self.active then -- 188
		Director:removeCamera(self.camera) -- 190
		self.active = false -- 191
	end -- 191
end -- 183
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, overlay) -- 195
	self.p = p -- 196
	local safeDt = p.paused and 0 or dt -- 197
	self.time = self.time + safeDt -- 198
	if self.room ~= p.room.key then -- 198
		if self.model ~= nil then -- 198
			self.root:removeChild(self.model) -- 202
			self.model = nil -- 203
		end -- 203
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 205
		if loaded.parent ~= nil then -- 205
			loaded:removeFromParent(false) -- 207
		end -- 207
		self.model = loaded -- 209
		self.root:addChild(loaded) -- 210
		self.room = p.room.key -- 211
	end -- 211
	self:ensureSurfaces() -- 214
	local centerX = (p.room.minX + p.room.maxX) / 2 -- 217
	self.glow.x = -centerX -- 218
	if self.effects ~= nil then -- 218
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 220
	end -- 220
	self.groundFx.x = -centerX -- 222
	self.groundFx.y = 0 -- 223
	if self.groundSurface ~= nil then -- 223
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 225
	end -- 225
	if self.model ~= nil then -- 225
		self.model.position = Vec3(p.ox / 100, 0, 0) -- 229
	end -- 229
	self:configureEnvironment() -- 232
	if not self.active then -- 232
		Director:pushCamera(self.camera) -- 234
		self.active = true -- 235
	end -- 235
	self.root.visible = true -- 237
	self:updateCamera( -- 239
		p, -- 239
		cam, -- 239
		w, -- 239
		h, -- 239
		vp -- 239
	) -- 239
	cam.projection = self -- 240
	if p.room.key == "village" then -- 240
		p.bottleMapper = self.villageBottlePoint -- 241
	end -- 241
	self.glow:clear() -- 243
	self.groundFx:clear() -- 244
	for key in pairs(self.shadows) do -- 247
		self.shadows[key].visible = false -- 248
	end -- 248
	local a = p.player -- 250
	if a.alive then -- 250
		local ground = actors:supportGroundY(p, a) -- 252
		self:placeShadow( -- 253
			"child", -- 253
			a.x, -- 253
			ground, -- 253
			a.depth, -- 253
			a.w * 0.56, -- 253
			10, -- 253
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 254
		) -- 254
	end -- 254
	if p.room.scavenger ~= nil then -- 254
		self:placeShadow( -- 257
			"scavenger", -- 257
			p.scavX, -- 257
			p.room.scavenger.y, -- 257
			SCAVENGER_DEPTH, -- 257
			17, -- 257
			10, -- 257
			0.85 -- 257
		) -- 257
	end -- 257
	if p.room.key == "forest" then -- 257
		self:placeShadow( -- 260
			"dog", -- 260
			p.dogX, -- 260
			0, -- 260
			DOG_DEPTH, -- 260
			20, -- 260
			9, -- 260
			0.82 -- 260
		) -- 260
	end -- 260
	self.actor:update(p, safeDt) -- 264
	self.entities:update( -- 265
		p, -- 265
		safeDt, -- 265
		cam.x, -- 265
		self.glow, -- 265
		self.groundFx, -- 265
		overlay, -- 265
		self -- 265
	) -- 265
	self:drawBottleAimPreview(p, overlay) -- 267
end -- 195
function Xiaoman3DScene.prototype.drawBottleAimPreview(self, p, overlay) -- 270
	if not p.hasBottle or p.aimHold <= 0 or p.bottleAimX < 0 then -- 270
		return -- 272
	end -- 272
	local endX = p.bottleAimX -- 274
	local endY = p.bottleAimY -- 275
	local x0 = p.player.x + (endX >= p.player.x and 10 or -10) -- 276
	local y0 = p.player.y + p.player.h * 0.7 -- 277
	local duration = BOTTLE_FLY_TIME -- 278
	local vx = (endX - x0) / duration -- 279
	local vy = (endY - y0 + 0.5 * GRAVITY * duration * duration) / duration -- 280
	local i = 1 -- 281
	do -- 281
		i = 1 -- 282
		while i <= 18 do -- 282
			local t = i / 18 * duration -- 283
			local depth = p.player.depth + (p.bottleAimDepth - p.player.depth) * (t / duration) -- 284
			local x = x0 + vx * t -- 285
			local y = y0 + vy * t - 0.5 * GRAVITY * t * t -- 286
			local pt = self:worldToScreen(x, y, depth) -- 287
			local edge = self:worldToScreen(x + 1.4, y, depth) -- 288
			overlay:drawDot( -- 289
				Vec2(pt.x, pt.y), -- 289
				edge.x - pt.x, -- 289
				Color(246, 220, 152, 224) -- 289
			) -- 289
			i = i + 1 -- 282
		end -- 282
	end -- 282
	local ____end = self:worldToScreen(endX, endY, p.bottleAimDepth) -- 291
	local radius = self:worldToScreen(endX + 9, endY, p.bottleAimDepth).x - ____end.x -- 292
	overlay:drawEllipse( -- 293
		Vec2(____end.x, ____end.y), -- 293
		radius, -- 293
		radius * 0.27, -- 293
		Color(246, 220, 152, 190) -- 293
	) -- 293
end -- 270
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 296
	if opacity == nil then -- 296
		opacity = 1 -- 296
	end -- 296
	local surface = self.shadows[key] -- 297
	if surface == nil then -- 297
		do -- 297
			local function ____catch() -- 297
				return true -- 309
			end -- 309
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 309
				local content = DrawNode() -- 300
				content:drawCircle( -- 301
					Vec2(0, 0), -- 301
					50, -- 301
					Color(8, 10, 14, 138) -- 301
				) -- 301
				local created = Surface3D( -- 302
					content, -- 302
					Size(1, 1), -- 302
					Size(100, 100) -- 302
				) -- 302
				if created == nil then -- 302
					return true -- 303
				end -- 303
				surface = created -- 304
				surface.angles = Vec3(90, 0, 0) -- 305
				self.root:addChild(surface) -- 306
				self.shadows[key] = surface -- 307
			end) -- 307
			if not ____try then -- 307
				____hasReturned, ____returnValue = ____catch() -- 307
			end -- 307
			if ____hasReturned then -- 307
				return ____returnValue -- 299
			end -- 299
		end -- 299
	end -- 299
	surface.visible = true -- 312
	surface.content.opacity = opacity -- 313
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 314
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 315
end -- 296
function Xiaoman3DScene.prototype.updateCamera(self, p, cam, w, h, vp) -- 318
	self.fullW = View.size.width -- 319
	self.fullH = View.size.height -- 320
	self.stageX = vp.stageX -- 321
	self.stageY = vp.stageY -- 322
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 323
	local baseDist = p.room.key == "village" and 3.9 or (p.room.key == "tower" and 4.1 or 4.25) -- 326
	local riseRatio = p.room.key == "village" and 0.16 or 0.21 -- 327
	local baseTargetY = p.room.key == "village" and 0.68 or 0.82 -- 328
	local stageAspect = w / math.max(1, h) -- 330
	local aspectComp = stageAspect < 16 / 9 and math.max( -- 331
		0.82, -- 332
		math.min(1, stageAspect / (16 / 9)) -- 332
	) or 1 -- 332
	local distance = baseDist / (cam.zoom * aspectComp) * self.fullH / h -- 334
	local rise = distance * riseRatio -- 335
	local length = math.sqrt(distance * distance + rise * rise) -- 336
	self.pitchSin = rise / length -- 337
	self.pitchCos = distance / length -- 338
	local offsetX = (vp.stageX + w / 2 - self.fullW / 2) * length / self.focal -- 340
	local offsetY = (vp.stageY + h / 2 - self.fullH / 2) * length / self.focal -- 341
	local ____opt_0 = p.room.story -- 341
	local towerDoor = ____opt_0 and ____opt_0.tower -- 342
	local focusWorldX = cam.x / 100 -- 343
	if towerDoor ~= nil then -- 343
		local doorX = towerDoor.doorX -- 345
		local across = math.max( -- 347
			0, -- 347
			math.min(1, (p.player.x - doorX) / 95) -- 347
		) -- 347
		focusWorldX = (p.player.x + doorX) / 200 + 0.74 * across -- 348
	end -- 348
	local tx = focusWorldX - offsetX -- 350
	local ty = baseTargetY + (cam.y - 82) * 0.0045 - offsetY * self.pitchCos -- 351
	local tz = -p.player.depth * 0.0035 + offsetY * self.pitchSin -- 353
	self.cameraX = tx -- 355
	self.cameraY = ty + rise -- 356
	self.cameraZ = tz + distance -- 357
	self.camera:lookAt( -- 358
		Vec3(self.cameraX, self.cameraY, self.cameraZ), -- 358
		Vec3(tx, ty, tz) -- 358
	) -- 358
end -- 318
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 361
	if depth == nil then -- 361
		depth = 0 -- 361
	end -- 361
	local dx = x / 100 - self.cameraX -- 362
	local dy = y / 100 - self.cameraY -- 363
	local dz = -depth / 100 - self.cameraZ -- 364
	local forward = -dy * self.pitchSin - dz * self.pitchCos -- 365
	return {x = self.fullW / 2 + dx * self.focal / forward - self.stageX, y = self.fullH / 2 + (dy * self.pitchCos - dz * self.pitchSin) * self.focal / forward - self.stageY} -- 366
end -- 361
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 372
	if depth == nil then -- 372
		local ____opt_2 = self.p -- 372
		depth = ____opt_2 and ____opt_2.player.depth or 0 -- 372
	end -- 372
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 373
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 374
	local rayY = v * self.pitchCos - self.pitchSin -- 375
	local rayZ = -v * self.pitchSin - self.pitchCos -- 376
	local z = -depth / 100 -- 377
	local t = (z - self.cameraZ) / rayZ -- 378
	return {x = (self.cameraX + u * t) * 100, y = (self.cameraY + rayY * t) * 100} -- 379
end -- 372
function Xiaoman3DScene.prototype.getDebugState(self) -- 428
	local v3 = getView3D() -- 429
	local stats = v3.stats -- 430
	return { -- 431
		active = self.active, -- 432
		room = self.room, -- 433
		actor = self.actor:getDebugState(self.p), -- 434
		entities = self.entities:getDebugState(), -- 435
		cameraPos = {x = self.cameraX, y = self.cameraY, z = self.cameraZ}, -- 436
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 437
		visibleModels = stats ~= nil and stats.visibleModels or 0 -- 438
	} -- 438
end -- 428
return ____exports -- 428