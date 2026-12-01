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
local ____save = require("Script.watch.save") -- 15
local formatPlayDuration = ____save.formatPlayDuration -- 18
local formatSavedAt = ____save.formatSavedAt -- 19
local listSaveSlots = ____save.listSaveSlots -- 20
local ____platform = require("Script.watch.platform") -- 22
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 24
local canQuitApp = ____platform.canQuitApp -- 25
local canToggleFullscreen = ____platform.canToggleFullscreen -- 26
local ____target = require("Script.watch.target") -- 28
local getActiveTarget = ____target.getActiveTarget -- 28
local ____dialogues = require("Script.watch.dialogues") -- 29
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS -- 29
local ____theme = require("Script.watch.fe.theme") -- 33
local PALETTE = ____theme.PALETTE -- 34
local drawBlossomDot = ____theme.drawBlossomDot -- 35
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 36
local drawHairline = ____theme.drawHairline -- 37
local drawLoneSeal = ____theme.drawLoneSeal -- 38
local drawMistCurve = ____theme.drawMistCurve -- 39
local drawSilkKeycap = ____theme.drawSilkKeycap -- 40
local drawSilkRibbon = ____theme.drawSilkRibbon -- 41
local drawSilkVeil = ____theme.drawSilkVeil -- 42
local fillHGradRect = ____theme.fillHGradRect -- 43
local fillRadialGlow = ____theme.fillRadialGlow -- 44
local fillVGradRect = ____theme.fillVGradRect -- 45
local themeOf = ____theme.themeOf -- 46
local toColor = ____theme.toColor -- 47
local visualTextWidth = ____theme.visualTextWidth -- 48
local TITLE_ITEMS = { -- 85
	{id = "start", zh = "开始游戏"}, -- 86
	{id = "chapters", zh = "选择章节"}, -- 87
	{id = "controls", zh = "操作说明"}, -- 88
	{id = "saves", zh = "读取存档"}, -- 89
	{id = "settings", zh = "游戏设置"}, -- 90
	{id = "quit", zh = "退出游戏"} -- 91
} -- 91
local CHAPTERS = (function() -- 106
	local out = {} -- 107
	local i = 0 -- 108
	do -- 108
		i = 0 -- 109
		while i < #ROOMS do -- 109
			do -- 109
				local room = ROOMS[i + 1] -- 110
				if room.key == "museum" or room.key == "street" or room.key == "checkpoint" then -- 110
					goto __continue4 -- 112
				end -- 112
				if room.key == "tower" then -- 112
					out[#out + 1] = { -- 115
						room = room, -- 116
						roomIndex = i, -- 117
						route = "child", -- 118
						titleOverride = "终章 · 北塔留灯", -- 119
						shortNameOverride = "北塔·留灯", -- 120
						lineTagOverride = "小满", -- 121
						whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。" -- 122
					} -- 122
					out[#out + 1] = { -- 124
						room = room, -- 125
						roomIndex = i, -- 126
						route = "soldier", -- 127
						titleOverride = "终章 · 北塔团圆", -- 128
						shortNameOverride = "北塔·团圆", -- 129
						lineTagOverride = "周戍", -- 130
						whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。" -- 131
					} -- 131
					goto __continue4 -- 133
				end -- 133
				out[#out + 1] = {room = room, roomIndex = i} -- 135
			end -- 135
			::__continue4:: -- 135
			i = i + 1 -- 109
		end -- 109
	end -- 109
	return out -- 137
end)() -- 106
local PAUSE_ITEMS = { -- 141
	{id = "resume", zh = "继续游戏"}, -- 142
	{id = "retry", zh = "重试检查点"}, -- 143
	{id = "controls", zh = "操作说明"}, -- 144
	{id = "assist", zh = "按键辅助：开"}, -- 145
	{id = "fullscreen", zh = "显示：窗口"}, -- 146
	{id = "chapters", zh = "选择章节"}, -- 147
	{id = "title", zh = "返回标题"}, -- 148
	{id = "quit", zh = "退出游戏"}, -- 149
	{id = "settings", zh = "操控设置"}, -- 150
	{id = "ledger", zh = "行军札记"}, -- 151
	{id = "saves", zh = "存取档案"} -- 152
} -- 152
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 155
local EPIGRAPH_RIGHT = { -- 156
	"城", -- 156
	"破", -- 156
	"那", -- 156
	"天", -- 156
	"", -- 156
	"他", -- 156
	"留", -- 156
	"下", -- 156
	"断", -- 156
	"后" -- 156
} -- 156
local EPIGRAPH_LEFT = { -- 157
	"她", -- 157
	"独", -- 157
	"自", -- 157
	"走", -- 157
	"向", -- 157
	"北", -- 157
	"塔" -- 157
} -- 157
local function hitIndex(boxes, pointer, inside) -- 184
	if not inside then -- 184
		return -1 -- 186
	end -- 186
	return __TS__ArrayFindIndex( -- 188
		boxes, -- 188
		function(____, box) return box:containsPoint(pointer) end -- 188
	) -- 188
end -- 184
____exports.MenuRenderer = __TS__Class() -- 191
local MenuRenderer = ____exports.MenuRenderer -- 191
MenuRenderer.name = "MenuRenderer" -- 191
function MenuRenderer.prototype.____constructor(self) -- 191
	self.selected = 0 -- 192
	self.chapterSelected = 0 -- 193
	self.pauseSelected = 0 -- 194
	self.settingsSelected = 0 -- 195
	self.saveSelected = 0 -- 196
	self.saveActionSelected = 0 -- 197
	self.epilogueSelected = 0 -- 198
	self.epilogueEnding = "lamp" -- 199
	self.epilogueBothCleared = false -- 200
	self.historyCardIndex = 0 -- 201
	self.historyFromEpilogue = false -- 202
	self.hasSession = false -- 204
	self.sessionLabel = "" -- 206
	self.saveSlots = {} -- 208
	self.controlsTab = "kbm" -- 214
	self.chaptersFromPause = false -- 230
	self.pauseShowControls = false -- 231
	self.pauseShowSettings = false -- 232
	self.pauseShowSaves = false -- 233
	self.unsavedExitSel = 1 -- 235
	self.titleConfirmNewGame = false -- 236
	self.titleConfirmSel = 1 -- 237
	self.saveConfirmKind = "" -- 238
	self.saveConfirmSlot = 1 -- 239
	self.saveConfirmSel = 1 -- 240
	self.controlsTabManual = false -- 241
	self.queuedKeys = {} -- 242
	self.queuedBack = false -- 243
	self.queuedSkip = false -- 244
	self.splashTime = 0 -- 245
	self.splashGuardT = 0 -- 246
	self.time = 0 -- 247
end -- 191
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 210
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 211
end -- 210
function MenuRenderer.prototype.emitSound(self, kind) -- 224
	if self.onUiSound ~= nil then -- 224
		self:onUiSound(kind) -- 226
	end -- 226
end -- 224
function MenuRenderer.prototype.resetSplash(self) -- 249
	self.splashTime = 0 -- 250
	self.splashGuardT = 0 -- 251
	self.queuedSkip = false -- 252
	self:resetInput() -- 253
end -- 249
function MenuRenderer.prototype.focusQuit(self, screen) -- 257
	if screen == "title" then -- 257
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 259
			TITLE_ITEMS, -- 261
			function(____, it) return it.id ~= "quit" end -- 261
		) -- 261
		local items = self.hasSession and ({ -- 262
			{id = "continue", zh = "继续游戏"}, -- 263
			table.unpack(baseItems) -- 263
		}) or baseItems -- 263
		local qIdx = __TS__ArrayFindIndex( -- 265
			items, -- 265
			function(____, it) return it.id == "quit" end -- 265
		) -- 265
		if qIdx >= 0 then -- 265
			self.selected = qIdx -- 267
		end -- 267
		self.titleConfirmNewGame = false -- 269
	elseif screen == "play" then -- 269
		self.unsavedExit = nil -- 271
		self.pauseShowControls = false -- 272
		self.pauseShowSettings = false -- 273
		self.pauseShowSaves = false -- 274
		self.saveConfirmKind = "" -- 275
		local allowFs = canToggleFullscreen() -- 276
		local allowQuit = canQuitApp() -- 277
		local pauseItems = __TS__ArrayFilter( -- 278
			PAUSE_ITEMS, -- 278
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 278
		) -- 278
		local qIdx = __TS__ArrayFindIndex( -- 283
			pauseItems, -- 283
			function(____, item) return item.id == "quit" end -- 283
		) -- 283
		if qIdx >= 0 then -- 283
			self.pauseSelected = qIdx -- 285
		end -- 285
	end -- 285
	self:resetInput() -- 288
end -- 257
function MenuRenderer.prototype.isShowingPauseControls(self) -- 291
	return self.pauseShowControls -- 292
end -- 291
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 295
	return self.pauseShowSettings -- 296
end -- 295
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 299
	return self.pauseShowSaves -- 300
end -- 299
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 303
	return self.titleConfirmNewGame -- 304
end -- 303
function MenuRenderer.prototype.refreshSaveSlots(self) -- 307
	self.saveSlots = listSaveSlots() -- 308
	local auto = self.saveSlots[1] -- 309
	self.hasSession = auto.exists -- 310
	self:setSessionRoomKey(auto.roomKey) -- 311
end -- 307
function MenuRenderer.prototype.openSaves(self, fromPause) -- 314
	if fromPause == nil then -- 314
		fromPause = false -- 314
	end -- 314
	self:refreshSaveSlots() -- 315
	self.saveSelected = fromPause and 1 or 0 -- 316
	self.saveActionSelected = 0 -- 317
	self.saveConfirmKind = "" -- 318
	self.saveConfirmSel = 1 -- 319
	self.pauseShowControls = false -- 320
	self.pauseShowSettings = false -- 321
	self.pauseShowSaves = fromPause -- 322
	self:resetInput() -- 323
end -- 314
function MenuRenderer.prototype.openSettings(self) -- 326
	self.settingsSelected = 0 -- 327
	self.titleConfirmNewGame = false -- 328
	self:resetInput() -- 329
end -- 326
function MenuRenderer.prototype.openPauseSettings(self) -- 332
	self.pauseShowControls = false -- 333
	self.pauseShowSaves = false -- 334
	self.pauseShowSettings = true -- 335
	self.settingsSelected = 0 -- 336
	self:resetInput() -- 337
end -- 332
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 340
	return self.chaptersFromPause -- 341
end -- 340
function MenuRenderer.prototype.openChapters(self, roomIndex) -- 344
	self.unsavedExit = nil -- 345
	self.chaptersFromPause = roomIndex ~= nil -- 346
	self.chapterSelected = math.max( -- 347
		0, -- 347
		__TS__ArrayFindIndex( -- 347
			CHAPTERS, -- 347
			function(____, chapter) return chapter.roomIndex == roomIndex end -- 347
		) -- 347
	) -- 347
	self.pauseShowControls = false -- 348
	self.pauseShowSettings = false -- 349
	self.pauseShowSaves = false -- 350
	self.titleConfirmNewGame = false -- 351
	self:resetInput() -- 352
end -- 344
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 355
	self.unsavedExit = action -- 356
	self.unsavedExitSel = 1 -- 357
	self:resetInput() -- 358
end -- 355
function MenuRenderer.prototype.openPause(self) -- 361
	self.unsavedExit = nil -- 362
	self.pauseSelected = 0 -- 363
	self.pauseShowControls = false -- 364
	self.pauseShowSettings = false -- 365
	self.pauseShowSaves = false -- 366
	self.saveConfirmKind = "" -- 367
	self:resetInput() -- 368
end -- 361
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 371
	if ending == nil then -- 371
		ending = "lamp" -- 371
	end -- 371
	if bothCleared == nil then -- 371
		bothCleared = false -- 371
	end -- 371
	self.epilogueEnding = ending -- 372
	self.epilogueBothCleared = bothCleared -- 373
	self.epilogueSelected = 0 -- 374
	self:resetInput() -- 375
end -- 371
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 378
	if fromEpilogue == nil then -- 378
		fromEpilogue = true -- 378
	end -- 378
	self.historyFromEpilogue = fromEpilogue -- 379
	self.historyCardIndex = 0 -- 380
	self:resetInput() -- 381
end -- 378
function MenuRenderer.prototype.triggerBack(self) -- 385
	self.queuedBack = true -- 386
end -- 385
function MenuRenderer.prototype.resetInput(self) -- 390
	self.queuedKeys = {} -- 391
	self.queuedBack = false -- 392
	self.queuedSkip = false -- 393
	self.controlsTabManual = false -- 394
end -- 390
function MenuRenderer.prototype.onKeyEvent(self, key) -- 398
	self.queuedSkip = true -- 399
	if key == "Up" or key == "W" then -- 399
		self.queuedKeys.up = true -- 401
	elseif key == "Down" or key == "S" then -- 401
		self.queuedKeys.down = true -- 403
	elseif key == "Left" or key == "A" then -- 403
		self.queuedKeys.left = true -- 405
	elseif key == "Right" or key == "D" then -- 405
		self.queuedKeys.right = true -- 407
	elseif key == "Return" or key == "Space" then -- 407
		self.queuedKeys.confirm = true -- 409
	elseif key == "Escape" then -- 409
		self.queuedBack = true -- 411
	end -- 411
end -- 398
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 415
	local queued = self.queuedKeys -- 416
	local guarded = self.splashGuardT > 0 -- 417
	local useUiPtr = input.uiInside or input.uiPressed -- 420
	local rawX = useUiPtr and input.uiX or input.mx -- 421
	local rawY = useUiPtr and input.uiY or input.my -- 422
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 423
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 424
	local ____useUiPtr_0 -- 425
	if useUiPtr then -- 425
		____useUiPtr_0 = input.uiInside -- 425
	else -- 425
		____useUiPtr_0 = input.inside -- 425
	end -- 425
	local inside = ____useUiPtr_0 -- 425
	local ____useUiPtr_1 -- 426
	if useUiPtr then -- 426
		____useUiPtr_1 = input.uiInside and input.uiPressed -- 426
	else -- 426
		____useUiPtr_1 = input.inside and input.fire.pressed -- 426
	end -- 426
	local click = ____useUiPtr_1 -- 426
	local touchMode = input:isTouchMode() -- 427
	local frame = { -- 429
		keys = { -- 430
			up = queued.up == true or input.navUp, -- 431
			down = queued.down == true or input.navDown, -- 432
			left = queued.left == true or input.navLeft, -- 433
			right = queued.right == true or input.navRight, -- 434
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 435
		}, -- 435
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 437
		prevTab = input.navPrevTab, -- 438
		nextTab = input.navNextTab, -- 439
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 440
		pointer = Vec2(rawX / scale, rawY / scale), -- 441
		inside = inside, -- 442
		click = not guarded and click, -- 443
		rightClick = not guarded and input.uiRightPressed, -- 444
		wheelY = input.uiWheelY, -- 445
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 446
		mode = input.inputMode, -- 447
		layout = input.gamepadLayout, -- 448
		safe = safe -- 449
	} -- 449
	self.queuedKeys = {} -- 451
	self.queuedBack = false -- 452
	self.queuedSkip = false -- 453
	return frame -- 454
end -- 415
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 457
	if allowWheel == nil then -- 457
		allowWheel = true -- 457
	end -- 457
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 458
	if frame.click and hit >= 0 then -- 458
		return hit -- 460
	end -- 460
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 460
		return (selected + #boxes - 1) % #boxes -- 463
	end -- 463
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 463
		return (selected + 1) % #boxes -- 466
	end -- 466
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 468
end -- 457
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 471
	if safeUi == nil then -- 471
		safeUi = ZERO_SAFE_INSETS -- 487
	end -- 487
	self.time = self.time + dt -- 489
	if self.splashGuardT > 0 then -- 489
		self.splashGuardT = math.max( -- 491
			0, -- 491
			self.splashGuardT - math.min( -- 491
				0.05, -- 491
				math.max(0, dt) -- 491
			) -- 491
		) -- 491
	end -- 491
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 493
	if screen ~= "splash" or splashDissolving then -- 493
		local artW = math.max(w, h * 16 / 9) -- 495
		local artH = artW * 9 / 16 -- 496
		if not backdropArt:tryPlace( -- 496
			"title_backdrop", -- 497
			"menu_landscape", -- 497
			w * 0.5, -- 497
			(h - artH) * 0.5, -- 497
			artW, -- 497
			artH -- 497
		) then -- 497
			stage:drawMenuBackdrop( -- 498
				bgDraw, -- 498
				bgGlow, -- 498
				w, -- 498
				h, -- 498
				self.time -- 498
			) -- 498
		end -- 498
	end -- 498
	local frame = self:readFrame(input, uiScale, safeUi) -- 502
	w = w / uiScale -- 503
	h = h / uiScale -- 504
	if screen == "splash" then -- 504
		return self:drawSplash( -- 507
			dt, -- 507
			frame, -- 507
			uiDraw, -- 507
			uiArt, -- 507
			texts, -- 507
			w, -- 507
			h -- 507
		) -- 507
	end -- 507
	if screen == "title" then -- 507
		return self:drawTitle( -- 510
			frame, -- 510
			uiDraw, -- 510
			uiInkDraw, -- 510
			uiArt, -- 510
			uiGlow, -- 510
			texts, -- 510
			w, -- 510
			h -- 510
		) -- 510
	end -- 510
	if screen == "chapters" then -- 510
		if self.unsavedExit ~= nil then -- 510
			return self:drawUnsavedExit( -- 514
				self.unsavedExit, -- 514
				frame, -- 514
				uiDraw, -- 514
				uiInkDraw, -- 514
				uiArt, -- 514
				texts, -- 514
				w, -- 514
				h -- 514
			) -- 514
		end -- 514
		return self:drawChapters( -- 516
			frame, -- 516
			uiDraw, -- 516
			uiInkDraw, -- 516
			uiArt, -- 516
			uiGlow, -- 516
			texts, -- 516
			w, -- 516
			h -- 516
		) -- 516
	end -- 516
	if screen == "saves" then -- 516
		return self:drawSavesPanel( -- 519
			frame, -- 519
			uiDraw, -- 519
			uiInkDraw, -- 519
			uiArt, -- 519
			uiGlow, -- 519
			texts, -- 519
			w, -- 519
			h, -- 519
			false, -- 519
			false -- 519
		) -- 519
	end -- 519
	if screen == "settings" then -- 519
		if self:drawPauseSettings( -- 519
			frame, -- 522
			input, -- 522
			uiDraw, -- 522
			uiInkDraw, -- 522
			uiArt, -- 522
			uiGlow, -- 522
			texts, -- 522
			w, -- 522
			h -- 522
		) then -- 522
			return {type = "backTitle"} -- 523
		end -- 523
		return {type = "none"} -- 525
	end -- 525
	if screen == "epilogue" then -- 525
		return self:drawEpilogue( -- 528
			frame, -- 528
			uiDraw, -- 528
			uiInkDraw, -- 528
			uiArt, -- 528
			uiGlow, -- 528
			texts, -- 528
			w, -- 528
			h -- 528
		) -- 528
	end -- 528
	if screen == "history" then -- 528
		return self:drawHistory( -- 531
			frame, -- 531
			uiDraw, -- 531
			uiInkDraw, -- 531
			uiArt, -- 531
			uiGlow, -- 531
			texts, -- 531
			w, -- 531
			h -- 531
		) -- 531
	end -- 531
	return self:drawControls( -- 533
		frame, -- 533
		uiDraw, -- 533
		uiInkDraw, -- 533
		uiArt, -- 533
		uiGlow, -- 533
		texts, -- 533
		w, -- 533
		h -- 533
	) -- 533
end -- 471
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 542
	local safeDt = math.min( -- 551
		0.1, -- 551
		math.max(0, dt) -- 551
	) -- 551
	self.splashTime = self.splashTime + safeDt -- 552
	local t = self.splashTime -- 553
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 555
	if wantSkip or t >= 4.65 then -- 555
		self.splashTime = 0 -- 557
		if wantSkip then -- 557
			self.splashGuardT = 0.18 -- 559
		end -- 559
		return {type = "splashDone"} -- 561
	end -- 561
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 564
	local bgR = t < 2.2 and 13 or 11 -- 565
	local bgG = t < 2.2 and 16 or 13 -- 566
	local bgB = t < 2.2 and 24 or 19 -- 567
	uiDraw:drawRect( -- 568
		Rect(0, 0, w, h), -- 568
		Color( -- 568
			bgR, -- 568
			bgG, -- 568
			bgB, -- 568
			math.floor(255 * fadeOutCurtain + 0.5) -- 568
		) -- 568
	) -- 568
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 570
		if localT <= 0 or localT >= endT then -- 570
			return 0 -- 571
		end -- 571
		if localT < fadeIn then -- 571
			local u = localT / fadeIn -- 573
			return u * u * (3 - 2 * u) -- 574
		end -- 574
		if localT <= holdEnd then -- 574
			return 1 -- 576
		end -- 576
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 577
		return 1 - u * u * (3 - 2 * u) -- 578
	end -- 570
	if t < 2.2 then -- 570
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 582
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 583
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 584
		if not uiArt:tryPlace( -- 584
			"brand_team_logo", -- 585
			"splash_team_logo", -- 585
			w * 0.5, -- 585
			h * 0.54, -- 585
			logoH * 2, -- 585
			logoH, -- 585
			{opacity = alpha, layer = 2} -- 585
		) then -- 585
			texts:put( -- 586
				"banner", -- 586
				"OUTSIDER", -- 586
				w * 0.5, -- 586
				h * 0.52, -- 586
				toColor(PALETTE.textBright), -- 586
				0.5, -- 586
				0.5, -- 586
				"Center", -- 586
				6, -- 586
				alpha, -- 586
				0 -- 586
			) -- 586
		end -- 586
		texts:put( -- 588
			"xs", -- 588
			"Powered by Dora SSR", -- 588
			w * 0.5, -- 588
			58 + frame.safe.bottom * 0.4, -- 588
			toColor(PALETTE.textDim), -- 588
			0.5, -- 588
			0.5, -- 588
			"Center", -- 588
			1.8, -- 588
			alpha * 0.62, -- 588
			0 -- 588
		) -- 588
	elseif t < 4.25 then -- 588
		local localT = t - 2.2 -- 590
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 591
		local sway = math.sin(localT * 1.1) * 8 -- 592
		drawMistCurve( -- 593
			uiArt, -- 593
			"splash_game_mist", -- 593
			w * 0.5 + sway, -- 593
			h * 0.46, -- 593
			560, -- 593
			110, -- 593
			PALETTE.jadeMist, -- 593
			0.16 * alpha, -- 593
			1 -- 593
		) -- 593
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 594
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 595
		if not uiArt:tryPlace( -- 595
			"brand_game_logo_h", -- 596
			"splash_game_logo", -- 596
			w * 0.5, -- 596
			h * 0.52, -- 596
			logoH * 2.4, -- 596
			logoH, -- 596
			{opacity = alpha, layer = 2} -- 596
		) then -- 596
			texts:put( -- 597
				"title", -- 597
				"向西守望", -- 597
				w * 0.5, -- 597
				h * 0.52, -- 597
				toColor(PALETTE.textBright), -- 597
				0.5, -- 597
				0.5, -- 597
				"Center", -- 597
				8, -- 597
				alpha, -- 597
				0 -- 597
			) -- 597
		end -- 597
	end -- 597
	if t >= 0.35 and t < 4.15 then -- 597
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 602
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 603
		texts:put( -- 604
			"xs", -- 604
			skipText, -- 604
			w - 48 - frame.safe.right * 0.6, -- 604
			36 + frame.safe.bottom * 0.4, -- 604
			toColor(PALETTE.textDim), -- 604
			1, -- 604
			0.5, -- 604
			"Right", -- 604
			1.4, -- 604
			hintA, -- 604
			0 -- 604
		) -- 604
	end -- 604
	return {type = "none"} -- 607
end -- 542
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 610
	fillHGradRect( -- 620
		uiDraw, -- 620
		0, -- 620
		0, -- 620
		w * 0.22 + frame.safe.left * 0.5, -- 620
		h, -- 620
		Color(9, 11, 18, 192), -- 620
		Color(9, 11, 18, 116) -- 620
	) -- 620
	fillHGradRect( -- 621
		uiDraw, -- 621
		w * 0.22 + frame.safe.left * 0.5, -- 621
		0, -- 621
		w * 0.28, -- 621
		h, -- 621
		Color(9, 11, 18, 116), -- 621
		Color(9, 11, 18, 0) -- 621
	) -- 621
	fillVGradRect( -- 622
		uiDraw, -- 622
		0, -- 622
		0, -- 622
		w, -- 622
		78, -- 622
		Color(8, 10, 16, 138), -- 622
		Color(8, 10, 16, 0) -- 622
	) -- 622
	local extraH = math.max(0, h - 720) -- 624
	local titleX = 148 + frame.safe.left * 0.6 -- 625
	local topY = h - 104 - frame.safe.top * 0.4 -- 626
	local charStep = 66 -- 627
	local sway = math.sin(self.time * 0.7) * 5 -- 628
	drawMistCurve( -- 629
		uiArt, -- 629
		"title_mist_wisp", -- 629
		titleX + 86 + sway, -- 629
		topY - 122, -- 629
		340, -- 629
		82, -- 629
		PALETTE.jadeMist, -- 629
		0.2, -- 629
		-1 -- 629
	) -- 629
	uiArt:tryPlace( -- 630
		"ink_petal_mist", -- 630
		"title_petals", -- 630
		titleX + 12, -- 630
		topY - 102, -- 630
		230, -- 630
		210, -- 630
		{ -- 630
			color = toColor(PALETTE.inkMist), -- 631
			opacity = 0.4, -- 631
			layer = -1 -- 631
		} -- 631
	) -- 631
	local placedBrandTitle = uiArt:tryPlace( -- 635
		"brand_game_logo_v", -- 635
		"title_brand_v", -- 635
		titleX + 22, -- 635
		topY - 106, -- 635
		240, -- 635
		304, -- 635
		{opacity = 0.98, layer = 3} -- 635
	) -- 635
	if not placedBrandTitle then -- 635
		uiArt:tryPlace( -- 639
			"ink_vstream", -- 639
			"title_vstream", -- 639
			titleX - 48, -- 639
			topY - 100, -- 639
			34, -- 639
			290, -- 639
			{ -- 639
				color = toColor(PALETTE.silkDim), -- 640
				opacity = 0.48, -- 640
				layer = 1 -- 640
			} -- 640
		) -- 640
		local c = 0 -- 642
		do -- 642
			c = 0 -- 643
			while c < #VERTICAL_TITLE do -- 643
				texts:put( -- 644
					"title", -- 645
					VERTICAL_TITLE[c + 1], -- 646
					titleX, -- 647
					topY - c * charStep, -- 648
					toColor(PALETTE.textBright), -- 649
					0.5, -- 650
					0.5, -- 651
					"Center", -- 652
					0, -- 653
					0.98, -- 654
					0.1, -- 655
					Color(8, 10, 16, 210) -- 656
				) -- 656
				c = c + 1 -- 643
			end -- 643
		end -- 643
		drawLoneSeal( -- 659
			uiInkDraw, -- 660
			uiArt, -- 661
			texts, -- 662
			"title_lone_seal", -- 663
			titleX + 46, -- 664
			topY - 3 * charStep + 8, -- 665
			26, -- 666
			52, -- 667
			"守", -- 668
			"望", -- 669
			PALETTE.sealRed, -- 670
			PALETTE.sealText, -- 671
			0.94, -- 672
			4 -- 673
		) -- 673
	end -- 673
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 678
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 679
	local poemStep = 22 -- 680
	local p = 0 -- 681
	do -- 681
		p = 0 -- 682
		while p < #EPIGRAPH_RIGHT do -- 682
			local ch = EPIGRAPH_RIGHT[p + 1] -- 683
			if ch ~= "" then -- 683
				texts:put( -- 685
					"xs", -- 685
					ch, -- 685
					colRightX, -- 685
					topY - 22 - p * poemStep, -- 685
					toColor(PALETTE.textMid), -- 685
					0.5, -- 685
					0.5, -- 685
					"Center", -- 685
					0, -- 685
					0.86, -- 685
					0.08 -- 685
				) -- 685
			end -- 685
			p = p + 1 -- 682
		end -- 682
	end -- 682
	do -- 682
		p = 0 -- 688
		while p < #EPIGRAPH_LEFT do -- 688
			texts:put( -- 689
				"xs", -- 689
				EPIGRAPH_LEFT[p + 1], -- 689
				colLeftX, -- 689
				topY - 68 - p * poemStep, -- 689
				toColor(PALETTE.amberCore), -- 689
				0.5, -- 689
				0.5, -- 689
				"Center", -- 689
				0, -- 689
				0.9, -- 689
				0.08 -- 689
			) -- 689
			p = p + 1 -- 688
		end -- 688
	end -- 688
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 693
		TITLE_ITEMS, -- 695
		function(____, it) return it.id ~= "quit" end -- 695
	) -- 695
	local items = self.hasSession and ({ -- 696
		{id = "continue", zh = "继续游戏"}, -- 697
		table.unpack(baseItems) -- 697
	}) or baseItems -- 697
	if self.selected >= #items then -- 697
		self.selected = 0 -- 700
	end -- 700
	local denseTitle = #items >= 6 -- 702
	local veryDenseTitle = #items >= 7 -- 703
	local menuX = 112 + frame.safe.left * 0.6 -- 704
	local btnW = 280 -- 705
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 706
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 707
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 708
	local boxes = {} -- 709
	local i = 0 -- 710
	do -- 710
		i = 0 -- 711
		while i < #items do -- 711
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 712
			i = i + 1 -- 711
		end -- 711
	end -- 711
	if not self.titleConfirmNewGame then -- 711
		local prevTitleSel = self.selected -- 716
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 717
		if self.selected ~= prevTitleSel then -- 717
			self:emitSound("hover") -- 719
		end -- 719
	end -- 719
	do -- 719
		i = 0 -- 723
		while i < #items do -- 723
			local by = boxes[i + 1].y -- 724
			local active = not self.titleConfirmNewGame and self.selected == i -- 725
			local cy = by + btnH * 0.5 -- 726
			local shiftX = active and 10 or 0 -- 727
			if active then -- 727
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 730
				drawSilkRibbon( -- 731
					uiDraw, -- 731
					uiArt, -- 731
					"title_rib_red_" .. tostring(i), -- 731
					menuX + 124, -- 731
					cy, -- 731
					290, -- 731
					btnH, -- 731
					PALETTE.rougeSoft, -- 731
					0.52 * breathe, -- 731
					0 -- 731
				) -- 731
				drawHairline( -- 732
					uiInkDraw, -- 732
					uiArt, -- 732
					"title_rib_line_" .. tostring(i), -- 732
					menuX + 114, -- 732
					by + 4, -- 732
					230, -- 732
					PALETTE.silkLine, -- 732
					0.42 * breathe, -- 732
					false, -- 732
					2 -- 732
				) -- 732
				drawBlossomDot( -- 733
					uiInkDraw, -- 733
					uiArt, -- 733
					"title_dot_" .. tostring(i), -- 733
					menuX + 14, -- 733
					cy, -- 733
					15, -- 733
					PALETTE.rouge, -- 733
					0.96, -- 733
					4 -- 733
				) -- 733
				fillRadialGlow( -- 734
					uiGlow, -- 734
					menuX + 14, -- 734
					cy, -- 734
					22, -- 734
					16, -- 734
					toColor(PALETTE.rouge, 28 * breathe), -- 734
					Color(182, 58, 56, 0), -- 734
					10 -- 734
				) -- 734
			else -- 734
				drawBlossomDot( -- 736
					uiInkDraw, -- 736
					uiArt, -- 736
					"title_dot_" .. tostring(i), -- 736
					menuX + 14, -- 736
					cy, -- 736
					8, -- 736
					PALETTE.silkDim, -- 736
					0.4, -- 736
					3 -- 736
				) -- 736
			end -- 736
			texts:put( -- 739
				veryDenseTitle and "sm" or "md", -- 740
				items[i + 1].zh, -- 741
				menuX + 34 + shiftX, -- 742
				cy, -- 743
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 744
				0, -- 745
				0.5, -- 746
				"Left", -- 747
				active and 4 or 2.6, -- 748
				active and 1 or 0.88, -- 749
				0.1 -- 750
			) -- 750
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 750
				texts:put( -- 753
					"xs", -- 754
					"· " .. self.sessionLabel, -- 755
					menuX + 168 + shiftX, -- 756
					cy, -- 757
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 758
					0, -- 759
					0.5, -- 760
					"Left", -- 761
					1.2, -- 762
					active and 0.92 or 0.72, -- 763
					0.08 -- 764
				) -- 764
			end -- 764
			i = i + 1 -- 723
		end -- 723
	end -- 723
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 769
	texts:put( -- 770
		"xs", -- 770
		titleHint, -- 770
		menuX + 12, -- 770
		34 + frame.safe.bottom * 0.45, -- 770
		toColor(PALETTE.textDim), -- 770
		0, -- 770
		0.5, -- 770
		"Left", -- 770
		1.4, -- 770
		0.88, -- 770
		0.08 -- 770
	) -- 770
	local badgeRight = w - frame.safe.right * 0.5 -- 773
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 774
	fillHGradRect( -- 775
		uiDraw, -- 775
		badgeRight - 270, -- 775
		0, -- 775
		270 + frame.safe.right * 0.5, -- 775
		86, -- 775
		Color(8, 10, 16, 0), -- 775
		Color(8, 10, 16, 204) -- 775
	) -- 775
	uiArt:tryPlace( -- 776
		"brand_team_badge", -- 776
		"title_team_badge", -- 776
		badgeRight - 118, -- 776
		badgeY, -- 776
		168, -- 776
		54, -- 776
		{opacity = 0.95, layer = 3} -- 776
	) -- 776
	if self.titleConfirmNewGame then -- 776
		local dlgRes = self:drawConfirmDialog( -- 781
			frame, -- 782
			uiDraw, -- 783
			uiInkDraw, -- 784
			uiArt, -- 785
			texts, -- 786
			w, -- 787
			h, -- 788
			"开启新旅程", -- 789
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 790
			"确认开始", -- 791
			"取消返回", -- 792
			self.titleConfirmSel, -- 793
			function(sel) -- 794
				self.titleConfirmSel = sel -- 795
			end -- 794
		) -- 794
		if dlgRes == "confirm" then -- 794
			self.titleConfirmNewGame = false -- 799
			self:emitSound("start") -- 800
			self:resetInput() -- 801
			return {type = "start"} -- 802
		end -- 802
		if dlgRes == "cancel" then -- 802
			self.titleConfirmNewGame = false -- 805
			self:emitSound("back") -- 806
			self:resetInput() -- 807
		end -- 807
		return {type = "none"} -- 809
	end -- 809
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 812
	if hit >= 0 or frame.keys.confirm then -- 812
		local idx = hit >= 0 and hit or self.selected -- 814
		local id = items[idx + 1].id -- 815
		if id == "continue" then -- 815
			self:emitSound("start") -- 816
			return {type = "continue"} -- 816
		end -- 816
		if id == "start" then -- 816
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 816
				self.titleConfirmNewGame = true -- 819
				self.titleConfirmSel = 1 -- 820
				self:emitSound("confirm") -- 821
				self:resetInput() -- 822
				return {type = "none"} -- 823
			end -- 823
			self:emitSound("start") -- 825
			return {type = "start"} -- 826
		end -- 826
		if id == "chapters" then -- 826
			self:emitSound("confirm") -- 828
			return {type = "openChapters"} -- 828
		end -- 828
		if id == "saves" then -- 828
			self:openSaves(false) -- 830
			self:emitSound("confirm") -- 831
			return {type = "openSaves"} -- 832
		end -- 832
		if id == "settings" then -- 832
			self:openSettings() -- 835
			self:emitSound("confirm") -- 836
			return {type = "openSettings"} -- 837
		end -- 837
		if id == "quit" then -- 837
			self:emitSound("back") -- 839
			return {type = "quit"} -- 839
		end -- 839
		self:emitSound("confirm") -- 840
		return {type = "openControls"} -- 841
	end -- 841
	return {type = "none"} -- 843
end -- 610
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 847
	if frame.back or frame.rightClick then -- 847
		return "cancel" -- 863
	end -- 863
	local dlgW = math.min(540, w - 120) -- 865
	local dlgH = 224 -- 866
	local dlgX = (w - dlgW) * 0.5 -- 867
	local dlgY = (h - dlgH) * 0.5 -- 868
	local btnW = 166 -- 869
	local btnH = 40 -- 870
	local btnGap = 28 -- 871
	local btnY = dlgY + 28 -- 872
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 873
	local btn1X = w * 0.5 + btnGap * 0.5 -- 874
	local boxes = { -- 875
		Rect(btn0X, btnY, btnW, btnH), -- 875
		Rect(btn1X, btnY, btnW, btnH) -- 875
	} -- 875
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 877
	local cur = selected -- 878
	if frame.click and hit >= 0 then -- 878
		cur = hit -- 880
	elseif frame.keys.left or frame.keys.up then -- 880
		cur = 0 -- 882
	elseif frame.keys.right or frame.keys.down then -- 882
		cur = 1 -- 884
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 884
		cur = hit -- 886
	end -- 886
	if cur ~= selected then -- 886
		setSelected(cur) -- 889
		self:emitSound("hover") -- 890
	end -- 890
	uiDraw:drawRect( -- 893
		Rect(0, 0, w, h), -- 893
		Color(6, 8, 14, 186) -- 893
	) -- 893
	uiDraw:drawRect( -- 894
		Rect(dlgX, dlgY, dlgW, dlgH), -- 894
		Color(14, 17, 26, 244) -- 894
	) -- 894
	drawFiligreeCorners( -- 895
		uiInkDraw, -- 895
		uiArt, -- 895
		"confirm_dlg_frame", -- 895
		dlgX, -- 895
		dlgY, -- 895
		dlgW, -- 895
		dlgH, -- 895
		PALETTE.silkLine, -- 895
		0.85, -- 895
		28, -- 895
		true, -- 895
		5 -- 895
	) -- 895
	texts:put( -- 896
		"lg", -- 896
		heading, -- 896
		w * 0.5, -- 896
		dlgY + dlgH - 44, -- 896
		toColor(PALETTE.textBright), -- 896
		0.5, -- 896
		0.5, -- 896
		"Center", -- 896
		3, -- 896
		0.98, -- 896
		0.1 -- 896
	) -- 896
	drawHairline( -- 897
		uiInkDraw, -- 897
		uiArt, -- 897
		"confirm_dlg_div", -- 897
		w * 0.5, -- 897
		dlgY + dlgH - 72, -- 897
		dlgW - 84, -- 897
		PALETTE.silkDim, -- 897
		0.56, -- 897
		true, -- 897
		4 -- 897
	) -- 897
	texts:put( -- 898
		"sm", -- 898
		message, -- 898
		w * 0.5, -- 898
		dlgY + dlgH - 110, -- 898
		toColor(PALETTE.textMid), -- 898
		0.5, -- 898
		0.5, -- 898
		"Center", -- 898
		0.8, -- 898
		0.94, -- 898
		0.08 -- 898
	) -- 898
	local labels = {confirmLabel, cancelLabel} -- 900
	local bi = 0 -- 901
	do -- 901
		bi = 0 -- 902
		while bi < 2 do -- 902
			local bx = boxes[bi + 1] -- 903
			local isSel = cur == bi -- 904
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 905
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 908
			uiInkDraw:drawRect( -- 911
				bx, -- 911
				fillCol, -- 911
				1.1, -- 911
				toColor(borderCol, isSel and 235 or 145) -- 911
			) -- 911
			texts:put( -- 912
				"sm", -- 913
				labels[bi + 1], -- 914
				bx.x + bx.width * 0.5, -- 915
				bx.y + bx.height * 0.5, -- 916
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 917
				0.5, -- 918
				0.5, -- 919
				"Center", -- 920
				2, -- 921
				isSel and 1 or 0.84, -- 922
				0.08 -- 923
			) -- 923
			bi = bi + 1 -- 902
		end -- 902
	end -- 902
	if frame.click and hit >= 0 or frame.keys.confirm then -- 902
		return cur == 0 and "confirm" or "cancel" -- 928
	end -- 928
	return "none" -- 930
end -- 847
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 933
	local label = "仍要返回标题" -- 937
	if action.type == "quit" then -- 937
		label = "仍要退出" -- 938
	end -- 938
	if action.type == "jump" then -- 938
		label = "仍要进入章节" -- 939
	end -- 939
	local decision = self:drawConfirmDialog( -- 940
		frame, -- 941
		uiDraw, -- 941
		uiInkDraw, -- 941
		uiArt, -- 941
		texts, -- 941
		w, -- 941
		h, -- 941
		"自动存档失败", -- 942
		"现在离开会丢失上次存档后的进度。", -- 942
		label, -- 942
		"留在游戏", -- 942
		self.unsavedExitSel, -- 943
		function(sel) -- 943
			self.unsavedExitSel = sel -- 943
		end -- 943
	) -- 943
	if decision ~= "none" then -- 943
		self.unsavedExit = nil -- 946
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 947
		self:resetInput() -- 948
	end -- 948
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 950
end -- 933
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 954
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 966
	if #self.saveSlots == 0 then -- 966
		self:refreshSaveSlots() -- 968
	end -- 968
	local slots = self.saveSlots -- 970
	if self.saveSelected >= #slots then -- 970
		self.saveSelected = 0 -- 972
	end -- 972
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 972
		self:emitSound("back") -- 976
		return backAction -- 977
	end -- 977
	uiDraw:drawRect( -- 980
		Rect(0, 0, w, h), -- 980
		Color(10, 12, 19, 208) -- 980
	) -- 980
	local marginX = math.max( -- 982
		96, -- 982
		56 + math.max(frame.safe.left, frame.safe.right) -- 982
	) -- 982
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 983
	texts:put( -- 984
		"lg", -- 984
		fromPause and "存取档案" or "读取存档", -- 984
		marginX, -- 984
		topHeadY, -- 984
		toColor(PALETTE.textBright), -- 984
		0, -- 984
		0.5, -- 984
		"Left", -- 984
		4, -- 984
		0.98, -- 984
		0.1 -- 984
	) -- 984
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "便携目录 saves/ · 支持自动存档与三处独立槽位" -- 985
	texts:put( -- 988
		"xs", -- 988
		subDesc, -- 988
		marginX + 168, -- 988
		topHeadY - 2, -- 988
		toColor(PALETTE.amberCore), -- 988
		0, -- 988
		0.5, -- 988
		"Left", -- 988
		1.2, -- 988
		0.86, -- 988
		0.08 -- 988
	) -- 988
	drawHairline( -- 989
		uiInkDraw, -- 989
		uiArt, -- 989
		"saves_top_line", -- 989
		w * 0.5, -- 989
		topHeadY - 30, -- 989
		w - marginX * 2, -- 989
		PALETTE.silkDim, -- 989
		0.6, -- 989
		true, -- 989
		2 -- 989
	) -- 989
	local panelW = math.min(880, w - marginX * 2) -- 991
	local panelX = (w - panelW) * 0.5 -- 992
	local cardH = 92 -- 993
	local cardGap = 16 -- 994
	local firstTop = topHeadY - 58 -- 995
	local cardBoxes = {} -- 996
	local i = 0 -- 997
	do -- 997
		i = 0 -- 998
		while i < #slots do -- 998
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 999
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1000
			i = i + 1 -- 998
		end -- 998
	end -- 998
	local function actionsForSlot(slot) -- 1003
		local acts = {} -- 1004
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1004
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1006
		end -- 1006
		if slot.exists then -- 1006
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1009
		end -- 1009
		if slot.status ~= "missing" then -- 1009
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1012
		end -- 1012
		return acts -- 1014
	end -- 1003
	if self.saveConfirmKind == "" then -- 1003
		local prevSel = self.saveSelected -- 1018
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1019
		if self.saveSelected ~= prevSel then -- 1019
			self.saveActionSelected = 0 -- 1021
			self:emitSound("hover") -- 1022
		end -- 1022
	end -- 1022
	local function slotTitleOf(id) -- 1026
		if id == "auto" then -- 1026
			return "自动存档" -- 1027
		end -- 1027
		if id == 1 then -- 1027
			return "档案一" -- 1028
		end -- 1028
		if id == 2 then -- 1028
			return "档案二" -- 1029
		end -- 1029
		return "档案三" -- 1030
	end -- 1026
	local activeActionBoxes = {} -- 1033
	local activeActions = {} -- 1034
	do -- 1034
		i = 0 -- 1036
		while i < #slots do -- 1036
			local slot = slots[i + 1] -- 1037
			local box = cardBoxes[i + 1] -- 1038
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1039
			local acts = actionsForSlot(slot) -- 1040
			if self.saveSelected == i then -- 1040
				activeActions = acts -- 1042
				if self.saveActionSelected >= #acts then -- 1042
					self.saveActionSelected = 0 -- 1044
				end -- 1044
			end -- 1044
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1048
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1049
			uiInkDraw:drawRect( -- 1050
				box, -- 1050
				cardBg, -- 1050
				active and 1.3 or 0.8, -- 1050
				toColor(cardBorder, active and 225 or 120) -- 1050
			) -- 1050
			if active then -- 1050
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1052
				drawSilkRibbon( -- 1053
					uiDraw, -- 1053
					uiArt, -- 1053
					"save_rib_" .. tostring(i), -- 1053
					panelX + panelW * 0.5, -- 1053
					box.y + box.height * 0.5, -- 1053
					panelW + 10, -- 1053
					box.height - 6, -- 1053
					PALETTE.rougeSoft, -- 1053
					0.24 * breathe, -- 1053
					0 -- 1053
				) -- 1053
				drawBlossomDot( -- 1054
					uiInkDraw, -- 1054
					uiArt, -- 1054
					"save_dot_" .. tostring(i), -- 1054
					box.x + 22, -- 1054
					box.y + box.height - 28, -- 1054
					13, -- 1054
					PALETTE.rouge, -- 1054
					0.96, -- 1054
					4 -- 1054
				) -- 1054
				fillRadialGlow( -- 1055
					uiGlow, -- 1055
					box.x + 22, -- 1055
					box.y + box.height - 28, -- 1055
					18, -- 1055
					14, -- 1055
					toColor(PALETTE.rouge, 24 * breathe), -- 1055
					Color(182, 58, 56, 0), -- 1055
					10 -- 1055
				) -- 1055
			else -- 1055
				drawBlossomDot( -- 1057
					uiInkDraw, -- 1057
					uiArt, -- 1057
					"save_dot_" .. tostring(i), -- 1057
					box.x + 22, -- 1057
					box.y + box.height - 28, -- 1057
					7, -- 1057
					PALETTE.silkDim, -- 1057
					0.48, -- 1057
					3 -- 1057
				) -- 1057
			end -- 1057
			local titleX = box.x + 44 -- 1060
			local titleY = box.y + box.height - 28 -- 1061
			texts:put( -- 1062
				"md", -- 1062
				slotTitleOf(slot.id), -- 1062
				titleX, -- 1062
				titleY, -- 1062
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1062
				0, -- 1062
				0.5, -- 1062
				"Left", -- 1062
				2.2, -- 1062
				active and 1 or 0.88, -- 1062
				0.08 -- 1062
			) -- 1062
			if slot.exists then -- 1062
				local rt = themeOf(slot.roomKey) -- 1065
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1066
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1067
				texts:put( -- 1068
					"sm", -- 1068
					chapTag, -- 1068
					titleX + 118, -- 1068
					titleY, -- 1068
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1068
					0, -- 1068
					0.5, -- 1068
					"Left", -- 1068
					1.4, -- 1068
					0.94, -- 1068
					0.08 -- 1068
				) -- 1068
				local parts = {} -- 1070
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1071
				local dur = formatPlayDuration(slot.playSeconds) -- 1072
				if dur ~= "" then -- 1072
					parts[#parts + 1] = "时长 " .. dur -- 1074
				end -- 1074
				local savedStr = formatSavedAt(slot.savedAt) -- 1076
				if savedStr ~= "" then -- 1076
					parts[#parts + 1] = "保存于 " .. savedStr -- 1078
				end -- 1078
				if slot.recovered then -- 1078
					parts[#parts + 1] = "备份恢复" -- 1081
				end -- 1081
				texts:put( -- 1083
					"xs", -- 1083
					table.concat(parts, "   ·   "), -- 1083
					titleX, -- 1083
					box.y + 26, -- 1083
					toColor(PALETTE.textDim), -- 1083
					0, -- 1083
					0.5, -- 1083
					"Left", -- 1083
					0.8, -- 1083
					0.88, -- 1083
					0.08 -- 1083
				) -- 1083
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1083
				texts:put( -- 1085
					"sm", -- 1085
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1085
					titleX + 118, -- 1085
					titleY, -- 1085
					toColor(PALETTE.rouge), -- 1085
					0, -- 1085
					0.5, -- 1085
					"Left", -- 1085
					1.4, -- 1085
					0.94, -- 1085
					0.08 -- 1085
				) -- 1085
				texts:put( -- 1086
					"xs", -- 1086
					slot.status == "unsupported" and "可用较新版本读取，或删除此档" or "可删除此档后重新保存", -- 1086
					titleX, -- 1086
					box.y + 26, -- 1086
					toColor(PALETTE.textDim), -- 1086
					0, -- 1086
					0.5, -- 1086
					"Left", -- 1086
					0.8, -- 1086
					0.82, -- 1086
					0.08 -- 1086
				) -- 1086
			else -- 1086
				texts:put( -- 1088
					"sm", -- 1088
					"空档", -- 1088
					titleX + 118, -- 1088
					titleY, -- 1088
					toColor(PALETTE.textDim), -- 1088
					0, -- 1088
					0.5, -- 1088
					"Left", -- 1088
					1.4, -- 1088
					0.72, -- 1088
					0.08 -- 1088
				) -- 1088
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and "按回车或点击右侧「存入此档」保存当前进度" or "游玩中可在暂歇菜单手动保存") -- 1089
				texts:put( -- 1092
					"xs", -- 1092
					emptyTip, -- 1092
					titleX, -- 1092
					box.y + 26, -- 1092
					toColor(PALETTE.textDim), -- 1092
					0, -- 1092
					0.5, -- 1092
					"Left", -- 1092
					0.8, -- 1092
					0.7, -- 1092
					0.08 -- 1092
				) -- 1092
			end -- 1092
			local btnW = 88 -- 1096
			local btnH = 30 -- 1097
			local btnGap = 8 -- 1098
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1099
			local actStartX = box.x + box.width - 18 - totalActW -- 1100
			local actY = box.y + (box.height - btnH) * 0.5 -- 1101
			local rowBtnBoxes = {} -- 1102
			local ai = 0 -- 1103
			do -- 1103
				ai = 0 -- 1104
				while ai < #acts do -- 1104
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1105
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1106
					local btnFocused = active and self.saveActionSelected == ai -- 1107
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1108
					local highlight = btnFocused or btnHover -- 1109
					local isDel = acts[ai + 1].id == "delete" -- 1110
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1111
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1114
					uiInkDraw:drawRect( -- 1117
						bx, -- 1117
						bg, -- 1117
						1, -- 1117
						toColor(bd, highlight and 235 or 135) -- 1117
					) -- 1117
					texts:put( -- 1118
						"xs", -- 1119
						acts[ai + 1].zh, -- 1120
						bx.x + bx.width * 0.5, -- 1121
						bx.y + bx.height * 0.5, -- 1122
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1123
						0.5, -- 1124
						0.5, -- 1125
						"Center", -- 1126
						0.8, -- 1127
						highlight and 1 or 0.86, -- 1128
						0.08 -- 1129
					) -- 1129
					ai = ai + 1 -- 1104
				end -- 1104
			end -- 1104
			if self.saveSelected == i then -- 1104
				activeActionBoxes = rowBtnBoxes -- 1133
			end -- 1133
			i = i + 1 -- 1036
		end -- 1036
	end -- 1036
	local backX = marginX -- 1137
	local backY = 38 + frame.safe.bottom * 0.45 -- 1138
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1139
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1140
	drawSilkKeycap( -- 1141
		uiInkDraw, -- 1141
		texts, -- 1141
		backX, -- 1141
		backY + 4, -- 1141
		52, -- 1141
		24, -- 1141
		"ESC", -- 1141
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1141
		0.92, -- 1141
		backHover -- 1141
	) -- 1141
	texts:put( -- 1142
		"sm", -- 1142
		fromPause and "返回暂停" or "返回标题", -- 1142
		backX + 64, -- 1142
		backY + 16, -- 1142
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1142
		0, -- 1142
		0.5, -- 1142
		"Left", -- 1142
		1.8, -- 1142
		0.9, -- 1142
		0.08 -- 1142
	) -- 1142
	texts:put( -- 1143
		"xs", -- 1143
		"上下选槽位   ·   左右选动作   ·   回车或点击确认", -- 1143
		w - marginX, -- 1143
		backY + 16, -- 1143
		toColor(PALETTE.textDim), -- 1143
		1, -- 1143
		0.5, -- 1143
		"Right", -- 1143
		1.2, -- 1143
		0.78, -- 1143
		0.08 -- 1143
	) -- 1143
	if self.saveConfirmKind ~= "" then -- 1143
		local isDel = self.saveConfirmKind == "delete" -- 1146
		local dlgRes = self:drawConfirmDialog( -- 1147
			frame, -- 1148
			uiDraw, -- 1149
			uiInkDraw, -- 1150
			uiArt, -- 1151
			texts, -- 1152
			w, -- 1153
			h, -- 1154
			isDel and "删除存档" or "覆盖存档", -- 1155
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1156
			isDel and "确认删除" or "确认覆盖", -- 1159
			"取消", -- 1160
			self.saveConfirmSel, -- 1161
			function(sel) -- 1162
				self.saveConfirmSel = sel -- 1163
			end -- 1162
		) -- 1162
		if dlgRes == "confirm" then -- 1162
			local kind = self.saveConfirmKind -- 1167
			local slotId = self.saveConfirmSlot -- 1168
			self.saveConfirmKind = "" -- 1169
			self:resetInput() -- 1170
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1171
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1172
		end -- 1172
		if dlgRes == "cancel" then -- 1172
			self.saveConfirmKind = "" -- 1175
			self:emitSound("back") -- 1176
			self:resetInput() -- 1177
		end -- 1177
		return {type = "none"} -- 1179
	end -- 1179
	if frame.click and backHover then -- 1179
		self:emitSound("back") -- 1183
		return backAction -- 1184
	end -- 1184
	if #activeActions > 0 then -- 1184
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1188
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1188
			self.saveActionSelected = hitAct -- 1190
			self:emitSound("hover") -- 1191
		end -- 1191
		if frame.keys.left then -- 1191
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1194
			self:emitSound("hover") -- 1195
		elseif frame.keys.right then -- 1195
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1197
			self:emitSound("hover") -- 1198
		end -- 1198
		local triggerIdx = -1 -- 1201
		if frame.click and hitAct >= 0 then -- 1201
			self.saveActionSelected = hitAct -- 1203
			triggerIdx = hitAct -- 1204
		elseif frame.keys.confirm then -- 1204
			triggerIdx = self.saveActionSelected -- 1206
		end -- 1206
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1206
			local chosen = activeActions[triggerIdx + 1] -- 1210
			local slot = slots[self.saveSelected + 1] -- 1211
			if chosen.id == "load" then -- 1211
				self:emitSound("start") -- 1213
				self:resetInput() -- 1214
				return {type = "loadSlot", slot = slot.id} -- 1215
			end -- 1215
			if chosen.id == "save" then -- 1215
				if slot.status ~= "missing" then -- 1215
					self.saveConfirmKind = "overwrite" -- 1219
					self.saveConfirmSlot = slot.id -- 1220
					self.saveConfirmSel = 1 -- 1221
					self:emitSound("confirm") -- 1222
					self:resetInput() -- 1223
					return {type = "none"} -- 1224
				end -- 1224
				self:emitSound("confirm") -- 1226
				self:resetInput() -- 1227
				return {type = "saveSlot", slot = slot.id} -- 1228
			end -- 1228
			if chosen.id == "delete" then -- 1228
				self.saveConfirmKind = "delete" -- 1231
				self.saveConfirmSlot = slot.id -- 1232
				self.saveConfirmSel = 1 -- 1233
				self:emitSound("confirm") -- 1234
				self:resetInput() -- 1235
				return {type = "none"} -- 1236
			end -- 1236
		end -- 1236
	end -- 1236
	return {type = "none"} -- 1241
end -- 954
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1244
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1254
	if frame.back or frame.rightClick then -- 1254
		self:emitSound("back") -- 1256
		return back -- 1257
	end -- 1257
	local extraH = math.max(0, h - 720) -- 1260
	local marginX = math.max( -- 1261
		96, -- 1261
		56 + math.max(frame.safe.left, frame.safe.right) -- 1261
	) -- 1261
	local splitTrack = #CHAPTERS > 8 -- 1262
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1263
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1264
	local rowGap = 68 -- 1265
	local trackX0 = marginX + 34 -- 1266
	local trackX1 = w - marginX - 34 -- 1267
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1268
	local stationBoxes = {} -- 1270
	local s = 0 -- 1271
	do -- 1271
		s = 0 -- 1272
		while s < #CHAPTERS do -- 1272
			local sx = trackX0 + s % perRow * stepX -- 1273
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1274
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1275
			s = s + 1 -- 1272
		end -- 1272
	end -- 1272
	local prevSelected = self.chapterSelected -- 1278
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1279
	local keys = frame.keys -- 1280
	if frame.click and hitStation >= 0 then -- 1280
		self.chapterSelected = hitStation -- 1282
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1282
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1284
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1285
	elseif keys.down and self.chapterSelected < perRow then -- 1285
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1287
	elseif keys.up and self.chapterSelected >= perRow then -- 1287
		self.chapterSelected = self.chapterSelected - perRow -- 1289
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1289
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1291
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1292
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1292
		self.chapterSelected = hitStation -- 1294
	end -- 1294
	if self.chapterSelected ~= prevSelected then -- 1294
		self:emitSound("hover") -- 1297
	end -- 1297
	uiDraw:drawRect( -- 1300
		Rect(0, 0, w, h), -- 1300
		Color(10, 12, 19, 198) -- 1300
	) -- 1300
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1302
	texts:put( -- 1303
		"banner", -- 1303
		"选择章节", -- 1303
		marginX, -- 1303
		topHeadY, -- 1303
		toColor(PALETTE.textBright), -- 1303
		0, -- 1303
		0.5, -- 1303
		"Left", -- 1303
		4.5, -- 1303
		0.96, -- 1303
		0.1 -- 1303
	) -- 1303
	drawHairline( -- 1304
		uiInkDraw, -- 1304
		uiArt, -- 1304
		"chap_top_line", -- 1304
		w * 0.5, -- 1304
		topHeadY - 34, -- 1304
		w - marginX * 2, -- 1304
		PALETTE.silkDim, -- 1304
		0.6, -- 1304
		true, -- 1304
		2 -- 1304
	) -- 1304
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1306
	local activeRoom = activeEntry.room -- 1307
	local theme = themeOf(activeRoom.key) -- 1308
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1309
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1310
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1311
	local winX = marginX -- 1312
	local winY = 266 + extraH * 0.44 -- 1313
	local winW = math.min( -- 1314
		520, -- 1314
		math.max(360, (w - marginX * 2) * 0.46) -- 1314
	) -- 1314
	local winH = 296 -- 1315
	local winBox = Rect(winX, winY, winW, winH) -- 1316
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1317
	uiArt:tryPlace( -- 1319
		"ink_frame_mask", -- 1319
		"chap_win_shadow", -- 1319
		winX + winW * 0.5, -- 1319
		winY + winH * 0.5, -- 1319
		winW + 40, -- 1319
		winH + 34, -- 1319
		{ -- 1319
			color = toColor(PALETTE.inkVoid), -- 1320
			opacity = 0.88, -- 1320
			layer = -2 -- 1320
		} -- 1320
	) -- 1320
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1322
	uiArt:tryPlace( -- 1323
		bgSlot, -- 1323
		"chap_win_art", -- 1323
		winX + winW * 0.5, -- 1323
		winY + 4, -- 1323
		winW - 8, -- 1323
		winH - 8, -- 1323
		{opacity = 0.92, layer = -1} -- 1323
	) -- 1323
	fillVGradRect( -- 1326
		uiInkDraw, -- 1326
		winX, -- 1326
		winY, -- 1326
		winW, -- 1326
		56, -- 1326
		Color(10, 12, 19, 200), -- 1326
		Color(10, 12, 19, 0) -- 1326
	) -- 1326
	fillVGradRect( -- 1327
		uiInkDraw, -- 1327
		winX, -- 1327
		winY + winH - 36, -- 1327
		winW, -- 1327
		36, -- 1327
		Color(10, 12, 19, 0), -- 1327
		Color(10, 12, 19, 130) -- 1327
	) -- 1327
	fillHGradRect( -- 1328
		uiInkDraw, -- 1328
		winX, -- 1328
		winY, -- 1328
		34, -- 1328
		winH, -- 1328
		Color(10, 12, 19, 135), -- 1328
		Color(10, 12, 19, 0) -- 1328
	) -- 1328
	fillHGradRect( -- 1329
		uiInkDraw, -- 1329
		winX + winW - 34, -- 1329
		winY, -- 1329
		34, -- 1329
		winH, -- 1329
		Color(10, 12, 19, 0), -- 1329
		Color(10, 12, 19, 135) -- 1329
	) -- 1329
	drawFiligreeCorners( -- 1330
		uiInkDraw, -- 1330
		uiArt, -- 1330
		"chap_win_frame", -- 1330
		winX, -- 1330
		winY, -- 1330
		winW, -- 1330
		winH, -- 1330
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1330
		winHover and 0.92 or 0.72, -- 1330
		34, -- 1330
		true, -- 1330
		3 -- 1330
	) -- 1330
	texts:put( -- 1332
		"xs", -- 1332
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1332
		winX + 20, -- 1332
		winY + 22, -- 1332
		toColor(PALETTE.textMid), -- 1332
		0, -- 1332
		0.5, -- 1332
		"Left", -- 1332
		1.8, -- 1332
		0.9, -- 1332
		0.08 -- 1332
	) -- 1332
	local infoX = winX + winW + 40 -- 1334
	local infoW = math.max(240, w - marginX - infoX) -- 1335
	local infoCenterY = winY + winH * 0.5 -- 1336
	drawMistCurve( -- 1337
		uiArt, -- 1337
		"chap_info_mist", -- 1337
		infoX + infoW * 0.5, -- 1337
		infoCenterY + 36, -- 1337
		math.min(420, infoW + 24), -- 1337
		88, -- 1337
		theme.accent, -- 1337
		0.22, -- 1337
		-1 -- 1337
	) -- 1337
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1339
	texts:put( -- 1340
		"xs", -- 1340
		theme.volumeTagZh, -- 1340
		infoX, -- 1340
		winY + winH - 44, -- 1340
		toColor(volCol), -- 1340
		0, -- 1340
		0.5, -- 1340
		"Left", -- 1340
		2.8, -- 1340
		0.92, -- 1340
		0.08 -- 1340
	) -- 1340
	local sep = " · " -- 1342
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1343
	local titleY = winY + winH - 98 -- 1344
	if theme.backdropKey ~= nil then -- 1344
		texts:put( -- 1346
			"lg", -- 1346
			activeTitleZh, -- 1346
			infoX, -- 1346
			titleY, -- 1346
			toColor(PALETTE.textBright) -- 1346
		) -- 1346
	elseif sIdx > 0 then -- 1346
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1348
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1349
		local lw = visualTextWidth(leftPart, 40) -- 1350
		texts:put( -- 1351
			"banner", -- 1351
			leftPart, -- 1351
			infoX, -- 1351
			titleY, -- 1351
			toColor(PALETTE.textBright), -- 1351
			0, -- 1351
			0.5, -- 1351
			"Left", -- 1351
			2, -- 1351
			1, -- 1351
			0.1 -- 1351
		) -- 1351
		drawBlossomDot( -- 1352
			uiInkDraw, -- 1352
			uiArt, -- 1352
			"chap_title_dot", -- 1352
			infoX + lw + 16, -- 1352
			titleY - 2, -- 1352
			11, -- 1352
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1352
			0.9, -- 1352
			4 -- 1352
		) -- 1352
		texts:put( -- 1353
			"banner", -- 1353
			rightPart, -- 1353
			infoX + lw + 32, -- 1353
			titleY, -- 1353
			toColor(PALETTE.textBright), -- 1353
			0, -- 1353
			0.5, -- 1353
			"Left", -- 1353
			2, -- 1353
			1, -- 1353
			0.1 -- 1353
		) -- 1353
	else -- 1353
		texts:put( -- 1355
			"banner", -- 1355
			activeTitleZh, -- 1355
			infoX, -- 1355
			titleY, -- 1355
			toColor(PALETTE.textBright), -- 1355
			0, -- 1355
			0.5, -- 1355
			"Left", -- 1355
			2.4, -- 1355
			1, -- 1355
			0.1 -- 1355
		) -- 1355
	end -- 1355
	drawHairline( -- 1358
		uiInkDraw, -- 1358
		uiArt, -- 1358
		"chap_info_line", -- 1358
		infoX + math.min(185, infoW * 0.5), -- 1358
		titleY - 36, -- 1358
		math.min(370, infoW), -- 1358
		PALETTE.silkDim, -- 1358
		0.58, -- 1358
		false, -- 1358
		2 -- 1358
	) -- 1358
	texts:put( -- 1359
		"sm", -- 1359
		activeWhisper, -- 1359
		infoX, -- 1359
		titleY - 72, -- 1359
		toColor(PALETTE.textMid), -- 1359
		0, -- 1359
		0.5, -- 1359
		"Left", -- 1359
		0.8, -- 1359
		0.94, -- 1359
		0.08 -- 1359
	) -- 1359
	local goX = infoX -- 1361
	local goY = winY + 26 -- 1362
	local goW = 220 -- 1363
	local goH = 42 -- 1364
	local goBox = Rect(goX, goY, goW, goH) -- 1365
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1366
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1367
	drawSilkRibbon( -- 1368
		uiDraw, -- 1368
		uiArt, -- 1368
		"chap_go_rib", -- 1368
		goX + 106, -- 1368
		goY + 21, -- 1368
		250, -- 1368
		40, -- 1368
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1368
		(goHover and 0.68 or 0.46) * breathe, -- 1368
		0 -- 1368
	) -- 1368
	drawHairline( -- 1369
		uiInkDraw, -- 1369
		uiArt, -- 1369
		"chap_go_line", -- 1369
		goX + 94, -- 1369
		goY + 3, -- 1369
		196, -- 1369
		PALETTE.silkLine, -- 1369
		goHover and 0.68 or 0.4, -- 1369
		false, -- 1369
		2 -- 1369
	) -- 1369
	drawBlossomDot( -- 1370
		uiInkDraw, -- 1370
		uiArt, -- 1370
		"chap_go_dot", -- 1370
		goX + 14, -- 1370
		goY + 21, -- 1370
		14, -- 1370
		PALETTE.rouge, -- 1370
		0.96, -- 1370
		4 -- 1370
	) -- 1370
	texts:put( -- 1371
		"md", -- 1371
		"入此卷章", -- 1371
		goX + 34, -- 1371
		goY + 21, -- 1371
		toColor(PALETTE.textBright), -- 1371
		0, -- 1371
		0.5, -- 1371
		"Left", -- 1371
		3.8, -- 1371
		1, -- 1371
		0.1 -- 1371
	) -- 1371
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1372
	texts:put( -- 1373
		"xs", -- 1373
		chapConfirmTag, -- 1373
		goX + 156, -- 1373
		goY + 21, -- 1373
		toColor(PALETTE.textDim), -- 1373
		0, -- 1373
		0.5, -- 1373
		"Left", -- 1373
		1, -- 1373
		0.82, -- 1373
		0.08 -- 1373
	) -- 1373
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1375
	local veilH = splitTrack and 156 or 126 -- 1376
	drawSilkVeil( -- 1377
		uiDraw, -- 1377
		uiArt, -- 1377
		"chap_track_veil", -- 1377
		w * 0.5, -- 1377
		veilCenterY, -- 1377
		w - marginX * 1.1, -- 1377
		veilH, -- 1377
		PALETTE.inkWash, -- 1377
		0.72, -- 1377
		-2 -- 1377
	) -- 1377
	drawMistCurve( -- 1378
		uiArt, -- 1378
		"chap_track_mist", -- 1378
		w * 0.5, -- 1378
		trackY, -- 1378
		trackX1 - trackX0 + 160, -- 1378
		74, -- 1378
		PALETTE.inkMist, -- 1378
		0.62, -- 1378
		-1 -- 1378
	) -- 1378
	uiInkDraw:drawSegment( -- 1379
		Vec2(trackX0, trackY), -- 1379
		Vec2(trackX1, trackY), -- 1379
		0.9, -- 1379
		toColor(PALETTE.silkDim, 145) -- 1379
	) -- 1379
	if splitTrack then -- 1379
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1382
		uiInkDraw:drawSegment( -- 1383
			Vec2(trackX0, trackY - rowGap), -- 1383
			Vec2(lastX, trackY - rowGap), -- 1383
			0.9, -- 1383
			toColor(PALETTE.silkDim, 145) -- 1383
		) -- 1383
	else -- 1383
		local midDivX = trackX0 + stepX * 3.5 -- 1385
		uiInkDraw:drawSegment( -- 1386
			Vec2(midDivX, trackY - 12), -- 1386
			Vec2(midDivX, trackY + 12), -- 1386
			0.8, -- 1386
			toColor(PALETTE.silkDim, 120) -- 1386
		) -- 1386
		texts:put( -- 1387
			"xs", -- 1387
			"上卷 · 孤城护童", -- 1387
			trackX0 + stepX * 1.5, -- 1387
			trackY + 52, -- 1387
			toColor(PALETTE.cyan), -- 1387
			0.5, -- 1387
			0.5, -- 1387
			"Center", -- 1387
			2.2, -- 1387
			0.88, -- 1387
			0.08 -- 1387
		) -- 1387
		texts:put( -- 1388
			"xs", -- 1388
			"下卷 · 独赴北塔", -- 1388
			trackX0 + stepX * 5.5, -- 1388
			trackY + 52, -- 1388
			toColor(PALETTE.amber), -- 1388
			0.5, -- 1388
			0.5, -- 1388
			"Center", -- 1388
			2.2, -- 1388
			0.88, -- 1388
			0.08 -- 1388
		) -- 1388
	end -- 1388
	local i = 0 -- 1391
	do -- 1391
		i = 0 -- 1392
		while i < #CHAPTERS do -- 1392
			local box = stationBoxes[i + 1] -- 1393
			local sx = box.x + box.width * 0.5 -- 1394
			local sy = box.y + box.height * 0.5 -- 1395
			local entry = CHAPTERS[i + 1] -- 1396
			local rt = themeOf(entry.room.key) -- 1397
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1398
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1399
			local active = self.chapterSelected == i -- 1400
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1401
			if active then -- 1401
				fillRadialGlow( -- 1404
					uiGlow, -- 1404
					sx, -- 1404
					sy, -- 1404
					26, -- 1404
					26, -- 1404
					toColor(PALETTE.rouge, 36 * breathe), -- 1404
					Color(182, 58, 56, 0), -- 1404
					12 -- 1404
				) -- 1404
				uiArt:tryPlace( -- 1405
					"ink_enso_fine", -- 1405
					"chap_st_ring_" .. tostring(i), -- 1405
					sx, -- 1405
					sy, -- 1405
					32, -- 1405
					32, -- 1405
					{ -- 1405
						color = toColor(PALETTE.silkLine), -- 1406
						opacity = 0.78, -- 1406
						angle = self.time * 18, -- 1406
						layer = 3 -- 1406
					} -- 1406
				) -- 1406
				drawBlossomDot( -- 1408
					uiInkDraw, -- 1408
					uiArt, -- 1408
					"chap_st_dot_" .. tostring(i), -- 1408
					sx, -- 1408
					sy, -- 1408
					17, -- 1408
					PALETTE.rouge, -- 1408
					0.98, -- 1408
					4 -- 1408
				) -- 1408
			else -- 1408
				uiArt:tryPlace( -- 1410
					"ink_enso_fine", -- 1410
					"chap_st_ring_" .. tostring(i), -- 1410
					sx, -- 1410
					sy, -- 1410
					16, -- 1410
					16, -- 1410
					{ -- 1410
						color = toColor(nodeCol), -- 1411
						opacity = 0.62, -- 1411
						layer = 3 -- 1411
					} -- 1411
				) -- 1411
				drawBlossomDot( -- 1413
					uiInkDraw, -- 1413
					uiArt, -- 1413
					"chap_st_dot_" .. tostring(i), -- 1413
					sx, -- 1413
					sy, -- 1413
					7, -- 1413
					PALETTE.silkLine, -- 1413
					0.72, -- 1413
					4 -- 1413
				) -- 1413
			end -- 1413
			if not splitTrack then -- 1413
				texts:put( -- 1417
					"xs", -- 1417
					rt.numeralZh, -- 1417
					sx, -- 1417
					sy + 25, -- 1417
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1417
					0.5, -- 1417
					0.5, -- 1417
					"Center", -- 1417
					0, -- 1417
					active and 1 or 0.88, -- 1417
					0.08 -- 1417
				) -- 1417
			end -- 1417
			texts:put( -- 1419
				"xs", -- 1419
				entryShortName, -- 1419
				sx, -- 1419
				sy - 26, -- 1419
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1419
				0.5, -- 1419
				0.5, -- 1419
				"Center", -- 1419
				1, -- 1419
				active and 1 or 0.84, -- 1419
				0.08 -- 1419
			) -- 1419
			i = i + 1 -- 1392
		end -- 1392
	end -- 1392
	local backX = marginX -- 1422
	local backY = 40 + frame.safe.bottom * 0.45 -- 1423
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1424
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1425
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1426
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1427
	drawSilkKeycap( -- 1428
		uiInkDraw, -- 1428
		texts, -- 1428
		backX, -- 1428
		backY + 5, -- 1428
		48, -- 1428
		24, -- 1428
		chapBackTag, -- 1428
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1428
		0.92, -- 1428
		backHover -- 1428
	) -- 1428
	texts:put( -- 1429
		"sm", -- 1429
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1429
		backX + 60, -- 1429
		backY + 17, -- 1429
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1429
		0, -- 1429
		0.5, -- 1429
		"Left", -- 1429
		1.8, -- 1429
		0.9, -- 1429
		0.08 -- 1429
	) -- 1429
	texts:put( -- 1430
		"xs", -- 1430
		chapFooter, -- 1430
		w - marginX, -- 1430
		backY + 17, -- 1430
		toColor(PALETTE.textDim), -- 1430
		1, -- 1430
		0.5, -- 1430
		"Right", -- 1430
		1.2, -- 1430
		0.75, -- 1430
		0.08 -- 1430
	) -- 1430
	if frame.click and backHover then -- 1430
		self:emitSound("back") -- 1433
		return back -- 1434
	end -- 1434
	local ____temp_2 -- 1437
	if frame.mode == "touch" then -- 1437
		____temp_2 = hitStation >= 0 and hitStation == prevSelected -- 1438
	else -- 1438
		____temp_2 = hitStation >= 0 -- 1439
	end -- 1439
	local stationConfirmed = ____temp_2 -- 1437
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1437
		self:emitSound("start") -- 1441
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1442
	end -- 1442
	return {type = "none"} -- 1448
end -- 1244
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1452
	if backLabel == nil then -- 1452
		backLabel = "返回标题" -- 1461
	end -- 1461
	local target = getActiveTarget() -- 1463
	local tabs = target.controlsGuideTabs -- 1464
	local hasMultipleTabs = #tabs > 1 -- 1465
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1465
		tabs, -- 1466
		function(____, t) return t.mode == self.controlsTab end -- 1466
	) < 0 then -- 1466
		self.controlsTab = __TS__ArrayFindIndex( -- 1467
			tabs, -- 1467
			function(____, t) return t.mode == frame.mode end -- 1467
		) >= 0 and frame.mode or tabs[1].mode -- 1467
	end -- 1467
	local marginX = math.max( -- 1469
		96, -- 1469
		56 + math.max(frame.safe.left, frame.safe.right) -- 1469
	) -- 1469
	local tabW = 92 -- 1470
	local tabH = 28 -- 1471
	local tabGap = 10 -- 1472
	local tabBoxes = {} -- 1473
	local hitTab = -1 -- 1474
	if hasMultipleTabs then -- 1474
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1476
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1477
		local k = 0 -- 1478
		do -- 1478
			k = 0 -- 1479
			while k < #tabs do -- 1479
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1480
				k = k + 1 -- 1479
			end -- 1479
		end -- 1479
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1482
		if frame.click and hitTab >= 0 then -- 1482
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1482
				self:emitSound("toggle") -- 1485
			end -- 1485
			self.controlsTab = tabs[hitTab + 1].mode -- 1487
			self.controlsTabManual = true -- 1488
		elseif frame.keys.left or frame.prevTab then -- 1488
			local cur = __TS__ArrayFindIndex( -- 1490
				tabs, -- 1490
				function(____, t) return t.mode == self.controlsTab end -- 1490
			) -- 1490
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1491
			self.controlsTabManual = true -- 1492
			self:emitSound("toggle") -- 1493
		elseif frame.keys.right or frame.nextTab then -- 1493
			local cur = __TS__ArrayFindIndex( -- 1495
				tabs, -- 1495
				function(____, t) return t.mode == self.controlsTab end -- 1495
			) -- 1495
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1496
			self.controlsTabManual = true -- 1497
			self:emitSound("toggle") -- 1498
		end -- 1498
	end -- 1498
	local backX = marginX -- 1502
	local backY = 40 + frame.safe.bottom * 0.45 -- 1503
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1504
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1505
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1505
		self:emitSound("back") -- 1507
		return {type = "backTitle"} -- 1508
	end -- 1508
	uiDraw:drawRect( -- 1510
		Rect(0, 0, w, h), -- 1510
		Color(10, 12, 19, 204) -- 1510
	) -- 1510
	local guide = target:controlsGuideRows(self.controlsTab) -- 1512
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1513
	texts:put( -- 1514
		"banner", -- 1514
		"执器要诀", -- 1514
		marginX, -- 1514
		topHeadY, -- 1514
		toColor(PALETTE.textBright), -- 1514
		0, -- 1514
		0.5, -- 1514
		"Left", -- 1514
		4.5, -- 1514
		0.96, -- 1514
		0.1 -- 1514
	) -- 1514
	texts:put( -- 1515
		"xs", -- 1515
		guide.subtitle, -- 1515
		marginX + 196, -- 1515
		topHeadY - 4, -- 1515
		toColor(PALETTE.textDim), -- 1515
		0, -- 1515
		0.5, -- 1515
		"Left", -- 1515
		1.8, -- 1515
		0.85, -- 1515
		0.08 -- 1515
	) -- 1515
	drawHairline( -- 1516
		uiInkDraw, -- 1516
		uiArt, -- 1516
		"ctrl_top_line", -- 1516
		w * 0.5, -- 1516
		topHeadY - 34, -- 1516
		w - marginX * 2, -- 1516
		PALETTE.silkDim, -- 1516
		0.6, -- 1516
		true, -- 1516
		2 -- 1516
	) -- 1516
	if hasMultipleTabs then -- 1516
		local ti = 0 -- 1519
		do -- 1519
			ti = 0 -- 1520
			while ti < #tabBoxes do -- 1520
				local tb = tabBoxes[ti + 1] -- 1521
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1522
				local hoverTab = hitTab == ti -- 1523
				uiInkDraw:drawRect( -- 1524
					tb, -- 1525
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1526
					0.9, -- 1527
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1528
				) -- 1528
				texts:put( -- 1530
					"xs", -- 1531
					tabs[ti + 1].label, -- 1532
					tb.x + tb.width * 0.5, -- 1533
					tb.y + tb.height * 0.5, -- 1534
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1535
					0.5, -- 1536
					0.5, -- 1537
					"Center", -- 1538
					0.8, -- 1539
					activeTab and 0.98 or 0.82, -- 1540
					0.08 -- 1541
				) -- 1541
				ti = ti + 1 -- 1520
			end -- 1520
		end -- 1520
	end -- 1520
	local extraH = math.max(0, h - 720) -- 1546
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1547
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1548
	drawFiligreeCorners( -- 1549
		uiInkDraw, -- 1549
		uiArt, -- 1549
		"ctrl_outer", -- 1549
		marginX, -- 1549
		areaY, -- 1549
		w - marginX * 2, -- 1549
		areaH, -- 1549
		PALETTE.silkDim, -- 1549
		0.52, -- 1549
		34, -- 1549
		false, -- 1549
		2 -- 1549
	) -- 1549
	local midX = w * 0.5 -- 1551
	uiArt:tryPlace( -- 1552
		"ink_vstream", -- 1552
		"ctrl_mid_stream", -- 1552
		midX, -- 1552
		areaY + areaH * 0.5, -- 1552
		32, -- 1552
		areaH - 18, -- 1552
		{ -- 1552
			color = toColor(PALETTE.silkDim), -- 1553
			opacity = 0.52, -- 1553
			layer = 1 -- 1553
		} -- 1553
	) -- 1553
	drawBlossomDot( -- 1555
		uiInkDraw, -- 1555
		uiArt, -- 1555
		"ctrl_mid_dot", -- 1555
		midX, -- 1555
		areaY + areaH * 0.5, -- 1555
		11, -- 1555
		PALETTE.silkLine, -- 1555
		0.62, -- 1555
		3 -- 1555
	) -- 1555
	local leftColX = marginX + 34 -- 1557
	local colW = midX - leftColX - 42 -- 1558
	local headY = areaY + areaH - 34 -- 1559
	local rowStep = 52 + extraH * 0.08 -- 1560
	drawBlossomDot( -- 1562
		uiInkDraw, -- 1562
		uiArt, -- 1562
		"ctrl_l_dot", -- 1562
		leftColX + 8, -- 1562
		headY, -- 1562
		12, -- 1562
		PALETTE.cyan, -- 1562
		0.88, -- 1562
		3 -- 1562
	) -- 1562
	texts:put( -- 1563
		"md", -- 1563
		"周戍 · 护送与交锋", -- 1563
		leftColX + 26, -- 1563
		headY, -- 1563
		toColor(PALETTE.cyanCore), -- 1563
		0, -- 1563
		0.5, -- 1563
		"Left", -- 1563
		2.4, -- 1563
		0.98, -- 1563
		0.08 -- 1563
	) -- 1563
	drawHairline( -- 1564
		uiInkDraw, -- 1564
		uiArt, -- 1564
		"ctrl_l_line", -- 1564
		leftColX + colW * 0.5, -- 1564
		headY - 24, -- 1564
		colW, -- 1564
		PALETTE.cyanDim, -- 1564
		0.58, -- 1564
		false, -- 1564
		2 -- 1564
	) -- 1564
	local i = 0 -- 1566
	local keycapW = 160 -- 1567
	do -- 1567
		i = 0 -- 1568
		while i < #guide.soldierRows do -- 1568
			local ry = headY - 66 - i * rowStep -- 1569
			drawSilkKeycap( -- 1570
				uiInkDraw, -- 1570
				texts, -- 1570
				leftColX + 2, -- 1570
				ry - 13, -- 1570
				keycapW, -- 1570
				26, -- 1570
				guide.soldierRows[i + 1][1], -- 1570
				PALETTE.cyan, -- 1570
				0.92, -- 1570
				false -- 1570
			) -- 1570
			texts:put( -- 1571
				"sm", -- 1571
				guide.soldierRows[i + 1][2], -- 1571
				leftColX + keycapW + 16, -- 1571
				ry, -- 1571
				toColor(PALETTE.textBright), -- 1571
				0, -- 1571
				0.5, -- 1571
				"Left", -- 1571
				0.8, -- 1571
				0.92, -- 1571
				0.08 -- 1571
			) -- 1571
			i = i + 1 -- 1568
		end -- 1568
	end -- 1568
	local rightColX = midX + 44 -- 1574
	drawBlossomDot( -- 1575
		uiInkDraw, -- 1575
		uiArt, -- 1575
		"ctrl_r_dot", -- 1575
		rightColX + 8, -- 1575
		headY, -- 1575
		12, -- 1575
		PALETTE.amber, -- 1575
		0.88, -- 1575
		3 -- 1575
	) -- 1575
	texts:put( -- 1576
		"md", -- 1576
		"小满 · 潜行与寻路", -- 1576
		rightColX + 26, -- 1576
		headY, -- 1576
		toColor(PALETTE.amberCore), -- 1576
		0, -- 1576
		0.5, -- 1576
		"Left", -- 1576
		2.4, -- 1576
		0.98, -- 1576
		0.08 -- 1576
	) -- 1576
	drawHairline( -- 1577
		uiInkDraw, -- 1577
		uiArt, -- 1577
		"ctrl_r_line", -- 1577
		rightColX + colW * 0.5, -- 1577
		headY - 24, -- 1577
		colW, -- 1577
		PALETTE.amberDim, -- 1577
		0.58, -- 1577
		false, -- 1577
		2 -- 1577
	) -- 1577
	do -- 1577
		i = 0 -- 1579
		while i < #guide.childRows do -- 1579
			local ry = headY - 66 - i * rowStep -- 1580
			drawSilkKeycap( -- 1581
				uiInkDraw, -- 1581
				texts, -- 1581
				rightColX + 2, -- 1581
				ry - 13, -- 1581
				keycapW, -- 1581
				26, -- 1581
				guide.childRows[i + 1][1], -- 1581
				PALETTE.amber, -- 1581
				0.92, -- 1581
				false -- 1581
			) -- 1581
			texts:put( -- 1582
				"sm", -- 1582
				guide.childRows[i + 1][2], -- 1582
				rightColX + keycapW + 16, -- 1582
				ry, -- 1582
				toColor(PALETTE.textBright), -- 1582
				0, -- 1582
				0.5, -- 1582
				"Left", -- 1582
				0.8, -- 1582
				0.92, -- 1582
				0.08 -- 1582
			) -- 1582
			i = i + 1 -- 1579
		end -- 1579
	end -- 1579
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1585
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1588
	local keyW = frame.mode == "touch" and 76 or 110 -- 1589
	drawSilkKeycap( -- 1590
		uiInkDraw, -- 1590
		texts, -- 1590
		backX, -- 1590
		backY + 5, -- 1590
		keyW, -- 1590
		24, -- 1590
		ctrlBackKey, -- 1590
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1590
		0.92, -- 1590
		backHover -- 1590
	) -- 1590
	texts:put( -- 1591
		"sm", -- 1591
		backLabel, -- 1591
		backX + keyW + 12, -- 1591
		backY + 17, -- 1591
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1591
		0, -- 1591
		0.5, -- 1591
		"Left", -- 1591
		1.8, -- 1591
		0.92, -- 1591
		0.08 -- 1591
	) -- 1591
	texts:put( -- 1592
		"xs", -- 1592
		ctrlRightHint, -- 1592
		w - marginX, -- 1592
		backY + 17, -- 1592
		toColor(PALETTE.textDim), -- 1592
		1, -- 1592
		0.5, -- 1592
		"Right", -- 1592
		1.2, -- 1592
		0.78, -- 1592
		0.08 -- 1592
	) -- 1592
	return {type = "none"} -- 1594
end -- 1452
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1598
	if frame.back then -- 1598
		self:emitSound("back") -- 1610
		return true -- 1611
	end -- 1611
	local target = getActiveTarget() -- 1614
	local rows = target:settingsRows() -- 1615
	local s = input.settings -- 1616
	if self.settingsSelected >= #rows then -- 1616
		self.settingsSelected = 0 -- 1618
	end -- 1618
	uiDraw:drawRect( -- 1621
		Rect(0, 0, w, h), -- 1621
		Color(10, 12, 19, 206) -- 1621
	) -- 1621
	local marginX = math.max( -- 1623
		96, -- 1623
		56 + math.max(frame.safe.left, frame.safe.right) -- 1623
	) -- 1623
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1624
	texts:put( -- 1625
		"banner", -- 1625
		target:settingsHeaderTitle(), -- 1625
		marginX, -- 1625
		topHeadY, -- 1625
		toColor(PALETTE.textBright), -- 1625
		0, -- 1625
		0.5, -- 1625
		"Left", -- 1625
		4, -- 1625
		0.96, -- 1625
		0.1 -- 1625
	) -- 1625
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1626
	texts:put( -- 1627
		"xs", -- 1627
		curSummary, -- 1627
		marginX + 224, -- 1627
		topHeadY - 4, -- 1627
		toColor(PALETTE.amberCore), -- 1627
		0, -- 1627
		0.5, -- 1627
		"Left", -- 1627
		1.4, -- 1627
		0.88, -- 1627
		0.08 -- 1627
	) -- 1627
	drawHairline( -- 1628
		uiInkDraw, -- 1628
		uiArt, -- 1628
		"set_top_line", -- 1628
		w * 0.5, -- 1628
		topHeadY - 30, -- 1628
		w - marginX * 2, -- 1628
		PALETTE.silkDim, -- 1628
		0.6, -- 1628
		true, -- 1628
		2 -- 1628
	) -- 1628
	local panelW = math.min(760, w - marginX * 2) -- 1630
	local panelX = (w - panelW) * 0.5 -- 1631
	local rowH = 34 -- 1632
	local rowStep = #rows <= 6 and 48 or 39 -- 1633
	local firstY = topHeadY - 76 -- 1634
	local boxes = {} -- 1636
	local i = 0 -- 1637
	do -- 1637
		i = 0 -- 1638
		while i < #rows do -- 1638
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1639
			i = i + 1 -- 1638
		end -- 1638
	end -- 1638
	local decMinX = panelX + panelW - 196 -- 1641
	local incMinX = panelX + panelW - 92 -- 1642
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1643
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1644
	local prevSetSel = self.settingsSelected -- 1645
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1646
	if self.settingsSelected ~= prevSetSel then -- 1646
		self:emitSound("hover") -- 1648
	end -- 1648
	local function applyDelta(rowId, delta) -- 1651
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1652
		if res == "back" then -- 1652
			self:emitSound("back") -- 1654
			return true -- 1655
		end -- 1655
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1655
			self:onAudioSettingsChanged(input) -- 1658
		end -- 1658
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1658
			self:onAssistSettingsChanged(input) -- 1661
		end -- 1661
		if res == "display" then -- 1661
			if self.onToggleFullscreen ~= nil then -- 1661
				self:onToggleFullscreen() -- 1665
			elseif canToggleFullscreen() then -- 1665
				do -- 1665
					pcall(function() -- 1665
						App.fullScreen = not App.fullScreen -- 1668
					end) -- 1668
				end -- 1668
			end -- 1668
		end -- 1668
		if res ~= "none" then -- 1668
			self:emitSound("toggle") -- 1675
		end -- 1675
		return false -- 1677
	end -- 1651
	do -- 1651
		i = 0 -- 1680
		while i < #rows do -- 1680
			local row = rows[i + 1] -- 1681
			local box = boxes[i + 1] -- 1682
			local cy = box.y + box.height * 0.5 -- 1683
			local active = self.settingsSelected == i -- 1684
			if active then -- 1684
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1687
				drawSilkRibbon( -- 1688
					uiDraw, -- 1688
					uiArt, -- 1688
					"set_rib_" .. tostring(i), -- 1688
					panelX + panelW * 0.5, -- 1688
					cy, -- 1688
					panelW + 24, -- 1688
					rowH, -- 1688
					PALETTE.rougeSoft, -- 1688
					0.48 * breathe, -- 1688
					0 -- 1688
				) -- 1688
				drawHairline( -- 1689
					uiInkDraw, -- 1689
					uiArt, -- 1689
					"set_line_" .. tostring(i), -- 1689
					panelX + panelW * 0.5, -- 1689
					box.y + 3, -- 1689
					panelW - 24, -- 1689
					PALETTE.silkLine, -- 1689
					0.42 * breathe, -- 1689
					false, -- 1689
					2 -- 1689
				) -- 1689
				drawBlossomDot( -- 1690
					uiInkDraw, -- 1690
					uiArt, -- 1690
					"set_dot_" .. tostring(i), -- 1690
					panelX + 18, -- 1690
					cy, -- 1690
					14, -- 1690
					PALETTE.rouge, -- 1690
					0.96, -- 1690
					4 -- 1690
				) -- 1690
				fillRadialGlow( -- 1691
					uiGlow, -- 1691
					panelX + 18, -- 1691
					cy, -- 1691
					20, -- 1691
					14, -- 1691
					toColor(PALETTE.rouge, 24 * breathe), -- 1691
					Color(182, 58, 56, 0), -- 1691
					10 -- 1691
				) -- 1691
			else -- 1691
				drawBlossomDot( -- 1693
					uiInkDraw, -- 1693
					uiArt, -- 1693
					"set_dot_" .. tostring(i), -- 1693
					panelX + 18, -- 1693
					cy, -- 1693
					7, -- 1693
					PALETTE.silkDim, -- 1693
					0.42, -- 1693
					3 -- 1693
				) -- 1693
			end -- 1693
			texts:put( -- 1696
				"sm", -- 1697
				row.title, -- 1698
				panelX + 42, -- 1699
				cy, -- 1700
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1701
				0, -- 1702
				0.5, -- 1703
				"Left", -- 1704
				active and 2.4 or 1.6, -- 1705
				active and 1 or 0.88, -- 1706
				0.08 -- 1707
			) -- 1707
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1710
			if val ~= "" then -- 1710
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1712
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1713
				if hoverDec then -- 1713
					uiInkDraw:drawRect( -- 1715
						Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1715
						toColor(PALETTE.rougeSoft, 90), -- 1715
						0.8, -- 1715
						toColor(PALETTE.amberCore, 165) -- 1715
					) -- 1715
				elseif hoverInc then -- 1715
					uiInkDraw:drawRect( -- 1717
						Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1717
						toColor(PALETTE.rougeSoft, 90), -- 1717
						0.8, -- 1717
						toColor(PALETTE.amberCore, 165) -- 1717
					) -- 1717
				end -- 1717
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1719
				local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1720
				texts:put( -- 1721
					"sm", -- 1721
					decorated, -- 1721
					panelX + panelW - 24, -- 1721
					cy, -- 1721
					toColor(valCol), -- 1721
					1, -- 1721
					0.5, -- 1721
					"Right", -- 1721
					1, -- 1721
					active and 1 or 0.86, -- 1721
					0.08 -- 1721
				) -- 1721
			end -- 1721
			i = i + 1 -- 1680
		end -- 1680
	end -- 1680
	local backY = 40 + frame.safe.bottom * 0.45 -- 1725
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1726
	texts:put( -- 1727
		"xs", -- 1727
		hint, -- 1727
		w * 0.5, -- 1727
		backY + 14, -- 1727
		toColor(PALETTE.textDim), -- 1727
		0.5, -- 1727
		0.5, -- 1727
		"Center", -- 1727
		1.2, -- 1727
		0.84, -- 1727
		0.08 -- 1727
	) -- 1727
	if frame.rightClick then -- 1727
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1727
			self.settingsSelected = hoverRow -- 1731
			applyDelta(rows[hoverRow + 1].id, -1) -- 1732
			self:resetInput() -- 1733
			return false -- 1734
		end -- 1734
		self:emitSound("back") -- 1736
		return true -- 1737
	end -- 1737
	if wheelOnValueRow then -- 1737
		self.settingsSelected = hoverRow -- 1740
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1741
		self:resetInput() -- 1742
		return false -- 1743
	end -- 1743
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1746
	if hit >= 0 then -- 1746
		self.settingsSelected = hit -- 1748
		local rowId = rows[hit + 1].id -- 1749
		local clickDelta = target.id == "windows" and 2 or 1 -- 1750
		if rowId ~= "back" then -- 1750
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1750
				clickDelta = -1 -- 1753
			elseif frame.pointer.x >= incMinX then -- 1753
				clickDelta = 1 -- 1755
			end -- 1755
		end -- 1755
		if applyDelta(rowId, clickDelta) then -- 1755
			return true -- 1759
		end -- 1759
		self:resetInput() -- 1761
		return false -- 1762
	end -- 1762
	if frame.keys.left or frame.prevTab then -- 1762
		local id = rows[self.settingsSelected + 1].id -- 1765
		if id ~= "back" then -- 1765
			applyDelta(id, -1) -- 1767
			self:resetInput() -- 1768
		end -- 1768
		return false -- 1770
	end -- 1770
	if frame.keys.right or frame.nextTab then -- 1770
		local id = rows[self.settingsSelected + 1].id -- 1773
		if id ~= "back" then -- 1773
			applyDelta(id, 1) -- 1775
			self:resetInput() -- 1776
		end -- 1776
		return false -- 1778
	end -- 1778
	if frame.keys.confirm then -- 1778
		local id = rows[self.settingsSelected + 1].id -- 1781
		if applyDelta(id, target.id == "windows" and 2 or 1) then -- 1781
			return true -- 1783
		end -- 1783
		self:resetInput() -- 1785
		return false -- 1786
	end -- 1786
	return false -- 1788
end -- 1598
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1796
	if assistHintsEnabled == nil then -- 1796
		assistHintsEnabled = true -- 1807
	end -- 1807
	if safeUi == nil then -- 1807
		safeUi = ZERO_SAFE_INSETS -- 1809
	end -- 1809
	if isMaleRoguelike == nil then -- 1809
		isMaleRoguelike = false -- 1810
	end -- 1810
	if showLedgerEntry == nil then -- 1810
		showLedgerEntry = false -- 1811
	end -- 1811
	if canSaveSlots == nil then -- 1811
		canSaveSlots = false -- 1813
	end -- 1813
	self.time = self.time + dt -- 1815
	local frame = self:readFrame(input, uiScale, safeUi) -- 1816
	if self.unsavedExit ~= nil then -- 1816
		return self:drawUnsavedExit( -- 1819
			self.unsavedExit, -- 1819
			frame, -- 1819
			uiDraw, -- 1819
			uiInkDraw, -- 1819
			uiArt, -- 1819
			texts, -- 1819
			w, -- 1819
			h -- 1819
		) -- 1819
	end -- 1819
	if self.pauseShowControls then -- 1819
		local ctrlAct = self:drawControls( -- 1823
			frame, -- 1823
			uiDraw, -- 1823
			uiInkDraw, -- 1823
			uiArt, -- 1823
			uiGlow, -- 1823
			texts, -- 1823
			w, -- 1823
			h, -- 1823
			"返回暂停" -- 1823
		) -- 1823
		if ctrlAct.type == "backTitle" then -- 1823
			self.pauseShowControls = false -- 1825
			self:resetInput() -- 1826
		end -- 1826
		return {type = "none"} -- 1828
	end -- 1828
	if self.pauseShowSettings then -- 1828
		if self:drawPauseSettings( -- 1828
			frame, -- 1832
			input, -- 1832
			uiDraw, -- 1832
			uiInkDraw, -- 1832
			uiArt, -- 1832
			uiGlow, -- 1832
			texts, -- 1832
			w, -- 1832
			h -- 1832
		) then -- 1832
			self.pauseShowSettings = false -- 1833
			self:resetInput() -- 1834
		end -- 1834
		return {type = "none"} -- 1836
	end -- 1836
	if self.pauseShowSaves then -- 1836
		local saveAct = self:drawSavesPanel( -- 1840
			frame, -- 1840
			uiDraw, -- 1840
			uiInkDraw, -- 1840
			uiArt, -- 1840
			uiGlow, -- 1840
			texts, -- 1840
			w, -- 1840
			h, -- 1840
			true, -- 1840
			canSaveSlots -- 1840
		) -- 1840
		if saveAct.type == "backPause" then -- 1840
			self.pauseShowSaves = false -- 1842
			self:resetInput() -- 1843
			return {type = "none"} -- 1844
		end -- 1844
		if saveAct.type == "loadSlot" then -- 1844
			self.pauseShowSaves = false -- 1847
			return saveAct -- 1848
		end -- 1848
		return saveAct -- 1850
	end -- 1850
	if frame.back or frame.rightClick then -- 1850
		self.pauseShowControls = false -- 1854
		self.pauseShowSettings = false -- 1855
		self.pauseShowSaves = false -- 1856
		self:emitSound("pauseClose") -- 1857
		return {type = "resume"} -- 1858
	end -- 1858
	local allowFs = canToggleFullscreen() -- 1861
	local allowQuit = canQuitApp() -- 1862
	local pauseItems = __TS__ArrayFilter( -- 1863
		PAUSE_ITEMS, -- 1863
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1863
	) -- 1863
	if self.pauseSelected >= #pauseItems then -- 1863
		self.pauseSelected = 0 -- 1869
	end -- 1869
	uiDraw:drawRect( -- 1872
		Rect(0, 0, w, h), -- 1872
		Color(8, 10, 16, 102) -- 1872
	) -- 1872
	fillHGradRect( -- 1873
		uiDraw, -- 1873
		0, -- 1873
		0, -- 1873
		w * 0.27 + frame.safe.left, -- 1873
		h, -- 1873
		Color(9, 11, 18, 232), -- 1873
		Color(10, 13, 21, 198) -- 1873
	) -- 1873
	fillHGradRect( -- 1874
		uiDraw, -- 1874
		w * 0.27 + frame.safe.left, -- 1874
		0, -- 1874
		w * 0.21, -- 1874
		h, -- 1874
		Color(10, 13, 21, 198), -- 1874
		Color(10, 13, 21, 0) -- 1874
	) -- 1874
	local menuX = 110 + frame.safe.left * 0.6 -- 1876
	local veryCompact = #pauseItems >= 10 -- 1877
	local compact = #pauseItems > 8 -- 1878
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1879
	uiArt:tryPlace( -- 1880
		"ink_vstream", -- 1880
		"pause_vstream", -- 1880
		menuX - 32, -- 1880
		h * 0.5, -- 1880
		34, -- 1880
		h * 0.78, -- 1880
		{ -- 1880
			color = toColor(PALETTE.silkDim), -- 1881
			opacity = 0.48, -- 1881
			layer = 1 -- 1881
		} -- 1881
	) -- 1881
	drawMistCurve( -- 1883
		uiArt, -- 1883
		"pause_mist", -- 1883
		menuX + 118, -- 1883
		headY - 8, -- 1883
		290, -- 1883
		72, -- 1883
		PALETTE.jadeMist, -- 1883
		0.2, -- 1883
		-1 -- 1883
	) -- 1883
	texts:put( -- 1885
		"banner", -- 1885
		"暂歇", -- 1885
		menuX + 16, -- 1885
		headY, -- 1885
		toColor(PALETTE.textBright), -- 1885
		0, -- 1885
		0.5, -- 1885
		"Left", -- 1885
		10, -- 1885
		0.98, -- 1885
		0.1 -- 1885
	) -- 1885
	texts:put( -- 1886
		"xs", -- 1886
		"月夜暂驻 · 卷页留痕", -- 1886
		menuX + 18, -- 1886
		headY - 36, -- 1886
		toColor(PALETTE.textDim), -- 1886
		0, -- 1886
		0.5, -- 1886
		"Left", -- 1886
		2, -- 1886
		0.8, -- 1886
		0.08 -- 1886
	) -- 1886
	drawHairline( -- 1887
		uiInkDraw, -- 1887
		uiArt, -- 1887
		"pause_div", -- 1887
		menuX + 124, -- 1887
		headY - 56, -- 1887
		240, -- 1887
		PALETTE.silkDim, -- 1887
		0.58, -- 1887
		true, -- 1887
		2 -- 1887
	) -- 1887
	local rowStep = veryCompact and 37 or (compact and 42 or 46) -- 1889
	local rowH = veryCompact and 32 or (compact and 36 or 38) -- 1890
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1891
	local boxes = {} -- 1892
	local i = 0 -- 1893
	do -- 1893
		i = 0 -- 1894
		while i < #pauseItems do -- 1894
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1895
			i = i + 1 -- 1894
		end -- 1894
	end -- 1894
	local prevPauseSel = self.pauseSelected -- 1897
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1898
	if self.pauseSelected ~= prevPauseSel then -- 1898
		self:emitSound("hover") -- 1900
	end -- 1900
	do -- 1900
		i = 0 -- 1903
		while i < #pauseItems do -- 1903
			local iy = boxes[i + 1].y -- 1904
			local active = self.pauseSelected == i -- 1905
			local cy = iy + rowH * 0.5 -- 1906
			local shiftX = active and 10 or 0 -- 1907
			local item = pauseItems[i + 1] -- 1908
			local label = item.zh -- 1909
			if item.id == "retry" and isMaleRoguelike then -- 1909
				label = "重开本轮护送" -- 1911
			elseif item.id == "assist" then -- 1911
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1913
			elseif item.id == "fullscreen" then -- 1913
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1915
			elseif item.id == "settings" then -- 1915
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1917
			end -- 1917
			if active then -- 1917
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1921
				drawSilkRibbon( -- 1922
					uiDraw, -- 1922
					uiArt, -- 1922
					"pause_rib_" .. tostring(i), -- 1922
					menuX + 116, -- 1922
					cy, -- 1922
					282, -- 1922
					rowH, -- 1922
					PALETTE.rougeSoft, -- 1922
					0.54 * breathe, -- 1922
					0 -- 1922
				) -- 1922
				drawHairline( -- 1923
					uiInkDraw, -- 1923
					uiArt, -- 1923
					"pause_line_" .. tostring(i), -- 1923
					menuX + 106, -- 1923
					iy + 3, -- 1923
					210, -- 1923
					PALETTE.silkLine, -- 1923
					0.42 * breathe, -- 1923
					false, -- 1923
					2 -- 1923
				) -- 1923
				drawBlossomDot( -- 1924
					uiInkDraw, -- 1924
					uiArt, -- 1924
					"pause_dot_" .. tostring(i), -- 1924
					menuX + 12, -- 1924
					cy, -- 1924
					15, -- 1924
					PALETTE.rouge, -- 1924
					0.96, -- 1924
					4 -- 1924
				) -- 1924
				fillRadialGlow( -- 1925
					uiGlow, -- 1925
					menuX + 12, -- 1925
					cy, -- 1925
					22, -- 1925
					16, -- 1925
					toColor(PALETTE.rouge, 26 * breathe), -- 1925
					Color(182, 58, 56, 0), -- 1925
					10 -- 1925
				) -- 1925
			else -- 1925
				drawBlossomDot( -- 1927
					uiInkDraw, -- 1927
					uiArt, -- 1927
					"pause_dot_" .. tostring(i), -- 1927
					menuX + 12, -- 1927
					cy, -- 1927
					8, -- 1927
					PALETTE.silkDim, -- 1927
					0.4, -- 1927
					3 -- 1927
				) -- 1927
			end -- 1927
			texts:put( -- 1930
				compact and "sm" or "md", -- 1931
				label, -- 1932
				menuX + 32 + shiftX, -- 1933
				cy, -- 1934
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1935
				0, -- 1936
				0.5, -- 1937
				"Left", -- 1938
				active and 3.4 or 2.2, -- 1939
				active and 1 or 0.88, -- 1940
				0.1 -- 1941
			) -- 1941
			i = i + 1 -- 1903
		end -- 1903
	end -- 1903
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 1945
	texts:put( -- 1946
		"xs", -- 1946
		pauseFooter, -- 1946
		menuX + 12, -- 1946
		38 + frame.safe.bottom * 0.4, -- 1946
		toColor(PALETTE.textDim), -- 1946
		0, -- 1946
		0.5, -- 1946
		"Left", -- 1946
		1.2, -- 1946
		0.86, -- 1946
		0.08 -- 1946
	) -- 1946
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1948
	if hit >= 0 or frame.keys.confirm then -- 1948
		local idx = hit >= 0 and hit or self.pauseSelected -- 1950
		local id = pauseItems[idx + 1].id -- 1951
		if id == "controls" then -- 1951
			self.pauseShowControls = true -- 1953
			self:emitSound("confirm") -- 1954
			self:resetInput() -- 1955
			return {type = "none"} -- 1956
		end -- 1956
		if id == "settings" then -- 1956
			self:openPauseSettings() -- 1959
			self:emitSound("confirm") -- 1960
			return {type = "none"} -- 1961
		end -- 1961
		if id == "saves" then -- 1961
			self:openSaves(true) -- 1964
			self:emitSound("confirm") -- 1965
			return {type = "none"} -- 1966
		end -- 1966
		if id == "ledger" then -- 1966
			if onOpenLedger ~= nil then -- 1966
				onOpenLedger() -- 1970
			end -- 1970
			self.pauseShowControls = false -- 1972
			self.pauseShowSettings = false -- 1973
			self:emitSound("confirm") -- 1974
			return {type = "resume"} -- 1975
		end -- 1975
		if id == "assist" then -- 1975
			if onToggleAssist ~= nil then -- 1975
				onToggleAssist() -- 1979
			end -- 1979
			self:emitSound("toggle") -- 1981
			self:resetInput() -- 1982
			return {type = "none"} -- 1983
		end -- 1983
		if id == "fullscreen" then -- 1983
			self:emitSound("toggle") -- 1986
			self:resetInput() -- 1987
			return {type = "toggleFullscreen"} -- 1988
		end -- 1988
		self.pauseShowControls = false -- 1990
		self.pauseShowSettings = false -- 1991
		if id == "resume" then -- 1991
			self:emitSound("pauseClose") -- 1992
			return {type = "resume"} -- 1992
		end -- 1992
		if id == "retry" then -- 1992
			self:emitSound("confirm") -- 1993
			return {type = "retry"} -- 1993
		end -- 1993
		if id == "chapters" then -- 1993
			self:emitSound("confirm") -- 1994
			return {type = "openChapters"} -- 1994
		end -- 1994
		if id == "quit" then -- 1994
			self:emitSound("back") -- 1995
			return {type = "quit"} -- 1995
		end -- 1995
		self:emitSound("back") -- 1996
		return {type = "toTitle"} -- 1997
	end -- 1997
	return {type = "none"} -- 1999
end -- 1796
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2006
	if frame.back or frame.rightClick then -- 2006
		self:emitSound("back") -- 2017
		return {type = "backTitle"} -- 2018
	end -- 2018
	uiDraw:drawRect( -- 2022
		Rect(0, 0, w, h), -- 2022
		Color(7, 9, 15, 214) -- 2022
	) -- 2022
	local cx = w * 0.5 -- 2023
	local reunion = self.epilogueEnding == "reunion" -- 2024
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2025
	drawMistCurve( -- 2026
		uiArt, -- 2026
		"ep_mist", -- 2026
		cx, -- 2026
		h * 0.62, -- 2026
		620, -- 2026
		120, -- 2026
		accentCol, -- 2026
		0.2, -- 2026
		0 -- 2026
	) -- 2026
	fillRadialGlow( -- 2027
		uiGlow, -- 2027
		cx, -- 2027
		h * 0.68, -- 2027
		220, -- 2027
		140, -- 2027
		toColor(accentCol, 28), -- 2027
		Color(10, 14, 22, 0), -- 2027
		18 -- 2027
	) -- 2027
	local titleY = h * 0.72 -- 2030
	texts:put( -- 2031
		"title", -- 2031
		"向西守望", -- 2031
		cx - 18, -- 2031
		titleY, -- 2031
		toColor(PALETTE.textBright), -- 2031
		0.5, -- 2031
		0.5, -- 2031
		"Center", -- 2031
		12, -- 2031
		0.98, -- 2031
		0.12 -- 2031
	) -- 2031
	drawLoneSeal( -- 2032
		uiInkDraw, -- 2032
		uiArt, -- 2032
		texts, -- 2032
		"ep_seal", -- 2032
		cx + 148, -- 2032
		titleY - 2, -- 2032
		24, -- 2032
		46, -- 2032
		"守", -- 2032
		"望", -- 2032
		PALETTE.sealRed, -- 2032
		PALETTE.sealText, -- 2032
		0.94, -- 2032
		4 -- 2032
	) -- 2032
	drawHairline( -- 2033
		uiInkDraw, -- 2033
		uiArt, -- 2033
		"ep_div", -- 2033
		cx, -- 2033
		titleY - 46, -- 2033
		360, -- 2033
		PALETTE.silkDim, -- 2033
		0.62, -- 2033
		true, -- 2033
		2 -- 2033
	) -- 2033
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2035
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2036
	texts:put( -- 2039
		"md", -- 2039
		endingTitle, -- 2039
		cx, -- 2039
		titleY - 76, -- 2039
		toColor(PALETTE.amberCore), -- 2039
		0.5, -- 2039
		0.5, -- 2039
		"Center", -- 2039
		3.2, -- 2039
		0.96, -- 2039
		0.08 -- 2039
	) -- 2039
	texts:put( -- 2040
		"sm", -- 2040
		verse, -- 2040
		cx, -- 2040
		titleY - 114, -- 2040
		toColor(PALETTE.textMid), -- 2040
		0.5, -- 2040
		0.5, -- 2040
		"Center", -- 2040
		1, -- 2040
		0.92, -- 2040
		0.08 -- 2040
	) -- 2040
	if self.epilogueBothCleared then -- 2040
		drawSilkVeil( -- 2043
			uiDraw, -- 2043
			uiArt, -- 2043
			"ep_well_veil", -- 2043
			cx, -- 2043
			titleY - 152, -- 2043
			560, -- 2043
			30, -- 2043
			PALETTE.inkWarm, -- 2043
			0.68, -- 2043
			0 -- 2043
		) -- 2043
		texts:put( -- 2044
			"xs", -- 2044
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2044
			cx, -- 2044
			titleY - 152, -- 2044
			toColor(PALETTE.cyanCore), -- 2044
			0.5, -- 2044
			0.5, -- 2044
			"Center", -- 2044
			1, -- 2044
			0.9, -- 2044
			0.08 -- 2044
		) -- 2044
	end -- 2044
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2047
	local btnW = 286 -- 2052
	local btnH = 44 -- 2053
	local gap = 14 -- 2054
	local baseY = math.max(150, h * 0.34) -- 2055
	local boxes = {} -- 2056
	local i = 0 -- 2057
	do -- 2057
		i = 0 -- 2058
		while i < #items do -- 2058
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2059
			i = i + 1 -- 2058
		end -- 2058
	end -- 2058
	local prevEpSel = self.epilogueSelected -- 2061
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2062
	if self.epilogueSelected ~= prevEpSel then -- 2062
		self:emitSound("hover") -- 2064
	end -- 2064
	do -- 2064
		i = 0 -- 2067
		while i < #items do -- 2067
			local box = boxes[i + 1] -- 2068
			local active = self.epilogueSelected == i -- 2069
			local cy = box.y + box.height * 0.5 -- 2070
			if active then -- 2070
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2072
				drawSilkRibbon( -- 2073
					uiDraw, -- 2073
					uiArt, -- 2073
					"ep_rib_" .. tostring(i), -- 2073
					cx, -- 2073
					cy, -- 2073
					btnW + 24, -- 2073
					btnH, -- 2073
					PALETTE.rougeSoft, -- 2073
					0.62 * breathe, -- 2073
					0 -- 2073
				) -- 2073
				drawHairline( -- 2074
					uiInkDraw, -- 2074
					uiArt, -- 2074
					"ep_line_" .. tostring(i), -- 2074
					cx, -- 2074
					box.y + 3, -- 2074
					btnW - 44, -- 2074
					PALETTE.silkLine, -- 2074
					0.48 * breathe, -- 2074
					false, -- 2074
					2 -- 2074
				) -- 2074
				drawBlossomDot( -- 2075
					uiInkDraw, -- 2075
					uiArt, -- 2075
					"ep_dot_" .. tostring(i), -- 2075
					box.x + 22, -- 2075
					cy, -- 2075
					13, -- 2075
					PALETTE.rouge, -- 2075
					0.96, -- 2075
					4 -- 2075
				) -- 2075
			else -- 2075
				drawSilkVeil( -- 2077
					uiDraw, -- 2077
					uiArt, -- 2077
					"ep_idle_" .. tostring(i), -- 2077
					cx, -- 2077
					cy, -- 2077
					btnW, -- 2077
					btnH - 2, -- 2077
					PALETTE.inkWash, -- 2077
					0.58, -- 2077
					0 -- 2077
				) -- 2077
				drawBlossomDot( -- 2078
					uiInkDraw, -- 2078
					uiArt, -- 2078
					"ep_dot_" .. tostring(i), -- 2078
					box.x + 22, -- 2078
					cy, -- 2078
					8, -- 2078
					PALETTE.silkDim, -- 2078
					0.42, -- 2078
					3 -- 2078
				) -- 2078
			end -- 2078
			texts:put( -- 2080
				"sm", -- 2081
				items[i + 1].zh, -- 2082
				cx + 6, -- 2083
				cy, -- 2084
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2085
				0.5, -- 2086
				0.5, -- 2087
				"Center", -- 2088
				active and 2.6 or 1.6, -- 2089
				active and 1 or 0.88, -- 2090
				0.08 -- 2091
			) -- 2091
			i = i + 1 -- 2067
		end -- 2067
	end -- 2067
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2095
	texts:put( -- 2096
		"xs", -- 2096
		footer, -- 2096
		cx, -- 2096
		38 + frame.safe.bottom * 0.4, -- 2096
		toColor(PALETTE.textDim), -- 2096
		0.5, -- 2096
		0.5, -- 2096
		"Center", -- 2096
		1.2, -- 2096
		0.84, -- 2096
		0.08 -- 2096
	) -- 2096
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2098
	if hit >= 0 or frame.keys.confirm then -- 2098
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2100
		local id = items[idx + 1].id -- 2101
		if id == "history" then -- 2101
			self:emitSound("confirm") -- 2102
			return {type = "openHistory"} -- 2102
		end -- 2102
		if id == "replay" then -- 2102
			self:emitSound("start") -- 2103
			return {type = "replayStory"} -- 2103
		end -- 2103
		self:emitSound("back") -- 2104
		return {type = "backTitle"} -- 2105
	end -- 2105
	return {type = "none"} -- 2107
end -- 2006
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2114
	if frame.back or frame.rightClick then -- 2114
		self:emitSound("back") -- 2125
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2126
	end -- 2126
	local total = #HISTORY_CARDS -- 2129
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 then -- 2129
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2131
		self:emitSound("toggle") -- 2132
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 then -- 2132
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2134
		self:emitSound("toggle") -- 2135
	end -- 2135
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2137
	uiDraw:drawRect( -- 2139
		Rect(0, 0, w, h), -- 2139
		Color(7, 9, 15, 206) -- 2139
	) -- 2139
	local cx = w * 0.5 -- 2140
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2141
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2142
	local px = cx - pageW * 0.5 -- 2143
	local py = (h - pageH) * 0.5 + 14 -- 2144
	local midY = py + pageH * 0.5 -- 2145
	uiArt:tryPlace( -- 2147
		"ink_frame_mask", -- 2147
		"hist_shadow", -- 2147
		cx, -- 2147
		midY - 6, -- 2147
		pageW + 52, -- 2147
		pageH + 46, -- 2147
		{ -- 2147
			color = toColor(PALETTE.voidDark), -- 2148
			opacity = 0.84, -- 2148
			layer = -1 -- 2148
		} -- 2148
	) -- 2148
	if not uiArt:tryPlace( -- 2148
		"ink_song_paper", -- 2150
		"hist_paper", -- 2150
		cx, -- 2150
		midY, -- 2150
		pageW, -- 2150
		pageH, -- 2150
		{opacity = 0.98, layer = 1} -- 2150
	) then -- 2150
		uiDraw:drawRect( -- 2151
			Rect(px, py, pageW, pageH), -- 2151
			toColor(PALETTE.xuanPaper, 248), -- 2151
			1, -- 2151
			toColor(PALETTE.silkDim, 180) -- 2151
		) -- 2151
	end -- 2151
	fillRadialGlow( -- 2153
		uiGlow, -- 2153
		cx, -- 2153
		midY + 40, -- 2153
		260, -- 2153
		140, -- 2153
		Color(236, 224, 202, 16), -- 2153
		Color(236, 224, 202, 0), -- 2153
		14 -- 2153
	) -- 2153
	local inX = px + 42 -- 2156
	local inY = py + 32 -- 2157
	local inW = pageW - 84 -- 2158
	local inH = pageH - 64 -- 2159
	local redSilk = toColor(PALETTE.rouge, 118) -- 2160
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2161
	uiInkDraw:drawRect( -- 2162
		Rect(inX, inY, inW, inH), -- 2162
		Color(0, 0, 0, 0), -- 2162
		0.95, -- 2162
		redSilk -- 2162
	) -- 2162
	uiInkDraw:drawRect( -- 2163
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2163
		Color(0, 0, 0, 0), -- 2163
		0.55, -- 2163
		redSilkFaint -- 2163
	) -- 2163
	local headY = inY + inH - 30 -- 2166
	texts:put( -- 2167
		"md", -- 2167
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2167
		inX + 20, -- 2167
		headY, -- 2167
		toColor(PALETTE.xuanInk), -- 2167
		0, -- 2167
		0.5, -- 2167
		"Left", -- 2167
		2, -- 2167
		0.96, -- 2167
		0 -- 2167
	) -- 2167
	texts:put( -- 2168
		"xs", -- 2168
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2168
		inX + inW - 20, -- 2168
		headY, -- 2168
		toColor(PALETTE.rouge), -- 2168
		1, -- 2168
		0.5, -- 2168
		"Right", -- 2168
		1.8, -- 2168
		0.88, -- 2168
		0 -- 2168
	) -- 2168
	uiInkDraw:drawSegment( -- 2169
		Vec2(inX + 14, headY - 22), -- 2169
		Vec2(inX + inW - 14, headY - 22), -- 2169
		0.85, -- 2169
		redSilk -- 2169
	) -- 2169
	texts:put( -- 2172
		"xs", -- 2172
		card.subtitle, -- 2172
		inX + 20, -- 2172
		headY - 42, -- 2172
		toColor(PALETTE.xuanInkSub), -- 2172
		0, -- 2172
		0.5, -- 2172
		"Left", -- 2172
		1.4, -- 2172
		0.86, -- 2172
		0 -- 2172
	) -- 2172
	local function wrapZh(src, maxUnits) -- 2175
		local out = {} -- 2176
		local buf = "" -- 2177
		local units = 0 -- 2178
		local ci = 0 -- 2179
		while ci < #src do -- 2179
			local b = __TS__StringCharCodeAt(src, ci) -- 2181
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2182
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2183
			local u = b < 128 and 0.56 or 1.02 -- 2184
			if units + u > maxUnits and buf ~= "" then -- 2184
				out[#out + 1] = buf -- 2186
				buf = ch -- 2187
				units = u -- 2188
			else -- 2188
				buf = buf .. ch -- 2190
				units = units + u -- 2191
			end -- 2191
			ci = ci + step -- 2193
		end -- 2193
		if buf ~= "" then -- 2193
			out[#out + 1] = buf -- 2196
		end -- 2196
		return out -- 2198
	end -- 2175
	local charsPerLine = math.max( -- 2201
		24, -- 2201
		math.floor((inW - 44) / 20) -- 2201
	) -- 2201
	local cursorY = headY - 76 -- 2202
	local pi = 0 -- 2203
	do -- 2203
		pi = 0 -- 2204
		while pi < #card.paragraphs do -- 2204
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2205
			local li = 0 -- 2206
			do -- 2206
				li = 0 -- 2207
				while li < #lines do -- 2207
					texts:put( -- 2208
						"sm", -- 2208
						lines[li + 1], -- 2208
						inX + 22, -- 2208
						cursorY, -- 2208
						toColor(PALETTE.xuanInk), -- 2208
						0, -- 2208
						0.5, -- 2208
						"Left", -- 2208
						0.6, -- 2208
						0.94, -- 2208
						0 -- 2208
					) -- 2208
					cursorY = cursorY - 30 -- 2209
					li = li + 1 -- 2207
				end -- 2207
			end -- 2207
			cursorY = cursorY - 12 -- 2211
			pi = pi + 1 -- 2204
		end -- 2204
	end -- 2204
	local footY = inY + 26 -- 2215
	uiInkDraw:drawSegment( -- 2216
		Vec2(inX + 14, footY + 20), -- 2216
		Vec2(inX + inW - 14, footY + 20), -- 2216
		0.6, -- 2216
		redSilkFaint -- 2216
	) -- 2216
	texts:put( -- 2217
		"xs", -- 2217
		card.footnote, -- 2217
		inX + 20, -- 2217
		footY, -- 2217
		toColor(PALETTE.xuanInkSub), -- 2217
		0, -- 2217
		0.5, -- 2217
		"Left", -- 2217
		0.4, -- 2217
		0.84, -- 2217
		0 -- 2217
	) -- 2217
	local navY = math.max(30, py - 48) -- 2220
	local prevBox = Rect(cx - 290, navY, 132, 34) -- 2221
	local nextBox = Rect(cx + 158, navY, 132, 34) -- 2222
	local backBox = Rect(cx - 88, navY, 176, 34) -- 2223
	local function drawNavBtn(box, tag, label) -- 2225
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2226
		drawSilkVeil( -- 2227
			uiDraw, -- 2227
			uiArt, -- 2227
			"hist_btn_" .. tag, -- 2227
			box.x + box.width * 0.5, -- 2227
			box.y + box.height * 0.5, -- 2227
			box.width, -- 2227
			box.height, -- 2227
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2227
			hover and 0.86 or 0.72, -- 2227
			2 -- 2227
		) -- 2227
		texts:put( -- 2228
			"xs", -- 2228
			label, -- 2228
			box.x + box.width * 0.5, -- 2228
			box.y + box.height * 0.5, -- 2228
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2228
			0.5, -- 2228
			0.5, -- 2228
			"Center", -- 2228
			1.4, -- 2228
			0.94, -- 2228
			0.08 -- 2228
		) -- 2228
		return hover and frame.click -- 2229
	end -- 2225
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2225
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2233
		self:emitSound("toggle") -- 2234
	end -- 2234
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2234
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2237
		self:emitSound("toggle") -- 2238
	end -- 2238
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2238
		self:emitSound("back") -- 2241
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2242
	end -- 2242
	if frame.keys.confirm then -- 2242
		if self.historyCardIndex + 1 < total then -- 2242
			self.historyCardIndex = self.historyCardIndex + 1 -- 2247
			self:emitSound("toggle") -- 2248
		else -- 2248
			self:emitSound("back") -- 2250
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2251
		end -- 2251
	end -- 2251
	return {type = "none"} -- 2254
end -- 2114
return ____exports -- 2114