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
	do -- 176
		local function ____catch() -- 176
			self.paperSurface = nil -- 228
		end -- 228
		local ____try = pcall(function() -- 228
			local root2d = Node() -- 178
			root2d.size = Size(pw, ph) -- 179
			root2d.scaleX = texScale -- 180
			root2d.scaleY = texScale -- 181
			local draw = DrawNode() -- 183
			self.paperDraw = draw -- 184
			root2d:addChild(draw) -- 185
			local function mkLabel(font, sz, text, x, y, col, align) -- 188
				if align == nil then -- 188
					align = "Left" -- 188
				end -- 188
				local lb = Label(font, sz) -- 189
				if lb ~= nil then -- 189
					lb.text = text -- 191
					lb.alignment = align -- 192
					lb.color = col -- 193
					lb.anchor = Vec2(align == "Center" and 0.5 or 0, 0.5) -- 194
					lb.position = Vec2(x, y) -- 195
					root2d:addChild(lb) -- 196
				end -- 196
				return lb -- 198
			end -- 188
			local inkDark = Color(30, 26, 22, 245) -- 201
			local inkSub = Color(78, 66, 54, 215) -- 202
			local vermilion = Color(148, 56, 44, 210) -- 203
			local warmCol = Color(98, 72, 46, 220) -- 204
			self.lblHeader = mkLabel( -- 206
				FONT_BODY, -- 206
				26, -- 206
				HEADER_TEXT, -- 206
				pw * 0.5, -- 206
				ph - 48, -- 206
				inkDark, -- 206
				"Center" -- 206
			) -- 206
			self.lblRow1Tag = mkLabel( -- 207
				FONT_BODY, -- 207
				24, -- 207
				ROW1_LABEL, -- 207
				64, -- 207
				ph - 138, -- 207
				vermilion, -- 207
				"Left" -- 207
			) -- 207
			self.lblRow1Main = mkLabel( -- 208
				FONT_BODY, -- 208
				40, -- 208
				"", -- 208
				168, -- 208
				ph - 138, -- 208
				inkDark, -- 208
				"Left" -- 208
			) -- 208
			self.lblRow1Sub = mkLabel( -- 209
				FONT_BODY, -- 209
				22, -- 209
				"", -- 209
				168, -- 209
				ph - 186, -- 209
				inkSub, -- 209
				"Left" -- 209
			) -- 209
			self.lblRow2Tag = mkLabel( -- 210
				FONT_BODY, -- 210
				24, -- 210
				ROW2_LABEL, -- 210
				64, -- 210
				ph - 278, -- 210
				vermilion, -- 210
				"Left" -- 210
			) -- 210
			self.lblColophon = mkLabel( -- 211
				FONT_BRUSH, -- 211
				32, -- 211
				COLOPHON_TEXT, -- 211
				pw - 94, -- 211
				54, -- 211
				warmCol, -- 211
				"Center" -- 211
			) -- 211
			if self.lblColophon ~= nil then -- 211
				self.lblColophon.opacity = 0 -- 213
			end -- 213
			local surf = Surface3D( -- 217
				root2d, -- 217
				Size(0.345, 0.226), -- 217
				Size( -- 217
					math.floor(pw * texScale + 0.5), -- 217
					math.floor(ph * texScale + 0.5) -- 217
				) -- 217
			) -- 217
			if surf ~= nil then -- 217
				surf.angles = Vec3(90, 0, 0) -- 220
				surf.scale = Vec3(-1, -1, 1) -- 221
				surf.visible = false -- 222
				self.paperSurface = surf -- 223
				self.container:addChild(surf) -- 224
			end -- 224
			self:redrawPaperBase(0, 0) -- 226
		end) -- 226
		if not ____try then -- 226
			____catch() -- 226
		end -- 226
	end -- 226
end -- 168
function Xiaoman3DTowerController.prototype.redrawPaperBase(self, row1StrokeFrac, hoverGlow) -- 232
	local draw = self.paperDraw -- 233
	if draw == nil then -- 233
		return -- 235
	end -- 235
	local pw = 640 -- 237
	local ph = 420 -- 238
	draw:clear() -- 239
	draw:drawRect( -- 242
		Rect(0, 0, pw, ph), -- 242
		Color(238, 229, 206, 255) -- 242
	) -- 242
	draw:drawRect( -- 243
		Rect(10, 10, pw - 20, ph - 20), -- 243
		Color(244, 236, 215, 255) -- 243
	) -- 243
	local redLine = Color(152, 62, 48, 175) -- 246
	local redSoft = Color(152, 62, 48, 110) -- 247
	local function drawBorder(x, y, w, h, th, c) -- 248
		draw:drawSegment( -- 249
			Vec2(x, y), -- 249
			Vec2(x + w, y), -- 249
			th, -- 249
			c -- 249
		) -- 249
		draw:drawSegment( -- 250
			Vec2(x + w, y), -- 250
			Vec2(x + w, y + h), -- 250
			th, -- 250
			c -- 250
		) -- 250
		draw:drawSegment( -- 251
			Vec2(x + w, y + h), -- 251
			Vec2(x, y + h), -- 251
			th, -- 251
			c -- 251
		) -- 251
		draw:drawSegment( -- 252
			Vec2(x, y + h), -- 252
			Vec2(x, y), -- 252
			th, -- 252
			c -- 252
		) -- 252
	end -- 248
	drawBorder( -- 254
		22, -- 254
		22, -- 254
		pw - 44, -- 254
		ph - 44, -- 254
		2.4, -- 254
		redLine -- 254
	) -- 254
	drawBorder( -- 255
		29, -- 255
		29, -- 255
		pw - 58, -- 255
		ph - 58, -- 255
		1.1, -- 255
		redSoft -- 255
	) -- 255
	draw:drawRect( -- 258
		Rect(pw * 0.5 - 7, 22, 14, ph - 44), -- 258
		Color(188, 174, 146, 52) -- 258
	) -- 258
	draw:drawSegment( -- 259
		Vec2(pw * 0.5, 22), -- 259
		Vec2(pw * 0.5, ph - 22), -- 259
		1, -- 259
		Color(128, 112, 92, 95) -- 259
	) -- 259
	draw:drawSegment( -- 262
		Vec2(32, ph - 82), -- 262
		Vec2(pw - 32, ph - 82), -- 262
		1.6, -- 262
		redLine -- 262
	) -- 262
	draw:drawSegment( -- 263
		Vec2(32, ph - 224), -- 263
		Vec2(pw - 32, ph - 224), -- 263
		1.4, -- 263
		redLine -- 263
	) -- 263
	draw:drawSegment( -- 264
		Vec2(32, ph - 344), -- 264
		Vec2(pw - 32, ph - 344), -- 264
		1.1, -- 264
		redSoft -- 264
	) -- 264
	draw:drawSegment( -- 265
		Vec2(146, ph - 344), -- 265
		Vec2(146, ph - 82), -- 265
		1.2, -- 265
		redSoft -- 265
	) -- 265
	if row1StrokeFrac > 0.02 then -- 265
		local lineLen = 285 * clamp01(row1StrokeFrac) -- 269
		draw:drawSegment( -- 270
			Vec2(166, ph - 160), -- 270
			Vec2(166 + lineLen, ph - 160), -- 270
			1.6, -- 270
			Color(52, 44, 36, 72) -- 270
		) -- 270
	end -- 270
	if hoverGlow > 0.02 then -- 270
		draw:drawCircle( -- 275
			Vec2(215, ph - 278), -- 275
			16, -- 275
			Color( -- 275
				34, -- 275
				28, -- 275
				22, -- 275
				math.floor(38 * hoverGlow + 0.5) -- 275
			) -- 275
		) -- 275
		draw:drawCircle( -- 276
			Vec2(215, ph - 278), -- 276
			8, -- 276
			Color( -- 276
				20, -- 276
				18, -- 276
				16, -- 276
				math.floor(48 * hoverGlow + 0.5) -- 276
			) -- 276
		) -- 276
	end -- 276
end -- 232
function Xiaoman3DTowerController.prototype.updatePaperContent(self, seq, handed) -- 280
	if self.paperSurface == nil then -- 280
		return -- 282
	end -- 282
	local row1Prog = handed and clamp01((seq - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 284
	local subProg = handed and clamp01((seq - (TOWER_ENDING_TIMINGS.row1StartSec + 0.55)) / 0.7) or 0 -- 287
	local hoverGlow = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seq) * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec, TOWER_ENDING_TIMINGS.pivotEndSec + 0.45, seq)) or 0 -- 290
	local colophonA = handed and smoothstep(6.2, 7.1, seq) or 0 -- 294
	local r1Count = math.floor(row1Prog * #ROW1_CHARS + 0.5) -- 296
	local subCount = math.floor(subProg * #ROW1_SUB_CHARS + 0.5) -- 297
	if r1Count ~= self.lastRow1Count then -- 297
		self.lastRow1Count = r1Count -- 300
		if self.lblRow1Main ~= nil then -- 300
			local txt = "" -- 302
			local i = 0 -- 303
			do -- 303
				i = 0 -- 304
				while i < r1Count do -- 304
					txt = txt .. ROW1_CHARS[i + 1] -- 304
					i = i + 1 -- 304
				end -- 304
			end -- 304
			self.lblRow1Main.text = txt -- 305
		end -- 305
	end -- 305
	if subCount ~= self.lastSubCount then -- 305
		self.lastSubCount = subCount -- 309
		if self.lblRow1Sub ~= nil then -- 309
			local txt = "" -- 311
			local i = 0 -- 312
			do -- 312
				i = 0 -- 313
				while i < subCount do -- 313
					txt = txt .. ROW1_SUB_CHARS[i + 1] -- 313
					i = i + 1 -- 313
				end -- 313
			end -- 313
			self.lblRow1Sub.text = txt -- 314
		end -- 314
	end -- 314
	local qHover = math.floor(hoverGlow * 20 + 0.5) -- 317
	if qHover ~= self.lastHoverGlow or r1Count > 0 and row1Prog < 1 then -- 317
		self.lastHoverGlow = qHover -- 319
		self:redrawPaperBase(row1Prog, hoverGlow) -- 320
	end -- 320
	if self.lblColophon ~= nil and math.abs(colophonA - self.lastColophonAlpha) > 0.02 then -- 320
		self.lastColophonAlpha = colophonA -- 323
		self.lblColophon.opacity = colophonA -- 324
	end -- 324
end -- 280
function Xiaoman3DTowerController.prototype.update(self, p, dt, seqElapsed, moonLight, fillLight, roomLightA, roomLightB, vfx, onShake) -- 328
	local ox = p.ox / 100 -- 339
	local ____opt_2 = p.room.story -- 339
	local ____opt_0 = ____opt_2 and ____opt_2.tower -- 339
	local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 340
	local ____opt_6 = p.room.story -- 340
	local ____opt_4 = ____opt_6 and ____opt_6.tower -- 340
	local knockTicks = ____opt_4 and ____opt_4.knockTicks or 90 -- 341
	local paused = p.paused or dt <= 0 -- 342
	local safeDt = paused and 0 or math.min(0.05, dt) -- 343
	if not paused then -- 343
		self.time = self.time + safeDt -- 345
	end -- 345
	if self.door == nil then -- 345
		self.door = mountModel(self.doorPivot, PATH_DOOR) -- 350
		local ____self_animatedModels_8 = self.animatedModels -- 350
		____self_animatedModels_8[#____self_animatedModels_8 + 1] = self.door -- 351
	end -- 351
	if self.doorExt == nil then -- 351
		self.doorExt = mountModel(self.doorExtPivot, PATH_DOOR_EXT) -- 354
	end -- 354
	if self.guard == nil then -- 354
		self.guard = mountModel(self.container, PATH_GUARD) -- 357
		local ____self_animatedModels_9 = self.animatedModels -- 357
		____self_animatedModels_9[#____self_animatedModels_9 + 1] = self.guard -- 358
	end -- 358
	if self.lantern == nil then -- 358
		self.lantern = mountModel(self.container, PATH_LANTERN) -- 361
	end -- 361
	if self.ledger == nil then -- 361
		self.ledger = mountModel(self.container, PATH_LEDGER) -- 364
	end -- 364
	if self.pouch == nil then -- 364
		self.pouch = mountModel(self.container, PATH_POUCH) -- 367
	end -- 367
	if self.brush == nil then -- 367
		self.brush = mountModel(self.container, PATH_BRUSH) -- 370
	end -- 370
	if self.bowl == nil then -- 370
		self.bowl = mountModel(self.container, PATH_BOWL) -- 373
	end -- 373
	self:ensurePaperSurface() -- 375
	local phase = p.phase -- 377
	local handed = p.towerHanded or phase == "tower-given" or phase == "tower-end" -- 378
	local inKnock = phase == "tower-knock" -- 382
	local replyTick = math.floor(knockTicks * 0.48 + 0.5) -- 383
	local preCreak = inKnock and smoothstep(knockTicks * 0.72, knockTicks, p.phaseTick) * 0.22 or 0 -- 384
	local targetOpen = p.towerDoorOpen and 1 or preCreak -- 385
	if not paused then -- 385
		local openRate = p.towerDoorOpen and 3.8 or 6 -- 387
		self.doorOpenFrac = self.doorOpenFrac + (targetOpen - self.doorOpenFrac) * math.min(1, safeDt * openRate) -- 388
		if math.abs(targetOpen - self.doorOpenFrac) < 0.004 then -- 388
			self.doorOpenFrac = targetOpen -- 390
		end -- 390
	end -- 390
	if inKnock and p.knocks > self.lastKnockCount then -- 390
		self.lastKnockCount = p.knocks -- 396
		onShake(0.32) -- 397
		vfx:spawnKnockDust(doorX, 0.56, 0.04) -- 398
	end -- 398
	if inKnock and p.phaseTick >= replyTick and not self.lastReplyTriggered then -- 398
		self.lastReplyTriggered = true -- 401
		onShake(0.24) -- 402
		vfx:spawnKnockDust(doorX, 0.54, -0.04) -- 403
	end -- 403
	local nextDoorAnim = "idle" -- 407
	if inKnock then -- 407
		nextDoorAnim = p.phaseTick >= replyTick and "reply" or "knock" -- 409
	end -- 409
	if self.doorAnim ~= nextDoorAnim then -- 409
		self.doorAnim = nextDoorAnim -- 412
		self.door:play(nextDoorAnim, false) -- 413
	end -- 413
	local doorJitter = inKnock and ((p.phaseTick < 26 or p.phaseTick >= replyTick and p.phaseTick <= replyTick + 22) and math.sin(self.time * 52) * 1.35 or 0) or 0 -- 415
	self.doorPivot.visible = true -- 419
	self.doorPivot.position = Vec3(doorX + 0.03, 0, -0.44) -- 420
	self.doorPivot.angles = Vec3(0, self.doorOpenFrac * 92 + doorJitter, 0) -- 421
	self.door.visible = true -- 422
	self.door.position = Vec3(0, 0, 0) -- 423
	self.door.scale = Vec3(1, 1, 1) -- 424
	self.door.angles = Vec3(0, 0, 0) -- 425
	self.doorExtPivot.visible = true -- 426
	self.doorExtPivot.position = Vec3(-0.03, 0, 0.8) -- 427
	self.doorExtPivot.angles = Vec3(0, -self.doorOpenFrac * 170, 0) -- 428
	self.doorExt.visible = true -- 429
	self.doorExt.position = Vec3(0, 0, 0) -- 430
	self.doorExt.scale = Vec3(1, 1, 1) -- 431
	self.doorExt.angles = Vec3(0, 0, 0) -- 432
	local ledgerX = ox + 6.06 -- 435
	local ledgerY = 0.32 -- 436
	local ledgerZ = -0.04 -- 437
	self.ledger.visible = true -- 438
	self.ledger.position = Vec3(ledgerX, ledgerY, ledgerZ) -- 439
	self.ledger.angles = Vec3(0, 0, 0) -- 440
	if self.paperSurface ~= nil then -- 440
		self.paperSurface.visible = true -- 443
		self.paperSurface.position = Vec3(ledgerX - 0.008, ledgerY + 0.036, ledgerZ) -- 445
		self.paperSurface.angles = Vec3(90, 0, 0) -- 446
		self.paperSurface.scale = Vec3(-1, -1, 1) -- 447
		self:updatePaperContent(seqElapsed, handed) -- 448
	end -- 448
	local showPouch = p.deskHold >= 12 or handed -- 452
	self.pouch.visible = showPouch -- 453
	if showPouch then -- 453
		local settle = handed and 1 or smoothstep(12, 26, p.deskHold) -- 455
		self.pouch.position = Vec3(ox + 5.72, ledgerY + (1 - settle) * 0.14, 0.1) -- 456
		self.pouch.angles = Vec3(0, 14, 0) -- 457
	end -- 457
	local writeProg = handed and clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 461
	local inWrite = handed and seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.18 and seqElapsed < TOWER_ENDING_TIMINGS.pivotStartSec -- 464
	local inHover = handed and seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec and seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec + 0.35 -- 465
	local retract = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.15, TOWER_ENDING_TIMINGS.pivotEndSec + 0.85, seqElapsed) or 0 -- 466
	local brushVisible = handed and seqElapsed >= 1.55 -- 468
	self.brush.visible = brushVisible -- 469
	if brushVisible then -- 469
		local paperTopY = ledgerY + 0.035 -- 471
		if seqElapsed < TOWER_ENDING_TIMINGS.row1StartSec then -- 471
			local dipT = smoothstep(1.55, TOWER_ENDING_TIMINGS.row1StartSec, seqElapsed) -- 474
			local bx = lerp(ledgerX + 0.24, ledgerX - 0.08, dipT) -- 475
			local by = paperTopY + math.sin(dipT * math.pi) * 0.055 -- 476
			local bz = lerp(ledgerZ - 0.01, ledgerZ - 0.035, dipT) -- 477
			self.brush.position = Vec3(bx, by, bz) -- 478
			self.brush.angles = Vec3(-14, 10, -22) -- 479
		elseif inWrite then -- 479
			local strokeOsc = math.sin(writeProg * 28) -- 482
			local bx = lerp(ledgerX - 0.085, ledgerX + 0.075, writeProg) -- 483
			local bz = ledgerZ - 0.036 + math.cos(writeProg * 22) * 0.008 -- 484
			local by = paperTopY + math.max(0, strokeOsc) * 0.007 -- 485
			self.brush.position = Vec3(bx, by, bz) -- 486
			self.brush.angles = Vec3(-18 + strokeOsc * 5, 12, -20 + strokeOsc * 4) -- 487
		elseif inHover then -- 487
			local slideDown = smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.26, seqElapsed) -- 490
			local bx = lerp(ledgerX + 0.075, ledgerX - 0.042, slideDown) -- 491
			local bz = lerp(ledgerZ - 0.036, ledgerZ + 0.036, slideDown) -- 492
			local breathY = 0.022 + math.sin(self.time * 2.6) * 0.004 -- 493
			self.brush.position = Vec3(bx, paperTopY + breathY, bz) -- 494
			self.brush.angles = Vec3(-12, 8, -16) -- 495
		else -- 495
			local bx = lerp(ledgerX - 0.042, ledgerX + 0.25, retract) -- 498
			local by = lerp(paperTopY + 0.022, ledgerY + 0.022, retract) + math.sin(retract * math.pi) * 0.045 -- 499
			local bz = lerp(ledgerZ + 0.036, ledgerZ + 0.045, retract) -- 500
			self.brush.position = Vec3(bx, by, bz) -- 501
			self.brush.angles = Vec3( -- 502
				lerp(-12, 82, retract), -- 502
				18, -- 502
				lerp(-16, 12, retract) -- 502
			) -- 502
		end -- 502
	end -- 502
	local bowlSlide = handed and smoothstep(4.3, 5.05, seqElapsed) or 0 -- 507
	self.bowl.visible = bowlSlide > 0.01 -- 508
	if self.bowl.visible then -- 508
		local bowlX = lerp(ox + 6.56, ox + 6.32, bowlSlide) -- 510
		local bowlY = ledgerY + 0.002 -- 511
		local bowlZ = lerp(0.28, 0.16, bowlSlide) -- 512
		self.bowl.position = Vec3(bowlX, bowlY, bowlZ) -- 513
		self.bowl.angles = Vec3(0, 22, 0) -- 514
		if not paused and bowlSlide > 0.45 then -- 514
			self.steamTimer = self.steamTimer + safeDt -- 516
			if self.steamTimer >= 0.42 then -- 516
				self.steamTimer = 0 -- 518
				vfx:spawnWisp( -- 519
					bowlX + math.sin(self.time * 2.3) * 0.016, -- 520
					bowlY + 0.072, -- 521
					bowlZ + math.cos(self.time * 1.9) * 0.014, -- 522
					0.006, -- 523
					0.095, -- 524
					-0.004, -- 524
					0.28, -- 526
					216, -- 527
					204, -- 528
					180, -- 529
					1.25 -- 530
				) -- 530
			end -- 530
		end -- 530
	end -- 530
	local lampMoveT = handed and smoothstep(5.15, 6.75, seqElapsed) or 0 -- 537
	local guardVisible = self.doorOpenFrac > 0.06 or p.towerDoorOpen or handed -- 538
	self.guard.visible = guardVisible -- 539
	local targetGuardX = ox + 4.92 -- 541
	local targetGuardZ = -0.1 -- 542
	local targetGuardYaw = -90 -- 543
	local nextGuardAnim = "lantern" -- 544
	if handed then -- 544
		if lampMoveT > 0.02 and lampMoveT < 0.96 then -- 544
			targetGuardX = lerp(ox + 6.16, ox + 6.62, lampMoveT) -- 549
			targetGuardZ = lerp(-0.46, -0.76, lampMoveT) -- 550
			targetGuardYaw = lerp( -- 551
				-18, -- 551
				-152, -- 551
				smoothstep(0.05, 0.35, lampMoveT) -- 551
			) -- 551
			nextGuardAnim = "carry_lamp" -- 552
		elseif lampMoveT >= 0.96 then -- 552
			targetGuardX = ox + 6.18 -- 555
			targetGuardZ = -0.78 -- 556
			targetGuardYaw = -16 -- 557
			nextGuardAnim = "idle" -- 558
		elseif inHover then -- 558
			targetGuardX = ox + 6.16 -- 560
			targetGuardZ = -0.46 -- 561
			targetGuardYaw = -18 -- 562
			nextGuardAnim = "hover" -- 563
		elseif inWrite or seqElapsed >= 1.4 then -- 563
			targetGuardX = ox + 6.16 -- 565
			targetGuardZ = -0.46 -- 566
			targetGuardYaw = -16 -- 567
			nextGuardAnim = seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec and "write" or "idle" -- 568
		else -- 568
			targetGuardX = ox + 6.16 -- 570
			targetGuardZ = -0.46 -- 571
			targetGuardYaw = -18 -- 572
			nextGuardAnim = "idle" -- 573
		end -- 573
	elseif phase == "tower-desk" or p.deskHold >= 12 then -- 573
		targetGuardX = ox + 6.16 -- 576
		targetGuardZ = -0.46 -- 577
		targetGuardYaw = -22 -- 578
		nextGuardAnim = p.deskHold >= 20 and "write" or "idle" -- 579
	elseif phase == "tower-enter" then -- 579
		local stepIn = smoothstep(doorX + 0.1, ox + 5.2, p.player.x / 100) -- 581
		targetGuardX = lerp(ox + 4.96, ox + 6.16, stepIn) -- 582
		targetGuardZ = lerp(-0.14, -0.46, stepIn) -- 583
		targetGuardYaw = stepIn > 0.12 and stepIn < 0.88 and 78 or lerp(-86, -22, stepIn) -- 584
		nextGuardAnim = stepIn > 0.12 and stepIn < 0.88 and "walk" or (self.doorOpenFrac < 0.65 and "open_door" or "lantern") -- 585
	else -- 585
		targetGuardX = ox + 4.92 -- 587
		targetGuardZ = -0.1 -- 588
		targetGuardYaw = -88 -- 589
		nextGuardAnim = "open_door" -- 590
	end -- 590
	if not paused then -- 590
		local gRate = handed and lampMoveT > 0.02 and 7 or 4.2 -- 594
		self.guardWalkX = self.guardWalkX + (targetGuardX - self.guardWalkX) * math.min(1, safeDt * gRate) -- 595
		self.guardWalkZ = self.guardWalkZ + (targetGuardZ - self.guardWalkZ) * math.min(1, safeDt * gRate) -- 596
		self.guardYaw = self.guardYaw + (targetGuardYaw - self.guardYaw) * math.min(1, safeDt * 6) -- 597
	end -- 597
	self.guard.position = Vec3(self.guardWalkX, 0, self.guardWalkZ) -- 599
	self.guard.angles = Vec3(0, self.guardYaw, 0) -- 600
	if self.guardAnim ~= nextGuardAnim then -- 600
		self.guardAnim = nextGuardAnim -- 603
		self.guard:play(nextGuardAnim, nextGuardAnim ~= "open_door") -- 604
	end -- 604
	local lx = ox + 6.44 -- 608
	local ly = ledgerY -- 609
	local lz = -0.16 -- 610
	if not p.towerDoorOpen and not handed then -- 610
		lx = doorX + 0.45 -- 614
		ly = 0.46 -- 615
		lz = -0.05 -- 616
	elseif phase == "tower-enter" and p.player.x / 100 < ox + 5.1 then -- 616
		local stepIn = smoothstep(doorX + 0.1, ox + 5.1, p.player.x / 100) -- 619
		lx = lerp(self.guardWalkX - 0.18, ox + 6.44, stepIn) -- 620
		ly = lerp(0.56, ledgerY, stepIn) -- 621
		lz = lerp(self.guardWalkZ + 0.1, -0.16, stepIn) -- 622
	elseif lampMoveT > 0.005 then -- 622
		local arcLift = math.sin(lampMoveT * math.pi) * 0.24 -- 625
		lx = lerp(ox + 6.44, ox + 6.7, lampMoveT) -- 626
		ly = lerp(ledgerY, 0.95, lampMoveT) + arcLift -- 627
		lz = lerp(-0.16, -1.24, lampMoveT) -- 628
	end -- 628
	self.lantern.visible = true -- 631
	self.lantern.position = Vec3(lx, ly, lz) -- 632
	local lanternSway = lampMoveT > 0.05 and lampMoveT < 0.92 and math.sin(self.time * 5.2) * 8 or math.sin(self.time * 1.9) * 1.4 -- 633
	self.lantern.angles = Vec3(0, 0, lanternSway) -- 636
	local warmShift = lampMoveT -- 639
	local lampPulse = 0.94 + math.sin(self.time * 2.8) * 0.06 -- 640
	moonLight.color = Color3( -- 642
		math.floor(lerp(126, 134, warmShift) + 0.5), -- 643
		math.floor(lerp(158, 166, warmShift) + 0.5), -- 644
		math.floor(lerp(208, 218, warmShift) + 0.5) -- 645
	) -- 645
	moonLight.intensity = lerp(1.32, 1.05, warmShift) -- 647
	moonLight.angles = Vec3(-42, -34, 0) -- 648
	fillLight.color = Color3( -- 650
		math.floor(lerp(62, 108, warmShift) + 0.5), -- 651
		math.floor(lerp(80, 92, warmShift) + 0.5), -- 652
		math.floor(lerp(108, 86, warmShift) + 0.5) -- 653
	) -- 653
	fillLight.intensity = lerp(0.48, 0.62, warmShift) -- 655
	roomLightA.color = Color3(255, 198, 110) -- 658
	roomLightA.intensity = (1.15 + self.doorOpenFrac * 2.55 + warmShift * 1.25) * lampPulse -- 659
	roomLightA.range = 6.2 -- 660
	roomLightA.position = Vec3(lx, ly + 0.22, lz + 0.14) -- 661
	if not p.towerDoorOpen and not handed then -- 661
		local replyPulse = inKnock and p.phaseTick >= replyTick and 1.45 or 1 -- 665
		roomLightB.color = Color3(255, 204, 122) -- 666
		roomLightB.intensity = 1.55 * replyPulse * lampPulse -- 667
		roomLightB.range = 3.2 -- 668
		roomLightB.position = Vec3(doorX - 0.08, 0.72, 0.25) -- 669
	else -- 669
		roomLightB.color = Color3(252, 224, 168) -- 671
		roomLightB.intensity = (1.1 + (handed and 0.65 or 0.25)) * lampPulse -- 672
		roomLightB.range = 3.6 -- 673
		roomLightB.position = Vec3(ledgerX - 0.06, 0.92, ledgerZ + 0.22) -- 674
	end -- 674
	return { -- 677
		doorOpenFrac = self.doorOpenFrac, -- 678
		guardAnim = self.guardAnim, -- 679
		doorAnim = self.doorAnim, -- 680
		paperVisible = self.paperSurface ~= nil and self.paperSurface.visible, -- 681
		brushVisible = brushVisible, -- 682
		bowlVisible = self.bowl.visible, -- 683
		lampAtWindow = lampMoveT >= 0.92, -- 684
		row1CharsShown = math.max(0, self.lastRow1Count) -- 685
	} -- 685
end -- 328
return ____exports -- 328