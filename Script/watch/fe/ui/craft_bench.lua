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
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 30
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 30
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 31
local RELOAD_GRID = ____reload_wheel.RELOAD_GRID -- 32
local drawReloadPatternGlyph = ____reload_wheel.drawReloadPatternGlyph -- 33
local ____theme = require("Script.watch.fe.theme") -- 35
local PALETTE = ____theme.PALETTE -- 36
local drawBlossomDot = ____theme.drawBlossomDot -- 38
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 39
local drawHairline = ____theme.drawHairline -- 40
local drawSilkRibbon = ____theme.drawSilkRibbon -- 41
local drawSilkVeil = ____theme.drawSilkVeil -- 42
local fillRadialGlow = ____theme.fillRadialGlow -- 43
local fillVGradRect = ____theme.fillVGradRect -- 44
local toColor = ____theme.toColor -- 45
local MATERIAL_NAMES = { -- 48
	wood = "木纹筹", -- 49
	bell = "铃纹筹", -- 50
	wood_tally = "木纹筹", -- 51
	bell_tally = "铃纹筹", -- 52
	scrap = "旧木料", -- 53
	wedge = "木楔", -- 54
	ammo = "备用弹" -- 55
} -- 55
local WOOD_TOP = Color(98, 68, 48, 252) -- 58
local WOOD_BODY = Color(58, 40, 30, 250) -- 59
local WOOD_EDGE = Color(152, 114, 82, 235) -- 60
local WOOD_DARK = Color(30, 21, 17, 248) -- 61
local function materialLabel(key) -- 88
	return MATERIAL_NAMES[key] or key -- 89
end -- 88
local function resolveRuntimeContract(injected) -- 92
	if injected ~= nil then -- 93
		return injected -- 94
	end -- 94
	local g = _G -- 96
	local ____temp_0 -- 97
	if g.package ~= nil then -- 97
		____temp_0 = g.package.loaded -- 97
	else -- 97
		____temp_0 = nil -- 97
	end -- 97
	local loaded = ____temp_0 -- 97
	if loaded == nil then -- 98
		return nil -- 99
	end -- 99
	local feHook = loaded["watch.fe"] -- 101
	if feHook ~= nil and type(feHook) == "table" then -- 102
		local c = feHook.contract -- 103
		if c ~= nil and type(c) == "table" then -- 104
			return c -- 105
		end -- 105
	end -- 105
	return nil -- 108
end -- 92
local function dispatchIntentFallback(p, intent) -- 111
	local rec = p -- 112
	local handler = rec.submitFeIntent -- 113
	if type(handler) == "function" then -- 114
		return handler(p, intent) ~= false -- 115
	end -- 115
	return false -- 117
end -- 111
local function collectMissingMaterials(recipe, inventory) -- 120
	local missing = {} -- 124
	for mat in pairs(recipe.cost) do -- 125
		local need = recipe.cost[mat] -- 126
		local have = inventory[mat] or 0 -- 127
		if have < need then -- 128
			missing[#missing + 1] = mat -- 129
		end -- 129
	end -- 129
	return missing -- 132
end -- 120
local function sortedMaterialKeys(inventory, recipes) -- 135
	local seen = {} -- 139
	local out = {} -- 140
	local prefer = {"wood", "bell", "wood_tally", "bell_tally"} -- 142
	local hasBackendKeys = inventory.wood ~= nil or inventory.bell ~= nil -- 143
	local i = 0 -- 144
	do -- 144
		i = 0 -- 145
		while i < #recipes do -- 145
			if recipes[i + 1].cost.wood ~= nil or recipes[i + 1].cost.bell ~= nil then -- 146
				hasBackendKeys = true -- 147
			end -- 147
			i = i + 1 -- 145
		end -- 145
	end -- 145
	local primary = hasBackendKeys and ({"wood", "bell"}) or ({"wood_tally", "bell_tally"}) -- 150
	do -- 150
		i = 0 -- 151
		while i < #primary do -- 151
			seen[primary[i + 1]] = true -- 152
			out[#out + 1] = primary[i + 1] -- 153
			i = i + 1 -- 151
		end -- 151
	end -- 151
	do -- 151
		i = 0 -- 155
		while i < #recipes do -- 155
			local cost = recipes[i + 1].cost -- 156
			for k in pairs(cost) do -- 157
				if not seen[k] then -- 158
					seen[k] = true -- 159
					out[#out + 1] = k -- 160
				end -- 160
			end -- 160
			i = i + 1 -- 155
		end -- 155
	end -- 155
	do -- 155
		i = 0 -- 164
		while i < #prefer do -- 164
			local k = prefer[i + 1] -- 165
			if not seen[k] and inventory[k] ~= nil and inventory[k] > 0 then -- 166
				seen[k] = true -- 167
				out[#out + 1] = k -- 168
			end -- 168
			i = i + 1 -- 164
		end -- 164
	end -- 164
	return out -- 171
end -- 135
____exports.CraftBenchPlugin = __TS__Class() -- 174
local CraftBenchPlugin = ____exports.CraftBenchPlugin -- 174
CraftBenchPlugin.name = "CraftBenchPlugin" -- 174
function CraftBenchPlugin.prototype.____constructor(self, contract) -- 213
	self.id = "fe-02-craft-bench" -- 175
	self.wasActive = false -- 179
	self.selectedIdx = 0 -- 180
	self.touchArmedIdx = -1 -- 181
	self.animTime = 0 -- 182
	self.openAnimT = 0 -- 183
	self.requestSeq = 0 -- 186
	self.pendingRecipeId = "" -- 187
	self.pendingFirstCraftAtSubmit = true -- 188
	self.prevCraftedMap = {} -- 189
	self.missingFlashT = 0 -- 192
	self.missingList = {} -- 193
	self.handoverRemaining = 0 -- 196
	self.handoverDuration = 1 -- 197
	self.handoverWeaponId = "" -- 198
	self.handoverWeaponName = "" -- 199
	self.handoverEffect = "light" -- 200
	self.prevLeft = false -- 203
	self.prevRight = false -- 204
	self.pointerActive = false -- 205
	self.cardBoxes = {} -- 208
	self.closeBox = Rect(0, 0, 0, 0) -- 209
	self.injectedContract = contract -- 214
end -- 213
function CraftBenchPlugin.prototype.injectInputForTest(self, sim) -- 218
	self.pendingSimInput = sim -- 219
end -- 218
function CraftBenchPlugin.prototype.getSelectedIndex(self) -- 222
	return self.selectedIdx -- 223
end -- 222
function CraftBenchPlugin.prototype.selectCardFromTouch(self, p, idx) -- 227
	local bench = self.lastSnapshotBench -- 228
	if bench == nil or not bench.active or idx < 0 or idx >= #bench.recipes then -- 229
		return false -- 230
	end -- 230
	if self.touchArmedIdx == idx and self.selectedIdx == idx then -- 232
		return self:confirmSelectedFromTouch(p) -- 233
	end -- 233
	self.selectedIdx = idx -- 235
	self.touchArmedIdx = idx -- 236
	return false -- 237
end -- 227
function CraftBenchPlugin.prototype.confirmSelectedFromTouch(self, p) -- 241
	local bench = self.lastSnapshotBench -- 242
	if bench == nil or not bench.active or self.handoverRemaining > 0.05 then -- 243
		return false -- 244
	end -- 244
	local recipe = bench.recipes[self.selectedIdx + 1] -- 246
	if recipe == nil then -- 247
		return false -- 248
	end -- 248
	self.touchArmedIdx = -1 -- 250
	if recipe.crafted then -- 251
		if bench.equippedWeapon ~= recipe.id then -- 252
			return self:submitIntent(p, {kind = "craftEquip", weaponId = recipe.id}) -- 253
		end -- 253
		return false -- 255
	end -- 255
	if self.pendingRecipeId == recipe.id then -- 257
		return false -- 258
	end -- 258
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 260
	if #missing > 0 then -- 261
		self.missingList = missing -- 262
		self.missingFlashT = 0.55 -- 263
		return false -- 264
	end -- 264
	self.missingList = {} -- 266
	self.missingFlashT = 0 -- 267
	self.pendingRecipeId = recipe.id -- 268
	self.pendingFirstCraftAtSubmit = not bench.firstCraftDone -- 269
	self.requestSeq = self.requestSeq + 1 -- 270
	local requestId = (("craft:touch:" .. recipe.id) .. ":") .. tostring(self.requestSeq) -- 271
	local accepted = self:submitIntent(p, {kind = "craftSubmit", requestId = requestId, recipeId = recipe.id}) -- 272
	if not accepted then -- 277
		self.pendingRecipeId = "" -- 278
	end -- 278
	return accepted -- 280
end -- 241
function CraftBenchPlugin.prototype.getState(self) -- 283
	local inv = {} -- 284
	local craftedIds = {} -- 285
	local equipped = "standard_gun" -- 286
	if self.lastSnapshotBench ~= nil then -- 287
		for k in pairs(self.lastSnapshotBench.inventory) do -- 288
			inv[k] = self.lastSnapshotBench.inventory[k] -- 289
		end -- 289
		local i = 0 -- 291
		do -- 291
			i = 0 -- 292
			while i < #self.lastSnapshotBench.recipes do -- 292
				if self.lastSnapshotBench.recipes[i + 1].crafted then -- 293
					craftedIds[#craftedIds + 1] = self.lastSnapshotBench.recipes[i + 1].id -- 294
				end -- 294
				i = i + 1 -- 292
			end -- 292
		end -- 292
		equipped = self.lastSnapshotBench.equippedWeapon -- 297
	end -- 297
	return { -- 299
		active = self.wasActive, -- 300
		selectedIndex = self.selectedIdx, -- 301
		pendingRecipeId = self.pendingRecipeId, -- 302
		missingFlashT = self.missingFlashT, -- 303
		missingMaterials = __TS__ArraySlice(self.missingList), -- 304
		handoverActive = self.handoverRemaining > 0, -- 305
		handoverDuration = self.handoverDuration, -- 306
		handoverRemaining = self.handoverRemaining, -- 307
		handoverWeaponId = self.handoverWeaponId, -- 308
		equippedWeapon = equipped, -- 309
		inventory = inv, -- 310
		craftedIds = craftedIds -- 311
	} -- 311
end -- 283
function CraftBenchPlugin.prototype.onBindPlay(self, _p, view) -- 315
	self.wasActive = view.craftBench.active -- 317
	self.selectedIdx = 0 -- 318
	self.animTime = 0 -- 319
	self.openAnimT = view.craftBench.active and 1 or 0 -- 320
	self.pendingRecipeId = "" -- 321
	self.pendingFirstCraftAtSubmit = not view.craftBench.firstCraftDone -- 322
	self.missingFlashT = 0 -- 323
	self.missingList = {} -- 324
	self.handoverRemaining = 0 -- 325
	self.handoverDuration = 1 -- 326
	self.handoverWeaponId = "" -- 327
	self.handoverWeaponName = "" -- 328
	self.pendingSimInput = nil -- 329
	self:syncCraftedSnapshot(view.craftBench) -- 330
	self.lastSnapshotBench = view.craftBench -- 331
	self:resetInputEdges() -- 332
end -- 315
function CraftBenchPlugin.prototype.syncCraftedSnapshot(self, bench) -- 335
	self.prevCraftedMap = {} -- 336
	local i = 0 -- 337
	do -- 337
		i = 0 -- 338
		while i < #bench.recipes do -- 338
			self.prevCraftedMap[bench.recipes[i + 1].id] = bench.recipes[i + 1].crafted -- 339
			i = i + 1 -- 338
		end -- 338
	end -- 338
end -- 335
function CraftBenchPlugin.prototype.resetInputEdges(self, _touchMode) -- 343
	if _touchMode == nil then -- 343
		_touchMode = false -- 343
	end -- 343
	self.prevLeft = false -- 344
	self.prevRight = false -- 345
end -- 343
function CraftBenchPlugin.prototype.submitIntent(self, p, intent) -- 348
	local contract = resolveRuntimeContract(self.injectedContract) -- 349
	if contract ~= nil then -- 350
		return contract:submitIntent(p, intent) -- 351
	end -- 351
	return dispatchIntentFallback(p, intent) -- 353
end -- 348
function CraftBenchPlugin.prototype.computeLayout(self, ctx, recipeCount) -- 356
	local uiW = ctx.uiW -- 363
	local uiH = ctx.uiH -- 364
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 365
	local touchMode = ctx.input:isTouchMode() -- 366
	local count = math.max(1, recipeCount) -- 367
	local wantW = count >= 3 and 840 or 692 -- 368
	local benchW = math.min(uiW - 44 - safe.left - safe.right, wantW) -- 369
	local benchH = 290 -- 370
	local soldierUiX = ctx.cam:sx(ctx.p.player.x) / ctx.uiScale -- 372
	local minX = 24 + safe.left -- 373
	local maxX = math.max(minX, uiW - benchW - 24 - safe.right) -- 374
	local benchX = count >= 3 and math.max(minX, (uiW - benchW) * 0.5) or (soldierUiX < uiW * 0.52 and maxX or minX) -- 375
	local benchY = math.max( -- 378
		46 + safe.bottom, -- 378
		math.min(uiH * 0.1 + safe.bottom, 66 + safe.bottom) -- 378
	) -- 378
	local matW = count >= 3 and 168 or 196 -- 379
	local cardsAreaX = benchX + matW + 16 -- 381
	local cardsAreaW = benchW - matW - 30 -- 382
	local gap = count >= 3 and 10 or 14 -- 383
	local cardW = (cardsAreaW - gap * (count - 1)) / count -- 384
	local cardH = benchH - 72 -- 385
	local cardY = benchY + 20 -- 386
	self.cardBoxes = {} -- 388
	local i = 0 -- 389
	do -- 389
		i = 0 -- 390
		while i < count do -- 390
			local ____self_cardBoxes_1 = self.cardBoxes -- 391
			____self_cardBoxes_1[#____self_cardBoxes_1 + 1] = Rect(cardsAreaX + i * (cardW + gap), cardY, cardW, cardH) -- 391
			i = i + 1 -- 390
		end -- 390
	end -- 390
	local closeW = touchMode and 104 or 76 -- 393
	local closeH = touchMode and 38 or 26 -- 394
	self.closeBox = Rect(benchX + benchW - closeW - 16, benchY + benchH - closeH - 10, closeW, closeH) -- 395
	return { -- 396
		benchX = benchX, -- 396
		benchY = benchY, -- 396
		benchW = benchW, -- 396
		benchH = benchH, -- 396
		matW = matW -- 396
	} -- 396
end -- 356
function CraftBenchPlugin.prototype.update(self, ctx) -- 399
	local bench = ctx.view.craftBench -- 400
	self.lastSnapshotBench = bench -- 401
	if ctx.paused then -- 404
		self:resetInputEdges(ctx.input:isTouchMode()) -- 405
		return -- 406
	end -- 406
	local udt = math.max(0, ctx.uiDt) -- 409
	self.animTime = self.animTime + udt -- 410
	if self.missingFlashT > 0 then -- 412
		self.missingFlashT = math.max(0, self.missingFlashT - udt) -- 413
	end -- 413
	if self.handoverRemaining > 0 then -- 415
		self.handoverRemaining = math.max(0, self.handoverRemaining - udt) -- 416
	end -- 416
	self:detectCraftCompletion(ctx, bench) -- 420
	local justOpened = bench.active and not self.wasActive -- 422
	if justOpened then -- 423
		self.openAnimT = 0 -- 424
		self.pendingRecipeId = "" -- 425
		self.touchArmedIdx = -1 -- 426
		self.missingFlashT = 0 -- 427
		self.missingList = {} -- 428
		self.selectedIdx = math.max( -- 429
			0, -- 429
			math.min( -- 429
				math.max(0, #bench.recipes - 1), -- 429
				self.selectedIdx -- 429
			) -- 429
		) -- 429
		self.prevLeft = ctx.input.uiHeld or ctx.input.fire.held -- 431
		self.prevRight = ctx.input.uiRightPressed -- 432
	elseif not bench.active and self.wasActive then -- 433
		self.pendingRecipeId = "" -- 434
		self.touchArmedIdx = -1 -- 435
		self.missingFlashT = 0 -- 436
	end -- 436
	self.wasActive = bench.active -- 438
	if not bench.active then -- 440
		self.pendingSimInput = nil -- 441
		return -- 442
	end -- 442
	self.openAnimT = math.min(1, self.openAnimT + udt / 0.22) -- 445
	self:computeLayout(ctx, #bench.recipes) -- 446
	self:processInputs(ctx, bench, justOpened) -- 449
end -- 399
function CraftBenchPlugin.prototype.detectCraftCompletion(self, ctx, bench) -- 452
	local newlyCrafted -- 453
	local i = 0 -- 454
	do -- 454
		i = 0 -- 455
		while i < #bench.recipes do -- 455
			local r = bench.recipes[i + 1] -- 456
			if r.crafted and self.prevCraftedMap[r.id] ~= true then -- 457
				newlyCrafted = r -- 458
			end -- 458
			self.prevCraftedMap[r.id] = r.crafted -- 460
			i = i + 1 -- 455
		end -- 455
	end -- 455
	do -- 455
		i = 0 -- 464
		while i < #ctx.events.rawEvents do -- 464
			local ename = ctx.events.rawEvents[i + 1].name -- 465
			if ename == "benchRejected" then -- 466
				self.pendingRecipeId = "" -- 467
				self.missingFlashT = 0.45 -- 468
			end -- 468
			i = i + 1 -- 464
		end -- 464
	end -- 464
	if newlyCrafted ~= nil then -- 472
		local ____temp_2 -- 473
		if self.pendingRecipeId == newlyCrafted.id then -- 473
			____temp_2 = self.pendingFirstCraftAtSubmit -- 474
		else -- 474
			____temp_2 = bench.justCraftedTimer >= 0.72 -- 475
		end -- 475
		local isFirst = ____temp_2 -- 473
		self.pendingRecipeId = "" -- 476
		self.handoverWeaponId = newlyCrafted.id -- 477
		self.handoverWeaponName = newlyCrafted.name -- 478
		self.handoverEffect = newlyCrafted.enhancedEffect -- 479
		self.handoverDuration = isFirst and 1 or 0.45 -- 480
		self.handoverRemaining = self.handoverDuration -- 481
		local hasBackendDone = false -- 483
		do -- 483
			i = 0 -- 484
			while i < #ctx.events.rawEvents do -- 484
				local ename = ctx.events.rawEvents[i + 1].name -- 485
				if ename == "craftDone" or ename == "benchCraft" then -- 486
					hasBackendDone = true -- 487
					break -- 488
				end -- 488
				i = i + 1 -- 484
			end -- 484
		end -- 484
		if not hasBackendDone then -- 491
			ctx.audio:playOnce( -- 492
				(("fe02:craft_done:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. newlyCrafted.id, -- 493
				"sfx", -- 494
				"assets/audio/combat/craft_done.ogg", -- 495
				0.88, -- 496
				"craft:done:" .. newlyCrafted.id, -- 497
				ctx.p.ticks -- 498
			) -- 498
		end -- 498
	end -- 498
end -- 452
function CraftBenchPlugin.prototype.processInputs(self, ctx, bench, justOpened) -- 504
	local sim = self.pendingSimInput -- 505
	self.pendingSimInput = nil -- 506
	local touchMode = ctx.input:isTouchMode() -- 508
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 509
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 511
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 514
	local ____temp_12 -- 517
	if (sim and sim.pointerX) ~= nil then -- 517
		____temp_12 = true -- 518
	else -- 518
		local ____useUiPtr_11 -- 519
		if useUiPtr then -- 519
			____useUiPtr_11 = ctx.input.uiInside -- 519
		else -- 519
			____useUiPtr_11 = ctx.input.inside -- 519
		end -- 519
		____temp_12 = ____useUiPtr_11 -- 519
	end -- 519
	local inside = ____temp_12 -- 517
	local ____temp_15 -- 520
	if (sim and sim.click) ~= nil then -- 520
		____temp_15 = sim.click -- 521
	else -- 521
		____temp_15 = ctx.input.uiHeld or ctx.input.fire.held -- 522
	end -- 522
	local leftHeld = ____temp_15 -- 520
	local ____temp_18 -- 523
	if (sim and sim.rightClick) ~= nil then -- 523
		____temp_18 = sim.rightClick -- 524
	else -- 524
		____temp_18 = ctx.input.uiRightPressed -- 525
	end -- 525
	local rightHeld = ____temp_18 -- 523
	local ____temp_21 -- 527
	if (sim and sim.click) ~= nil then -- 527
		____temp_21 = sim.click -- 528
	else -- 528
		____temp_21 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 529
	end -- 529
	local click = ____temp_21 -- 527
	local ____temp_24 -- 530
	if (sim and sim.rightClick) ~= nil then -- 530
		____temp_24 = sim.rightClick -- 531
	else -- 531
		____temp_24 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 532
	end -- 532
	local rightClick = ____temp_24 -- 530
	self.prevLeft = leftHeld -- 533
	self.prevRight = rightHeld -- 534
	local move = 0 -- 536
	local confirm = false -- 537
	local cancel = false -- 538
	if sim ~= nil and (sim.move ~= nil or sim.confirm ~= nil or sim.cancel ~= nil) then -- 540
		move = sim.move or 0 -- 541
		confirm = sim.confirm == true -- 542
		cancel = sim.cancel == true -- 543
	else -- 543
		if ctx.input.navLeft or ctx.input.navPrevTab then -- 545
			move = move - 1 -- 545
		end -- 545
		if ctx.input.navRight or ctx.input.navNextTab then -- 546
			move = move + 1 -- 546
		end -- 546
		if ctx.input.craftConfirm or ctx.input.navConfirm then -- 547
			confirm = true -- 547
		end -- 547
		if ctx.input.craftCancel or ctx.input.navBack then -- 548
			cancel = true -- 548
		end -- 548
	end -- 548
	local ptr = Vec2(ptrX, ptrY) -- 552
	local hitClose = inside and self.closeBox:containsPoint(ptr) -- 553
	if cancel or rightClick or not justOpened and click and hitClose then -- 554
		self:submitIntent(ctx.p, {kind = "craftClose"}) -- 555
		return -- 556
	end -- 556
	local count = #bench.recipes -- 559
	if count == 0 then -- 560
		return -- 561
	end -- 561
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 564
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 565
	local pointerMoved = (sim and sim.pointerX) ~= nil or not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 566
	local hitCard = -1 -- 568
	if inside then -- 569
		local i = 0 -- 570
		do -- 570
			i = 0 -- 571
			while i < #self.cardBoxes do -- 571
				if self.cardBoxes[i + 1]:containsPoint(ptr) then -- 572
					hitCard = i -- 573
					break -- 574
				end -- 574
				i = i + 1 -- 571
			end -- 571
		end -- 571
	end -- 571
	if move ~= 0 then -- 579
		self.pointerActive = false -- 580
		self.touchArmedIdx = -1 -- 581
		self.selectedIdx = (self.selectedIdx + move + count) % count -- 582
	elseif pointerMoved and hitCard >= 0 then -- 583
		self.pointerActive = true -- 584
		self.selectedIdx = hitCard -- 585
	end -- 585
	if not justOpened and touchMode and (sim and sim.click) == nil and click and hitCard >= 0 then -- 589
		if self.touchArmedIdx ~= hitCard then -- 590
			self.selectedIdx = hitCard -- 591
			self.touchArmedIdx = hitCard -- 592
			ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 593
			return -- 594
		end -- 594
	end -- 594
	local triggerConfirm = confirm or click and hitCard >= 0 -- 598
	if justOpened or not triggerConfirm then -- 599
		return -- 600
	end -- 600
	if click and hitCard >= 0 then -- 602
		self.selectedIdx = hitCard -- 603
		self.touchArmedIdx = -1 -- 604
	end -- 604
	if self.handoverRemaining > 0.05 then -- 608
		return -- 609
	end -- 609
	local recipe = bench.recipes[self.selectedIdx + 1] -- 612
	if recipe == nil then -- 613
		return -- 614
	end -- 614
	if recipe.crafted then -- 617
		if bench.equippedWeapon ~= recipe.id then -- 618
			self:submitIntent(ctx.p, {kind = "craftEquip", weaponId = recipe.id}) -- 619
		end -- 619
		return -- 621
	end -- 621
	if self.pendingRecipeId == recipe.id then -- 625
		return -- 626
	end -- 626
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 630
	if #missing > 0 then -- 631
		self.missingList = missing -- 632
		self.missingFlashT = 0.55 -- 633
		ctx.audio:playOnce( -- 634
			(((("fe02:craft_lack:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(ctx.p.ticks), -- 635
			"sfx", -- 636
			"assets/audio/combat/craft_insufficient.ogg", -- 637
			0.76, -- 638
			"craft:insufficient:" .. recipe.id, -- 639
			ctx.p.ticks -- 640
		) -- 640
		return -- 642
	end -- 642
	self.missingList = {} -- 645
	self.missingFlashT = 0 -- 646
	self.pendingRecipeId = recipe.id -- 647
	self.pendingFirstCraftAtSubmit = not bench.firstCraftDone -- 648
	self.requestSeq = self.requestSeq + 1 -- 649
	local requestId = (((("craft:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(self.requestSeq) -- 650
	local accepted = self:submitIntent(ctx.p, {kind = "craftSubmit", requestId = requestId, recipeId = recipe.id}) -- 651
	if not accepted then -- 656
		self.pendingRecipeId = "" -- 657
	end -- 657
end -- 504
function CraftBenchPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 661
	local bench = ctx.view.craftBench -- 668
	if not bench.active and self.handoverRemaining <= 0.01 then -- 669
		return false -- 670
	end -- 670
	if not bench.active then -- 674
		self:drawHandoverOverlay( -- 675
			uiDraw, -- 675
			uiInkDraw, -- 675
			uiArt, -- 675
			uiGlow, -- 675
			ctx -- 675
		) -- 675
		return false -- 676
	end -- 676
	local appear = math.min(1, self.openAnimT) -- 679
	local layout = self:computeLayout(ctx, #bench.recipes) -- 680
	local bx = layout.benchX -- 681
	local by = layout.benchY -- 682
	local bw = layout.benchW -- 683
	local bh = layout.benchH -- 684
	fillVGradRect( -- 687
		uiDraw, -- 688
		0, -- 689
		0, -- 690
		ctx.uiW, -- 691
		by + bh + 64, -- 692
		Color( -- 693
			12, -- 693
			10, -- 693
			10, -- 693
			math.floor(168 * appear + 0.5) -- 693
		), -- 693
		Color(12, 10, 10, 0) -- 694
	) -- 694
	self:drawWoodenBenchBody( -- 698
		uiDraw, -- 698
		uiInkDraw, -- 698
		uiArt, -- 698
		uiGlow, -- 698
		bx, -- 698
		by, -- 698
		bw, -- 698
		bh, -- 698
		appear -- 698
	) -- 698
	ctx.texts:put( -- 701
		"md", -- 701
		"安全工台 · 改制鸟铳", -- 701
		bx + 54, -- 701
		by + bh - 26, -- 701
		toColor(PALETTE.amberCore), -- 701
		0, -- 701
		0.5, -- 701
		"Left", -- 701
		2, -- 701
		0.96 * appear, -- 701
		0.08 -- 701
	) -- 701
	drawHairline( -- 702
		uiInkDraw, -- 702
		uiArt, -- 702
		"cb_head_line", -- 702
		bx + bw * 0.5, -- 702
		by + bh - 46, -- 702
		bw - 36, -- 702
		PALETTE.amberDim, -- 702
		0.55 * appear, -- 702
		false, -- 702
		2 -- 702
	) -- 702
	local hoverX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 704
	local hoverY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 705
	local closeHover = (ctx.input.uiInside or ctx.input.inside) and self.closeBox:containsPoint(Vec2(hoverX, hoverY)) -- 706
	uiInkDraw:drawRect( -- 707
		self.closeBox, -- 708
		Color( -- 709
			24, -- 709
			18, -- 709
			16, -- 709
			math.floor((closeHover and 215 or 155) * appear + 0.5) -- 709
		), -- 709
		0.9, -- 710
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 185 * appear) -- 711
	) -- 711
	local closeText = ctx.input:isGamepadMode() and getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout) .. " 收起" or "收起" -- 713
	ctx.texts:put( -- 716
		"xs", -- 717
		closeText, -- 718
		self.closeBox.x + self.closeBox.width * 0.5, -- 719
		self.closeBox.y + self.closeBox.height * 0.5, -- 720
		toColor(closeHover and PALETTE.textBright or PALETTE.textMid), -- 721
		0.5, -- 722
		0.5, -- 723
		"Center", -- 724
		1.4, -- 725
		0.95 * appear, -- 726
		0.06 -- 727
	) -- 727
	self:drawTableMaterials( -- 731
		uiDraw, -- 731
		uiInkDraw, -- 731
		uiArt, -- 731
		ctx, -- 731
		bench, -- 731
		bx + 18, -- 731
		by + 22, -- 731
		layout.matW - 14, -- 731
		bh - 76, -- 731
		appear -- 731
	) -- 731
	local i = 0 -- 734
	do -- 734
		i = 0 -- 735
		while i < #bench.recipes and i < #self.cardBoxes do -- 735
			self:drawRecipeCard( -- 736
				uiDraw, -- 737
				uiInkDraw, -- 738
				uiArt, -- 739
				uiGlow, -- 740
				ctx, -- 741
				bench, -- 742
				bench.recipes[i + 1], -- 743
				self.cardBoxes[i + 1], -- 744
				i == self.selectedIdx, -- 745
				appear -- 746
			) -- 746
			i = i + 1 -- 735
		end -- 735
	end -- 735
	if self.handoverRemaining > 0.01 then -- 751
		self:drawHandoverOverlay( -- 752
			uiDraw, -- 752
			uiInkDraw, -- 752
			uiArt, -- 752
			uiGlow, -- 752
			ctx -- 752
		) -- 752
	end -- 752
	return true -- 755
end -- 661
function CraftBenchPlugin.prototype.drawWoodenBenchBody(self, uiDraw, uiInkDraw, uiArt, uiGlow, bx, by, bw, bh, appear) -- 758
	uiDraw:drawRect( -- 770
		Rect(bx, by, bw, bh), -- 770
		Color( -- 770
			WOOD_BODY.r, -- 770
			WOOD_BODY.g, -- 770
			WOOD_BODY.b, -- 770
			math.floor(244 * appear + 0.5) -- 770
		), -- 770
		1.4, -- 770
		toColor(PALETTE.amberDim, 190 * appear) -- 770
	) -- 770
	uiArt:tryPlacePath( -- 771
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 771
		"cb_wood_tex", -- 771
		bx + bw * 0.5, -- 771
		by + bh * 0.5, -- 771
		bw - 4, -- 771
		bh - 12, -- 771
		{ -- 771
			anchorX = 0.5, -- 772
			anchorY = 0.5, -- 773
			color = Color(172, 132, 98, 255), -- 774
			opacity = 0.34 * appear, -- 775
			smooth = true, -- 776
			layer = 0 -- 777
		} -- 777
	) -- 777
	uiDraw:drawRect( -- 780
		Rect(bx - 8, by + bh - 10, bw + 16, 14), -- 780
		Color( -- 780
			WOOD_TOP.r, -- 780
			WOOD_TOP.g, -- 780
			WOOD_TOP.b, -- 780
			math.floor(250 * appear + 0.5) -- 780
		), -- 780
		1, -- 780
		WOOD_EDGE -- 780
	) -- 780
	uiInkDraw:drawSegment( -- 781
		Vec2(bx - 6, by + bh + 3), -- 781
		Vec2(bx + bw + 6, by + bh + 3), -- 781
		1.2, -- 781
		toColor(PALETTE.amberCore, 115 * appear) -- 781
	) -- 781
	uiDraw:drawRect( -- 783
		Rect(bx + 18, by - 26, 22, 26), -- 783
		Color( -- 783
			WOOD_DARK.r, -- 783
			WOOD_DARK.g, -- 783
			WOOD_DARK.b, -- 783
			math.floor(235 * appear + 0.5) -- 783
		) -- 783
	) -- 783
	uiDraw:drawRect( -- 784
		Rect(bx + bw - 40, by - 26, 22, 26), -- 784
		Color( -- 784
			WOOD_DARK.r, -- 784
			WOOD_DARK.g, -- 784
			WOOD_DARK.b, -- 784
			math.floor(235 * appear + 0.5) -- 784
		) -- 784
	) -- 784
	local g = 1 -- 787
	do -- 787
		g = 1 -- 788
		while g <= 4 do -- 788
			local gy = by + (bh - 50) * (g / 5) -- 789
			uiDraw:drawSegment( -- 790
				Vec2(bx + 10, gy), -- 790
				Vec2(bx + bw - 10, gy), -- 790
				0.75, -- 790
				Color( -- 790
					34, -- 790
					23, -- 790
					18, -- 790
					math.floor(92 * appear + 0.5) -- 790
				) -- 790
			) -- 790
			g = g + 1 -- 788
		end -- 788
	end -- 788
	local lx = bx + 28 -- 794
	local ly = by + bh - 24 -- 795
	uiArt:tryPlace( -- 796
		"prop_lantern", -- 796
		"cb_lantern", -- 796
		lx, -- 796
		ly, -- 796
		20, -- 796
		26, -- 796
		{opacity = 0.94 * appear, layer = 4} -- 796
	) -- 796
	local pulse = 0.88 + 0.12 * math.sin(self.animTime * 2.8) -- 797
	fillRadialGlow( -- 798
		uiGlow, -- 799
		lx + 10, -- 800
		ly - 10, -- 801
		260 * pulse, -- 802
		180 * pulse, -- 803
		Color( -- 804
			238, -- 804
			198, -- 804
			128, -- 804
			math.floor(38 * appear + 0.5) -- 804
		), -- 804
		Color(238, 180, 92, 0), -- 805
		16 -- 806
	) -- 806
end -- 758
function CraftBenchPlugin.prototype.drawTableMaterials(self, uiDraw, uiInkDraw, uiArt, ctx, bench, x, y, w, h, appear) -- 810
	uiDraw:drawRect( -- 822
		Rect(x, y, w, h), -- 822
		Color( -- 822
			26, -- 822
			20, -- 822
			17, -- 822
			math.floor(188 * appear + 0.5) -- 822
		), -- 822
		0.9, -- 822
		toColor(PALETTE.amberDim, 130 * appear) -- 822
	) -- 822
	drawFiligreeCorners( -- 823
		uiInkDraw, -- 823
		uiArt, -- 823
		"cb_mat_frame", -- 823
		x + 3, -- 823
		y + 3, -- 823
		w - 6, -- 823
		h - 6, -- 823
		PALETTE.amberDim, -- 823
		0.48 * appear, -- 823
		16, -- 823
		false, -- 823
		2 -- 823
	) -- 823
	ctx.texts:put( -- 825
		"xs", -- 825
		"案边持有", -- 825
		x + 12, -- 825
		y + h - 18, -- 825
		toColor(PALETTE.amberCore), -- 825
		0, -- 825
		0.5, -- 825
		"Left", -- 825
		1.4, -- 825
		0.92 * appear, -- 825
		0.06 -- 825
	) -- 825
	uiInkDraw:drawSegment( -- 826
		Vec2(x + 10, y + h - 32), -- 826
		Vec2(x + w - 10, y + h - 32), -- 826
		0.75, -- 826
		toColor(PALETTE.amberDim, 115 * appear) -- 826
	) -- 826
	local keys = sortedMaterialKeys(bench.inventory, bench.recipes) -- 828
	local i = 0 -- 829
	do -- 829
		i = 0 -- 830
		while i < #keys and i < 4 do -- 830
			local mat = keys[i + 1] -- 831
			local count = bench.inventory[mat] or 0 -- 832
			local isMissing = self.missingFlashT > 0.02 and __TS__ArrayIndexOf(self.missingList, mat) >= 0 -- 833
			local shake = isMissing and math.sin(self.animTime * 54) * 3.5 or 0 -- 834
			local rowY = y + h - 62 - i * 48 -- 835
			if isMissing then -- 837
				uiDraw:drawRect( -- 838
					Rect(x + 6 + shake, rowY - 18, w - 12, 38), -- 838
					toColor(PALETTE.rougeSoft, 145 * appear), -- 838
					1, -- 838
					toColor(PALETTE.crimsonCore, 220 * appear) -- 838
				) -- 838
			end -- 838
			local matClip = (mat == "bell_tally" or mat == "bell") and "pickup_bell" or (mat == "scrap" and "pickup_scrap" or (mat == "wedge" and "pickup_wedge" or (mat == "ammo" and "pickup_ammo" or "pickup_wood"))) -- 842
			local shown = math.max( -- 847
				1, -- 847
				math.min(3, count) -- 847
			) -- 847
			local t = 0 -- 848
			do -- 848
				t = 0 -- 849
				while t < shown do -- 849
					do -- 849
						local tx = x + 22 + t * 19 + shake -- 850
						local filled = t < count -- 851
						if uiArt:tryPlacePath( -- 852
							"assets/art/props_ming.clip|" .. matClip, -- 852
							(("cb_mat_" .. mat) .. "_") .. tostring(t), -- 852
							tx, -- 852
							rowY, -- 852
							20, -- 852
							20, -- 852
							{ -- 852
								anchorX = 0.5, -- 853
								anchorY = 0.5, -- 854
								preserveAspect = true, -- 855
								color = filled and Color(255, 255, 255, 255) or Color(138, 134, 128, 255), -- 856
								opacity = (filled and 0.96 or 0.34) * appear, -- 857
								layer = 3 -- 858
							} -- 858
						) then -- 858
							goto __continue118 -- 860
						end -- 860
						if mat == "bell_tally" or mat == "bell" then -- 862
							drawReloadPatternGlyph( -- 863
								uiInkDraw, -- 864
								tx, -- 865
								rowY, -- 866
								7.5, -- 867
								"echo", -- 868
								filled and PALETTE.amberCore or PALETTE.silkDim, -- 869
								(filled and 0.96 or 0.38) * appear -- 870
							) -- 870
						else -- 870
							local col = filled and PALETTE.amber or PALETTE.silkDim -- 873
							uiInkDraw:drawRect( -- 874
								Rect(tx - 4, rowY - 10, 8, 20), -- 875
								filled and toColor(col, 195 * appear) or Color(0, 0, 0, 0), -- 876
								1, -- 877
								toColor(filled and PALETTE.amberCore or PALETTE.silkDim, (filled and 230 or 120) * appear) -- 878
							) -- 878
							if filled then -- 880
								uiInkDraw:drawSegment( -- 881
									Vec2(tx - 2, rowY + 3), -- 881
									Vec2(tx + 2, rowY + 3), -- 881
									0.9, -- 881
									toColor(PALETTE.xuanInk, 185 * appear) -- 881
								) -- 881
								uiInkDraw:drawSegment( -- 882
									Vec2(tx - 2, rowY - 3), -- 882
									Vec2(tx + 2, rowY - 3), -- 882
									0.9, -- 882
									toColor(PALETTE.xuanInk, 185 * appear) -- 882
								) -- 882
							end -- 882
						end -- 882
					end -- 882
					::__continue118:: -- 882
					t = t + 1 -- 849
				end -- 849
			end -- 849
			ctx.texts:put( -- 887
				"xs", -- 888
				materialLabel(mat), -- 889
				x + 86 + shake, -- 890
				rowY + 5, -- 891
				toColor(isMissing and PALETTE.crimsonCore or PALETTE.textBright), -- 892
				0, -- 893
				0.5, -- 894
				"Left", -- 895
				0.8, -- 896
				0.95 * appear, -- 897
				0.06 -- 898
			) -- 898
			ctx.texts:put( -- 900
				"xs", -- 901
				"存 " .. tostring(count), -- 902
				x + 86 + shake, -- 903
				rowY - 11, -- 904
				toColor(isMissing and PALETTE.crimsonCore or (count > 0 and PALETTE.amberCore or PALETTE.textDim)), -- 905
				0, -- 906
				0.5, -- 907
				"Left", -- 908
				0.8, -- 909
				0.88 * appear, -- 910
				0.06 -- 911
			) -- 911
			i = i + 1 -- 830
		end -- 830
	end -- 830
	local eqName = self:resolveWeaponName(bench, bench.equippedWeapon) -- 916
	uiInkDraw:drawSegment( -- 917
		Vec2(x + 10, y + 32), -- 917
		Vec2(x + w - 10, y + 32), -- 917
		0.75, -- 917
		toColor(PALETTE.amberDim, 105 * appear) -- 917
	) -- 917
	ctx.texts:put( -- 918
		"xs", -- 918
		"现佩：" .. eqName, -- 918
		x + 12, -- 918
		y + 16, -- 918
		toColor(PALETTE.textMid), -- 918
		0, -- 918
		0.5, -- 918
		"Left", -- 918
		0.8, -- 918
		0.9 * appear, -- 918
		0.06 -- 918
	) -- 918
end -- 810
function CraftBenchPlugin.prototype.resolveWeaponName(self, bench, weaponId) -- 921
	local i = 0 -- 922
	do -- 922
		i = 0 -- 923
		while i < #bench.recipes do -- 923
			if bench.recipes[i + 1].id == weaponId then -- 924
				return bench.recipes[i + 1].name -- 925
			end -- 925
			i = i + 1 -- 923
		end -- 923
	end -- 923
	return "旧制鸟铳" -- 928
end -- 921
function CraftBenchPlugin.prototype.drawRecipeCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, bench, recipe, box, selected, appear) -- 931
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 943
	local canCraft = not recipe.crafted and #missing == 0 -- 944
	local equipped = bench.equippedWeapon == recipe.id -- 945
	local isPending = self.pendingRecipeId == recipe.id -- 946
	local highlightMissing = selected and self.missingFlashT > 0.02 and #missing > 0 -- 947
	if not uiArt:tryPlace( -- 950
		"ink_song_paper", -- 950
		"cb_card_" .. recipe.id, -- 950
		box.x + box.width * 0.5, -- 950
		box.y + box.height * 0.5, -- 950
		box.width, -- 950
		box.height, -- 950
		{opacity = (selected and 0.96 or 0.84) * appear, layer = 1} -- 950
	) then -- 950
		uiDraw:drawRect( -- 951
			box, -- 951
			toColor(PALETTE.xuanPaper, (selected and 242 or 212) * appear) -- 951
		) -- 951
	end -- 951
	local borderCol = highlightMissing and PALETTE.rouge or (selected and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 954
	drawFiligreeCorners( -- 957
		uiInkDraw, -- 957
		uiArt, -- 957
		"cb_cf_" .. recipe.id, -- 957
		box.x + 5, -- 957
		box.y + 5, -- 957
		box.width - 10, -- 957
		box.height - 10, -- 957
		borderCol, -- 957
		(selected and 0.88 or 0.46) * appear, -- 957
		18, -- 957
		true, -- 957
		2 -- 957
	) -- 957
	if selected then -- 959
		drawSilkRibbon( -- 960
			uiDraw, -- 960
			uiArt, -- 960
			"cb_sel_rib_" .. recipe.id, -- 960
			box.x + box.width * 0.5, -- 960
			box.y + box.height - 26, -- 960
			box.width - 14, -- 960
			30, -- 960
			PALETTE.amberDim, -- 960
			0.24 * appear, -- 960
			2 -- 960
		) -- 960
	end -- 960
	local topY = box.y + box.height - 26 -- 964
	drawBlossomDot( -- 965
		uiInkDraw, -- 965
		uiArt, -- 965
		"cb_dot_" .. recipe.id, -- 965
		box.x + 18, -- 965
		topY, -- 965
		selected and 11 or 7, -- 965
		selected and PALETTE.rouge or PALETTE.xuanInkSub, -- 965
		0.92 * appear, -- 965
		3 -- 965
	) -- 965
	ctx.texts:put( -- 966
		"md", -- 966
		recipe.name, -- 966
		box.x + 30, -- 966
		topY, -- 966
		toColor(PALETTE.xuanInk), -- 966
		0, -- 966
		0.5, -- 966
		"Left", -- 966
		1.6, -- 966
		0.98 * appear, -- 966
		0 -- 966
	) -- 966
	local badge = equipped and "已携" or (recipe.crafted and "已制" or (canCraft and "可制" or "缺料")) -- 968
	local badgeCol = equipped and PALETTE.rouge or (canCraft and PALETTE.xuanInk or PALETTE.rougeSoft) -- 969
	ctx.texts:put( -- 970
		"xs", -- 970
		badge, -- 970
		box.x + box.width - 14, -- 970
		topY, -- 970
		toColor(badgeCol), -- 970
		1, -- 970
		0.5, -- 970
		"Right", -- 970
		1, -- 970
		0.94 * appear, -- 970
		0 -- 970
	) -- 970
	local narrow = box.width < 195 -- 973
	local miniCx = box.x + (narrow and 36 or 46) -- 974
	local miniCy = box.y + box.height - 96 -- 975
	self:drawMiniReloadPreview( -- 976
		uiInkDraw, -- 976
		uiGlow, -- 976
		miniCx, -- 976
		miniCy, -- 976
		recipe.enhancedEffect, -- 976
		appear -- 976
	) -- 976
	local infoX = box.x + (narrow and 72 or 90) -- 979
	local effTitle = recipe.enhancedEffect == "light" and "增强 · 灯纹照亮" or (recipe.enhancedEffect == "echo" and "增强 · 铃纹回声" or "增强 · 推退") -- 980
	ctx.texts:put( -- 981
		"xs", -- 981
		effTitle, -- 981
		infoX, -- 981
		box.y + box.height - 64, -- 981
		toColor(PALETTE.rouge), -- 981
		0, -- 981
		0.5, -- 981
		"Left", -- 981
		narrow and 0.3 or 0.8, -- 981
		0.95 * appear, -- 981
		0 -- 981
	) -- 981
	local row = 0 -- 983
	for mat in pairs(recipe.cost) do -- 984
		local need = recipe.cost[mat] -- 985
		local have = bench.inventory[mat] or 0 -- 986
		local lack = not recipe.crafted and have < need -- 987
		local ry = box.y + box.height - 90 - row * 22 -- 988
		local col = lack and PALETTE.rouge or PALETTE.xuanInkSub -- 989
		local text = ((((materialLabel(mat) .. " ") .. tostring(have)) .. "/") .. tostring(need)) .. (lack and "（缺）" or "") -- 990
		ctx.texts:put( -- 991
			"xs", -- 991
			text, -- 991
			infoX, -- 991
			ry, -- 991
			toColor(col), -- 991
			0, -- 991
			0.5, -- 991
			"Left", -- 991
			0.6, -- 991
			0.94 * appear, -- 991
			0 -- 991
		) -- 991
		row = row + 1 -- 992
	end -- 992
	local weaponArtPath = recipe.enhancedEffect == "echo" and "assets/art/vfx_craft_art.clip|craft_echo_gun" or (recipe.enhancedEffect == "light" and "assets/art/vfx_craft_art.clip|craft_lantern_gun" or "assets/art/props_ming.clip|pickup_quickbelt") -- 996
	uiArt:tryPlacePath( -- 1001
		weaponArtPath, -- 1001
		"cb_wpn_art_" .. recipe.id, -- 1001
		box.x + box.width * 0.5, -- 1001
		box.y + 68, -- 1001
		math.min(box.width - 36, 126), -- 1001
		34, -- 1001
		{ -- 1001
			anchorX = 0.5, -- 1002
			anchorY = 0.5, -- 1003
			preserveAspect = true, -- 1004
			smooth = true, -- 1005
			opacity = (selected and 0.96 or 0.78) * appear, -- 1006
			layer = 3 -- 1007
		} -- 1007
	) -- 1007
	local touchArmed = ctx.input:isTouchMode() and selected and self.touchArmedIdx == self.selectedIdx -- 1011
	local btnRect = Rect(box.x + 14, box.y + 14, box.width - 28, 34) -- 1012
	local btnLabel = equipped and "已佩此铳" or (recipe.crafted and (touchArmed and "再点改佩此铳" or "改佩此铳") or (isPending and "制器中……" or (canCraft and (touchArmed and "再点确认打造" or (ctx.input:isTouchMode() and "点选预看 · 制成" or "制成并试握")) or "材料不足"))) -- 1013
	local btnBg = equipped and Color( -- 1022
		168, -- 1023
		46, -- 1023
		44, -- 1023
		math.floor(32 * appear + 0.5) -- 1023
	) or (touchArmed and (canCraft or recipe.crafted) and Color( -- 1024
		168, -- 1025
		46, -- 1025
		44, -- 1025
		math.floor(232 * appear + 0.5) -- 1025
	) or (selected and (canCraft or recipe.crafted) and Color( -- 1026
		32, -- 1027
		30, -- 1027
		32, -- 1027
		math.floor(218 * appear + 0.5) -- 1027
	) or Color( -- 1028
		32, -- 1028
		30, -- 1028
		32, -- 1028
		math.floor((highlightMissing and 42 or 24) * appear + 0.5) -- 1028
	))) -- 1028
	local btnTextCol = (touchArmed or selected) and (canCraft or recipe.crafted) and not equipped and PALETTE.xuanPaper or (highlightMissing and PALETTE.rouge or PALETTE.xuanInk) -- 1029
	uiInkDraw:drawRect( -- 1032
		btnRect, -- 1032
		btnBg, -- 1032
		touchArmed and 1.3 or 0.9, -- 1032
		toColor((touchArmed or highlightMissing) and PALETTE.rouge or PALETTE.xuanInkSub, (touchArmed and 240 or 175) * appear) -- 1032
	) -- 1032
	ctx.texts:put( -- 1033
		"sm", -- 1034
		btnLabel, -- 1035
		btnRect.x + btnRect.width * 0.5, -- 1036
		btnRect.y + btnRect.height * 0.5, -- 1037
		toColor(btnTextCol), -- 1038
		0.5, -- 1039
		0.5, -- 1040
		"Center", -- 1041
		1.6, -- 1042
		0.96 * appear, -- 1043
		0 -- 1044
	) -- 1044
end -- 931
function CraftBenchPlugin.prototype.drawMiniReloadPreview(self, uiInkDraw, uiGlow, cx, cy, effect, appear) -- 1049
	local step = 20 -- 1057
	local samplePath = effect == "light" and ({ -- 1058
		0, -- 1058
		1, -- 1058
		2, -- 1058
		5, -- 1058
		8 -- 1058
	}) or (effect == "echo" and ({ -- 1058
		0, -- 1058
		1, -- 1058
		4, -- 1058
		5, -- 1058
		8 -- 1058
	}) or ({ -- 1058
		0, -- 1058
		3, -- 1058
		6, -- 1058
		7, -- 1058
		8 -- 1058
	})) -- 1058
	local accent = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberDim or PALETTE.xuanInk) -- 1059
	uiInkDraw:drawRect( -- 1062
		Rect(cx - 32, cy - 32, 64, 64), -- 1062
		Color( -- 1062
			224, -- 1062
			218, -- 1062
			206, -- 1062
			math.floor(145 * appear + 0.5) -- 1062
		), -- 1062
		0.8, -- 1062
		toColor(PALETTE.xuanInkSub, 120 * appear) -- 1062
	) -- 1062
	local i = 0 -- 1063
	do -- 1063
		i = 0 -- 1064
		while i < #RELOAD_GRID do -- 1064
			local g = RELOAD_GRID[i + 1] -- 1065
			local nx = cx + (g.col - 1) * step -- 1066
			local ny = cy + (g.row - 1) * step -- 1067
			uiInkDraw:drawDot( -- 1068
				Vec2(nx, ny), -- 1068
				1.8, -- 1068
				toColor(PALETTE.xuanInkSub, 130 * appear) -- 1068
			) -- 1068
			i = i + 1 -- 1064
		end -- 1064
	end -- 1064
	do -- 1064
		i = 0 -- 1072
		while i < #samplePath - 1 do -- 1072
			local a = RELOAD_GRID[samplePath[i + 1] + 1] -- 1073
			local b = RELOAD_GRID[samplePath[i + 1 + 1] + 1] -- 1074
			uiInkDraw:drawSegment( -- 1075
				Vec2(cx + (a.col - 1) * step, cy + (a.row - 1) * step), -- 1076
				Vec2(cx + (b.col - 1) * step, cy + (b.row - 1) * step), -- 1077
				1.8, -- 1078
				toColor(accent, 220 * appear) -- 1079
			) -- 1079
			i = i + 1 -- 1072
		end -- 1072
	end -- 1072
	local keyNode = effect == "light" and RELOAD_GRID[3] or (effect == "echo" and RELOAD_GRID[5] or RELOAD_GRID[9]) -- 1084
	local kx = cx + (keyNode.col - 1) * step -- 1085
	local ky = cy + (keyNode.row - 1) * step -- 1086
	drawReloadPatternGlyph( -- 1087
		uiInkDraw, -- 1087
		kx, -- 1087
		ky, -- 1087
		7.5, -- 1087
		effect, -- 1087
		accent, -- 1087
		appear -- 1087
	) -- 1087
	fillRadialGlow( -- 1088
		uiGlow, -- 1088
		kx, -- 1088
		ky, -- 1088
		14, -- 1088
		14, -- 1088
		toColor(PALETTE.amberCore, 45 * appear), -- 1088
		Color(244, 234, 214, 0), -- 1088
		10 -- 1088
	) -- 1088
end -- 1049
function CraftBenchPlugin.prototype.drawHandoverOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1092
	local prog = math.max( -- 1099
		0, -- 1099
		math.min( -- 1099
			1, -- 1099
			1 - self.handoverRemaining / math.max(0.01, self.handoverDuration) -- 1099
		) -- 1099
	) -- 1099
	local fade = prog < 0.14 and prog / 0.14 or (prog > 0.84 and (1 - prog) / 0.16 or 1) -- 1100
	local cx = ctx.uiW * 0.5 -- 1101
	local cy = ctx.uiH * 0.68 -- 1102
	local w = 440 -- 1103
	local h = 112 -- 1104
	drawSilkVeil( -- 1106
		uiDraw, -- 1106
		uiArt, -- 1106
		"cb_handover_veil", -- 1106
		cx, -- 1106
		cy, -- 1106
		w + 80, -- 1106
		h + 28, -- 1106
		PALETTE.inkWash, -- 1106
		0.84 * fade, -- 1106
		0 -- 1106
	) -- 1106
	drawHairline( -- 1107
		uiInkDraw, -- 1107
		uiArt, -- 1107
		"cb_handover_top", -- 1107
		cx, -- 1107
		cy + h * 0.48, -- 1107
		w - 30, -- 1107
		PALETTE.amber, -- 1107
		0.58 * fade, -- 1107
		true, -- 1107
		2 -- 1107
	) -- 1107
	local passK = math.min(1, prog / 0.38) -- 1110
	local gripLift = prog >= 0.38 and prog < 0.74 and math.sin((prog - 0.38) / 0.36 * math.pi) * 9 or 0 -- 1111
	local releaseK = prog >= 0.74 and (prog - 0.74) / 0.26 or 0 -- 1112
	local a245 = math.floor(245 * fade + 0.5) -- 1113
	local a235 = math.floor(235 * fade + 0.5) -- 1114
	local childHandX = cx - 78 + passK * 42 - releaseK * 38 -- 1117
	local childHandY = cy - 4 + gripLift * 0.2 -- 1118
	local solHandX = cx + 82 - math.min( -- 1119
		1, -- 1119
		math.max(0, (prog - 0.18) / 0.28) -- 1119
	) * 42 -- 1119
	local solHandY = cy - 4 + gripLift -- 1120
	local gunX = prog < 0.38 and childHandX + 14 or solHandX - 8 -- 1121
	local gunY = cy + 6 + gripLift -- 1122
	local childPlaced = uiArt:tryPlacePath( -- 1124
		"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_reach", -- 1124
		"cb_ho_child", -- 1124
		childHandX, -- 1124
		childHandY - 6, -- 1124
		154, -- 1124
		68, -- 1124
		{ -- 1124
			anchorX = 0.43, -- 1125
			anchorY = 0.52, -- 1126
			facing = -1, -- 1127
			smooth = true, -- 1128
			opacity = 0.94 * fade, -- 1129
			layer = 3 -- 1130
		} -- 1130
	) -- 1130
	if not childPlaced then -- 1132
		uiInkDraw:drawPolygon( -- 1133
			{ -- 1133
				Vec2(cx - 148, cy - 22), -- 1134
				Vec2(cx - 146, cy - 8), -- 1135
				Vec2(childHandX - 10, childHandY + 4), -- 1136
				Vec2(childHandX - 10, childHandY - 6) -- 1137
			}, -- 1137
			Color(164, 78, 54, a235), -- 1138
			1, -- 1138
			Color(52, 28, 22, a235) -- 1138
		) -- 1138
		uiInkDraw:drawSegment( -- 1139
			Vec2(childHandX - 11, childHandY + 4), -- 1139
			Vec2(childHandX - 11, childHandY - 6), -- 1139
			2, -- 1139
			Color(204, 174, 122, a245) -- 1139
		) -- 1139
		uiInkDraw:drawEllipse( -- 1140
			Vec2(childHandX, childHandY - 1), -- 1140
			6.2, -- 1140
			4.4, -- 1140
			Color(238, 212, 182, a245) -- 1140
		) -- 1140
	end -- 1140
	local solPlaced = uiArt:tryPlacePath( -- 1143
		"assets/art/cutscene_cuff_rig.clip|cuff_zhou_clasp", -- 1143
		"cb_ho_zhou", -- 1143
		solHandX, -- 1143
		solHandY - 4, -- 1143
		168, -- 1143
		78, -- 1143
		{ -- 1143
			anchorX = 0.57, -- 1144
			anchorY = 0.5, -- 1145
			facing = -1, -- 1146
			smooth = true, -- 1147
			opacity = 0.96 * fade, -- 1148
			layer = 4 -- 1149
		} -- 1149
	) -- 1149
	if not solPlaced then -- 1151
		uiInkDraw:drawPolygon( -- 1152
			{ -- 1152
				Vec2(cx + 154, cy - 18), -- 1153
				Vec2(cx + 154, cy - 1), -- 1154
				Vec2(solHandX + 12, solHandY + 6), -- 1155
				Vec2(solHandX + 12, solHandY - 7) -- 1156
			}, -- 1156
			toColor(CUFF_PALETTE.indigoBase, a245), -- 1157
			1, -- 1157
			toColor(CUFF_PALETTE.indigoShadow, a245) -- 1157
		) -- 1157
		local mendCol = toColor(CUFF_PALETTE.stitchThread, a245) -- 1158
		uiInkDraw:drawSegment( -- 1159
			Vec2(solHandX + 16, solHandY - 5), -- 1159
			Vec2(solHandX + 19, solHandY + 4), -- 1159
			1.5, -- 1159
			mendCol -- 1159
		) -- 1159
		uiInkDraw:drawSegment( -- 1160
			Vec2(solHandX + 21, solHandY - 5), -- 1160
			Vec2(solHandX + 24, solHandY + 4), -- 1160
			1.5, -- 1160
			mendCol -- 1160
		) -- 1160
		uiInkDraw:drawSegment( -- 1161
			Vec2(solHandX + 26, solHandY - 5), -- 1161
			Vec2(solHandX + 29, solHandY + 4), -- 1161
			1.5, -- 1161
			mendCol -- 1161
		) -- 1161
		uiInkDraw:drawEllipse( -- 1162
			Vec2(solHandX, solHandY), -- 1162
			6.8, -- 1162
			5, -- 1162
			toColor(CUFF_PALETTE.skinBase, a245) -- 1162
		) -- 1162
	end -- 1162
	local gunClip = self.handoverEffect == "echo" and "craft_echo_gun" or "craft_lantern_gun" -- 1165
	if not uiArt:tryPlacePath( -- 1166
		"assets/art/vfx_craft_art.clip|" .. gunClip, -- 1166
		"cb_ho_gun", -- 1166
		gunX, -- 1166
		gunY, -- 1166
		170, -- 1166
		52, -- 1166
		{ -- 1166
			anchorX = 0.5, -- 1167
			anchorY = 0.5, -- 1168
			preserveAspect = true, -- 1169
			smooth = true, -- 1170
			opacity = 0.98 * fade, -- 1171
			layer = 5 -- 1172
		} -- 1172
	) then -- 1172
		uiInkDraw:drawPolygon( -- 1174
			{ -- 1174
				Vec2(gunX - 42, gunY - 8), -- 1175
				Vec2(gunX - 12, gunY - 3), -- 1176
				Vec2(gunX + 16, gunY + 1), -- 1177
				Vec2(gunX + 16, gunY + 6), -- 1178
				Vec2(gunX - 16, gunY + 3), -- 1179
				Vec2(gunX - 40, gunY + 1) -- 1180
			}, -- 1180
			Color(108, 72, 48, a245), -- 1181
			1, -- 1181
			Color(46, 30, 20, a245) -- 1181
		) -- 1181
		uiInkDraw:drawSegment( -- 1182
			Vec2(gunX - 6, gunY + 4), -- 1182
			Vec2(gunX + 56, gunY + 8), -- 1182
			2.8, -- 1182
			Color(152, 148, 138, a245) -- 1182
		) -- 1182
		uiInkDraw:drawSegment( -- 1183
			Vec2(gunX + 14, gunY + 1), -- 1183
			Vec2(gunX + 14, gunY + 8), -- 1183
			2, -- 1183
			Color(198, 166, 112, a245) -- 1183
		) -- 1183
		uiInkDraw:drawSegment( -- 1184
			Vec2(gunX + 36, gunY + 3), -- 1184
			Vec2(gunX + 36, gunY + 9), -- 1184
			1.6, -- 1184
			Color(198, 166, 112, a245) -- 1184
		) -- 1184
	end -- 1184
	drawReloadPatternGlyph( -- 1186
		uiInkDraw, -- 1186
		gunX + 2, -- 1186
		gunY + 26, -- 1186
		8.5, -- 1186
		self.handoverEffect, -- 1186
		PALETTE.amberCore, -- 1186
		fade -- 1186
	) -- 1186
	fillRadialGlow( -- 1187
		uiGlow, -- 1187
		gunX + 4, -- 1187
		gunY + 4, -- 1187
		48, -- 1187
		22, -- 1187
		toColor(PALETTE.amberCore, 52 * fade), -- 1187
		Color(244, 234, 214, 0), -- 1187
		12 -- 1187
	) -- 1187
	local caption = self.handoverDuration >= 0.8 and self.handoverWeaponName .. " 已成 · 周戍试握上手" or self.handoverWeaponName .. " 已交接佩用" -- 1189
	ctx.texts:put( -- 1192
		"xs", -- 1192
		caption, -- 1192
		cx, -- 1192
		cy - 34, -- 1192
		toColor(PALETTE.amberCore), -- 1192
		0.5, -- 1192
		0.5, -- 1192
		"Center", -- 1192
		1.4, -- 1192
		0.94 * fade, -- 1192
		0.08 -- 1192
	) -- 1192
end -- 1092
function ____exports.createCraftBenchPlugin(contract) -- 1196
	return __TS__New(____exports.CraftBenchPlugin, contract) -- 1197
end -- 1196
return ____exports -- 1196
