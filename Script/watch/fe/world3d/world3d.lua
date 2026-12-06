-- [ts]: world3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Color = ____Dora.Color -- 12
local Content = ____Dora.Content -- 12
local Director = ____Dora.Director -- 12
local DrawNode = ____Dora.DrawNode -- 12
local Label = ____Dora.Label -- 12
local Model3D = ____Dora.Model3D -- 12
local Node = ____Dora.Node -- 12
local Node3D = ____Dora.Node3D -- 12
local Rect = ____Dora.Rect -- 12
local Size = ____Dora.Size -- 12
local Surface3D = ____Dora.Surface3D -- 12
local Vec2 = ____Dora.Vec2 -- 12
local Vec3 = ____Dora.Vec3 -- 12
local ____play = require("Script.watch.play") -- 13
local supportGroundY = ____play.supportGroundY -- 13
local ____rooms = require("Script.watch.rooms") -- 14
local FOREST_BUSH_ZONES = ____rooms.FOREST_BUSH_ZONES -- 14
local ____depth = require("Script.watch.depth") -- 15
local U2M = ____depth.U2M -- 15
local ____platform = require("Script.watch.platform") -- 16
local isMobilePlatform = ____platform.isMobilePlatform -- 16
local ____camera3d = require("Script.watch.fe.world3d.camera3d") -- 21
local UniversalCamera3D = ____camera3d.UniversalCamera3D -- 21
local ____lights3d = require("Script.watch.fe.world3d.lights3d") -- 22
local World3DLightRig = ____lights3d.World3DLightRig -- 22
local ____actors3d = require("Script.watch.fe.world3d.actors3d") -- 23
local World3DActorsPool = ____actors3d.World3DActorsPool -- 23
local ____vfx3d = require("Script.watch.fe.world3d.vfx3d") -- 24
local World3DVfxPool = ____vfx3d.World3DVfxPool -- 24
local ____tower3d = require("Script.watch.fe.world3d.tower3d") -- 25
local World3DTowerDirector = ____tower3d.World3DTowerDirector -- 25
local ROOM_CHUNKS = { -- 33
	tutorial = {{paths = {"assets/models3d/maps/tutorial.glb"}, minX = -500, maxX = 2500}}, -- 34
	city_night = {{paths = {"assets/models3d/maps/city_night_a.glb"}, minX = -400, maxX = 1400}, {paths = {"assets/models3d/maps/city_night_b.glb"}, minX = 600, maxX = 3200}, {paths = {"assets/models3d/maps/city_night_c.glb"}, minX = 2300, maxX = 5800}, {paths = {"assets/models3d/maps/city_night_d.glb"}, minX = 4800, maxX = 7600}}, -- 35
	north_road = {{paths = {"assets/models3d/maps/north_road_a.glb"}, minX = -400, maxX = 2400}, {paths = {"assets/models3d/maps/north_road_b.glb"}, minX = 1400, maxX = 4100}, {paths = {"assets/models3d/maps/north_road_c.glb"}, minX = 3100, maxX = 6200}}, -- 41
	outside = {{paths = {"assets/models3d/maps/outside.glb"}, minX = -400, maxX = 1800}}, -- 46
	village = {{paths = {"assets/models3d/maps/village.glb"}, minX = -400, maxX = 1200}}, -- 47
	forest = {{paths = {"assets/models3d/maps/forest.glb"}, minX = -400, maxX = 2200}}, -- 48
	tower = {{paths = {"assets/models3d/maps/tower.glb"}, minX = -400, maxX = 1200}}, -- 49
	museum = {{paths = {"assets/models3d/maps/museum.glb"}, minX = -400, maxX = 2000}} -- 50
} -- 50
local SKY_OUTDOOR_ROOMS = { -- 53
	tutorial = true, -- 54
	city_night = true, -- 55
	north_road = true, -- 56
	outside = true, -- 57
	village = true, -- 58
	forest = true -- 59
} -- 59
local BASIN_DEPTH = -10 -- 62
local BASIN_BASE_HEIGHT = 8 -- 63
local function safeMount(parent, paths) -- 65
	for ____, p in ipairs(paths) do -- 66
		if Content:exist(p) then -- 66
			local mounted -- 68
			do -- 68
				local function ____catch() -- 68
					mounted = nil -- 78
				end -- 78
				local ____try = pcall(function() -- 78
					local m = Model3D(p) -- 70
					if m ~= nil then -- 70
						if m.parent ~= nil then -- 70
							m:removeFromParent(false) -- 72
						end -- 72
						parent:addChild(m) -- 73
						m.visible = false -- 74
						mounted = m -- 75
					end -- 75
				end) -- 75
				if not ____try then -- 75
					____catch() -- 75
				end -- 75
			end -- 75
			if mounted ~= nil then -- 75
				return mounted -- 81
			end -- 81
		end -- 81
	end -- 81
	return nil -- 85
end -- 65
local function rayInterval(origin, slope, low, high) -- 88
	if math.abs(slope) < 0.000001 then -- 88
		return {min = origin >= low and origin <= high and -math.huge or math.huge, max = math.huge} -- 90
	end -- 90
	local first = (low - origin) / slope -- 92
	local last = (high - origin) / slope -- 93
	return { -- 94
		min = math.min(first, last), -- 94
		max = math.max(first, last) -- 94
	} -- 94
end -- 88
____exports.World3DScene = __TS__Class() -- 97
local World3DScene = ____exports.World3DScene -- 97
World3DScene.name = "World3DScene" -- 97
function World3DScene.prototype.____constructor(self, host) -- 138
	self.root = Node3D() -- 98
	self.mapRoot = Node3D() -- 99
	self.propRoot = Node3D() -- 100
	self.cam3d = __TS__New(UniversalCamera3D, "watch-3d-main") -- 102
	self.active = false -- 109
	self.mode = "none" -- 110
	self.loadedRoom = "" -- 111
	self.loadedChunks = {} -- 112
	self.cartAnim = "" -- 118
	self.museumPlaqueReady = false -- 127
	self.kegModels = {} -- 129
	self.pickupModels = {} -- 130
	self.dynamicSolidModels = {} -- 131
	self.bushModels = {} -- 132
	self.shadows = {} -- 133
	self.time = 0 -- 136
	self.boundScreenRay3D = function(____, sx, sy) -- 716
		return self.cam3d:screenRay3D(sx, sy) -- 717
	end -- 716
	self.villageBottlePoint = function(____, sx, sy) -- 720
		local p = self.p -- 721
		local mid = self:screenToWorld(sx, sy, 0) -- 722
		local far = self:screenToWorld(sx, sy, 100) -- 723
		local dx = (far.x - mid.x) / 100 -- 724
		local dy = (far.y - mid.y) / 100 -- 725
		local depth = dy < -0.000001 and math.max( -- 726
			-200, -- 726
			math.min(200, -mid.y / dy) -- 726
		) or 200 -- 726
		local height = 0 -- 727
		local hitBasin = false -- 728
		local brickX = p.room.brickX -- 729
		if brickX ~= nil then -- 729
			local xs = rayInterval(mid.x, dx, brickX, p.room.maxX) -- 731
			local ys = rayInterval(mid.y, dy, 0, 2) -- 732
			local near = math.max(-95, xs.min, ys.min) -- 733
			if near <= math.min(95, xs.max, ys.max, depth) + 0.000001 then -- 733
				depth = near -- 735
				height = math.max( -- 736
					0, -- 736
					math.min(2, mid.y + dy * depth) -- 736
				) -- 736
			end -- 736
		end -- 736
		local bx = p.room.basinX -- 739
		if bx ~= nil then -- 739
			local ox = mid.x - bx -- 741
			local a = dx * dx + 1 -- 742
			local b = ox * dx - BASIN_DEPTH -- 743
			local function intersectBasin(radius, bottom, top) -- 744
				local disc = b * b - a * (ox * ox + BASIN_DEPTH * BASIN_DEPTH - radius * radius) -- 745
				if disc < 0 then -- 745
					return -- 746
				end -- 746
				local span = math.sqrt(disc) -- 747
				local ys = rayInterval(mid.y, dy, bottom, top) -- 748
				local near = math.max((-b - span) / a, ys.min) -- 749
				if near <= math.min((-b + span) / a, ys.max, depth) + 0.000001 then -- 749
					depth = near -- 751
					height = math.max( -- 752
						bottom, -- 752
						math.min(top, mid.y + dy * depth) -- 752
					) -- 752
					hitBasin = true -- 753
				end -- 753
			end -- 744
			intersectBasin(22, 0, 12) -- 756
			intersectBasin(19, BASIN_BASE_HEIGHT, BASIN_BASE_HEIGHT + 13) -- 757
		end -- 757
		return {x = mid.x + dx * depth, y = height, depth = depth, hitBasin = hitBasin} -- 759
	end -- 720
	self.camera = self.cam3d.camera -- 139
	Director.entry:addChild(self.root) -- 140
	self.root:addChild(self.mapRoot) -- 141
	self.root:addChild(self.propRoot) -- 142
	self.root.visible = false -- 143
	self.lights = __TS__New(World3DLightRig, self.root) -- 145
	self.actors = __TS__New(World3DActorsPool, self.root) -- 146
	self.vfx = __TS__New(World3DVfxPool, self.root) -- 147
	self.tower = __TS__New(World3DTowerDirector, self.root) -- 148
	host:onCleanup(function() -- 150
		self:hide() -- 151
		self.root:removeFromParent() -- 152
	end) -- 150
end -- 138
function World3DScene.prototype.ensureActive(self) -- 156
	if not self.active then -- 156
		Director:pushCamera(self.camera) -- 158
		self.active = true -- 159
	end -- 159
	self.root.visible = true -- 161
end -- 156
function World3DScene.prototype.getDebugState(self) -- 164
	local loaded = 0 -- 165
	for ____, c in ipairs(self.loadedChunks) do -- 166
		if c.model ~= nil then -- 166
			loaded = loaded + 1 -- 167
		end -- 167
	end -- 167
	return {active = self.active, mode = self.mode, room = self.loadedRoom, chunks = loaded} -- 169
end -- 164
function World3DScene.prototype.hide(self) -- 177
	if self.p ~= nil then -- 177
		self.p.bottleMapper = nil -- 179
		self.p.rayMapper = nil -- 180
	end -- 180
	self.mode = "none" -- 182
	self.root.visible = false -- 183
	self.lights:hide() -- 184
	self.actors:hide() -- 185
	self.vfx:hideAll() -- 186
	self.tower:hide() -- 187
	self:hideAllProps() -- 188
	if self.titleModel ~= nil then -- 188
		self.titleModel.visible = false -- 189
	end -- 189
	if self.skyBeaconModel ~= nil then -- 189
		self.skyBeaconModel.visible = false -- 190
	end -- 190
	self.cam3d:reset() -- 191
	if self.active then -- 191
		Director:removeCamera(self.camera) -- 193
		self.active = false -- 194
	end -- 194
end -- 177
function World3DScene.prototype.clearMapChunks(self) -- 198
	for ____, c in ipairs(self.loadedChunks) do -- 199
		if c.model ~= nil then -- 199
			self.mapRoot:removeChild(c.model) -- 201
		end -- 201
	end -- 201
	self.loadedChunks = {} -- 204
	self.loadedRoom = "" -- 205
end -- 198
function World3DScene.prototype.hideAllProps(self) -- 208
	if self.cartModel ~= nil then -- 208
		self.cartModel.visible = false -- 209
	end -- 209
	if self.gateDoorModel ~= nil then -- 209
		self.gateDoorModel.visible = false -- 210
	end -- 210
	if self.gateWinchModel ~= nil then -- 210
		self.gateWinchModel.visible = false -- 211
	end -- 211
	if self.latchModel ~= nil then -- 211
		self.latchModel.visible = false -- 212
	end -- 212
	if self.basinModel ~= nil then -- 212
		self.basinModel.visible = false -- 213
	end -- 213
	if self.flyingBottleModel ~= nil then -- 213
		self.flyingBottleModel.visible = false -- 214
	end -- 214
	if self.museumVitrineModel ~= nil then -- 214
		self.museumVitrineModel.visible = false -- 215
	end -- 215
	if self.museumLampModel ~= nil then -- 215
		self.museumLampModel.visible = false -- 216
	end -- 216
	if self.museumPlaqueSurface ~= nil then -- 216
		self.museumPlaqueSurface.visible = false -- 217
	end -- 217
	for k in pairs(self.kegModels) do -- 218
		if self.kegModels[k] ~= nil then -- 218
			self.kegModels[k].visible = false -- 218
		end -- 218
	end -- 218
	for k in pairs(self.pickupModels) do -- 219
		if self.pickupModels[k] ~= nil then -- 219
			self.pickupModels[k].visible = false -- 219
		end -- 219
	end -- 219
	for k in pairs(self.dynamicSolidModels) do -- 220
		if self.dynamicSolidModels[k] ~= nil then -- 220
			self.dynamicSolidModels[k].visible = false -- 220
		end -- 220
	end -- 220
	for ____, b in ipairs(self.bushModels) do -- 221
		if b.m ~= nil then -- 221
			b.m.visible = false -- 221
		end -- 221
	end -- 221
	for k in pairs(self.shadows) do -- 222
		self.shadows[k].visible = false -- 222
	end -- 222
end -- 208
function World3DScene.prototype.renderTitle(self, dt, w, h, vp) -- 226
	local safeDt = math.min( -- 227
		0.05, -- 227
		math.max(0, dt) -- 227
	) -- 227
	self.time = self.time + safeDt -- 228
	self:ensureActive() -- 229
	if self.mode ~= "title" then -- 229
		self.mode = "title" -- 232
		self.actors:hide() -- 233
		self.tower:hide() -- 234
		self:hideAllProps() -- 235
		for ____, c in ipairs(self.loadedChunks) do -- 236
			if c.model ~= nil then -- 236
				c.model.visible = false -- 237
			end -- 237
		end -- 237
	end -- 237
	if self.titleModel == nil then -- 237
		self.titleModel = safeMount(self.root, {"assets/models3d/maps/title_diorama.glb", "assets/models3d/maps/city_night_d.glb"}) -- 242
	end -- 242
	if self.titleModel ~= nil then -- 242
		self.titleModel.visible = true -- 248
		self.titleModel.position = Vec3(0, 0, 0) -- 249
	end -- 249
	if self.skyBeaconModel == nil then -- 249
		self.skyBeaconModel = safeMount(self.root, {"assets/models3d/maps/sky_north_beacon.glb"}) -- 252
	end -- 252
	if self.skyBeaconModel ~= nil then -- 252
		self.skyBeaconModel.visible = true -- 255
		self.skyBeaconModel.position = Vec3(0, 0, -14) -- 256
	end -- 256
	self.cam3d:updateTitle(safeDt, w, h, vp) -- 259
	self.lights:updateTitle(safeDt) -- 260
	self.vfx:update( -- 261
		nil, -- 261
		safeDt, -- 261
		self.cam3d:getEye().x, -- 261
		true -- 261
	) -- 261
end -- 226
function World3DScene.prototype.renderPlay(self, p, cam, ev, impact, dt, w, h, vp, cue) -- 265
	self.p = p -- 276
	local safeDt = p.paused and 0 or math.min( -- 277
		0.05, -- 277
		math.max(0, dt) -- 277
	) -- 277
	self.time = self.time + safeDt -- 278
	self:ensureActive() -- 279
	if self.titleModel ~= nil then -- 279
		self.titleModel.visible = false -- 282
	end -- 282
	if self.mode ~= "play" or self.loadedRoom ~= p.room.key then -- 282
		self.mode = "play" -- 285
		self:clearMapChunks() -- 286
		self:hideAllProps() -- 287
		self.actors:resetRoom() -- 288
		self.tower:resetRoom(p) -- 289
		local specs = ROOM_CHUNKS[p.room.key] or ROOM_CHUNKS.city_night -- 290
		for ____, sp in ipairs(specs) do -- 291
			local ____self_loadedChunks_0 = self.loadedChunks -- 291
			____self_loadedChunks_0[#____self_loadedChunks_0 + 1] = { -- 292
				spec = sp, -- 292
				model = safeMount(self.mapRoot, sp.paths) -- 292
			} -- 292
		end -- 292
		self.loadedRoom = p.room.key -- 294
	end -- 294
	local camWorldX = cam.x - p.ox -- 298
	for ____, c in ipairs(self.loadedChunks) do -- 299
		do -- 299
			if c.model == nil then -- 299
				goto __continue76 -- 300
			end -- 300
			local visible = camWorldX >= c.spec.minX - 950 and camWorldX <= c.spec.maxX + 950 -- 301
			c.model.visible = visible -- 302
			if visible then -- 302
				c.model.position = Vec3(p.ox * U2M, 0, 0) -- 304
			end -- 304
		end -- 304
		::__continue76:: -- 304
	end -- 304
	if SKY_OUTDOOR_ROOMS[p.room.key] then -- 304
		if self.skyBeaconModel == nil then -- 304
			self.skyBeaconModel = safeMount(self.root, {"assets/models3d/maps/sky_north_beacon.glb"}) -- 311
		end -- 311
		if self.skyBeaconModel ~= nil then -- 311
			self.skyBeaconModel.visible = true -- 314
			self.skyBeaconModel.position = Vec3(cam.x * U2M, 0, -18.5) -- 315
		end -- 315
	elseif self.skyBeaconModel ~= nil then -- 315
		self.skyBeaconModel.visible = false -- 318
	end -- 318
	local richCue = __TS__ObjectAssign( -- 322
		{}, -- 322
		cue, -- 323
		{tower = __TS__ObjectAssign( -- 322
			{}, -- 324
			cue.tower, -- 324
			{doorOpenFrac = self.tower:getDoorOpenFrac()} -- 324
		)} -- 324
	) -- 324
	self.cam3d:updatePlay( -- 328
		p, -- 328
		cam, -- 328
		safeDt, -- 328
		w, -- 328
		h, -- 328
		vp, -- 328
		richCue -- 328
	) -- 328
	cam.projection = self -- 329
	p.rayMapper = self.boundScreenRay3D -- 330
	if p.room.key == "village" then -- 330
		p.bottleMapper = self.villageBottlePoint -- 332
	else -- 332
		p.bottleMapper = nil -- 334
	end -- 334
	self.actors:setPaused(p.paused) -- 338
	self.tower:setPaused(p.paused) -- 339
	if not p.paused then -- 339
		self.vfx:ingestEvents(ev, p) -- 343
		if ev.playerHit then -- 343
			self.actors:triggerPlayerHitFlash() -- 345
		end -- 345
		if ev.kegExploded then -- 345
			self.cam3d:addShake(0.85) -- 348
		elseif ev.shotFired then -- 348
			self.cam3d:addShake(ev.shotHit and 0.24 or 0.14) -- 350
		end -- 350
	end -- 350
	self.actors:update( -- 355
		p, -- 355
		safeDt, -- 355
		richCue, -- 355
		impact:isHitstopped() -- 355
	) -- 355
	self:updateRoomProps(p, safeDt, richCue) -- 356
	local towerLamp -- 358
	if p.room.key == "tower" then -- 358
		self.tower:update( -- 360
			p, -- 360
			safeDt, -- 360
			richCue.tower.seqElapsed, -- 360
			richCue.tower.route, -- 360
			self.vfx, -- 360
			function(tr) return self.cam3d:addShake(tr) end -- 360
		) -- 360
		towerLamp = self.tower:getLampWorldPos() -- 361
	else -- 361
		self.tower:hide() -- 363
	end -- 363
	self:updateContactShadows(p) -- 366
	self.lights:updatePlay( -- 367
		p, -- 367
		safeDt, -- 367
		richCue, -- 367
		impact, -- 367
		towerLamp -- 367
	) -- 367
	self.vfx:update( -- 368
		p, -- 368
		safeDt, -- 368
		self.cam3d:getEye().x, -- 368
		false -- 368
	) -- 368
end -- 265
function World3DScene.prototype.updateRoomProps(self, p, dt, cue) -- 371
	local key = p.room.key -- 372
	local ox = p.ox * U2M -- 373
	local hasCart = p.room.cart.bodyW > 0 -- 376
	if hasCart then -- 376
		if self.cartModel == nil then -- 376
			self.cartModel = safeMount(self.propRoot, {"assets/models3d/props/cart_red_cloth.glb"}) -- 379
		end -- 379
		if self.cartModel ~= nil then -- 379
			self.cartModel.visible = true -- 382
			self.cartModel.position = Vec3(p.cartAxle * U2M, p.room.cart.baseY * U2M, -(p.room.cart.depth or 0) * U2M) -- 383
			local pushingCart = not p.cartDocked and math.abs(p.player.x - p.cartAxle) < 92 and math.abs(p.player.vx) > 4 -- 384
			local wantAnim = pushingCart and "roll" or "idle" -- 385
			if self.cartAnim ~= wantAnim then -- 385
				self.cartAnim = wantAnim -- 387
				self.cartModel:play(wantAnim, true) -- 388
			end -- 388
		end -- 388
	elseif self.cartModel ~= nil then -- 388
		self.cartModel.visible = false -- 392
	end -- 392
	local ____temp_3 = key == "city_night" -- 396
	if ____temp_3 then -- 396
		local ____opt_1 = p.room.story -- 396
		____temp_3 = (____opt_1 and ____opt_1.gate) ~= nil -- 396
	end -- 396
	if ____temp_3 then -- 396
		local gs = p.room.story.gate -- 397
		if self.gateWinchModel == nil then -- 397
			self.gateWinchModel = safeMount(self.propRoot, {"assets/models3d/props/gate_winch.glb"}) -- 399
		end -- 399
		if self.gateWinchModel ~= nil then -- 399
			self.gateWinchModel.visible = true -- 402
			self.gateWinchModel.position = Vec3(gs.winchX * U2M, 0, 0) -- 403
		end -- 403
		if self.gateDoorModel == nil then -- 403
			self.gateDoorModel = safeMount(self.propRoot, {"assets/models3d/props/gate_door.glb"}) -- 406
		end -- 406
		if self.gateDoorModel ~= nil then -- 406
			self.gateDoorModel.visible = true -- 409
			local liftM = 0 -- 410
			if p.phase == "gate-hold" then -- 410
				liftM = math.min( -- 412
					2.9, -- 412
					p.gateTick / math.max(1, gs.holdTicks) * 2.9 -- 412
				) -- 412
			elseif p.phase == "gate-send" or p.phase == "gate-farewell" then -- 412
				liftM = 2.9 -- 414
			end -- 414
			self.gateDoorModel.position = Vec3(gs.doorX * U2M, liftM, 0) -- 416
			self.gateDoorModel.angles = Vec3(0, 90, 0) -- 417
		end -- 417
	else -- 417
		if self.gateWinchModel ~= nil then -- 417
			self.gateWinchModel.visible = false -- 420
		end -- 420
		if self.gateDoorModel ~= nil then -- 420
			self.gateDoorModel.visible = false -- 421
		end -- 421
	end -- 421
	local kegs = p.kegs or ({}) -- 425
	local seenKegs = {} -- 426
	for ____, keg in ipairs(kegs) do -- 427
		seenKegs[keg.id] = true -- 428
		local km = self.kegModels[keg.id] -- 429
		if km == nil then -- 429
			km = safeMount(self.propRoot, {"assets/models3d/props/powder_keg.glb"}) -- 431
			self.kegModels[keg.id] = km -- 432
		end -- 432
		if km ~= nil then -- 432
			km.visible = not keg.exploded -- 435
			if not keg.exploded then -- 435
				km.position = Vec3(keg.x * U2M, keg.y * U2M, -keg.depth * U2M) -- 437
			end -- 437
		end -- 437
	end -- 437
	for k in pairs(self.kegModels) do -- 441
		if not seenKegs[k] and self.kegModels[k] ~= nil then -- 441
			self.kegModels[k].visible = false -- 443
		end -- 443
	end -- 443
	local seenDyn = {} -- 448
	for ____, s in ipairs(p.room.solids) do -- 449
		do -- 449
			if s.id == nil then -- 449
				goto __continue117 -- 450
			end -- 450
			local isDyn = s.breakable ~= nil or s.hidden == true or s.art == "curtain" or s.art == "board" or s.art == "basket_wall" -- 451
			if not isDyn then -- 451
				goto __continue117 -- 452
			end -- 452
			seenDyn[s.id] = true -- 453
			local state = p.run.props[s.id] -- 454
			local ____temp_4 -- 455
			if state ~= nil then -- 455
				____temp_4 = not state.broken and (not s.hidden or state.revealed == true) -- 455
			else -- 455
				____temp_4 = not s.hidden -- 455
			end -- 455
			local alive = ____temp_4 -- 455
			local dm = self.dynamicSolidModels[s.id] -- 456
			if dm == nil then -- 456
				local paths = (s.art == "board" or s.art == "curtain") and ({"assets/models3d/props/window_shutter.glb", "assets/models3d/props/wooden_barricade.glb"}) or ({"assets/models3d/props/wooden_barricade.glb"}) -- 458
				dm = safeMount(self.propRoot, paths) -- 461
				self.dynamicSolidModels[s.id] = dm -- 462
			end -- 462
			if dm ~= nil then -- 462
				dm.visible = alive -- 465
				if alive then -- 465
					local depthMid = s.depth ~= nil and (s.depth.min + s.depth.max) * 0.5 or 0 -- 467
					dm.position = Vec3((s.x + s.w * 0.5) * U2M, s.y * U2M, -depthMid * U2M) -- 468
				end -- 468
			end -- 468
		end -- 468
		::__continue117:: -- 468
	end -- 468
	for k in pairs(self.dynamicSolidModels) do -- 472
		if not seenDyn[k] and self.dynamicSolidModels[k] ~= nil then -- 472
			self.dynamicSolidModels[k].visible = false -- 474
		end -- 474
	end -- 474
	local pickups = p.pickups or ({}) -- 479
	local seenPick = {} -- 480
	for ____, pk in ipairs(pickups) do -- 481
		seenPick[pk.id] = true -- 482
		local pm = self.pickupModels[pk.id] -- 483
		if pm == nil then -- 483
			local paths = {"assets/models3d/props/pickup_ammo.glb"} -- 485
			if pk.kind == "wood" then -- 485
				paths = {"assets/models3d/props/pickup_wood.glb"} -- 486
			elseif pk.kind == "bell" then -- 486
				paths = {"assets/models3d/props/pickup_bell.glb"} -- 487
			elseif pk.kind == "shield" then -- 487
				paths = {"assets/models3d/props/pickup_shield.glb"} -- 488
			end -- 488
			pm = safeMount(self.propRoot, paths) -- 489
			self.pickupModels[pk.id] = pm -- 490
		end -- 490
		if pm ~= nil then -- 490
			local isTaken = p.run.taken[pk.id] == true -- 493
			pm.visible = not isTaken -- 494
			if not isTaken then -- 494
				local bob = math.sin(self.time * 3.2 + pk.x * 0.05) * 0.06 -- 496
				pm.position = Vec3(pk.x * U2M, pk.y * U2M + 0.24 + bob, -(pk.depth or 0) * U2M) -- 497
				pm.angles = Vec3(0, (self.time * 55 + pk.x) % 360, 0) -- 498
			end -- 498
		end -- 498
	end -- 498
	for k in pairs(self.pickupModels) do -- 502
		if not seenPick[k] and self.pickupModels[k] ~= nil then -- 502
			self.pickupModels[k].visible = false -- 504
		end -- 504
	end -- 504
	if key == "outside" then -- 504
		if self.latchModel == nil then -- 504
			self.latchModel = safeMount(self.propRoot, {"assets/models3d/props/arch_latch.glb"}) -- 511
		end -- 511
		if self.latchModel ~= nil then -- 511
			self.latchModel.visible = true -- 514
			local lifted = p.cartDocked and 0.65 or 0 -- 515
			self.latchModel.position = Vec3(ox + 320 * U2M, (44 + lifted * 52) * U2M, 0) -- 516
		end -- 516
	elseif self.latchModel ~= nil then -- 516
		self.latchModel.visible = false -- 519
	end -- 519
	if key == "village" and p.room.basinX ~= nil then -- 519
		if self.basinModel == nil then -- 519
			self.basinModel = safeMount(self.propRoot, {"assets/models3d/props/iron_basin.glb"}) -- 525
		end -- 525
		if self.basinModel ~= nil then -- 525
			self.basinModel.visible = true -- 528
			self.basinModel.position = Vec3(p.room.basinX * U2M, 0.02, -BASIN_DEPTH * U2M) -- 529
		end -- 529
	elseif self.basinModel ~= nil then -- 529
		self.basinModel.visible = false -- 532
	end -- 532
	if p.bottleFly ~= nil then -- 532
		if self.flyingBottleModel == nil then -- 532
			self.flyingBottleModel = safeMount(self.propRoot, {"assets/models3d/props/ceramic_bottle.glb"}) -- 537
		end -- 537
		if self.flyingBottleModel ~= nil then -- 537
			local bf = p.bottleFly -- 540
			local flyFrac = math.max( -- 541
				0, -- 541
				math.min(1, bf.t / 0.55) -- 541
			) -- 541
			local bDepth = bf.startDepth + (bf.target.depth - bf.startDepth) * flyFrac -- 542
			self.flyingBottleModel.visible = true -- 543
			self.flyingBottleModel.position = Vec3(bf.x * U2M, bf.y * U2M, -bDepth * U2M) -- 544
			self.flyingBottleModel.angles = Vec3(self.time * 420, 0, self.time * 280) -- 545
		end -- 545
	elseif self.flyingBottleModel ~= nil then -- 545
		self.flyingBottleModel.visible = false -- 548
	end -- 548
	if key == "forest" then -- 548
		local bi = 0 -- 553
		do -- 553
			bi = 0 -- 554
			while bi < #FOREST_BUSH_ZONES do -- 554
				local bz = FOREST_BUSH_ZONES[bi + 1] -- 555
				if self.bushModels[bi + 1] == nil then -- 555
					self.bushModels[bi + 1] = {m = safeMount(self.propRoot, {"assets/models3d/props/bush_clump.glb"})} -- 557
				end -- 557
				local bm = self.bushModels[bi + 1].m -- 559
				if bm ~= nil then -- 559
					bm.visible = true -- 561
					local cx = (bz.x0 + bz.x1) * 0.5 -- 562
					local cz = (bz.depth.min + bz.depth.max) * 0.5 -- 563
					bm.position = Vec3((p.ox + cx) * U2M, 0, -cz * U2M) -- 564
					bm.scale = Vec3((bz.x1 - bz.x0) * U2M / 1.8, 1, 1) -- 565
				end -- 565
				bi = bi + 1 -- 554
			end -- 554
		end -- 554
	else -- 554
		for ____, b in ipairs(self.bushModels) do -- 569
			if b.m ~= nil then -- 569
				b.m.visible = false -- 569
			end -- 569
		end -- 569
	end -- 569
	if key == "museum" then -- 569
		if self.museumVitrineModel == nil then -- 569
			self.museumVitrineModel = safeMount(self.propRoot, {"assets/models3d/props/museum_vitrine.glb"}) -- 575
		end -- 575
		if self.museumVitrineModel ~= nil then -- 575
			self.museumVitrineModel.visible = true -- 578
			self.museumVitrineModel.position = Vec3(ox + 12.6, 0, -0.45) -- 579
		end -- 579
		if self.museumLampModel == nil then -- 579
			self.museumLampModel = safeMount(self.propRoot, {"assets/models3d/props/museum_lamp.glb"}) -- 582
		end -- 582
		if self.museumLampModel ~= nil then -- 582
			self.museumLampModel.visible = true -- 585
			self.museumLampModel.position = Vec3(ox + 21.2, 0.85, -0.55) -- 586
			self.museumLampModel.angles = Vec3(0, -15 + cue.museum.lampTurnT * 105, 0) -- 587
		end -- 587
		self:ensureMuseumPlaque() -- 589
		if self.museumPlaqueSurface ~= nil then -- 589
			self.museumPlaqueSurface.visible = true -- 591
			self.museumPlaqueSurface.position = Vec3(ox + 8.1, 1.95, -2.12) -- 592
		end -- 592
	else -- 592
		if self.museumVitrineModel ~= nil then -- 592
			self.museumVitrineModel.visible = false -- 595
		end -- 595
		if self.museumLampModel ~= nil then -- 595
			self.museumLampModel.visible = false -- 596
		end -- 596
		if self.museumPlaqueSurface ~= nil then -- 596
			self.museumPlaqueSurface.visible = false -- 597
		end -- 597
	end -- 597
	local ____ = dt -- 597
end -- 371
function World3DScene.prototype.ensureMuseumPlaque(self) -- 603
	if self.museumPlaqueReady then -- 603
		return -- 604
	end -- 604
	self.museumPlaqueReady = true -- 605
	local mobile = isMobilePlatform() -- 606
	local texScale = mobile and 0.5 or 1 -- 607
	local pw = 880 -- 608
	local ph = 308 -- 609
	local root2d -- 610
	do -- 610
		local function ____catch() -- 610
			if root2d ~= nil then -- 610
				root2d:cleanup() -- 648
			end -- 648
		end -- 648
		local ____try = pcall(function() -- 648
			root2d = Node() -- 612
			root2d.size = Size(pw, ph) -- 613
			root2d.scaleX = texScale -- 614
			root2d.scaleY = texScale -- 615
			local draw = DrawNode() -- 616
			draw:drawRect( -- 617
				Rect(0, 0, pw, ph), -- 617
				Color(24, 28, 36, 245) -- 617
			) -- 617
			draw:drawRect( -- 618
				Rect(12, 12, pw - 24, ph - 24), -- 618
				Color(32, 37, 46, 250) -- 618
			) -- 618
			draw:drawSegment( -- 619
				Vec2(42, ph - 76), -- 619
				Vec2(pw - 42, ph - 76), -- 619
				2, -- 619
				Color(198, 162, 108, 180) -- 619
			) -- 619
			root2d:addChild(draw) -- 620
			local function put(sz, txt, y, col) -- 622
				local lb = Label("assets/font/lxgw-neo-zhisong.ttf", sz) -- 623
				if lb ~= nil then -- 623
					lb.text = txt -- 625
					lb.alignment = "Center" -- 626
					lb.color = col -- 627
					lb.anchor = Vec2(0.5, 0.5) -- 628
					lb.position = Vec2(pw * 0.5, y) -- 629
					root2d:addChild(lb) -- 630
				end -- 630
			end -- 622
			put( -- 633
				28, -- 633
				"温州宁村海防史略 · 古今守望", -- 633
				ph - 44, -- 633
				Color(238, 218, 178, 245) -- 633
			) -- 633
			put( -- 634
				21, -- 634
				"明洪武十九年（1386）· 信国公汤和筑宁村所城，戍卒百姓守海御倭", -- 634
				ph - 122, -- 634
				Color(214, 220, 228, 235) -- 634
			) -- 634
			put( -- 635
				21, -- 635
				"近代烽火岁月 · 同一片浙东海岸，宁村军民再立抗战海防线", -- 635
				ph - 178, -- 635
				Color(214, 220, 228, 235) -- 635
			) -- 635
			put( -- 636
				22, -- 636
				"「百年青砖旧，唯向西守望长灯不绝」", -- 636
				ph - 246, -- 636
				Color(242, 198, 128, 240) -- 636
			) -- 636
			local surf = Surface3D( -- 638
				root2d, -- 638
				Size(3.05, 1.56), -- 638
				Size( -- 638
					math.floor(pw * texScale + 0.5), -- 638
					math.floor(ph * texScale + 0.5) -- 638
				) -- 638
			) -- 638
			if surf ~= nil then -- 638
				surf.scale = Vec3(-1, 1, 1) -- 640
				surf.visible = false -- 641
				self.museumPlaqueSurface = surf -- 642
				self.propRoot:addChild(surf) -- 643
			else -- 643
				root2d:cleanup() -- 645
			end -- 645
		end) -- 645
		if not ____try then -- 645
			____catch() -- 645
		end -- 645
	end -- 645
end -- 603
function World3DScene.prototype.updateContactShadows(self, p) -- 652
	for k in pairs(self.shadows) do -- 653
		self.shadows[k].visible = false -- 654
	end -- 654
	local a = p.player -- 656
	if a.alive then -- 656
		local g = supportGroundY(p, a) -- 658
		self:placeShadow( -- 659
			"player", -- 659
			a.x, -- 659
			g, -- 659
			a.depth, -- 659
			a.w * 0.62, -- 659
			14, -- 659
			math.max(0.25, 0.85 - (a.y - g) / 160) -- 659
		) -- 659
	end -- 659
	if not p.childMode and p.partner.alive and not p.carryOn then -- 659
		local g = supportGroundY(p, p.partner) -- 662
		self:placeShadow( -- 663
			"partner", -- 663
			p.partner.x, -- 663
			g, -- 663
			p.partner.depth, -- 663
			16, -- 663
			12, -- 663
			0.78 -- 663
		) -- 663
	end -- 663
	if p.room.scavenger ~= nil then -- 663
		self:placeShadow( -- 666
			"scav", -- 666
			p.scavX, -- 666
			p.room.scavenger.y, -- 666
			p.scavDepth, -- 666
			20, -- 666
			14, -- 666
			0.82 -- 666
		) -- 666
	end -- 666
	if p.room.key == "forest" then -- 666
		self:placeShadow( -- 669
			"dog", -- 669
			p.dogX, -- 669
			0, -- 669
			p.dogDepth, -- 669
			22, -- 669
			11, -- 669
			0.78 -- 669
		) -- 669
	end -- 669
end -- 652
function World3DScene.prototype.placeShadow(self, key, x, y, depth, rx, rz, opacity) -- 673
	local surf = self.shadows[key] -- 674
	if surf == nil then -- 674
		local content -- 676
		do -- 676
			local function ____catch() -- 676
				if content ~= nil then -- 676
					content:cleanup() -- 690
				end -- 690
				return true -- 691
			end -- 691
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 691
				content = DrawNode() -- 678
				content:drawCircle( -- 679
					Vec2(0, 0), -- 679
					50, -- 679
					Color(8, 10, 14, 140) -- 679
				) -- 679
				local created = Surface3D( -- 680
					content, -- 680
					Size(1, 1), -- 680
					Size(64, 64) -- 680
				) -- 680
				if created == nil then -- 680
					content:cleanup() -- 682
					return true -- 683
				end -- 683
				surf = created -- 685
				surf.angles = Vec3(90, 0, 0) -- 686
				self.root:addChild(surf) -- 687
				self.shadows[key] = surf -- 688
			end) -- 688
			if not ____try then -- 688
				____hasReturned, ____returnValue = ____catch() -- 688
			end -- 688
			if ____hasReturned then -- 688
				return ____returnValue -- 677
			end -- 677
		end -- 677
	end -- 677
	surf.visible = true -- 694
	surf.content.opacity = opacity -- 695
	surf.scale = Vec3(rx * U2M * 2, rz * U2M * 2, 1) -- 696
	surf.position = Vec3(x * U2M, (y + 0.8) * U2M, -depth * U2M) -- 697
end -- 673
function World3DScene.prototype.worldToScreen(self, x, y, depth) -- 700
	if depth == nil then -- 700
		depth = 0 -- 700
	end -- 700
	return self.cam3d:worldToScreen(x, y, depth) -- 701
end -- 700
function World3DScene.prototype.worldToScreenEx(self, x, y, depth) -- 704
	if depth == nil then -- 704
		depth = 0 -- 704
	end -- 704
	return self.cam3d:worldToScreenEx(x, y, depth) -- 705
end -- 704
function World3DScene.prototype.screenToWorld(self, x, y, depth) -- 708
	if depth == nil then -- 708
		local ____opt_9 = self.p -- 708
		depth = ____opt_9 and ____opt_9.player.depth or 0 -- 708
	end -- 708
	return self.cam3d:screenToWorld(x, y, depth) -- 709
end -- 708
function World3DScene.prototype.screenRay3D(self, x, y) -- 712
	return self.cam3d:screenRay3D(x, y) -- 713
end -- 712
return ____exports -- 712