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
	if a == b then -- 75
		return false -- 77
	end -- 77
	local na = ____exports.RELOAD_GRID[a + 1] -- 79
	local nb = ____exports.RELOAD_GRID[b + 1] -- 80
	if na == nil or nb == nil then -- 80
		return false -- 82
	end -- 82
	return math.abs(na.col - nb.col) <= 1 and math.abs(na.row - nb.row) <= 1 -- 84
end -- 75
--- 完整路径合法性校验：起点 0、每步相邻、不重复、终点 8
function ____exports.validateReloadPath(path) -- 88
	if #path < 2 then -- 88
		return false -- 90
	end -- 90
	if path[1] ~= ____exports.RELOAD_START_NODE or path[#path] ~= ____exports.RELOAD_TARGET_NODE then -- 90
		return false -- 93
	end -- 93
	local seen = {} -- 95
	local i = 0 -- 96
	do -- 96
		i = 0 -- 97
		while i < #path do -- 97
			local n = path[i + 1] -- 98
			if n < 0 or n >= #____exports.RELOAD_GRID or seen[n] == true then -- 98
				return false -- 100
			end -- 100
			seen[n] = true -- 102
			if i > 0 and not ____exports.isAdjacentNode(path[i], n) then -- 102
				return false -- 104
			end -- 104
			i = i + 1 -- 97
		end -- 97
	end -- 97
	return true -- 107
end -- 88
--- 按路径经过纹样推导效果（铃纹 4 优先于灯纹 2，其余合法连接为推退 knockback）
function ____exports.deriveEffectFromGrid(path) -- 111
	if #path < 2 then -- 111
		return "normal" -- 113
	end -- 113
	local hasBell = false -- 115
	local hasLamp = false -- 116
	local i = 0 -- 117
	do -- 117
		i = 0 -- 118
		while i < #path do -- 118
			if path[i + 1] == 4 then -- 118
				hasBell = true -- 120
			elseif path[i + 1] == 2 then -- 120
				hasLamp = true -- 122
			end -- 122
			i = i + 1 -- 118
		end -- 118
	end -- 118
	if hasBell then -- 118
		return "echo" -- 126
	end -- 126
	if hasLamp then -- 126
		return "light" -- 129
	end -- 129
	return "knockback" -- 131
end -- 111
function ____exports.reloadEffectShortLabel(effect) -- 134
	if effect == "knockback" then -- 134
		return "推退" -- 136
	end -- 136
	if effect == "echo" then -- 136
		return "回声诱导" -- 139
	end -- 139
	if effect == "light" then -- 139
		return "照亮遮蔽" -- 142
	end -- 142
	return "待起笔" -- 144
end -- 134
local function resolveRuntimeContract(injected) -- 195
	if injected ~= nil then -- 195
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
	if loaded == nil then -- 200
		return nil -- 202
	end -- 202
	local feHook = loaded["watch.fe"] -- 204
	if feHook ~= nil and type(feHook) == "table" then -- 204
		local c = feHook.contract -- 206
		if c ~= nil and type(c) == "table" then -- 206
			return c -- 208
		end -- 208
	end -- 208
	return nil -- 211
end -- 195
local function dispatchIntentFallback(p, intent) -- 214
	local rec = p -- 215
	local handler = rec.submitFeIntent -- 216
	if type(handler) == "function" then -- 216
		return handler(p, intent) ~= false -- 218
	end -- 218
	local tap = rec.reloadTapNode -- 220
	if type(tap) == "function" and intent.kind == "reloadTapNode" then -- 220
		tap(p, intent.node) -- 222
		return true -- 223
	end -- 223
	return false -- 225
end -- 214
local function readOptionalNum(obj, key) -- 228
	if obj ~= nil and type(obj) == "table" then -- 228
		local v = obj[key] -- 230
		if type(v) == "number" then -- 230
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
	if contract ~= nil then -- 370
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
	if soldierUiX < ctx.uiW * 0.56 then -- 382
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
	if ctx.p:canUseAmmoPack() then -- 395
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
	if ctx.paused then -- 410
		self:resetInputEdges(ctx.input:isTouchMode()) -- 414
		return -- 415
	end -- 415
	local udt = math.max(0, ctx.uiDt) -- 418
	local wdt = math.max(0, ctx.worldDt) -- 419
	self.animTime = self.animTime + udt -- 420
	if self.localInvalidFlash > 0 then -- 420
		self.localInvalidFlash = math.max(0, self.localInvalidFlash - udt) -- 423
	end -- 423
	if rs.invalidFlash > self.localInvalidFlash then -- 423
		self.localInvalidFlash = rs.invalidFlash -- 426
	end -- 426
	self:ingestAppliedEffects(ctx) -- 430
	self:updateAppliedVfx(wdt) -- 431
	if rs.active and not self.wasActive then -- 431
		self:onSessionOpened(ctx) -- 435
	elseif not rs.active and self.wasActive then -- 435
		self:onSessionClosed(ctx) -- 437
	end -- 437
	self.wasActive = rs.active -- 439
	if not rs.active then -- 439
		self.lastKnownNextEffect = rs.nextEffect -- 442
		self.lastClock.active = false -- 443
		if self.retractAnimT > 0 then -- 443
			self.retractAnimT = math.max(0, self.retractAnimT - udt) -- 445
		end -- 445
		self.pendingSimInput = nil -- 447
		return -- 448
	end -- 448
	self.openAnimT = math.min( -- 452
		1, -- 452
		self.openAnimT + udt / math.max(0.01, self.openDuration) -- 452
	) -- 452
	local liveAns = readOptionalNum(p, "reloadAnswerTicks") -- 455
	local liveWorld = readOptionalNum(p, "reloadWorldTicks") -- 456
	if liveAns ~= nil and liveWorld ~= nil and not ctx.view.isRehearsal then -- 456
		self.answerTicksAccum = liveAns -- 458
		self.worldTicksAccum = liveWorld -- 459
	else -- 459
		self.answerTicksAccum = self.answerTicksAccum + udt * 60 -- 461
		self.worldTicksAccum = self.worldTicksAccum + wdt * 60 -- 462
	end -- 462
	self.lastClock = { -- 464
		answerTicks = math.floor(self.answerTicksAccum + 0.5), -- 465
		worldTicks = math.floor(self.worldTicksAccum + 0.5), -- 466
		ratio = self.worldTicksAccum > 0.01 and self.answerTicksAccum / self.worldTicksAccum or 0, -- 467
		active = true -- 468
	} -- 468
	local activePath = #rs.path > 0 and __TS__ArraySlice(rs.path) or ({____exports.RELOAD_START_NODE}) -- 472
	self.lastKnownPath = activePath -- 473
	self.lastKnownNextEffect = rs.nextEffect -- 474
	self:processInputs(ctx, activePath) -- 477
end -- 405
function ReloadWheelPlugin.prototype.onSessionOpened(self, ctx) -- 480
	local rs = ctx.view.reloadSession -- 481
	self.openDuration = rs.firstTime and 0.24 or 0.1 -- 482
	self.openAnimT = 0 -- 483
	self.retractAnimT = 0 -- 484
	self.kbCursor = ____exports.RELOAD_START_NODE -- 485
	self.dragging = false -- 486
	self.pointerActive = false -- 487
	self.lastKnownPath = #rs.path > 0 and __TS__ArraySlice(rs.path) or ({____exports.RELOAD_START_NODE}) -- 488
	self.answerTicksAccum = 0 -- 489
	self.worldTicksAccum = 0 -- 490
	self:resetInputEdges(ctx.input:isTouchMode()) -- 491
	local hasBackendOpen = false -- 493
	local i = 0 -- 494
	do -- 494
		i = 0 -- 495
		while i < #ctx.events.rawEvents do -- 495
			if ctx.events.rawEvents[i + 1].name == "reloadOpen" then -- 495
				hasBackendOpen = true -- 497
				break -- 498
			end -- 498
			i = i + 1 -- 495
		end -- 495
	end -- 495
	if not hasBackendOpen then -- 495
		ctx.audio:playOnce( -- 502
			(("fe02:reload_open:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks), -- 503
			"sfx", -- 504
			"assets/audio/combat/reload_open.ogg", -- 505
			0.8, -- 506
			"reload:open", -- 507
			ctx.p.ticks -- 508
		) -- 508
	end -- 508
end -- 480
function ReloadWheelPlugin.prototype.onSessionClosed(self, ctx) -- 513
	local rs = ctx.view.reloadSession -- 514
	self.dragging = false -- 515
	self.settledPath = __TS__ArraySlice(self.lastKnownPath) -- 516
	if #self.settledPath > 0 and self.settledPath[#self.settledPath] ~= ____exports.RELOAD_TARGET_NODE and rs.nextEffect ~= "normal" then -- 516
		local ____self_settledPath_1 = self.settledPath -- 516
		____self_settledPath_1[#____self_settledPath_1 + 1] = ____exports.RELOAD_TARGET_NODE -- 519
	end -- 519
	self.settledEffect = rs.nextEffect -- 521
	self.settledTimedOut = rs.nextEffect == "normal" -- 522
	self.retractAnimT = self.retractDuration -- 523
	local hasBackendClose = false -- 526
	local i = 0 -- 527
	do -- 527
		i = 0 -- 528
		while i < #ctx.events.rawEvents do -- 528
			local n = ctx.events.rawEvents[i + 1].name -- 529
			if n == "reloadSolved" or n == "reloadTimeout" then -- 529
				hasBackendClose = true -- 531
				break -- 532
			end -- 532
			i = i + 1 -- 528
		end -- 528
	end -- 528
	if self.settledTimedOut then -- 528
		if not hasBackendClose then -- 528
			ctx.audio:playOnce( -- 538
				(("fe02:reload_timeout:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks), -- 539
				"sfx", -- 540
				"assets/audio/combat/reload_timeout.ogg", -- 541
				0.78, -- 542
				"reload:timeout", -- 543
				ctx.p.ticks -- 544
			) -- 544
		end -- 544
	else -- 544
		local effectWav = self.settledEffect == "echo" and "assets/audio/combat/reload_solved_echo.ogg" or (self.settledEffect == "light" and "assets/audio/combat/reload_solved_light.ogg" or "assets/audio/combat/reload_solved_knockback.ogg") -- 548
		ctx.audio:playOnce( -- 553
			(((("fe02:reload_solved_fx:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks)) .. ":") .. self.settledEffect, -- 554
			"sfx", -- 555
			effectWav, -- 556
			0.88, -- 557
			"reload:solved:" .. self.settledEffect, -- 558
			ctx.p.ticks -- 559
		) -- 559
	end -- 559
end -- 513
function ReloadWheelPlugin.prototype.processInputs(self, ctx, activePath) -- 564
	local sim = self.pendingSimInput -- 565
	self.pendingSimInput = nil -- 566
	local touchMode = ctx.input:isTouchMode() -- 568
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 569
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 571
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 574
	local ____temp_11 -- 577
	if (sim and sim.pointerX) ~= nil then -- 577
		____temp_11 = true -- 578
	else -- 578
		local ____useUiPtr_10 -- 579
		if useUiPtr then -- 579
			____useUiPtr_10 = ctx.input.uiInside -- 579
		else -- 579
			____useUiPtr_10 = ctx.input.inside -- 579
		end -- 579
		____temp_11 = ____useUiPtr_10 -- 579
	end -- 579
	local inside = ____temp_11 -- 577
	local ____temp_14 -- 580
	if (sim and sim.leftHeld) ~= nil then -- 580
		____temp_14 = sim.leftHeld -- 581
	else -- 581
		____temp_14 = ctx.input.uiHeld or ctx.input.fire.held -- 582
	end -- 582
	local leftHeld = ____temp_14 -- 580
	local ____temp_17 -- 583
	if (sim and sim.rightHeld) ~= nil then -- 583
		____temp_17 = sim.rightHeld -- 584
	else -- 584
		____temp_17 = ctx.input.uiRightPressed -- 585
	end -- 585
	local rightHeld = ____temp_17 -- 583
	local ____temp_20 -- 587
	if (sim and sim.leftHeld) ~= nil then -- 587
		____temp_20 = leftHeld and not self.prevLeft -- 588
	else -- 588
		____temp_20 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 589
	end -- 589
	local leftPressed = ____temp_20 -- 587
	local ____temp_23 -- 590
	if (sim and sim.leftHeld) ~= nil then -- 590
		____temp_23 = not leftHeld and self.prevLeft -- 591
	else -- 591
		____temp_23 = ctx.input.uiReleased or not leftHeld and self.prevLeft -- 592
	end -- 592
	local leftReleased = ____temp_23 -- 590
	local ____temp_26 -- 593
	if (sim and sim.rightHeld) ~= nil then -- 593
		____temp_26 = rightHeld and not self.prevRight -- 594
	else -- 594
		____temp_26 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 595
	end -- 595
	local rightPressed = ____temp_26 -- 593
	self.prevLeft = leftHeld -- 596
	self.prevRight = rightHeld -- 597
	self.lastUiPtrX = ptrX -- 598
	self.lastUiPtrY = ptrY -- 599
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 601
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 602
	local pointerMoved = (sim and sim.pointerX) ~= nil or inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 603
	if pointerMoved or leftPressed then -- 603
		self.pointerActive = true -- 606
	end -- 606
	local lastNode = activePath[#activePath] -- 609
	local useTouchHit = touchMode or ctx.input.uiHeld or ctx.input.uiPressed -- 610
	local activeHitR = useTouchHit and 30 or self.hitRadius -- 612
	local hitNode = inside and self:hitTestNode(ptrX, ptrY, activeHitR) or -1 -- 613
	local ptrPt = Vec2(ptrX, ptrY) -- 616
	if leftPressed and inside and self.ammoBox.width > 0 and self.ammoBox:containsPoint(ptrPt) then -- 616
		self.dragging = false -- 618
		self.dragAdvanced = false -- 619
		self:submitIntent(ctx.p, {kind = "reloadUseAmmo"}) -- 620
		return -- 621
	end -- 621
	if leftPressed and inside and self.cancelBox.width > 0 and self.cancelBox:containsPoint(ptrPt) then -- 621
		self.dragging = false -- 624
		self.dragAdvanced = false -- 625
		self:submitIntent(ctx.p, {kind = "reloadCancel"}) -- 626
		return -- 627
	end -- 627
	local hitResetBtn = inside and (touchMode or #activePath > 1) and self.resetBox:containsPoint(ptrPt) -- 631
	if (rightPressed or leftPressed and hitResetBtn) and #activePath > 1 then -- 631
		self.dragging = false -- 633
		self.dragAdvanced = false -- 634
		self:triggerInvalidReset(ctx, activePath, false) -- 635
		return -- 636
	end -- 636
	if leftPressed then -- 636
		if hitNode == ____exports.RELOAD_START_NODE or hitNode == lastNode then -- 636
			self.dragging = true -- 642
			self.dragAdvanced = false -- 643
			self.kbCursor = lastNode -- 644
		elseif hitNode >= 0 then -- 644
			if __TS__ArrayIndexOf(activePath, hitNode) < 0 and ____exports.isAdjacentNode(lastNode, hitNode) then -- 644
				self.dragging = true -- 647
				self.dragAdvanced = false -- 648
				self:commitNodeStep(ctx, hitNode, activePath) -- 649
			else -- 649
				self.dragging = false -- 651
				self.dragAdvanced = false -- 652
				self:triggerInvalidReset(ctx, activePath, true) -- 653
			end -- 653
			return -- 655
		end -- 655
	elseif self.dragging and leftHeld then -- 655
		if hitNode >= 0 and hitNode ~= lastNode then -- 655
			local prevNode = #activePath >= 2 and activePath[#activePath - 2 + 1] or -1 -- 659
			if __TS__ArrayIndexOf(activePath, hitNode) < 0 and ____exports.isAdjacentNode(lastNode, hitNode) then -- 659
				self.dragAdvanced = true -- 661
				self:commitNodeStep(ctx, hitNode, activePath) -- 662
			elseif useTouchHit and hitNode == prevNode then -- 662
				return -- 665
			else -- 665
				self.dragging = false -- 668
				self.dragAdvanced = false -- 669
				self:triggerInvalidReset(ctx, activePath, true) -- 670
			end -- 670
			return -- 672
		end -- 672
	elseif leftReleased and self.dragging then -- 672
		local wasDragStroke = self.dragAdvanced -- 675
		self.dragging = false -- 676
		self.dragAdvanced = false -- 677
		if wasDragStroke and lastNode ~= ____exports.RELOAD_TARGET_NODE and #activePath > 1 then -- 677
			self:triggerInvalidReset(ctx, activePath, true) -- 680
			return -- 681
		end -- 681
	end -- 681
	local dCol = 0 -- 686
	local dRow = 0 -- 687
	local confirmPressed = false -- 688
	local resetPressed = false -- 689
	local gpAutoCommit = false -- 690
	if sim ~= nil and (sim.moveCol ~= nil or sim.moveRow ~= nil or sim.confirm ~= nil or sim.reset ~= nil) then -- 690
		dCol = sim.moveCol or 0 -- 693
		dRow = sim.moveRow or 0 -- 694
		confirmPressed = sim.confirm == true -- 695
		resetPressed = sim.reset == true -- 696
	else -- 696
		if ctx.input.reloadReset then -- 696
			resetPressed = true -- 699
		end -- 699
		if ctx.input.reloadConfirm then -- 699
			confirmPressed = true -- 702
		end -- 702
		if ctx.input.reloadStepEdge then -- 702
			dCol = ctx.input.reloadDirCol -- 705
			dRow = ctx.input.reloadDirRow -- 706
			gpAutoCommit = ctx.input.reloadAutoStep -- 707
		end -- 707
	end -- 707
	if resetPressed and #activePath > 1 then -- 707
		self:triggerInvalidReset(ctx, activePath, false) -- 712
		return -- 713
	end -- 713
	if dCol ~= 0 or dRow ~= 0 then -- 713
		self.pointerActive = false -- 717
		local baseIdx = gpAutoCommit and lastNode or self.kbCursor -- 718
		local cur = ____exports.RELOAD_GRID[baseIdx + 1] or ____exports.RELOAD_GRID[1] -- 719
		local nextCol = math.max( -- 720
			0, -- 720
			math.min(2, cur.col + dCol) -- 720
		) -- 720
		local nextRow = math.max( -- 721
			0, -- 721
			math.min(2, cur.row + dRow) -- 721
		) -- 721
		local nextIdx = nextRow * 3 + nextCol -- 722
		self.kbCursor = nextIdx -- 723
		if gpAutoCommit and nextIdx ~= lastNode and __TS__ArrayIndexOf(activePath, nextIdx) < 0 and ____exports.isAdjacentNode(lastNode, nextIdx) then -- 723
			self:commitNodeStep(ctx, nextIdx, activePath) -- 725
			return -- 726
		end -- 726
	end -- 726
	if confirmPressed then -- 726
		self.pointerActive = false -- 731
		if self.kbCursor == lastNode then -- 731
			return -- 733
		end -- 733
		if __TS__ArrayIndexOf(activePath, self.kbCursor) < 0 and ____exports.isAdjacentNode(lastNode, self.kbCursor) then -- 733
			self:commitNodeStep(ctx, self.kbCursor, activePath) -- 736
		else -- 736
			self:triggerInvalidReset(ctx, activePath, true) -- 738
		end -- 738
	end -- 738
end -- 564
function ReloadWheelPlugin.prototype.commitNodeStep(self, ctx, node, activePath) -- 743
	self.kbCursor = node -- 744
	self:submitIntent(ctx.p, {kind = "reloadTapNode", node = node}) -- 745
	self.lastKnownPath = __TS__ArrayConcat(activePath, {node}) -- 746
	if node == ____exports.RELOAD_TARGET_NODE then -- 746
		self.dragging = false -- 748
		return -- 749
	end -- 749
	if ctx.view.isRehearsal then -- 749
		self.nodePulseSeq = self.nodePulseSeq + 1 -- 753
		local stepIdx = math.max( -- 754
			1, -- 754
			math.min(6, #self.lastKnownPath) -- 754
		) -- 754
		local pitched = ("assets/audio/combat/reload_node_" .. tostring(stepIdx)) .. ".ogg" -- 755
		local nodePath = Content:exist(pitched) and pitched or "assets/audio/combat/reload_node.ogg" -- 756
		ctx.audio:playOnce( -- 757
			(((("fe02:reload_node:r" .. tostring(ctx.events.roomSessionId)) .. ":n") .. tostring(self.nodePulseSeq)) .. ":") .. tostring(node), -- 758
			"sfx", -- 759
			nodePath, -- 760
			0.78, -- 761
			"reload:node:" .. tostring(node), -- 762
			ctx.p.ticks -- 763
		) -- 763
	end -- 763
end -- 743
function ReloadWheelPlugin.prototype.triggerInvalidReset(self, ctx, activePath, flashError) -- 768
	if flashError then -- 768
		self.localInvalidFlash = 0.36 -- 770
	end -- 770
	self.kbCursor = ____exports.RELOAD_START_NODE -- 772
	self.lastKnownPath = {____exports.RELOAD_START_NODE} -- 773
	local submittedReset = #activePath > 1 -- 775
	if submittedReset then -- 775
		self:submitIntent(ctx.p, {kind = "reloadTapNode", node = ____exports.RELOAD_START_NODE}) -- 777
	end -- 777
	if flashError and (ctx.view.isRehearsal or not submittedReset) then -- 777
		self.nodePulseSeq = self.nodePulseSeq + 1 -- 781
		ctx.audio:playOnce( -- 782
			(("fe02:reload_invalid:r" .. tostring(ctx.events.roomSessionId)) .. ":e") .. tostring(self.nodePulseSeq), -- 783
			"sfx", -- 784
			"assets/audio/combat/reload_invalid.ogg", -- 785
			0.72, -- 786
			"reload:invalid", -- 787
			ctx.p.ticks -- 788
		) -- 788
	end -- 788
end -- 768
function ReloadWheelPlugin.prototype.hitTestNode(self, uiX, uiY, hitR) -- 793
	if hitR == nil then -- 793
		hitR = self.hitRadius -- 793
	end -- 793
	local r2 = hitR * hitR -- 794
	local bestIdx = -1 -- 795
	local bestD2 = r2 + 1 -- 796
	local i = 0 -- 797
	do -- 797
		i = 0 -- 798
		while i < #____exports.RELOAD_GRID do -- 798
			local pos = self:getNodeUiPos(i) -- 799
			local dx = uiX - pos.x -- 800
			local dy = uiY - pos.y -- 801
			local d2 = dx * dx + dy * dy -- 802
			if d2 <= r2 and d2 < bestD2 then -- 802
				bestD2 = d2 -- 804
				bestIdx = i -- 805
			end -- 805
			i = i + 1 -- 798
		end -- 798
	end -- 798
	return bestIdx -- 808
end -- 793
function ReloadWheelPlugin.prototype.ingestAppliedEffects(self, ctx) -- 811
	local p = ctx.p -- 812
	local triggered = false -- 813
	local i = 0 -- 814
	do -- 814
		i = 0 -- 815
		while i < #ctx.events.rawEvents do -- 815
			local e = ctx.events.rawEvents[i + 1] -- 816
			if e.name == "reloadApplied" then -- 816
				local rawEff = e.data.effect -- 818
				local eff = rawEff == "echo" and "echo" or (rawEff == "light" and "light" or "knockback") -- 819
				local ex = type(e.data.enemyX) == "number" and e.data.enemyX or p.player.x + p.player.facing * 200 -- 822
				self:spawnAppliedVfx(eff, p, ex) -- 823
				triggered = true -- 824
			end -- 824
			i = i + 1 -- 815
		end -- 815
	end -- 815
	if not triggered and ctx.events.shotFired and self.lastKnownNextEffect ~= "normal" and ctx.view.reloadSession.nextEffect == "normal" then -- 815
		local tx = ctx.events.shotTrace ~= nil and ctx.events.shotTrace.x1 or p.player.x + p.player.facing * 220 -- 829
		self:spawnAppliedVfx(self.lastKnownNextEffect, p, tx) -- 830
	end -- 830
end -- 811
function ReloadWheelPlugin.prototype.spawnAppliedVfx(self, effect, p, targetX) -- 834
	local originX = p.player.x + p.player.facing * 18 -- 835
	local originY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.62 -- 836
	local targetY = p.player.y + p.player.depth * DEPTH_Y_SCALE + 46 -- 837
	local maxLife = effect == "light" and 0.42 or (effect == "echo" and 0.56 or 0.34) -- 838
	local ____self_appliedVfx_29 = self.appliedVfx -- 838
	____self_appliedVfx_29[#____self_appliedVfx_29 + 1] = { -- 839
		effect = effect, -- 840
		originX = originX, -- 841
		originY = originY, -- 842
		targetX = targetX, -- 843
		targetY = targetY, -- 844
		facing = p.player.facing >= 0 and 1 or -1, -- 845
		life = maxLife, -- 846
		maxLife = maxLife -- 847
	} -- 847
end -- 834
function ReloadWheelPlugin.prototype.updateAppliedVfx(self, wdt) -- 851
	if wdt <= 0 or #self.appliedVfx == 0 then -- 851
		return -- 853
	end -- 853
	local w = 0 -- 855
	local i = 0 -- 856
	do -- 856
		i = 0 -- 857
		while i < #self.appliedVfx do -- 857
			local fx = self.appliedVfx[i + 1] -- 858
			fx.life = fx.life - wdt -- 859
			if fx.life > 0 then -- 859
				self.appliedVfx[w + 1] = fx -- 861
				w = w + 1 -- 862
			end -- 862
			i = i + 1 -- 857
		end -- 857
	end -- 857
	__TS__ArraySetLength(self.appliedVfx, w) -- 857
end -- 851
function ReloadWheelPlugin.prototype.drawWorldOverlay(self, fgDraw, fgGlow, ctx) -- 869
	if #self.appliedVfx == 0 then -- 869
		return -- 875
	end -- 875
	local cam = ctx.cam -- 877
	local i = 0 -- 878
	do -- 878
		i = 0 -- 879
		while i < #self.appliedVfx do -- 879
			local fx = self.appliedVfx[i + 1] -- 880
			local k = math.max( -- 881
				0, -- 881
				math.min(1, fx.life / fx.maxLife) -- 881
			) -- 881
			local prog = 1 - k -- 882
			local op = cam:worldToScreen(fx.originX, fx.originY, ctx.p.player.depth) -- 883
			local tp = cam:worldToScreen(fx.targetX, fx.targetY, ctx.p.player.depth) -- 884
			local ox = op.x -- 885
			local oy = op.y -- 886
			local tx = tp.x -- 887
			local ty = tp.y -- 888
			if fx.effect == "knockback" then -- 888
				local r = cam:len(12 + prog * 34) -- 891
				local startA = fx.facing >= 0 and -48 or 132 -- 892
				local endA = fx.facing >= 0 and 48 or 228 -- 893
				fgGlow:drawArc( -- 894
					Vec2(tx, ty), -- 894
					r, -- 894
					startA, -- 894
					endA, -- 894
					2.4 * k, -- 894
					toColor(PALETTE.moonPale, 210 * k) -- 894
				) -- 894
				fgDraw:drawArc( -- 895
					Vec2( -- 895
						tx - fx.facing * cam:len(6), -- 895
						ty -- 895
					), -- 895
					r * 0.72, -- 895
					startA, -- 895
					endA, -- 895
					1.5 * k, -- 895
					toColor(PALETTE.silkLine, 165 * k) -- 895
				) -- 895
			elseif fx.effect == "echo" then -- 895
				local r1 = cam:len(10 + prog * 64) -- 897
				local r2 = cam:len(6 + prog * 40) -- 898
				fgGlow:drawRing( -- 899
					Vec2(tx, ty), -- 899
					math.max(1, r1 - 1.6), -- 899
					r1, -- 899
					Color(0, 0, 0, 0), -- 899
					1.3, -- 899
					toColor(PALETTE.amber, 210 * k) -- 899
				) -- 899
				fgGlow:drawRing( -- 900
					Vec2(tx, ty), -- 900
					math.max(1, r2 - 1.2), -- 900
					r2, -- 900
					Color(0, 0, 0, 0), -- 900
					1, -- 900
					toColor(PALETTE.amberCore, 175 * k) -- 900
				) -- 900
			elseif fx.effect == "light" then -- 900
				fgGlow:drawSegment( -- 902
					Vec2(ox, oy), -- 902
					Vec2(tx, ty), -- 902
					5 * k, -- 902
					toColor(PALETTE.amber, 68 * k) -- 902
				) -- 902
				fgGlow:drawSegment( -- 903
					Vec2(ox, oy), -- 903
					Vec2(tx, ty), -- 903
					1.8 * k, -- 903
					toColor(PALETTE.amberCore, 185 * k) -- 903
				) -- 903
				fillRadialGlow( -- 904
					fgGlow, -- 904
					tx, -- 904
					ty, -- 904
					cam:len(42 * (0.6 + prog * 0.4)), -- 904
					cam:len(34), -- 904
					toColor(PALETTE.amberCore, 118 * k), -- 904
					Color(244, 234, 214, 0), -- 904
					16 -- 904
				) -- 904
			end -- 904
			i = i + 1 -- 879
		end -- 879
	end -- 879
end -- 869
function ReloadWheelPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 910
	local rs = ctx.view.reloadSession -- 917
	local active = rs.active -- 918
	local retracting = not active and self.retractAnimT > 0.01 -- 919
	if not active and not retracting then -- 919
		if rs.nextEffect ~= "normal" and not ctx.view.craftBench.active then -- 919
			self:drawArmedEffectBadge( -- 923
				uiDraw, -- 923
				uiInkDraw, -- 923
				uiArt, -- 923
				ctx, -- 923
				rs.nextEffect -- 923
			) -- 923
		end -- 923
		return false -- 925
	end -- 925
	local cx = self.panelCx -- 928
	local cy = self.panelCy -- 929
	local pw = self.panelW -- 930
	local ph = self.panelH -- 931
	local x0 = cx - pw * 0.5 -- 932
	local y0 = cy - ph * 0.5 -- 933
	local appear = active and math.min(1, self.openAnimT) or math.max( -- 935
		0, -- 937
		self.retractAnimT / math.max(0.01, self.retractDuration) -- 937
	) -- 937
	local shakeX = self.localInvalidFlash > 0 and math.sin(self.animTime * 62) * 5.5 * (self.localInvalidFlash / 0.36) or 0 -- 938
	local px = cx + shakeX -- 941
	if active then -- 941
		uiDraw:drawRect( -- 945
			Rect(0, 0, ctx.uiW, ctx.uiH), -- 945
			Color( -- 945
				10, -- 945
				13, -- 945
				20, -- 945
				math.floor(54 * appear + 0.5) -- 945
			) -- 945
		) -- 945
	end -- 945
	drawSilkVeil( -- 949
		uiDraw, -- 949
		uiArt, -- 949
		"rw_outer_veil", -- 949
		px, -- 949
		cy, -- 949
		pw + 34, -- 949
		ph + 28, -- 949
		PALETTE.inkWash, -- 949
		0.72 * appear, -- 949
		-2 -- 949
	) -- 949
	if not uiArt:tryPlace( -- 949
		"ink_song_paper", -- 950
		"rw_paper", -- 950
		px, -- 950
		cy, -- 950
		pw, -- 950
		ph, -- 950
		{opacity = 0.94 * appear, layer = 1} -- 950
	) then -- 950
		uiDraw:drawRoundedRect( -- 951
			Rect(x0 + shakeX, y0, pw, ph), -- 952
			6, -- 953
			toColor(PALETTE.xuanPaper, 240 * appear), -- 954
			1.2, -- 955
			toColor(PALETTE.xuanInkSub, 180 * appear) -- 956
		) -- 956
	end -- 956
	local frameCol = self.localInvalidFlash > 0.05 and PALETTE.rouge or PALETTE.xuanInkSub -- 959
	drawFiligreeCorners( -- 960
		uiInkDraw, -- 960
		uiArt, -- 960
		"rw_frame", -- 960
		x0 + shakeX + 8, -- 960
		y0 + 8, -- 960
		pw - 16, -- 960
		ph - 16, -- 960
		frameCol, -- 960
		0.72 * appear, -- 960
		22, -- 960
		true, -- 960
		2 -- 960
	) -- 960
	local activePath = active and (#rs.path > 0 and rs.path or ({____exports.RELOAD_START_NODE})) or self.settledPath -- 963
	local previewEffect = active and (#rs.path >= 2 and ____exports.deriveEffectFromGrid(activePath) or rs.previewEffect) or self.settledEffect -- 966
	local effAccent = self:effectInkColor(previewEffect) -- 969
	local headY = y0 + ph - 32 -- 971
	drawReloadPatternGlyph( -- 972
		uiInkDraw, -- 972
		px - 52, -- 972
		headY, -- 972
		11, -- 972
		previewEffect, -- 972
		effAccent, -- 972
		appear -- 972
	) -- 972
	local titleText = active and ____exports.reloadEffectShortLabel(previewEffect) or (self.settledTimedOut and "普通装填" or ____exports.reloadEffectShortLabel(self.settledEffect)) -- 973
	ctx.texts:put( -- 976
		"sm", -- 977
		titleText, -- 978
		px - 32, -- 979
		headY, -- 980
		toColor(self.localInvalidFlash > 0.05 and PALETTE.rouge or PALETTE.xuanInk), -- 981
		0, -- 982
		0.5, -- 983
		"Left", -- 984
		1.6, -- 985
		0.96 * appear, -- 986
		0 -- 987
	) -- 987
	if active and (ctx.input:isTouchMode() or #activePath > 1) then -- 987
		local canReset = #activePath > 1 -- 990
		local rb = Rect(self.resetBox.x + shakeX, self.resetBox.y, self.resetBox.width, self.resetBox.height) -- 991
		uiInkDraw:drawRect( -- 992
			rb, -- 993
			Color( -- 994
				32, -- 994
				30, -- 994
				32, -- 994
				math.floor((canReset and 32 or 12) * appear + 0.5) -- 994
			), -- 994
			0.85, -- 995
			toColor(canReset and PALETTE.rouge or PALETTE.xuanInkSub, (canReset and 185 or 95) * appear) -- 996
		) -- 996
		ctx.texts:put( -- 998
			"xs", -- 999
			"重画", -- 1000
			rb.x + rb.width * 0.5, -- 1001
			rb.y + rb.height * 0.5, -- 1002
			toColor(canReset and PALETTE.rouge or PALETTE.xuanInkSub), -- 1003
			0.5, -- 1004
			0.5, -- 1005
			"Center", -- 1006
			1, -- 1007
			(canReset and 0.94 or 0.52) * appear, -- 1008
			0 -- 1009
		) -- 1009
	end -- 1009
	drawHairline( -- 1012
		uiInkDraw, -- 1012
		uiArt, -- 1012
		"rw_head_line", -- 1012
		px, -- 1012
		headY - 18, -- 1012
		pw - 42, -- 1012
		PALETTE.xuanInkSub, -- 1012
		0.45 * appear, -- 1012
		false, -- 1012
		2 -- 1012
	) -- 1012
	local idx = 0 -- 1015
	do -- 1015
		idx = 0 -- 1016
		while idx < 3 do -- 1016
			local hA = self:getNodeUiPos(idx * 3) -- 1017
			local hB = self:getNodeUiPos(idx * 3 + 2) -- 1018
			uiInkDraw:drawSegment( -- 1019
				Vec2(hA.x + shakeX, hA.y), -- 1019
				Vec2(hB.x + shakeX, hB.y), -- 1019
				0.75, -- 1019
				toColor(PALETTE.xuanInkSub, 78 * appear) -- 1019
			) -- 1019
			local vA = self:getNodeUiPos(idx) -- 1020
			local vB = self:getNodeUiPos(6 + idx) -- 1021
			uiInkDraw:drawSegment( -- 1022
				Vec2(vA.x + shakeX, vA.y), -- 1022
				Vec2(vB.x + shakeX, vB.y), -- 1022
				0.75, -- 1022
				toColor(PALETTE.xuanInkSub, 78 * appear) -- 1022
			) -- 1022
			idx = idx + 1 -- 1016
		end -- 1016
	end -- 1016
	if #activePath >= 2 then -- 1016
		self:drawPathStrokes( -- 1027
			uiInkDraw, -- 1027
			uiGlow, -- 1027
			activePath, -- 1027
			previewEffect, -- 1027
			effAccent, -- 1027
			shakeX, -- 1027
			appear -- 1027
		) -- 1027
	end -- 1027
	if active and self.dragging and #activePath >= 1 then -- 1027
		local tail = self:getNodeUiPos(activePath[#activePath]) -- 1032
		local mx = ctx.input.uiHeld and ctx.input.uiX / ctx.uiScale or self.lastUiPtrX -- 1033
		local my = ctx.input.uiHeld and ctx.input.uiY / ctx.uiScale or self.lastUiPtrY -- 1034
		uiInkDraw:drawSegment( -- 1035
			Vec2(tail.x + shakeX, tail.y), -- 1035
			Vec2(mx, my), -- 1035
			1.4, -- 1035
			toColor(effAccent, 150 * appear) -- 1035
		) -- 1035
		uiInkDraw:drawDot( -- 1036
			Vec2(mx, my), -- 1036
			3, -- 1036
			toColor(effAccent, 210 * appear) -- 1036
		) -- 1036
	end -- 1036
	local lastNode = #activePath > 0 and activePath[#activePath] or ____exports.RELOAD_START_NODE -- 1040
	do -- 1040
		idx = 0 -- 1041
		while idx < #____exports.RELOAD_GRID do -- 1041
			local spec = ____exports.RELOAD_GRID[idx + 1] -- 1042
			local pos = self:getNodeUiPos(idx) -- 1043
			local nx = pos.x + shakeX -- 1044
			local ny = pos.y -- 1045
			local inPath = __TS__ArrayIndexOf(activePath, idx) >= 0 -- 1046
			local isValidNext = active and not inPath and ____exports.isAdjacentNode(lastNode, idx) -- 1047
			local isKbFocus = active and not self.pointerActive and self.kbCursor == idx -- 1048
			self:drawGridNode( -- 1049
				uiInkDraw, -- 1049
				uiArt, -- 1049
				uiGlow, -- 1049
				spec, -- 1049
				nx, -- 1049
				ny, -- 1049
				inPath, -- 1049
				isValidNext, -- 1049
				isKbFocus, -- 1049
				effAccent, -- 1049
				appear -- 1049
			) -- 1049
			idx = idx + 1 -- 1041
		end -- 1041
	end -- 1041
	self:drawChildFinger( -- 1053
		uiInkDraw, -- 1053
		uiArt, -- 1053
		uiGlow, -- 1053
		active, -- 1053
		activePath, -- 1053
		shakeX, -- 1053
		appear -- 1053
	) -- 1053
	local barW = pw - 52 -- 1056
	local barX = px - barW * 0.5 -- 1057
	local barY = y0 + 28 -- 1058
	local remainFrac = active and math.max( -- 1059
		0, -- 1060
		math.min( -- 1060
			1, -- 1060
			1 - rs.elapsed / math.max(0.01, rs.duration) -- 1060
		) -- 1060
	) or (self.settledTimedOut and 0 or 1) -- 1060
	local urgent = active and remainFrac < 0.25 -- 1062
	local barCol = urgent and PALETTE.rouge or PALETTE.xuanInk -- 1063
	uiInkDraw:drawSegment( -- 1064
		Vec2(barX, barY), -- 1064
		Vec2(barX + barW, barY), -- 1064
		1.4, -- 1064
		toColor(PALETTE.xuanInkSub, 85 * appear) -- 1064
	) -- 1064
	if remainFrac > 0.005 then -- 1064
		uiInkDraw:drawSegment( -- 1066
			Vec2(barX, barY), -- 1066
			Vec2(barX + barW * remainFrac, barY), -- 1066
			3, -- 1066
			toColor(barCol, 225 * appear) -- 1066
		) -- 1066
	end -- 1066
	local tTick = 1 -- 1069
	do -- 1069
		tTick = 1 -- 1070
		while tTick <= 3 do -- 1070
			local tx = barX + barW * (tTick / 4) -- 1071
			uiInkDraw:drawSegment( -- 1072
				Vec2(tx, barY - 3.5), -- 1072
				Vec2(tx, barY + 3.5), -- 1072
				0.9, -- 1072
				toColor(PALETTE.xuanInkSub, 125 * appear) -- 1072
			) -- 1072
			tTick = tTick + 1 -- 1070
		end -- 1070
	end -- 1070
	if active and ctx.view.assistHintsEnabled then -- 1070
		local mode = ctx.input.inputMode -- 1077
		local hint = mode == "gamepad" and ("左摇杆八向直连至右上 · " .. getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout)) .. " 重画" or (mode == "touch" and "单指一笔滑连至右上 · 点重画清空" or "拖线或方向+回车连至右上") -- 1078
		ctx.texts:put( -- 1083
			"xs", -- 1084
			hint, -- 1085
			px, -- 1086
			y0 + 13, -- 1087
			toColor(PALETTE.xuanInkSub), -- 1088
			0.5, -- 1089
			0.5, -- 1090
			"Center", -- 1091
			0.6, -- 1092
			0.82 * appear, -- 1093
			0 -- 1094
		) -- 1094
	end -- 1094
	if active and self.cancelBox.width > 0 then -- 1094
		local cb = Rect(self.cancelBox.x + shakeX, self.cancelBox.y, self.cancelBox.width, self.cancelBox.height) -- 1100
		uiDraw:drawRoundedRect( -- 1101
			cb, -- 1102
			6, -- 1103
			toColor(PALETTE.inkWash, 212 * appear), -- 1104
			1, -- 1105
			toColor(PALETTE.silkDim, 185 * appear) -- 1106
		) -- 1106
		ctx.texts:put( -- 1108
			"xs", -- 1109
			"收起盘面", -- 1110
			cb.x + cb.width * 0.5, -- 1111
			cb.y + cb.height * 0.5, -- 1112
			toColor(PALETTE.textMid), -- 1113
			0.5, -- 1114
			0.5, -- 1115
			"Center", -- 1116
			1, -- 1117
			0.94 * appear, -- 1118
			0.06 -- 1119
		) -- 1119
		if self.ammoBox.width > 0 and ctx.p:canUseAmmoPack() then -- 1119
			local ab = Rect(self.ammoBox.x + shakeX, self.ammoBox.y, self.ammoBox.width, self.ammoBox.height) -- 1122
			uiDraw:drawRoundedRect( -- 1123
				ab, -- 1124
				6, -- 1125
				toColor(PALETTE.rougeSoft, 224 * appear), -- 1126
				1.2, -- 1127
				toColor(PALETTE.amberCore, 235 * appear) -- 1128
			) -- 1128
			ctx.texts:put( -- 1130
				"xs", -- 1131
				"备用弹包 ×" .. tostring(ctx.p.run.inventory.ammo), -- 1132
				ab.x + ab.width * 0.5, -- 1133
				ab.y + ab.height * 0.5, -- 1134
				toColor(PALETTE.amberCore), -- 1135
				0.5, -- 1136
				0.5, -- 1137
				"Center", -- 1138
				1, -- 1139
				0.98 * appear, -- 1140
				0.06 -- 1141
			) -- 1141
		end -- 1141
	end -- 1141
	return active -- 1146
end -- 910
function ReloadWheelPlugin.prototype.effectInkColor(self, effect) -- 1149
	if effect == "echo" then -- 1149
		return PALETTE.rouge -- 1151
	end -- 1151
	if effect == "light" then -- 1151
		return PALETTE.amberDim -- 1154
	end -- 1154
	if effect == "knockback" then -- 1154
		return PALETTE.xuanInk -- 1157
	end -- 1157
	return PALETTE.xuanInkSub -- 1159
end -- 1149
function ReloadWheelPlugin.prototype.drawPathStrokes(self, uiInkDraw, uiGlow, path, effect, col, shakeX, appear) -- 1162
	local i = 0 -- 1171
	do -- 1171
		i = 0 -- 1172
		while i < #path - 1 do -- 1172
			local p0 = self:getNodeUiPos(path[i + 1]) -- 1173
			local p1 = self:getNodeUiPos(path[i + 1 + 1]) -- 1174
			local ax = p0.x + shakeX -- 1175
			local ay = p0.y -- 1176
			local bx = p1.x + shakeX -- 1177
			local by = p1.y -- 1178
			if effect == "echo" then -- 1178
				local dx = bx - ax -- 1182
				local dy = by - ay -- 1183
				local len = math.max( -- 1184
					1, -- 1184
					math.sqrt(dx * dx + dy * dy) -- 1184
				) -- 1184
				local nx = -dy / len * 2.2 -- 1185
				local ny = dx / len * 2.2 -- 1186
				uiInkDraw:drawSegment( -- 1187
					Vec2(ax + nx, ay + ny), -- 1187
					Vec2(bx + nx, by + ny), -- 1187
					1.35, -- 1187
					toColor(col, 220 * appear) -- 1187
				) -- 1187
				uiInkDraw:drawSegment( -- 1188
					Vec2(ax - nx, ay - ny), -- 1188
					Vec2(bx - nx, by - ny), -- 1188
					1.35, -- 1188
					toColor(col, 220 * appear) -- 1188
				) -- 1188
			elseif effect == "light" then -- 1188
				uiInkDraw:drawSegment( -- 1191
					Vec2(ax, ay), -- 1191
					Vec2(bx, by), -- 1191
					3.1, -- 1191
					toColor(PALETTE.xuanInk, 195 * appear) -- 1191
				) -- 1191
				uiInkDraw:drawSegment( -- 1192
					Vec2(ax, ay), -- 1192
					Vec2(bx, by), -- 1192
					1.3, -- 1192
					toColor(PALETTE.amberCore, 235 * appear) -- 1192
				) -- 1192
				uiGlow:drawSegment( -- 1193
					Vec2(ax, ay), -- 1193
					Vec2(bx, by), -- 1193
					3.2, -- 1193
					toColor(PALETTE.amber, 55 * appear) -- 1193
				) -- 1193
			else -- 1193
				uiInkDraw:drawSegment( -- 1196
					Vec2(ax, ay), -- 1196
					Vec2(bx, by), -- 1196
					2.8, -- 1196
					toColor(col, 230 * appear) -- 1196
				) -- 1196
			end -- 1196
			i = i + 1 -- 1172
		end -- 1172
	end -- 1172
end -- 1162
function ReloadWheelPlugin.prototype.drawGridNode(self, uiInkDraw, uiArt, uiGlow, spec, nx, ny, inPath, isValidNext, isKbFocus, effAccent, appear) -- 1201
	local baseR = spec.kind == "plain" and 11 or 15 -- 1214
	local strokeCol = inPath and effAccent or (isValidNext and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 1215
	local strokeAlpha = inPath and 245 or (isValidNext and 185 or 115) -- 1216
	if isKbFocus then -- 1216
		local focusCol = (isValidNext or inPath) and PALETTE.rouge or PALETTE.xuanInkSub -- 1220
		uiInkDraw:drawRing( -- 1221
			Vec2(nx, ny), -- 1221
			baseR + 4.5, -- 1221
			baseR + 6.2, -- 1221
			Color(0, 0, 0, 0), -- 1221
			1.1, -- 1221
			toColor(focusCol, 215 * appear) -- 1221
		) -- 1221
	end -- 1221
	if spec.kind == "bell" then -- 1221
		if inPath then -- 1221
			uiInkDraw:drawCircle( -- 1227
				Vec2(nx, ny), -- 1227
				baseR + 1, -- 1227
				toColor(PALETTE.rouge, 36 * appear) -- 1227
			) -- 1227
			uiGlow:drawRing( -- 1228
				Vec2(nx, ny), -- 1228
				baseR + 2, -- 1228
				baseR + 5, -- 1228
				Color(0, 0, 0, 0), -- 1228
				1.2, -- 1228
				toColor(PALETTE.rouge, 110 * appear) -- 1228
			) -- 1228
		end -- 1228
		uiInkDraw:drawRing( -- 1230
			Vec2(nx, ny), -- 1230
			baseR - 1.2, -- 1230
			baseR, -- 1230
			Color(0, 0, 0, 0), -- 1230
			1.1, -- 1230
			toColor(strokeCol, strokeAlpha * appear) -- 1230
		) -- 1230
		drawReloadPatternGlyph( -- 1231
			uiInkDraw, -- 1231
			nx, -- 1231
			ny, -- 1231
			9.5, -- 1231
			"echo", -- 1231
			inPath and PALETTE.rouge or strokeCol, -- 1231
			appear, -- 1231
			uiArt, -- 1231
			"rw_glyph_bell", -- 1231
			4 -- 1231
		) -- 1231
		return -- 1232
	end -- 1232
	if spec.kind == "lamp" then -- 1232
		if inPath then -- 1232
			uiInkDraw:drawCircle( -- 1238
				Vec2(nx, ny), -- 1238
				baseR + 1, -- 1238
				toColor(PALETTE.amber, 56 * appear) -- 1238
			) -- 1238
			fillRadialGlow( -- 1239
				uiGlow, -- 1239
				nx, -- 1239
				ny, -- 1239
				22, -- 1239
				22, -- 1239
				toColor(PALETTE.amberCore, 72 * appear), -- 1239
				Color(244, 234, 214, 0), -- 1239
				12 -- 1239
			) -- 1239
		end -- 1239
		uiInkDraw:drawRing( -- 1241
			Vec2(nx, ny), -- 1241
			baseR - 1.2, -- 1241
			baseR, -- 1241
			Color(0, 0, 0, 0), -- 1241
			1.1, -- 1241
			toColor(strokeCol, strokeAlpha * appear) -- 1241
		) -- 1241
		drawReloadPatternGlyph( -- 1242
			uiInkDraw, -- 1242
			nx, -- 1242
			ny, -- 1242
			9.5, -- 1242
			"light", -- 1242
			inPath and PALETTE.xuanInk or strokeCol, -- 1242
			appear, -- 1242
			uiArt, -- 1242
			"rw_glyph_lamp", -- 1242
			4 -- 1242
		) -- 1242
		return -- 1243
	end -- 1243
	if spec.kind == "target" then -- 1243
		drawDiamond( -- 1248
			uiInkDraw, -- 1249
			nx, -- 1250
			ny, -- 1251
			baseR, -- 1252
			baseR, -- 1253
			inPath and toColor(PALETTE.xuanInk, 220 * appear) or Color(0, 0, 0, 0), -- 1254
			1.4, -- 1255
			toColor(inPath and PALETTE.rouge or PALETTE.xuanInk, 230 * appear) -- 1256
		) -- 1256
		drawDiamond( -- 1258
			uiInkDraw, -- 1259
			nx, -- 1260
			ny, -- 1261
			baseR * 0.56, -- 1262
			baseR * 0.56, -- 1263
			toColor(inPath and PALETTE.amberCore or PALETTE.xuanInk, 210 * appear) -- 1264
		) -- 1264
		return -- 1266
	end -- 1266
	if spec.kind == "start" then -- 1266
		uiInkDraw:drawRing( -- 1271
			Vec2(nx, ny), -- 1271
			baseR - 2.2, -- 1271
			baseR, -- 1271
			Color(0, 0, 0, 0), -- 1271
			1.2, -- 1271
			toColor(PALETTE.rouge, 220 * appear) -- 1271
		) -- 1271
		uiInkDraw:drawCircle( -- 1272
			Vec2(nx, ny), -- 1272
			4.8, -- 1272
			toColor(PALETTE.xuanInk, 235 * appear) -- 1272
		) -- 1272
		return -- 1273
	end -- 1273
	if inPath then -- 1273
		uiInkDraw:drawCircle( -- 1278
			Vec2(nx, ny), -- 1278
			6.2, -- 1278
			toColor(effAccent, 235 * appear) -- 1278
		) -- 1278
		uiInkDraw:drawRing( -- 1279
			Vec2(nx, ny), -- 1279
			9.5, -- 1279
			10.8, -- 1279
			Color(0, 0, 0, 0), -- 1279
			1, -- 1279
			toColor(effAccent, 165 * appear) -- 1279
		) -- 1279
	else -- 1279
		uiInkDraw:drawRing( -- 1281
			Vec2(nx, ny), -- 1281
			5.6, -- 1281
			7, -- 1281
			Color(0, 0, 0, 0), -- 1281
			1, -- 1281
			toColor(strokeCol, strokeAlpha * appear) -- 1281
		) -- 1281
	end -- 1281
end -- 1201
function ReloadWheelPlugin.prototype.drawChildFinger(self, uiInkDraw, uiArt, uiGlow, active, path, shakeX, appear) -- 1286
	local fx = 0 -- 1295
	local fy = 0 -- 1296
	if active then -- 1296
		local tipNode = #path > 0 and path[#path] or ____exports.RELOAD_START_NODE -- 1299
		local pos = self:getNodeUiPos(tipNode) -- 1300
		local tapPulse = #path <= 1 and math.sin(self.animTime * 4.8) * 3.5 or 0 -- 1301
		fx = pos.x + shakeX + 4 + tapPulse * 0.35 -- 1302
		fy = pos.y - 4 - tapPulse -- 1303
		if #path <= 1 then -- 1303
			local ringR = 17 + math.sin(self.animTime * 4.2) * 2.5 -- 1306
			uiInkDraw:drawRing( -- 1307
				Vec2(pos.x + shakeX, pos.y), -- 1307
				ringR - 1, -- 1307
				ringR, -- 1307
				Color(0, 0, 0, 0), -- 1307
				1, -- 1307
				toColor(PALETTE.rouge, 130 * appear) -- 1307
			) -- 1307
		end -- 1307
	elseif self.retractAnimT > 0 and #path > 0 then -- 1307
		local prog = math.max( -- 1311
			0, -- 1311
			math.min( -- 1311
				1, -- 1311
				1 - self.retractAnimT / math.max(0.01, self.retractDuration) -- 1311
			) -- 1311
		) -- 1311
		local revFloat = (1 - prog) * (#path - 1) -- 1312
		local idxA = math.max( -- 1313
			0, -- 1313
			math.min( -- 1313
				#path - 1, -- 1313
				math.floor(revFloat) -- 1313
			) -- 1313
		) -- 1313
		local idxB = math.max( -- 1314
			0, -- 1314
			math.min(#path - 1, idxA + 1) -- 1314
		) -- 1314
		local frac = revFloat - idxA -- 1315
		local pA = self:getNodeUiPos(path[idxA + 1]) -- 1316
		local pB = self:getNodeUiPos(path[idxB + 1]) -- 1317
		fx = pA.x + (pB.x - pA.x) * frac + shakeX + prog * 28 -- 1318
		fy = pA.y + (pB.y - pA.y) * frac - prog * 22 -- 1319
	else -- 1319
		return -- 1321
	end -- 1321
	uiGlow:drawDot( -- 1324
		Vec2(fx, fy), -- 1324
		3.6, -- 1324
		toColor(PALETTE.amberCore, 88 * appear) -- 1324
	) -- 1324
	local ____ = uiArt -- 1324
	local a255 = math.floor(240 * appear + 0.5) -- 1326
	local inkCol = toColor(PALETTE.xuanInk, 180 * appear) -- 1327
	uiInkDraw:drawPolygon( -- 1328
		{ -- 1328
			Vec2(fx - 30, fy - 20), -- 1329
			Vec2(fx - 22, fy - 28), -- 1330
			Vec2(fx - 11, fy - 14), -- 1331
			Vec2(fx - 17, fy - 9) -- 1332
		}, -- 1332
		Color(164, 78, 54, a255), -- 1333
		1, -- 1333
		inkCol -- 1333
	) -- 1333
	uiInkDraw:drawSegment( -- 1334
		Vec2(fx - 16, fy - 10), -- 1334
		Vec2(fx - 11, fy - 15), -- 1334
		2, -- 1334
		Color(204, 174, 122, a255) -- 1334
	) -- 1334
	uiInkDraw:drawCircle( -- 1335
		Vec2(fx - 9, fy - 8), -- 1335
		4.8, -- 1335
		Color(238, 212, 182, a255) -- 1335
	) -- 1335
	uiInkDraw:drawSegment( -- 1336
		Vec2(fx - 7, fy - 6), -- 1336
		Vec2(fx, fy), -- 1336
		2.5, -- 1336
		Color(244, 222, 196, a255) -- 1336
	) -- 1336
	uiInkDraw:drawRing( -- 1337
		Vec2(fx, fy), -- 1337
		2, -- 1337
		3, -- 1337
		Color(0, 0, 0, 0), -- 1337
		0.9, -- 1337
		inkCol -- 1337
	) -- 1337
end -- 1286
function ReloadWheelPlugin.prototype.drawArmedEffectBadge(self, uiDraw, uiInkDraw, uiArt, ctx, effect) -- 1341
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1348
	local bx = 46 + safe.left -- 1349
	local by = ctx.uiH - 134 - safe.top -- 1350
	local col = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberCore or PALETTE.cyanCore) -- 1351
	drawSilkVeil( -- 1352
		uiDraw, -- 1352
		uiArt, -- 1352
		"rw_armed_veil", -- 1352
		bx + 54, -- 1352
		by, -- 1352
		142, -- 1352
		30, -- 1352
		PALETTE.inkWash, -- 1352
		0.72, -- 1352
		-1 -- 1352
	) -- 1352
	drawReloadPatternGlyph( -- 1353
		uiInkDraw, -- 1353
		bx + 12, -- 1353
		by, -- 1353
		9, -- 1353
		effect, -- 1353
		col, -- 1353
		0.96, -- 1353
		uiArt, -- 1353
		"rw_armed_glyph", -- 1353
		4 -- 1353
	) -- 1353
	drawBlossomDot( -- 1354
		uiInkDraw, -- 1354
		uiArt, -- 1354
		"rw_armed_dot", -- 1354
		bx + 28, -- 1354
		by, -- 1354
		6, -- 1354
		col, -- 1354
		0.85, -- 1354
		3 -- 1354
	) -- 1354
	ctx.texts:put( -- 1355
		"xs", -- 1355
		____exports.reloadEffectShortLabel(effect), -- 1355
		bx + 38, -- 1355
		by, -- 1355
		toColor(PALETTE.textBright), -- 1355
		0, -- 1355
		0.5, -- 1355
		"Left", -- 1355
		1, -- 1355
		0.94, -- 1355
		0.08 -- 1355
	) -- 1355
end -- 1341
function ____exports.createReloadWheelPlugin(contract) -- 1359
	return __TS__New(____exports.ReloadWheelPlugin, contract) -- 1360
end -- 1359
return ____exports -- 1359