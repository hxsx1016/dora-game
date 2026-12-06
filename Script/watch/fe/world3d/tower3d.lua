-- [ts]: tower3d.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Content = ____Dora.Content -- 11
local DrawNode = ____Dora.DrawNode -- 11
local Label = ____Dora.Label -- 11
local Model3D = ____Dora.Model3D -- 11
local Node = ____Dora.Node -- 11
local Node3D = ____Dora.Node3D -- 11
local Rect = ____Dora.Rect -- 11
local Size = ____Dora.Size -- 11
local Surface3D = ____Dora.Surface3D -- 11
local Vec2 = ____Dora.Vec2 -- 11
local Vec3 = ____Dora.Vec3 -- 11
local ____depth = require("Script.watch.depth") -- 13
local U2M = ____depth.U2M -- 13
local ____platform = require("Script.watch.platform") -- 14
local isMobilePlatform = ____platform.isMobilePlatform -- 14
local ____cinematic_timings = require("Script.watch.fe.cutscenes.cinematic_timings") -- 15
local TOWER_ENDING_TIMINGS = ____cinematic_timings.TOWER_ENDING_TIMINGS -- 15
local FONT_BODY = "assets/font/lxgw-neo-zhisong.ttf" -- 18
local FONT_BRUSH = "assets/font/longcang-brush.ttf" -- 19
local ROW1_CHARS = { -- 21
	"小", -- 21
	"满", -- 21
	" ", -- 21
	"·", -- 21
	" ", -- 21
	"已", -- 21
	"收" -- 21
} -- 21
local ROW1_SUB_CHILD = { -- 22
	"城", -- 22
	"西", -- 22
	"至", -- 22
	"北", -- 22
	"塔", -- 22
	" ", -- 22
	"·", -- 22
	" ", -- 22
	"独", -- 22
	"行" -- 22
} -- 22
local ROW1_SUB_SOLDIER = { -- 23
	"城", -- 23
	"西", -- 23
	"至", -- 23
	"北", -- 23
	"塔", -- 23
	" ", -- 23
	"·", -- 23
	" ", -- 23
	"同", -- 23
	"行" -- 23
} -- 23
local ROW2_CHARS_SOLDIER = { -- 24
	"周", -- 24
	"戍", -- 24
	" ", -- 24
	"·", -- 24
	" ", -- 24
	"已", -- 24
	"收" -- 24
} -- 24
local ROW2_SUB_SOLDIER = { -- 25
	"宁", -- 25
	"村", -- 25
	"所", -- 25
	" ", -- 25
	"·", -- 25
	" ", -- 25
	"兄", -- 25
	"妹", -- 25
	"团", -- 25
	"圆" -- 25
} -- 25
local function clamp01(v) -- 27
	if v <= 0 then -- 27
		return 0 -- 28
	end -- 28
	if v >= 1 then -- 28
		return 1 -- 29
	end -- 29
	return v -- 30
end -- 27
local function smoothstep(e0, e1, x) -- 33
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 34
	return t * t * (3 - 2 * t) -- 35
end -- 33
local function lerp(a, b, t) -- 38
	return a + (b - a) * t -- 39
end -- 38
local function safeMount(parent, paths) -- 42
	for ____, p in ipairs(paths) do -- 43
		if Content:exist(p) then -- 43
			local mounted -- 45
			do -- 45
				local function ____catch() -- 45
					mounted = nil -- 55
				end -- 55
				local ____try = pcall(function() -- 55
					local m = Model3D(p) -- 47
					if m ~= nil then -- 47
						if m.parent ~= nil then -- 47
							m:removeFromParent(false) -- 49
						end -- 49
						parent:addChild(m) -- 50
						m.visible = false -- 51
						mounted = m -- 52
					end -- 52
				end) -- 52
				if not ____try then -- 52
					____catch() -- 52
				end -- 52
			end -- 52
			if mounted ~= nil then -- 52
				return mounted -- 58
			end -- 58
		end -- 58
	end -- 58
	return nil -- 62
end -- 42
____exports.World3DTowerDirector = __TS__Class() -- 65
local World3DTowerDirector = ____exports.World3DTowerDirector -- 65
World3DTowerDirector.name = "World3DTowerDirector" -- 65
function World3DTowerDirector.prototype.____constructor(self, root) -- 110
	self.container = Node3D() -- 66
	self.doorPivot = Node3D() -- 67
	self.modelsLoaded = false -- 75
	self.paperReady = false -- 79
	self.lastRow1Count = -1 -- 89
	self.lastSub1Count = -1 -- 90
	self.lastRow2Count = -1 -- 91
	self.lastSub2Count = -1 -- 92
	self.lastHoverGlow = -1 -- 93
	self.lastColophonAlpha = -1 -- 94
	self.lastRoute = "child" -- 95
	self.doorAnim = "" -- 97
	self.guardAnim = "" -- 98
	self.doorOpenFrac = 0 -- 99
	self.guardWalkX = 9.4 -- 100
	self.guardWalkZ = -0.2 -- 101
	self.guardYaw = -90 -- 102
	self.time = 0 -- 103
	self.steamTimer = 0 -- 104
	self.lastKnockCount = 0 -- 105
	self.animatedModels = {} -- 106
	self.lampOut = {x = 11.4, y = 1.5, z = -0.2, intensity = 4.2} -- 108
	root:addChild(self.container) -- 111
	self.container:addChild(self.doorPivot) -- 112
	self.doorPivot.visible = false -- 113
end -- 110
function World3DTowerDirector.prototype.ensureModels(self) -- 116
	if self.modelsLoaded then -- 116
		return -- 117
	end -- 117
	self.modelsLoaded = true -- 118
	self.door = safeMount(self.doorPivot, {"assets/models3d/props/tower_door.glb"}) -- 119
	self.guard = safeMount(self.container, {"assets/models3d/chars/guard.glb"}) -- 120
	self.lantern = safeMount(self.container, {"assets/models3d/props/lantern_ming.glb"}) -- 121
	self.ledger = safeMount(self.container, {"assets/models3d/props/ledger_book.glb"}) -- 122
	self.pouch = safeMount(self.container, {"assets/models3d/props/copper_tally_pouch.glb"}) -- 123
	self.brush = safeMount(self.container, {"assets/models3d/props/calligraphy_brush.glb"}) -- 124
	self.bowl = safeMount(self.container, {"assets/models3d/props/porridge_bowl.glb"}) -- 125
	if self.door ~= nil then -- 125
		local ____self_animatedModels_0 = self.animatedModels -- 125
		____self_animatedModels_0[#____self_animatedModels_0 + 1] = self.door -- 126
	end -- 126
	if self.guard ~= nil then -- 126
		local ____self_animatedModels_1 = self.animatedModels -- 126
		____self_animatedModels_1[#____self_animatedModels_1 + 1] = self.guard -- 127
	end -- 127
end -- 116
function World3DTowerDirector.prototype.resetRoom(self, p) -- 130
	local ox = p.ox * U2M -- 131
	self.doorOpenFrac = p.towerDoorOpen and 1 or 0 -- 132
	self.guardWalkX = ox + (p.towerDoorOpen and 11.85 or 11.5) -- 133
	self.guardWalkZ = -1.02 -- 134
	self.guardYaw = p.towerDoorOpen and -14 or -90 -- 135
	self.lastKnockCount = p.knocks -- 136
	self.steamTimer = 0 -- 137
	self.lastRow1Count = -1 -- 138
	self.lastSub1Count = -1 -- 139
	self.lastRow2Count = -1 -- 140
	self.lastSub2Count = -1 -- 141
	self.lastHoverGlow = -1 -- 142
	self.lastColophonAlpha = -1 -- 143
end -- 130
function World3DTowerDirector.prototype.hide(self) -- 146
	self.doorPivot.visible = false -- 147
	if self.door ~= nil then -- 147
		self.door.visible = false -- 148
	end -- 148
	if self.guard ~= nil then -- 148
		self.guard.visible = false -- 149
	end -- 149
	if self.lantern ~= nil then -- 149
		self.lantern.visible = false -- 150
	end -- 150
	if self.ledger ~= nil then -- 150
		self.ledger.visible = false -- 151
	end -- 151
	if self.pouch ~= nil then -- 151
		self.pouch.visible = false -- 152
	end -- 152
	if self.brush ~= nil then -- 152
		self.brush.visible = false -- 153
	end -- 153
	if self.bowl ~= nil then -- 153
		self.bowl.visible = false -- 154
	end -- 154
	if self.paperSurface ~= nil then -- 154
		self.paperSurface.visible = false -- 155
	end -- 155
end -- 146
function World3DTowerDirector.prototype.setPaused(self, paused) -- 158
	for ____, m in ipairs(self.animatedModels) do -- 159
		if paused then -- 159
			if not m.paused then -- 159
				m:pause() -- 161
			end -- 161
		elseif m.paused then -- 161
			m:resume() -- 163
		end -- 163
	end -- 163
end -- 158
function World3DTowerDirector.prototype.getDoorOpenFrac(self) -- 168
	return self.doorOpenFrac -- 169
end -- 168
function World3DTowerDirector.prototype.getLampWorldPos(self) -- 172
	return self.lampOut -- 173
end -- 172
function World3DTowerDirector.prototype.ensurePaperSurface(self) -- 176
	if self.paperReady then -- 176
		return -- 177
	end -- 177
	self.paperReady = true -- 178
	local mobile = isMobilePlatform() -- 179
	local texScale = mobile and 0.5 or 1 -- 180
	local pw = 640 -- 181
	local ph = 420 -- 182
	local root2d -- 183
	do -- 183
		local function ____catch() -- 183
			if root2d ~= nil then -- 183
				root2d:cleanup() -- 236
			end -- 236
			self.paperDraw = nil -- 237
			self.paperSurface = nil -- 238
		end -- 238
		local ____try = pcall(function() -- 238
			root2d = Node() -- 185
			root2d.size = Size(pw, ph) -- 186
			root2d.scaleX = texScale -- 187
			root2d.scaleY = texScale -- 188
			local draw = DrawNode() -- 190
			self.paperDraw = draw -- 191
			root2d:addChild(draw) -- 192
			local function mkLabel(font, sz, text, x, y, col, align) -- 194
				if align == nil then -- 194
					align = "Left" -- 194
				end -- 194
				local lb = Label(font, sz) -- 195
				if lb ~= nil then -- 195
					lb.text = text -- 197
					lb.alignment = align -- 198
					lb.color = col -- 199
					lb.anchor = Vec2(align == "Center" and 0.5 or 0, 0.5) -- 200
					lb.position = Vec2(x, y) -- 201
					root2d:addChild(lb) -- 202
				end -- 202
				return lb -- 204
			end -- 194
			local inkDark = Color(30, 26, 22, 245) -- 207
			local inkSub = Color(78, 66, 54, 215) -- 208
			local vermilion = Color(148, 56, 44, 210) -- 209
			local warmCol = Color(98, 72, 46, 220) -- 210
			self.lblHeader = mkLabel( -- 212
				FONT_BODY, -- 212
				26, -- 212
				"北塔值夜收籍 · 末页", -- 212
				pw * 0.5, -- 212
				ph - 48, -- 212
				inkDark, -- 212
				"Center" -- 212
			) -- 212
			self.lblRow1Tag = mkLabel( -- 213
				FONT_BODY, -- 213
				24, -- 213
				"肆拾壹", -- 213
				64, -- 213
				ph - 138, -- 213
				vermilion, -- 213
				"Left" -- 213
			) -- 213
			self.lblRow1Main = mkLabel( -- 214
				FONT_BODY, -- 214
				40, -- 214
				"", -- 214
				168, -- 214
				ph - 138, -- 214
				inkDark, -- 214
				"Left" -- 214
			) -- 214
			self.lblRow1Sub = mkLabel( -- 215
				FONT_BODY, -- 215
				22, -- 215
				"", -- 215
				168, -- 215
				ph - 186, -- 215
				inkSub, -- 215
				"Left" -- 215
			) -- 215
			self.lblRow2Tag = mkLabel( -- 216
				FONT_BODY, -- 216
				24, -- 216
				"肆拾贰", -- 216
				64, -- 216
				ph - 278, -- 216
				vermilion, -- 216
				"Left" -- 216
			) -- 216
			self.lblRow2Main = mkLabel( -- 217
				FONT_BODY, -- 217
				40, -- 217
				"", -- 217
				168, -- 217
				ph - 278, -- 217
				inkDark, -- 217
				"Left" -- 217
			) -- 217
			self.lblRow2Sub = mkLabel( -- 218
				FONT_BODY, -- 218
				22, -- 218
				"", -- 218
				168, -- 218
				ph - 324, -- 218
				inkSub, -- 218
				"Left" -- 218
			) -- 218
			self.lblColophon = mkLabel( -- 219
				FONT_BRUSH, -- 219
				32, -- 219
				"向西守望", -- 219
				pw - 94, -- 219
				54, -- 219
				warmCol, -- 219
				"Center" -- 219
			) -- 219
			if self.lblColophon ~= nil then -- 219
				self.lblColophon.opacity = 0 -- 220
			end -- 220
			local surf = Surface3D( -- 222
				root2d, -- 222
				Size(0.64, 0.42), -- 222
				Size( -- 222
					math.floor(pw * texScale + 0.5), -- 222
					math.floor(ph * texScale + 0.5) -- 222
				) -- 222
			) -- 222
			if surf ~= nil then -- 222
				surf.angles = Vec3(90, 0, 0) -- 224
				surf.scale = Vec3(-1, -1, 1) -- 225
				surf.visible = false -- 226
				self.paperSurface = surf -- 227
				self.container:addChild(surf) -- 228
			else -- 228
				root2d:cleanup() -- 230
				self.paperDraw = nil -- 231
				self.paperSurface = nil -- 232
			end -- 232
			self:redrawPaperBase(0, 0, 0) -- 234
		end) -- 234
		if not ____try then -- 234
			____catch() -- 234
		end -- 234
	end -- 234
end -- 176
function World3DTowerDirector.prototype.redrawPaperBase(self, row1Frac, row2Frac, hoverGlow) -- 242
	local draw = self.paperDraw -- 243
	if draw == nil then -- 243
		return -- 244
	end -- 244
	local pw = 640 -- 245
	local ph = 420 -- 246
	draw:clear() -- 247
	draw:drawRect( -- 249
		Rect(0, 0, pw, ph), -- 249
		Color(238, 229, 206, 255) -- 249
	) -- 249
	draw:drawRect( -- 250
		Rect(10, 10, pw - 20, ph - 20), -- 250
		Color(244, 236, 215, 255) -- 250
	) -- 250
	local redLine = Color(152, 62, 48, 175) -- 252
	local redSoft = Color(152, 62, 48, 110) -- 253
	local function box(x, y, w, h, th, c) -- 254
		draw:drawSegment( -- 255
			Vec2(x, y), -- 255
			Vec2(x + w, y), -- 255
			th, -- 255
			c -- 255
		) -- 255
		draw:drawSegment( -- 256
			Vec2(x + w, y), -- 256
			Vec2(x + w, y + h), -- 256
			th, -- 256
			c -- 256
		) -- 256
		draw:drawSegment( -- 257
			Vec2(x + w, y + h), -- 257
			Vec2(x, y + h), -- 257
			th, -- 257
			c -- 257
		) -- 257
		draw:drawSegment( -- 258
			Vec2(x, y + h), -- 258
			Vec2(x, y), -- 258
			th, -- 258
			c -- 258
		) -- 258
	end -- 254
	box( -- 260
		22, -- 260
		22, -- 260
		pw - 44, -- 260
		ph - 44, -- 260
		2.4, -- 260
		redLine -- 260
	) -- 260
	box( -- 261
		29, -- 261
		29, -- 261
		pw - 58, -- 261
		ph - 58, -- 261
		1.1, -- 261
		redSoft -- 261
	) -- 261
	draw:drawRect( -- 263
		Rect(pw * 0.5 - 7, 22, 14, ph - 44), -- 263
		Color(188, 174, 146, 52) -- 263
	) -- 263
	draw:drawSegment( -- 264
		Vec2(pw * 0.5, 22), -- 264
		Vec2(pw * 0.5, ph - 22), -- 264
		1, -- 264
		Color(128, 112, 92, 95) -- 264
	) -- 264
	draw:drawSegment( -- 266
		Vec2(32, ph - 82), -- 266
		Vec2(pw - 32, ph - 82), -- 266
		1.6, -- 266
		redLine -- 266
	) -- 266
	draw:drawSegment( -- 267
		Vec2(32, ph - 224), -- 267
		Vec2(pw - 32, ph - 224), -- 267
		1.4, -- 267
		redLine -- 267
	) -- 267
	draw:drawSegment( -- 268
		Vec2(32, ph - 354), -- 268
		Vec2(pw - 32, ph - 354), -- 268
		1.1, -- 268
		redSoft -- 268
	) -- 268
	draw:drawSegment( -- 269
		Vec2(146, ph - 354), -- 269
		Vec2(146, ph - 82), -- 269
		1.2, -- 269
		redSoft -- 269
	) -- 269
	if row1Frac > 0.02 then -- 269
		draw:drawSegment( -- 272
			Vec2(166, ph - 160), -- 272
			Vec2( -- 272
				166 + 285 * clamp01(row1Frac), -- 272
				ph - 160 -- 272
			), -- 272
			1.6, -- 272
			Color(52, 44, 36, 72) -- 272
		) -- 272
	end -- 272
	if row2Frac > 0.02 then -- 272
		draw:drawSegment( -- 275
			Vec2(166, ph - 300), -- 275
			Vec2( -- 275
				166 + 285 * clamp01(row2Frac), -- 275
				ph - 300 -- 275
			), -- 275
			1.6, -- 275
			Color(52, 44, 36, 72) -- 275
		) -- 275
	elseif hoverGlow > 0.02 then -- 275
		draw:drawCircle( -- 277
			Vec2(215, ph - 278), -- 277
			16, -- 277
			Color( -- 277
				34, -- 277
				28, -- 277
				22, -- 277
				math.floor(38 * hoverGlow + 0.5) -- 277
			) -- 277
		) -- 277
		draw:drawCircle( -- 278
			Vec2(215, ph - 278), -- 278
			8, -- 278
			Color( -- 278
				20, -- 278
				18, -- 278
				16, -- 278
				math.floor(48 * hoverGlow + 0.5) -- 278
			) -- 278
		) -- 278
	end -- 278
end -- 242
function World3DTowerDirector.prototype.playClip(self, m, cur, next, loop) -- 282
	if m == nil or cur == next then -- 282
		return cur -- 283
	end -- 283
	m:play(next, loop) -- 284
	return next -- 285
end -- 282
function World3DTowerDirector.prototype.update(self, p, dt, seqElapsed, route, vfx, onShake) -- 288
	self:ensureModels() -- 296
	self:ensurePaperSurface() -- 297
	local safeDt = p.paused and 0 or math.min( -- 299
		0.05, -- 299
		math.max(0, dt) -- 299
	) -- 299
	self.time = self.time + safeDt -- 300
	local ox = p.ox * U2M -- 301
	local isReunion = route == "soldier" -- 302
	local handed = p.phase == "tower-given" or p.phase == "tower-end" -- 303
	if p.knocks > self.lastKnockCount then -- 303
		self.lastKnockCount = p.knocks -- 307
		self.doorAnim = self:playClip(self.door, self.doorAnim, "knock", false) -- 308
		onShake(0.24) -- 309
	end -- 309
	local wantOpen = p.towerDoorOpen or p.phase == "tower-enter" or p.phase == "tower-desk" or handed -- 311
	if wantOpen then -- 311
		self.doorOpenFrac = math.min(1, self.doorOpenFrac + safeDt * 1.15) -- 313
	end -- 313
	self.doorPivot.visible = true -- 315
	self.doorPivot.position = Vec3(ox + 8.62, 0, -0.8) -- 316
	self.doorPivot.angles = Vec3( -- 317
		0, -- 317
		-96 * smoothstep(0, 1, self.doorOpenFrac), -- 317
		0 -- 317
	) -- 317
	if self.door ~= nil then -- 317
		self.door.visible = true -- 319
		self.door.position = Vec3(0, 0, 0.8) -- 320
	end -- 320
	local deskX = ox + 11.63 -- 324
	local deskY = 0.62 -- 325
	local deskZ = 0 -- 326
	if self.ledger ~= nil then -- 326
		self.ledger.visible = true -- 329
		self.ledger.position = Vec3(deskX - 0.04, deskY + 0.01, deskZ + 0.04) -- 330
	end -- 330
	if self.pouch ~= nil then -- 330
		self.pouch.visible = handed or p.phase == "tower-desk" -- 333
		self.pouch.position = Vec3(deskX - 0.56, deskY + 0.03, deskZ + 0.16) -- 334
		self.pouch.angles = Vec3(0, 18, 0) -- 335
	end -- 335
	local row1Prog = handed and clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 339
	local sub1Prog = handed and clamp01((seqElapsed - (TOWER_ENDING_TIMINGS.row1StartSec + 0.5)) / 0.68) or 0 -- 342
	local row2Prog = handed and isReunion and clamp01((seqElapsed - TOWER_ENDING_TIMINGS.pivotEndSec) / 1.15) or 0 -- 345
	local sub2Prog = handed and isReunion and clamp01((seqElapsed - (TOWER_ENDING_TIMINGS.pivotEndSec + 0.55)) / 0.85) or 0 -- 348
	local hoverGlow = handed and not isReunion and smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seqElapsed) * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.8, TOWER_ENDING_TIMINGS.pivotEndSec + 1.5, seqElapsed)) or 0 -- 351
	local colophonA = handed and smoothstep(5.9, 6.8, seqElapsed) or 0 -- 355
	if self.paperSurface ~= nil then -- 355
		self.paperSurface.visible = wantOpen or handed -- 358
		self.paperSurface.position = Vec3(deskX - 0.04, deskY + 0.045, deskZ + 0.04) -- 359
		local r1Count = math.floor(row1Prog * #ROW1_CHARS + 0.5) -- 361
		local sub1Src = isReunion and ROW1_SUB_SOLDIER or ROW1_SUB_CHILD -- 362
		local s1Count = math.floor(sub1Prog * #sub1Src + 0.5) -- 363
		local r2Count = math.floor(row2Prog * #ROW2_CHARS_SOLDIER + 0.5) -- 364
		local s2Count = math.floor(sub2Prog * #ROW2_SUB_SOLDIER + 0.5) -- 365
		local needRedraw = r1Count ~= self.lastRow1Count or s1Count ~= self.lastSub1Count or r2Count ~= self.lastRow2Count or s2Count ~= self.lastSub2Count or route ~= self.lastRoute or math.abs(hoverGlow - self.lastHoverGlow) > 0.05 -- 366
		if needRedraw then -- 366
			self.lastRow1Count = r1Count -- 374
			self.lastSub1Count = s1Count -- 375
			self.lastRow2Count = r2Count -- 376
			self.lastSub2Count = s2Count -- 377
			self.lastHoverGlow = hoverGlow -- 378
			self.lastRoute = route -- 379
			if self.lblRow1Main ~= nil then -- 379
				self.lblRow1Main.text = table.concat( -- 380
					__TS__ArraySlice(ROW1_CHARS, 0, r1Count), -- 380
					"" -- 380
				) -- 380
			end -- 380
			if self.lblRow1Sub ~= nil then -- 380
				self.lblRow1Sub.text = table.concat( -- 381
					__TS__ArraySlice(sub1Src, 0, s1Count), -- 381
					"" -- 381
				) -- 381
			end -- 381
			if self.lblRow2Main ~= nil then -- 381
				self.lblRow2Main.text = isReunion and table.concat( -- 382
					__TS__ArraySlice(ROW2_CHARS_SOLDIER, 0, r2Count), -- 382
					"" -- 382
				) or "" -- 382
			end -- 382
			if self.lblRow2Sub ~= nil then -- 382
				self.lblRow2Sub.text = isReunion and table.concat( -- 383
					__TS__ArraySlice(ROW2_SUB_SOLDIER, 0, s2Count), -- 383
					"" -- 383
				) or "" -- 383
			end -- 383
			self:redrawPaperBase(row1Prog, row2Prog, hoverGlow) -- 384
		end -- 384
		if self.lblColophon ~= nil and math.abs(colophonA - self.lastColophonAlpha) > 0.03 then -- 384
			self.lastColophonAlpha = colophonA -- 387
			self.lblColophon.opacity = colophonA -- 388
		end -- 388
	end -- 388
	if self.brush ~= nil then -- 388
		local brushActive = handed and seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.3 and seqElapsed <= 6.2 -- 394
		self.brush.visible = brushActive -- 395
		if brushActive then -- 395
			local bx = deskX - 0.16 + row1Prog * 0.34 -- 397
			local by = deskY + 0.06 + math.abs(math.sin(seqElapsed * 14)) * 0.015 -- 398
			local bz = deskZ - 0.04 -- 399
			if seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec then -- 399
				if isReunion and seqElapsed >= TOWER_ENDING_TIMINGS.pivotEndSec then -- 399
					bx = deskX - 0.16 + row2Prog * 0.34 -- 402
					by = deskY + 0.06 + math.abs(math.sin(seqElapsed * 14)) * 0.015 -- 403
					bz = deskZ + 0.09 -- 404
				else -- 404
					bx = deskX - 0.12 -- 406
					by = deskY + 0.14 + math.sin(self.time * 3) * 0.012 -- 407
					bz = deskZ + 0.09 -- 408
				end -- 408
			end -- 408
			self.brush.position = Vec3(bx, by, bz) -- 411
			self.brush.angles = Vec3(-14, 0, -24) -- 412
		end -- 412
	end -- 412
	local bowlSlide = handed and smoothstep(4.55, 5.45, seqElapsed) or 0 -- 417
	if self.bowl ~= nil then -- 417
		self.bowl.visible = bowlSlide > 0.02 -- 419
		local bowlX = lerp(deskX + 0.56, deskX + 0.42, bowlSlide) -- 420
		local bowlZ = lerp(deskZ - 0.25, deskZ + 0.18, bowlSlide) -- 421
		self.bowl.position = Vec3(bowlX, deskY + 0.02, bowlZ) -- 422
		if bowlSlide > 0.45 and not p.paused then -- 422
			self.steamTimer = self.steamTimer + safeDt -- 424
			if self.steamTimer >= 0.36 then -- 424
				self.steamTimer = 0 -- 426
				vfx:spawnSteam(bowlX / U2M, (deskY + 0.12) / U2M, -bowlZ / U2M) -- 427
			end -- 427
		end -- 427
	end -- 427
	local lampMoveT = handed and not isReunion and smoothstep(4.85, 6.45, seqElapsed) or 0 -- 433
	local lx = deskX + 0.48 -- 434
	local ly = deskY + 0.04 -- 435
	local lz = deskZ - 0.22 -- 436
	if lampMoveT > 0.01 then -- 436
		lx = lerp(deskX + 0.48, ox + 11.45, lampMoveT) -- 439
		ly = lerp(deskY + 0.04, 1.48, lampMoveT) + math.sin(lampMoveT * math.pi) * 0.28 -- 440
		lz = lerp(deskZ - 0.22, -1.68, lampMoveT) -- 441
	end -- 441
	if self.lantern ~= nil then -- 441
		self.lantern.visible = true -- 444
		self.lantern.position = Vec3(lx, ly, lz) -- 445
	end -- 445
	self.lampOut.x = lx -- 447
	self.lampOut.y = ly + 0.22 -- 448
	self.lampOut.z = lz + 0.18 -- 449
	self.lampOut.intensity = isReunion and 4 or 3.6 + lampMoveT * 2.2 -- 450
	if self.guard ~= nil then -- 450
		self.guard.visible = wantOpen or handed -- 453
		local targetGX = handed and (lampMoveT > 0.1 and lerp(deskX + 0.2, ox + 11.2, lampMoveT) or deskX + 0.18) or ox + 11.5 -- 454
		local targetGZ = handed and (lampMoveT > 0.1 and lerp(-0.98, -1.32, lampMoveT) or -0.98) or -0.96 -- 455
		self.guardWalkX = lerp( -- 456
			self.guardWalkX, -- 456
			targetGX, -- 456
			1 - math.exp(-3.5 * safeDt) -- 456
		) -- 456
		self.guardWalkZ = lerp( -- 457
			self.guardWalkZ, -- 457
			targetGZ, -- 457
			1 - math.exp(-3.5 * safeDt) -- 457
		) -- 457
		self.guard.position = Vec3(self.guardWalkX, 0, self.guardWalkZ) -- 458
		self.guard.angles = Vec3(0, self.guardYaw, 0) -- 459
		local desiredGuardAnim = "idle" -- 461
		if handed and seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec and seqElapsed <= TOWER_ENDING_TIMINGS.pivotStartSec then -- 461
			desiredGuardAnim = "write" -- 463
		elseif handed and not isReunion and seqElapsed > TOWER_ENDING_TIMINGS.pivotStartSec and seqElapsed < 4.8 then -- 463
			desiredGuardAnim = "hover" -- 465
		elseif handed and isReunion and seqElapsed >= TOWER_ENDING_TIMINGS.pivotEndSec and seqElapsed <= 5.6 then -- 465
			desiredGuardAnim = "write" -- 467
		elseif lampMoveT > 0.05 and lampMoveT < 0.96 then -- 467
			desiredGuardAnim = "carry_lamp" -- 469
		elseif not handed then -- 469
			desiredGuardAnim = "lantern" -- 471
		end -- 471
		self.guardAnim = self:playClip(self.guard, self.guardAnim, desiredGuardAnim, true) -- 473
	end -- 473
end -- 288
return ____exports -- 288