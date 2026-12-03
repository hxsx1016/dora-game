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
local function hitIndex(boxes, pointer, inside) -- 186
	if not inside then -- 186
		return -1 -- 188
	end -- 188
	return __TS__ArrayFindIndex( -- 190
		boxes, -- 190
		function(____, box) return box:containsPoint(pointer) end -- 190
	) -- 190
end -- 186
____exports.MenuRenderer = __TS__Class() -- 193
local MenuRenderer = ____exports.MenuRenderer -- 193
MenuRenderer.name = "MenuRenderer" -- 193
function MenuRenderer.prototype.____constructor(self) -- 193
	self.selected = 0 -- 194
	self.chapterSelected = 0 -- 195
	self.pauseSelected = 0 -- 196
	self.settingsSelected = 0 -- 197
	self.saveSelected = 0 -- 198
	self.saveActionSelected = 0 -- 199
	self.epilogueSelected = 0 -- 200
	self.epilogueEnding = "lamp" -- 201
	self.epilogueBothCleared = false -- 202
	self.historyCardIndex = 0 -- 203
	self.historyFromEpilogue = false -- 204
	self.hasSession = false -- 206
	self.sessionLabel = "" -- 208
	self.saveSlots = {} -- 210
	self.controlsTab = "kbm" -- 216
	self.chaptersFromPause = false -- 232
	self.pauseShowControls = false -- 233
	self.pauseShowSettings = false -- 234
	self.pauseShowSaves = false -- 235
	self.unsavedExitSel = 1 -- 237
	self.titleConfirmNewGame = false -- 238
	self.titleConfirmSel = 1 -- 239
	self.saveConfirmKind = "" -- 240
	self.saveConfirmSlot = 1 -- 241
	self.saveConfirmSel = 1 -- 242
	self.controlsTabManual = false -- 243
	self.queuedKeys = {} -- 244
	self.queuedBack = false -- 245
	self.queuedSkip = false -- 246
	self.splashTime = 0 -- 247
	self.splashGuardT = 0 -- 248
	self.time = 0 -- 249
end -- 193
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 212
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 213
end -- 212
function MenuRenderer.prototype.emitSound(self, kind) -- 226
	if self.onUiSound ~= nil then -- 226
		self:onUiSound(kind) -- 228
	end -- 228
end -- 226
function MenuRenderer.prototype.resetSplash(self) -- 251
	self.splashTime = 0 -- 252
	self.splashGuardT = 0 -- 253
	self.queuedSkip = false -- 254
	self:resetInput() -- 255
end -- 251
function MenuRenderer.prototype.focusQuit(self, screen) -- 259
	if screen == "title" then -- 259
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 261
			TITLE_ITEMS, -- 263
			function(____, it) return it.id ~= "quit" end -- 263
		) -- 263
		local items = self.hasSession and ({ -- 264
			{id = "continue", zh = "继续游戏"}, -- 265
			table.unpack(baseItems) -- 265
		}) or baseItems -- 265
		local qIdx = __TS__ArrayFindIndex( -- 267
			items, -- 267
			function(____, it) return it.id == "quit" end -- 267
		) -- 267
		if qIdx >= 0 then -- 267
			self.selected = qIdx -- 269
		end -- 269
		self.titleConfirmNewGame = false -- 271
	elseif screen == "play" then -- 271
		self.unsavedExit = nil -- 273
		self.pauseShowControls = false -- 274
		self.pauseShowSettings = false -- 275
		self.pauseShowSaves = false -- 276
		self.saveConfirmKind = "" -- 277
		local allowFs = canToggleFullscreen() -- 278
		local allowQuit = canQuitApp() -- 279
		local pauseItems = __TS__ArrayFilter( -- 280
			PAUSE_ITEMS, -- 280
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 280
		) -- 280
		local qIdx = __TS__ArrayFindIndex( -- 285
			pauseItems, -- 285
			function(____, item) return item.id == "quit" end -- 285
		) -- 285
		if qIdx >= 0 then -- 285
			self.pauseSelected = qIdx -- 287
		end -- 287
	end -- 287
	self:resetInput() -- 290
end -- 259
function MenuRenderer.prototype.isShowingPauseControls(self) -- 293
	return self.pauseShowControls -- 294
end -- 293
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 297
	return self.pauseShowSettings -- 298
end -- 297
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 301
	return self.pauseShowSaves -- 302
end -- 301
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 305
	return self.titleConfirmNewGame -- 306
end -- 305
function MenuRenderer.prototype.refreshSaveSlots(self) -- 309
	self.saveSlots = listSaveSlots() -- 310
	local auto = self.saveSlots[1] -- 311
	self.hasSession = auto.exists -- 312
	self:setSessionRoomKey(auto.roomKey) -- 313
end -- 309
function MenuRenderer.prototype.openSaves(self, fromPause) -- 316
	if fromPause == nil then -- 316
		fromPause = false -- 316
	end -- 316
	self:refreshSaveSlots() -- 317
	self.saveSelected = fromPause and 1 or 0 -- 318
	self.saveActionSelected = 0 -- 319
	self.saveConfirmKind = "" -- 320
	self.saveConfirmSel = 1 -- 321
	self.pauseShowControls = false -- 322
	self.pauseShowSettings = false -- 323
	self.pauseShowSaves = fromPause -- 324
	self:resetInput() -- 325
end -- 316
function MenuRenderer.prototype.openSettings(self) -- 328
	self.settingsSelected = 0 -- 329
	self.titleConfirmNewGame = false -- 330
	self:resetInput() -- 331
end -- 328
function MenuRenderer.prototype.openPauseSettings(self) -- 334
	self.pauseShowControls = false -- 335
	self.pauseShowSaves = false -- 336
	self.pauseShowSettings = true -- 337
	self.settingsSelected = 0 -- 338
	self:resetInput() -- 339
end -- 334
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 342
	return self.chaptersFromPause -- 343
end -- 342
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 346
	if route == nil then -- 346
		route = "" -- 346
	end -- 346
	self.unsavedExit = nil -- 347
	self.chaptersFromPause = roomIndex ~= nil -- 348
	self.chapterSelected = math.max( -- 349
		0, -- 349
		__TS__ArrayFindIndex( -- 349
			CHAPTERS, -- 349
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or route == "" or chapter.route == route) end -- 349
		) -- 349
	) -- 349
	self.pauseShowControls = false -- 351
	self.pauseShowSettings = false -- 352
	self.pauseShowSaves = false -- 353
	self.titleConfirmNewGame = false -- 354
	self:resetInput() -- 355
end -- 346
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 358
	self.unsavedExit = action -- 359
	self.unsavedExitSel = 1 -- 360
	self:resetInput() -- 361
end -- 358
function MenuRenderer.prototype.openPause(self) -- 364
	self.unsavedExit = nil -- 365
	self.pauseSelected = 0 -- 366
	self.pauseShowControls = false -- 367
	self.pauseShowSettings = false -- 368
	self.pauseShowSaves = false -- 369
	self.saveConfirmKind = "" -- 370
	self:resetInput() -- 371
end -- 364
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 374
	if ending == nil then -- 374
		ending = "lamp" -- 374
	end -- 374
	if bothCleared == nil then -- 374
		bothCleared = false -- 374
	end -- 374
	self.epilogueEnding = ending -- 375
	self.epilogueBothCleared = bothCleared -- 376
	self.epilogueSelected = 0 -- 377
	self:resetInput() -- 378
end -- 374
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 381
	if fromEpilogue == nil then -- 381
		fromEpilogue = true -- 381
	end -- 381
	self.historyFromEpilogue = fromEpilogue -- 382
	self.historyCardIndex = 0 -- 383
	self:resetInput() -- 384
end -- 381
function MenuRenderer.prototype.triggerBack(self) -- 388
	self.queuedBack = true -- 389
end -- 388
function MenuRenderer.prototype.resetInput(self) -- 393
	self.queuedKeys = {} -- 394
	self.queuedBack = false -- 395
	self.queuedSkip = false -- 396
	self.controlsTabManual = false -- 397
end -- 393
function MenuRenderer.prototype.onKeyEvent(self, key) -- 401
	self.queuedSkip = true -- 402
	if key == "Up" or key == "W" then -- 402
		self.queuedKeys.up = true -- 404
	elseif key == "Down" or key == "S" then -- 404
		self.queuedKeys.down = true -- 406
	elseif key == "Left" or key == "A" then -- 406
		self.queuedKeys.left = true -- 408
	elseif key == "Right" or key == "D" then -- 408
		self.queuedKeys.right = true -- 410
	elseif key == "Return" or key == "Space" then -- 410
		self.queuedKeys.confirm = true -- 412
	elseif key == "Escape" then -- 412
		self.queuedBack = true -- 414
	end -- 414
end -- 401
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 418
	local queued = self.queuedKeys -- 419
	local guarded = self.splashGuardT > 0 -- 420
	local useUiPtr = input.uiInside or input.uiPressed -- 423
	local rawX = useUiPtr and input.uiX or input.mx -- 424
	local rawY = useUiPtr and input.uiY or input.my -- 425
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 426
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 427
	local ____useUiPtr_0 -- 428
	if useUiPtr then -- 428
		____useUiPtr_0 = input.uiInside -- 428
	else -- 428
		____useUiPtr_0 = input.inside -- 428
	end -- 428
	local inside = ____useUiPtr_0 -- 428
	local ____useUiPtr_1 -- 429
	if useUiPtr then -- 429
		____useUiPtr_1 = input.uiInside and input.uiPressed -- 429
	else -- 429
		____useUiPtr_1 = input.inside and input.fire.pressed -- 429
	end -- 429
	local click = ____useUiPtr_1 -- 429
	local touchMode = input:isTouchMode() -- 430
	local frame = { -- 432
		keys = { -- 433
			up = queued.up == true or input.navUp, -- 434
			down = queued.down == true or input.navDown, -- 435
			left = queued.left == true or input.navLeft, -- 436
			right = queued.right == true or input.navRight, -- 437
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 438
		}, -- 438
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 440
		prevTab = input.navPrevTab, -- 441
		nextTab = input.navNextTab, -- 442
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 443
		pointer = Vec2(rawX / scale, rawY / scale), -- 444
		inside = inside, -- 445
		click = not guarded and click, -- 446
		rightClick = not guarded and input.uiRightPressed, -- 447
		wheelY = input.uiWheelY, -- 448
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 449
		mode = input.inputMode, -- 450
		layout = input.gamepadLayout, -- 451
		safe = safe -- 452
	} -- 452
	self.queuedKeys = {} -- 454
	self.queuedBack = false -- 455
	self.queuedSkip = false -- 456
	return frame -- 457
end -- 418
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 460
	if allowWheel == nil then -- 460
		allowWheel = true -- 460
	end -- 460
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 461
	if frame.click and hit >= 0 then -- 461
		return hit -- 463
	end -- 463
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 463
		return (selected + #boxes - 1) % #boxes -- 466
	end -- 466
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 466
		return (selected + 1) % #boxes -- 469
	end -- 469
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 471
end -- 460
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 474
	if safeUi == nil then -- 474
		safeUi = ZERO_SAFE_INSETS -- 490
	end -- 490
	self.time = self.time + dt -- 492
	if self.splashGuardT > 0 then -- 492
		self.splashGuardT = math.max( -- 494
			0, -- 494
			self.splashGuardT - math.min( -- 494
				0.05, -- 494
				math.max(0, dt) -- 494
			) -- 494
		) -- 494
	end -- 494
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 496
	if screen ~= "splash" or splashDissolving then -- 496
		local artW = math.max(w, h * 16 / 9) -- 498
		local artH = artW * 9 / 16 -- 499
		if not backdropArt:tryPlace( -- 499
			"title_backdrop", -- 500
			"menu_landscape", -- 500
			w * 0.5, -- 500
			(h - artH) * 0.5, -- 500
			artW, -- 500
			artH -- 500
		) then -- 500
			stage:drawMenuBackdrop( -- 501
				bgDraw, -- 501
				bgGlow, -- 501
				w, -- 501
				h, -- 501
				self.time -- 501
			) -- 501
		end -- 501
	end -- 501
	local frame = self:readFrame(input, uiScale, safeUi) -- 505
	w = w / uiScale -- 506
	h = h / uiScale -- 507
	if screen == "splash" then -- 507
		return self:drawSplash( -- 510
			dt, -- 510
			frame, -- 510
			uiDraw, -- 510
			uiArt, -- 510
			texts, -- 510
			w, -- 510
			h -- 510
		) -- 510
	end -- 510
	if screen == "title" then -- 510
		return self:drawTitle( -- 513
			frame, -- 513
			uiDraw, -- 513
			uiInkDraw, -- 513
			uiArt, -- 513
			uiGlow, -- 513
			texts, -- 513
			w, -- 513
			h -- 513
		) -- 513
	end -- 513
	if screen == "chapters" then -- 513
		if self.unsavedExit ~= nil then -- 513
			return self:drawUnsavedExit( -- 517
				self.unsavedExit, -- 517
				frame, -- 517
				uiDraw, -- 517
				uiInkDraw, -- 517
				uiArt, -- 517
				texts, -- 517
				w, -- 517
				h -- 517
			) -- 517
		end -- 517
		return self:drawChapters( -- 519
			frame, -- 519
			uiDraw, -- 519
			uiInkDraw, -- 519
			uiArt, -- 519
			uiGlow, -- 519
			texts, -- 519
			w, -- 519
			h -- 519
		) -- 519
	end -- 519
	if screen == "saves" then -- 519
		return self:drawSavesPanel( -- 522
			frame, -- 522
			uiDraw, -- 522
			uiInkDraw, -- 522
			uiArt, -- 522
			uiGlow, -- 522
			texts, -- 522
			w, -- 522
			h, -- 522
			false, -- 522
			false -- 522
		) -- 522
	end -- 522
	if screen == "settings" then -- 522
		if self:drawPauseSettings( -- 522
			frame, -- 525
			input, -- 525
			uiDraw, -- 525
			uiInkDraw, -- 525
			uiArt, -- 525
			uiGlow, -- 525
			texts, -- 525
			w, -- 525
			h -- 525
		) then -- 525
			return {type = "backTitle"} -- 526
		end -- 526
		return {type = "none"} -- 528
	end -- 528
	if screen == "epilogue" then -- 528
		return self:drawEpilogue( -- 531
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
	if screen == "history" then -- 531
		return self:drawHistory( -- 534
			frame, -- 534
			uiDraw, -- 534
			uiInkDraw, -- 534
			uiArt, -- 534
			uiGlow, -- 534
			texts, -- 534
			w, -- 534
			h -- 534
		) -- 534
	end -- 534
	return self:drawControls( -- 536
		frame, -- 536
		uiDraw, -- 536
		uiInkDraw, -- 536
		uiArt, -- 536
		uiGlow, -- 536
		texts, -- 536
		w, -- 536
		h -- 536
	) -- 536
end -- 474
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 545
	local safeDt = math.min( -- 554
		0.1, -- 554
		math.max(0, dt) -- 554
	) -- 554
	self.splashTime = self.splashTime + safeDt -- 555
	local t = self.splashTime -- 556
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 558
	if wantSkip or t >= 4.65 then -- 558
		self.splashTime = 0 -- 560
		if wantSkip then -- 560
			self.splashGuardT = 0.18 -- 562
		end -- 562
		return {type = "splashDone"} -- 564
	end -- 564
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 567
	local bgR = t < 2.2 and 13 or 11 -- 568
	local bgG = t < 2.2 and 16 or 13 -- 569
	local bgB = t < 2.2 and 24 or 19 -- 570
	uiDraw:drawRect( -- 571
		Rect(0, 0, w, h), -- 571
		Color( -- 571
			bgR, -- 571
			bgG, -- 571
			bgB, -- 571
			math.floor(255 * fadeOutCurtain + 0.5) -- 571
		) -- 571
	) -- 571
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 573
		if localT <= 0 or localT >= endT then -- 573
			return 0 -- 574
		end -- 574
		if localT < fadeIn then -- 574
			local u = localT / fadeIn -- 576
			return u * u * (3 - 2 * u) -- 577
		end -- 577
		if localT <= holdEnd then -- 577
			return 1 -- 579
		end -- 579
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 580
		return 1 - u * u * (3 - 2 * u) -- 581
	end -- 573
	if t < 2.2 then -- 573
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 585
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 586
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 587
		if not uiArt:tryPlace( -- 587
			"brand_team_logo", -- 588
			"splash_team_logo", -- 588
			w * 0.5, -- 588
			h * 0.54, -- 588
			logoH * 2, -- 588
			logoH, -- 588
			{opacity = alpha, layer = 2} -- 588
		) then -- 588
			texts:put( -- 589
				"banner", -- 589
				"OUTSIDER", -- 589
				w * 0.5, -- 589
				h * 0.52, -- 589
				toColor(PALETTE.textBright), -- 589
				0.5, -- 589
				0.5, -- 589
				"Center", -- 589
				6, -- 589
				alpha, -- 589
				0 -- 589
			) -- 589
		end -- 589
		texts:put( -- 591
			"xs", -- 591
			"Powered by Dora SSR", -- 591
			w * 0.5, -- 591
			58 + frame.safe.bottom * 0.4, -- 591
			toColor(PALETTE.textDim), -- 591
			0.5, -- 591
			0.5, -- 591
			"Center", -- 591
			1.8, -- 591
			alpha * 0.62, -- 591
			0 -- 591
		) -- 591
	elseif t < 4.25 then -- 591
		local localT = t - 2.2 -- 593
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 594
		local sway = math.sin(localT * 1.1) * 8 -- 595
		drawMistCurve( -- 596
			uiArt, -- 596
			"splash_game_mist", -- 596
			w * 0.5 + sway, -- 596
			h * 0.46, -- 596
			560, -- 596
			110, -- 596
			PALETTE.jadeMist, -- 596
			0.16 * alpha, -- 596
			1 -- 596
		) -- 596
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 597
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 598
		if not uiArt:tryPlace( -- 598
			"brand_game_logo_h", -- 599
			"splash_game_logo", -- 599
			w * 0.5, -- 599
			h * 0.52, -- 599
			logoH * 2.4, -- 599
			logoH, -- 599
			{opacity = alpha, layer = 2} -- 599
		) then -- 599
			texts:put( -- 600
				"title", -- 600
				"向西守望", -- 600
				w * 0.5, -- 600
				h * 0.52, -- 600
				toColor(PALETTE.textBright), -- 600
				0.5, -- 600
				0.5, -- 600
				"Center", -- 600
				8, -- 600
				alpha, -- 600
				0 -- 600
			) -- 600
		end -- 600
	end -- 600
	if t >= 0.35 and t < 4.15 then -- 600
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 605
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 606
		texts:put( -- 607
			"xs", -- 607
			skipText, -- 607
			w - 48 - frame.safe.right * 0.6, -- 607
			36 + frame.safe.bottom * 0.4, -- 607
			toColor(PALETTE.textDim), -- 607
			1, -- 607
			0.5, -- 607
			"Right", -- 607
			1.4, -- 607
			hintA, -- 607
			0 -- 607
		) -- 607
	end -- 607
	return {type = "none"} -- 610
end -- 545
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 613
	fillHGradRect( -- 623
		uiDraw, -- 623
		0, -- 623
		0, -- 623
		w * 0.22 + frame.safe.left * 0.5, -- 623
		h, -- 623
		Color(9, 11, 18, 192), -- 623
		Color(9, 11, 18, 116) -- 623
	) -- 623
	fillHGradRect( -- 624
		uiDraw, -- 624
		w * 0.22 + frame.safe.left * 0.5, -- 624
		0, -- 624
		w * 0.28, -- 624
		h, -- 624
		Color(9, 11, 18, 116), -- 624
		Color(9, 11, 18, 0) -- 624
	) -- 624
	fillVGradRect( -- 625
		uiDraw, -- 625
		0, -- 625
		0, -- 625
		w, -- 625
		78, -- 625
		Color(8, 10, 16, 138), -- 625
		Color(8, 10, 16, 0) -- 625
	) -- 625
	local extraH = math.max(0, h - 720) -- 627
	local titleX = 148 + frame.safe.left * 0.6 -- 628
	local topY = h - 104 - frame.safe.top * 0.4 -- 629
	local charStep = 66 -- 630
	local sway = math.sin(self.time * 0.7) * 5 -- 631
	drawMistCurve( -- 632
		uiArt, -- 632
		"title_mist_wisp", -- 632
		titleX + 86 + sway, -- 632
		topY - 122, -- 632
		340, -- 632
		82, -- 632
		PALETTE.jadeMist, -- 632
		0.2, -- 632
		-1 -- 632
	) -- 632
	uiArt:tryPlace( -- 633
		"ink_petal_mist", -- 633
		"title_petals", -- 633
		titleX + 12, -- 633
		topY - 102, -- 633
		230, -- 633
		210, -- 633
		{ -- 633
			color = toColor(PALETTE.inkMist), -- 634
			opacity = 0.4, -- 634
			layer = -1 -- 634
		} -- 634
	) -- 634
	local placedBrandTitle = uiArt:tryPlace( -- 638
		"brand_game_logo_v", -- 638
		"title_brand_v", -- 638
		titleX + 22, -- 638
		topY - 106, -- 638
		240, -- 638
		304, -- 638
		{opacity = 0.98, layer = 3} -- 638
	) -- 638
	if not placedBrandTitle then -- 638
		uiArt:tryPlace( -- 642
			"ink_vstream", -- 642
			"title_vstream", -- 642
			titleX - 48, -- 642
			topY - 100, -- 642
			34, -- 642
			290, -- 642
			{ -- 642
				color = toColor(PALETTE.silkDim), -- 643
				opacity = 0.48, -- 643
				layer = 1 -- 643
			} -- 643
		) -- 643
		local c = 0 -- 645
		do -- 645
			c = 0 -- 646
			while c < #VERTICAL_TITLE do -- 646
				texts:put( -- 647
					"title", -- 648
					VERTICAL_TITLE[c + 1], -- 649
					titleX, -- 650
					topY - c * charStep, -- 651
					toColor(PALETTE.textBright), -- 652
					0.5, -- 653
					0.5, -- 654
					"Center", -- 655
					0, -- 656
					0.98, -- 657
					0.1, -- 658
					Color(8, 10, 16, 210) -- 659
				) -- 659
				c = c + 1 -- 646
			end -- 646
		end -- 646
		drawLoneSeal( -- 662
			uiInkDraw, -- 663
			uiArt, -- 664
			texts, -- 665
			"title_lone_seal", -- 666
			titleX + 46, -- 667
			topY - 3 * charStep + 8, -- 668
			26, -- 669
			52, -- 670
			"守", -- 671
			"望", -- 672
			PALETTE.sealRed, -- 673
			PALETTE.sealText, -- 674
			0.94, -- 675
			4 -- 676
		) -- 676
	end -- 676
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 681
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 682
	local poemStep = 22 -- 683
	local p = 0 -- 684
	do -- 684
		p = 0 -- 685
		while p < #EPIGRAPH_RIGHT do -- 685
			local ch = EPIGRAPH_RIGHT[p + 1] -- 686
			if ch ~= "" then -- 686
				texts:put( -- 688
					"xs", -- 688
					ch, -- 688
					colRightX, -- 688
					topY - 22 - p * poemStep, -- 688
					toColor(PALETTE.textMid), -- 688
					0.5, -- 688
					0.5, -- 688
					"Center", -- 688
					0, -- 688
					0.86, -- 688
					0.08 -- 688
				) -- 688
			end -- 688
			p = p + 1 -- 685
		end -- 685
	end -- 685
	do -- 685
		p = 0 -- 691
		while p < #EPIGRAPH_LEFT do -- 691
			texts:put( -- 692
				"xs", -- 692
				EPIGRAPH_LEFT[p + 1], -- 692
				colLeftX, -- 692
				topY - 68 - p * poemStep, -- 692
				toColor(PALETTE.amberCore), -- 692
				0.5, -- 692
				0.5, -- 692
				"Center", -- 692
				0, -- 692
				0.9, -- 692
				0.08 -- 692
			) -- 692
			p = p + 1 -- 691
		end -- 691
	end -- 691
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 696
		TITLE_ITEMS, -- 698
		function(____, it) return it.id ~= "quit" end -- 698
	) -- 698
	local items = self.hasSession and ({ -- 699
		{id = "continue", zh = "继续游戏"}, -- 700
		table.unpack(baseItems) -- 700
	}) or baseItems -- 700
	if self.selected >= #items then -- 700
		self.selected = 0 -- 703
	end -- 703
	local denseTitle = #items >= 6 -- 705
	local veryDenseTitle = #items >= 7 -- 706
	local menuX = 112 + frame.safe.left * 0.6 -- 707
	local btnW = 280 -- 708
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 709
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 710
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 711
	local boxes = {} -- 712
	local i = 0 -- 713
	do -- 713
		i = 0 -- 714
		while i < #items do -- 714
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 715
			i = i + 1 -- 714
		end -- 714
	end -- 714
	if not self.titleConfirmNewGame then -- 714
		local prevTitleSel = self.selected -- 719
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 720
		if self.selected ~= prevTitleSel then -- 720
			self:emitSound("hover") -- 722
		end -- 722
	end -- 722
	do -- 722
		i = 0 -- 726
		while i < #items do -- 726
			local by = boxes[i + 1].y -- 727
			local active = not self.titleConfirmNewGame and self.selected == i -- 728
			local cy = by + btnH * 0.5 -- 729
			local shiftX = active and 10 or 0 -- 730
			if active then -- 730
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 733
				drawSilkRibbon( -- 734
					uiDraw, -- 734
					uiArt, -- 734
					"title_rib_red_" .. tostring(i), -- 734
					menuX + 124, -- 734
					cy, -- 734
					290, -- 734
					btnH, -- 734
					PALETTE.rougeSoft, -- 734
					0.52 * breathe, -- 734
					0 -- 734
				) -- 734
				drawHairline( -- 735
					uiInkDraw, -- 735
					uiArt, -- 735
					"title_rib_line_" .. tostring(i), -- 735
					menuX + 114, -- 735
					by + 4, -- 735
					230, -- 735
					PALETTE.silkLine, -- 735
					0.42 * breathe, -- 735
					false, -- 735
					2 -- 735
				) -- 735
				drawBlossomDot( -- 736
					uiInkDraw, -- 736
					uiArt, -- 736
					"title_dot_" .. tostring(i), -- 736
					menuX + 14, -- 736
					cy, -- 736
					15, -- 736
					PALETTE.rouge, -- 736
					0.96, -- 736
					4 -- 736
				) -- 736
				fillRadialGlow( -- 737
					uiGlow, -- 737
					menuX + 14, -- 737
					cy, -- 737
					22, -- 737
					16, -- 737
					toColor(PALETTE.rouge, 28 * breathe), -- 737
					Color(182, 58, 56, 0), -- 737
					10 -- 737
				) -- 737
			else -- 737
				drawBlossomDot( -- 739
					uiInkDraw, -- 739
					uiArt, -- 739
					"title_dot_" .. tostring(i), -- 739
					menuX + 14, -- 739
					cy, -- 739
					8, -- 739
					PALETTE.silkDim, -- 739
					0.4, -- 739
					3 -- 739
				) -- 739
			end -- 739
			texts:put( -- 742
				veryDenseTitle and "sm" or "md", -- 743
				items[i + 1].zh, -- 744
				menuX + 34 + shiftX, -- 745
				cy, -- 746
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 747
				0, -- 748
				0.5, -- 749
				"Left", -- 750
				active and 4 or 2.6, -- 751
				active and 1 or 0.88, -- 752
				0.1 -- 753
			) -- 753
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 753
				texts:put( -- 756
					"xs", -- 757
					"· " .. self.sessionLabel, -- 758
					menuX + 168 + shiftX, -- 759
					cy, -- 760
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 761
					0, -- 762
					0.5, -- 763
					"Left", -- 764
					1.2, -- 765
					active and 0.92 or 0.72, -- 766
					0.08 -- 767
				) -- 767
			end -- 767
			i = i + 1 -- 726
		end -- 726
	end -- 726
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 772
	texts:put( -- 773
		"xs", -- 773
		titleHint, -- 773
		menuX + 12, -- 773
		34 + frame.safe.bottom * 0.45, -- 773
		toColor(PALETTE.textDim), -- 773
		0, -- 773
		0.5, -- 773
		"Left", -- 773
		1.4, -- 773
		0.88, -- 773
		0.08 -- 773
	) -- 773
	local badgeRight = w - frame.safe.right * 0.5 -- 776
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 777
	fillHGradRect( -- 778
		uiDraw, -- 778
		badgeRight - 270, -- 778
		0, -- 778
		270 + frame.safe.right * 0.5, -- 778
		86, -- 778
		Color(8, 10, 16, 0), -- 778
		Color(8, 10, 16, 204) -- 778
	) -- 778
	uiArt:tryPlace( -- 779
		"brand_team_badge", -- 779
		"title_team_badge", -- 779
		badgeRight - 118, -- 779
		badgeY, -- 779
		168, -- 779
		54, -- 779
		{opacity = 0.95, layer = 3} -- 779
	) -- 779
	if self.titleConfirmNewGame then -- 779
		local dlgRes = self:drawConfirmDialog( -- 784
			frame, -- 785
			uiDraw, -- 786
			uiInkDraw, -- 787
			uiArt, -- 788
			texts, -- 789
			w, -- 790
			h, -- 791
			"开启新旅程", -- 792
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 793
			"确认开始", -- 794
			"取消返回", -- 795
			self.titleConfirmSel, -- 796
			function(sel) -- 797
				self.titleConfirmSel = sel -- 798
			end -- 797
		) -- 797
		if dlgRes == "confirm" then -- 797
			self.titleConfirmNewGame = false -- 802
			self:emitSound("start") -- 803
			self:resetInput() -- 804
			return {type = "start"} -- 805
		end -- 805
		if dlgRes == "cancel" then -- 805
			self.titleConfirmNewGame = false -- 808
			self:emitSound("back") -- 809
			self:resetInput() -- 810
		end -- 810
		return {type = "none"} -- 812
	end -- 812
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 815
	if hit >= 0 or frame.keys.confirm then -- 815
		local idx = hit >= 0 and hit or self.selected -- 817
		local id = items[idx + 1].id -- 818
		if id == "continue" then -- 818
			self:emitSound("start") -- 819
			return {type = "continue"} -- 819
		end -- 819
		if id == "start" then -- 819
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 819
				self.titleConfirmNewGame = true -- 822
				self.titleConfirmSel = 1 -- 823
				self:emitSound("confirm") -- 824
				self:resetInput() -- 825
				return {type = "none"} -- 826
			end -- 826
			self:emitSound("start") -- 828
			return {type = "start"} -- 829
		end -- 829
		if id == "chapters" then -- 829
			self:emitSound("confirm") -- 831
			return {type = "openChapters"} -- 831
		end -- 831
		if id == "saves" then -- 831
			self:openSaves(false) -- 833
			self:emitSound("confirm") -- 834
			return {type = "openSaves"} -- 835
		end -- 835
		if id == "settings" then -- 835
			self:openSettings() -- 838
			self:emitSound("confirm") -- 839
			return {type = "openSettings"} -- 840
		end -- 840
		if id == "quit" then -- 840
			self:emitSound("back") -- 842
			return {type = "quit"} -- 842
		end -- 842
		self:emitSound("confirm") -- 843
		return {type = "openControls"} -- 844
	end -- 844
	return {type = "none"} -- 846
end -- 613
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 850
	if frame.back or frame.rightClick then -- 850
		return "cancel" -- 866
	end -- 866
	local dlgW = math.min(540, w - 120) -- 868
	local dlgH = 224 -- 869
	local dlgX = (w - dlgW) * 0.5 -- 870
	local dlgY = (h - dlgH) * 0.5 -- 871
	local btnW = 166 -- 872
	local btnH = 40 -- 873
	local btnGap = 28 -- 874
	local btnY = dlgY + 28 -- 875
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 876
	local btn1X = w * 0.5 + btnGap * 0.5 -- 877
	local boxes = { -- 878
		Rect(btn0X, btnY, btnW, btnH), -- 878
		Rect(btn1X, btnY, btnW, btnH) -- 878
	} -- 878
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 880
	local cur = selected -- 881
	if frame.click and hit >= 0 then -- 881
		cur = hit -- 883
	elseif frame.keys.left or frame.keys.up then -- 883
		cur = 0 -- 885
	elseif frame.keys.right or frame.keys.down then -- 885
		cur = 1 -- 887
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 887
		cur = hit -- 889
	end -- 889
	if cur ~= selected then -- 889
		setSelected(cur) -- 892
		self:emitSound("hover") -- 893
	end -- 893
	uiDraw:drawRect( -- 896
		Rect(0, 0, w, h), -- 896
		Color(6, 8, 14, 186) -- 896
	) -- 896
	uiDraw:drawRect( -- 897
		Rect(dlgX, dlgY, dlgW, dlgH), -- 897
		Color(14, 17, 26, 244) -- 897
	) -- 897
	drawFiligreeCorners( -- 898
		uiInkDraw, -- 898
		uiArt, -- 898
		"confirm_dlg_frame", -- 898
		dlgX, -- 898
		dlgY, -- 898
		dlgW, -- 898
		dlgH, -- 898
		PALETTE.silkLine, -- 898
		0.85, -- 898
		28, -- 898
		true, -- 898
		5 -- 898
	) -- 898
	texts:put( -- 899
		"lg", -- 899
		heading, -- 899
		w * 0.5, -- 899
		dlgY + dlgH - 44, -- 899
		toColor(PALETTE.textBright), -- 899
		0.5, -- 899
		0.5, -- 899
		"Center", -- 899
		3, -- 899
		0.98, -- 899
		0.1 -- 899
	) -- 899
	drawHairline( -- 900
		uiInkDraw, -- 900
		uiArt, -- 900
		"confirm_dlg_div", -- 900
		w * 0.5, -- 900
		dlgY + dlgH - 72, -- 900
		dlgW - 84, -- 900
		PALETTE.silkDim, -- 900
		0.56, -- 900
		true, -- 900
		4 -- 900
	) -- 900
	texts:put( -- 901
		"sm", -- 901
		message, -- 901
		w * 0.5, -- 901
		dlgY + dlgH - 110, -- 901
		toColor(PALETTE.textMid), -- 901
		0.5, -- 901
		0.5, -- 901
		"Center", -- 901
		0.8, -- 901
		0.94, -- 901
		0.08 -- 901
	) -- 901
	local labels = {confirmLabel, cancelLabel} -- 903
	local bi = 0 -- 904
	do -- 904
		bi = 0 -- 905
		while bi < 2 do -- 905
			local bx = boxes[bi + 1] -- 906
			local isSel = cur == bi -- 907
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 908
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 911
			uiInkDraw:drawRect( -- 914
				bx, -- 914
				fillCol, -- 914
				1.1, -- 914
				toColor(borderCol, isSel and 235 or 145) -- 914
			) -- 914
			texts:put( -- 915
				"sm", -- 916
				labels[bi + 1], -- 917
				bx.x + bx.width * 0.5, -- 918
				bx.y + bx.height * 0.5, -- 919
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 920
				0.5, -- 921
				0.5, -- 922
				"Center", -- 923
				2, -- 924
				isSel and 1 or 0.84, -- 925
				0.08 -- 926
			) -- 926
			bi = bi + 1 -- 905
		end -- 905
	end -- 905
	if frame.click and hit >= 0 or frame.keys.confirm then -- 905
		return cur == 0 and "confirm" or "cancel" -- 931
	end -- 931
	return "none" -- 933
end -- 850
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 936
	local label = "仍要返回标题" -- 940
	if action.type == "quit" then -- 940
		label = "仍要退出" -- 941
	end -- 941
	if action.type == "jump" then -- 941
		label = "仍要进入章节" -- 942
	end -- 942
	local decision = self:drawConfirmDialog( -- 943
		frame, -- 944
		uiDraw, -- 944
		uiInkDraw, -- 944
		uiArt, -- 944
		texts, -- 944
		w, -- 944
		h, -- 944
		"自动存档失败", -- 945
		"现在离开会丢失上次存档后的进度。", -- 945
		label, -- 945
		"留在游戏", -- 945
		self.unsavedExitSel, -- 946
		function(sel) -- 946
			self.unsavedExitSel = sel -- 946
		end -- 946
	) -- 946
	if decision ~= "none" then -- 946
		self.unsavedExit = nil -- 949
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 950
		self:resetInput() -- 951
	end -- 951
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 953
end -- 936
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 957
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 969
	if #self.saveSlots == 0 then -- 969
		self:refreshSaveSlots() -- 971
	end -- 971
	local slots = self.saveSlots -- 973
	if self.saveSelected >= #slots then -- 973
		self.saveSelected = 0 -- 975
	end -- 975
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 975
		self:emitSound("back") -- 979
		return backAction -- 980
	end -- 980
	uiDraw:drawRect( -- 983
		Rect(0, 0, w, h), -- 983
		Color(10, 12, 19, 208) -- 983
	) -- 983
	local target = getActiveTarget() -- 985
	local ____opt_2 = getReleaseConfig() -- 985
	local isPortableSave = (____opt_2 and ____opt_2.saveLayout) == "portable" -- 986
	local marginX = math.max( -- 987
		96, -- 987
		56 + math.max(frame.safe.left, frame.safe.right) -- 987
	) -- 987
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 988
	texts:put( -- 989
		"lg", -- 989
		fromPause and "存取档案" or "读取存档", -- 989
		marginX, -- 989
		topHeadY, -- 989
		toColor(PALETTE.textBright), -- 989
		0, -- 989
		0.5, -- 989
		"Left", -- 989
		4, -- 989
		0.98, -- 989
		0.1 -- 989
	) -- 989
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 990
	texts:put( -- 995
		"xs", -- 995
		subDesc, -- 995
		marginX + 168, -- 995
		topHeadY - 2, -- 995
		toColor(PALETTE.amberCore), -- 995
		0, -- 995
		0.5, -- 995
		"Left", -- 995
		1.2, -- 995
		0.86, -- 995
		0.08 -- 995
	) -- 995
	drawHairline( -- 996
		uiInkDraw, -- 996
		uiArt, -- 996
		"saves_top_line", -- 996
		w * 0.5, -- 996
		topHeadY - 30, -- 996
		w - marginX * 2, -- 996
		PALETTE.silkDim, -- 996
		0.6, -- 996
		true, -- 996
		2 -- 996
	) -- 996
	local panelW = math.min(880, w - marginX * 2) -- 998
	local panelX = (w - panelW) * 0.5 -- 999
	local cardH = 92 -- 1000
	local cardGap = 16 -- 1001
	local firstTop = topHeadY - 58 -- 1002
	local cardBoxes = {} -- 1003
	local i = 0 -- 1004
	do -- 1004
		i = 0 -- 1005
		while i < #slots do -- 1005
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1006
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1007
			i = i + 1 -- 1005
		end -- 1005
	end -- 1005
	local function actionsForSlot(slot) -- 1010
		local acts = {} -- 1011
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1011
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1013
		end -- 1013
		if slot.exists then -- 1013
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1016
		end -- 1016
		if slot.status ~= "missing" then -- 1016
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1019
		end -- 1019
		return acts -- 1021
	end -- 1010
	if self.saveConfirmKind == "" then -- 1010
		local prevSel = self.saveSelected -- 1025
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1026
		if self.saveSelected ~= prevSel then -- 1026
			self.saveActionSelected = 0 -- 1028
			self:emitSound("hover") -- 1029
		end -- 1029
	end -- 1029
	local function slotTitleOf(id) -- 1033
		if id == "auto" then -- 1033
			return "自动存档" -- 1034
		end -- 1034
		if id == 1 then -- 1034
			return "档案一" -- 1035
		end -- 1035
		if id == 2 then -- 1035
			return "档案二" -- 1036
		end -- 1036
		return "档案三" -- 1037
	end -- 1033
	local activeActionBoxes = {} -- 1040
	local activeActions = {} -- 1041
	do -- 1041
		i = 0 -- 1043
		while i < #slots do -- 1043
			local slot = slots[i + 1] -- 1044
			local box = cardBoxes[i + 1] -- 1045
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1046
			local acts = actionsForSlot(slot) -- 1047
			if self.saveSelected == i then -- 1047
				activeActions = acts -- 1049
				if self.saveActionSelected >= #acts then -- 1049
					self.saveActionSelected = 0 -- 1051
				end -- 1051
			end -- 1051
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1055
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1056
			uiInkDraw:drawRect( -- 1057
				box, -- 1057
				cardBg, -- 1057
				active and 1.3 or 0.8, -- 1057
				toColor(cardBorder, active and 225 or 120) -- 1057
			) -- 1057
			if active then -- 1057
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1059
				drawSilkRibbon( -- 1060
					uiDraw, -- 1060
					uiArt, -- 1060
					"save_rib_" .. tostring(i), -- 1060
					panelX + panelW * 0.5, -- 1060
					box.y + box.height * 0.5, -- 1060
					panelW + 10, -- 1060
					box.height - 6, -- 1060
					PALETTE.rougeSoft, -- 1060
					0.24 * breathe, -- 1060
					0 -- 1060
				) -- 1060
				drawBlossomDot( -- 1061
					uiInkDraw, -- 1061
					uiArt, -- 1061
					"save_dot_" .. tostring(i), -- 1061
					box.x + 22, -- 1061
					box.y + box.height - 28, -- 1061
					13, -- 1061
					PALETTE.rouge, -- 1061
					0.96, -- 1061
					4 -- 1061
				) -- 1061
				fillRadialGlow( -- 1062
					uiGlow, -- 1062
					box.x + 22, -- 1062
					box.y + box.height - 28, -- 1062
					18, -- 1062
					14, -- 1062
					toColor(PALETTE.rouge, 24 * breathe), -- 1062
					Color(182, 58, 56, 0), -- 1062
					10 -- 1062
				) -- 1062
			else -- 1062
				drawBlossomDot( -- 1064
					uiInkDraw, -- 1064
					uiArt, -- 1064
					"save_dot_" .. tostring(i), -- 1064
					box.x + 22, -- 1064
					box.y + box.height - 28, -- 1064
					7, -- 1064
					PALETTE.silkDim, -- 1064
					0.48, -- 1064
					3 -- 1064
				) -- 1064
			end -- 1064
			local titleX = box.x + 44 -- 1067
			local titleY = box.y + box.height - 28 -- 1068
			texts:put( -- 1069
				"md", -- 1069
				slotTitleOf(slot.id), -- 1069
				titleX, -- 1069
				titleY, -- 1069
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1069
				0, -- 1069
				0.5, -- 1069
				"Left", -- 1069
				2.2, -- 1069
				active and 1 or 0.88, -- 1069
				0.08 -- 1069
			) -- 1069
			if slot.exists then -- 1069
				local rt = themeOf(slot.roomKey) -- 1072
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1073
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1074
				texts:put( -- 1075
					"sm", -- 1075
					chapTag, -- 1075
					titleX + 118, -- 1075
					titleY, -- 1075
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1075
					0, -- 1075
					0.5, -- 1075
					"Left", -- 1075
					1.4, -- 1075
					0.94, -- 1075
					0.08 -- 1075
				) -- 1075
				local parts = {} -- 1077
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1078
				local dur = formatPlayDuration(slot.playSeconds) -- 1079
				if dur ~= "" then -- 1079
					parts[#parts + 1] = "时长 " .. dur -- 1081
				end -- 1081
				local savedStr = formatSavedAt(slot.savedAt) -- 1083
				if savedStr ~= "" then -- 1083
					parts[#parts + 1] = "保存于 " .. savedStr -- 1085
				end -- 1085
				if slot.recovered then -- 1085
					parts[#parts + 1] = "备份恢复" -- 1088
				end -- 1088
				texts:put( -- 1090
					"xs", -- 1090
					table.concat(parts, "   ·   "), -- 1090
					titleX, -- 1090
					box.y + 26, -- 1090
					toColor(PALETTE.textDim), -- 1090
					0, -- 1090
					0.5, -- 1090
					"Left", -- 1090
					0.8, -- 1090
					0.88, -- 1090
					0.08 -- 1090
				) -- 1090
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1090
				texts:put( -- 1092
					"sm", -- 1092
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1092
					titleX + 118, -- 1092
					titleY, -- 1092
					toColor(PALETTE.rouge), -- 1092
					0, -- 1092
					0.5, -- 1092
					"Left", -- 1092
					1.4, -- 1092
					0.94, -- 1092
					0.08 -- 1092
				) -- 1092
				texts:put( -- 1093
					"xs", -- 1093
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1093
					titleX, -- 1093
					box.y + 26, -- 1093
					toColor(PALETTE.textDim), -- 1093
					0, -- 1093
					0.5, -- 1093
					"Left", -- 1093
					0.8, -- 1093
					0.82, -- 1093
					0.08 -- 1093
				) -- 1093
			else -- 1093
				texts:put( -- 1095
					"sm", -- 1095
					"空档", -- 1095
					titleX + 118, -- 1095
					titleY, -- 1095
					toColor(PALETTE.textDim), -- 1095
					0, -- 1095
					0.5, -- 1095
					"Left", -- 1095
					1.4, -- 1095
					0.72, -- 1095
					0.08 -- 1095
				) -- 1095
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1096
				texts:put( -- 1105
					"xs", -- 1105
					emptyTip, -- 1105
					titleX, -- 1105
					box.y + 26, -- 1105
					toColor(PALETTE.textDim), -- 1105
					0, -- 1105
					0.5, -- 1105
					"Left", -- 1105
					0.8, -- 1105
					0.7, -- 1105
					0.08 -- 1105
				) -- 1105
			end -- 1105
			local btnW = 88 -- 1109
			local btnH = 30 -- 1110
			local btnGap = 8 -- 1111
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1112
			local actStartX = box.x + box.width - 18 - totalActW -- 1113
			local actY = box.y + (box.height - btnH) * 0.5 -- 1114
			local rowBtnBoxes = {} -- 1115
			local ai = 0 -- 1116
			do -- 1116
				ai = 0 -- 1117
				while ai < #acts do -- 1117
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1118
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1119
					local btnFocused = active and self.saveActionSelected == ai -- 1120
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1121
					local highlight = btnFocused or btnHover -- 1122
					local isDel = acts[ai + 1].id == "delete" -- 1123
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1124
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1127
					uiInkDraw:drawRect( -- 1130
						bx, -- 1130
						bg, -- 1130
						1, -- 1130
						toColor(bd, highlight and 235 or 135) -- 1130
					) -- 1130
					texts:put( -- 1131
						"xs", -- 1132
						acts[ai + 1].zh, -- 1133
						bx.x + bx.width * 0.5, -- 1134
						bx.y + bx.height * 0.5, -- 1135
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1136
						0.5, -- 1137
						0.5, -- 1138
						"Center", -- 1139
						0.8, -- 1140
						highlight and 1 or 0.86, -- 1141
						0.08 -- 1142
					) -- 1142
					ai = ai + 1 -- 1117
				end -- 1117
			end -- 1117
			if self.saveSelected == i then -- 1117
				activeActionBoxes = rowBtnBoxes -- 1146
			end -- 1146
			i = i + 1 -- 1043
		end -- 1043
	end -- 1043
	local backX = marginX -- 1150
	local backY = 38 + frame.safe.bottom * 0.45 -- 1151
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1152
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1153
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1154
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1157
	drawSilkKeycap( -- 1158
		uiInkDraw, -- 1158
		texts, -- 1158
		backX, -- 1158
		backY + 4, -- 1158
		savesKeyW, -- 1158
		24, -- 1158
		savesBackKey, -- 1158
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1158
		0.92, -- 1158
		backHover -- 1158
	) -- 1158
	texts:put( -- 1159
		"sm", -- 1159
		fromPause and "返回暂停" or "返回标题", -- 1159
		backX + savesKeyW + 12, -- 1159
		backY + 16, -- 1159
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1159
		0, -- 1159
		0.5, -- 1159
		"Left", -- 1159
		1.8, -- 1159
		0.9, -- 1159
		0.08 -- 1159
	) -- 1159
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1160
	texts:put( -- 1165
		"xs", -- 1165
		savesRightHint, -- 1165
		w - marginX, -- 1165
		backY + 16, -- 1165
		toColor(PALETTE.textDim), -- 1165
		1, -- 1165
		0.5, -- 1165
		"Right", -- 1165
		1.2, -- 1165
		0.78, -- 1165
		0.08 -- 1165
	) -- 1165
	if self.saveConfirmKind ~= "" then -- 1165
		local isDel = self.saveConfirmKind == "delete" -- 1168
		local dlgRes = self:drawConfirmDialog( -- 1169
			frame, -- 1170
			uiDraw, -- 1171
			uiInkDraw, -- 1172
			uiArt, -- 1173
			texts, -- 1174
			w, -- 1175
			h, -- 1176
			isDel and "删除存档" or "覆盖存档", -- 1177
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1178
			isDel and "确认删除" or "确认覆盖", -- 1181
			"取消", -- 1182
			self.saveConfirmSel, -- 1183
			function(sel) -- 1184
				self.saveConfirmSel = sel -- 1185
			end -- 1184
		) -- 1184
		if dlgRes == "confirm" then -- 1184
			local kind = self.saveConfirmKind -- 1189
			local slotId = self.saveConfirmSlot -- 1190
			self.saveConfirmKind = "" -- 1191
			self:resetInput() -- 1192
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1193
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1194
		end -- 1194
		if dlgRes == "cancel" then -- 1194
			self.saveConfirmKind = "" -- 1197
			self:emitSound("back") -- 1198
			self:resetInput() -- 1199
		end -- 1199
		return {type = "none"} -- 1201
	end -- 1201
	if frame.click and backHover then -- 1201
		self:emitSound("back") -- 1205
		return backAction -- 1206
	end -- 1206
	if #activeActions > 0 then -- 1206
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1210
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1210
			self.saveActionSelected = hitAct -- 1212
			self:emitSound("hover") -- 1213
		end -- 1213
		if frame.keys.left then -- 1213
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1216
			self:emitSound("hover") -- 1217
		elseif frame.keys.right then -- 1217
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1219
			self:emitSound("hover") -- 1220
		end -- 1220
		local triggerIdx = -1 -- 1223
		if frame.click and hitAct >= 0 then -- 1223
			self.saveActionSelected = hitAct -- 1225
			triggerIdx = hitAct -- 1226
		elseif frame.keys.confirm then -- 1226
			triggerIdx = self.saveActionSelected -- 1228
		end -- 1228
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1228
			local chosen = activeActions[triggerIdx + 1] -- 1232
			local slot = slots[self.saveSelected + 1] -- 1233
			if chosen.id == "load" then -- 1233
				self:emitSound("start") -- 1235
				self:resetInput() -- 1236
				return {type = "loadSlot", slot = slot.id} -- 1237
			end -- 1237
			if chosen.id == "save" then -- 1237
				if slot.status ~= "missing" then -- 1237
					self.saveConfirmKind = "overwrite" -- 1241
					self.saveConfirmSlot = slot.id -- 1242
					self.saveConfirmSel = 1 -- 1243
					self:emitSound("confirm") -- 1244
					self:resetInput() -- 1245
					return {type = "none"} -- 1246
				end -- 1246
				self:emitSound("confirm") -- 1248
				self:resetInput() -- 1249
				return {type = "saveSlot", slot = slot.id} -- 1250
			end -- 1250
			if chosen.id == "delete" then -- 1250
				self.saveConfirmKind = "delete" -- 1253
				self.saveConfirmSlot = slot.id -- 1254
				self.saveConfirmSel = 1 -- 1255
				self:emitSound("confirm") -- 1256
				self:resetInput() -- 1257
				return {type = "none"} -- 1258
			end -- 1258
		end -- 1258
	end -- 1258
	return {type = "none"} -- 1263
end -- 957
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1266
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1276
	if frame.back or frame.rightClick then -- 1276
		self:emitSound("back") -- 1278
		return back -- 1279
	end -- 1279
	local extraH = math.max(0, h - 720) -- 1282
	local marginX = math.max( -- 1283
		96, -- 1283
		56 + math.max(frame.safe.left, frame.safe.right) -- 1283
	) -- 1283
	local splitTrack = #CHAPTERS > 8 -- 1284
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1285
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1286
	local rowGap = 68 -- 1287
	local trackX0 = marginX + 34 -- 1288
	local trackX1 = w - marginX - 34 -- 1289
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1290
	local stationBoxes = {} -- 1292
	local s = 0 -- 1293
	do -- 1293
		s = 0 -- 1294
		while s < #CHAPTERS do -- 1294
			local sx = trackX0 + s % perRow * stepX -- 1295
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1296
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1297
			s = s + 1 -- 1294
		end -- 1294
	end -- 1294
	local prevSelected = self.chapterSelected -- 1300
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1301
	local keys = frame.keys -- 1302
	if frame.click and hitStation >= 0 then -- 1302
		self.chapterSelected = hitStation -- 1304
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1304
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1306
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1307
	elseif keys.down and self.chapterSelected < perRow then -- 1307
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1309
	elseif keys.up and self.chapterSelected >= perRow then -- 1309
		self.chapterSelected = self.chapterSelected - perRow -- 1311
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1311
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1313
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1314
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1314
		self.chapterSelected = hitStation -- 1316
	end -- 1316
	if self.chapterSelected ~= prevSelected then -- 1316
		self:emitSound("hover") -- 1319
	end -- 1319
	uiDraw:drawRect( -- 1322
		Rect(0, 0, w, h), -- 1322
		Color(10, 12, 19, 198) -- 1322
	) -- 1322
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1324
	texts:put( -- 1325
		"banner", -- 1325
		"选择章节", -- 1325
		marginX, -- 1325
		topHeadY, -- 1325
		toColor(PALETTE.textBright), -- 1325
		0, -- 1325
		0.5, -- 1325
		"Left", -- 1325
		4.5, -- 1325
		0.96, -- 1325
		0.1 -- 1325
	) -- 1325
	drawHairline( -- 1326
		uiInkDraw, -- 1326
		uiArt, -- 1326
		"chap_top_line", -- 1326
		w * 0.5, -- 1326
		topHeadY - 34, -- 1326
		w - marginX * 2, -- 1326
		PALETTE.silkDim, -- 1326
		0.6, -- 1326
		true, -- 1326
		2 -- 1326
	) -- 1326
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1328
	local activeRoom = activeEntry.room -- 1329
	local theme = themeOf(activeRoom.key) -- 1330
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1331
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1332
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1333
	local winX = marginX -- 1334
	local winY = 266 + extraH * 0.44 -- 1335
	local winW = math.min( -- 1336
		520, -- 1336
		math.max(360, (w - marginX * 2) * 0.46) -- 1336
	) -- 1336
	local winH = 296 -- 1337
	local winBox = Rect(winX, winY, winW, winH) -- 1338
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1339
	uiArt:tryPlace( -- 1341
		"ink_frame_mask", -- 1341
		"chap_win_shadow", -- 1341
		winX + winW * 0.5, -- 1341
		winY + winH * 0.5, -- 1341
		winW + 40, -- 1341
		winH + 34, -- 1341
		{ -- 1341
			color = toColor(PALETTE.inkVoid), -- 1342
			opacity = 0.88, -- 1342
			layer = -2 -- 1342
		} -- 1342
	) -- 1342
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1344
	uiArt:tryPlace( -- 1345
		bgSlot, -- 1345
		"chap_win_art", -- 1345
		winX + winW * 0.5, -- 1345
		winY + 4, -- 1345
		winW - 8, -- 1345
		winH - 8, -- 1345
		{opacity = 0.92, layer = -1} -- 1345
	) -- 1345
	fillVGradRect( -- 1348
		uiInkDraw, -- 1348
		winX, -- 1348
		winY, -- 1348
		winW, -- 1348
		56, -- 1348
		Color(10, 12, 19, 200), -- 1348
		Color(10, 12, 19, 0) -- 1348
	) -- 1348
	fillVGradRect( -- 1349
		uiInkDraw, -- 1349
		winX, -- 1349
		winY + winH - 36, -- 1349
		winW, -- 1349
		36, -- 1349
		Color(10, 12, 19, 0), -- 1349
		Color(10, 12, 19, 130) -- 1349
	) -- 1349
	fillHGradRect( -- 1350
		uiInkDraw, -- 1350
		winX, -- 1350
		winY, -- 1350
		34, -- 1350
		winH, -- 1350
		Color(10, 12, 19, 135), -- 1350
		Color(10, 12, 19, 0) -- 1350
	) -- 1350
	fillHGradRect( -- 1351
		uiInkDraw, -- 1351
		winX + winW - 34, -- 1351
		winY, -- 1351
		34, -- 1351
		winH, -- 1351
		Color(10, 12, 19, 0), -- 1351
		Color(10, 12, 19, 135) -- 1351
	) -- 1351
	drawFiligreeCorners( -- 1352
		uiInkDraw, -- 1352
		uiArt, -- 1352
		"chap_win_frame", -- 1352
		winX, -- 1352
		winY, -- 1352
		winW, -- 1352
		winH, -- 1352
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1352
		winHover and 0.92 or 0.72, -- 1352
		34, -- 1352
		true, -- 1352
		3 -- 1352
	) -- 1352
	texts:put( -- 1354
		"xs", -- 1354
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1354
		winX + 20, -- 1354
		winY + 22, -- 1354
		toColor(PALETTE.textMid), -- 1354
		0, -- 1354
		0.5, -- 1354
		"Left", -- 1354
		1.8, -- 1354
		0.9, -- 1354
		0.08 -- 1354
	) -- 1354
	local infoX = winX + winW + 40 -- 1356
	local infoW = math.max(240, w - marginX - infoX) -- 1357
	local infoCenterY = winY + winH * 0.5 -- 1358
	drawMistCurve( -- 1359
		uiArt, -- 1359
		"chap_info_mist", -- 1359
		infoX + infoW * 0.5, -- 1359
		infoCenterY + 36, -- 1359
		math.min(420, infoW + 24), -- 1359
		88, -- 1359
		theme.accent, -- 1359
		0.22, -- 1359
		-1 -- 1359
	) -- 1359
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1361
	texts:put( -- 1362
		"xs", -- 1362
		theme.volumeTagZh, -- 1362
		infoX, -- 1362
		winY + winH - 44, -- 1362
		toColor(volCol), -- 1362
		0, -- 1362
		0.5, -- 1362
		"Left", -- 1362
		2.8, -- 1362
		0.92, -- 1362
		0.08 -- 1362
	) -- 1362
	local sep = " · " -- 1364
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1365
	local titleY = winY + winH - 98 -- 1366
	if theme.backdropKey ~= nil then -- 1366
		texts:put( -- 1368
			"lg", -- 1368
			activeTitleZh, -- 1368
			infoX, -- 1368
			titleY, -- 1368
			toColor(PALETTE.textBright) -- 1368
		) -- 1368
	elseif sIdx > 0 then -- 1368
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1370
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1371
		local lw = visualTextWidth(leftPart, 40) -- 1372
		texts:put( -- 1373
			"banner", -- 1373
			leftPart, -- 1373
			infoX, -- 1373
			titleY, -- 1373
			toColor(PALETTE.textBright), -- 1373
			0, -- 1373
			0.5, -- 1373
			"Left", -- 1373
			2, -- 1373
			1, -- 1373
			0.1 -- 1373
		) -- 1373
		drawBlossomDot( -- 1374
			uiInkDraw, -- 1374
			uiArt, -- 1374
			"chap_title_dot", -- 1374
			infoX + lw + 16, -- 1374
			titleY - 2, -- 1374
			11, -- 1374
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1374
			0.9, -- 1374
			4 -- 1374
		) -- 1374
		texts:put( -- 1375
			"banner", -- 1375
			rightPart, -- 1375
			infoX + lw + 32, -- 1375
			titleY, -- 1375
			toColor(PALETTE.textBright), -- 1375
			0, -- 1375
			0.5, -- 1375
			"Left", -- 1375
			2, -- 1375
			1, -- 1375
			0.1 -- 1375
		) -- 1375
	else -- 1375
		texts:put( -- 1377
			"banner", -- 1377
			activeTitleZh, -- 1377
			infoX, -- 1377
			titleY, -- 1377
			toColor(PALETTE.textBright), -- 1377
			0, -- 1377
			0.5, -- 1377
			"Left", -- 1377
			2.4, -- 1377
			1, -- 1377
			0.1 -- 1377
		) -- 1377
	end -- 1377
	drawHairline( -- 1380
		uiInkDraw, -- 1380
		uiArt, -- 1380
		"chap_info_line", -- 1380
		infoX + math.min(185, infoW * 0.5), -- 1380
		titleY - 36, -- 1380
		math.min(370, infoW), -- 1380
		PALETTE.silkDim, -- 1380
		0.58, -- 1380
		false, -- 1380
		2 -- 1380
	) -- 1380
	texts:put( -- 1381
		"sm", -- 1381
		activeWhisper, -- 1381
		infoX, -- 1381
		titleY - 72, -- 1381
		toColor(PALETTE.textMid), -- 1381
		0, -- 1381
		0.5, -- 1381
		"Left", -- 1381
		0.8, -- 1381
		0.94, -- 1381
		0.08 -- 1381
	) -- 1381
	local goX = infoX -- 1383
	local goY = winY + 26 -- 1384
	local goW = 220 -- 1385
	local goH = 42 -- 1386
	local goBox = Rect(goX, goY, goW, goH) -- 1387
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1388
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1389
	drawSilkRibbon( -- 1390
		uiDraw, -- 1390
		uiArt, -- 1390
		"chap_go_rib", -- 1390
		goX + 106, -- 1390
		goY + 21, -- 1390
		250, -- 1390
		40, -- 1390
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1390
		(goHover and 0.68 or 0.46) * breathe, -- 1390
		0 -- 1390
	) -- 1390
	drawHairline( -- 1391
		uiInkDraw, -- 1391
		uiArt, -- 1391
		"chap_go_line", -- 1391
		goX + 94, -- 1391
		goY + 3, -- 1391
		196, -- 1391
		PALETTE.silkLine, -- 1391
		goHover and 0.68 or 0.4, -- 1391
		false, -- 1391
		2 -- 1391
	) -- 1391
	drawBlossomDot( -- 1392
		uiInkDraw, -- 1392
		uiArt, -- 1392
		"chap_go_dot", -- 1392
		goX + 14, -- 1392
		goY + 21, -- 1392
		14, -- 1392
		PALETTE.rouge, -- 1392
		0.96, -- 1392
		4 -- 1392
	) -- 1392
	texts:put( -- 1393
		"md", -- 1393
		"入此卷章", -- 1393
		goX + 34, -- 1393
		goY + 21, -- 1393
		toColor(PALETTE.textBright), -- 1393
		0, -- 1393
		0.5, -- 1393
		"Left", -- 1393
		3.8, -- 1393
		1, -- 1393
		0.1 -- 1393
	) -- 1393
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1394
	texts:put( -- 1395
		"xs", -- 1395
		chapConfirmTag, -- 1395
		goX + 156, -- 1395
		goY + 21, -- 1395
		toColor(PALETTE.textDim), -- 1395
		0, -- 1395
		0.5, -- 1395
		"Left", -- 1395
		1, -- 1395
		0.82, -- 1395
		0.08 -- 1395
	) -- 1395
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1397
	local veilH = splitTrack and 156 or 126 -- 1398
	drawSilkVeil( -- 1399
		uiDraw, -- 1399
		uiArt, -- 1399
		"chap_track_veil", -- 1399
		w * 0.5, -- 1399
		veilCenterY, -- 1399
		w - marginX * 1.1, -- 1399
		veilH, -- 1399
		PALETTE.inkWash, -- 1399
		0.72, -- 1399
		-2 -- 1399
	) -- 1399
	drawMistCurve( -- 1400
		uiArt, -- 1400
		"chap_track_mist", -- 1400
		w * 0.5, -- 1400
		trackY, -- 1400
		trackX1 - trackX0 + 160, -- 1400
		74, -- 1400
		PALETTE.inkMist, -- 1400
		0.62, -- 1400
		-1 -- 1400
	) -- 1400
	uiInkDraw:drawSegment( -- 1401
		Vec2(trackX0, trackY), -- 1401
		Vec2(trackX1, trackY), -- 1401
		0.9, -- 1401
		toColor(PALETTE.silkDim, 145) -- 1401
	) -- 1401
	if splitTrack then -- 1401
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1404
		uiInkDraw:drawSegment( -- 1405
			Vec2(trackX0, trackY - rowGap), -- 1405
			Vec2(lastX, trackY - rowGap), -- 1405
			0.9, -- 1405
			toColor(PALETTE.silkDim, 145) -- 1405
		) -- 1405
	else -- 1405
		local midDivX = trackX0 + stepX * 3.5 -- 1407
		uiInkDraw:drawSegment( -- 1408
			Vec2(midDivX, trackY - 12), -- 1408
			Vec2(midDivX, trackY + 12), -- 1408
			0.8, -- 1408
			toColor(PALETTE.silkDim, 120) -- 1408
		) -- 1408
		texts:put( -- 1409
			"xs", -- 1409
			"上卷 · 孤城护童", -- 1409
			trackX0 + stepX * 1.5, -- 1409
			trackY + 52, -- 1409
			toColor(PALETTE.cyan), -- 1409
			0.5, -- 1409
			0.5, -- 1409
			"Center", -- 1409
			2.2, -- 1409
			0.88, -- 1409
			0.08 -- 1409
		) -- 1409
		texts:put( -- 1410
			"xs", -- 1410
			"下卷 · 独赴北塔", -- 1410
			trackX0 + stepX * 5.5, -- 1410
			trackY + 52, -- 1410
			toColor(PALETTE.amber), -- 1410
			0.5, -- 1410
			0.5, -- 1410
			"Center", -- 1410
			2.2, -- 1410
			0.88, -- 1410
			0.08 -- 1410
		) -- 1410
	end -- 1410
	local i = 0 -- 1413
	do -- 1413
		i = 0 -- 1414
		while i < #CHAPTERS do -- 1414
			local box = stationBoxes[i + 1] -- 1415
			local sx = box.x + box.width * 0.5 -- 1416
			local sy = box.y + box.height * 0.5 -- 1417
			local entry = CHAPTERS[i + 1] -- 1418
			local rt = themeOf(entry.room.key) -- 1419
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1420
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1421
			local active = self.chapterSelected == i -- 1422
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1423
			if active then -- 1423
				fillRadialGlow( -- 1426
					uiGlow, -- 1426
					sx, -- 1426
					sy, -- 1426
					26, -- 1426
					26, -- 1426
					toColor(PALETTE.rouge, 36 * breathe), -- 1426
					Color(182, 58, 56, 0), -- 1426
					12 -- 1426
				) -- 1426
				uiArt:tryPlace( -- 1427
					"ink_enso_fine", -- 1427
					"chap_st_ring_" .. tostring(i), -- 1427
					sx, -- 1427
					sy, -- 1427
					32, -- 1427
					32, -- 1427
					{ -- 1427
						color = toColor(PALETTE.silkLine), -- 1428
						opacity = 0.78, -- 1428
						angle = self.time * 18, -- 1428
						layer = 3 -- 1428
					} -- 1428
				) -- 1428
				drawBlossomDot( -- 1430
					uiInkDraw, -- 1430
					uiArt, -- 1430
					"chap_st_dot_" .. tostring(i), -- 1430
					sx, -- 1430
					sy, -- 1430
					17, -- 1430
					PALETTE.rouge, -- 1430
					0.98, -- 1430
					4 -- 1430
				) -- 1430
			else -- 1430
				uiArt:tryPlace( -- 1432
					"ink_enso_fine", -- 1432
					"chap_st_ring_" .. tostring(i), -- 1432
					sx, -- 1432
					sy, -- 1432
					16, -- 1432
					16, -- 1432
					{ -- 1432
						color = toColor(nodeCol), -- 1433
						opacity = 0.62, -- 1433
						layer = 3 -- 1433
					} -- 1433
				) -- 1433
				drawBlossomDot( -- 1435
					uiInkDraw, -- 1435
					uiArt, -- 1435
					"chap_st_dot_" .. tostring(i), -- 1435
					sx, -- 1435
					sy, -- 1435
					7, -- 1435
					PALETTE.silkLine, -- 1435
					0.72, -- 1435
					4 -- 1435
				) -- 1435
			end -- 1435
			if not splitTrack then -- 1435
				texts:put( -- 1439
					"xs", -- 1439
					rt.numeralZh, -- 1439
					sx, -- 1439
					sy + 25, -- 1439
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1439
					0.5, -- 1439
					0.5, -- 1439
					"Center", -- 1439
					0, -- 1439
					active and 1 or 0.88, -- 1439
					0.08 -- 1439
				) -- 1439
			end -- 1439
			texts:put( -- 1441
				"xs", -- 1441
				entryShortName, -- 1441
				sx, -- 1441
				sy - 26, -- 1441
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1441
				0.5, -- 1441
				0.5, -- 1441
				"Center", -- 1441
				1, -- 1441
				active and 1 or 0.84, -- 1441
				0.08 -- 1441
			) -- 1441
			i = i + 1 -- 1414
		end -- 1414
	end -- 1414
	local backX = marginX -- 1444
	local backY = 40 + frame.safe.bottom * 0.45 -- 1445
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1446
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1447
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1448
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1449
	drawSilkKeycap( -- 1450
		uiInkDraw, -- 1450
		texts, -- 1450
		backX, -- 1450
		backY + 5, -- 1450
		48, -- 1450
		24, -- 1450
		chapBackTag, -- 1450
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1450
		0.92, -- 1450
		backHover -- 1450
	) -- 1450
	texts:put( -- 1451
		"sm", -- 1451
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1451
		backX + 60, -- 1451
		backY + 17, -- 1451
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1451
		0, -- 1451
		0.5, -- 1451
		"Left", -- 1451
		1.8, -- 1451
		0.9, -- 1451
		0.08 -- 1451
	) -- 1451
	texts:put( -- 1452
		"xs", -- 1452
		chapFooter, -- 1452
		w - marginX, -- 1452
		backY + 17, -- 1452
		toColor(PALETTE.textDim), -- 1452
		1, -- 1452
		0.5, -- 1452
		"Right", -- 1452
		1.2, -- 1452
		0.75, -- 1452
		0.08 -- 1452
	) -- 1452
	if frame.click and backHover then -- 1452
		self:emitSound("back") -- 1455
		return back -- 1456
	end -- 1456
	local ____temp_4 -- 1459
	if frame.mode == "touch" then -- 1459
		____temp_4 = hitStation >= 0 and hitStation == prevSelected -- 1460
	else -- 1460
		____temp_4 = hitStation >= 0 -- 1461
	end -- 1461
	local stationConfirmed = ____temp_4 -- 1459
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1459
		self:emitSound("start") -- 1463
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1464
	end -- 1464
	return {type = "none"} -- 1470
end -- 1266
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1474
	if backLabel == nil then -- 1474
		backLabel = "返回标题" -- 1483
	end -- 1483
	local target = getActiveTarget() -- 1485
	local tabs = target.controlsGuideTabs -- 1486
	local hasMultipleTabs = #tabs > 1 -- 1487
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1487
		tabs, -- 1488
		function(____, t) return t.mode == self.controlsTab end -- 1488
	) < 0 then -- 1488
		self.controlsTab = __TS__ArrayFindIndex( -- 1489
			tabs, -- 1489
			function(____, t) return t.mode == frame.mode end -- 1489
		) >= 0 and frame.mode or tabs[1].mode -- 1489
	end -- 1489
	local marginX = math.max( -- 1491
		96, -- 1491
		56 + math.max(frame.safe.left, frame.safe.right) -- 1491
	) -- 1491
	local tabW = 92 -- 1492
	local tabH = 28 -- 1493
	local tabGap = 10 -- 1494
	local tabBoxes = {} -- 1495
	local hitTab = -1 -- 1496
	if hasMultipleTabs then -- 1496
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1498
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1499
		local k = 0 -- 1500
		do -- 1500
			k = 0 -- 1501
			while k < #tabs do -- 1501
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1502
				k = k + 1 -- 1501
			end -- 1501
		end -- 1501
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1504
		if frame.click and hitTab >= 0 then -- 1504
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1504
				self:emitSound("toggle") -- 1507
			end -- 1507
			self.controlsTab = tabs[hitTab + 1].mode -- 1509
			self.controlsTabManual = true -- 1510
		elseif frame.keys.left or frame.prevTab then -- 1510
			local cur = __TS__ArrayFindIndex( -- 1512
				tabs, -- 1512
				function(____, t) return t.mode == self.controlsTab end -- 1512
			) -- 1512
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1513
			self.controlsTabManual = true -- 1514
			self:emitSound("toggle") -- 1515
		elseif frame.keys.right or frame.nextTab then -- 1515
			local cur = __TS__ArrayFindIndex( -- 1517
				tabs, -- 1517
				function(____, t) return t.mode == self.controlsTab end -- 1517
			) -- 1517
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1518
			self.controlsTabManual = true -- 1519
			self:emitSound("toggle") -- 1520
		end -- 1520
	end -- 1520
	local backX = marginX -- 1524
	local backY = 40 + frame.safe.bottom * 0.45 -- 1525
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1526
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1527
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1527
		self:emitSound("back") -- 1529
		return {type = "backTitle"} -- 1530
	end -- 1530
	uiDraw:drawRect( -- 1532
		Rect(0, 0, w, h), -- 1532
		Color(10, 12, 19, 204) -- 1532
	) -- 1532
	local guide = target:controlsGuideRows(self.controlsTab) -- 1534
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1535
	texts:put( -- 1536
		"banner", -- 1536
		"执器要诀", -- 1536
		marginX, -- 1536
		topHeadY, -- 1536
		toColor(PALETTE.textBright), -- 1536
		0, -- 1536
		0.5, -- 1536
		"Left", -- 1536
		4.5, -- 1536
		0.96, -- 1536
		0.1 -- 1536
	) -- 1536
	texts:put( -- 1537
		"xs", -- 1537
		guide.subtitle, -- 1537
		marginX + 196, -- 1537
		topHeadY - 4, -- 1537
		toColor(PALETTE.textDim), -- 1537
		0, -- 1537
		0.5, -- 1537
		"Left", -- 1537
		1.8, -- 1537
		0.85, -- 1537
		0.08 -- 1537
	) -- 1537
	drawHairline( -- 1538
		uiInkDraw, -- 1538
		uiArt, -- 1538
		"ctrl_top_line", -- 1538
		w * 0.5, -- 1538
		topHeadY - 34, -- 1538
		w - marginX * 2, -- 1538
		PALETTE.silkDim, -- 1538
		0.6, -- 1538
		true, -- 1538
		2 -- 1538
	) -- 1538
	if hasMultipleTabs then -- 1538
		local ti = 0 -- 1541
		do -- 1541
			ti = 0 -- 1542
			while ti < #tabBoxes do -- 1542
				local tb = tabBoxes[ti + 1] -- 1543
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1544
				local hoverTab = hitTab == ti -- 1545
				uiInkDraw:drawRect( -- 1546
					tb, -- 1547
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1548
					0.9, -- 1549
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1550
				) -- 1550
				texts:put( -- 1552
					"xs", -- 1553
					tabs[ti + 1].label, -- 1554
					tb.x + tb.width * 0.5, -- 1555
					tb.y + tb.height * 0.5, -- 1556
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1557
					0.5, -- 1558
					0.5, -- 1559
					"Center", -- 1560
					0.8, -- 1561
					activeTab and 0.98 or 0.82, -- 1562
					0.08 -- 1563
				) -- 1563
				ti = ti + 1 -- 1542
			end -- 1542
		end -- 1542
	end -- 1542
	local extraH = math.max(0, h - 720) -- 1568
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1569
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1570
	drawFiligreeCorners( -- 1571
		uiInkDraw, -- 1571
		uiArt, -- 1571
		"ctrl_outer", -- 1571
		marginX, -- 1571
		areaY, -- 1571
		w - marginX * 2, -- 1571
		areaH, -- 1571
		PALETTE.silkDim, -- 1571
		0.52, -- 1571
		34, -- 1571
		false, -- 1571
		2 -- 1571
	) -- 1571
	local midX = w * 0.5 -- 1573
	uiArt:tryPlace( -- 1574
		"ink_vstream", -- 1574
		"ctrl_mid_stream", -- 1574
		midX, -- 1574
		areaY + areaH * 0.5, -- 1574
		32, -- 1574
		areaH - 18, -- 1574
		{ -- 1574
			color = toColor(PALETTE.silkDim), -- 1575
			opacity = 0.52, -- 1575
			layer = 1 -- 1575
		} -- 1575
	) -- 1575
	drawBlossomDot( -- 1577
		uiInkDraw, -- 1577
		uiArt, -- 1577
		"ctrl_mid_dot", -- 1577
		midX, -- 1577
		areaY + areaH * 0.5, -- 1577
		11, -- 1577
		PALETTE.silkLine, -- 1577
		0.62, -- 1577
		3 -- 1577
	) -- 1577
	local leftColX = marginX + 34 -- 1579
	local colW = midX - leftColX - 42 -- 1580
	local headY = areaY + areaH - 34 -- 1581
	local rowStep = 52 + extraH * 0.08 -- 1582
	drawBlossomDot( -- 1584
		uiInkDraw, -- 1584
		uiArt, -- 1584
		"ctrl_l_dot", -- 1584
		leftColX + 8, -- 1584
		headY, -- 1584
		12, -- 1584
		PALETTE.cyan, -- 1584
		0.88, -- 1584
		3 -- 1584
	) -- 1584
	texts:put( -- 1585
		"md", -- 1585
		"周戍 · 护送与交锋", -- 1585
		leftColX + 26, -- 1585
		headY, -- 1585
		toColor(PALETTE.cyanCore), -- 1585
		0, -- 1585
		0.5, -- 1585
		"Left", -- 1585
		2.4, -- 1585
		0.98, -- 1585
		0.08 -- 1585
	) -- 1585
	drawHairline( -- 1586
		uiInkDraw, -- 1586
		uiArt, -- 1586
		"ctrl_l_line", -- 1586
		leftColX + colW * 0.5, -- 1586
		headY - 24, -- 1586
		colW, -- 1586
		PALETTE.cyanDim, -- 1586
		0.58, -- 1586
		false, -- 1586
		2 -- 1586
	) -- 1586
	local i = 0 -- 1588
	local keycapW = 160 -- 1589
	do -- 1589
		i = 0 -- 1590
		while i < #guide.soldierRows do -- 1590
			local ry = headY - 66 - i * rowStep -- 1591
			drawSilkKeycap( -- 1592
				uiInkDraw, -- 1592
				texts, -- 1592
				leftColX + 2, -- 1592
				ry - 13, -- 1592
				keycapW, -- 1592
				26, -- 1592
				guide.soldierRows[i + 1][1], -- 1592
				PALETTE.cyan, -- 1592
				0.92, -- 1592
				false -- 1592
			) -- 1592
			texts:put( -- 1593
				"sm", -- 1593
				guide.soldierRows[i + 1][2], -- 1593
				leftColX + keycapW + 16, -- 1593
				ry, -- 1593
				toColor(PALETTE.textBright), -- 1593
				0, -- 1593
				0.5, -- 1593
				"Left", -- 1593
				0.8, -- 1593
				0.92, -- 1593
				0.08 -- 1593
			) -- 1593
			i = i + 1 -- 1590
		end -- 1590
	end -- 1590
	local rightColX = midX + 44 -- 1596
	drawBlossomDot( -- 1597
		uiInkDraw, -- 1597
		uiArt, -- 1597
		"ctrl_r_dot", -- 1597
		rightColX + 8, -- 1597
		headY, -- 1597
		12, -- 1597
		PALETTE.amber, -- 1597
		0.88, -- 1597
		3 -- 1597
	) -- 1597
	texts:put( -- 1598
		"md", -- 1598
		"小满 · 潜行与寻路", -- 1598
		rightColX + 26, -- 1598
		headY, -- 1598
		toColor(PALETTE.amberCore), -- 1598
		0, -- 1598
		0.5, -- 1598
		"Left", -- 1598
		2.4, -- 1598
		0.98, -- 1598
		0.08 -- 1598
	) -- 1598
	drawHairline( -- 1599
		uiInkDraw, -- 1599
		uiArt, -- 1599
		"ctrl_r_line", -- 1599
		rightColX + colW * 0.5, -- 1599
		headY - 24, -- 1599
		colW, -- 1599
		PALETTE.amberDim, -- 1599
		0.58, -- 1599
		false, -- 1599
		2 -- 1599
	) -- 1599
	do -- 1599
		i = 0 -- 1601
		while i < #guide.childRows do -- 1601
			local ry = headY - 66 - i * rowStep -- 1602
			drawSilkKeycap( -- 1603
				uiInkDraw, -- 1603
				texts, -- 1603
				rightColX + 2, -- 1603
				ry - 13, -- 1603
				keycapW, -- 1603
				26, -- 1603
				guide.childRows[i + 1][1], -- 1603
				PALETTE.amber, -- 1603
				0.92, -- 1603
				false -- 1603
			) -- 1603
			texts:put( -- 1604
				"sm", -- 1604
				guide.childRows[i + 1][2], -- 1604
				rightColX + keycapW + 16, -- 1604
				ry, -- 1604
				toColor(PALETTE.textBright), -- 1604
				0, -- 1604
				0.5, -- 1604
				"Left", -- 1604
				0.8, -- 1604
				0.92, -- 1604
				0.08 -- 1604
			) -- 1604
			i = i + 1 -- 1601
		end -- 1601
	end -- 1601
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1607
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1610
	local keyW = frame.mode == "touch" and 76 or 110 -- 1611
	drawSilkKeycap( -- 1612
		uiInkDraw, -- 1612
		texts, -- 1612
		backX, -- 1612
		backY + 5, -- 1612
		keyW, -- 1612
		24, -- 1612
		ctrlBackKey, -- 1612
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1612
		0.92, -- 1612
		backHover -- 1612
	) -- 1612
	texts:put( -- 1613
		"sm", -- 1613
		backLabel, -- 1613
		backX + keyW + 12, -- 1613
		backY + 17, -- 1613
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1613
		0, -- 1613
		0.5, -- 1613
		"Left", -- 1613
		1.8, -- 1613
		0.92, -- 1613
		0.08 -- 1613
	) -- 1613
	texts:put( -- 1614
		"xs", -- 1614
		ctrlRightHint, -- 1614
		w - marginX, -- 1614
		backY + 17, -- 1614
		toColor(PALETTE.textDim), -- 1614
		1, -- 1614
		0.5, -- 1614
		"Right", -- 1614
		1.2, -- 1614
		0.78, -- 1614
		0.08 -- 1614
	) -- 1614
	return {type = "none"} -- 1616
end -- 1474
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1620
	if frame.back then -- 1620
		self:emitSound("back") -- 1632
		return true -- 1633
	end -- 1633
	local target = getActiveTarget() -- 1636
	local rows = target:settingsRows() -- 1637
	local s = input.settings -- 1638
	if self.settingsSelected >= #rows then -- 1638
		self.settingsSelected = 0 -- 1640
	end -- 1640
	uiDraw:drawRect( -- 1643
		Rect(0, 0, w, h), -- 1643
		Color(10, 12, 19, 206) -- 1643
	) -- 1643
	local marginX = math.max( -- 1645
		96, -- 1645
		56 + math.max(frame.safe.left, frame.safe.right) -- 1645
	) -- 1645
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1646
	texts:put( -- 1647
		"banner", -- 1647
		target:settingsHeaderTitle(), -- 1647
		marginX, -- 1647
		topHeadY, -- 1647
		toColor(PALETTE.textBright), -- 1647
		0, -- 1647
		0.5, -- 1647
		"Left", -- 1647
		4, -- 1647
		0.96, -- 1647
		0.1 -- 1647
	) -- 1647
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1648
	texts:put( -- 1649
		"xs", -- 1649
		curSummary, -- 1649
		marginX + 224, -- 1649
		topHeadY - 4, -- 1649
		toColor(PALETTE.amberCore), -- 1649
		0, -- 1649
		0.5, -- 1649
		"Left", -- 1649
		1.4, -- 1649
		0.88, -- 1649
		0.08 -- 1649
	) -- 1649
	drawHairline( -- 1650
		uiInkDraw, -- 1650
		uiArt, -- 1650
		"set_top_line", -- 1650
		w * 0.5, -- 1650
		topHeadY - 30, -- 1650
		w - marginX * 2, -- 1650
		PALETTE.silkDim, -- 1650
		0.6, -- 1650
		true, -- 1650
		2 -- 1650
	) -- 1650
	local panelW = math.min(760, w - marginX * 2) -- 1652
	local panelX = (w - panelW) * 0.5 -- 1653
	local rowH = 34 -- 1654
	local rowStep = #rows <= 6 and 48 or 39 -- 1655
	local firstY = topHeadY - 76 -- 1656
	local boxes = {} -- 1658
	local i = 0 -- 1659
	do -- 1659
		i = 0 -- 1660
		while i < #rows do -- 1660
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1661
			i = i + 1 -- 1660
		end -- 1660
	end -- 1660
	local decMinX = panelX + panelW - 196 -- 1663
	local incMinX = panelX + panelW - 92 -- 1664
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1665
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1666
	local prevSetSel = self.settingsSelected -- 1667
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1668
	if self.settingsSelected ~= prevSetSel then -- 1668
		self:emitSound("hover") -- 1670
	end -- 1670
	local function applyDelta(rowId, delta) -- 1673
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1674
		if res == "back" then -- 1674
			self:emitSound("back") -- 1676
			return true -- 1677
		end -- 1677
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1677
			self:onAudioSettingsChanged(input) -- 1680
		end -- 1680
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1680
			self:onAssistSettingsChanged(input) -- 1683
		end -- 1683
		if res == "display" then -- 1683
			if self.onToggleFullscreen ~= nil then -- 1683
				self:onToggleFullscreen() -- 1687
			elseif canToggleFullscreen() then -- 1687
				do -- 1687
					pcall(function() -- 1687
						App.fullScreen = not App.fullScreen -- 1690
					end) -- 1690
				end -- 1690
			end -- 1690
		end -- 1690
		if res ~= "none" then -- 1690
			self:emitSound("toggle") -- 1697
		end -- 1697
		return false -- 1699
	end -- 1673
	do -- 1673
		i = 0 -- 1702
		while i < #rows do -- 1702
			local row = rows[i + 1] -- 1703
			local box = boxes[i + 1] -- 1704
			local cy = box.y + box.height * 0.5 -- 1705
			local active = self.settingsSelected == i -- 1706
			if active then -- 1706
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1709
				drawSilkRibbon( -- 1710
					uiDraw, -- 1710
					uiArt, -- 1710
					"set_rib_" .. tostring(i), -- 1710
					panelX + panelW * 0.5, -- 1710
					cy, -- 1710
					panelW + 24, -- 1710
					rowH, -- 1710
					PALETTE.rougeSoft, -- 1710
					0.48 * breathe, -- 1710
					0 -- 1710
				) -- 1710
				drawHairline( -- 1711
					uiInkDraw, -- 1711
					uiArt, -- 1711
					"set_line_" .. tostring(i), -- 1711
					panelX + panelW * 0.5, -- 1711
					box.y + 3, -- 1711
					panelW - 24, -- 1711
					PALETTE.silkLine, -- 1711
					0.42 * breathe, -- 1711
					false, -- 1711
					2 -- 1711
				) -- 1711
				drawBlossomDot( -- 1712
					uiInkDraw, -- 1712
					uiArt, -- 1712
					"set_dot_" .. tostring(i), -- 1712
					panelX + 18, -- 1712
					cy, -- 1712
					14, -- 1712
					PALETTE.rouge, -- 1712
					0.96, -- 1712
					4 -- 1712
				) -- 1712
				fillRadialGlow( -- 1713
					uiGlow, -- 1713
					panelX + 18, -- 1713
					cy, -- 1713
					20, -- 1713
					14, -- 1713
					toColor(PALETTE.rouge, 24 * breathe), -- 1713
					Color(182, 58, 56, 0), -- 1713
					10 -- 1713
				) -- 1713
			else -- 1713
				drawBlossomDot( -- 1715
					uiInkDraw, -- 1715
					uiArt, -- 1715
					"set_dot_" .. tostring(i), -- 1715
					panelX + 18, -- 1715
					cy, -- 1715
					7, -- 1715
					PALETTE.silkDim, -- 1715
					0.42, -- 1715
					3 -- 1715
				) -- 1715
			end -- 1715
			texts:put( -- 1718
				"sm", -- 1719
				row.title, -- 1720
				panelX + 42, -- 1721
				cy, -- 1722
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1723
				0, -- 1724
				0.5, -- 1725
				"Left", -- 1726
				active and 2.4 or 1.6, -- 1727
				active and 1 or 0.88, -- 1728
				0.08 -- 1729
			) -- 1729
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1732
			if val ~= "" then -- 1732
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1734
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1735
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1736
				if frame.mode == "touch" then -- 1736
					local decRect = Rect(decMinX, box.y + 4, 38, box.height - 8) -- 1738
					local incRect = Rect(panelX + panelW - 42, box.y + 4, 38, box.height - 8) -- 1739
					uiInkDraw:drawRect( -- 1740
						decRect, -- 1740
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1740
						0.9, -- 1740
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 1740
					) -- 1740
					uiInkDraw:drawRect( -- 1741
						incRect, -- 1741
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1741
						0.9, -- 1741
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 1741
					) -- 1741
					texts:put( -- 1742
						"sm", -- 1742
						"-", -- 1742
						decRect.x + decRect.width * 0.5, -- 1742
						cy, -- 1742
						toColor(PALETTE.textBright), -- 1742
						0.5, -- 1742
						0.5, -- 1742
						"Center", -- 1742
						0.4, -- 1742
						0.95, -- 1742
						0.06 -- 1742
					) -- 1742
					texts:put( -- 1743
						"sm", -- 1743
						"+", -- 1743
						incRect.x + incRect.width * 0.5, -- 1743
						cy, -- 1743
						toColor(PALETTE.textBright), -- 1743
						0.5, -- 1743
						0.5, -- 1743
						"Center", -- 1743
						0.4, -- 1743
						0.95, -- 1743
						0.06 -- 1743
					) -- 1743
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 1744
					texts:put( -- 1745
						"sm", -- 1745
						val, -- 1745
						valCenterX, -- 1745
						cy, -- 1745
						toColor(valCol), -- 1745
						0.5, -- 1745
						0.5, -- 1745
						"Center", -- 1745
						0.8, -- 1745
						active and 1 or 0.88, -- 1745
						0.08 -- 1745
					) -- 1745
				else -- 1745
					if hoverDec then -- 1745
						uiInkDraw:drawRect( -- 1748
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1748
							toColor(PALETTE.rougeSoft, 90), -- 1748
							0.8, -- 1748
							toColor(PALETTE.amberCore, 165) -- 1748
						) -- 1748
					elseif hoverInc then -- 1748
						uiInkDraw:drawRect( -- 1750
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1750
							toColor(PALETTE.rougeSoft, 90), -- 1750
							0.8, -- 1750
							toColor(PALETTE.amberCore, 165) -- 1750
						) -- 1750
					end -- 1750
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1752
					texts:put( -- 1753
						"sm", -- 1753
						decorated, -- 1753
						panelX + panelW - 24, -- 1753
						cy, -- 1753
						toColor(valCol), -- 1753
						1, -- 1753
						0.5, -- 1753
						"Right", -- 1753
						1, -- 1753
						active and 1 or 0.86, -- 1753
						0.08 -- 1753
					) -- 1753
				end -- 1753
			end -- 1753
			i = i + 1 -- 1702
		end -- 1702
	end -- 1702
	local backY = 40 + frame.safe.bottom * 0.45 -- 1758
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1759
	texts:put( -- 1760
		"xs", -- 1760
		hint, -- 1760
		w * 0.5, -- 1760
		backY + 14, -- 1760
		toColor(PALETTE.textDim), -- 1760
		0.5, -- 1760
		0.5, -- 1760
		"Center", -- 1760
		1.2, -- 1760
		0.84, -- 1760
		0.08 -- 1760
	) -- 1760
	if frame.rightClick then -- 1760
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1760
			self.settingsSelected = hoverRow -- 1764
			applyDelta(rows[hoverRow + 1].id, -1) -- 1765
			self:resetInput() -- 1766
			return false -- 1767
		end -- 1767
		self:emitSound("back") -- 1769
		return true -- 1770
	end -- 1770
	if wheelOnValueRow then -- 1770
		self.settingsSelected = hoverRow -- 1773
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1774
		self:resetInput() -- 1775
		return false -- 1776
	end -- 1776
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1779
	if hit >= 0 then -- 1779
		self.settingsSelected = hit -- 1781
		local rowId = rows[hit + 1].id -- 1782
		local clickDelta = 2 -- 1783
		if rowId ~= "back" then -- 1783
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1783
				clickDelta = -1 -- 1786
			elseif frame.pointer.x >= incMinX then -- 1786
				clickDelta = 1 -- 1788
			end -- 1788
		end -- 1788
		if applyDelta(rowId, clickDelta) then -- 1788
			return true -- 1792
		end -- 1792
		self:resetInput() -- 1794
		return false -- 1795
	end -- 1795
	if frame.keys.left or frame.prevTab then -- 1795
		local id = rows[self.settingsSelected + 1].id -- 1798
		if id ~= "back" then -- 1798
			applyDelta(id, -1) -- 1800
			self:resetInput() -- 1801
		end -- 1801
		return false -- 1803
	end -- 1803
	if frame.keys.right or frame.nextTab then -- 1803
		local id = rows[self.settingsSelected + 1].id -- 1806
		if id ~= "back" then -- 1806
			applyDelta(id, 1) -- 1808
			self:resetInput() -- 1809
		end -- 1809
		return false -- 1811
	end -- 1811
	if frame.keys.confirm then -- 1811
		local id = rows[self.settingsSelected + 1].id -- 1814
		if applyDelta(id, 2) then -- 1814
			return true -- 1816
		end -- 1816
		self:resetInput() -- 1818
		return false -- 1819
	end -- 1819
	return false -- 1821
end -- 1620
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1829
	if assistHintsEnabled == nil then -- 1829
		assistHintsEnabled = true -- 1840
	end -- 1840
	if safeUi == nil then -- 1840
		safeUi = ZERO_SAFE_INSETS -- 1842
	end -- 1842
	if isMaleRoguelike == nil then -- 1842
		isMaleRoguelike = false -- 1843
	end -- 1843
	if showLedgerEntry == nil then -- 1843
		showLedgerEntry = false -- 1844
	end -- 1844
	if canSaveSlots == nil then -- 1844
		canSaveSlots = false -- 1846
	end -- 1846
	self.time = self.time + dt -- 1848
	local frame = self:readFrame(input, uiScale, safeUi) -- 1849
	if self.unsavedExit ~= nil then -- 1849
		return self:drawUnsavedExit( -- 1852
			self.unsavedExit, -- 1852
			frame, -- 1852
			uiDraw, -- 1852
			uiInkDraw, -- 1852
			uiArt, -- 1852
			texts, -- 1852
			w, -- 1852
			h -- 1852
		) -- 1852
	end -- 1852
	if self.pauseShowControls then -- 1852
		local ctrlAct = self:drawControls( -- 1856
			frame, -- 1856
			uiDraw, -- 1856
			uiInkDraw, -- 1856
			uiArt, -- 1856
			uiGlow, -- 1856
			texts, -- 1856
			w, -- 1856
			h, -- 1856
			"返回暂停" -- 1856
		) -- 1856
		if ctrlAct.type == "backTitle" then -- 1856
			self.pauseShowControls = false -- 1858
			self:resetInput() -- 1859
		end -- 1859
		return {type = "none"} -- 1861
	end -- 1861
	if self.pauseShowSettings then -- 1861
		if self:drawPauseSettings( -- 1861
			frame, -- 1865
			input, -- 1865
			uiDraw, -- 1865
			uiInkDraw, -- 1865
			uiArt, -- 1865
			uiGlow, -- 1865
			texts, -- 1865
			w, -- 1865
			h -- 1865
		) then -- 1865
			self.pauseShowSettings = false -- 1866
			self:resetInput() -- 1867
		end -- 1867
		return {type = "none"} -- 1869
	end -- 1869
	if self.pauseShowSaves then -- 1869
		local saveAct = self:drawSavesPanel( -- 1873
			frame, -- 1873
			uiDraw, -- 1873
			uiInkDraw, -- 1873
			uiArt, -- 1873
			uiGlow, -- 1873
			texts, -- 1873
			w, -- 1873
			h, -- 1873
			true, -- 1873
			canSaveSlots -- 1873
		) -- 1873
		if saveAct.type == "backPause" then -- 1873
			self.pauseShowSaves = false -- 1875
			self:resetInput() -- 1876
			return {type = "none"} -- 1877
		end -- 1877
		if saveAct.type == "loadSlot" then -- 1877
			self.pauseShowSaves = false -- 1880
			return saveAct -- 1881
		end -- 1881
		return saveAct -- 1883
	end -- 1883
	if frame.back or frame.rightClick then -- 1883
		self.pauseShowControls = false -- 1887
		self.pauseShowSettings = false -- 1888
		self.pauseShowSaves = false -- 1889
		self:emitSound("pauseClose") -- 1890
		return {type = "resume"} -- 1891
	end -- 1891
	local allowFs = canToggleFullscreen() -- 1894
	local allowQuit = canQuitApp() -- 1895
	local pauseItems = __TS__ArrayFilter( -- 1896
		PAUSE_ITEMS, -- 1896
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1896
	) -- 1896
	if self.pauseSelected >= #pauseItems then -- 1896
		self.pauseSelected = 0 -- 1902
	end -- 1902
	uiDraw:drawRect( -- 1905
		Rect(0, 0, w, h), -- 1905
		Color(8, 10, 16, 102) -- 1905
	) -- 1905
	fillHGradRect( -- 1906
		uiDraw, -- 1906
		0, -- 1906
		0, -- 1906
		w * 0.27 + frame.safe.left, -- 1906
		h, -- 1906
		Color(9, 11, 18, 232), -- 1906
		Color(10, 13, 21, 198) -- 1906
	) -- 1906
	fillHGradRect( -- 1907
		uiDraw, -- 1907
		w * 0.27 + frame.safe.left, -- 1907
		0, -- 1907
		w * 0.21, -- 1907
		h, -- 1907
		Color(10, 13, 21, 198), -- 1907
		Color(10, 13, 21, 0) -- 1907
	) -- 1907
	local menuX = 110 + frame.safe.left * 0.6 -- 1909
	local veryCompact = #pauseItems >= 10 -- 1910
	local compact = #pauseItems > 8 -- 1911
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1912
	uiArt:tryPlace( -- 1913
		"ink_vstream", -- 1913
		"pause_vstream", -- 1913
		menuX - 32, -- 1913
		h * 0.5, -- 1913
		34, -- 1913
		h * 0.78, -- 1913
		{ -- 1913
			color = toColor(PALETTE.silkDim), -- 1914
			opacity = 0.48, -- 1914
			layer = 1 -- 1914
		} -- 1914
	) -- 1914
	drawMistCurve( -- 1916
		uiArt, -- 1916
		"pause_mist", -- 1916
		menuX + 118, -- 1916
		headY - 8, -- 1916
		290, -- 1916
		72, -- 1916
		PALETTE.jadeMist, -- 1916
		0.2, -- 1916
		-1 -- 1916
	) -- 1916
	texts:put( -- 1918
		"banner", -- 1918
		"暂歇", -- 1918
		menuX + 16, -- 1918
		headY, -- 1918
		toColor(PALETTE.textBright), -- 1918
		0, -- 1918
		0.5, -- 1918
		"Left", -- 1918
		10, -- 1918
		0.98, -- 1918
		0.1 -- 1918
	) -- 1918
	texts:put( -- 1919
		"xs", -- 1919
		"月夜暂驻 · 卷页留痕", -- 1919
		menuX + 18, -- 1919
		headY - 36, -- 1919
		toColor(PALETTE.textDim), -- 1919
		0, -- 1919
		0.5, -- 1919
		"Left", -- 1919
		2, -- 1919
		0.8, -- 1919
		0.08 -- 1919
	) -- 1919
	drawHairline( -- 1920
		uiInkDraw, -- 1920
		uiArt, -- 1920
		"pause_div", -- 1920
		menuX + 124, -- 1920
		headY - 56, -- 1920
		240, -- 1920
		PALETTE.silkDim, -- 1920
		0.58, -- 1920
		true, -- 1920
		2 -- 1920
	) -- 1920
	local rowStep = veryCompact and 37 or (compact and 42 or 46) -- 1922
	local rowH = veryCompact and 32 or (compact and 36 or 38) -- 1923
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1924
	local boxes = {} -- 1925
	local i = 0 -- 1926
	do -- 1926
		i = 0 -- 1927
		while i < #pauseItems do -- 1927
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1928
			i = i + 1 -- 1927
		end -- 1927
	end -- 1927
	local prevPauseSel = self.pauseSelected -- 1930
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1931
	if self.pauseSelected ~= prevPauseSel then -- 1931
		self:emitSound("hover") -- 1933
	end -- 1933
	do -- 1933
		i = 0 -- 1936
		while i < #pauseItems do -- 1936
			local iy = boxes[i + 1].y -- 1937
			local active = self.pauseSelected == i -- 1938
			local cy = iy + rowH * 0.5 -- 1939
			local shiftX = active and 10 or 0 -- 1940
			local item = pauseItems[i + 1] -- 1941
			local label = item.zh -- 1942
			if item.id == "retry" and isMaleRoguelike then -- 1942
				label = "重开本轮护送" -- 1944
			elseif item.id == "assist" then -- 1944
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1946
			elseif item.id == "fullscreen" then -- 1946
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1948
			elseif item.id == "settings" then -- 1948
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1950
			end -- 1950
			if active then -- 1950
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1954
				drawSilkRibbon( -- 1955
					uiDraw, -- 1955
					uiArt, -- 1955
					"pause_rib_" .. tostring(i), -- 1955
					menuX + 116, -- 1955
					cy, -- 1955
					282, -- 1955
					rowH, -- 1955
					PALETTE.rougeSoft, -- 1955
					0.54 * breathe, -- 1955
					0 -- 1955
				) -- 1955
				drawHairline( -- 1956
					uiInkDraw, -- 1956
					uiArt, -- 1956
					"pause_line_" .. tostring(i), -- 1956
					menuX + 106, -- 1956
					iy + 3, -- 1956
					210, -- 1956
					PALETTE.silkLine, -- 1956
					0.42 * breathe, -- 1956
					false, -- 1956
					2 -- 1956
				) -- 1956
				drawBlossomDot( -- 1957
					uiInkDraw, -- 1957
					uiArt, -- 1957
					"pause_dot_" .. tostring(i), -- 1957
					menuX + 12, -- 1957
					cy, -- 1957
					15, -- 1957
					PALETTE.rouge, -- 1957
					0.96, -- 1957
					4 -- 1957
				) -- 1957
				fillRadialGlow( -- 1958
					uiGlow, -- 1958
					menuX + 12, -- 1958
					cy, -- 1958
					22, -- 1958
					16, -- 1958
					toColor(PALETTE.rouge, 26 * breathe), -- 1958
					Color(182, 58, 56, 0), -- 1958
					10 -- 1958
				) -- 1958
			else -- 1958
				drawBlossomDot( -- 1960
					uiInkDraw, -- 1960
					uiArt, -- 1960
					"pause_dot_" .. tostring(i), -- 1960
					menuX + 12, -- 1960
					cy, -- 1960
					8, -- 1960
					PALETTE.silkDim, -- 1960
					0.4, -- 1960
					3 -- 1960
				) -- 1960
			end -- 1960
			texts:put( -- 1963
				compact and "sm" or "md", -- 1964
				label, -- 1965
				menuX + 32 + shiftX, -- 1966
				cy, -- 1967
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1968
				0, -- 1969
				0.5, -- 1970
				"Left", -- 1971
				active and 3.4 or 2.2, -- 1972
				active and 1 or 0.88, -- 1973
				0.1 -- 1974
			) -- 1974
			i = i + 1 -- 1936
		end -- 1936
	end -- 1936
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 1978
	texts:put( -- 1979
		"xs", -- 1979
		pauseFooter, -- 1979
		menuX + 12, -- 1979
		38 + frame.safe.bottom * 0.4, -- 1979
		toColor(PALETTE.textDim), -- 1979
		0, -- 1979
		0.5, -- 1979
		"Left", -- 1979
		1.2, -- 1979
		0.86, -- 1979
		0.08 -- 1979
	) -- 1979
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1981
	if hit >= 0 or frame.keys.confirm then -- 1981
		local idx = hit >= 0 and hit or self.pauseSelected -- 1983
		local id = pauseItems[idx + 1].id -- 1984
		if id == "controls" then -- 1984
			self.pauseShowControls = true -- 1986
			self:emitSound("confirm") -- 1987
			self:resetInput() -- 1988
			return {type = "none"} -- 1989
		end -- 1989
		if id == "settings" then -- 1989
			self:openPauseSettings() -- 1992
			self:emitSound("confirm") -- 1993
			return {type = "none"} -- 1994
		end -- 1994
		if id == "saves" then -- 1994
			self:openSaves(true) -- 1997
			self:emitSound("confirm") -- 1998
			return {type = "none"} -- 1999
		end -- 1999
		if id == "ledger" then -- 1999
			if onOpenLedger ~= nil then -- 1999
				onOpenLedger() -- 2003
			end -- 2003
			self.pauseShowControls = false -- 2005
			self.pauseShowSettings = false -- 2006
			self:emitSound("confirm") -- 2007
			return {type = "resume"} -- 2008
		end -- 2008
		if id == "assist" then -- 2008
			if onToggleAssist ~= nil then -- 2008
				onToggleAssist() -- 2012
			end -- 2012
			self:emitSound("toggle") -- 2014
			self:resetInput() -- 2015
			return {type = "none"} -- 2016
		end -- 2016
		if id == "fullscreen" then -- 2016
			self:emitSound("toggle") -- 2019
			self:resetInput() -- 2020
			return {type = "toggleFullscreen"} -- 2021
		end -- 2021
		self.pauseShowControls = false -- 2023
		self.pauseShowSettings = false -- 2024
		if id == "resume" then -- 2024
			self:emitSound("pauseClose") -- 2025
			return {type = "resume"} -- 2025
		end -- 2025
		if id == "retry" then -- 2025
			self:emitSound("confirm") -- 2026
			return {type = "retry"} -- 2026
		end -- 2026
		if id == "chapters" then -- 2026
			self:emitSound("confirm") -- 2027
			return {type = "openChapters"} -- 2027
		end -- 2027
		if id == "quit" then -- 2027
			self:emitSound("back") -- 2028
			return {type = "quit"} -- 2028
		end -- 2028
		self:emitSound("back") -- 2029
		return {type = "toTitle"} -- 2030
	end -- 2030
	return {type = "none"} -- 2032
end -- 1829
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2039
	if frame.back or frame.rightClick then -- 2039
		self:emitSound("back") -- 2050
		return {type = "backTitle"} -- 2051
	end -- 2051
	uiDraw:drawRect( -- 2055
		Rect(0, 0, w, h), -- 2055
		Color(7, 9, 15, 214) -- 2055
	) -- 2055
	local cx = w * 0.5 -- 2056
	local reunion = self.epilogueEnding == "reunion" -- 2057
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2058
	drawMistCurve( -- 2059
		uiArt, -- 2059
		"ep_mist", -- 2059
		cx, -- 2059
		h * 0.62, -- 2059
		620, -- 2059
		120, -- 2059
		accentCol, -- 2059
		0.2, -- 2059
		0 -- 2059
	) -- 2059
	fillRadialGlow( -- 2060
		uiGlow, -- 2060
		cx, -- 2060
		h * 0.68, -- 2060
		220, -- 2060
		140, -- 2060
		toColor(accentCol, 28), -- 2060
		Color(10, 14, 22, 0), -- 2060
		18 -- 2060
	) -- 2060
	local titleY = h * 0.72 -- 2063
	texts:put( -- 2064
		"title", -- 2064
		"向西守望", -- 2064
		cx - 18, -- 2064
		titleY, -- 2064
		toColor(PALETTE.textBright), -- 2064
		0.5, -- 2064
		0.5, -- 2064
		"Center", -- 2064
		12, -- 2064
		0.98, -- 2064
		0.12 -- 2064
	) -- 2064
	drawLoneSeal( -- 2065
		uiInkDraw, -- 2065
		uiArt, -- 2065
		texts, -- 2065
		"ep_seal", -- 2065
		cx + 148, -- 2065
		titleY - 2, -- 2065
		24, -- 2065
		46, -- 2065
		"守", -- 2065
		"望", -- 2065
		PALETTE.sealRed, -- 2065
		PALETTE.sealText, -- 2065
		0.94, -- 2065
		4 -- 2065
	) -- 2065
	drawHairline( -- 2066
		uiInkDraw, -- 2066
		uiArt, -- 2066
		"ep_div", -- 2066
		cx, -- 2066
		titleY - 46, -- 2066
		360, -- 2066
		PALETTE.silkDim, -- 2066
		0.62, -- 2066
		true, -- 2066
		2 -- 2066
	) -- 2066
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2068
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2069
	texts:put( -- 2072
		"md", -- 2072
		endingTitle, -- 2072
		cx, -- 2072
		titleY - 76, -- 2072
		toColor(PALETTE.amberCore), -- 2072
		0.5, -- 2072
		0.5, -- 2072
		"Center", -- 2072
		3.2, -- 2072
		0.96, -- 2072
		0.08 -- 2072
	) -- 2072
	texts:put( -- 2073
		"sm", -- 2073
		verse, -- 2073
		cx, -- 2073
		titleY - 114, -- 2073
		toColor(PALETTE.textMid), -- 2073
		0.5, -- 2073
		0.5, -- 2073
		"Center", -- 2073
		1, -- 2073
		0.92, -- 2073
		0.08 -- 2073
	) -- 2073
	if self.epilogueBothCleared then -- 2073
		drawSilkVeil( -- 2076
			uiDraw, -- 2076
			uiArt, -- 2076
			"ep_well_veil", -- 2076
			cx, -- 2076
			titleY - 152, -- 2076
			560, -- 2076
			30, -- 2076
			PALETTE.inkWarm, -- 2076
			0.68, -- 2076
			0 -- 2076
		) -- 2076
		texts:put( -- 2077
			"xs", -- 2077
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2077
			cx, -- 2077
			titleY - 152, -- 2077
			toColor(PALETTE.cyanCore), -- 2077
			0.5, -- 2077
			0.5, -- 2077
			"Center", -- 2077
			1, -- 2077
			0.9, -- 2077
			0.08 -- 2077
		) -- 2077
	end -- 2077
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2080
	local btnW = 286 -- 2085
	local btnH = 44 -- 2086
	local gap = 14 -- 2087
	local baseY = math.max(150, h * 0.34) -- 2088
	local boxes = {} -- 2089
	local i = 0 -- 2090
	do -- 2090
		i = 0 -- 2091
		while i < #items do -- 2091
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2092
			i = i + 1 -- 2091
		end -- 2091
	end -- 2091
	local prevEpSel = self.epilogueSelected -- 2094
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2095
	if self.epilogueSelected ~= prevEpSel then -- 2095
		self:emitSound("hover") -- 2097
	end -- 2097
	do -- 2097
		i = 0 -- 2100
		while i < #items do -- 2100
			local box = boxes[i + 1] -- 2101
			local active = self.epilogueSelected == i -- 2102
			local cy = box.y + box.height * 0.5 -- 2103
			if active then -- 2103
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2105
				drawSilkRibbon( -- 2106
					uiDraw, -- 2106
					uiArt, -- 2106
					"ep_rib_" .. tostring(i), -- 2106
					cx, -- 2106
					cy, -- 2106
					btnW + 24, -- 2106
					btnH, -- 2106
					PALETTE.rougeSoft, -- 2106
					0.62 * breathe, -- 2106
					0 -- 2106
				) -- 2106
				drawHairline( -- 2107
					uiInkDraw, -- 2107
					uiArt, -- 2107
					"ep_line_" .. tostring(i), -- 2107
					cx, -- 2107
					box.y + 3, -- 2107
					btnW - 44, -- 2107
					PALETTE.silkLine, -- 2107
					0.48 * breathe, -- 2107
					false, -- 2107
					2 -- 2107
				) -- 2107
				drawBlossomDot( -- 2108
					uiInkDraw, -- 2108
					uiArt, -- 2108
					"ep_dot_" .. tostring(i), -- 2108
					box.x + 22, -- 2108
					cy, -- 2108
					13, -- 2108
					PALETTE.rouge, -- 2108
					0.96, -- 2108
					4 -- 2108
				) -- 2108
			else -- 2108
				drawSilkVeil( -- 2110
					uiDraw, -- 2110
					uiArt, -- 2110
					"ep_idle_" .. tostring(i), -- 2110
					cx, -- 2110
					cy, -- 2110
					btnW, -- 2110
					btnH - 2, -- 2110
					PALETTE.inkWash, -- 2110
					0.58, -- 2110
					0 -- 2110
				) -- 2110
				drawBlossomDot( -- 2111
					uiInkDraw, -- 2111
					uiArt, -- 2111
					"ep_dot_" .. tostring(i), -- 2111
					box.x + 22, -- 2111
					cy, -- 2111
					8, -- 2111
					PALETTE.silkDim, -- 2111
					0.42, -- 2111
					3 -- 2111
				) -- 2111
			end -- 2111
			texts:put( -- 2113
				"sm", -- 2114
				items[i + 1].zh, -- 2115
				cx + 6, -- 2116
				cy, -- 2117
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2118
				0.5, -- 2119
				0.5, -- 2120
				"Center", -- 2121
				active and 2.6 or 1.6, -- 2122
				active and 1 or 0.88, -- 2123
				0.08 -- 2124
			) -- 2124
			i = i + 1 -- 2100
		end -- 2100
	end -- 2100
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2128
	texts:put( -- 2129
		"xs", -- 2129
		footer, -- 2129
		cx, -- 2129
		38 + frame.safe.bottom * 0.4, -- 2129
		toColor(PALETTE.textDim), -- 2129
		0.5, -- 2129
		0.5, -- 2129
		"Center", -- 2129
		1.2, -- 2129
		0.84, -- 2129
		0.08 -- 2129
	) -- 2129
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2131
	if hit >= 0 or frame.keys.confirm then -- 2131
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2133
		local id = items[idx + 1].id -- 2134
		if id == "history" then -- 2134
			self:emitSound("confirm") -- 2135
			return {type = "openHistory"} -- 2135
		end -- 2135
		if id == "replay" then -- 2135
			self:emitSound("start") -- 2136
			return {type = "replayStory"} -- 2136
		end -- 2136
		self:emitSound("back") -- 2137
		return {type = "backTitle"} -- 2138
	end -- 2138
	return {type = "none"} -- 2140
end -- 2039
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2147
	if frame.back or frame.rightClick then -- 2147
		self:emitSound("back") -- 2158
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2159
	end -- 2159
	local total = #HISTORY_CARDS -- 2162
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 then -- 2162
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2164
		self:emitSound("toggle") -- 2165
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 then -- 2165
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2167
		self:emitSound("toggle") -- 2168
	end -- 2168
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2170
	uiDraw:drawRect( -- 2172
		Rect(0, 0, w, h), -- 2172
		Color(7, 9, 15, 206) -- 2172
	) -- 2172
	local cx = w * 0.5 -- 2173
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2174
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2175
	local px = cx - pageW * 0.5 -- 2176
	local py = (h - pageH) * 0.5 + 14 -- 2177
	local midY = py + pageH * 0.5 -- 2178
	uiArt:tryPlace( -- 2180
		"ink_frame_mask", -- 2180
		"hist_shadow", -- 2180
		cx, -- 2180
		midY - 6, -- 2180
		pageW + 52, -- 2180
		pageH + 46, -- 2180
		{ -- 2180
			color = toColor(PALETTE.voidDark), -- 2181
			opacity = 0.84, -- 2181
			layer = -1 -- 2181
		} -- 2181
	) -- 2181
	if not uiArt:tryPlace( -- 2181
		"ink_song_paper", -- 2183
		"hist_paper", -- 2183
		cx, -- 2183
		midY, -- 2183
		pageW, -- 2183
		pageH, -- 2183
		{opacity = 0.98, layer = 1} -- 2183
	) then -- 2183
		uiDraw:drawRect( -- 2184
			Rect(px, py, pageW, pageH), -- 2184
			toColor(PALETTE.xuanPaper, 248), -- 2184
			1, -- 2184
			toColor(PALETTE.silkDim, 180) -- 2184
		) -- 2184
	end -- 2184
	fillRadialGlow( -- 2186
		uiGlow, -- 2186
		cx, -- 2186
		midY + 40, -- 2186
		260, -- 2186
		140, -- 2186
		Color(236, 224, 202, 16), -- 2186
		Color(236, 224, 202, 0), -- 2186
		14 -- 2186
	) -- 2186
	local inX = px + 42 -- 2189
	local inY = py + 32 -- 2190
	local inW = pageW - 84 -- 2191
	local inH = pageH - 64 -- 2192
	local redSilk = toColor(PALETTE.rouge, 118) -- 2193
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2194
	uiInkDraw:drawRect( -- 2195
		Rect(inX, inY, inW, inH), -- 2195
		Color(0, 0, 0, 0), -- 2195
		0.95, -- 2195
		redSilk -- 2195
	) -- 2195
	uiInkDraw:drawRect( -- 2196
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2196
		Color(0, 0, 0, 0), -- 2196
		0.55, -- 2196
		redSilkFaint -- 2196
	) -- 2196
	local headY = inY + inH - 30 -- 2199
	texts:put( -- 2200
		"md", -- 2200
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2200
		inX + 20, -- 2200
		headY, -- 2200
		toColor(PALETTE.xuanInk), -- 2200
		0, -- 2200
		0.5, -- 2200
		"Left", -- 2200
		2, -- 2200
		0.96, -- 2200
		0 -- 2200
	) -- 2200
	texts:put( -- 2201
		"xs", -- 2201
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2201
		inX + inW - 20, -- 2201
		headY, -- 2201
		toColor(PALETTE.rouge), -- 2201
		1, -- 2201
		0.5, -- 2201
		"Right", -- 2201
		1.8, -- 2201
		0.88, -- 2201
		0 -- 2201
	) -- 2201
	uiInkDraw:drawSegment( -- 2202
		Vec2(inX + 14, headY - 22), -- 2202
		Vec2(inX + inW - 14, headY - 22), -- 2202
		0.85, -- 2202
		redSilk -- 2202
	) -- 2202
	texts:put( -- 2205
		"xs", -- 2205
		card.subtitle, -- 2205
		inX + 20, -- 2205
		headY - 42, -- 2205
		toColor(PALETTE.xuanInkSub), -- 2205
		0, -- 2205
		0.5, -- 2205
		"Left", -- 2205
		1.4, -- 2205
		0.86, -- 2205
		0 -- 2205
	) -- 2205
	local function wrapZh(src, maxUnits) -- 2208
		local out = {} -- 2209
		local buf = "" -- 2210
		local units = 0 -- 2211
		local ci = 0 -- 2212
		while ci < #src do -- 2212
			local b = __TS__StringCharCodeAt(src, ci) -- 2214
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2215
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2216
			local u = b < 128 and 0.56 or 1.02 -- 2217
			if units + u > maxUnits and buf ~= "" then -- 2217
				out[#out + 1] = buf -- 2219
				buf = ch -- 2220
				units = u -- 2221
			else -- 2221
				buf = buf .. ch -- 2223
				units = units + u -- 2224
			end -- 2224
			ci = ci + step -- 2226
		end -- 2226
		if buf ~= "" then -- 2226
			out[#out + 1] = buf -- 2229
		end -- 2229
		return out -- 2231
	end -- 2208
	local charsPerLine = math.max( -- 2234
		24, -- 2234
		math.floor((inW - 44) / 20) -- 2234
	) -- 2234
	local cursorY = headY - 76 -- 2235
	local pi = 0 -- 2236
	do -- 2236
		pi = 0 -- 2237
		while pi < #card.paragraphs do -- 2237
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2238
			local li = 0 -- 2239
			do -- 2239
				li = 0 -- 2240
				while li < #lines do -- 2240
					texts:put( -- 2241
						"sm", -- 2241
						lines[li + 1], -- 2241
						inX + 22, -- 2241
						cursorY, -- 2241
						toColor(PALETTE.xuanInk), -- 2241
						0, -- 2241
						0.5, -- 2241
						"Left", -- 2241
						0.6, -- 2241
						0.94, -- 2241
						0 -- 2241
					) -- 2241
					cursorY = cursorY - 30 -- 2242
					li = li + 1 -- 2240
				end -- 2240
			end -- 2240
			cursorY = cursorY - 12 -- 2244
			pi = pi + 1 -- 2237
		end -- 2237
	end -- 2237
	local footY = inY + 26 -- 2248
	uiInkDraw:drawSegment( -- 2249
		Vec2(inX + 14, footY + 20), -- 2249
		Vec2(inX + inW - 14, footY + 20), -- 2249
		0.6, -- 2249
		redSilkFaint -- 2249
	) -- 2249
	texts:put( -- 2250
		"xs", -- 2250
		card.footnote, -- 2250
		inX + 20, -- 2250
		footY, -- 2250
		toColor(PALETTE.xuanInkSub), -- 2250
		0, -- 2250
		0.5, -- 2250
		"Left", -- 2250
		0.4, -- 2250
		0.84, -- 2250
		0 -- 2250
	) -- 2250
	local navY = math.max(30, py - 48) -- 2253
	local prevBox = Rect(cx - 290, navY, 132, 34) -- 2254
	local nextBox = Rect(cx + 158, navY, 132, 34) -- 2255
	local backBox = Rect(cx - 88, navY, 176, 34) -- 2256
	local function drawNavBtn(box, tag, label) -- 2258
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2259
		drawSilkVeil( -- 2260
			uiDraw, -- 2260
			uiArt, -- 2260
			"hist_btn_" .. tag, -- 2260
			box.x + box.width * 0.5, -- 2260
			box.y + box.height * 0.5, -- 2260
			box.width, -- 2260
			box.height, -- 2260
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2260
			hover and 0.86 or 0.72, -- 2260
			2 -- 2260
		) -- 2260
		texts:put( -- 2261
			"xs", -- 2261
			label, -- 2261
			box.x + box.width * 0.5, -- 2261
			box.y + box.height * 0.5, -- 2261
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2261
			0.5, -- 2261
			0.5, -- 2261
			"Center", -- 2261
			1.4, -- 2261
			0.94, -- 2261
			0.08 -- 2261
		) -- 2261
		return hover and frame.click -- 2262
	end -- 2258
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2258
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2266
		self:emitSound("toggle") -- 2267
	end -- 2267
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2267
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2270
		self:emitSound("toggle") -- 2271
	end -- 2271
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2271
		self:emitSound("back") -- 2274
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2275
	end -- 2275
	if frame.keys.confirm then -- 2275
		if self.historyCardIndex + 1 < total then -- 2275
			self.historyCardIndex = self.historyCardIndex + 1 -- 2280
			self:emitSound("toggle") -- 2281
		else -- 2281
			self:emitSound("back") -- 2283
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2284
		end -- 2284
	end -- 2284
	return {type = "none"} -- 2287
end -- 2147
return ____exports -- 2147