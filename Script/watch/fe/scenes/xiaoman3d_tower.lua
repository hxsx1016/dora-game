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
local ____platform = require("Script.watch.platform") -- 16
local isMobilePlatform = ____platform.isMobilePlatform -- 16
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 18
local TOWER_ENDING_TIMINGS = ____tower_endings.TOWER_ENDING_TIMINGS -- 18
local PATH_DOOR = "assets/xiaoman3d/door.glb" -- 20
local PATH_DOOR_EXT = "assets/xiaoman3d/door_ext.glb" -- 21
local PATH_GUARD = "assets/xiaoman3d/guard.glb" -- 22
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 23
local PATH_LEDGER = "assets/xiaoman3d/ledger.glb" -- 24
local PATH_POUCH = "assets/xiaoman3d/pouch.glb" -- 25
local PATH_BRUSH = "assets/xiaoman3d/brush.glb" -- 26
local PATH_BOWL = "assets/xiaoman3d/bowl.glb" -- 27
local FONT_BODY = "assets/font/lxgw-neo-zhisong.ttf" -- 29
local FONT_BRUSH = "assets/font/longcang-brush.ttf" -- 30
local ROW1_FULL_TEXT = "小满 · 已收" -- 32
local ROW1_SUB_TEXT = "城西至北塔 · 独行" -- 33
local HEADER_TEXT = "北塔值夜收籍 · 末页" -- 34
local ROW1_LABEL = "肆拾壹" -- 35
local ROW2_LABEL = "肆拾贰" -- 36
local COLOPHON_TEXT = "向西守望" -- 37
local ROW1_CHARS = { -- 40
	"小", -- 40
	"满", -- 40
	" ", -- 40
	"·", -- 40
	" ", -- 40
	"已", -- 40
	"收" -- 40
} -- 40
local ROW1_SUB_CHARS = { -- 41
	"城", -- 41
	"西", -- 41
	"至", -- 41
	"北", -- 41
	"塔", -- 41
	" ", -- 41
	"·", -- 41
	" ", -- 41
	"独", -- 41
	"行" -- 41
} -- 41
local function clamp01(v) -- 43
	if v <= 0 then -- 43
		return 0 -- 44
	end -- 44
	if v >= 1 then -- 44
		return 1 -- 45
	end -- 45
	return v -- 46
end -- 43
local function smoothstep(e0, e1, x) -- 49
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 50
	return t * t * (3 - 2 * t) -- 51
end -- 49
local function lerp(a, b, t) -- 54
	return a + (b - a) * t -- 55
end -- 54
local function mountModel(parent, path) -- 58
	local m = Model3D(path) -- 59
	if m.parent ~= nil then -- 59
		m:removeFromParent(false) -- 61
	end -- 61
	parent:addChild(m) -- 63
	m.visible = false -- 64
	return m -- 65
end -- 58
____exports.Xiaoman3DTowerController = __TS__Class() -- 79
local Xiaoman3DTowerController = ____exports.Xiaoman3DTowerController -- 79
Xiaoman3DTowerController.name = "Xiaoman3DTowerController" -- 79
function Xiaoman3DTowerController.prototype.____constructor(self, root) -- 119
	self.container = Node3D() -- 80
	self.doorPivot = Node3D() -- 81
	self.doorExtPivot = Node3D() -- 82
	self.paperReady = false -- 95
	self.lastRow1Count = -1 -- 102
	self.lastSubCount = -1 -- 103
	self.lastHoverGlow = -1 -- 104
	self.lastColophonAlpha = -1 -- 105
	self.doorAnim = "" -- 107
	self.guardAnim = "" -- 108
	self.doorOpenFrac = 0 -- 109
	self.guardWalkX = 4.92 -- 110
	self.guardWalkZ = -0.1 -- 111
	self.guardYaw = -90 -- 112
	self.time = 0 -- 113
	self.steamTimer = 0 -- 114
	self.lastKnockCount = 0 -- 115
	self.lastReplyTriggered = false -- 116
	self.animatedModels = {} -- 117
	root:addChild(self.container) -- 120
	self.container:addChild(self.doorPivot) -- 121
	self.doorPivot:addChild(self.doorExtPivot) -- 122
	self.doorPivot.visible = false -- 123
	self.doorExtPivot.visible = false -- 124
end -- 119
function Xiaoman3DTowerController.prototype.resetRoom(self, p) -- 127
	local ox = p.ox / 100 -- 128
	self.doorOpenFrac = p.towerDoorOpen and 1 or 0 -- 129
	self.guardWalkX = ox + (p.towerDoorOpen and 6.16 or 4.92) -- 130
	self.guardWalkZ = p.towerDoorOpen and -0.46 or -0.1 -- 131
	self.guardYaw = p.towerDoorOpen and -12 or -90 -- 132
	self.lastKnockCount = p.knocks -- 133
	self.lastReplyTriggered = p.towerDoorOpen -- 134
	self.steamTimer = 0 -- 135
	self.lastRow1Count = -1 -- 136
	self.lastSubCount = -1 -- 137
	self.lastHoverGlow = -1 -- 138
	self.lastColophonAlpha = -1 -- 139
end -- 127
function Xiaoman3DTowerController.prototype.hide(self) -- 142
	self.doorPivot.visible = false -- 143
	self.doorExtPivot.visible = false -- 144
	if self.door ~= nil then -- 144
		self.door.visible = false -- 145
	end -- 145
	if self.doorExt ~= nil then -- 145
		self.doorExt.visible = false -- 146
	end -- 146
	if self.guard ~= nil then -- 146
		self.guard.visible = false -- 147
	end -- 147
	if self.lantern ~= nil then -- 147
		self.lantern.visible = false -- 148
	end -- 148
	if self.ledger ~= nil then -- 148
		self.ledger.visible = false -- 149
	end -- 149
	if self.pouch ~= nil then -- 149
		self.pouch.visible = false -- 150
	end -- 150
	if self.brush ~= nil then -- 150
		self.brush.visible = false -- 151
	end -- 151
	if self.bowl ~= nil then -- 151
		self.bowl.visible = false -- 152
	end -- 152
	if self.paperSurface ~= nil then -- 152
		self.paperSurface.visible = false -- 153
	end -- 153
end -- 142
function Xiaoman3DTowerController.prototype.setPaused(self, paused) -- 156
	local i = 0 -- 157
	do -- 157
		i = 0 -- 158
		while i < #self.animatedModels do -- 158
			local m = self.animatedModels[i + 1] -- 159
			if paused then -- 159
				if not m.paused then -- 159
					m:pause() -- 161
				end -- 161
			elseif m.paused then -- 161
				m:resume() -- 163
			end -- 163
			i = i + 1 -- 158
		end -- 158
	end -- 158
end -- 156
function Xiaoman3DTowerController.prototype.ensurePaperSurface(self) -- 168
	if self.paperReady then -- 168
		return -- 170
	end -- 170
	self.paperReady = true -- 172
	local mobile = isMobilePlatform() -- 173
	local texScale = mobile and 0.5 or 1 -- 174
	local pw = 640 -- 175
	local ph = 420 -- 176
	local root2d -- 177
	do -- 177
		local function ____catch() -- 177
			if root2d ~= nil then -- 177
				root2d:cleanup() -- 233
			end -- 233
			self.paperDraw = nil -- 234
			self.paperSurface = nil -- 235
		end -- 235
		local ____try = pcall(function() -- 235
			root2d = Node() -- 179
			root2d.size = Size(pw, ph) -- 180
			root2d.scaleX = texScale -- 181
			root2d.scaleY = texScale -- 182
			local draw = DrawNode() -- 184
			self.paperDraw = draw -- 185
			root2d:addChild(draw) -- 186
			local function mkLabel(font, sz, text, x, y, col, align) -- 189
				if align == nil then -- 189
					align = "Left" -- 189
				end -- 189
				local lb = Label(font, sz) -- 190
				if lb ~= nil then -- 190
					lb.text = text -- 192
					lb.alignment = align -- 193
					lb.color = col -- 194
					lb.anchor = Vec2(align == "Center" and 0.5 or 0, 0.5) -- 195
					lb.position = Vec2(x, y) -- 196
					root2d:addChild(lb) -- 197
				end -- 197
				return lb -- 199
			end -- 189
			local inkDark = Color(30, 26, 22, 245) -- 202
			local inkSub = Color(78, 66, 54, 215) -- 203
			local vermilion = Color(148, 56, 44, 210) -- 204
			local warmCol = Color(98, 72, 46, 220) -- 205
			self.lblHeader = mkLabel( -- 207
				FONT_BODY, -- 207
				26, -- 207
				HEADER_TEXT, -- 207
				pw * 0.5, -- 207
				ph - 48, -- 207
				inkDark, -- 207
				"Center" -- 207
			) -- 207
			self.lblRow1Tag = mkLabel( -- 208
				FONT_BODY, -- 208
				24, -- 208
				ROW1_LABEL, -- 208
				64, -- 208
				ph - 138, -- 208
				vermilion, -- 208
				"Left" -- 208
			) -- 208
			self.lblRow1Main = mkLabel( -- 209
				FONT_BODY, -- 209
				40, -- 209
				"", -- 209
				168, -- 209
				ph - 138, -- 209
				inkDark, -- 209
				"Left" -- 209
			) -- 209
			self.lblRow1Sub = mkLabel( -- 210
				FONT_BODY, -- 210
				22, -- 210
				"", -- 210
				168, -- 210
				ph - 186, -- 210
				inkSub, -- 210
				"Left" -- 210
			) -- 210
			self.lblRow2Tag = mkLabel( -- 211
				FONT_BODY, -- 211
				24, -- 211
				ROW2_LABEL, -- 211
				64, -- 211
				ph - 278, -- 211
				vermilion, -- 211
				"Left" -- 211
			) -- 211
			self.lblColophon = mkLabel( -- 212
				FONT_BRUSH, -- 212
				32, -- 212
				COLOPHON_TEXT, -- 212
				pw - 94, -- 212
				54, -- 212
				warmCol, -- 212
				"Center" -- 212
			) -- 212
			if self.lblColophon ~= nil then -- 212
				self.lblColophon.opacity = 0 -- 214
			end -- 214
			local surf = Surface3D( -- 218
				root2d, -- 218
				Size(0.345, 0.226), -- 218
				Size( -- 218
					math.floor(pw * texScale + 0.5), -- 218
					math.floor(ph * texScale + 0.5) -- 218
				) -- 218
			) -- 218
			if surf ~= nil then -- 218
				surf.angles = Vec3(90, 0, 0) -- 221
				surf.scale = Vec3(-1, -1, 1) -- 222
				surf.visible = false -- 223
				self.paperSurface = surf -- 224
				self.container:addChild(surf) -- 225
			else -- 225
				root2d:cleanup() -- 227
				self.paperDraw = nil -- 228
				self.paperSurface = nil -- 229
			end -- 229
			self:redrawPaperBase(0, 0) -- 231
		end) -- 231
		if not ____try then -- 231
			____catch() -- 231
		end -- 231
	end -- 231
end -- 168
function Xiaoman3DTowerController.prototype.redrawPaperBase(self, row1StrokeFrac, hoverGlow) -- 239
	local draw = self.paperDraw -- 240
	if draw == nil then -- 240
		return -- 242
	end -- 242
	local pw = 640 -- 244
	local ph = 420 -- 245
	draw:clear() -- 246
	draw:drawRect( -- 249
		Rect(0, 0, pw, ph), -- 249
		Color(238, 229, 206, 255) -- 249
	) -- 249
	draw:drawRect( -- 250
		Rect(10, 10, pw - 20, ph - 20), -- 250
		Color(244, 236, 215, 255) -- 250
	) -- 250
	local redLine = Color(152, 62, 48, 175) -- 253
	local redSoft = Color(152, 62, 48, 110) -- 254
	local function drawBorder(x, y, w, h, th, c) -- 255
		draw:drawSegment( -- 256
			Vec2(x, y), -- 256
			Vec2(x + w, y), -- 256
			th, -- 256
			c -- 256
		) -- 256
		draw:drawSegment( -- 257
			Vec2(x + w, y), -- 257
			Vec2(x + w, y + h), -- 257
			th, -- 257
			c -- 257
		) -- 257
		draw:drawSegment( -- 258
			Vec2(x + w, y + h), -- 258
			Vec2(x, y + h), -- 258
			th, -- 258
			c -- 258
		) -- 258
		draw:drawSegment( -- 259
			Vec2(x, y + h), -- 259
			Vec2(x, y), -- 259
			th, -- 259
			c -- 259
		) -- 259
	end -- 255
	drawBorder( -- 261
		22, -- 261
		22, -- 261
		pw - 44, -- 261
		ph - 44, -- 261
		2.4, -- 261
		redLine -- 261
	) -- 261
	drawBorder( -- 262
		29, -- 262
		29, -- 262
		pw - 58, -- 262
		ph - 58, -- 262
		1.1, -- 262
		redSoft -- 262
	) -- 262
	draw:drawRect( -- 265
		Rect(pw * 0.5 - 7, 22, 14, ph - 44), -- 265
		Color(188, 174, 146, 52) -- 265
	) -- 265
	draw:drawSegment( -- 266
		Vec2(pw * 0.5, 22), -- 266
		Vec2(pw * 0.5, ph - 22), -- 266
		1, -- 266
		Color(128, 112, 92, 95) -- 266
	) -- 266
	draw:drawSegment( -- 269
		Vec2(32, ph - 82), -- 269
		Vec2(pw - 32, ph - 82), -- 269
		1.6, -- 269
		redLine -- 269
	) -- 269
	draw:drawSegment( -- 270
		Vec2(32, ph - 224), -- 270
		Vec2(pw - 32, ph - 224), -- 270
		1.4, -- 270
		redLine -- 270
	) -- 270
	draw:drawSegment( -- 271
		Vec2(32, ph - 344), -- 271
		Vec2(pw - 32, ph - 344), -- 271
		1.1, -- 271
		redSoft -- 271
	) -- 271
	draw:drawSegment( -- 272
		Vec2(146, ph - 344), -- 272
		Vec2(146, ph - 82), -- 272
		1.2, -- 272
		redSoft -- 272
	) -- 272
	if row1StrokeFrac > 0.02 then -- 272
		local lineLen = 285 * clamp01(row1StrokeFrac) -- 276
		draw:drawSegment( -- 277
			Vec2(166, ph - 160), -- 277
			Vec2(166 + lineLen, ph - 160), -- 277
			1.6, -- 277
			Color(52, 44, 36, 72) -- 277
		) -- 277
	end -- 277
	if hoverGlow > 0.02 then -- 277
		draw:drawCircle( -- 282
			Vec2(215, ph - 278), -- 282
			16, -- 282
			Color( -- 282
				34, -- 282
				28, -- 282
				22, -- 282
				math.floor(38 * hoverGlow + 0.5) -- 282
			) -- 282
		) -- 282
		draw:drawCircle( -- 283
			Vec2(215, ph - 278), -- 283
			8, -- 283
			Color( -- 283
				20, -- 283
				18, -- 283
				16, -- 283
				math.floor(48 * hoverGlow + 0.5) -- 283
			) -- 283
		) -- 283
	end -- 283
end -- 239
function Xiaoman3DTowerController.prototype.updatePaperContent(self, seq, handed) -- 287
	if self.paperSurface == nil then -- 287
		return -- 289
	end -- 289
	local row1Prog = handed and clamp01((seq - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 291
	local subProg = handed and clamp01((seq - (TOWER_ENDING_TIMINGS.row1StartSec + 0.55)) / 0.7) or 0 -- 294
	local hoverGlow = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seq) * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec, TOWER_ENDING_TIMINGS.pivotEndSec + 0.45, seq)) or 0 -- 297
	local colophonA = handed and smoothstep(6.2, 7.1, seq) or 0 -- 301
	local r1Count = math.floor(row1Prog * #ROW1_CHARS + 0.5) -- 303
	local subCount = math.floor(subProg * #ROW1_SUB_CHARS + 0.5) -- 304
	if r1Count ~= self.lastRow1Count then -- 304
		self.lastRow1Count = r1Count -- 307
		if self.lblRow1Main ~= nil then -- 307
			local txt = "" -- 309
			local i = 0 -- 310
			do -- 310
				i = 0 -- 311
				while i < r1Count do -- 311
					txt = txt .. ROW1_CHARS[i + 1] -- 311
					i = i + 1 -- 311
				end -- 311
			end -- 311
			self.lblRow1Main.text = txt -- 312
		end -- 312
	end -- 312
	if subCount ~= self.lastSubCount then -- 312
		self.lastSubCount = subCount -- 316
		if self.lblRow1Sub ~= nil then -- 316
			local txt = "" -- 318
			local i = 0 -- 319
			do -- 319
				i = 0 -- 320
				while i < subCount do -- 320
					txt = txt .. ROW1_SUB_CHARS[i + 1] -- 320
					i = i + 1 -- 320
				end -- 320
			end -- 320
			self.lblRow1Sub.text = txt -- 321
		end -- 321
	end -- 321
	local qHover = math.floor(hoverGlow * 20 + 0.5) -- 324
	if qHover ~= self.lastHoverGlow or r1Count > 0 and row1Prog < 1 then -- 324
		self.lastHoverGlow = qHover -- 326
		self:redrawPaperBase(row1Prog, hoverGlow) -- 327
	end -- 327
	if self.lblColophon ~= nil and math.abs(colophonA - self.lastColophonAlpha) > 0.02 then -- 327
		self.lastColophonAlpha = colophonA -- 330
		self.lblColophon.opacity = colophonA -- 331
	end -- 331
end -- 287
function Xiaoman3DTowerController.prototype.update(self, p, dt, seqElapsed, moonLight, fillLight, roomLightA, roomLightB, vfx, onShake) -- 335
	local ox = p.ox / 100 -- 346
	local ____opt_4 = p.room.story -- 346
	local ____opt_2 = ____opt_4 and ____opt_4.tower -- 346
	local doorX = (____opt_2 and ____opt_2.doorX or p.ox + 445) / 100 -- 347
	local ____opt_8 = p.room.story -- 347
	local ____opt_6 = ____opt_8 and ____opt_8.tower -- 347
	local knockTicks = ____opt_6 and ____opt_6.knockTicks or 90 -- 348
	local paused = p.paused or dt <= 0 -- 349
	local safeDt = paused and 0 or math.min(0.05, dt) -- 350
	if not paused then -- 350
		self.time = self.time + safeDt -- 352
	end -- 352
	if self.door == nil then -- 352
		self.door = mountModel(self.doorPivot, PATH_DOOR) -- 357
		local ____self_animatedModels_10 = self.animatedModels -- 357
		____self_animatedModels_10[#____self_animatedModels_10 + 1] = self.door -- 358
	end -- 358
	if self.doorExt == nil then -- 358
		self.doorExt = mountModel(self.doorExtPivot, PATH_DOOR_EXT) -- 361
	end -- 361
	if self.guard == nil then -- 361
		self.guard = mountModel(self.container, PATH_GUARD) -- 364
		local ____self_animatedModels_11 = self.animatedModels -- 364
		____self_animatedModels_11[#____self_animatedModels_11 + 1] = self.guard -- 365
	end -- 365
	if self.lantern == nil then -- 365
		self.lantern = mountModel(self.container, PATH_LANTERN) -- 368
	end -- 368
	if self.ledger == nil then -- 368
		self.ledger = mountModel(self.container, PATH_LEDGER) -- 371
	end -- 371
	if self.pouch == nil then -- 371
		self.pouch = mountModel(self.container, PATH_POUCH) -- 374
	end -- 374
	if self.brush == nil then -- 374
		self.brush = mountModel(self.container, PATH_BRUSH) -- 377
	end -- 377
	if self.bowl == nil then -- 377
		self.bowl = mountModel(self.container, PATH_BOWL) -- 380
	end -- 380
	self:ensurePaperSurface() -- 382
	local phase = p.phase -- 384
	local handed = p.towerHanded or phase == "tower-given" or phase == "tower-end" -- 385
	local inKnock = phase == "tower-knock" -- 389
	local replyTick = math.floor(knockTicks * 0.48 + 0.5) -- 390
	local preCreak = inKnock and smoothstep(knockTicks * 0.72, knockTicks, p.phaseTick) * 0.22 or 0 -- 391
	local targetOpen = p.towerDoorOpen and 1 or preCreak -- 392
	if not paused then -- 392
		local openRate = p.towerDoorOpen and 3.8 or 6 -- 394
		self.doorOpenFrac = self.doorOpenFrac + (targetOpen - self.doorOpenFrac) * math.min(1, safeDt * openRate) -- 395
		if math.abs(targetOpen - self.doorOpenFrac) < 0.004 then -- 395
			self.doorOpenFrac = targetOpen -- 397
		end -- 397
	end -- 397
	if inKnock and p.knocks > self.lastKnockCount then -- 397
		self.lastKnockCount = p.knocks -- 403
		onShake(0.32) -- 404
		vfx:spawnKnockDust(doorX, 0.56, 0.04) -- 405
	end -- 405
	if inKnock and p.phaseTick >= replyTick and not self.lastReplyTriggered then -- 405
		self.lastReplyTriggered = true -- 408
		onShake(0.24) -- 409
		vfx:spawnKnockDust(doorX, 0.54, -0.04) -- 410
	end -- 410
	local nextDoorAnim = "idle" -- 414
	if inKnock then -- 414
		nextDoorAnim = p.phaseTick >= replyTick and "reply" or "knock" -- 416
	end -- 416
	if self.doorAnim ~= nextDoorAnim then -- 416
		self.doorAnim = nextDoorAnim -- 419
		self.door:play(nextDoorAnim, false) -- 420
	end -- 420
	local doorJitter = inKnock and ((p.phaseTick < 26 or p.phaseTick >= replyTick and p.phaseTick <= replyTick + 22) and math.sin(self.time * 52) * 1.35 or 0) or 0 -- 422
	self.doorPivot.visible = true -- 426
	self.doorPivot.position = Vec3(doorX + 0.03, 0, -0.44) -- 427
	self.doorPivot.angles = Vec3(0, self.doorOpenFrac * 92 + doorJitter, 0) -- 428
	self.door.visible = true -- 429
	self.door.position = Vec3(0, 0, 0) -- 430
	self.door.scale = Vec3(1, 1, 1) -- 431
	self.door.angles = Vec3(0, 0, 0) -- 432
	self.doorExtPivot.visible = true -- 433
	self.doorExtPivot.position = Vec3(-0.03, 0, 0.8) -- 434
	self.doorExtPivot.angles = Vec3(0, -self.doorOpenFrac * 170, 0) -- 435
	self.doorExt.visible = true -- 436
	self.doorExt.position = Vec3(0, 0, 0) -- 437
	self.doorExt.scale = Vec3(1, 1, 1) -- 438
	self.doorExt.angles = Vec3(0, 0, 0) -- 439
	local ledgerX = ox + 6.06 -- 442
	local ledgerY = 0.32 -- 443
	local ledgerZ = -0.04 -- 444
	self.ledger.visible = true -- 445
	self.ledger.position = Vec3(ledgerX, ledgerY, ledgerZ) -- 446
	self.ledger.angles = Vec3(0, 0, 0) -- 447
	if self.paperSurface ~= nil then -- 447
		self.paperSurface.visible = true -- 450
		self.paperSurface.position = Vec3(ledgerX - 0.008, ledgerY + 0.036, ledgerZ) -- 452
		self.paperSurface.angles = Vec3(90, 0, 0) -- 453
		self.paperSurface.scale = Vec3(-1, -1, 1) -- 454
		self:updatePaperContent(seqElapsed, handed) -- 455
	end -- 455
	local showPouch = p.deskHold >= 12 or handed -- 459
	self.pouch.visible = showPouch -- 460
	if showPouch then -- 460
		local settle = handed and 1 or smoothstep(12, 26, p.deskHold) -- 462
		self.pouch.position = Vec3(ox + 5.72, ledgerY + (1 - settle) * 0.14, 0.1) -- 463
		self.pouch.angles = Vec3(0, 14, 0) -- 464
	end -- 464
	local writeProg = handed and clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 468
	local inWrite = handed and seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.18 and seqElapsed < TOWER_ENDING_TIMINGS.pivotStartSec -- 471
	local inHover = handed and seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec and seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec + 0.35 -- 472
	local retract = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.15, TOWER_ENDING_TIMINGS.pivotEndSec + 0.85, seqElapsed) or 0 -- 473
	local brushVisible = handed and seqElapsed >= 1.55 -- 475
	self.brush.visible = brushVisible -- 476
	if brushVisible then -- 476
		local paperTopY = ledgerY + 0.035 -- 478
		if seqElapsed < TOWER_ENDING_TIMINGS.row1StartSec then -- 478
			local dipT = smoothstep(1.55, TOWER_ENDING_TIMINGS.row1StartSec, seqElapsed) -- 481
			local bx = lerp(ledgerX + 0.24, ledgerX - 0.08, dipT) -- 482
			local by = paperTopY + math.sin(dipT * math.pi) * 0.055 -- 483
			local bz = lerp(ledgerZ - 0.01, ledgerZ - 0.035, dipT) -- 484
			self.brush.position = Vec3(bx, by, bz) -- 485
			self.brush.angles = Vec3(-14, 10, -22) -- 486
		elseif inWrite then -- 486
			local strokeOsc = math.sin(writeProg * 28) -- 489
			local bx = lerp(ledgerX - 0.085, ledgerX + 0.075, writeProg) -- 490
			local bz = ledgerZ - 0.036 + math.cos(writeProg * 22) * 0.008 -- 491
			local by = paperTopY + math.max(0, strokeOsc) * 0.007 -- 492
			self.brush.position = Vec3(bx, by, bz) -- 493
			self.brush.angles = Vec3(-18 + strokeOsc * 5, 12, -20 + strokeOsc * 4) -- 494
		elseif inHover then -- 494
			local slideDown = smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.26, seqElapsed) -- 497
			local bx = lerp(ledgerX + 0.075, ledgerX - 0.042, slideDown) -- 498
			local bz = lerp(ledgerZ - 0.036, ledgerZ + 0.036, slideDown) -- 499
			local breathY = 0.022 + math.sin(self.time * 2.6) * 0.004 -- 500
			self.brush.position = Vec3(bx, paperTopY + breathY, bz) -- 501
			self.brush.angles = Vec3(-12, 8, -16) -- 502
		else -- 502
			local bx = lerp(ledgerX - 0.042, ledgerX + 0.25, retract) -- 505
			local by = lerp(paperTopY + 0.022, ledgerY + 0.022, retract) + math.sin(retract * math.pi) * 0.045 -- 506
			local bz = lerp(ledgerZ + 0.036, ledgerZ + 0.045, retract) -- 507
			self.brush.position = Vec3(bx, by, bz) -- 508
			self.brush.angles = Vec3( -- 509
				lerp(-12, 82, retract), -- 509
				18, -- 509
				lerp(-16, 12, retract) -- 509
			) -- 509
		end -- 509
	end -- 509
	local bowlSlide = handed and smoothstep(4.3, 5.05, seqElapsed) or 0 -- 514
	self.bowl.visible = bowlSlide > 0.01 -- 515
	if self.bowl.visible then -- 515
		local bowlX = lerp(ox + 6.56, ox + 6.32, bowlSlide) -- 517
		local bowlY = ledgerY + 0.002 -- 518
		local bowlZ = lerp(0.28, 0.16, bowlSlide) -- 519
		self.bowl.position = Vec3(bowlX, bowlY, bowlZ) -- 520
		self.bowl.angles = Vec3(0, 22, 0) -- 521
		if not paused and bowlSlide > 0.45 then -- 521
			self.steamTimer = self.steamTimer + safeDt -- 523
			if self.steamTimer >= 0.42 then -- 523
				self.steamTimer = 0 -- 525
				vfx:spawnWisp( -- 526
					bowlX + math.sin(self.time * 2.3) * 0.016, -- 527
					bowlY + 0.072, -- 528
					bowlZ + math.cos(self.time * 1.9) * 0.014, -- 529
					0.006, -- 530
					0.095, -- 531
					-0.004, -- 531
					0.28, -- 533
					216, -- 534
					204, -- 535
					180, -- 536
					1.25 -- 537
				) -- 537
			end -- 537
		end -- 537
	end -- 537
	local lampMoveT = handed and smoothstep(5.15, 6.75, seqElapsed) or 0 -- 544
	local guardVisible = self.doorOpenFrac > 0.06 or p.towerDoorOpen or handed -- 545
	self.guard.visible = guardVisible -- 546
	local targetGuardX = ox + 4.92 -- 548
	local targetGuardZ = -0.1 -- 549
	local targetGuardYaw = -90 -- 550
	local nextGuardAnim = "lantern" -- 551
	if handed then -- 551
		if lampMoveT > 0.02 and lampMoveT < 0.96 then -- 551
			targetGuardX = lerp(ox + 6.16, ox + 6.62, lampMoveT) -- 556
			targetGuardZ = lerp(-0.46, -0.76, lampMoveT) -- 557
			targetGuardYaw = lerp( -- 558
				-18, -- 558
				-152, -- 558
				smoothstep(0.05, 0.35, lampMoveT) -- 558
			) -- 558
			nextGuardAnim = "carry_lamp" -- 559
		elseif lampMoveT >= 0.96 then -- 559
			targetGuardX = ox + 6.18 -- 562
			targetGuardZ = -0.78 -- 563
			targetGuardYaw = -16 -- 564
			nextGuardAnim = "idle" -- 565
		elseif inHover then -- 565
			targetGuardX = ox + 6.16 -- 567
			targetGuardZ = -0.46 -- 568
			targetGuardYaw = -18 -- 569
			nextGuardAnim = "hover" -- 570
		elseif inWrite or seqElapsed >= 1.4 then -- 570
			targetGuardX = ox + 6.16 -- 572
			targetGuardZ = -0.46 -- 573
			targetGuardYaw = -16 -- 574
			nextGuardAnim = seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec and "write" or "idle" -- 575
		else -- 575
			targetGuardX = ox + 6.16 -- 577
			targetGuardZ = -0.46 -- 578
			targetGuardYaw = -18 -- 579
			nextGuardAnim = "idle" -- 580
		end -- 580
	elseif phase == "tower-desk" or p.deskHold >= 12 then -- 580
		targetGuardX = ox + 6.16 -- 583
		targetGuardZ = -0.46 -- 584
		targetGuardYaw = -22 -- 585
		nextGuardAnim = p.deskHold >= 20 and "write" or "idle" -- 586
	elseif phase == "tower-enter" then -- 586
		local stepIn = smoothstep(doorX + 0.1, ox + 5.2, p.player.x / 100) -- 588
		targetGuardX = lerp(ox + 4.96, ox + 6.16, stepIn) -- 589
		targetGuardZ = lerp(-0.14, -0.46, stepIn) -- 590
		targetGuardYaw = stepIn > 0.12 and stepIn < 0.88 and 78 or lerp(-86, -22, stepIn) -- 591
		nextGuardAnim = stepIn > 0.12 and stepIn < 0.88 and "walk" or (self.doorOpenFrac < 0.65 and "open_door" or "lantern") -- 592
	else -- 592
		targetGuardX = ox + 4.92 -- 594
		targetGuardZ = -0.1 -- 595
		targetGuardYaw = -88 -- 596
		nextGuardAnim = "open_door" -- 597
	end -- 597
	if not paused then -- 597
		local gRate = handed and lampMoveT > 0.02 and 7 or 4.2 -- 601
		self.guardWalkX = self.guardWalkX + (targetGuardX - self.guardWalkX) * math.min(1, safeDt * gRate) -- 602
		self.guardWalkZ = self.guardWalkZ + (targetGuardZ - self.guardWalkZ) * math.min(1, safeDt * gRate) -- 603
		self.guardYaw = self.guardYaw + (targetGuardYaw - self.guardYaw) * math.min(1, safeDt * 6) -- 604
	end -- 604
	self.guard.position = Vec3(self.guardWalkX, 0, self.guardWalkZ) -- 606
	self.guard.angles = Vec3(0, self.guardYaw, 0) -- 607
	if self.guardAnim ~= nextGuardAnim then -- 607
		self.guardAnim = nextGuardAnim -- 610
		self.guard:play(nextGuardAnim, nextGuardAnim ~= "open_door") -- 611
	end -- 611
	local lx = ox + 6.44 -- 615
	local ly = ledgerY -- 616
	local lz = -0.16 -- 617
	if not p.towerDoorOpen and not handed then -- 617
		lx = doorX + 0.45 -- 621
		ly = 0.46 -- 622
		lz = -0.05 -- 623
	elseif phase == "tower-enter" and p.player.x / 100 < ox + 5.1 then -- 623
		local stepIn = smoothstep(doorX + 0.1, ox + 5.1, p.player.x / 100) -- 626
		lx = lerp(self.guardWalkX - 0.18, ox + 6.44, stepIn) -- 627
		ly = lerp(0.56, ledgerY, stepIn) -- 628
		lz = lerp(self.guardWalkZ + 0.1, -0.16, stepIn) -- 629
	elseif lampMoveT > 0.005 then -- 629
		local arcLift = math.sin(lampMoveT * math.pi) * 0.24 -- 632
		lx = lerp(ox + 6.44, ox + 6.7, lampMoveT) -- 633
		ly = lerp(ledgerY, 0.95, lampMoveT) + arcLift -- 634
		lz = lerp(-0.16, -1.24, lampMoveT) -- 635
	end -- 635
	self.lantern.visible = true -- 638
	self.lantern.position = Vec3(lx, ly, lz) -- 639
	local lanternSway = lampMoveT > 0.05 and lampMoveT < 0.92 and math.sin(self.time * 5.2) * 8 or math.sin(self.time * 1.9) * 1.4 -- 640
	self.lantern.angles = Vec3(0, 0, lanternSway) -- 643
	local warmShift = lampMoveT -- 646
	local lampPulse = 0.94 + math.sin(self.time * 2.8) * 0.06 -- 647
	moonLight.color = Color3( -- 649
		math.floor(lerp(126, 134, warmShift) + 0.5), -- 650
		math.floor(lerp(158, 166, warmShift) + 0.5), -- 651
		math.floor(lerp(208, 218, warmShift) + 0.5) -- 652
	) -- 652
	moonLight.intensity = lerp(1.32, 1.05, warmShift) -- 654
	moonLight.angles = Vec3(-42, -34, 0) -- 655
	fillLight.color = Color3( -- 657
		math.floor(lerp(62, 108, warmShift) + 0.5), -- 658
		math.floor(lerp(80, 92, warmShift) + 0.5), -- 659
		math.floor(lerp(108, 86, warmShift) + 0.5) -- 660
	) -- 660
	fillLight.intensity = lerp(0.48, 0.62, warmShift) -- 662
	roomLightA.color = Color3(255, 198, 110) -- 665
	roomLightA.intensity = (1.15 + self.doorOpenFrac * 2.55 + warmShift * 1.25) * lampPulse -- 666
	roomLightA.range = 6.2 -- 667
	roomLightA.position = Vec3(lx, ly + 0.22, lz + 0.14) -- 668
	if not p.towerDoorOpen and not handed then -- 668
		local replyPulse = inKnock and p.phaseTick >= replyTick and 1.45 or 1 -- 672
		roomLightB.color = Color3(255, 204, 122) -- 673
		roomLightB.intensity = 1.55 * replyPulse * lampPulse -- 674
		roomLightB.range = 3.2 -- 675
		roomLightB.position = Vec3(doorX - 0.08, 0.72, 0.25) -- 676
	else -- 676
		roomLightB.color = Color3(252, 224, 168) -- 678
		roomLightB.intensity = (1.1 + (handed and 0.65 or 0.25)) * lampPulse -- 679
		roomLightB.range = 3.6 -- 680
		roomLightB.position = Vec3(ledgerX - 0.06, 0.92, ledgerZ + 0.22) -- 681
	end -- 681
	return { -- 684
		doorOpenFrac = self.doorOpenFrac, -- 685
		guardAnim = self.guardAnim, -- 686
		doorAnim = self.doorAnim, -- 687
		paperVisible = self.paperSurface ~= nil and self.paperSurface.visible, -- 688
		brushVisible = brushVisible, -- 689
		bowlVisible = self.bowl.visible, -- 690
		lampAtWindow = lampMoveT >= 0.92, -- 691
		row1CharsShown = math.max(0, self.lastRow1Count) -- 692
	} -- 692
end -- 335
return ____exports -- 335