-- [ts]: lights3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color3 = ____Dora.Color3 -- 11
local DirectionalLight3D = ____Dora.DirectionalLight3D -- 11
local Director = ____Dora.Director -- 11
local PointLight3D = ____Dora.PointLight3D -- 11
local Vec3 = ____Dora.Vec3 -- 11
local ____play = require("Script.watch.play") -- 12
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 12
local ____depth = require("Script.watch.depth") -- 13
local U2M = ____depth.U2M -- 13
local ____platform = require("Script.watch.platform") -- 14
local isMobilePlatform = ____platform.isMobilePlatform -- 14
local function getView3D() -- 24
	return Director.entry -- 25
end -- 24
local function clamp01(v) -- 28
	if v <= 0 then -- 28
		return 0 -- 29
	end -- 29
	if v >= 1 then -- 29
		return 1 -- 30
	end -- 30
	return v -- 31
end -- 28
local function lerp(a, b, t) -- 34
	return a + (b - a) * t -- 35
end -- 34
local function lerpColor3(c0, c1, t) -- 38
	local k = clamp01(t) -- 39
	local r0 = (c0 & 4294967295) >> 16 & 255 -- 40
	local g0 = (c0 & 4294967295) >> 8 & 255 -- 41
	local b0 = c0 & 255 -- 42
	local r1 = (c1 & 4294967295) >> 16 & 255 -- 43
	local g1 = (c1 & 4294967295) >> 8 & 255 -- 44
	local b1 = c1 & 255 -- 45
	local r = math.floor(lerp(r0, r1, k) + 0.5) -- 46
	local g = math.floor(lerp(g0, g1, k) + 0.5) -- 47
	local b = math.floor(lerp(b0, b1, k) + 0.5) -- 48
	return Color3(r << 16 | g << 8 | b) -- 49
end -- 38
____exports.World3DLightRig = __TS__Class() -- 52
local World3DLightRig = ____exports.World3DLightRig -- 52
World3DLightRig.name = "World3DLightRig" -- 52
function World3DLightRig.prototype.____constructor(self, root) -- 59
	self.ptLights = {} -- 55
	self.envConfigured = false -- 56
	self.time = 0 -- 57
	self.keyLight = DirectionalLight3D() -- 60
	self.keyLight.color = Color3(10138840) -- 61
	self.keyLight.intensity = 2.6 -- 62
	self.keyLight.angleX = -46 -- 63
	self.keyLight.angleY = -28 -- 64
	self.keyLight.castShadow = true -- 65
	self.keyLight.shadowBias = 0.0022 -- 66
	self.keyLight.shadowNormalBias = 0.032 -- 67
	self.keyLight.shadowSoftness = 1.6 -- 68
	root:addChild(self.keyLight) -- 69
	self.fillLight = DirectionalLight3D() -- 71
	self.fillLight.color = Color3(3820912) -- 72
	self.fillLight.intensity = 0.85 -- 73
	self.fillLight.angleX = -24 -- 74
	self.fillLight.angleY = 148 -- 75
	self.fillLight.castShadow = false -- 76
	root:addChild(self.fillLight) -- 77
	local i = 0 -- 79
	do -- 79
		i = 0 -- 80
		while i < 4 do -- 80
			local pt = PointLight3D() -- 81
			pt.color = Color3(16757860) -- 82
			pt.intensity = 0 -- 83
			pt.range = 4 -- 84
			pt.visible = false -- 85
			root:addChild(pt) -- 86
			local ____self_ptLights_0 = self.ptLights -- 86
			____self_ptLights_0[#____self_ptLights_0 + 1] = pt -- 87
			i = i + 1 -- 80
		end -- 80
	end -- 80
end -- 59
function World3DLightRig.prototype.ensureEnvironment(self) -- 91
	if self.envConfigured then -- 91
		return -- 92
	end -- 92
	local v3 = getView3D() -- 93
	if v3.setEnvironmentMap ~= nil then -- 93
		v3:setEnvironmentMap("") -- 95
	end -- 95
	v3.shadowMapSize = isMobilePlatform() and 512 or 1024 -- 97
	self.envConfigured = true -- 98
end -- 91
function World3DLightRig.prototype.restoreEnvironment(self) -- 101
	if not self.envConfigured then -- 101
		return -- 102
	end -- 102
	local v3 = getView3D() -- 103
	if v3.setEnvironmentIntensity ~= nil then -- 103
		v3:setEnvironmentIntensity(1, 1, 1) -- 105
	end -- 105
	self.envConfigured = false -- 107
end -- 101
function World3DLightRig.prototype.hide(self) -- 110
	self.keyLight.visible = false -- 111
	self.fillLight.visible = false -- 112
	for ____, pt in ipairs(self.ptLights) do -- 113
		pt.visible = false -- 114
	end -- 114
	self:restoreEnvironment() -- 116
end -- 110
function World3DLightRig.prototype.setPoint(self, idx, x, y, z, colorHex, intensity, range) -- 119
	local pt = self.ptLights[idx + 1] -- 120
	if pt == nil then -- 120
		return -- 121
	end -- 121
	if intensity <= 0.01 then -- 121
		pt.visible = false -- 123
		pt.intensity = 0 -- 124
		return -- 125
	end -- 125
	pt.visible = true -- 127
	pt.position = Vec3(x, y, z) -- 128
	pt.color = Color3(colorHex) -- 129
	pt.intensity = intensity -- 130
	pt.range = range -- 131
end -- 119
function World3DLightRig.prototype.updateTitle(self, dt) -- 135
	self:ensureEnvironment() -- 136
	self.time = self.time + math.min( -- 137
		0.05, -- 137
		math.max(0, dt) -- 137
	) -- 137
	self.keyLight.visible = true -- 138
	self.fillLight.visible = true -- 139
	self.keyLight.color = Color3(9349846) -- 141
	self.keyLight.intensity = 2.35 -- 142
	self.keyLight.angleX = -42 -- 143
	self.keyLight.angleY = -36 -- 144
	self.fillLight.color = Color3(3031396) -- 146
	self.fillLight.intensity = 0.72 -- 147
	local flicker = 0.9 + 0.1 * math.sin(self.time * 5.2) + 0.06 * math.sin(self.time * 11.7) -- 149
	self:setPoint( -- 150
		0, -- 150
		5.8, -- 150
		3.6, -- 150
		-9.8, -- 150
		16760936, -- 150
		4.8 * flicker, -- 150
		11 -- 150
	) -- 150
	self:setPoint( -- 151
		1, -- 151
		-1.2, -- 151
		2.3, -- 151
		1.6, -- 151
		16753746, -- 151
		2.4 * flicker, -- 151
		6.5 -- 151
	) -- 151
	self:setPoint( -- 152
		2, -- 152
		-4.5, -- 152
		1.8, -- 152
		-1.2, -- 152
		15233080, -- 152
		1.8 * flicker, -- 152
		7.5 -- 152
	) -- 152
	self:setPoint( -- 153
		3, -- 153
		0, -- 153
		0, -- 153
		0, -- 153
		16777215, -- 153
		0, -- 153
		1 -- 153
	) -- 153
	local v3 = getView3D() -- 155
	if v3.setEnvironmentIntensity ~= nil then -- 155
		v3:setEnvironmentIntensity(0.28, 0.22, 0.92) -- 157
	end -- 157
end -- 135
function World3DLightRig.prototype.updatePlay(self, p, dt, cue, impact, towerLampPos) -- 162
	self:ensureEnvironment() -- 169
	if not p.paused then -- 169
		self.time = self.time + math.min( -- 171
			0.05, -- 171
			math.max(0, dt) -- 171
		) -- 171
	end -- 171
	self.keyLight.visible = true -- 173
	self.fillLight.visible = true -- 174
	local key = p.room.key -- 176
	local ox = p.ox * U2M -- 177
	local px = p.player.x * U2M -- 178
	local py = p.player.y * U2M -- 179
	local pz = -p.player.depth * U2M -- 180
	local flk = 0.92 + 0.08 * math.sin(self.time * 7.4) + 0.05 * math.sin(self.time * 15.1) -- 181
	local diff = 0.34 -- 183
	local spec = 0.24 -- 184
	local exp = 0.96 -- 185
	local heroLightColor = 14411512 -- 188
	local heroLightInt = 1.05 -- 189
	local heroLightRange = 3.2 -- 190
	self:setPoint( -- 193
		2, -- 193
		0, -- 193
		0, -- 193
		0, -- 193
		16777215, -- 193
		0, -- 193
		1 -- 193
	) -- 193
	self:setPoint( -- 194
		3, -- 194
		0, -- 194
		0, -- 194
		0, -- 194
		16777215, -- 194
		0, -- 194
		1 -- 194
	) -- 194
	if key == "tutorial" then -- 194
		self.keyLight.color = Color3(16773596) -- 197
		self.keyLight.intensity = 3.1 -- 198
		self.keyLight.angleX = -48 -- 199
		self.keyLight.angleY = -24 -- 200
		self.fillLight.color = Color3(8954564) -- 201
		self.fillLight.intensity = 1.05 -- 202
		diff = 0.42 -- 203
		spec = 0.28 -- 204
		exp = 1.04 -- 205
		heroLightColor = 16774110 -- 206
		heroLightInt = 0.75 -- 207
	elseif key == "city_night" then -- 207
		local ____opt_1 = p.room.story -- 207
		local gateStory = ____opt_1 and ____opt_1.gate -- 209
		local doorX = gateStory ~= nil and gateStory.doorX * U2M or 125.77 -- 210
		local wounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 211
		self.keyLight.color = Color3(9876190) -- 213
		self.keyLight.intensity = 2.45 -- 214
		self.keyLight.angleX = -46 -- 215
		self.keyLight.angleY = -30 -- 216
		self.fillLight.color = Color3(4865350) -- 217
		self.fillLight.intensity = 0.82 -- 218
		diff = 0.34 -- 219
		spec = 0.24 -- 220
		exp = 0.96 -- 221
		if px < ox + 18.5 then -- 221
			self:setPoint( -- 225
				2, -- 225
				ox + 1.8, -- 225
				1.35, -- 225
				-0.4, -- 225
				16743228, -- 225
				3.4 * flk, -- 225
				7.5 -- 225
			) -- 225
			self:setPoint( -- 226
				3, -- 226
				ox + 12.2, -- 226
				2.5, -- 226
				-1.6, -- 226
				9353456, -- 226
				2.2, -- 226
				8.5 -- 226
			) -- 226
			heroLightColor = 16768962 -- 227
			heroLightInt = 1.05 -- 228
		elseif px < ox + 53.5 then -- 228
			self:setPoint( -- 231
				2, -- 231
				px - 4.2, -- 231
				2.8, -- 231
				-1.8, -- 231
				16745018, -- 231
				3.6 * flk, -- 231
				11 -- 231
			) -- 231
			self:setPoint( -- 232
				3, -- 232
				px + 5.4, -- 232
				2.4, -- 232
				-1.4, -- 232
				16758882, -- 232
				2.8 * flk, -- 232
				9.5 -- 232
			) -- 232
			heroLightColor = 16111282 -- 233
			heroLightInt = 1.15 -- 234
		elseif px < ox + 102.5 then -- 234
			self:setPoint( -- 237
				2, -- 237
				ox + 90, -- 237
				3.1, -- 237
				-0.5, -- 237
				16757852, -- 237
				4.2 * flk, -- 237
				13.5 -- 237
			) -- 237
			self:setPoint( -- 238
				3, -- 238
				ox + 66.5, -- 238
				3.2, -- 238
				-1.6, -- 238
				16749124, -- 238
				3.2 * flk, -- 238
				12 -- 238
			) -- 238
			heroLightColor = 16572604 -- 239
			heroLightInt = 1.1 -- 240
		else -- 240
			local fireBoost = wounded and 1.45 or 1 -- 243
			local imp = cue.gate.behindGateImpulse -- 244
			self:setPoint( -- 245
				2, -- 245
				doorX - 4.6, -- 245
				2.6, -- 245
				-0.6, -- 245
				16736808, -- 245
				(5.2 * fireBoost + imp * 3) * flk, -- 245
				14.5 -- 245
			) -- 245
			self:setPoint( -- 246
				3, -- 246
				doorX + 3.2, -- 246
				3, -- 246
				1.2, -- 246
				8172276, -- 246
				3.2, -- 246
				12 -- 246
			) -- 246
			if cue.gate.active then -- 246
				local m = cue.gate.effectiveMorph -- 248
				diff = 0.34 - 0.08 * m -- 249
				exp = 0.98 - (cue.gate.behindGateSilent and 0.16 or 0.1) * m + imp * 0.06 -- 250
				heroLightColor = 11848944 -- 251
				heroLightInt = 0.92 -- 252
			end -- 252
		end -- 252
	elseif key == "north_road" then -- 252
		local dawnT = clamp01((p.player.x - (p.ox + 3500)) / 1850) -- 257
		local shelterZone = clamp01(1 - math.abs(p.player.x - (p.ox + 2750)) / 520) -- 258
		self.keyLight.color = lerpColor3(8956124, 16762500, dawnT) -- 260
		self.keyLight.intensity = lerp(2.35, 3.45, dawnT) -- 261
		self.keyLight.angleX = lerp(-44, -26, dawnT) -- 262
		self.keyLight.angleY = lerp(-32, 48, dawnT) -- 263
		self.fillLight.color = lerpColor3(3821432, 8811628, dawnT) -- 265
		self.fillLight.intensity = lerp(0.8, 1.15, dawnT) -- 266
		diff = lerp(0.32, 0.44, dawnT) + shelterZone * 0.05 -- 268
		spec = lerp(0.22, 0.3, dawnT) -- 269
		exp = lerp(0.94, 1.08, dawnT) + shelterZone * 0.04 -- 270
		if shelterZone > 0.05 then -- 270
			self:setPoint( -- 273
				2, -- 273
				ox + 50.4, -- 273
				2.2, -- 273
				-0.4, -- 273
				16756306, -- 273
				5.2 * shelterZone * flk, -- 273
				11.5 -- 273
			) -- 273
			self:setPoint( -- 274
				3, -- 274
				ox + 55.6, -- 274
				2, -- 274
				-0.8, -- 274
				16751688, -- 274
				3 * shelterZone * flk, -- 274
				8.5 -- 274
			) -- 274
		else -- 274
			self:setPoint( -- 276
				2, -- 276
				px + 6.5, -- 276
				2.6, -- 276
				-1.6, -- 276
				dawnT > 0.4 and 16758896 or 16746556, -- 276
				2.6 * flk, -- 276
				10.5 -- 276
			) -- 276
			self:setPoint( -- 277
				3, -- 277
				px - 5.5, -- 277
				2.4, -- 277
				1.4, -- 277
				8037596, -- 277
				1.5, -- 277
				9 -- 277
			) -- 277
		end -- 277
		heroLightColor = dawnT > 0.5 and 16770244 or 13951736 -- 279
		heroLightInt = 1 -- 280
	elseif key == "outside" then -- 280
		local memW = math.sin(clamp01(cue.outside.clothMemoryT) * math.pi) -- 283
		self.keyLight.color = lerpColor3(8167632, 15909512, memW * 0.65) -- 284
		self.keyLight.intensity = 2.15 + memW * 0.7 -- 285
		self.keyLight.angleX = -46 -- 286
		self.keyLight.angleY = -28 -- 287
		self.fillLight.color = Color3(2899032) -- 288
		self.fillLight.intensity = 0.72 -- 289
		diff = 0.28 + memW * 0.1 -- 291
		spec = 0.2 + memW * 0.06 -- 292
		exp = 0.88 + memW * 0.14 -- 293
		heroLightColor = memW > 0.1 and 16765594 or 11059940 -- 294
		heroLightInt = 0.9 + memW * 0.55 -- 295
		local cartX = p.cartAxle * U2M -- 297
		self:setPoint( -- 298
			2, -- 298
			cartX - 0.5, -- 298
			2.6, -- 298
			0.4, -- 298
			16754770, -- 298
			(1.2 + memW * 4.4) * flk, -- 298
			6.5 -- 298
		) -- 298
		self:setPoint( -- 299
			3, -- 299
			ox + 22.8, -- 299
			3.2, -- 299
			-3.5, -- 299
			16760934, -- 299
			2.2 * flk, -- 299
			9.5 -- 299
		) -- 299
	elseif key == "village" then -- 299
		local underTable = p.player.crouch and p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 302
		self.keyLight.color = Color3(8957660) -- 303
		self.keyLight.intensity = underTable and 1.85 or 2.15 -- 304
		self.keyLight.angleX = -52 -- 305
		self.keyLight.angleY = -22 -- 306
		self.fillLight.color = Color3(2108224) -- 307
		self.fillLight.intensity = 0.58 -- 308
		diff = underTable and 0.22 or 0.26 -- 310
		spec = 0.18 -- 311
		exp = underTable and 0.8 or 0.85 -- 312
		heroLightColor = 10270940 -- 313
		heroLightInt = underTable and 0.55 or 0.82 -- 314
		heroLightRange = 2.4 -- 315
		local sx = p.scavX * U2M -- 318
		local sz = -p.scavDepth * U2M -- 319
		self:setPoint( -- 320
			2, -- 320
			sx + 0.35, -- 320
			1.35, -- 320
			sz + 0.2, -- 320
			16753740, -- 320
			3.8 * flk, -- 320
			6.8 -- 320
		) -- 320
		self:setPoint( -- 321
			3, -- 321
			ox + 10.6, -- 321
			1.6, -- 321
			0, -- 321
			10273004, -- 321
			1.6, -- 321
			5.5 -- 321
		) -- 321
	elseif key == "forest" then -- 321
		local dawn = clamp01((p.player.x - (p.ox + 1100)) / 360) -- 324
		self.keyLight.color = lerpColor3(6586546, 15250044, dawn) -- 325
		self.keyLight.intensity = lerp(1.95, 2.95, dawn) -- 326
		self.keyLight.angleX = lerp(-50, -32, dawn) -- 327
		self.keyLight.angleY = lerp(-34, 24, dawn) -- 328
		self.fillLight.color = lerpColor3(2042690, 6056056, dawn) -- 329
		self.fillLight.intensity = lerp(0.56, 0.92, dawn) -- 330
		diff = lerp(0.24, 0.38, dawn) -- 332
		spec = lerp(0.18, 0.28, dawn) -- 333
		exp = lerp(0.84, 1.02, dawn) -- 334
		heroLightColor = dawn > 0.4 and 15912868 or 10138842 -- 335
		heroLightInt = 0.88 -- 336
		self:setPoint( -- 338
			2, -- 338
			ox + 23.4, -- 338
			1.45, -- 338
			-1.35, -- 338
			16758878, -- 338
			3.4 * flk, -- 338
			7.5 -- 338
		) -- 338
		self:setPoint( -- 339
			3, -- 339
			ox + 28.5, -- 339
			4.2, -- 339
			-5.5, -- 339
			16761960, -- 339
			(2.2 + dawn * 2.8) * flk, -- 339
			14 -- 339
		) -- 339
	elseif key == "tower" then -- 339
		local isReunion = cue.tower.route == "soldier" -- 341
		local indoors = p.towerDoorOpen or p.phase == "tower-desk" or p.phase == "tower-given" or p.phase == "tower-end" -- 342
		if isReunion then -- 342
			self.keyLight.color = Color3(16766622) -- 345
			self.keyLight.intensity = 3.1 -- 346
			self.keyLight.angleX = -32 -- 347
			self.keyLight.angleY = 38 -- 348
			self.fillLight.color = Color3(8942692) -- 349
			self.fillLight.intensity = 1.05 -- 350
			diff = 0.4 -- 351
			spec = 0.28 -- 352
			exp = 1.08 -- 353
			heroLightColor = 16770236 -- 354
			heroLightInt = 1.1 -- 355
		else -- 355
			local warm = indoors and ((p.phase == "tower-given" or p.phase == "tower-end") and 1 or 0.6) or 0.15 -- 358
			self.keyLight.color = lerpColor3(8692948, 14201996, warm * 0.45) -- 359
			self.keyLight.intensity = 2.2 -- 360
			self.keyLight.angleX = -46 -- 361
			self.keyLight.angleY = -26 -- 362
			self.fillLight.color = Color3(3556446) -- 363
			self.fillLight.intensity = 0.72 -- 364
			diff = 0.3 + warm * 0.08 -- 365
			spec = 0.22 + warm * 0.05 -- 366
			exp = 0.9 + warm * 0.14 -- 367
			heroLightColor = 16768168 -- 368
			heroLightInt = 0.85 -- 369
		end -- 369
		if towerLampPos ~= nil then -- 369
			self:setPoint( -- 372
				2, -- 372
				towerLampPos.x, -- 372
				towerLampPos.y, -- 372
				towerLampPos.z, -- 372
				16757332, -- 372
				towerLampPos.intensity * flk, -- 372
				8.5 -- 372
			) -- 372
		else -- 372
			self:setPoint( -- 374
				2, -- 374
				ox + 11.4, -- 374
				1.5, -- 374
				-0.2, -- 374
				16757332, -- 374
				4.2 * flk, -- 374
				8.5 -- 374
			) -- 374
		end -- 374
		self:setPoint( -- 376
			3, -- 376
			ox + 8.6, -- 376
			2.2, -- 376
			0.8, -- 376
			isReunion and 16765590 or 8562910, -- 376
			1.8, -- 376
			6.5 -- 376
		) -- 376
	elseif key == "museum" then -- 376
		local lt = cue.museum.lampTurnT -- 379
		self.keyLight.color = lerpColor3(12899562, 16765590, lt) -- 380
		self.keyLight.intensity = lerp(1.75, 3.25, lt) -- 381
		self.keyLight.angleX = lerp(-56, -24, lt) -- 382
		self.keyLight.angleY = lerp(12, 68, lt) -- 383
		self.fillLight.color = lerpColor3(3160136, 8811614, lt) -- 384
		self.fillLight.intensity = lerp(0.68, 1.15, lt) -- 385
		diff = lerp(0.28, 0.44, lt) -- 387
		spec = lerp(0.24, 0.32, lt) -- 388
		exp = lerp(0.9, 1.1, lt) -- 389
		heroLightColor = 14477044 -- 390
		heroLightInt = 0.75 -- 391
		self:setPoint( -- 393
			2, -- 393
			ox + 12.6, -- 393
			2.8, -- 393
			-0.3, -- 393
			16773332, -- 393
			4.4, -- 393
			7.2 -- 393
		) -- 393
		self:setPoint( -- 394
			3, -- 394
			ox + 22.8, -- 394
			2.2, -- 394
			-0.8, -- 394
			16762482, -- 394
			1.4 + lt * 6.5, -- 394
			14 -- 394
		) -- 394
	end -- 394
	self:setPoint( -- 398
		1, -- 398
		px, -- 398
		py + 1.35, -- 398
		pz + 0.95, -- 398
		heroLightColor, -- 398
		heroLightInt, -- 398
		heroLightRange -- 398
	) -- 398
	if impact.kegLightT > 0 then -- 398
		local k = clamp01(impact.kegLightT / 0.24) -- 402
		self:setPoint( -- 403
			0, -- 403
			impact.kegLightX * U2M, -- 403
			impact.kegLightY * U2M + 0.6, -- 403
			-impact.kegLightDepth * U2M, -- 403
			16742440, -- 403
			12 * k, -- 403
			13.5 -- 403
		) -- 403
	elseif impact.muzzleFlashT > 0 then -- 403
		local m = clamp01(impact.muzzleFlashT / 0.085) -- 405
		self:setPoint( -- 406
			0, -- 406
			impact.muzzleX * U2M, -- 406
			impact.muzzleY * U2M, -- 406
			-impact.muzzleDepth * U2M + 0.2, -- 406
			16750656, -- 406
			8.5 * m, -- 406
			7.5 -- 406
		) -- 406
	else -- 406
		self:setPoint( -- 408
			0, -- 408
			0, -- 408
			0, -- 408
			0, -- 408
			16777215, -- 408
			0, -- 408
			1 -- 408
		) -- 408
	end -- 408
	local v3 = getView3D() -- 411
	if v3.setEnvironmentIntensity ~= nil then -- 411
		v3:setEnvironmentIntensity(diff, spec, exp) -- 413
	end -- 413
end -- 162
return ____exports -- 162