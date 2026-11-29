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
function Xiaoman3DScene.prototype.____constructor(self, host) -- 87
	self.root = Node3D() -- 58
	self.camera = Camera3D("xiaoman-follow") -- 59
	self.room = "" -- 61
	self.active = false -- 62
	self.envConfigured = false -- 63
	self.glow = DrawNode() -- 68
	self.groundFx = DrawNode() -- 70
	self.shadows = {} -- 72
	self.focal = 1 -- 75
	self.stageX = 0 -- 76
	self.stageY = 0 -- 77
	self.fullW = 1280 -- 78
	self.fullH = 720 -- 79
	self.pitchSin = 0 -- 80
	self.pitchCos = 1 -- 81
	self.cameraX = 0 -- 82
	self.cameraY = 0 -- 83
	self.cameraZ = 0 -- 84
	self.time = 0 -- 85
	self.villageBottlePoint = function(____, sx, sy) -- 336
		local p = self.p -- 337
		local mid = self:screenToWorld(sx, sy, 0) -- 338
		local far = self:screenToWorld(sx, sy, 100) -- 339
		local dx = (far.x - mid.x) / 100 -- 340
		local dy = (far.y - mid.y) / 100 -- 341
		local depth = dy < -0.000001 and math.max( -- 343
			-200, -- 343
			math.min(200, -mid.y / dy) -- 343
		) or 200 -- 343
		local height = 0 -- 344
		local hitBasin = false -- 345
		local brickX = p.room.brickX -- 346
		if brickX ~= nil then -- 346
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 349
			local ys = rayInterval(mid.y, dy, 0, 2) -- 350
			local near = math.max(-90, xs.min, ys.min) -- 351
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 351
				depth = near -- 353
				height = math.max( -- 354
					0, -- 354
					math.min(2, mid.y + dy * depth) -- 354
				) -- 354
			end -- 354
		end -- 354
		local bx = p.room.basinX -- 357
		if bx ~= nil then -- 357
			local ox = mid.x - bx -- 360
			local a = dx * dx + 1 -- 361
			local b = ox * dx - BASIN_DEPTH -- 362
			local function intersectBasin(radius, bottom, top) -- 363
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 364
				if disc < 0 then -- 364
					return -- 365
				end -- 365
				local span = math.sqrt(disc) -- 366
				local ys = rayInterval(mid.y, dy, bottom, top) -- 367
				local near = math.max((-b - span) / a, ys.min) -- 368
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 368
					depth = near -- 370
					height = math.max( -- 371
						bottom, -- 371
						math.min(top, mid.y + dy * depth) -- 371
					) -- 371
					hitBasin = true -- 372
				end -- 372
			end -- 363
			intersectBasin(19, 0, 10) -- 375
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 376
		end -- 376
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 378
	end -- 336
	Director.entry:addChild(self.root) -- 88
	self.root.visible = false -- 89
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 91
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 92
	local content = Node() -- 95
	content:addChild(self.glow) -- 96
	local effects = Surface3D( -- 97
		content, -- 97
		Size(20, 5), -- 97
		Size(2000, 500) -- 97
	) -- 97
	if effects == nil then -- 97
		error("Surface3D effects creation failed") -- 98
	end -- 98
	effects.scaleX = -1 -- 99
	self.effects = effects -- 100
	self.root:addChild(effects) -- 101
	local gContent = Node() -- 104
	gContent:addChild(self.groundFx) -- 105
	local gSurf = Surface3D( -- 106
		gContent, -- 106
		Size(20, 4), -- 106
		Size(2000, 400) -- 106
	) -- 106
	if gSurf == nil then -- 106
		error("Surface3D groundFx creation failed") -- 107
	end -- 107
	gSurf.angles = Vec3(90, 0, 0) -- 108
	gSurf.scaleX = -1 -- 109
	self.groundSurface = gSurf -- 110
	self.root:addChild(gSurf) -- 111
	host:onCleanup(function() -- 113
		self:hide() -- 114
		self.root:removeFromParent() -- 115
	end) -- 113
end -- 87
function Xiaoman3DScene.prototype.supports(self, p, visualMode) -- 119
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 120
end -- 119
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 123
	if self.envConfigured then -- 123
		return -- 125
	end -- 125
	local v3 = getView3D() -- 127
	if v3.setEnvironmentMap ~= nil then -- 127
		v3:setEnvironmentMap("") -- 129
	end -- 129
	if v3.setEnvironmentIntensity ~= nil then -- 129
		v3:setEnvironmentIntensity(0.24, 0.18, 1.02) -- 133
	end -- 133
	v3.shadowMapSize = 1024 -- 135
	self.envConfigured = true -- 136
end -- 123
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 139
	if not self.envConfigured then -- 139
		return -- 141
	end -- 141
	local v3 = getView3D() -- 143
	if v3.setEnvironmentIntensity ~= nil then -- 143
		v3:setEnvironmentIntensity(1, 1, 1) -- 145
	end -- 145
	self.envConfigured = false -- 147
end -- 139
function Xiaoman3DScene.prototype.hide(self) -- 150
	if self.p ~= nil then -- 150
		self.p.bottleMapper = nil -- 151
	end -- 151
	self.root.visible = false -- 152
	self.actor:hide() -- 153
	self.entities:hide() -- 154
	self:restoreEnvironment() -- 155
	if self.active then -- 155
		Director:removeCamera(self.camera) -- 157
		self.active = false -- 158
	end -- 158
end -- 150
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, overlay) -- 162
	self.p = p -- 163
	local safeDt = p.paused and 0 or dt -- 164
	self.time = self.time + safeDt -- 165
	if self.room ~= p.room.key then -- 165
		if self.model ~= nil then -- 165
			self.root:removeChild(self.model) -- 169
			self.model = nil -- 170
		end -- 170
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 172
		if loaded.parent ~= nil then -- 172
			loaded:removeFromParent(false) -- 174
		end -- 174
		self.model = loaded -- 176
		self.root:addChild(loaded) -- 177
		self.room = p.room.key -- 178
	end -- 178
	local centerX = (p.room.minX + p.room.maxX) / 2 -- 182
	self.glow.x = -centerX -- 183
	self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 184
	self.groundFx.x = -centerX -- 185
	self.groundFx.y = 0 -- 186
	self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 187
	if self.model ~= nil then -- 187
		self.model.position = Vec3(p.ox / 100, 0, 0) -- 190
	end -- 190
	self:configureEnvironment() -- 193
	if not self.active then -- 193
		Director:pushCamera(self.camera) -- 195
		self.active = true -- 196
	end -- 196
	self.root.visible = true -- 198
	self:updateCamera( -- 200
		p, -- 200
		cam, -- 200
		w, -- 200
		h, -- 200
		vp -- 200
	) -- 200
	cam.projection = self -- 201
	if p.room.key == "village" then -- 201
		p.bottleMapper = self.villageBottlePoint -- 202
	end -- 202
	self.glow:clear() -- 204
	self.groundFx:clear() -- 205
	for key in pairs(self.shadows) do -- 208
		self.shadows[key].visible = false -- 209
	end -- 209
	local a = p.player -- 211
	if a.alive then -- 211
		local ground = actors:supportGroundY(p, a) -- 213
		self:placeShadow( -- 214
			"child", -- 214
			a.x, -- 214
			ground, -- 214
			a.depth, -- 214
			a.w * 0.56, -- 214
			10, -- 214
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 215
		) -- 215
	end -- 215
	if p.room.scavenger ~= nil then -- 215
		self:placeShadow( -- 218
			"scavenger", -- 218
			p.scavX, -- 218
			p.room.scavenger.y, -- 218
			SCAVENGER_DEPTH, -- 218
			17, -- 218
			10, -- 218
			0.85 -- 218
		) -- 218
	end -- 218
	if p.room.key == "forest" then -- 218
		self:placeShadow( -- 221
			"dog", -- 221
			p.dogX, -- 221
			0, -- 221
			DOG_DEPTH, -- 221
			20, -- 221
			9, -- 221
			0.82 -- 221
		) -- 221
	end -- 221
	self.actor:update(p, safeDt) -- 225
	self.entities:update( -- 226
		p, -- 226
		safeDt, -- 226
		cam.x, -- 226
		self.glow, -- 226
		self.groundFx, -- 226
		overlay, -- 226
		self -- 226
	) -- 226
	self:drawBottleAimPreview(p, overlay) -- 228
end -- 162
function Xiaoman3DScene.prototype.drawBottleAimPreview(self, p, overlay) -- 231
	if not p.hasBottle or p.aimHold <= 0 or p.bottleAimX < 0 then -- 231
		return -- 233
	end -- 233
	local endX = p.bottleAimX -- 235
	local endY = p.bottleAimY -- 236
	local x0 = p.player.x + (endX >= p.player.x and 10 or -10) -- 237
	local y0 = p.player.y + p.player.h * 0.7 -- 238
	local duration = BOTTLE_FLY_TIME -- 239
	local vx = (endX - x0) / duration -- 240
	local vy = (endY - y0 + 0.5 * GRAVITY * duration * duration) / duration -- 241
	local i = 1 -- 242
	do -- 242
		i = 1 -- 243
		while i <= 18 do -- 243
			local t = i / 18 * duration -- 244
			local depth = p.player.depth + (p.bottleAimDepth - p.player.depth) * (t / duration) -- 245
			local x = x0 + vx * t -- 246
			local y = y0 + vy * t - 0.5 * GRAVITY * t * t -- 247
			local pt = self:worldToScreen(x, y, depth) -- 248
			local edge = self:worldToScreen(x + 1.4, y, depth) -- 249
			overlay:drawDot( -- 250
				Vec2(pt.x, pt.y), -- 250
				edge.x - pt.x, -- 250
				Color(246, 220, 152, 224) -- 250
			) -- 250
			i = i + 1 -- 243
		end -- 243
	end -- 243
	local ____end = self:worldToScreen(endX, endY, p.bottleAimDepth) -- 252
	local radius = self:worldToScreen(endX + 9, endY, p.bottleAimDepth).x - ____end.x -- 253
	overlay:drawEllipse( -- 254
		Vec2(____end.x, ____end.y), -- 254
		radius, -- 254
		radius * 0.27, -- 254
		Color(246, 220, 152, 190) -- 254
	) -- 254
end -- 231
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 257
	if opacity == nil then -- 257
		opacity = 1 -- 257
	end -- 257
	local surface = self.shadows[key] -- 258
	if surface == nil then -- 258
		local content = DrawNode() -- 260
		content:drawCircle( -- 261
			Vec2(0, 0), -- 261
			50, -- 261
			Color(8, 10, 14, 138) -- 261
		) -- 261
		local created = Surface3D( -- 262
			content, -- 262
			Size(1, 1), -- 262
			Size(100, 100) -- 262
		) -- 262
		if created == nil then -- 262
			error("Surface3D shadow creation failed") -- 263
		end -- 263
		surface = created -- 264
		surface.angles = Vec3(90, 0, 0) -- 265
		self.root:addChild(surface) -- 266
		self.shadows[key] = surface -- 267
	end -- 267
	surface.visible = true -- 269
	surface.content.opacity = opacity -- 270
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 271
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 272
end -- 257
function Xiaoman3DScene.prototype.updateCamera(self, p, cam, w, h, vp) -- 275
	self.fullW = View.size.width -- 276
	self.fullH = View.size.height -- 277
	self.stageX = vp.stageX -- 278
	self.stageY = vp.stageY -- 279
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 280
	local baseDist = p.room.key == "village" and 3.9 or (p.room.key == "tower" and 4.1 or 4.25) -- 283
	local riseRatio = p.room.key == "village" and 0.16 or 0.21 -- 284
	local baseTargetY = p.room.key == "village" and 0.68 or 0.82 -- 285
	local distance = baseDist / cam.zoom * self.fullH / h -- 287
	local rise = distance * riseRatio -- 288
	local length = math.sqrt(distance * distance + rise * rise) -- 289
	self.pitchSin = rise / length -- 290
	self.pitchCos = distance / length -- 291
	local offsetX = (vp.stageX + w / 2 - self.fullW / 2) * length / self.focal -- 293
	local offsetY = (vp.stageY + h / 2 - self.fullH / 2) * length / self.focal -- 294
	local ____opt_0 = p.room.story -- 294
	local towerDoor = ____opt_0 and ____opt_0.tower -- 295
	local focusWorldX = cam.x / 100 -- 296
	if towerDoor ~= nil then -- 296
		local doorX = towerDoor.doorX -- 298
		local across = math.max( -- 300
			0, -- 300
			math.min(1, (p.player.x - doorX) / 95) -- 300
		) -- 300
		focusWorldX = (p.player.x + doorX) / 200 + 0.74 * across -- 301
	end -- 301
	local tx = focusWorldX - offsetX -- 303
	local ty = baseTargetY + (cam.y - 82) * 0.0045 - offsetY * self.pitchCos -- 304
	local tz = -p.player.depth * 0.0035 + offsetY * self.pitchSin -- 306
	self.cameraX = tx -- 308
	self.cameraY = ty + rise -- 309
	self.cameraZ = tz + distance -- 310
	self.camera:lookAt( -- 311
		Vec3(self.cameraX, self.cameraY, self.cameraZ), -- 311
		Vec3(tx, ty, tz) -- 311
	) -- 311
end -- 275
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 314
	if depth == nil then -- 314
		depth = 0 -- 314
	end -- 314
	local dx = x / 100 - self.cameraX -- 315
	local dy = y / 100 - self.cameraY -- 316
	local dz = -depth / 100 - self.cameraZ -- 317
	local forward = -dy * self.pitchSin - dz * self.pitchCos -- 318
	return {x = self.fullW / 2 + dx * self.focal / forward - self.stageX, y = self.fullH / 2 + (dy * self.pitchCos - dz * self.pitchSin) * self.focal / forward - self.stageY} -- 319
end -- 314
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 325
	if depth == nil then -- 325
		local ____opt_2 = self.p -- 325
		depth = ____opt_2 and ____opt_2.player.depth or 0 -- 325
	end -- 325
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 326
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 327
	local rayY = v * self.pitchCos - self.pitchSin -- 328
	local rayZ = -v * self.pitchSin - self.pitchCos -- 329
	local z = -depth / 100 -- 330
	local t = (z - self.cameraZ) / rayZ -- 331
	return {x = (self.cameraX + u * t) * 100, y = (self.cameraY + rayY * t) * 100} -- 332
end -- 325
function Xiaoman3DScene.prototype.getDebugState(self) -- 381
	local v3 = getView3D() -- 382
	local stats = v3.stats -- 383
	return { -- 384
		active = self.active, -- 385
		room = self.room, -- 386
		actor = self.actor:getDebugState(self.p), -- 387
		entities = self.entities:getDebugState(), -- 388
		cameraPos = {x = self.cameraX, y = self.cameraY, z = self.cameraZ}, -- 389
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 390
		visibleModels = stats ~= nil and stats.visibleModels or 0 -- 391
	} -- 391
end -- 381
return ____exports -- 381