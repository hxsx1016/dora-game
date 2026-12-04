-- [ts]: reload_wheel.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 19
local Color = ____Dora.Color -- 19
local Content = ____Dora.Content -- 19
local Rect = ____Dora.Rect -- 19
local Vec2 = ____Dora.Vec2 -- 19
local ____depth = require("Script.watch.depth") -- 20
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 20
local ____platform = require("Script.watch.platform") -- 22
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 22
local ____target = require("Script.watch.target") -- 23
local getActiveTarget = ____target.getActiveTarget -- 23
local ____reload_glyph = require("Script.watch.fe.ui.reload_glyph") -- 32
local drawReloadPatternGlyph = ____reload_glyph.drawReloadPatternGlyph -- 32
local ____theme = require("Script.watch.fe.theme") -- 33
local PALETTE = ____theme.PALETTE -- 34
local drawBlossomDot = ____theme.drawBlossomDot -- 36
local drawDiamond = ____theme.drawDiamond -- 37
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 38
local drawHairline = ____theme.drawHairline -- 39
local drawSilkVeil = ____theme.drawSilkVeil -- 40
local fillRadialGlow = ____theme.fillRadialGlow -- 41
local toColor = ____theme.toColor -- 42
____exports.drawReloadPatternGlyph = drawReloadPatternGlyph -- 45
____exports.RELOAD_START_NODE = 0 -- 58
____exports.RELOAD_TARGET_NODE = 8 -- 59
--- 3×3 九宫格节点真源表（对齐后端 Script/watch/reload.ts 与 contract.ts）
____exports.RELOAD_GRID = { -- 62
	{id = 0, col = 0, row = 0, kind = "start"}, -- 63
	{id = 1, col = 1, row = 0, kind = "plain"}, -- 64
	{id = 2, col = 2, row = 0, kind = "lamp"}, -- 65
	{id = 3, col = 0, row = 1, kind = "plain"}, -- 66
	{id = 4, col = 1, row = 1, kind = "bell"}, -- 67
	{id = 5, col = 2, row = 1, kind = "plain"}, -- 68
	{id = 6, col = 0, row = 2, kind = "plain"}, -- 69
	{id = 7, col = 1, row = 2, kind = "plain"}, -- 70
	{id = 8, col = 2, row = 2, kind = "target"} -- 71
} -- 71
--- 8 邻域校验（含斜角，不含自身）
function ____exports.isAdjacentNode(a, b) -- 75
	if a == b then -- 76
		return false -- 77
	end -- 77
	local na = ____exports.RELOAD_GRID[a + 1] -- 79
	local nb = ____exports.RELOAD_GRID[b + 1] -- 80
	if na == nil or nb == nil then -- 81
		return false -- 82
	end -- 82
	return math.abs(na.col - nb.col) <= 1 and math.abs(na.row - nb.row) <= 1 -- 84
end -- 75
--- 完整路径合法性校验：起点 0、每步相邻、不重复、终点 8
function ____exports.validateReloadPath(path) -- 88
	if #path < 2 then -- 89
		return false -- 90
	end -- 90
	if path[1] ~= ____exports.RELOAD_START_NODE or path[#path] ~= ____exports.RELOAD_TARGET_NODE then -- 92
		return false -- 93
	end -- 93
	local seen = {} -- 95
	local i = 0 -- 96
	do -- 96
		i = 0 -- 97
		while i < #path do -- 97
			local n = path[i + 1] -- 98
			if n < 0 or n >= #____exports.RELOAD_GRID or seen[n] == true then -- 99
				return false -- 100
			end -- 100
			seen[n] = true -- 102
			if i > 0 and not ____exports.isAdjacentNode(path[i], n) then -- 103
				return false -- 104
			end -- 104
			i = i + 1 -- 97
		end -- 97
	end -- 97
	return true -- 107
end -- 88
--- 按路径经过纹样推导效果（铃纹 4 优先于灯纹 2，其余合法连接为推退 knockback）
function ____exports.deriveEffectFromGrid(path) -- 111
	if #path < 2 then -- 112
		return "normal" -- 113
	end -- 113
	local hasBell = false -- 115
	local hasLamp = false -- 116
	local i = 0 -- 117
	do -- 117
		i = 0 -- 118
		while i < #path do -- 118
			if path[i + 1] == 4 then -- 119
				hasBell = true -- 120
			elseif path[i + 1] == 2 then -- 121
				hasLamp = true -- 122
			end -- 122
			i = i + 1 -- 118
		end -- 118
	end -- 118
	if hasBell then -- 125
		return "echo" -- 126
	end -- 126
	if hasLamp then -- 128
		return "light" -- 129
	end -- 129
	return "knockback" -- 131
end -- 111
function ____exports.reloadEffectShortLabel(effect) -- 134
	if effect == "knockback" then -- 135
		return "推退" -- 136
	end -- 136
	if effect == "echo" then -- 138
		return "回声诱导" -- 139
	end -- 139
	if effect == "light" then -- 141
		return "照亮遮蔽" -- 142
	end -- 142
	return "待起笔" -- 144
end -- 134
local function resolveRuntimeContract(injected) -- 195
	if injected ~= nil then -- 196
		return injected -- 197
	end -- 197
	local g = _G -- 199
	local ____temp_0 -- 200
	if g.package ~= nil then -- 200
		____temp_0 = g.package.loaded -- 200
	else -- 200
		____temp_0 = nil -- 200
	end -- 200
	local loaded = ____temp_0 -- 200
	if loaded == nil then -- 201
		return nil -- 202
	end -- 202
	local feHook = loaded["watch.fe"] -- 204
	if feHook ~= nil and type(feHook) == "table" then -- 205
		local c = feHook.contract -- 206
		if c ~= nil and type(c) == "table" then -- 207
			return c -- 208
		end -- 208
	end -- 208
	return nil -- 211
end -- 195
local function dispatchIntentFallback(p, intent) -- 214
	local rec = p -- 215
	local handler = rec.submitFeIntent -- 216
	if type(handler) == "function" then -- 217
		return handler(p, intent) ~= false -- 218
	end -- 218
	local tap = rec.reloadTapNode -- 220
	if type(tap) == "function" and intent.kind == "reloadTapNode" then -- 221
		tap(p, intent.node) -- 222
		return true -- 223
	end -- 223
	return false -- 225
end -- 214
local function readOptionalNum(obj, key) -- 228
	if obj ~= nil and type(obj) == "table" then -- 229
		local v = obj[key] -- 230
		if type(v) == "number" then -- 231
			return v -- 232
		end -- 232
	end -- 232
	return nil -- 235
end -- 228
____exports.ReloadWheelPlugin = __TS__Class() -- 238
local ReloadWheelPlugin = ____exports.ReloadWheelPlugin -- 238
ReloadWheelPlugin.name = "ReloadWheelPlugin" -- 238
function ReloadWheelPlugin.prototype.____constructor(self, contract) -- 287
	self.id = "fe-02-reload-wheel" -- 239
	self.wasActive = false -- 243
	self.openAnimT = 0 -- 244
	self.openDuration = 0.24 -- 245
	self.retractAnimT = 0 -- 246
	self.retractDuration = 0.28 -- 247
	self.settledPath = {} -- 248
	self.settledEffect = "normal" -- 249
	self.settledTimedOut = false -- 250
	self.lastKnownPath = {____exports.RELOAD_START_NODE} -- 251
	self.lastKnownNextEffect = "normal" -- 252
	self.kbCursor = ____exports.RELOAD_START_NODE -- 255
	self.dragging = false -- 256
	self.dragAdvanced = false -- 257
	self.pointerActive = false -- 258
	self.prevLeft = false -- 259
	self.prevRight = false -- 260
	self.localInvalidFlash = 0 -- 261
	self.animTime = 0 -- 262
	self.nodePulseSeq = 0 -- 263
	self.panelCx = 940 -- 266
	self.panelCy = 374 -- 267
	self.panelW = 286 -- 268
	self.panelH = 316 -- 269
	self.cellStep = 66 -- 270
	self.hitRadius = 25 -- 271
	self.resetBox = Rect(0, 0, 0, 0) -- 272
	self.cancelBox = Rect(0, 0, 0, 0) -- 273
	self.ammoBox = Rect(0, 0, 0, 0) -- 274
	self.lastUiPtrX = 0 -- 275
	self.lastUiPtrY = 0 -- 276
	self.answerTicksAccum = 0 -- 279
	self.worldTicksAccum = 0 -- 280
	self.lastClock = {answerTicks = 0, worldTicks = 0, ratio = 0, active = false} -- 281
	self.appliedVfx = {} -- 284
	self.injectedContract = contract -- 288
end -- 287
function ReloadWheelPlugin.prototype.injectInputForTest(self, sim) -- 292
	self.pendingSimInput = sim -- 293
end -- 292
function ReloadWheelPlugin.prototype.getNodeUiPos(self, nodeId) -- 296
	local spec = ____exports.RELOAD_GRID[nodeId + 1] or ____exports.RELOAD_GRID[1] -- 297
	return {x = self.panelCx + (spec.col - 1) * self.cellStep, y = self.panelCy - 6 + (spec.row - 1) * self.cellStep} -- 298
end -- 296
function ReloadWheelPlugin.prototype.getResetBox(self) -- 304
	return self.resetBox -- 305
end -- 304
function ReloadWheelPlugin.prototype.getCancelBox(self) -- 308
	return self.cancelBox -- 309
end -- 308
function ReloadWheelPlugin.prototype.getAmmoBox(self) -- 312
	return self.ammoBox -- 313
end -- 312
function ReloadWheelPlugin.prototype.getClockReadings(self) -- 316
	return {answerTicks = self.lastClock.answerTicks, worldTicks = self.lastClock.worldTicks, ratio = self.lastClock.ratio, active = self.lastClock.active} -- 317
end -- 316
function ReloadWheelPlugin.prototype.getState(self) -- 325
	return { -- 326
		active = self.wasActive, -- 327
		kbCursor = self.kbCursor, -- 328
		dragging = self.dragging, -- 329
		path = __TS__ArraySlice(self.lastKnownPath), -- 330
		previewEffect = ____exports.deriveEffectFromGrid(self.lastKnownPath), -- 331
		nextEffect = self.lastKnownNextEffect, -- 332
		retracting = self.retractAnimT > 0, -- 333
		invalidFlash = self.localInvalidFlash, -- 334
		clock = self:getClockReadings(), -- 335
		panelCenterX = self.panelCx, -- 336
		panelCenterY = self.panelCy, -- 337
		cellStep = self.cellStep -- 338
	} -- 338
end -- 325
function ReloadWheelPlugin.prototype.onBindPlay(self, _p, _view) -- 342
	self.wasActive = false -- 343
	self.openAnimT = 0 -- 344
	self.retractAnimT = 0 -- 345
	self.settledPath = {} -- 346
	self.settledEffect = "normal" -- 347
	self.settledTimedOut = false -- 348
	self.lastKnownPath = {____exports.RELOAD_START_NODE} -- 349
	self.lastKnownNextEffect = "normal" -- 350
	self.kbCursor = ____exports.RELOAD_START_NODE -- 351
	self.dragging = false -- 352
	self.pointerActive = false -- 353
	self.localInvalidFlash = 0 -- 354
	self.animTime = 0 -- 355
	self.answerTicksAccum = 0 -- 356
	self.worldTicksAccum = 0 -- 357
	self.lastClock = {answerTicks = 0, worldTicks = 0, ratio = 0, active = false} -- 358
	self.appliedVfx = {} -- 359
	self.pendingSimInput = nil -- 360
	self:resetInputEdges() -- 361
end -- 342
function ReloadWheelPlugin.prototype.resetInputEdges(self, _touchMode) -- 364
	if _touchMode == nil then -- 364
		_touchMode = false -- 364
	end -- 364
	self.prevLeft = false -- 365
	self.prevRight = false -- 366
end -- 364
function ReloadWheelPlugin.prototype.submitIntent(self, p, intent) -- 369
	local contract = resolveRuntimeContract(self.injectedContract) -- 370
	if contract ~= nil then -- 371
		return contract:submitIntent(p, intent) -- 372
	end -- 372
	return dispatchIntentFallback(p, intent) -- 374
end -- 369
function ReloadWheelPlugin.prototype.computePanelPlacement(self, ctx) -- 377
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 378
	local soldierUiX = ctx.cam:sx(ctx.p.player.x) / ctx.uiScale -- 379
	local marginX = self.panelW * 0.5 + 34 -- 380
	local minCx = marginX + safe.left -- 381
	local maxCx = math.max(minCx, ctx.uiW - marginX - safe.right) -- 382
	if soldierUiX < ctx.uiW * 0.56 then -- 383
		self.panelCx = math.min( -- 384
			maxCx, -- 384
			math.max( -- 384
				minCx, -- 384
				math.max(ctx.uiW * 0.7, soldierUiX + 230) -- 384
			) -- 384
		) -- 384
	else -- 384
		self.panelCx = math.max( -- 386
			minCx, -- 386
			math.min( -- 386
				maxCx, -- 386
				math.min(ctx.uiW * 0.3, soldierUiX - 230) -- 386
			) -- 386
		) -- 386
	end -- 386
	local minCy = self.panelH * 0.5 + 78 + safe.bottom -- 388
	local maxCy = math.max(minCy, ctx.uiH - self.panelH * 0.5 - 66 - safe.top) -- 389
	self.panelCy = math.max( -- 390
		minCy, -- 390
		math.min(maxCy, ctx.uiH * 0.52) -- 390
	) -- 390
	self.resetBox = Rect(self.panelCx + 56, self.panelCy + self.panelH * 0.5 - 45, 72, 26) -- 391
	local x0 = self.panelCx - self.panelW * 0.5 -- 393
	local barY = math.max(safe.bottom + 8, self.panelCy - self.panelH * 0.5 - 42) -- 394
	local barH = 34 -- 395
	if ctx.p:canUseAmmoPack() then -- 396
		self.cancelBox = Rect(x0, barY, 106, barH) -- 397
		self.ammoBox = Rect(x0 + 116, barY, self.panelW - 116, barH) -- 398
	else -- 398
		self.cancelBox = Rect(self.panelCx - 66, barY, 132, barH) -- 400
		self.ammoBox = Rect(0, 0, 0, 0) -- 401
	end -- 401
end -- 377
function ReloadWheelPlugin.prototype.update(self, ctx) -- 405
	local rs = ctx.view.reloadSession -- 406
	local p = ctx.p -- 407
	self:computePanelPlacement(ctx) -- 410
	ctx.audio:setWorldPlaySpeed(rs.active and math.max( -- 413
		0.25, -- 413
		math.min(1, ctx.view.timeScale) -- 413
	) or 1) -- 413
	if ctx.paused then -- 416
		self:resetInputEdges(ctx.input:isTouchMode()) -- 417
		return -- 418
	end -- 418
	local udt = math.max(0, ctx.uiDt) -- 421
	local wdt = math.max(0, ctx.worldDt) -- 422
	self.animTime = self.animTime + udt -- 423
	if self.localInvalidFlash > 0 then -- 425
		self.localInvalidFlash = math.max(0, self.localInvalidFlash - udt) -- 426
	end -- 426
	if rs.invalidFlash > self.localInvalidFlash then -- 428
		self.localInvalidFlash = rs.invalidFlash -- 429
	end -- 429
	self:ingestAppliedEffects(ctx) -- 433
	self:updateAppliedVfx(wdt) -- 434
	if rs.active and not self.wasActive then -- 437
		self:onSessionOpened(ctx) -- 438
	elseif not rs.active and self.wasActive then -- 439
		self:onSessionClosed(ctx) -- 440
	end -- 440
	self.wasActive = rs.active -- 442
	if not rs.active then -- 444
		self.lastKnownNextEffect = rs.nextEffect -- 445
		self.lastClock.active = false -- 446
		if self.retractAnimT > 0 then -- 447
			self.retractAnimT = math.max(0, self.retractAnimT - udt) -- 448
		end -- 448
		self.pendingSimInput = nil -- 450
		return -- 451
	end -- 451
	self.openAnimT = math.min( -- 455
		1, -- 455
		self.openAnimT + udt / math.max(0.01, self.openDuration) -- 455
	) -- 455
	local liveAns = readOptionalNum(p, "reloadAnswerTicks") -- 458
	local liveWorld = readOptionalNum(p, "reloadWorldTicks") -- 459
	if liveAns ~= nil and liveWorld ~= nil and not ctx.view.isRehearsal then -- 460
		self.answerTicksAccum = liveAns -- 461
		self.worldTicksAccum = liveWorld -- 462
	else -- 462
		self.answerTicksAccum = self.answerTicksAccum + udt * 60 -- 464
		self.worldTicksAccum = self.worldTicksAccum + wdt * 60 -- 465
	end -- 465
	self.lastClock = { -- 467
		answerTicks = math.floor(self.answerTicksAccum + 0.5), -- 468
		worldTicks = math.floor(self.worldTicksAccum + 0.5), -- 469
		ratio = self.worldTicksAccum > 0.01 and self.answerTicksAccum / self.worldTicksAccum or 0, -- 470
		active = true -- 471
	} -- 471
	local activePath = #rs.path > 0 and __TS__ArraySlice(rs.path) or ({____exports.RELOAD_START_NODE}) -- 475
	self.lastKnownPath = activePath -- 476
	self.lastKnownNextEffect = rs.nextEffect -- 477
	self:processInputs(ctx, activePath) -- 480
end -- 405
function ReloadWheelPlugin.prototype.onSessionOpened(self, ctx) -- 483
	local rs = ctx.view.reloadSession -- 484
	self.openDuration = rs.firstTime and 0.24 or 0.1 -- 485
	self.openAnimT = 0 -- 486
	self.retractAnimT = 0 -- 487
	self.kbCursor = ____exports.RELOAD_START_NODE -- 488
	self.dragging = false -- 489
	self.pointerActive = false -- 490
	self.lastKnownPath = #rs.path > 0 and __TS__ArraySlice(rs.path) or ({____exports.RELOAD_START_NODE}) -- 491
	self.answerTicksAccum = 0 -- 492
	self.worldTicksAccum = 0 -- 493
	self:resetInputEdges(ctx.input:isTouchMode()) -- 494
	local hasBackendOpen = false -- 496
	local i = 0 -- 497
	do -- 497
		i = 0 -- 498
		while i < #ctx.events.rawEvents do -- 498
			if ctx.events.rawEvents[i + 1].name == "reloadOpen" then -- 499
				hasBackendOpen = true -- 500
				break -- 501
			end -- 501
			i = i + 1 -- 498
		end -- 498
	end -- 498
	if not hasBackendOpen then -- 504
		ctx.audio:playOnce( -- 505
			(("fe02:reload_open:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks), -- 506
			"sfx", -- 507
			"assets/audio/combat/reload_open.wav", -- 508
			0.8, -- 509
			"reload:open", -- 510
			ctx.p.ticks -- 511
		) -- 511
	end -- 511
end -- 483
function ReloadWheelPlugin.prototype.onSessionClosed(self, ctx) -- 516
	local rs = ctx.view.reloadSession -- 517
	self.dragging = false -- 518
	self.settledPath = __TS__ArraySlice(self.lastKnownPath) -- 519
	if #self.settledPath > 0 and self.settledPath[#self.settledPath] ~= ____exports.RELOAD_TARGET_NODE and rs.nextEffect ~= "normal" then -- 520
		local ____self_settledPath_1 = self.settledPath -- 522
		____self_settledPath_1[#____self_settledPath_1 + 1] = ____exports.RELOAD_TARGET_NODE -- 522
	end -- 522
	self.settledEffect = rs.nextEffect -- 524
	self.settledTimedOut = rs.nextEffect == "normal" -- 525
	self.retractAnimT = self.retractDuration -- 526
	local hasBackendClose = false -- 529
	local i = 0 -- 530
	do -- 530
		i = 0 -- 531
		while i < #ctx.events.rawEvents do -- 531
			local n = ctx.events.rawEvents[i + 1].name -- 532
			if n == "reloadSolved" or n == "reloadTimeout" then -- 533
				hasBackendClose = true -- 534
				break -- 535
			end -- 535
			i = i + 1 -- 531
		end -- 531
	end -- 531
	if self.settledTimedOut then -- 539
		if not hasBackendClose then -- 540
			ctx.audio:playOnce( -- 541
				(("fe02:reload_timeout:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks), -- 542
				"sfx", -- 543
				"assets/audio/combat/reload_timeout.wav", -- 544
				0.78, -- 545
				"reload:timeout", -- 546
				ctx.p.ticks -- 547
			) -- 547
		end -- 547
	else -- 547
		local effectWav = self.settledEffect == "echo" and "assets/audio/combat/reload_solved_echo.wav" or (self.settledEffect == "light" and "assets/audio/combat/reload_solved_light.wav" or "assets/audio/combat/reload_solved_knockback.wav") -- 551
		ctx.audio:playOnce( -- 556
			(((("fe02:reload_solved_fx:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks)) .. ":") .. self.settledEffect, -- 557
			"sfx", -- 558
			effectWav, -- 559
			0.88, -- 560
			"reload:solved:" .. self.settledEffect, -- 561
			ctx.p.ticks -- 562
		) -- 562
	end -- 562
end -- 516
function ReloadWheelPlugin.prototype.processInputs(self, ctx, activePath) -- 567
	local sim = self.pendingSimInput -- 568
	self.pendingSimInput = nil -- 569
	local touchMode = ctx.input:isTouchMode() -- 571
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 572
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 574
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 577
	local ____temp_11 -- 580
	if (sim and sim.pointerX) ~= nil then -- 580
		____temp_11 = true -- 581
	else -- 581
		local ____useUiPtr_10 -- 582
		if useUiPtr then -- 582
			____useUiPtr_10 = ctx.input.uiInside -- 582
		else -- 582
			____useUiPtr_10 = ctx.input.inside -- 582
		end -- 582
		____temp_11 = ____useUiPtr_10 -- 582
	end -- 582
	local inside = ____temp_11 -- 580
	local ____temp_14 -- 583
	if (sim and sim.leftHeld) ~= nil then -- 583
		____temp_14 = sim.leftHeld -- 584
	else -- 584
		____temp_14 = ctx.input.uiHeld or ctx.input.fire.held -- 585
	end -- 585
	local leftHeld = ____temp_14 -- 583
	local ____temp_17 -- 586
	if (sim and sim.rightHeld) ~= nil then -- 586
		____temp_17 = sim.rightHeld -- 587
	else -- 587
		____temp_17 = ctx.input.uiRightPressed -- 588
	end -- 588
	local rightHeld = ____temp_17 -- 586
	local ____temp_20 -- 590
	if (sim and sim.leftHeld) ~= nil then -- 590
		____temp_20 = leftHeld and not self.prevLeft -- 591
	else -- 591
		____temp_20 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 592
	end -- 592
	local leftPressed = ____temp_20 -- 590
	local ____temp_23 -- 593
	if (sim and sim.leftHeld) ~= nil then -- 593
		____temp_23 = not leftHeld and self.prevLeft -- 594
	else -- 594
		____temp_23 = ctx.input.uiReleased or not leftHeld and self.prevLeft -- 595
	end -- 595
	local leftReleased = ____temp_23 -- 593
	local ____temp_26 -- 596
	if (sim and sim.rightHeld) ~= nil then -- 596
		____temp_26 = rightHeld and not self.prevRight -- 597
	else -- 597
		____temp_26 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 598
	end -- 598
	local rightPressed = ____temp_26 -- 596
	self.prevLeft = leftHeld -- 599
	self.prevRight = rightHeld -- 600
	self.lastUiPtrX = ptrX -- 601
	self.lastUiPtrY = ptrY -- 602
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 604
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 605
	local pointerMoved = (sim and sim.pointerX) ~= nil or inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 606
	if pointerMoved or leftPressed then -- 608
		self.pointerActive = true -- 609
	end -- 609
	local lastNode = activePath[#activePath] -- 612
	local useTouchHit = touchMode or ctx.input.uiHeld or ctx.input.uiPressed -- 613
	local activeHitR = useTouchHit and 30 or self.hitRadius -- 615
	local hitNode = inside and self:hitTestNode(ptrX, ptrY, activeHitR) or -1 -- 616
	local ptrPt = Vec2(ptrX, ptrY) -- 619
	if leftPressed and inside and self.ammoBox.width > 0 and self.ammoBox:containsPoint(ptrPt) then -- 620
		self.dragging = false -- 621
		self.dragAdvanced = false -- 622
		self:submitIntent(ctx.p, {kind = "reloadUseAmmo"}) -- 623
		return -- 624
	end -- 624
	if leftPressed and inside and self.cancelBox.width > 0 and self.cancelBox:containsPoint(ptrPt) then -- 626
		self.dragging = false -- 627
		self.dragAdvanced = false -- 628
		self:submitIntent(ctx.p, {kind = "reloadCancel"}) -- 629
		return -- 630
	end -- 630
	local hitResetBtn = inside and (touchMode or #activePath > 1) and self.resetBox:containsPoint(ptrPt) -- 634
	if (rightPressed or leftPressed and hitResetBtn) and #activePath > 1 then -- 635
		self.dragging = false -- 636
		self.dragAdvanced = false -- 637
		self:triggerInvalidReset(ctx, activePath, false) -- 638
		return -- 639
	end -- 639
	if leftPressed then -- 643
		if hitNode == ____exports.RELOAD_START_NODE or hitNode == lastNode then -- 644
			self.dragging = true -- 645
			self.dragAdvanced = false -- 646
			self.kbCursor = lastNode -- 647
		elseif hitNode >= 0 then -- 648
			if __TS__ArrayIndexOf(activePath, hitNode) < 0 and ____exports.isAdjacentNode(lastNode, hitNode) then -- 649
				self.dragging = true -- 650
				self.dragAdvanced = false -- 651
				self:commitNodeStep(ctx, hitNode, activePath) -- 652
			else -- 652
				self.dragging = false -- 654
				self.dragAdvanced = false -- 655
				self:triggerInvalidReset(ctx, activePath, true) -- 656
			end -- 656
			return -- 658
		end -- 658
	elseif self.dragging and leftHeld then -- 660
		if hitNode >= 0 and hitNode ~= lastNode then -- 661
			local prevNode = #activePath >= 2 and activePath[#activePath - 2 + 1] or -1 -- 662
			if __TS__ArrayIndexOf(activePath, hitNode) < 0 and ____exports.isAdjacentNode(lastNode, hitNode) then -- 663
				self.dragAdvanced = true -- 664
				self:commitNodeStep(ctx, hitNode, activePath) -- 665
			elseif useTouchHit and hitNode == prevNode then -- 666
				return -- 668
			else -- 668
				self.dragging = false -- 671
				self.dragAdvanced = false -- 672
				self:triggerInvalidReset(ctx, activePath, true) -- 673
			end -- 673
			return -- 675
		end -- 675
	elseif leftReleased and self.dragging then -- 677
		local wasDragStroke = self.dragAdvanced -- 678
		self.dragging = false -- 679
		self.dragAdvanced = false -- 680
		if wasDragStroke and lastNode ~= ____exports.RELOAD_TARGET_NODE and #activePath > 1 then -- 682
			self:triggerInvalidReset(ctx, activePath, true) -- 683
			return -- 684
		end -- 684
	end -- 684
	local dCol = 0 -- 689
	local dRow = 0 -- 690
	local confirmPressed = false -- 691
	local resetPressed = false -- 692
	local gpAutoCommit = false -- 693
	if sim ~= nil and (sim.moveCol ~= nil or sim.moveRow ~= nil or sim.confirm ~= nil or sim.reset ~= nil) then -- 695
		dCol = sim.moveCol or 0 -- 696
		dRow = sim.moveRow or 0 -- 697
		confirmPressed = sim.confirm == true -- 698
		resetPressed = sim.reset == true -- 699
	else -- 699
		if ctx.input.reloadReset then -- 701
			resetPressed = true -- 702
		end -- 702
		if ctx.input.reloadConfirm then -- 704
			confirmPressed = true -- 705
		end -- 705
		if ctx.input.reloadStepEdge then -- 707
			dCol = ctx.input.reloadDirCol -- 708
			dRow = ctx.input.reloadDirRow -- 709
			gpAutoCommit = ctx.input.reloadAutoStep -- 710
		end -- 710
	end -- 710
	if resetPressed and #activePath > 1 then -- 714
		self:triggerInvalidReset(ctx, activePath, false) -- 715
		return -- 716
	end -- 716
	if dCol ~= 0 or dRow ~= 0 then -- 719
		self.pointerActive = false -- 720
		local baseIdx = gpAutoCommit and lastNode or self.kbCursor -- 721
		local cur = ____exports.RELOAD_GRID[baseIdx + 1] or ____exports.RELOAD_GRID[1] -- 722
		local nextCol = math.max( -- 723
			0, -- 723
			math.min(2, cur.col + dCol) -- 723
		) -- 723
		local nextRow = math.max( -- 724
			0, -- 724
			math.min(2, cur.row + dRow) -- 724
		) -- 724
		local nextIdx = nextRow * 3 + nextCol -- 725
		self.kbCursor = nextIdx -- 726
		if gpAutoCommit and nextIdx ~= lastNode and __TS__ArrayIndexOf(activePath, nextIdx) < 0 and ____exports.isAdjacentNode(lastNode, nextIdx) then -- 727
			self:commitNodeStep(ctx, nextIdx, activePath) -- 728
			return -- 729
		end -- 729
	end -- 729
	if confirmPressed then -- 733
		self.pointerActive = false -- 734
		if self.kbCursor == lastNode then -- 735
			return -- 736
		end -- 736
		if __TS__ArrayIndexOf(activePath, self.kbCursor) < 0 and ____exports.isAdjacentNode(lastNode, self.kbCursor) then -- 738
			self:commitNodeStep(ctx, self.kbCursor, activePath) -- 739
		else -- 739
			self:triggerInvalidReset(ctx, activePath, true) -- 741
		end -- 741
	end -- 741
end -- 567
function ReloadWheelPlugin.prototype.commitNodeStep(self, ctx, node, activePath) -- 746
	self.kbCursor = node -- 747
	self:submitIntent(ctx.p, {kind = "reloadTapNode", node = node}) -- 748
	self.lastKnownPath = __TS__ArrayConcat(activePath, {node}) -- 749
	if node == ____exports.RELOAD_TARGET_NODE then -- 750
		self.dragging = false -- 751
		return -- 752
	end -- 752
	self.nodePulseSeq = self.nodePulseSeq + 1 -- 755
	local stepIdx = math.max( -- 756
		1, -- 756
		math.min(6, #self.lastKnownPath) -- 756
	) -- 756
	local pitched = ("assets/audio/combat/reload_node_" .. tostring(stepIdx)) .. ".wav" -- 757
	local nodePath = Content:exist(pitched) and pitched or "assets/audio/combat/reload_node.wav" -- 758
	ctx.audio:playOnce( -- 759
		(((("fe02:reload_node:r" .. tostring(ctx.events.roomSessionId)) .. ":n") .. tostring(self.nodePulseSeq)) .. ":") .. tostring(node), -- 760
		"sfx", -- 761
		nodePath, -- 762
		0.78, -- 763
		"reload:node:" .. tostring(node), -- 764
		ctx.p.ticks -- 765
	) -- 765
end -- 746
function ReloadWheelPlugin.prototype.triggerInvalidReset(self, ctx, activePath, flashError) -- 769
	if flashError then -- 770
		self.localInvalidFlash = 0.36 -- 771
	end -- 771
	self.kbCursor = ____exports.RELOAD_START_NODE -- 773
	self.lastKnownPath = {____exports.RELOAD_START_NODE} -- 774
	if #activePath > 1 then -- 776
		self:submitIntent(ctx.p, {kind = "reloadTapNode", node = ____exports.RELOAD_START_NODE}) -- 777
	end -- 777
	if flashError then -- 779
		self.nodePulseSeq = self.nodePulseSeq + 1 -- 780
		ctx.audio:playOnce( -- 781
			(("fe02:reload_invalid:r" .. tostring(ctx.events.roomSessionId)) .. ":e") .. tostring(self.nodePulseSeq), -- 782
			"sfx", -- 783
			"assets/audio/combat/reload_invalid.wav", -- 784
			0.72, -- 785
			"reload:invalid", -- 786
			ctx.p.ticks -- 787
		) -- 787
	end -- 787
end -- 769
function ReloadWheelPlugin.prototype.hitTestNode(self, uiX, uiY, hitR) -- 792
	if hitR == nil then -- 792
		hitR = self.hitRadius -- 792
	end -- 792
	local r2 = hitR * hitR -- 793
	local bestIdx = -1 -- 794
	local bestD2 = r2 + 1 -- 795
	local i = 0 -- 796
	do -- 796
		i = 0 -- 797
		while i < #____exports.RELOAD_GRID do -- 797
			local pos = self:getNodeUiPos(i) -- 798
			local dx = uiX - pos.x -- 799
			local dy = uiY - pos.y -- 800
			local d2 = dx * dx + dy * dy -- 801
			if d2 <= r2 and d2 < bestD2 then -- 802
				bestD2 = d2 -- 803
				bestIdx = i -- 804
			end -- 804
			i = i + 1 -- 797
		end -- 797
	end -- 797
	return bestIdx -- 807
end -- 792
function ReloadWheelPlugin.prototype.ingestAppliedEffects(self, ctx) -- 810
	local p = ctx.p -- 811
	local triggered = false -- 812
	local i = 0 -- 813
	do -- 813
		i = 0 -- 814
		while i < #ctx.events.rawEvents do -- 814
			local e = ctx.events.rawEvents[i + 1] -- 815
			if e.name == "reloadApplied" then -- 816
				local rawEff = e.data.effect -- 817
				local eff = rawEff == "echo" and "echo" or (rawEff == "light" and "light" or "knockback") -- 818
				local ex = type(e.data.enemyX) == "number" and e.data.enemyX or p.player.x + p.player.facing * 200 -- 821
				self:spawnAppliedVfx(eff, p, ex) -- 822
				triggered = true -- 823
			end -- 823
			i = i + 1 -- 814
		end -- 814
	end -- 814
	if not triggered and ctx.events.shotFired and self.lastKnownNextEffect ~= "normal" and ctx.view.reloadSession.nextEffect == "normal" then -- 827
		local tx = ctx.events.shotTrace ~= nil and ctx.events.shotTrace.x1 or p.player.x + p.player.facing * 220 -- 828
		self:spawnAppliedVfx(self.lastKnownNextEffect, p, tx) -- 829
	end -- 829
end -- 810
function ReloadWheelPlugin.prototype.spawnAppliedVfx(self, effect, p, targetX) -- 833
	local originX = p.player.x + p.player.facing * 18 -- 834
	local originY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.62 -- 835
	local targetY = p.player.y + p.player.depth * DEPTH_Y_SCALE + 46 -- 836
	local maxLife = effect == "light" and 0.42 or (effect == "echo" and 0.56 or 0.34) -- 837
	local ____self_appliedVfx_29 = self.appliedVfx -- 838
	____self_appliedVfx_29[#____self_appliedVfx_29 + 1] = { -- 838
		effect = effect, -- 839
		originX = originX, -- 840
		originY = originY, -- 841
		targetX = targetX, -- 842
		targetY = targetY, -- 843
		facing = p.player.facing >= 0 and 1 or -1, -- 844
		life = maxLife, -- 845
		maxLife = maxLife -- 846
	} -- 846
end -- 833
function ReloadWheelPlugin.prototype.updateAppliedVfx(self, wdt) -- 850
	if wdt <= 0 or #self.appliedVfx == 0 then -- 851
		return -- 852
	end -- 852
	local w = 0 -- 854
	local i = 0 -- 855
	do -- 855
		i = 0 -- 856
		while i < #self.appliedVfx do -- 856
			local fx = self.appliedVfx[i + 1] -- 857
			fx.life = fx.life - wdt -- 858
			if fx.life > 0 then -- 859
				self.appliedVfx[w + 1] = fx -- 860
				w = w + 1 -- 861
			end -- 861
			i = i + 1 -- 856
		end -- 856
	end -- 856
	__TS__ArraySetLength(self.appliedVfx, w) -- 864
end -- 850
function ReloadWheelPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 868
	if #self.appliedVfx == 0 then -- 874
		return -- 875
	end -- 875
	local cam = ctx.cam -- 877
	local depthEnabled = ctx.p.room.depth ~= nil -- 878
	local vfxSmokeLayer = depthEnabled and 5090 or 8 -- 879
	local vfxFlareLayer = depthEnabled and 5100 or 9 -- 880
	local i = 0 -- 881
	do -- 881
		i = 0 -- 882
		while i < #self.appliedVfx do -- 882
			local fx = self.appliedVfx[i + 1] -- 883
			local k = math.max( -- 884
				0, -- 884
				math.min(1, fx.life / fx.maxLife) -- 884
			) -- 884
			local prog = 1 - k -- 885
			local ox = cam:sx(fx.originX) -- 886
			local oy = cam:sy(fx.originY) -- 887
			local tx = cam:sx(fx.targetX) -- 888
			local ty = cam:sy(fx.targetY) -- 889
			if fx.effect == "knockback" then -- 891
				local r = cam:len(12 + prog * 34) -- 893
				local startA = fx.facing >= 0 and -48 or 132 -- 894
				local endA = fx.facing >= 0 and 48 or 228 -- 895
				fgGlow:drawArc( -- 896
					Vec2(tx, ty), -- 896
					r, -- 896
					startA, -- 896
					endA, -- 896
					2.4 * k, -- 896
					toColor(PALETTE.moonPale, 210 * k) -- 896
				) -- 896
				fgDraw:drawArc( -- 897
					Vec2( -- 897
						tx - fx.facing * cam:len(6), -- 897
						ty -- 897
					), -- 897
					r * 0.72, -- 897
					startA, -- 897
					endA, -- 897
					1.5 * k, -- 897
					toColor(PALETTE.silkLine, 165 * k) -- 897
				) -- 897
				local smokeSz = cam:len(22 + prog * 18) -- 898
				worldArt:tryPlace( -- 899
					"fe_vfx_smoke", -- 899
					"rw_kb_smoke_" .. tostring(i), -- 899
					tx - fx.facing * cam:len(4 + prog * 10), -- 899
					ty, -- 899
					smokeSz, -- 899
					smokeSz, -- 899
					{ -- 899
						frame = math.min( -- 900
							3, -- 900
							math.floor(prog * 4) -- 900
						), -- 900
						opacity = 0.78 * k, -- 901
						layer = vfxSmokeLayer -- 902
					} -- 902
				) -- 902
			elseif fx.effect == "echo" then -- 904
				local r1 = cam:len(10 + prog * 64) -- 906
				local r2 = cam:len(6 + prog * 40) -- 907
				if not worldArt:tryPlace( -- 908
					"ink_enso_fine", -- 908
					"rw_echo_ring_" .. tostring(i), -- 908
					tx, -- 908
					ty, -- 908
					r1 * 2.2, -- 908
					r1 * 2.2, -- 908
					{ -- 908
						color = toColor(PALETTE.amber), -- 909
						opacity = 0.85 * k, -- 910
						angle = prog * 28, -- 911
						layer = vfxSmokeLayer -- 912
					} -- 912
				) then -- 912
					fgGlow:drawRing( -- 914
						Vec2(tx, ty), -- 914
						math.max(1, r1 - 1.6), -- 914
						r1, -- 914
						Color(0, 0, 0, 0), -- 914
						1.3, -- 914
						toColor(PALETTE.amber, 210 * k) -- 914
					) -- 914
				end -- 914
				fgGlow:drawRing( -- 916
					Vec2(tx, ty), -- 916
					math.max(1, r2 - 1.2), -- 916
					r2, -- 916
					Color(0, 0, 0, 0), -- 916
					1, -- 916
					toColor(PALETTE.amberCore, 175 * k) -- 916
				) -- 916
			elseif fx.effect == "light" then -- 917
				fgGlow:drawSegment( -- 919
					Vec2(ox, oy), -- 919
					Vec2(tx, ty), -- 919
					5 * k, -- 919
					toColor(PALETTE.amber, 68 * k) -- 919
				) -- 919
				fgGlow:drawSegment( -- 920
					Vec2(ox, oy), -- 920
					Vec2(tx, ty), -- 920
					1.8 * k, -- 920
					toColor(PALETTE.amberCore, 185 * k) -- 920
				) -- 920
				local flashSz = cam:len(26 + prog * 10) -- 921
				worldArt:tryPlace( -- 922
					"fe_vfx_muzzle", -- 922
					"rw_light_flare_" .. tostring(i), -- 922
					ox, -- 922
					oy, -- 922
					flashSz, -- 922
					flashSz * 0.75, -- 922
					{ -- 922
						frame = math.min( -- 923
							2, -- 923
							math.floor(prog * 3) -- 923
						), -- 923
						facing = fx.facing, -- 924
						opacity = 0.9 * k, -- 925
						layer = vfxFlareLayer -- 926
					} -- 926
				) -- 926
				fillRadialGlow( -- 928
					fgGlow, -- 928
					tx, -- 928
					ty, -- 928
					cam:len(42 * (0.6 + prog * 0.4)), -- 928
					cam:len(34), -- 928
					toColor(PALETTE.amberCore, 118 * k), -- 928
					Color(244, 234, 214, 0), -- 928
					16 -- 928
				) -- 928
			end -- 928
			i = i + 1 -- 882
		end -- 882
	end -- 882
end -- 868
function ReloadWheelPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 934
	local rs = ctx.view.reloadSession -- 941
	local active = rs.active -- 942
	local retracting = not active and self.retractAnimT > 0.01 -- 943
	if not active and not retracting then -- 944
		if rs.nextEffect ~= "normal" and not ctx.view.craftBench.active then -- 946
			self:drawArmedEffectBadge( -- 947
				uiDraw, -- 947
				uiInkDraw, -- 947
				uiArt, -- 947
				ctx, -- 947
				rs.nextEffect -- 947
			) -- 947
		end -- 947
		return false -- 949
	end -- 949
	local cx = self.panelCx -- 952
	local cy = self.panelCy -- 953
	local pw = self.panelW -- 954
	local ph = self.panelH -- 955
	local x0 = cx - pw * 0.5 -- 956
	local y0 = cy - ph * 0.5 -- 957
	local appear = active and math.min(1, self.openAnimT) or math.max( -- 959
		0, -- 961
		self.retractAnimT / math.max(0.01, self.retractDuration) -- 961
	) -- 961
	local shakeX = self.localInvalidFlash > 0 and math.sin(self.animTime * 62) * 5.5 * (self.localInvalidFlash / 0.36) or 0 -- 962
	local px = cx + shakeX -- 965
	if active then -- 968
		uiDraw:drawRect( -- 969
			Rect(0, 0, ctx.uiW, ctx.uiH), -- 969
			Color( -- 969
				10, -- 969
				13, -- 969
				20, -- 969
				math.floor(54 * appear + 0.5) -- 969
			) -- 969
		) -- 969
	end -- 969
	drawSilkVeil( -- 973
		uiDraw, -- 973
		uiArt, -- 973
		"rw_outer_veil", -- 973
		px, -- 973
		cy, -- 973
		pw + 34, -- 973
		ph + 28, -- 973
		PALETTE.inkWash, -- 973
		0.72 * appear, -- 973
		-2 -- 973
	) -- 973
	if not uiArt:tryPlace( -- 974
		"ink_song_paper", -- 974
		"rw_paper", -- 974
		px, -- 974
		cy, -- 974
		pw, -- 974
		ph, -- 974
		{opacity = 0.94 * appear, layer = 1} -- 974
	) then -- 974
		uiDraw:drawRoundedRect( -- 975
			Rect(x0 + shakeX, y0, pw, ph), -- 976
			6, -- 977
			toColor(PALETTE.xuanPaper, 240 * appear), -- 978
			1.2, -- 979
			toColor(PALETTE.xuanInkSub, 180 * appear) -- 980
		) -- 980
	end -- 980
	local frameCol = self.localInvalidFlash > 0.05 and PALETTE.rouge or PALETTE.xuanInkSub -- 983
	drawFiligreeCorners( -- 984
		uiInkDraw, -- 984
		uiArt, -- 984
		"rw_frame", -- 984
		x0 + shakeX + 8, -- 984
		y0 + 8, -- 984
		pw - 16, -- 984
		ph - 16, -- 984
		frameCol, -- 984
		0.72 * appear, -- 984
		22, -- 984
		true, -- 984
		2 -- 984
	) -- 984
	local activePath = active and (#rs.path > 0 and rs.path or ({____exports.RELOAD_START_NODE})) or self.settledPath -- 987
	local previewEffect = active and (#rs.path >= 2 and ____exports.deriveEffectFromGrid(activePath) or rs.previewEffect) or self.settledEffect -- 990
	local effAccent = self:effectInkColor(previewEffect) -- 993
	local headY = y0 + ph - 32 -- 995
	drawReloadPatternGlyph( -- 996
		uiInkDraw, -- 996
		px - 52, -- 996
		headY, -- 996
		11, -- 996
		previewEffect, -- 996
		effAccent, -- 996
		appear -- 996
	) -- 996
	local titleText = active and ____exports.reloadEffectShortLabel(previewEffect) or (self.settledTimedOut and "普通装填" or ____exports.reloadEffectShortLabel(self.settledEffect)) -- 997
	ctx.texts:put( -- 1000
		"sm", -- 1001
		titleText, -- 1002
		px - 32, -- 1003
		headY, -- 1004
		toColor(self.localInvalidFlash > 0.05 and PALETTE.rouge or PALETTE.xuanInk), -- 1005
		0, -- 1006
		0.5, -- 1007
		"Left", -- 1008
		1.6, -- 1009
		0.96 * appear, -- 1010
		0 -- 1011
	) -- 1011
	if active and (ctx.input:isTouchMode() or #activePath > 1) then -- 1013
		local canReset = #activePath > 1 -- 1014
		local rb = Rect(self.resetBox.x + shakeX, self.resetBox.y, self.resetBox.width, self.resetBox.height) -- 1015
		uiInkDraw:drawRect( -- 1016
			rb, -- 1017
			Color( -- 1018
				32, -- 1018
				30, -- 1018
				32, -- 1018
				math.floor((canReset and 32 or 12) * appear + 0.5) -- 1018
			), -- 1018
			0.85, -- 1019
			toColor(canReset and PALETTE.rouge or PALETTE.xuanInkSub, (canReset and 185 or 95) * appear) -- 1020
		) -- 1020
		ctx.texts:put( -- 1022
			"xs", -- 1023
			"重画", -- 1024
			rb.x + rb.width * 0.5, -- 1025
			rb.y + rb.height * 0.5, -- 1026
			toColor(canReset and PALETTE.rouge or PALETTE.xuanInkSub), -- 1027
			0.5, -- 1028
			0.5, -- 1029
			"Center", -- 1030
			1, -- 1031
			(canReset and 0.94 or 0.52) * appear, -- 1032
			0 -- 1033
		) -- 1033
	end -- 1033
	drawHairline( -- 1036
		uiInkDraw, -- 1036
		uiArt, -- 1036
		"rw_head_line", -- 1036
		px, -- 1036
		headY - 18, -- 1036
		pw - 42, -- 1036
		PALETTE.xuanInkSub, -- 1036
		0.45 * appear, -- 1036
		false, -- 1036
		2 -- 1036
	) -- 1036
	local idx = 0 -- 1039
	do -- 1039
		idx = 0 -- 1040
		while idx < 3 do -- 1040
			local hA = self:getNodeUiPos(idx * 3) -- 1041
			local hB = self:getNodeUiPos(idx * 3 + 2) -- 1042
			uiInkDraw:drawSegment( -- 1043
				Vec2(hA.x + shakeX, hA.y), -- 1043
				Vec2(hB.x + shakeX, hB.y), -- 1043
				0.75, -- 1043
				toColor(PALETTE.xuanInkSub, 78 * appear) -- 1043
			) -- 1043
			local vA = self:getNodeUiPos(idx) -- 1044
			local vB = self:getNodeUiPos(6 + idx) -- 1045
			uiInkDraw:drawSegment( -- 1046
				Vec2(vA.x + shakeX, vA.y), -- 1046
				Vec2(vB.x + shakeX, vB.y), -- 1046
				0.75, -- 1046
				toColor(PALETTE.xuanInkSub, 78 * appear) -- 1046
			) -- 1046
			idx = idx + 1 -- 1040
		end -- 1040
	end -- 1040
	if #activePath >= 2 then -- 1050
		self:drawPathStrokes( -- 1051
			uiInkDraw, -- 1051
			uiGlow, -- 1051
			activePath, -- 1051
			previewEffect, -- 1051
			effAccent, -- 1051
			shakeX, -- 1051
			appear -- 1051
		) -- 1051
	end -- 1051
	if active and self.dragging and #activePath >= 1 then -- 1055
		local tail = self:getNodeUiPos(activePath[#activePath]) -- 1056
		local mx = ctx.input.uiHeld and ctx.input.uiX / ctx.uiScale or self.lastUiPtrX -- 1057
		local my = ctx.input.uiHeld and ctx.input.uiY / ctx.uiScale or self.lastUiPtrY -- 1058
		uiInkDraw:drawSegment( -- 1059
			Vec2(tail.x + shakeX, tail.y), -- 1059
			Vec2(mx, my), -- 1059
			1.4, -- 1059
			toColor(effAccent, 150 * appear) -- 1059
		) -- 1059
		uiInkDraw:drawDot( -- 1060
			Vec2(mx, my), -- 1060
			3, -- 1060
			toColor(effAccent, 210 * appear) -- 1060
		) -- 1060
	end -- 1060
	local lastNode = #activePath > 0 and activePath[#activePath] or ____exports.RELOAD_START_NODE -- 1064
	do -- 1064
		idx = 0 -- 1065
		while idx < #____exports.RELOAD_GRID do -- 1065
			local spec = ____exports.RELOAD_GRID[idx + 1] -- 1066
			local pos = self:getNodeUiPos(idx) -- 1067
			local nx = pos.x + shakeX -- 1068
			local ny = pos.y -- 1069
			local inPath = __TS__ArrayIndexOf(activePath, idx) >= 0 -- 1070
			local isValidNext = active and not inPath and ____exports.isAdjacentNode(lastNode, idx) -- 1071
			local isKbFocus = active and not self.pointerActive and self.kbCursor == idx -- 1072
			self:drawGridNode( -- 1073
				uiInkDraw, -- 1073
				uiArt, -- 1073
				uiGlow, -- 1073
				spec, -- 1073
				nx, -- 1073
				ny, -- 1073
				inPath, -- 1073
				isValidNext, -- 1073
				isKbFocus, -- 1073
				effAccent, -- 1073
				appear -- 1073
			) -- 1073
			idx = idx + 1 -- 1065
		end -- 1065
	end -- 1065
	self:drawChildFinger( -- 1077
		uiInkDraw, -- 1077
		uiArt, -- 1077
		uiGlow, -- 1077
		active, -- 1077
		activePath, -- 1077
		shakeX, -- 1077
		appear -- 1077
	) -- 1077
	local barW = pw - 52 -- 1080
	local barX = px - barW * 0.5 -- 1081
	local barY = y0 + 28 -- 1082
	local remainFrac = active and math.max( -- 1083
		0, -- 1084
		math.min( -- 1084
			1, -- 1084
			1 - rs.elapsed / math.max(0.01, rs.duration) -- 1084
		) -- 1084
	) or (self.settledTimedOut and 0 or 1) -- 1085
	local urgent = active and remainFrac < 0.25 -- 1086
	local barCol = urgent and PALETTE.rouge or PALETTE.xuanInk -- 1087
	uiInkDraw:drawSegment( -- 1088
		Vec2(barX, barY), -- 1088
		Vec2(barX + barW, barY), -- 1088
		1.4, -- 1088
		toColor(PALETTE.xuanInkSub, 85 * appear) -- 1088
	) -- 1088
	if remainFrac > 0.005 then -- 1089
		uiInkDraw:drawSegment( -- 1090
			Vec2(barX, barY), -- 1090
			Vec2(barX + barW * remainFrac, barY), -- 1090
			3, -- 1090
			toColor(barCol, 225 * appear) -- 1090
		) -- 1090
	end -- 1090
	local tTick = 1 -- 1093
	do -- 1093
		tTick = 1 -- 1094
		while tTick <= 3 do -- 1094
			local tx = barX + barW * (tTick / 4) -- 1095
			uiInkDraw:drawSegment( -- 1096
				Vec2(tx, barY - 3.5), -- 1096
				Vec2(tx, barY + 3.5), -- 1096
				0.9, -- 1096
				toColor(PALETTE.xuanInkSub, 125 * appear) -- 1096
			) -- 1096
			tTick = tTick + 1 -- 1094
		end -- 1094
	end -- 1094
	if active and ctx.view.assistHintsEnabled then -- 1100
		local mode = ctx.input.inputMode -- 1101
		local hint = mode == "gamepad" and ("左摇杆八向直连至右上 · " .. getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout)) .. " 重画" or (mode == "touch" and "单指一笔滑连至右上 · 点重画清空" or "拖线或方向+回车连至右上") -- 1102
		ctx.texts:put( -- 1107
			"xs", -- 1108
			hint, -- 1109
			px, -- 1110
			y0 + 13, -- 1111
			toColor(PALETTE.xuanInkSub), -- 1112
			0.5, -- 1113
			0.5, -- 1114
			"Center", -- 1115
			0.6, -- 1116
			0.82 * appear, -- 1117
			0 -- 1118
		) -- 1118
	end -- 1118
	if active and self.cancelBox.width > 0 then -- 1123
		local cb = Rect(self.cancelBox.x + shakeX, self.cancelBox.y, self.cancelBox.width, self.cancelBox.height) -- 1124
		uiDraw:drawRoundedRect( -- 1125
			cb, -- 1126
			6, -- 1127
			toColor(PALETTE.inkWash, 212 * appear), -- 1128
			1, -- 1129
			toColor(PALETTE.silkDim, 185 * appear) -- 1130
		) -- 1130
		ctx.texts:put( -- 1132
			"xs", -- 1133
			"收起盘面", -- 1134
			cb.x + cb.width * 0.5, -- 1135
			cb.y + cb.height * 0.5, -- 1136
			toColor(PALETTE.textMid), -- 1137
			0.5, -- 1138
			0.5, -- 1139
			"Center", -- 1140
			1, -- 1141
			0.94 * appear, -- 1142
			0.06 -- 1143
		) -- 1143
		if self.ammoBox.width > 0 and ctx.p:canUseAmmoPack() then -- 1145
			local ab = Rect(self.ammoBox.x + shakeX, self.ammoBox.y, self.ammoBox.width, self.ammoBox.height) -- 1146
			uiDraw:drawRoundedRect( -- 1147
				ab, -- 1148
				6, -- 1149
				toColor(PALETTE.rougeSoft, 224 * appear), -- 1150
				1.2, -- 1151
				toColor(PALETTE.amberCore, 235 * appear) -- 1152
			) -- 1152
			ctx.texts:put( -- 1154
				"xs", -- 1155
				"备用弹包 ×" .. tostring(ctx.p.run.inventory.ammo), -- 1156
				ab.x + ab.width * 0.5, -- 1157
				ab.y + ab.height * 0.5, -- 1158
				toColor(PALETTE.amberCore), -- 1159
				0.5, -- 1160
				0.5, -- 1161
				"Center", -- 1162
				1, -- 1163
				0.98 * appear, -- 1164
				0.06 -- 1165
			) -- 1165
		end -- 1165
	end -- 1165
	return active -- 1170
end -- 934
function ReloadWheelPlugin.prototype.effectInkColor(self, effect) -- 1173
	if effect == "echo" then -- 1174
		return PALETTE.rouge -- 1175
	end -- 1175
	if effect == "light" then -- 1177
		return PALETTE.amberDim -- 1178
	end -- 1178
	if effect == "knockback" then -- 1180
		return PALETTE.xuanInk -- 1181
	end -- 1181
	return PALETTE.xuanInkSub -- 1183
end -- 1173
function ReloadWheelPlugin.prototype.drawPathStrokes(self, uiInkDraw, uiGlow, path, effect, col, shakeX, appear) -- 1186
	local i = 0 -- 1195
	do -- 1195
		i = 0 -- 1196
		while i < #path - 1 do -- 1196
			local p0 = self:getNodeUiPos(path[i + 1]) -- 1197
			local p1 = self:getNodeUiPos(path[i + 1 + 1]) -- 1198
			local ax = p0.x + shakeX -- 1199
			local ay = p0.y -- 1200
			local bx = p1.x + shakeX -- 1201
			local by = p1.y -- 1202
			if effect == "echo" then -- 1204
				local dx = bx - ax -- 1206
				local dy = by - ay -- 1207
				local len = math.max( -- 1208
					1, -- 1208
					math.sqrt(dx * dx + dy * dy) -- 1208
				) -- 1208
				local nx = -dy / len * 2.2 -- 1209
				local ny = dx / len * 2.2 -- 1210
				uiInkDraw:drawSegment( -- 1211
					Vec2(ax + nx, ay + ny), -- 1211
					Vec2(bx + nx, by + ny), -- 1211
					1.35, -- 1211
					toColor(col, 220 * appear) -- 1211
				) -- 1211
				uiInkDraw:drawSegment( -- 1212
					Vec2(ax - nx, ay - ny), -- 1212
					Vec2(bx - nx, by - ny), -- 1212
					1.35, -- 1212
					toColor(col, 220 * appear) -- 1212
				) -- 1212
			elseif effect == "light" then -- 1213
				uiInkDraw:drawSegment( -- 1215
					Vec2(ax, ay), -- 1215
					Vec2(bx, by), -- 1215
					3.1, -- 1215
					toColor(PALETTE.xuanInk, 195 * appear) -- 1215
				) -- 1215
				uiInkDraw:drawSegment( -- 1216
					Vec2(ax, ay), -- 1216
					Vec2(bx, by), -- 1216
					1.3, -- 1216
					toColor(PALETTE.amberCore, 235 * appear) -- 1216
				) -- 1216
				uiGlow:drawSegment( -- 1217
					Vec2(ax, ay), -- 1217
					Vec2(bx, by), -- 1217
					3.2, -- 1217
					toColor(PALETTE.amber, 55 * appear) -- 1217
				) -- 1217
			else -- 1217
				uiInkDraw:drawSegment( -- 1220
					Vec2(ax, ay), -- 1220
					Vec2(bx, by), -- 1220
					2.8, -- 1220
					toColor(col, 230 * appear) -- 1220
				) -- 1220
			end -- 1220
			i = i + 1 -- 1196
		end -- 1196
	end -- 1196
end -- 1186
function ReloadWheelPlugin.prototype.drawGridNode(self, uiInkDraw, uiArt, uiGlow, spec, nx, ny, inPath, isValidNext, isKbFocus, effAccent, appear) -- 1225
	local baseR = spec.kind == "plain" and 11 or 15 -- 1238
	local strokeCol = inPath and effAccent or (isValidNext and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 1239
	local strokeAlpha = inPath and 245 or (isValidNext and 185 or 115) -- 1240
	if isKbFocus then -- 1243
		local focusCol = (isValidNext or inPath) and PALETTE.rouge or PALETTE.xuanInkSub -- 1244
		uiInkDraw:drawRing( -- 1245
			Vec2(nx, ny), -- 1245
			baseR + 4.5, -- 1245
			baseR + 6.2, -- 1245
			Color(0, 0, 0, 0), -- 1245
			1.1, -- 1245
			toColor(focusCol, 215 * appear) -- 1245
		) -- 1245
	end -- 1245
	if spec.kind == "bell" then -- 1248
		if inPath then -- 1250
			uiInkDraw:drawCircle( -- 1251
				Vec2(nx, ny), -- 1251
				baseR + 1, -- 1251
				toColor(PALETTE.rouge, 36 * appear) -- 1251
			) -- 1251
			uiGlow:drawRing( -- 1252
				Vec2(nx, ny), -- 1252
				baseR + 2, -- 1252
				baseR + 5, -- 1252
				Color(0, 0, 0, 0), -- 1252
				1.2, -- 1252
				toColor(PALETTE.rouge, 110 * appear) -- 1252
			) -- 1252
		end -- 1252
		uiInkDraw:drawRing( -- 1254
			Vec2(nx, ny), -- 1254
			baseR - 1.2, -- 1254
			baseR, -- 1254
			Color(0, 0, 0, 0), -- 1254
			1.1, -- 1254
			toColor(strokeCol, strokeAlpha * appear) -- 1254
		) -- 1254
		drawReloadPatternGlyph( -- 1255
			uiInkDraw, -- 1255
			nx, -- 1255
			ny, -- 1255
			9.5, -- 1255
			"echo", -- 1255
			inPath and PALETTE.rouge or strokeCol, -- 1255
			appear, -- 1255
			uiArt, -- 1255
			"rw_glyph_bell", -- 1255
			4 -- 1255
		) -- 1255
		return -- 1256
	end -- 1256
	if spec.kind == "lamp" then -- 1259
		if inPath then -- 1261
			uiInkDraw:drawCircle( -- 1262
				Vec2(nx, ny), -- 1262
				baseR + 1, -- 1262
				toColor(PALETTE.amber, 56 * appear) -- 1262
			) -- 1262
			fillRadialGlow( -- 1263
				uiGlow, -- 1263
				nx, -- 1263
				ny, -- 1263
				22, -- 1263
				22, -- 1263
				toColor(PALETTE.amberCore, 72 * appear), -- 1263
				Color(244, 234, 214, 0), -- 1263
				12 -- 1263
			) -- 1263
		end -- 1263
		uiInkDraw:drawRing( -- 1265
			Vec2(nx, ny), -- 1265
			baseR - 1.2, -- 1265
			baseR, -- 1265
			Color(0, 0, 0, 0), -- 1265
			1.1, -- 1265
			toColor(strokeCol, strokeAlpha * appear) -- 1265
		) -- 1265
		drawReloadPatternGlyph( -- 1266
			uiInkDraw, -- 1266
			nx, -- 1266
			ny, -- 1266
			9.5, -- 1266
			"light", -- 1266
			inPath and PALETTE.xuanInk or strokeCol, -- 1266
			appear, -- 1266
			uiArt, -- 1266
			"rw_glyph_lamp", -- 1266
			4 -- 1266
		) -- 1266
		return -- 1267
	end -- 1267
	if spec.kind == "target" then -- 1270
		drawDiamond( -- 1272
			uiInkDraw, -- 1273
			nx, -- 1274
			ny, -- 1275
			baseR, -- 1276
			baseR, -- 1277
			inPath and toColor(PALETTE.xuanInk, 220 * appear) or Color(0, 0, 0, 0), -- 1278
			1.4, -- 1279
			toColor(inPath and PALETTE.rouge or PALETTE.xuanInk, 230 * appear) -- 1280
		) -- 1280
		drawDiamond( -- 1282
			uiInkDraw, -- 1283
			nx, -- 1284
			ny, -- 1285
			baseR * 0.56, -- 1286
			baseR * 0.56, -- 1287
			toColor(inPath and PALETTE.amberCore or PALETTE.xuanInk, 210 * appear) -- 1288
		) -- 1288
		return -- 1290
	end -- 1290
	if spec.kind == "start" then -- 1293
		uiInkDraw:drawRing( -- 1295
			Vec2(nx, ny), -- 1295
			baseR - 2.2, -- 1295
			baseR, -- 1295
			Color(0, 0, 0, 0), -- 1295
			1.2, -- 1295
			toColor(PALETTE.rouge, 220 * appear) -- 1295
		) -- 1295
		uiInkDraw:drawCircle( -- 1296
			Vec2(nx, ny), -- 1296
			4.8, -- 1296
			toColor(PALETTE.xuanInk, 235 * appear) -- 1296
		) -- 1296
		return -- 1297
	end -- 1297
	if inPath then -- 1301
		uiInkDraw:drawCircle( -- 1302
			Vec2(nx, ny), -- 1302
			6.2, -- 1302
			toColor(effAccent, 235 * appear) -- 1302
		) -- 1302
		uiInkDraw:drawRing( -- 1303
			Vec2(nx, ny), -- 1303
			9.5, -- 1303
			10.8, -- 1303
			Color(0, 0, 0, 0), -- 1303
			1, -- 1303
			toColor(effAccent, 165 * appear) -- 1303
		) -- 1303
	else -- 1303
		uiInkDraw:drawRing( -- 1305
			Vec2(nx, ny), -- 1305
			5.6, -- 1305
			7, -- 1305
			Color(0, 0, 0, 0), -- 1305
			1, -- 1305
			toColor(strokeCol, strokeAlpha * appear) -- 1305
		) -- 1305
	end -- 1305
end -- 1225
function ReloadWheelPlugin.prototype.drawChildFinger(self, uiInkDraw, uiArt, uiGlow, active, path, shakeX, appear) -- 1310
	local fx = 0 -- 1319
	local fy = 0 -- 1320
	if active then -- 1322
		local tipNode = #path > 0 and path[#path] or ____exports.RELOAD_START_NODE -- 1323
		local pos = self:getNodeUiPos(tipNode) -- 1324
		local tapPulse = #path <= 1 and math.sin(self.animTime * 4.8) * 3.5 or 0 -- 1325
		fx = pos.x + shakeX + 4 + tapPulse * 0.35 -- 1326
		fy = pos.y - 4 - tapPulse -- 1327
		if #path <= 1 then -- 1328
			local ringR = 17 + math.sin(self.animTime * 4.2) * 2.5 -- 1330
			uiInkDraw:drawRing( -- 1331
				Vec2(pos.x + shakeX, pos.y), -- 1331
				ringR - 1, -- 1331
				ringR, -- 1331
				Color(0, 0, 0, 0), -- 1331
				1, -- 1331
				toColor(PALETTE.rouge, 130 * appear) -- 1331
			) -- 1331
		end -- 1331
	elseif self.retractAnimT > 0 and #path > 0 then -- 1333
		local prog = math.max( -- 1335
			0, -- 1335
			math.min( -- 1335
				1, -- 1335
				1 - self.retractAnimT / math.max(0.01, self.retractDuration) -- 1335
			) -- 1335
		) -- 1335
		local revFloat = (1 - prog) * (#path - 1) -- 1336
		local idxA = math.max( -- 1337
			0, -- 1337
			math.min( -- 1337
				#path - 1, -- 1337
				math.floor(revFloat) -- 1337
			) -- 1337
		) -- 1337
		local idxB = math.max( -- 1338
			0, -- 1338
			math.min(#path - 1, idxA + 1) -- 1338
		) -- 1338
		local frac = revFloat - idxA -- 1339
		local pA = self:getNodeUiPos(path[idxA + 1]) -- 1340
		local pB = self:getNodeUiPos(path[idxB + 1]) -- 1341
		fx = pA.x + (pB.x - pA.x) * frac + shakeX + prog * 28 -- 1342
		fy = pA.y + (pB.y - pA.y) * frac - prog * 22 -- 1343
	else -- 1343
		return -- 1345
	end -- 1345
	uiGlow:drawDot( -- 1348
		Vec2(fx, fy), -- 1348
		3.6, -- 1348
		toColor(PALETTE.amberCore, 88 * appear) -- 1348
	) -- 1348
	if uiArt:tryPlacePath( -- 1349
		"assets/art/vfx_craft_art.clip|reload_child_finger", -- 1349
		"rw_child_finger", -- 1349
		fx, -- 1349
		fy, -- 1349
		64, -- 1349
		56, -- 1349
		{ -- 1349
			anchorX = 0.04, -- 1350
			anchorY = 0.96, -- 1351
			preserveAspect = true, -- 1352
			smooth = true, -- 1353
			opacity = 0.96 * appear, -- 1354
			layer = 6 -- 1355
		} -- 1355
	) then -- 1355
		return -- 1357
	end -- 1357
	local a255 = math.floor(240 * appear + 0.5) -- 1361
	local inkCol = toColor(PALETTE.xuanInk, 180 * appear) -- 1362
	uiInkDraw:drawPolygon( -- 1363
		{ -- 1363
			Vec2(fx - 30, fy - 20), -- 1364
			Vec2(fx - 22, fy - 28), -- 1365
			Vec2(fx - 11, fy - 14), -- 1366
			Vec2(fx - 17, fy - 9) -- 1367
		}, -- 1367
		Color(164, 78, 54, a255), -- 1368
		1, -- 1368
		inkCol -- 1368
	) -- 1368
	uiInkDraw:drawSegment( -- 1369
		Vec2(fx - 16, fy - 10), -- 1369
		Vec2(fx - 11, fy - 15), -- 1369
		2, -- 1369
		Color(204, 174, 122, a255) -- 1369
	) -- 1369
	uiInkDraw:drawCircle( -- 1370
		Vec2(fx - 9, fy - 8), -- 1370
		4.8, -- 1370
		Color(238, 212, 182, a255) -- 1370
	) -- 1370
	uiInkDraw:drawSegment( -- 1371
		Vec2(fx - 7, fy - 6), -- 1371
		Vec2(fx, fy), -- 1371
		2.5, -- 1371
		Color(244, 222, 196, a255) -- 1371
	) -- 1371
	uiInkDraw:drawRing( -- 1372
		Vec2(fx, fy), -- 1372
		2, -- 1372
		3, -- 1372
		Color(0, 0, 0, 0), -- 1372
		0.9, -- 1372
		inkCol -- 1372
	) -- 1372
end -- 1310
function ReloadWheelPlugin.prototype.drawArmedEffectBadge(self, uiDraw, uiInkDraw, uiArt, ctx, effect) -- 1376
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1383
	local bx = 46 + safe.left -- 1384
	local by = ctx.uiH - 134 - safe.top -- 1385
	local col = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberCore or PALETTE.cyanCore) -- 1386
	drawSilkVeil( -- 1387
		uiDraw, -- 1387
		uiArt, -- 1387
		"rw_armed_veil", -- 1387
		bx + 54, -- 1387
		by, -- 1387
		142, -- 1387
		30, -- 1387
		PALETTE.inkWash, -- 1387
		0.72, -- 1387
		-1 -- 1387
	) -- 1387
	drawReloadPatternGlyph( -- 1388
		uiInkDraw, -- 1388
		bx + 12, -- 1388
		by, -- 1388
		9, -- 1388
		effect, -- 1388
		col, -- 1388
		0.96, -- 1388
		uiArt, -- 1388
		"rw_armed_glyph", -- 1388
		4 -- 1388
	) -- 1388
	drawBlossomDot( -- 1389
		uiInkDraw, -- 1389
		uiArt, -- 1389
		"rw_armed_dot", -- 1389
		bx + 28, -- 1389
		by, -- 1389
		6, -- 1389
		col, -- 1389
		0.85, -- 1389
		3 -- 1389
	) -- 1389
	ctx.texts:put( -- 1390
		"xs", -- 1390
		____exports.reloadEffectShortLabel(effect), -- 1390
		bx + 38, -- 1390
		by, -- 1390
		toColor(PALETTE.textBright), -- 1390
		0, -- 1390
		0.5, -- 1390
		"Left", -- 1390
		1, -- 1390
		0.94, -- 1390
		0.08 -- 1390
	) -- 1390
end -- 1376
function ____exports.createReloadWheelPlugin(contract) -- 1394
	return __TS__New(____exports.ReloadWheelPlugin, contract) -- 1395
end -- 1394
return ____exports -- 1394
