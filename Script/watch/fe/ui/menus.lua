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
				if room.key == "museum" or room.key == "street" or room.key == "checkpoint" then -- 113
					goto __continue4 -- 114
				end -- 114
				if room.key == "tower" then -- 116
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
	if not inside then -- 190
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
	self.chaptersFromPause = false -- 239
	self.pauseShowControls = false -- 240
	self.pauseShowSettings = false -- 241
	self.pauseShowSaves = false -- 242
	self.unsavedExitSel = 1 -- 244
	self.titleConfirmNewGame = false -- 245
	self.titleConfirmSel = 1 -- 246
	self.saveConfirmKind = "" -- 247
	self.saveConfirmSlot = 1 -- 248
	self.saveConfirmSel = 1 -- 249
	self.controlsTabManual = false -- 250
	self.queuedKeys = {} -- 251
	self.queuedBack = false -- 252
	self.queuedSkip = false -- 253
	self.splashTime = 0 -- 254
	self.splashGuardT = 0 -- 255
	self.time = 0 -- 256
end -- 196
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 219
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 220
end -- 219
function MenuRenderer.prototype.emitSound(self, kind) -- 233
	if self.onUiSound ~= nil then -- 234
		self:onUiSound(kind) -- 235
	end -- 235
end -- 233
function MenuRenderer.prototype.resetSplash(self) -- 258
	self.splashTime = 0 -- 259
	self.splashGuardT = 0 -- 260
	self.queuedSkip = false -- 261
	self:resetInput() -- 262
end -- 258
function MenuRenderer.prototype.focusQuit(self, screen) -- 266
	if screen == "title" then -- 267
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 268
			TITLE_ITEMS, -- 270
			function(____, it) return it.id ~= "quit" end -- 270
		) -- 270
		local items = self.hasSession and ({ -- 271
			{id = "continue", zh = "继续游戏"}, -- 272
			table.unpack(baseItems) -- 272
		}) or baseItems -- 273
		local qIdx = __TS__ArrayFindIndex( -- 274
			items, -- 274
			function(____, it) return it.id == "quit" end -- 274
		) -- 274
		if qIdx >= 0 then -- 275
			self.selected = qIdx -- 276
		end -- 276
		self.titleConfirmNewGame = false -- 278
	elseif screen == "play" then -- 279
		self.unsavedExit = nil -- 280
		self.pauseShowControls = false -- 281
		self.pauseShowSettings = false -- 282
		self.pauseShowSaves = false -- 283
		self.saveConfirmKind = "" -- 284
		local allowFs = canToggleFullscreen() -- 285
		local allowQuit = canQuitApp() -- 286
		local pauseItems = __TS__ArrayFilter( -- 287
			PAUSE_ITEMS, -- 287
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 287
		) -- 287
		local qIdx = __TS__ArrayFindIndex( -- 292
			pauseItems, -- 292
			function(____, item) return item.id == "quit" end -- 292
		) -- 292
		if qIdx >= 0 then -- 293
			self.pauseSelected = qIdx -- 294
		end -- 294
	end -- 294
	self:resetInput() -- 297
end -- 266
function MenuRenderer.prototype.isShowingPauseControls(self) -- 300
	return self.pauseShowControls -- 301
end -- 300
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 304
	return self.pauseShowSettings -- 305
end -- 304
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 308
	return self.pauseShowSaves -- 309
end -- 308
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 312
	return self.titleConfirmNewGame -- 313
end -- 312
function MenuRenderer.prototype.refreshSaveSlots(self) -- 316
	self.saveSlots = listSaveSlots() -- 317
	local auto = self.saveSlots[1] -- 318
	self.hasSession = auto.exists -- 319
	self:setSessionRoomKey(auto.roomKey) -- 320
end -- 316
function MenuRenderer.prototype.openSaves(self, fromPause) -- 323
	if fromPause == nil then -- 323
		fromPause = false -- 323
	end -- 323
	self:refreshSaveSlots() -- 324
	self.saveSelected = fromPause and 1 or 0 -- 325
	self.saveActionSelected = 0 -- 326
	self.saveConfirmKind = "" -- 327
	self.saveConfirmSel = 1 -- 328
	self.pauseShowControls = false -- 329
	self.pauseShowSettings = false -- 330
	self.pauseShowSaves = fromPause -- 331
	self:resetInput() -- 332
end -- 323
function MenuRenderer.prototype.openSettings(self) -- 335
	self.settingsSelected = 0 -- 336
	self.titleConfirmNewGame = false -- 337
	self:resetInput() -- 338
end -- 335
function MenuRenderer.prototype.openPauseSettings(self) -- 341
	self.pauseShowControls = false -- 342
	self.pauseShowSaves = false -- 343
	self.pauseShowSettings = true -- 344
	self.settingsSelected = 0 -- 345
	self:resetInput() -- 346
end -- 341
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 349
	return self.chaptersFromPause -- 350
end -- 349
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 353
	if route == nil then -- 353
		route = "" -- 353
	end -- 353
	self.unsavedExit = nil -- 354
	self.chaptersFromPause = roomIndex ~= nil -- 355
	self.chapterSelected = math.max( -- 356
		0, -- 356
		__TS__ArrayFindIndex( -- 356
			CHAPTERS, -- 356
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or route == "" or chapter.route == route) end -- 356
		) -- 356
	) -- 356
	self.pauseShowControls = false -- 358
	self.pauseShowSettings = false -- 359
	self.pauseShowSaves = false -- 360
	self.titleConfirmNewGame = false -- 361
	self:resetInput() -- 362
end -- 353
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 365
	self.unsavedExit = action -- 366
	self.unsavedExitSel = 1 -- 367
	self:resetInput() -- 368
end -- 365
function MenuRenderer.prototype.openPause(self) -- 371
	self.unsavedExit = nil -- 372
	self.pauseSelected = 0 -- 373
	self.pauseShowControls = false -- 374
	self.pauseShowSettings = false -- 375
	self.pauseShowSaves = false -- 376
	self.saveConfirmKind = "" -- 377
	self:resetInput() -- 378
end -- 371
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 381
	if ending == nil then -- 381
		ending = "lamp" -- 381
	end -- 381
	if bothCleared == nil then -- 381
		bothCleared = false -- 381
	end -- 381
	self.epilogueEnding = ending -- 382
	self.epilogueBothCleared = bothCleared -- 383
	self.epilogueSelected = 0 -- 384
	self:resetInput() -- 385
end -- 381
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 388
	if fromEpilogue == nil then -- 388
		fromEpilogue = true -- 388
	end -- 388
	self.historyFromEpilogue = fromEpilogue -- 389
	self.historyCardIndex = 0 -- 390
	self:resetInput() -- 391
end -- 388
function MenuRenderer.prototype.triggerBack(self) -- 395
	self.queuedBack = true -- 396
end -- 395
function MenuRenderer.prototype.resetInput(self) -- 400
	self.queuedKeys = {} -- 401
	self.queuedBack = false -- 402
	self.queuedSkip = false -- 403
	self.controlsTabManual = false -- 404
	self.touchPressActive = false -- 405
	self.touchMovedDist = 0 -- 406
end -- 400
function MenuRenderer.prototype.onKeyEvent(self, key) -- 410
	self.queuedSkip = true -- 411
	if key == "Up" or key == "W" then -- 412
		self.queuedKeys.up = true -- 413
	elseif key == "Down" or key == "S" then -- 414
		self.queuedKeys.down = true -- 415
	elseif key == "Left" or key == "A" then -- 416
		self.queuedKeys.left = true -- 417
	elseif key == "Right" or key == "D" then -- 418
		self.queuedKeys.right = true -- 419
	elseif key == "Return" or key == "Space" then -- 420
		self.queuedKeys.confirm = true -- 421
	elseif key == "Escape" then -- 422
		self.queuedBack = true -- 423
	end -- 423
end -- 410
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 427
	local queued = self.queuedKeys -- 428
	local guarded = self.splashGuardT > 0 -- 429
	local touchMode = input:isTouchMode() -- 432
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 433
	local rawX = useUiPtr and input.uiX or input.mx -- 434
	local rawY = useUiPtr and input.uiY or input.my -- 435
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 436
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 437
	local ____useUiPtr_0 -- 438
	if useUiPtr then -- 438
		____useUiPtr_0 = input.uiInside -- 438
	else -- 438
		____useUiPtr_0 = input.inside -- 438
	end -- 438
	local inside = ____useUiPtr_0 -- 438
	local ptrX = rawX / scale -- 439
	local ptrY = rawY / scale -- 440
	local click = false -- 442
	local swipeLeft = false -- 443
	local swipeRight = false -- 444
	if touchMode and useUiPtr then -- 445
		if input.uiPressed then -- 447
			self.touchPressActive = true -- 448
			self.touchStartX = ptrX -- 449
			self.touchStartY = ptrY -- 450
			self.touchMovedDist = 0 -- 451
		end -- 451
		if input.uiHeld and self.touchPressActive then -- 453
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 454
			if d > self.touchMovedDist then -- 455
				self.touchMovedDist = d -- 456
			end -- 456
		end -- 456
		if input.uiReleased then -- 459
			local sdx = ptrX - self.touchStartX -- 460
			local sdy = ptrY - self.touchStartY -- 461
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 462
				swipeLeft = sdx < 0 -- 463
				swipeRight = sdx > 0 -- 464
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 465
				click = input.uiInside -- 466
			end -- 466
			self.touchPressActive = false -- 468
			self.touchMovedDist = 0 -- 469
		end -- 469
	else -- 469
		local ____useUiPtr_1 -- 472
		if useUiPtr then -- 472
			____useUiPtr_1 = input.uiInside and input.uiPressed -- 472
		else -- 472
			____useUiPtr_1 = input.inside and input.fire.pressed -- 472
		end -- 472
		click = ____useUiPtr_1 -- 472
	end -- 472
	local frame = { -- 475
		keys = { -- 476
			up = queued.up == true or input.navUp, -- 477
			down = queued.down == true or input.navDown, -- 478
			left = queued.left == true or input.navLeft, -- 479
			right = queued.right == true or input.navRight, -- 480
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 481
		}, -- 481
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 483
		prevTab = input.navPrevTab, -- 484
		nextTab = input.navNextTab, -- 485
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 486
		pointer = Vec2(ptrX, ptrY), -- 487
		inside = inside, -- 488
		click = not guarded and click, -- 489
		rightClick = not guarded and input.uiRightPressed, -- 490
		wheelY = input.uiWheelY, -- 491
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 492
		touchHeld = touchMode and input.uiHeld and inside, -- 493
		swipeLeft = not guarded and swipeLeft, -- 494
		swipeRight = not guarded and swipeRight, -- 495
		mode = input.inputMode, -- 496
		layout = input.gamepadLayout, -- 497
		safe = safe -- 498
	} -- 498
	self.queuedKeys = {} -- 500
	self.queuedBack = false -- 501
	self.queuedSkip = false -- 502
	return frame -- 503
end -- 427
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 506
	if allowWheel == nil then -- 506
		allowWheel = true -- 506
	end -- 506
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 507
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 508
		return hit -- 509
	end -- 509
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 511
		return (selected + #boxes - 1) % #boxes -- 512
	end -- 512
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 514
		return (selected + 1) % #boxes -- 515
	end -- 515
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 517
end -- 506
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 520
	if safeUi == nil then -- 536
		safeUi = ZERO_SAFE_INSETS -- 536
	end -- 536
	self.time = self.time + dt -- 538
	if self.splashGuardT > 0 then -- 539
		self.splashGuardT = math.max( -- 540
			0, -- 540
			self.splashGuardT - math.min( -- 540
				0.05, -- 540
				math.max(0, dt) -- 540
			) -- 540
		) -- 540
	end -- 540
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 542
	if screen ~= "splash" or splashDissolving then -- 543
		local artW = math.max(w, h * 16 / 9) -- 544
		local artH = artW * 9 / 16 -- 545
		if not backdropArt:tryPlace( -- 546
			"title_backdrop", -- 546
			"menu_landscape", -- 546
			w * 0.5, -- 546
			(h - artH) * 0.5, -- 546
			artW, -- 546
			artH -- 546
		) then -- 546
			stage:drawMenuBackdrop( -- 547
				bgDraw, -- 547
				bgGlow, -- 547
				w, -- 547
				h, -- 547
				self.time -- 547
			) -- 547
		end -- 547
	end -- 547
	local frame = self:readFrame(input, uiScale, safeUi) -- 551
	w = w / uiScale -- 552
	h = h / uiScale -- 553
	if screen == "splash" then -- 555
		return self:drawSplash( -- 556
			dt, -- 556
			frame, -- 556
			uiDraw, -- 556
			uiArt, -- 556
			texts, -- 556
			w, -- 556
			h -- 556
		) -- 556
	end -- 556
	if screen == "title" then -- 558
		return self:drawTitle( -- 559
			frame, -- 559
			uiDraw, -- 559
			uiInkDraw, -- 559
			uiArt, -- 559
			uiGlow, -- 559
			texts, -- 559
			w, -- 559
			h -- 559
		) -- 559
	end -- 559
	if screen == "chapters" then -- 561
		if self.unsavedExit ~= nil then -- 562
			return self:drawUnsavedExit( -- 563
				self.unsavedExit, -- 563
				frame, -- 563
				uiDraw, -- 563
				uiInkDraw, -- 563
				uiArt, -- 563
				texts, -- 563
				w, -- 563
				h -- 563
			) -- 563
		end -- 563
		return self:drawChapters( -- 565
			frame, -- 565
			uiDraw, -- 565
			uiInkDraw, -- 565
			uiArt, -- 565
			uiGlow, -- 565
			texts, -- 565
			w, -- 565
			h -- 565
		) -- 565
	end -- 565
	if screen == "saves" then -- 567
		return self:drawSavesPanel( -- 568
			frame, -- 568
			uiDraw, -- 568
			uiInkDraw, -- 568
			uiArt, -- 568
			uiGlow, -- 568
			texts, -- 568
			w, -- 568
			h, -- 568
			false, -- 568
			false -- 568
		) -- 568
	end -- 568
	if screen == "settings" then -- 570
		if self:drawPauseSettings( -- 571
			frame, -- 571
			input, -- 571
			uiDraw, -- 571
			uiInkDraw, -- 571
			uiArt, -- 571
			uiGlow, -- 571
			texts, -- 571
			w, -- 571
			h -- 571
		) then -- 571
			return {type = "backTitle"} -- 572
		end -- 572
		return {type = "none"} -- 574
	end -- 574
	if screen == "epilogue" then -- 576
		return self:drawEpilogue( -- 577
			frame, -- 577
			uiDraw, -- 577
			uiInkDraw, -- 577
			uiArt, -- 577
			uiGlow, -- 577
			texts, -- 577
			w, -- 577
			h -- 577
		) -- 577
	end -- 577
	if screen == "history" then -- 579
		return self:drawHistory( -- 580
			frame, -- 580
			uiDraw, -- 580
			uiInkDraw, -- 580
			uiArt, -- 580
			uiGlow, -- 580
			texts, -- 580
			w, -- 580
			h -- 580
		) -- 580
	end -- 580
	return self:drawControls( -- 582
		frame, -- 582
		uiDraw, -- 582
		uiInkDraw, -- 582
		uiArt, -- 582
		uiGlow, -- 582
		texts, -- 582
		w, -- 582
		h -- 582
	) -- 582
end -- 520
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 591
	local safeDt = math.min( -- 600
		0.1, -- 600
		math.max(0, dt) -- 600
	) -- 600
	self.splashTime = self.splashTime + safeDt -- 601
	local t = self.splashTime -- 602
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 604
	if wantSkip or t >= 4.65 then -- 605
		self.splashTime = 0 -- 606
		if wantSkip then -- 607
			self.splashGuardT = 0.18 -- 608
		end -- 608
		return {type = "splashDone"} -- 610
	end -- 610
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 613
	local bgR = t < 2.2 and 13 or 11 -- 614
	local bgG = t < 2.2 and 16 or 13 -- 615
	local bgB = t < 2.2 and 24 or 19 -- 616
	uiDraw:drawRect( -- 617
		Rect(0, 0, w, h), -- 617
		Color( -- 617
			bgR, -- 617
			bgG, -- 617
			bgB, -- 617
			math.floor(255 * fadeOutCurtain + 0.5) -- 617
		) -- 617
	) -- 617
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 619
		if localT <= 0 or localT >= endT then -- 620
			return 0 -- 620
		end -- 620
		if localT < fadeIn then -- 621
			local u = localT / fadeIn -- 622
			return u * u * (3 - 2 * u) -- 623
		end -- 623
		if localT <= holdEnd then -- 625
			return 1 -- 625
		end -- 625
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 626
		return 1 - u * u * (3 - 2 * u) -- 627
	end -- 619
	if t < 2.2 then -- 630
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 631
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 632
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 633
		if not uiArt:tryPlace( -- 634
			"brand_team_logo", -- 634
			"splash_team_logo", -- 634
			w * 0.5, -- 634
			h * 0.54, -- 634
			logoH * 2, -- 634
			logoH, -- 634
			{opacity = alpha, layer = 2} -- 634
		) then -- 634
			texts:put( -- 635
				"banner", -- 635
				"OUTSIDER", -- 635
				w * 0.5, -- 635
				h * 0.52, -- 635
				toColor(PALETTE.textBright), -- 635
				0.5, -- 635
				0.5, -- 635
				"Center", -- 635
				6, -- 635
				alpha, -- 635
				0 -- 635
			) -- 635
		end -- 635
		texts:put( -- 637
			"xs", -- 637
			"Powered by Dora SSR", -- 637
			w * 0.5, -- 637
			58 + frame.safe.bottom * 0.4, -- 637
			toColor(PALETTE.textDim), -- 637
			0.5, -- 637
			0.5, -- 637
			"Center", -- 637
			1.8, -- 637
			alpha * 0.62, -- 637
			0 -- 637
		) -- 637
	elseif t < 4.25 then -- 638
		local localT = t - 2.2 -- 639
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 640
		local sway = math.sin(localT * 1.1) * 8 -- 641
		drawMistCurve( -- 642
			uiArt, -- 642
			"splash_game_mist", -- 642
			w * 0.5 + sway, -- 642
			h * 0.46, -- 642
			560, -- 642
			110, -- 642
			PALETTE.jadeMist, -- 642
			0.16 * alpha, -- 642
			1 -- 642
		) -- 642
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 643
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 644
		if not uiArt:tryPlace( -- 645
			"brand_game_logo_h", -- 645
			"splash_game_logo", -- 645
			w * 0.5, -- 645
			h * 0.52, -- 645
			logoH * 2.4, -- 645
			logoH, -- 645
			{opacity = alpha, layer = 2} -- 645
		) then -- 645
			texts:put( -- 646
				"title", -- 646
				"向西守望", -- 646
				w * 0.5, -- 646
				h * 0.52, -- 646
				toColor(PALETTE.textBright), -- 646
				0.5, -- 646
				0.5, -- 646
				"Center", -- 646
				8, -- 646
				alpha, -- 646
				0 -- 646
			) -- 646
		end -- 646
	end -- 646
	if t >= 0.35 and t < 4.15 then -- 650
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 651
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 652
		texts:put( -- 653
			"xs", -- 653
			skipText, -- 653
			w - 48 - frame.safe.right * 0.6, -- 653
			36 + frame.safe.bottom * 0.4, -- 653
			toColor(PALETTE.textDim), -- 653
			1, -- 653
			0.5, -- 653
			"Right", -- 653
			1.4, -- 653
			hintA, -- 653
			0 -- 653
		) -- 653
	end -- 653
	return {type = "none"} -- 656
end -- 591
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 659
	fillHGradRect( -- 669
		uiDraw, -- 669
		0, -- 669
		0, -- 669
		w * 0.22 + frame.safe.left * 0.5, -- 669
		h, -- 669
		Color(9, 11, 18, 192), -- 669
		Color(9, 11, 18, 116) -- 669
	) -- 669
	fillHGradRect( -- 670
		uiDraw, -- 670
		w * 0.22 + frame.safe.left * 0.5, -- 670
		0, -- 670
		w * 0.28, -- 670
		h, -- 670
		Color(9, 11, 18, 116), -- 670
		Color(9, 11, 18, 0) -- 670
	) -- 670
	fillVGradRect( -- 671
		uiDraw, -- 671
		0, -- 671
		0, -- 671
		w, -- 671
		78, -- 671
		Color(8, 10, 16, 138), -- 671
		Color(8, 10, 16, 0) -- 671
	) -- 671
	local extraH = math.max(0, h - 720) -- 673
	local titleX = 148 + frame.safe.left * 0.6 -- 674
	local topY = h - 104 - frame.safe.top * 0.4 -- 675
	local charStep = 66 -- 676
	local sway = math.sin(self.time * 0.7) * 5 -- 677
	drawMistCurve( -- 678
		uiArt, -- 678
		"title_mist_wisp", -- 678
		titleX + 86 + sway, -- 678
		topY - 122, -- 678
		340, -- 678
		82, -- 678
		PALETTE.jadeMist, -- 678
		0.2, -- 678
		-1 -- 678
	) -- 678
	uiArt:tryPlace( -- 679
		"ink_petal_mist", -- 679
		"title_petals", -- 679
		titleX + 12, -- 679
		topY - 102, -- 679
		230, -- 679
		210, -- 679
		{ -- 679
			color = toColor(PALETTE.inkMist), -- 680
			opacity = 0.4, -- 680
			layer = -1 -- 680
		} -- 680
	) -- 680
	local placedBrandTitle = uiArt:tryPlace( -- 684
		"brand_game_logo_v", -- 684
		"title_brand_v", -- 684
		titleX + 22, -- 684
		topY - 106, -- 684
		240, -- 684
		304, -- 684
		{opacity = 0.98, layer = 3} -- 684
	) -- 684
	if not placedBrandTitle then -- 687
		uiArt:tryPlace( -- 688
			"ink_vstream", -- 688
			"title_vstream", -- 688
			titleX - 48, -- 688
			topY - 100, -- 688
			34, -- 688
			290, -- 688
			{ -- 688
				color = toColor(PALETTE.silkDim), -- 689
				opacity = 0.48, -- 689
				layer = 1 -- 689
			} -- 689
		) -- 689
		local c = 0 -- 691
		do -- 691
			c = 0 -- 692
			while c < #VERTICAL_TITLE do -- 692
				texts:put( -- 693
					"title", -- 694
					VERTICAL_TITLE[c + 1], -- 695
					titleX, -- 696
					topY - c * charStep, -- 697
					toColor(PALETTE.textBright), -- 698
					0.5, -- 699
					0.5, -- 700
					"Center", -- 701
					0, -- 702
					0.98, -- 703
					0.1, -- 704
					Color(8, 10, 16, 210) -- 705
				) -- 705
				c = c + 1 -- 692
			end -- 692
		end -- 692
		drawLoneSeal( -- 708
			uiInkDraw, -- 709
			uiArt, -- 710
			texts, -- 711
			"title_lone_seal", -- 712
			titleX + 46, -- 713
			topY - 3 * charStep + 8, -- 714
			26, -- 715
			52, -- 716
			"守", -- 717
			"望", -- 718
			PALETTE.sealRed, -- 719
			PALETTE.sealText, -- 720
			0.94, -- 721
			4 -- 722
		) -- 722
	end -- 722
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 727
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 728
	local poemStep = 22 -- 729
	local p = 0 -- 730
	do -- 730
		p = 0 -- 731
		while p < #EPIGRAPH_RIGHT do -- 731
			local ch = EPIGRAPH_RIGHT[p + 1] -- 732
			if ch ~= "" then -- 733
				texts:put( -- 734
					"xs", -- 734
					ch, -- 734
					colRightX, -- 734
					topY - 22 - p * poemStep, -- 734
					toColor(PALETTE.textMid), -- 734
					0.5, -- 734
					0.5, -- 734
					"Center", -- 734
					0, -- 734
					0.86, -- 734
					0.08 -- 734
				) -- 734
			end -- 734
			p = p + 1 -- 731
		end -- 731
	end -- 731
	do -- 731
		p = 0 -- 737
		while p < #EPIGRAPH_LEFT do -- 737
			texts:put( -- 738
				"xs", -- 738
				EPIGRAPH_LEFT[p + 1], -- 738
				colLeftX, -- 738
				topY - 68 - p * poemStep, -- 738
				toColor(PALETTE.amberCore), -- 738
				0.5, -- 738
				0.5, -- 738
				"Center", -- 738
				0, -- 738
				0.9, -- 738
				0.08 -- 738
			) -- 738
			p = p + 1 -- 737
		end -- 737
	end -- 737
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 742
		TITLE_ITEMS, -- 744
		function(____, it) return it.id ~= "quit" end -- 744
	) -- 744
	local items = self.hasSession and ({ -- 745
		{id = "continue", zh = "继续游戏"}, -- 746
		table.unpack(baseItems) -- 746
	}) or baseItems -- 747
	if self.selected >= #items then -- 748
		self.selected = 0 -- 749
	end -- 749
	local denseTitle = #items >= 6 -- 751
	local veryDenseTitle = #items >= 7 -- 752
	local menuX = 112 + frame.safe.left * 0.6 -- 753
	local btnW = 280 -- 754
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 755
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 756
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 757
	local boxes = {} -- 758
	local i = 0 -- 759
	do -- 759
		i = 0 -- 760
		while i < #items do -- 760
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 761
			i = i + 1 -- 760
		end -- 760
	end -- 760
	if not self.titleConfirmNewGame then -- 764
		local prevTitleSel = self.selected -- 765
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 766
		if self.selected ~= prevTitleSel then -- 767
			self:emitSound("hover") -- 768
		end -- 768
	end -- 768
	do -- 768
		i = 0 -- 772
		while i < #items do -- 772
			local by = boxes[i + 1].y -- 773
			local active = not self.titleConfirmNewGame and self.selected == i -- 774
			local cy = by + btnH * 0.5 -- 775
			local shiftX = active and 10 or 0 -- 776
			if active then -- 778
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 779
				drawSilkRibbon( -- 780
					uiDraw, -- 780
					uiArt, -- 780
					"title_rib_red_" .. tostring(i), -- 780
					menuX + 124, -- 780
					cy, -- 780
					290, -- 780
					btnH, -- 780
					PALETTE.rougeSoft, -- 780
					0.52 * breathe, -- 780
					0 -- 780
				) -- 780
				drawHairline( -- 781
					uiInkDraw, -- 781
					uiArt, -- 781
					"title_rib_line_" .. tostring(i), -- 781
					menuX + 114, -- 781
					by + 4, -- 781
					230, -- 781
					PALETTE.silkLine, -- 781
					0.42 * breathe, -- 781
					false, -- 781
					2 -- 781
				) -- 781
				drawBlossomDot( -- 782
					uiInkDraw, -- 782
					uiArt, -- 782
					"title_dot_" .. tostring(i), -- 782
					menuX + 14, -- 782
					cy, -- 782
					15, -- 782
					PALETTE.rouge, -- 782
					0.96, -- 782
					4 -- 782
				) -- 782
				fillRadialGlow( -- 783
					uiGlow, -- 783
					menuX + 14, -- 783
					cy, -- 783
					22, -- 783
					16, -- 783
					toColor(PALETTE.rouge, 28 * breathe), -- 783
					Color(182, 58, 56, 0), -- 783
					10 -- 783
				) -- 783
			else -- 783
				drawBlossomDot( -- 785
					uiInkDraw, -- 785
					uiArt, -- 785
					"title_dot_" .. tostring(i), -- 785
					menuX + 14, -- 785
					cy, -- 785
					8, -- 785
					PALETTE.silkDim, -- 785
					0.4, -- 785
					3 -- 785
				) -- 785
			end -- 785
			texts:put( -- 788
				veryDenseTitle and "sm" or "md", -- 789
				items[i + 1].zh, -- 790
				menuX + 34 + shiftX, -- 791
				cy, -- 792
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 793
				0, -- 794
				0.5, -- 795
				"Left", -- 796
				active and 4 or 2.6, -- 797
				active and 1 or 0.88, -- 798
				0.1 -- 799
			) -- 799
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 801
				texts:put( -- 802
					"xs", -- 803
					"· " .. self.sessionLabel, -- 804
					menuX + 168 + shiftX, -- 805
					cy, -- 806
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 807
					0, -- 808
					0.5, -- 809
					"Left", -- 810
					1.2, -- 811
					active and 0.92 or 0.72, -- 812
					0.08 -- 813
				) -- 813
			end -- 813
			i = i + 1 -- 772
		end -- 772
	end -- 772
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 818
	texts:put( -- 819
		"xs", -- 819
		titleHint, -- 819
		menuX + 12, -- 819
		34 + frame.safe.bottom * 0.45, -- 819
		toColor(PALETTE.textDim), -- 819
		0, -- 819
		0.5, -- 819
		"Left", -- 819
		1.4, -- 819
		0.88, -- 819
		0.08 -- 819
	) -- 819
	local badgeRight = w - frame.safe.right * 0.5 -- 822
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 823
	fillHGradRect( -- 824
		uiDraw, -- 824
		badgeRight - 270, -- 824
		0, -- 824
		270 + frame.safe.right * 0.5, -- 824
		86, -- 824
		Color(8, 10, 16, 0), -- 824
		Color(8, 10, 16, 204) -- 824
	) -- 824
	uiArt:tryPlace( -- 825
		"brand_team_badge", -- 825
		"title_team_badge", -- 825
		badgeRight - 118, -- 825
		badgeY, -- 825
		168, -- 825
		54, -- 825
		{opacity = 0.95, layer = 3} -- 825
	) -- 825
	if self.titleConfirmNewGame then -- 829
		local dlgRes = self:drawConfirmDialog( -- 830
			frame, -- 831
			uiDraw, -- 832
			uiInkDraw, -- 833
			uiArt, -- 834
			texts, -- 835
			w, -- 836
			h, -- 837
			"开启新旅程", -- 838
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 839
			"确认开始", -- 840
			"取消返回", -- 841
			self.titleConfirmSel, -- 842
			function(sel) -- 843
				self.titleConfirmSel = sel -- 844
			end -- 843
		) -- 843
		if dlgRes == "confirm" then -- 847
			self.titleConfirmNewGame = false -- 848
			self:emitSound("start") -- 849
			self:resetInput() -- 850
			return {type = "start"} -- 851
		end -- 851
		if dlgRes == "cancel" then -- 853
			self.titleConfirmNewGame = false -- 854
			self:emitSound("back") -- 855
			self:resetInput() -- 856
		end -- 856
		return {type = "none"} -- 858
	end -- 858
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 861
	if hit >= 0 or frame.keys.confirm then -- 862
		local idx = hit >= 0 and hit or self.selected -- 863
		local id = items[idx + 1].id -- 864
		if id == "continue" then -- 865
			self:emitSound("start") -- 865
			return {type = "continue"} -- 865
		end -- 865
		if id == "start" then -- 866
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 867
				self.titleConfirmNewGame = true -- 868
				self.titleConfirmSel = 1 -- 869
				self:emitSound("confirm") -- 870
				self:resetInput() -- 871
				return {type = "none"} -- 872
			end -- 872
			self:emitSound("start") -- 874
			return {type = "start"} -- 875
		end -- 875
		if id == "chapters" then -- 877
			self:emitSound("confirm") -- 877
			return {type = "openChapters"} -- 877
		end -- 877
		if id == "saves" then -- 878
			self:openSaves(false) -- 879
			self:emitSound("confirm") -- 880
			return {type = "openSaves"} -- 881
		end -- 881
		if id == "settings" then -- 883
			self:openSettings() -- 884
			self:emitSound("confirm") -- 885
			return {type = "openSettings"} -- 886
		end -- 886
		if id == "quit" then -- 888
			self:emitSound("back") -- 888
			return {type = "quit"} -- 888
		end -- 888
		self:emitSound("confirm") -- 889
		return {type = "openControls"} -- 890
	end -- 890
	return {type = "none"} -- 892
end -- 659
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 896
	if frame.back or frame.rightClick then -- 911
		return "cancel" -- 912
	end -- 912
	local dlgW = math.min(540, w - 120) -- 914
	local dlgH = 224 -- 915
	local dlgX = (w - dlgW) * 0.5 -- 916
	local dlgY = (h - dlgH) * 0.5 -- 917
	local btnW = 166 -- 918
	local btnH = 40 -- 919
	local btnGap = 28 -- 920
	local btnY = dlgY + 28 -- 921
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 922
	local btn1X = w * 0.5 + btnGap * 0.5 -- 923
	local boxes = { -- 924
		Rect(btn0X, btnY, btnW, btnH), -- 924
		Rect(btn1X, btnY, btnW, btnH) -- 924
	} -- 924
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 926
	local cur = selected -- 927
	if frame.click and hit >= 0 then -- 928
		cur = hit -- 929
	elseif frame.keys.left or frame.keys.up then -- 930
		cur = 0 -- 931
	elseif frame.keys.right or frame.keys.down then -- 932
		cur = 1 -- 933
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 934
		cur = hit -- 935
	end -- 935
	if cur ~= selected then -- 937
		setSelected(cur) -- 938
		self:emitSound("hover") -- 939
	end -- 939
	uiDraw:drawRect( -- 942
		Rect(0, 0, w, h), -- 942
		Color(6, 8, 14, 186) -- 942
	) -- 942
	uiDraw:drawRect( -- 943
		Rect(dlgX, dlgY, dlgW, dlgH), -- 943
		Color(14, 17, 26, 244) -- 943
	) -- 943
	drawFiligreeCorners( -- 944
		uiInkDraw, -- 944
		uiArt, -- 944
		"confirm_dlg_frame", -- 944
		dlgX, -- 944
		dlgY, -- 944
		dlgW, -- 944
		dlgH, -- 944
		PALETTE.silkLine, -- 944
		0.85, -- 944
		28, -- 944
		true, -- 944
		5 -- 944
	) -- 944
	texts:put( -- 945
		"lg", -- 945
		heading, -- 945
		w * 0.5, -- 945
		dlgY + dlgH - 44, -- 945
		toColor(PALETTE.textBright), -- 945
		0.5, -- 945
		0.5, -- 945
		"Center", -- 945
		3, -- 945
		0.98, -- 945
		0.1 -- 945
	) -- 945
	drawHairline( -- 946
		uiInkDraw, -- 946
		uiArt, -- 946
		"confirm_dlg_div", -- 946
		w * 0.5, -- 946
		dlgY + dlgH - 72, -- 946
		dlgW - 84, -- 946
		PALETTE.silkDim, -- 946
		0.56, -- 946
		true, -- 946
		4 -- 946
	) -- 946
	texts:put( -- 947
		"sm", -- 947
		message, -- 947
		w * 0.5, -- 947
		dlgY + dlgH - 110, -- 947
		toColor(PALETTE.textMid), -- 947
		0.5, -- 947
		0.5, -- 947
		"Center", -- 947
		0.8, -- 947
		0.94, -- 947
		0.08 -- 947
	) -- 947
	local labels = {confirmLabel, cancelLabel} -- 949
	local bi = 0 -- 950
	do -- 950
		bi = 0 -- 951
		while bi < 2 do -- 951
			local bx = boxes[bi + 1] -- 952
			local isSel = cur == bi -- 953
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 954
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 957
			uiInkDraw:drawRect( -- 960
				bx, -- 960
				fillCol, -- 960
				1.1, -- 960
				toColor(borderCol, isSel and 235 or 145) -- 960
			) -- 960
			texts:put( -- 961
				"sm", -- 962
				labels[bi + 1], -- 963
				bx.x + bx.width * 0.5, -- 964
				bx.y + bx.height * 0.5, -- 965
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 966
				0.5, -- 967
				0.5, -- 968
				"Center", -- 969
				2, -- 970
				isSel and 1 or 0.84, -- 971
				0.08 -- 972
			) -- 972
			bi = bi + 1 -- 951
		end -- 951
	end -- 951
	if frame.click and hit >= 0 or frame.keys.confirm then -- 976
		return cur == 0 and "confirm" or "cancel" -- 977
	end -- 977
	return "none" -- 979
end -- 896
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 982
	local label = "仍要返回标题" -- 986
	if action.type == "quit" then -- 987
		label = "仍要退出" -- 987
	end -- 987
	if action.type == "jump" then -- 988
		label = "仍要进入章节" -- 988
	end -- 988
	local decision = self:drawConfirmDialog( -- 989
		frame, -- 990
		uiDraw, -- 990
		uiInkDraw, -- 990
		uiArt, -- 990
		texts, -- 990
		w, -- 990
		h, -- 990
		"自动存档失败", -- 991
		"现在离开会丢失上次存档后的进度。", -- 991
		label, -- 991
		"留在游戏", -- 991
		self.unsavedExitSel, -- 992
		function(sel) -- 992
			self.unsavedExitSel = sel -- 992
		end -- 992
	) -- 992
	if decision ~= "none" then -- 994
		self.unsavedExit = nil -- 995
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 996
		self:resetInput() -- 997
	end -- 997
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 999
end -- 982
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1003
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1015
	if #self.saveSlots == 0 then -- 1016
		self:refreshSaveSlots() -- 1017
	end -- 1017
	local slots = self.saveSlots -- 1019
	if self.saveSelected >= #slots then -- 1020
		self.saveSelected = 0 -- 1021
	end -- 1021
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1024
		self:emitSound("back") -- 1025
		return backAction -- 1026
	end -- 1026
	uiDraw:drawRect( -- 1029
		Rect(0, 0, w, h), -- 1029
		Color(10, 12, 19, 208) -- 1029
	) -- 1029
	local target = getActiveTarget() -- 1031
	local ____opt_2 = getReleaseConfig() -- 1032
	local isPortableSave = (____opt_2 and ____opt_2.saveLayout) == "portable" -- 1032
	local marginX = math.max( -- 1033
		96, -- 1033
		56 + math.max(frame.safe.left, frame.safe.right) -- 1033
	) -- 1033
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1034
	texts:put( -- 1035
		"lg", -- 1035
		fromPause and "存取档案" or "读取存档", -- 1035
		marginX, -- 1035
		topHeadY, -- 1035
		toColor(PALETTE.textBright), -- 1035
		0, -- 1035
		0.5, -- 1035
		"Left", -- 1035
		4, -- 1035
		0.98, -- 1035
		0.1 -- 1035
	) -- 1035
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1036
	texts:put( -- 1041
		"xs", -- 1041
		subDesc, -- 1041
		marginX + 168, -- 1041
		topHeadY - 2, -- 1041
		toColor(PALETTE.amberCore), -- 1041
		0, -- 1041
		0.5, -- 1041
		"Left", -- 1041
		1.2, -- 1041
		0.86, -- 1041
		0.08 -- 1041
	) -- 1041
	drawHairline( -- 1042
		uiInkDraw, -- 1042
		uiArt, -- 1042
		"saves_top_line", -- 1042
		w * 0.5, -- 1042
		topHeadY - 30, -- 1042
		w - marginX * 2, -- 1042
		PALETTE.silkDim, -- 1042
		0.6, -- 1042
		true, -- 1042
		2 -- 1042
	) -- 1042
	local panelW = math.min(880, w - marginX * 2) -- 1044
	local panelX = (w - panelW) * 0.5 -- 1045
	local cardH = 92 -- 1046
	local cardGap = 16 -- 1047
	local firstTop = topHeadY - 58 -- 1048
	local cardBoxes = {} -- 1049
	local i = 0 -- 1050
	do -- 1050
		i = 0 -- 1051
		while i < #slots do -- 1051
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1052
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1053
			i = i + 1 -- 1051
		end -- 1051
	end -- 1051
	local function actionsForSlot(slot) -- 1056
		local acts = {} -- 1057
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1058
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1059
		end -- 1059
		if slot.exists then -- 1061
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1062
		end -- 1062
		if slot.status ~= "missing" then -- 1064
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1065
		end -- 1065
		return acts -- 1067
	end -- 1056
	if self.saveConfirmKind == "" then -- 1070
		local prevSel = self.saveSelected -- 1071
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1072
		if self.saveSelected ~= prevSel then -- 1073
			self.saveActionSelected = 0 -- 1074
			self:emitSound("hover") -- 1075
		end -- 1075
	end -- 1075
	local function slotTitleOf(id) -- 1079
		if id == "auto" then -- 1080
			return "自动存档" -- 1080
		end -- 1080
		if id == 1 then -- 1081
			return "档案一" -- 1081
		end -- 1081
		if id == 2 then -- 1082
			return "档案二" -- 1082
		end -- 1082
		return "档案三" -- 1083
	end -- 1079
	local activeActionBoxes = {} -- 1086
	local activeActions = {} -- 1087
	do -- 1087
		i = 0 -- 1089
		while i < #slots do -- 1089
			local slot = slots[i + 1] -- 1090
			local box = cardBoxes[i + 1] -- 1091
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1092
			local acts = actionsForSlot(slot) -- 1093
			if self.saveSelected == i then -- 1094
				activeActions = acts -- 1095
				if self.saveActionSelected >= #acts then -- 1096
					self.saveActionSelected = 0 -- 1097
				end -- 1097
			end -- 1097
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1101
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1102
			uiInkDraw:drawRect( -- 1103
				box, -- 1103
				cardBg, -- 1103
				active and 1.3 or 0.8, -- 1103
				toColor(cardBorder, active and 225 or 120) -- 1103
			) -- 1103
			if active then -- 1104
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1105
				drawSilkRibbon( -- 1106
					uiDraw, -- 1106
					uiArt, -- 1106
					"save_rib_" .. tostring(i), -- 1106
					panelX + panelW * 0.5, -- 1106
					box.y + box.height * 0.5, -- 1106
					panelW + 10, -- 1106
					box.height - 6, -- 1106
					PALETTE.rougeSoft, -- 1106
					0.24 * breathe, -- 1106
					0 -- 1106
				) -- 1106
				drawBlossomDot( -- 1107
					uiInkDraw, -- 1107
					uiArt, -- 1107
					"save_dot_" .. tostring(i), -- 1107
					box.x + 22, -- 1107
					box.y + box.height - 28, -- 1107
					13, -- 1107
					PALETTE.rouge, -- 1107
					0.96, -- 1107
					4 -- 1107
				) -- 1107
				fillRadialGlow( -- 1108
					uiGlow, -- 1108
					box.x + 22, -- 1108
					box.y + box.height - 28, -- 1108
					18, -- 1108
					14, -- 1108
					toColor(PALETTE.rouge, 24 * breathe), -- 1108
					Color(182, 58, 56, 0), -- 1108
					10 -- 1108
				) -- 1108
			else -- 1108
				drawBlossomDot( -- 1110
					uiInkDraw, -- 1110
					uiArt, -- 1110
					"save_dot_" .. tostring(i), -- 1110
					box.x + 22, -- 1110
					box.y + box.height - 28, -- 1110
					7, -- 1110
					PALETTE.silkDim, -- 1110
					0.48, -- 1110
					3 -- 1110
				) -- 1110
			end -- 1110
			local titleX = box.x + 44 -- 1113
			local titleY = box.y + box.height - 28 -- 1114
			texts:put( -- 1115
				"md", -- 1115
				slotTitleOf(slot.id), -- 1115
				titleX, -- 1115
				titleY, -- 1115
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1115
				0, -- 1115
				0.5, -- 1115
				"Left", -- 1115
				2.2, -- 1115
				active and 1 or 0.88, -- 1115
				0.08 -- 1115
			) -- 1115
			if slot.exists then -- 1117
				local rt = themeOf(slot.roomKey) -- 1118
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1119
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1120
				texts:put( -- 1121
					"sm", -- 1121
					chapTag, -- 1121
					titleX + 118, -- 1121
					titleY, -- 1121
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1121
					0, -- 1121
					0.5, -- 1121
					"Left", -- 1121
					1.4, -- 1121
					0.94, -- 1121
					0.08 -- 1121
				) -- 1121
				local parts = {} -- 1123
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1124
				local dur = formatPlayDuration(slot.playSeconds) -- 1125
				if dur ~= "" then -- 1126
					parts[#parts + 1] = "时长 " .. dur -- 1127
				end -- 1127
				local savedStr = formatSavedAt(slot.savedAt) -- 1129
				if savedStr ~= "" then -- 1130
					parts[#parts + 1] = "保存于 " .. savedStr -- 1131
				end -- 1131
				if slot.recovered then -- 1133
					parts[#parts + 1] = "备份恢复" -- 1134
				end -- 1134
				texts:put( -- 1136
					"xs", -- 1136
					table.concat(parts, "   ·   "), -- 1136
					titleX, -- 1136
					box.y + 26, -- 1136
					toColor(PALETTE.textDim), -- 1136
					0, -- 1136
					0.5, -- 1136
					"Left", -- 1136
					0.8, -- 1136
					0.88, -- 1136
					0.08 -- 1136
				) -- 1136
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1137
				texts:put( -- 1138
					"sm", -- 1138
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1138
					titleX + 118, -- 1138
					titleY, -- 1138
					toColor(PALETTE.rouge), -- 1138
					0, -- 1138
					0.5, -- 1138
					"Left", -- 1138
					1.4, -- 1138
					0.94, -- 1138
					0.08 -- 1138
				) -- 1138
				texts:put( -- 1139
					"xs", -- 1139
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1139
					titleX, -- 1139
					box.y + 26, -- 1139
					toColor(PALETTE.textDim), -- 1139
					0, -- 1139
					0.5, -- 1139
					"Left", -- 1139
					0.8, -- 1139
					0.82, -- 1139
					0.08 -- 1139
				) -- 1139
			else -- 1139
				texts:put( -- 1141
					"sm", -- 1141
					"空档", -- 1141
					titleX + 118, -- 1141
					titleY, -- 1141
					toColor(PALETTE.textDim), -- 1141
					0, -- 1141
					0.5, -- 1141
					"Left", -- 1141
					1.4, -- 1141
					0.72, -- 1141
					0.08 -- 1141
				) -- 1141
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1142
				texts:put( -- 1151
					"xs", -- 1151
					emptyTip, -- 1151
					titleX, -- 1151
					box.y + 26, -- 1151
					toColor(PALETTE.textDim), -- 1151
					0, -- 1151
					0.5, -- 1151
					"Left", -- 1151
					0.8, -- 1151
					0.7, -- 1151
					0.08 -- 1151
				) -- 1151
			end -- 1151
			local touchBtn = frame.mode == "touch" -- 1155
			local btnW = touchBtn and 102 or 88 -- 1156
			local btnH = touchBtn and 38 or 30 -- 1157
			local btnGap = touchBtn and 10 or 8 -- 1158
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1159
			local actStartX = box.x + box.width - 18 - totalActW -- 1160
			local actY = box.y + (box.height - btnH) * 0.5 -- 1161
			local rowBtnBoxes = {} -- 1162
			local ai = 0 -- 1163
			do -- 1163
				ai = 0 -- 1164
				while ai < #acts do -- 1164
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1165
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1166
					local btnFocused = active and self.saveActionSelected == ai -- 1167
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1168
					local highlight = btnFocused or btnHover -- 1169
					local isDel = acts[ai + 1].id == "delete" -- 1170
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1171
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1174
					uiInkDraw:drawRect( -- 1177
						bx, -- 1177
						bg, -- 1177
						1, -- 1177
						toColor(bd, highlight and 235 or 135) -- 1177
					) -- 1177
					texts:put( -- 1178
						"xs", -- 1179
						acts[ai + 1].zh, -- 1180
						bx.x + bx.width * 0.5, -- 1181
						bx.y + bx.height * 0.5, -- 1182
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1183
						0.5, -- 1184
						0.5, -- 1185
						"Center", -- 1186
						0.8, -- 1187
						highlight and 1 or 0.86, -- 1188
						0.08 -- 1189
					) -- 1189
					ai = ai + 1 -- 1164
				end -- 1164
			end -- 1164
			if self.saveSelected == i then -- 1192
				activeActionBoxes = rowBtnBoxes -- 1193
			end -- 1193
			i = i + 1 -- 1089
		end -- 1089
	end -- 1089
	local backX = marginX -- 1197
	local backY = 38 + frame.safe.bottom * 0.45 -- 1198
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1199
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1200
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1201
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1204
	drawSilkKeycap( -- 1205
		uiInkDraw, -- 1205
		texts, -- 1205
		backX, -- 1205
		backY + 4, -- 1205
		savesKeyW, -- 1205
		24, -- 1205
		savesBackKey, -- 1205
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1205
		0.92, -- 1205
		backHover -- 1205
	) -- 1205
	texts:put( -- 1206
		"sm", -- 1206
		fromPause and "返回暂停" or "返回标题", -- 1206
		backX + savesKeyW + 12, -- 1206
		backY + 16, -- 1206
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1206
		0, -- 1206
		0.5, -- 1206
		"Left", -- 1206
		1.8, -- 1206
		0.9, -- 1206
		0.08 -- 1206
	) -- 1206
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1207
	texts:put( -- 1212
		"xs", -- 1212
		savesRightHint, -- 1212
		w - marginX, -- 1212
		backY + 16, -- 1212
		toColor(PALETTE.textDim), -- 1212
		1, -- 1212
		0.5, -- 1212
		"Right", -- 1212
		1.2, -- 1212
		0.78, -- 1212
		0.08 -- 1212
	) -- 1212
	if self.saveConfirmKind ~= "" then -- 1214
		local isDel = self.saveConfirmKind == "delete" -- 1215
		local dlgRes = self:drawConfirmDialog( -- 1216
			frame, -- 1217
			uiDraw, -- 1218
			uiInkDraw, -- 1219
			uiArt, -- 1220
			texts, -- 1221
			w, -- 1222
			h, -- 1223
			isDel and "删除存档" or "覆盖存档", -- 1224
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1225
			isDel and "确认删除" or "确认覆盖", -- 1228
			"取消", -- 1229
			self.saveConfirmSel, -- 1230
			function(sel) -- 1231
				self.saveConfirmSel = sel -- 1232
			end -- 1231
		) -- 1231
		if dlgRes == "confirm" then -- 1235
			local kind = self.saveConfirmKind -- 1236
			local slotId = self.saveConfirmSlot -- 1237
			self.saveConfirmKind = "" -- 1238
			self:resetInput() -- 1239
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1240
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1241
		end -- 1241
		if dlgRes == "cancel" then -- 1243
			self.saveConfirmKind = "" -- 1244
			self:emitSound("back") -- 1245
			self:resetInput() -- 1246
		end -- 1246
		return {type = "none"} -- 1248
	end -- 1248
	if frame.click and backHover then -- 1251
		self:emitSound("back") -- 1252
		return backAction -- 1253
	end -- 1253
	if #activeActions > 0 then -- 1256
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1257
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1258
			self.saveActionSelected = hitAct -- 1259
			self:emitSound("hover") -- 1260
		end -- 1260
		if frame.keys.left then -- 1262
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1263
			self:emitSound("hover") -- 1264
		elseif frame.keys.right then -- 1265
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1266
			self:emitSound("hover") -- 1267
		end -- 1267
		local triggerIdx = -1 -- 1270
		if frame.click and hitAct >= 0 then -- 1271
			self.saveActionSelected = hitAct -- 1272
			triggerIdx = hitAct -- 1273
		elseif frame.keys.confirm then -- 1274
			triggerIdx = self.saveActionSelected -- 1275
		end -- 1275
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1278
			local chosen = activeActions[triggerIdx + 1] -- 1279
			local slot = slots[self.saveSelected + 1] -- 1280
			if chosen.id == "load" then -- 1281
				self:emitSound("start") -- 1282
				self:resetInput() -- 1283
				return {type = "loadSlot", slot = slot.id} -- 1284
			end -- 1284
			if chosen.id == "save" then -- 1286
				if slot.status ~= "missing" then -- 1287
					self.saveConfirmKind = "overwrite" -- 1288
					self.saveConfirmSlot = slot.id -- 1289
					self.saveConfirmSel = 1 -- 1290
					self:emitSound("confirm") -- 1291
					self:resetInput() -- 1292
					return {type = "none"} -- 1293
				end -- 1293
				self:emitSound("confirm") -- 1295
				self:resetInput() -- 1296
				return {type = "saveSlot", slot = slot.id} -- 1297
			end -- 1297
			if chosen.id == "delete" then -- 1299
				self.saveConfirmKind = "delete" -- 1300
				self.saveConfirmSlot = slot.id -- 1301
				self.saveConfirmSel = 1 -- 1302
				self:emitSound("confirm") -- 1303
				self:resetInput() -- 1304
				return {type = "none"} -- 1305
			end -- 1305
		end -- 1305
	end -- 1305
	return {type = "none"} -- 1310
end -- 1003
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1313
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1323
	if frame.back or frame.rightClick then -- 1324
		self:emitSound("back") -- 1325
		return back -- 1326
	end -- 1326
	local extraH = math.max(0, h - 720) -- 1329
	local marginX = math.max( -- 1330
		96, -- 1330
		56 + math.max(frame.safe.left, frame.safe.right) -- 1330
	) -- 1330
	local splitTrack = #CHAPTERS > 8 -- 1331
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1332
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1333
	local rowGap = 68 -- 1334
	local trackX0 = marginX + 34 -- 1335
	local trackX1 = w - marginX - 34 -- 1336
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1337
	local stationBoxes = {} -- 1339
	local s = 0 -- 1340
	do -- 1340
		s = 0 -- 1341
		while s < #CHAPTERS do -- 1341
			local sx = trackX0 + s % perRow * stepX -- 1342
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1343
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1344
			s = s + 1 -- 1341
		end -- 1341
	end -- 1341
	local prevSelected = self.chapterSelected -- 1347
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1348
	local keys = frame.keys -- 1349
	if frame.click and hitStation >= 0 then -- 1350
		self.chapterSelected = hitStation -- 1351
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1352
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1353
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1354
	elseif keys.down and self.chapterSelected < perRow then -- 1355
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1356
	elseif keys.up and self.chapterSelected >= perRow then -- 1357
		self.chapterSelected = self.chapterSelected - perRow -- 1358
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1359
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1360
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1361
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1362
		self.chapterSelected = hitStation -- 1363
	end -- 1363
	if self.chapterSelected ~= prevSelected then -- 1365
		self:emitSound("hover") -- 1366
	end -- 1366
	uiDraw:drawRect( -- 1369
		Rect(0, 0, w, h), -- 1369
		Color(10, 12, 19, 198) -- 1369
	) -- 1369
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1371
	texts:put( -- 1372
		"banner", -- 1372
		"选择章节", -- 1372
		marginX, -- 1372
		topHeadY, -- 1372
		toColor(PALETTE.textBright), -- 1372
		0, -- 1372
		0.5, -- 1372
		"Left", -- 1372
		4.5, -- 1372
		0.96, -- 1372
		0.1 -- 1372
	) -- 1372
	drawHairline( -- 1373
		uiInkDraw, -- 1373
		uiArt, -- 1373
		"chap_top_line", -- 1373
		w * 0.5, -- 1373
		topHeadY - 34, -- 1373
		w - marginX * 2, -- 1373
		PALETTE.silkDim, -- 1373
		0.6, -- 1373
		true, -- 1373
		2 -- 1373
	) -- 1373
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1375
	local activeRoom = activeEntry.room -- 1376
	local theme = themeOf(activeRoom.key) -- 1377
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1378
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1379
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1380
	local winX = marginX -- 1381
	local winY = 266 + extraH * 0.44 -- 1382
	local winW = math.min( -- 1383
		520, -- 1383
		math.max(360, (w - marginX * 2) * 0.46) -- 1383
	) -- 1383
	local winH = 296 -- 1384
	local winBox = Rect(winX, winY, winW, winH) -- 1385
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1386
	uiArt:tryPlace( -- 1388
		"ink_frame_mask", -- 1388
		"chap_win_shadow", -- 1388
		winX + winW * 0.5, -- 1388
		winY + winH * 0.5, -- 1388
		winW + 40, -- 1388
		winH + 34, -- 1388
		{ -- 1388
			color = toColor(PALETTE.inkVoid), -- 1389
			opacity = 0.88, -- 1389
			layer = -2 -- 1389
		} -- 1389
	) -- 1389
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1391
	uiArt:tryPlace( -- 1392
		bgSlot, -- 1392
		"chap_win_art", -- 1392
		winX + winW * 0.5, -- 1392
		winY + 4, -- 1392
		winW - 8, -- 1392
		winH - 8, -- 1392
		{opacity = 0.92, layer = -1} -- 1392
	) -- 1392
	fillVGradRect( -- 1395
		uiInkDraw, -- 1395
		winX, -- 1395
		winY, -- 1395
		winW, -- 1395
		56, -- 1395
		Color(10, 12, 19, 200), -- 1395
		Color(10, 12, 19, 0) -- 1395
	) -- 1395
	fillVGradRect( -- 1396
		uiInkDraw, -- 1396
		winX, -- 1396
		winY + winH - 36, -- 1396
		winW, -- 1396
		36, -- 1396
		Color(10, 12, 19, 0), -- 1396
		Color(10, 12, 19, 130) -- 1396
	) -- 1396
	fillHGradRect( -- 1397
		uiInkDraw, -- 1397
		winX, -- 1397
		winY, -- 1397
		34, -- 1397
		winH, -- 1397
		Color(10, 12, 19, 135), -- 1397
		Color(10, 12, 19, 0) -- 1397
	) -- 1397
	fillHGradRect( -- 1398
		uiInkDraw, -- 1398
		winX + winW - 34, -- 1398
		winY, -- 1398
		34, -- 1398
		winH, -- 1398
		Color(10, 12, 19, 0), -- 1398
		Color(10, 12, 19, 135) -- 1398
	) -- 1398
	drawFiligreeCorners( -- 1399
		uiInkDraw, -- 1399
		uiArt, -- 1399
		"chap_win_frame", -- 1399
		winX, -- 1399
		winY, -- 1399
		winW, -- 1399
		winH, -- 1399
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1399
		winHover and 0.92 or 0.72, -- 1399
		34, -- 1399
		true, -- 1399
		3 -- 1399
	) -- 1399
	texts:put( -- 1401
		"xs", -- 1401
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1401
		winX + 20, -- 1401
		winY + 22, -- 1401
		toColor(PALETTE.textMid), -- 1401
		0, -- 1401
		0.5, -- 1401
		"Left", -- 1401
		1.8, -- 1401
		0.9, -- 1401
		0.08 -- 1401
	) -- 1401
	local infoX = winX + winW + 40 -- 1403
	local infoW = math.max(240, w - marginX - infoX) -- 1404
	local infoCenterY = winY + winH * 0.5 -- 1405
	drawMistCurve( -- 1406
		uiArt, -- 1406
		"chap_info_mist", -- 1406
		infoX + infoW * 0.5, -- 1406
		infoCenterY + 36, -- 1406
		math.min(420, infoW + 24), -- 1406
		88, -- 1406
		theme.accent, -- 1406
		0.22, -- 1406
		-1 -- 1406
	) -- 1406
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1408
	texts:put( -- 1409
		"xs", -- 1409
		theme.volumeTagZh, -- 1409
		infoX, -- 1409
		winY + winH - 44, -- 1409
		toColor(volCol), -- 1409
		0, -- 1409
		0.5, -- 1409
		"Left", -- 1409
		2.8, -- 1409
		0.92, -- 1409
		0.08 -- 1409
	) -- 1409
	local sep = " · " -- 1411
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1412
	local titleY = winY + winH - 98 -- 1413
	if theme.backdropKey ~= nil then -- 1414
		texts:put( -- 1415
			"lg", -- 1415
			activeTitleZh, -- 1415
			infoX, -- 1415
			titleY, -- 1415
			toColor(PALETTE.textBright) -- 1415
		) -- 1415
	elseif sIdx > 0 then -- 1416
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1417
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1418
		local lw = visualTextWidth(leftPart, 40) -- 1419
		texts:put( -- 1420
			"banner", -- 1420
			leftPart, -- 1420
			infoX, -- 1420
			titleY, -- 1420
			toColor(PALETTE.textBright), -- 1420
			0, -- 1420
			0.5, -- 1420
			"Left", -- 1420
			2, -- 1420
			1, -- 1420
			0.1 -- 1420
		) -- 1420
		drawBlossomDot( -- 1421
			uiInkDraw, -- 1421
			uiArt, -- 1421
			"chap_title_dot", -- 1421
			infoX + lw + 16, -- 1421
			titleY - 2, -- 1421
			11, -- 1421
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1421
			0.9, -- 1421
			4 -- 1421
		) -- 1421
		texts:put( -- 1422
			"banner", -- 1422
			rightPart, -- 1422
			infoX + lw + 32, -- 1422
			titleY, -- 1422
			toColor(PALETTE.textBright), -- 1422
			0, -- 1422
			0.5, -- 1422
			"Left", -- 1422
			2, -- 1422
			1, -- 1422
			0.1 -- 1422
		) -- 1422
	else -- 1422
		texts:put( -- 1424
			"banner", -- 1424
			activeTitleZh, -- 1424
			infoX, -- 1424
			titleY, -- 1424
			toColor(PALETTE.textBright), -- 1424
			0, -- 1424
			0.5, -- 1424
			"Left", -- 1424
			2.4, -- 1424
			1, -- 1424
			0.1 -- 1424
		) -- 1424
	end -- 1424
	drawHairline( -- 1427
		uiInkDraw, -- 1427
		uiArt, -- 1427
		"chap_info_line", -- 1427
		infoX + math.min(185, infoW * 0.5), -- 1427
		titleY - 36, -- 1427
		math.min(370, infoW), -- 1427
		PALETTE.silkDim, -- 1427
		0.58, -- 1427
		false, -- 1427
		2 -- 1427
	) -- 1427
	texts:put( -- 1428
		"sm", -- 1428
		activeWhisper, -- 1428
		infoX, -- 1428
		titleY - 72, -- 1428
		toColor(PALETTE.textMid), -- 1428
		0, -- 1428
		0.5, -- 1428
		"Left", -- 1428
		0.8, -- 1428
		0.94, -- 1428
		0.08 -- 1428
	) -- 1428
	local goX = infoX -- 1430
	local goY = winY + 26 -- 1431
	local goW = 220 -- 1432
	local goH = 42 -- 1433
	local goBox = Rect(goX, goY, goW, goH) -- 1434
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1435
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1436
	drawSilkRibbon( -- 1437
		uiDraw, -- 1437
		uiArt, -- 1437
		"chap_go_rib", -- 1437
		goX + 106, -- 1437
		goY + 21, -- 1437
		250, -- 1437
		40, -- 1437
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1437
		(goHover and 0.68 or 0.46) * breathe, -- 1437
		0 -- 1437
	) -- 1437
	drawHairline( -- 1438
		uiInkDraw, -- 1438
		uiArt, -- 1438
		"chap_go_line", -- 1438
		goX + 94, -- 1438
		goY + 3, -- 1438
		196, -- 1438
		PALETTE.silkLine, -- 1438
		goHover and 0.68 or 0.4, -- 1438
		false, -- 1438
		2 -- 1438
	) -- 1438
	drawBlossomDot( -- 1439
		uiInkDraw, -- 1439
		uiArt, -- 1439
		"chap_go_dot", -- 1439
		goX + 14, -- 1439
		goY + 21, -- 1439
		14, -- 1439
		PALETTE.rouge, -- 1439
		0.96, -- 1439
		4 -- 1439
	) -- 1439
	texts:put( -- 1440
		"md", -- 1440
		"入此卷章", -- 1440
		goX + 34, -- 1440
		goY + 21, -- 1440
		toColor(PALETTE.textBright), -- 1440
		0, -- 1440
		0.5, -- 1440
		"Left", -- 1440
		3.8, -- 1440
		1, -- 1440
		0.1 -- 1440
	) -- 1440
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1441
	texts:put( -- 1442
		"xs", -- 1442
		chapConfirmTag, -- 1442
		goX + 156, -- 1442
		goY + 21, -- 1442
		toColor(PALETTE.textDim), -- 1442
		0, -- 1442
		0.5, -- 1442
		"Left", -- 1442
		1, -- 1442
		0.82, -- 1442
		0.08 -- 1442
	) -- 1442
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1444
	local veilH = splitTrack and 156 or 126 -- 1445
	drawSilkVeil( -- 1446
		uiDraw, -- 1446
		uiArt, -- 1446
		"chap_track_veil", -- 1446
		w * 0.5, -- 1446
		veilCenterY, -- 1446
		w - marginX * 1.1, -- 1446
		veilH, -- 1446
		PALETTE.inkWash, -- 1446
		0.72, -- 1446
		-2 -- 1446
	) -- 1446
	drawMistCurve( -- 1447
		uiArt, -- 1447
		"chap_track_mist", -- 1447
		w * 0.5, -- 1447
		trackY, -- 1447
		trackX1 - trackX0 + 160, -- 1447
		74, -- 1447
		PALETTE.inkMist, -- 1447
		0.62, -- 1447
		-1 -- 1447
	) -- 1447
	uiInkDraw:drawSegment( -- 1448
		Vec2(trackX0, trackY), -- 1448
		Vec2(trackX1, trackY), -- 1448
		0.9, -- 1448
		toColor(PALETTE.silkDim, 145) -- 1448
	) -- 1448
	if splitTrack then -- 1450
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1451
		uiInkDraw:drawSegment( -- 1452
			Vec2(trackX0, trackY - rowGap), -- 1452
			Vec2(lastX, trackY - rowGap), -- 1452
			0.9, -- 1452
			toColor(PALETTE.silkDim, 145) -- 1452
		) -- 1452
	else -- 1452
		local midDivX = trackX0 + stepX * 3.5 -- 1454
		uiInkDraw:drawSegment( -- 1455
			Vec2(midDivX, trackY - 12), -- 1455
			Vec2(midDivX, trackY + 12), -- 1455
			0.8, -- 1455
			toColor(PALETTE.silkDim, 120) -- 1455
		) -- 1455
		texts:put( -- 1456
			"xs", -- 1456
			"上卷 · 孤城护童", -- 1456
			trackX0 + stepX * 1.5, -- 1456
			trackY + 52, -- 1456
			toColor(PALETTE.cyan), -- 1456
			0.5, -- 1456
			0.5, -- 1456
			"Center", -- 1456
			2.2, -- 1456
			0.88, -- 1456
			0.08 -- 1456
		) -- 1456
		texts:put( -- 1457
			"xs", -- 1457
			"下卷 · 独赴北塔", -- 1457
			trackX0 + stepX * 5.5, -- 1457
			trackY + 52, -- 1457
			toColor(PALETTE.amber), -- 1457
			0.5, -- 1457
			0.5, -- 1457
			"Center", -- 1457
			2.2, -- 1457
			0.88, -- 1457
			0.08 -- 1457
		) -- 1457
	end -- 1457
	local i = 0 -- 1460
	do -- 1460
		i = 0 -- 1461
		while i < #CHAPTERS do -- 1461
			local box = stationBoxes[i + 1] -- 1462
			local sx = box.x + box.width * 0.5 -- 1463
			local sy = box.y + box.height * 0.5 -- 1464
			local entry = CHAPTERS[i + 1] -- 1465
			local rt = themeOf(entry.room.key) -- 1466
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1467
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1468
			local active = self.chapterSelected == i -- 1469
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1470
			if active then -- 1472
				fillRadialGlow( -- 1473
					uiGlow, -- 1473
					sx, -- 1473
					sy, -- 1473
					26, -- 1473
					26, -- 1473
					toColor(PALETTE.rouge, 36 * breathe), -- 1473
					Color(182, 58, 56, 0), -- 1473
					12 -- 1473
				) -- 1473
				uiArt:tryPlace( -- 1474
					"ink_enso_fine", -- 1474
					"chap_st_ring_" .. tostring(i), -- 1474
					sx, -- 1474
					sy, -- 1474
					32, -- 1474
					32, -- 1474
					{ -- 1474
						color = toColor(PALETTE.silkLine), -- 1475
						opacity = 0.78, -- 1475
						angle = self.time * 18, -- 1475
						layer = 3 -- 1475
					} -- 1475
				) -- 1475
				drawBlossomDot( -- 1477
					uiInkDraw, -- 1477
					uiArt, -- 1477
					"chap_st_dot_" .. tostring(i), -- 1477
					sx, -- 1477
					sy, -- 1477
					17, -- 1477
					PALETTE.rouge, -- 1477
					0.98, -- 1477
					4 -- 1477
				) -- 1477
			else -- 1477
				uiArt:tryPlace( -- 1479
					"ink_enso_fine", -- 1479
					"chap_st_ring_" .. tostring(i), -- 1479
					sx, -- 1479
					sy, -- 1479
					16, -- 1479
					16, -- 1479
					{ -- 1479
						color = toColor(nodeCol), -- 1480
						opacity = 0.62, -- 1480
						layer = 3 -- 1480
					} -- 1480
				) -- 1480
				drawBlossomDot( -- 1482
					uiInkDraw, -- 1482
					uiArt, -- 1482
					"chap_st_dot_" .. tostring(i), -- 1482
					sx, -- 1482
					sy, -- 1482
					7, -- 1482
					PALETTE.silkLine, -- 1482
					0.72, -- 1482
					4 -- 1482
				) -- 1482
			end -- 1482
			if not splitTrack then -- 1485
				texts:put( -- 1486
					"xs", -- 1486
					rt.numeralZh, -- 1486
					sx, -- 1486
					sy + 25, -- 1486
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1486
					0.5, -- 1486
					0.5, -- 1486
					"Center", -- 1486
					0, -- 1486
					active and 1 or 0.88, -- 1486
					0.08 -- 1486
				) -- 1486
			end -- 1486
			texts:put( -- 1488
				"xs", -- 1488
				entryShortName, -- 1488
				sx, -- 1488
				sy - 26, -- 1488
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1488
				0.5, -- 1488
				0.5, -- 1488
				"Center", -- 1488
				1, -- 1488
				active and 1 or 0.84, -- 1488
				0.08 -- 1488
			) -- 1488
			i = i + 1 -- 1461
		end -- 1461
	end -- 1461
	local backX = marginX -- 1491
	local backY = 40 + frame.safe.bottom * 0.45 -- 1492
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1493
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1494
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1495
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1496
	drawSilkKeycap( -- 1497
		uiInkDraw, -- 1497
		texts, -- 1497
		backX, -- 1497
		backY + 5, -- 1497
		48, -- 1497
		24, -- 1497
		chapBackTag, -- 1497
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1497
		0.92, -- 1497
		backHover -- 1497
	) -- 1497
	texts:put( -- 1498
		"sm", -- 1498
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1498
		backX + 60, -- 1498
		backY + 17, -- 1498
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1498
		0, -- 1498
		0.5, -- 1498
		"Left", -- 1498
		1.8, -- 1498
		0.9, -- 1498
		0.08 -- 1498
	) -- 1498
	texts:put( -- 1499
		"xs", -- 1499
		chapFooter, -- 1499
		w - marginX, -- 1499
		backY + 17, -- 1499
		toColor(PALETTE.textDim), -- 1499
		1, -- 1499
		0.5, -- 1499
		"Right", -- 1499
		1.2, -- 1499
		0.75, -- 1499
		0.08 -- 1499
	) -- 1499
	if frame.click and backHover then -- 1501
		self:emitSound("back") -- 1502
		return back -- 1503
	end -- 1503
	local ____temp_4 -- 1506
	if frame.mode == "touch" then -- 1506
		____temp_4 = hitStation >= 0 and hitStation == prevSelected -- 1507
	else -- 1507
		____temp_4 = hitStation >= 0 -- 1508
	end -- 1508
	local stationConfirmed = ____temp_4 -- 1506
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1509
		self:emitSound("start") -- 1510
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1511
	end -- 1511
	return {type = "none"} -- 1517
end -- 1313
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1521
	if backLabel == nil then -- 1530
		backLabel = "返回标题" -- 1530
	end -- 1530
	local target = getActiveTarget() -- 1532
	local tabs = target.controlsGuideTabs -- 1533
	local hasMultipleTabs = #tabs > 1 -- 1534
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1535
		tabs, -- 1535
		function(____, t) return t.mode == self.controlsTab end -- 1535
	) < 0 then -- 1535
		self.controlsTab = __TS__ArrayFindIndex( -- 1536
			tabs, -- 1536
			function(____, t) return t.mode == frame.mode end -- 1536
		) >= 0 and frame.mode or tabs[1].mode -- 1536
	end -- 1536
	local marginX = math.max( -- 1538
		96, -- 1538
		56 + math.max(frame.safe.left, frame.safe.right) -- 1538
	) -- 1538
	local tabW = 92 -- 1539
	local tabH = 28 -- 1540
	local tabGap = 10 -- 1541
	local tabBoxes = {} -- 1542
	local hitTab = -1 -- 1543
	if hasMultipleTabs then -- 1544
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1545
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1546
		local k = 0 -- 1547
		do -- 1547
			k = 0 -- 1548
			while k < #tabs do -- 1548
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1549
				k = k + 1 -- 1548
			end -- 1548
		end -- 1548
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1551
		if frame.click and hitTab >= 0 then -- 1552
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1553
				self:emitSound("toggle") -- 1554
			end -- 1554
			self.controlsTab = tabs[hitTab + 1].mode -- 1556
			self.controlsTabManual = true -- 1557
		elseif frame.keys.left or frame.prevTab then -- 1558
			local cur = __TS__ArrayFindIndex( -- 1559
				tabs, -- 1559
				function(____, t) return t.mode == self.controlsTab end -- 1559
			) -- 1559
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1560
			self.controlsTabManual = true -- 1561
			self:emitSound("toggle") -- 1562
		elseif frame.keys.right or frame.nextTab then -- 1563
			local cur = __TS__ArrayFindIndex( -- 1564
				tabs, -- 1564
				function(____, t) return t.mode == self.controlsTab end -- 1564
			) -- 1564
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1565
			self.controlsTabManual = true -- 1566
			self:emitSound("toggle") -- 1567
		end -- 1567
	end -- 1567
	local backX = marginX -- 1571
	local backY = 40 + frame.safe.bottom * 0.45 -- 1572
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1573
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1574
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1575
		self:emitSound("back") -- 1576
		return {type = "backTitle"} -- 1577
	end -- 1577
	uiDraw:drawRect( -- 1579
		Rect(0, 0, w, h), -- 1579
		Color(10, 12, 19, 204) -- 1579
	) -- 1579
	local guide = target:controlsGuideRows(self.controlsTab) -- 1581
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1582
	texts:put( -- 1583
		"banner", -- 1583
		"执器要诀", -- 1583
		marginX, -- 1583
		topHeadY, -- 1583
		toColor(PALETTE.textBright), -- 1583
		0, -- 1583
		0.5, -- 1583
		"Left", -- 1583
		4.5, -- 1583
		0.96, -- 1583
		0.1 -- 1583
	) -- 1583
	texts:put( -- 1584
		"xs", -- 1584
		guide.subtitle, -- 1584
		marginX + 196, -- 1584
		topHeadY - 4, -- 1584
		toColor(PALETTE.textDim), -- 1584
		0, -- 1584
		0.5, -- 1584
		"Left", -- 1584
		1.8, -- 1584
		0.85, -- 1584
		0.08 -- 1584
	) -- 1584
	drawHairline( -- 1585
		uiInkDraw, -- 1585
		uiArt, -- 1585
		"ctrl_top_line", -- 1585
		w * 0.5, -- 1585
		topHeadY - 34, -- 1585
		w - marginX * 2, -- 1585
		PALETTE.silkDim, -- 1585
		0.6, -- 1585
		true, -- 1585
		2 -- 1585
	) -- 1585
	if hasMultipleTabs then -- 1587
		local ti = 0 -- 1588
		do -- 1588
			ti = 0 -- 1589
			while ti < #tabBoxes do -- 1589
				local tb = tabBoxes[ti + 1] -- 1590
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1591
				local hoverTab = hitTab == ti -- 1592
				uiInkDraw:drawRect( -- 1593
					tb, -- 1594
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1595
					0.9, -- 1596
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1597
				) -- 1597
				texts:put( -- 1599
					"xs", -- 1600
					tabs[ti + 1].label, -- 1601
					tb.x + tb.width * 0.5, -- 1602
					tb.y + tb.height * 0.5, -- 1603
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1604
					0.5, -- 1605
					0.5, -- 1606
					"Center", -- 1607
					0.8, -- 1608
					activeTab and 0.98 or 0.82, -- 1609
					0.08 -- 1610
				) -- 1610
				ti = ti + 1 -- 1589
			end -- 1589
		end -- 1589
	end -- 1589
	local extraH = math.max(0, h - 720) -- 1615
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1616
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1617
	drawFiligreeCorners( -- 1618
		uiInkDraw, -- 1618
		uiArt, -- 1618
		"ctrl_outer", -- 1618
		marginX, -- 1618
		areaY, -- 1618
		w - marginX * 2, -- 1618
		areaH, -- 1618
		PALETTE.silkDim, -- 1618
		0.52, -- 1618
		34, -- 1618
		false, -- 1618
		2 -- 1618
	) -- 1618
	local midX = w * 0.5 -- 1620
	uiArt:tryPlace( -- 1621
		"ink_vstream", -- 1621
		"ctrl_mid_stream", -- 1621
		midX, -- 1621
		areaY + areaH * 0.5, -- 1621
		32, -- 1621
		areaH - 18, -- 1621
		{ -- 1621
			color = toColor(PALETTE.silkDim), -- 1622
			opacity = 0.52, -- 1622
			layer = 1 -- 1622
		} -- 1622
	) -- 1622
	drawBlossomDot( -- 1624
		uiInkDraw, -- 1624
		uiArt, -- 1624
		"ctrl_mid_dot", -- 1624
		midX, -- 1624
		areaY + areaH * 0.5, -- 1624
		11, -- 1624
		PALETTE.silkLine, -- 1624
		0.62, -- 1624
		3 -- 1624
	) -- 1624
	local leftColX = marginX + 34 -- 1626
	local colW = midX - leftColX - 42 -- 1627
	local headY = areaY + areaH - 34 -- 1628
	local rowStep = 52 + extraH * 0.08 -- 1629
	drawBlossomDot( -- 1631
		uiInkDraw, -- 1631
		uiArt, -- 1631
		"ctrl_l_dot", -- 1631
		leftColX + 8, -- 1631
		headY, -- 1631
		12, -- 1631
		PALETTE.cyan, -- 1631
		0.88, -- 1631
		3 -- 1631
	) -- 1631
	texts:put( -- 1632
		"md", -- 1632
		"周戍 · 护送与交锋", -- 1632
		leftColX + 26, -- 1632
		headY, -- 1632
		toColor(PALETTE.cyanCore), -- 1632
		0, -- 1632
		0.5, -- 1632
		"Left", -- 1632
		2.4, -- 1632
		0.98, -- 1632
		0.08 -- 1632
	) -- 1632
	drawHairline( -- 1633
		uiInkDraw, -- 1633
		uiArt, -- 1633
		"ctrl_l_line", -- 1633
		leftColX + colW * 0.5, -- 1633
		headY - 24, -- 1633
		colW, -- 1633
		PALETTE.cyanDim, -- 1633
		0.58, -- 1633
		false, -- 1633
		2 -- 1633
	) -- 1633
	local i = 0 -- 1635
	local keycapW = 160 -- 1636
	do -- 1636
		i = 0 -- 1637
		while i < #guide.soldierRows do -- 1637
			local ry = headY - 66 - i * rowStep -- 1638
			drawSilkKeycap( -- 1639
				uiInkDraw, -- 1639
				texts, -- 1639
				leftColX + 2, -- 1639
				ry - 13, -- 1639
				keycapW, -- 1639
				26, -- 1639
				guide.soldierRows[i + 1][1], -- 1639
				PALETTE.cyan, -- 1639
				0.92, -- 1639
				false -- 1639
			) -- 1639
			texts:put( -- 1640
				"sm", -- 1640
				guide.soldierRows[i + 1][2], -- 1640
				leftColX + keycapW + 16, -- 1640
				ry, -- 1640
				toColor(PALETTE.textBright), -- 1640
				0, -- 1640
				0.5, -- 1640
				"Left", -- 1640
				0.8, -- 1640
				0.92, -- 1640
				0.08 -- 1640
			) -- 1640
			i = i + 1 -- 1637
		end -- 1637
	end -- 1637
	local rightColX = midX + 44 -- 1643
	drawBlossomDot( -- 1644
		uiInkDraw, -- 1644
		uiArt, -- 1644
		"ctrl_r_dot", -- 1644
		rightColX + 8, -- 1644
		headY, -- 1644
		12, -- 1644
		PALETTE.amber, -- 1644
		0.88, -- 1644
		3 -- 1644
	) -- 1644
	texts:put( -- 1645
		"md", -- 1645
		"小满 · 潜行与寻路", -- 1645
		rightColX + 26, -- 1645
		headY, -- 1645
		toColor(PALETTE.amberCore), -- 1645
		0, -- 1645
		0.5, -- 1645
		"Left", -- 1645
		2.4, -- 1645
		0.98, -- 1645
		0.08 -- 1645
	) -- 1645
	drawHairline( -- 1646
		uiInkDraw, -- 1646
		uiArt, -- 1646
		"ctrl_r_line", -- 1646
		rightColX + colW * 0.5, -- 1646
		headY - 24, -- 1646
		colW, -- 1646
		PALETTE.amberDim, -- 1646
		0.58, -- 1646
		false, -- 1646
		2 -- 1646
	) -- 1646
	do -- 1646
		i = 0 -- 1648
		while i < #guide.childRows do -- 1648
			local ry = headY - 66 - i * rowStep -- 1649
			drawSilkKeycap( -- 1650
				uiInkDraw, -- 1650
				texts, -- 1650
				rightColX + 2, -- 1650
				ry - 13, -- 1650
				keycapW, -- 1650
				26, -- 1650
				guide.childRows[i + 1][1], -- 1650
				PALETTE.amber, -- 1650
				0.92, -- 1650
				false -- 1650
			) -- 1650
			texts:put( -- 1651
				"sm", -- 1651
				guide.childRows[i + 1][2], -- 1651
				rightColX + keycapW + 16, -- 1651
				ry, -- 1651
				toColor(PALETTE.textBright), -- 1651
				0, -- 1651
				0.5, -- 1651
				"Left", -- 1651
				0.8, -- 1651
				0.92, -- 1651
				0.08 -- 1651
			) -- 1651
			i = i + 1 -- 1648
		end -- 1648
	end -- 1648
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1654
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1657
	local keyW = frame.mode == "touch" and 76 or 110 -- 1658
	drawSilkKeycap( -- 1659
		uiInkDraw, -- 1659
		texts, -- 1659
		backX, -- 1659
		backY + 5, -- 1659
		keyW, -- 1659
		24, -- 1659
		ctrlBackKey, -- 1659
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1659
		0.92, -- 1659
		backHover -- 1659
	) -- 1659
	texts:put( -- 1660
		"sm", -- 1660
		backLabel, -- 1660
		backX + keyW + 12, -- 1660
		backY + 17, -- 1660
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1660
		0, -- 1660
		0.5, -- 1660
		"Left", -- 1660
		1.8, -- 1660
		0.92, -- 1660
		0.08 -- 1660
	) -- 1660
	texts:put( -- 1661
		"xs", -- 1661
		ctrlRightHint, -- 1661
		w - marginX, -- 1661
		backY + 17, -- 1661
		toColor(PALETTE.textDim), -- 1661
		1, -- 1661
		0.5, -- 1661
		"Right", -- 1661
		1.2, -- 1661
		0.78, -- 1661
		0.08 -- 1661
	) -- 1661
	return {type = "none"} -- 1663
end -- 1521
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1667
	if frame.back then -- 1678
		self:emitSound("back") -- 1679
		return true -- 1680
	end -- 1680
	local target = getActiveTarget() -- 1683
	local rows = target:settingsRows() -- 1684
	local s = input.settings -- 1685
	if self.settingsSelected >= #rows then -- 1686
		self.settingsSelected = 0 -- 1687
	end -- 1687
	uiDraw:drawRect( -- 1690
		Rect(0, 0, w, h), -- 1690
		Color(10, 12, 19, 206) -- 1690
	) -- 1690
	local marginX = math.max( -- 1692
		96, -- 1692
		56 + math.max(frame.safe.left, frame.safe.right) -- 1692
	) -- 1692
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1693
	texts:put( -- 1694
		"banner", -- 1694
		target:settingsHeaderTitle(), -- 1694
		marginX, -- 1694
		topHeadY, -- 1694
		toColor(PALETTE.textBright), -- 1694
		0, -- 1694
		0.5, -- 1694
		"Left", -- 1694
		4, -- 1694
		0.96, -- 1694
		0.1 -- 1694
	) -- 1694
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1695
	texts:put( -- 1696
		"xs", -- 1696
		curSummary, -- 1696
		marginX + 224, -- 1696
		topHeadY - 4, -- 1696
		toColor(PALETTE.amberCore), -- 1696
		0, -- 1696
		0.5, -- 1696
		"Left", -- 1696
		1.4, -- 1696
		0.88, -- 1696
		0.08 -- 1696
	) -- 1696
	drawHairline( -- 1697
		uiInkDraw, -- 1697
		uiArt, -- 1697
		"set_top_line", -- 1697
		w * 0.5, -- 1697
		topHeadY - 30, -- 1697
		w - marginX * 2, -- 1697
		PALETTE.silkDim, -- 1697
		0.6, -- 1697
		true, -- 1697
		2 -- 1697
	) -- 1697
	local panelW = math.min(760, w - marginX * 2) -- 1699
	local panelX = (w - panelW) * 0.5 -- 1700
	local touchRows = frame.mode == "touch" -- 1701
	local rowH = touchRows and 38 or 34 -- 1702
	local rowStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 1703
	local firstY = topHeadY - 76 -- 1704
	local boxes = {} -- 1706
	local i = 0 -- 1707
	do -- 1707
		i = 0 -- 1708
		while i < #rows do -- 1708
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1709
			i = i + 1 -- 1708
		end -- 1708
	end -- 1708
	local decMinX = panelX + panelW - (touchRows and 216 or 196) -- 1711
	local incMinX = panelX + panelW - (touchRows and 104 or 92) -- 1712
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1713
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1714
	local prevSetSel = self.settingsSelected -- 1715
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1716
	if self.settingsSelected ~= prevSetSel then -- 1717
		self:emitSound("hover") -- 1718
	end -- 1718
	local function applyDelta(rowId, delta) -- 1721
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1722
		if res == "back" then -- 1723
			self:emitSound("back") -- 1724
			return true -- 1725
		end -- 1725
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1727
			self:onAudioSettingsChanged(input) -- 1728
		end -- 1728
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1730
			self:onAssistSettingsChanged(input) -- 1731
		end -- 1731
		if res == "display" then -- 1733
			if self.onToggleFullscreen ~= nil then -- 1734
				self:onToggleFullscreen() -- 1735
			elseif canToggleFullscreen() then -- 1736
				do -- 1736
					pcall(function() -- 1736
						App.fullScreen = not App.fullScreen -- 1738
					end) -- 1738
				end -- 1738
			end -- 1738
		end -- 1738
		if res ~= "none" then -- 1744
			self:emitSound("toggle") -- 1745
		end -- 1745
		return false -- 1747
	end -- 1721
	do -- 1721
		i = 0 -- 1750
		while i < #rows do -- 1750
			local row = rows[i + 1] -- 1751
			local box = boxes[i + 1] -- 1752
			local cy = box.y + box.height * 0.5 -- 1753
			local active = self.settingsSelected == i -- 1754
			if active then -- 1756
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1757
				drawSilkRibbon( -- 1758
					uiDraw, -- 1758
					uiArt, -- 1758
					"set_rib_" .. tostring(i), -- 1758
					panelX + panelW * 0.5, -- 1758
					cy, -- 1758
					panelW + 24, -- 1758
					rowH, -- 1758
					PALETTE.rougeSoft, -- 1758
					0.48 * breathe, -- 1758
					0 -- 1758
				) -- 1758
				drawHairline( -- 1759
					uiInkDraw, -- 1759
					uiArt, -- 1759
					"set_line_" .. tostring(i), -- 1759
					panelX + panelW * 0.5, -- 1759
					box.y + 3, -- 1759
					panelW - 24, -- 1759
					PALETTE.silkLine, -- 1759
					0.42 * breathe, -- 1759
					false, -- 1759
					2 -- 1759
				) -- 1759
				drawBlossomDot( -- 1760
					uiInkDraw, -- 1760
					uiArt, -- 1760
					"set_dot_" .. tostring(i), -- 1760
					panelX + 18, -- 1760
					cy, -- 1760
					14, -- 1760
					PALETTE.rouge, -- 1760
					0.96, -- 1760
					4 -- 1760
				) -- 1760
				fillRadialGlow( -- 1761
					uiGlow, -- 1761
					panelX + 18, -- 1761
					cy, -- 1761
					20, -- 1761
					14, -- 1761
					toColor(PALETTE.rouge, 24 * breathe), -- 1761
					Color(182, 58, 56, 0), -- 1761
					10 -- 1761
				) -- 1761
			else -- 1761
				drawBlossomDot( -- 1763
					uiInkDraw, -- 1763
					uiArt, -- 1763
					"set_dot_" .. tostring(i), -- 1763
					panelX + 18, -- 1763
					cy, -- 1763
					7, -- 1763
					PALETTE.silkDim, -- 1763
					0.42, -- 1763
					3 -- 1763
				) -- 1763
			end -- 1763
			texts:put( -- 1766
				"sm", -- 1767
				row.title, -- 1768
				panelX + 42, -- 1769
				cy, -- 1770
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1771
				0, -- 1772
				0.5, -- 1773
				"Left", -- 1774
				active and 2.4 or 1.6, -- 1775
				active and 1 or 0.88, -- 1776
				0.08 -- 1777
			) -- 1777
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1780
			if val ~= "" then -- 1781
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1782
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1783
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1784
				if frame.mode == "touch" then -- 1785
					local decRect = Rect(decMinX, box.y + 2, 50, box.height - 4) -- 1786
					local incRect = Rect(panelX + panelW - 54, box.y + 2, 50, box.height - 4) -- 1787
					uiInkDraw:drawRect( -- 1788
						decRect, -- 1788
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1788
						0.9, -- 1788
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 1788
					) -- 1788
					uiInkDraw:drawRect( -- 1789
						incRect, -- 1789
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1789
						0.9, -- 1789
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 1789
					) -- 1789
					texts:put( -- 1790
						"sm", -- 1790
						"-", -- 1790
						decRect.x + decRect.width * 0.5, -- 1790
						cy, -- 1790
						toColor(PALETTE.textBright), -- 1790
						0.5, -- 1790
						0.5, -- 1790
						"Center", -- 1790
						0.4, -- 1790
						0.95, -- 1790
						0.06 -- 1790
					) -- 1790
					texts:put( -- 1791
						"sm", -- 1791
						"+", -- 1791
						incRect.x + incRect.width * 0.5, -- 1791
						cy, -- 1791
						toColor(PALETTE.textBright), -- 1791
						0.5, -- 1791
						0.5, -- 1791
						"Center", -- 1791
						0.4, -- 1791
						0.95, -- 1791
						0.06 -- 1791
					) -- 1791
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 1792
					texts:put( -- 1793
						"sm", -- 1793
						val, -- 1793
						valCenterX, -- 1793
						cy, -- 1793
						toColor(valCol), -- 1793
						0.5, -- 1793
						0.5, -- 1793
						"Center", -- 1793
						0.8, -- 1793
						active and 1 or 0.88, -- 1793
						0.08 -- 1793
					) -- 1793
				else -- 1793
					if hoverDec then -- 1795
						uiInkDraw:drawRect( -- 1796
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1796
							toColor(PALETTE.rougeSoft, 90), -- 1796
							0.8, -- 1796
							toColor(PALETTE.amberCore, 165) -- 1796
						) -- 1796
					elseif hoverInc then -- 1797
						uiInkDraw:drawRect( -- 1798
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1798
							toColor(PALETTE.rougeSoft, 90), -- 1798
							0.8, -- 1798
							toColor(PALETTE.amberCore, 165) -- 1798
						) -- 1798
					end -- 1798
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1800
					texts:put( -- 1801
						"sm", -- 1801
						decorated, -- 1801
						panelX + panelW - 24, -- 1801
						cy, -- 1801
						toColor(valCol), -- 1801
						1, -- 1801
						0.5, -- 1801
						"Right", -- 1801
						1, -- 1801
						active and 1 or 0.86, -- 1801
						0.08 -- 1801
					) -- 1801
				end -- 1801
			end -- 1801
			i = i + 1 -- 1750
		end -- 1750
	end -- 1750
	local backY = 40 + frame.safe.bottom * 0.45 -- 1806
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1807
	texts:put( -- 1808
		"xs", -- 1808
		hint, -- 1808
		w * 0.5, -- 1808
		backY + 14, -- 1808
		toColor(PALETTE.textDim), -- 1808
		0.5, -- 1808
		0.5, -- 1808
		"Center", -- 1808
		1.2, -- 1808
		0.84, -- 1808
		0.08 -- 1808
	) -- 1808
	if frame.rightClick then -- 1810
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1811
			self.settingsSelected = hoverRow -- 1812
			applyDelta(rows[hoverRow + 1].id, -1) -- 1813
			self:resetInput() -- 1814
			return false -- 1815
		end -- 1815
		self:emitSound("back") -- 1817
		return true -- 1818
	end -- 1818
	if wheelOnValueRow then -- 1820
		self.settingsSelected = hoverRow -- 1821
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1822
		self:resetInput() -- 1823
		return false -- 1824
	end -- 1824
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1827
	if hit >= 0 then -- 1828
		self.settingsSelected = hit -- 1829
		local rowId = rows[hit + 1].id -- 1830
		local clickDelta = 2 -- 1831
		if rowId ~= "back" then -- 1832
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1833
				clickDelta = -1 -- 1834
			elseif frame.pointer.x >= incMinX then -- 1835
				clickDelta = 1 -- 1836
			end -- 1836
		end -- 1836
		if applyDelta(rowId, clickDelta) then -- 1839
			return true -- 1840
		end -- 1840
		self:resetInput() -- 1842
		return false -- 1843
	end -- 1843
	if frame.keys.left or frame.prevTab then -- 1845
		local id = rows[self.settingsSelected + 1].id -- 1846
		if id ~= "back" then -- 1847
			applyDelta(id, -1) -- 1848
			self:resetInput() -- 1849
		end -- 1849
		return false -- 1851
	end -- 1851
	if frame.keys.right or frame.nextTab then -- 1853
		local id = rows[self.settingsSelected + 1].id -- 1854
		if id ~= "back" then -- 1855
			applyDelta(id, 1) -- 1856
			self:resetInput() -- 1857
		end -- 1857
		return false -- 1859
	end -- 1859
	if frame.keys.confirm then -- 1861
		local id = rows[self.settingsSelected + 1].id -- 1862
		if applyDelta(id, 2) then -- 1863
			return true -- 1864
		end -- 1864
		self:resetInput() -- 1866
		return false -- 1867
	end -- 1867
	return false -- 1869
end -- 1667
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1877
	if assistHintsEnabled == nil then -- 1888
		assistHintsEnabled = true -- 1888
	end -- 1888
	if safeUi == nil then -- 1890
		safeUi = ZERO_SAFE_INSETS -- 1890
	end -- 1890
	if isMaleRoguelike == nil then -- 1891
		isMaleRoguelike = false -- 1891
	end -- 1891
	if showLedgerEntry == nil then -- 1892
		showLedgerEntry = false -- 1892
	end -- 1892
	if canSaveSlots == nil then -- 1894
		canSaveSlots = false -- 1894
	end -- 1894
	self.time = self.time + dt -- 1896
	local frame = self:readFrame(input, uiScale, safeUi) -- 1897
	if self.unsavedExit ~= nil then -- 1899
		return self:drawUnsavedExit( -- 1900
			self.unsavedExit, -- 1900
			frame, -- 1900
			uiDraw, -- 1900
			uiInkDraw, -- 1900
			uiArt, -- 1900
			texts, -- 1900
			w, -- 1900
			h -- 1900
		) -- 1900
	end -- 1900
	if self.pauseShowControls then -- 1903
		local ctrlAct = self:drawControls( -- 1904
			frame, -- 1904
			uiDraw, -- 1904
			uiInkDraw, -- 1904
			uiArt, -- 1904
			uiGlow, -- 1904
			texts, -- 1904
			w, -- 1904
			h, -- 1904
			"返回暂停" -- 1904
		) -- 1904
		if ctrlAct.type == "backTitle" then -- 1905
			self.pauseShowControls = false -- 1906
			self:resetInput() -- 1907
		end -- 1907
		return {type = "none"} -- 1909
	end -- 1909
	if self.pauseShowSettings then -- 1912
		if self:drawPauseSettings( -- 1913
			frame, -- 1913
			input, -- 1913
			uiDraw, -- 1913
			uiInkDraw, -- 1913
			uiArt, -- 1913
			uiGlow, -- 1913
			texts, -- 1913
			w, -- 1913
			h -- 1913
		) then -- 1913
			self.pauseShowSettings = false -- 1914
			self:resetInput() -- 1915
		end -- 1915
		return {type = "none"} -- 1917
	end -- 1917
	if self.pauseShowSaves then -- 1920
		local saveAct = self:drawSavesPanel( -- 1921
			frame, -- 1921
			uiDraw, -- 1921
			uiInkDraw, -- 1921
			uiArt, -- 1921
			uiGlow, -- 1921
			texts, -- 1921
			w, -- 1921
			h, -- 1921
			true, -- 1921
			canSaveSlots -- 1921
		) -- 1921
		if saveAct.type == "backPause" then -- 1922
			self.pauseShowSaves = false -- 1923
			self:resetInput() -- 1924
			return {type = "none"} -- 1925
		end -- 1925
		if saveAct.type == "loadSlot" then -- 1927
			self.pauseShowSaves = false -- 1928
			return saveAct -- 1929
		end -- 1929
		return saveAct -- 1931
	end -- 1931
	if frame.back or frame.rightClick then -- 1934
		self.pauseShowControls = false -- 1935
		self.pauseShowSettings = false -- 1936
		self.pauseShowSaves = false -- 1937
		self:emitSound("pauseClose") -- 1938
		return {type = "resume"} -- 1939
	end -- 1939
	local allowFs = canToggleFullscreen() -- 1942
	local allowQuit = canQuitApp() -- 1943
	local pauseItems = __TS__ArrayFilter( -- 1944
		PAUSE_ITEMS, -- 1944
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1944
	) -- 1944
	if self.pauseSelected >= #pauseItems then -- 1949
		self.pauseSelected = 0 -- 1950
	end -- 1950
	uiDraw:drawRect( -- 1953
		Rect(0, 0, w, h), -- 1953
		Color(8, 10, 16, 102) -- 1953
	) -- 1953
	fillHGradRect( -- 1954
		uiDraw, -- 1954
		0, -- 1954
		0, -- 1954
		w * 0.27 + frame.safe.left, -- 1954
		h, -- 1954
		Color(9, 11, 18, 232), -- 1954
		Color(10, 13, 21, 198) -- 1954
	) -- 1954
	fillHGradRect( -- 1955
		uiDraw, -- 1955
		w * 0.27 + frame.safe.left, -- 1955
		0, -- 1955
		w * 0.21, -- 1955
		h, -- 1955
		Color(10, 13, 21, 198), -- 1955
		Color(10, 13, 21, 0) -- 1955
	) -- 1955
	local menuX = 110 + frame.safe.left * 0.6 -- 1957
	local veryCompact = #pauseItems >= 10 -- 1958
	local compact = #pauseItems > 8 -- 1959
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1960
	uiArt:tryPlace( -- 1961
		"ink_vstream", -- 1961
		"pause_vstream", -- 1961
		menuX - 32, -- 1961
		h * 0.5, -- 1961
		34, -- 1961
		h * 0.78, -- 1961
		{ -- 1961
			color = toColor(PALETTE.silkDim), -- 1962
			opacity = 0.48, -- 1962
			layer = 1 -- 1962
		} -- 1962
	) -- 1962
	drawMistCurve( -- 1964
		uiArt, -- 1964
		"pause_mist", -- 1964
		menuX + 118, -- 1964
		headY - 8, -- 1964
		290, -- 1964
		72, -- 1964
		PALETTE.jadeMist, -- 1964
		0.2, -- 1964
		-1 -- 1964
	) -- 1964
	texts:put( -- 1966
		"banner", -- 1966
		"暂歇", -- 1966
		menuX + 16, -- 1966
		headY, -- 1966
		toColor(PALETTE.textBright), -- 1966
		0, -- 1966
		0.5, -- 1966
		"Left", -- 1966
		10, -- 1966
		0.98, -- 1966
		0.1 -- 1966
	) -- 1966
	texts:put( -- 1967
		"xs", -- 1967
		"月夜暂驻 · 卷页留痕", -- 1967
		menuX + 18, -- 1967
		headY - 36, -- 1967
		toColor(PALETTE.textDim), -- 1967
		0, -- 1967
		0.5, -- 1967
		"Left", -- 1967
		2, -- 1967
		0.8, -- 1967
		0.08 -- 1967
	) -- 1967
	drawHairline( -- 1968
		uiInkDraw, -- 1968
		uiArt, -- 1968
		"pause_div", -- 1968
		menuX + 124, -- 1968
		headY - 56, -- 1968
		240, -- 1968
		PALETTE.silkDim, -- 1968
		0.58, -- 1968
		true, -- 1968
		2 -- 1968
	) -- 1968
	local touchPause = frame.mode == "touch" -- 1970
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 1971
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 1972
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1973
	local boxes = {} -- 1974
	local i = 0 -- 1975
	do -- 1975
		i = 0 -- 1976
		while i < #pauseItems do -- 1976
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1977
			i = i + 1 -- 1976
		end -- 1976
	end -- 1976
	local prevPauseSel = self.pauseSelected -- 1979
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1980
	if self.pauseSelected ~= prevPauseSel then -- 1981
		self:emitSound("hover") -- 1982
	end -- 1982
	do -- 1982
		i = 0 -- 1985
		while i < #pauseItems do -- 1985
			local iy = boxes[i + 1].y -- 1986
			local active = self.pauseSelected == i -- 1987
			local cy = iy + rowH * 0.5 -- 1988
			local shiftX = active and 10 or 0 -- 1989
			local item = pauseItems[i + 1] -- 1990
			local label = item.zh -- 1991
			if item.id == "retry" and isMaleRoguelike then -- 1992
				label = "重开本轮护送" -- 1993
			elseif item.id == "assist" then -- 1994
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1995
			elseif item.id == "fullscreen" then -- 1996
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1997
			elseif item.id == "settings" then -- 1998
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1999
			end -- 1999
			if active then -- 2002
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2003
				drawSilkRibbon( -- 2004
					uiDraw, -- 2004
					uiArt, -- 2004
					"pause_rib_" .. tostring(i), -- 2004
					menuX + 116, -- 2004
					cy, -- 2004
					282, -- 2004
					rowH, -- 2004
					PALETTE.rougeSoft, -- 2004
					0.54 * breathe, -- 2004
					0 -- 2004
				) -- 2004
				drawHairline( -- 2005
					uiInkDraw, -- 2005
					uiArt, -- 2005
					"pause_line_" .. tostring(i), -- 2005
					menuX + 106, -- 2005
					iy + 3, -- 2005
					210, -- 2005
					PALETTE.silkLine, -- 2005
					0.42 * breathe, -- 2005
					false, -- 2005
					2 -- 2005
				) -- 2005
				drawBlossomDot( -- 2006
					uiInkDraw, -- 2006
					uiArt, -- 2006
					"pause_dot_" .. tostring(i), -- 2006
					menuX + 12, -- 2006
					cy, -- 2006
					15, -- 2006
					PALETTE.rouge, -- 2006
					0.96, -- 2006
					4 -- 2006
				) -- 2006
				fillRadialGlow( -- 2007
					uiGlow, -- 2007
					menuX + 12, -- 2007
					cy, -- 2007
					22, -- 2007
					16, -- 2007
					toColor(PALETTE.rouge, 26 * breathe), -- 2007
					Color(182, 58, 56, 0), -- 2007
					10 -- 2007
				) -- 2007
			else -- 2007
				drawBlossomDot( -- 2009
					uiInkDraw, -- 2009
					uiArt, -- 2009
					"pause_dot_" .. tostring(i), -- 2009
					menuX + 12, -- 2009
					cy, -- 2009
					8, -- 2009
					PALETTE.silkDim, -- 2009
					0.4, -- 2009
					3 -- 2009
				) -- 2009
			end -- 2009
			texts:put( -- 2012
				compact and "sm" or "md", -- 2013
				label, -- 2014
				menuX + 32 + shiftX, -- 2015
				cy, -- 2016
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2017
				0, -- 2018
				0.5, -- 2019
				"Left", -- 2020
				active and 3.4 or 2.2, -- 2021
				active and 1 or 0.88, -- 2022
				0.1 -- 2023
			) -- 2023
			i = i + 1 -- 1985
		end -- 1985
	end -- 1985
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 2027
	texts:put( -- 2028
		"xs", -- 2028
		pauseFooter, -- 2028
		menuX + 12, -- 2028
		38 + frame.safe.bottom * 0.4, -- 2028
		toColor(PALETTE.textDim), -- 2028
		0, -- 2028
		0.5, -- 2028
		"Left", -- 2028
		1.2, -- 2028
		0.86, -- 2028
		0.08 -- 2028
	) -- 2028
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2030
	if hit >= 0 or frame.keys.confirm then -- 2031
		local idx = hit >= 0 and hit or self.pauseSelected -- 2032
		local id = pauseItems[idx + 1].id -- 2033
		if id == "controls" then -- 2034
			self.pauseShowControls = true -- 2035
			self:emitSound("confirm") -- 2036
			self:resetInput() -- 2037
			return {type = "none"} -- 2038
		end -- 2038
		if id == "settings" then -- 2040
			self:openPauseSettings() -- 2041
			self:emitSound("confirm") -- 2042
			return {type = "none"} -- 2043
		end -- 2043
		if id == "saves" then -- 2045
			self:openSaves(true) -- 2046
			self:emitSound("confirm") -- 2047
			return {type = "none"} -- 2048
		end -- 2048
		if id == "ledger" then -- 2050
			if onOpenLedger ~= nil then -- 2051
				onOpenLedger() -- 2052
			end -- 2052
			self.pauseShowControls = false -- 2054
			self.pauseShowSettings = false -- 2055
			self:emitSound("confirm") -- 2056
			return {type = "resume"} -- 2057
		end -- 2057
		if id == "assist" then -- 2059
			if onToggleAssist ~= nil then -- 2060
				onToggleAssist() -- 2061
			end -- 2061
			self:emitSound("toggle") -- 2063
			self:resetInput() -- 2064
			return {type = "none"} -- 2065
		end -- 2065
		if id == "fullscreen" then -- 2067
			self:emitSound("toggle") -- 2068
			self:resetInput() -- 2069
			return {type = "toggleFullscreen"} -- 2070
		end -- 2070
		self.pauseShowControls = false -- 2072
		self.pauseShowSettings = false -- 2073
		if id == "resume" then -- 2074
			self:emitSound("pauseClose") -- 2074
			return {type = "resume"} -- 2074
		end -- 2074
		if id == "retry" then -- 2075
			self:emitSound("confirm") -- 2075
			return {type = "retry"} -- 2075
		end -- 2075
		if id == "chapters" then -- 2076
			self:emitSound("confirm") -- 2076
			return {type = "openChapters"} -- 2076
		end -- 2076
		if id == "quit" then -- 2077
			self:emitSound("back") -- 2077
			return {type = "quit"} -- 2077
		end -- 2077
		self:emitSound("back") -- 2078
		return {type = "toTitle"} -- 2079
	end -- 2079
	return {type = "none"} -- 2081
end -- 1877
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2088
	if frame.back or frame.rightClick then -- 2098
		self:emitSound("back") -- 2099
		return {type = "backTitle"} -- 2100
	end -- 2100
	uiDraw:drawRect( -- 2104
		Rect(0, 0, w, h), -- 2104
		Color(7, 9, 15, 214) -- 2104
	) -- 2104
	local cx = w * 0.5 -- 2105
	local reunion = self.epilogueEnding == "reunion" -- 2106
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2107
	drawMistCurve( -- 2108
		uiArt, -- 2108
		"ep_mist", -- 2108
		cx, -- 2108
		h * 0.62, -- 2108
		620, -- 2108
		120, -- 2108
		accentCol, -- 2108
		0.2, -- 2108
		0 -- 2108
	) -- 2108
	fillRadialGlow( -- 2109
		uiGlow, -- 2109
		cx, -- 2109
		h * 0.68, -- 2109
		220, -- 2109
		140, -- 2109
		toColor(accentCol, 28), -- 2109
		Color(10, 14, 22, 0), -- 2109
		18 -- 2109
	) -- 2109
	local titleY = h * 0.72 -- 2112
	texts:put( -- 2113
		"title", -- 2113
		"向西守望", -- 2113
		cx - 18, -- 2113
		titleY, -- 2113
		toColor(PALETTE.textBright), -- 2113
		0.5, -- 2113
		0.5, -- 2113
		"Center", -- 2113
		12, -- 2113
		0.98, -- 2113
		0.12 -- 2113
	) -- 2113
	drawLoneSeal( -- 2114
		uiInkDraw, -- 2114
		uiArt, -- 2114
		texts, -- 2114
		"ep_seal", -- 2114
		cx + 148, -- 2114
		titleY - 2, -- 2114
		24, -- 2114
		46, -- 2114
		"守", -- 2114
		"望", -- 2114
		PALETTE.sealRed, -- 2114
		PALETTE.sealText, -- 2114
		0.94, -- 2114
		4 -- 2114
	) -- 2114
	drawHairline( -- 2115
		uiInkDraw, -- 2115
		uiArt, -- 2115
		"ep_div", -- 2115
		cx, -- 2115
		titleY - 46, -- 2115
		360, -- 2115
		PALETTE.silkDim, -- 2115
		0.62, -- 2115
		true, -- 2115
		2 -- 2115
	) -- 2115
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2117
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2118
	texts:put( -- 2121
		"md", -- 2121
		endingTitle, -- 2121
		cx, -- 2121
		titleY - 76, -- 2121
		toColor(PALETTE.amberCore), -- 2121
		0.5, -- 2121
		0.5, -- 2121
		"Center", -- 2121
		3.2, -- 2121
		0.96, -- 2121
		0.08 -- 2121
	) -- 2121
	texts:put( -- 2122
		"sm", -- 2122
		verse, -- 2122
		cx, -- 2122
		titleY - 114, -- 2122
		toColor(PALETTE.textMid), -- 2122
		0.5, -- 2122
		0.5, -- 2122
		"Center", -- 2122
		1, -- 2122
		0.92, -- 2122
		0.08 -- 2122
	) -- 2122
	if self.epilogueBothCleared then -- 2124
		drawSilkVeil( -- 2125
			uiDraw, -- 2125
			uiArt, -- 2125
			"ep_well_veil", -- 2125
			cx, -- 2125
			titleY - 152, -- 2125
			560, -- 2125
			30, -- 2125
			PALETTE.inkWarm, -- 2125
			0.68, -- 2125
			0 -- 2125
		) -- 2125
		texts:put( -- 2126
			"xs", -- 2126
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2126
			cx, -- 2126
			titleY - 152, -- 2126
			toColor(PALETTE.cyanCore), -- 2126
			0.5, -- 2126
			0.5, -- 2126
			"Center", -- 2126
			1, -- 2126
			0.9, -- 2126
			0.08 -- 2126
		) -- 2126
	end -- 2126
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2129
	local btnW = 286 -- 2134
	local btnH = 44 -- 2135
	local gap = 14 -- 2136
	local baseY = math.max(150, h * 0.34) -- 2137
	local boxes = {} -- 2138
	local i = 0 -- 2139
	do -- 2139
		i = 0 -- 2140
		while i < #items do -- 2140
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2141
			i = i + 1 -- 2140
		end -- 2140
	end -- 2140
	local prevEpSel = self.epilogueSelected -- 2143
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2144
	if self.epilogueSelected ~= prevEpSel then -- 2145
		self:emitSound("hover") -- 2146
	end -- 2146
	do -- 2146
		i = 0 -- 2149
		while i < #items do -- 2149
			local box = boxes[i + 1] -- 2150
			local active = self.epilogueSelected == i -- 2151
			local cy = box.y + box.height * 0.5 -- 2152
			if active then -- 2153
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2154
				drawSilkRibbon( -- 2155
					uiDraw, -- 2155
					uiArt, -- 2155
					"ep_rib_" .. tostring(i), -- 2155
					cx, -- 2155
					cy, -- 2155
					btnW + 24, -- 2155
					btnH, -- 2155
					PALETTE.rougeSoft, -- 2155
					0.62 * breathe, -- 2155
					0 -- 2155
				) -- 2155
				drawHairline( -- 2156
					uiInkDraw, -- 2156
					uiArt, -- 2156
					"ep_line_" .. tostring(i), -- 2156
					cx, -- 2156
					box.y + 3, -- 2156
					btnW - 44, -- 2156
					PALETTE.silkLine, -- 2156
					0.48 * breathe, -- 2156
					false, -- 2156
					2 -- 2156
				) -- 2156
				drawBlossomDot( -- 2157
					uiInkDraw, -- 2157
					uiArt, -- 2157
					"ep_dot_" .. tostring(i), -- 2157
					box.x + 22, -- 2157
					cy, -- 2157
					13, -- 2157
					PALETTE.rouge, -- 2157
					0.96, -- 2157
					4 -- 2157
				) -- 2157
			else -- 2157
				drawSilkVeil( -- 2159
					uiDraw, -- 2159
					uiArt, -- 2159
					"ep_idle_" .. tostring(i), -- 2159
					cx, -- 2159
					cy, -- 2159
					btnW, -- 2159
					btnH - 2, -- 2159
					PALETTE.inkWash, -- 2159
					0.58, -- 2159
					0 -- 2159
				) -- 2159
				drawBlossomDot( -- 2160
					uiInkDraw, -- 2160
					uiArt, -- 2160
					"ep_dot_" .. tostring(i), -- 2160
					box.x + 22, -- 2160
					cy, -- 2160
					8, -- 2160
					PALETTE.silkDim, -- 2160
					0.42, -- 2160
					3 -- 2160
				) -- 2160
			end -- 2160
			texts:put( -- 2162
				"sm", -- 2163
				items[i + 1].zh, -- 2164
				cx + 6, -- 2165
				cy, -- 2166
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2167
				0.5, -- 2168
				0.5, -- 2169
				"Center", -- 2170
				active and 2.6 or 1.6, -- 2171
				active and 1 or 0.88, -- 2172
				0.08 -- 2173
			) -- 2173
			i = i + 1 -- 2149
		end -- 2149
	end -- 2149
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2177
	texts:put( -- 2178
		"xs", -- 2178
		footer, -- 2178
		cx, -- 2178
		38 + frame.safe.bottom * 0.4, -- 2178
		toColor(PALETTE.textDim), -- 2178
		0.5, -- 2178
		0.5, -- 2178
		"Center", -- 2178
		1.2, -- 2178
		0.84, -- 2178
		0.08 -- 2178
	) -- 2178
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2180
	if hit >= 0 or frame.keys.confirm then -- 2181
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2182
		local id = items[idx + 1].id -- 2183
		if id == "history" then -- 2184
			self:emitSound("confirm") -- 2184
			return {type = "openHistory"} -- 2184
		end -- 2184
		if id == "replay" then -- 2185
			self:emitSound("start") -- 2185
			return {type = "replayStory"} -- 2185
		end -- 2185
		self:emitSound("back") -- 2186
		return {type = "backTitle"} -- 2187
	end -- 2187
	return {type = "none"} -- 2189
end -- 2088
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2196
	if frame.back or frame.rightClick then -- 2206
		self:emitSound("back") -- 2207
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2208
	end -- 2208
	local total = #HISTORY_CARDS -- 2211
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 2212
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2213
		self:emitSound("toggle") -- 2214
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 2215
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2216
		self:emitSound("toggle") -- 2217
	end -- 2217
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2219
	uiDraw:drawRect( -- 2221
		Rect(0, 0, w, h), -- 2221
		Color(7, 9, 15, 206) -- 2221
	) -- 2221
	local cx = w * 0.5 -- 2222
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2223
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2224
	local px = cx - pageW * 0.5 -- 2225
	local py = (h - pageH) * 0.5 + 14 -- 2226
	local midY = py + pageH * 0.5 -- 2227
	uiArt:tryPlace( -- 2229
		"ink_frame_mask", -- 2229
		"hist_shadow", -- 2229
		cx, -- 2229
		midY - 6, -- 2229
		pageW + 52, -- 2229
		pageH + 46, -- 2229
		{ -- 2229
			color = toColor(PALETTE.voidDark), -- 2230
			opacity = 0.84, -- 2230
			layer = -1 -- 2230
		} -- 2230
	) -- 2230
	if not uiArt:tryPlace( -- 2232
		"ink_song_paper", -- 2232
		"hist_paper", -- 2232
		cx, -- 2232
		midY, -- 2232
		pageW, -- 2232
		pageH, -- 2232
		{opacity = 0.98, layer = 1} -- 2232
	) then -- 2232
		uiDraw:drawRect( -- 2233
			Rect(px, py, pageW, pageH), -- 2233
			toColor(PALETTE.xuanPaper, 248), -- 2233
			1, -- 2233
			toColor(PALETTE.silkDim, 180) -- 2233
		) -- 2233
	end -- 2233
	fillRadialGlow( -- 2235
		uiGlow, -- 2235
		cx, -- 2235
		midY + 40, -- 2235
		260, -- 2235
		140, -- 2235
		Color(236, 224, 202, 16), -- 2235
		Color(236, 224, 202, 0), -- 2235
		14 -- 2235
	) -- 2235
	local inX = px + 42 -- 2238
	local inY = py + 32 -- 2239
	local inW = pageW - 84 -- 2240
	local inH = pageH - 64 -- 2241
	local redSilk = toColor(PALETTE.rouge, 118) -- 2242
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2243
	uiInkDraw:drawRect( -- 2244
		Rect(inX, inY, inW, inH), -- 2244
		Color(0, 0, 0, 0), -- 2244
		0.95, -- 2244
		redSilk -- 2244
	) -- 2244
	uiInkDraw:drawRect( -- 2245
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2245
		Color(0, 0, 0, 0), -- 2245
		0.55, -- 2245
		redSilkFaint -- 2245
	) -- 2245
	local headY = inY + inH - 30 -- 2248
	texts:put( -- 2249
		"md", -- 2249
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2249
		inX + 20, -- 2249
		headY, -- 2249
		toColor(PALETTE.xuanInk), -- 2249
		0, -- 2249
		0.5, -- 2249
		"Left", -- 2249
		2, -- 2249
		0.96, -- 2249
		0 -- 2249
	) -- 2249
	texts:put( -- 2250
		"xs", -- 2250
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2250
		inX + inW - 20, -- 2250
		headY, -- 2250
		toColor(PALETTE.rouge), -- 2250
		1, -- 2250
		0.5, -- 2250
		"Right", -- 2250
		1.8, -- 2250
		0.88, -- 2250
		0 -- 2250
	) -- 2250
	uiInkDraw:drawSegment( -- 2251
		Vec2(inX + 14, headY - 22), -- 2251
		Vec2(inX + inW - 14, headY - 22), -- 2251
		0.85, -- 2251
		redSilk -- 2251
	) -- 2251
	texts:put( -- 2254
		"xs", -- 2254
		card.subtitle, -- 2254
		inX + 20, -- 2254
		headY - 42, -- 2254
		toColor(PALETTE.xuanInkSub), -- 2254
		0, -- 2254
		0.5, -- 2254
		"Left", -- 2254
		1.4, -- 2254
		0.86, -- 2254
		0 -- 2254
	) -- 2254
	local function wrapZh(src, maxUnits) -- 2257
		local out = {} -- 2258
		local buf = "" -- 2259
		local units = 0 -- 2260
		local ci = 0 -- 2261
		while ci < #src do -- 2262
			local b = __TS__StringCharCodeAt(src, ci) -- 2263
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2264
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2265
			local u = b < 128 and 0.56 or 1.02 -- 2266
			if units + u > maxUnits and buf ~= "" then -- 2267
				out[#out + 1] = buf -- 2268
				buf = ch -- 2269
				units = u -- 2270
			else -- 2270
				buf = buf .. ch -- 2272
				units = units + u -- 2273
			end -- 2273
			ci = ci + step -- 2275
		end -- 2275
		if buf ~= "" then -- 2277
			out[#out + 1] = buf -- 2278
		end -- 2278
		return out -- 2280
	end -- 2257
	local charsPerLine = math.max( -- 2283
		24, -- 2283
		math.floor((inW - 44) / 20) -- 2283
	) -- 2283
	local cursorY = headY - 76 -- 2284
	local pi = 0 -- 2285
	do -- 2285
		pi = 0 -- 2286
		while pi < #card.paragraphs do -- 2286
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2287
			local li = 0 -- 2288
			do -- 2288
				li = 0 -- 2289
				while li < #lines do -- 2289
					texts:put( -- 2290
						"sm", -- 2290
						lines[li + 1], -- 2290
						inX + 22, -- 2290
						cursorY, -- 2290
						toColor(PALETTE.xuanInk), -- 2290
						0, -- 2290
						0.5, -- 2290
						"Left", -- 2290
						0.6, -- 2290
						0.94, -- 2290
						0 -- 2290
					) -- 2290
					cursorY = cursorY - 30 -- 2291
					li = li + 1 -- 2289
				end -- 2289
			end -- 2289
			cursorY = cursorY - 12 -- 2293
			pi = pi + 1 -- 2286
		end -- 2286
	end -- 2286
	local footY = inY + 26 -- 2297
	uiInkDraw:drawSegment( -- 2298
		Vec2(inX + 14, footY + 20), -- 2298
		Vec2(inX + inW - 14, footY + 20), -- 2298
		0.6, -- 2298
		redSilkFaint -- 2298
	) -- 2298
	texts:put( -- 2299
		"xs", -- 2299
		card.footnote, -- 2299
		inX + 20, -- 2299
		footY, -- 2299
		toColor(PALETTE.xuanInkSub), -- 2299
		0, -- 2299
		0.5, -- 2299
		"Left", -- 2299
		0.4, -- 2299
		0.84, -- 2299
		0 -- 2299
	) -- 2299
	local touchNav = frame.mode == "touch" -- 2302
	local navH = touchNav and 44 or 34 -- 2303
	local navW = touchNav and 152 or 132 -- 2304
	local navY = math.max(24, py - (navH + 12)) -- 2305
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 2306
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 2307
	local backBox = Rect(cx - 94, navY, 188, navH) -- 2308
	local function drawNavBtn(box, tag, label) -- 2310
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2311
		drawSilkVeil( -- 2312
			uiDraw, -- 2312
			uiArt, -- 2312
			"hist_btn_" .. tag, -- 2312
			box.x + box.width * 0.5, -- 2312
			box.y + box.height * 0.5, -- 2312
			box.width, -- 2312
			box.height, -- 2312
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2312
			hover and 0.86 or 0.72, -- 2312
			2 -- 2312
		) -- 2312
		texts:put( -- 2313
			"xs", -- 2313
			label, -- 2313
			box.x + box.width * 0.5, -- 2313
			box.y + box.height * 0.5, -- 2313
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2313
			0.5, -- 2313
			0.5, -- 2313
			"Center", -- 2313
			1.4, -- 2313
			0.94, -- 2313
			0.08 -- 2313
		) -- 2313
		return hover and frame.click -- 2314
	end -- 2310
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2317
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2318
		self:emitSound("toggle") -- 2319
	end -- 2319
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2321
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2322
		self:emitSound("toggle") -- 2323
	end -- 2323
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2325
		self:emitSound("back") -- 2326
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2327
	end -- 2327
	if frame.keys.confirm then -- 2330
		if self.historyCardIndex + 1 < total then -- 2331
			self.historyCardIndex = self.historyCardIndex + 1 -- 2332
			self:emitSound("toggle") -- 2333
		else -- 2333
			self:emitSound("back") -- 2335
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2336
		end -- 2336
	end -- 2336
	return {type = "none"} -- 2339
end -- 2196
return ____exports -- 2196
