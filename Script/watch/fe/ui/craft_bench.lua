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
function CraftBenchPlugin.prototype.getState(self) -- 222
	local inv = {} -- 223
	local craftedIds = {} -- 224
	local equipped = "standard_gun" -- 225
	if self.lastSnapshotBench ~= nil then -- 226
		for k in pairs(self.lastSnapshotBench.inventory) do -- 227
			inv[k] = self.lastSnapshotBench.inventory[k] -- 228
		end -- 228
		local i = 0 -- 230
		do -- 230
			i = 0 -- 231
			while i < #self.lastSnapshotBench.recipes do -- 231
				if self.lastSnapshotBench.recipes[i + 1].crafted then -- 232
					craftedIds[#craftedIds + 1] = self.lastSnapshotBench.recipes[i + 1].id -- 233
				end -- 233
				i = i + 1 -- 231
			end -- 231
		end -- 231
		equipped = self.lastSnapshotBench.equippedWeapon -- 236
	end -- 236
	return { -- 238
		active = self.wasActive, -- 239
		selectedIndex = self.selectedIdx, -- 240
		pendingRecipeId = self.pendingRecipeId, -- 241
		missingFlashT = self.missingFlashT, -- 242
		missingMaterials = __TS__ArraySlice(self.missingList), -- 243
		handoverActive = self.handoverRemaining > 0, -- 244
		handoverDuration = self.handoverDuration, -- 245
		handoverRemaining = self.handoverRemaining, -- 246
		handoverWeaponId = self.handoverWeaponId, -- 247
		equippedWeapon = equipped, -- 248
		inventory = inv, -- 249
		craftedIds = craftedIds -- 250
	} -- 250
end -- 222
function CraftBenchPlugin.prototype.onBindPlay(self, _p, view) -- 254
	self.wasActive = view.craftBench.active -- 256
	self.selectedIdx = 0 -- 257
	self.animTime = 0 -- 258
	self.openAnimT = view.craftBench.active and 1 or 0 -- 259
	self.pendingRecipeId = "" -- 260
	self.pendingFirstCraftAtSubmit = not view.craftBench.firstCraftDone -- 261
	self.missingFlashT = 0 -- 262
	self.missingList = {} -- 263
	self.handoverRemaining = 0 -- 264
	self.handoverDuration = 1 -- 265
	self.handoverWeaponId = "" -- 266
	self.handoverWeaponName = "" -- 267
	self.pendingSimInput = nil -- 268
	self:syncCraftedSnapshot(view.craftBench) -- 269
	self.lastSnapshotBench = view.craftBench -- 270
	self:resetInputEdges() -- 271
end -- 254
function CraftBenchPlugin.prototype.syncCraftedSnapshot(self, bench) -- 274
	self.prevCraftedMap = {} -- 275
	local i = 0 -- 276
	do -- 276
		i = 0 -- 277
		while i < #bench.recipes do -- 277
			self.prevCraftedMap[bench.recipes[i + 1].id] = bench.recipes[i + 1].crafted -- 278
			i = i + 1 -- 277
		end -- 277
	end -- 277
end -- 274
function CraftBenchPlugin.prototype.resetInputEdges(self, _touchMode) -- 282
	if _touchMode == nil then -- 282
		_touchMode = false -- 282
	end -- 282
	self.prevLeft = false -- 283
	self.prevRight = false -- 284
end -- 282
function CraftBenchPlugin.prototype.submitIntent(self, p, intent) -- 287
	local contract = resolveRuntimeContract(self.injectedContract) -- 288
	if contract ~= nil then -- 289
		return contract:submitIntent(p, intent) -- 290
	end -- 290
	return dispatchIntentFallback(p, intent) -- 292
end -- 287
function CraftBenchPlugin.prototype.computeLayout(self, ctx, recipeCount) -- 295
	local uiW = ctx.uiW -- 302
	local uiH = ctx.uiH -- 303
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 304
	local touchMode = ctx.input:isTouchMode() -- 305
	local count = math.max(1, recipeCount) -- 306
	local wantW = count >= 3 and 840 or 692 -- 307
	local benchW = math.min(uiW - 44 - safe.left - safe.right, wantW) -- 308
	local benchH = 290 -- 309
	local soldierUiX = ctx.cam:sx(ctx.p.player.x) / ctx.uiScale -- 311
	local minX = 24 + safe.left -- 312
	local maxX = math.max(minX, uiW - benchW - 24 - safe.right) -- 313
	local benchX = count >= 3 and math.max(minX, (uiW - benchW) * 0.5) or (soldierUiX < uiW * 0.52 and maxX or minX) -- 314
	local benchY = math.max( -- 317
		46 + safe.bottom, -- 317
		math.min(uiH * 0.1 + safe.bottom, 66 + safe.bottom) -- 317
	) -- 317
	local matW = count >= 3 and 168 or 196 -- 318
	local cardsAreaX = benchX + matW + 16 -- 320
	local cardsAreaW = benchW - matW - 30 -- 321
	local gap = count >= 3 and 10 or 14 -- 322
	local cardW = (cardsAreaW - gap * (count - 1)) / count -- 323
	local cardH = benchH - 72 -- 324
	local cardY = benchY + 20 -- 325
	self.cardBoxes = {} -- 327
	local i = 0 -- 328
	do -- 328
		i = 0 -- 329
		while i < count do -- 329
			local ____self_cardBoxes_1 = self.cardBoxes -- 330
			____self_cardBoxes_1[#____self_cardBoxes_1 + 1] = Rect(cardsAreaX + i * (cardW + gap), cardY, cardW, cardH) -- 330
			i = i + 1 -- 329
		end -- 329
	end -- 329
	local closeW = touchMode and 104 or 76 -- 332
	local closeH = touchMode and 38 or 26 -- 333
	self.closeBox = Rect(benchX + benchW - closeW - 16, benchY + benchH - closeH - 10, closeW, closeH) -- 334
	return { -- 335
		benchX = benchX, -- 335
		benchY = benchY, -- 335
		benchW = benchW, -- 335
		benchH = benchH, -- 335
		matW = matW -- 335
	} -- 335
end -- 295
function CraftBenchPlugin.prototype.update(self, ctx) -- 338
	local bench = ctx.view.craftBench -- 339
	self.lastSnapshotBench = bench -- 340
	if ctx.paused then -- 343
		self:resetInputEdges(ctx.input:isTouchMode()) -- 344
		return -- 345
	end -- 345
	local udt = math.max(0, ctx.uiDt) -- 348
	self.animTime = self.animTime + udt -- 349
	if self.missingFlashT > 0 then -- 351
		self.missingFlashT = math.max(0, self.missingFlashT - udt) -- 352
	end -- 352
	if self.handoverRemaining > 0 then -- 354
		self.handoverRemaining = math.max(0, self.handoverRemaining - udt) -- 355
	end -- 355
	self:detectCraftCompletion(ctx, bench) -- 359
	local justOpened = bench.active and not self.wasActive -- 361
	if justOpened then -- 362
		self.openAnimT = 0 -- 363
		self.pendingRecipeId = "" -- 364
		self.touchArmedIdx = -1 -- 365
		self.missingFlashT = 0 -- 366
		self.missingList = {} -- 367
		self.selectedIdx = math.max( -- 368
			0, -- 368
			math.min( -- 368
				math.max(0, #bench.recipes - 1), -- 368
				self.selectedIdx -- 368
			) -- 368
		) -- 368
		self.prevLeft = ctx.input.uiHeld or ctx.input.fire.held -- 370
		self.prevRight = ctx.input.uiRightPressed -- 371
	elseif not bench.active and self.wasActive then -- 372
		self.pendingRecipeId = "" -- 373
		self.touchArmedIdx = -1 -- 374
		self.missingFlashT = 0 -- 375
	end -- 375
	self.wasActive = bench.active -- 377
	if not bench.active then -- 379
		self.pendingSimInput = nil -- 380
		return -- 381
	end -- 381
	self.openAnimT = math.min(1, self.openAnimT + udt / 0.22) -- 384
	self:computeLayout(ctx, #bench.recipes) -- 385
	self:processInputs(ctx, bench, justOpened) -- 388
end -- 338
function CraftBenchPlugin.prototype.detectCraftCompletion(self, ctx, bench) -- 391
	local newlyCrafted -- 392
	local i = 0 -- 393
	do -- 393
		i = 0 -- 394
		while i < #bench.recipes do -- 394
			local r = bench.recipes[i + 1] -- 395
			if r.crafted and self.prevCraftedMap[r.id] ~= true then -- 396
				newlyCrafted = r -- 397
			end -- 397
			self.prevCraftedMap[r.id] = r.crafted -- 399
			i = i + 1 -- 394
		end -- 394
	end -- 394
	do -- 394
		i = 0 -- 403
		while i < #ctx.events.rawEvents do -- 403
			local ename = ctx.events.rawEvents[i + 1].name -- 404
			if ename == "benchRejected" then -- 405
				self.pendingRecipeId = "" -- 406
				self.missingFlashT = 0.45 -- 407
			end -- 407
			i = i + 1 -- 403
		end -- 403
	end -- 403
	if newlyCrafted ~= nil then -- 411
		local ____temp_2 -- 412
		if self.pendingRecipeId == newlyCrafted.id then -- 412
			____temp_2 = self.pendingFirstCraftAtSubmit -- 413
		else -- 413
			____temp_2 = bench.justCraftedTimer >= 0.72 -- 414
		end -- 414
		local isFirst = ____temp_2 -- 412
		self.pendingRecipeId = "" -- 415
		self.handoverWeaponId = newlyCrafted.id -- 416
		self.handoverWeaponName = newlyCrafted.name -- 417
		self.handoverEffect = newlyCrafted.enhancedEffect -- 418
		self.handoverDuration = isFirst and 1 or 0.45 -- 419
		self.handoverRemaining = self.handoverDuration -- 420
		local hasBackendDone = false -- 422
		do -- 422
			i = 0 -- 423
			while i < #ctx.events.rawEvents do -- 423
				local ename = ctx.events.rawEvents[i + 1].name -- 424
				if ename == "craftDone" or ename == "benchCraft" then -- 425
					hasBackendDone = true -- 426
					break -- 427
				end -- 427
				i = i + 1 -- 423
			end -- 423
		end -- 423
		if not hasBackendDone then -- 430
			ctx.audio:playOnce( -- 431
				(("fe02:craft_done:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. newlyCrafted.id, -- 432
				"sfx", -- 433
				"assets/audio/combat/craft_done.wav", -- 434
				0.88, -- 435
				"craft:done:" .. newlyCrafted.id, -- 436
				ctx.p.ticks -- 437
			) -- 437
		end -- 437
	end -- 437
end -- 391
function CraftBenchPlugin.prototype.processInputs(self, ctx, bench, justOpened) -- 443
	local sim = self.pendingSimInput -- 444
	self.pendingSimInput = nil -- 445
	local touchMode = ctx.input:isTouchMode() -- 447
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 448
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 450
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 453
	local ____temp_12 -- 456
	if (sim and sim.pointerX) ~= nil then -- 456
		____temp_12 = true -- 457
	else -- 457
		local ____useUiPtr_11 -- 458
		if useUiPtr then -- 458
			____useUiPtr_11 = ctx.input.uiInside -- 458
		else -- 458
			____useUiPtr_11 = ctx.input.inside -- 458
		end -- 458
		____temp_12 = ____useUiPtr_11 -- 458
	end -- 458
	local inside = ____temp_12 -- 456
	local ____temp_15 -- 459
	if (sim and sim.click) ~= nil then -- 459
		____temp_15 = sim.click -- 460
	else -- 460
		____temp_15 = ctx.input.uiHeld or ctx.input.fire.held -- 461
	end -- 461
	local leftHeld = ____temp_15 -- 459
	local ____temp_18 -- 462
	if (sim and sim.rightClick) ~= nil then -- 462
		____temp_18 = sim.rightClick -- 463
	else -- 463
		____temp_18 = ctx.input.uiRightPressed -- 464
	end -- 464
	local rightHeld = ____temp_18 -- 462
	local ____temp_21 -- 466
	if (sim and sim.click) ~= nil then -- 466
		____temp_21 = sim.click -- 467
	else -- 467
		____temp_21 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 468
	end -- 468
	local click = ____temp_21 -- 466
	local ____temp_24 -- 469
	if (sim and sim.rightClick) ~= nil then -- 469
		____temp_24 = sim.rightClick -- 470
	else -- 470
		____temp_24 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 471
	end -- 471
	local rightClick = ____temp_24 -- 469
	self.prevLeft = leftHeld -- 472
	self.prevRight = rightHeld -- 473
	local move = 0 -- 475
	local confirm = false -- 476
	local cancel = false -- 477
	if sim ~= nil and (sim.move ~= nil or sim.confirm ~= nil or sim.cancel ~= nil) then -- 479
		move = sim.move or 0 -- 480
		confirm = sim.confirm == true -- 481
		cancel = sim.cancel == true -- 482
	else -- 482
		if ctx.input.navLeft or ctx.input.navPrevTab then -- 484
			move = move - 1 -- 484
		end -- 484
		if ctx.input.navRight or ctx.input.navNextTab then -- 485
			move = move + 1 -- 485
		end -- 485
		if ctx.input.craftConfirm or ctx.input.navConfirm then -- 486
			confirm = true -- 486
		end -- 486
		if ctx.input.craftCancel or ctx.input.navBack then -- 487
			cancel = true -- 487
		end -- 487
	end -- 487
	local ptr = Vec2(ptrX, ptrY) -- 491
	local hitClose = inside and self.closeBox:containsPoint(ptr) -- 492
	if cancel or rightClick or not justOpened and click and hitClose then -- 493
		self:submitIntent(ctx.p, {kind = "craftClose"}) -- 494
		return -- 495
	end -- 495
	local count = #bench.recipes -- 498
	if count == 0 then -- 499
		return -- 500
	end -- 500
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 503
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 504
	local pointerMoved = (sim and sim.pointerX) ~= nil or not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 505
	local hitCard = -1 -- 507
	if inside then -- 508
		local i = 0 -- 509
		do -- 509
			i = 0 -- 510
			while i < #self.cardBoxes do -- 510
				if self.cardBoxes[i + 1]:containsPoint(ptr) then -- 511
					hitCard = i -- 512
					break -- 513
				end -- 513
				i = i + 1 -- 510
			end -- 510
		end -- 510
	end -- 510
	if move ~= 0 then -- 518
		self.pointerActive = false -- 519
		self.touchArmedIdx = -1 -- 520
		self.selectedIdx = (self.selectedIdx + move + count) % count -- 521
	elseif pointerMoved and hitCard >= 0 then -- 522
		self.pointerActive = true -- 523
		self.selectedIdx = hitCard -- 524
	end -- 524
	if not justOpened and touchMode and (sim and sim.click) == nil and click and hitCard >= 0 then -- 528
		if self.touchArmedIdx ~= hitCard then -- 529
			self.selectedIdx = hitCard -- 530
			self.touchArmedIdx = hitCard -- 531
			ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.45, 0.045) -- 532
			return -- 533
		end -- 533
	end -- 533
	local triggerConfirm = confirm or click and hitCard >= 0 -- 537
	if justOpened or not triggerConfirm then -- 538
		return -- 539
	end -- 539
	if click and hitCard >= 0 then -- 541
		self.selectedIdx = hitCard -- 542
		self.touchArmedIdx = -1 -- 543
	end -- 543
	if self.handoverRemaining > 0.05 then -- 547
		return -- 548
	end -- 548
	local recipe = bench.recipes[self.selectedIdx + 1] -- 551
	if recipe == nil then -- 552
		return -- 553
	end -- 553
	if recipe.crafted then -- 556
		if bench.equippedWeapon ~= recipe.id then -- 557
			self:submitIntent(ctx.p, {kind = "craftEquip", weaponId = recipe.id}) -- 558
		end -- 558
		return -- 560
	end -- 560
	if self.pendingRecipeId == recipe.id then -- 564
		return -- 565
	end -- 565
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 569
	if #missing > 0 then -- 570
		self.missingList = missing -- 571
		self.missingFlashT = 0.55 -- 572
		ctx.audio:playOnce( -- 573
			(((("fe02:craft_lack:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(ctx.p.ticks), -- 574
			"sfx", -- 575
			"assets/audio/combat/craft_insufficient.wav", -- 576
			0.76, -- 577
			"craft:insufficient:" .. recipe.id, -- 578
			ctx.p.ticks -- 579
		) -- 579
		return -- 581
	end -- 581
	self.missingList = {} -- 584
	self.missingFlashT = 0 -- 585
	self.pendingRecipeId = recipe.id -- 586
	self.pendingFirstCraftAtSubmit = not bench.firstCraftDone -- 587
	self.requestSeq = self.requestSeq + 1 -- 588
	local requestId = (((("craft:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(self.requestSeq) -- 589
	local accepted = self:submitIntent(ctx.p, {kind = "craftSubmit", requestId = requestId, recipeId = recipe.id}) -- 590
	if not accepted then -- 595
		self.pendingRecipeId = "" -- 596
	end -- 596
end -- 443
function CraftBenchPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 600
	local bench = ctx.view.craftBench -- 607
	if not bench.active and self.handoverRemaining <= 0.01 then -- 608
		return false -- 609
	end -- 609
	if not bench.active then -- 613
		self:drawHandoverOverlay( -- 614
			uiDraw, -- 614
			uiInkDraw, -- 614
			uiArt, -- 614
			uiGlow, -- 614
			ctx -- 614
		) -- 614
		return false -- 615
	end -- 615
	local appear = math.min(1, self.openAnimT) -- 618
	local layout = self:computeLayout(ctx, #bench.recipes) -- 619
	local bx = layout.benchX -- 620
	local by = layout.benchY -- 621
	local bw = layout.benchW -- 622
	local bh = layout.benchH -- 623
	fillVGradRect( -- 626
		uiDraw, -- 627
		0, -- 628
		0, -- 629
		ctx.uiW, -- 630
		by + bh + 64, -- 631
		Color( -- 632
			12, -- 632
			10, -- 632
			10, -- 632
			math.floor(168 * appear + 0.5) -- 632
		), -- 632
		Color(12, 10, 10, 0) -- 633
	) -- 633
	self:drawWoodenBenchBody( -- 637
		uiDraw, -- 637
		uiInkDraw, -- 637
		uiArt, -- 637
		uiGlow, -- 637
		bx, -- 637
		by, -- 637
		bw, -- 637
		bh, -- 637
		appear -- 637
	) -- 637
	ctx.texts:put( -- 640
		"md", -- 640
		"安全工台 · 改制鸟铳", -- 640
		bx + 54, -- 640
		by + bh - 26, -- 640
		toColor(PALETTE.amberCore), -- 640
		0, -- 640
		0.5, -- 640
		"Left", -- 640
		2, -- 640
		0.96 * appear, -- 640
		0.08 -- 640
	) -- 640
	drawHairline( -- 641
		uiInkDraw, -- 641
		uiArt, -- 641
		"cb_head_line", -- 641
		bx + bw * 0.5, -- 641
		by + bh - 46, -- 641
		bw - 36, -- 641
		PALETTE.amberDim, -- 641
		0.55 * appear, -- 641
		false, -- 641
		2 -- 641
	) -- 641
	local hoverX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 643
	local hoverY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 644
	local closeHover = (ctx.input.uiInside or ctx.input.inside) and self.closeBox:containsPoint(Vec2(hoverX, hoverY)) -- 645
	uiInkDraw:drawRect( -- 646
		self.closeBox, -- 647
		Color( -- 648
			24, -- 648
			18, -- 648
			16, -- 648
			math.floor((closeHover and 215 or 155) * appear + 0.5) -- 648
		), -- 648
		0.9, -- 649
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 185 * appear) -- 650
	) -- 650
	local closeText = ctx.input:isGamepadMode() and getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout) .. " 收起" or "收起" -- 652
	ctx.texts:put( -- 655
		"xs", -- 656
		closeText, -- 657
		self.closeBox.x + self.closeBox.width * 0.5, -- 658
		self.closeBox.y + self.closeBox.height * 0.5, -- 659
		toColor(closeHover and PALETTE.textBright or PALETTE.textMid), -- 660
		0.5, -- 661
		0.5, -- 662
		"Center", -- 663
		1.4, -- 664
		0.95 * appear, -- 665
		0.06 -- 666
	) -- 666
	self:drawTableMaterials( -- 670
		uiDraw, -- 670
		uiInkDraw, -- 670
		uiArt, -- 670
		ctx, -- 670
		bench, -- 670
		bx + 18, -- 670
		by + 22, -- 670
		layout.matW - 14, -- 670
		bh - 76, -- 670
		appear -- 670
	) -- 670
	local i = 0 -- 673
	do -- 673
		i = 0 -- 674
		while i < #bench.recipes and i < #self.cardBoxes do -- 674
			self:drawRecipeCard( -- 675
				uiDraw, -- 676
				uiInkDraw, -- 677
				uiArt, -- 678
				uiGlow, -- 679
				ctx, -- 680
				bench, -- 681
				bench.recipes[i + 1], -- 682
				self.cardBoxes[i + 1], -- 683
				i == self.selectedIdx, -- 684
				appear -- 685
			) -- 685
			i = i + 1 -- 674
		end -- 674
	end -- 674
	if self.handoverRemaining > 0.01 then -- 690
		self:drawHandoverOverlay( -- 691
			uiDraw, -- 691
			uiInkDraw, -- 691
			uiArt, -- 691
			uiGlow, -- 691
			ctx -- 691
		) -- 691
	end -- 691
	return true -- 694
end -- 600
function CraftBenchPlugin.prototype.drawWoodenBenchBody(self, uiDraw, uiInkDraw, uiArt, uiGlow, bx, by, bw, bh, appear) -- 697
	uiDraw:drawRect( -- 709
		Rect(bx, by, bw, bh), -- 709
		Color( -- 709
			WOOD_BODY.r, -- 709
			WOOD_BODY.g, -- 709
			WOOD_BODY.b, -- 709
			math.floor(244 * appear + 0.5) -- 709
		), -- 709
		1.4, -- 709
		toColor(PALETTE.amberDim, 190 * appear) -- 709
	) -- 709
	uiArt:tryPlacePath( -- 710
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 710
		"cb_wood_tex", -- 710
		bx + bw * 0.5, -- 710
		by + bh * 0.5, -- 710
		bw - 4, -- 710
		bh - 12, -- 710
		{ -- 710
			anchorX = 0.5, -- 711
			anchorY = 0.5, -- 712
			color = Color(172, 132, 98, 255), -- 713
			opacity = 0.34 * appear, -- 714
			smooth = true, -- 715
			layer = 0 -- 716
		} -- 716
	) -- 716
	uiDraw:drawRect( -- 719
		Rect(bx - 8, by + bh - 10, bw + 16, 14), -- 719
		Color( -- 719
			WOOD_TOP.r, -- 719
			WOOD_TOP.g, -- 719
			WOOD_TOP.b, -- 719
			math.floor(250 * appear + 0.5) -- 719
		), -- 719
		1, -- 719
		WOOD_EDGE -- 719
	) -- 719
	uiInkDraw:drawSegment( -- 720
		Vec2(bx - 6, by + bh + 3), -- 720
		Vec2(bx + bw + 6, by + bh + 3), -- 720
		1.2, -- 720
		toColor(PALETTE.amberCore, 115 * appear) -- 720
	) -- 720
	uiDraw:drawRect( -- 722
		Rect(bx + 18, by - 26, 22, 26), -- 722
		Color( -- 722
			WOOD_DARK.r, -- 722
			WOOD_DARK.g, -- 722
			WOOD_DARK.b, -- 722
			math.floor(235 * appear + 0.5) -- 722
		) -- 722
	) -- 722
	uiDraw:drawRect( -- 723
		Rect(bx + bw - 40, by - 26, 22, 26), -- 723
		Color( -- 723
			WOOD_DARK.r, -- 723
			WOOD_DARK.g, -- 723
			WOOD_DARK.b, -- 723
			math.floor(235 * appear + 0.5) -- 723
		) -- 723
	) -- 723
	local g = 1 -- 726
	do -- 726
		g = 1 -- 727
		while g <= 4 do -- 727
			local gy = by + (bh - 50) * (g / 5) -- 728
			uiDraw:drawSegment( -- 729
				Vec2(bx + 10, gy), -- 729
				Vec2(bx + bw - 10, gy), -- 729
				0.75, -- 729
				Color( -- 729
					34, -- 729
					23, -- 729
					18, -- 729
					math.floor(92 * appear + 0.5) -- 729
				) -- 729
			) -- 729
			g = g + 1 -- 727
		end -- 727
	end -- 727
	local lx = bx + 28 -- 733
	local ly = by + bh - 24 -- 734
	uiArt:tryPlace( -- 735
		"prop_lantern", -- 735
		"cb_lantern", -- 735
		lx, -- 735
		ly, -- 735
		20, -- 735
		26, -- 735
		{opacity = 0.94 * appear, layer = 4} -- 735
	) -- 735
	local pulse = 0.88 + 0.12 * math.sin(self.animTime * 2.8) -- 736
	fillRadialGlow( -- 737
		uiGlow, -- 738
		lx + 10, -- 739
		ly - 10, -- 740
		260 * pulse, -- 741
		180 * pulse, -- 742
		Color( -- 743
			238, -- 743
			198, -- 743
			128, -- 743
			math.floor(38 * appear + 0.5) -- 743
		), -- 743
		Color(238, 180, 92, 0), -- 744
		16 -- 745
	) -- 745
end -- 697
function CraftBenchPlugin.prototype.drawTableMaterials(self, uiDraw, uiInkDraw, uiArt, ctx, bench, x, y, w, h, appear) -- 749
	uiDraw:drawRect( -- 761
		Rect(x, y, w, h), -- 761
		Color( -- 761
			26, -- 761
			20, -- 761
			17, -- 761
			math.floor(188 * appear + 0.5) -- 761
		), -- 761
		0.9, -- 761
		toColor(PALETTE.amberDim, 130 * appear) -- 761
	) -- 761
	drawFiligreeCorners( -- 762
		uiInkDraw, -- 762
		uiArt, -- 762
		"cb_mat_frame", -- 762
		x + 3, -- 762
		y + 3, -- 762
		w - 6, -- 762
		h - 6, -- 762
		PALETTE.amberDim, -- 762
		0.48 * appear, -- 762
		16, -- 762
		false, -- 762
		2 -- 762
	) -- 762
	ctx.texts:put( -- 764
		"xs", -- 764
		"案边持有", -- 764
		x + 12, -- 764
		y + h - 18, -- 764
		toColor(PALETTE.amberCore), -- 764
		0, -- 764
		0.5, -- 764
		"Left", -- 764
		1.4, -- 764
		0.92 * appear, -- 764
		0.06 -- 764
	) -- 764
	uiInkDraw:drawSegment( -- 765
		Vec2(x + 10, y + h - 32), -- 765
		Vec2(x + w - 10, y + h - 32), -- 765
		0.75, -- 765
		toColor(PALETTE.amberDim, 115 * appear) -- 765
	) -- 765
	local keys = sortedMaterialKeys(bench.inventory, bench.recipes) -- 767
	local i = 0 -- 768
	do -- 768
		i = 0 -- 769
		while i < #keys and i < 4 do -- 769
			local mat = keys[i + 1] -- 770
			local count = bench.inventory[mat] or 0 -- 771
			local isMissing = self.missingFlashT > 0.02 and __TS__ArrayIndexOf(self.missingList, mat) >= 0 -- 772
			local shake = isMissing and math.sin(self.animTime * 54) * 3.5 or 0 -- 773
			local rowY = y + h - 62 - i * 48 -- 774
			if isMissing then -- 776
				uiDraw:drawRect( -- 777
					Rect(x + 6 + shake, rowY - 18, w - 12, 38), -- 777
					toColor(PALETTE.rougeSoft, 145 * appear), -- 777
					1, -- 777
					toColor(PALETTE.crimsonCore, 220 * appear) -- 777
				) -- 777
			end -- 777
			local matClip = (mat == "bell_tally" or mat == "bell") and "pickup_bell" or (mat == "scrap" and "pickup_scrap" or (mat == "wedge" and "pickup_wedge" or (mat == "ammo" and "pickup_ammo" or "pickup_wood"))) -- 781
			local shown = math.max( -- 786
				1, -- 786
				math.min(3, count) -- 786
			) -- 786
			local t = 0 -- 787
			do -- 787
				t = 0 -- 788
				while t < shown do -- 788
					do -- 788
						local tx = x + 22 + t * 19 + shake -- 789
						local filled = t < count -- 790
						if uiArt:tryPlacePath( -- 791
							"assets/art/props_ming.clip|" .. matClip, -- 791
							(("cb_mat_" .. mat) .. "_") .. tostring(t), -- 791
							tx, -- 791
							rowY, -- 791
							20, -- 791
							20, -- 791
							{ -- 791
								anchorX = 0.5, -- 792
								anchorY = 0.5, -- 793
								preserveAspect = true, -- 794
								color = filled and Color(255, 255, 255, 255) or Color(138, 134, 128, 255), -- 795
								opacity = (filled and 0.96 or 0.34) * appear, -- 796
								layer = 3 -- 797
							} -- 797
						) then -- 797
							goto __continue106 -- 799
						end -- 799
						if mat == "bell_tally" or mat == "bell" then -- 801
							drawReloadPatternGlyph( -- 802
								uiInkDraw, -- 803
								tx, -- 804
								rowY, -- 805
								7.5, -- 806
								"echo", -- 807
								filled and PALETTE.amberCore or PALETTE.silkDim, -- 808
								(filled and 0.96 or 0.38) * appear -- 809
							) -- 809
						else -- 809
							local col = filled and PALETTE.amber or PALETTE.silkDim -- 812
							uiInkDraw:drawRect( -- 813
								Rect(tx - 4, rowY - 10, 8, 20), -- 814
								filled and toColor(col, 195 * appear) or Color(0, 0, 0, 0), -- 815
								1, -- 816
								toColor(filled and PALETTE.amberCore or PALETTE.silkDim, (filled and 230 or 120) * appear) -- 817
							) -- 817
							if filled then -- 819
								uiInkDraw:drawSegment( -- 820
									Vec2(tx - 2, rowY + 3), -- 820
									Vec2(tx + 2, rowY + 3), -- 820
									0.9, -- 820
									toColor(PALETTE.xuanInk, 185 * appear) -- 820
								) -- 820
								uiInkDraw:drawSegment( -- 821
									Vec2(tx - 2, rowY - 3), -- 821
									Vec2(tx + 2, rowY - 3), -- 821
									0.9, -- 821
									toColor(PALETTE.xuanInk, 185 * appear) -- 821
								) -- 821
							end -- 821
						end -- 821
					end -- 821
					::__continue106:: -- 821
					t = t + 1 -- 788
				end -- 788
			end -- 788
			ctx.texts:put( -- 826
				"xs", -- 827
				materialLabel(mat), -- 828
				x + 86 + shake, -- 829
				rowY + 5, -- 830
				toColor(isMissing and PALETTE.crimsonCore or PALETTE.textBright), -- 831
				0, -- 832
				0.5, -- 833
				"Left", -- 834
				0.8, -- 835
				0.95 * appear, -- 836
				0.06 -- 837
			) -- 837
			ctx.texts:put( -- 839
				"xs", -- 840
				"存 " .. tostring(count), -- 841
				x + 86 + shake, -- 842
				rowY - 11, -- 843
				toColor(isMissing and PALETTE.crimsonCore or (count > 0 and PALETTE.amberCore or PALETTE.textDim)), -- 844
				0, -- 845
				0.5, -- 846
				"Left", -- 847
				0.8, -- 848
				0.88 * appear, -- 849
				0.06 -- 850
			) -- 850
			i = i + 1 -- 769
		end -- 769
	end -- 769
	local eqName = self:resolveWeaponName(bench, bench.equippedWeapon) -- 855
	uiInkDraw:drawSegment( -- 856
		Vec2(x + 10, y + 32), -- 856
		Vec2(x + w - 10, y + 32), -- 856
		0.75, -- 856
		toColor(PALETTE.amberDim, 105 * appear) -- 856
	) -- 856
	ctx.texts:put( -- 857
		"xs", -- 857
		"现佩：" .. eqName, -- 857
		x + 12, -- 857
		y + 16, -- 857
		toColor(PALETTE.textMid), -- 857
		0, -- 857
		0.5, -- 857
		"Left", -- 857
		0.8, -- 857
		0.9 * appear, -- 857
		0.06 -- 857
	) -- 857
end -- 749
function CraftBenchPlugin.prototype.resolveWeaponName(self, bench, weaponId) -- 860
	local i = 0 -- 861
	do -- 861
		i = 0 -- 862
		while i < #bench.recipes do -- 862
			if bench.recipes[i + 1].id == weaponId then -- 863
				return bench.recipes[i + 1].name -- 864
			end -- 864
			i = i + 1 -- 862
		end -- 862
	end -- 862
	return "旧制鸟铳" -- 867
end -- 860
function CraftBenchPlugin.prototype.drawRecipeCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, bench, recipe, box, selected, appear) -- 870
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 882
	local canCraft = not recipe.crafted and #missing == 0 -- 883
	local equipped = bench.equippedWeapon == recipe.id -- 884
	local isPending = self.pendingRecipeId == recipe.id -- 885
	local highlightMissing = selected and self.missingFlashT > 0.02 and #missing > 0 -- 886
	if not uiArt:tryPlace( -- 889
		"ink_song_paper", -- 889
		"cb_card_" .. recipe.id, -- 889
		box.x + box.width * 0.5, -- 889
		box.y + box.height * 0.5, -- 889
		box.width, -- 889
		box.height, -- 889
		{opacity = (selected and 0.96 or 0.84) * appear, layer = 1} -- 889
	) then -- 889
		uiDraw:drawRect( -- 890
			box, -- 890
			toColor(PALETTE.xuanPaper, (selected and 242 or 212) * appear) -- 890
		) -- 890
	end -- 890
	local borderCol = highlightMissing and PALETTE.rouge or (selected and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 893
	drawFiligreeCorners( -- 896
		uiInkDraw, -- 896
		uiArt, -- 896
		"cb_cf_" .. recipe.id, -- 896
		box.x + 5, -- 896
		box.y + 5, -- 896
		box.width - 10, -- 896
		box.height - 10, -- 896
		borderCol, -- 896
		(selected and 0.88 or 0.46) * appear, -- 896
		18, -- 896
		true, -- 896
		2 -- 896
	) -- 896
	if selected then -- 898
		drawSilkRibbon( -- 899
			uiDraw, -- 899
			uiArt, -- 899
			"cb_sel_rib_" .. recipe.id, -- 899
			box.x + box.width * 0.5, -- 899
			box.y + box.height - 26, -- 899
			box.width - 14, -- 899
			30, -- 899
			PALETTE.amberDim, -- 899
			0.24 * appear, -- 899
			2 -- 899
		) -- 899
	end -- 899
	local topY = box.y + box.height - 26 -- 903
	drawBlossomDot( -- 904
		uiInkDraw, -- 904
		uiArt, -- 904
		"cb_dot_" .. recipe.id, -- 904
		box.x + 18, -- 904
		topY, -- 904
		selected and 11 or 7, -- 904
		selected and PALETTE.rouge or PALETTE.xuanInkSub, -- 904
		0.92 * appear, -- 904
		3 -- 904
	) -- 904
	ctx.texts:put( -- 905
		"md", -- 905
		recipe.name, -- 905
		box.x + 30, -- 905
		topY, -- 905
		toColor(PALETTE.xuanInk), -- 905
		0, -- 905
		0.5, -- 905
		"Left", -- 905
		1.6, -- 905
		0.98 * appear, -- 905
		0 -- 905
	) -- 905
	local badge = equipped and "已携" or (recipe.crafted and "已制" or (canCraft and "可制" or "缺料")) -- 907
	local badgeCol = equipped and PALETTE.rouge or (canCraft and PALETTE.xuanInk or PALETTE.rougeSoft) -- 908
	ctx.texts:put( -- 909
		"xs", -- 909
		badge, -- 909
		box.x + box.width - 14, -- 909
		topY, -- 909
		toColor(badgeCol), -- 909
		1, -- 909
		0.5, -- 909
		"Right", -- 909
		1, -- 909
		0.94 * appear, -- 909
		0 -- 909
	) -- 909
	local narrow = box.width < 195 -- 912
	local miniCx = box.x + (narrow and 36 or 46) -- 913
	local miniCy = box.y + box.height - 96 -- 914
	self:drawMiniReloadPreview( -- 915
		uiInkDraw, -- 915
		uiGlow, -- 915
		miniCx, -- 915
		miniCy, -- 915
		recipe.enhancedEffect, -- 915
		appear -- 915
	) -- 915
	local infoX = box.x + (narrow and 72 or 90) -- 918
	local effTitle = recipe.enhancedEffect == "light" and "增强 · 灯纹照亮" or (recipe.enhancedEffect == "echo" and "增强 · 铃纹回声" or "增强 · 推退") -- 919
	ctx.texts:put( -- 920
		"xs", -- 920
		effTitle, -- 920
		infoX, -- 920
		box.y + box.height - 64, -- 920
		toColor(PALETTE.rouge), -- 920
		0, -- 920
		0.5, -- 920
		"Left", -- 920
		narrow and 0.3 or 0.8, -- 920
		0.95 * appear, -- 920
		0 -- 920
	) -- 920
	local row = 0 -- 922
	for mat in pairs(recipe.cost) do -- 923
		local need = recipe.cost[mat] -- 924
		local have = bench.inventory[mat] or 0 -- 925
		local lack = not recipe.crafted and have < need -- 926
		local ry = box.y + box.height - 90 - row * 22 -- 927
		local col = lack and PALETTE.rouge or PALETTE.xuanInkSub -- 928
		local text = ((((materialLabel(mat) .. " ") .. tostring(have)) .. "/") .. tostring(need)) .. (lack and "（缺）" or "") -- 929
		ctx.texts:put( -- 930
			"xs", -- 930
			text, -- 930
			infoX, -- 930
			ry, -- 930
			toColor(col), -- 930
			0, -- 930
			0.5, -- 930
			"Left", -- 930
			0.6, -- 930
			0.94 * appear, -- 930
			0 -- 930
		) -- 930
		row = row + 1 -- 931
	end -- 931
	local weaponArtPath = recipe.enhancedEffect == "echo" and "assets/art/vfx_craft_art.clip|craft_echo_gun" or (recipe.enhancedEffect == "light" and "assets/art/vfx_craft_art.clip|craft_lantern_gun" or "assets/art/props_ming.clip|pickup_quickbelt") -- 935
	uiArt:tryPlacePath( -- 940
		weaponArtPath, -- 940
		"cb_wpn_art_" .. recipe.id, -- 940
		box.x + box.width * 0.5, -- 940
		box.y + 68, -- 940
		math.min(box.width - 36, 126), -- 940
		34, -- 940
		{ -- 940
			anchorX = 0.5, -- 941
			anchorY = 0.5, -- 942
			preserveAspect = true, -- 943
			smooth = true, -- 944
			opacity = (selected and 0.96 or 0.78) * appear, -- 945
			layer = 3 -- 946
		} -- 946
	) -- 946
	local touchArmed = ctx.input:isTouchMode() and selected and self.touchArmedIdx == self.selectedIdx -- 950
	local btnRect = Rect(box.x + 14, box.y + 14, box.width - 28, 34) -- 951
	local btnLabel = equipped and "已佩此铳" or (recipe.crafted and (touchArmed and "再点改佩此铳" or "改佩此铳") or (isPending and "制器中……" or (canCraft and (touchArmed and "再点确认打造" or (ctx.input:isTouchMode() and "点选预看 · 制成" or "制成并试握")) or "材料不足"))) -- 952
	local btnBg = equipped and Color( -- 961
		168, -- 962
		46, -- 962
		44, -- 962
		math.floor(32 * appear + 0.5) -- 962
	) or (touchArmed and (canCraft or recipe.crafted) and Color( -- 963
		168, -- 964
		46, -- 964
		44, -- 964
		math.floor(232 * appear + 0.5) -- 964
	) or (selected and (canCraft or recipe.crafted) and Color( -- 965
		32, -- 966
		30, -- 966
		32, -- 966
		math.floor(218 * appear + 0.5) -- 966
	) or Color( -- 967
		32, -- 967
		30, -- 967
		32, -- 967
		math.floor((highlightMissing and 42 or 24) * appear + 0.5) -- 967
	))) -- 967
	local btnTextCol = (touchArmed or selected) and (canCraft or recipe.crafted) and not equipped and PALETTE.xuanPaper or (highlightMissing and PALETTE.rouge or PALETTE.xuanInk) -- 968
	uiInkDraw:drawRect( -- 971
		btnRect, -- 971
		btnBg, -- 971
		touchArmed and 1.3 or 0.9, -- 971
		toColor((touchArmed or highlightMissing) and PALETTE.rouge or PALETTE.xuanInkSub, (touchArmed and 240 or 175) * appear) -- 971
	) -- 971
	ctx.texts:put( -- 972
		"sm", -- 973
		btnLabel, -- 974
		btnRect.x + btnRect.width * 0.5, -- 975
		btnRect.y + btnRect.height * 0.5, -- 976
		toColor(btnTextCol), -- 977
		0.5, -- 978
		0.5, -- 979
		"Center", -- 980
		1.6, -- 981
		0.96 * appear, -- 982
		0 -- 983
	) -- 983
end -- 870
function CraftBenchPlugin.prototype.drawMiniReloadPreview(self, uiInkDraw, uiGlow, cx, cy, effect, appear) -- 988
	local step = 20 -- 996
	local samplePath = effect == "light" and ({ -- 997
		0, -- 997
		1, -- 997
		2, -- 997
		5, -- 997
		8 -- 997
	}) or (effect == "echo" and ({ -- 997
		0, -- 997
		1, -- 997
		4, -- 997
		5, -- 997
		8 -- 997
	}) or ({ -- 997
		0, -- 997
		3, -- 997
		6, -- 997
		7, -- 997
		8 -- 997
	})) -- 997
	local accent = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberDim or PALETTE.xuanInk) -- 998
	uiInkDraw:drawRect( -- 1001
		Rect(cx - 32, cy - 32, 64, 64), -- 1001
		Color( -- 1001
			224, -- 1001
			218, -- 1001
			206, -- 1001
			math.floor(145 * appear + 0.5) -- 1001
		), -- 1001
		0.8, -- 1001
		toColor(PALETTE.xuanInkSub, 120 * appear) -- 1001
	) -- 1001
	local i = 0 -- 1002
	do -- 1002
		i = 0 -- 1003
		while i < #RELOAD_GRID do -- 1003
			local g = RELOAD_GRID[i + 1] -- 1004
			local nx = cx + (g.col - 1) * step -- 1005
			local ny = cy + (g.row - 1) * step -- 1006
			uiInkDraw:drawDot( -- 1007
				Vec2(nx, ny), -- 1007
				1.8, -- 1007
				toColor(PALETTE.xuanInkSub, 130 * appear) -- 1007
			) -- 1007
			i = i + 1 -- 1003
		end -- 1003
	end -- 1003
	do -- 1003
		i = 0 -- 1011
		while i < #samplePath - 1 do -- 1011
			local a = RELOAD_GRID[samplePath[i + 1] + 1] -- 1012
			local b = RELOAD_GRID[samplePath[i + 1 + 1] + 1] -- 1013
			uiInkDraw:drawSegment( -- 1014
				Vec2(cx + (a.col - 1) * step, cy + (a.row - 1) * step), -- 1015
				Vec2(cx + (b.col - 1) * step, cy + (b.row - 1) * step), -- 1016
				1.8, -- 1017
				toColor(accent, 220 * appear) -- 1018
			) -- 1018
			i = i + 1 -- 1011
		end -- 1011
	end -- 1011
	local keyNode = effect == "light" and RELOAD_GRID[3] or (effect == "echo" and RELOAD_GRID[5] or RELOAD_GRID[9]) -- 1023
	local kx = cx + (keyNode.col - 1) * step -- 1024
	local ky = cy + (keyNode.row - 1) * step -- 1025
	drawReloadPatternGlyph( -- 1026
		uiInkDraw, -- 1026
		kx, -- 1026
		ky, -- 1026
		7.5, -- 1026
		effect, -- 1026
		accent, -- 1026
		appear -- 1026
	) -- 1026
	fillRadialGlow( -- 1027
		uiGlow, -- 1027
		kx, -- 1027
		ky, -- 1027
		14, -- 1027
		14, -- 1027
		toColor(PALETTE.amberCore, 45 * appear), -- 1027
		Color(244, 234, 214, 0), -- 1027
		10 -- 1027
	) -- 1027
end -- 988
function CraftBenchPlugin.prototype.drawHandoverOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1031
	local prog = math.max( -- 1038
		0, -- 1038
		math.min( -- 1038
			1, -- 1038
			1 - self.handoverRemaining / math.max(0.01, self.handoverDuration) -- 1038
		) -- 1038
	) -- 1038
	local fade = prog < 0.14 and prog / 0.14 or (prog > 0.84 and (1 - prog) / 0.16 or 1) -- 1039
	local cx = ctx.uiW * 0.5 -- 1040
	local cy = ctx.uiH * 0.68 -- 1041
	local w = 440 -- 1042
	local h = 112 -- 1043
	drawSilkVeil( -- 1045
		uiDraw, -- 1045
		uiArt, -- 1045
		"cb_handover_veil", -- 1045
		cx, -- 1045
		cy, -- 1045
		w + 80, -- 1045
		h + 28, -- 1045
		PALETTE.inkWash, -- 1045
		0.84 * fade, -- 1045
		0 -- 1045
	) -- 1045
	drawHairline( -- 1046
		uiInkDraw, -- 1046
		uiArt, -- 1046
		"cb_handover_top", -- 1046
		cx, -- 1046
		cy + h * 0.48, -- 1046
		w - 30, -- 1046
		PALETTE.amber, -- 1046
		0.58 * fade, -- 1046
		true, -- 1046
		2 -- 1046
	) -- 1046
	local passK = math.min(1, prog / 0.38) -- 1049
	local gripLift = prog >= 0.38 and prog < 0.74 and math.sin((prog - 0.38) / 0.36 * math.pi) * 9 or 0 -- 1050
	local releaseK = prog >= 0.74 and (prog - 0.74) / 0.26 or 0 -- 1051
	local a245 = math.floor(245 * fade + 0.5) -- 1052
	local a235 = math.floor(235 * fade + 0.5) -- 1053
	local childHandX = cx - 78 + passK * 42 - releaseK * 38 -- 1056
	local childHandY = cy - 4 + gripLift * 0.2 -- 1057
	local solHandX = cx + 82 - math.min( -- 1058
		1, -- 1058
		math.max(0, (prog - 0.18) / 0.28) -- 1058
	) * 42 -- 1058
	local solHandY = cy - 4 + gripLift -- 1059
	local gunX = prog < 0.38 and childHandX + 14 or solHandX - 8 -- 1060
	local gunY = cy + 6 + gripLift -- 1061
	local childPlaced = uiArt:tryPlacePath( -- 1063
		"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_reach", -- 1063
		"cb_ho_child", -- 1063
		childHandX, -- 1063
		childHandY - 6, -- 1063
		154, -- 1063
		68, -- 1063
		{ -- 1063
			anchorX = 0.43, -- 1064
			anchorY = 0.52, -- 1065
			facing = -1, -- 1066
			smooth = true, -- 1067
			opacity = 0.94 * fade, -- 1068
			layer = 3 -- 1069
		} -- 1069
	) -- 1069
	if not childPlaced then -- 1071
		uiInkDraw:drawPolygon( -- 1072
			{ -- 1072
				Vec2(cx - 148, cy - 22), -- 1073
				Vec2(cx - 146, cy - 8), -- 1074
				Vec2(childHandX - 10, childHandY + 4), -- 1075
				Vec2(childHandX - 10, childHandY - 6) -- 1076
			}, -- 1076
			Color(164, 78, 54, a235), -- 1077
			1, -- 1077
			Color(52, 28, 22, a235) -- 1077
		) -- 1077
		uiInkDraw:drawSegment( -- 1078
			Vec2(childHandX - 11, childHandY + 4), -- 1078
			Vec2(childHandX - 11, childHandY - 6), -- 1078
			2, -- 1078
			Color(204, 174, 122, a245) -- 1078
		) -- 1078
		uiInkDraw:drawEllipse( -- 1079
			Vec2(childHandX, childHandY - 1), -- 1079
			6.2, -- 1079
			4.4, -- 1079
			Color(238, 212, 182, a245) -- 1079
		) -- 1079
	end -- 1079
	local solPlaced = uiArt:tryPlacePath( -- 1082
		"assets/art/cutscene_cuff_rig.clip|cuff_zhou_clasp", -- 1082
		"cb_ho_zhou", -- 1082
		solHandX, -- 1082
		solHandY - 4, -- 1082
		168, -- 1082
		78, -- 1082
		{ -- 1082
			anchorX = 0.57, -- 1083
			anchorY = 0.5, -- 1084
			facing = -1, -- 1085
			smooth = true, -- 1086
			opacity = 0.96 * fade, -- 1087
			layer = 4 -- 1088
		} -- 1088
	) -- 1088
	if not solPlaced then -- 1090
		uiInkDraw:drawPolygon( -- 1091
			{ -- 1091
				Vec2(cx + 154, cy - 18), -- 1092
				Vec2(cx + 154, cy - 1), -- 1093
				Vec2(solHandX + 12, solHandY + 6), -- 1094
				Vec2(solHandX + 12, solHandY - 7) -- 1095
			}, -- 1095
			toColor(CUFF_PALETTE.indigoBase, a245), -- 1096
			1, -- 1096
			toColor(CUFF_PALETTE.indigoShadow, a245) -- 1096
		) -- 1096
		local mendCol = toColor(CUFF_PALETTE.stitchThread, a245) -- 1097
		uiInkDraw:drawSegment( -- 1098
			Vec2(solHandX + 16, solHandY - 5), -- 1098
			Vec2(solHandX + 19, solHandY + 4), -- 1098
			1.5, -- 1098
			mendCol -- 1098
		) -- 1098
		uiInkDraw:drawSegment( -- 1099
			Vec2(solHandX + 21, solHandY - 5), -- 1099
			Vec2(solHandX + 24, solHandY + 4), -- 1099
			1.5, -- 1099
			mendCol -- 1099
		) -- 1099
		uiInkDraw:drawSegment( -- 1100
			Vec2(solHandX + 26, solHandY - 5), -- 1100
			Vec2(solHandX + 29, solHandY + 4), -- 1100
			1.5, -- 1100
			mendCol -- 1100
		) -- 1100
		uiInkDraw:drawEllipse( -- 1101
			Vec2(solHandX, solHandY), -- 1101
			6.8, -- 1101
			5, -- 1101
			toColor(CUFF_PALETTE.skinBase, a245) -- 1101
		) -- 1101
	end -- 1101
	local gunClip = self.handoverEffect == "echo" and "craft_echo_gun" or "craft_lantern_gun" -- 1104
	if not uiArt:tryPlacePath( -- 1105
		"assets/art/vfx_craft_art.clip|" .. gunClip, -- 1105
		"cb_ho_gun", -- 1105
		gunX, -- 1105
		gunY, -- 1105
		170, -- 1105
		52, -- 1105
		{ -- 1105
			anchorX = 0.5, -- 1106
			anchorY = 0.5, -- 1107
			preserveAspect = true, -- 1108
			smooth = true, -- 1109
			opacity = 0.98 * fade, -- 1110
			layer = 5 -- 1111
		} -- 1111
	) then -- 1111
		uiInkDraw:drawPolygon( -- 1113
			{ -- 1113
				Vec2(gunX - 42, gunY - 8), -- 1114
				Vec2(gunX - 12, gunY - 3), -- 1115
				Vec2(gunX + 16, gunY + 1), -- 1116
				Vec2(gunX + 16, gunY + 6), -- 1117
				Vec2(gunX - 16, gunY + 3), -- 1118
				Vec2(gunX - 40, gunY + 1) -- 1119
			}, -- 1119
			Color(108, 72, 48, a245), -- 1120
			1, -- 1120
			Color(46, 30, 20, a245) -- 1120
		) -- 1120
		uiInkDraw:drawSegment( -- 1121
			Vec2(gunX - 6, gunY + 4), -- 1121
			Vec2(gunX + 56, gunY + 8), -- 1121
			2.8, -- 1121
			Color(152, 148, 138, a245) -- 1121
		) -- 1121
		uiInkDraw:drawSegment( -- 1122
			Vec2(gunX + 14, gunY + 1), -- 1122
			Vec2(gunX + 14, gunY + 8), -- 1122
			2, -- 1122
			Color(198, 166, 112, a245) -- 1122
		) -- 1122
		uiInkDraw:drawSegment( -- 1123
			Vec2(gunX + 36, gunY + 3), -- 1123
			Vec2(gunX + 36, gunY + 9), -- 1123
			1.6, -- 1123
			Color(198, 166, 112, a245) -- 1123
		) -- 1123
	end -- 1123
	drawReloadPatternGlyph( -- 1125
		uiInkDraw, -- 1125
		gunX + 2, -- 1125
		gunY + 26, -- 1125
		8.5, -- 1125
		self.handoverEffect, -- 1125
		PALETTE.amberCore, -- 1125
		fade -- 1125
	) -- 1125
	fillRadialGlow( -- 1126
		uiGlow, -- 1126
		gunX + 4, -- 1126
		gunY + 4, -- 1126
		48, -- 1126
		22, -- 1126
		toColor(PALETTE.amberCore, 52 * fade), -- 1126
		Color(244, 234, 214, 0), -- 1126
		12 -- 1126
	) -- 1126
	local caption = self.handoverDuration >= 0.8 and self.handoverWeaponName .. " 已成 · 周戍试握上手" or self.handoverWeaponName .. " 已交接佩用" -- 1128
	ctx.texts:put( -- 1131
		"xs", -- 1131
		caption, -- 1131
		cx, -- 1131
		cy - 34, -- 1131
		toColor(PALETTE.amberCore), -- 1131
		0.5, -- 1131
		0.5, -- 1131
		"Center", -- 1131
		1.4, -- 1131
		0.94 * fade, -- 1131
		0.08 -- 1131
	) -- 1131
end -- 1031
function ____exports.createCraftBenchPlugin(contract) -- 1135
	return __TS__New(____exports.CraftBenchPlugin, contract) -- 1136
end -- 1135
return ____exports -- 1135
