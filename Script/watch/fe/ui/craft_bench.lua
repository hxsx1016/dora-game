-- [ts]: craft_bench.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 17
local Color = ____Dora.Color -- 17
local Rect = ____Dora.Rect -- 17
local Vec2 = ____Dora.Vec2 -- 17
local ____platform = require("Script.watch.platform") -- 19
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 19
local ____target = require("Script.watch.target") -- 20
local getActiveTarget = ____target.getActiveTarget -- 20
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 36
local RELOAD_GRID = ____reload_wheel.RELOAD_GRID -- 37
local drawReloadPatternGlyph = ____reload_wheel.drawReloadPatternGlyph -- 38
local ____theme = require("Script.watch.fe.theme") -- 40
local PALETTE = ____theme.PALETTE -- 41
local drawBlossomDot = ____theme.drawBlossomDot -- 43
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 44
local drawHairline = ____theme.drawHairline -- 45
local drawSilkRibbon = ____theme.drawSilkRibbon -- 46
local drawSilkVeil = ____theme.drawSilkVeil -- 47
local fillRadialGlow = ____theme.fillRadialGlow -- 48
local fillVGradRect = ____theme.fillVGradRect -- 49
local toColor = ____theme.toColor -- 50
local CUFF_PALETTE = {indigoBase = {r = 44, g = 58, b = 82, a = 255}, indigoShadow = {r = 24, g = 32, b = 48, a = 255}, stitchThread = {r = 218, g = 204, b = 174, a = 255}, skinBase = {r = 224, g = 192, b = 162, a = 255}} -- 30
local MATERIAL_NAMES = { -- 53
	wood = "木纹筹", -- 54
	bell = "铃纹筹", -- 55
	wood_tally = "木纹筹", -- 56
	bell_tally = "铃纹筹", -- 57
	scrap = "旧木料", -- 58
	wedge = "木楔", -- 59
	ammo = "备用弹" -- 60
} -- 60
local WOOD_TOP = Color(98, 68, 48, 252) -- 63
local WOOD_BODY = Color(58, 40, 30, 250) -- 64
local WOOD_EDGE = Color(152, 114, 82, 235) -- 65
local WOOD_DARK = Color(30, 21, 17, 248) -- 66
local function materialLabel(key) -- 93
	return MATERIAL_NAMES[key] or key -- 94
end -- 93
local function resolveRuntimeContract(injected) -- 97
	if injected ~= nil then -- 97
		return injected -- 99
	end -- 99
	local g = _G -- 101
	local ____temp_0 -- 102
	if g.package ~= nil then -- 102
		____temp_0 = g.package.loaded -- 102
	else -- 102
		____temp_0 = nil -- 102
	end -- 102
	local loaded = ____temp_0 -- 102
	if loaded == nil then -- 102
		return nil -- 104
	end -- 104
	local feHook = loaded["watch.fe"] -- 106
	if feHook ~= nil and type(feHook) == "table" then -- 106
		local c = feHook.contract -- 108
		if c ~= nil and type(c) == "table" then -- 108
			return c -- 110
		end -- 110
	end -- 110
	return nil -- 113
end -- 97
local function dispatchIntentFallback(p, intent) -- 116
	local rec = p -- 117
	local handler = rec.submitFeIntent -- 118
	if type(handler) == "function" then -- 118
		return handler(p, intent) ~= false -- 120
	end -- 120
	return false -- 122
end -- 116
local function collectMissingMaterials(recipe, inventory) -- 125
	local missing = {} -- 129
	for mat in pairs(recipe.cost) do -- 130
		local need = recipe.cost[mat] -- 131
		local have = inventory[mat] or 0 -- 132
		if have < need then -- 132
			missing[#missing + 1] = mat -- 134
		end -- 134
	end -- 134
	return missing -- 137
end -- 125
local function sortedMaterialKeys(inventory, recipes) -- 140
	local seen = {} -- 144
	local out = {} -- 145
	local prefer = {"wood", "bell", "wood_tally", "bell_tally"} -- 147
	local hasBackendKeys = inventory.wood ~= nil or inventory.bell ~= nil -- 148
	local i = 0 -- 149
	do -- 149
		i = 0 -- 150
		while i < #recipes do -- 150
			if recipes[i + 1].cost.wood ~= nil or recipes[i + 1].cost.bell ~= nil then -- 150
				hasBackendKeys = true -- 152
			end -- 152
			i = i + 1 -- 150
		end -- 150
	end -- 150
	local primary = hasBackendKeys and ({"wood", "bell"}) or ({"wood_tally", "bell_tally"}) -- 155
	do -- 155
		i = 0 -- 156
		while i < #primary do -- 156
			seen[primary[i + 1]] = true -- 157
			out[#out + 1] = primary[i + 1] -- 158
			i = i + 1 -- 156
		end -- 156
	end -- 156
	do -- 156
		i = 0 -- 160
		while i < #recipes do -- 160
			local cost = recipes[i + 1].cost -- 161
			for k in pairs(cost) do -- 162
				if not seen[k] then -- 162
					seen[k] = true -- 164
					out[#out + 1] = k -- 165
				end -- 165
			end -- 165
			i = i + 1 -- 160
		end -- 160
	end -- 160
	do -- 160
		i = 0 -- 169
		while i < #prefer do -- 169
			local k = prefer[i + 1] -- 170
			if not seen[k] and inventory[k] ~= nil and inventory[k] > 0 then -- 170
				seen[k] = true -- 172
				out[#out + 1] = k -- 173
			end -- 173
			i = i + 1 -- 169
		end -- 169
	end -- 169
	return out -- 176
end -- 140
____exports.CraftBenchPlugin = __TS__Class() -- 179
local CraftBenchPlugin = ____exports.CraftBenchPlugin -- 179
CraftBenchPlugin.name = "CraftBenchPlugin" -- 179
function CraftBenchPlugin.prototype.____constructor(self, contract) -- 218
	self.id = "fe-02-craft-bench" -- 180
	self.wasActive = false -- 184
	self.selectedIdx = 0 -- 185
	self.touchArmedIdx = -1 -- 186
	self.animTime = 0 -- 187
	self.openAnimT = 0 -- 188
	self.requestSeq = 0 -- 191
	self.pendingRecipeId = "" -- 192
	self.pendingFirstCraftAtSubmit = true -- 193
	self.prevCraftedMap = {} -- 194
	self.missingFlashT = 0 -- 197
	self.missingList = {} -- 198
	self.handoverRemaining = 0 -- 201
	self.handoverDuration = 1 -- 202
	self.handoverWeaponId = "" -- 203
	self.handoverWeaponName = "" -- 204
	self.handoverEffect = "light" -- 205
	self.prevLeft = false -- 208
	self.prevRight = false -- 209
	self.pointerActive = false -- 210
	self.cardBoxes = {} -- 213
	self.closeBox = Rect(0, 0, 0, 0) -- 214
	self.injectedContract = contract -- 219
end -- 218
function CraftBenchPlugin.prototype.injectInputForTest(self, sim) -- 223
	self.pendingSimInput = sim -- 224
end -- 223
function CraftBenchPlugin.prototype.getSelectedIndex(self) -- 227
	return self.selectedIdx -- 228
end -- 227
function CraftBenchPlugin.prototype.selectCardFromTouch(self, p, idx) -- 232
	local bench = self.lastSnapshotBench -- 233
	if bench == nil or not bench.active or idx < 0 or idx >= #bench.recipes then -- 233
		return false -- 235
	end -- 235
	if self.touchArmedIdx == idx and self.selectedIdx == idx then -- 235
		return self:confirmSelectedFromTouch(p) -- 238
	end -- 238
	self.selectedIdx = idx -- 240
	self.touchArmedIdx = idx -- 241
	return false -- 242
end -- 232
function CraftBenchPlugin.prototype.confirmSelectedFromTouch(self, p) -- 246
	local bench = self.lastSnapshotBench -- 247
	if bench == nil or not bench.active or self.handoverRemaining > 0.05 then -- 247
		return false -- 249
	end -- 249
	local recipe = bench.recipes[self.selectedIdx + 1] -- 251
	if recipe == nil then -- 251
		return false -- 253
	end -- 253
	self.touchArmedIdx = -1 -- 255
	if recipe.crafted then -- 255
		if bench.equippedWeapon ~= recipe.id then -- 255
			return self:submitIntent(p, {kind = "craftEquip", weaponId = recipe.id}) -- 258
		end -- 258
		return false -- 260
	end -- 260
	if self.pendingRecipeId == recipe.id then -- 260
		return false -- 263
	end -- 263
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 265
	if #missing > 0 then -- 265
		self.missingList = missing -- 267
		self.missingFlashT = 0.55 -- 268
		return false -- 269
	end -- 269
	self.missingList = {} -- 271
	self.missingFlashT = 0 -- 272
	self.pendingRecipeId = recipe.id -- 273
	self.pendingFirstCraftAtSubmit = not bench.firstCraftDone -- 274
	self.requestSeq = self.requestSeq + 1 -- 275
	local requestId = (("craft:touch:" .. recipe.id) .. ":") .. tostring(self.requestSeq) -- 276
	local accepted = self:submitIntent(p, {kind = "craftSubmit", requestId = requestId, recipeId = recipe.id}) -- 277
	if not accepted then -- 277
		self.pendingRecipeId = "" -- 283
	end -- 283
	return accepted -- 285
end -- 246
function CraftBenchPlugin.prototype.getState(self) -- 288
	local inv = {} -- 289
	local craftedIds = {} -- 290
	local equipped = "standard_gun" -- 291
	if self.lastSnapshotBench ~= nil then -- 291
		for k in pairs(self.lastSnapshotBench.inventory) do -- 293
			inv[k] = self.lastSnapshotBench.inventory[k] -- 294
		end -- 294
		local i = 0 -- 296
		do -- 296
			i = 0 -- 297
			while i < #self.lastSnapshotBench.recipes do -- 297
				if self.lastSnapshotBench.recipes[i + 1].crafted then -- 297
					craftedIds[#craftedIds + 1] = self.lastSnapshotBench.recipes[i + 1].id -- 299
				end -- 299
				i = i + 1 -- 297
			end -- 297
		end -- 297
		equipped = self.lastSnapshotBench.equippedWeapon -- 302
	end -- 302
	return { -- 304
		active = self.wasActive, -- 305
		selectedIndex = self.selectedIdx, -- 306
		pendingRecipeId = self.pendingRecipeId, -- 307
		missingFlashT = self.missingFlashT, -- 308
		missingMaterials = __TS__ArraySlice(self.missingList), -- 309
		handoverActive = self.handoverRemaining > 0, -- 310
		handoverDuration = self.handoverDuration, -- 311
		handoverRemaining = self.handoverRemaining, -- 312
		handoverWeaponId = self.handoverWeaponId, -- 313
		equippedWeapon = equipped, -- 314
		inventory = inv, -- 315
		craftedIds = craftedIds -- 316
	} -- 316
end -- 288
function CraftBenchPlugin.prototype.onBindPlay(self, _p, view) -- 320
	self.wasActive = view.craftBench.active -- 322
	self.selectedIdx = 0 -- 323
	self.animTime = 0 -- 324
	self.openAnimT = view.craftBench.active and 1 or 0 -- 325
	self.pendingRecipeId = "" -- 326
	self.pendingFirstCraftAtSubmit = not view.craftBench.firstCraftDone -- 327
	self.missingFlashT = 0 -- 328
	self.missingList = {} -- 329
	self.handoverRemaining = 0 -- 330
	self.handoverDuration = 1 -- 331
	self.handoverWeaponId = "" -- 332
	self.handoverWeaponName = "" -- 333
	self.pendingSimInput = nil -- 334
	self:syncCraftedSnapshot(view.craftBench) -- 335
	self.lastSnapshotBench = view.craftBench -- 336
	self:resetInputEdges() -- 337
end -- 320
function CraftBenchPlugin.prototype.syncCraftedSnapshot(self, bench) -- 340
	self.prevCraftedMap = {} -- 341
	local i = 0 -- 342
	do -- 342
		i = 0 -- 343
		while i < #bench.recipes do -- 343
			self.prevCraftedMap[bench.recipes[i + 1].id] = bench.recipes[i + 1].crafted -- 344
			i = i + 1 -- 343
		end -- 343
	end -- 343
end -- 340
function CraftBenchPlugin.prototype.resetInputEdges(self, _touchMode) -- 348
	if _touchMode == nil then -- 348
		_touchMode = false -- 348
	end -- 348
	self.prevLeft = false -- 349
	self.prevRight = false -- 350
end -- 348
function CraftBenchPlugin.prototype.submitIntent(self, p, intent) -- 353
	local contract = resolveRuntimeContract(self.injectedContract) -- 354
	if contract ~= nil then -- 354
		return contract:submitIntent(p, intent) -- 356
	end -- 356
	return dispatchIntentFallback(p, intent) -- 358
end -- 353
function CraftBenchPlugin.prototype.computeLayout(self, ctx, recipeCount) -- 361
	local uiW = ctx.uiW -- 368
	local uiH = ctx.uiH -- 369
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 370
	local touchMode = ctx.input:isTouchMode() -- 371
	local count = math.max(1, recipeCount) -- 372
	local wantW = count >= 3 and 840 or 692 -- 373
	local benchW = math.min(uiW - 44 - safe.left - safe.right, wantW) -- 374
	local benchH = 290 -- 375
	local soldierUiX = ctx.cam:worldToScreen(ctx.p.player.x, ctx.p.player.y, ctx.p.player.depth).x / ctx.uiScale -- 377
	local minX = 24 + safe.left -- 378
	local maxX = math.max(minX, uiW - benchW - 24 - safe.right) -- 379
	local benchX = count >= 3 and math.max(minX, (uiW - benchW) * 0.5) or (soldierUiX < uiW * 0.52 and maxX or minX) -- 380
	local benchY = math.max( -- 383
		46 + safe.bottom, -- 383
		math.min(uiH * 0.1 + safe.bottom, 66 + safe.bottom) -- 383
	) -- 383
	local matW = count >= 3 and 168 or 196 -- 384
	local cardsAreaX = benchX + matW + 16 -- 386
	local cardsAreaW = benchW - matW - 30 -- 387
	local gap = count >= 3 and 10 or 14 -- 388
	local cardW = (cardsAreaW - gap * (count - 1)) / count -- 389
	local cardH = benchH - 72 -- 390
	local cardY = benchY + 20 -- 391
	self.cardBoxes = {} -- 393
	local i = 0 -- 394
	do -- 394
		i = 0 -- 395
		while i < count do -- 395
			local ____self_cardBoxes_1 = self.cardBoxes -- 395
			____self_cardBoxes_1[#____self_cardBoxes_1 + 1] = Rect(cardsAreaX + i * (cardW + gap), cardY, cardW, cardH) -- 396
			i = i + 1 -- 395
		end -- 395
	end -- 395
	local closeW = touchMode and 104 or 76 -- 398
	local closeH = touchMode and 38 or 26 -- 399
	self.closeBox = Rect(benchX + benchW - closeW - 16, benchY + benchH - closeH - 10, closeW, closeH) -- 400
	return { -- 401
		benchX = benchX, -- 401
		benchY = benchY, -- 401
		benchW = benchW, -- 401
		benchH = benchH, -- 401
		matW = matW -- 401
	} -- 401
end -- 361
function CraftBenchPlugin.prototype.update(self, ctx) -- 404
	local bench = ctx.view.craftBench -- 405
	self.lastSnapshotBench = bench -- 406
	if ctx.paused then -- 406
		self:resetInputEdges(ctx.input:isTouchMode()) -- 410
		return -- 411
	end -- 411
	local udt = math.max(0, ctx.uiDt) -- 414
	self.animTime = self.animTime + udt -- 415
	if self.missingFlashT > 0 then -- 415
		self.missingFlashT = math.max(0, self.missingFlashT - udt) -- 418
	end -- 418
	if self.handoverRemaining > 0 then -- 418
		self.handoverRemaining = math.max(0, self.handoverRemaining - udt) -- 421
	end -- 421
	self:detectCraftCompletion(ctx, bench) -- 425
	local justOpened = bench.active and not self.wasActive -- 427
	if justOpened then -- 427
		self.openAnimT = 0 -- 429
		self.pendingRecipeId = "" -- 430
		self.touchArmedIdx = -1 -- 431
		self.missingFlashT = 0 -- 432
		self.missingList = {} -- 433
		self.selectedIdx = math.max( -- 434
			0, -- 434
			math.min( -- 434
				math.max(0, #bench.recipes - 1), -- 434
				self.selectedIdx -- 434
			) -- 434
		) -- 434
		self.prevLeft = ctx.input.uiHeld or ctx.input.fire.held -- 436
		self.prevRight = ctx.input.uiRightPressed -- 437
	elseif not bench.active and self.wasActive then -- 437
		self.pendingRecipeId = "" -- 439
		self.touchArmedIdx = -1 -- 440
		self.missingFlashT = 0 -- 441
	end -- 441
	self.wasActive = bench.active -- 443
	if not bench.active then -- 443
		self.pendingSimInput = nil -- 446
		return -- 447
	end -- 447
	self.openAnimT = math.min(1, self.openAnimT + udt / 0.22) -- 450
	self:computeLayout(ctx, #bench.recipes) -- 451
	self:processInputs(ctx, bench, justOpened) -- 454
end -- 404
function CraftBenchPlugin.prototype.detectCraftCompletion(self, ctx, bench) -- 457
	local newlyCrafted -- 458
	local i = 0 -- 459
	do -- 459
		i = 0 -- 460
		while i < #bench.recipes do -- 460
			local r = bench.recipes[i + 1] -- 461
			if r.crafted and self.prevCraftedMap[r.id] ~= true then -- 461
				newlyCrafted = r -- 463
			end -- 463
			self.prevCraftedMap[r.id] = r.crafted -- 465
			i = i + 1 -- 460
		end -- 460
	end -- 460
	do -- 460
		i = 0 -- 469
		while i < #ctx.events.rawEvents do -- 469
			local ename = ctx.events.rawEvents[i + 1].name -- 470
			if ename == "benchRejected" then -- 470
				self.pendingRecipeId = "" -- 472
				self.missingFlashT = 0.45 -- 473
			end -- 473
			i = i + 1 -- 469
		end -- 469
	end -- 469
	if newlyCrafted ~= nil then -- 469
		local ____temp_2 -- 478
		if self.pendingRecipeId == newlyCrafted.id then -- 478
			____temp_2 = self.pendingFirstCraftAtSubmit -- 479
		else -- 479
			____temp_2 = bench.justCraftedTimer >= 0.72 -- 480
		end -- 480
		local isFirst = ____temp_2 -- 478
		self.pendingRecipeId = "" -- 481
		self.handoverWeaponId = newlyCrafted.id -- 482
		self.handoverWeaponName = newlyCrafted.name -- 483
		self.handoverEffect = newlyCrafted.enhancedEffect -- 484
		self.handoverDuration = isFirst and 1 or 0.45 -- 485
		self.handoverRemaining = self.handoverDuration -- 486
		local hasBackendDone = false -- 488
		do -- 488
			i = 0 -- 489
			while i < #ctx.events.rawEvents do -- 489
				local ename = ctx.events.rawEvents[i + 1].name -- 490
				if ename == "craftDone" or ename == "benchCraft" then -- 490
					hasBackendDone = true -- 492
					break -- 493
				end -- 493
				i = i + 1 -- 489
			end -- 489
		end -- 489
		if not hasBackendDone then -- 489
			ctx.audio:playOnce( -- 497
				(("fe02:craft_done:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. newlyCrafted.id, -- 498
				"sfx", -- 499
				"assets/audio/combat/craft_done.ogg", -- 500
				0.88, -- 501
				"craft:done:" .. newlyCrafted.id, -- 502
				ctx.p.ticks -- 503
			) -- 503
		end -- 503
	end -- 503
end -- 457
function CraftBenchPlugin.prototype.processInputs(self, ctx, bench, justOpened) -- 509
	local sim = self.pendingSimInput -- 510
	self.pendingSimInput = nil -- 511
	local touchMode = ctx.input:isTouchMode() -- 513
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 514
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 516
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 519
	local ____temp_12 -- 522
	if (sim and sim.pointerX) ~= nil then -- 522
		____temp_12 = true -- 523
	else -- 523
		local ____useUiPtr_11 -- 524
		if useUiPtr then -- 524
			____useUiPtr_11 = ctx.input.uiInside -- 524
		else -- 524
			____useUiPtr_11 = ctx.input.inside -- 524
		end -- 524
		____temp_12 = ____useUiPtr_11 -- 524
	end -- 524
	local inside = ____temp_12 -- 522
	local ____temp_15 -- 525
	if (sim and sim.click) ~= nil then -- 525
		____temp_15 = sim.click -- 526
	else -- 526
		____temp_15 = ctx.input.uiHeld or ctx.input.fire.held -- 527
	end -- 527
	local leftHeld = ____temp_15 -- 525
	local ____temp_18 -- 528
	if (sim and sim.rightClick) ~= nil then -- 528
		____temp_18 = sim.rightClick -- 529
	else -- 529
		____temp_18 = ctx.input.uiRightPressed -- 530
	end -- 530
	local rightHeld = ____temp_18 -- 528
	local ____temp_21 -- 532
	if (sim and sim.click) ~= nil then -- 532
		____temp_21 = sim.click -- 533
	else -- 533
		____temp_21 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 534
	end -- 534
	local click = ____temp_21 -- 532
	local ____temp_24 -- 535
	if (sim and sim.rightClick) ~= nil then -- 535
		____temp_24 = sim.rightClick -- 536
	else -- 536
		____temp_24 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 537
	end -- 537
	local rightClick = ____temp_24 -- 535
	self.prevLeft = leftHeld -- 538
	self.prevRight = rightHeld -- 539
	local move = 0 -- 541
	local confirm = false -- 542
	local cancel = false -- 543
	if sim ~= nil and (sim.move ~= nil or sim.confirm ~= nil or sim.cancel ~= nil) then -- 543
		move = sim.move or 0 -- 546
		confirm = sim.confirm == true -- 547
		cancel = sim.cancel == true -- 548
	else -- 548
		if ctx.input.navLeft or ctx.input.navPrevTab then -- 548
			move = move - 1 -- 550
		end -- 550
		if ctx.input.navRight or ctx.input.navNextTab then -- 550
			move = move + 1 -- 551
		end -- 551
		if ctx.input.craftConfirm or ctx.input.navConfirm then -- 551
			confirm = true -- 552
		end -- 552
		if ctx.input.craftCancel or ctx.input.navBack then -- 552
			cancel = true -- 553
		end -- 553
	end -- 553
	local ptr = Vec2(ptrX, ptrY) -- 557
	local hitClose = inside and self.closeBox:containsPoint(ptr) -- 558
	if cancel or rightClick or not justOpened and click and hitClose then -- 558
		self:submitIntent(ctx.p, {kind = "craftClose"}) -- 560
		return -- 561
	end -- 561
	local count = #bench.recipes -- 564
	if count == 0 then -- 564
		return -- 566
	end -- 566
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 569
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 570
	local pointerMoved = (sim and sim.pointerX) ~= nil or not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 571
	local hitCard = -1 -- 573
	if inside then -- 573
		local i = 0 -- 575
		do -- 575
			i = 0 -- 576
			while i < #self.cardBoxes do -- 576
				if self.cardBoxes[i + 1]:containsPoint(ptr) then -- 576
					hitCard = i -- 578
					break -- 579
				end -- 579
				i = i + 1 -- 576
			end -- 576
		end -- 576
	end -- 576
	if move ~= 0 then -- 576
		self.pointerActive = false -- 585
		self.touchArmedIdx = -1 -- 586
		self.selectedIdx = (self.selectedIdx + move + count) % count -- 587
	elseif pointerMoved and hitCard >= 0 then -- 587
		self.pointerActive = true -- 589
		self.selectedIdx = hitCard -- 590
	end -- 590
	if not justOpened and touchMode and (sim and sim.click) == nil and click and hitCard >= 0 then -- 590
		if self.touchArmedIdx ~= hitCard then -- 590
			self.selectedIdx = hitCard -- 596
			self.touchArmedIdx = hitCard -- 597
			ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 598
			return -- 599
		end -- 599
	end -- 599
	local triggerConfirm = confirm or click and hitCard >= 0 -- 603
	if justOpened or not triggerConfirm then -- 603
		return -- 605
	end -- 605
	if click and hitCard >= 0 then -- 605
		self.selectedIdx = hitCard -- 608
		self.touchArmedIdx = -1 -- 609
	end -- 609
	if self.handoverRemaining > 0.05 then -- 609
		return -- 614
	end -- 614
	local recipe = bench.recipes[self.selectedIdx + 1] -- 617
	if recipe == nil then -- 617
		return -- 619
	end -- 619
	if recipe.crafted then -- 619
		if bench.equippedWeapon ~= recipe.id then -- 619
			self:submitIntent(ctx.p, {kind = "craftEquip", weaponId = recipe.id}) -- 624
		end -- 624
		return -- 626
	end -- 626
	if self.pendingRecipeId == recipe.id then -- 626
		return -- 631
	end -- 631
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 635
	if #missing > 0 then -- 635
		self.missingList = missing -- 637
		self.missingFlashT = 0.55 -- 638
		ctx.audio:playOnce( -- 639
			(((("fe02:craft_lack:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(ctx.p.ticks), -- 640
			"sfx", -- 641
			"assets/audio/combat/craft_insufficient.ogg", -- 642
			0.76, -- 643
			"craft:insufficient:" .. recipe.id, -- 644
			ctx.p.ticks -- 645
		) -- 645
		return -- 647
	end -- 647
	self.missingList = {} -- 650
	self.missingFlashT = 0 -- 651
	self.pendingRecipeId = recipe.id -- 652
	self.pendingFirstCraftAtSubmit = not bench.firstCraftDone -- 653
	self.requestSeq = self.requestSeq + 1 -- 654
	local requestId = (((("craft:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(self.requestSeq) -- 655
	local accepted = self:submitIntent(ctx.p, {kind = "craftSubmit", requestId = requestId, recipeId = recipe.id}) -- 656
	if not accepted then -- 656
		self.pendingRecipeId = "" -- 662
	end -- 662
end -- 509
function CraftBenchPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 666
	local bench = ctx.view.craftBench -- 673
	if not bench.active and self.handoverRemaining <= 0.01 then -- 673
		return false -- 675
	end -- 675
	if not bench.active then -- 675
		self:drawHandoverOverlay( -- 680
			uiDraw, -- 680
			uiInkDraw, -- 680
			uiArt, -- 680
			uiGlow, -- 680
			ctx -- 680
		) -- 680
		return false -- 681
	end -- 681
	local appear = math.min(1, self.openAnimT) -- 684
	local layout = self:computeLayout(ctx, #bench.recipes) -- 685
	local bx = layout.benchX -- 686
	local by = layout.benchY -- 687
	local bw = layout.benchW -- 688
	local bh = layout.benchH -- 689
	fillVGradRect( -- 692
		uiDraw, -- 693
		0, -- 694
		0, -- 695
		ctx.uiW, -- 696
		by + bh + 64, -- 697
		Color( -- 698
			12, -- 698
			10, -- 698
			10, -- 698
			math.floor(168 * appear + 0.5) -- 698
		), -- 698
		Color(12, 10, 10, 0) -- 699
	) -- 699
	self:drawWoodenBenchBody( -- 703
		uiDraw, -- 703
		uiInkDraw, -- 703
		uiArt, -- 703
		uiGlow, -- 703
		bx, -- 703
		by, -- 703
		bw, -- 703
		bh, -- 703
		appear -- 703
	) -- 703
	ctx.texts:put( -- 706
		"md", -- 706
		"安全工台 · 改制鸟铳", -- 706
		bx + 54, -- 706
		by + bh - 26, -- 706
		toColor(PALETTE.amberCore), -- 706
		0, -- 706
		0.5, -- 706
		"Left", -- 706
		2, -- 706
		0.96 * appear, -- 706
		0.08 -- 706
	) -- 706
	drawHairline( -- 707
		uiInkDraw, -- 707
		uiArt, -- 707
		"cb_head_line", -- 707
		bx + bw * 0.5, -- 707
		by + bh - 46, -- 707
		bw - 36, -- 707
		PALETTE.amberDim, -- 707
		0.55 * appear, -- 707
		false, -- 707
		2 -- 707
	) -- 707
	local hoverX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 709
	local hoverY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 710
	local closeHover = (ctx.input.uiInside or ctx.input.inside) and self.closeBox:containsPoint(Vec2(hoverX, hoverY)) -- 711
	uiInkDraw:drawRect( -- 712
		self.closeBox, -- 713
		Color( -- 714
			24, -- 714
			18, -- 714
			16, -- 714
			math.floor((closeHover and 215 or 155) * appear + 0.5) -- 714
		), -- 714
		0.9, -- 715
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 185 * appear) -- 716
	) -- 716
	local closeText = ctx.input:isGamepadMode() and getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout) .. " 收起" or "收起" -- 718
	ctx.texts:put( -- 721
		"xs", -- 722
		closeText, -- 723
		self.closeBox.x + self.closeBox.width * 0.5, -- 724
		self.closeBox.y + self.closeBox.height * 0.5, -- 725
		toColor(closeHover and PALETTE.textBright or PALETTE.textMid), -- 726
		0.5, -- 727
		0.5, -- 728
		"Center", -- 729
		1.4, -- 730
		0.95 * appear, -- 731
		0.06 -- 732
	) -- 732
	self:drawTableMaterials( -- 736
		uiDraw, -- 736
		uiInkDraw, -- 736
		uiArt, -- 736
		ctx, -- 736
		bench, -- 736
		bx + 18, -- 736
		by + 22, -- 736
		layout.matW - 14, -- 736
		bh - 76, -- 736
		appear -- 736
	) -- 736
	local i = 0 -- 739
	do -- 739
		i = 0 -- 740
		while i < #bench.recipes and i < #self.cardBoxes do -- 740
			self:drawRecipeCard( -- 741
				uiDraw, -- 742
				uiInkDraw, -- 743
				uiArt, -- 744
				uiGlow, -- 745
				ctx, -- 746
				bench, -- 747
				bench.recipes[i + 1], -- 748
				self.cardBoxes[i + 1], -- 749
				i == self.selectedIdx, -- 750
				appear -- 751
			) -- 751
			i = i + 1 -- 740
		end -- 740
	end -- 740
	if self.handoverRemaining > 0.01 then -- 740
		self:drawHandoverOverlay( -- 757
			uiDraw, -- 757
			uiInkDraw, -- 757
			uiArt, -- 757
			uiGlow, -- 757
			ctx -- 757
		) -- 757
	end -- 757
	return true -- 760
end -- 666
function CraftBenchPlugin.prototype.drawWoodenBenchBody(self, uiDraw, uiInkDraw, uiArt, uiGlow, bx, by, bw, bh, appear) -- 763
	uiDraw:drawRect( -- 775
		Rect(bx, by, bw, bh), -- 775
		Color( -- 775
			WOOD_BODY.r, -- 775
			WOOD_BODY.g, -- 775
			WOOD_BODY.b, -- 775
			math.floor(244 * appear + 0.5) -- 775
		), -- 775
		1.4, -- 775
		toColor(PALETTE.amberDim, 190 * appear) -- 775
	) -- 775
	uiDraw:drawRect( -- 777
		Rect(bx - 8, by + bh - 10, bw + 16, 14), -- 777
		Color( -- 777
			WOOD_TOP.r, -- 777
			WOOD_TOP.g, -- 777
			WOOD_TOP.b, -- 777
			math.floor(250 * appear + 0.5) -- 777
		), -- 777
		1, -- 777
		WOOD_EDGE -- 777
	) -- 777
	uiInkDraw:drawSegment( -- 778
		Vec2(bx - 6, by + bh + 3), -- 778
		Vec2(bx + bw + 6, by + bh + 3), -- 778
		1.2, -- 778
		toColor(PALETTE.amberCore, 115 * appear) -- 778
	) -- 778
	uiDraw:drawRect( -- 780
		Rect(bx + 18, by - 26, 22, 26), -- 780
		Color( -- 780
			WOOD_DARK.r, -- 780
			WOOD_DARK.g, -- 780
			WOOD_DARK.b, -- 780
			math.floor(235 * appear + 0.5) -- 780
		) -- 780
	) -- 780
	uiDraw:drawRect( -- 781
		Rect(bx + bw - 40, by - 26, 22, 26), -- 781
		Color( -- 781
			WOOD_DARK.r, -- 781
			WOOD_DARK.g, -- 781
			WOOD_DARK.b, -- 781
			math.floor(235 * appear + 0.5) -- 781
		) -- 781
	) -- 781
	local g = 1 -- 784
	do -- 784
		g = 1 -- 785
		while g <= 4 do -- 785
			local gy = by + (bh - 50) * (g / 5) -- 786
			uiDraw:drawSegment( -- 787
				Vec2(bx + 10, gy), -- 787
				Vec2(bx + bw - 10, gy), -- 787
				0.75, -- 787
				Color( -- 787
					34, -- 787
					23, -- 787
					18, -- 787
					math.floor(92 * appear + 0.5) -- 787
				) -- 787
			) -- 787
			g = g + 1 -- 785
		end -- 785
	end -- 785
	local lx = bx + 28 -- 791
	local ly = by + bh - 24 -- 792
	local ____ = uiArt -- 792
	uiInkDraw:drawPolygon( -- 794
		{ -- 794
			Vec2(lx, ly + 10), -- 795
			Vec2(lx + 7, ly + 4), -- 795
			Vec2(lx + 6, ly - 8), -- 795
			Vec2(lx, ly - 11), -- 796
			Vec2(lx - 6, ly - 8), -- 796
			Vec2(lx - 7, ly + 4) -- 796
		}, -- 796
		Color( -- 797
			242, -- 797
			192, -- 797
			108, -- 797
			math.floor(180 * appear + 0.5) -- 797
		), -- 797
		1.2, -- 797
		toColor(PALETTE.amberCore, 230 * appear) -- 797
	) -- 797
	local pulse = 0.88 + 0.12 * math.sin(self.animTime * 2.8) -- 798
	fillRadialGlow( -- 799
		uiGlow, -- 800
		lx + 10, -- 801
		ly - 10, -- 802
		260 * pulse, -- 803
		180 * pulse, -- 804
		Color( -- 805
			238, -- 805
			198, -- 805
			128, -- 805
			math.floor(38 * appear + 0.5) -- 805
		), -- 805
		Color(238, 180, 92, 0), -- 806
		16 -- 807
	) -- 807
end -- 763
function CraftBenchPlugin.prototype.drawTableMaterials(self, uiDraw, uiInkDraw, uiArt, ctx, bench, x, y, w, h, appear) -- 811
	uiDraw:drawRect( -- 823
		Rect(x, y, w, h), -- 823
		Color( -- 823
			26, -- 823
			20, -- 823
			17, -- 823
			math.floor(188 * appear + 0.5) -- 823
		), -- 823
		0.9, -- 823
		toColor(PALETTE.amberDim, 130 * appear) -- 823
	) -- 823
	drawFiligreeCorners( -- 824
		uiInkDraw, -- 824
		uiArt, -- 824
		"cb_mat_frame", -- 824
		x + 3, -- 824
		y + 3, -- 824
		w - 6, -- 824
		h - 6, -- 824
		PALETTE.amberDim, -- 824
		0.48 * appear, -- 824
		16, -- 824
		false, -- 824
		2 -- 824
	) -- 824
	ctx.texts:put( -- 826
		"xs", -- 826
		"案边持有", -- 826
		x + 12, -- 826
		y + h - 18, -- 826
		toColor(PALETTE.amberCore), -- 826
		0, -- 826
		0.5, -- 826
		"Left", -- 826
		1.4, -- 826
		0.92 * appear, -- 826
		0.06 -- 826
	) -- 826
	uiInkDraw:drawSegment( -- 827
		Vec2(x + 10, y + h - 32), -- 827
		Vec2(x + w - 10, y + h - 32), -- 827
		0.75, -- 827
		toColor(PALETTE.amberDim, 115 * appear) -- 827
	) -- 827
	local keys = sortedMaterialKeys(bench.inventory, bench.recipes) -- 829
	local i = 0 -- 830
	do -- 830
		i = 0 -- 831
		while i < #keys and i < 4 do -- 831
			local mat = keys[i + 1] -- 832
			local count = bench.inventory[mat] or 0 -- 833
			local isMissing = self.missingFlashT > 0.02 and __TS__ArrayIndexOf(self.missingList, mat) >= 0 -- 834
			local shake = isMissing and math.sin(self.animTime * 54) * 3.5 or 0 -- 835
			local rowY = y + h - 62 - i * 48 -- 836
			if isMissing then -- 836
				uiDraw:drawRect( -- 839
					Rect(x + 6 + shake, rowY - 18, w - 12, 38), -- 839
					toColor(PALETTE.rougeSoft, 145 * appear), -- 839
					1, -- 839
					toColor(PALETTE.crimsonCore, 220 * appear) -- 839
				) -- 839
			end -- 839
			local shown = math.max( -- 842
				1, -- 842
				math.min(3, count) -- 842
			) -- 842
			local t = 0 -- 843
			do -- 843
				t = 0 -- 844
				while t < shown do -- 844
					local tx = x + 22 + t * 19 + shake -- 845
					local filled = t < count -- 846
					local ____ = filled -- 846
					if mat == "bell_tally" or mat == "bell" then -- 846
						drawReloadPatternGlyph( -- 849
							uiInkDraw, -- 850
							tx, -- 851
							rowY, -- 852
							7.5, -- 853
							"echo", -- 854
							filled and PALETTE.amberCore or PALETTE.silkDim, -- 855
							(filled and 0.96 or 0.38) * appear -- 856
						) -- 856
					else -- 856
						local col = filled and PALETTE.amber or PALETTE.silkDim -- 859
						uiInkDraw:drawRect( -- 860
							Rect(tx - 4, rowY - 10, 8, 20), -- 861
							filled and toColor(col, 195 * appear) or Color(0, 0, 0, 0), -- 862
							1, -- 863
							toColor(filled and PALETTE.amberCore or PALETTE.silkDim, (filled and 230 or 120) * appear) -- 864
						) -- 864
						if filled then -- 864
							uiInkDraw:drawSegment( -- 867
								Vec2(tx - 2, rowY + 3), -- 867
								Vec2(tx + 2, rowY + 3), -- 867
								0.9, -- 867
								toColor(PALETTE.xuanInk, 185 * appear) -- 867
							) -- 867
							uiInkDraw:drawSegment( -- 868
								Vec2(tx - 2, rowY - 3), -- 868
								Vec2(tx + 2, rowY - 3), -- 868
								0.9, -- 868
								toColor(PALETTE.xuanInk, 185 * appear) -- 868
							) -- 868
						end -- 868
					end -- 868
					t = t + 1 -- 844
				end -- 844
			end -- 844
			ctx.texts:put( -- 873
				"xs", -- 874
				materialLabel(mat), -- 875
				x + 86 + shake, -- 876
				rowY + 5, -- 877
				toColor(isMissing and PALETTE.crimsonCore or PALETTE.textBright), -- 878
				0, -- 879
				0.5, -- 880
				"Left", -- 881
				0.8, -- 882
				0.95 * appear, -- 883
				0.06 -- 884
			) -- 884
			ctx.texts:put( -- 886
				"xs", -- 887
				"存 " .. tostring(count), -- 888
				x + 86 + shake, -- 889
				rowY - 11, -- 890
				toColor(isMissing and PALETTE.crimsonCore or (count > 0 and PALETTE.amberCore or PALETTE.textDim)), -- 891
				0, -- 892
				0.5, -- 893
				"Left", -- 894
				0.8, -- 895
				0.88 * appear, -- 896
				0.06 -- 897
			) -- 897
			i = i + 1 -- 831
		end -- 831
	end -- 831
	local eqName = self:resolveWeaponName(bench, bench.equippedWeapon) -- 902
	uiInkDraw:drawSegment( -- 903
		Vec2(x + 10, y + 32), -- 903
		Vec2(x + w - 10, y + 32), -- 903
		0.75, -- 903
		toColor(PALETTE.amberDim, 105 * appear) -- 903
	) -- 903
	ctx.texts:put( -- 904
		"xs", -- 904
		"现佩：" .. eqName, -- 904
		x + 12, -- 904
		y + 16, -- 904
		toColor(PALETTE.textMid), -- 904
		0, -- 904
		0.5, -- 904
		"Left", -- 904
		0.8, -- 904
		0.9 * appear, -- 904
		0.06 -- 904
	) -- 904
end -- 811
function CraftBenchPlugin.prototype.resolveWeaponName(self, bench, weaponId) -- 907
	local i = 0 -- 908
	do -- 908
		i = 0 -- 909
		while i < #bench.recipes do -- 909
			if bench.recipes[i + 1].id == weaponId then -- 909
				return bench.recipes[i + 1].name -- 911
			end -- 911
			i = i + 1 -- 909
		end -- 909
	end -- 909
	return "旧制鸟铳" -- 914
end -- 907
function CraftBenchPlugin.prototype.drawRecipeCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, bench, recipe, box, selected, appear) -- 917
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 929
	local canCraft = not recipe.crafted and #missing == 0 -- 930
	local equipped = bench.equippedWeapon == recipe.id -- 931
	local isPending = self.pendingRecipeId == recipe.id -- 932
	local highlightMissing = selected and self.missingFlashT > 0.02 and #missing > 0 -- 933
	if not uiArt:tryPlace( -- 933
		"ink_song_paper", -- 936
		"cb_card_" .. recipe.id, -- 936
		box.x + box.width * 0.5, -- 936
		box.y + box.height * 0.5, -- 936
		box.width, -- 936
		box.height, -- 936
		{opacity = (selected and 0.96 or 0.84) * appear, layer = 1} -- 936
	) then -- 936
		uiDraw:drawRect( -- 937
			box, -- 937
			toColor(PALETTE.xuanPaper, (selected and 242 or 212) * appear) -- 937
		) -- 937
	end -- 937
	local borderCol = highlightMissing and PALETTE.rouge or (selected and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 940
	drawFiligreeCorners( -- 943
		uiInkDraw, -- 943
		uiArt, -- 943
		"cb_cf_" .. recipe.id, -- 943
		box.x + 5, -- 943
		box.y + 5, -- 943
		box.width - 10, -- 943
		box.height - 10, -- 943
		borderCol, -- 943
		(selected and 0.88 or 0.46) * appear, -- 943
		18, -- 943
		true, -- 943
		2 -- 943
	) -- 943
	if selected then -- 943
		drawSilkRibbon( -- 946
			uiDraw, -- 946
			uiArt, -- 946
			"cb_sel_rib_" .. recipe.id, -- 946
			box.x + box.width * 0.5, -- 946
			box.y + box.height - 26, -- 946
			box.width - 14, -- 946
			30, -- 946
			PALETTE.amberDim, -- 946
			0.24 * appear, -- 946
			2 -- 946
		) -- 946
	end -- 946
	local topY = box.y + box.height - 26 -- 950
	drawBlossomDot( -- 951
		uiInkDraw, -- 951
		uiArt, -- 951
		"cb_dot_" .. recipe.id, -- 951
		box.x + 18, -- 951
		topY, -- 951
		selected and 11 or 7, -- 951
		selected and PALETTE.rouge or PALETTE.xuanInkSub, -- 951
		0.92 * appear, -- 951
		3 -- 951
	) -- 951
	ctx.texts:put( -- 952
		"md", -- 952
		recipe.name, -- 952
		box.x + 30, -- 952
		topY, -- 952
		toColor(PALETTE.xuanInk), -- 952
		0, -- 952
		0.5, -- 952
		"Left", -- 952
		1.6, -- 952
		0.98 * appear, -- 952
		0 -- 952
	) -- 952
	local badge = equipped and "已携" or (recipe.crafted and "已制" or (canCraft and "可制" or "缺料")) -- 954
	local badgeCol = equipped and PALETTE.rouge or (canCraft and PALETTE.xuanInk or PALETTE.rougeSoft) -- 955
	ctx.texts:put( -- 956
		"xs", -- 956
		badge, -- 956
		box.x + box.width - 14, -- 956
		topY, -- 956
		toColor(badgeCol), -- 956
		1, -- 956
		0.5, -- 956
		"Right", -- 956
		1, -- 956
		0.94 * appear, -- 956
		0 -- 956
	) -- 956
	local narrow = box.width < 195 -- 959
	local miniCx = box.x + (narrow and 36 or 46) -- 960
	local miniCy = box.y + box.height - 96 -- 961
	self:drawMiniReloadPreview( -- 962
		uiInkDraw, -- 962
		uiGlow, -- 962
		miniCx, -- 962
		miniCy, -- 962
		recipe.enhancedEffect, -- 962
		appear -- 962
	) -- 962
	local infoX = box.x + (narrow and 72 or 90) -- 965
	local effTitle = recipe.enhancedEffect == "light" and "增强 · 灯纹照亮" or (recipe.enhancedEffect == "echo" and "增强 · 铃纹回声" or "增强 · 推退") -- 966
	ctx.texts:put( -- 967
		"xs", -- 967
		effTitle, -- 967
		infoX, -- 967
		box.y + box.height - 64, -- 967
		toColor(PALETTE.rouge), -- 967
		0, -- 967
		0.5, -- 967
		"Left", -- 967
		narrow and 0.3 or 0.8, -- 967
		0.95 * appear, -- 967
		0 -- 967
	) -- 967
	local row = 0 -- 969
	for mat in pairs(recipe.cost) do -- 970
		local need = recipe.cost[mat] -- 971
		local have = bench.inventory[mat] or 0 -- 972
		local lack = not recipe.crafted and have < need -- 973
		local ry = box.y + box.height - 90 - row * 22 -- 974
		local col = lack and PALETTE.rouge or PALETTE.xuanInkSub -- 975
		local text = ((((materialLabel(mat) .. " ") .. tostring(have)) .. "/") .. tostring(need)) .. (lack and "（缺）" or "") -- 976
		ctx.texts:put( -- 977
			"xs", -- 977
			text, -- 977
			infoX, -- 977
			ry, -- 977
			toColor(col), -- 977
			0, -- 977
			0.5, -- 977
			"Left", -- 977
			0.6, -- 977
			0.94 * appear, -- 977
			0 -- 977
		) -- 977
		row = row + 1 -- 978
	end -- 978
	drawReloadPatternGlyph( -- 982
		uiInkDraw, -- 983
		box.x + box.width * 0.5, -- 984
		box.y + 68, -- 985
		13, -- 986
		recipe.enhancedEffect, -- 987
		selected and PALETTE.rouge or PALETTE.xuanInkSub, -- 988
		(selected and 0.96 or 0.72) * appear -- 989
	) -- 989
	local touchArmed = ctx.input:isTouchMode() and selected and self.touchArmedIdx == self.selectedIdx -- 993
	local btnRect = Rect(box.x + 14, box.y + 14, box.width - 28, 34) -- 994
	local btnLabel = equipped and "已佩此铳" or (recipe.crafted and (touchArmed and "再点改佩此铳" or "改佩此铳") or (isPending and "制器中……" or (canCraft and (touchArmed and "再点确认打造" or (ctx.input:isTouchMode() and "点选预看 · 制成" or "制成并试握")) or "材料不足"))) -- 995
	local btnBg = equipped and Color( -- 1004
		168, -- 1005
		46, -- 1005
		44, -- 1005
		math.floor(32 * appear + 0.5) -- 1005
	) or (touchArmed and (canCraft or recipe.crafted) and Color( -- 1005
		168, -- 1007
		46, -- 1007
		44, -- 1007
		math.floor(232 * appear + 0.5) -- 1007
	) or (selected and (canCraft or recipe.crafted) and Color( -- 1007
		32, -- 1009
		30, -- 1009
		32, -- 1009
		math.floor(218 * appear + 0.5) -- 1009
	) or Color( -- 1009
		32, -- 1010
		30, -- 1010
		32, -- 1010
		math.floor((highlightMissing and 42 or 24) * appear + 0.5) -- 1010
	))) -- 1010
	local btnTextCol = (touchArmed or selected) and (canCraft or recipe.crafted) and not equipped and PALETTE.xuanPaper or (highlightMissing and PALETTE.rouge or PALETTE.xuanInk) -- 1011
	uiInkDraw:drawRect( -- 1014
		btnRect, -- 1014
		btnBg, -- 1014
		touchArmed and 1.3 or 0.9, -- 1014
		toColor((touchArmed or highlightMissing) and PALETTE.rouge or PALETTE.xuanInkSub, (touchArmed and 240 or 175) * appear) -- 1014
	) -- 1014
	ctx.texts:put( -- 1015
		"sm", -- 1016
		btnLabel, -- 1017
		btnRect.x + btnRect.width * 0.5, -- 1018
		btnRect.y + btnRect.height * 0.5, -- 1019
		toColor(btnTextCol), -- 1020
		0.5, -- 1021
		0.5, -- 1022
		"Center", -- 1023
		1.6, -- 1024
		0.96 * appear, -- 1025
		0 -- 1026
	) -- 1026
end -- 917
function CraftBenchPlugin.prototype.drawMiniReloadPreview(self, uiInkDraw, uiGlow, cx, cy, effect, appear) -- 1031
	local step = 20 -- 1039
	local samplePath = effect == "light" and ({ -- 1040
		0, -- 1040
		1, -- 1040
		2, -- 1040
		5, -- 1040
		8 -- 1040
	}) or (effect == "echo" and ({ -- 1040
		0, -- 1040
		1, -- 1040
		4, -- 1040
		5, -- 1040
		8 -- 1040
	}) or ({ -- 1040
		0, -- 1040
		3, -- 1040
		6, -- 1040
		7, -- 1040
		8 -- 1040
	})) -- 1040
	local accent = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberDim or PALETTE.xuanInk) -- 1041
	uiInkDraw:drawRect( -- 1044
		Rect(cx - 32, cy - 32, 64, 64), -- 1044
		Color( -- 1044
			224, -- 1044
			218, -- 1044
			206, -- 1044
			math.floor(145 * appear + 0.5) -- 1044
		), -- 1044
		0.8, -- 1044
		toColor(PALETTE.xuanInkSub, 120 * appear) -- 1044
	) -- 1044
	local i = 0 -- 1045
	do -- 1045
		i = 0 -- 1046
		while i < #RELOAD_GRID do -- 1046
			local g = RELOAD_GRID[i + 1] -- 1047
			local nx = cx + (g.col - 1) * step -- 1048
			local ny = cy + (g.row - 1) * step -- 1049
			uiInkDraw:drawDot( -- 1050
				Vec2(nx, ny), -- 1050
				1.8, -- 1050
				toColor(PALETTE.xuanInkSub, 130 * appear) -- 1050
			) -- 1050
			i = i + 1 -- 1046
		end -- 1046
	end -- 1046
	do -- 1046
		i = 0 -- 1054
		while i < #samplePath - 1 do -- 1054
			local a = RELOAD_GRID[samplePath[i + 1] + 1] -- 1055
			local b = RELOAD_GRID[samplePath[i + 1 + 1] + 1] -- 1056
			uiInkDraw:drawSegment( -- 1057
				Vec2(cx + (a.col - 1) * step, cy + (a.row - 1) * step), -- 1058
				Vec2(cx + (b.col - 1) * step, cy + (b.row - 1) * step), -- 1059
				1.8, -- 1060
				toColor(accent, 220 * appear) -- 1061
			) -- 1061
			i = i + 1 -- 1054
		end -- 1054
	end -- 1054
	local keyNode = effect == "light" and RELOAD_GRID[3] or (effect == "echo" and RELOAD_GRID[5] or RELOAD_GRID[9]) -- 1066
	local kx = cx + (keyNode.col - 1) * step -- 1067
	local ky = cy + (keyNode.row - 1) * step -- 1068
	drawReloadPatternGlyph( -- 1069
		uiInkDraw, -- 1069
		kx, -- 1069
		ky, -- 1069
		7.5, -- 1069
		effect, -- 1069
		accent, -- 1069
		appear -- 1069
	) -- 1069
	fillRadialGlow( -- 1070
		uiGlow, -- 1070
		kx, -- 1070
		ky, -- 1070
		14, -- 1070
		14, -- 1070
		toColor(PALETTE.amberCore, 45 * appear), -- 1070
		Color(244, 234, 214, 0), -- 1070
		10 -- 1070
	) -- 1070
end -- 1031
function CraftBenchPlugin.prototype.drawHandoverOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1074
	local prog = math.max( -- 1081
		0, -- 1081
		math.min( -- 1081
			1, -- 1081
			1 - self.handoverRemaining / math.max(0.01, self.handoverDuration) -- 1081
		) -- 1081
	) -- 1081
	local fade = prog < 0.14 and prog / 0.14 or (prog > 0.84 and (1 - prog) / 0.16 or 1) -- 1082
	local cx = ctx.uiW * 0.5 -- 1083
	local cy = ctx.uiH * 0.68 -- 1084
	local w = 440 -- 1085
	local h = 112 -- 1086
	drawSilkVeil( -- 1088
		uiDraw, -- 1088
		uiArt, -- 1088
		"cb_handover_veil", -- 1088
		cx, -- 1088
		cy, -- 1088
		w + 80, -- 1088
		h + 28, -- 1088
		PALETTE.inkWash, -- 1088
		0.84 * fade, -- 1088
		0 -- 1088
	) -- 1088
	drawHairline( -- 1089
		uiInkDraw, -- 1089
		uiArt, -- 1089
		"cb_handover_top", -- 1089
		cx, -- 1089
		cy + h * 0.48, -- 1089
		w - 30, -- 1089
		PALETTE.amber, -- 1089
		0.58 * fade, -- 1089
		true, -- 1089
		2 -- 1089
	) -- 1089
	local passK = math.min(1, prog / 0.38) -- 1092
	local gripLift = prog >= 0.38 and prog < 0.74 and math.sin((prog - 0.38) / 0.36 * math.pi) * 9 or 0 -- 1093
	local releaseK = prog >= 0.74 and (prog - 0.74) / 0.26 or 0 -- 1094
	local a245 = math.floor(245 * fade + 0.5) -- 1095
	local a235 = math.floor(235 * fade + 0.5) -- 1096
	local childHandX = cx - 78 + passK * 42 - releaseK * 38 -- 1099
	local childHandY = cy - 4 + gripLift * 0.2 -- 1100
	local solHandX = cx + 82 - math.min( -- 1101
		1, -- 1101
		math.max(0, (prog - 0.18) / 0.28) -- 1101
	) * 42 -- 1101
	local solHandY = cy - 4 + gripLift -- 1102
	local gunX = prog < 0.38 and childHandX + 14 or solHandX - 8 -- 1103
	local gunY = cy + 6 + gripLift -- 1104
	uiInkDraw:drawPolygon( -- 1106
		{ -- 1106
			Vec2(cx - 148, cy - 22), -- 1107
			Vec2(cx - 146, cy - 8), -- 1108
			Vec2(childHandX - 10, childHandY + 4), -- 1109
			Vec2(childHandX - 10, childHandY - 6) -- 1110
		}, -- 1110
		Color(164, 78, 54, a235), -- 1111
		1, -- 1111
		Color(52, 28, 22, a235) -- 1111
	) -- 1111
	uiInkDraw:drawSegment( -- 1112
		Vec2(childHandX - 11, childHandY + 4), -- 1112
		Vec2(childHandX - 11, childHandY - 6), -- 1112
		2, -- 1112
		Color(204, 174, 122, a245) -- 1112
	) -- 1112
	uiInkDraw:drawEllipse( -- 1113
		Vec2(childHandX, childHandY - 1), -- 1113
		6.2, -- 1113
		4.4, -- 1113
		Color(238, 212, 182, a245) -- 1113
	) -- 1113
	uiInkDraw:drawPolygon( -- 1115
		{ -- 1115
			Vec2(cx + 154, cy - 18), -- 1116
			Vec2(cx + 154, cy - 1), -- 1117
			Vec2(solHandX + 12, solHandY + 6), -- 1118
			Vec2(solHandX + 12, solHandY - 7) -- 1119
		}, -- 1119
		toColor(CUFF_PALETTE.indigoBase, a245), -- 1120
		1, -- 1120
		toColor(CUFF_PALETTE.indigoShadow, a245) -- 1120
	) -- 1120
	local mendCol = toColor(CUFF_PALETTE.stitchThread, a245) -- 1121
	uiInkDraw:drawSegment( -- 1122
		Vec2(solHandX + 16, solHandY - 5), -- 1122
		Vec2(solHandX + 19, solHandY + 4), -- 1122
		1.5, -- 1122
		mendCol -- 1122
	) -- 1122
	uiInkDraw:drawSegment( -- 1123
		Vec2(solHandX + 21, solHandY - 5), -- 1123
		Vec2(solHandX + 24, solHandY + 4), -- 1123
		1.5, -- 1123
		mendCol -- 1123
	) -- 1123
	uiInkDraw:drawSegment( -- 1124
		Vec2(solHandX + 26, solHandY - 5), -- 1124
		Vec2(solHandX + 29, solHandY + 4), -- 1124
		1.5, -- 1124
		mendCol -- 1124
	) -- 1124
	uiInkDraw:drawEllipse( -- 1125
		Vec2(solHandX, solHandY), -- 1125
		6.8, -- 1125
		5, -- 1125
		toColor(CUFF_PALETTE.skinBase, a245) -- 1125
	) -- 1125
	uiInkDraw:drawPolygon( -- 1127
		{ -- 1127
			Vec2(gunX - 42, gunY - 8), -- 1128
			Vec2(gunX - 12, gunY - 3), -- 1129
			Vec2(gunX + 16, gunY + 1), -- 1130
			Vec2(gunX + 16, gunY + 6), -- 1131
			Vec2(gunX - 16, gunY + 3), -- 1132
			Vec2(gunX - 40, gunY + 1) -- 1133
		}, -- 1133
		Color(108, 72, 48, a245), -- 1134
		1, -- 1134
		Color(46, 30, 20, a245) -- 1134
	) -- 1134
	uiInkDraw:drawSegment( -- 1135
		Vec2(gunX - 6, gunY + 4), -- 1135
		Vec2(gunX + 56, gunY + 8), -- 1135
		2.8, -- 1135
		Color(152, 148, 138, a245) -- 1135
	) -- 1135
	uiInkDraw:drawSegment( -- 1136
		Vec2(gunX + 14, gunY + 1), -- 1136
		Vec2(gunX + 14, gunY + 8), -- 1136
		2, -- 1136
		Color(198, 166, 112, a245) -- 1136
	) -- 1136
	uiInkDraw:drawSegment( -- 1137
		Vec2(gunX + 36, gunY + 3), -- 1137
		Vec2(gunX + 36, gunY + 9), -- 1137
		1.6, -- 1137
		Color(198, 166, 112, a245) -- 1137
	) -- 1137
	drawReloadPatternGlyph( -- 1138
		uiInkDraw, -- 1138
		gunX + 2, -- 1138
		gunY + 26, -- 1138
		8.5, -- 1138
		self.handoverEffect, -- 1138
		PALETTE.amberCore, -- 1138
		fade -- 1138
	) -- 1138
	fillRadialGlow( -- 1139
		uiGlow, -- 1139
		gunX + 4, -- 1139
		gunY + 4, -- 1139
		48, -- 1139
		22, -- 1139
		toColor(PALETTE.amberCore, 52 * fade), -- 1139
		Color(244, 234, 214, 0), -- 1139
		12 -- 1139
	) -- 1139
	local caption = self.handoverDuration >= 0.8 and self.handoverWeaponName .. " 已成 · 周戍试握上手" or self.handoverWeaponName .. " 已交接佩用" -- 1141
	ctx.texts:put( -- 1144
		"xs", -- 1144
		caption, -- 1144
		cx, -- 1144
		cy - 34, -- 1144
		toColor(PALETTE.amberCore), -- 1144
		0.5, -- 1144
		0.5, -- 1144
		"Center", -- 1144
		1.4, -- 1144
		0.94 * fade, -- 1144
		0.08 -- 1144
	) -- 1144
end -- 1074
function ____exports.createCraftBenchPlugin(contract) -- 1148
	return __TS__New(____exports.CraftBenchPlugin, contract) -- 1149
end -- 1148
return ____exports -- 1148