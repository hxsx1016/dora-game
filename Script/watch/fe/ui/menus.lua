-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local App = ____Dora.App -- 11
local Color = ____Dora.Color -- 11
local Rect = ____Dora.Rect -- 11
local Vec2 = ____Dora.Vec2 -- 11
local ____rooms = require("Script.watch.rooms") -- 12
local ROOMS = ____rooms.ROOMS -- 12
local ____save = require("Script.watch.save") -- 16
local formatPlayDuration = ____save.formatPlayDuration -- 19
local formatSavedAt = ____save.formatSavedAt -- 20
local listSaveSlots = ____save.listSaveSlots -- 21
local ____platform = require("Script.watch.platform") -- 23
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 25
local canQuitApp = ____platform.canQuitApp -- 26
local canToggleFullscreen = ____platform.canToggleFullscreen -- 27
local getReleaseConfig = ____platform.getReleaseConfig -- 28
local ____target = require("Script.watch.target") -- 30
local getActiveTarget = ____target.getActiveTarget -- 30
local ____dialogues = require("Script.watch.dialogues") -- 31
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS -- 31
local ____theme = require("Script.watch.fe.theme") -- 35
local PALETTE = ____theme.PALETTE -- 36
local drawBlossomDot = ____theme.drawBlossomDot -- 37
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 38
local drawHairline = ____theme.drawHairline -- 39
local drawLoneSeal = ____theme.drawLoneSeal -- 40
local drawMistCurve = ____theme.drawMistCurve -- 41
local drawSilkKeycap = ____theme.drawSilkKeycap -- 42
local drawSilkRibbon = ____theme.drawSilkRibbon -- 43
local drawSilkVeil = ____theme.drawSilkVeil -- 44
local fillHGradRect = ____theme.fillHGradRect -- 45
local fillRadialGlow = ____theme.fillRadialGlow -- 46
local fillVGradRect = ____theme.fillVGradRect -- 47
local themeOf = ____theme.themeOf -- 48
local toColor = ____theme.toColor -- 49
local visualTextWidth = ____theme.visualTextWidth -- 50
local TITLE_ITEMS = { -- 87
	{id = "start", zh = "开始游戏"}, -- 88
	{id = "chapters", zh = "选择章节"}, -- 89
	{id = "controls", zh = "操作说明"}, -- 90
	{id = "saves", zh = "读取存档"}, -- 91
	{id = "settings", zh = "游戏设置"}, -- 92
	{id = "quit", zh = "退出游戏"} -- 93
} -- 93
local CHAPTERS = (function() -- 108
	local out = {} -- 109
	local i = 0 -- 110
	do -- 110
		i = 0 -- 111
		while i < #ROOMS do -- 111
			do -- 111
				local room = ROOMS[i + 1] -- 112
				if room.key == "museum" or room.key == "street" or room.key == "checkpoint" then -- 112
					goto __continue4 -- 114
				end -- 114
				if room.key == "tower" then -- 114
					out[#out + 1] = { -- 117
						room = room, -- 118
						roomIndex = i, -- 119
						route = "child", -- 120
						titleOverride = "终章 · 北塔留灯", -- 121
						shortNameOverride = "北塔·留灯", -- 122
						lineTagOverride = "小满", -- 123
						whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。" -- 124
					} -- 124
					out[#out + 1] = { -- 126
						room = room, -- 127
						roomIndex = i, -- 128
						route = "soldier", -- 129
						titleOverride = "终章 · 北塔团圆", -- 130
						shortNameOverride = "北塔·团圆", -- 131
						lineTagOverride = "周戍", -- 132
						whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。" -- 133
					} -- 133
					goto __continue4 -- 135
				end -- 135
				out[#out + 1] = {room = room, roomIndex = i} -- 137
			end -- 137
			::__continue4:: -- 137
			i = i + 1 -- 111
		end -- 111
	end -- 111
	return out -- 139
end)() -- 108
local PAUSE_ITEMS = { -- 143
	{id = "resume", zh = "继续游戏"}, -- 144
	{id = "retry", zh = "重试检查点"}, -- 145
	{id = "controls", zh = "操作说明"}, -- 146
	{id = "assist", zh = "按键辅助：开"}, -- 147
	{id = "fullscreen", zh = "显示：窗口"}, -- 148
	{id = "chapters", zh = "选择章节"}, -- 149
	{id = "title", zh = "返回标题"}, -- 150
	{id = "quit", zh = "退出游戏"}, -- 151
	{id = "settings", zh = "操控设置"}, -- 152
	{id = "ledger", zh = "行军札记"}, -- 153
	{id = "saves", zh = "存取档案"} -- 154
} -- 154
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 157
local EPIGRAPH_RIGHT = { -- 158
	"城", -- 158
	"破", -- 158
	"那", -- 158
	"天", -- 158
	"", -- 158
	"他", -- 158
	"留", -- 158
	"下", -- 158
	"断", -- 158
	"后" -- 158
} -- 158
local EPIGRAPH_LEFT = { -- 159
	"她", -- 159
	"独", -- 159
	"自", -- 159
	"走", -- 159
	"向", -- 159
	"北", -- 159
	"塔" -- 159
} -- 159
local function hitIndex(boxes, pointer, inside) -- 189
	if not inside then -- 189
		return -1 -- 191
	end -- 191
	return __TS__ArrayFindIndex( -- 193
		boxes, -- 193
		function(____, box) return box:containsPoint(pointer) end -- 193
	) -- 193
end -- 189
____exports.MenuRenderer = __TS__Class() -- 196
local MenuRenderer = ____exports.MenuRenderer -- 196
MenuRenderer.name = "MenuRenderer" -- 196
function MenuRenderer.prototype.____constructor(self) -- 196
	self.selected = 0 -- 197
	self.chapterSelected = 0 -- 198
	self.pauseSelected = 0 -- 199
	self.settingsSelected = 0 -- 200
	self.saveSelected = 0 -- 201
	self.saveActionSelected = 0 -- 202
	self.epilogueSelected = 0 -- 203
	self.epilogueEnding = "lamp" -- 204
	self.epilogueBothCleared = false -- 205
	self.historyCardIndex = 0 -- 206
	self.historyFromEpilogue = false -- 207
	self.touchPressActive = false -- 208
	self.touchStartX = 0 -- 209
	self.touchStartY = 0 -- 210
	self.touchMovedDist = 0 -- 211
	self.hasSession = false -- 213
	self.sessionLabel = "" -- 215
	self.saveSlots = {} -- 217
	self.controlsTab = "kbm" -- 223
	self.chaptersFromPause = false -- 241
	self.pauseShowControls = false -- 242
	self.pauseShowSettings = false -- 243
	self.pauseShowSaves = false -- 244
	self.unsavedExitSel = 1 -- 246
	self.titleConfirmNewGame = false -- 247
	self.titleConfirmSel = 1 -- 248
	self.saveConfirmKind = "" -- 249
	self.saveConfirmSlot = 1 -- 250
	self.saveConfirmSel = 1 -- 251
	self.controlsTabManual = false -- 252
	self.queuedKeys = {} -- 253
	self.queuedBack = false -- 254
	self.queuedSkip = false -- 255
	self.splashTime = 0 -- 256
	self.splashGuardT = 0 -- 257
	self.time = 0 -- 258
end -- 196
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 219
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 220
end -- 219
function MenuRenderer.prototype.emitSound(self, kind) -- 235
	if self.onUiSound ~= nil then -- 235
		self:onUiSound(kind) -- 237
	end -- 237
end -- 235
function MenuRenderer.prototype.resetSplash(self) -- 260
	self.splashTime = 0 -- 261
	self.splashGuardT = 0 -- 262
	self.queuedSkip = false -- 263
	self:resetInput() -- 264
end -- 260
function MenuRenderer.prototype.focusQuit(self, screen) -- 268
	if screen == "title" then -- 268
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 270
			TITLE_ITEMS, -- 272
			function(____, it) return it.id ~= "quit" end -- 272
		) -- 272
		local items = self.hasSession and ({ -- 273
			{id = "continue", zh = "继续游戏"}, -- 274
			table.unpack(baseItems) -- 274
		}) or baseItems -- 274
		local qIdx = __TS__ArrayFindIndex( -- 276
			items, -- 276
			function(____, it) return it.id == "quit" end -- 276
		) -- 276
		if qIdx >= 0 then -- 276
			self.selected = qIdx -- 278
		end -- 278
		self.titleConfirmNewGame = false -- 280
	elseif screen == "play" then -- 280
		self.unsavedExit = nil -- 282
		self.pauseShowControls = false -- 283
		self.pauseShowSettings = false -- 284
		self.pauseShowSaves = false -- 285
		self.saveConfirmKind = "" -- 286
		local allowFs = canToggleFullscreen() -- 287
		local allowQuit = canQuitApp() -- 288
		local pauseItems = __TS__ArrayFilter( -- 289
			PAUSE_ITEMS, -- 289
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 289
		) -- 289
		local qIdx = __TS__ArrayFindIndex( -- 294
			pauseItems, -- 294
			function(____, item) return item.id == "quit" end -- 294
		) -- 294
		if qIdx >= 0 then -- 294
			self.pauseSelected = qIdx -- 296
		end -- 296
	end -- 296
	self:resetInput() -- 299
end -- 268
function MenuRenderer.prototype.isShowingPauseControls(self) -- 302
	return self.pauseShowControls -- 303
end -- 302
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 306
	return self.pauseShowSettings -- 307
end -- 306
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 310
	return self.pauseShowSaves -- 311
end -- 310
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 314
	return self.titleConfirmNewGame -- 315
end -- 314
function MenuRenderer.prototype.refreshSaveSlots(self) -- 318
	self.saveSlots = listSaveSlots() -- 319
	local auto = self.saveSlots[1] -- 320
	self.hasSession = auto.exists -- 321
	self:setSessionRoomKey(auto.roomKey) -- 322
end -- 318
function MenuRenderer.prototype.openSaves(self, fromPause) -- 325
	if fromPause == nil then -- 325
		fromPause = false -- 325
	end -- 325
	self:refreshSaveSlots() -- 326
	self.saveSelected = fromPause and 1 or 0 -- 327
	self.saveActionSelected = 0 -- 328
	self.saveConfirmKind = "" -- 329
	self.saveConfirmSel = 1 -- 330
	self.pauseShowControls = false -- 331
	self.pauseShowSettings = false -- 332
	self.pauseShowSaves = fromPause -- 333
	self:resetInput() -- 334
end -- 325
function MenuRenderer.prototype.openSettings(self) -- 337
	self.settingsSelected = 0 -- 338
	self.titleConfirmNewGame = false -- 339
	self:resetInput() -- 340
end -- 337
function MenuRenderer.prototype.openPauseSettings(self) -- 343
	self.pauseShowControls = false -- 344
	self.pauseShowSaves = false -- 345
	self.pauseShowSettings = true -- 346
	self.settingsSelected = 0 -- 347
	self:resetInput() -- 348
end -- 343
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 351
	return self.chaptersFromPause -- 352
end -- 351
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 355
	if route == nil then -- 355
		route = "" -- 355
	end -- 355
	self.unsavedExit = nil -- 356
	self.chaptersFromPause = roomIndex ~= nil -- 357
	self.chapterSelected = math.max( -- 358
		0, -- 358
		__TS__ArrayFindIndex( -- 358
			CHAPTERS, -- 358
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or route == "" or chapter.route == route) end -- 358
		) -- 358
	) -- 358
	self.pauseShowControls = false -- 360
	self.pauseShowSettings = false -- 361
	self.pauseShowSaves = false -- 362
	self.titleConfirmNewGame = false -- 363
	self:resetInput() -- 364
end -- 355
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 367
	self.unsavedExit = action -- 368
	self.unsavedExitSel = 1 -- 369
	self:resetInput() -- 370
end -- 367
function MenuRenderer.prototype.openPause(self) -- 373
	self.unsavedExit = nil -- 374
	self.pauseSelected = 0 -- 375
	self.pauseShowControls = false -- 376
	self.pauseShowSettings = false -- 377
	self.pauseShowSaves = false -- 378
	self.saveConfirmKind = "" -- 379
	self:resetInput() -- 380
end -- 373
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 383
	if ending == nil then -- 383
		ending = "lamp" -- 383
	end -- 383
	if bothCleared == nil then -- 383
		bothCleared = false -- 383
	end -- 383
	self.epilogueEnding = ending -- 384
	self.epilogueBothCleared = bothCleared -- 385
	self.epilogueSelected = 0 -- 386
	self:resetInput() -- 387
end -- 383
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 390
	if fromEpilogue == nil then -- 390
		fromEpilogue = true -- 390
	end -- 390
	self.historyFromEpilogue = fromEpilogue -- 391
	self.historyCardIndex = 0 -- 392
	self:resetInput() -- 393
end -- 390
function MenuRenderer.prototype.triggerBack(self) -- 397
	self.queuedBack = true -- 398
end -- 397
function MenuRenderer.prototype.resetInput(self) -- 402
	self.queuedKeys = {} -- 403
	self.queuedBack = false -- 404
	self.queuedSkip = false -- 405
	self.controlsTabManual = false -- 406
	self.touchPressActive = false -- 407
	self.touchMovedDist = 0 -- 408
end -- 402
function MenuRenderer.prototype.onKeyEvent(self, key) -- 412
	self.queuedSkip = true -- 413
	if key == "Up" or key == "W" then -- 413
		self.queuedKeys.up = true -- 415
	elseif key == "Down" or key == "S" then -- 415
		self.queuedKeys.down = true -- 417
	elseif key == "Left" or key == "A" then -- 417
		self.queuedKeys.left = true -- 419
	elseif key == "Right" or key == "D" then -- 419
		self.queuedKeys.right = true -- 421
	elseif key == "Return" or key == "Space" then -- 421
		self.queuedKeys.confirm = true -- 423
	elseif key == "Escape" then -- 423
		self.queuedBack = true -- 425
	end -- 425
end -- 412
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 429
	local queued = self.queuedKeys -- 430
	local guarded = self.splashGuardT > 0 -- 431
	local touchMode = input:isTouchMode() -- 434
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 435
	local rawX = useUiPtr and input.uiX or input.mx -- 436
	local rawY = useUiPtr and input.uiY or input.my -- 437
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 438
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 439
	local ____useUiPtr_0 -- 440
	if useUiPtr then -- 440
		____useUiPtr_0 = input.uiInside -- 440
	else -- 440
		____useUiPtr_0 = input.inside -- 440
	end -- 440
	local inside = ____useUiPtr_0 -- 440
	local ptrX = rawX / scale -- 441
	local ptrY = rawY / scale -- 442
	local click = false -- 444
	local swipeLeft = false -- 445
	local swipeRight = false -- 446
	if touchMode and useUiPtr then -- 446
		if input.uiPressed then -- 446
			self.touchPressActive = true -- 450
			self.touchStartX = ptrX -- 451
			self.touchStartY = ptrY -- 452
			self.touchMovedDist = 0 -- 453
		end -- 453
		if input.uiHeld and self.touchPressActive then -- 453
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 456
			if d > self.touchMovedDist then -- 456
				self.touchMovedDist = d -- 458
			end -- 458
		end -- 458
		if input.uiReleased then -- 458
			local sdx = ptrX - self.touchStartX -- 462
			local sdy = ptrY - self.touchStartY -- 463
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 463
				swipeLeft = sdx < 0 -- 465
				swipeRight = sdx > 0 -- 466
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 466
				click = input.uiInside -- 468
			end -- 468
			self.touchPressActive = false -- 470
			self.touchMovedDist = 0 -- 471
		end -- 471
	else -- 471
		local ____useUiPtr_1 -- 474
		if useUiPtr then -- 474
			____useUiPtr_1 = input.uiInside and input.uiPressed -- 474
		else -- 474
			____useUiPtr_1 = input.inside and input.fire.pressed -- 474
		end -- 474
		click = ____useUiPtr_1 -- 474
	end -- 474
	local frame = { -- 477
		keys = { -- 478
			up = queued.up == true or input.navUp, -- 479
			down = queued.down == true or input.navDown, -- 480
			left = queued.left == true or input.navLeft, -- 481
			right = queued.right == true or input.navRight, -- 482
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 483
		}, -- 483
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 485
		prevTab = input.navPrevTab, -- 486
		nextTab = input.navNextTab, -- 487
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 488
		pointer = Vec2(ptrX, ptrY), -- 489
		inside = inside, -- 490
		click = not guarded and click, -- 491
		rightClick = not guarded and input.uiRightPressed, -- 492
		wheelY = input.uiWheelY, -- 493
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 494
		touchHeld = touchMode and input.uiHeld and inside, -- 495
		swipeLeft = not guarded and swipeLeft, -- 496
		swipeRight = not guarded and swipeRight, -- 497
		mode = input.inputMode, -- 498
		layout = input.gamepadLayout, -- 499
		safe = safe -- 500
	} -- 500
	self.queuedKeys = {} -- 502
	self.queuedBack = false -- 503
	self.queuedSkip = false -- 504
	return frame -- 505
end -- 429
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 508
	if allowWheel == nil then -- 508
		allowWheel = true -- 508
	end -- 508
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 509
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 509
		return hit -- 511
	end -- 511
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 511
		return (selected + #boxes - 1) % #boxes -- 514
	end -- 514
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 514
		return (selected + 1) % #boxes -- 517
	end -- 517
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 519
end -- 508
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 522
	if safeUi == nil then -- 522
		safeUi = ZERO_SAFE_INSETS -- 538
	end -- 538
	self.time = self.time + dt -- 540
	if self.splashGuardT > 0 then -- 540
		self.splashGuardT = math.max( -- 542
			0, -- 542
			self.splashGuardT - math.min( -- 542
				0.05, -- 542
				math.max(0, dt) -- 542
			) -- 542
		) -- 542
	end -- 542
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 544
	if screen ~= "splash" or splashDissolving then -- 544
		local artW = math.max(w, h * 16 / 9) -- 546
		local artH = artW * 9 / 16 -- 547
		if not backdropArt:tryPlace( -- 547
			"title_backdrop", -- 548
			"menu_landscape", -- 548
			w * 0.5, -- 548
			(h - artH) * 0.5, -- 548
			artW, -- 548
			artH -- 548
		) then -- 548
			stage:drawMenuBackdrop( -- 549
				bgDraw, -- 549
				bgGlow, -- 549
				w, -- 549
				h, -- 549
				self.time -- 549
			) -- 549
		end -- 549
	end -- 549
	local frame = self:readFrame(input, uiScale, safeUi) -- 553
	w = w / uiScale -- 554
	h = h / uiScale -- 555
	if screen == "splash" then -- 555
		return self:drawSplash( -- 558
			dt, -- 558
			frame, -- 558
			uiDraw, -- 558
			uiArt, -- 558
			texts, -- 558
			w, -- 558
			h -- 558
		) -- 558
	end -- 558
	if screen == "title" then -- 558
		return self:drawTitle( -- 561
			frame, -- 561
			uiDraw, -- 561
			uiInkDraw, -- 561
			uiArt, -- 561
			uiGlow, -- 561
			texts, -- 561
			w, -- 561
			h -- 561
		) -- 561
	end -- 561
	if screen == "chapters" then -- 561
		if self.unsavedExit ~= nil then -- 561
			return self:drawUnsavedExit( -- 565
				self.unsavedExit, -- 565
				frame, -- 565
				uiDraw, -- 565
				uiInkDraw, -- 565
				uiArt, -- 565
				texts, -- 565
				w, -- 565
				h -- 565
			) -- 565
		end -- 565
		return self:drawChapters( -- 567
			frame, -- 567
			uiDraw, -- 567
			uiInkDraw, -- 567
			uiArt, -- 567
			uiGlow, -- 567
			texts, -- 567
			w, -- 567
			h -- 567
		) -- 567
	end -- 567
	if screen == "saves" then -- 567
		return self:drawSavesPanel( -- 570
			frame, -- 570
			uiDraw, -- 570
			uiInkDraw, -- 570
			uiArt, -- 570
			uiGlow, -- 570
			texts, -- 570
			w, -- 570
			h, -- 570
			false, -- 570
			false -- 570
		) -- 570
	end -- 570
	if screen == "settings" then -- 570
		if self:drawPauseSettings( -- 570
			frame, -- 573
			input, -- 573
			uiDraw, -- 573
			uiInkDraw, -- 573
			uiArt, -- 573
			uiGlow, -- 573
			texts, -- 573
			w, -- 573
			h -- 573
		) then -- 573
			return {type = "backTitle"} -- 574
		end -- 574
		return {type = "none"} -- 576
	end -- 576
	if screen == "epilogue" then -- 576
		return self:drawEpilogue( -- 579
			frame, -- 579
			uiDraw, -- 579
			uiInkDraw, -- 579
			uiArt, -- 579
			uiGlow, -- 579
			texts, -- 579
			w, -- 579
			h -- 579
		) -- 579
	end -- 579
	if screen == "history" then -- 579
		return self:drawHistory( -- 582
			frame, -- 582
			uiDraw, -- 582
			uiInkDraw, -- 582
			uiArt, -- 582
			uiGlow, -- 582
			texts, -- 582
			w, -- 582
			h -- 582
		) -- 582
	end -- 582
	return self:drawControls( -- 584
		frame, -- 584
		uiDraw, -- 584
		uiInkDraw, -- 584
		uiArt, -- 584
		uiGlow, -- 584
		texts, -- 584
		w, -- 584
		h -- 584
	) -- 584
end -- 522
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 593
	local safeDt = math.min( -- 602
		0.1, -- 602
		math.max(0, dt) -- 602
	) -- 602
	self.splashTime = self.splashTime + safeDt -- 603
	local t = self.splashTime -- 604
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 606
	if wantSkip or t >= 4.65 then -- 606
		self.splashTime = 0 -- 608
		if wantSkip then -- 608
			self.splashGuardT = 0.18 -- 610
		end -- 610
		return {type = "splashDone"} -- 612
	end -- 612
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 615
	local bgR = t < 2.2 and 13 or 11 -- 616
	local bgG = t < 2.2 and 16 or 13 -- 617
	local bgB = t < 2.2 and 24 or 19 -- 618
	uiDraw:drawRect( -- 619
		Rect(0, 0, w, h), -- 619
		Color( -- 619
			bgR, -- 619
			bgG, -- 619
			bgB, -- 619
			math.floor(255 * fadeOutCurtain + 0.5) -- 619
		) -- 619
	) -- 619
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 621
		if localT <= 0 or localT >= endT then -- 621
			return 0 -- 622
		end -- 622
		if localT < fadeIn then -- 622
			local u = localT / fadeIn -- 624
			return u * u * (3 - 2 * u) -- 625
		end -- 625
		if localT <= holdEnd then -- 625
			return 1 -- 627
		end -- 627
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 628
		return 1 - u * u * (3 - 2 * u) -- 629
	end -- 621
	if t < 2.2 then -- 621
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 633
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 634
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 635
		if not uiArt:tryPlace( -- 635
			"brand_team_logo", -- 636
			"splash_team_logo", -- 636
			w * 0.5, -- 636
			h * 0.54, -- 636
			logoH * 2, -- 636
			logoH, -- 636
			{opacity = alpha, layer = 2} -- 636
		) then -- 636
			texts:put( -- 637
				"banner", -- 637
				"OUTSIDER", -- 637
				w * 0.5, -- 637
				h * 0.52, -- 637
				toColor(PALETTE.textBright), -- 637
				0.5, -- 637
				0.5, -- 637
				"Center", -- 637
				6, -- 637
				alpha, -- 637
				0 -- 637
			) -- 637
		end -- 637
		texts:put( -- 639
			"xs", -- 639
			"Powered by Dora SSR", -- 639
			w * 0.5, -- 639
			58 + frame.safe.bottom * 0.4, -- 639
			toColor(PALETTE.textDim), -- 639
			0.5, -- 639
			0.5, -- 639
			"Center", -- 639
			1.8, -- 639
			alpha * 0.62, -- 639
			0 -- 639
		) -- 639
	elseif t < 4.25 then -- 639
		local localT = t - 2.2 -- 641
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 642
		local sway = math.sin(localT * 1.1) * 8 -- 643
		drawMistCurve( -- 644
			uiArt, -- 644
			"splash_game_mist", -- 644
			w * 0.5 + sway, -- 644
			h * 0.46, -- 644
			560, -- 644
			110, -- 644
			PALETTE.jadeMist, -- 644
			0.16 * alpha, -- 644
			1 -- 644
		) -- 644
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 645
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 646
		if not uiArt:tryPlace( -- 646
			"brand_game_logo_h", -- 647
			"splash_game_logo", -- 647
			w * 0.5, -- 647
			h * 0.52, -- 647
			logoH * 2.4, -- 647
			logoH, -- 647
			{opacity = alpha, layer = 2} -- 647
		) then -- 647
			texts:put( -- 648
				"title", -- 648
				"向西守望", -- 648
				w * 0.5, -- 648
				h * 0.52, -- 648
				toColor(PALETTE.textBright), -- 648
				0.5, -- 648
				0.5, -- 648
				"Center", -- 648
				8, -- 648
				alpha, -- 648
				0 -- 648
			) -- 648
		end -- 648
	end -- 648
	if t >= 0.35 and t < 4.15 then -- 648
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 653
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 654
		texts:put( -- 655
			"xs", -- 655
			skipText, -- 655
			w - 48 - frame.safe.right * 0.6, -- 655
			36 + frame.safe.bottom * 0.4, -- 655
			toColor(PALETTE.textDim), -- 655
			1, -- 655
			0.5, -- 655
			"Right", -- 655
			1.4, -- 655
			hintA, -- 655
			0 -- 655
		) -- 655
	end -- 655
	return {type = "none"} -- 658
end -- 593
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 661
	fillHGradRect( -- 671
		uiDraw, -- 671
		0, -- 671
		0, -- 671
		w * 0.22 + frame.safe.left * 0.5, -- 671
		h, -- 671
		Color(9, 11, 18, 192), -- 671
		Color(9, 11, 18, 116) -- 671
	) -- 671
	fillHGradRect( -- 672
		uiDraw, -- 672
		w * 0.22 + frame.safe.left * 0.5, -- 672
		0, -- 672
		w * 0.28, -- 672
		h, -- 672
		Color(9, 11, 18, 116), -- 672
		Color(9, 11, 18, 0) -- 672
	) -- 672
	fillVGradRect( -- 673
		uiDraw, -- 673
		0, -- 673
		0, -- 673
		w, -- 673
		78, -- 673
		Color(8, 10, 16, 138), -- 673
		Color(8, 10, 16, 0) -- 673
	) -- 673
	local extraH = math.max(0, h - 720) -- 675
	local titleX = 148 + frame.safe.left * 0.6 -- 676
	local topY = h - 104 - frame.safe.top * 0.4 -- 677
	local charStep = 66 -- 678
	local sway = math.sin(self.time * 0.7) * 5 -- 679
	drawMistCurve( -- 680
		uiArt, -- 680
		"title_mist_wisp", -- 680
		titleX + 86 + sway, -- 680
		topY - 122, -- 680
		340, -- 680
		82, -- 680
		PALETTE.jadeMist, -- 680
		0.2, -- 680
		-1 -- 680
	) -- 680
	uiArt:tryPlace( -- 681
		"ink_petal_mist", -- 681
		"title_petals", -- 681
		titleX + 12, -- 681
		topY - 102, -- 681
		230, -- 681
		210, -- 681
		{ -- 681
			color = toColor(PALETTE.inkMist), -- 682
			opacity = 0.4, -- 682
			layer = -1 -- 682
		} -- 682
	) -- 682
	local placedBrandTitle = uiArt:tryPlace( -- 686
		"brand_game_logo_v", -- 686
		"title_brand_v", -- 686
		titleX + 22, -- 686
		topY - 106, -- 686
		240, -- 686
		304, -- 686
		{opacity = 0.98, layer = 3} -- 686
	) -- 686
	if not placedBrandTitle then -- 686
		uiArt:tryPlace( -- 690
			"ink_vstream", -- 690
			"title_vstream", -- 690
			titleX - 48, -- 690
			topY - 100, -- 690
			34, -- 690
			290, -- 690
			{ -- 690
				color = toColor(PALETTE.silkDim), -- 691
				opacity = 0.48, -- 691
				layer = 1 -- 691
			} -- 691
		) -- 691
		local c = 0 -- 693
		do -- 693
			c = 0 -- 694
			while c < #VERTICAL_TITLE do -- 694
				texts:put( -- 695
					"title", -- 696
					VERTICAL_TITLE[c + 1], -- 697
					titleX, -- 698
					topY - c * charStep, -- 699
					toColor(PALETTE.textBright), -- 700
					0.5, -- 701
					0.5, -- 702
					"Center", -- 703
					0, -- 704
					0.98, -- 705
					0.1, -- 706
					Color(8, 10, 16, 210) -- 707
				) -- 707
				c = c + 1 -- 694
			end -- 694
		end -- 694
		drawLoneSeal( -- 710
			uiInkDraw, -- 711
			uiArt, -- 712
			texts, -- 713
			"title_lone_seal", -- 714
			titleX + 46, -- 715
			topY - 3 * charStep + 8, -- 716
			26, -- 717
			52, -- 718
			"守", -- 719
			"望", -- 720
			PALETTE.sealRed, -- 721
			PALETTE.sealText, -- 722
			0.94, -- 723
			4 -- 724
		) -- 724
	end -- 724
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 729
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 730
	local poemStep = 22 -- 731
	local p = 0 -- 732
	do -- 732
		p = 0 -- 733
		while p < #EPIGRAPH_RIGHT do -- 733
			local ch = EPIGRAPH_RIGHT[p + 1] -- 734
			if ch ~= "" then -- 734
				texts:put( -- 736
					"xs", -- 736
					ch, -- 736
					colRightX, -- 736
					topY - 22 - p * poemStep, -- 736
					toColor(PALETTE.textMid), -- 736
					0.5, -- 736
					0.5, -- 736
					"Center", -- 736
					0, -- 736
					0.86, -- 736
					0.08 -- 736
				) -- 736
			end -- 736
			p = p + 1 -- 733
		end -- 733
	end -- 733
	do -- 733
		p = 0 -- 739
		while p < #EPIGRAPH_LEFT do -- 739
			texts:put( -- 740
				"xs", -- 740
				EPIGRAPH_LEFT[p + 1], -- 740
				colLeftX, -- 740
				topY - 68 - p * poemStep, -- 740
				toColor(PALETTE.amberCore), -- 740
				0.5, -- 740
				0.5, -- 740
				"Center", -- 740
				0, -- 740
				0.9, -- 740
				0.08 -- 740
			) -- 740
			p = p + 1 -- 739
		end -- 739
	end -- 739
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 744
		TITLE_ITEMS, -- 746
		function(____, it) return it.id ~= "quit" end -- 746
	) -- 746
	local items = self.hasSession and ({ -- 747
		{id = "continue", zh = "继续游戏"}, -- 748
		table.unpack(baseItems) -- 748
	}) or baseItems -- 748
	if self.selected >= #items then -- 748
		self.selected = 0 -- 751
	end -- 751
	local denseTitle = #items >= 6 -- 753
	local veryDenseTitle = #items >= 7 -- 754
	local menuX = 112 + frame.safe.left * 0.6 -- 755
	local btnW = 280 -- 756
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 757
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 758
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 759
	local boxes = {} -- 760
	local i = 0 -- 761
	do -- 761
		i = 0 -- 762
		while i < #items do -- 762
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 763
			i = i + 1 -- 762
		end -- 762
	end -- 762
	if not self.titleConfirmNewGame then -- 762
		local prevTitleSel = self.selected -- 767
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 768
		if self.selected ~= prevTitleSel then -- 768
			self:emitSound("hover") -- 770
		end -- 770
	end -- 770
	do -- 770
		i = 0 -- 774
		while i < #items do -- 774
			local by = boxes[i + 1].y -- 775
			local active = not self.titleConfirmNewGame and self.selected == i -- 776
			local cy = by + btnH * 0.5 -- 777
			local shiftX = active and 10 or 0 -- 778
			if active then -- 778
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 781
				drawSilkRibbon( -- 782
					uiDraw, -- 782
					uiArt, -- 782
					"title_rib_red_" .. tostring(i), -- 782
					menuX + 124, -- 782
					cy, -- 782
					290, -- 782
					btnH, -- 782
					PALETTE.rougeSoft, -- 782
					0.52 * breathe, -- 782
					0 -- 782
				) -- 782
				drawHairline( -- 783
					uiInkDraw, -- 783
					uiArt, -- 783
					"title_rib_line_" .. tostring(i), -- 783
					menuX + 114, -- 783
					by + 4, -- 783
					230, -- 783
					PALETTE.silkLine, -- 783
					0.42 * breathe, -- 783
					false, -- 783
					2 -- 783
				) -- 783
				drawBlossomDot( -- 784
					uiInkDraw, -- 784
					uiArt, -- 784
					"title_dot_" .. tostring(i), -- 784
					menuX + 14, -- 784
					cy, -- 784
					15, -- 784
					PALETTE.rouge, -- 784
					0.96, -- 784
					4 -- 784
				) -- 784
				fillRadialGlow( -- 785
					uiGlow, -- 785
					menuX + 14, -- 785
					cy, -- 785
					22, -- 785
					16, -- 785
					toColor(PALETTE.rouge, 28 * breathe), -- 785
					Color(182, 58, 56, 0), -- 785
					10 -- 785
				) -- 785
			else -- 785
				drawBlossomDot( -- 787
					uiInkDraw, -- 787
					uiArt, -- 787
					"title_dot_" .. tostring(i), -- 787
					menuX + 14, -- 787
					cy, -- 787
					8, -- 787
					PALETTE.silkDim, -- 787
					0.4, -- 787
					3 -- 787
				) -- 787
			end -- 787
			texts:put( -- 790
				veryDenseTitle and "sm" or "md", -- 791
				items[i + 1].zh, -- 792
				menuX + 34 + shiftX, -- 793
				cy, -- 794
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 795
				0, -- 796
				0.5, -- 797
				"Left", -- 798
				active and 4 or 2.6, -- 799
				active and 1 or 0.88, -- 800
				0.1 -- 801
			) -- 801
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 801
				texts:put( -- 804
					"xs", -- 805
					"· " .. self.sessionLabel, -- 806
					menuX + 168 + shiftX, -- 807
					cy, -- 808
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 809
					0, -- 810
					0.5, -- 811
					"Left", -- 812
					1.2, -- 813
					active and 0.92 or 0.72, -- 814
					0.08 -- 815
				) -- 815
			end -- 815
			i = i + 1 -- 774
		end -- 774
	end -- 774
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 820
	texts:put( -- 821
		"xs", -- 821
		titleHint, -- 821
		menuX + 12, -- 821
		34 + frame.safe.bottom * 0.45, -- 821
		toColor(PALETTE.textDim), -- 821
		0, -- 821
		0.5, -- 821
		"Left", -- 821
		1.4, -- 821
		0.88, -- 821
		0.08 -- 821
	) -- 821
	local badgeRight = w - frame.safe.right * 0.5 -- 824
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 825
	fillHGradRect( -- 826
		uiDraw, -- 826
		badgeRight - 270, -- 826
		0, -- 826
		270 + frame.safe.right * 0.5, -- 826
		86, -- 826
		Color(8, 10, 16, 0), -- 826
		Color(8, 10, 16, 204) -- 826
	) -- 826
	uiArt:tryPlace( -- 827
		"brand_team_badge", -- 827
		"title_team_badge", -- 827
		badgeRight - 118, -- 827
		badgeY, -- 827
		168, -- 827
		54, -- 827
		{opacity = 0.95, layer = 3} -- 827
	) -- 827
	if self.titleConfirmNewGame then -- 827
		local dlgRes = self:drawConfirmDialog( -- 832
			frame, -- 833
			uiDraw, -- 834
			uiInkDraw, -- 835
			uiArt, -- 836
			texts, -- 837
			w, -- 838
			h, -- 839
			"开启新旅程", -- 840
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 841
			"确认开始", -- 842
			"取消返回", -- 843
			self.titleConfirmSel, -- 844
			function(sel) -- 845
				self.titleConfirmSel = sel -- 846
			end -- 845
		) -- 845
		if dlgRes == "confirm" then -- 845
			self.titleConfirmNewGame = false -- 850
			self:emitSound("start") -- 851
			self:resetInput() -- 852
			return {type = "start"} -- 853
		end -- 853
		if dlgRes == "cancel" then -- 853
			self.titleConfirmNewGame = false -- 856
			self:emitSound("back") -- 857
			self:resetInput() -- 858
		end -- 858
		return {type = "none"} -- 860
	end -- 860
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 863
	if hit >= 0 or frame.keys.confirm then -- 863
		local idx = hit >= 0 and hit or self.selected -- 865
		local id = items[idx + 1].id -- 866
		if id == "continue" then -- 866
			self:emitSound("start") -- 867
			return {type = "continue"} -- 867
		end -- 867
		if id == "start" then -- 867
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 867
				self.titleConfirmNewGame = true -- 870
				self.titleConfirmSel = 1 -- 871
				self:emitSound("confirm") -- 872
				self:resetInput() -- 873
				return {type = "none"} -- 874
			end -- 874
			self:emitSound("start") -- 876
			return {type = "start"} -- 877
		end -- 877
		if id == "chapters" then -- 877
			self:emitSound("confirm") -- 879
			return {type = "openChapters"} -- 879
		end -- 879
		if id == "saves" then -- 879
			self:openSaves(false) -- 881
			self:emitSound("confirm") -- 882
			return {type = "openSaves"} -- 883
		end -- 883
		if id == "settings" then -- 883
			self:openSettings() -- 886
			self:emitSound("confirm") -- 887
			return {type = "openSettings"} -- 888
		end -- 888
		if id == "quit" then -- 888
			self:emitSound("back") -- 890
			return {type = "quit"} -- 890
		end -- 890
		self:emitSound("confirm") -- 891
		return {type = "openControls"} -- 892
	end -- 892
	return {type = "none"} -- 894
end -- 661
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 898
	if frame.back or frame.rightClick then -- 898
		return "cancel" -- 914
	end -- 914
	local dlgW = math.min(540, w - 120) -- 916
	local dlgH = 224 -- 917
	local dlgX = (w - dlgW) * 0.5 -- 918
	local dlgY = (h - dlgH) * 0.5 -- 919
	local btnW = 166 -- 920
	local btnH = 40 -- 921
	local btnGap = 28 -- 922
	local btnY = dlgY + 28 -- 923
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 924
	local btn1X = w * 0.5 + btnGap * 0.5 -- 925
	local boxes = { -- 926
		Rect(btn0X, btnY, btnW, btnH), -- 926
		Rect(btn1X, btnY, btnW, btnH) -- 926
	} -- 926
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 928
	local cur = selected -- 929
	if frame.click and hit >= 0 then -- 929
		cur = hit -- 931
	elseif frame.keys.left or frame.keys.up then -- 931
		cur = 0 -- 933
	elseif frame.keys.right or frame.keys.down then -- 933
		cur = 1 -- 935
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 935
		cur = hit -- 937
	end -- 937
	if cur ~= selected then -- 937
		setSelected(cur) -- 940
		self:emitSound("hover") -- 941
	end -- 941
	uiDraw:drawRect( -- 944
		Rect(0, 0, w, h), -- 944
		Color(6, 8, 14, 186) -- 944
	) -- 944
	uiDraw:drawRect( -- 945
		Rect(dlgX, dlgY, dlgW, dlgH), -- 945
		Color(14, 17, 26, 244) -- 945
	) -- 945
	drawFiligreeCorners( -- 946
		uiInkDraw, -- 946
		uiArt, -- 946
		"confirm_dlg_frame", -- 946
		dlgX, -- 946
		dlgY, -- 946
		dlgW, -- 946
		dlgH, -- 946
		PALETTE.silkLine, -- 946
		0.85, -- 946
		28, -- 946
		true, -- 946
		5 -- 946
	) -- 946
	texts:put( -- 947
		"lg", -- 947
		heading, -- 947
		w * 0.5, -- 947
		dlgY + dlgH - 44, -- 947
		toColor(PALETTE.textBright), -- 947
		0.5, -- 947
		0.5, -- 947
		"Center", -- 947
		3, -- 947
		0.98, -- 947
		0.1 -- 947
	) -- 947
	drawHairline( -- 948
		uiInkDraw, -- 948
		uiArt, -- 948
		"confirm_dlg_div", -- 948
		w * 0.5, -- 948
		dlgY + dlgH - 72, -- 948
		dlgW - 84, -- 948
		PALETTE.silkDim, -- 948
		0.56, -- 948
		true, -- 948
		4 -- 948
	) -- 948
	texts:put( -- 949
		"sm", -- 949
		message, -- 949
		w * 0.5, -- 949
		dlgY + dlgH - 110, -- 949
		toColor(PALETTE.textMid), -- 949
		0.5, -- 949
		0.5, -- 949
		"Center", -- 949
		0.8, -- 949
		0.94, -- 949
		0.08 -- 949
	) -- 949
	local labels = {confirmLabel, cancelLabel} -- 951
	local bi = 0 -- 952
	do -- 952
		bi = 0 -- 953
		while bi < 2 do -- 953
			local bx = boxes[bi + 1] -- 954
			local isSel = cur == bi -- 955
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 956
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 959
			uiInkDraw:drawRect( -- 962
				bx, -- 962
				fillCol, -- 962
				1.1, -- 962
				toColor(borderCol, isSel and 235 or 145) -- 962
			) -- 962
			texts:put( -- 963
				"sm", -- 964
				labels[bi + 1], -- 965
				bx.x + bx.width * 0.5, -- 966
				bx.y + bx.height * 0.5, -- 967
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 968
				0.5, -- 969
				0.5, -- 970
				"Center", -- 971
				2, -- 972
				isSel and 1 or 0.84, -- 973
				0.08 -- 974
			) -- 974
			bi = bi + 1 -- 953
		end -- 953
	end -- 953
	if frame.click and hit >= 0 or frame.keys.confirm then -- 953
		return cur == 0 and "confirm" or "cancel" -- 979
	end -- 979
	return "none" -- 981
end -- 898
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 984
	local label = "仍要返回标题" -- 988
	if action.type == "quit" then -- 988
		label = "仍要退出" -- 989
	end -- 989
	if action.type == "jump" then -- 989
		label = "仍要进入章节" -- 990
	end -- 990
	local decision = self:drawConfirmDialog( -- 991
		frame, -- 992
		uiDraw, -- 992
		uiInkDraw, -- 992
		uiArt, -- 992
		texts, -- 992
		w, -- 992
		h, -- 992
		"自动存档失败", -- 993
		"现在离开会丢失上次存档后的进度。", -- 993
		label, -- 993
		"留在游戏", -- 993
		self.unsavedExitSel, -- 994
		function(sel) -- 994
			self.unsavedExitSel = sel -- 994
		end -- 994
	) -- 994
	if decision ~= "none" then -- 994
		self.unsavedExit = nil -- 997
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 998
		self:resetInput() -- 999
	end -- 999
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1001
end -- 984
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1005
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1017
	if #self.saveSlots == 0 then -- 1017
		self:refreshSaveSlots() -- 1019
	end -- 1019
	local slots = self.saveSlots -- 1021
	if self.saveSelected >= #slots then -- 1021
		self.saveSelected = 0 -- 1023
	end -- 1023
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1023
		self:emitSound("back") -- 1027
		return backAction -- 1028
	end -- 1028
	uiDraw:drawRect( -- 1031
		Rect(0, 0, w, h), -- 1031
		Color(10, 12, 19, 208) -- 1031
	) -- 1031
	local target = getActiveTarget() -- 1033
	local ____opt_2 = getReleaseConfig() -- 1033
	local isPortableSave = (____opt_2 and ____opt_2.saveLayout) == "portable" -- 1034
	local marginX = math.max( -- 1035
		96, -- 1035
		56 + math.max(frame.safe.left, frame.safe.right) -- 1035
	) -- 1035
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1036
	texts:put( -- 1037
		"lg", -- 1037
		fromPause and "存取档案" or "读取存档", -- 1037
		marginX, -- 1037
		topHeadY, -- 1037
		toColor(PALETTE.textBright), -- 1037
		0, -- 1037
		0.5, -- 1037
		"Left", -- 1037
		4, -- 1037
		0.98, -- 1037
		0.1 -- 1037
	) -- 1037
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1038
	texts:put( -- 1043
		"xs", -- 1043
		subDesc, -- 1043
		marginX + 168, -- 1043
		topHeadY - 2, -- 1043
		toColor(PALETTE.amberCore), -- 1043
		0, -- 1043
		0.5, -- 1043
		"Left", -- 1043
		1.2, -- 1043
		0.86, -- 1043
		0.08 -- 1043
	) -- 1043
	drawHairline( -- 1044
		uiInkDraw, -- 1044
		uiArt, -- 1044
		"saves_top_line", -- 1044
		w * 0.5, -- 1044
		topHeadY - 30, -- 1044
		w - marginX * 2, -- 1044
		PALETTE.silkDim, -- 1044
		0.6, -- 1044
		true, -- 1044
		2 -- 1044
	) -- 1044
	local panelW = math.min(880, w - marginX * 2) -- 1046
	local panelX = (w - panelW) * 0.5 -- 1047
	local cardH = 92 -- 1048
	local cardGap = 16 -- 1049
	local firstTop = topHeadY - 58 -- 1050
	local cardBoxes = {} -- 1051
	local i = 0 -- 1052
	do -- 1052
		i = 0 -- 1053
		while i < #slots do -- 1053
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1054
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1055
			i = i + 1 -- 1053
		end -- 1053
	end -- 1053
	local function actionsForSlot(slot) -- 1058
		local acts = {} -- 1059
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1059
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1061
		end -- 1061
		if slot.exists then -- 1061
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1064
		end -- 1064
		if slot.status ~= "missing" then -- 1064
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1067
		end -- 1067
		return acts -- 1069
	end -- 1058
	if self.saveConfirmKind == "" then -- 1058
		local prevSel = self.saveSelected -- 1073
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1074
		if self.saveSelected ~= prevSel then -- 1074
			self.saveActionSelected = 0 -- 1076
			self:emitSound("hover") -- 1077
		end -- 1077
	end -- 1077
	local function slotTitleOf(id) -- 1081
		if id == "auto" then -- 1081
			return "自动存档" -- 1082
		end -- 1082
		if id == 1 then -- 1082
			return "档案一" -- 1083
		end -- 1083
		if id == 2 then -- 1083
			return "档案二" -- 1084
		end -- 1084
		return "档案三" -- 1085
	end -- 1081
	local activeActionBoxes = {} -- 1088
	local activeActions = {} -- 1089
	do -- 1089
		i = 0 -- 1091
		while i < #slots do -- 1091
			local slot = slots[i + 1] -- 1092
			local box = cardBoxes[i + 1] -- 1093
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1094
			local acts = actionsForSlot(slot) -- 1095
			if self.saveSelected == i then -- 1095
				activeActions = acts -- 1097
				if self.saveActionSelected >= #acts then -- 1097
					self.saveActionSelected = 0 -- 1099
				end -- 1099
			end -- 1099
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1103
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1104
			uiInkDraw:drawRect( -- 1105
				box, -- 1105
				cardBg, -- 1105
				active and 1.3 or 0.8, -- 1105
				toColor(cardBorder, active and 225 or 120) -- 1105
			) -- 1105
			if active then -- 1105
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1107
				drawSilkRibbon( -- 1108
					uiDraw, -- 1108
					uiArt, -- 1108
					"save_rib_" .. tostring(i), -- 1108
					panelX + panelW * 0.5, -- 1108
					box.y + box.height * 0.5, -- 1108
					panelW + 10, -- 1108
					box.height - 6, -- 1108
					PALETTE.rougeSoft, -- 1108
					0.24 * breathe, -- 1108
					0 -- 1108
				) -- 1108
				drawBlossomDot( -- 1109
					uiInkDraw, -- 1109
					uiArt, -- 1109
					"save_dot_" .. tostring(i), -- 1109
					box.x + 22, -- 1109
					box.y + box.height - 28, -- 1109
					13, -- 1109
					PALETTE.rouge, -- 1109
					0.96, -- 1109
					4 -- 1109
				) -- 1109
				fillRadialGlow( -- 1110
					uiGlow, -- 1110
					box.x + 22, -- 1110
					box.y + box.height - 28, -- 1110
					18, -- 1110
					14, -- 1110
					toColor(PALETTE.rouge, 24 * breathe), -- 1110
					Color(182, 58, 56, 0), -- 1110
					10 -- 1110
				) -- 1110
			else -- 1110
				drawBlossomDot( -- 1112
					uiInkDraw, -- 1112
					uiArt, -- 1112
					"save_dot_" .. tostring(i), -- 1112
					box.x + 22, -- 1112
					box.y + box.height - 28, -- 1112
					7, -- 1112
					PALETTE.silkDim, -- 1112
					0.48, -- 1112
					3 -- 1112
				) -- 1112
			end -- 1112
			local titleX = box.x + 44 -- 1115
			local titleY = box.y + box.height - 28 -- 1116
			texts:put( -- 1117
				"md", -- 1117
				slotTitleOf(slot.id), -- 1117
				titleX, -- 1117
				titleY, -- 1117
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1117
				0, -- 1117
				0.5, -- 1117
				"Left", -- 1117
				2.2, -- 1117
				active and 1 or 0.88, -- 1117
				0.08 -- 1117
			) -- 1117
			if slot.exists then -- 1117
				local rt = themeOf(slot.roomKey) -- 1120
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1121
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1122
				texts:put( -- 1123
					"sm", -- 1123
					chapTag, -- 1123
					titleX + 118, -- 1123
					titleY, -- 1123
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1123
					0, -- 1123
					0.5, -- 1123
					"Left", -- 1123
					1.4, -- 1123
					0.94, -- 1123
					0.08 -- 1123
				) -- 1123
				local parts = {} -- 1125
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1126
				local dur = formatPlayDuration(slot.playSeconds) -- 1127
				if dur ~= "" then -- 1127
					parts[#parts + 1] = "时长 " .. dur -- 1129
				end -- 1129
				local savedStr = formatSavedAt(slot.savedAt) -- 1131
				if savedStr ~= "" then -- 1131
					parts[#parts + 1] = "保存于 " .. savedStr -- 1133
				end -- 1133
				if slot.recovered then -- 1133
					parts[#parts + 1] = "备份恢复" -- 1136
				end -- 1136
				texts:put( -- 1138
					"xs", -- 1138
					table.concat(parts, "   ·   "), -- 1138
					titleX, -- 1138
					box.y + 26, -- 1138
					toColor(PALETTE.textDim), -- 1138
					0, -- 1138
					0.5, -- 1138
					"Left", -- 1138
					0.8, -- 1138
					0.88, -- 1138
					0.08 -- 1138
				) -- 1138
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1138
				texts:put( -- 1140
					"sm", -- 1140
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1140
					titleX + 118, -- 1140
					titleY, -- 1140
					toColor(PALETTE.rouge), -- 1140
					0, -- 1140
					0.5, -- 1140
					"Left", -- 1140
					1.4, -- 1140
					0.94, -- 1140
					0.08 -- 1140
				) -- 1140
				texts:put( -- 1141
					"xs", -- 1141
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1141
					titleX, -- 1141
					box.y + 26, -- 1141
					toColor(PALETTE.textDim), -- 1141
					0, -- 1141
					0.5, -- 1141
					"Left", -- 1141
					0.8, -- 1141
					0.82, -- 1141
					0.08 -- 1141
				) -- 1141
			else -- 1141
				texts:put( -- 1143
					"sm", -- 1143
					"空档", -- 1143
					titleX + 118, -- 1143
					titleY, -- 1143
					toColor(PALETTE.textDim), -- 1143
					0, -- 1143
					0.5, -- 1143
					"Left", -- 1143
					1.4, -- 1143
					0.72, -- 1143
					0.08 -- 1143
				) -- 1143
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1144
				texts:put( -- 1153
					"xs", -- 1153
					emptyTip, -- 1153
					titleX, -- 1153
					box.y + 26, -- 1153
					toColor(PALETTE.textDim), -- 1153
					0, -- 1153
					0.5, -- 1153
					"Left", -- 1153
					0.8, -- 1153
					0.7, -- 1153
					0.08 -- 1153
				) -- 1153
			end -- 1153
			local touchBtn = frame.mode == "touch" -- 1157
			local btnW = touchBtn and 102 or 88 -- 1158
			local btnH = touchBtn and 38 or 30 -- 1159
			local btnGap = touchBtn and 10 or 8 -- 1160
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1161
			local actStartX = box.x + box.width - 18 - totalActW -- 1162
			local actY = box.y + (box.height - btnH) * 0.5 -- 1163
			local rowBtnBoxes = {} -- 1164
			local ai = 0 -- 1165
			do -- 1165
				ai = 0 -- 1166
				while ai < #acts do -- 1166
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1167
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1168
					local btnFocused = active and self.saveActionSelected == ai -- 1169
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1170
					local highlight = btnFocused or btnHover -- 1171
					local isDel = acts[ai + 1].id == "delete" -- 1172
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1173
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1176
					uiInkDraw:drawRect( -- 1179
						bx, -- 1179
						bg, -- 1179
						1, -- 1179
						toColor(bd, highlight and 235 or 135) -- 1179
					) -- 1179
					texts:put( -- 1180
						"xs", -- 1181
						acts[ai + 1].zh, -- 1182
						bx.x + bx.width * 0.5, -- 1183
						bx.y + bx.height * 0.5, -- 1184
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1185
						0.5, -- 1186
						0.5, -- 1187
						"Center", -- 1188
						0.8, -- 1189
						highlight and 1 or 0.86, -- 1190
						0.08 -- 1191
					) -- 1191
					ai = ai + 1 -- 1166
				end -- 1166
			end -- 1166
			if self.saveSelected == i then -- 1166
				activeActionBoxes = rowBtnBoxes -- 1195
			end -- 1195
			i = i + 1 -- 1091
		end -- 1091
	end -- 1091
	local backX = marginX -- 1199
	local backY = 38 + frame.safe.bottom * 0.45 -- 1200
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1201
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1202
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1203
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1206
	drawSilkKeycap( -- 1207
		uiInkDraw, -- 1207
		texts, -- 1207
		backX, -- 1207
		backY + 4, -- 1207
		savesKeyW, -- 1207
		24, -- 1207
		savesBackKey, -- 1207
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1207
		0.92, -- 1207
		backHover -- 1207
	) -- 1207
	texts:put( -- 1208
		"sm", -- 1208
		fromPause and "返回暂停" or "返回标题", -- 1208
		backX + savesKeyW + 12, -- 1208
		backY + 16, -- 1208
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1208
		0, -- 1208
		0.5, -- 1208
		"Left", -- 1208
		1.8, -- 1208
		0.9, -- 1208
		0.08 -- 1208
	) -- 1208
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1209
	texts:put( -- 1214
		"xs", -- 1214
		savesRightHint, -- 1214
		w - marginX, -- 1214
		backY + 16, -- 1214
		toColor(PALETTE.textDim), -- 1214
		1, -- 1214
		0.5, -- 1214
		"Right", -- 1214
		1.2, -- 1214
		0.78, -- 1214
		0.08 -- 1214
	) -- 1214
	if self.saveConfirmKind ~= "" then -- 1214
		local isDel = self.saveConfirmKind == "delete" -- 1217
		local dlgRes = self:drawConfirmDialog( -- 1218
			frame, -- 1219
			uiDraw, -- 1220
			uiInkDraw, -- 1221
			uiArt, -- 1222
			texts, -- 1223
			w, -- 1224
			h, -- 1225
			isDel and "删除存档" or "覆盖存档", -- 1226
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1227
			isDel and "确认删除" or "确认覆盖", -- 1230
			"取消", -- 1231
			self.saveConfirmSel, -- 1232
			function(sel) -- 1233
				self.saveConfirmSel = sel -- 1234
			end -- 1233
		) -- 1233
		if dlgRes == "confirm" then -- 1233
			local kind = self.saveConfirmKind -- 1238
			local slotId = self.saveConfirmSlot -- 1239
			self.saveConfirmKind = "" -- 1240
			self:resetInput() -- 1241
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1242
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1243
		end -- 1243
		if dlgRes == "cancel" then -- 1243
			self.saveConfirmKind = "" -- 1246
			self:emitSound("back") -- 1247
			self:resetInput() -- 1248
		end -- 1248
		return {type = "none"} -- 1250
	end -- 1250
	if frame.click and backHover then -- 1250
		self:emitSound("back") -- 1254
		return backAction -- 1255
	end -- 1255
	if #activeActions > 0 then -- 1255
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1259
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1259
			self.saveActionSelected = hitAct -- 1261
			self:emitSound("hover") -- 1262
		end -- 1262
		if frame.keys.left then -- 1262
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1265
			self:emitSound("hover") -- 1266
		elseif frame.keys.right then -- 1266
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1268
			self:emitSound("hover") -- 1269
		end -- 1269
		local triggerIdx = -1 -- 1272
		if frame.click and hitAct >= 0 then -- 1272
			self.saveActionSelected = hitAct -- 1274
			triggerIdx = hitAct -- 1275
		elseif frame.keys.confirm then -- 1275
			triggerIdx = self.saveActionSelected -- 1277
		end -- 1277
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1277
			local chosen = activeActions[triggerIdx + 1] -- 1281
			local slot = slots[self.saveSelected + 1] -- 1282
			if chosen.id == "load" then -- 1282
				self:emitSound("start") -- 1284
				self:resetInput() -- 1285
				return {type = "loadSlot", slot = slot.id} -- 1286
			end -- 1286
			if chosen.id == "save" then -- 1286
				if slot.status ~= "missing" then -- 1286
					self.saveConfirmKind = "overwrite" -- 1290
					self.saveConfirmSlot = slot.id -- 1291
					self.saveConfirmSel = 1 -- 1292
					self:emitSound("confirm") -- 1293
					self:resetInput() -- 1294
					return {type = "none"} -- 1295
				end -- 1295
				self:emitSound("confirm") -- 1297
				self:resetInput() -- 1298
				return {type = "saveSlot", slot = slot.id} -- 1299
			end -- 1299
			if chosen.id == "delete" then -- 1299
				self.saveConfirmKind = "delete" -- 1302
				self.saveConfirmSlot = slot.id -- 1303
				self.saveConfirmSel = 1 -- 1304
				self:emitSound("confirm") -- 1305
				self:resetInput() -- 1306
				return {type = "none"} -- 1307
			end -- 1307
		end -- 1307
	end -- 1307
	return {type = "none"} -- 1312
end -- 1005
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1315
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1325
	if frame.back or frame.rightClick then -- 1325
		self:emitSound("back") -- 1327
		return back -- 1328
	end -- 1328
	local extraH = math.max(0, h - 720) -- 1331
	local marginX = math.max( -- 1332
		96, -- 1332
		56 + math.max(frame.safe.left, frame.safe.right) -- 1332
	) -- 1332
	local splitTrack = #CHAPTERS > 8 -- 1333
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1334
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1335
	local rowGap = 68 -- 1336
	local trackX0 = marginX + 34 -- 1337
	local trackX1 = w - marginX - 34 -- 1338
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1339
	local stationBoxes = {} -- 1341
	local s = 0 -- 1342
	do -- 1342
		s = 0 -- 1343
		while s < #CHAPTERS do -- 1343
			local sx = trackX0 + s % perRow * stepX -- 1344
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1345
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1346
			s = s + 1 -- 1343
		end -- 1343
	end -- 1343
	local prevSelected = self.chapterSelected -- 1349
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1350
	local keys = frame.keys -- 1351
	if frame.click and hitStation >= 0 then -- 1351
		self.chapterSelected = hitStation -- 1353
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1353
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1355
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1356
	elseif keys.down and self.chapterSelected < perRow then -- 1356
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1358
	elseif keys.up and self.chapterSelected >= perRow then -- 1358
		self.chapterSelected = self.chapterSelected - perRow -- 1360
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1360
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1362
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1363
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1363
		self.chapterSelected = hitStation -- 1365
	end -- 1365
	if self.chapterSelected ~= prevSelected then -- 1365
		self:emitSound("hover") -- 1368
	end -- 1368
	uiDraw:drawRect( -- 1371
		Rect(0, 0, w, h), -- 1371
		Color(10, 12, 19, 198) -- 1371
	) -- 1371
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1373
	texts:put( -- 1374
		"banner", -- 1374
		"选择章节", -- 1374
		marginX, -- 1374
		topHeadY, -- 1374
		toColor(PALETTE.textBright), -- 1374
		0, -- 1374
		0.5, -- 1374
		"Left", -- 1374
		4.5, -- 1374
		0.96, -- 1374
		0.1 -- 1374
	) -- 1374
	drawHairline( -- 1375
		uiInkDraw, -- 1375
		uiArt, -- 1375
		"chap_top_line", -- 1375
		w * 0.5, -- 1375
		topHeadY - 34, -- 1375
		w - marginX * 2, -- 1375
		PALETTE.silkDim, -- 1375
		0.6, -- 1375
		true, -- 1375
		2 -- 1375
	) -- 1375
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1377
	local activeRoom = activeEntry.room -- 1378
	local theme = themeOf(activeRoom.key) -- 1379
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1380
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1381
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1382
	local winX = marginX -- 1383
	local winY = 266 + extraH * 0.44 -- 1384
	local winW = math.min( -- 1385
		520, -- 1385
		math.max(360, (w - marginX * 2) * 0.46) -- 1385
	) -- 1385
	local winH = 296 -- 1386
	local winBox = Rect(winX, winY, winW, winH) -- 1387
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1388
	uiArt:tryPlace( -- 1390
		"ink_frame_mask", -- 1390
		"chap_win_shadow", -- 1390
		winX + winW * 0.5, -- 1390
		winY + winH * 0.5, -- 1390
		winW + 40, -- 1390
		winH + 34, -- 1390
		{ -- 1390
			color = toColor(PALETTE.inkVoid), -- 1391
			opacity = 0.88, -- 1391
			layer = -2 -- 1391
		} -- 1391
	) -- 1391
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1393
	uiArt:tryPlace( -- 1394
		bgSlot, -- 1394
		"chap_win_art", -- 1394
		winX + winW * 0.5, -- 1394
		winY + 4, -- 1394
		winW - 8, -- 1394
		winH - 8, -- 1394
		{opacity = 0.92, layer = -1} -- 1394
	) -- 1394
	fillVGradRect( -- 1397
		uiInkDraw, -- 1397
		winX, -- 1397
		winY, -- 1397
		winW, -- 1397
		56, -- 1397
		Color(10, 12, 19, 200), -- 1397
		Color(10, 12, 19, 0) -- 1397
	) -- 1397
	fillVGradRect( -- 1398
		uiInkDraw, -- 1398
		winX, -- 1398
		winY + winH - 36, -- 1398
		winW, -- 1398
		36, -- 1398
		Color(10, 12, 19, 0), -- 1398
		Color(10, 12, 19, 130) -- 1398
	) -- 1398
	fillHGradRect( -- 1399
		uiInkDraw, -- 1399
		winX, -- 1399
		winY, -- 1399
		34, -- 1399
		winH, -- 1399
		Color(10, 12, 19, 135), -- 1399
		Color(10, 12, 19, 0) -- 1399
	) -- 1399
	fillHGradRect( -- 1400
		uiInkDraw, -- 1400
		winX + winW - 34, -- 1400
		winY, -- 1400
		34, -- 1400
		winH, -- 1400
		Color(10, 12, 19, 0), -- 1400
		Color(10, 12, 19, 135) -- 1400
	) -- 1400
	drawFiligreeCorners( -- 1401
		uiInkDraw, -- 1401
		uiArt, -- 1401
		"chap_win_frame", -- 1401
		winX, -- 1401
		winY, -- 1401
		winW, -- 1401
		winH, -- 1401
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1401
		winHover and 0.92 or 0.72, -- 1401
		34, -- 1401
		true, -- 1401
		3 -- 1401
	) -- 1401
	texts:put( -- 1403
		"xs", -- 1403
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1403
		winX + 20, -- 1403
		winY + 22, -- 1403
		toColor(PALETTE.textMid), -- 1403
		0, -- 1403
		0.5, -- 1403
		"Left", -- 1403
		1.8, -- 1403
		0.9, -- 1403
		0.08 -- 1403
	) -- 1403
	local infoX = winX + winW + 40 -- 1405
	local infoW = math.max(240, w - marginX - infoX) -- 1406
	local infoCenterY = winY + winH * 0.5 -- 1407
	drawMistCurve( -- 1408
		uiArt, -- 1408
		"chap_info_mist", -- 1408
		infoX + infoW * 0.5, -- 1408
		infoCenterY + 36, -- 1408
		math.min(420, infoW + 24), -- 1408
		88, -- 1408
		theme.accent, -- 1408
		0.22, -- 1408
		-1 -- 1408
	) -- 1408
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1410
	texts:put( -- 1411
		"xs", -- 1411
		theme.volumeTagZh, -- 1411
		infoX, -- 1411
		winY + winH - 44, -- 1411
		toColor(volCol), -- 1411
		0, -- 1411
		0.5, -- 1411
		"Left", -- 1411
		2.8, -- 1411
		0.92, -- 1411
		0.08 -- 1411
	) -- 1411
	local sep = " · " -- 1413
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1414
	local titleY = winY + winH - 98 -- 1415
	if theme.backdropKey ~= nil then -- 1415
		texts:put( -- 1417
			"lg", -- 1417
			activeTitleZh, -- 1417
			infoX, -- 1417
			titleY, -- 1417
			toColor(PALETTE.textBright) -- 1417
		) -- 1417
	elseif sIdx > 0 then -- 1417
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1419
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1420
		local lw = visualTextWidth(leftPart, 40) -- 1421
		texts:put( -- 1422
			"banner", -- 1422
			leftPart, -- 1422
			infoX, -- 1422
			titleY, -- 1422
			toColor(PALETTE.textBright), -- 1422
			0, -- 1422
			0.5, -- 1422
			"Left", -- 1422
			2, -- 1422
			1, -- 1422
			0.1 -- 1422
		) -- 1422
		drawBlossomDot( -- 1423
			uiInkDraw, -- 1423
			uiArt, -- 1423
			"chap_title_dot", -- 1423
			infoX + lw + 16, -- 1423
			titleY - 2, -- 1423
			11, -- 1423
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1423
			0.9, -- 1423
			4 -- 1423
		) -- 1423
		texts:put( -- 1424
			"banner", -- 1424
			rightPart, -- 1424
			infoX + lw + 32, -- 1424
			titleY, -- 1424
			toColor(PALETTE.textBright), -- 1424
			0, -- 1424
			0.5, -- 1424
			"Left", -- 1424
			2, -- 1424
			1, -- 1424
			0.1 -- 1424
		) -- 1424
	else -- 1424
		texts:put( -- 1426
			"banner", -- 1426
			activeTitleZh, -- 1426
			infoX, -- 1426
			titleY, -- 1426
			toColor(PALETTE.textBright), -- 1426
			0, -- 1426
			0.5, -- 1426
			"Left", -- 1426
			2.4, -- 1426
			1, -- 1426
			0.1 -- 1426
		) -- 1426
	end -- 1426
	drawHairline( -- 1429
		uiInkDraw, -- 1429
		uiArt, -- 1429
		"chap_info_line", -- 1429
		infoX + math.min(185, infoW * 0.5), -- 1429
		titleY - 36, -- 1429
		math.min(370, infoW), -- 1429
		PALETTE.silkDim, -- 1429
		0.58, -- 1429
		false, -- 1429
		2 -- 1429
	) -- 1429
	texts:put( -- 1430
		"sm", -- 1430
		activeWhisper, -- 1430
		infoX, -- 1430
		titleY - 72, -- 1430
		toColor(PALETTE.textMid), -- 1430
		0, -- 1430
		0.5, -- 1430
		"Left", -- 1430
		0.8, -- 1430
		0.94, -- 1430
		0.08 -- 1430
	) -- 1430
	local goX = infoX -- 1432
	local goY = winY + 26 -- 1433
	local goW = 220 -- 1434
	local goH = 42 -- 1435
	local goBox = Rect(goX, goY, goW, goH) -- 1436
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1437
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1438
	drawSilkRibbon( -- 1439
		uiDraw, -- 1439
		uiArt, -- 1439
		"chap_go_rib", -- 1439
		goX + 106, -- 1439
		goY + 21, -- 1439
		250, -- 1439
		40, -- 1439
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1439
		(goHover and 0.68 or 0.46) * breathe, -- 1439
		0 -- 1439
	) -- 1439
	drawHairline( -- 1440
		uiInkDraw, -- 1440
		uiArt, -- 1440
		"chap_go_line", -- 1440
		goX + 94, -- 1440
		goY + 3, -- 1440
		196, -- 1440
		PALETTE.silkLine, -- 1440
		goHover and 0.68 or 0.4, -- 1440
		false, -- 1440
		2 -- 1440
	) -- 1440
	drawBlossomDot( -- 1441
		uiInkDraw, -- 1441
		uiArt, -- 1441
		"chap_go_dot", -- 1441
		goX + 14, -- 1441
		goY + 21, -- 1441
		14, -- 1441
		PALETTE.rouge, -- 1441
		0.96, -- 1441
		4 -- 1441
	) -- 1441
	texts:put( -- 1442
		"md", -- 1442
		"入此卷章", -- 1442
		goX + 34, -- 1442
		goY + 21, -- 1442
		toColor(PALETTE.textBright), -- 1442
		0, -- 1442
		0.5, -- 1442
		"Left", -- 1442
		3.8, -- 1442
		1, -- 1442
		0.1 -- 1442
	) -- 1442
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1443
	texts:put( -- 1444
		"xs", -- 1444
		chapConfirmTag, -- 1444
		goX + 156, -- 1444
		goY + 21, -- 1444
		toColor(PALETTE.textDim), -- 1444
		0, -- 1444
		0.5, -- 1444
		"Left", -- 1444
		1, -- 1444
		0.82, -- 1444
		0.08 -- 1444
	) -- 1444
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1446
	local veilH = splitTrack and 156 or 126 -- 1447
	drawSilkVeil( -- 1448
		uiDraw, -- 1448
		uiArt, -- 1448
		"chap_track_veil", -- 1448
		w * 0.5, -- 1448
		veilCenterY, -- 1448
		w - marginX * 1.1, -- 1448
		veilH, -- 1448
		PALETTE.inkWash, -- 1448
		0.72, -- 1448
		-2 -- 1448
	) -- 1448
	drawMistCurve( -- 1449
		uiArt, -- 1449
		"chap_track_mist", -- 1449
		w * 0.5, -- 1449
		trackY, -- 1449
		trackX1 - trackX0 + 160, -- 1449
		74, -- 1449
		PALETTE.inkMist, -- 1449
		0.62, -- 1449
		-1 -- 1449
	) -- 1449
	uiInkDraw:drawSegment( -- 1450
		Vec2(trackX0, trackY), -- 1450
		Vec2(trackX1, trackY), -- 1450
		0.9, -- 1450
		toColor(PALETTE.silkDim, 145) -- 1450
	) -- 1450
	if splitTrack then -- 1450
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1453
		uiInkDraw:drawSegment( -- 1454
			Vec2(trackX0, trackY - rowGap), -- 1454
			Vec2(lastX, trackY - rowGap), -- 1454
			0.9, -- 1454
			toColor(PALETTE.silkDim, 145) -- 1454
		) -- 1454
	else -- 1454
		local midDivX = trackX0 + stepX * 3.5 -- 1456
		uiInkDraw:drawSegment( -- 1457
			Vec2(midDivX, trackY - 12), -- 1457
			Vec2(midDivX, trackY + 12), -- 1457
			0.8, -- 1457
			toColor(PALETTE.silkDim, 120) -- 1457
		) -- 1457
		texts:put( -- 1458
			"xs", -- 1458
			"上卷 · 孤城护童", -- 1458
			trackX0 + stepX * 1.5, -- 1458
			trackY + 52, -- 1458
			toColor(PALETTE.cyan), -- 1458
			0.5, -- 1458
			0.5, -- 1458
			"Center", -- 1458
			2.2, -- 1458
			0.88, -- 1458
			0.08 -- 1458
		) -- 1458
		texts:put( -- 1459
			"xs", -- 1459
			"下卷 · 独赴北塔", -- 1459
			trackX0 + stepX * 5.5, -- 1459
			trackY + 52, -- 1459
			toColor(PALETTE.amber), -- 1459
			0.5, -- 1459
			0.5, -- 1459
			"Center", -- 1459
			2.2, -- 1459
			0.88, -- 1459
			0.08 -- 1459
		) -- 1459
	end -- 1459
	local i = 0 -- 1462
	do -- 1462
		i = 0 -- 1463
		while i < #CHAPTERS do -- 1463
			local box = stationBoxes[i + 1] -- 1464
			local sx = box.x + box.width * 0.5 -- 1465
			local sy = box.y + box.height * 0.5 -- 1466
			local entry = CHAPTERS[i + 1] -- 1467
			local rt = themeOf(entry.room.key) -- 1468
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1469
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1470
			local active = self.chapterSelected == i -- 1471
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1472
			if active then -- 1472
				fillRadialGlow( -- 1475
					uiGlow, -- 1475
					sx, -- 1475
					sy, -- 1475
					26, -- 1475
					26, -- 1475
					toColor(PALETTE.rouge, 36 * breathe), -- 1475
					Color(182, 58, 56, 0), -- 1475
					12 -- 1475
				) -- 1475
				uiArt:tryPlace( -- 1476
					"ink_enso_fine", -- 1476
					"chap_st_ring_" .. tostring(i), -- 1476
					sx, -- 1476
					sy, -- 1476
					32, -- 1476
					32, -- 1476
					{ -- 1476
						color = toColor(PALETTE.silkLine), -- 1477
						opacity = 0.78, -- 1477
						angle = self.time * 18, -- 1477
						layer = 3 -- 1477
					} -- 1477
				) -- 1477
				drawBlossomDot( -- 1479
					uiInkDraw, -- 1479
					uiArt, -- 1479
					"chap_st_dot_" .. tostring(i), -- 1479
					sx, -- 1479
					sy, -- 1479
					17, -- 1479
					PALETTE.rouge, -- 1479
					0.98, -- 1479
					4 -- 1479
				) -- 1479
			else -- 1479
				uiArt:tryPlace( -- 1481
					"ink_enso_fine", -- 1481
					"chap_st_ring_" .. tostring(i), -- 1481
					sx, -- 1481
					sy, -- 1481
					16, -- 1481
					16, -- 1481
					{ -- 1481
						color = toColor(nodeCol), -- 1482
						opacity = 0.62, -- 1482
						layer = 3 -- 1482
					} -- 1482
				) -- 1482
				drawBlossomDot( -- 1484
					uiInkDraw, -- 1484
					uiArt, -- 1484
					"chap_st_dot_" .. tostring(i), -- 1484
					sx, -- 1484
					sy, -- 1484
					7, -- 1484
					PALETTE.silkLine, -- 1484
					0.72, -- 1484
					4 -- 1484
				) -- 1484
			end -- 1484
			if not splitTrack then -- 1484
				texts:put( -- 1488
					"xs", -- 1488
					rt.numeralZh, -- 1488
					sx, -- 1488
					sy + 25, -- 1488
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1488
					0.5, -- 1488
					0.5, -- 1488
					"Center", -- 1488
					0, -- 1488
					active and 1 or 0.88, -- 1488
					0.08 -- 1488
				) -- 1488
			end -- 1488
			texts:put( -- 1490
				"xs", -- 1490
				entryShortName, -- 1490
				sx, -- 1490
				sy - 26, -- 1490
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1490
				0.5, -- 1490
				0.5, -- 1490
				"Center", -- 1490
				1, -- 1490
				active and 1 or 0.84, -- 1490
				0.08 -- 1490
			) -- 1490
			i = i + 1 -- 1463
		end -- 1463
	end -- 1463
	local backX = marginX -- 1493
	local backY = 40 + frame.safe.bottom * 0.45 -- 1494
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1495
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1496
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1497
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1498
	drawSilkKeycap( -- 1499
		uiInkDraw, -- 1499
		texts, -- 1499
		backX, -- 1499
		backY + 5, -- 1499
		48, -- 1499
		24, -- 1499
		chapBackTag, -- 1499
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1499
		0.92, -- 1499
		backHover -- 1499
	) -- 1499
	texts:put( -- 1500
		"sm", -- 1500
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1500
		backX + 60, -- 1500
		backY + 17, -- 1500
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1500
		0, -- 1500
		0.5, -- 1500
		"Left", -- 1500
		1.8, -- 1500
		0.9, -- 1500
		0.08 -- 1500
	) -- 1500
	texts:put( -- 1501
		"xs", -- 1501
		chapFooter, -- 1501
		w - marginX, -- 1501
		backY + 17, -- 1501
		toColor(PALETTE.textDim), -- 1501
		1, -- 1501
		0.5, -- 1501
		"Right", -- 1501
		1.2, -- 1501
		0.75, -- 1501
		0.08 -- 1501
	) -- 1501
	if frame.click and backHover then -- 1501
		self:emitSound("back") -- 1504
		return back -- 1505
	end -- 1505
	local ____temp_4 -- 1508
	if frame.mode == "touch" then -- 1508
		____temp_4 = hitStation >= 0 and hitStation == prevSelected -- 1509
	else -- 1509
		____temp_4 = hitStation >= 0 -- 1510
	end -- 1510
	local stationConfirmed = ____temp_4 -- 1508
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1508
		self:emitSound("start") -- 1512
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1513
	end -- 1513
	return {type = "none"} -- 1519
end -- 1315
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1523
	if backLabel == nil then -- 1523
		backLabel = "返回标题" -- 1532
	end -- 1532
	local target = getActiveTarget() -- 1534
	local tabs = target.controlsGuideTabs -- 1535
	local hasMultipleTabs = #tabs > 1 -- 1536
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1536
		tabs, -- 1537
		function(____, t) return t.mode == self.controlsTab end -- 1537
	) < 0 then -- 1537
		self.controlsTab = __TS__ArrayFindIndex( -- 1538
			tabs, -- 1538
			function(____, t) return t.mode == frame.mode end -- 1538
		) >= 0 and frame.mode or tabs[1].mode -- 1538
	end -- 1538
	local marginX = math.max( -- 1540
		96, -- 1540
		56 + math.max(frame.safe.left, frame.safe.right) -- 1540
	) -- 1540
	local tabW = 92 -- 1541
	local tabH = 28 -- 1542
	local tabGap = 10 -- 1543
	local tabBoxes = {} -- 1544
	local hitTab = -1 -- 1545
	if hasMultipleTabs then -- 1545
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1547
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1548
		local k = 0 -- 1549
		do -- 1549
			k = 0 -- 1550
			while k < #tabs do -- 1550
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1551
				k = k + 1 -- 1550
			end -- 1550
		end -- 1550
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1553
		if frame.click and hitTab >= 0 then -- 1553
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1553
				self:emitSound("toggle") -- 1556
			end -- 1556
			self.controlsTab = tabs[hitTab + 1].mode -- 1558
			self.controlsTabManual = true -- 1559
		elseif frame.keys.left or frame.prevTab then -- 1559
			local cur = __TS__ArrayFindIndex( -- 1561
				tabs, -- 1561
				function(____, t) return t.mode == self.controlsTab end -- 1561
			) -- 1561
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1562
			self.controlsTabManual = true -- 1563
			self:emitSound("toggle") -- 1564
		elseif frame.keys.right or frame.nextTab then -- 1564
			local cur = __TS__ArrayFindIndex( -- 1566
				tabs, -- 1566
				function(____, t) return t.mode == self.controlsTab end -- 1566
			) -- 1566
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1567
			self.controlsTabManual = true -- 1568
			self:emitSound("toggle") -- 1569
		end -- 1569
	end -- 1569
	local backX = marginX -- 1573
	local backY = 40 + frame.safe.bottom * 0.45 -- 1574
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1575
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1576
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1576
		self:emitSound("back") -- 1578
		return {type = "backTitle"} -- 1579
	end -- 1579
	uiDraw:drawRect( -- 1581
		Rect(0, 0, w, h), -- 1581
		Color(10, 12, 19, 204) -- 1581
	) -- 1581
	local guide = target:controlsGuideRows(self.controlsTab) -- 1583
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1584
	texts:put( -- 1585
		"banner", -- 1585
		"执器要诀", -- 1585
		marginX, -- 1585
		topHeadY, -- 1585
		toColor(PALETTE.textBright), -- 1585
		0, -- 1585
		0.5, -- 1585
		"Left", -- 1585
		4.5, -- 1585
		0.96, -- 1585
		0.1 -- 1585
	) -- 1585
	texts:put( -- 1586
		"xs", -- 1586
		guide.subtitle, -- 1586
		marginX + 196, -- 1586
		topHeadY - 4, -- 1586
		toColor(PALETTE.textDim), -- 1586
		0, -- 1586
		0.5, -- 1586
		"Left", -- 1586
		1.8, -- 1586
		0.85, -- 1586
		0.08 -- 1586
	) -- 1586
	drawHairline( -- 1587
		uiInkDraw, -- 1587
		uiArt, -- 1587
		"ctrl_top_line", -- 1587
		w * 0.5, -- 1587
		topHeadY - 34, -- 1587
		w - marginX * 2, -- 1587
		PALETTE.silkDim, -- 1587
		0.6, -- 1587
		true, -- 1587
		2 -- 1587
	) -- 1587
	if hasMultipleTabs then -- 1587
		local ti = 0 -- 1590
		do -- 1590
			ti = 0 -- 1591
			while ti < #tabBoxes do -- 1591
				local tb = tabBoxes[ti + 1] -- 1592
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1593
				local hoverTab = hitTab == ti -- 1594
				uiInkDraw:drawRect( -- 1595
					tb, -- 1596
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1597
					0.9, -- 1598
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1599
				) -- 1599
				texts:put( -- 1601
					"xs", -- 1602
					tabs[ti + 1].label, -- 1603
					tb.x + tb.width * 0.5, -- 1604
					tb.y + tb.height * 0.5, -- 1605
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1606
					0.5, -- 1607
					0.5, -- 1608
					"Center", -- 1609
					0.8, -- 1610
					activeTab and 0.98 or 0.82, -- 1611
					0.08 -- 1612
				) -- 1612
				ti = ti + 1 -- 1591
			end -- 1591
		end -- 1591
	end -- 1591
	local extraH = math.max(0, h - 720) -- 1617
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1618
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1619
	drawFiligreeCorners( -- 1620
		uiInkDraw, -- 1620
		uiArt, -- 1620
		"ctrl_outer", -- 1620
		marginX, -- 1620
		areaY, -- 1620
		w - marginX * 2, -- 1620
		areaH, -- 1620
		PALETTE.silkDim, -- 1620
		0.52, -- 1620
		34, -- 1620
		false, -- 1620
		2 -- 1620
	) -- 1620
	local midX = w * 0.5 -- 1622
	uiArt:tryPlace( -- 1623
		"ink_vstream", -- 1623
		"ctrl_mid_stream", -- 1623
		midX, -- 1623
		areaY + areaH * 0.5, -- 1623
		32, -- 1623
		areaH - 18, -- 1623
		{ -- 1623
			color = toColor(PALETTE.silkDim), -- 1624
			opacity = 0.52, -- 1624
			layer = 1 -- 1624
		} -- 1624
	) -- 1624
	drawBlossomDot( -- 1626
		uiInkDraw, -- 1626
		uiArt, -- 1626
		"ctrl_mid_dot", -- 1626
		midX, -- 1626
		areaY + areaH * 0.5, -- 1626
		11, -- 1626
		PALETTE.silkLine, -- 1626
		0.62, -- 1626
		3 -- 1626
	) -- 1626
	local leftColX = marginX + 34 -- 1628
	local colW = midX - leftColX - 42 -- 1629
	local headY = areaY + areaH - 34 -- 1630
	local rowStep = 52 + extraH * 0.08 -- 1631
	drawBlossomDot( -- 1633
		uiInkDraw, -- 1633
		uiArt, -- 1633
		"ctrl_l_dot", -- 1633
		leftColX + 8, -- 1633
		headY, -- 1633
		12, -- 1633
		PALETTE.cyan, -- 1633
		0.88, -- 1633
		3 -- 1633
	) -- 1633
	texts:put( -- 1634
		"md", -- 1634
		"周戍 · 护送与交锋", -- 1634
		leftColX + 26, -- 1634
		headY, -- 1634
		toColor(PALETTE.cyanCore), -- 1634
		0, -- 1634
		0.5, -- 1634
		"Left", -- 1634
		2.4, -- 1634
		0.98, -- 1634
		0.08 -- 1634
	) -- 1634
	drawHairline( -- 1635
		uiInkDraw, -- 1635
		uiArt, -- 1635
		"ctrl_l_line", -- 1635
		leftColX + colW * 0.5, -- 1635
		headY - 24, -- 1635
		colW, -- 1635
		PALETTE.cyanDim, -- 1635
		0.58, -- 1635
		false, -- 1635
		2 -- 1635
	) -- 1635
	local i = 0 -- 1637
	local keycapW = 160 -- 1638
	do -- 1638
		i = 0 -- 1639
		while i < #guide.soldierRows do -- 1639
			local ry = headY - 66 - i * rowStep -- 1640
			drawSilkKeycap( -- 1641
				uiInkDraw, -- 1641
				texts, -- 1641
				leftColX + 2, -- 1641
				ry - 13, -- 1641
				keycapW, -- 1641
				26, -- 1641
				guide.soldierRows[i + 1][1], -- 1641
				PALETTE.cyan, -- 1641
				0.92, -- 1641
				false -- 1641
			) -- 1641
			texts:put( -- 1642
				"sm", -- 1642
				guide.soldierRows[i + 1][2], -- 1642
				leftColX + keycapW + 16, -- 1642
				ry, -- 1642
				toColor(PALETTE.textBright), -- 1642
				0, -- 1642
				0.5, -- 1642
				"Left", -- 1642
				0.8, -- 1642
				0.92, -- 1642
				0.08 -- 1642
			) -- 1642
			i = i + 1 -- 1639
		end -- 1639
	end -- 1639
	local rightColX = midX + 44 -- 1645
	drawBlossomDot( -- 1646
		uiInkDraw, -- 1646
		uiArt, -- 1646
		"ctrl_r_dot", -- 1646
		rightColX + 8, -- 1646
		headY, -- 1646
		12, -- 1646
		PALETTE.amber, -- 1646
		0.88, -- 1646
		3 -- 1646
	) -- 1646
	texts:put( -- 1647
		"md", -- 1647
		"小满 · 潜行与寻路", -- 1647
		rightColX + 26, -- 1647
		headY, -- 1647
		toColor(PALETTE.amberCore), -- 1647
		0, -- 1647
		0.5, -- 1647
		"Left", -- 1647
		2.4, -- 1647
		0.98, -- 1647
		0.08 -- 1647
	) -- 1647
	drawHairline( -- 1648
		uiInkDraw, -- 1648
		uiArt, -- 1648
		"ctrl_r_line", -- 1648
		rightColX + colW * 0.5, -- 1648
		headY - 24, -- 1648
		colW, -- 1648
		PALETTE.amberDim, -- 1648
		0.58, -- 1648
		false, -- 1648
		2 -- 1648
	) -- 1648
	do -- 1648
		i = 0 -- 1650
		while i < #guide.childRows do -- 1650
			local ry = headY - 66 - i * rowStep -- 1651
			drawSilkKeycap( -- 1652
				uiInkDraw, -- 1652
				texts, -- 1652
				rightColX + 2, -- 1652
				ry - 13, -- 1652
				keycapW, -- 1652
				26, -- 1652
				guide.childRows[i + 1][1], -- 1652
				PALETTE.amber, -- 1652
				0.92, -- 1652
				false -- 1652
			) -- 1652
			texts:put( -- 1653
				"sm", -- 1653
				guide.childRows[i + 1][2], -- 1653
				rightColX + keycapW + 16, -- 1653
				ry, -- 1653
				toColor(PALETTE.textBright), -- 1653
				0, -- 1653
				0.5, -- 1653
				"Left", -- 1653
				0.8, -- 1653
				0.92, -- 1653
				0.08 -- 1653
			) -- 1653
			i = i + 1 -- 1650
		end -- 1650
	end -- 1650
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1656
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1659
	local keyW = frame.mode == "touch" and 76 or 110 -- 1660
	drawSilkKeycap( -- 1661
		uiInkDraw, -- 1661
		texts, -- 1661
		backX, -- 1661
		backY + 5, -- 1661
		keyW, -- 1661
		24, -- 1661
		ctrlBackKey, -- 1661
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1661
		0.92, -- 1661
		backHover -- 1661
	) -- 1661
	texts:put( -- 1662
		"sm", -- 1662
		backLabel, -- 1662
		backX + keyW + 12, -- 1662
		backY + 17, -- 1662
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1662
		0, -- 1662
		0.5, -- 1662
		"Left", -- 1662
		1.8, -- 1662
		0.92, -- 1662
		0.08 -- 1662
	) -- 1662
	texts:put( -- 1663
		"xs", -- 1663
		ctrlRightHint, -- 1663
		w - marginX, -- 1663
		backY + 17, -- 1663
		toColor(PALETTE.textDim), -- 1663
		1, -- 1663
		0.5, -- 1663
		"Right", -- 1663
		1.2, -- 1663
		0.78, -- 1663
		0.08 -- 1663
	) -- 1663
	return {type = "none"} -- 1665
end -- 1523
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1669
	if frame.back then -- 1669
		self:emitSound("back") -- 1681
		return true -- 1682
	end -- 1682
	local target = getActiveTarget() -- 1685
	local rows = target:settingsRows() -- 1686
	local s = input.settings -- 1687
	if self.settingsSelected >= #rows then -- 1687
		self.settingsSelected = 0 -- 1689
	end -- 1689
	uiDraw:drawRect( -- 1692
		Rect(0, 0, w, h), -- 1692
		Color(10, 12, 19, 206) -- 1692
	) -- 1692
	local marginX = math.max( -- 1694
		96, -- 1694
		56 + math.max(frame.safe.left, frame.safe.right) -- 1694
	) -- 1694
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1695
	texts:put( -- 1696
		"banner", -- 1696
		target:settingsHeaderTitle(), -- 1696
		marginX, -- 1696
		topHeadY, -- 1696
		toColor(PALETTE.textBright), -- 1696
		0, -- 1696
		0.5, -- 1696
		"Left", -- 1696
		4, -- 1696
		0.96, -- 1696
		0.1 -- 1696
	) -- 1696
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1697
	texts:put( -- 1698
		"xs", -- 1698
		curSummary, -- 1698
		marginX + 224, -- 1698
		topHeadY - 4, -- 1698
		toColor(PALETTE.amberCore), -- 1698
		0, -- 1698
		0.5, -- 1698
		"Left", -- 1698
		1.4, -- 1698
		0.88, -- 1698
		0.08 -- 1698
	) -- 1698
	drawHairline( -- 1699
		uiInkDraw, -- 1699
		uiArt, -- 1699
		"set_top_line", -- 1699
		w * 0.5, -- 1699
		topHeadY - 30, -- 1699
		w - marginX * 2, -- 1699
		PALETTE.silkDim, -- 1699
		0.6, -- 1699
		true, -- 1699
		2 -- 1699
	) -- 1699
	local panelW = math.min(760, w - marginX * 2) -- 1701
	local panelX = (w - panelW) * 0.5 -- 1702
	local touchRows = frame.mode == "touch" -- 1703
	local baseRowH = touchRows and 38 or 34 -- 1704
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 1705
	local firstY = topHeadY - (#rows <= 12 and 76 or 64) -- 1706
	local footerClearY = 40 + frame.safe.bottom * 0.45 + 36 -- 1707
	local rowStep = #rows > 1 and math.min( -- 1708
		defaultStep, -- 1709
		math.floor(math.max(120, firstY - footerClearY) / (#rows - 1)) -- 1709
	) or defaultStep -- 1709
	local rowH = #rows <= 12 and baseRowH or math.min( -- 1711
		baseRowH, -- 1711
		math.max(26, rowStep - 4) -- 1711
	) -- 1711
	local boxes = {} -- 1713
	local i = 0 -- 1714
	do -- 1714
		i = 0 -- 1715
		while i < #rows do -- 1715
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1716
			i = i + 1 -- 1715
		end -- 1715
	end -- 1715
	local decMinX = panelX + panelW - (touchRows and 216 or 196) -- 1718
	local incMinX = panelX + panelW - (touchRows and 104 or 92) -- 1719
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1720
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1721
	local prevSetSel = self.settingsSelected -- 1722
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1723
	if self.settingsSelected ~= prevSetSel then -- 1723
		self:emitSound("hover") -- 1725
	end -- 1725
	local function applyDelta(rowId, delta) -- 1728
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1729
		if res == "back" then -- 1729
			self:emitSound("back") -- 1731
			return true -- 1732
		end -- 1732
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1732
			self:onAudioSettingsChanged(input) -- 1735
		end -- 1735
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1735
			self:onAssistSettingsChanged(input) -- 1738
		end -- 1738
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 1738
			self:onViewportSettingsChanged(input) -- 1741
		end -- 1741
		if res == "display" then -- 1741
			if self.onToggleFullscreen ~= nil then -- 1741
				self:onToggleFullscreen() -- 1745
			elseif canToggleFullscreen() then -- 1745
				do -- 1745
					pcall(function() -- 1745
						App.fullScreen = not App.fullScreen -- 1748
					end) -- 1748
				end -- 1748
			end -- 1748
		end -- 1748
		if res ~= "none" then -- 1748
			self:emitSound("toggle") -- 1755
		end -- 1755
		return false -- 1757
	end -- 1728
	do -- 1728
		i = 0 -- 1760
		while i < #rows do -- 1760
			local row = rows[i + 1] -- 1761
			local box = boxes[i + 1] -- 1762
			local cy = box.y + box.height * 0.5 -- 1763
			local active = self.settingsSelected == i -- 1764
			if active then -- 1764
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1767
				drawSilkRibbon( -- 1768
					uiDraw, -- 1768
					uiArt, -- 1768
					"set_rib_" .. tostring(i), -- 1768
					panelX + panelW * 0.5, -- 1768
					cy, -- 1768
					panelW + 24, -- 1768
					rowH, -- 1768
					PALETTE.rougeSoft, -- 1768
					0.48 * breathe, -- 1768
					0 -- 1768
				) -- 1768
				drawHairline( -- 1769
					uiInkDraw, -- 1769
					uiArt, -- 1769
					"set_line_" .. tostring(i), -- 1769
					panelX + panelW * 0.5, -- 1769
					box.y + 3, -- 1769
					panelW - 24, -- 1769
					PALETTE.silkLine, -- 1769
					0.42 * breathe, -- 1769
					false, -- 1769
					2 -- 1769
				) -- 1769
				drawBlossomDot( -- 1770
					uiInkDraw, -- 1770
					uiArt, -- 1770
					"set_dot_" .. tostring(i), -- 1770
					panelX + 18, -- 1770
					cy, -- 1770
					14, -- 1770
					PALETTE.rouge, -- 1770
					0.96, -- 1770
					4 -- 1770
				) -- 1770
				fillRadialGlow( -- 1771
					uiGlow, -- 1771
					panelX + 18, -- 1771
					cy, -- 1771
					20, -- 1771
					14, -- 1771
					toColor(PALETTE.rouge, 24 * breathe), -- 1771
					Color(182, 58, 56, 0), -- 1771
					10 -- 1771
				) -- 1771
			else -- 1771
				drawBlossomDot( -- 1773
					uiInkDraw, -- 1773
					uiArt, -- 1773
					"set_dot_" .. tostring(i), -- 1773
					panelX + 18, -- 1773
					cy, -- 1773
					7, -- 1773
					PALETTE.silkDim, -- 1773
					0.42, -- 1773
					3 -- 1773
				) -- 1773
			end -- 1773
			texts:put( -- 1776
				"sm", -- 1777
				row.title, -- 1778
				panelX + 42, -- 1779
				cy, -- 1780
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1781
				0, -- 1782
				0.5, -- 1783
				"Left", -- 1784
				active and 2.4 or 1.6, -- 1785
				active and 1 or 0.88, -- 1786
				0.08 -- 1787
			) -- 1787
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1790
			if val ~= "" then -- 1790
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1792
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1793
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1794
				if frame.mode == "touch" then -- 1794
					local decRect = Rect(decMinX, box.y + 2, 50, box.height - 4) -- 1796
					local incRect = Rect(panelX + panelW - 54, box.y + 2, 50, box.height - 4) -- 1797
					uiInkDraw:drawRect( -- 1798
						decRect, -- 1798
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1798
						0.9, -- 1798
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 1798
					) -- 1798
					uiInkDraw:drawRect( -- 1799
						incRect, -- 1799
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1799
						0.9, -- 1799
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 1799
					) -- 1799
					texts:put( -- 1800
						"sm", -- 1800
						"-", -- 1800
						decRect.x + decRect.width * 0.5, -- 1800
						cy, -- 1800
						toColor(PALETTE.textBright), -- 1800
						0.5, -- 1800
						0.5, -- 1800
						"Center", -- 1800
						0.4, -- 1800
						0.95, -- 1800
						0.06 -- 1800
					) -- 1800
					texts:put( -- 1801
						"sm", -- 1801
						"+", -- 1801
						incRect.x + incRect.width * 0.5, -- 1801
						cy, -- 1801
						toColor(PALETTE.textBright), -- 1801
						0.5, -- 1801
						0.5, -- 1801
						"Center", -- 1801
						0.4, -- 1801
						0.95, -- 1801
						0.06 -- 1801
					) -- 1801
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 1802
					texts:put( -- 1803
						"sm", -- 1803
						val, -- 1803
						valCenterX, -- 1803
						cy, -- 1803
						toColor(valCol), -- 1803
						0.5, -- 1803
						0.5, -- 1803
						"Center", -- 1803
						0.8, -- 1803
						active and 1 or 0.88, -- 1803
						0.08 -- 1803
					) -- 1803
				else -- 1803
					if hoverDec then -- 1803
						uiInkDraw:drawRect( -- 1806
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1806
							toColor(PALETTE.rougeSoft, 90), -- 1806
							0.8, -- 1806
							toColor(PALETTE.amberCore, 165) -- 1806
						) -- 1806
					elseif hoverInc then -- 1806
						uiInkDraw:drawRect( -- 1808
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1808
							toColor(PALETTE.rougeSoft, 90), -- 1808
							0.8, -- 1808
							toColor(PALETTE.amberCore, 165) -- 1808
						) -- 1808
					end -- 1808
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1810
					texts:put( -- 1811
						"sm", -- 1811
						decorated, -- 1811
						panelX + panelW - 24, -- 1811
						cy, -- 1811
						toColor(valCol), -- 1811
						1, -- 1811
						0.5, -- 1811
						"Right", -- 1811
						1, -- 1811
						active and 1 or 0.86, -- 1811
						0.08 -- 1811
					) -- 1811
				end -- 1811
			end -- 1811
			i = i + 1 -- 1760
		end -- 1760
	end -- 1760
	local backY = 40 + frame.safe.bottom * 0.45 -- 1816
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1817
	texts:put( -- 1818
		"xs", -- 1818
		hint, -- 1818
		w * 0.5, -- 1818
		backY + 14, -- 1818
		toColor(PALETTE.textDim), -- 1818
		0.5, -- 1818
		0.5, -- 1818
		"Center", -- 1818
		1.2, -- 1818
		0.84, -- 1818
		0.08 -- 1818
	) -- 1818
	if frame.rightClick then -- 1818
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1818
			self.settingsSelected = hoverRow -- 1822
			applyDelta(rows[hoverRow + 1].id, -1) -- 1823
			self:resetInput() -- 1824
			return false -- 1825
		end -- 1825
		self:emitSound("back") -- 1827
		return true -- 1828
	end -- 1828
	if wheelOnValueRow then -- 1828
		self.settingsSelected = hoverRow -- 1831
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1832
		self:resetInput() -- 1833
		return false -- 1834
	end -- 1834
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1837
	if hit >= 0 then -- 1837
		self.settingsSelected = hit -- 1839
		local rowId = rows[hit + 1].id -- 1840
		local clickDelta = 2 -- 1841
		if rowId ~= "back" then -- 1841
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1841
				clickDelta = -1 -- 1844
			elseif frame.pointer.x >= incMinX then -- 1844
				clickDelta = 1 -- 1846
			end -- 1846
		end -- 1846
		if applyDelta(rowId, clickDelta) then -- 1846
			return true -- 1850
		end -- 1850
		self:resetInput() -- 1852
		return false -- 1853
	end -- 1853
	if frame.keys.left or frame.prevTab then -- 1853
		local id = rows[self.settingsSelected + 1].id -- 1856
		if id ~= "back" then -- 1856
			applyDelta(id, -1) -- 1858
			self:resetInput() -- 1859
		end -- 1859
		return false -- 1861
	end -- 1861
	if frame.keys.right or frame.nextTab then -- 1861
		local id = rows[self.settingsSelected + 1].id -- 1864
		if id ~= "back" then -- 1864
			applyDelta(id, 1) -- 1866
			self:resetInput() -- 1867
		end -- 1867
		return false -- 1869
	end -- 1869
	if frame.keys.confirm then -- 1869
		local id = rows[self.settingsSelected + 1].id -- 1872
		if applyDelta(id, 2) then -- 1872
			return true -- 1874
		end -- 1874
		self:resetInput() -- 1876
		return false -- 1877
	end -- 1877
	return false -- 1879
end -- 1669
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1887
	if assistHintsEnabled == nil then -- 1887
		assistHintsEnabled = true -- 1898
	end -- 1898
	if safeUi == nil then -- 1898
		safeUi = ZERO_SAFE_INSETS -- 1900
	end -- 1900
	if isMaleRoguelike == nil then -- 1900
		isMaleRoguelike = false -- 1901
	end -- 1901
	if showLedgerEntry == nil then -- 1901
		showLedgerEntry = false -- 1902
	end -- 1902
	if canSaveSlots == nil then -- 1902
		canSaveSlots = false -- 1904
	end -- 1904
	self.time = self.time + dt -- 1906
	local frame = self:readFrame(input, uiScale, safeUi) -- 1907
	if self.unsavedExit ~= nil then -- 1907
		return self:drawUnsavedExit( -- 1910
			self.unsavedExit, -- 1910
			frame, -- 1910
			uiDraw, -- 1910
			uiInkDraw, -- 1910
			uiArt, -- 1910
			texts, -- 1910
			w, -- 1910
			h -- 1910
		) -- 1910
	end -- 1910
	if self.pauseShowControls then -- 1910
		local ctrlAct = self:drawControls( -- 1914
			frame, -- 1914
			uiDraw, -- 1914
			uiInkDraw, -- 1914
			uiArt, -- 1914
			uiGlow, -- 1914
			texts, -- 1914
			w, -- 1914
			h, -- 1914
			"返回暂停" -- 1914
		) -- 1914
		if ctrlAct.type == "backTitle" then -- 1914
			self.pauseShowControls = false -- 1916
			self:resetInput() -- 1917
		end -- 1917
		return {type = "none"} -- 1919
	end -- 1919
	if self.pauseShowSettings then -- 1919
		if self:drawPauseSettings( -- 1919
			frame, -- 1923
			input, -- 1923
			uiDraw, -- 1923
			uiInkDraw, -- 1923
			uiArt, -- 1923
			uiGlow, -- 1923
			texts, -- 1923
			w, -- 1923
			h -- 1923
		) then -- 1923
			self.pauseShowSettings = false -- 1924
			self:resetInput() -- 1925
		end -- 1925
		return {type = "none"} -- 1927
	end -- 1927
	if self.pauseShowSaves then -- 1927
		local saveAct = self:drawSavesPanel( -- 1931
			frame, -- 1931
			uiDraw, -- 1931
			uiInkDraw, -- 1931
			uiArt, -- 1931
			uiGlow, -- 1931
			texts, -- 1931
			w, -- 1931
			h, -- 1931
			true, -- 1931
			canSaveSlots -- 1931
		) -- 1931
		if saveAct.type == "backPause" then -- 1931
			self.pauseShowSaves = false -- 1933
			self:resetInput() -- 1934
			return {type = "none"} -- 1935
		end -- 1935
		if saveAct.type == "loadSlot" then -- 1935
			self.pauseShowSaves = false -- 1938
			return saveAct -- 1939
		end -- 1939
		return saveAct -- 1941
	end -- 1941
	if frame.back or frame.rightClick then -- 1941
		self.pauseShowControls = false -- 1945
		self.pauseShowSettings = false -- 1946
		self.pauseShowSaves = false -- 1947
		self:emitSound("pauseClose") -- 1948
		return {type = "resume"} -- 1949
	end -- 1949
	local allowFs = canToggleFullscreen() -- 1952
	local allowQuit = canQuitApp() -- 1953
	local pauseItems = __TS__ArrayFilter( -- 1954
		PAUSE_ITEMS, -- 1954
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1954
	) -- 1954
	if self.pauseSelected >= #pauseItems then -- 1954
		self.pauseSelected = 0 -- 1960
	end -- 1960
	uiDraw:drawRect( -- 1963
		Rect(0, 0, w, h), -- 1963
		Color(8, 10, 16, 102) -- 1963
	) -- 1963
	fillHGradRect( -- 1964
		uiDraw, -- 1964
		0, -- 1964
		0, -- 1964
		w * 0.27 + frame.safe.left, -- 1964
		h, -- 1964
		Color(9, 11, 18, 232), -- 1964
		Color(10, 13, 21, 198) -- 1964
	) -- 1964
	fillHGradRect( -- 1965
		uiDraw, -- 1965
		w * 0.27 + frame.safe.left, -- 1965
		0, -- 1965
		w * 0.21, -- 1965
		h, -- 1965
		Color(10, 13, 21, 198), -- 1965
		Color(10, 13, 21, 0) -- 1965
	) -- 1965
	local menuX = 110 + frame.safe.left * 0.6 -- 1967
	local veryCompact = #pauseItems >= 10 -- 1968
	local compact = #pauseItems > 8 -- 1969
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1970
	uiArt:tryPlace( -- 1971
		"ink_vstream", -- 1971
		"pause_vstream", -- 1971
		menuX - 32, -- 1971
		h * 0.5, -- 1971
		34, -- 1971
		h * 0.78, -- 1971
		{ -- 1971
			color = toColor(PALETTE.silkDim), -- 1972
			opacity = 0.48, -- 1972
			layer = 1 -- 1972
		} -- 1972
	) -- 1972
	drawMistCurve( -- 1974
		uiArt, -- 1974
		"pause_mist", -- 1974
		menuX + 118, -- 1974
		headY - 8, -- 1974
		290, -- 1974
		72, -- 1974
		PALETTE.jadeMist, -- 1974
		0.2, -- 1974
		-1 -- 1974
	) -- 1974
	texts:put( -- 1976
		"banner", -- 1976
		"暂歇", -- 1976
		menuX + 16, -- 1976
		headY, -- 1976
		toColor(PALETTE.textBright), -- 1976
		0, -- 1976
		0.5, -- 1976
		"Left", -- 1976
		10, -- 1976
		0.98, -- 1976
		0.1 -- 1976
	) -- 1976
	texts:put( -- 1977
		"xs", -- 1977
		"月夜暂驻 · 卷页留痕", -- 1977
		menuX + 18, -- 1977
		headY - 36, -- 1977
		toColor(PALETTE.textDim), -- 1977
		0, -- 1977
		0.5, -- 1977
		"Left", -- 1977
		2, -- 1977
		0.8, -- 1977
		0.08 -- 1977
	) -- 1977
	drawHairline( -- 1978
		uiInkDraw, -- 1978
		uiArt, -- 1978
		"pause_div", -- 1978
		menuX + 124, -- 1978
		headY - 56, -- 1978
		240, -- 1978
		PALETTE.silkDim, -- 1978
		0.58, -- 1978
		true, -- 1978
		2 -- 1978
	) -- 1978
	local touchPause = frame.mode == "touch" -- 1980
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 1981
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 1982
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1983
	local boxes = {} -- 1984
	local i = 0 -- 1985
	do -- 1985
		i = 0 -- 1986
		while i < #pauseItems do -- 1986
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1987
			i = i + 1 -- 1986
		end -- 1986
	end -- 1986
	local prevPauseSel = self.pauseSelected -- 1989
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1990
	if self.pauseSelected ~= prevPauseSel then -- 1990
		self:emitSound("hover") -- 1992
	end -- 1992
	do -- 1992
		i = 0 -- 1995
		while i < #pauseItems do -- 1995
			local iy = boxes[i + 1].y -- 1996
			local active = self.pauseSelected == i -- 1997
			local cy = iy + rowH * 0.5 -- 1998
			local shiftX = active and 10 or 0 -- 1999
			local item = pauseItems[i + 1] -- 2000
			local label = item.zh -- 2001
			if item.id == "retry" and isMaleRoguelike then -- 2001
				label = "重开本轮护送" -- 2003
			elseif item.id == "assist" then -- 2003
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 2005
			elseif item.id == "fullscreen" then -- 2005
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 2007
			elseif item.id == "settings" then -- 2007
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 2009
			end -- 2009
			if active then -- 2009
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2013
				drawSilkRibbon( -- 2014
					uiDraw, -- 2014
					uiArt, -- 2014
					"pause_rib_" .. tostring(i), -- 2014
					menuX + 116, -- 2014
					cy, -- 2014
					282, -- 2014
					rowH, -- 2014
					PALETTE.rougeSoft, -- 2014
					0.54 * breathe, -- 2014
					0 -- 2014
				) -- 2014
				drawHairline( -- 2015
					uiInkDraw, -- 2015
					uiArt, -- 2015
					"pause_line_" .. tostring(i), -- 2015
					menuX + 106, -- 2015
					iy + 3, -- 2015
					210, -- 2015
					PALETTE.silkLine, -- 2015
					0.42 * breathe, -- 2015
					false, -- 2015
					2 -- 2015
				) -- 2015
				drawBlossomDot( -- 2016
					uiInkDraw, -- 2016
					uiArt, -- 2016
					"pause_dot_" .. tostring(i), -- 2016
					menuX + 12, -- 2016
					cy, -- 2016
					15, -- 2016
					PALETTE.rouge, -- 2016
					0.96, -- 2016
					4 -- 2016
				) -- 2016
				fillRadialGlow( -- 2017
					uiGlow, -- 2017
					menuX + 12, -- 2017
					cy, -- 2017
					22, -- 2017
					16, -- 2017
					toColor(PALETTE.rouge, 26 * breathe), -- 2017
					Color(182, 58, 56, 0), -- 2017
					10 -- 2017
				) -- 2017
			else -- 2017
				drawBlossomDot( -- 2019
					uiInkDraw, -- 2019
					uiArt, -- 2019
					"pause_dot_" .. tostring(i), -- 2019
					menuX + 12, -- 2019
					cy, -- 2019
					8, -- 2019
					PALETTE.silkDim, -- 2019
					0.4, -- 2019
					3 -- 2019
				) -- 2019
			end -- 2019
			texts:put( -- 2022
				compact and "sm" or "md", -- 2023
				label, -- 2024
				menuX + 32 + shiftX, -- 2025
				cy, -- 2026
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2027
				0, -- 2028
				0.5, -- 2029
				"Left", -- 2030
				active and 3.4 or 2.2, -- 2031
				active and 1 or 0.88, -- 2032
				0.1 -- 2033
			) -- 2033
			i = i + 1 -- 1995
		end -- 1995
	end -- 1995
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 2037
	texts:put( -- 2038
		"xs", -- 2038
		pauseFooter, -- 2038
		menuX + 12, -- 2038
		38 + frame.safe.bottom * 0.4, -- 2038
		toColor(PALETTE.textDim), -- 2038
		0, -- 2038
		0.5, -- 2038
		"Left", -- 2038
		1.2, -- 2038
		0.86, -- 2038
		0.08 -- 2038
	) -- 2038
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2040
	if hit >= 0 or frame.keys.confirm then -- 2040
		local idx = hit >= 0 and hit or self.pauseSelected -- 2042
		local id = pauseItems[idx + 1].id -- 2043
		if id == "controls" then -- 2043
			self.pauseShowControls = true -- 2045
			self:emitSound("confirm") -- 2046
			self:resetInput() -- 2047
			return {type = "none"} -- 2048
		end -- 2048
		if id == "settings" then -- 2048
			self:openPauseSettings() -- 2051
			self:emitSound("confirm") -- 2052
			return {type = "none"} -- 2053
		end -- 2053
		if id == "saves" then -- 2053
			self:openSaves(true) -- 2056
			self:emitSound("confirm") -- 2057
			return {type = "none"} -- 2058
		end -- 2058
		if id == "ledger" then -- 2058
			if onOpenLedger ~= nil then -- 2058
				onOpenLedger() -- 2062
			end -- 2062
			self.pauseShowControls = false -- 2064
			self.pauseShowSettings = false -- 2065
			self:emitSound("confirm") -- 2066
			return {type = "resume"} -- 2067
		end -- 2067
		if id == "assist" then -- 2067
			if onToggleAssist ~= nil then -- 2067
				onToggleAssist() -- 2071
			end -- 2071
			self:emitSound("toggle") -- 2073
			self:resetInput() -- 2074
			return {type = "none"} -- 2075
		end -- 2075
		if id == "fullscreen" then -- 2075
			self:emitSound("toggle") -- 2078
			self:resetInput() -- 2079
			return {type = "toggleFullscreen"} -- 2080
		end -- 2080
		self.pauseShowControls = false -- 2082
		self.pauseShowSettings = false -- 2083
		if id == "resume" then -- 2083
			self:emitSound("pauseClose") -- 2084
			return {type = "resume"} -- 2084
		end -- 2084
		if id == "retry" then -- 2084
			self:emitSound("confirm") -- 2085
			return {type = "retry"} -- 2085
		end -- 2085
		if id == "chapters" then -- 2085
			self:emitSound("confirm") -- 2086
			return {type = "openChapters"} -- 2086
		end -- 2086
		if id == "quit" then -- 2086
			self:emitSound("back") -- 2087
			return {type = "quit"} -- 2087
		end -- 2087
		self:emitSound("back") -- 2088
		return {type = "toTitle"} -- 2089
	end -- 2089
	return {type = "none"} -- 2091
end -- 1887
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2098
	if frame.back or frame.rightClick then -- 2098
		self:emitSound("back") -- 2109
		return {type = "backTitle"} -- 2110
	end -- 2110
	uiDraw:drawRect( -- 2114
		Rect(0, 0, w, h), -- 2114
		Color(7, 9, 15, 214) -- 2114
	) -- 2114
	local cx = w * 0.5 -- 2115
	local reunion = self.epilogueEnding == "reunion" -- 2116
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2117
	drawMistCurve( -- 2118
		uiArt, -- 2118
		"ep_mist", -- 2118
		cx, -- 2118
		h * 0.62, -- 2118
		620, -- 2118
		120, -- 2118
		accentCol, -- 2118
		0.2, -- 2118
		0 -- 2118
	) -- 2118
	fillRadialGlow( -- 2119
		uiGlow, -- 2119
		cx, -- 2119
		h * 0.68, -- 2119
		220, -- 2119
		140, -- 2119
		toColor(accentCol, 28), -- 2119
		Color(10, 14, 22, 0), -- 2119
		18 -- 2119
	) -- 2119
	local titleY = h * 0.72 -- 2122
	texts:put( -- 2123
		"title", -- 2123
		"向西守望", -- 2123
		cx - 18, -- 2123
		titleY, -- 2123
		toColor(PALETTE.textBright), -- 2123
		0.5, -- 2123
		0.5, -- 2123
		"Center", -- 2123
		12, -- 2123
		0.98, -- 2123
		0.12 -- 2123
	) -- 2123
	drawLoneSeal( -- 2124
		uiInkDraw, -- 2124
		uiArt, -- 2124
		texts, -- 2124
		"ep_seal", -- 2124
		cx + 148, -- 2124
		titleY - 2, -- 2124
		24, -- 2124
		46, -- 2124
		"守", -- 2124
		"望", -- 2124
		PALETTE.sealRed, -- 2124
		PALETTE.sealText, -- 2124
		0.94, -- 2124
		4 -- 2124
	) -- 2124
	drawHairline( -- 2125
		uiInkDraw, -- 2125
		uiArt, -- 2125
		"ep_div", -- 2125
		cx, -- 2125
		titleY - 46, -- 2125
		360, -- 2125
		PALETTE.silkDim, -- 2125
		0.62, -- 2125
		true, -- 2125
		2 -- 2125
	) -- 2125
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2127
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2128
	texts:put( -- 2131
		"md", -- 2131
		endingTitle, -- 2131
		cx, -- 2131
		titleY - 76, -- 2131
		toColor(PALETTE.amberCore), -- 2131
		0.5, -- 2131
		0.5, -- 2131
		"Center", -- 2131
		3.2, -- 2131
		0.96, -- 2131
		0.08 -- 2131
	) -- 2131
	texts:put( -- 2132
		"sm", -- 2132
		verse, -- 2132
		cx, -- 2132
		titleY - 114, -- 2132
		toColor(PALETTE.textMid), -- 2132
		0.5, -- 2132
		0.5, -- 2132
		"Center", -- 2132
		1, -- 2132
		0.92, -- 2132
		0.08 -- 2132
	) -- 2132
	if self.epilogueBothCleared then -- 2132
		drawSilkVeil( -- 2135
			uiDraw, -- 2135
			uiArt, -- 2135
			"ep_well_veil", -- 2135
			cx, -- 2135
			titleY - 152, -- 2135
			560, -- 2135
			30, -- 2135
			PALETTE.inkWarm, -- 2135
			0.68, -- 2135
			0 -- 2135
		) -- 2135
		texts:put( -- 2136
			"xs", -- 2136
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2136
			cx, -- 2136
			titleY - 152, -- 2136
			toColor(PALETTE.cyanCore), -- 2136
			0.5, -- 2136
			0.5, -- 2136
			"Center", -- 2136
			1, -- 2136
			0.9, -- 2136
			0.08 -- 2136
		) -- 2136
	end -- 2136
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2139
	local btnW = 286 -- 2144
	local btnH = 44 -- 2145
	local gap = 14 -- 2146
	local baseY = math.max(150, h * 0.34) -- 2147
	local boxes = {} -- 2148
	local i = 0 -- 2149
	do -- 2149
		i = 0 -- 2150
		while i < #items do -- 2150
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2151
			i = i + 1 -- 2150
		end -- 2150
	end -- 2150
	local prevEpSel = self.epilogueSelected -- 2153
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2154
	if self.epilogueSelected ~= prevEpSel then -- 2154
		self:emitSound("hover") -- 2156
	end -- 2156
	do -- 2156
		i = 0 -- 2159
		while i < #items do -- 2159
			local box = boxes[i + 1] -- 2160
			local active = self.epilogueSelected == i -- 2161
			local cy = box.y + box.height * 0.5 -- 2162
			if active then -- 2162
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2164
				drawSilkRibbon( -- 2165
					uiDraw, -- 2165
					uiArt, -- 2165
					"ep_rib_" .. tostring(i), -- 2165
					cx, -- 2165
					cy, -- 2165
					btnW + 24, -- 2165
					btnH, -- 2165
					PALETTE.rougeSoft, -- 2165
					0.62 * breathe, -- 2165
					0 -- 2165
				) -- 2165
				drawHairline( -- 2166
					uiInkDraw, -- 2166
					uiArt, -- 2166
					"ep_line_" .. tostring(i), -- 2166
					cx, -- 2166
					box.y + 3, -- 2166
					btnW - 44, -- 2166
					PALETTE.silkLine, -- 2166
					0.48 * breathe, -- 2166
					false, -- 2166
					2 -- 2166
				) -- 2166
				drawBlossomDot( -- 2167
					uiInkDraw, -- 2167
					uiArt, -- 2167
					"ep_dot_" .. tostring(i), -- 2167
					box.x + 22, -- 2167
					cy, -- 2167
					13, -- 2167
					PALETTE.rouge, -- 2167
					0.96, -- 2167
					4 -- 2167
				) -- 2167
			else -- 2167
				drawSilkVeil( -- 2169
					uiDraw, -- 2169
					uiArt, -- 2169
					"ep_idle_" .. tostring(i), -- 2169
					cx, -- 2169
					cy, -- 2169
					btnW, -- 2169
					btnH - 2, -- 2169
					PALETTE.inkWash, -- 2169
					0.58, -- 2169
					0 -- 2169
				) -- 2169
				drawBlossomDot( -- 2170
					uiInkDraw, -- 2170
					uiArt, -- 2170
					"ep_dot_" .. tostring(i), -- 2170
					box.x + 22, -- 2170
					cy, -- 2170
					8, -- 2170
					PALETTE.silkDim, -- 2170
					0.42, -- 2170
					3 -- 2170
				) -- 2170
			end -- 2170
			texts:put( -- 2172
				"sm", -- 2173
				items[i + 1].zh, -- 2174
				cx + 6, -- 2175
				cy, -- 2176
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2177
				0.5, -- 2178
				0.5, -- 2179
				"Center", -- 2180
				active and 2.6 or 1.6, -- 2181
				active and 1 or 0.88, -- 2182
				0.08 -- 2183
			) -- 2183
			i = i + 1 -- 2159
		end -- 2159
	end -- 2159
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2187
	texts:put( -- 2188
		"xs", -- 2188
		footer, -- 2188
		cx, -- 2188
		38 + frame.safe.bottom * 0.4, -- 2188
		toColor(PALETTE.textDim), -- 2188
		0.5, -- 2188
		0.5, -- 2188
		"Center", -- 2188
		1.2, -- 2188
		0.84, -- 2188
		0.08 -- 2188
	) -- 2188
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2190
	if hit >= 0 or frame.keys.confirm then -- 2190
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2192
		local id = items[idx + 1].id -- 2193
		if id == "history" then -- 2193
			self:emitSound("confirm") -- 2194
			return {type = "openHistory"} -- 2194
		end -- 2194
		if id == "replay" then -- 2194
			self:emitSound("start") -- 2195
			return {type = "replayStory"} -- 2195
		end -- 2195
		self:emitSound("back") -- 2196
		return {type = "backTitle"} -- 2197
	end -- 2197
	return {type = "none"} -- 2199
end -- 2098
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2206
	if frame.back or frame.rightClick then -- 2206
		self:emitSound("back") -- 2217
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2218
	end -- 2218
	local total = #HISTORY_CARDS -- 2221
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 2221
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2223
		self:emitSound("toggle") -- 2224
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 2224
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2226
		self:emitSound("toggle") -- 2227
	end -- 2227
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2229
	uiDraw:drawRect( -- 2231
		Rect(0, 0, w, h), -- 2231
		Color(7, 9, 15, 206) -- 2231
	) -- 2231
	local cx = w * 0.5 -- 2232
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2233
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2234
	local px = cx - pageW * 0.5 -- 2235
	local py = (h - pageH) * 0.5 + 14 -- 2236
	local midY = py + pageH * 0.5 -- 2237
	uiArt:tryPlace( -- 2239
		"ink_frame_mask", -- 2239
		"hist_shadow", -- 2239
		cx, -- 2239
		midY - 6, -- 2239
		pageW + 52, -- 2239
		pageH + 46, -- 2239
		{ -- 2239
			color = toColor(PALETTE.voidDark), -- 2240
			opacity = 0.84, -- 2240
			layer = -1 -- 2240
		} -- 2240
	) -- 2240
	if not uiArt:tryPlace( -- 2240
		"ink_song_paper", -- 2242
		"hist_paper", -- 2242
		cx, -- 2242
		midY, -- 2242
		pageW, -- 2242
		pageH, -- 2242
		{opacity = 0.98, layer = 1} -- 2242
	) then -- 2242
		uiDraw:drawRect( -- 2243
			Rect(px, py, pageW, pageH), -- 2243
			toColor(PALETTE.xuanPaper, 248), -- 2243
			1, -- 2243
			toColor(PALETTE.silkDim, 180) -- 2243
		) -- 2243
	end -- 2243
	fillRadialGlow( -- 2245
		uiGlow, -- 2245
		cx, -- 2245
		midY + 40, -- 2245
		260, -- 2245
		140, -- 2245
		Color(236, 224, 202, 16), -- 2245
		Color(236, 224, 202, 0), -- 2245
		14 -- 2245
	) -- 2245
	local inX = px + 42 -- 2248
	local inY = py + 32 -- 2249
	local inW = pageW - 84 -- 2250
	local inH = pageH - 64 -- 2251
	local redSilk = toColor(PALETTE.rouge, 118) -- 2252
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2253
	uiInkDraw:drawRect( -- 2254
		Rect(inX, inY, inW, inH), -- 2254
		Color(0, 0, 0, 0), -- 2254
		0.95, -- 2254
		redSilk -- 2254
	) -- 2254
	uiInkDraw:drawRect( -- 2255
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2255
		Color(0, 0, 0, 0), -- 2255
		0.55, -- 2255
		redSilkFaint -- 2255
	) -- 2255
	local headY = inY + inH - 30 -- 2258
	texts:put( -- 2259
		"md", -- 2259
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2259
		inX + 20, -- 2259
		headY, -- 2259
		toColor(PALETTE.xuanInk), -- 2259
		0, -- 2259
		0.5, -- 2259
		"Left", -- 2259
		2, -- 2259
		0.96, -- 2259
		0 -- 2259
	) -- 2259
	texts:put( -- 2260
		"xs", -- 2260
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2260
		inX + inW - 20, -- 2260
		headY, -- 2260
		toColor(PALETTE.rouge), -- 2260
		1, -- 2260
		0.5, -- 2260
		"Right", -- 2260
		1.8, -- 2260
		0.88, -- 2260
		0 -- 2260
	) -- 2260
	uiInkDraw:drawSegment( -- 2261
		Vec2(inX + 14, headY - 22), -- 2261
		Vec2(inX + inW - 14, headY - 22), -- 2261
		0.85, -- 2261
		redSilk -- 2261
	) -- 2261
	texts:put( -- 2264
		"xs", -- 2264
		card.subtitle, -- 2264
		inX + 20, -- 2264
		headY - 42, -- 2264
		toColor(PALETTE.xuanInkSub), -- 2264
		0, -- 2264
		0.5, -- 2264
		"Left", -- 2264
		1.4, -- 2264
		0.86, -- 2264
		0 -- 2264
	) -- 2264
	local function wrapZh(src, maxUnits) -- 2267
		local out = {} -- 2268
		local buf = "" -- 2269
		local units = 0 -- 2270
		local ci = 0 -- 2271
		while ci < #src do -- 2271
			local b = __TS__StringCharCodeAt(src, ci) -- 2273
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2274
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2275
			local u = b < 128 and 0.56 or 1.02 -- 2276
			if units + u > maxUnits and buf ~= "" then -- 2276
				out[#out + 1] = buf -- 2278
				buf = ch -- 2279
				units = u -- 2280
			else -- 2280
				buf = buf .. ch -- 2282
				units = units + u -- 2283
			end -- 2283
			ci = ci + step -- 2285
		end -- 2285
		if buf ~= "" then -- 2285
			out[#out + 1] = buf -- 2288
		end -- 2288
		return out -- 2290
	end -- 2267
	local charsPerLine = math.max( -- 2293
		24, -- 2293
		math.floor((inW - 44) / 20) -- 2293
	) -- 2293
	local cursorY = headY - 76 -- 2294
	local pi = 0 -- 2295
	do -- 2295
		pi = 0 -- 2296
		while pi < #card.paragraphs do -- 2296
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2297
			local li = 0 -- 2298
			do -- 2298
				li = 0 -- 2299
				while li < #lines do -- 2299
					texts:put( -- 2300
						"sm", -- 2300
						lines[li + 1], -- 2300
						inX + 22, -- 2300
						cursorY, -- 2300
						toColor(PALETTE.xuanInk), -- 2300
						0, -- 2300
						0.5, -- 2300
						"Left", -- 2300
						0.6, -- 2300
						0.94, -- 2300
						0 -- 2300
					) -- 2300
					cursorY = cursorY - 30 -- 2301
					li = li + 1 -- 2299
				end -- 2299
			end -- 2299
			cursorY = cursorY - 12 -- 2303
			pi = pi + 1 -- 2296
		end -- 2296
	end -- 2296
	local footY = inY + 26 -- 2307
	uiInkDraw:drawSegment( -- 2308
		Vec2(inX + 14, footY + 20), -- 2308
		Vec2(inX + inW - 14, footY + 20), -- 2308
		0.6, -- 2308
		redSilkFaint -- 2308
	) -- 2308
	texts:put( -- 2309
		"xs", -- 2309
		card.footnote, -- 2309
		inX + 20, -- 2309
		footY, -- 2309
		toColor(PALETTE.xuanInkSub), -- 2309
		0, -- 2309
		0.5, -- 2309
		"Left", -- 2309
		0.4, -- 2309
		0.84, -- 2309
		0 -- 2309
	) -- 2309
	local touchNav = frame.mode == "touch" -- 2312
	local navH = touchNav and 44 or 34 -- 2313
	local navW = touchNav and 152 or 132 -- 2314
	local navY = math.max(24, py - (navH + 12)) -- 2315
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 2316
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 2317
	local backBox = Rect(cx - 94, navY, 188, navH) -- 2318
	local function drawNavBtn(box, tag, label) -- 2320
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2321
		drawSilkVeil( -- 2322
			uiDraw, -- 2322
			uiArt, -- 2322
			"hist_btn_" .. tag, -- 2322
			box.x + box.width * 0.5, -- 2322
			box.y + box.height * 0.5, -- 2322
			box.width, -- 2322
			box.height, -- 2322
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2322
			hover and 0.86 or 0.72, -- 2322
			2 -- 2322
		) -- 2322
		texts:put( -- 2323
			"xs", -- 2323
			label, -- 2323
			box.x + box.width * 0.5, -- 2323
			box.y + box.height * 0.5, -- 2323
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2323
			0.5, -- 2323
			0.5, -- 2323
			"Center", -- 2323
			1.4, -- 2323
			0.94, -- 2323
			0.08 -- 2323
		) -- 2323
		return hover and frame.click -- 2324
	end -- 2320
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2320
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2328
		self:emitSound("toggle") -- 2329
	end -- 2329
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2329
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2332
		self:emitSound("toggle") -- 2333
	end -- 2333
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2333
		self:emitSound("back") -- 2336
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2337
	end -- 2337
	if frame.keys.confirm then -- 2337
		if self.historyCardIndex + 1 < total then -- 2337
			self.historyCardIndex = self.historyCardIndex + 1 -- 2342
			self:emitSound("toggle") -- 2343
		else -- 2343
			self:emitSound("back") -- 2345
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2346
		end -- 2346
	end -- 2346
	return {type = "none"} -- 2349
end -- 2206
return ____exports -- 2206