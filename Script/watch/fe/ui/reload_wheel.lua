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
function ReloadWheelPlugin.prototype.____constructor(self, contract) -- 285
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
	self.lastUiPtrX = 0 -- 273
	self.lastUiPtrY = 0 -- 274
	self.answerTicksAccum = 0 -- 277
	self.worldTicksAccum = 0 -- 278
	self.lastClock = {answerTicks = 0, worldTicks = 0, ratio = 0, active = false} -- 279
	self.appliedVfx = {} -- 282
	self.injectedContract = contract -- 286
end -- 285
function ReloadWheelPlugin.prototype.injectInputForTest(self, sim) -- 290
	self.pendingSimInput = sim -- 291
end -- 290
function ReloadWheelPlugin.prototype.getNodeUiPos(self, nodeId) -- 294
	local spec = ____exports.RELOAD_GRID[nodeId + 1] or ____exports.RELOAD_GRID[1] -- 295
	return {x = self.panelCx + (spec.col - 1) * self.cellStep, y = self.panelCy - 6 + (spec.row - 1) * self.cellStep} -- 296
end -- 294
function ReloadWheelPlugin.prototype.getClockReadings(self) -- 302
	return {answerTicks = self.lastClock.answerTicks, worldTicks = self.lastClock.worldTicks, ratio = self.lastClock.ratio, active = self.lastClock.active} -- 303
end -- 302
function ReloadWheelPlugin.prototype.getState(self) -- 311
	return { -- 312
		active = self.wasActive, -- 313
		kbCursor = self.kbCursor, -- 314
		dragging = self.dragging, -- 315
		path = __TS__ArraySlice(self.lastKnownPath), -- 316
		previewEffect = ____exports.deriveEffectFromGrid(self.lastKnownPath), -- 317
		nextEffect = self.lastKnownNextEffect, -- 318
		retracting = self.retractAnimT > 0, -- 319
		invalidFlash = self.localInvalidFlash, -- 320
		clock = self:getClockReadings(), -- 321
		panelCenterX = self.panelCx, -- 322
		panelCenterY = self.panelCy, -- 323
		cellStep = self.cellStep -- 324
	} -- 324
end -- 311
function ReloadWheelPlugin.prototype.onBindPlay(self, _p, _view) -- 328
	self.wasActive = false -- 329
	self.openAnimT = 0 -- 330
	self.retractAnimT = 0 -- 331
	self.settledPath = {} -- 332
	self.settledEffect = "normal" -- 333
	self.settledTimedOut = false -- 334
	self.lastKnownPath = {____exports.RELOAD_START_NODE} -- 335
	self.lastKnownNextEffect = "normal" -- 336
	self.kbCursor = ____exports.RELOAD_START_NODE -- 337
	self.dragging = false -- 338
	self.pointerActive = false -- 339
	self.localInvalidFlash = 0 -- 340
	self.animTime = 0 -- 341
	self.answerTicksAccum = 0 -- 342
	self.worldTicksAccum = 0 -- 343
	self.lastClock = {answerTicks = 0, worldTicks = 0, ratio = 0, active = false} -- 344
	self.appliedVfx = {} -- 345
	self.pendingSimInput = nil -- 346
	self:resetInputEdges() -- 347
end -- 328
function ReloadWheelPlugin.prototype.resetInputEdges(self, _touchMode) -- 350
	if _touchMode == nil then -- 350
		_touchMode = false -- 350
	end -- 350
	self.prevLeft = false -- 351
	self.prevRight = false -- 352
end -- 350
function ReloadWheelPlugin.prototype.submitIntent(self, p, intent) -- 355
	local contract = resolveRuntimeContract(self.injectedContract) -- 356
	if contract ~= nil then -- 356
		return contract:submitIntent(p, intent) -- 358
	end -- 358
	return dispatchIntentFallback(p, intent) -- 360
end -- 355
function ReloadWheelPlugin.prototype.computePanelPlacement(self, ctx) -- 363
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 364
	local soldierUiX = ctx.cam:sx(ctx.p.player.x) / ctx.uiScale -- 365
	local marginX = self.panelW * 0.5 + 34 -- 366
	local minCx = marginX + safe.left -- 367
	local maxCx = math.max(minCx, ctx.uiW - marginX - safe.right) -- 368
	if soldierUiX < ctx.uiW * 0.56 then -- 368
		self.panelCx = math.min( -- 370
			maxCx, -- 370
			math.max( -- 370
				minCx, -- 370
				math.max(ctx.uiW * 0.7, soldierUiX + 230) -- 370
			) -- 370
		) -- 370
	else -- 370
		self.panelCx = math.max( -- 372
			minCx, -- 372
			math.min( -- 372
				maxCx, -- 372
				math.min(ctx.uiW * 0.3, soldierUiX - 230) -- 372
			) -- 372
		) -- 372
	end -- 372
	local minCy = self.panelH * 0.5 + 78 + safe.bottom -- 374
	local maxCy = math.max(minCy, ctx.uiH - self.panelH * 0.5 - 66 - safe.top) -- 375
	self.panelCy = math.max( -- 376
		minCy, -- 376
		math.min(maxCy, ctx.uiH * 0.52) -- 376
	) -- 376
	self.resetBox = Rect(self.panelCx + 56, self.panelCy + self.panelH * 0.5 - 45, 72, 26) -- 377
end -- 363
function ReloadWheelPlugin.prototype.update(self, ctx) -- 380
	local rs = ctx.view.reloadSession -- 381
	local p = ctx.p -- 382
	self:computePanelPlacement(ctx) -- 385
	ctx.audio:setWorldPlaySpeed(rs.active and math.max( -- 388
		0.25, -- 388
		math.min(1, ctx.view.timeScale) -- 388
	) or 1) -- 388
	if ctx.paused then -- 388
		self:resetInputEdges(ctx.input:isTouchMode()) -- 392
		return -- 393
	end -- 393
	local udt = math.max(0, ctx.uiDt) -- 396
	local wdt = math.max(0, ctx.worldDt) -- 397
	self.animTime = self.animTime + udt -- 398
	if self.localInvalidFlash > 0 then -- 398
		self.localInvalidFlash = math.max(0, self.localInvalidFlash - udt) -- 401
	end -- 401
	if rs.invalidFlash > self.localInvalidFlash then -- 401
		self.localInvalidFlash = rs.invalidFlash -- 404
	end -- 404
	self:ingestAppliedEffects(ctx) -- 408
	self:updateAppliedVfx(wdt) -- 409
	if rs.active and not self.wasActive then -- 409
		self:onSessionOpened(ctx) -- 413
	elseif not rs.active and self.wasActive then -- 413
		self:onSessionClosed(ctx) -- 415
	end -- 415
	self.wasActive = rs.active -- 417
	if not rs.active then -- 417
		self.lastKnownNextEffect = rs.nextEffect -- 420
		self.lastClock.active = false -- 421
		if self.retractAnimT > 0 then -- 421
			self.retractAnimT = math.max(0, self.retractAnimT - udt) -- 423
		end -- 423
		self.pendingSimInput = nil -- 425
		return -- 426
	end -- 426
	self.openAnimT = math.min( -- 430
		1, -- 430
		self.openAnimT + udt / math.max(0.01, self.openDuration) -- 430
	) -- 430
	local liveAns = readOptionalNum(p, "reloadAnswerTicks") -- 433
	local liveWorld = readOptionalNum(p, "reloadWorldTicks") -- 434
	if liveAns ~= nil and liveWorld ~= nil and not ctx.view.isRehearsal then -- 434
		self.answerTicksAccum = liveAns -- 436
		self.worldTicksAccum = liveWorld -- 437
	else -- 437
		self.answerTicksAccum = self.answerTicksAccum + udt * 60 -- 439
		self.worldTicksAccum = self.worldTicksAccum + wdt * 60 -- 440
	end -- 440
	self.lastClock = { -- 442
		answerTicks = math.floor(self.answerTicksAccum + 0.5), -- 443
		worldTicks = math.floor(self.worldTicksAccum + 0.5), -- 444
		ratio = self.worldTicksAccum > 0.01 and self.answerTicksAccum / self.worldTicksAccum or 0, -- 445
		active = true -- 446
	} -- 446
	local activePath = #rs.path > 0 and __TS__ArraySlice(rs.path) or ({____exports.RELOAD_START_NODE}) -- 450
	self.lastKnownPath = activePath -- 451
	self.lastKnownNextEffect = rs.nextEffect -- 452
	self:processInputs(ctx, activePath) -- 455
end -- 380
function ReloadWheelPlugin.prototype.onSessionOpened(self, ctx) -- 458
	local rs = ctx.view.reloadSession -- 459
	self.openDuration = rs.firstTime and 0.24 or 0.1 -- 460
	self.openAnimT = 0 -- 461
	self.retractAnimT = 0 -- 462
	self.kbCursor = ____exports.RELOAD_START_NODE -- 463
	self.dragging = false -- 464
	self.pointerActive = false -- 465
	self.lastKnownPath = #rs.path > 0 and __TS__ArraySlice(rs.path) or ({____exports.RELOAD_START_NODE}) -- 466
	self.answerTicksAccum = 0 -- 467
	self.worldTicksAccum = 0 -- 468
	self:resetInputEdges(ctx.input:isTouchMode()) -- 469
	local hasBackendOpen = false -- 471
	local i = 0 -- 472
	do -- 472
		i = 0 -- 473
		while i < #ctx.events.rawEvents do -- 473
			if ctx.events.rawEvents[i + 1].name == "reloadOpen" then -- 473
				hasBackendOpen = true -- 475
				break -- 476
			end -- 476
			i = i + 1 -- 473
		end -- 473
	end -- 473
	if not hasBackendOpen then -- 473
		ctx.audio:playOnce( -- 480
			(("fe02:reload_open:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks), -- 481
			"sfx", -- 482
			"assets/audio/combat/reload_open.wav", -- 483
			0.8, -- 484
			"reload:open", -- 485
			ctx.p.ticks -- 486
		) -- 486
	end -- 486
end -- 458
function ReloadWheelPlugin.prototype.onSessionClosed(self, ctx) -- 491
	local rs = ctx.view.reloadSession -- 492
	self.dragging = false -- 493
	self.settledPath = __TS__ArraySlice(self.lastKnownPath) -- 494
	if #self.settledPath > 0 and self.settledPath[#self.settledPath] ~= ____exports.RELOAD_TARGET_NODE and rs.nextEffect ~= "normal" then -- 494
		local ____self_settledPath_1 = self.settledPath -- 494
		____self_settledPath_1[#____self_settledPath_1 + 1] = ____exports.RELOAD_TARGET_NODE -- 497
	end -- 497
	self.settledEffect = rs.nextEffect -- 499
	self.settledTimedOut = rs.nextEffect == "normal" -- 500
	self.retractAnimT = self.retractDuration -- 501
	local hasBackendClose = false -- 504
	local i = 0 -- 505
	do -- 505
		i = 0 -- 506
		while i < #ctx.events.rawEvents do -- 506
			local n = ctx.events.rawEvents[i + 1].name -- 507
			if n == "reloadSolved" or n == "reloadTimeout" then -- 507
				hasBackendClose = true -- 509
				break -- 510
			end -- 510
			i = i + 1 -- 506
		end -- 506
	end -- 506
	if self.settledTimedOut then -- 506
		if not hasBackendClose then -- 506
			ctx.audio:playOnce( -- 516
				(("fe02:reload_timeout:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks), -- 517
				"sfx", -- 518
				"assets/audio/combat/reload_timeout.wav", -- 519
				0.78, -- 520
				"reload:timeout", -- 521
				ctx.p.ticks -- 522
			) -- 522
		end -- 522
	else -- 522
		local effectWav = self.settledEffect == "echo" and "assets/audio/combat/reload_solved_echo.wav" or (self.settledEffect == "light" and "assets/audio/combat/reload_solved_light.wav" or "assets/audio/combat/reload_solved_knockback.wav") -- 526
		ctx.audio:playOnce( -- 531
			(((("fe02:reload_solved_fx:r" .. tostring(ctx.events.roomSessionId)) .. ":t") .. tostring(ctx.p.ticks)) .. ":") .. self.settledEffect, -- 532
			"sfx", -- 533
			effectWav, -- 534
			0.88, -- 535
			"reload:solved:" .. self.settledEffect, -- 536
			ctx.p.ticks -- 537
		) -- 537
	end -- 537
end -- 491
function ReloadWheelPlugin.prototype.processInputs(self, ctx, activePath) -- 542
	local sim = self.pendingSimInput -- 543
	self.pendingSimInput = nil -- 544
	local touchMode = ctx.input:isTouchMode() -- 546
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 547
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 549
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 552
	local ____temp_11 -- 555
	if (sim and sim.pointerX) ~= nil then -- 555
		____temp_11 = true -- 556
	else -- 556
		local ____useUiPtr_10 -- 557
		if useUiPtr then -- 557
			____useUiPtr_10 = ctx.input.uiInside -- 557
		else -- 557
			____useUiPtr_10 = ctx.input.inside -- 557
		end -- 557
		____temp_11 = ____useUiPtr_10 -- 557
	end -- 557
	local inside = ____temp_11 -- 555
	local ____temp_14 -- 558
	if (sim and sim.leftHeld) ~= nil then -- 558
		____temp_14 = sim.leftHeld -- 559
	else -- 559
		____temp_14 = ctx.input.uiHeld or ctx.input.fire.held -- 560
	end -- 560
	local leftHeld = ____temp_14 -- 558
	local ____temp_17 -- 561
	if (sim and sim.rightHeld) ~= nil then -- 561
		____temp_17 = sim.rightHeld -- 562
	else -- 562
		____temp_17 = ctx.input.uiRightPressed -- 563
	end -- 563
	local rightHeld = ____temp_17 -- 561
	local ____temp_20 -- 565
	if (sim and sim.leftHeld) ~= nil then -- 565
		____temp_20 = leftHeld and not self.prevLeft -- 566
	else -- 566
		____temp_20 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 567
	end -- 567
	local leftPressed = ____temp_20 -- 565
	local ____temp_23 -- 568
	if (sim and sim.leftHeld) ~= nil then -- 568
		____temp_23 = not leftHeld and self.prevLeft -- 569
	else -- 569
		____temp_23 = ctx.input.uiReleased or not leftHeld and self.prevLeft -- 570
	end -- 570
	local leftReleased = ____temp_23 -- 568
	local ____temp_26 -- 571
	if (sim and sim.rightHeld) ~= nil then -- 571
		____temp_26 = rightHeld and not self.prevRight -- 572
	else -- 572
		____temp_26 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 573
	end -- 573
	local rightPressed = ____temp_26 -- 571
	self.prevLeft = leftHeld -- 574
	self.prevRight = rightHeld -- 575
	self.lastUiPtrX = ptrX -- 576
	self.lastUiPtrY = ptrY -- 577
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 579
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 580
	local pointerMoved = (sim and sim.pointerX) ~= nil or inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 581
	if pointerMoved or leftPressed then -- 581
		self.pointerActive = true -- 584
	end -- 584
	local lastNode = activePath[#activePath] -- 587
	local useTouchHit = touchMode or ctx.input.uiHeld or ctx.input.uiPressed -- 588
	local activeHitR = useTouchHit and 38 or self.hitRadius -- 589
	local hitNode = inside and self:hitTestNode(ptrX, ptrY, activeHitR) or -1 -- 590
	local hitResetBtn = inside and (touchMode or #activePath > 1) and self.resetBox:containsPoint(Vec2(ptrX, ptrY)) -- 593
	if (rightPressed or leftPressed and hitResetBtn) and #activePath > 1 then -- 593
		self.dragging = false -- 595
		self.dragAdvanced = false -- 596
		self:triggerInvalidReset(ctx, activePath, false) -- 597
		return -- 598
	end -- 598
	if leftPressed then -- 598
		if hitNode == ____exports.RELOAD_START_NODE or hitNode == lastNode then -- 598
			self.dragging = true -- 604
			self.dragAdvanced = false -- 605
			self.kbCursor = lastNode -- 606
		elseif hitNode >= 0 then -- 606
			if __TS__ArrayIndexOf(activePath, hitNode) < 0 and ____exports.isAdjacentNode(lastNode, hitNode) then -- 606
				self.dragging = true -- 609
				self.dragAdvanced = false -- 610
				self:commitNodeStep(ctx, hitNode, activePath) -- 611
			else -- 611
				self.dragging = false -- 613
				self.dragAdvanced = false -- 614
				self:triggerInvalidReset(ctx, activePath, true) -- 615
			end -- 615
			return -- 617
		end -- 617
	elseif self.dragging and leftHeld then -- 617
		if hitNode >= 0 and hitNode ~= lastNode then -- 617
			if __TS__ArrayIndexOf(activePath, hitNode) < 0 and ____exports.isAdjacentNode(lastNode, hitNode) then -- 617
				self.dragAdvanced = true -- 622
				self:commitNodeStep(ctx, hitNode, activePath) -- 623
			else -- 623
				self.dragging = false -- 626
				self.dragAdvanced = false -- 627
				self:triggerInvalidReset(ctx, activePath, true) -- 628
			end -- 628
			return -- 630
		end -- 630
	elseif leftReleased and self.dragging then -- 630
		local wasDragStroke = self.dragAdvanced -- 633
		self.dragging = false -- 634
		self.dragAdvanced = false -- 635
		if wasDragStroke and lastNode ~= ____exports.RELOAD_TARGET_NODE and #activePath > 1 then -- 635
			self:triggerInvalidReset(ctx, activePath, true) -- 638
			return -- 639
		end -- 639
	end -- 639
	local dCol = 0 -- 644
	local dRow = 0 -- 645
	local confirmPressed = false -- 646
	local resetPressed = false -- 647
	local gpAutoCommit = false -- 648
	if sim ~= nil and (sim.moveCol ~= nil or sim.moveRow ~= nil or sim.confirm ~= nil or sim.reset ~= nil) then -- 648
		dCol = sim.moveCol or 0 -- 651
		dRow = sim.moveRow or 0 -- 652
		confirmPressed = sim.confirm == true -- 653
		resetPressed = sim.reset == true -- 654
	else -- 654
		if ctx.input.reloadReset then -- 654
			resetPressed = true -- 657
		end -- 657
		if ctx.input.reloadConfirm then -- 657
			confirmPressed = true -- 660
		end -- 660
		if ctx.input.reloadStepEdge then -- 660
			dCol = ctx.input.reloadDirCol -- 663
			dRow = ctx.input.reloadDirRow -- 664
			gpAutoCommit = ctx.input.reloadAutoStep -- 665
		end -- 665
	end -- 665
	if resetPressed and #activePath > 1 then -- 665
		self:triggerInvalidReset(ctx, activePath, false) -- 670
		return -- 671
	end -- 671
	if dCol ~= 0 or dRow ~= 0 then -- 671
		self.pointerActive = false -- 675
		local baseIdx = gpAutoCommit and lastNode or self.kbCursor -- 676
		local cur = ____exports.RELOAD_GRID[baseIdx + 1] or ____exports.RELOAD_GRID[1] -- 677
		local nextCol = math.max( -- 678
			0, -- 678
			math.min(2, cur.col + dCol) -- 678
		) -- 678
		local nextRow = math.max( -- 679
			0, -- 679
			math.min(2, cur.row + dRow) -- 679
		) -- 679
		local nextIdx = nextRow * 3 + nextCol -- 680
		self.kbCursor = nextIdx -- 681
		if gpAutoCommit and nextIdx ~= lastNode and __TS__ArrayIndexOf(activePath, nextIdx) < 0 and ____exports.isAdjacentNode(lastNode, nextIdx) then -- 681
			self:commitNodeStep(ctx, nextIdx, activePath) -- 683
			return -- 684
		end -- 684
	end -- 684
	if confirmPressed then -- 684
		self.pointerActive = false -- 689
		if self.kbCursor == lastNode then -- 689
			return -- 691
		end -- 691
		if __TS__ArrayIndexOf(activePath, self.kbCursor) < 0 and ____exports.isAdjacentNode(lastNode, self.kbCursor) then -- 691
			self:commitNodeStep(ctx, self.kbCursor, activePath) -- 694
		else -- 694
			self:triggerInvalidReset(ctx, activePath, true) -- 696
		end -- 696
	end -- 696
end -- 542
function ReloadWheelPlugin.prototype.commitNodeStep(self, ctx, node, activePath) -- 701
	self.kbCursor = node -- 702
	self:submitIntent(ctx.p, {kind = "reloadTapNode", node = node}) -- 703
	self.lastKnownPath = __TS__ArrayConcat(activePath, {node}) -- 704
	if node == ____exports.RELOAD_TARGET_NODE then -- 704
		self.dragging = false -- 706
		return -- 707
	end -- 707
	self.nodePulseSeq = self.nodePulseSeq + 1 -- 710
	local stepIdx = math.max( -- 711
		1, -- 711
		math.min(6, #self.lastKnownPath) -- 711
	) -- 711
	local pitched = ("assets/audio/combat/reload_node_" .. tostring(stepIdx)) .. ".wav" -- 712
	local nodePath = Content:exist(pitched) and pitched or "assets/audio/combat/reload_node.wav" -- 713
	ctx.audio:playOnce( -- 714
		(((("fe02:reload_node:r" .. tostring(ctx.events.roomSessionId)) .. ":n") .. tostring(self.nodePulseSeq)) .. ":") .. tostring(node), -- 715
		"sfx", -- 716
		nodePath, -- 717
		0.78, -- 718
		"reload:node:" .. tostring(node), -- 719
		ctx.p.ticks -- 720
	) -- 720
end -- 701
function ReloadWheelPlugin.prototype.triggerInvalidReset(self, ctx, activePath, flashError) -- 724
	if flashError then -- 724
		self.localInvalidFlash = 0.36 -- 726
	end -- 726
	self.kbCursor = ____exports.RELOAD_START_NODE -- 728
	self.lastKnownPath = {____exports.RELOAD_START_NODE} -- 729
	if #activePath > 1 then -- 729
		self:submitIntent(ctx.p, {kind = "reloadTapNode", node = ____exports.RELOAD_START_NODE}) -- 732
	end -- 732
	if flashError then -- 732
		self.nodePulseSeq = self.nodePulseSeq + 1 -- 735
		ctx.audio:playOnce( -- 736
			(("fe02:reload_invalid:r" .. tostring(ctx.events.roomSessionId)) .. ":e") .. tostring(self.nodePulseSeq), -- 737
			"sfx", -- 738
			"assets/audio/combat/reload_invalid.wav", -- 739
			0.72, -- 740
			"reload:invalid", -- 741
			ctx.p.ticks -- 742
		) -- 742
	end -- 742
end -- 724
function ReloadWheelPlugin.prototype.hitTestNode(self, uiX, uiY, hitR) -- 747
	if hitR == nil then -- 747
		hitR = self.hitRadius -- 747
	end -- 747
	local r2 = hitR * hitR -- 748
	local i = 0 -- 749
	do -- 749
		i = 0 -- 750
		while i < #____exports.RELOAD_GRID do -- 750
			local pos = self:getNodeUiPos(i) -- 751
			local dx = uiX - pos.x -- 752
			local dy = uiY - pos.y -- 753
			if dx * dx + dy * dy <= r2 then -- 753
				return i -- 755
			end -- 755
			i = i + 1 -- 750
		end -- 750
	end -- 750
	return -1 -- 758
end -- 747
function ReloadWheelPlugin.prototype.ingestAppliedEffects(self, ctx) -- 761
	local p = ctx.p -- 762
	local triggered = false -- 763
	local i = 0 -- 764
	do -- 764
		i = 0 -- 765
		while i < #ctx.events.rawEvents do -- 765
			local e = ctx.events.rawEvents[i + 1] -- 766
			if e.name == "reloadApplied" then -- 766
				local rawEff = e.data.effect -- 768
				local eff = rawEff == "echo" and "echo" or (rawEff == "light" and "light" or "knockback") -- 769
				local ex = type(e.data.enemyX) == "number" and e.data.enemyX or p.player.x + p.player.facing * 200 -- 772
				self:spawnAppliedVfx(eff, p, ex) -- 773
				triggered = true -- 774
			end -- 774
			i = i + 1 -- 765
		end -- 765
	end -- 765
	if not triggered and ctx.events.shotFired and self.lastKnownNextEffect ~= "normal" and ctx.view.reloadSession.nextEffect == "normal" then -- 765
		local tx = ctx.events.shotTrace ~= nil and ctx.events.shotTrace.x1 or p.player.x + p.player.facing * 220 -- 779
		self:spawnAppliedVfx(self.lastKnownNextEffect, p, tx) -- 780
	end -- 780
end -- 761
function ReloadWheelPlugin.prototype.spawnAppliedVfx(self, effect, p, targetX) -- 784
	local originX = p.player.x + p.player.facing * 18 -- 785
	local originY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.62 -- 786
	local targetY = p.player.y + p.player.depth * DEPTH_Y_SCALE + 46 -- 787
	local maxLife = effect == "light" and 0.42 or (effect == "echo" and 0.56 or 0.34) -- 788
	local ____self_appliedVfx_29 = self.appliedVfx -- 788
	____self_appliedVfx_29[#____self_appliedVfx_29 + 1] = { -- 789
		effect = effect, -- 790
		originX = originX, -- 791
		originY = originY, -- 792
		targetX = targetX, -- 793
		targetY = targetY, -- 794
		facing = p.player.facing >= 0 and 1 or -1, -- 795
		life = maxLife, -- 796
		maxLife = maxLife -- 797
	} -- 797
end -- 784
function ReloadWheelPlugin.prototype.updateAppliedVfx(self, wdt) -- 801
	if wdt <= 0 or #self.appliedVfx == 0 then -- 801
		return -- 803
	end -- 803
	local w = 0 -- 805
	local i = 0 -- 806
	do -- 806
		i = 0 -- 807
		while i < #self.appliedVfx do -- 807
			local fx = self.appliedVfx[i + 1] -- 808
			fx.life = fx.life - wdt -- 809
			if fx.life > 0 then -- 809
				self.appliedVfx[w + 1] = fx -- 811
				w = w + 1 -- 812
			end -- 812
			i = i + 1 -- 807
		end -- 807
	end -- 807
	__TS__ArraySetLength(self.appliedVfx, w) -- 807
end -- 801
function ReloadWheelPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 819
	if #self.appliedVfx == 0 then -- 819
		return -- 826
	end -- 826
	local cam = ctx.cam -- 828
	local depthEnabled = ctx.p.room.depth ~= nil -- 829
	local vfxSmokeLayer = depthEnabled and 5090 or 8 -- 830
	local vfxFlareLayer = depthEnabled and 5100 or 9 -- 831
	local i = 0 -- 832
	do -- 832
		i = 0 -- 833
		while i < #self.appliedVfx do -- 833
			local fx = self.appliedVfx[i + 1] -- 834
			local k = math.max( -- 835
				0, -- 835
				math.min(1, fx.life / fx.maxLife) -- 835
			) -- 835
			local prog = 1 - k -- 836
			local ox = cam:sx(fx.originX) -- 837
			local oy = cam:sy(fx.originY) -- 838
			local tx = cam:sx(fx.targetX) -- 839
			local ty = cam:sy(fx.targetY) -- 840
			if fx.effect == "knockback" then -- 840
				local r = cam:len(12 + prog * 34) -- 844
				local startA = fx.facing >= 0 and -48 or 132 -- 845
				local endA = fx.facing >= 0 and 48 or 228 -- 846
				fgGlow:drawArc( -- 847
					Vec2(tx, ty), -- 847
					r, -- 847
					startA, -- 847
					endA, -- 847
					2.4 * k, -- 847
					toColor(PALETTE.moonPale, 210 * k) -- 847
				) -- 847
				fgDraw:drawArc( -- 848
					Vec2( -- 848
						tx - fx.facing * cam:len(6), -- 848
						ty -- 848
					), -- 848
					r * 0.72, -- 848
					startA, -- 848
					endA, -- 848
					1.5 * k, -- 848
					toColor(PALETTE.silkLine, 165 * k) -- 848
				) -- 848
				local smokeSz = cam:len(22 + prog * 18) -- 849
				worldArt:tryPlace( -- 850
					"fe_vfx_smoke", -- 850
					"rw_kb_smoke_" .. tostring(i), -- 850
					tx - fx.facing * cam:len(4 + prog * 10), -- 850
					ty, -- 850
					smokeSz, -- 850
					smokeSz, -- 850
					{ -- 850
						frame = math.min( -- 851
							3, -- 851
							math.floor(prog * 4) -- 851
						), -- 851
						opacity = 0.78 * k, -- 852
						layer = vfxSmokeLayer -- 853
					} -- 853
				) -- 853
			elseif fx.effect == "echo" then -- 853
				local r1 = cam:len(10 + prog * 64) -- 857
				local r2 = cam:len(6 + prog * 40) -- 858
				if not worldArt:tryPlace( -- 858
					"ink_enso_fine", -- 859
					"rw_echo_ring_" .. tostring(i), -- 859
					tx, -- 859
					ty, -- 859
					r1 * 2.2, -- 859
					r1 * 2.2, -- 859
					{ -- 859
						color = toColor(PALETTE.amber), -- 860
						opacity = 0.85 * k, -- 861
						angle = prog * 28, -- 862
						layer = vfxSmokeLayer -- 863
					} -- 863
				) then -- 863
					fgGlow:drawRing( -- 865
						Vec2(tx, ty), -- 865
						math.max(1, r1 - 1.6), -- 865
						r1, -- 865
						Color(0, 0, 0, 0), -- 865
						1.3, -- 865
						toColor(PALETTE.amber, 210 * k) -- 865
					) -- 865
				end -- 865
				fgGlow:drawRing( -- 867
					Vec2(tx, ty), -- 867
					math.max(1, r2 - 1.2), -- 867
					r2, -- 867
					Color(0, 0, 0, 0), -- 867
					1, -- 867
					toColor(PALETTE.amberCore, 175 * k) -- 867
				) -- 867
			elseif fx.effect == "light" then -- 867
				fgGlow:drawSegment( -- 870
					Vec2(ox, oy), -- 870
					Vec2(tx, ty), -- 870
					5 * k, -- 870
					toColor(PALETTE.amber, 68 * k) -- 870
				) -- 870
				fgGlow:drawSegment( -- 871
					Vec2(ox, oy), -- 871
					Vec2(tx, ty), -- 871
					1.8 * k, -- 871
					toColor(PALETTE.amberCore, 185 * k) -- 871
				) -- 871
				local flashSz = cam:len(26 + prog * 10) -- 872
				worldArt:tryPlace( -- 873
					"fe_vfx_muzzle", -- 873
					"rw_light_flare_" .. tostring(i), -- 873
					ox, -- 873
					oy, -- 873
					flashSz, -- 873
					flashSz * 0.75, -- 873
					{ -- 873
						frame = math.min( -- 874
							2, -- 874
							math.floor(prog * 3) -- 874
						), -- 874
						facing = fx.facing, -- 875
						opacity = 0.9 * k, -- 876
						layer = vfxFlareLayer -- 877
					} -- 877
				) -- 877
				fillRadialGlow( -- 879
					fgGlow, -- 879
					tx, -- 879
					ty, -- 879
					cam:len(42 * (0.6 + prog * 0.4)), -- 879
					cam:len(34), -- 879
					toColor(PALETTE.amberCore, 118 * k), -- 879
					Color(244, 234, 214, 0), -- 879
					16 -- 879
				) -- 879
			end -- 879
			i = i + 1 -- 833
		end -- 833
	end -- 833
end -- 819
function ReloadWheelPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 885
	local rs = ctx.view.reloadSession -- 892
	local active = rs.active -- 893
	local retracting = not active and self.retractAnimT > 0.01 -- 894
	if not active and not retracting then -- 894
		if rs.nextEffect ~= "normal" and not ctx.view.craftBench.active then -- 894
			self:drawArmedEffectBadge( -- 898
				uiDraw, -- 898
				uiInkDraw, -- 898
				uiArt, -- 898
				ctx, -- 898
				rs.nextEffect -- 898
			) -- 898
		end -- 898
		return false -- 900
	end -- 900
	local cx = self.panelCx -- 903
	local cy = self.panelCy -- 904
	local pw = self.panelW -- 905
	local ph = self.panelH -- 906
	local x0 = cx - pw * 0.5 -- 907
	local y0 = cy - ph * 0.5 -- 908
	local appear = active and math.min(1, self.openAnimT) or math.max( -- 910
		0, -- 912
		self.retractAnimT / math.max(0.01, self.retractDuration) -- 912
	) -- 912
	local shakeX = self.localInvalidFlash > 0 and math.sin(self.animTime * 62) * 5.5 * (self.localInvalidFlash / 0.36) or 0 -- 913
	local px = cx + shakeX -- 916
	if active then -- 916
		uiDraw:drawRect( -- 920
			Rect(0, 0, ctx.uiW, ctx.uiH), -- 920
			Color( -- 920
				10, -- 920
				13, -- 920
				20, -- 920
				math.floor(54 * appear + 0.5) -- 920
			) -- 920
		) -- 920
	end -- 920
	drawSilkVeil( -- 924
		uiDraw, -- 924
		uiArt, -- 924
		"rw_outer_veil", -- 924
		px, -- 924
		cy, -- 924
		pw + 34, -- 924
		ph + 28, -- 924
		PALETTE.inkWash, -- 924
		0.72 * appear, -- 924
		-2 -- 924
	) -- 924
	if not uiArt:tryPlace( -- 924
		"ink_song_paper", -- 925
		"rw_paper", -- 925
		px, -- 925
		cy, -- 925
		pw, -- 925
		ph, -- 925
		{opacity = 0.94 * appear, layer = 1} -- 925
	) then -- 925
		uiDraw:drawRoundedRect( -- 926
			Rect(x0 + shakeX, y0, pw, ph), -- 927
			6, -- 928
			toColor(PALETTE.xuanPaper, 240 * appear), -- 929
			1.2, -- 930
			toColor(PALETTE.xuanInkSub, 180 * appear) -- 931
		) -- 931
	end -- 931
	local frameCol = self.localInvalidFlash > 0.05 and PALETTE.rouge or PALETTE.xuanInkSub -- 934
	drawFiligreeCorners( -- 935
		uiInkDraw, -- 935
		uiArt, -- 935
		"rw_frame", -- 935
		x0 + shakeX + 8, -- 935
		y0 + 8, -- 935
		pw - 16, -- 935
		ph - 16, -- 935
		frameCol, -- 935
		0.72 * appear, -- 935
		22, -- 935
		true, -- 935
		2 -- 935
	) -- 935
	local activePath = active and (#rs.path > 0 and rs.path or ({____exports.RELOAD_START_NODE})) or self.settledPath -- 938
	local previewEffect = active and (#rs.path >= 2 and ____exports.deriveEffectFromGrid(activePath) or rs.previewEffect) or self.settledEffect -- 941
	local effAccent = self:effectInkColor(previewEffect) -- 944
	local headY = y0 + ph - 32 -- 946
	drawReloadPatternGlyph( -- 947
		uiInkDraw, -- 947
		px - 52, -- 947
		headY, -- 947
		11, -- 947
		previewEffect, -- 947
		effAccent, -- 947
		appear -- 947
	) -- 947
	local titleText = active and ____exports.reloadEffectShortLabel(previewEffect) or (self.settledTimedOut and "普通装填" or ____exports.reloadEffectShortLabel(self.settledEffect)) -- 948
	ctx.texts:put( -- 951
		"sm", -- 952
		titleText, -- 953
		px - 32, -- 954
		headY, -- 955
		toColor(self.localInvalidFlash > 0.05 and PALETTE.rouge or PALETTE.xuanInk), -- 956
		0, -- 957
		0.5, -- 958
		"Left", -- 959
		1.6, -- 960
		0.96 * appear, -- 961
		0 -- 962
	) -- 962
	if active and (ctx.input:isTouchMode() or #activePath > 1) then -- 962
		local canReset = #activePath > 1 -- 965
		local rb = Rect(self.resetBox.x + shakeX, self.resetBox.y, self.resetBox.width, self.resetBox.height) -- 966
		uiInkDraw:drawRect( -- 967
			rb, -- 968
			Color( -- 969
				32, -- 969
				30, -- 969
				32, -- 969
				math.floor((canReset and 32 or 12) * appear + 0.5) -- 969
			), -- 969
			0.85, -- 970
			toColor(canReset and PALETTE.rouge or PALETTE.xuanInkSub, (canReset and 185 or 95) * appear) -- 971
		) -- 971
		ctx.texts:put( -- 973
			"xs", -- 974
			"重画", -- 975
			rb.x + rb.width * 0.5, -- 976
			rb.y + rb.height * 0.5, -- 977
			toColor(canReset and PALETTE.rouge or PALETTE.xuanInkSub), -- 978
			0.5, -- 979
			0.5, -- 980
			"Center", -- 981
			1, -- 982
			(canReset and 0.94 or 0.52) * appear, -- 983
			0 -- 984
		) -- 984
	end -- 984
	drawHairline( -- 987
		uiInkDraw, -- 987
		uiArt, -- 987
		"rw_head_line", -- 987
		px, -- 987
		headY - 18, -- 987
		pw - 42, -- 987
		PALETTE.xuanInkSub, -- 987
		0.45 * appear, -- 987
		false, -- 987
		2 -- 987
	) -- 987
	local idx = 0 -- 990
	do -- 990
		idx = 0 -- 991
		while idx < 3 do -- 991
			local hA = self:getNodeUiPos(idx * 3) -- 992
			local hB = self:getNodeUiPos(idx * 3 + 2) -- 993
			uiInkDraw:drawSegment( -- 994
				Vec2(hA.x + shakeX, hA.y), -- 994
				Vec2(hB.x + shakeX, hB.y), -- 994
				0.75, -- 994
				toColor(PALETTE.xuanInkSub, 78 * appear) -- 994
			) -- 994
			local vA = self:getNodeUiPos(idx) -- 995
			local vB = self:getNodeUiPos(6 + idx) -- 996
			uiInkDraw:drawSegment( -- 997
				Vec2(vA.x + shakeX, vA.y), -- 997
				Vec2(vB.x + shakeX, vB.y), -- 997
				0.75, -- 997
				toColor(PALETTE.xuanInkSub, 78 * appear) -- 997
			) -- 997
			idx = idx + 1 -- 991
		end -- 991
	end -- 991
	if #activePath >= 2 then -- 991
		self:drawPathStrokes( -- 1002
			uiInkDraw, -- 1002
			uiGlow, -- 1002
			activePath, -- 1002
			previewEffect, -- 1002
			effAccent, -- 1002
			shakeX, -- 1002
			appear -- 1002
		) -- 1002
	end -- 1002
	if active and self.dragging and #activePath >= 1 then -- 1002
		local tail = self:getNodeUiPos(activePath[#activePath]) -- 1007
		local mx = ctx.input.uiHeld and ctx.input.uiX / ctx.uiScale or self.lastUiPtrX -- 1008
		local my = ctx.input.uiHeld and ctx.input.uiY / ctx.uiScale or self.lastUiPtrY -- 1009
		uiInkDraw:drawSegment( -- 1010
			Vec2(tail.x + shakeX, tail.y), -- 1010
			Vec2(mx, my), -- 1010
			1.4, -- 1010
			toColor(effAccent, 150 * appear) -- 1010
		) -- 1010
		uiInkDraw:drawDot( -- 1011
			Vec2(mx, my), -- 1011
			3, -- 1011
			toColor(effAccent, 210 * appear) -- 1011
		) -- 1011
	end -- 1011
	local lastNode = #activePath > 0 and activePath[#activePath] or ____exports.RELOAD_START_NODE -- 1015
	do -- 1015
		idx = 0 -- 1016
		while idx < #____exports.RELOAD_GRID do -- 1016
			local spec = ____exports.RELOAD_GRID[idx + 1] -- 1017
			local pos = self:getNodeUiPos(idx) -- 1018
			local nx = pos.x + shakeX -- 1019
			local ny = pos.y -- 1020
			local inPath = __TS__ArrayIndexOf(activePath, idx) >= 0 -- 1021
			local isValidNext = active and not inPath and ____exports.isAdjacentNode(lastNode, idx) -- 1022
			local isKbFocus = active and not self.pointerActive and self.kbCursor == idx -- 1023
			self:drawGridNode( -- 1024
				uiInkDraw, -- 1024
				uiArt, -- 1024
				uiGlow, -- 1024
				spec, -- 1024
				nx, -- 1024
				ny, -- 1024
				inPath, -- 1024
				isValidNext, -- 1024
				isKbFocus, -- 1024
				effAccent, -- 1024
				appear -- 1024
			) -- 1024
			idx = idx + 1 -- 1016
		end -- 1016
	end -- 1016
	self:drawChildFinger( -- 1028
		uiInkDraw, -- 1028
		uiArt, -- 1028
		uiGlow, -- 1028
		active, -- 1028
		activePath, -- 1028
		shakeX, -- 1028
		appear -- 1028
	) -- 1028
	local barW = pw - 52 -- 1031
	local barX = px - barW * 0.5 -- 1032
	local barY = y0 + 28 -- 1033
	local remainFrac = active and math.max( -- 1034
		0, -- 1035
		math.min( -- 1035
			1, -- 1035
			1 - rs.elapsed / math.max(0.01, rs.duration) -- 1035
		) -- 1035
	) or (self.settledTimedOut and 0 or 1) -- 1035
	local urgent = active and remainFrac < 0.25 -- 1037
	local barCol = urgent and PALETTE.rouge or PALETTE.xuanInk -- 1038
	uiInkDraw:drawSegment( -- 1039
		Vec2(barX, barY), -- 1039
		Vec2(barX + barW, barY), -- 1039
		1.4, -- 1039
		toColor(PALETTE.xuanInkSub, 85 * appear) -- 1039
	) -- 1039
	if remainFrac > 0.005 then -- 1039
		uiInkDraw:drawSegment( -- 1041
			Vec2(barX, barY), -- 1041
			Vec2(barX + barW * remainFrac, barY), -- 1041
			3, -- 1041
			toColor(barCol, 225 * appear) -- 1041
		) -- 1041
	end -- 1041
	local tTick = 1 -- 1044
	do -- 1044
		tTick = 1 -- 1045
		while tTick <= 3 do -- 1045
			local tx = barX + barW * (tTick / 4) -- 1046
			uiInkDraw:drawSegment( -- 1047
				Vec2(tx, barY - 3.5), -- 1047
				Vec2(tx, barY + 3.5), -- 1047
				0.9, -- 1047
				toColor(PALETTE.xuanInkSub, 125 * appear) -- 1047
			) -- 1047
			tTick = tTick + 1 -- 1045
		end -- 1045
	end -- 1045
	if active and ctx.view.assistHintsEnabled then -- 1045
		local mode = ctx.input.inputMode -- 1052
		local hint = mode == "gamepad" and ("左摇杆八向直连至右上 · " .. getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout)) .. " 重画" or (mode == "touch" and "单指一笔滑连至右上 · 点重画清空" or "拖线或方向+回车连至右上") -- 1053
		ctx.texts:put( -- 1058
			"xs", -- 1059
			hint, -- 1060
			px, -- 1061
			y0 + 13, -- 1062
			toColor(PALETTE.xuanInkSub), -- 1063
			0.5, -- 1064
			0.5, -- 1065
			"Center", -- 1066
			0.6, -- 1067
			0.82 * appear, -- 1068
			0 -- 1069
		) -- 1069
	end -- 1069
	return active -- 1073
end -- 885
function ReloadWheelPlugin.prototype.effectInkColor(self, effect) -- 1076
	if effect == "echo" then -- 1076
		return PALETTE.rouge -- 1078
	end -- 1078
	if effect == "light" then -- 1078
		return PALETTE.amberDim -- 1081
	end -- 1081
	if effect == "knockback" then -- 1081
		return PALETTE.xuanInk -- 1084
	end -- 1084
	return PALETTE.xuanInkSub -- 1086
end -- 1076
function ReloadWheelPlugin.prototype.drawPathStrokes(self, uiInkDraw, uiGlow, path, effect, col, shakeX, appear) -- 1089
	local i = 0 -- 1098
	do -- 1098
		i = 0 -- 1099
		while i < #path - 1 do -- 1099
			local p0 = self:getNodeUiPos(path[i + 1]) -- 1100
			local p1 = self:getNodeUiPos(path[i + 1 + 1]) -- 1101
			local ax = p0.x + shakeX -- 1102
			local ay = p0.y -- 1103
			local bx = p1.x + shakeX -- 1104
			local by = p1.y -- 1105
			if effect == "echo" then -- 1105
				local dx = bx - ax -- 1109
				local dy = by - ay -- 1110
				local len = math.max( -- 1111
					1, -- 1111
					math.sqrt(dx * dx + dy * dy) -- 1111
				) -- 1111
				local nx = -dy / len * 2.2 -- 1112
				local ny = dx / len * 2.2 -- 1113
				uiInkDraw:drawSegment( -- 1114
					Vec2(ax + nx, ay + ny), -- 1114
					Vec2(bx + nx, by + ny), -- 1114
					1.35, -- 1114
					toColor(col, 220 * appear) -- 1114
				) -- 1114
				uiInkDraw:drawSegment( -- 1115
					Vec2(ax - nx, ay - ny), -- 1115
					Vec2(bx - nx, by - ny), -- 1115
					1.35, -- 1115
					toColor(col, 220 * appear) -- 1115
				) -- 1115
			elseif effect == "light" then -- 1115
				uiInkDraw:drawSegment( -- 1118
					Vec2(ax, ay), -- 1118
					Vec2(bx, by), -- 1118
					3.1, -- 1118
					toColor(PALETTE.xuanInk, 195 * appear) -- 1118
				) -- 1118
				uiInkDraw:drawSegment( -- 1119
					Vec2(ax, ay), -- 1119
					Vec2(bx, by), -- 1119
					1.3, -- 1119
					toColor(PALETTE.amberCore, 235 * appear) -- 1119
				) -- 1119
				uiGlow:drawSegment( -- 1120
					Vec2(ax, ay), -- 1120
					Vec2(bx, by), -- 1120
					3.2, -- 1120
					toColor(PALETTE.amber, 55 * appear) -- 1120
				) -- 1120
			else -- 1120
				uiInkDraw:drawSegment( -- 1123
					Vec2(ax, ay), -- 1123
					Vec2(bx, by), -- 1123
					2.8, -- 1123
					toColor(col, 230 * appear) -- 1123
				) -- 1123
			end -- 1123
			i = i + 1 -- 1099
		end -- 1099
	end -- 1099
end -- 1089
function ReloadWheelPlugin.prototype.drawGridNode(self, uiInkDraw, uiArt, uiGlow, spec, nx, ny, inPath, isValidNext, isKbFocus, effAccent, appear) -- 1128
	local baseR = spec.kind == "plain" and 11 or 15 -- 1141
	local strokeCol = inPath and effAccent or (isValidNext and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 1142
	local strokeAlpha = inPath and 245 or (isValidNext and 185 or 115) -- 1143
	if isKbFocus then -- 1143
		local focusCol = (isValidNext or inPath) and PALETTE.rouge or PALETTE.xuanInkSub -- 1147
		uiInkDraw:drawRing( -- 1148
			Vec2(nx, ny), -- 1148
			baseR + 4.5, -- 1148
			baseR + 6.2, -- 1148
			Color(0, 0, 0, 0), -- 1148
			1.1, -- 1148
			toColor(focusCol, 215 * appear) -- 1148
		) -- 1148
	end -- 1148
	if spec.kind == "bell" then -- 1148
		if inPath then -- 1148
			uiInkDraw:drawCircle( -- 1154
				Vec2(nx, ny), -- 1154
				baseR + 1, -- 1154
				toColor(PALETTE.rouge, 36 * appear) -- 1154
			) -- 1154
			uiGlow:drawRing( -- 1155
				Vec2(nx, ny), -- 1155
				baseR + 2, -- 1155
				baseR + 5, -- 1155
				Color(0, 0, 0, 0), -- 1155
				1.2, -- 1155
				toColor(PALETTE.rouge, 110 * appear) -- 1155
			) -- 1155
		end -- 1155
		uiInkDraw:drawRing( -- 1157
			Vec2(nx, ny), -- 1157
			baseR - 1.2, -- 1157
			baseR, -- 1157
			Color(0, 0, 0, 0), -- 1157
			1.1, -- 1157
			toColor(strokeCol, strokeAlpha * appear) -- 1157
		) -- 1157
		drawReloadPatternGlyph( -- 1158
			uiInkDraw, -- 1158
			nx, -- 1158
			ny, -- 1158
			9.5, -- 1158
			"echo", -- 1158
			inPath and PALETTE.rouge or strokeCol, -- 1158
			appear, -- 1158
			uiArt, -- 1158
			"rw_glyph_bell", -- 1158
			4 -- 1158
		) -- 1158
		return -- 1159
	end -- 1159
	if spec.kind == "lamp" then -- 1159
		if inPath then -- 1159
			uiInkDraw:drawCircle( -- 1165
				Vec2(nx, ny), -- 1165
				baseR + 1, -- 1165
				toColor(PALETTE.amber, 56 * appear) -- 1165
			) -- 1165
			fillRadialGlow( -- 1166
				uiGlow, -- 1166
				nx, -- 1166
				ny, -- 1166
				22, -- 1166
				22, -- 1166
				toColor(PALETTE.amberCore, 72 * appear), -- 1166
				Color(244, 234, 214, 0), -- 1166
				12 -- 1166
			) -- 1166
		end -- 1166
		uiInkDraw:drawRing( -- 1168
			Vec2(nx, ny), -- 1168
			baseR - 1.2, -- 1168
			baseR, -- 1168
			Color(0, 0, 0, 0), -- 1168
			1.1, -- 1168
			toColor(strokeCol, strokeAlpha * appear) -- 1168
		) -- 1168
		drawReloadPatternGlyph( -- 1169
			uiInkDraw, -- 1169
			nx, -- 1169
			ny, -- 1169
			9.5, -- 1169
			"light", -- 1169
			inPath and PALETTE.xuanInk or strokeCol, -- 1169
			appear, -- 1169
			uiArt, -- 1169
			"rw_glyph_lamp", -- 1169
			4 -- 1169
		) -- 1169
		return -- 1170
	end -- 1170
	if spec.kind == "target" then -- 1170
		drawDiamond( -- 1175
			uiInkDraw, -- 1176
			nx, -- 1177
			ny, -- 1178
			baseR, -- 1179
			baseR, -- 1180
			inPath and toColor(PALETTE.xuanInk, 220 * appear) or Color(0, 0, 0, 0), -- 1181
			1.4, -- 1182
			toColor(inPath and PALETTE.rouge or PALETTE.xuanInk, 230 * appear) -- 1183
		) -- 1183
		drawDiamond( -- 1185
			uiInkDraw, -- 1186
			nx, -- 1187
			ny, -- 1188
			baseR * 0.56, -- 1189
			baseR * 0.56, -- 1190
			toColor(inPath and PALETTE.amberCore or PALETTE.xuanInk, 210 * appear) -- 1191
		) -- 1191
		return -- 1193
	end -- 1193
	if spec.kind == "start" then -- 1193
		uiInkDraw:drawRing( -- 1198
			Vec2(nx, ny), -- 1198
			baseR - 2.2, -- 1198
			baseR, -- 1198
			Color(0, 0, 0, 0), -- 1198
			1.2, -- 1198
			toColor(PALETTE.rouge, 220 * appear) -- 1198
		) -- 1198
		uiInkDraw:drawCircle( -- 1199
			Vec2(nx, ny), -- 1199
			4.8, -- 1199
			toColor(PALETTE.xuanInk, 235 * appear) -- 1199
		) -- 1199
		return -- 1200
	end -- 1200
	if inPath then -- 1200
		uiInkDraw:drawCircle( -- 1205
			Vec2(nx, ny), -- 1205
			6.2, -- 1205
			toColor(effAccent, 235 * appear) -- 1205
		) -- 1205
		uiInkDraw:drawRing( -- 1206
			Vec2(nx, ny), -- 1206
			9.5, -- 1206
			10.8, -- 1206
			Color(0, 0, 0, 0), -- 1206
			1, -- 1206
			toColor(effAccent, 165 * appear) -- 1206
		) -- 1206
	else -- 1206
		uiInkDraw:drawRing( -- 1208
			Vec2(nx, ny), -- 1208
			5.6, -- 1208
			7, -- 1208
			Color(0, 0, 0, 0), -- 1208
			1, -- 1208
			toColor(strokeCol, strokeAlpha * appear) -- 1208
		) -- 1208
	end -- 1208
end -- 1128
function ReloadWheelPlugin.prototype.drawChildFinger(self, uiInkDraw, uiArt, uiGlow, active, path, shakeX, appear) -- 1213
	local fx = 0 -- 1222
	local fy = 0 -- 1223
	if active then -- 1223
		local tipNode = #path > 0 and path[#path] or ____exports.RELOAD_START_NODE -- 1226
		local pos = self:getNodeUiPos(tipNode) -- 1227
		local tapPulse = #path <= 1 and math.sin(self.animTime * 4.8) * 3.5 or 0 -- 1228
		fx = pos.x + shakeX + 4 + tapPulse * 0.35 -- 1229
		fy = pos.y - 4 - tapPulse -- 1230
		if #path <= 1 then -- 1230
			local ringR = 17 + math.sin(self.animTime * 4.2) * 2.5 -- 1233
			uiInkDraw:drawRing( -- 1234
				Vec2(pos.x + shakeX, pos.y), -- 1234
				ringR - 1, -- 1234
				ringR, -- 1234
				Color(0, 0, 0, 0), -- 1234
				1, -- 1234
				toColor(PALETTE.rouge, 130 * appear) -- 1234
			) -- 1234
		end -- 1234
	elseif self.retractAnimT > 0 and #path > 0 then -- 1234
		local prog = math.max( -- 1238
			0, -- 1238
			math.min( -- 1238
				1, -- 1238
				1 - self.retractAnimT / math.max(0.01, self.retractDuration) -- 1238
			) -- 1238
		) -- 1238
		local revFloat = (1 - prog) * (#path - 1) -- 1239
		local idxA = math.max( -- 1240
			0, -- 1240
			math.min( -- 1240
				#path - 1, -- 1240
				math.floor(revFloat) -- 1240
			) -- 1240
		) -- 1240
		local idxB = math.max( -- 1241
			0, -- 1241
			math.min(#path - 1, idxA + 1) -- 1241
		) -- 1241
		local frac = revFloat - idxA -- 1242
		local pA = self:getNodeUiPos(path[idxA + 1]) -- 1243
		local pB = self:getNodeUiPos(path[idxB + 1]) -- 1244
		fx = pA.x + (pB.x - pA.x) * frac + shakeX + prog * 28 -- 1245
		fy = pA.y + (pB.y - pA.y) * frac - prog * 22 -- 1246
	else -- 1246
		return -- 1248
	end -- 1248
	uiGlow:drawDot( -- 1251
		Vec2(fx, fy), -- 1251
		3.6, -- 1251
		toColor(PALETTE.amberCore, 88 * appear) -- 1251
	) -- 1251
	if uiArt:tryPlacePath( -- 1251
		"assets/art/vfx_craft_art.clip|reload_child_finger", -- 1252
		"rw_child_finger", -- 1252
		fx, -- 1252
		fy, -- 1252
		64, -- 1252
		56, -- 1252
		{ -- 1252
			anchorX = 0.04, -- 1253
			anchorY = 0.96, -- 1254
			preserveAspect = true, -- 1255
			smooth = true, -- 1256
			opacity = 0.96 * appear, -- 1257
			layer = 6 -- 1258
		} -- 1258
	) then -- 1258
		return -- 1260
	end -- 1260
	local a255 = math.floor(240 * appear + 0.5) -- 1264
	local inkCol = toColor(PALETTE.xuanInk, 180 * appear) -- 1265
	uiInkDraw:drawPolygon( -- 1266
		{ -- 1266
			Vec2(fx - 30, fy - 20), -- 1267
			Vec2(fx - 22, fy - 28), -- 1268
			Vec2(fx - 11, fy - 14), -- 1269
			Vec2(fx - 17, fy - 9) -- 1270
		}, -- 1270
		Color(164, 78, 54, a255), -- 1271
		1, -- 1271
		inkCol -- 1271
	) -- 1271
	uiInkDraw:drawSegment( -- 1272
		Vec2(fx - 16, fy - 10), -- 1272
		Vec2(fx - 11, fy - 15), -- 1272
		2, -- 1272
		Color(204, 174, 122, a255) -- 1272
	) -- 1272
	uiInkDraw:drawCircle( -- 1273
		Vec2(fx - 9, fy - 8), -- 1273
		4.8, -- 1273
		Color(238, 212, 182, a255) -- 1273
	) -- 1273
	uiInkDraw:drawSegment( -- 1274
		Vec2(fx - 7, fy - 6), -- 1274
		Vec2(fx, fy), -- 1274
		2.5, -- 1274
		Color(244, 222, 196, a255) -- 1274
	) -- 1274
	uiInkDraw:drawRing( -- 1275
		Vec2(fx, fy), -- 1275
		2, -- 1275
		3, -- 1275
		Color(0, 0, 0, 0), -- 1275
		0.9, -- 1275
		inkCol -- 1275
	) -- 1275
end -- 1213
function ReloadWheelPlugin.prototype.drawArmedEffectBadge(self, uiDraw, uiInkDraw, uiArt, ctx, effect) -- 1279
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1286
	local bx = 46 + safe.left -- 1287
	local by = ctx.uiH - 134 - safe.top -- 1288
	local col = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberCore or PALETTE.cyanCore) -- 1289
	drawSilkVeil( -- 1290
		uiDraw, -- 1290
		uiArt, -- 1290
		"rw_armed_veil", -- 1290
		bx + 54, -- 1290
		by, -- 1290
		142, -- 1290
		30, -- 1290
		PALETTE.inkWash, -- 1290
		0.72, -- 1290
		-1 -- 1290
	) -- 1290
	drawReloadPatternGlyph( -- 1291
		uiInkDraw, -- 1291
		bx + 12, -- 1291
		by, -- 1291
		9, -- 1291
		effect, -- 1291
		col, -- 1291
		0.96, -- 1291
		uiArt, -- 1291
		"rw_armed_glyph", -- 1291
		4 -- 1291
	) -- 1291
	drawBlossomDot( -- 1292
		uiInkDraw, -- 1292
		uiArt, -- 1292
		"rw_armed_dot", -- 1292
		bx + 28, -- 1292
		by, -- 1292
		6, -- 1292
		col, -- 1292
		0.85, -- 1292
		3 -- 1292
	) -- 1292
	ctx.texts:put( -- 1293
		"xs", -- 1293
		____exports.reloadEffectShortLabel(effect), -- 1293
		bx + 38, -- 1293
		by, -- 1293
		toColor(PALETTE.textBright), -- 1293
		0, -- 1293
		0.5, -- 1293
		"Left", -- 1293
		1, -- 1293
		0.94, -- 1293
		0.08 -- 1293
	) -- 1293
end -- 1279
function ____exports.createReloadWheelPlugin(contract) -- 1297
	return __TS__New(____exports.ReloadWheelPlugin, contract) -- 1298
end -- 1297
return ____exports -- 1297