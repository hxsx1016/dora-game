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
local PATH_GUARD = "assets/xiaoman3d/guard.glb" -- 21
local PATH_LANTERN = "assets/xiaoman3d/lantern.glb" -- 22
local PATH_LEDGER = "assets/xiaoman3d/ledger.glb" -- 23
local PATH_POUCH = "assets/xiaoman3d/pouch.glb" -- 24
local PATH_BRUSH = "assets/xiaoman3d/brush.glb" -- 25
local PATH_BOWL = "assets/xiaoman3d/bowl.glb" -- 26
local FONT_BODY = "assets/font/lxgw-neo-zhisong.ttf" -- 28
local FONT_BRUSH = "assets/font/longcang-brush.ttf" -- 29
local ROW1_FULL_TEXT = "小满 · 已收" -- 31
local ROW1_SUB_TEXT = "城西至北塔 · 独行" -- 32
local HEADER_TEXT = "北塔值夜收籍 · 末页" -- 33
local ROW1_LABEL = "肆拾壹" -- 34
local ROW2_LABEL = "肆拾贰" -- 35
local COLOPHON_TEXT = "向西守望" -- 36
local ROW1_CHARS = { -- 39
	"小", -- 39
	"满", -- 39
	" ", -- 39
	"·", -- 39
	" ", -- 39
	"已", -- 39
	"收" -- 39
} -- 39
local ROW1_SUB_CHARS = { -- 40
	"城", -- 40
	"西", -- 40
	"至", -- 40
	"北", -- 40
	"塔", -- 40
	" ", -- 40
	"·", -- 40
	" ", -- 40
	"独", -- 40
	"行" -- 40
} -- 40
local function clamp01(v) -- 42
	if v <= 0 then -- 42
		return 0 -- 43
	end -- 43
	if v >= 1 then -- 43
		return 1 -- 44
	end -- 44
	return v -- 45
end -- 42
local function smoothstep(e0, e1, x) -- 48
	local t = clamp01((x - e0) / math.max(0.0001, e1 - e0)) -- 49
	return t * t * (3 - 2 * t) -- 50
end -- 48
local function lerp(a, b, t) -- 53
	return a + (b - a) * t -- 54
end -- 53
local function mountModel(parent, path) -- 57
	local m = Model3D(path) -- 58
	if m.parent ~= nil then -- 58
		m:removeFromParent(false) -- 60
	end -- 60
	parent:addChild(m) -- 62
	m.visible = false -- 63
	return m -- 64
end -- 57
____exports.Xiaoman3DTowerController = __TS__Class() -- 78
local Xiaoman3DTowerController = ____exports.Xiaoman3DTowerController -- 78
Xiaoman3DTowerController.name = "Xiaoman3DTowerController" -- 78
function Xiaoman3DTowerController.prototype.____constructor(self, root) -- 115
	self.container = Node3D() -- 79
	self.paperReady = false -- 91
	self.lastRow1Count = -1 -- 98
	self.lastSubCount = -1 -- 99
	self.lastHoverGlow = -1 -- 100
	self.lastColophonAlpha = -1 -- 101
	self.doorAnim = "" -- 103
	self.guardAnim = "" -- 104
	self.doorOpenFrac = 0 -- 105
	self.guardWalkX = 4.92 -- 106
	self.guardWalkZ = -0.1 -- 107
	self.guardYaw = -90 -- 108
	self.time = 0 -- 109
	self.steamTimer = 0 -- 110
	self.lastKnockCount = 0 -- 111
	self.lastReplyTriggered = false -- 112
	self.animatedModels = {} -- 113
	root:addChild(self.container) -- 116
end -- 115
function Xiaoman3DTowerController.prototype.resetRoom(self, p) -- 119
	local ox = p.ox / 100 -- 120
	self.doorOpenFrac = p.towerDoorOpen and 1 or 0 -- 121
	self.guardWalkX = ox + (p.towerDoorOpen and 6.16 or 4.92) -- 122
	self.guardWalkZ = p.towerDoorOpen and -0.46 or -0.1 -- 123
	self.guardYaw = p.towerDoorOpen and -12 or -90 -- 124
	self.lastKnockCount = p.knocks -- 125
	self.lastReplyTriggered = p.towerDoorOpen -- 126
	self.steamTimer = 0 -- 127
	self.lastRow1Count = -1 -- 128
	self.lastSubCount = -1 -- 129
	self.lastHoverGlow = -1 -- 130
	self.lastColophonAlpha = -1 -- 131
end -- 119
function Xiaoman3DTowerController.prototype.hide(self) -- 134
	if self.door ~= nil then -- 134
		self.door.visible = false -- 135
	end -- 135
	if self.guard ~= nil then -- 135
		self.guard.visible = false -- 136
	end -- 136
	if self.lantern ~= nil then -- 136
		self.lantern.visible = false -- 137
	end -- 137
	if self.ledger ~= nil then -- 137
		self.ledger.visible = false -- 138
	end -- 138
	if self.pouch ~= nil then -- 138
		self.pouch.visible = false -- 139
	end -- 139
	if self.brush ~= nil then -- 139
		self.brush.visible = false -- 140
	end -- 140
	if self.bowl ~= nil then -- 140
		self.bowl.visible = false -- 141
	end -- 141
	if self.paperSurface ~= nil then -- 141
		self.paperSurface.visible = false -- 142
	end -- 142
end -- 134
function Xiaoman3DTowerController.prototype.setPaused(self, paused) -- 145
	local i = 0 -- 146
	do -- 146
		i = 0 -- 147
		while i < #self.animatedModels do -- 147
			local m = self.animatedModels[i + 1] -- 148
			if paused then -- 148
				if not m.paused then -- 148
					m:pause() -- 150
				end -- 150
			elseif m.paused then -- 150
				m:resume() -- 152
			end -- 152
			i = i + 1 -- 147
		end -- 147
	end -- 147
end -- 145
function Xiaoman3DTowerController.prototype.ensurePaperSurface(self) -- 157
	if self.paperReady then -- 157
		return -- 159
	end -- 159
	self.paperReady = true -- 161
	local mobile = isMobilePlatform() -- 162
	local texScale = mobile and 0.5 or 1 -- 163
	local pw = 640 -- 164
	local ph = 420 -- 165
	do -- 165
		local function ____catch() -- 165
			self.paperSurface = nil -- 217
		end -- 217
		local ____try = pcall(function() -- 217
			local root2d = Node() -- 167
			root2d.size = Size(pw, ph) -- 168
			root2d.scaleX = texScale -- 169
			root2d.scaleY = texScale -- 170
			local draw = DrawNode() -- 172
			self.paperDraw = draw -- 173
			root2d:addChild(draw) -- 174
			local function mkLabel(font, sz, text, x, y, col, align) -- 177
				if align == nil then -- 177
					align = "Left" -- 177
				end -- 177
				local lb = Label(font, sz) -- 178
				if lb ~= nil then -- 178
					lb.text = text -- 180
					lb.alignment = align -- 181
					lb.color = col -- 182
					lb.anchor = Vec2(align == "Center" and 0.5 or 0, 0.5) -- 183
					lb.position = Vec2(x, y) -- 184
					root2d:addChild(lb) -- 185
				end -- 185
				return lb -- 187
			end -- 177
			local inkDark = Color(30, 26, 22, 245) -- 190
			local inkSub = Color(78, 66, 54, 215) -- 191
			local vermilion = Color(148, 56, 44, 210) -- 192
			local warmCol = Color(98, 72, 46, 220) -- 193
			self.lblHeader = mkLabel( -- 195
				FONT_BODY, -- 195
				26, -- 195
				HEADER_TEXT, -- 195
				pw * 0.5, -- 195
				ph - 48, -- 195
				inkDark, -- 195
				"Center" -- 195
			) -- 195
			self.lblRow1Tag = mkLabel( -- 196
				FONT_BODY, -- 196
				24, -- 196
				ROW1_LABEL, -- 196
				64, -- 196
				ph - 138, -- 196
				vermilion, -- 196
				"Left" -- 196
			) -- 196
			self.lblRow1Main = mkLabel( -- 197
				FONT_BODY, -- 197
				40, -- 197
				"", -- 197
				168, -- 197
				ph - 138, -- 197
				inkDark, -- 197
				"Left" -- 197
			) -- 197
			self.lblRow1Sub = mkLabel( -- 198
				FONT_BODY, -- 198
				22, -- 198
				"", -- 198
				168, -- 198
				ph - 186, -- 198
				inkSub, -- 198
				"Left" -- 198
			) -- 198
			self.lblRow2Tag = mkLabel( -- 199
				FONT_BODY, -- 199
				24, -- 199
				ROW2_LABEL, -- 199
				64, -- 199
				ph - 278, -- 199
				vermilion, -- 199
				"Left" -- 199
			) -- 199
			self.lblColophon = mkLabel( -- 200
				FONT_BRUSH, -- 200
				32, -- 200
				COLOPHON_TEXT, -- 200
				pw - 94, -- 200
				54, -- 200
				warmCol, -- 200
				"Center" -- 200
			) -- 200
			if self.lblColophon ~= nil then -- 200
				self.lblColophon.opacity = 0 -- 202
			end -- 202
			local surf = Surface3D( -- 206
				root2d, -- 206
				Size(0.345, 0.226), -- 206
				Size( -- 206
					math.floor(pw * texScale + 0.5), -- 206
					math.floor(ph * texScale + 0.5) -- 206
				) -- 206
			) -- 206
			if surf ~= nil then -- 206
				surf.angles = Vec3(90, 0, 0) -- 209
				surf.scale = Vec3(-1, -1, 1) -- 210
				surf.visible = false -- 211
				self.paperSurface = surf -- 212
				self.container:addChild(surf) -- 213
			end -- 213
			self:redrawPaperBase(0, 0) -- 215
		end) -- 215
		if not ____try then -- 215
			____catch() -- 215
		end -- 215
	end -- 215
end -- 157
function Xiaoman3DTowerController.prototype.redrawPaperBase(self, row1StrokeFrac, hoverGlow) -- 221
	local draw = self.paperDraw -- 222
	if draw == nil then -- 222
		return -- 224
	end -- 224
	local pw = 640 -- 226
	local ph = 420 -- 227
	draw:clear() -- 228
	draw:drawRect( -- 231
		Rect(0, 0, pw, ph), -- 231
		Color(238, 229, 206, 255) -- 231
	) -- 231
	draw:drawRect( -- 232
		Rect(10, 10, pw - 20, ph - 20), -- 232
		Color(244, 236, 215, 255) -- 232
	) -- 232
	local redLine = Color(152, 62, 48, 175) -- 235
	local redSoft = Color(152, 62, 48, 110) -- 236
	local function drawBorder(x, y, w, h, th, c) -- 237
		draw:drawSegment( -- 238
			Vec2(x, y), -- 238
			Vec2(x + w, y), -- 238
			th, -- 238
			c -- 238
		) -- 238
		draw:drawSegment( -- 239
			Vec2(x + w, y), -- 239
			Vec2(x + w, y + h), -- 239
			th, -- 239
			c -- 239
		) -- 239
		draw:drawSegment( -- 240
			Vec2(x + w, y + h), -- 240
			Vec2(x, y + h), -- 240
			th, -- 240
			c -- 240
		) -- 240
		draw:drawSegment( -- 241
			Vec2(x, y + h), -- 241
			Vec2(x, y), -- 241
			th, -- 241
			c -- 241
		) -- 241
	end -- 237
	drawBorder( -- 243
		22, -- 243
		22, -- 243
		pw - 44, -- 243
		ph - 44, -- 243
		2.4, -- 243
		redLine -- 243
	) -- 243
	drawBorder( -- 244
		29, -- 244
		29, -- 244
		pw - 58, -- 244
		ph - 58, -- 244
		1.1, -- 244
		redSoft -- 244
	) -- 244
	draw:drawRect( -- 247
		Rect(pw * 0.5 - 7, 22, 14, ph - 44), -- 247
		Color(188, 174, 146, 52) -- 247
	) -- 247
	draw:drawSegment( -- 248
		Vec2(pw * 0.5, 22), -- 248
		Vec2(pw * 0.5, ph - 22), -- 248
		1, -- 248
		Color(128, 112, 92, 95) -- 248
	) -- 248
	draw:drawSegment( -- 251
		Vec2(32, ph - 82), -- 251
		Vec2(pw - 32, ph - 82), -- 251
		1.6, -- 251
		redLine -- 251
	) -- 251
	draw:drawSegment( -- 252
		Vec2(32, ph - 224), -- 252
		Vec2(pw - 32, ph - 224), -- 252
		1.4, -- 252
		redLine -- 252
	) -- 252
	draw:drawSegment( -- 253
		Vec2(32, ph - 344), -- 253
		Vec2(pw - 32, ph - 344), -- 253
		1.1, -- 253
		redSoft -- 253
	) -- 253
	draw:drawSegment( -- 254
		Vec2(146, ph - 344), -- 254
		Vec2(146, ph - 82), -- 254
		1.2, -- 254
		redSoft -- 254
	) -- 254
	if row1StrokeFrac > 0.02 then -- 254
		local lineLen = 285 * clamp01(row1StrokeFrac) -- 258
		draw:drawSegment( -- 259
			Vec2(166, ph - 160), -- 259
			Vec2(166 + lineLen, ph - 160), -- 259
			1.6, -- 259
			Color(52, 44, 36, 72) -- 259
		) -- 259
	end -- 259
	if hoverGlow > 0.02 then -- 259
		draw:drawCircle( -- 264
			Vec2(215, ph - 278), -- 264
			16, -- 264
			Color( -- 264
				34, -- 264
				28, -- 264
				22, -- 264
				math.floor(38 * hoverGlow + 0.5) -- 264
			) -- 264
		) -- 264
		draw:drawCircle( -- 265
			Vec2(215, ph - 278), -- 265
			8, -- 265
			Color( -- 265
				20, -- 265
				18, -- 265
				16, -- 265
				math.floor(48 * hoverGlow + 0.5) -- 265
			) -- 265
		) -- 265
	end -- 265
end -- 221
function Xiaoman3DTowerController.prototype.updatePaperContent(self, seq, handed) -- 269
	if self.paperSurface == nil then -- 269
		return -- 271
	end -- 271
	local row1Prog = handed and clamp01((seq - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 273
	local subProg = handed and clamp01((seq - (TOWER_ENDING_TIMINGS.row1StartSec + 0.55)) / 0.7) or 0 -- 276
	local hoverGlow = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seq) * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec, TOWER_ENDING_TIMINGS.pivotEndSec + 0.45, seq)) or 0 -- 279
	local colophonA = handed and smoothstep(6.2, 7.1, seq) or 0 -- 283
	local r1Count = math.floor(row1Prog * #ROW1_CHARS + 0.5) -- 285
	local subCount = math.floor(subProg * #ROW1_SUB_CHARS + 0.5) -- 286
	if r1Count ~= self.lastRow1Count then -- 286
		self.lastRow1Count = r1Count -- 289
		if self.lblRow1Main ~= nil then -- 289
			local txt = "" -- 291
			local i = 0 -- 292
			do -- 292
				i = 0 -- 293
				while i < r1Count do -- 293
					txt = txt .. ROW1_CHARS[i + 1] -- 293
					i = i + 1 -- 293
				end -- 293
			end -- 293
			self.lblRow1Main.text = txt -- 294
		end -- 294
	end -- 294
	if subCount ~= self.lastSubCount then -- 294
		self.lastSubCount = subCount -- 298
		if self.lblRow1Sub ~= nil then -- 298
			local txt = "" -- 300
			local i = 0 -- 301
			do -- 301
				i = 0 -- 302
				while i < subCount do -- 302
					txt = txt .. ROW1_SUB_CHARS[i + 1] -- 302
					i = i + 1 -- 302
				end -- 302
			end -- 302
			self.lblRow1Sub.text = txt -- 303
		end -- 303
	end -- 303
	local qHover = math.floor(hoverGlow * 20 + 0.5) -- 306
	if qHover ~= self.lastHoverGlow or r1Count > 0 and row1Prog < 1 then -- 306
		self.lastHoverGlow = qHover -- 308
		self:redrawPaperBase(row1Prog, hoverGlow) -- 309
	end -- 309
	if self.lblColophon ~= nil and math.abs(colophonA - self.lastColophonAlpha) > 0.02 then -- 309
		self.lastColophonAlpha = colophonA -- 312
		self.lblColophon.opacity = colophonA -- 313
	end -- 313
end -- 269
function Xiaoman3DTowerController.prototype.update(self, p, dt, seqElapsed, moonLight, fillLight, roomLightA, roomLightB, vfx, onShake) -- 317
	local ox = p.ox / 100 -- 328
	local ____opt_2 = p.room.story -- 328
	local ____opt_0 = ____opt_2 and ____opt_2.tower -- 328
	local doorX = (____opt_0 and ____opt_0.doorX or p.ox + 445) / 100 -- 329
	local ____opt_6 = p.room.story -- 329
	local ____opt_4 = ____opt_6 and ____opt_6.tower -- 329
	local knockTicks = ____opt_4 and ____opt_4.knockTicks or 90 -- 330
	local paused = p.paused or dt <= 0 -- 331
	local safeDt = paused and 0 or math.min(0.05, dt) -- 332
	if not paused then -- 332
		self.time = self.time + safeDt -- 334
	end -- 334
	if self.door == nil then -- 334
		self.door = mountModel(self.container, PATH_DOOR) -- 339
		local ____self_animatedModels_8 = self.animatedModels -- 339
		____self_animatedModels_8[#____self_animatedModels_8 + 1] = self.door -- 340
	end -- 340
	if self.guard == nil then -- 340
		self.guard = mountModel(self.container, PATH_GUARD) -- 343
		local ____self_animatedModels_9 = self.animatedModels -- 343
		____self_animatedModels_9[#____self_animatedModels_9 + 1] = self.guard -- 344
	end -- 344
	if self.lantern == nil then -- 344
		self.lantern = mountModel(self.container, PATH_LANTERN) -- 347
	end -- 347
	if self.ledger == nil then -- 347
		self.ledger = mountModel(self.container, PATH_LEDGER) -- 350
	end -- 350
	if self.pouch == nil then -- 350
		self.pouch = mountModel(self.container, PATH_POUCH) -- 353
	end -- 353
	if self.brush == nil then -- 353
		self.brush = mountModel(self.container, PATH_BRUSH) -- 356
	end -- 356
	if self.bowl == nil then -- 356
		self.bowl = mountModel(self.container, PATH_BOWL) -- 359
	end -- 359
	self:ensurePaperSurface() -- 361
	local phase = p.phase -- 363
	local handed = p.towerHanded or phase == "tower-given" or phase == "tower-end" -- 364
	local inKnock = phase == "tower-knock" -- 367
	local replyTick = math.floor(knockTicks * 0.48 + 0.5) -- 368
	local preCreak = inKnock and smoothstep(knockTicks * 0.72, knockTicks, p.phaseTick) * 0.22 or 0 -- 369
	local targetOpen = p.towerDoorOpen and 1 or preCreak -- 370
	if not paused then -- 370
		local openRate = p.towerDoorOpen and 3.8 or 6 -- 372
		self.doorOpenFrac = self.doorOpenFrac + (targetOpen - self.doorOpenFrac) * math.min(1, safeDt * openRate) -- 373
		if math.abs(targetOpen - self.doorOpenFrac) < 0.004 then -- 373
			self.doorOpenFrac = targetOpen -- 375
		end -- 375
	end -- 375
	if inKnock and p.knocks > self.lastKnockCount then -- 375
		self.lastKnockCount = p.knocks -- 381
		onShake(0.32) -- 382
		vfx:spawnKnockDust(doorX, 0.56, 0.04) -- 383
	end -- 383
	if inKnock and p.phaseTick >= replyTick and not self.lastReplyTriggered then -- 383
		self.lastReplyTriggered = true -- 386
		onShake(0.24) -- 387
		vfx:spawnKnockDust(doorX, 0.54, -0.04) -- 388
	end -- 388
	local nextDoorAnim = "idle" -- 392
	if inKnock then -- 392
		nextDoorAnim = p.phaseTick >= replyTick and "reply" or "knock" -- 394
	end -- 394
	if self.doorAnim ~= nextDoorAnim then -- 394
		self.doorAnim = nextDoorAnim -- 397
		self.door:play(nextDoorAnim, false) -- 398
	end -- 398
	local doorJitter = inKnock and ((p.phaseTick < 26 or p.phaseTick >= replyTick and p.phaseTick <= replyTick + 22) and math.sin(self.time * 52) * 1.35 or 0) or 0 -- 400
	self.door.visible = true -- 404
	self.door.position = Vec3(doorX + 0.03, 0, -0.42) -- 405
	self.door.scale = Vec3(1, 1, 1) -- 406
	self.door.angles = Vec3(0, self.doorOpenFrac * 96 + doorJitter, 0) -- 408
	local ledgerX = ox + 6.06 -- 411
	local ledgerY = 0.32 -- 412
	local ledgerZ = -0.04 -- 413
	self.ledger.visible = true -- 414
	self.ledger.position = Vec3(ledgerX, ledgerY, ledgerZ) -- 415
	self.ledger.angles = Vec3(0, 0, 0) -- 416
	if self.paperSurface ~= nil then -- 416
		self.paperSurface.visible = true -- 419
		self.paperSurface.position = Vec3(ledgerX - 0.008, ledgerY + 0.036, ledgerZ) -- 421
		self.paperSurface.angles = Vec3(90, 0, 0) -- 422
		self.paperSurface.scale = Vec3(-1, -1, 1) -- 423
		self:updatePaperContent(seqElapsed, handed) -- 424
	end -- 424
	local showPouch = p.deskHold >= 12 or handed -- 428
	self.pouch.visible = showPouch -- 429
	if showPouch then -- 429
		local settle = handed and 1 or smoothstep(12, 26, p.deskHold) -- 431
		self.pouch.position = Vec3(ox + 5.72, ledgerY + (1 - settle) * 0.14, 0.1) -- 432
		self.pouch.angles = Vec3(0, 14, 0) -- 433
	end -- 433
	local writeProg = handed and clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec)) or 0 -- 437
	local inWrite = handed and seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.18 and seqElapsed < TOWER_ENDING_TIMINGS.pivotStartSec -- 440
	local inHover = handed and seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec and seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec + 0.35 -- 441
	local retract = handed and smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.15, TOWER_ENDING_TIMINGS.pivotEndSec + 0.85, seqElapsed) or 0 -- 442
	local brushVisible = handed and seqElapsed >= 1.55 -- 444
	self.brush.visible = brushVisible -- 445
	if brushVisible then -- 445
		local paperTopY = ledgerY + 0.035 -- 447
		if seqElapsed < TOWER_ENDING_TIMINGS.row1StartSec then -- 447
			local dipT = smoothstep(1.55, TOWER_ENDING_TIMINGS.row1StartSec, seqElapsed) -- 450
			local bx = lerp(ledgerX + 0.24, ledgerX - 0.08, dipT) -- 451
			local by = paperTopY + math.sin(dipT * math.pi) * 0.055 -- 452
			local bz = lerp(ledgerZ - 0.01, ledgerZ - 0.035, dipT) -- 453
			self.brush.position = Vec3(bx, by, bz) -- 454
			self.brush.angles = Vec3(-14, 10, -22) -- 455
		elseif inWrite then -- 455
			local strokeOsc = math.sin(writeProg * 28) -- 458
			local bx = lerp(ledgerX - 0.085, ledgerX + 0.075, writeProg) -- 459
			local bz = ledgerZ - 0.036 + math.cos(writeProg * 22) * 0.008 -- 460
			local by = paperTopY + math.max(0, strokeOsc) * 0.007 -- 461
			self.brush.position = Vec3(bx, by, bz) -- 462
			self.brush.angles = Vec3(-18 + strokeOsc * 5, 12, -20 + strokeOsc * 4) -- 463
		elseif inHover then -- 463
			local slideDown = smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.26, seqElapsed) -- 466
			local bx = lerp(ledgerX + 0.075, ledgerX - 0.042, slideDown) -- 467
			local bz = lerp(ledgerZ - 0.036, ledgerZ + 0.036, slideDown) -- 468
			local breathY = 0.022 + math.sin(self.time * 2.6) * 0.004 -- 469
			self.brush.position = Vec3(bx, paperTopY + breathY, bz) -- 470
			self.brush.angles = Vec3(-12, 8, -16) -- 471
		else -- 471
			local bx = lerp(ledgerX - 0.042, ledgerX + 0.25, retract) -- 474
			local by = lerp(paperTopY + 0.022, ledgerY + 0.022, retract) + math.sin(retract * math.pi) * 0.045 -- 475
			local bz = lerp(ledgerZ + 0.036, ledgerZ + 0.045, retract) -- 476
			self.brush.position = Vec3(bx, by, bz) -- 477
			self.brush.angles = Vec3( -- 478
				lerp(-12, 82, retract), -- 478
				18, -- 478
				lerp(-16, 12, retract) -- 478
			) -- 478
		end -- 478
	end -- 478
	local bowlSlide = handed and smoothstep(4.3, 5.05, seqElapsed) or 0 -- 483
	self.bowl.visible = bowlSlide > 0.01 -- 484
	if self.bowl.visible then -- 484
		local bowlX = lerp(ox + 6.56, ox + 6.32, bowlSlide) -- 486
		local bowlY = ledgerY + 0.002 -- 487
		local bowlZ = lerp(0.28, 0.16, bowlSlide) -- 488
		self.bowl.position = Vec3(bowlX, bowlY, bowlZ) -- 489
		self.bowl.angles = Vec3(0, 22, 0) -- 490
		if not paused and bowlSlide > 0.45 then -- 490
			self.steamTimer = self.steamTimer + safeDt -- 492
			if self.steamTimer >= 0.42 then -- 492
				self.steamTimer = 0 -- 494
				vfx:spawnWisp( -- 495
					bowlX + math.sin(self.time * 2.3) * 0.016, -- 496
					bowlY + 0.072, -- 497
					bowlZ + math.cos(self.time * 1.9) * 0.014, -- 498
					0.006, -- 499
					0.095, -- 500
					-0.004, -- 500
					0.28, -- 502
					216, -- 503
					204, -- 504
					180, -- 505
					1.25 -- 506
				) -- 506
			end -- 506
		end -- 506
	end -- 506
	local lampMoveT = handed and smoothstep(5.15, 6.75, seqElapsed) or 0 -- 513
	local guardVisible = self.doorOpenFrac > 0.06 or p.towerDoorOpen or handed -- 514
	self.guard.visible = guardVisible -- 515
	local targetGuardX = ox + 4.92 -- 517
	local targetGuardZ = -0.1 -- 518
	local targetGuardYaw = -90 -- 519
	local nextGuardAnim = "lantern" -- 520
	if handed then -- 520
		if lampMoveT > 0.02 and lampMoveT < 0.96 then -- 520
			targetGuardX = lerp(ox + 6.16, ox + 6.62, lampMoveT) -- 525
			targetGuardZ = lerp(-0.46, -0.76, lampMoveT) -- 526
			targetGuardYaw = lerp( -- 527
				-18, -- 527
				-152, -- 527
				smoothstep(0.05, 0.35, lampMoveT) -- 527
			) -- 527
			nextGuardAnim = "carry_lamp" -- 528
		elseif lampMoveT >= 0.96 then -- 528
			targetGuardX = ox + 6.18 -- 531
			targetGuardZ = -0.78 -- 532
			targetGuardYaw = -16 -- 533
			nextGuardAnim = "idle" -- 534
		elseif inHover then -- 534
			targetGuardX = ox + 6.16 -- 536
			targetGuardZ = -0.46 -- 537
			targetGuardYaw = -18 -- 538
			nextGuardAnim = "hover" -- 539
		elseif inWrite or seqElapsed >= 1.4 then -- 539
			targetGuardX = ox + 6.16 -- 541
			targetGuardZ = -0.46 -- 542
			targetGuardYaw = -16 -- 543
			nextGuardAnim = seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec and "write" or "idle" -- 544
		else -- 544
			targetGuardX = ox + 6.16 -- 546
			targetGuardZ = -0.46 -- 547
			targetGuardYaw = -18 -- 548
			nextGuardAnim = "idle" -- 549
		end -- 549
	elseif phase == "tower-desk" or p.deskHold >= 12 then -- 549
		targetGuardX = ox + 6.16 -- 552
		targetGuardZ = -0.46 -- 553
		targetGuardYaw = -22 -- 554
		nextGuardAnim = p.deskHold >= 20 and "write" or "idle" -- 555
	elseif phase == "tower-enter" then -- 555
		local stepIn = smoothstep(doorX + 0.1, ox + 5.2, p.player.x / 100) -- 557
		targetGuardX = lerp(ox + 4.96, ox + 6.16, stepIn) -- 558
		targetGuardZ = lerp(-0.14, -0.46, stepIn) -- 559
		targetGuardYaw = stepIn > 0.12 and stepIn < 0.88 and 78 or lerp(-86, -22, stepIn) -- 560
		nextGuardAnim = stepIn > 0.12 and stepIn < 0.88 and "walk" or (self.doorOpenFrac < 0.65 and "open_door" or "lantern") -- 561
	else -- 561
		targetGuardX = ox + 4.92 -- 563
		targetGuardZ = -0.1 -- 564
		targetGuardYaw = -88 -- 565
		nextGuardAnim = "open_door" -- 566
	end -- 566
	if not paused then -- 566
		local gRate = handed and lampMoveT > 0.02 and 7 or 4.2 -- 570
		self.guardWalkX = self.guardWalkX + (targetGuardX - self.guardWalkX) * math.min(1, safeDt * gRate) -- 571
		self.guardWalkZ = self.guardWalkZ + (targetGuardZ - self.guardWalkZ) * math.min(1, safeDt * gRate) -- 572
		self.guardYaw = self.guardYaw + (targetGuardYaw - self.guardYaw) * math.min(1, safeDt * 6) -- 573
	end -- 573
	self.guard.position = Vec3(self.guardWalkX, 0, self.guardWalkZ) -- 575
	self.guard.angles = Vec3(0, self.guardYaw, 0) -- 576
	if self.guardAnim ~= nextGuardAnim then -- 576
		self.guardAnim = nextGuardAnim -- 579
		self.guard:play(nextGuardAnim, nextGuardAnim ~= "open_door") -- 580
	end -- 580
	local lx = ox + 6.44 -- 584
	local ly = ledgerY -- 585
	local lz = -0.16 -- 586
	if not p.towerDoorOpen and not handed then -- 586
		lx = doorX + 0.45 -- 590
		ly = 0.46 -- 591
		lz = -0.05 -- 592
	elseif phase == "tower-enter" and p.player.x / 100 < ox + 5.1 then -- 592
		local stepIn = smoothstep(doorX + 0.1, ox + 5.1, p.player.x / 100) -- 595
		lx = lerp(self.guardWalkX - 0.18, ox + 6.44, stepIn) -- 596
		ly = lerp(0.56, ledgerY, stepIn) -- 597
		lz = lerp(self.guardWalkZ + 0.1, -0.16, stepIn) -- 598
	elseif lampMoveT > 0.005 then -- 598
		local arcLift = math.sin(lampMoveT * math.pi) * 0.24 -- 601
		lx = lerp(ox + 6.44, ox + 6.7, lampMoveT) -- 602
		ly = lerp(ledgerY, 0.95, lampMoveT) + arcLift -- 603
		lz = lerp(-0.16, -1.24, lampMoveT) -- 604
	end -- 604
	self.lantern.visible = true -- 607
	self.lantern.position = Vec3(lx, ly, lz) -- 608
	local lanternSway = lampMoveT > 0.05 and lampMoveT < 0.92 and math.sin(self.time * 5.2) * 8 or math.sin(self.time * 1.9) * 1.4 -- 609
	self.lantern.angles = Vec3(0, 0, lanternSway) -- 612
	local warmShift = lampMoveT -- 615
	local lampPulse = 0.94 + math.sin(self.time * 2.8) * 0.06 -- 616
	moonLight.color = Color3( -- 618
		math.floor(lerp(126, 134, warmShift) + 0.5), -- 619
		math.floor(lerp(158, 166, warmShift) + 0.5), -- 620
		math.floor(lerp(208, 218, warmShift) + 0.5) -- 621
	) -- 621
	moonLight.intensity = lerp(1.32, 1.05, warmShift) -- 623
	moonLight.angles = Vec3(-42, -34, 0) -- 624
	fillLight.color = Color3( -- 626
		math.floor(lerp(62, 108, warmShift) + 0.5), -- 627
		math.floor(lerp(80, 92, warmShift) + 0.5), -- 628
		math.floor(lerp(108, 86, warmShift) + 0.5) -- 629
	) -- 629
	fillLight.intensity = lerp(0.48, 0.62, warmShift) -- 631
	roomLightA.color = Color3(255, 198, 110) -- 634
	roomLightA.intensity = (1.15 + self.doorOpenFrac * 2.55 + warmShift * 1.25) * lampPulse -- 635
	roomLightA.range = 6.2 -- 636
	roomLightA.position = Vec3(lx, ly + 0.22, lz + 0.14) -- 637
	if not p.towerDoorOpen and not handed then -- 637
		local replyPulse = inKnock and p.phaseTick >= replyTick and 1.45 or 1 -- 641
		roomLightB.color = Color3(255, 204, 122) -- 642
		roomLightB.intensity = 1.55 * replyPulse * lampPulse -- 643
		roomLightB.range = 3.2 -- 644
		roomLightB.position = Vec3(doorX - 0.08, 0.72, 0.25) -- 645
	else -- 645
		roomLightB.color = Color3(252, 224, 168) -- 647
		roomLightB.intensity = (1.1 + (handed and 0.65 or 0.25)) * lampPulse -- 648
		roomLightB.range = 3.6 -- 649
		roomLightB.position = Vec3(ledgerX - 0.06, 0.92, ledgerZ + 0.22) -- 650
	end -- 650
	return { -- 653
		doorOpenFrac = self.doorOpenFrac, -- 654
		guardAnim = self.guardAnim, -- 655
		doorAnim = self.doorAnim, -- 656
		paperVisible = self.paperSurface ~= nil and self.paperSurface.visible, -- 657
		brushVisible = brushVisible, -- 658
		bowlVisible = self.bowl.visible, -- 659
		lampAtWindow = lampMoveT >= 0.92, -- 660
		row1CharsShown = math.max(0, self.lastRow1Count) -- 661
	} -- 661
end -- 317
return ____exports -- 317