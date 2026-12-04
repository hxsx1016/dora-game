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
local ____platform = require("Script.watch.platform") -- 12
local isMobilePlatform = ____platform.isMobilePlatform -- 12
local ____xiaoman3d_actor = require("Script.watch.fe.scenes.xiaoman3d_actor") -- 15
local Xiaoman3DActor = ____xiaoman3d_actor.Xiaoman3DActor -- 15
local ____xiaoman3d_entities = require("Script.watch.fe.scenes.xiaoman3d_entities") -- 16
local BASIN_DEPTH = ____xiaoman3d_entities.BASIN_DEPTH -- 16
local BASIN_BASE_HEIGHT = ____xiaoman3d_entities.BASIN_BASE_HEIGHT -- 16
local Xiaoman3DEntities = ____xiaoman3d_entities.Xiaoman3DEntities -- 16
local ROOM_MODELS = {outside = "assets/xiaoman3d/outside.glb", village = "assets/xiaoman3d/village.glb", forest = "assets/xiaoman3d/forest.glb", tower = "assets/xiaoman3d/tower.glb"} -- 18
local function getView3D() -- 42
	return Director.entry -- 43
end -- 42
local function rayInterval(origin, slope, low, high) -- 46
	if math.abs(slope) < 0.000001 then -- 47
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 48
	end -- 48
	local first = (low - origin) / slope -- 50
	local last = (high - origin) / slope -- 51
	return { -- 52
		min = math.min(first, last), -- 52
		max = math.max(first, last) -- 52
	} -- 52
end -- 46
--- GLB coordinates stay Y-up. Collision and interaction authority stays in rooms.ts/Play.
____exports.Xiaoman3DScene = __TS__Class() -- 56
local Xiaoman3DScene = ____exports.Xiaoman3DScene -- 56
Xiaoman3DScene.name = "Xiaoman3DScene" -- 56
function Xiaoman3DScene.prototype.____constructor(self, host) -- 87
	self.root = Node3D() -- 57
	self.camera = Camera3D("xiaoman-follow") -- 58
	self.room = "" -- 60
	self.active = false -- 61
	self.envConfigured = false -- 62
	self.glow = DrawNode() -- 67
	self.groundFx = DrawNode() -- 69
	self.surfacesReady = false -- 71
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
	self.villageBottlePoint = function(____, sx, sy) -- 382
		local p = self.p -- 383
		local mid = self:screenToWorld(sx, sy, 0) -- 384
		local far = self:screenToWorld(sx, sy, 100) -- 385
		local dx = (far.x - mid.x) / 100 -- 386
		local dy = (far.y - mid.y) / 100 -- 387
		local depth = dy < -0.000001 and math.max( -- 389
			-200, -- 389
			math.min(200, -mid.y / dy) -- 389
		) or 200 -- 389
		local height = 0 -- 390
		local hitBasin = false -- 391
		local brickX = p.room.brickX -- 392
		if brickX ~= nil then -- 393
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 395
			local ys = rayInterval(mid.y, dy, 0, 2) -- 396
			local near = math.max(-90, xs.min, ys.min) -- 397
			if near <= math.min(90, xs.max, ys.max, depth) + 0.000001 then -- 398
				depth = near -- 399
				height = math.max( -- 400
					0, -- 400
					math.min(2, mid.y + dy * depth) -- 400
				) -- 400
			end -- 400
		end -- 400
		local bx = p.room.basinX -- 403
		if bx ~= nil then -- 404
			local ox = mid.x - bx -- 406
			local a = dx * dx + 1 -- 407
			local b = ox * dx - BASIN_DEPTH -- 408
			local function intersectBasin(radius, bottom, top) -- 409
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 410
				if disc < 0 then -- 411
					return -- 411
				end -- 411
				local span = math.sqrt(disc) -- 412
				local ys = rayInterval(mid.y, dy, bottom, top) -- 413
				local near = math.max((-b - span) / a, ys.min) -- 414
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 415
					depth = near -- 416
					height = math.max( -- 417
						bottom, -- 417
						math.min(top, mid.y + dy * depth) -- 417
					) -- 417
					hitBasin = true -- 418
				end -- 418
			end -- 409
			intersectBasin(19, 0, 10) -- 421
			intersectBasin(16.8, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 11.2) -- 422
		end -- 422
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 424
	end -- 382
	Director.entry:addChild(self.root) -- 88
	self.root.visible = false -- 89
	self.actor = __TS__New(Xiaoman3DActor, self.root) -- 91
	self.entities = __TS__New(Xiaoman3DEntities, self.root) -- 92
	host:onCleanup(function() -- 94
		self:hide() -- 95
		self.root:removeFromParent() -- 96
	end) -- 94
end -- 87
function Xiaoman3DScene.prototype.ensureSurfaces(self) -- 101
	if self.surfacesReady then -- 102
		return -- 103
	end -- 103
	self.surfacesReady = true -- 105
	local mobile = isMobilePlatform() -- 106
	local texScale = mobile and 0.5 or 1 -- 107
	do -- 107
		local function ____catch() -- 107
			self.effects = nil -- 126
		end -- 126
		local ____try = pcall(function() -- 126
			local content = Node() -- 111
			content.scaleX = texScale -- 112
			content.scaleY = texScale -- 113
			content:addChild(self.glow) -- 114
			local effects = Surface3D( -- 115
				content, -- 116
				Size(20, 5), -- 117
				Size( -- 118
					math.floor(2000 * texScale + 0.5), -- 118
					math.floor(500 * texScale + 0.5) -- 118
				) -- 118
			) -- 118
			if effects ~= nil then -- 120
				effects.scaleX = -1 -- 121
				self.effects = effects -- 122
				self.root:addChild(effects) -- 123
			end -- 123
		end) -- 123
		if not ____try then -- 123
			____catch() -- 123
		end -- 123
	end -- 123
	do -- 123
		local function ____catch() -- 123
			self.groundSurface = nil -- 147
		end -- 147
		local ____try = pcall(function() -- 147
			local gContent = Node() -- 131
			gContent.scaleX = texScale -- 132
			gContent.scaleY = texScale -- 133
			gContent:addChild(self.groundFx) -- 134
			local gSurf = Surface3D( -- 135
				gContent, -- 136
				Size(20, 4), -- 137
				Size( -- 138
					math.floor(2000 * texScale + 0.5), -- 138
					math.floor(400 * texScale + 0.5) -- 138
				) -- 138
			) -- 138
			if gSurf ~= nil then -- 140
				gSurf.angles = Vec3(90, 0, 0) -- 141
				gSurf.scaleX = -1 -- 142
				self.groundSurface = gSurf -- 143
				self.root:addChild(gSurf) -- 144
			end -- 144
		end) -- 144
		if not ____try then -- 144
			____catch() -- 144
		end -- 144
	end -- 144
end -- 101
function Xiaoman3DScene.prototype.supports(self, p, visualMode) -- 151
	return visualMode == "lowpoly" and ROOM_MODELS[p.room.key] ~= nil -- 152
end -- 151
function Xiaoman3DScene.prototype.configureEnvironment(self) -- 155
	if self.envConfigured then -- 156
		return -- 157
	end -- 157
	local v3 = getView3D() -- 159
	if v3.setEnvironmentMap ~= nil then -- 160
		v3:setEnvironmentMap("") -- 161
	end -- 161
	if v3.setEnvironmentIntensity ~= nil then -- 163
		v3:setEnvironmentIntensity(0.24, 0.18, 1.02) -- 165
	end -- 165
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 167
	self.envConfigured = true -- 168
end -- 155
function Xiaoman3DScene.prototype.restoreEnvironment(self) -- 171
	if not self.envConfigured then -- 172
		return -- 173
	end -- 173
	local v3 = getView3D() -- 175
	if v3.setEnvironmentIntensity ~= nil then -- 176
		v3:setEnvironmentIntensity(1, 1, 1) -- 177
	end -- 177
	self.envConfigured = false -- 179
end -- 171
function Xiaoman3DScene.prototype.hide(self) -- 182
	if self.p ~= nil then -- 183
		self.p.bottleMapper = nil -- 183
	end -- 183
	self.root.visible = false -- 184
	self.actor:hide() -- 185
	self.entities:hide() -- 186
	self:restoreEnvironment() -- 187
	if self.active then -- 188
		Director:removeCamera(self.camera) -- 189
		self.active = false -- 190
	end -- 190
end -- 182
function Xiaoman3DScene.prototype.render(self, p, cam, actors, dt, w, h, vp, overlay) -- 194
	self.p = p -- 195
	local safeDt = p.paused and 0 or dt -- 196
	self.time = self.time + safeDt -- 197
	if self.room ~= p.room.key then -- 199
		if self.model ~= nil then -- 200
			self.root:removeChild(self.model) -- 201
			self.model = nil -- 202
		end -- 202
		local loaded = Model3D(ROOM_MODELS[p.room.key]) -- 204
		if loaded.parent ~= nil then -- 205
			loaded:removeFromParent(false) -- 206
		end -- 206
		self.model = loaded -- 208
		self.root:addChild(loaded) -- 209
		self.room = p.room.key -- 210
	end -- 210
	self:ensureSurfaces() -- 213
	local centerX = (p.room.minX + p.room.maxX) / 2 -- 216
	self.glow.x = -centerX -- 217
	if self.effects ~= nil then -- 218
		self.effects.position = Vec3(centerX / 100, 0, -p.player.depth / 100 + 0.02) -- 219
	end -- 219
	self.groundFx.x = -centerX -- 221
	self.groundFx.y = 0 -- 222
	if self.groundSurface ~= nil then -- 223
		self.groundSurface.position = Vec3(centerX / 100, 0.015, 0) -- 224
	end -- 224
	if self.model ~= nil then -- 227
		self.model.position = Vec3(p.ox / 100, 0, 0) -- 228
	end -- 228
	self:configureEnvironment() -- 231
	if not self.active then -- 232
		Director:pushCamera(self.camera) -- 233
		self.active = true -- 234
	end -- 234
	self.root.visible = true -- 236
	self:updateCamera( -- 238
		p, -- 238
		cam, -- 238
		w, -- 238
		h, -- 238
		vp -- 238
	) -- 238
	cam.projection = self -- 239
	if p.room.key == "village" then -- 240
		p.bottleMapper = self.villageBottlePoint -- 240
	end -- 240
	self.glow:clear() -- 242
	self.groundFx:clear() -- 243
	for key in pairs(self.shadows) do -- 246
		self.shadows[key].visible = false -- 247
	end -- 247
	local a = p.player -- 249
	if a.alive then -- 250
		local ground = actors:supportGroundY(p, a) -- 251
		self:placeShadow( -- 252
			"child", -- 252
			a.x, -- 252
			ground, -- 252
			a.depth, -- 252
			a.w * 0.56, -- 252
			10, -- 252
			math.max(0.24, 0.92 - (a.y - ground) / 170) -- 253
		) -- 253
	end -- 253
	if p.room.scavenger ~= nil then -- 255
		self:placeShadow( -- 256
			"scavenger", -- 256
			p.scavX, -- 256
			p.room.scavenger.y, -- 256
			p.scavDepth, -- 256
			17, -- 256
			10, -- 256
			0.85 -- 256
		) -- 256
	end -- 256
	if p.room.key == "forest" then -- 258
		self:placeShadow( -- 259
			"dog", -- 259
			p.dogX, -- 259
			0, -- 259
			p.dogDepth, -- 259
			20, -- 259
			9, -- 259
			0.82 -- 259
		) -- 259
	end -- 259
	self.actor:update(p, safeDt) -- 263
	self.entities:update( -- 264
		p, -- 264
		safeDt, -- 264
		cam.x, -- 264
		self.glow, -- 264
		self.groundFx, -- 264
		overlay, -- 264
		self -- 264
	) -- 264
	self:drawBottleAimPreview(p, overlay) -- 266
end -- 194
function Xiaoman3DScene.prototype.drawBottleAimPreview(self, p, overlay) -- 269
	if not p.hasBottle or p.aimHold <= 0 or p.bottleAimX < 0 then -- 270
		return -- 271
	end -- 271
	local endX = p.bottleAimX -- 273
	local endY = p.bottleAimY -- 274
	local x0 = p.player.x + (endX >= p.player.x and 10 or -10) -- 275
	local y0 = p.player.y + p.player.h * 0.7 -- 276
	local duration = BOTTLE_FLY_TIME -- 277
	local vx = (endX - x0) / duration -- 278
	local vy = (endY - y0 + 0.5 * GRAVITY * duration * duration) / duration -- 279
	local i = 1 -- 280
	do -- 280
		i = 1 -- 281
		while i <= 18 do -- 281
			local t = i / 18 * duration -- 282
			local depth = p.player.depth + (p.bottleAimDepth - p.player.depth) * (t / duration) -- 283
			local x = x0 + vx * t -- 284
			local y = y0 + vy * t - 0.5 * GRAVITY * t * t -- 285
			local pt = self:worldToScreen(x, y, depth) -- 286
			local edge = self:worldToScreen(x + 1.4, y, depth) -- 287
			overlay:drawDot( -- 288
				Vec2(pt.x, pt.y), -- 288
				edge.x - pt.x, -- 288
				Color(246, 220, 152, 224) -- 288
			) -- 288
			i = i + 1 -- 281
		end -- 281
	end -- 281
	local ____end = self:worldToScreen(endX, endY, p.bottleAimDepth) -- 290
	local radius = self:worldToScreen(endX + 9, endY, p.bottleAimDepth).x - ____end.x -- 291
	overlay:drawEllipse( -- 292
		Vec2(____end.x, ____end.y), -- 292
		radius, -- 292
		radius * 0.27, -- 292
		Color(246, 220, 152, 190) -- 292
	) -- 292
end -- 269
function Xiaoman3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 295
	if opacity == nil then -- 295
		opacity = 1 -- 295
	end -- 295
	local surface = self.shadows[key] -- 296
	if surface == nil then -- 297
		do -- 297
			local function ____catch() -- 297
				return true -- 308
			end -- 308
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 308
				local content = DrawNode() -- 299
				content:drawCircle( -- 300
					Vec2(0, 0), -- 300
					50, -- 300
					Color(8, 10, 14, 138) -- 300
				) -- 300
				local created = Surface3D( -- 301
					content, -- 301
					Size(1, 1), -- 301
					Size(100, 100) -- 301
				) -- 301
				if created == nil then -- 302
					return true -- 302
				end -- 302
				surface = created -- 303
				surface.angles = Vec3(90, 0, 0) -- 304
				self.root:addChild(surface) -- 305
				self.shadows[key] = surface -- 306
			end) -- 306
			if not ____try then -- 306
				____hasReturned, ____returnValue = ____catch() -- 306
			end -- 306
			if ____hasReturned then -- 306
				return ____returnValue -- 298
			end -- 298
		end -- 298
	end -- 298
	surface.visible = true -- 311
	surface.content.opacity = opacity -- 312
	surface.scale = Vec3(rx / 50, rz / 50, 1) -- 313
	surface.position = Vec3(x / 100, (y + 0.7) / 100, -depth / 100) -- 314
end -- 295
function Xiaoman3DScene.prototype.updateCamera(self, p, cam, w, h, vp) -- 317
	self.fullW = View.size.width -- 318
	self.fullH = View.size.height -- 319
	self.stageX = vp.stageX -- 320
	self.stageY = vp.stageY -- 321
	self.focal = self.fullH / (2 * math.tan(View.fieldOfView * math.pi / 360)) -- 322
	local baseDist = p.room.key == "village" and 3.9 or (p.room.key == "tower" and 4.1 or 4.25) -- 325
	local riseRatio = p.room.key == "village" and 0.16 or 0.21 -- 326
	local baseTargetY = p.room.key == "village" and 0.68 or 0.82 -- 327
	local stageAspect = w / math.max(1, h) -- 329
	local aspectComp = stageAspect < 16 / 9 and math.max( -- 330
		0.82, -- 331
		math.min(1, stageAspect / (16 / 9)) -- 331
	) or 1 -- 332
	local distance = baseDist / (cam.zoom * aspectComp) * self.fullH / h -- 333
	local rise = distance * riseRatio -- 334
	local length = math.sqrt(distance * distance + rise * rise) -- 335
	self.pitchSin = rise / length -- 336
	self.pitchCos = distance / length -- 337
	local offsetX = (vp.stageX + w / 2 - self.fullW / 2) * length / self.focal -- 339
	local offsetY = (vp.stageY + h / 2 - self.fullH / 2) * length / self.focal -- 340
	local ____opt_0 = p.room.story -- 341
	local towerDoor = ____opt_0 and ____opt_0.tower -- 341
	local focusWorldX = cam.x / 100 -- 342
	if towerDoor ~= nil then -- 343
		local doorX = towerDoor.doorX -- 344
		local across = math.max( -- 346
			0, -- 346
			math.min(1, (p.player.x - doorX) / 95) -- 346
		) -- 346
		focusWorldX = (p.player.x + doorX) / 200 + 0.74 * across -- 347
	end -- 347
	local tx = focusWorldX - offsetX -- 349
	local ty = baseTargetY + (cam.y - 82) * 0.0045 - offsetY * self.pitchCos -- 350
	local tz = -p.player.depth * 0.0012 + offsetY * self.pitchSin -- 352
	self.cameraX = tx -- 354
	self.cameraY = ty + rise -- 355
	self.cameraZ = tz + distance -- 356
	self.camera:lookAt( -- 357
		Vec3(self.cameraX, self.cameraY, self.cameraZ), -- 357
		Vec3(tx, ty, tz) -- 357
	) -- 357
end -- 317
function Xiaoman3DScene.prototype.worldToScreen(self, x, y, depth) -- 360
	if depth == nil then -- 360
		depth = 0 -- 360
	end -- 360
	local dx = x / 100 - self.cameraX -- 361
	local dy = y / 100 - self.cameraY -- 362
	local dz = -depth / 100 - self.cameraZ -- 363
	local forward = -dy * self.pitchSin - dz * self.pitchCos -- 364
	return {x = self.fullW / 2 + dx * self.focal / forward - self.stageX, y = self.fullH / 2 + (dy * self.pitchCos - dz * self.pitchSin) * self.focal / forward - self.stageY} -- 365
end -- 360
function Xiaoman3DScene.prototype.screenToWorld(self, x, y, depth) -- 371
	if depth == nil then -- 371
		local ____opt_2 = self.p -- 371
		depth = ____opt_2 and ____opt_2.player.depth or 0 -- 371
	end -- 371
	local u = (x + self.stageX - self.fullW / 2) / self.focal -- 372
	local v = (y + self.stageY - self.fullH / 2) / self.focal -- 373
	local rayY = v * self.pitchCos - self.pitchSin -- 374
	local rayZ = -v * self.pitchSin - self.pitchCos -- 375
	local z = -depth / 100 -- 376
	local t = (z - self.cameraZ) / rayZ -- 377
	return {x = (self.cameraX + u * t) * 100, y = (self.cameraY + rayY * t) * 100} -- 378
end -- 371
function Xiaoman3DScene.prototype.getDebugState(self) -- 427
	local v3 = getView3D() -- 428
	local stats = v3.stats -- 429
	return { -- 430
		active = self.active, -- 431
		room = self.room, -- 432
		actor = self.actor:getDebugState(self.p), -- 433
		entities = self.entities:getDebugState(), -- 434
		cameraPos = {x = self.cameraX, y = self.cameraY, z = self.cameraZ}, -- 435
		drawCalls = stats ~= nil and stats.drawCalls or 0, -- 436
		visibleModels = stats ~= nil and stats.visibleModels or 0 -- 437
	} -- 437
end -- 427
return ____exports -- 427
