-- [ts]: xiaoman3d_tower.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 14
local Color = ____Dora.Color -- 14
local Color3 = ____Dora.Color3 -- 14
local DrawNode = ____Dora.DrawNode -- 14
local Label = ____Dora.Label -- 14
local Model3D = ____Dora.Model3D -- 14
local Node = ____Dora.Node -- 14
local Node3D = ____Dora.Node3D -- 14
local Rect = ____Dora.Rect -- 14
local Size = ____Dora.Size -- 14
local Surface3D = ____Dora.Surface3D -- 14
local Vec2 = ____Dora.Vec2 -- 14
local Vec3 = ____Dora.Vec3 -- 14
local ____rooms = require("Script.watch.rooms") -- 16
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 16
local ____platform = require("Script.watch.platform") -- 17
local isMobilePlatform = ____platform.isMobilePlatform -- 17
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 19
local TOWER_ENDING_TIMINGS = ____tower_endings.TOWER_ENDING_TIMINGS -- 19
local PATH_DOOR = "assets/xiaoman3d/door.glb" -- 21
local PATH_DOOR_EXT = "assets/xiaoman3d/door_ext.glb" -- 22
local PATH_GUARD = "assets/xiaoman3d/guard.glb" -- 23
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 24
local PATH_LEDGER = "assets/xiaoman3d/ledger.glb" -- 25
local PATH_POUCH = "assets/xiaoman3d/pouch.glb" -- 26
local PATH_BRUSH = "assets/xiaoman3d/brush.glb" -- 27
local PATH_BOWL = "assets/xiaoman3d/bowl.glb" -- 28
local FONT_BODY = "assets/font/lxgw-neo-zhisong.ttf" -- 30
local FONT_BRUSH = "assets/font/longcang-brush.ttf" -- 31
local ROW1_FULL_TEXT = "小满 · 已收" -- 33
local ROW1_SUB_TEXT = "城西至北塔 · 独行" -- 34
local HEADER_TEXT = "北塔值夜收籍 · 末页" -- 35
local ROW1_LABEL = "肆拾壹" -- 36
local ROW2_LABEL = "肆拾贰" -- 37
local COLOPHON_TEXT = "向西守望" -- 38
local ROW1_CHARS = { -- 41
	"小", -- 41
	"满", -- 41
	" ", -- 41
	"·", -- 41
	" ", -- 41
	"已", -- 41
	"收" -- 41
} -- 41
local ROW1_SUB_CHARS = { -- 42
	"城", -- 42
	"西", -- 42
	"至", -- 42
	"北", -- 42
	"塔", -- 42
	" ", -- 42
	"·", -- 42
	" ", -- 42
	"独", -- 42
	"行" -- 42
} -- 42
local function clamp01(v) -- 44
	if v <= 0 then -- 44
		return 0 -- 45
	end -- 45
	if v >= 1 then -- 45
		return 1 -- 46
	end -- 46
	return v -- 47
end -- 44
local function smoothstep(e0, e1, x) -- 50
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 51
	return t * t * (3 - 2 * t) -- 52
end -- 50
local function lerp(a, b, t) -- 55
	return a + (b - a) * t -- 56
end -- 55
local function mountModel(parent, path) -- 59
	local m = Model3D(path) -- 60
	if m.parent ~= nil then -- 60
		m:removeFromParent(false) -- 62
	end -- 62
	parent:addChild(m) -- 64
	m.visible = false -- 65
	return m -- 66
end -- 59
____exports.Xiaoman3DTowerController = __TS__Class() -- 80
local Xiaoman3DTowerController = ____exports.Xiaoman3DTowerController -- 80
Xiaoman3DTowerController.name = "Xiaoman3DTowerController" -- 80
function Xiaoman3DTowerController.prototype.____constructor(self, root) -- 120
	self.container = Node3D() -- 81
	self.doorPivot = Node3D() -- 82
	self.doorExtPivot = Node3D() -- 83
	self.paperReady = false -- 96
	self.lastRow1Count = -1 -- 103
	self.lastSubCount = -1 -- 104
	self.lastHoverGlow = -1 -- 105
	self.lastColophonAlpha = -1 -- 106
	self.doorAnim = "" -- 108
	self.guardAnim = "" -- 109
	self.doorOpenFrac = 0 -- 110
	self.guardWalkX = 4.92 -- 111
	self.guardWalkZ = -0.1 -- 112
	self.guardYaw = -90 -- 113
	self.time = 0 -- 114
	self.steamTimer = 0 -- 115
	self.lastKnockCount = 0 -- 116
	self.lastReplyTriggered = false -- 117
	self.animatedModels = {} -- 118
	root:addChild(self.container) -- 121
	self.container:addChild(self.doorPivot) -- 122
	self.doorPivot:addChild(self.doorExtPivot) -- 123
	self.doorPivot.visible = false -- 124
	self.doorExtPivot.visible = false -- 125
end -- 120
function Xiaoman3DTowerController.prototype.towerOriginMeters(self, p) -- 128
	return p.room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerOffset / 100 or p.ox / 100 -- 129
end -- 128
function Xiaoman3DTowerController.prototype.resetRoom(self, p) -- 132
	local ox = self:towerOriginMeters(p) -- 133
	self.doorOpenFrac = p.towerDoorOpen and 1 or 0 -- 134
	self.guardWalkX = ox + (p.towerDoorOpen and 6.16 or 4.92) -- 135
	self.guardWalkZ = p.towerDoorOpen and -0.46 or -0.1 -- 136
	self.guardYaw = p.towerDoorOpen and -12 or -90 -- 137
	self.lastKnockCount = p.knocks -- 138
	self.lastReplyTriggered = p.towerDoorOpen -- 139
	self.steamTimer = 0 -- 140
	self.lastRow1Count = -1 -- 141
	self.lastSubCount = -1 -- 142
	self.lastHoverGlow = -1 -- 143
	self.lastColophonAlpha = -1 -- 144
end -- 132
function Xiaoman3DTowerController.prototype.hide(self) -- 147
	self.doorPivot.visible = false -- 148
	self.doorExtPivot.visible = false -- 149
	if self.door ~= nil then -- 149
		self.door.visible = false -- 150
	end -- 150
	if self.doorExt ~= nil then -- 150
		self.doorExt.visible = false -- 151
	end -- 151
	if self.guard ~= nil then -- 151
		self.guard.visible = false -- 152
	end -- 152
	if self.lantern ~= nil then -- 152
		self.lantern.visible = false -- 153
	end -- 153
	if self.ledger ~= nil then -- 153
		self.ledger.visible = false -- 154
	end -- 154
	if self.pouch ~= nil then -- 154
		self.pouch.visible = false -- 155
	end -- 155
	if self.brush ~= nil then -- 155
		self.brush.visible = false -- 156
	end -- 156
	if self.bowl ~= nil then -- 156
		self.bowl.visible = false -- 157
	end -- 157
	if self.paperSurface ~= nil then -- 157
		self.paperSurface.visible = false -- 158
	end -- 158
end -- 147
function Xiaoman3DTowerController.prototype.setPaused(self, paused) -- 161
	local i = 0 -- 162
	do -- 162
		i = 0 -- 163
		while i < #self.animatedModels do -- 163
			local m = self.animatedModels[i + 1] -- 164
			if paused then -- 164
				if not m.paused then -- 164
					m:pause() -- 166
				end -- 166
			elseif m.paused then -- 166
				m:resume() -- 168
			end -- 168
			i = i + 1 -- 163
		end -- 163
	end -- 163
end -- 161
function Xiaoman3DTowerController.prototype.ensurePaperSurface(self) -- 173
	if self.paperReady then -- 173
		return -- 175
	end -- 175
	self.paperReady = true -- 177
	local mobile = isMobilePlatform() -- 178
	local texScale = mobile and 0.5 or 1 -- 179
	local pw = 640 -- 180
	local ph = 420 -- 181
	local root2d -- 182
	do -- 182
		local function ____catch() -- 182
			if root2d ~= nil then -- 182
				root2d:cleanup() -- 238
			end -- 238
			self.paperDraw = nil -- 239
			self.paperSurface = nil -- 240
		end -- 240
		local ____try = pcall(function() -- 240
			root2d = Node() -- 184
			root2d.size = Size(pw, ph) -- 185
			root2d.scaleX = texScale -- 186
			root2d.scaleY = texScale -- 187
			local draw = DrawNode() -- 189
			self.paperDraw = draw -- 190
			root2d:addChild(draw) -- 191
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
				HEADER_TEXT, -- 212
				pw * 0.5, -- 212
				ph - 48, -- 212
				inkDark, -- 212
				"Center" -- 212
			) -- 212
			self.lblRow1Tag = mkLabel( -- 213
				FONT_BODY, -- 213
				24, -- 213
				ROW1_LABEL, -- 213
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
				ROW2_LABEL, -- 216
				64, -- 216
				ph - 278, -- 216
				vermilion, -- 216
				"Left" -- 216
			) -- 216
			self.lblColophon = mkLabel( -- 217
				FONT_BRUSH, -- 217
				32, -- 217
				COLOPHON_TEXT, -- 217
				pw - 94, -- 217
				54, -- 217
				warmCol, -- 217
				"Center" -- 217
			) -- 217
			if self.lblColophon ~= nil then -- 217
				self.lblColophon.opacity = 0 -- 219
			end -- 219
			local surf = Surface3D( -- 223
				root2d, -- 223
				Size(0.345, 0.226), -- 223
				Size( -- 223
					math.floor(pw * texScale + 0.5), -- 223
					math.floor(ph * texScale + 0.5) -- 223
				) -- 223
			) -- 223
			if surf ~= nil then -- 223
				surf.angles = Vec3(90, 0, 0) -- 226
				surf.scale = Vec3(-1, -1, 1) -- 227
				surf.visible = false -- 228
				self.paperSurface = surf -- 229
				self.container:addChild(surf) -- 230
			else -- 230
				root2d:cleanup() -- 232
				self.paperDraw = nil -- 233
				self.paperSurface = nil -- 234
			end -- 234
			self:redrawPaperBase(0, 0) -- 236
		end) -- 236
		if not ____try then -- 236
			____catch() -- 236
		end -- 236
	end -- 236
end -- 173
function Xiaoman3DTowerController.prototype.redrawPaperBase(self, row1StrokeFrac, hoverGlow) -- 244
	local draw = self.paperDraw -- 245
	if draw == nil then -- 245
		return -- 247
	end -- 247
	local pw = 640 -- 249
	local ph = 420 -- 250
	draw:clear() -- 251
	draw:drawRect( -- 254
		Rect(0, 0, pw, ph), -- 254
		Color(238, 229, 206, 255) -- 254
	) -- 254
	draw:drawRect( -- 255
		Rect(10, 10, pw - 20, ph - 20), -- 255
		Color(244, 236, 215, 255) -- 255
	) -- 255
	local redLine = Color(152, 62, 48, 175) -- 258
	local redSoft = Color(152, 62, 48, 110) -- 259
	local function drawBorder(x, y, w, h, th, c) -- 260
		draw:drawSegment( -- 261
			Vec2(x, y), -- 261
			Vec2(x + w, y), -- 261
			th, -- 261
			c -- 261
		) -- 261
		draw:drawSegment( -- 262
			Vec2(x + w, y), -- 262
			Vec2(x + w, y + h), -- 262
			th, -- 262
			c -- 262
		) -- 262
		draw:drawSegment( -- 263
			Vec2(x + w, y + h), -- 263
			Vec2(x, y + h), -- 263
			th, -- 263
			c -- 263
		) -- 263
		draw:drawSegment( -- 264
			Vec2(x, y + h), -- 264
			Vec2(x, y), -- 264
			th, -- 264
			c -- 264
		) -- 264
	end -- 260
	drawBorder( -- 266
		22, -- 266
		22, -- 266
		pw - 44, -- 266
		ph - 44, -- 266
		2.4, -- 266
		redLine -- 266
	) -- 266
	drawBorder( -- 267
		29, -- 267
		29, -- 267
		pw - 58, -- 267
		ph - 58, -- 267
		1.1, -- 267
		redSoft -- 267
	) -- 267
	draw:drawRect( -- 270
		Rect(pw * 0.5 - 7, 22, 14, ph - 44), -- 270
		Color(188, 174, 146, 52) -- 270
	) -- 270
	draw:drawSegment( -- 271
		Vec2(pw * 0.5, 22), -- 271
		Vec2(pw * 0.5, ph - 22), -- 271
		1, -- 271
		Color(128, 112, 92, 95) -- 271
	) -- 271
	draw:drawSegment( -- 274
		Vec2(32, ph - 82), -- 274
		Vec2(pw - 32, ph - 82), -- 274
		1.6, -- 274
		redLine -- 274
	) -- 274
	draw:drawSegment( -- 275
		Vec2(32, ph - 224), -- 275
		Vec2(pw - 32, ph - 224), -- 275
		1.4, -- 275
		redLine -- 275
	) -- 275
	draw:drawSegment( -- 276
		Vec2(32, ph - 344), -- 276
		Vec2(pw - 32, ph - 344), -- 276
		1.1, -- 276
		redSoft -- 276
	) -- 276
	draw:drawSegment( -- 277
		Vec2(146, ph - 344), -- 277
		Vec2(146, ph - 82), -- 277
		1.2, -- 277
		redSoft -- 277
	) -- 277
	if row1StrokeFrac > 0.02 then -- 277
		local lineLen = 285 * clamp01(row1StrokeFrac) -- 281
		draw:drawSegment( -- 282
			Vec2(166, ph - 160), -- 282
			Vec2(166 + lineLen, ph - 160), -- 282
			1.6, -- 282
			Color(52, 44, 36, 72) -- 282
		) -- 282
	end -- 282
	if hoverGlow > 0.02 then -- 282
		draw:drawCircle( -- 287
			Vec2(215, ph - 278), -- 287
			16, -- 287
			Color( -- 287
				34, -- 287
				28, -- 287
				22, -- 287
				math.floor(38 * hoverGlow + 0.5) -- 287
			) -- 287
		) -- 287
		draw:drawCircle( -- 288
			Vec2(215, ph - 278), -- 288
			8, -- 288
			Color( -- 288
				20, -- 288
				18, -- 288
				16, -- 288
				math.floor(48 * hoverGlow + 0.5) -- 288
			) -- 288
		) -- 288
	end -- 288
end -- 244
function Xiaoman3DTowerController.prototype.updatePaperContent(self, seq, handed) -- 292
	if self.paperSurface == nil then -- 292
		return -- 294
	end -- 294
	local row1Prog = handed and clamp01((seq - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 296
	local subProg = handed and clamp01((seq - (TOWER_ENDING_TIMINGS.row1StartSec + 0.55)) / 0.7) or 0 -- 299
	local hoverGlow = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seq) * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec, TOWER_ENDING_TIMINGS.pivotEndSec + 0.45, seq)) or 0 -- 302
	local colophonA = handed and smoothstep(6.2, 7.1, seq) or 0 -- 306
	local r1Count = math.floor(row1Prog * #ROW1_CHARS + 0.5) -- 308
	local subCount = math.floor(subProg * #ROW1_SUB_CHARS + 0.5) -- 309
	if r1Count ~= self.lastRow1Count then -- 309
		self.lastRow1Count = r1Count -- 312
		if self.lblRow1Main ~= nil then -- 312
			local txt = "" -- 314
			local i = 0 -- 315
			do -- 315
				i = 0 -- 316
				while i < r1Count do -- 316
					txt = txt .. ROW1_CHARS[i + 1] -- 316
					i = i + 1 -- 316
				end -- 316
			end -- 316
			self.lblRow1Main.text = txt -- 317
		end -- 317
	end -- 317
	if subCount ~= self.lastSubCount then -- 317
		self.lastSubCount = subCount -- 321
		if self.lblRow1Sub ~= nil then -- 321
			local txt = "" -- 323
			local i = 0 -- 324
			do -- 324
				i = 0 -- 325
				while i < subCount do -- 325
					txt = txt .. ROW1_SUB_CHARS[i + 1] -- 325
					i = i + 1 -- 325
				end -- 325
			end -- 325
			self.lblRow1Sub.text = txt -- 326
		end -- 326
	end -- 326
	local qHover = math.floor(hoverGlow * 20 + 0.5) -- 329
	if qHover ~= self.lastHoverGlow or r1Count > 0 and row1Prog < 1 then -- 329
		self.lastHoverGlow = qHover -- 331
		self:redrawPaperBase(row1Prog, hoverGlow) -- 332
	end -- 332
	if self.lblColophon ~= nil and math.abs(colophonA - self.lastColophonAlpha) > 0.02 then -- 332
		self.lastColophonAlpha = colophonA -- 335
		self.lblColophon.opacity = colophonA -- 336
	end -- 336
end -- 292
function Xiaoman3DTowerController.prototype.update(self, p, dt, seqElapsed, moonLight, fillLight, roomLightA, roomLightB, vfx, onShake, applyLights) -- 340
	if applyLights == nil then -- 340
		applyLights = true -- 350
	end -- 350
	local ox = self:towerOriginMeters(p) -- 352
	local ____opt_4 = p.room.story -- 352
	local ____opt_2 = ____opt_4 and ____opt_4.tower -- 352
	local doorX = (____opt_2 and ____opt_2.doorX or ox * 100 + 445) / 100 -- 353
	local ____opt_8 = p.room.story -- 353
	local ____opt_6 = ____opt_8 and ____opt_8.tower -- 353
	local knockTicks = ____opt_6 and ____opt_6.knockTicks or 90 -- 354
	local paused = p.paused or dt <= 0 -- 355
	local safeDt = paused and 0 or math.min(0.05, dt) -- 356
	if not paused then -- 356
		self.time = self.time + safeDt -- 358
	end -- 358
	if self.door == nil then -- 358
		self.door = mountModel(self.doorPivot, PATH_DOOR) -- 363
		local ____self_animatedModels_10 = self.animatedModels -- 363
		____self_animatedModels_10[#____self_animatedModels_10 + 1] = self.door -- 364
	end -- 364
	if self.doorExt == nil then -- 364
		self.doorExt = mountModel(self.doorExtPivot, PATH_DOOR_EXT) -- 367
	end -- 367
	if self.guard == nil then -- 367
		self.guard = mountModel(self.container, PATH_GUARD) -- 370
		local ____self_animatedModels_11 = self.animatedModels -- 370
		____self_animatedModels_11[#____self_animatedModels_11 + 1] = self.guard -- 371
	end -- 371
	if self.lantern == nil then -- 371
		self.lantern = mountModel(self.container, PATH_LANTERN) -- 374
	end -- 374
	if self.ledger == nil then -- 374
		self.ledger = mountModel(self.container, PATH_LEDGER) -- 377
	end -- 377
	if self.pouch == nil then -- 377
		self.pouch = mountModel(self.container, PATH_POUCH) -- 380
	end -- 380
	if self.brush == nil then -- 380
		self.brush = mountModel(self.container, PATH_BRUSH) -- 383
	end -- 383
	if self.bowl == nil then -- 383
		self.bowl = mountModel(self.container, PATH_BOWL) -- 386
	end -- 386
	self:ensurePaperSurface() -- 388
	local phase = p.phase -- 390
	local handed = p.towerHanded or phase == "tower-given" or phase == "tower-end" -- 391
	local inKnock = phase == "tower-knock" -- 395
	local replyTick = math.floor(knockTicks * 0.48 + 0.5) -- 396
	local preCreak = inKnock and smoothstep(knockTicks * 0.72, knockTicks, p.phaseTick) * 0.22 or 0 -- 397
	local targetOpen = p.towerDoorOpen and 1 or preCreak -- 398
	if not paused then -- 398
		local openRate = p.towerDoorOpen and 3.8 or 6 -- 400
		self.doorOpenFrac = self.doorOpenFrac + (targetOpen - self.doorOpenFrac) * math.min(1, safeDt * openRate) -- 401
		if math.abs(targetOpen - self.doorOpenFrac) < 0.004 then -- 401
			self.doorOpenFrac = targetOpen -- 403
		end -- 403
	end -- 403
	if inKnock and p.knocks > self.lastKnockCount then -- 403
		self.lastKnockCount = p.knocks -- 409
		onShake(0.32) -- 410
		vfx:spawnKnockDust(doorX, 0.56, 0.04) -- 411
	end -- 411
	if inKnock and p.phaseTick >= replyTick and not self.lastReplyTriggered then -- 411
		self.lastReplyTriggered = true -- 414
		onShake(0.24) -- 415
		vfx:spawnKnockDust(doorX, 0.54, -0.04) -- 416
	end -- 416
	local nextDoorAnim = "idle" -- 420
	if inKnock then -- 420
		nextDoorAnim = p.phaseTick >= replyTick and "reply" or "knock" -- 422
	end -- 422
	if self.doorAnim ~= nextDoorAnim then -- 422
		self.doorAnim = nextDoorAnim -- 425
		self.door:play(nextDoorAnim, false) -- 426
	end -- 426
	local doorJitter = inKnock and ((p.phaseTick < 26 or p.phaseTick >= replyTick and p.phaseTick <= replyTick + 22) and math.sin(self.time * 52) * 1.35 or 0) or 0 -- 428
	self.doorPivot.visible = true -- 432
	self.doorPivot.position = Vec3(doorX + 0.03, 0, -0.44) -- 433
	self.doorPivot.angles = Vec3(0, self.doorOpenFrac * 92 + doorJitter, 0) -- 434
	self.door.visible = true -- 435
	self.door.position = Vec3(0, 0, 0) -- 436
	self.door.scale = Vec3(1, 1, 1) -- 437
	self.door.angles = Vec3(0, 0, 0) -- 438
	self.doorExtPivot.visible = true -- 439
	self.doorExtPivot.position = Vec3(-0.03, 0, 0.8) -- 440
	self.doorExtPivot.angles = Vec3(0, -self.doorOpenFrac * 170, 0) -- 441
	self.doorExt.visible = true -- 442
	self.doorExt.position = Vec3(0, 0, 0) -- 443
	self.doorExt.scale = Vec3(1, 1, 1) -- 444
	self.doorExt.angles = Vec3(0, 0, 0) -- 445
	local ledgerX = ox + 6.06 -- 448
	local ledgerY = 0.32 -- 449
	local ledgerZ = -0.04 -- 450
	self.ledger.visible = true -- 451
	self.ledger.position = Vec3(ledgerX, ledgerY, ledgerZ) -- 452
	self.ledger.angles = Vec3(0, 0, 0) -- 453
	if self.paperSurface ~= nil then -- 453
		self.paperSurface.visible = true -- 456
		self.paperSurface.position = Vec3(ledgerX - 0.008, ledgerY + 0.036, ledgerZ) -- 458
		self.paperSurface.angles = Vec3(90, 0, 0) -- 459
		self.paperSurface.scale = Vec3(-1, -1, 1) -- 460
		self:updatePaperContent(seqElapsed, handed) -- 461
	end -- 461
	local showPouch = p.deskHold >= 12 or handed -- 465
	self.pouch.visible = showPouch -- 466
	if showPouch then -- 466
		local settle = handed and 1 or smoothstep(12, 26, p.deskHold) -- 468
		self.pouch.position = Vec3(ox + 5.72, ledgerY + (1 - settle) * 0.14, 0.1) -- 469
		self.pouch.angles = Vec3(0, 14, 0) -- 470
	end -- 470
	local writeProg = handed and clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 474
	local inWrite = handed and seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.18 and seqElapsed < TOWER_ENDING_TIMINGS.pivotStartSec -- 477
	local inHover = handed and seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec and seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec + 0.35 -- 478
	local retract = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.15, TOWER_ENDING_TIMINGS.pivotEndSec + 0.85, seqElapsed) or 0 -- 479
	local brushVisible = handed and seqElapsed >= 1.55 -- 481
	self.brush.visible = brushVisible -- 482
	if brushVisible then -- 482
		local paperTopY = ledgerY + 0.035 -- 484
		if seqElapsed < TOWER_ENDING_TIMINGS.row1StartSec then -- 484
			local dipT = smoothstep(1.55, TOWER_ENDING_TIMINGS.row1StartSec, seqElapsed) -- 487
			local bx = lerp(ledgerX + 0.24, ledgerX - 0.08, dipT) -- 488
			local by = paperTopY + math.sin(dipT * math.pi) * 0.055 -- 489
			local bz = lerp(ledgerZ - 0.01, ledgerZ - 0.035, dipT) -- 490
			self.brush.position = Vec3(bx, by, bz) -- 491
			self.brush.angles = Vec3(-14, 10, -22) -- 492
		elseif inWrite then -- 492
			local strokeOsc = math.sin(writeProg * 28) -- 495
			local bx = lerp(ledgerX - 0.085, ledgerX + 0.075, writeProg) -- 496
			local bz = ledgerZ - 0.036 + math.cos(writeProg * 22) * 0.008 -- 497
			local by = paperTopY + math.max(0, strokeOsc) * 0.007 -- 498
			self.brush.position = Vec3(bx, by, bz) -- 499
			self.brush.angles = Vec3(-18 + strokeOsc * 5, 12, -20 + strokeOsc * 4) -- 500
		elseif inHover then -- 500
			local slideDown = smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.26, seqElapsed) -- 503
			local bx = lerp(ledgerX + 0.075, ledgerX - 0.042, slideDown) -- 504
			local bz = lerp(ledgerZ - 0.036, ledgerZ + 0.036, slideDown) -- 505
			local breathY = 0.022 + math.sin(self.time * 2.6) * 0.004 -- 506
			self.brush.position = Vec3(bx, paperTopY + breathY, bz) -- 507
			self.brush.angles = Vec3(-12, 8, -16) -- 508
		else -- 508
			local bx = lerp(ledgerX - 0.042, ledgerX + 0.25, retract) -- 511
			local by = lerp(paperTopY + 0.022, ledgerY + 0.022, retract) + math.sin(retract * math.pi) * 0.045 -- 512
			local bz = lerp(ledgerZ + 0.036, ledgerZ + 0.045, retract) -- 513
			self.brush.position = Vec3(bx, by, bz) -- 514
			self.brush.angles = Vec3( -- 515
				lerp(-12, 82, retract), -- 515
				18, -- 515
				lerp(-16, 12, retract) -- 515
			) -- 515
		end -- 515
	end -- 515
	local bowlSlide = handed and smoothstep(4.3, 5.05, seqElapsed) or 0 -- 520
	self.bowl.visible = bowlSlide > 0.01 -- 521
	if self.bowl.visible then -- 521
		local bowlX = lerp(ox + 6.56, ox + 6.32, bowlSlide) -- 523
		local bowlY = ledgerY + 0.002 -- 524
		local bowlZ = lerp(0.28, 0.16, bowlSlide) -- 525
		self.bowl.position = Vec3(bowlX, bowlY, bowlZ) -- 526
		self.bowl.angles = Vec3(0, 22, 0) -- 527
		if not paused and bowlSlide > 0.45 then -- 527
			self.steamTimer = self.steamTimer + safeDt -- 529
			if self.steamTimer >= 0.42 then -- 529
				self.steamTimer = 0 -- 531
				vfx:spawnWisp( -- 532
					bowlX + math.sin(self.time * 2.3) * 0.016, -- 533
					bowlY + 0.072, -- 534
					bowlZ + math.cos(self.time * 1.9) * 0.014, -- 535
					0.006, -- 536
					0.095, -- 537
					-0.004, -- 537
					0.28, -- 539
					216, -- 540
					204, -- 541
					180, -- 542
					1.25 -- 543
				) -- 543
			end -- 543
		end -- 543
	end -- 543
	local lampMoveT = handed and smoothstep(5.15, 6.75, seqElapsed) or 0 -- 550
	local guardVisible = self.doorOpenFrac > 0.06 or p.towerDoorOpen or handed -- 551
	self.guard.visible = guardVisible -- 552
	local targetGuardX = ox + 4.92 -- 554
	local targetGuardZ = -0.1 -- 555
	local targetGuardYaw = -90 -- 556
	local nextGuardAnim = "lantern" -- 557
	if handed then -- 557
		if lampMoveT > 0.02 and lampMoveT < 0.96 then -- 557
			targetGuardX = lerp(ox + 6.16, ox + 6.62, lampMoveT) -- 562
			targetGuardZ = lerp(-0.46, -0.76, lampMoveT) -- 563
			targetGuardYaw = lerp( -- 564
				-18, -- 564
				-152, -- 564
				smoothstep(0.05, 0.35, lampMoveT) -- 564
			) -- 564
			nextGuardAnim = "carry_lamp" -- 565
		elseif lampMoveT >= 0.96 then -- 565
			targetGuardX = ox + 6.18 -- 568
			targetGuardZ = -0.78 -- 569
			targetGuardYaw = -16 -- 570
			nextGuardAnim = "idle" -- 571
		elseif inHover then -- 571
			targetGuardX = ox + 6.16 -- 573
			targetGuardZ = -0.46 -- 574
			targetGuardYaw = -18 -- 575
			nextGuardAnim = "hover" -- 576
		elseif inWrite or seqElapsed >= 1.4 then -- 576
			targetGuardX = ox + 6.16 -- 578
			targetGuardZ = -0.46 -- 579
			targetGuardYaw = -16 -- 580
			nextGuardAnim = seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec and "write" or "idle" -- 581
		else -- 581
			targetGuardX = ox + 6.16 -- 583
			targetGuardZ = -0.46 -- 584
			targetGuardYaw = -18 -- 585
			nextGuardAnim = "idle" -- 586
		end -- 586
	elseif phase == "tower-desk" or p.deskHold >= 12 then -- 586
		targetGuardX = ox + 6.16 -- 589
		targetGuardZ = -0.46 -- 590
		targetGuardYaw = -22 -- 591
		nextGuardAnim = p.deskHold >= 20 and "write" or "idle" -- 592
	elseif phase == "tower-enter" then -- 592
		local stepIn = smoothstep(doorX + 0.1, ox + 5.2, p.player.x / 100) -- 594
		targetGuardX = lerp(ox + 4.96, ox + 6.16, stepIn) -- 595
		targetGuardZ = lerp(-0.14, -0.46, stepIn) -- 596
		targetGuardYaw = stepIn > 0.12 and stepIn < 0.88 and 78 or lerp(-86, -22, stepIn) -- 597
		nextGuardAnim = stepIn > 0.12 and stepIn < 0.88 and "walk" or (self.doorOpenFrac < 0.65 and "open_door" or "lantern") -- 598
	else -- 598
		targetGuardX = ox + 4.92 -- 600
		targetGuardZ = -0.1 -- 601
		targetGuardYaw = -88 -- 602
		nextGuardAnim = "open_door" -- 603
	end -- 603
	if not paused then -- 603
		local gRate = handed and lampMoveT > 0.02 and 7 or 4.2 -- 607
		self.guardWalkX = self.guardWalkX + (targetGuardX - self.guardWalkX) * math.min(1, safeDt * gRate) -- 608
		self.guardWalkZ = self.guardWalkZ + (targetGuardZ - self.guardWalkZ) * math.min(1, safeDt * gRate) -- 609
		self.guardYaw = self.guardYaw + (targetGuardYaw - self.guardYaw) * math.min(1, safeDt * 6) -- 610
	end -- 610
	self.guard.position = Vec3(self.guardWalkX, 0, self.guardWalkZ) -- 612
	self.guard.angles = Vec3(0, self.guardYaw, 0) -- 613
	if self.guardAnim ~= nextGuardAnim then -- 613
		self.guardAnim = nextGuardAnim -- 616
		self.guard:play(nextGuardAnim, nextGuardAnim ~= "open_door") -- 617
	end -- 617
	local lx = ox + 6.44 -- 621
	local ly = ledgerY -- 622
	local lz = -0.16 -- 623
	if not p.towerDoorOpen and not handed then -- 623
		lx = doorX + 0.45 -- 627
		ly = 0.46 -- 628
		lz = -0.05 -- 629
	elseif phase == "tower-enter" and p.player.x / 100 < ox + 5.1 then -- 629
		local stepIn = smoothstep(doorX + 0.1, ox + 5.1, p.player.x / 100) -- 632
		lx = lerp(self.guardWalkX - 0.18, ox + 6.44, stepIn) -- 633
		ly = lerp(0.56, ledgerY, stepIn) -- 634
		lz = lerp(self.guardWalkZ + 0.1, -0.16, stepIn) -- 635
	elseif lampMoveT > 0.005 then -- 635
		local arcLift = math.sin(lampMoveT * math.pi) * 0.24 -- 638
		lx = lerp(ox + 6.44, ox + 6.7, lampMoveT) -- 639
		ly = lerp(ledgerY, 0.95, lampMoveT) + arcLift -- 640
		lz = lerp(-0.16, -1.24, lampMoveT) -- 641
	end -- 641
	self.lantern.visible = true -- 644
	self.lantern.position = Vec3(lx, ly, lz) -- 645
	local lanternSway = lampMoveT > 0.05 and lampMoveT < 0.92 and math.sin(self.time * 5.2) * 8 or math.sin(self.time * 1.9) * 1.4 -- 646
	self.lantern.angles = Vec3(0, 0, lanternSway) -- 649
	if applyLights then -- 649
		local warmShift = lampMoveT -- 653
		local lampPulse = 0.94 + math.sin(self.time * 2.8) * 0.06 -- 654
		moonLight.color = Color3( -- 656
			math.floor(lerp(126, 134, warmShift) + 0.5), -- 657
			math.floor(lerp(158, 166, warmShift) + 0.5), -- 658
			math.floor(lerp(208, 218, warmShift) + 0.5) -- 659
		) -- 659
		moonLight.intensity = lerp(1.32, 1.05, warmShift) -- 661
		moonLight.angles = Vec3(-42, -34, 0) -- 662
		fillLight.color = Color3( -- 664
			math.floor(lerp(62, 108, warmShift) + 0.5), -- 665
			math.floor(lerp(80, 92, warmShift) + 0.5), -- 666
			math.floor(lerp(108, 86, warmShift) + 0.5) -- 667
		) -- 667
		fillLight.intensity = lerp(0.48, 0.62, warmShift) -- 669
		roomLightA.color = Color3(255, 198, 110) -- 672
		roomLightA.intensity = (1.15 + self.doorOpenFrac * 2.55 + warmShift * 1.25) * lampPulse -- 673
		roomLightA.range = 6.2 -- 674
		roomLightA.position = Vec3(lx, ly + 0.22, lz + 0.14) -- 675
		if not p.towerDoorOpen and not handed then -- 675
			local replyPulse = inKnock and p.phaseTick >= replyTick and 1.45 or 1 -- 679
			roomLightB.color = Color3(255, 204, 122) -- 680
			roomLightB.intensity = 1.55 * replyPulse * lampPulse -- 681
			roomLightB.range = 3.2 -- 682
			roomLightB.position = Vec3(doorX - 0.08, 0.72, 0.25) -- 683
		else -- 683
			roomLightB.color = Color3(252, 224, 168) -- 685
			roomLightB.intensity = (1.1 + (handed and 0.65 or 0.25)) * lampPulse -- 686
			roomLightB.range = 3.6 -- 687
			roomLightB.position = Vec3(ledgerX - 0.06, 0.92, ledgerZ + 0.22) -- 688
		end -- 688
	end -- 688
	return { -- 692
		doorOpenFrac = self.doorOpenFrac, -- 693
		guardAnim = self.guardAnim, -- 694
		doorAnim = self.doorAnim, -- 695
		paperVisible = self.paperSurface ~= nil and self.paperSurface.visible, -- 696
		brushVisible = brushVisible, -- 697
		bowlVisible = self.bowl.visible, -- 698
		lampAtWindow = lampMoveT >= 0.92, -- 699
		row1CharsShown = math.max(0, self.lastRow1Count) -- 700
	} -- 700
end -- 340
return ____exports -- 340