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
local ____target = require("Script.watch.target") -- 29
local getActiveTarget = ____target.getActiveTarget -- 29
local ____dialogues = require("Script.watch.dialogues") -- 30
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS -- 30
local ____theme = require("Script.watch.fe.theme") -- 34
local PALETTE = ____theme.PALETTE -- 35
local drawBlossomDot = ____theme.drawBlossomDot -- 36
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 37
local drawHairline = ____theme.drawHairline -- 38
local drawLoneSeal = ____theme.drawLoneSeal -- 39
local drawMistCurve = ____theme.drawMistCurve -- 40
local drawSilkKeycap = ____theme.drawSilkKeycap -- 41
local drawSilkRibbon = ____theme.drawSilkRibbon -- 42
local drawSilkVeil = ____theme.drawSilkVeil -- 43
local fillHGradRect = ____theme.fillHGradRect -- 44
local fillRadialGlow = ____theme.fillRadialGlow -- 45
local fillVGradRect = ____theme.fillVGradRect -- 46
local themeOf = ____theme.themeOf -- 47
local toColor = ____theme.toColor -- 48
local visualTextWidth = ____theme.visualTextWidth -- 49
local TITLE_ITEMS = { -- 86
	{id = "start", zh = "开始游戏"}, -- 87
	{id = "chapters", zh = "选择章节"}, -- 88
	{id = "controls", zh = "操作说明"}, -- 89
	{id = "saves", zh = "读取存档"}, -- 90
	{id = "settings", zh = "游戏设置"}, -- 91
	{id = "quit", zh = "退出游戏"} -- 92
} -- 92
local CHAPTERS = (function() -- 107
	local out = {} -- 108
	local i = 0 -- 109
	do -- 109
		i = 0 -- 110
		while i < #ROOMS do -- 110
			do -- 110
				local room = ROOMS[i + 1] -- 111
				if room.key == "museum" or room.key == "street" or room.key == "checkpoint" then -- 111
					goto __continue4 -- 113
				end -- 113
				if room.key == "tower" then -- 113
					out[#out + 1] = { -- 116
						room = room, -- 117
						roomIndex = i, -- 118
						route = "child", -- 119
						titleOverride = "终章 · 北塔留灯", -- 120
						shortNameOverride = "北塔·留灯", -- 121
						lineTagOverride = "小满", -- 122
						whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。" -- 123
					} -- 123
					out[#out + 1] = { -- 125
						room = room, -- 126
						roomIndex = i, -- 127
						route = "soldier", -- 128
						titleOverride = "终章 · 北塔团圆", -- 129
						shortNameOverride = "北塔·团圆", -- 130
						lineTagOverride = "周戍", -- 131
						whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。" -- 132
					} -- 132
					goto __continue4 -- 134
				end -- 134
				out[#out + 1] = {room = room, roomIndex = i} -- 136
			end -- 136
			::__continue4:: -- 136
			i = i + 1 -- 110
		end -- 110
	end -- 110
	return out -- 138
end)() -- 107
local PAUSE_ITEMS = { -- 142
	{id = "resume", zh = "继续游戏"}, -- 143
	{id = "retry", zh = "重试检查点"}, -- 144
	{id = "controls", zh = "操作说明"}, -- 145
	{id = "assist", zh = "按键辅助：开"}, -- 146
	{id = "fullscreen", zh = "显示：窗口"}, -- 147
	{id = "chapters", zh = "选择章节"}, -- 148
	{id = "title", zh = "返回标题"}, -- 149
	{id = "quit", zh = "退出游戏"}, -- 150
	{id = "settings", zh = "操控设置"}, -- 151
	{id = "ledger", zh = "行军札记"}, -- 152
	{id = "saves", zh = "存取档案"} -- 153
} -- 153
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 156
local EPIGRAPH_RIGHT = { -- 157
	"城", -- 157
	"破", -- 157
	"那", -- 157
	"天", -- 157
	"", -- 157
	"他", -- 157
	"留", -- 157
	"下", -- 157
	"断", -- 157
	"后" -- 157
} -- 157
local EPIGRAPH_LEFT = { -- 158
	"她", -- 158
	"独", -- 158
	"自", -- 158
	"走", -- 158
	"向", -- 158
	"北", -- 158
	"塔" -- 158
} -- 158
local function hitIndex(boxes, pointer, inside) -- 185
	if not inside then -- 185
		return -1 -- 187
	end -- 187
	return __TS__ArrayFindIndex( -- 189
		boxes, -- 189
		function(____, box) return box:containsPoint(pointer) end -- 189
	) -- 189
end -- 185
____exports.MenuRenderer = __TS__Class() -- 192
local MenuRenderer = ____exports.MenuRenderer -- 192
MenuRenderer.name = "MenuRenderer" -- 192
function MenuRenderer.prototype.____constructor(self) -- 192
	self.selected = 0 -- 193
	self.chapterSelected = 0 -- 194
	self.pauseSelected = 0 -- 195
	self.settingsSelected = 0 -- 196
	self.saveSelected = 0 -- 197
	self.saveActionSelected = 0 -- 198
	self.epilogueSelected = 0 -- 199
	self.epilogueEnding = "lamp" -- 200
	self.epilogueBothCleared = false -- 201
	self.historyCardIndex = 0 -- 202
	self.historyFromEpilogue = false -- 203
	self.hasSession = false -- 205
	self.sessionLabel = "" -- 207
	self.saveSlots = {} -- 209
	self.controlsTab = "kbm" -- 215
	self.chaptersFromPause = false -- 231
	self.pauseShowControls = false -- 232
	self.pauseShowSettings = false -- 233
	self.pauseShowSaves = false -- 234
	self.unsavedExitSel = 1 -- 236
	self.titleConfirmNewGame = false -- 237
	self.titleConfirmSel = 1 -- 238
	self.saveConfirmKind = "" -- 239
	self.saveConfirmSlot = 1 -- 240
	self.saveConfirmSel = 1 -- 241
	self.controlsTabManual = false -- 242
	self.queuedKeys = {} -- 243
	self.queuedBack = false -- 244
	self.queuedSkip = false -- 245
	self.splashTime = 0 -- 246
	self.splashGuardT = 0 -- 247
	self.time = 0 -- 248
end -- 192
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 211
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 212
end -- 211
function MenuRenderer.prototype.emitSound(self, kind) -- 225
	if self.onUiSound ~= nil then -- 225
		self:onUiSound(kind) -- 227
	end -- 227
end -- 225
function MenuRenderer.prototype.resetSplash(self) -- 250
	self.splashTime = 0 -- 251
	self.splashGuardT = 0 -- 252
	self.queuedSkip = false -- 253
	self:resetInput() -- 254
end -- 250
function MenuRenderer.prototype.focusQuit(self, screen) -- 258
	if screen == "title" then -- 258
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 260
			TITLE_ITEMS, -- 262
			function(____, it) return it.id ~= "quit" end -- 262
		) -- 262
		local items = self.hasSession and ({ -- 263
			{id = "continue", zh = "继续游戏"}, -- 264
			table.unpack(baseItems) -- 264
		}) or baseItems -- 264
		local qIdx = __TS__ArrayFindIndex( -- 266
			items, -- 266
			function(____, it) return it.id == "quit" end -- 266
		) -- 266
		if qIdx >= 0 then -- 266
			self.selected = qIdx -- 268
		end -- 268
		self.titleConfirmNewGame = false -- 270
	elseif screen == "play" then -- 270
		self.unsavedExit = nil -- 272
		self.pauseShowControls = false -- 273
		self.pauseShowSettings = false -- 274
		self.pauseShowSaves = false -- 275
		self.saveConfirmKind = "" -- 276
		local allowFs = canToggleFullscreen() -- 277
		local allowQuit = canQuitApp() -- 278
		local pauseItems = __TS__ArrayFilter( -- 279
			PAUSE_ITEMS, -- 279
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 279
		) -- 279
		local qIdx = __TS__ArrayFindIndex( -- 284
			pauseItems, -- 284
			function(____, item) return item.id == "quit" end -- 284
		) -- 284
		if qIdx >= 0 then -- 284
			self.pauseSelected = qIdx -- 286
		end -- 286
	end -- 286
	self:resetInput() -- 289
end -- 258
function MenuRenderer.prototype.isShowingPauseControls(self) -- 292
	return self.pauseShowControls -- 293
end -- 292
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 296
	return self.pauseShowSettings -- 297
end -- 296
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 300
	return self.pauseShowSaves -- 301
end -- 300
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 304
	return self.titleConfirmNewGame -- 305
end -- 304
function MenuRenderer.prototype.refreshSaveSlots(self) -- 308
	self.saveSlots = listSaveSlots() -- 309
	local auto = self.saveSlots[1] -- 310
	self.hasSession = auto.exists -- 311
	self:setSessionRoomKey(auto.roomKey) -- 312
end -- 308
function MenuRenderer.prototype.openSaves(self, fromPause) -- 315
	if fromPause == nil then -- 315
		fromPause = false -- 315
	end -- 315
	self:refreshSaveSlots() -- 316
	self.saveSelected = fromPause and 1 or 0 -- 317
	self.saveActionSelected = 0 -- 318
	self.saveConfirmKind = "" -- 319
	self.saveConfirmSel = 1 -- 320
	self.pauseShowControls = false -- 321
	self.pauseShowSettings = false -- 322
	self.pauseShowSaves = fromPause -- 323
	self:resetInput() -- 324
end -- 315
function MenuRenderer.prototype.openSettings(self) -- 327
	self.settingsSelected = 0 -- 328
	self.titleConfirmNewGame = false -- 329
	self:resetInput() -- 330
end -- 327
function MenuRenderer.prototype.openPauseSettings(self) -- 333
	self.pauseShowControls = false -- 334
	self.pauseShowSaves = false -- 335
	self.pauseShowSettings = true -- 336
	self.settingsSelected = 0 -- 337
	self:resetInput() -- 338
end -- 333
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 341
	return self.chaptersFromPause -- 342
end -- 341
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 345
	if route == nil then -- 345
		route = "" -- 345
	end -- 345
	self.unsavedExit = nil -- 346
	self.chaptersFromPause = roomIndex ~= nil -- 347
	self.chapterSelected = math.max( -- 348
		0, -- 348
		__TS__ArrayFindIndex( -- 348
			CHAPTERS, -- 348
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or route == "" or chapter.route == route) end -- 348
		) -- 348
	) -- 348
	self.pauseShowControls = false -- 350
	self.pauseShowSettings = false -- 351
	self.pauseShowSaves = false -- 352
	self.titleConfirmNewGame = false -- 353
	self:resetInput() -- 354
end -- 345
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 357
	self.unsavedExit = action -- 358
	self.unsavedExitSel = 1 -- 359
	self:resetInput() -- 360
end -- 357
function MenuRenderer.prototype.openPause(self) -- 363
	self.unsavedExit = nil -- 364
	self.pauseSelected = 0 -- 365
	self.pauseShowControls = false -- 366
	self.pauseShowSettings = false -- 367
	self.pauseShowSaves = false -- 368
	self.saveConfirmKind = "" -- 369
	self:resetInput() -- 370
end -- 363
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 373
	if ending == nil then -- 373
		ending = "lamp" -- 373
	end -- 373
	if bothCleared == nil then -- 373
		bothCleared = false -- 373
	end -- 373
	self.epilogueEnding = ending -- 374
	self.epilogueBothCleared = bothCleared -- 375
	self.epilogueSelected = 0 -- 376
	self:resetInput() -- 377
end -- 373
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 380
	if fromEpilogue == nil then -- 380
		fromEpilogue = true -- 380
	end -- 380
	self.historyFromEpilogue = fromEpilogue -- 381
	self.historyCardIndex = 0 -- 382
	self:resetInput() -- 383
end -- 380
function MenuRenderer.prototype.triggerBack(self) -- 387
	self.queuedBack = true -- 388
end -- 387
function MenuRenderer.prototype.resetInput(self) -- 392
	self.queuedKeys = {} -- 393
	self.queuedBack = false -- 394
	self.queuedSkip = false -- 395
	self.controlsTabManual = false -- 396
end -- 392
function MenuRenderer.prototype.onKeyEvent(self, key) -- 400
	self.queuedSkip = true -- 401
	if key == "Up" or key == "W" then -- 401
		self.queuedKeys.up = true -- 403
	elseif key == "Down" or key == "S" then -- 403
		self.queuedKeys.down = true -- 405
	elseif key == "Left" or key == "A" then -- 405
		self.queuedKeys.left = true -- 407
	elseif key == "Right" or key == "D" then -- 407
		self.queuedKeys.right = true -- 409
	elseif key == "Return" or key == "Space" then -- 409
		self.queuedKeys.confirm = true -- 411
	elseif key == "Escape" then -- 411
		self.queuedBack = true -- 413
	end -- 413
end -- 400
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 417
	local queued = self.queuedKeys -- 418
	local guarded = self.splashGuardT > 0 -- 419
	local useUiPtr = input.uiInside or input.uiPressed -- 422
	local rawX = useUiPtr and input.uiX or input.mx -- 423
	local rawY = useUiPtr and input.uiY or input.my -- 424
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 425
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 426
	local ____useUiPtr_0 -- 427
	if useUiPtr then -- 427
		____useUiPtr_0 = input.uiInside -- 427
	else -- 427
		____useUiPtr_0 = input.inside -- 427
	end -- 427
	local inside = ____useUiPtr_0 -- 427
	local ____useUiPtr_1 -- 428
	if useUiPtr then -- 428
		____useUiPtr_1 = input.uiInside and input.uiPressed -- 428
	else -- 428
		____useUiPtr_1 = input.inside and input.fire.pressed -- 428
	end -- 428
	local click = ____useUiPtr_1 -- 428
	local touchMode = input:isTouchMode() -- 429
	local frame = { -- 431
		keys = { -- 432
			up = queued.up == true or input.navUp, -- 433
			down = queued.down == true or input.navDown, -- 434
			left = queued.left == true or input.navLeft, -- 435
			right = queued.right == true or input.navRight, -- 436
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 437
		}, -- 437
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 439
		prevTab = input.navPrevTab, -- 440
		nextTab = input.navNextTab, -- 441
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 442
		pointer = Vec2(rawX / scale, rawY / scale), -- 443
		inside = inside, -- 444
		click = not guarded and click, -- 445
		rightClick = not guarded and input.uiRightPressed, -- 446
		wheelY = input.uiWheelY, -- 447
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 448
		mode = input.inputMode, -- 449
		layout = input.gamepadLayout, -- 450
		safe = safe -- 451
	} -- 451
	self.queuedKeys = {} -- 453
	self.queuedBack = false -- 454
	self.queuedSkip = false -- 455
	return frame -- 456
end -- 417
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 459
	if allowWheel == nil then -- 459
		allowWheel = true -- 459
	end -- 459
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 460
	if frame.click and hit >= 0 then -- 460
		return hit -- 462
	end -- 462
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 462
		return (selected + #boxes - 1) % #boxes -- 465
	end -- 465
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 465
		return (selected + 1) % #boxes -- 468
	end -- 468
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 470
end -- 459
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 473
	if safeUi == nil then -- 473
		safeUi = ZERO_SAFE_INSETS -- 489
	end -- 489
	self.time = self.time + dt -- 491
	if self.splashGuardT > 0 then -- 491
		self.splashGuardT = math.max( -- 493
			0, -- 493
			self.splashGuardT - math.min( -- 493
				0.05, -- 493
				math.max(0, dt) -- 493
			) -- 493
		) -- 493
	end -- 493
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 495
	if screen ~= "splash" or splashDissolving then -- 495
		local artW = math.max(w, h * 16 / 9) -- 497
		local artH = artW * 9 / 16 -- 498
		if not backdropArt:tryPlace( -- 498
			"title_backdrop", -- 499
			"menu_landscape", -- 499
			w * 0.5, -- 499
			(h - artH) * 0.5, -- 499
			artW, -- 499
			artH -- 499
		) then -- 499
			stage:drawMenuBackdrop( -- 500
				bgDraw, -- 500
				bgGlow, -- 500
				w, -- 500
				h, -- 500
				self.time -- 500
			) -- 500
		end -- 500
	end -- 500
	local frame = self:readFrame(input, uiScale, safeUi) -- 504
	w = w / uiScale -- 505
	h = h / uiScale -- 506
	if screen == "splash" then -- 506
		return self:drawSplash( -- 509
			dt, -- 509
			frame, -- 509
			uiDraw, -- 509
			uiArt, -- 509
			texts, -- 509
			w, -- 509
			h -- 509
		) -- 509
	end -- 509
	if screen == "title" then -- 509
		return self:drawTitle( -- 512
			frame, -- 512
			uiDraw, -- 512
			uiInkDraw, -- 512
			uiArt, -- 512
			uiGlow, -- 512
			texts, -- 512
			w, -- 512
			h -- 512
		) -- 512
	end -- 512
	if screen == "chapters" then -- 512
		if self.unsavedExit ~= nil then -- 512
			return self:drawUnsavedExit( -- 516
				self.unsavedExit, -- 516
				frame, -- 516
				uiDraw, -- 516
				uiInkDraw, -- 516
				uiArt, -- 516
				texts, -- 516
				w, -- 516
				h -- 516
			) -- 516
		end -- 516
		return self:drawChapters( -- 518
			frame, -- 518
			uiDraw, -- 518
			uiInkDraw, -- 518
			uiArt, -- 518
			uiGlow, -- 518
			texts, -- 518
			w, -- 518
			h -- 518
		) -- 518
	end -- 518
	if screen == "saves" then -- 518
		return self:drawSavesPanel( -- 521
			frame, -- 521
			uiDraw, -- 521
			uiInkDraw, -- 521
			uiArt, -- 521
			uiGlow, -- 521
			texts, -- 521
			w, -- 521
			h, -- 521
			false, -- 521
			false -- 521
		) -- 521
	end -- 521
	if screen == "settings" then -- 521
		if self:drawPauseSettings( -- 521
			frame, -- 524
			input, -- 524
			uiDraw, -- 524
			uiInkDraw, -- 524
			uiArt, -- 524
			uiGlow, -- 524
			texts, -- 524
			w, -- 524
			h -- 524
		) then -- 524
			return {type = "backTitle"} -- 525
		end -- 525
		return {type = "none"} -- 527
	end -- 527
	if screen == "epilogue" then -- 527
		return self:drawEpilogue( -- 530
			frame, -- 530
			uiDraw, -- 530
			uiInkDraw, -- 530
			uiArt, -- 530
			uiGlow, -- 530
			texts, -- 530
			w, -- 530
			h -- 530
		) -- 530
	end -- 530
	if screen == "history" then -- 530
		return self:drawHistory( -- 533
			frame, -- 533
			uiDraw, -- 533
			uiInkDraw, -- 533
			uiArt, -- 533
			uiGlow, -- 533
			texts, -- 533
			w, -- 533
			h -- 533
		) -- 533
	end -- 533
	return self:drawControls( -- 535
		frame, -- 535
		uiDraw, -- 535
		uiInkDraw, -- 535
		uiArt, -- 535
		uiGlow, -- 535
		texts, -- 535
		w, -- 535
		h -- 535
	) -- 535
end -- 473
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 544
	local safeDt = math.min( -- 553
		0.1, -- 553
		math.max(0, dt) -- 553
	) -- 553
	self.splashTime = self.splashTime + safeDt -- 554
	local t = self.splashTime -- 555
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 557
	if wantSkip or t >= 4.65 then -- 557
		self.splashTime = 0 -- 559
		if wantSkip then -- 559
			self.splashGuardT = 0.18 -- 561
		end -- 561
		return {type = "splashDone"} -- 563
	end -- 563
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 566
	local bgR = t < 2.2 and 13 or 11 -- 567
	local bgG = t < 2.2 and 16 or 13 -- 568
	local bgB = t < 2.2 and 24 or 19 -- 569
	uiDraw:drawRect( -- 570
		Rect(0, 0, w, h), -- 570
		Color( -- 570
			bgR, -- 570
			bgG, -- 570
			bgB, -- 570
			math.floor(255 * fadeOutCurtain + 0.5) -- 570
		) -- 570
	) -- 570
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 572
		if localT <= 0 or localT >= endT then -- 572
			return 0 -- 573
		end -- 573
		if localT < fadeIn then -- 573
			local u = localT / fadeIn -- 575
			return u * u * (3 - 2 * u) -- 576
		end -- 576
		if localT <= holdEnd then -- 576
			return 1 -- 578
		end -- 578
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 579
		return 1 - u * u * (3 - 2 * u) -- 580
	end -- 572
	if t < 2.2 then -- 572
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 584
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 585
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 586
		if not uiArt:tryPlace( -- 586
			"brand_team_logo", -- 587
			"splash_team_logo", -- 587
			w * 0.5, -- 587
			h * 0.54, -- 587
			logoH * 2, -- 587
			logoH, -- 587
			{opacity = alpha, layer = 2} -- 587
		) then -- 587
			texts:put( -- 588
				"banner", -- 588
				"OUTSIDER", -- 588
				w * 0.5, -- 588
				h * 0.52, -- 588
				toColor(PALETTE.textBright), -- 588
				0.5, -- 588
				0.5, -- 588
				"Center", -- 588
				6, -- 588
				alpha, -- 588
				0 -- 588
			) -- 588
		end -- 588
		texts:put( -- 590
			"xs", -- 590
			"Powered by Dora SSR", -- 590
			w * 0.5, -- 590
			58 + frame.safe.bottom * 0.4, -- 590
			toColor(PALETTE.textDim), -- 590
			0.5, -- 590
			0.5, -- 590
			"Center", -- 590
			1.8, -- 590
			alpha * 0.62, -- 590
			0 -- 590
		) -- 590
	elseif t < 4.25 then -- 590
		local localT = t - 2.2 -- 592
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 593
		local sway = math.sin(localT * 1.1) * 8 -- 594
		drawMistCurve( -- 595
			uiArt, -- 595
			"splash_game_mist", -- 595
			w * 0.5 + sway, -- 595
			h * 0.46, -- 595
			560, -- 595
			110, -- 595
			PALETTE.jadeMist, -- 595
			0.16 * alpha, -- 595
			1 -- 595
		) -- 595
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 596
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 597
		if not uiArt:tryPlace( -- 597
			"brand_game_logo_h", -- 598
			"splash_game_logo", -- 598
			w * 0.5, -- 598
			h * 0.52, -- 598
			logoH * 2.4, -- 598
			logoH, -- 598
			{opacity = alpha, layer = 2} -- 598
		) then -- 598
			texts:put( -- 599
				"title", -- 599
				"向西守望", -- 599
				w * 0.5, -- 599
				h * 0.52, -- 599
				toColor(PALETTE.textBright), -- 599
				0.5, -- 599
				0.5, -- 599
				"Center", -- 599
				8, -- 599
				alpha, -- 599
				0 -- 599
			) -- 599
		end -- 599
	end -- 599
	if t >= 0.35 and t < 4.15 then -- 599
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 604
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 605
		texts:put( -- 606
			"xs", -- 606
			skipText, -- 606
			w - 48 - frame.safe.right * 0.6, -- 606
			36 + frame.safe.bottom * 0.4, -- 606
			toColor(PALETTE.textDim), -- 606
			1, -- 606
			0.5, -- 606
			"Right", -- 606
			1.4, -- 606
			hintA, -- 606
			0 -- 606
		) -- 606
	end -- 606
	return {type = "none"} -- 609
end -- 544
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 612
	fillHGradRect( -- 622
		uiDraw, -- 622
		0, -- 622
		0, -- 622
		w * 0.22 + frame.safe.left * 0.5, -- 622
		h, -- 622
		Color(9, 11, 18, 192), -- 622
		Color(9, 11, 18, 116) -- 622
	) -- 622
	fillHGradRect( -- 623
		uiDraw, -- 623
		w * 0.22 + frame.safe.left * 0.5, -- 623
		0, -- 623
		w * 0.28, -- 623
		h, -- 623
		Color(9, 11, 18, 116), -- 623
		Color(9, 11, 18, 0) -- 623
	) -- 623
	fillVGradRect( -- 624
		uiDraw, -- 624
		0, -- 624
		0, -- 624
		w, -- 624
		78, -- 624
		Color(8, 10, 16, 138), -- 624
		Color(8, 10, 16, 0) -- 624
	) -- 624
	local extraH = math.max(0, h - 720) -- 626
	local titleX = 148 + frame.safe.left * 0.6 -- 627
	local topY = h - 104 - frame.safe.top * 0.4 -- 628
	local charStep = 66 -- 629
	local sway = math.sin(self.time * 0.7) * 5 -- 630
	drawMistCurve( -- 631
		uiArt, -- 631
		"title_mist_wisp", -- 631
		titleX + 86 + sway, -- 631
		topY - 122, -- 631
		340, -- 631
		82, -- 631
		PALETTE.jadeMist, -- 631
		0.2, -- 631
		-1 -- 631
	) -- 631
	uiArt:tryPlace( -- 632
		"ink_petal_mist", -- 632
		"title_petals", -- 632
		titleX + 12, -- 632
		topY - 102, -- 632
		230, -- 632
		210, -- 632
		{ -- 632
			color = toColor(PALETTE.inkMist), -- 633
			opacity = 0.4, -- 633
			layer = -1 -- 633
		} -- 633
	) -- 633
	local placedBrandTitle = uiArt:tryPlace( -- 637
		"brand_game_logo_v", -- 637
		"title_brand_v", -- 637
		titleX + 22, -- 637
		topY - 106, -- 637
		240, -- 637
		304, -- 637
		{opacity = 0.98, layer = 3} -- 637
	) -- 637
	if not placedBrandTitle then -- 637
		uiArt:tryPlace( -- 641
			"ink_vstream", -- 641
			"title_vstream", -- 641
			titleX - 48, -- 641
			topY - 100, -- 641
			34, -- 641
			290, -- 641
			{ -- 641
				color = toColor(PALETTE.silkDim), -- 642
				opacity = 0.48, -- 642
				layer = 1 -- 642
			} -- 642
		) -- 642
		local c = 0 -- 644
		do -- 644
			c = 0 -- 645
			while c < #VERTICAL_TITLE do -- 645
				texts:put( -- 646
					"title", -- 647
					VERTICAL_TITLE[c + 1], -- 648
					titleX, -- 649
					topY - c * charStep, -- 650
					toColor(PALETTE.textBright), -- 651
					0.5, -- 652
					0.5, -- 653
					"Center", -- 654
					0, -- 655
					0.98, -- 656
					0.1, -- 657
					Color(8, 10, 16, 210) -- 658
				) -- 658
				c = c + 1 -- 645
			end -- 645
		end -- 645
		drawLoneSeal( -- 661
			uiInkDraw, -- 662
			uiArt, -- 663
			texts, -- 664
			"title_lone_seal", -- 665
			titleX + 46, -- 666
			topY - 3 * charStep + 8, -- 667
			26, -- 668
			52, -- 669
			"守", -- 670
			"望", -- 671
			PALETTE.sealRed, -- 672
			PALETTE.sealText, -- 673
			0.94, -- 674
			4 -- 675
		) -- 675
	end -- 675
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 680
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 681
	local poemStep = 22 -- 682
	local p = 0 -- 683
	do -- 683
		p = 0 -- 684
		while p < #EPIGRAPH_RIGHT do -- 684
			local ch = EPIGRAPH_RIGHT[p + 1] -- 685
			if ch ~= "" then -- 685
				texts:put( -- 687
					"xs", -- 687
					ch, -- 687
					colRightX, -- 687
					topY - 22 - p * poemStep, -- 687
					toColor(PALETTE.textMid), -- 687
					0.5, -- 687
					0.5, -- 687
					"Center", -- 687
					0, -- 687
					0.86, -- 687
					0.08 -- 687
				) -- 687
			end -- 687
			p = p + 1 -- 684
		end -- 684
	end -- 684
	do -- 684
		p = 0 -- 690
		while p < #EPIGRAPH_LEFT do -- 690
			texts:put( -- 691
				"xs", -- 691
				EPIGRAPH_LEFT[p + 1], -- 691
				colLeftX, -- 691
				topY - 68 - p * poemStep, -- 691
				toColor(PALETTE.amberCore), -- 691
				0.5, -- 691
				0.5, -- 691
				"Center", -- 691
				0, -- 691
				0.9, -- 691
				0.08 -- 691
			) -- 691
			p = p + 1 -- 690
		end -- 690
	end -- 690
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 695
		TITLE_ITEMS, -- 697
		function(____, it) return it.id ~= "quit" end -- 697
	) -- 697
	local items = self.hasSession and ({ -- 698
		{id = "continue", zh = "继续游戏"}, -- 699
		table.unpack(baseItems) -- 699
	}) or baseItems -- 699
	if self.selected >= #items then -- 699
		self.selected = 0 -- 702
	end -- 702
	local denseTitle = #items >= 6 -- 704
	local veryDenseTitle = #items >= 7 -- 705
	local menuX = 112 + frame.safe.left * 0.6 -- 706
	local btnW = 280 -- 707
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 708
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 709
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 710
	local boxes = {} -- 711
	local i = 0 -- 712
	do -- 712
		i = 0 -- 713
		while i < #items do -- 713
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 714
			i = i + 1 -- 713
		end -- 713
	end -- 713
	if not self.titleConfirmNewGame then -- 713
		local prevTitleSel = self.selected -- 718
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 719
		if self.selected ~= prevTitleSel then -- 719
			self:emitSound("hover") -- 721
		end -- 721
	end -- 721
	do -- 721
		i = 0 -- 725
		while i < #items do -- 725
			local by = boxes[i + 1].y -- 726
			local active = not self.titleConfirmNewGame and self.selected == i -- 727
			local cy = by + btnH * 0.5 -- 728
			local shiftX = active and 10 or 0 -- 729
			if active then -- 729
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 732
				drawSilkRibbon( -- 733
					uiDraw, -- 733
					uiArt, -- 733
					"title_rib_red_" .. tostring(i), -- 733
					menuX + 124, -- 733
					cy, -- 733
					290, -- 733
					btnH, -- 733
					PALETTE.rougeSoft, -- 733
					0.52 * breathe, -- 733
					0 -- 733
				) -- 733
				drawHairline( -- 734
					uiInkDraw, -- 734
					uiArt, -- 734
					"title_rib_line_" .. tostring(i), -- 734
					menuX + 114, -- 734
					by + 4, -- 734
					230, -- 734
					PALETTE.silkLine, -- 734
					0.42 * breathe, -- 734
					false, -- 734
					2 -- 734
				) -- 734
				drawBlossomDot( -- 735
					uiInkDraw, -- 735
					uiArt, -- 735
					"title_dot_" .. tostring(i), -- 735
					menuX + 14, -- 735
					cy, -- 735
					15, -- 735
					PALETTE.rouge, -- 735
					0.96, -- 735
					4 -- 735
				) -- 735
				fillRadialGlow( -- 736
					uiGlow, -- 736
					menuX + 14, -- 736
					cy, -- 736
					22, -- 736
					16, -- 736
					toColor(PALETTE.rouge, 28 * breathe), -- 736
					Color(182, 58, 56, 0), -- 736
					10 -- 736
				) -- 736
			else -- 736
				drawBlossomDot( -- 738
					uiInkDraw, -- 738
					uiArt, -- 738
					"title_dot_" .. tostring(i), -- 738
					menuX + 14, -- 738
					cy, -- 738
					8, -- 738
					PALETTE.silkDim, -- 738
					0.4, -- 738
					3 -- 738
				) -- 738
			end -- 738
			texts:put( -- 741
				veryDenseTitle and "sm" or "md", -- 742
				items[i + 1].zh, -- 743
				menuX + 34 + shiftX, -- 744
				cy, -- 745
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 746
				0, -- 747
				0.5, -- 748
				"Left", -- 749
				active and 4 or 2.6, -- 750
				active and 1 or 0.88, -- 751
				0.1 -- 752
			) -- 752
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 752
				texts:put( -- 755
					"xs", -- 756
					"· " .. self.sessionLabel, -- 757
					menuX + 168 + shiftX, -- 758
					cy, -- 759
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 760
					0, -- 761
					0.5, -- 762
					"Left", -- 763
					1.2, -- 764
					active and 0.92 or 0.72, -- 765
					0.08 -- 766
				) -- 766
			end -- 766
			i = i + 1 -- 725
		end -- 725
	end -- 725
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 771
	texts:put( -- 772
		"xs", -- 772
		titleHint, -- 772
		menuX + 12, -- 772
		34 + frame.safe.bottom * 0.45, -- 772
		toColor(PALETTE.textDim), -- 772
		0, -- 772
		0.5, -- 772
		"Left", -- 772
		1.4, -- 772
		0.88, -- 772
		0.08 -- 772
	) -- 772
	local badgeRight = w - frame.safe.right * 0.5 -- 775
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 776
	fillHGradRect( -- 777
		uiDraw, -- 777
		badgeRight - 270, -- 777
		0, -- 777
		270 + frame.safe.right * 0.5, -- 777
		86, -- 777
		Color(8, 10, 16, 0), -- 777
		Color(8, 10, 16, 204) -- 777
	) -- 777
	uiArt:tryPlace( -- 778
		"brand_team_badge", -- 778
		"title_team_badge", -- 778
		badgeRight - 118, -- 778
		badgeY, -- 778
		168, -- 778
		54, -- 778
		{opacity = 0.95, layer = 3} -- 778
	) -- 778
	if self.titleConfirmNewGame then -- 778
		local dlgRes = self:drawConfirmDialog( -- 783
			frame, -- 784
			uiDraw, -- 785
			uiInkDraw, -- 786
			uiArt, -- 787
			texts, -- 788
			w, -- 789
			h, -- 790
			"开启新旅程", -- 791
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 792
			"确认开始", -- 793
			"取消返回", -- 794
			self.titleConfirmSel, -- 795
			function(sel) -- 796
				self.titleConfirmSel = sel -- 797
			end -- 796
		) -- 796
		if dlgRes == "confirm" then -- 796
			self.titleConfirmNewGame = false -- 801
			self:emitSound("start") -- 802
			self:resetInput() -- 803
			return {type = "start"} -- 804
		end -- 804
		if dlgRes == "cancel" then -- 804
			self.titleConfirmNewGame = false -- 807
			self:emitSound("back") -- 808
			self:resetInput() -- 809
		end -- 809
		return {type = "none"} -- 811
	end -- 811
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 814
	if hit >= 0 or frame.keys.confirm then -- 814
		local idx = hit >= 0 and hit or self.selected -- 816
		local id = items[idx + 1].id -- 817
		if id == "continue" then -- 817
			self:emitSound("start") -- 818
			return {type = "continue"} -- 818
		end -- 818
		if id == "start" then -- 818
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 818
				self.titleConfirmNewGame = true -- 821
				self.titleConfirmSel = 1 -- 822
				self:emitSound("confirm") -- 823
				self:resetInput() -- 824
				return {type = "none"} -- 825
			end -- 825
			self:emitSound("start") -- 827
			return {type = "start"} -- 828
		end -- 828
		if id == "chapters" then -- 828
			self:emitSound("confirm") -- 830
			return {type = "openChapters"} -- 830
		end -- 830
		if id == "saves" then -- 830
			self:openSaves(false) -- 832
			self:emitSound("confirm") -- 833
			return {type = "openSaves"} -- 834
		end -- 834
		if id == "settings" then -- 834
			self:openSettings() -- 837
			self:emitSound("confirm") -- 838
			return {type = "openSettings"} -- 839
		end -- 839
		if id == "quit" then -- 839
			self:emitSound("back") -- 841
			return {type = "quit"} -- 841
		end -- 841
		self:emitSound("confirm") -- 842
		return {type = "openControls"} -- 843
	end -- 843
	return {type = "none"} -- 845
end -- 612
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 849
	if frame.back or frame.rightClick then -- 849
		return "cancel" -- 865
	end -- 865
	local dlgW = math.min(540, w - 120) -- 867
	local dlgH = 224 -- 868
	local dlgX = (w - dlgW) * 0.5 -- 869
	local dlgY = (h - dlgH) * 0.5 -- 870
	local btnW = 166 -- 871
	local btnH = 40 -- 872
	local btnGap = 28 -- 873
	local btnY = dlgY + 28 -- 874
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 875
	local btn1X = w * 0.5 + btnGap * 0.5 -- 876
	local boxes = { -- 877
		Rect(btn0X, btnY, btnW, btnH), -- 877
		Rect(btn1X, btnY, btnW, btnH) -- 877
	} -- 877
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 879
	local cur = selected -- 880
	if frame.click and hit >= 0 then -- 880
		cur = hit -- 882
	elseif frame.keys.left or frame.keys.up then -- 882
		cur = 0 -- 884
	elseif frame.keys.right or frame.keys.down then -- 884
		cur = 1 -- 886
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 886
		cur = hit -- 888
	end -- 888
	if cur ~= selected then -- 888
		setSelected(cur) -- 891
		self:emitSound("hover") -- 892
	end -- 892
	uiDraw:drawRect( -- 895
		Rect(0, 0, w, h), -- 895
		Color(6, 8, 14, 186) -- 895
	) -- 895
	uiDraw:drawRect( -- 896
		Rect(dlgX, dlgY, dlgW, dlgH), -- 896
		Color(14, 17, 26, 244) -- 896
	) -- 896
	drawFiligreeCorners( -- 897
		uiInkDraw, -- 897
		uiArt, -- 897
		"confirm_dlg_frame", -- 897
		dlgX, -- 897
		dlgY, -- 897
		dlgW, -- 897
		dlgH, -- 897
		PALETTE.silkLine, -- 897
		0.85, -- 897
		28, -- 897
		true, -- 897
		5 -- 897
	) -- 897
	texts:put( -- 898
		"lg", -- 898
		heading, -- 898
		w * 0.5, -- 898
		dlgY + dlgH - 44, -- 898
		toColor(PALETTE.textBright), -- 898
		0.5, -- 898
		0.5, -- 898
		"Center", -- 898
		3, -- 898
		0.98, -- 898
		0.1 -- 898
	) -- 898
	drawHairline( -- 899
		uiInkDraw, -- 899
		uiArt, -- 899
		"confirm_dlg_div", -- 899
		w * 0.5, -- 899
		dlgY + dlgH - 72, -- 899
		dlgW - 84, -- 899
		PALETTE.silkDim, -- 899
		0.56, -- 899
		true, -- 899
		4 -- 899
	) -- 899
	texts:put( -- 900
		"sm", -- 900
		message, -- 900
		w * 0.5, -- 900
		dlgY + dlgH - 110, -- 900
		toColor(PALETTE.textMid), -- 900
		0.5, -- 900
		0.5, -- 900
		"Center", -- 900
		0.8, -- 900
		0.94, -- 900
		0.08 -- 900
	) -- 900
	local labels = {confirmLabel, cancelLabel} -- 902
	local bi = 0 -- 903
	do -- 903
		bi = 0 -- 904
		while bi < 2 do -- 904
			local bx = boxes[bi + 1] -- 905
			local isSel = cur == bi -- 906
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 907
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 910
			uiInkDraw:drawRect( -- 913
				bx, -- 913
				fillCol, -- 913
				1.1, -- 913
				toColor(borderCol, isSel and 235 or 145) -- 913
			) -- 913
			texts:put( -- 914
				"sm", -- 915
				labels[bi + 1], -- 916
				bx.x + bx.width * 0.5, -- 917
				bx.y + bx.height * 0.5, -- 918
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 919
				0.5, -- 920
				0.5, -- 921
				"Center", -- 922
				2, -- 923
				isSel and 1 or 0.84, -- 924
				0.08 -- 925
			) -- 925
			bi = bi + 1 -- 904
		end -- 904
	end -- 904
	if frame.click and hit >= 0 or frame.keys.confirm then -- 904
		return cur == 0 and "confirm" or "cancel" -- 930
	end -- 930
	return "none" -- 932
end -- 849
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 935
	local label = "仍要返回标题" -- 939
	if action.type == "quit" then -- 939
		label = "仍要退出" -- 940
	end -- 940
	if action.type == "jump" then -- 940
		label = "仍要进入章节" -- 941
	end -- 941
	local decision = self:drawConfirmDialog( -- 942
		frame, -- 943
		uiDraw, -- 943
		uiInkDraw, -- 943
		uiArt, -- 943
		texts, -- 943
		w, -- 943
		h, -- 943
		"自动存档失败", -- 944
		"现在离开会丢失上次存档后的进度。", -- 944
		label, -- 944
		"留在游戏", -- 944
		self.unsavedExitSel, -- 945
		function(sel) -- 945
			self.unsavedExitSel = sel -- 945
		end -- 945
	) -- 945
	if decision ~= "none" then -- 945
		self.unsavedExit = nil -- 948
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 949
		self:resetInput() -- 950
	end -- 950
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 952
end -- 935
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 956
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 968
	if #self.saveSlots == 0 then -- 968
		self:refreshSaveSlots() -- 970
	end -- 970
	local slots = self.saveSlots -- 972
	if self.saveSelected >= #slots then -- 972
		self.saveSelected = 0 -- 974
	end -- 974
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 974
		self:emitSound("back") -- 978
		return backAction -- 979
	end -- 979
	uiDraw:drawRect( -- 982
		Rect(0, 0, w, h), -- 982
		Color(10, 12, 19, 208) -- 982
	) -- 982
	local marginX = math.max( -- 984
		96, -- 984
		56 + math.max(frame.safe.left, frame.safe.right) -- 984
	) -- 984
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 985
	texts:put( -- 986
		"lg", -- 986
		fromPause and "存取档案" or "读取存档", -- 986
		marginX, -- 986
		topHeadY, -- 986
		toColor(PALETTE.textBright), -- 986
		0, -- 986
		0.5, -- 986
		"Left", -- 986
		4, -- 986
		0.98, -- 986
		0.1 -- 986
	) -- 986
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "可读取自动存档与三处手动槽位" -- 987
	texts:put( -- 990
		"xs", -- 990
		subDesc, -- 990
		marginX + 168, -- 990
		topHeadY - 2, -- 990
		toColor(PALETTE.amberCore), -- 990
		0, -- 990
		0.5, -- 990
		"Left", -- 990
		1.2, -- 990
		0.86, -- 990
		0.08 -- 990
	) -- 990
	drawHairline( -- 991
		uiInkDraw, -- 991
		uiArt, -- 991
		"saves_top_line", -- 991
		w * 0.5, -- 991
		topHeadY - 30, -- 991
		w - marginX * 2, -- 991
		PALETTE.silkDim, -- 991
		0.6, -- 991
		true, -- 991
		2 -- 991
	) -- 991
	local panelW = math.min(880, w - marginX * 2) -- 993
	local panelX = (w - panelW) * 0.5 -- 994
	local cardH = 92 -- 995
	local cardGap = 16 -- 996
	local firstTop = topHeadY - 58 -- 997
	local cardBoxes = {} -- 998
	local i = 0 -- 999
	do -- 999
		i = 0 -- 1000
		while i < #slots do -- 1000
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1001
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1002
			i = i + 1 -- 1000
		end -- 1000
	end -- 1000
	local function actionsForSlot(slot) -- 1005
		local acts = {} -- 1006
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1006
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1008
		end -- 1008
		if slot.exists then -- 1008
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1011
		end -- 1011
		if slot.status ~= "missing" then -- 1011
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1014
		end -- 1014
		return acts -- 1016
	end -- 1005
	if self.saveConfirmKind == "" then -- 1005
		local prevSel = self.saveSelected -- 1020
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1021
		if self.saveSelected ~= prevSel then -- 1021
			self.saveActionSelected = 0 -- 1023
			self:emitSound("hover") -- 1024
		end -- 1024
	end -- 1024
	local function slotTitleOf(id) -- 1028
		if id == "auto" then -- 1028
			return "自动存档" -- 1029
		end -- 1029
		if id == 1 then -- 1029
			return "档案一" -- 1030
		end -- 1030
		if id == 2 then -- 1030
			return "档案二" -- 1031
		end -- 1031
		return "档案三" -- 1032
	end -- 1028
	local activeActionBoxes = {} -- 1035
	local activeActions = {} -- 1036
	do -- 1036
		i = 0 -- 1038
		while i < #slots do -- 1038
			local slot = slots[i + 1] -- 1039
			local box = cardBoxes[i + 1] -- 1040
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1041
			local acts = actionsForSlot(slot) -- 1042
			if self.saveSelected == i then -- 1042
				activeActions = acts -- 1044
				if self.saveActionSelected >= #acts then -- 1044
					self.saveActionSelected = 0 -- 1046
				end -- 1046
			end -- 1046
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1050
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1051
			uiInkDraw:drawRect( -- 1052
				box, -- 1052
				cardBg, -- 1052
				active and 1.3 or 0.8, -- 1052
				toColor(cardBorder, active and 225 or 120) -- 1052
			) -- 1052
			if active then -- 1052
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1054
				drawSilkRibbon( -- 1055
					uiDraw, -- 1055
					uiArt, -- 1055
					"save_rib_" .. tostring(i), -- 1055
					panelX + panelW * 0.5, -- 1055
					box.y + box.height * 0.5, -- 1055
					panelW + 10, -- 1055
					box.height - 6, -- 1055
					PALETTE.rougeSoft, -- 1055
					0.24 * breathe, -- 1055
					0 -- 1055
				) -- 1055
				drawBlossomDot( -- 1056
					uiInkDraw, -- 1056
					uiArt, -- 1056
					"save_dot_" .. tostring(i), -- 1056
					box.x + 22, -- 1056
					box.y + box.height - 28, -- 1056
					13, -- 1056
					PALETTE.rouge, -- 1056
					0.96, -- 1056
					4 -- 1056
				) -- 1056
				fillRadialGlow( -- 1057
					uiGlow, -- 1057
					box.x + 22, -- 1057
					box.y + box.height - 28, -- 1057
					18, -- 1057
					14, -- 1057
					toColor(PALETTE.rouge, 24 * breathe), -- 1057
					Color(182, 58, 56, 0), -- 1057
					10 -- 1057
				) -- 1057
			else -- 1057
				drawBlossomDot( -- 1059
					uiInkDraw, -- 1059
					uiArt, -- 1059
					"save_dot_" .. tostring(i), -- 1059
					box.x + 22, -- 1059
					box.y + box.height - 28, -- 1059
					7, -- 1059
					PALETTE.silkDim, -- 1059
					0.48, -- 1059
					3 -- 1059
				) -- 1059
			end -- 1059
			local titleX = box.x + 44 -- 1062
			local titleY = box.y + box.height - 28 -- 1063
			texts:put( -- 1064
				"md", -- 1064
				slotTitleOf(slot.id), -- 1064
				titleX, -- 1064
				titleY, -- 1064
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1064
				0, -- 1064
				0.5, -- 1064
				"Left", -- 1064
				2.2, -- 1064
				active and 1 or 0.88, -- 1064
				0.08 -- 1064
			) -- 1064
			if slot.exists then -- 1064
				local rt = themeOf(slot.roomKey) -- 1067
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1068
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1069
				texts:put( -- 1070
					"sm", -- 1070
					chapTag, -- 1070
					titleX + 118, -- 1070
					titleY, -- 1070
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1070
					0, -- 1070
					0.5, -- 1070
					"Left", -- 1070
					1.4, -- 1070
					0.94, -- 1070
					0.08 -- 1070
				) -- 1070
				local parts = {} -- 1072
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1073
				local dur = formatPlayDuration(slot.playSeconds) -- 1074
				if dur ~= "" then -- 1074
					parts[#parts + 1] = "时长 " .. dur -- 1076
				end -- 1076
				local savedStr = formatSavedAt(slot.savedAt) -- 1078
				if savedStr ~= "" then -- 1078
					parts[#parts + 1] = "保存于 " .. savedStr -- 1080
				end -- 1080
				if slot.recovered then -- 1080
					parts[#parts + 1] = "备份恢复" -- 1083
				end -- 1083
				texts:put( -- 1085
					"xs", -- 1085
					table.concat(parts, "   ·   "), -- 1085
					titleX, -- 1085
					box.y + 26, -- 1085
					toColor(PALETTE.textDim), -- 1085
					0, -- 1085
					0.5, -- 1085
					"Left", -- 1085
					0.8, -- 1085
					0.88, -- 1085
					0.08 -- 1085
				) -- 1085
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1085
				texts:put( -- 1087
					"sm", -- 1087
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1087
					titleX + 118, -- 1087
					titleY, -- 1087
					toColor(PALETTE.rouge), -- 1087
					0, -- 1087
					0.5, -- 1087
					"Left", -- 1087
					1.4, -- 1087
					0.94, -- 1087
					0.08 -- 1087
				) -- 1087
				texts:put( -- 1088
					"xs", -- 1088
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1088
					titleX, -- 1088
					box.y + 26, -- 1088
					toColor(PALETTE.textDim), -- 1088
					0, -- 1088
					0.5, -- 1088
					"Left", -- 1088
					0.8, -- 1088
					0.82, -- 1088
					0.08 -- 1088
				) -- 1088
			else -- 1088
				texts:put( -- 1090
					"sm", -- 1090
					"空档", -- 1090
					titleX + 118, -- 1090
					titleY, -- 1090
					toColor(PALETTE.textDim), -- 1090
					0, -- 1090
					0.5, -- 1090
					"Left", -- 1090
					1.4, -- 1090
					0.72, -- 1090
					0.08 -- 1090
				) -- 1090
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and "按回车或点击右侧「存入此档」保存当前进度" or "游玩中可在暂歇菜单手动保存") -- 1091
				texts:put( -- 1094
					"xs", -- 1094
					emptyTip, -- 1094
					titleX, -- 1094
					box.y + 26, -- 1094
					toColor(PALETTE.textDim), -- 1094
					0, -- 1094
					0.5, -- 1094
					"Left", -- 1094
					0.8, -- 1094
					0.7, -- 1094
					0.08 -- 1094
				) -- 1094
			end -- 1094
			local btnW = 88 -- 1098
			local btnH = 30 -- 1099
			local btnGap = 8 -- 1100
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1101
			local actStartX = box.x + box.width - 18 - totalActW -- 1102
			local actY = box.y + (box.height - btnH) * 0.5 -- 1103
			local rowBtnBoxes = {} -- 1104
			local ai = 0 -- 1105
			do -- 1105
				ai = 0 -- 1106
				while ai < #acts do -- 1106
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1107
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1108
					local btnFocused = active and self.saveActionSelected == ai -- 1109
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1110
					local highlight = btnFocused or btnHover -- 1111
					local isDel = acts[ai + 1].id == "delete" -- 1112
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1113
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1116
					uiInkDraw:drawRect( -- 1119
						bx, -- 1119
						bg, -- 1119
						1, -- 1119
						toColor(bd, highlight and 235 or 135) -- 1119
					) -- 1119
					texts:put( -- 1120
						"xs", -- 1121
						acts[ai + 1].zh, -- 1122
						bx.x + bx.width * 0.5, -- 1123
						bx.y + bx.height * 0.5, -- 1124
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1125
						0.5, -- 1126
						0.5, -- 1127
						"Center", -- 1128
						0.8, -- 1129
						highlight and 1 or 0.86, -- 1130
						0.08 -- 1131
					) -- 1131
					ai = ai + 1 -- 1106
				end -- 1106
			end -- 1106
			if self.saveSelected == i then -- 1106
				activeActionBoxes = rowBtnBoxes -- 1135
			end -- 1135
			i = i + 1 -- 1038
		end -- 1038
	end -- 1038
	local backX = marginX -- 1139
	local backY = 38 + frame.safe.bottom * 0.45 -- 1140
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1141
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1142
	drawSilkKeycap( -- 1143
		uiInkDraw, -- 1143
		texts, -- 1143
		backX, -- 1143
		backY + 4, -- 1143
		52, -- 1143
		24, -- 1143
		"ESC", -- 1143
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1143
		0.92, -- 1143
		backHover -- 1143
	) -- 1143
	texts:put( -- 1144
		"sm", -- 1144
		fromPause and "返回暂停" or "返回标题", -- 1144
		backX + 64, -- 1144
		backY + 16, -- 1144
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1144
		0, -- 1144
		0.5, -- 1144
		"Left", -- 1144
		1.8, -- 1144
		0.9, -- 1144
		0.08 -- 1144
	) -- 1144
	texts:put( -- 1145
		"xs", -- 1145
		"上下选槽位   ·   左右选动作   ·   回车或点击确认", -- 1145
		w - marginX, -- 1145
		backY + 16, -- 1145
		toColor(PALETTE.textDim), -- 1145
		1, -- 1145
		0.5, -- 1145
		"Right", -- 1145
		1.2, -- 1145
		0.78, -- 1145
		0.08 -- 1145
	) -- 1145
	if self.saveConfirmKind ~= "" then -- 1145
		local isDel = self.saveConfirmKind == "delete" -- 1148
		local dlgRes = self:drawConfirmDialog( -- 1149
			frame, -- 1150
			uiDraw, -- 1151
			uiInkDraw, -- 1152
			uiArt, -- 1153
			texts, -- 1154
			w, -- 1155
			h, -- 1156
			isDel and "删除存档" or "覆盖存档", -- 1157
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1158
			isDel and "确认删除" or "确认覆盖", -- 1161
			"取消", -- 1162
			self.saveConfirmSel, -- 1163
			function(sel) -- 1164
				self.saveConfirmSel = sel -- 1165
			end -- 1164
		) -- 1164
		if dlgRes == "confirm" then -- 1164
			local kind = self.saveConfirmKind -- 1169
			local slotId = self.saveConfirmSlot -- 1170
			self.saveConfirmKind = "" -- 1171
			self:resetInput() -- 1172
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1173
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1174
		end -- 1174
		if dlgRes == "cancel" then -- 1174
			self.saveConfirmKind = "" -- 1177
			self:emitSound("back") -- 1178
			self:resetInput() -- 1179
		end -- 1179
		return {type = "none"} -- 1181
	end -- 1181
	if frame.click and backHover then -- 1181
		self:emitSound("back") -- 1185
		return backAction -- 1186
	end -- 1186
	if #activeActions > 0 then -- 1186
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1190
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1190
			self.saveActionSelected = hitAct -- 1192
			self:emitSound("hover") -- 1193
		end -- 1193
		if frame.keys.left then -- 1193
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1196
			self:emitSound("hover") -- 1197
		elseif frame.keys.right then -- 1197
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1199
			self:emitSound("hover") -- 1200
		end -- 1200
		local triggerIdx = -1 -- 1203
		if frame.click and hitAct >= 0 then -- 1203
			self.saveActionSelected = hitAct -- 1205
			triggerIdx = hitAct -- 1206
		elseif frame.keys.confirm then -- 1206
			triggerIdx = self.saveActionSelected -- 1208
		end -- 1208
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1208
			local chosen = activeActions[triggerIdx + 1] -- 1212
			local slot = slots[self.saveSelected + 1] -- 1213
			if chosen.id == "load" then -- 1213
				self:emitSound("start") -- 1215
				self:resetInput() -- 1216
				return {type = "loadSlot", slot = slot.id} -- 1217
			end -- 1217
			if chosen.id == "save" then -- 1217
				if slot.status ~= "missing" then -- 1217
					self.saveConfirmKind = "overwrite" -- 1221
					self.saveConfirmSlot = slot.id -- 1222
					self.saveConfirmSel = 1 -- 1223
					self:emitSound("confirm") -- 1224
					self:resetInput() -- 1225
					return {type = "none"} -- 1226
				end -- 1226
				self:emitSound("confirm") -- 1228
				self:resetInput() -- 1229
				return {type = "saveSlot", slot = slot.id} -- 1230
			end -- 1230
			if chosen.id == "delete" then -- 1230
				self.saveConfirmKind = "delete" -- 1233
				self.saveConfirmSlot = slot.id -- 1234
				self.saveConfirmSel = 1 -- 1235
				self:emitSound("confirm") -- 1236
				self:resetInput() -- 1237
				return {type = "none"} -- 1238
			end -- 1238
		end -- 1238
	end -- 1238
	return {type = "none"} -- 1243
end -- 956
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1246
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1256
	if frame.back or frame.rightClick then -- 1256
		self:emitSound("back") -- 1258
		return back -- 1259
	end -- 1259
	local extraH = math.max(0, h - 720) -- 1262
	local marginX = math.max( -- 1263
		96, -- 1263
		56 + math.max(frame.safe.left, frame.safe.right) -- 1263
	) -- 1263
	local splitTrack = #CHAPTERS > 8 -- 1264
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1265
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1266
	local rowGap = 68 -- 1267
	local trackX0 = marginX + 34 -- 1268
	local trackX1 = w - marginX - 34 -- 1269
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1270
	local stationBoxes = {} -- 1272
	local s = 0 -- 1273
	do -- 1273
		s = 0 -- 1274
		while s < #CHAPTERS do -- 1274
			local sx = trackX0 + s % perRow * stepX -- 1275
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1276
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1277
			s = s + 1 -- 1274
		end -- 1274
	end -- 1274
	local prevSelected = self.chapterSelected -- 1280
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1281
	local keys = frame.keys -- 1282
	if frame.click and hitStation >= 0 then -- 1282
		self.chapterSelected = hitStation -- 1284
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1284
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1286
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1287
	elseif keys.down and self.chapterSelected < perRow then -- 1287
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1289
	elseif keys.up and self.chapterSelected >= perRow then -- 1289
		self.chapterSelected = self.chapterSelected - perRow -- 1291
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1291
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1293
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1294
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1294
		self.chapterSelected = hitStation -- 1296
	end -- 1296
	if self.chapterSelected ~= prevSelected then -- 1296
		self:emitSound("hover") -- 1299
	end -- 1299
	uiDraw:drawRect( -- 1302
		Rect(0, 0, w, h), -- 1302
		Color(10, 12, 19, 198) -- 1302
	) -- 1302
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1304
	texts:put( -- 1305
		"banner", -- 1305
		"选择章节", -- 1305
		marginX, -- 1305
		topHeadY, -- 1305
		toColor(PALETTE.textBright), -- 1305
		0, -- 1305
		0.5, -- 1305
		"Left", -- 1305
		4.5, -- 1305
		0.96, -- 1305
		0.1 -- 1305
	) -- 1305
	drawHairline( -- 1306
		uiInkDraw, -- 1306
		uiArt, -- 1306
		"chap_top_line", -- 1306
		w * 0.5, -- 1306
		topHeadY - 34, -- 1306
		w - marginX * 2, -- 1306
		PALETTE.silkDim, -- 1306
		0.6, -- 1306
		true, -- 1306
		2 -- 1306
	) -- 1306
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1308
	local activeRoom = activeEntry.room -- 1309
	local theme = themeOf(activeRoom.key) -- 1310
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1311
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1312
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1313
	local winX = marginX -- 1314
	local winY = 266 + extraH * 0.44 -- 1315
	local winW = math.min( -- 1316
		520, -- 1316
		math.max(360, (w - marginX * 2) * 0.46) -- 1316
	) -- 1316
	local winH = 296 -- 1317
	local winBox = Rect(winX, winY, winW, winH) -- 1318
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1319
	uiArt:tryPlace( -- 1321
		"ink_frame_mask", -- 1321
		"chap_win_shadow", -- 1321
		winX + winW * 0.5, -- 1321
		winY + winH * 0.5, -- 1321
		winW + 40, -- 1321
		winH + 34, -- 1321
		{ -- 1321
			color = toColor(PALETTE.inkVoid), -- 1322
			opacity = 0.88, -- 1322
			layer = -2 -- 1322
		} -- 1322
	) -- 1322
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1324
	uiArt:tryPlace( -- 1325
		bgSlot, -- 1325
		"chap_win_art", -- 1325
		winX + winW * 0.5, -- 1325
		winY + 4, -- 1325
		winW - 8, -- 1325
		winH - 8, -- 1325
		{opacity = 0.92, layer = -1} -- 1325
	) -- 1325
	fillVGradRect( -- 1328
		uiInkDraw, -- 1328
		winX, -- 1328
		winY, -- 1328
		winW, -- 1328
		56, -- 1328
		Color(10, 12, 19, 200), -- 1328
		Color(10, 12, 19, 0) -- 1328
	) -- 1328
	fillVGradRect( -- 1329
		uiInkDraw, -- 1329
		winX, -- 1329
		winY + winH - 36, -- 1329
		winW, -- 1329
		36, -- 1329
		Color(10, 12, 19, 0), -- 1329
		Color(10, 12, 19, 130) -- 1329
	) -- 1329
	fillHGradRect( -- 1330
		uiInkDraw, -- 1330
		winX, -- 1330
		winY, -- 1330
		34, -- 1330
		winH, -- 1330
		Color(10, 12, 19, 135), -- 1330
		Color(10, 12, 19, 0) -- 1330
	) -- 1330
	fillHGradRect( -- 1331
		uiInkDraw, -- 1331
		winX + winW - 34, -- 1331
		winY, -- 1331
		34, -- 1331
		winH, -- 1331
		Color(10, 12, 19, 0), -- 1331
		Color(10, 12, 19, 135) -- 1331
	) -- 1331
	drawFiligreeCorners( -- 1332
		uiInkDraw, -- 1332
		uiArt, -- 1332
		"chap_win_frame", -- 1332
		winX, -- 1332
		winY, -- 1332
		winW, -- 1332
		winH, -- 1332
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1332
		winHover and 0.92 or 0.72, -- 1332
		34, -- 1332
		true, -- 1332
		3 -- 1332
	) -- 1332
	texts:put( -- 1334
		"xs", -- 1334
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1334
		winX + 20, -- 1334
		winY + 22, -- 1334
		toColor(PALETTE.textMid), -- 1334
		0, -- 1334
		0.5, -- 1334
		"Left", -- 1334
		1.8, -- 1334
		0.9, -- 1334
		0.08 -- 1334
	) -- 1334
	local infoX = winX + winW + 40 -- 1336
	local infoW = math.max(240, w - marginX - infoX) -- 1337
	local infoCenterY = winY + winH * 0.5 -- 1338
	drawMistCurve( -- 1339
		uiArt, -- 1339
		"chap_info_mist", -- 1339
		infoX + infoW * 0.5, -- 1339
		infoCenterY + 36, -- 1339
		math.min(420, infoW + 24), -- 1339
		88, -- 1339
		theme.accent, -- 1339
		0.22, -- 1339
		-1 -- 1339
	) -- 1339
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1341
	texts:put( -- 1342
		"xs", -- 1342
		theme.volumeTagZh, -- 1342
		infoX, -- 1342
		winY + winH - 44, -- 1342
		toColor(volCol), -- 1342
		0, -- 1342
		0.5, -- 1342
		"Left", -- 1342
		2.8, -- 1342
		0.92, -- 1342
		0.08 -- 1342
	) -- 1342
	local sep = " · " -- 1344
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1345
	local titleY = winY + winH - 98 -- 1346
	if theme.backdropKey ~= nil then -- 1346
		texts:put( -- 1348
			"lg", -- 1348
			activeTitleZh, -- 1348
			infoX, -- 1348
			titleY, -- 1348
			toColor(PALETTE.textBright) -- 1348
		) -- 1348
	elseif sIdx > 0 then -- 1348
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1350
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1351
		local lw = visualTextWidth(leftPart, 40) -- 1352
		texts:put( -- 1353
			"banner", -- 1353
			leftPart, -- 1353
			infoX, -- 1353
			titleY, -- 1353
			toColor(PALETTE.textBright), -- 1353
			0, -- 1353
			0.5, -- 1353
			"Left", -- 1353
			2, -- 1353
			1, -- 1353
			0.1 -- 1353
		) -- 1353
		drawBlossomDot( -- 1354
			uiInkDraw, -- 1354
			uiArt, -- 1354
			"chap_title_dot", -- 1354
			infoX + lw + 16, -- 1354
			titleY - 2, -- 1354
			11, -- 1354
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1354
			0.9, -- 1354
			4 -- 1354
		) -- 1354
		texts:put( -- 1355
			"banner", -- 1355
			rightPart, -- 1355
			infoX + lw + 32, -- 1355
			titleY, -- 1355
			toColor(PALETTE.textBright), -- 1355
			0, -- 1355
			0.5, -- 1355
			"Left", -- 1355
			2, -- 1355
			1, -- 1355
			0.1 -- 1355
		) -- 1355
	else -- 1355
		texts:put( -- 1357
			"banner", -- 1357
			activeTitleZh, -- 1357
			infoX, -- 1357
			titleY, -- 1357
			toColor(PALETTE.textBright), -- 1357
			0, -- 1357
			0.5, -- 1357
			"Left", -- 1357
			2.4, -- 1357
			1, -- 1357
			0.1 -- 1357
		) -- 1357
	end -- 1357
	drawHairline( -- 1360
		uiInkDraw, -- 1360
		uiArt, -- 1360
		"chap_info_line", -- 1360
		infoX + math.min(185, infoW * 0.5), -- 1360
		titleY - 36, -- 1360
		math.min(370, infoW), -- 1360
		PALETTE.silkDim, -- 1360
		0.58, -- 1360
		false, -- 1360
		2 -- 1360
	) -- 1360
	texts:put( -- 1361
		"sm", -- 1361
		activeWhisper, -- 1361
		infoX, -- 1361
		titleY - 72, -- 1361
		toColor(PALETTE.textMid), -- 1361
		0, -- 1361
		0.5, -- 1361
		"Left", -- 1361
		0.8, -- 1361
		0.94, -- 1361
		0.08 -- 1361
	) -- 1361
	local goX = infoX -- 1363
	local goY = winY + 26 -- 1364
	local goW = 220 -- 1365
	local goH = 42 -- 1366
	local goBox = Rect(goX, goY, goW, goH) -- 1367
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1368
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1369
	drawSilkRibbon( -- 1370
		uiDraw, -- 1370
		uiArt, -- 1370
		"chap_go_rib", -- 1370
		goX + 106, -- 1370
		goY + 21, -- 1370
		250, -- 1370
		40, -- 1370
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1370
		(goHover and 0.68 or 0.46) * breathe, -- 1370
		0 -- 1370
	) -- 1370
	drawHairline( -- 1371
		uiInkDraw, -- 1371
		uiArt, -- 1371
		"chap_go_line", -- 1371
		goX + 94, -- 1371
		goY + 3, -- 1371
		196, -- 1371
		PALETTE.silkLine, -- 1371
		goHover and 0.68 or 0.4, -- 1371
		false, -- 1371
		2 -- 1371
	) -- 1371
	drawBlossomDot( -- 1372
		uiInkDraw, -- 1372
		uiArt, -- 1372
		"chap_go_dot", -- 1372
		goX + 14, -- 1372
		goY + 21, -- 1372
		14, -- 1372
		PALETTE.rouge, -- 1372
		0.96, -- 1372
		4 -- 1372
	) -- 1372
	texts:put( -- 1373
		"md", -- 1373
		"入此卷章", -- 1373
		goX + 34, -- 1373
		goY + 21, -- 1373
		toColor(PALETTE.textBright), -- 1373
		0, -- 1373
		0.5, -- 1373
		"Left", -- 1373
		3.8, -- 1373
		1, -- 1373
		0.1 -- 1373
	) -- 1373
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1374
	texts:put( -- 1375
		"xs", -- 1375
		chapConfirmTag, -- 1375
		goX + 156, -- 1375
		goY + 21, -- 1375
		toColor(PALETTE.textDim), -- 1375
		0, -- 1375
		0.5, -- 1375
		"Left", -- 1375
		1, -- 1375
		0.82, -- 1375
		0.08 -- 1375
	) -- 1375
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1377
	local veilH = splitTrack and 156 or 126 -- 1378
	drawSilkVeil( -- 1379
		uiDraw, -- 1379
		uiArt, -- 1379
		"chap_track_veil", -- 1379
		w * 0.5, -- 1379
		veilCenterY, -- 1379
		w - marginX * 1.1, -- 1379
		veilH, -- 1379
		PALETTE.inkWash, -- 1379
		0.72, -- 1379
		-2 -- 1379
	) -- 1379
	drawMistCurve( -- 1380
		uiArt, -- 1380
		"chap_track_mist", -- 1380
		w * 0.5, -- 1380
		trackY, -- 1380
		trackX1 - trackX0 + 160, -- 1380
		74, -- 1380
		PALETTE.inkMist, -- 1380
		0.62, -- 1380
		-1 -- 1380
	) -- 1380
	uiInkDraw:drawSegment( -- 1381
		Vec2(trackX0, trackY), -- 1381
		Vec2(trackX1, trackY), -- 1381
		0.9, -- 1381
		toColor(PALETTE.silkDim, 145) -- 1381
	) -- 1381
	if splitTrack then -- 1381
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1384
		uiInkDraw:drawSegment( -- 1385
			Vec2(trackX0, trackY - rowGap), -- 1385
			Vec2(lastX, trackY - rowGap), -- 1385
			0.9, -- 1385
			toColor(PALETTE.silkDim, 145) -- 1385
		) -- 1385
	else -- 1385
		local midDivX = trackX0 + stepX * 3.5 -- 1387
		uiInkDraw:drawSegment( -- 1388
			Vec2(midDivX, trackY - 12), -- 1388
			Vec2(midDivX, trackY + 12), -- 1388
			0.8, -- 1388
			toColor(PALETTE.silkDim, 120) -- 1388
		) -- 1388
		texts:put( -- 1389
			"xs", -- 1389
			"上卷 · 孤城护童", -- 1389
			trackX0 + stepX * 1.5, -- 1389
			trackY + 52, -- 1389
			toColor(PALETTE.cyan), -- 1389
			0.5, -- 1389
			0.5, -- 1389
			"Center", -- 1389
			2.2, -- 1389
			0.88, -- 1389
			0.08 -- 1389
		) -- 1389
		texts:put( -- 1390
			"xs", -- 1390
			"下卷 · 独赴北塔", -- 1390
			trackX0 + stepX * 5.5, -- 1390
			trackY + 52, -- 1390
			toColor(PALETTE.amber), -- 1390
			0.5, -- 1390
			0.5, -- 1390
			"Center", -- 1390
			2.2, -- 1390
			0.88, -- 1390
			0.08 -- 1390
		) -- 1390
	end -- 1390
	local i = 0 -- 1393
	do -- 1393
		i = 0 -- 1394
		while i < #CHAPTERS do -- 1394
			local box = stationBoxes[i + 1] -- 1395
			local sx = box.x + box.width * 0.5 -- 1396
			local sy = box.y + box.height * 0.5 -- 1397
			local entry = CHAPTERS[i + 1] -- 1398
			local rt = themeOf(entry.room.key) -- 1399
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1400
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1401
			local active = self.chapterSelected == i -- 1402
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1403
			if active then -- 1403
				fillRadialGlow( -- 1406
					uiGlow, -- 1406
					sx, -- 1406
					sy, -- 1406
					26, -- 1406
					26, -- 1406
					toColor(PALETTE.rouge, 36 * breathe), -- 1406
					Color(182, 58, 56, 0), -- 1406
					12 -- 1406
				) -- 1406
				uiArt:tryPlace( -- 1407
					"ink_enso_fine", -- 1407
					"chap_st_ring_" .. tostring(i), -- 1407
					sx, -- 1407
					sy, -- 1407
					32, -- 1407
					32, -- 1407
					{ -- 1407
						color = toColor(PALETTE.silkLine), -- 1408
						opacity = 0.78, -- 1408
						angle = self.time * 18, -- 1408
						layer = 3 -- 1408
					} -- 1408
				) -- 1408
				drawBlossomDot( -- 1410
					uiInkDraw, -- 1410
					uiArt, -- 1410
					"chap_st_dot_" .. tostring(i), -- 1410
					sx, -- 1410
					sy, -- 1410
					17, -- 1410
					PALETTE.rouge, -- 1410
					0.98, -- 1410
					4 -- 1410
				) -- 1410
			else -- 1410
				uiArt:tryPlace( -- 1412
					"ink_enso_fine", -- 1412
					"chap_st_ring_" .. tostring(i), -- 1412
					sx, -- 1412
					sy, -- 1412
					16, -- 1412
					16, -- 1412
					{ -- 1412
						color = toColor(nodeCol), -- 1413
						opacity = 0.62, -- 1413
						layer = 3 -- 1413
					} -- 1413
				) -- 1413
				drawBlossomDot( -- 1415
					uiInkDraw, -- 1415
					uiArt, -- 1415
					"chap_st_dot_" .. tostring(i), -- 1415
					sx, -- 1415
					sy, -- 1415
					7, -- 1415
					PALETTE.silkLine, -- 1415
					0.72, -- 1415
					4 -- 1415
				) -- 1415
			end -- 1415
			if not splitTrack then -- 1415
				texts:put( -- 1419
					"xs", -- 1419
					rt.numeralZh, -- 1419
					sx, -- 1419
					sy + 25, -- 1419
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1419
					0.5, -- 1419
					0.5, -- 1419
					"Center", -- 1419
					0, -- 1419
					active and 1 or 0.88, -- 1419
					0.08 -- 1419
				) -- 1419
			end -- 1419
			texts:put( -- 1421
				"xs", -- 1421
				entryShortName, -- 1421
				sx, -- 1421
				sy - 26, -- 1421
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1421
				0.5, -- 1421
				0.5, -- 1421
				"Center", -- 1421
				1, -- 1421
				active and 1 or 0.84, -- 1421
				0.08 -- 1421
			) -- 1421
			i = i + 1 -- 1394
		end -- 1394
	end -- 1394
	local backX = marginX -- 1424
	local backY = 40 + frame.safe.bottom * 0.45 -- 1425
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1426
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1427
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1428
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1429
	drawSilkKeycap( -- 1430
		uiInkDraw, -- 1430
		texts, -- 1430
		backX, -- 1430
		backY + 5, -- 1430
		48, -- 1430
		24, -- 1430
		chapBackTag, -- 1430
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1430
		0.92, -- 1430
		backHover -- 1430
	) -- 1430
	texts:put( -- 1431
		"sm", -- 1431
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1431
		backX + 60, -- 1431
		backY + 17, -- 1431
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1431
		0, -- 1431
		0.5, -- 1431
		"Left", -- 1431
		1.8, -- 1431
		0.9, -- 1431
		0.08 -- 1431
	) -- 1431
	texts:put( -- 1432
		"xs", -- 1432
		chapFooter, -- 1432
		w - marginX, -- 1432
		backY + 17, -- 1432
		toColor(PALETTE.textDim), -- 1432
		1, -- 1432
		0.5, -- 1432
		"Right", -- 1432
		1.2, -- 1432
		0.75, -- 1432
		0.08 -- 1432
	) -- 1432
	if frame.click and backHover then -- 1432
		self:emitSound("back") -- 1435
		return back -- 1436
	end -- 1436
	local ____temp_2 -- 1439
	if frame.mode == "touch" then -- 1439
		____temp_2 = hitStation >= 0 and hitStation == prevSelected -- 1440
	else -- 1440
		____temp_2 = hitStation >= 0 -- 1441
	end -- 1441
	local stationConfirmed = ____temp_2 -- 1439
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1439
		self:emitSound("start") -- 1443
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1444
	end -- 1444
	return {type = "none"} -- 1450
end -- 1246
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1454
	if backLabel == nil then -- 1454
		backLabel = "返回标题" -- 1463
	end -- 1463
	local target = getActiveTarget() -- 1465
	local tabs = target.controlsGuideTabs -- 1466
	local hasMultipleTabs = #tabs > 1 -- 1467
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1467
		tabs, -- 1468
		function(____, t) return t.mode == self.controlsTab end -- 1468
	) < 0 then -- 1468
		self.controlsTab = __TS__ArrayFindIndex( -- 1469
			tabs, -- 1469
			function(____, t) return t.mode == frame.mode end -- 1469
		) >= 0 and frame.mode or tabs[1].mode -- 1469
	end -- 1469
	local marginX = math.max( -- 1471
		96, -- 1471
		56 + math.max(frame.safe.left, frame.safe.right) -- 1471
	) -- 1471
	local tabW = 92 -- 1472
	local tabH = 28 -- 1473
	local tabGap = 10 -- 1474
	local tabBoxes = {} -- 1475
	local hitTab = -1 -- 1476
	if hasMultipleTabs then -- 1476
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1478
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1479
		local k = 0 -- 1480
		do -- 1480
			k = 0 -- 1481
			while k < #tabs do -- 1481
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1482
				k = k + 1 -- 1481
			end -- 1481
		end -- 1481
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1484
		if frame.click and hitTab >= 0 then -- 1484
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1484
				self:emitSound("toggle") -- 1487
			end -- 1487
			self.controlsTab = tabs[hitTab + 1].mode -- 1489
			self.controlsTabManual = true -- 1490
		elseif frame.keys.left or frame.prevTab then -- 1490
			local cur = __TS__ArrayFindIndex( -- 1492
				tabs, -- 1492
				function(____, t) return t.mode == self.controlsTab end -- 1492
			) -- 1492
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1493
			self.controlsTabManual = true -- 1494
			self:emitSound("toggle") -- 1495
		elseif frame.keys.right or frame.nextTab then -- 1495
			local cur = __TS__ArrayFindIndex( -- 1497
				tabs, -- 1497
				function(____, t) return t.mode == self.controlsTab end -- 1497
			) -- 1497
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1498
			self.controlsTabManual = true -- 1499
			self:emitSound("toggle") -- 1500
		end -- 1500
	end -- 1500
	local backX = marginX -- 1504
	local backY = 40 + frame.safe.bottom * 0.45 -- 1505
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1506
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1507
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1507
		self:emitSound("back") -- 1509
		return {type = "backTitle"} -- 1510
	end -- 1510
	uiDraw:drawRect( -- 1512
		Rect(0, 0, w, h), -- 1512
		Color(10, 12, 19, 204) -- 1512
	) -- 1512
	local guide = target:controlsGuideRows(self.controlsTab) -- 1514
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1515
	texts:put( -- 1516
		"banner", -- 1516
		"执器要诀", -- 1516
		marginX, -- 1516
		topHeadY, -- 1516
		toColor(PALETTE.textBright), -- 1516
		0, -- 1516
		0.5, -- 1516
		"Left", -- 1516
		4.5, -- 1516
		0.96, -- 1516
		0.1 -- 1516
	) -- 1516
	texts:put( -- 1517
		"xs", -- 1517
		guide.subtitle, -- 1517
		marginX + 196, -- 1517
		topHeadY - 4, -- 1517
		toColor(PALETTE.textDim), -- 1517
		0, -- 1517
		0.5, -- 1517
		"Left", -- 1517
		1.8, -- 1517
		0.85, -- 1517
		0.08 -- 1517
	) -- 1517
	drawHairline( -- 1518
		uiInkDraw, -- 1518
		uiArt, -- 1518
		"ctrl_top_line", -- 1518
		w * 0.5, -- 1518
		topHeadY - 34, -- 1518
		w - marginX * 2, -- 1518
		PALETTE.silkDim, -- 1518
		0.6, -- 1518
		true, -- 1518
		2 -- 1518
	) -- 1518
	if hasMultipleTabs then -- 1518
		local ti = 0 -- 1521
		do -- 1521
			ti = 0 -- 1522
			while ti < #tabBoxes do -- 1522
				local tb = tabBoxes[ti + 1] -- 1523
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1524
				local hoverTab = hitTab == ti -- 1525
				uiInkDraw:drawRect( -- 1526
					tb, -- 1527
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1528
					0.9, -- 1529
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1530
				) -- 1530
				texts:put( -- 1532
					"xs", -- 1533
					tabs[ti + 1].label, -- 1534
					tb.x + tb.width * 0.5, -- 1535
					tb.y + tb.height * 0.5, -- 1536
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1537
					0.5, -- 1538
					0.5, -- 1539
					"Center", -- 1540
					0.8, -- 1541
					activeTab and 0.98 or 0.82, -- 1542
					0.08 -- 1543
				) -- 1543
				ti = ti + 1 -- 1522
			end -- 1522
		end -- 1522
	end -- 1522
	local extraH = math.max(0, h - 720) -- 1548
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1549
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1550
	drawFiligreeCorners( -- 1551
		uiInkDraw, -- 1551
		uiArt, -- 1551
		"ctrl_outer", -- 1551
		marginX, -- 1551
		areaY, -- 1551
		w - marginX * 2, -- 1551
		areaH, -- 1551
		PALETTE.silkDim, -- 1551
		0.52, -- 1551
		34, -- 1551
		false, -- 1551
		2 -- 1551
	) -- 1551
	local midX = w * 0.5 -- 1553
	uiArt:tryPlace( -- 1554
		"ink_vstream", -- 1554
		"ctrl_mid_stream", -- 1554
		midX, -- 1554
		areaY + areaH * 0.5, -- 1554
		32, -- 1554
		areaH - 18, -- 1554
		{ -- 1554
			color = toColor(PALETTE.silkDim), -- 1555
			opacity = 0.52, -- 1555
			layer = 1 -- 1555
		} -- 1555
	) -- 1555
	drawBlossomDot( -- 1557
		uiInkDraw, -- 1557
		uiArt, -- 1557
		"ctrl_mid_dot", -- 1557
		midX, -- 1557
		areaY + areaH * 0.5, -- 1557
		11, -- 1557
		PALETTE.silkLine, -- 1557
		0.62, -- 1557
		3 -- 1557
	) -- 1557
	local leftColX = marginX + 34 -- 1559
	local colW = midX - leftColX - 42 -- 1560
	local headY = areaY + areaH - 34 -- 1561
	local rowStep = 52 + extraH * 0.08 -- 1562
	drawBlossomDot( -- 1564
		uiInkDraw, -- 1564
		uiArt, -- 1564
		"ctrl_l_dot", -- 1564
		leftColX + 8, -- 1564
		headY, -- 1564
		12, -- 1564
		PALETTE.cyan, -- 1564
		0.88, -- 1564
		3 -- 1564
	) -- 1564
	texts:put( -- 1565
		"md", -- 1565
		"周戍 · 护送与交锋", -- 1565
		leftColX + 26, -- 1565
		headY, -- 1565
		toColor(PALETTE.cyanCore), -- 1565
		0, -- 1565
		0.5, -- 1565
		"Left", -- 1565
		2.4, -- 1565
		0.98, -- 1565
		0.08 -- 1565
	) -- 1565
	drawHairline( -- 1566
		uiInkDraw, -- 1566
		uiArt, -- 1566
		"ctrl_l_line", -- 1566
		leftColX + colW * 0.5, -- 1566
		headY - 24, -- 1566
		colW, -- 1566
		PALETTE.cyanDim, -- 1566
		0.58, -- 1566
		false, -- 1566
		2 -- 1566
	) -- 1566
	local i = 0 -- 1568
	local keycapW = 160 -- 1569
	do -- 1569
		i = 0 -- 1570
		while i < #guide.soldierRows do -- 1570
			local ry = headY - 66 - i * rowStep -- 1571
			drawSilkKeycap( -- 1572
				uiInkDraw, -- 1572
				texts, -- 1572
				leftColX + 2, -- 1572
				ry - 13, -- 1572
				keycapW, -- 1572
				26, -- 1572
				guide.soldierRows[i + 1][1], -- 1572
				PALETTE.cyan, -- 1572
				0.92, -- 1572
				false -- 1572
			) -- 1572
			texts:put( -- 1573
				"sm", -- 1573
				guide.soldierRows[i + 1][2], -- 1573
				leftColX + keycapW + 16, -- 1573
				ry, -- 1573
				toColor(PALETTE.textBright), -- 1573
				0, -- 1573
				0.5, -- 1573
				"Left", -- 1573
				0.8, -- 1573
				0.92, -- 1573
				0.08 -- 1573
			) -- 1573
			i = i + 1 -- 1570
		end -- 1570
	end -- 1570
	local rightColX = midX + 44 -- 1576
	drawBlossomDot( -- 1577
		uiInkDraw, -- 1577
		uiArt, -- 1577
		"ctrl_r_dot", -- 1577
		rightColX + 8, -- 1577
		headY, -- 1577
		12, -- 1577
		PALETTE.amber, -- 1577
		0.88, -- 1577
		3 -- 1577
	) -- 1577
	texts:put( -- 1578
		"md", -- 1578
		"小满 · 潜行与寻路", -- 1578
		rightColX + 26, -- 1578
		headY, -- 1578
		toColor(PALETTE.amberCore), -- 1578
		0, -- 1578
		0.5, -- 1578
		"Left", -- 1578
		2.4, -- 1578
		0.98, -- 1578
		0.08 -- 1578
	) -- 1578
	drawHairline( -- 1579
		uiInkDraw, -- 1579
		uiArt, -- 1579
		"ctrl_r_line", -- 1579
		rightColX + colW * 0.5, -- 1579
		headY - 24, -- 1579
		colW, -- 1579
		PALETTE.amberDim, -- 1579
		0.58, -- 1579
		false, -- 1579
		2 -- 1579
	) -- 1579
	do -- 1579
		i = 0 -- 1581
		while i < #guide.childRows do -- 1581
			local ry = headY - 66 - i * rowStep -- 1582
			drawSilkKeycap( -- 1583
				uiInkDraw, -- 1583
				texts, -- 1583
				rightColX + 2, -- 1583
				ry - 13, -- 1583
				keycapW, -- 1583
				26, -- 1583
				guide.childRows[i + 1][1], -- 1583
				PALETTE.amber, -- 1583
				0.92, -- 1583
				false -- 1583
			) -- 1583
			texts:put( -- 1584
				"sm", -- 1584
				guide.childRows[i + 1][2], -- 1584
				rightColX + keycapW + 16, -- 1584
				ry, -- 1584
				toColor(PALETTE.textBright), -- 1584
				0, -- 1584
				0.5, -- 1584
				"Left", -- 1584
				0.8, -- 1584
				0.92, -- 1584
				0.08 -- 1584
			) -- 1584
			i = i + 1 -- 1581
		end -- 1581
	end -- 1581
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1587
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1590
	local keyW = frame.mode == "touch" and 76 or 110 -- 1591
	drawSilkKeycap( -- 1592
		uiInkDraw, -- 1592
		texts, -- 1592
		backX, -- 1592
		backY + 5, -- 1592
		keyW, -- 1592
		24, -- 1592
		ctrlBackKey, -- 1592
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1592
		0.92, -- 1592
		backHover -- 1592
	) -- 1592
	texts:put( -- 1593
		"sm", -- 1593
		backLabel, -- 1593
		backX + keyW + 12, -- 1593
		backY + 17, -- 1593
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1593
		0, -- 1593
		0.5, -- 1593
		"Left", -- 1593
		1.8, -- 1593
		0.92, -- 1593
		0.08 -- 1593
	) -- 1593
	texts:put( -- 1594
		"xs", -- 1594
		ctrlRightHint, -- 1594
		w - marginX, -- 1594
		backY + 17, -- 1594
		toColor(PALETTE.textDim), -- 1594
		1, -- 1594
		0.5, -- 1594
		"Right", -- 1594
		1.2, -- 1594
		0.78, -- 1594
		0.08 -- 1594
	) -- 1594
	return {type = "none"} -- 1596
end -- 1454
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1600
	if frame.back then -- 1600
		self:emitSound("back") -- 1612
		return true -- 1613
	end -- 1613
	local target = getActiveTarget() -- 1616
	local rows = target:settingsRows() -- 1617
	local s = input.settings -- 1618
	if self.settingsSelected >= #rows then -- 1618
		self.settingsSelected = 0 -- 1620
	end -- 1620
	uiDraw:drawRect( -- 1623
		Rect(0, 0, w, h), -- 1623
		Color(10, 12, 19, 206) -- 1623
	) -- 1623
	local marginX = math.max( -- 1625
		96, -- 1625
		56 + math.max(frame.safe.left, frame.safe.right) -- 1625
	) -- 1625
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1626
	texts:put( -- 1627
		"banner", -- 1627
		target:settingsHeaderTitle(), -- 1627
		marginX, -- 1627
		topHeadY, -- 1627
		toColor(PALETTE.textBright), -- 1627
		0, -- 1627
		0.5, -- 1627
		"Left", -- 1627
		4, -- 1627
		0.96, -- 1627
		0.1 -- 1627
	) -- 1627
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1628
	texts:put( -- 1629
		"xs", -- 1629
		curSummary, -- 1629
		marginX + 224, -- 1629
		topHeadY - 4, -- 1629
		toColor(PALETTE.amberCore), -- 1629
		0, -- 1629
		0.5, -- 1629
		"Left", -- 1629
		1.4, -- 1629
		0.88, -- 1629
		0.08 -- 1629
	) -- 1629
	drawHairline( -- 1630
		uiInkDraw, -- 1630
		uiArt, -- 1630
		"set_top_line", -- 1630
		w * 0.5, -- 1630
		topHeadY - 30, -- 1630
		w - marginX * 2, -- 1630
		PALETTE.silkDim, -- 1630
		0.6, -- 1630
		true, -- 1630
		2 -- 1630
	) -- 1630
	local panelW = math.min(760, w - marginX * 2) -- 1632
	local panelX = (w - panelW) * 0.5 -- 1633
	local rowH = 34 -- 1634
	local rowStep = #rows <= 6 and 48 or 39 -- 1635
	local firstY = topHeadY - 76 -- 1636
	local boxes = {} -- 1638
	local i = 0 -- 1639
	do -- 1639
		i = 0 -- 1640
		while i < #rows do -- 1640
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1641
			i = i + 1 -- 1640
		end -- 1640
	end -- 1640
	local decMinX = panelX + panelW - 196 -- 1643
	local incMinX = panelX + panelW - 92 -- 1644
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1645
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1646
	local prevSetSel = self.settingsSelected -- 1647
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1648
	if self.settingsSelected ~= prevSetSel then -- 1648
		self:emitSound("hover") -- 1650
	end -- 1650
	local function applyDelta(rowId, delta) -- 1653
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1654
		if res == "back" then -- 1654
			self:emitSound("back") -- 1656
			return true -- 1657
		end -- 1657
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1657
			self:onAudioSettingsChanged(input) -- 1660
		end -- 1660
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1660
			self:onAssistSettingsChanged(input) -- 1663
		end -- 1663
		if res == "display" then -- 1663
			if self.onToggleFullscreen ~= nil then -- 1663
				self:onToggleFullscreen() -- 1667
			elseif canToggleFullscreen() then -- 1667
				do -- 1667
					pcall(function() -- 1667
						App.fullScreen = not App.fullScreen -- 1670
					end) -- 1670
				end -- 1670
			end -- 1670
		end -- 1670
		if res ~= "none" then -- 1670
			self:emitSound("toggle") -- 1677
		end -- 1677
		return false -- 1679
	end -- 1653
	do -- 1653
		i = 0 -- 1682
		while i < #rows do -- 1682
			local row = rows[i + 1] -- 1683
			local box = boxes[i + 1] -- 1684
			local cy = box.y + box.height * 0.5 -- 1685
			local active = self.settingsSelected == i -- 1686
			if active then -- 1686
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1689
				drawSilkRibbon( -- 1690
					uiDraw, -- 1690
					uiArt, -- 1690
					"set_rib_" .. tostring(i), -- 1690
					panelX + panelW * 0.5, -- 1690
					cy, -- 1690
					panelW + 24, -- 1690
					rowH, -- 1690
					PALETTE.rougeSoft, -- 1690
					0.48 * breathe, -- 1690
					0 -- 1690
				) -- 1690
				drawHairline( -- 1691
					uiInkDraw, -- 1691
					uiArt, -- 1691
					"set_line_" .. tostring(i), -- 1691
					panelX + panelW * 0.5, -- 1691
					box.y + 3, -- 1691
					panelW - 24, -- 1691
					PALETTE.silkLine, -- 1691
					0.42 * breathe, -- 1691
					false, -- 1691
					2 -- 1691
				) -- 1691
				drawBlossomDot( -- 1692
					uiInkDraw, -- 1692
					uiArt, -- 1692
					"set_dot_" .. tostring(i), -- 1692
					panelX + 18, -- 1692
					cy, -- 1692
					14, -- 1692
					PALETTE.rouge, -- 1692
					0.96, -- 1692
					4 -- 1692
				) -- 1692
				fillRadialGlow( -- 1693
					uiGlow, -- 1693
					panelX + 18, -- 1693
					cy, -- 1693
					20, -- 1693
					14, -- 1693
					toColor(PALETTE.rouge, 24 * breathe), -- 1693
					Color(182, 58, 56, 0), -- 1693
					10 -- 1693
				) -- 1693
			else -- 1693
				drawBlossomDot( -- 1695
					uiInkDraw, -- 1695
					uiArt, -- 1695
					"set_dot_" .. tostring(i), -- 1695
					panelX + 18, -- 1695
					cy, -- 1695
					7, -- 1695
					PALETTE.silkDim, -- 1695
					0.42, -- 1695
					3 -- 1695
				) -- 1695
			end -- 1695
			texts:put( -- 1698
				"sm", -- 1699
				row.title, -- 1700
				panelX + 42, -- 1701
				cy, -- 1702
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1703
				0, -- 1704
				0.5, -- 1705
				"Left", -- 1706
				active and 2.4 or 1.6, -- 1707
				active and 1 or 0.88, -- 1708
				0.08 -- 1709
			) -- 1709
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1712
			if val ~= "" then -- 1712
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1714
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1715
				if hoverDec then -- 1715
					uiInkDraw:drawRect( -- 1717
						Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1717
						toColor(PALETTE.rougeSoft, 90), -- 1717
						0.8, -- 1717
						toColor(PALETTE.amberCore, 165) -- 1717
					) -- 1717
				elseif hoverInc then -- 1717
					uiInkDraw:drawRect( -- 1719
						Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1719
						toColor(PALETTE.rougeSoft, 90), -- 1719
						0.8, -- 1719
						toColor(PALETTE.amberCore, 165) -- 1719
					) -- 1719
				end -- 1719
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1721
				local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1722
				texts:put( -- 1723
					"sm", -- 1723
					decorated, -- 1723
					panelX + panelW - 24, -- 1723
					cy, -- 1723
					toColor(valCol), -- 1723
					1, -- 1723
					0.5, -- 1723
					"Right", -- 1723
					1, -- 1723
					active and 1 or 0.86, -- 1723
					0.08 -- 1723
				) -- 1723
			end -- 1723
			i = i + 1 -- 1682
		end -- 1682
	end -- 1682
	local backY = 40 + frame.safe.bottom * 0.45 -- 1727
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1728
	texts:put( -- 1729
		"xs", -- 1729
		hint, -- 1729
		w * 0.5, -- 1729
		backY + 14, -- 1729
		toColor(PALETTE.textDim), -- 1729
		0.5, -- 1729
		0.5, -- 1729
		"Center", -- 1729
		1.2, -- 1729
		0.84, -- 1729
		0.08 -- 1729
	) -- 1729
	if frame.rightClick then -- 1729
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1729
			self.settingsSelected = hoverRow -- 1733
			applyDelta(rows[hoverRow + 1].id, -1) -- 1734
			self:resetInput() -- 1735
			return false -- 1736
		end -- 1736
		self:emitSound("back") -- 1738
		return true -- 1739
	end -- 1739
	if wheelOnValueRow then -- 1739
		self.settingsSelected = hoverRow -- 1742
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1743
		self:resetInput() -- 1744
		return false -- 1745
	end -- 1745
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1748
	if hit >= 0 then -- 1748
		self.settingsSelected = hit -- 1750
		local rowId = rows[hit + 1].id -- 1751
		local clickDelta = target.id == "windows" and 2 or 1 -- 1752
		if rowId ~= "back" then -- 1752
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1752
				clickDelta = -1 -- 1755
			elseif frame.pointer.x >= incMinX then -- 1755
				clickDelta = 1 -- 1757
			end -- 1757
		end -- 1757
		if applyDelta(rowId, clickDelta) then -- 1757
			return true -- 1761
		end -- 1761
		self:resetInput() -- 1763
		return false -- 1764
	end -- 1764
	if frame.keys.left or frame.prevTab then -- 1764
		local id = rows[self.settingsSelected + 1].id -- 1767
		if id ~= "back" then -- 1767
			applyDelta(id, -1) -- 1769
			self:resetInput() -- 1770
		end -- 1770
		return false -- 1772
	end -- 1772
	if frame.keys.right or frame.nextTab then -- 1772
		local id = rows[self.settingsSelected + 1].id -- 1775
		if id ~= "back" then -- 1775
			applyDelta(id, 1) -- 1777
			self:resetInput() -- 1778
		end -- 1778
		return false -- 1780
	end -- 1780
	if frame.keys.confirm then -- 1780
		local id = rows[self.settingsSelected + 1].id -- 1783
		if applyDelta(id, target.id == "windows" and 2 or 1) then -- 1783
			return true -- 1785
		end -- 1785
		self:resetInput() -- 1787
		return false -- 1788
	end -- 1788
	return false -- 1790
end -- 1600
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1798
	if assistHintsEnabled == nil then -- 1798
		assistHintsEnabled = true -- 1809
	end -- 1809
	if safeUi == nil then -- 1809
		safeUi = ZERO_SAFE_INSETS -- 1811
	end -- 1811
	if isMaleRoguelike == nil then -- 1811
		isMaleRoguelike = false -- 1812
	end -- 1812
	if showLedgerEntry == nil then -- 1812
		showLedgerEntry = false -- 1813
	end -- 1813
	if canSaveSlots == nil then -- 1813
		canSaveSlots = false -- 1815
	end -- 1815
	self.time = self.time + dt -- 1817
	local frame = self:readFrame(input, uiScale, safeUi) -- 1818
	if self.unsavedExit ~= nil then -- 1818
		return self:drawUnsavedExit( -- 1821
			self.unsavedExit, -- 1821
			frame, -- 1821
			uiDraw, -- 1821
			uiInkDraw, -- 1821
			uiArt, -- 1821
			texts, -- 1821
			w, -- 1821
			h -- 1821
		) -- 1821
	end -- 1821
	if self.pauseShowControls then -- 1821
		local ctrlAct = self:drawControls( -- 1825
			frame, -- 1825
			uiDraw, -- 1825
			uiInkDraw, -- 1825
			uiArt, -- 1825
			uiGlow, -- 1825
			texts, -- 1825
			w, -- 1825
			h, -- 1825
			"返回暂停" -- 1825
		) -- 1825
		if ctrlAct.type == "backTitle" then -- 1825
			self.pauseShowControls = false -- 1827
			self:resetInput() -- 1828
		end -- 1828
		return {type = "none"} -- 1830
	end -- 1830
	if self.pauseShowSettings then -- 1830
		if self:drawPauseSettings( -- 1830
			frame, -- 1834
			input, -- 1834
			uiDraw, -- 1834
			uiInkDraw, -- 1834
			uiArt, -- 1834
			uiGlow, -- 1834
			texts, -- 1834
			w, -- 1834
			h -- 1834
		) then -- 1834
			self.pauseShowSettings = false -- 1835
			self:resetInput() -- 1836
		end -- 1836
		return {type = "none"} -- 1838
	end -- 1838
	if self.pauseShowSaves then -- 1838
		local saveAct = self:drawSavesPanel( -- 1842
			frame, -- 1842
			uiDraw, -- 1842
			uiInkDraw, -- 1842
			uiArt, -- 1842
			uiGlow, -- 1842
			texts, -- 1842
			w, -- 1842
			h, -- 1842
			true, -- 1842
			canSaveSlots -- 1842
		) -- 1842
		if saveAct.type == "backPause" then -- 1842
			self.pauseShowSaves = false -- 1844
			self:resetInput() -- 1845
			return {type = "none"} -- 1846
		end -- 1846
		if saveAct.type == "loadSlot" then -- 1846
			self.pauseShowSaves = false -- 1849
			return saveAct -- 1850
		end -- 1850
		return saveAct -- 1852
	end -- 1852
	if frame.back or frame.rightClick then -- 1852
		self.pauseShowControls = false -- 1856
		self.pauseShowSettings = false -- 1857
		self.pauseShowSaves = false -- 1858
		self:emitSound("pauseClose") -- 1859
		return {type = "resume"} -- 1860
	end -- 1860
	local allowFs = canToggleFullscreen() -- 1863
	local allowQuit = canQuitApp() -- 1864
	local pauseItems = __TS__ArrayFilter( -- 1865
		PAUSE_ITEMS, -- 1865
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1865
	) -- 1865
	if self.pauseSelected >= #pauseItems then -- 1865
		self.pauseSelected = 0 -- 1871
	end -- 1871
	uiDraw:drawRect( -- 1874
		Rect(0, 0, w, h), -- 1874
		Color(8, 10, 16, 102) -- 1874
	) -- 1874
	fillHGradRect( -- 1875
		uiDraw, -- 1875
		0, -- 1875
		0, -- 1875
		w * 0.27 + frame.safe.left, -- 1875
		h, -- 1875
		Color(9, 11, 18, 232), -- 1875
		Color(10, 13, 21, 198) -- 1875
	) -- 1875
	fillHGradRect( -- 1876
		uiDraw, -- 1876
		w * 0.27 + frame.safe.left, -- 1876
		0, -- 1876
		w * 0.21, -- 1876
		h, -- 1876
		Color(10, 13, 21, 198), -- 1876
		Color(10, 13, 21, 0) -- 1876
	) -- 1876
	local menuX = 110 + frame.safe.left * 0.6 -- 1878
	local veryCompact = #pauseItems >= 10 -- 1879
	local compact = #pauseItems > 8 -- 1880
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1881
	uiArt:tryPlace( -- 1882
		"ink_vstream", -- 1882
		"pause_vstream", -- 1882
		menuX - 32, -- 1882
		h * 0.5, -- 1882
		34, -- 1882
		h * 0.78, -- 1882
		{ -- 1882
			color = toColor(PALETTE.silkDim), -- 1883
			opacity = 0.48, -- 1883
			layer = 1 -- 1883
		} -- 1883
	) -- 1883
	drawMistCurve( -- 1885
		uiArt, -- 1885
		"pause_mist", -- 1885
		menuX + 118, -- 1885
		headY - 8, -- 1885
		290, -- 1885
		72, -- 1885
		PALETTE.jadeMist, -- 1885
		0.2, -- 1885
		-1 -- 1885
	) -- 1885
	texts:put( -- 1887
		"banner", -- 1887
		"暂歇", -- 1887
		menuX + 16, -- 1887
		headY, -- 1887
		toColor(PALETTE.textBright), -- 1887
		0, -- 1887
		0.5, -- 1887
		"Left", -- 1887
		10, -- 1887
		0.98, -- 1887
		0.1 -- 1887
	) -- 1887
	texts:put( -- 1888
		"xs", -- 1888
		"月夜暂驻 · 卷页留痕", -- 1888
		menuX + 18, -- 1888
		headY - 36, -- 1888
		toColor(PALETTE.textDim), -- 1888
		0, -- 1888
		0.5, -- 1888
		"Left", -- 1888
		2, -- 1888
		0.8, -- 1888
		0.08 -- 1888
	) -- 1888
	drawHairline( -- 1889
		uiInkDraw, -- 1889
		uiArt, -- 1889
		"pause_div", -- 1889
		menuX + 124, -- 1889
		headY - 56, -- 1889
		240, -- 1889
		PALETTE.silkDim, -- 1889
		0.58, -- 1889
		true, -- 1889
		2 -- 1889
	) -- 1889
	local rowStep = veryCompact and 37 or (compact and 42 or 46) -- 1891
	local rowH = veryCompact and 32 or (compact and 36 or 38) -- 1892
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1893
	local boxes = {} -- 1894
	local i = 0 -- 1895
	do -- 1895
		i = 0 -- 1896
		while i < #pauseItems do -- 1896
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1897
			i = i + 1 -- 1896
		end -- 1896
	end -- 1896
	local prevPauseSel = self.pauseSelected -- 1899
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1900
	if self.pauseSelected ~= prevPauseSel then -- 1900
		self:emitSound("hover") -- 1902
	end -- 1902
	do -- 1902
		i = 0 -- 1905
		while i < #pauseItems do -- 1905
			local iy = boxes[i + 1].y -- 1906
			local active = self.pauseSelected == i -- 1907
			local cy = iy + rowH * 0.5 -- 1908
			local shiftX = active and 10 or 0 -- 1909
			local item = pauseItems[i + 1] -- 1910
			local label = item.zh -- 1911
			if item.id == "retry" and isMaleRoguelike then -- 1911
				label = "重开本轮护送" -- 1913
			elseif item.id == "assist" then -- 1913
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1915
			elseif item.id == "fullscreen" then -- 1915
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1917
			elseif item.id == "settings" then -- 1917
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1919
			end -- 1919
			if active then -- 1919
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1923
				drawSilkRibbon( -- 1924
					uiDraw, -- 1924
					uiArt, -- 1924
					"pause_rib_" .. tostring(i), -- 1924
					menuX + 116, -- 1924
					cy, -- 1924
					282, -- 1924
					rowH, -- 1924
					PALETTE.rougeSoft, -- 1924
					0.54 * breathe, -- 1924
					0 -- 1924
				) -- 1924
				drawHairline( -- 1925
					uiInkDraw, -- 1925
					uiArt, -- 1925
					"pause_line_" .. tostring(i), -- 1925
					menuX + 106, -- 1925
					iy + 3, -- 1925
					210, -- 1925
					PALETTE.silkLine, -- 1925
					0.42 * breathe, -- 1925
					false, -- 1925
					2 -- 1925
				) -- 1925
				drawBlossomDot( -- 1926
					uiInkDraw, -- 1926
					uiArt, -- 1926
					"pause_dot_" .. tostring(i), -- 1926
					menuX + 12, -- 1926
					cy, -- 1926
					15, -- 1926
					PALETTE.rouge, -- 1926
					0.96, -- 1926
					4 -- 1926
				) -- 1926
				fillRadialGlow( -- 1927
					uiGlow, -- 1927
					menuX + 12, -- 1927
					cy, -- 1927
					22, -- 1927
					16, -- 1927
					toColor(PALETTE.rouge, 26 * breathe), -- 1927
					Color(182, 58, 56, 0), -- 1927
					10 -- 1927
				) -- 1927
			else -- 1927
				drawBlossomDot( -- 1929
					uiInkDraw, -- 1929
					uiArt, -- 1929
					"pause_dot_" .. tostring(i), -- 1929
					menuX + 12, -- 1929
					cy, -- 1929
					8, -- 1929
					PALETTE.silkDim, -- 1929
					0.4, -- 1929
					3 -- 1929
				) -- 1929
			end -- 1929
			texts:put( -- 1932
				compact and "sm" or "md", -- 1933
				label, -- 1934
				menuX + 32 + shiftX, -- 1935
				cy, -- 1936
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1937
				0, -- 1938
				0.5, -- 1939
				"Left", -- 1940
				active and 3.4 or 2.2, -- 1941
				active and 1 or 0.88, -- 1942
				0.1 -- 1943
			) -- 1943
			i = i + 1 -- 1905
		end -- 1905
	end -- 1905
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 1947
	texts:put( -- 1948
		"xs", -- 1948
		pauseFooter, -- 1948
		menuX + 12, -- 1948
		38 + frame.safe.bottom * 0.4, -- 1948
		toColor(PALETTE.textDim), -- 1948
		0, -- 1948
		0.5, -- 1948
		"Left", -- 1948
		1.2, -- 1948
		0.86, -- 1948
		0.08 -- 1948
	) -- 1948
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1950
	if hit >= 0 or frame.keys.confirm then -- 1950
		local idx = hit >= 0 and hit or self.pauseSelected -- 1952
		local id = pauseItems[idx + 1].id -- 1953
		if id == "controls" then -- 1953
			self.pauseShowControls = true -- 1955
			self:emitSound("confirm") -- 1956
			self:resetInput() -- 1957
			return {type = "none"} -- 1958
		end -- 1958
		if id == "settings" then -- 1958
			self:openPauseSettings() -- 1961
			self:emitSound("confirm") -- 1962
			return {type = "none"} -- 1963
		end -- 1963
		if id == "saves" then -- 1963
			self:openSaves(true) -- 1966
			self:emitSound("confirm") -- 1967
			return {type = "none"} -- 1968
		end -- 1968
		if id == "ledger" then -- 1968
			if onOpenLedger ~= nil then -- 1968
				onOpenLedger() -- 1972
			end -- 1972
			self.pauseShowControls = false -- 1974
			self.pauseShowSettings = false -- 1975
			self:emitSound("confirm") -- 1976
			return {type = "resume"} -- 1977
		end -- 1977
		if id == "assist" then -- 1977
			if onToggleAssist ~= nil then -- 1977
				onToggleAssist() -- 1981
			end -- 1981
			self:emitSound("toggle") -- 1983
			self:resetInput() -- 1984
			return {type = "none"} -- 1985
		end -- 1985
		if id == "fullscreen" then -- 1985
			self:emitSound("toggle") -- 1988
			self:resetInput() -- 1989
			return {type = "toggleFullscreen"} -- 1990
		end -- 1990
		self.pauseShowControls = false -- 1992
		self.pauseShowSettings = false -- 1993
		if id == "resume" then -- 1993
			self:emitSound("pauseClose") -- 1994
			return {type = "resume"} -- 1994
		end -- 1994
		if id == "retry" then -- 1994
			self:emitSound("confirm") -- 1995
			return {type = "retry"} -- 1995
		end -- 1995
		if id == "chapters" then -- 1995
			self:emitSound("confirm") -- 1996
			return {type = "openChapters"} -- 1996
		end -- 1996
		if id == "quit" then -- 1996
			self:emitSound("back") -- 1997
			return {type = "quit"} -- 1997
		end -- 1997
		self:emitSound("back") -- 1998
		return {type = "toTitle"} -- 1999
	end -- 1999
	return {type = "none"} -- 2001
end -- 1798
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2008
	if frame.back or frame.rightClick then -- 2008
		self:emitSound("back") -- 2019
		return {type = "backTitle"} -- 2020
	end -- 2020
	uiDraw:drawRect( -- 2024
		Rect(0, 0, w, h), -- 2024
		Color(7, 9, 15, 214) -- 2024
	) -- 2024
	local cx = w * 0.5 -- 2025
	local reunion = self.epilogueEnding == "reunion" -- 2026
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2027
	drawMistCurve( -- 2028
		uiArt, -- 2028
		"ep_mist", -- 2028
		cx, -- 2028
		h * 0.62, -- 2028
		620, -- 2028
		120, -- 2028
		accentCol, -- 2028
		0.2, -- 2028
		0 -- 2028
	) -- 2028
	fillRadialGlow( -- 2029
		uiGlow, -- 2029
		cx, -- 2029
		h * 0.68, -- 2029
		220, -- 2029
		140, -- 2029
		toColor(accentCol, 28), -- 2029
		Color(10, 14, 22, 0), -- 2029
		18 -- 2029
	) -- 2029
	local titleY = h * 0.72 -- 2032
	texts:put( -- 2033
		"title", -- 2033
		"向西守望", -- 2033
		cx - 18, -- 2033
		titleY, -- 2033
		toColor(PALETTE.textBright), -- 2033
		0.5, -- 2033
		0.5, -- 2033
		"Center", -- 2033
		12, -- 2033
		0.98, -- 2033
		0.12 -- 2033
	) -- 2033
	drawLoneSeal( -- 2034
		uiInkDraw, -- 2034
		uiArt, -- 2034
		texts, -- 2034
		"ep_seal", -- 2034
		cx + 148, -- 2034
		titleY - 2, -- 2034
		24, -- 2034
		46, -- 2034
		"守", -- 2034
		"望", -- 2034
		PALETTE.sealRed, -- 2034
		PALETTE.sealText, -- 2034
		0.94, -- 2034
		4 -- 2034
	) -- 2034
	drawHairline( -- 2035
		uiInkDraw, -- 2035
		uiArt, -- 2035
		"ep_div", -- 2035
		cx, -- 2035
		titleY - 46, -- 2035
		360, -- 2035
		PALETTE.silkDim, -- 2035
		0.62, -- 2035
		true, -- 2035
		2 -- 2035
	) -- 2035
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2037
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2038
	texts:put( -- 2041
		"md", -- 2041
		endingTitle, -- 2041
		cx, -- 2041
		titleY - 76, -- 2041
		toColor(PALETTE.amberCore), -- 2041
		0.5, -- 2041
		0.5, -- 2041
		"Center", -- 2041
		3.2, -- 2041
		0.96, -- 2041
		0.08 -- 2041
	) -- 2041
	texts:put( -- 2042
		"sm", -- 2042
		verse, -- 2042
		cx, -- 2042
		titleY - 114, -- 2042
		toColor(PALETTE.textMid), -- 2042
		0.5, -- 2042
		0.5, -- 2042
		"Center", -- 2042
		1, -- 2042
		0.92, -- 2042
		0.08 -- 2042
	) -- 2042
	if self.epilogueBothCleared then -- 2042
		drawSilkVeil( -- 2045
			uiDraw, -- 2045
			uiArt, -- 2045
			"ep_well_veil", -- 2045
			cx, -- 2045
			titleY - 152, -- 2045
			560, -- 2045
			30, -- 2045
			PALETTE.inkWarm, -- 2045
			0.68, -- 2045
			0 -- 2045
		) -- 2045
		texts:put( -- 2046
			"xs", -- 2046
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2046
			cx, -- 2046
			titleY - 152, -- 2046
			toColor(PALETTE.cyanCore), -- 2046
			0.5, -- 2046
			0.5, -- 2046
			"Center", -- 2046
			1, -- 2046
			0.9, -- 2046
			0.08 -- 2046
		) -- 2046
	end -- 2046
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2049
	local btnW = 286 -- 2054
	local btnH = 44 -- 2055
	local gap = 14 -- 2056
	local baseY = math.max(150, h * 0.34) -- 2057
	local boxes = {} -- 2058
	local i = 0 -- 2059
	do -- 2059
		i = 0 -- 2060
		while i < #items do -- 2060
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2061
			i = i + 1 -- 2060
		end -- 2060
	end -- 2060
	local prevEpSel = self.epilogueSelected -- 2063
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2064
	if self.epilogueSelected ~= prevEpSel then -- 2064
		self:emitSound("hover") -- 2066
	end -- 2066
	do -- 2066
		i = 0 -- 2069
		while i < #items do -- 2069
			local box = boxes[i + 1] -- 2070
			local active = self.epilogueSelected == i -- 2071
			local cy = box.y + box.height * 0.5 -- 2072
			if active then -- 2072
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2074
				drawSilkRibbon( -- 2075
					uiDraw, -- 2075
					uiArt, -- 2075
					"ep_rib_" .. tostring(i), -- 2075
					cx, -- 2075
					cy, -- 2075
					btnW + 24, -- 2075
					btnH, -- 2075
					PALETTE.rougeSoft, -- 2075
					0.62 * breathe, -- 2075
					0 -- 2075
				) -- 2075
				drawHairline( -- 2076
					uiInkDraw, -- 2076
					uiArt, -- 2076
					"ep_line_" .. tostring(i), -- 2076
					cx, -- 2076
					box.y + 3, -- 2076
					btnW - 44, -- 2076
					PALETTE.silkLine, -- 2076
					0.48 * breathe, -- 2076
					false, -- 2076
					2 -- 2076
				) -- 2076
				drawBlossomDot( -- 2077
					uiInkDraw, -- 2077
					uiArt, -- 2077
					"ep_dot_" .. tostring(i), -- 2077
					box.x + 22, -- 2077
					cy, -- 2077
					13, -- 2077
					PALETTE.rouge, -- 2077
					0.96, -- 2077
					4 -- 2077
				) -- 2077
			else -- 2077
				drawSilkVeil( -- 2079
					uiDraw, -- 2079
					uiArt, -- 2079
					"ep_idle_" .. tostring(i), -- 2079
					cx, -- 2079
					cy, -- 2079
					btnW, -- 2079
					btnH - 2, -- 2079
					PALETTE.inkWash, -- 2079
					0.58, -- 2079
					0 -- 2079
				) -- 2079
				drawBlossomDot( -- 2080
					uiInkDraw, -- 2080
					uiArt, -- 2080
					"ep_dot_" .. tostring(i), -- 2080
					box.x + 22, -- 2080
					cy, -- 2080
					8, -- 2080
					PALETTE.silkDim, -- 2080
					0.42, -- 2080
					3 -- 2080
				) -- 2080
			end -- 2080
			texts:put( -- 2082
				"sm", -- 2083
				items[i + 1].zh, -- 2084
				cx + 6, -- 2085
				cy, -- 2086
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2087
				0.5, -- 2088
				0.5, -- 2089
				"Center", -- 2090
				active and 2.6 or 1.6, -- 2091
				active and 1 or 0.88, -- 2092
				0.08 -- 2093
			) -- 2093
			i = i + 1 -- 2069
		end -- 2069
	end -- 2069
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2097
	texts:put( -- 2098
		"xs", -- 2098
		footer, -- 2098
		cx, -- 2098
		38 + frame.safe.bottom * 0.4, -- 2098
		toColor(PALETTE.textDim), -- 2098
		0.5, -- 2098
		0.5, -- 2098
		"Center", -- 2098
		1.2, -- 2098
		0.84, -- 2098
		0.08 -- 2098
	) -- 2098
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2100
	if hit >= 0 or frame.keys.confirm then -- 2100
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2102
		local id = items[idx + 1].id -- 2103
		if id == "history" then -- 2103
			self:emitSound("confirm") -- 2104
			return {type = "openHistory"} -- 2104
		end -- 2104
		if id == "replay" then -- 2104
			self:emitSound("start") -- 2105
			return {type = "replayStory"} -- 2105
		end -- 2105
		self:emitSound("back") -- 2106
		return {type = "backTitle"} -- 2107
	end -- 2107
	return {type = "none"} -- 2109
end -- 2008
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2116
	if frame.back or frame.rightClick then -- 2116
		self:emitSound("back") -- 2127
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2128
	end -- 2128
	local total = #HISTORY_CARDS -- 2131
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 then -- 2131
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2133
		self:emitSound("toggle") -- 2134
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 then -- 2134
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2136
		self:emitSound("toggle") -- 2137
	end -- 2137
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2139
	uiDraw:drawRect( -- 2141
		Rect(0, 0, w, h), -- 2141
		Color(7, 9, 15, 206) -- 2141
	) -- 2141
	local cx = w * 0.5 -- 2142
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2143
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2144
	local px = cx - pageW * 0.5 -- 2145
	local py = (h - pageH) * 0.5 + 14 -- 2146
	local midY = py + pageH * 0.5 -- 2147
	uiArt:tryPlace( -- 2149
		"ink_frame_mask", -- 2149
		"hist_shadow", -- 2149
		cx, -- 2149
		midY - 6, -- 2149
		pageW + 52, -- 2149
		pageH + 46, -- 2149
		{ -- 2149
			color = toColor(PALETTE.voidDark), -- 2150
			opacity = 0.84, -- 2150
			layer = -1 -- 2150
		} -- 2150
	) -- 2150
	if not uiArt:tryPlace( -- 2150
		"ink_song_paper", -- 2152
		"hist_paper", -- 2152
		cx, -- 2152
		midY, -- 2152
		pageW, -- 2152
		pageH, -- 2152
		{opacity = 0.98, layer = 1} -- 2152
	) then -- 2152
		uiDraw:drawRect( -- 2153
			Rect(px, py, pageW, pageH), -- 2153
			toColor(PALETTE.xuanPaper, 248), -- 2153
			1, -- 2153
			toColor(PALETTE.silkDim, 180) -- 2153
		) -- 2153
	end -- 2153
	fillRadialGlow( -- 2155
		uiGlow, -- 2155
		cx, -- 2155
		midY + 40, -- 2155
		260, -- 2155
		140, -- 2155
		Color(236, 224, 202, 16), -- 2155
		Color(236, 224, 202, 0), -- 2155
		14 -- 2155
	) -- 2155
	local inX = px + 42 -- 2158
	local inY = py + 32 -- 2159
	local inW = pageW - 84 -- 2160
	local inH = pageH - 64 -- 2161
	local redSilk = toColor(PALETTE.rouge, 118) -- 2162
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2163
	uiInkDraw:drawRect( -- 2164
		Rect(inX, inY, inW, inH), -- 2164
		Color(0, 0, 0, 0), -- 2164
		0.95, -- 2164
		redSilk -- 2164
	) -- 2164
	uiInkDraw:drawRect( -- 2165
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2165
		Color(0, 0, 0, 0), -- 2165
		0.55, -- 2165
		redSilkFaint -- 2165
	) -- 2165
	local headY = inY + inH - 30 -- 2168
	texts:put( -- 2169
		"md", -- 2169
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2169
		inX + 20, -- 2169
		headY, -- 2169
		toColor(PALETTE.xuanInk), -- 2169
		0, -- 2169
		0.5, -- 2169
		"Left", -- 2169
		2, -- 2169
		0.96, -- 2169
		0 -- 2169
	) -- 2169
	texts:put( -- 2170
		"xs", -- 2170
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2170
		inX + inW - 20, -- 2170
		headY, -- 2170
		toColor(PALETTE.rouge), -- 2170
		1, -- 2170
		0.5, -- 2170
		"Right", -- 2170
		1.8, -- 2170
		0.88, -- 2170
		0 -- 2170
	) -- 2170
	uiInkDraw:drawSegment( -- 2171
		Vec2(inX + 14, headY - 22), -- 2171
		Vec2(inX + inW - 14, headY - 22), -- 2171
		0.85, -- 2171
		redSilk -- 2171
	) -- 2171
	texts:put( -- 2174
		"xs", -- 2174
		card.subtitle, -- 2174
		inX + 20, -- 2174
		headY - 42, -- 2174
		toColor(PALETTE.xuanInkSub), -- 2174
		0, -- 2174
		0.5, -- 2174
		"Left", -- 2174
		1.4, -- 2174
		0.86, -- 2174
		0 -- 2174
	) -- 2174
	local function wrapZh(src, maxUnits) -- 2177
		local out = {} -- 2178
		local buf = "" -- 2179
		local units = 0 -- 2180
		local ci = 0 -- 2181
		while ci < #src do -- 2181
			local b = __TS__StringCharCodeAt(src, ci) -- 2183
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2184
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2185
			local u = b < 128 and 0.56 or 1.02 -- 2186
			if units + u > maxUnits and buf ~= "" then -- 2186
				out[#out + 1] = buf -- 2188
				buf = ch -- 2189
				units = u -- 2190
			else -- 2190
				buf = buf .. ch -- 2192
				units = units + u -- 2193
			end -- 2193
			ci = ci + step -- 2195
		end -- 2195
		if buf ~= "" then -- 2195
			out[#out + 1] = buf -- 2198
		end -- 2198
		return out -- 2200
	end -- 2177
	local charsPerLine = math.max( -- 2203
		24, -- 2203
		math.floor((inW - 44) / 20) -- 2203
	) -- 2203
	local cursorY = headY - 76 -- 2204
	local pi = 0 -- 2205
	do -- 2205
		pi = 0 -- 2206
		while pi < #card.paragraphs do -- 2206
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2207
			local li = 0 -- 2208
			do -- 2208
				li = 0 -- 2209
				while li < #lines do -- 2209
					texts:put( -- 2210
						"sm", -- 2210
						lines[li + 1], -- 2210
						inX + 22, -- 2210
						cursorY, -- 2210
						toColor(PALETTE.xuanInk), -- 2210
						0, -- 2210
						0.5, -- 2210
						"Left", -- 2210
						0.6, -- 2210
						0.94, -- 2210
						0 -- 2210
					) -- 2210
					cursorY = cursorY - 30 -- 2211
					li = li + 1 -- 2209
				end -- 2209
			end -- 2209
			cursorY = cursorY - 12 -- 2213
			pi = pi + 1 -- 2206
		end -- 2206
	end -- 2206
	local footY = inY + 26 -- 2217
	uiInkDraw:drawSegment( -- 2218
		Vec2(inX + 14, footY + 20), -- 2218
		Vec2(inX + inW - 14, footY + 20), -- 2218
		0.6, -- 2218
		redSilkFaint -- 2218
	) -- 2218
	texts:put( -- 2219
		"xs", -- 2219
		card.footnote, -- 2219
		inX + 20, -- 2219
		footY, -- 2219
		toColor(PALETTE.xuanInkSub), -- 2219
		0, -- 2219
		0.5, -- 2219
		"Left", -- 2219
		0.4, -- 2219
		0.84, -- 2219
		0 -- 2219
	) -- 2219
	local navY = math.max(30, py - 48) -- 2222
	local prevBox = Rect(cx - 290, navY, 132, 34) -- 2223
	local nextBox = Rect(cx + 158, navY, 132, 34) -- 2224
	local backBox = Rect(cx - 88, navY, 176, 34) -- 2225
	local function drawNavBtn(box, tag, label) -- 2227
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2228
		drawSilkVeil( -- 2229
			uiDraw, -- 2229
			uiArt, -- 2229
			"hist_btn_" .. tag, -- 2229
			box.x + box.width * 0.5, -- 2229
			box.y + box.height * 0.5, -- 2229
			box.width, -- 2229
			box.height, -- 2229
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2229
			hover and 0.86 or 0.72, -- 2229
			2 -- 2229
		) -- 2229
		texts:put( -- 2230
			"xs", -- 2230
			label, -- 2230
			box.x + box.width * 0.5, -- 2230
			box.y + box.height * 0.5, -- 2230
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2230
			0.5, -- 2230
			0.5, -- 2230
			"Center", -- 2230
			1.4, -- 2230
			0.94, -- 2230
			0.08 -- 2230
		) -- 2230
		return hover and frame.click -- 2231
	end -- 2227
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2227
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2235
		self:emitSound("toggle") -- 2236
	end -- 2236
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2236
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2239
		self:emitSound("toggle") -- 2240
	end -- 2240
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2240
		self:emitSound("back") -- 2243
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2244
	end -- 2244
	if frame.keys.confirm then -- 2244
		if self.historyCardIndex + 1 < total then -- 2244
			self.historyCardIndex = self.historyCardIndex + 1 -- 2249
			self:emitSound("toggle") -- 2250
		else -- 2250
			self:emitSound("back") -- 2252
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2253
		end -- 2253
	end -- 2253
	return {type = "none"} -- 2256
end -- 2116
return ____exports -- 2116