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
	if injected ~= nil then -- 92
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
	if loaded == nil then -- 97
		return nil -- 99
	end -- 99
	local feHook = loaded["watch.fe"] -- 101
	if feHook ~= nil and type(feHook) == "table" then -- 101
		local c = feHook.contract -- 103
		if c ~= nil and type(c) == "table" then -- 103
			return c -- 105
		end -- 105
	end -- 105
	return nil -- 108
end -- 92
local function dispatchIntentFallback(p, intent) -- 111
	local rec = p -- 112
	local handler = rec.submitFeIntent -- 113
	if type(handler) == "function" then -- 113
		return handler(p, intent) ~= false -- 115
	end -- 115
	return false -- 117
end -- 111
local function collectMissingMaterials(recipe, inventory) -- 120
	local missing = {} -- 124
	for mat in pairs(recipe.cost) do -- 125
		local need = recipe.cost[mat] -- 126
		local have = inventory[mat] or 0 -- 127
		if have < need then -- 127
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
			if recipes[i + 1].cost.wood ~= nil or recipes[i + 1].cost.bell ~= nil then -- 145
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
				if not seen[k] then -- 157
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
			if not seen[k] and inventory[k] ~= nil and inventory[k] > 0 then -- 165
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
function CraftBenchPlugin.prototype.____constructor(self, contract) -- 212
	self.id = "fe-02-craft-bench" -- 175
	self.wasActive = false -- 179
	self.selectedIdx = 0 -- 180
	self.animTime = 0 -- 181
	self.openAnimT = 0 -- 182
	self.requestSeq = 0 -- 185
	self.pendingRecipeId = "" -- 186
	self.pendingFirstCraftAtSubmit = true -- 187
	self.prevCraftedMap = {} -- 188
	self.missingFlashT = 0 -- 191
	self.missingList = {} -- 192
	self.handoverRemaining = 0 -- 195
	self.handoverDuration = 1 -- 196
	self.handoverWeaponId = "" -- 197
	self.handoverWeaponName = "" -- 198
	self.handoverEffect = "light" -- 199
	self.prevLeft = false -- 202
	self.prevRight = false -- 203
	self.pointerActive = false -- 204
	self.cardBoxes = {} -- 207
	self.closeBox = Rect(0, 0, 0, 0) -- 208
	self.injectedContract = contract -- 213
end -- 212
function CraftBenchPlugin.prototype.injectInputForTest(self, sim) -- 217
	self.pendingSimInput = sim -- 218
end -- 217
function CraftBenchPlugin.prototype.getState(self) -- 221
	local inv = {} -- 222
	local craftedIds = {} -- 223
	local equipped = "standard_gun" -- 224
	if self.lastSnapshotBench ~= nil then -- 224
		for k in pairs(self.lastSnapshotBench.inventory) do -- 226
			inv[k] = self.lastSnapshotBench.inventory[k] -- 227
		end -- 227
		local i = 0 -- 229
		do -- 229
			i = 0 -- 230
			while i < #self.lastSnapshotBench.recipes do -- 230
				if self.lastSnapshotBench.recipes[i + 1].crafted then -- 230
					craftedIds[#craftedIds + 1] = self.lastSnapshotBench.recipes[i + 1].id -- 232
				end -- 232
				i = i + 1 -- 230
			end -- 230
		end -- 230
		equipped = self.lastSnapshotBench.equippedWeapon -- 235
	end -- 235
	return { -- 237
		active = self.wasActive, -- 238
		selectedIndex = self.selectedIdx, -- 239
		pendingRecipeId = self.pendingRecipeId, -- 240
		missingFlashT = self.missingFlashT, -- 241
		missingMaterials = __TS__ArraySlice(self.missingList), -- 242
		handoverActive = self.handoverRemaining > 0, -- 243
		handoverDuration = self.handoverDuration, -- 244
		handoverRemaining = self.handoverRemaining, -- 245
		handoverWeaponId = self.handoverWeaponId, -- 246
		equippedWeapon = equipped, -- 247
		inventory = inv, -- 248
		craftedIds = craftedIds -- 249
	} -- 249
end -- 221
function CraftBenchPlugin.prototype.onBindPlay(self, _p, view) -- 253
	self.wasActive = view.craftBench.active -- 255
	self.selectedIdx = 0 -- 256
	self.animTime = 0 -- 257
	self.openAnimT = view.craftBench.active and 1 or 0 -- 258
	self.pendingRecipeId = "" -- 259
	self.pendingFirstCraftAtSubmit = not view.craftBench.firstCraftDone -- 260
	self.missingFlashT = 0 -- 261
	self.missingList = {} -- 262
	self.handoverRemaining = 0 -- 263
	self.handoverDuration = 1 -- 264
	self.handoverWeaponId = "" -- 265
	self.handoverWeaponName = "" -- 266
	self.pendingSimInput = nil -- 267
	self:syncCraftedSnapshot(view.craftBench) -- 268
	self.lastSnapshotBench = view.craftBench -- 269
	self:resetInputEdges() -- 270
end -- 253
function CraftBenchPlugin.prototype.syncCraftedSnapshot(self, bench) -- 273
	self.prevCraftedMap = {} -- 274
	local i = 0 -- 275
	do -- 275
		i = 0 -- 276
		while i < #bench.recipes do -- 276
			self.prevCraftedMap[bench.recipes[i + 1].id] = bench.recipes[i + 1].crafted -- 277
			i = i + 1 -- 276
		end -- 276
	end -- 276
end -- 273
function CraftBenchPlugin.prototype.resetInputEdges(self, _touchMode) -- 281
	if _touchMode == nil then -- 281
		_touchMode = false -- 281
	end -- 281
	self.prevLeft = false -- 282
	self.prevRight = false -- 283
end -- 281
function CraftBenchPlugin.prototype.submitIntent(self, p, intent) -- 286
	local contract = resolveRuntimeContract(self.injectedContract) -- 287
	if contract ~= nil then -- 287
		return contract:submitIntent(p, intent) -- 289
	end -- 289
	return dispatchIntentFallback(p, intent) -- 291
end -- 286
function CraftBenchPlugin.prototype.computeLayout(self, ctx, recipeCount) -- 294
	local uiW = ctx.uiW -- 301
	local uiH = ctx.uiH -- 302
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 303
	local touchMode = ctx.input:isTouchMode() -- 304
	local count = math.max(1, recipeCount) -- 305
	local wantW = count >= 3 and 840 or 692 -- 306
	local benchW = math.min(uiW - 44 - safe.left - safe.right, wantW) -- 307
	local benchH = 290 -- 308
	local soldierUiX = ctx.cam:sx(ctx.p.player.x) / ctx.uiScale -- 310
	local minX = 24 + safe.left -- 311
	local maxX = math.max(minX, uiW - benchW - 24 - safe.right) -- 312
	local benchX = count >= 3 and math.max(minX, (uiW - benchW) * 0.5) or (soldierUiX < uiW * 0.52 and maxX or minX) -- 313
	local benchY = math.max( -- 316
		46 + safe.bottom, -- 316
		math.min(uiH * 0.1 + safe.bottom, 66 + safe.bottom) -- 316
	) -- 316
	local matW = count >= 3 and 168 or 196 -- 317
	local cardsAreaX = benchX + matW + 16 -- 319
	local cardsAreaW = benchW - matW - 30 -- 320
	local gap = count >= 3 and 10 or 14 -- 321
	local cardW = (cardsAreaW - gap * (count - 1)) / count -- 322
	local cardH = benchH - 72 -- 323
	local cardY = benchY + 20 -- 324
	self.cardBoxes = {} -- 326
	local i = 0 -- 327
	do -- 327
		i = 0 -- 328
		while i < count do -- 328
			local ____self_cardBoxes_1 = self.cardBoxes -- 328
			____self_cardBoxes_1[#____self_cardBoxes_1 + 1] = Rect(cardsAreaX + i * (cardW + gap), cardY, cardW, cardH) -- 329
			i = i + 1 -- 328
		end -- 328
	end -- 328
	local closeW = touchMode and 88 or 76 -- 331
	local closeH = touchMode and 32 or 26 -- 332
	self.closeBox = Rect(benchX + benchW - closeW - 16, benchY + benchH - closeH - 12, closeW, closeH) -- 333
	return { -- 334
		benchX = benchX, -- 334
		benchY = benchY, -- 334
		benchW = benchW, -- 334
		benchH = benchH, -- 334
		matW = matW -- 334
	} -- 334
end -- 294
function CraftBenchPlugin.prototype.update(self, ctx) -- 337
	local bench = ctx.view.craftBench -- 338
	self.lastSnapshotBench = bench -- 339
	if ctx.paused then -- 339
		self:resetInputEdges(ctx.input:isTouchMode()) -- 343
		return -- 344
	end -- 344
	local udt = math.max(0, ctx.uiDt) -- 347
	self.animTime = self.animTime + udt -- 348
	if self.missingFlashT > 0 then -- 348
		self.missingFlashT = math.max(0, self.missingFlashT - udt) -- 351
	end -- 351
	if self.handoverRemaining > 0 then -- 351
		self.handoverRemaining = math.max(0, self.handoverRemaining - udt) -- 354
	end -- 354
	self:detectCraftCompletion(ctx, bench) -- 358
	local justOpened = bench.active and not self.wasActive -- 360
	if justOpened then -- 360
		self.openAnimT = 0 -- 362
		self.pendingRecipeId = "" -- 363
		self.missingFlashT = 0 -- 364
		self.missingList = {} -- 365
		self.selectedIdx = math.max( -- 366
			0, -- 366
			math.min( -- 366
				math.max(0, #bench.recipes - 1), -- 366
				self.selectedIdx -- 366
			) -- 366
		) -- 366
		self.prevLeft = ctx.input.uiHeld or ctx.input.fire.held -- 368
		self.prevRight = ctx.input.uiRightPressed -- 369
	elseif not bench.active and self.wasActive then -- 369
		self.pendingRecipeId = "" -- 371
		self.missingFlashT = 0 -- 372
	end -- 372
	self.wasActive = bench.active -- 374
	if not bench.active then -- 374
		self.pendingSimInput = nil -- 377
		return -- 378
	end -- 378
	self.openAnimT = math.min(1, self.openAnimT + udt / 0.22) -- 381
	self:computeLayout(ctx, #bench.recipes) -- 382
	self:processInputs(ctx, bench, justOpened) -- 385
end -- 337
function CraftBenchPlugin.prototype.detectCraftCompletion(self, ctx, bench) -- 388
	local newlyCrafted -- 389
	local i = 0 -- 390
	do -- 390
		i = 0 -- 391
		while i < #bench.recipes do -- 391
			local r = bench.recipes[i + 1] -- 392
			if r.crafted and self.prevCraftedMap[r.id] ~= true then -- 392
				newlyCrafted = r -- 394
			end -- 394
			self.prevCraftedMap[r.id] = r.crafted -- 396
			i = i + 1 -- 391
		end -- 391
	end -- 391
	do -- 391
		i = 0 -- 400
		while i < #ctx.events.rawEvents do -- 400
			local ename = ctx.events.rawEvents[i + 1].name -- 401
			if ename == "benchRejected" then -- 401
				self.pendingRecipeId = "" -- 403
				self.missingFlashT = 0.45 -- 404
			end -- 404
			i = i + 1 -- 400
		end -- 400
	end -- 400
	if newlyCrafted ~= nil then -- 400
		local ____temp_2 -- 409
		if self.pendingRecipeId == newlyCrafted.id then -- 409
			____temp_2 = self.pendingFirstCraftAtSubmit -- 410
		else -- 410
			____temp_2 = bench.justCraftedTimer >= 0.72 -- 411
		end -- 411
		local isFirst = ____temp_2 -- 409
		self.pendingRecipeId = "" -- 412
		self.handoverWeaponId = newlyCrafted.id -- 413
		self.handoverWeaponName = newlyCrafted.name -- 414
		self.handoverEffect = newlyCrafted.enhancedEffect -- 415
		self.handoverDuration = isFirst and 1 or 0.45 -- 416
		self.handoverRemaining = self.handoverDuration -- 417
		local hasBackendDone = false -- 419
		do -- 419
			i = 0 -- 420
			while i < #ctx.events.rawEvents do -- 420
				local ename = ctx.events.rawEvents[i + 1].name -- 421
				if ename == "craftDone" or ename == "benchCraft" then -- 421
					hasBackendDone = true -- 423
					break -- 424
				end -- 424
				i = i + 1 -- 420
			end -- 420
		end -- 420
		if not hasBackendDone then -- 420
			ctx.audio:playOnce( -- 428
				(("fe02:craft_done:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. newlyCrafted.id, -- 429
				"sfx", -- 430
				"assets/audio/combat/craft_done.wav", -- 431
				0.88, -- 432
				"craft:done:" .. newlyCrafted.id, -- 433
				ctx.p.ticks -- 434
			) -- 434
		end -- 434
	end -- 434
end -- 388
function CraftBenchPlugin.prototype.processInputs(self, ctx, bench, justOpened) -- 440
	local sim = self.pendingSimInput -- 441
	self.pendingSimInput = nil -- 442
	local touchMode = ctx.input:isTouchMode() -- 444
	local useUiPtr = (sim and sim.pointerX) == nil and (ctx.input.uiHeld or ctx.input.uiPressed or ctx.input.uiReleased or touchMode and ctx.input.uiInside) -- 445
	local ptrX = (sim and sim.pointerX) ~= nil and sim.pointerX or (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 447
	local ptrY = (sim and sim.pointerY) ~= nil and sim.pointerY or (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 450
	local ____temp_12 -- 453
	if (sim and sim.pointerX) ~= nil then -- 453
		____temp_12 = true -- 454
	else -- 454
		local ____useUiPtr_11 -- 455
		if useUiPtr then -- 455
			____useUiPtr_11 = ctx.input.uiInside -- 455
		else -- 455
			____useUiPtr_11 = ctx.input.inside -- 455
		end -- 455
		____temp_12 = ____useUiPtr_11 -- 455
	end -- 455
	local inside = ____temp_12 -- 453
	local ____temp_15 -- 456
	if (sim and sim.click) ~= nil then -- 456
		____temp_15 = sim.click -- 457
	else -- 457
		____temp_15 = ctx.input.uiHeld or ctx.input.fire.held -- 458
	end -- 458
	local leftHeld = ____temp_15 -- 456
	local ____temp_18 -- 459
	if (sim and sim.rightClick) ~= nil then -- 459
		____temp_18 = sim.rightClick -- 460
	else -- 460
		____temp_18 = ctx.input.uiRightPressed -- 461
	end -- 461
	local rightHeld = ____temp_18 -- 459
	local ____temp_21 -- 463
	if (sim and sim.click) ~= nil then -- 463
		____temp_21 = sim.click -- 464
	else -- 464
		____temp_21 = ctx.input.uiPressed or leftHeld and not self.prevLeft -- 465
	end -- 465
	local click = ____temp_21 -- 463
	local ____temp_24 -- 466
	if (sim and sim.rightClick) ~= nil then -- 466
		____temp_24 = sim.rightClick -- 467
	else -- 467
		____temp_24 = ctx.input.uiRightPressed or rightHeld and not self.prevRight -- 468
	end -- 468
	local rightClick = ____temp_24 -- 466
	self.prevLeft = leftHeld -- 469
	self.prevRight = rightHeld -- 470
	local move = 0 -- 472
	local confirm = false -- 473
	local cancel = false -- 474
	if sim ~= nil and (sim.move ~= nil or sim.confirm ~= nil or sim.cancel ~= nil) then -- 474
		move = sim.move or 0 -- 477
		confirm = sim.confirm == true -- 478
		cancel = sim.cancel == true -- 479
	else -- 479
		if ctx.input.navLeft or ctx.input.navPrevTab then -- 479
			move = move - 1 -- 481
		end -- 481
		if ctx.input.navRight or ctx.input.navNextTab then -- 481
			move = move + 1 -- 482
		end -- 482
		if ctx.input.craftConfirm or ctx.input.navConfirm then -- 482
			confirm = true -- 483
		end -- 483
		if ctx.input.craftCancel or ctx.input.navBack then -- 483
			cancel = true -- 484
		end -- 484
	end -- 484
	local ptr = Vec2(ptrX, ptrY) -- 488
	local hitClose = inside and self.closeBox:containsPoint(ptr) -- 489
	if cancel or rightClick or not justOpened and click and hitClose then -- 489
		self:submitIntent(ctx.p, {kind = "craftClose"}) -- 491
		return -- 492
	end -- 492
	local count = #bench.recipes -- 495
	if count == 0 then -- 495
		return -- 497
	end -- 497
	local rawDx = useUiPtr and ctx.input.uiDx or ctx.input.mdx -- 500
	local rawDy = useUiPtr and ctx.input.uiDy or ctx.input.mdy -- 501
	local pointerMoved = (sim and sim.pointerX) ~= nil or not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= ctx.uiScale -- 502
	local hitCard = -1 -- 504
	if inside then -- 504
		local i = 0 -- 506
		do -- 506
			i = 0 -- 507
			while i < #self.cardBoxes do -- 507
				if self.cardBoxes[i + 1]:containsPoint(ptr) then -- 507
					hitCard = i -- 509
					break -- 510
				end -- 510
				i = i + 1 -- 507
			end -- 507
		end -- 507
	end -- 507
	if move ~= 0 then -- 507
		self.pointerActive = false -- 516
		self.selectedIdx = (self.selectedIdx + move + count) % count -- 517
	elseif pointerMoved and hitCard >= 0 then -- 517
		self.pointerActive = true -- 519
		self.selectedIdx = hitCard -- 520
	end -- 520
	local triggerConfirm = confirm or click and hitCard >= 0 -- 523
	if justOpened or not triggerConfirm then -- 523
		return -- 525
	end -- 525
	if click and hitCard >= 0 then -- 525
		self.selectedIdx = hitCard -- 528
	end -- 528
	if self.handoverRemaining > 0.05 then -- 528
		return -- 533
	end -- 533
	local recipe = bench.recipes[self.selectedIdx + 1] -- 536
	if recipe == nil then -- 536
		return -- 538
	end -- 538
	if recipe.crafted then -- 538
		if bench.equippedWeapon ~= recipe.id then -- 538
			self:submitIntent(ctx.p, {kind = "craftEquip", weaponId = recipe.id}) -- 543
		end -- 543
		return -- 545
	end -- 545
	if self.pendingRecipeId == recipe.id then -- 545
		return -- 550
	end -- 550
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 554
	if #missing > 0 then -- 554
		self.missingList = missing -- 556
		self.missingFlashT = 0.55 -- 557
		ctx.audio:playOnce( -- 558
			(((("fe02:craft_lack:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(ctx.p.ticks), -- 559
			"sfx", -- 560
			"assets/audio/combat/craft_insufficient.wav", -- 561
			0.76, -- 562
			"craft:insufficient:" .. recipe.id, -- 563
			ctx.p.ticks -- 564
		) -- 564
		return -- 566
	end -- 566
	self.missingList = {} -- 569
	self.missingFlashT = 0 -- 570
	self.pendingRecipeId = recipe.id -- 571
	self.pendingFirstCraftAtSubmit = not bench.firstCraftDone -- 572
	self.requestSeq = self.requestSeq + 1 -- 573
	local requestId = (((("craft:r" .. tostring(ctx.events.roomSessionId)) .. ":") .. recipe.id) .. ":") .. tostring(self.requestSeq) -- 574
	local accepted = self:submitIntent(ctx.p, {kind = "craftSubmit", requestId = requestId, recipeId = recipe.id}) -- 575
	if not accepted then -- 575
		self.pendingRecipeId = "" -- 581
	end -- 581
end -- 440
function CraftBenchPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 585
	local bench = ctx.view.craftBench -- 592
	if not bench.active and self.handoverRemaining <= 0.01 then -- 592
		return false -- 594
	end -- 594
	if not bench.active then -- 594
		self:drawHandoverOverlay( -- 599
			uiDraw, -- 599
			uiInkDraw, -- 599
			uiArt, -- 599
			uiGlow, -- 599
			ctx -- 599
		) -- 599
		return false -- 600
	end -- 600
	local appear = math.min(1, self.openAnimT) -- 603
	local layout = self:computeLayout(ctx, #bench.recipes) -- 604
	local bx = layout.benchX -- 605
	local by = layout.benchY -- 606
	local bw = layout.benchW -- 607
	local bh = layout.benchH -- 608
	fillVGradRect( -- 611
		uiDraw, -- 612
		0, -- 613
		0, -- 614
		ctx.uiW, -- 615
		by + bh + 64, -- 616
		Color( -- 617
			12, -- 617
			10, -- 617
			10, -- 617
			math.floor(168 * appear + 0.5) -- 617
		), -- 617
		Color(12, 10, 10, 0) -- 618
	) -- 618
	self:drawWoodenBenchBody( -- 622
		uiDraw, -- 622
		uiInkDraw, -- 622
		uiArt, -- 622
		uiGlow, -- 622
		bx, -- 622
		by, -- 622
		bw, -- 622
		bh, -- 622
		appear -- 622
	) -- 622
	ctx.texts:put( -- 625
		"md", -- 625
		"安全工台 · 改制鸟铳", -- 625
		bx + 54, -- 625
		by + bh - 26, -- 625
		toColor(PALETTE.amberCore), -- 625
		0, -- 625
		0.5, -- 625
		"Left", -- 625
		2, -- 625
		0.96 * appear, -- 625
		0.08 -- 625
	) -- 625
	drawHairline( -- 626
		uiInkDraw, -- 626
		uiArt, -- 626
		"cb_head_line", -- 626
		bx + bw * 0.5, -- 626
		by + bh - 46, -- 626
		bw - 36, -- 626
		PALETTE.amberDim, -- 626
		0.55 * appear, -- 626
		false, -- 626
		2 -- 626
	) -- 626
	local hoverX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 628
	local hoverY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 629
	local closeHover = (ctx.input.uiInside or ctx.input.inside) and self.closeBox:containsPoint(Vec2(hoverX, hoverY)) -- 630
	uiInkDraw:drawRect( -- 631
		self.closeBox, -- 632
		Color( -- 633
			24, -- 633
			18, -- 633
			16, -- 633
			math.floor((closeHover and 215 or 155) * appear + 0.5) -- 633
		), -- 633
		0.9, -- 634
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 185 * appear) -- 635
	) -- 635
	local closeText = ctx.input:isGamepadMode() and getActiveTarget():keyTagFor("back", "gamepad", ctx.input.gamepadLayout) .. " 收起" or "收起" -- 637
	ctx.texts:put( -- 640
		"xs", -- 641
		closeText, -- 642
		self.closeBox.x + self.closeBox.width * 0.5, -- 643
		self.closeBox.y + self.closeBox.height * 0.5, -- 644
		toColor(closeHover and PALETTE.textBright or PALETTE.textMid), -- 645
		0.5, -- 646
		0.5, -- 647
		"Center", -- 648
		1.4, -- 649
		0.95 * appear, -- 650
		0.06 -- 651
	) -- 651
	self:drawTableMaterials( -- 655
		uiDraw, -- 655
		uiInkDraw, -- 655
		uiArt, -- 655
		ctx, -- 655
		bench, -- 655
		bx + 18, -- 655
		by + 22, -- 655
		layout.matW - 14, -- 655
		bh - 76, -- 655
		appear -- 655
	) -- 655
	local i = 0 -- 658
	do -- 658
		i = 0 -- 659
		while i < #bench.recipes and i < #self.cardBoxes do -- 659
			self:drawRecipeCard( -- 660
				uiDraw, -- 661
				uiInkDraw, -- 662
				uiArt, -- 663
				uiGlow, -- 664
				ctx, -- 665
				bench, -- 666
				bench.recipes[i + 1], -- 667
				self.cardBoxes[i + 1], -- 668
				i == self.selectedIdx, -- 669
				appear -- 670
			) -- 670
			i = i + 1 -- 659
		end -- 659
	end -- 659
	if self.handoverRemaining > 0.01 then -- 659
		self:drawHandoverOverlay( -- 676
			uiDraw, -- 676
			uiInkDraw, -- 676
			uiArt, -- 676
			uiGlow, -- 676
			ctx -- 676
		) -- 676
	end -- 676
	return true -- 679
end -- 585
function CraftBenchPlugin.prototype.drawWoodenBenchBody(self, uiDraw, uiInkDraw, uiArt, uiGlow, bx, by, bw, bh, appear) -- 682
	uiDraw:drawRect( -- 694
		Rect(bx, by, bw, bh), -- 694
		Color( -- 694
			WOOD_BODY.r, -- 694
			WOOD_BODY.g, -- 694
			WOOD_BODY.b, -- 694
			math.floor(244 * appear + 0.5) -- 694
		), -- 694
		1.4, -- 694
		toColor(PALETTE.amberDim, 190 * appear) -- 694
	) -- 694
	uiArt:tryPlacePath( -- 695
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 695
		"cb_wood_tex", -- 695
		bx + bw * 0.5, -- 695
		by + bh * 0.5, -- 695
		bw - 4, -- 695
		bh - 12, -- 695
		{ -- 695
			anchorX = 0.5, -- 696
			anchorY = 0.5, -- 697
			color = Color(172, 132, 98, 255), -- 698
			opacity = 0.34 * appear, -- 699
			smooth = true, -- 700
			layer = 0 -- 701
		} -- 701
	) -- 701
	uiDraw:drawRect( -- 704
		Rect(bx - 8, by + bh - 10, bw + 16, 14), -- 704
		Color( -- 704
			WOOD_TOP.r, -- 704
			WOOD_TOP.g, -- 704
			WOOD_TOP.b, -- 704
			math.floor(250 * appear + 0.5) -- 704
		), -- 704
		1, -- 704
		WOOD_EDGE -- 704
	) -- 704
	uiInkDraw:drawSegment( -- 705
		Vec2(bx - 6, by + bh + 3), -- 705
		Vec2(bx + bw + 6, by + bh + 3), -- 705
		1.2, -- 705
		toColor(PALETTE.amberCore, 115 * appear) -- 705
	) -- 705
	uiDraw:drawRect( -- 707
		Rect(bx + 18, by - 26, 22, 26), -- 707
		Color( -- 707
			WOOD_DARK.r, -- 707
			WOOD_DARK.g, -- 707
			WOOD_DARK.b, -- 707
			math.floor(235 * appear + 0.5) -- 707
		) -- 707
	) -- 707
	uiDraw:drawRect( -- 708
		Rect(bx + bw - 40, by - 26, 22, 26), -- 708
		Color( -- 708
			WOOD_DARK.r, -- 708
			WOOD_DARK.g, -- 708
			WOOD_DARK.b, -- 708
			math.floor(235 * appear + 0.5) -- 708
		) -- 708
	) -- 708
	local g = 1 -- 711
	do -- 711
		g = 1 -- 712
		while g <= 4 do -- 712
			local gy = by + (bh - 50) * (g / 5) -- 713
			uiDraw:drawSegment( -- 714
				Vec2(bx + 10, gy), -- 714
				Vec2(bx + bw - 10, gy), -- 714
				0.75, -- 714
				Color( -- 714
					34, -- 714
					23, -- 714
					18, -- 714
					math.floor(92 * appear + 0.5) -- 714
				) -- 714
			) -- 714
			g = g + 1 -- 712
		end -- 712
	end -- 712
	local lx = bx + 28 -- 718
	local ly = by + bh - 24 -- 719
	uiArt:tryPlace( -- 720
		"prop_lantern", -- 720
		"cb_lantern", -- 720
		lx, -- 720
		ly, -- 720
		20, -- 720
		26, -- 720
		{opacity = 0.94 * appear, layer = 4} -- 720
	) -- 720
	local pulse = 0.88 + 0.12 * math.sin(self.animTime * 2.8) -- 721
	fillRadialGlow( -- 722
		uiGlow, -- 723
		lx + 10, -- 724
		ly - 10, -- 725
		260 * pulse, -- 726
		180 * pulse, -- 727
		Color( -- 728
			238, -- 728
			198, -- 728
			128, -- 728
			math.floor(38 * appear + 0.5) -- 728
		), -- 728
		Color(238, 180, 92, 0), -- 729
		16 -- 730
	) -- 730
end -- 682
function CraftBenchPlugin.prototype.drawTableMaterials(self, uiDraw, uiInkDraw, uiArt, ctx, bench, x, y, w, h, appear) -- 734
	uiDraw:drawRect( -- 746
		Rect(x, y, w, h), -- 746
		Color( -- 746
			26, -- 746
			20, -- 746
			17, -- 746
			math.floor(188 * appear + 0.5) -- 746
		), -- 746
		0.9, -- 746
		toColor(PALETTE.amberDim, 130 * appear) -- 746
	) -- 746
	drawFiligreeCorners( -- 747
		uiInkDraw, -- 747
		uiArt, -- 747
		"cb_mat_frame", -- 747
		x + 3, -- 747
		y + 3, -- 747
		w - 6, -- 747
		h - 6, -- 747
		PALETTE.amberDim, -- 747
		0.48 * appear, -- 747
		16, -- 747
		false, -- 747
		2 -- 747
	) -- 747
	ctx.texts:put( -- 749
		"xs", -- 749
		"案边持有", -- 749
		x + 12, -- 749
		y + h - 18, -- 749
		toColor(PALETTE.amberCore), -- 749
		0, -- 749
		0.5, -- 749
		"Left", -- 749
		1.4, -- 749
		0.92 * appear, -- 749
		0.06 -- 749
	) -- 749
	uiInkDraw:drawSegment( -- 750
		Vec2(x + 10, y + h - 32), -- 750
		Vec2(x + w - 10, y + h - 32), -- 750
		0.75, -- 750
		toColor(PALETTE.amberDim, 115 * appear) -- 750
	) -- 750
	local keys = sortedMaterialKeys(bench.inventory, bench.recipes) -- 752
	local i = 0 -- 753
	do -- 753
		i = 0 -- 754
		while i < #keys and i < 4 do -- 754
			local mat = keys[i + 1] -- 755
			local count = bench.inventory[mat] or 0 -- 756
			local isMissing = self.missingFlashT > 0.02 and __TS__ArrayIndexOf(self.missingList, mat) >= 0 -- 757
			local shake = isMissing and math.sin(self.animTime * 54) * 3.5 or 0 -- 758
			local rowY = y + h - 62 - i * 48 -- 759
			if isMissing then -- 759
				uiDraw:drawRect( -- 762
					Rect(x + 6 + shake, rowY - 18, w - 12, 38), -- 762
					toColor(PALETTE.rougeSoft, 145 * appear), -- 762
					1, -- 762
					toColor(PALETTE.crimsonCore, 220 * appear) -- 762
				) -- 762
			end -- 762
			local matClip = (mat == "bell_tally" or mat == "bell") and "pickup_bell" or (mat == "scrap" and "pickup_scrap" or (mat == "wedge" and "pickup_wedge" or (mat == "ammo" and "pickup_ammo" or "pickup_wood"))) -- 766
			local shown = math.max( -- 771
				1, -- 771
				math.min(3, count) -- 771
			) -- 771
			local t = 0 -- 772
			do -- 772
				t = 0 -- 773
				while t < shown do -- 773
					do -- 773
						local tx = x + 22 + t * 19 + shake -- 774
						local filled = t < count -- 775
						if uiArt:tryPlacePath( -- 775
							"assets/art/props_ming.clip|" .. matClip, -- 776
							(("cb_mat_" .. mat) .. "_") .. tostring(t), -- 776
							tx, -- 776
							rowY, -- 776
							20, -- 776
							20, -- 776
							{ -- 776
								anchorX = 0.5, -- 777
								anchorY = 0.5, -- 778
								preserveAspect = true, -- 779
								color = filled and Color(255, 255, 255, 255) or Color(138, 134, 128, 255), -- 780
								opacity = (filled and 0.96 or 0.34) * appear, -- 781
								layer = 3 -- 782
							} -- 782
						) then -- 782
							goto __continue104 -- 784
						end -- 784
						if mat == "bell_tally" or mat == "bell" then -- 784
							drawReloadPatternGlyph( -- 787
								uiInkDraw, -- 788
								tx, -- 789
								rowY, -- 790
								7.5, -- 791
								"echo", -- 792
								filled and PALETTE.amberCore or PALETTE.silkDim, -- 793
								(filled and 0.96 or 0.38) * appear -- 794
							) -- 794
						else -- 794
							local col = filled and PALETTE.amber or PALETTE.silkDim -- 797
							uiInkDraw:drawRect( -- 798
								Rect(tx - 4, rowY - 10, 8, 20), -- 799
								filled and toColor(col, 195 * appear) or Color(0, 0, 0, 0), -- 800
								1, -- 801
								toColor(filled and PALETTE.amberCore or PALETTE.silkDim, (filled and 230 or 120) * appear) -- 802
							) -- 802
							if filled then -- 802
								uiInkDraw:drawSegment( -- 805
									Vec2(tx - 2, rowY + 3), -- 805
									Vec2(tx + 2, rowY + 3), -- 805
									0.9, -- 805
									toColor(PALETTE.xuanInk, 185 * appear) -- 805
								) -- 805
								uiInkDraw:drawSegment( -- 806
									Vec2(tx - 2, rowY - 3), -- 806
									Vec2(tx + 2, rowY - 3), -- 806
									0.9, -- 806
									toColor(PALETTE.xuanInk, 185 * appear) -- 806
								) -- 806
							end -- 806
						end -- 806
					end -- 806
					::__continue104:: -- 806
					t = t + 1 -- 773
				end -- 773
			end -- 773
			ctx.texts:put( -- 811
				"xs", -- 812
				materialLabel(mat), -- 813
				x + 86 + shake, -- 814
				rowY + 5, -- 815
				toColor(isMissing and PALETTE.crimsonCore or PALETTE.textBright), -- 816
				0, -- 817
				0.5, -- 818
				"Left", -- 819
				0.8, -- 820
				0.95 * appear, -- 821
				0.06 -- 822
			) -- 822
			ctx.texts:put( -- 824
				"xs", -- 825
				"存 " .. tostring(count), -- 826
				x + 86 + shake, -- 827
				rowY - 11, -- 828
				toColor(isMissing and PALETTE.crimsonCore or (count > 0 and PALETTE.amberCore or PALETTE.textDim)), -- 829
				0, -- 830
				0.5, -- 831
				"Left", -- 832
				0.8, -- 833
				0.88 * appear, -- 834
				0.06 -- 835
			) -- 835
			i = i + 1 -- 754
		end -- 754
	end -- 754
	local eqName = self:resolveWeaponName(bench, bench.equippedWeapon) -- 840
	uiInkDraw:drawSegment( -- 841
		Vec2(x + 10, y + 32), -- 841
		Vec2(x + w - 10, y + 32), -- 841
		0.75, -- 841
		toColor(PALETTE.amberDim, 105 * appear) -- 841
	) -- 841
	ctx.texts:put( -- 842
		"xs", -- 842
		"现佩：" .. eqName, -- 842
		x + 12, -- 842
		y + 16, -- 842
		toColor(PALETTE.textMid), -- 842
		0, -- 842
		0.5, -- 842
		"Left", -- 842
		0.8, -- 842
		0.9 * appear, -- 842
		0.06 -- 842
	) -- 842
end -- 734
function CraftBenchPlugin.prototype.resolveWeaponName(self, bench, weaponId) -- 845
	local i = 0 -- 846
	do -- 846
		i = 0 -- 847
		while i < #bench.recipes do -- 847
			if bench.recipes[i + 1].id == weaponId then -- 847
				return bench.recipes[i + 1].name -- 849
			end -- 849
			i = i + 1 -- 847
		end -- 847
	end -- 847
	return "旧制鸟铳" -- 852
end -- 845
function CraftBenchPlugin.prototype.drawRecipeCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, bench, recipe, box, selected, appear) -- 855
	local missing = collectMissingMaterials(recipe, bench.inventory) -- 867
	local canCraft = not recipe.crafted and #missing == 0 -- 868
	local equipped = bench.equippedWeapon == recipe.id -- 869
	local isPending = self.pendingRecipeId == recipe.id -- 870
	local highlightMissing = selected and self.missingFlashT > 0.02 and #missing > 0 -- 871
	if not uiArt:tryPlace( -- 871
		"ink_song_paper", -- 874
		"cb_card_" .. recipe.id, -- 874
		box.x + box.width * 0.5, -- 874
		box.y + box.height * 0.5, -- 874
		box.width, -- 874
		box.height, -- 874
		{opacity = (selected and 0.96 or 0.84) * appear, layer = 1} -- 874
	) then -- 874
		uiDraw:drawRect( -- 875
			box, -- 875
			toColor(PALETTE.xuanPaper, (selected and 242 or 212) * appear) -- 875
		) -- 875
	end -- 875
	local borderCol = highlightMissing and PALETTE.rouge or (selected and PALETTE.xuanInk or PALETTE.xuanInkSub) -- 878
	drawFiligreeCorners( -- 881
		uiInkDraw, -- 881
		uiArt, -- 881
		"cb_cf_" .. recipe.id, -- 881
		box.x + 5, -- 881
		box.y + 5, -- 881
		box.width - 10, -- 881
		box.height - 10, -- 881
		borderCol, -- 881
		(selected and 0.88 or 0.46) * appear, -- 881
		18, -- 881
		true, -- 881
		2 -- 881
	) -- 881
	if selected then -- 881
		drawSilkRibbon( -- 884
			uiDraw, -- 884
			uiArt, -- 884
			"cb_sel_rib_" .. recipe.id, -- 884
			box.x + box.width * 0.5, -- 884
			box.y + box.height - 26, -- 884
			box.width - 14, -- 884
			30, -- 884
			PALETTE.amberDim, -- 884
			0.24 * appear, -- 884
			2 -- 884
		) -- 884
	end -- 884
	local topY = box.y + box.height - 26 -- 888
	drawBlossomDot( -- 889
		uiInkDraw, -- 889
		uiArt, -- 889
		"cb_dot_" .. recipe.id, -- 889
		box.x + 18, -- 889
		topY, -- 889
		selected and 11 or 7, -- 889
		selected and PALETTE.rouge or PALETTE.xuanInkSub, -- 889
		0.92 * appear, -- 889
		3 -- 889
	) -- 889
	ctx.texts:put( -- 890
		"md", -- 890
		recipe.name, -- 890
		box.x + 30, -- 890
		topY, -- 890
		toColor(PALETTE.xuanInk), -- 890
		0, -- 890
		0.5, -- 890
		"Left", -- 890
		1.6, -- 890
		0.98 * appear, -- 890
		0 -- 890
	) -- 890
	local badge = equipped and "已携" or (recipe.crafted and "已制" or (canCraft and "可制" or "缺料")) -- 892
	local badgeCol = equipped and PALETTE.rouge or (canCraft and PALETTE.xuanInk or PALETTE.rougeSoft) -- 893
	ctx.texts:put( -- 894
		"xs", -- 894
		badge, -- 894
		box.x + box.width - 14, -- 894
		topY, -- 894
		toColor(badgeCol), -- 894
		1, -- 894
		0.5, -- 894
		"Right", -- 894
		1, -- 894
		0.94 * appear, -- 894
		0 -- 894
	) -- 894
	local narrow = box.width < 195 -- 897
	local miniCx = box.x + (narrow and 36 or 46) -- 898
	local miniCy = box.y + box.height - 96 -- 899
	self:drawMiniReloadPreview( -- 900
		uiInkDraw, -- 900
		uiGlow, -- 900
		miniCx, -- 900
		miniCy, -- 900
		recipe.enhancedEffect, -- 900
		appear -- 900
	) -- 900
	local infoX = box.x + (narrow and 72 or 90) -- 903
	local effTitle = recipe.enhancedEffect == "light" and "增强 · 灯纹照亮" or (recipe.enhancedEffect == "echo" and "增强 · 铃纹回声" or "增强 · 推退") -- 904
	ctx.texts:put( -- 905
		"xs", -- 905
		effTitle, -- 905
		infoX, -- 905
		box.y + box.height - 64, -- 905
		toColor(PALETTE.rouge), -- 905
		0, -- 905
		0.5, -- 905
		"Left", -- 905
		narrow and 0.3 or 0.8, -- 905
		0.95 * appear, -- 905
		0 -- 905
	) -- 905
	local row = 0 -- 907
	for mat in pairs(recipe.cost) do -- 908
		local need = recipe.cost[mat] -- 909
		local have = bench.inventory[mat] or 0 -- 910
		local lack = not recipe.crafted and have < need -- 911
		local ry = box.y + box.height - 90 - row * 22 -- 912
		local col = lack and PALETTE.rouge or PALETTE.xuanInkSub -- 913
		local text = ((((materialLabel(mat) .. " ") .. tostring(have)) .. "/") .. tostring(need)) .. (lack and "（缺）" or "") -- 914
		ctx.texts:put( -- 915
			"xs", -- 915
			text, -- 915
			infoX, -- 915
			ry, -- 915
			toColor(col), -- 915
			0, -- 915
			0.5, -- 915
			"Left", -- 915
			0.6, -- 915
			0.94 * appear, -- 915
			0 -- 915
		) -- 915
		row = row + 1 -- 916
	end -- 916
	local weaponArtPath = recipe.enhancedEffect == "echo" and "assets/art/vfx_craft_art.clip|craft_echo_gun" or (recipe.enhancedEffect == "light" and "assets/art/vfx_craft_art.clip|craft_lantern_gun" or "assets/art/props_ming.clip|pickup_quickbelt") -- 920
	uiArt:tryPlacePath( -- 925
		weaponArtPath, -- 925
		"cb_wpn_art_" .. recipe.id, -- 925
		box.x + box.width * 0.5, -- 925
		box.y + 68, -- 925
		math.min(box.width - 36, 126), -- 925
		34, -- 925
		{ -- 925
			anchorX = 0.5, -- 926
			anchorY = 0.5, -- 927
			preserveAspect = true, -- 928
			smooth = true, -- 929
			opacity = (selected and 0.96 or 0.78) * appear, -- 930
			layer = 3 -- 931
		} -- 931
	) -- 931
	local btnRect = Rect(box.x + 14, box.y + 14, box.width - 28, 34) -- 935
	local btnLabel = equipped and "已佩此铳" or (recipe.crafted and "改佩此铳" or (isPending and "制器中……" or (canCraft and "制成并试握" or "材料不足"))) -- 936
	local btnBg = equipped and Color( -- 939
		168, -- 940
		46, -- 940
		44, -- 940
		math.floor(32 * appear + 0.5) -- 940
	) or (selected and (canCraft or recipe.crafted) and Color( -- 940
		32, -- 942
		30, -- 942
		32, -- 942
		math.floor(218 * appear + 0.5) -- 942
	) or Color( -- 942
		32, -- 943
		30, -- 943
		32, -- 943
		math.floor((highlightMissing and 42 or 24) * appear + 0.5) -- 943
	)) -- 943
	local btnTextCol = selected and (canCraft or recipe.crafted) and not equipped and PALETTE.xuanPaper or (highlightMissing and PALETTE.rouge or PALETTE.xuanInk) -- 944
	uiInkDraw:drawRect( -- 947
		btnRect, -- 947
		btnBg, -- 947
		0.9, -- 947
		toColor(highlightMissing and PALETTE.rouge or PALETTE.xuanInkSub, 175 * appear) -- 947
	) -- 947
	ctx.texts:put( -- 948
		"sm", -- 949
		btnLabel, -- 950
		btnRect.x + btnRect.width * 0.5, -- 951
		btnRect.y + btnRect.height * 0.5, -- 952
		toColor(btnTextCol), -- 953
		0.5, -- 954
		0.5, -- 955
		"Center", -- 956
		1.6, -- 957
		0.96 * appear, -- 958
		0 -- 959
	) -- 959
end -- 855
function CraftBenchPlugin.prototype.drawMiniReloadPreview(self, uiInkDraw, uiGlow, cx, cy, effect, appear) -- 964
	local step = 20 -- 972
	local samplePath = effect == "light" and ({ -- 973
		0, -- 973
		1, -- 973
		2, -- 973
		5, -- 973
		8 -- 973
	}) or (effect == "echo" and ({ -- 973
		0, -- 973
		1, -- 973
		4, -- 973
		5, -- 973
		8 -- 973
	}) or ({ -- 973
		0, -- 973
		3, -- 973
		6, -- 973
		7, -- 973
		8 -- 973
	})) -- 973
	local accent = effect == "echo" and PALETTE.rouge or (effect == "light" and PALETTE.amberDim or PALETTE.xuanInk) -- 974
	uiInkDraw:drawRect( -- 977
		Rect(cx - 32, cy - 32, 64, 64), -- 977
		Color( -- 977
			224, -- 977
			218, -- 977
			206, -- 977
			math.floor(145 * appear + 0.5) -- 977
		), -- 977
		0.8, -- 977
		toColor(PALETTE.xuanInkSub, 120 * appear) -- 977
	) -- 977
	local i = 0 -- 978
	do -- 978
		i = 0 -- 979
		while i < #RELOAD_GRID do -- 979
			local g = RELOAD_GRID[i + 1] -- 980
			local nx = cx + (g.col - 1) * step -- 981
			local ny = cy + (g.row - 1) * step -- 982
			uiInkDraw:drawDot( -- 983
				Vec2(nx, ny), -- 983
				1.8, -- 983
				toColor(PALETTE.xuanInkSub, 130 * appear) -- 983
			) -- 983
			i = i + 1 -- 979
		end -- 979
	end -- 979
	do -- 979
		i = 0 -- 987
		while i < #samplePath - 1 do -- 987
			local a = RELOAD_GRID[samplePath[i + 1] + 1] -- 988
			local b = RELOAD_GRID[samplePath[i + 1 + 1] + 1] -- 989
			uiInkDraw:drawSegment( -- 990
				Vec2(cx + (a.col - 1) * step, cy + (a.row - 1) * step), -- 991
				Vec2(cx + (b.col - 1) * step, cy + (b.row - 1) * step), -- 992
				1.8, -- 993
				toColor(accent, 220 * appear) -- 994
			) -- 994
			i = i + 1 -- 987
		end -- 987
	end -- 987
	local keyNode = effect == "light" and RELOAD_GRID[3] or (effect == "echo" and RELOAD_GRID[5] or RELOAD_GRID[9]) -- 999
	local kx = cx + (keyNode.col - 1) * step -- 1000
	local ky = cy + (keyNode.row - 1) * step -- 1001
	drawReloadPatternGlyph( -- 1002
		uiInkDraw, -- 1002
		kx, -- 1002
		ky, -- 1002
		7.5, -- 1002
		effect, -- 1002
		accent, -- 1002
		appear -- 1002
	) -- 1002
	fillRadialGlow( -- 1003
		uiGlow, -- 1003
		kx, -- 1003
		ky, -- 1003
		14, -- 1003
		14, -- 1003
		toColor(PALETTE.amberCore, 45 * appear), -- 1003
		Color(244, 234, 214, 0), -- 1003
		10 -- 1003
	) -- 1003
end -- 964
function CraftBenchPlugin.prototype.drawHandoverOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1007
	local prog = math.max( -- 1014
		0, -- 1014
		math.min( -- 1014
			1, -- 1014
			1 - self.handoverRemaining / math.max(0.01, self.handoverDuration) -- 1014
		) -- 1014
	) -- 1014
	local fade = prog < 0.14 and prog / 0.14 or (prog > 0.84 and (1 - prog) / 0.16 or 1) -- 1015
	local cx = ctx.uiW * 0.5 -- 1016
	local cy = ctx.uiH * 0.68 -- 1017
	local w = 440 -- 1018
	local h = 112 -- 1019
	drawSilkVeil( -- 1021
		uiDraw, -- 1021
		uiArt, -- 1021
		"cb_handover_veil", -- 1021
		cx, -- 1021
		cy, -- 1021
		w + 80, -- 1021
		h + 28, -- 1021
		PALETTE.inkWash, -- 1021
		0.84 * fade, -- 1021
		0 -- 1021
	) -- 1021
	drawHairline( -- 1022
		uiInkDraw, -- 1022
		uiArt, -- 1022
		"cb_handover_top", -- 1022
		cx, -- 1022
		cy + h * 0.48, -- 1022
		w - 30, -- 1022
		PALETTE.amber, -- 1022
		0.58 * fade, -- 1022
		true, -- 1022
		2 -- 1022
	) -- 1022
	local passK = math.min(1, prog / 0.38) -- 1025
	local gripLift = prog >= 0.38 and prog < 0.74 and math.sin((prog - 0.38) / 0.36 * math.pi) * 9 or 0 -- 1026
	local releaseK = prog >= 0.74 and (prog - 0.74) / 0.26 or 0 -- 1027
	local a245 = math.floor(245 * fade + 0.5) -- 1028
	local a235 = math.floor(235 * fade + 0.5) -- 1029
	local childHandX = cx - 78 + passK * 42 - releaseK * 38 -- 1032
	local childHandY = cy - 4 + gripLift * 0.2 -- 1033
	local solHandX = cx + 82 - math.min( -- 1034
		1, -- 1034
		math.max(0, (prog - 0.18) / 0.28) -- 1034
	) * 42 -- 1034
	local solHandY = cy - 4 + gripLift -- 1035
	local gunX = prog < 0.38 and childHandX + 14 or solHandX - 8 -- 1036
	local gunY = cy + 6 + gripLift -- 1037
	local childPlaced = uiArt:tryPlacePath( -- 1039
		"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_reach", -- 1039
		"cb_ho_child", -- 1039
		childHandX, -- 1039
		childHandY - 6, -- 1039
		154, -- 1039
		68, -- 1039
		{ -- 1039
			anchorX = 0.43, -- 1040
			anchorY = 0.52, -- 1041
			facing = -1, -- 1042
			smooth = true, -- 1043
			opacity = 0.94 * fade, -- 1044
			layer = 3 -- 1045
		} -- 1045
	) -- 1045
	if not childPlaced then -- 1045
		uiInkDraw:drawPolygon( -- 1048
			{ -- 1048
				Vec2(cx - 148, cy - 22), -- 1049
				Vec2(cx - 146, cy - 8), -- 1050
				Vec2(childHandX - 10, childHandY + 4), -- 1051
				Vec2(childHandX - 10, childHandY - 6) -- 1052
			}, -- 1052
			Color(164, 78, 54, a235), -- 1053
			1, -- 1053
			Color(52, 28, 22, a235) -- 1053
		) -- 1053
		uiInkDraw:drawSegment( -- 1054
			Vec2(childHandX - 11, childHandY + 4), -- 1054
			Vec2(childHandX - 11, childHandY - 6), -- 1054
			2, -- 1054
			Color(204, 174, 122, a245) -- 1054
		) -- 1054
		uiInkDraw:drawEllipse( -- 1055
			Vec2(childHandX, childHandY - 1), -- 1055
			6.2, -- 1055
			4.4, -- 1055
			Color(238, 212, 182, a245) -- 1055
		) -- 1055
	end -- 1055
	local solPlaced = uiArt:tryPlacePath( -- 1058
		"assets/art/cutscene_cuff_rig.clip|cuff_zhou_clasp", -- 1058
		"cb_ho_zhou", -- 1058
		solHandX, -- 1058
		solHandY - 4, -- 1058
		168, -- 1058
		78, -- 1058
		{ -- 1058
			anchorX = 0.57, -- 1059
			anchorY = 0.5, -- 1060
			facing = -1, -- 1061
			smooth = true, -- 1062
			opacity = 0.96 * fade, -- 1063
			layer = 4 -- 1064
		} -- 1064
	) -- 1064
	if not solPlaced then -- 1064
		uiInkDraw:drawPolygon( -- 1067
			{ -- 1067
				Vec2(cx + 154, cy - 18), -- 1068
				Vec2(cx + 154, cy - 1), -- 1069
				Vec2(solHandX + 12, solHandY + 6), -- 1070
				Vec2(solHandX + 12, solHandY - 7) -- 1071
			}, -- 1071
			toColor(CUFF_PALETTE.indigoBase, a245), -- 1072
			1, -- 1072
			toColor(CUFF_PALETTE.indigoShadow, a245) -- 1072
		) -- 1072
		local mendCol = toColor(CUFF_PALETTE.stitchThread, a245) -- 1073
		uiInkDraw:drawSegment( -- 1074
			Vec2(solHandX + 16, solHandY - 5), -- 1074
			Vec2(solHandX + 19, solHandY + 4), -- 1074
			1.5, -- 1074
			mendCol -- 1074
		) -- 1074
		uiInkDraw:drawSegment( -- 1075
			Vec2(solHandX + 21, solHandY - 5), -- 1075
			Vec2(solHandX + 24, solHandY + 4), -- 1075
			1.5, -- 1075
			mendCol -- 1075
		) -- 1075
		uiInkDraw:drawSegment( -- 1076
			Vec2(solHandX + 26, solHandY - 5), -- 1076
			Vec2(solHandX + 29, solHandY + 4), -- 1076
			1.5, -- 1076
			mendCol -- 1076
		) -- 1076
		uiInkDraw:drawEllipse( -- 1077
			Vec2(solHandX, solHandY), -- 1077
			6.8, -- 1077
			5, -- 1077
			toColor(CUFF_PALETTE.skinBase, a245) -- 1077
		) -- 1077
	end -- 1077
	local gunClip = self.handoverEffect == "echo" and "craft_echo_gun" or "craft_lantern_gun" -- 1080
	if not uiArt:tryPlacePath( -- 1080
		"assets/art/vfx_craft_art.clip|" .. gunClip, -- 1081
		"cb_ho_gun", -- 1081
		gunX, -- 1081
		gunY, -- 1081
		170, -- 1081
		52, -- 1081
		{ -- 1081
			anchorX = 0.5, -- 1082
			anchorY = 0.5, -- 1083
			preserveAspect = true, -- 1084
			smooth = true, -- 1085
			opacity = 0.98 * fade, -- 1086
			layer = 5 -- 1087
		} -- 1087
	) then -- 1087
		uiInkDraw:drawPolygon( -- 1089
			{ -- 1089
				Vec2(gunX - 42, gunY - 8), -- 1090
				Vec2(gunX - 12, gunY - 3), -- 1091
				Vec2(gunX + 16, gunY + 1), -- 1092
				Vec2(gunX + 16, gunY + 6), -- 1093
				Vec2(gunX - 16, gunY + 3), -- 1094
				Vec2(gunX - 40, gunY + 1) -- 1095
			}, -- 1095
			Color(108, 72, 48, a245), -- 1096
			1, -- 1096
			Color(46, 30, 20, a245) -- 1096
		) -- 1096
		uiInkDraw:drawSegment( -- 1097
			Vec2(gunX - 6, gunY + 4), -- 1097
			Vec2(gunX + 56, gunY + 8), -- 1097
			2.8, -- 1097
			Color(152, 148, 138, a245) -- 1097
		) -- 1097
		uiInkDraw:drawSegment( -- 1098
			Vec2(gunX + 14, gunY + 1), -- 1098
			Vec2(gunX + 14, gunY + 8), -- 1098
			2, -- 1098
			Color(198, 166, 112, a245) -- 1098
		) -- 1098
		uiInkDraw:drawSegment( -- 1099
			Vec2(gunX + 36, gunY + 3), -- 1099
			Vec2(gunX + 36, gunY + 9), -- 1099
			1.6, -- 1099
			Color(198, 166, 112, a245) -- 1099
		) -- 1099
	end -- 1099
	drawReloadPatternGlyph( -- 1101
		uiInkDraw, -- 1101
		gunX + 2, -- 1101
		gunY + 26, -- 1101
		8.5, -- 1101
		self.handoverEffect, -- 1101
		PALETTE.amberCore, -- 1101
		fade -- 1101
	) -- 1101
	fillRadialGlow( -- 1102
		uiGlow, -- 1102
		gunX + 4, -- 1102
		gunY + 4, -- 1102
		48, -- 1102
		22, -- 1102
		toColor(PALETTE.amberCore, 52 * fade), -- 1102
		Color(244, 234, 214, 0), -- 1102
		12 -- 1102
	) -- 1102
	local caption = self.handoverDuration >= 0.8 and self.handoverWeaponName .. " 已成 · 周戍试握上手" or self.handoverWeaponName .. " 已交接佩用" -- 1104
	ctx.texts:put( -- 1107
		"xs", -- 1107
		caption, -- 1107
		cx, -- 1107
		cy - 34, -- 1107
		toColor(PALETTE.amberCore), -- 1107
		0.5, -- 1107
		0.5, -- 1107
		"Center", -- 1107
		1.4, -- 1107
		0.94 * fade, -- 1107
		0.08 -- 1107
	) -- 1107
end -- 1007
function ____exports.createCraftBenchPlugin(contract) -- 1111
	return __TS__New(____exports.CraftBenchPlugin, contract) -- 1112
end -- 1111
return ____exports -- 1111