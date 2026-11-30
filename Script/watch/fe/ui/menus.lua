-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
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
function MenuRenderer.prototype.openChapters(self, roomIndex) -- 340
	self.chaptersFromPause = roomIndex ~= nil -- 341
	self.chapterSelected = math.max( -- 342
		0, -- 342
		__TS__ArrayFindIndex( -- 342
			CHAPTERS, -- 342
			function(____, chapter) return chapter.roomIndex == roomIndex end -- 342
		) -- 342
	) -- 342
	self.pauseShowControls = false -- 343
	self.pauseShowSettings = false -- 344
	self.pauseShowSaves = false -- 345
	self.titleConfirmNewGame = false -- 346
	self:resetInput() -- 347
end -- 340
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 350
	self.unsavedExit = action -- 351
	self.unsavedExitSel = 1 -- 352
	self:resetInput() -- 353
end -- 350
function MenuRenderer.prototype.openPause(self) -- 356
	self.unsavedExit = nil -- 357
	self.pauseSelected = 0 -- 358
	self.pauseShowControls = false -- 359
	self.pauseShowSettings = false -- 360
	self.pauseShowSaves = false -- 361
	self.saveConfirmKind = "" -- 362
	self:resetInput() -- 363
end -- 356
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 366
	if ending == nil then -- 366
		ending = "lamp" -- 366
	end -- 366
	if bothCleared == nil then -- 366
		bothCleared = false -- 366
	end -- 366
	self.epilogueEnding = ending -- 367
	self.epilogueBothCleared = bothCleared -- 368
	self.epilogueSelected = 0 -- 369
	self:resetInput() -- 370
end -- 366
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 373
	if fromEpilogue == nil then -- 373
		fromEpilogue = true -- 373
	end -- 373
	self.historyFromEpilogue = fromEpilogue -- 374
	self.historyCardIndex = 0 -- 375
	self:resetInput() -- 376
end -- 373
function MenuRenderer.prototype.triggerBack(self) -- 380
	self.queuedBack = true -- 381
end -- 380
function MenuRenderer.prototype.resetInput(self) -- 385
	self.queuedKeys = {} -- 386
	self.queuedBack = false -- 387
	self.queuedSkip = false -- 388
	self.controlsTabManual = false -- 389
end -- 385
function MenuRenderer.prototype.onKeyEvent(self, key) -- 393
	self.queuedSkip = true -- 394
	if key == "Up" or key == "W" then -- 394
		self.queuedKeys.up = true -- 396
	elseif key == "Down" or key == "S" then -- 396
		self.queuedKeys.down = true -- 398
	elseif key == "Left" or key == "A" then -- 398
		self.queuedKeys.left = true -- 400
	elseif key == "Right" or key == "D" then -- 400
		self.queuedKeys.right = true -- 402
	elseif key == "Return" or key == "Space" then -- 402
		self.queuedKeys.confirm = true -- 404
	elseif key == "Escape" then -- 404
		self.queuedBack = true -- 406
	end -- 406
end -- 393
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 410
	local queued = self.queuedKeys -- 411
	local guarded = self.splashGuardT > 0 -- 412
	local useUiPtr = input.uiInside or input.uiPressed -- 415
	local rawX = useUiPtr and input.uiX or input.mx -- 416
	local rawY = useUiPtr and input.uiY or input.my -- 417
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 418
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 419
	local ____useUiPtr_0 -- 420
	if useUiPtr then -- 420
		____useUiPtr_0 = input.uiInside -- 420
	else -- 420
		____useUiPtr_0 = input.inside -- 420
	end -- 420
	local inside = ____useUiPtr_0 -- 420
	local ____useUiPtr_1 -- 421
	if useUiPtr then -- 421
		____useUiPtr_1 = input.uiInside and input.uiPressed -- 421
	else -- 421
		____useUiPtr_1 = input.inside and input.fire.pressed -- 421
	end -- 421
	local click = ____useUiPtr_1 -- 421
	local touchMode = input:isTouchMode() -- 422
	local frame = { -- 424
		keys = { -- 425
			up = queued.up == true or input.navUp, -- 426
			down = queued.down == true or input.navDown, -- 427
			left = queued.left == true or input.navLeft, -- 428
			right = queued.right == true or input.navRight, -- 429
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 430
		}, -- 430
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 432
		prevTab = input.navPrevTab, -- 433
		nextTab = input.navNextTab, -- 434
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 435
		pointer = Vec2(rawX / scale, rawY / scale), -- 436
		inside = inside, -- 437
		click = not guarded and click, -- 438
		rightClick = not guarded and input.uiRightPressed, -- 439
		wheelY = input.uiWheelY, -- 440
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 441
		mode = input.inputMode, -- 442
		layout = input.gamepadLayout, -- 443
		safe = safe -- 444
	} -- 444
	self.queuedKeys = {} -- 446
	self.queuedBack = false -- 447
	self.queuedSkip = false -- 448
	return frame -- 449
end -- 410
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 452
	if allowWheel == nil then -- 452
		allowWheel = true -- 452
	end -- 452
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 453
	if frame.click and hit >= 0 then -- 453
		return hit -- 455
	end -- 455
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 455
		return (selected + #boxes - 1) % #boxes -- 458
	end -- 458
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 458
		return (selected + 1) % #boxes -- 461
	end -- 461
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 463
end -- 452
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 466
	if safeUi == nil then -- 466
		safeUi = ZERO_SAFE_INSETS -- 482
	end -- 482
	self.time = self.time + dt -- 484
	if self.splashGuardT > 0 then -- 484
		self.splashGuardT = math.max( -- 486
			0, -- 486
			self.splashGuardT - math.min( -- 486
				0.05, -- 486
				math.max(0, dt) -- 486
			) -- 486
		) -- 486
	end -- 486
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 488
	if screen ~= "splash" or splashDissolving then -- 488
		local artW = math.max(w, h * 16 / 9) -- 490
		local artH = artW * 9 / 16 -- 491
		if not backdropArt:tryPlace( -- 491
			"title_backdrop", -- 492
			"menu_landscape", -- 492
			w * 0.5, -- 492
			(h - artH) * 0.5, -- 492
			artW, -- 492
			artH -- 492
		) then -- 492
			stage:drawMenuBackdrop( -- 493
				bgDraw, -- 493
				bgGlow, -- 493
				w, -- 493
				h, -- 493
				self.time -- 493
			) -- 493
		end -- 493
	end -- 493
	local frame = self:readFrame(input, uiScale, safeUi) -- 497
	w = w / uiScale -- 498
	h = h / uiScale -- 499
	if screen == "splash" then -- 499
		return self:drawSplash( -- 502
			dt, -- 502
			frame, -- 502
			uiDraw, -- 502
			uiArt, -- 502
			texts, -- 502
			w, -- 502
			h -- 502
		) -- 502
	end -- 502
	if screen == "title" then -- 502
		return self:drawTitle( -- 505
			frame, -- 505
			uiDraw, -- 505
			uiInkDraw, -- 505
			uiArt, -- 505
			uiGlow, -- 505
			texts, -- 505
			w, -- 505
			h -- 505
		) -- 505
	end -- 505
	if screen == "chapters" then -- 505
		return self:drawChapters( -- 508
			frame, -- 508
			uiDraw, -- 508
			uiInkDraw, -- 508
			uiArt, -- 508
			uiGlow, -- 508
			texts, -- 508
			w, -- 508
			h -- 508
		) -- 508
	end -- 508
	if screen == "saves" then -- 508
		return self:drawSavesPanel( -- 511
			frame, -- 511
			uiDraw, -- 511
			uiInkDraw, -- 511
			uiArt, -- 511
			uiGlow, -- 511
			texts, -- 511
			w, -- 511
			h, -- 511
			false, -- 511
			false -- 511
		) -- 511
	end -- 511
	if screen == "settings" then -- 511
		if self:drawPauseSettings( -- 511
			frame, -- 514
			input, -- 514
			uiDraw, -- 514
			uiInkDraw, -- 514
			uiArt, -- 514
			uiGlow, -- 514
			texts, -- 514
			w, -- 514
			h -- 514
		) then -- 514
			return {type = "backTitle"} -- 515
		end -- 515
		return {type = "none"} -- 517
	end -- 517
	if screen == "epilogue" then -- 517
		return self:drawEpilogue( -- 520
			frame, -- 520
			uiDraw, -- 520
			uiInkDraw, -- 520
			uiArt, -- 520
			uiGlow, -- 520
			texts, -- 520
			w, -- 520
			h -- 520
		) -- 520
	end -- 520
	if screen == "history" then -- 520
		return self:drawHistory( -- 523
			frame, -- 523
			uiDraw, -- 523
			uiInkDraw, -- 523
			uiArt, -- 523
			uiGlow, -- 523
			texts, -- 523
			w, -- 523
			h -- 523
		) -- 523
	end -- 523
	return self:drawControls( -- 525
		frame, -- 525
		uiDraw, -- 525
		uiInkDraw, -- 525
		uiArt, -- 525
		uiGlow, -- 525
		texts, -- 525
		w, -- 525
		h -- 525
	) -- 525
end -- 466
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 534
	local safeDt = math.min( -- 543
		0.1, -- 543
		math.max(0, dt) -- 543
	) -- 543
	self.splashTime = self.splashTime + safeDt -- 544
	local t = self.splashTime -- 545
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 547
	if wantSkip or t >= 4.65 then -- 547
		self.splashTime = 0 -- 549
		if wantSkip then -- 549
			self.splashGuardT = 0.18 -- 551
		end -- 551
		return {type = "splashDone"} -- 553
	end -- 553
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 556
	local bgR = t < 2.2 and 13 or 11 -- 557
	local bgG = t < 2.2 and 16 or 13 -- 558
	local bgB = t < 2.2 and 24 or 19 -- 559
	uiDraw:drawRect( -- 560
		Rect(0, 0, w, h), -- 560
		Color( -- 560
			bgR, -- 560
			bgG, -- 560
			bgB, -- 560
			math.floor(255 * fadeOutCurtain + 0.5) -- 560
		) -- 560
	) -- 560
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 562
		if localT <= 0 or localT >= endT then -- 562
			return 0 -- 563
		end -- 563
		if localT < fadeIn then -- 563
			local u = localT / fadeIn -- 565
			return u * u * (3 - 2 * u) -- 566
		end -- 566
		if localT <= holdEnd then -- 566
			return 1 -- 568
		end -- 568
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 569
		return 1 - u * u * (3 - 2 * u) -- 570
	end -- 562
	if t < 2.2 then -- 562
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 574
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 575
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 576
		if not uiArt:tryPlace( -- 576
			"brand_team_logo", -- 577
			"splash_team_logo", -- 577
			w * 0.5, -- 577
			h * 0.54, -- 577
			logoH * 2, -- 577
			logoH, -- 577
			{opacity = alpha, layer = 2} -- 577
		) then -- 577
			texts:put( -- 578
				"banner", -- 578
				"OUTSIDER", -- 578
				w * 0.5, -- 578
				h * 0.52, -- 578
				toColor(PALETTE.textBright), -- 578
				0.5, -- 578
				0.5, -- 578
				"Center", -- 578
				6, -- 578
				alpha, -- 578
				0 -- 578
			) -- 578
		end -- 578
		texts:put( -- 580
			"xs", -- 580
			"Powered by Dora SSR", -- 580
			w * 0.5, -- 580
			58 + frame.safe.bottom * 0.4, -- 580
			toColor(PALETTE.textDim), -- 580
			0.5, -- 580
			0.5, -- 580
			"Center", -- 580
			1.8, -- 580
			alpha * 0.62, -- 580
			0 -- 580
		) -- 580
	elseif t < 4.25 then -- 580
		local localT = t - 2.2 -- 582
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 583
		local sway = math.sin(localT * 1.1) * 8 -- 584
		drawMistCurve( -- 585
			uiArt, -- 585
			"splash_game_mist", -- 585
			w * 0.5 + sway, -- 585
			h * 0.46, -- 585
			560, -- 585
			110, -- 585
			PALETTE.jadeMist, -- 585
			0.16 * alpha, -- 585
			1 -- 585
		) -- 585
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 586
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 587
		if not uiArt:tryPlace( -- 587
			"brand_game_logo_h", -- 588
			"splash_game_logo", -- 588
			w * 0.5, -- 588
			h * 0.52, -- 588
			logoH * 2.4, -- 588
			logoH, -- 588
			{opacity = alpha, layer = 2} -- 588
		) then -- 588
			texts:put( -- 589
				"title", -- 589
				"向西守望", -- 589
				w * 0.5, -- 589
				h * 0.52, -- 589
				toColor(PALETTE.textBright), -- 589
				0.5, -- 589
				0.5, -- 589
				"Center", -- 589
				8, -- 589
				alpha, -- 589
				0 -- 589
			) -- 589
		end -- 589
	end -- 589
	if t >= 0.35 and t < 4.15 then -- 589
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 594
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 595
		texts:put( -- 596
			"xs", -- 596
			skipText, -- 596
			w - 48 - frame.safe.right * 0.6, -- 596
			36 + frame.safe.bottom * 0.4, -- 596
			toColor(PALETTE.textDim), -- 596
			1, -- 596
			0.5, -- 596
			"Right", -- 596
			1.4, -- 596
			hintA, -- 596
			0 -- 596
		) -- 596
	end -- 596
	return {type = "none"} -- 599
end -- 534
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 602
	fillHGradRect( -- 612
		uiDraw, -- 612
		0, -- 612
		0, -- 612
		w * 0.22 + frame.safe.left * 0.5, -- 612
		h, -- 612
		Color(9, 11, 18, 192), -- 612
		Color(9, 11, 18, 116) -- 612
	) -- 612
	fillHGradRect( -- 613
		uiDraw, -- 613
		w * 0.22 + frame.safe.left * 0.5, -- 613
		0, -- 613
		w * 0.28, -- 613
		h, -- 613
		Color(9, 11, 18, 116), -- 613
		Color(9, 11, 18, 0) -- 613
	) -- 613
	fillVGradRect( -- 614
		uiDraw, -- 614
		0, -- 614
		0, -- 614
		w, -- 614
		78, -- 614
		Color(8, 10, 16, 138), -- 614
		Color(8, 10, 16, 0) -- 614
	) -- 614
	local extraH = math.max(0, h - 720) -- 616
	local titleX = 148 + frame.safe.left * 0.6 -- 617
	local topY = h - 104 - frame.safe.top * 0.4 -- 618
	local charStep = 66 -- 619
	local sway = math.sin(self.time * 0.7) * 5 -- 620
	drawMistCurve( -- 621
		uiArt, -- 621
		"title_mist_wisp", -- 621
		titleX + 86 + sway, -- 621
		topY - 122, -- 621
		340, -- 621
		82, -- 621
		PALETTE.jadeMist, -- 621
		0.2, -- 621
		-1 -- 621
	) -- 621
	uiArt:tryPlace( -- 622
		"ink_petal_mist", -- 622
		"title_petals", -- 622
		titleX + 12, -- 622
		topY - 102, -- 622
		230, -- 622
		210, -- 622
		{ -- 622
			color = toColor(PALETTE.inkMist), -- 623
			opacity = 0.4, -- 623
			layer = -1 -- 623
		} -- 623
	) -- 623
	local placedBrandTitle = uiArt:tryPlace( -- 627
		"brand_game_logo_v", -- 627
		"title_brand_v", -- 627
		titleX + 22, -- 627
		topY - 106, -- 627
		240, -- 627
		304, -- 627
		{opacity = 0.98, layer = 3} -- 627
	) -- 627
	if not placedBrandTitle then -- 627
		uiArt:tryPlace( -- 631
			"ink_vstream", -- 631
			"title_vstream", -- 631
			titleX - 48, -- 631
			topY - 100, -- 631
			34, -- 631
			290, -- 631
			{ -- 631
				color = toColor(PALETTE.silkDim), -- 632
				opacity = 0.48, -- 632
				layer = 1 -- 632
			} -- 632
		) -- 632
		local c = 0 -- 634
		do -- 634
			c = 0 -- 635
			while c < #VERTICAL_TITLE do -- 635
				texts:put( -- 636
					"title", -- 637
					VERTICAL_TITLE[c + 1], -- 638
					titleX, -- 639
					topY - c * charStep, -- 640
					toColor(PALETTE.textBright), -- 641
					0.5, -- 642
					0.5, -- 643
					"Center", -- 644
					0, -- 645
					0.98, -- 646
					0.1, -- 647
					Color(8, 10, 16, 210) -- 648
				) -- 648
				c = c + 1 -- 635
			end -- 635
		end -- 635
		drawLoneSeal( -- 651
			uiInkDraw, -- 652
			uiArt, -- 653
			texts, -- 654
			"title_lone_seal", -- 655
			titleX + 46, -- 656
			topY - 3 * charStep + 8, -- 657
			26, -- 658
			52, -- 659
			"守", -- 660
			"望", -- 661
			PALETTE.sealRed, -- 662
			PALETTE.sealText, -- 663
			0.94, -- 664
			4 -- 665
		) -- 665
	end -- 665
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 670
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 671
	local poemStep = 22 -- 672
	local p = 0 -- 673
	do -- 673
		p = 0 -- 674
		while p < #EPIGRAPH_RIGHT do -- 674
			local ch = EPIGRAPH_RIGHT[p + 1] -- 675
			if ch ~= "" then -- 675
				texts:put( -- 677
					"xs", -- 677
					ch, -- 677
					colRightX, -- 677
					topY - 22 - p * poemStep, -- 677
					toColor(PALETTE.textMid), -- 677
					0.5, -- 677
					0.5, -- 677
					"Center", -- 677
					0, -- 677
					0.86, -- 677
					0.08 -- 677
				) -- 677
			end -- 677
			p = p + 1 -- 674
		end -- 674
	end -- 674
	do -- 674
		p = 0 -- 680
		while p < #EPIGRAPH_LEFT do -- 680
			texts:put( -- 681
				"xs", -- 681
				EPIGRAPH_LEFT[p + 1], -- 681
				colLeftX, -- 681
				topY - 68 - p * poemStep, -- 681
				toColor(PALETTE.amberCore), -- 681
				0.5, -- 681
				0.5, -- 681
				"Center", -- 681
				0, -- 681
				0.9, -- 681
				0.08 -- 681
			) -- 681
			p = p + 1 -- 680
		end -- 680
	end -- 680
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 685
		TITLE_ITEMS, -- 687
		function(____, it) return it.id ~= "quit" end -- 687
	) -- 687
	local items = self.hasSession and ({ -- 688
		{id = "continue", zh = "继续游戏"}, -- 689
		table.unpack(baseItems) -- 689
	}) or baseItems -- 689
	if self.selected >= #items then -- 689
		self.selected = 0 -- 692
	end -- 692
	local denseTitle = #items >= 6 -- 694
	local veryDenseTitle = #items >= 7 -- 695
	local menuX = 112 + frame.safe.left * 0.6 -- 696
	local btnW = 280 -- 697
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 698
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 699
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 700
	local boxes = {} -- 701
	local i = 0 -- 702
	do -- 702
		i = 0 -- 703
		while i < #items do -- 703
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 704
			i = i + 1 -- 703
		end -- 703
	end -- 703
	if not self.titleConfirmNewGame then -- 703
		local prevTitleSel = self.selected -- 708
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 709
		if self.selected ~= prevTitleSel then -- 709
			self:emitSound("hover") -- 711
		end -- 711
	end -- 711
	do -- 711
		i = 0 -- 715
		while i < #items do -- 715
			local by = boxes[i + 1].y -- 716
			local active = not self.titleConfirmNewGame and self.selected == i -- 717
			local cy = by + btnH * 0.5 -- 718
			local shiftX = active and 10 or 0 -- 719
			if active then -- 719
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 722
				drawSilkRibbon( -- 723
					uiDraw, -- 723
					uiArt, -- 723
					"title_rib_red_" .. tostring(i), -- 723
					menuX + 124, -- 723
					cy, -- 723
					290, -- 723
					btnH, -- 723
					PALETTE.rougeSoft, -- 723
					0.52 * breathe, -- 723
					0 -- 723
				) -- 723
				drawHairline( -- 724
					uiInkDraw, -- 724
					uiArt, -- 724
					"title_rib_line_" .. tostring(i), -- 724
					menuX + 114, -- 724
					by + 4, -- 724
					230, -- 724
					PALETTE.silkLine, -- 724
					0.42 * breathe, -- 724
					false, -- 724
					2 -- 724
				) -- 724
				drawBlossomDot( -- 725
					uiInkDraw, -- 725
					uiArt, -- 725
					"title_dot_" .. tostring(i), -- 725
					menuX + 14, -- 725
					cy, -- 725
					15, -- 725
					PALETTE.rouge, -- 725
					0.96, -- 725
					4 -- 725
				) -- 725
				fillRadialGlow( -- 726
					uiGlow, -- 726
					menuX + 14, -- 726
					cy, -- 726
					22, -- 726
					16, -- 726
					toColor(PALETTE.rouge, 28 * breathe), -- 726
					Color(182, 58, 56, 0), -- 726
					10 -- 726
				) -- 726
			else -- 726
				drawBlossomDot( -- 728
					uiInkDraw, -- 728
					uiArt, -- 728
					"title_dot_" .. tostring(i), -- 728
					menuX + 14, -- 728
					cy, -- 728
					8, -- 728
					PALETTE.silkDim, -- 728
					0.4, -- 728
					3 -- 728
				) -- 728
			end -- 728
			texts:put( -- 731
				veryDenseTitle and "sm" or "md", -- 732
				items[i + 1].zh, -- 733
				menuX + 34 + shiftX, -- 734
				cy, -- 735
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 736
				0, -- 737
				0.5, -- 738
				"Left", -- 739
				active and 4 or 2.6, -- 740
				active and 1 or 0.88, -- 741
				0.1 -- 742
			) -- 742
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 742
				texts:put( -- 745
					"xs", -- 746
					"· " .. self.sessionLabel, -- 747
					menuX + 168 + shiftX, -- 748
					cy, -- 749
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 750
					0, -- 751
					0.5, -- 752
					"Left", -- 753
					1.2, -- 754
					active and 0.92 or 0.72, -- 755
					0.08 -- 756
				) -- 756
			end -- 756
			i = i + 1 -- 715
		end -- 715
	end -- 715
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 761
	texts:put( -- 762
		"xs", -- 762
		titleHint, -- 762
		menuX + 12, -- 762
		34 + frame.safe.bottom * 0.45, -- 762
		toColor(PALETTE.textDim), -- 762
		0, -- 762
		0.5, -- 762
		"Left", -- 762
		1.4, -- 762
		0.88, -- 762
		0.08 -- 762
	) -- 762
	local badgeRight = w - frame.safe.right * 0.5 -- 765
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 766
	fillHGradRect( -- 767
		uiDraw, -- 767
		badgeRight - 270, -- 767
		0, -- 767
		270 + frame.safe.right * 0.5, -- 767
		86, -- 767
		Color(8, 10, 16, 0), -- 767
		Color(8, 10, 16, 204) -- 767
	) -- 767
	uiArt:tryPlace( -- 768
		"brand_team_badge", -- 768
		"title_team_badge", -- 768
		badgeRight - 118, -- 768
		badgeY, -- 768
		168, -- 768
		54, -- 768
		{opacity = 0.95, layer = 3} -- 768
	) -- 768
	if self.titleConfirmNewGame then -- 768
		local dlgRes = self:drawConfirmDialog( -- 773
			frame, -- 774
			uiDraw, -- 775
			uiInkDraw, -- 776
			uiArt, -- 777
			texts, -- 778
			w, -- 779
			h, -- 780
			"开启新旅程", -- 781
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 782
			"确认开始", -- 783
			"取消返回", -- 784
			self.titleConfirmSel, -- 785
			function(sel) -- 786
				self.titleConfirmSel = sel -- 787
			end -- 786
		) -- 786
		if dlgRes == "confirm" then -- 786
			self.titleConfirmNewGame = false -- 791
			self:emitSound("start") -- 792
			self:resetInput() -- 793
			return {type = "start"} -- 794
		end -- 794
		if dlgRes == "cancel" then -- 794
			self.titleConfirmNewGame = false -- 797
			self:emitSound("back") -- 798
			self:resetInput() -- 799
		end -- 799
		return {type = "none"} -- 801
	end -- 801
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 804
	if hit >= 0 or frame.keys.confirm then -- 804
		local idx = hit >= 0 and hit or self.selected -- 806
		local id = items[idx + 1].id -- 807
		if id == "continue" then -- 807
			self:emitSound("start") -- 808
			return {type = "continue"} -- 808
		end -- 808
		if id == "start" then -- 808
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 808
				self.titleConfirmNewGame = true -- 811
				self.titleConfirmSel = 1 -- 812
				self:emitSound("confirm") -- 813
				self:resetInput() -- 814
				return {type = "none"} -- 815
			end -- 815
			self:emitSound("start") -- 817
			return {type = "start"} -- 818
		end -- 818
		if id == "chapters" then -- 818
			self:emitSound("confirm") -- 820
			return {type = "openChapters"} -- 820
		end -- 820
		if id == "saves" then -- 820
			self:openSaves(false) -- 822
			self:emitSound("confirm") -- 823
			return {type = "openSaves"} -- 824
		end -- 824
		if id == "settings" then -- 824
			self:openSettings() -- 827
			self:emitSound("confirm") -- 828
			return {type = "openSettings"} -- 829
		end -- 829
		if id == "quit" then -- 829
			self:emitSound("back") -- 831
			return {type = "quit"} -- 831
		end -- 831
		self:emitSound("confirm") -- 832
		return {type = "openControls"} -- 833
	end -- 833
	return {type = "none"} -- 835
end -- 602
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 839
	if frame.back or frame.rightClick then -- 839
		return "cancel" -- 855
	end -- 855
	local dlgW = math.min(540, w - 120) -- 857
	local dlgH = 224 -- 858
	local dlgX = (w - dlgW) * 0.5 -- 859
	local dlgY = (h - dlgH) * 0.5 -- 860
	local btnW = 166 -- 861
	local btnH = 40 -- 862
	local btnGap = 28 -- 863
	local btnY = dlgY + 28 -- 864
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 865
	local btn1X = w * 0.5 + btnGap * 0.5 -- 866
	local boxes = { -- 867
		Rect(btn0X, btnY, btnW, btnH), -- 867
		Rect(btn1X, btnY, btnW, btnH) -- 867
	} -- 867
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 869
	local cur = selected -- 870
	if frame.click and hit >= 0 then -- 870
		cur = hit -- 872
	elseif frame.keys.left or frame.keys.up then -- 872
		cur = 0 -- 874
	elseif frame.keys.right or frame.keys.down then -- 874
		cur = 1 -- 876
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 876
		cur = hit -- 878
	end -- 878
	if cur ~= selected then -- 878
		setSelected(cur) -- 881
		self:emitSound("hover") -- 882
	end -- 882
	uiDraw:drawRect( -- 885
		Rect(0, 0, w, h), -- 885
		Color(6, 8, 14, 186) -- 885
	) -- 885
	uiDraw:drawRect( -- 886
		Rect(dlgX, dlgY, dlgW, dlgH), -- 886
		Color(14, 17, 26, 244) -- 886
	) -- 886
	drawFiligreeCorners( -- 887
		uiInkDraw, -- 887
		uiArt, -- 887
		"confirm_dlg_frame", -- 887
		dlgX, -- 887
		dlgY, -- 887
		dlgW, -- 887
		dlgH, -- 887
		PALETTE.silkLine, -- 887
		0.85, -- 887
		28, -- 887
		true, -- 887
		5 -- 887
	) -- 887
	texts:put( -- 888
		"lg", -- 888
		heading, -- 888
		w * 0.5, -- 888
		dlgY + dlgH - 44, -- 888
		toColor(PALETTE.textBright), -- 888
		0.5, -- 888
		0.5, -- 888
		"Center", -- 888
		3, -- 888
		0.98, -- 888
		0.1 -- 888
	) -- 888
	drawHairline( -- 889
		uiInkDraw, -- 889
		uiArt, -- 889
		"confirm_dlg_div", -- 889
		w * 0.5, -- 889
		dlgY + dlgH - 72, -- 889
		dlgW - 84, -- 889
		PALETTE.silkDim, -- 889
		0.56, -- 889
		true, -- 889
		4 -- 889
	) -- 889
	texts:put( -- 890
		"sm", -- 890
		message, -- 890
		w * 0.5, -- 890
		dlgY + dlgH - 110, -- 890
		toColor(PALETTE.textMid), -- 890
		0.5, -- 890
		0.5, -- 890
		"Center", -- 890
		0.8, -- 890
		0.94, -- 890
		0.08 -- 890
	) -- 890
	local labels = {confirmLabel, cancelLabel} -- 892
	local bi = 0 -- 893
	do -- 893
		bi = 0 -- 894
		while bi < 2 do -- 894
			local bx = boxes[bi + 1] -- 895
			local isSel = cur == bi -- 896
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 897
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 900
			uiInkDraw:drawRect( -- 903
				bx, -- 903
				fillCol, -- 903
				1.1, -- 903
				toColor(borderCol, isSel and 235 or 145) -- 903
			) -- 903
			texts:put( -- 904
				"sm", -- 905
				labels[bi + 1], -- 906
				bx.x + bx.width * 0.5, -- 907
				bx.y + bx.height * 0.5, -- 908
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 909
				0.5, -- 910
				0.5, -- 911
				"Center", -- 912
				2, -- 913
				isSel and 1 or 0.84, -- 914
				0.08 -- 915
			) -- 915
			bi = bi + 1 -- 894
		end -- 894
	end -- 894
	if frame.click and hit >= 0 or frame.keys.confirm then -- 894
		return cur == 0 and "confirm" or "cancel" -- 920
	end -- 920
	return "none" -- 922
end -- 839
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 926
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 938
	if #self.saveSlots == 0 then -- 938
		self:refreshSaveSlots() -- 940
	end -- 940
	local slots = self.saveSlots -- 942
	if self.saveSelected >= #slots then -- 942
		self.saveSelected = 0 -- 944
	end -- 944
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 944
		self:emitSound("back") -- 948
		return backAction -- 949
	end -- 949
	uiDraw:drawRect( -- 952
		Rect(0, 0, w, h), -- 952
		Color(10, 12, 19, 208) -- 952
	) -- 952
	local marginX = math.max( -- 954
		96, -- 954
		56 + math.max(frame.safe.left, frame.safe.right) -- 954
	) -- 954
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 955
	texts:put( -- 956
		"lg", -- 956
		fromPause and "存取档案" or "读取存档", -- 956
		marginX, -- 956
		topHeadY, -- 956
		toColor(PALETTE.textBright), -- 956
		0, -- 956
		0.5, -- 956
		"Left", -- 956
		4, -- 956
		0.98, -- 956
		0.1 -- 956
	) -- 956
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "便携目录 saves/ · 支持自动存档与三处独立槽位" -- 957
	texts:put( -- 960
		"xs", -- 960
		subDesc, -- 960
		marginX + 168, -- 960
		topHeadY - 2, -- 960
		toColor(PALETTE.amberCore), -- 960
		0, -- 960
		0.5, -- 960
		"Left", -- 960
		1.2, -- 960
		0.86, -- 960
		0.08 -- 960
	) -- 960
	drawHairline( -- 961
		uiInkDraw, -- 961
		uiArt, -- 961
		"saves_top_line", -- 961
		w * 0.5, -- 961
		topHeadY - 30, -- 961
		w - marginX * 2, -- 961
		PALETTE.silkDim, -- 961
		0.6, -- 961
		true, -- 961
		2 -- 961
	) -- 961
	local panelW = math.min(880, w - marginX * 2) -- 963
	local panelX = (w - panelW) * 0.5 -- 964
	local cardH = 92 -- 965
	local cardGap = 16 -- 966
	local firstTop = topHeadY - 58 -- 967
	local cardBoxes = {} -- 968
	local i = 0 -- 969
	do -- 969
		i = 0 -- 970
		while i < #slots do -- 970
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 971
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 972
			i = i + 1 -- 970
		end -- 970
	end -- 970
	local function actionsForSlot(slot) -- 975
		local acts = {} -- 976
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 976
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 978
		end -- 978
		if slot.exists then -- 978
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 981
		end -- 981
		if slot.status ~= "missing" then -- 981
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 984
		end -- 984
		return acts -- 986
	end -- 975
	if self.saveConfirmKind == "" then -- 975
		local prevSel = self.saveSelected -- 990
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 991
		if self.saveSelected ~= prevSel then -- 991
			self.saveActionSelected = 0 -- 993
			self:emitSound("hover") -- 994
		end -- 994
	end -- 994
	local function slotTitleOf(id) -- 998
		if id == "auto" then -- 998
			return "自动存档" -- 999
		end -- 999
		if id == 1 then -- 999
			return "档案一" -- 1000
		end -- 1000
		if id == 2 then -- 1000
			return "档案二" -- 1001
		end -- 1001
		return "档案三" -- 1002
	end -- 998
	local activeActionBoxes = {} -- 1005
	local activeActions = {} -- 1006
	do -- 1006
		i = 0 -- 1008
		while i < #slots do -- 1008
			local slot = slots[i + 1] -- 1009
			local box = cardBoxes[i + 1] -- 1010
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1011
			local acts = actionsForSlot(slot) -- 1012
			if self.saveSelected == i then -- 1012
				activeActions = acts -- 1014
				if self.saveActionSelected >= #acts then -- 1014
					self.saveActionSelected = 0 -- 1016
				end -- 1016
			end -- 1016
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1020
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1021
			uiInkDraw:drawRect( -- 1022
				box, -- 1022
				cardBg, -- 1022
				active and 1.3 or 0.8, -- 1022
				toColor(cardBorder, active and 225 or 120) -- 1022
			) -- 1022
			if active then -- 1022
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1024
				drawSilkRibbon( -- 1025
					uiDraw, -- 1025
					uiArt, -- 1025
					"save_rib_" .. tostring(i), -- 1025
					panelX + panelW * 0.5, -- 1025
					box.y + box.height * 0.5, -- 1025
					panelW + 10, -- 1025
					box.height - 6, -- 1025
					PALETTE.rougeSoft, -- 1025
					0.24 * breathe, -- 1025
					0 -- 1025
				) -- 1025
				drawBlossomDot( -- 1026
					uiInkDraw, -- 1026
					uiArt, -- 1026
					"save_dot_" .. tostring(i), -- 1026
					box.x + 22, -- 1026
					box.y + box.height - 28, -- 1026
					13, -- 1026
					PALETTE.rouge, -- 1026
					0.96, -- 1026
					4 -- 1026
				) -- 1026
				fillRadialGlow( -- 1027
					uiGlow, -- 1027
					box.x + 22, -- 1027
					box.y + box.height - 28, -- 1027
					18, -- 1027
					14, -- 1027
					toColor(PALETTE.rouge, 24 * breathe), -- 1027
					Color(182, 58, 56, 0), -- 1027
					10 -- 1027
				) -- 1027
			else -- 1027
				drawBlossomDot( -- 1029
					uiInkDraw, -- 1029
					uiArt, -- 1029
					"save_dot_" .. tostring(i), -- 1029
					box.x + 22, -- 1029
					box.y + box.height - 28, -- 1029
					7, -- 1029
					PALETTE.silkDim, -- 1029
					0.48, -- 1029
					3 -- 1029
				) -- 1029
			end -- 1029
			local titleX = box.x + 44 -- 1032
			local titleY = box.y + box.height - 28 -- 1033
			texts:put( -- 1034
				"md", -- 1034
				slotTitleOf(slot.id), -- 1034
				titleX, -- 1034
				titleY, -- 1034
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1034
				0, -- 1034
				0.5, -- 1034
				"Left", -- 1034
				2.2, -- 1034
				active and 1 or 0.88, -- 1034
				0.08 -- 1034
			) -- 1034
			if slot.exists then -- 1034
				local rt = themeOf(slot.roomKey) -- 1037
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1038
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1039
				texts:put( -- 1040
					"sm", -- 1040
					chapTag, -- 1040
					titleX + 118, -- 1040
					titleY, -- 1040
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1040
					0, -- 1040
					0.5, -- 1040
					"Left", -- 1040
					1.4, -- 1040
					0.94, -- 1040
					0.08 -- 1040
				) -- 1040
				local parts = {} -- 1042
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1043
				local dur = formatPlayDuration(slot.playSeconds) -- 1044
				if dur ~= "" then -- 1044
					parts[#parts + 1] = "时长 " .. dur -- 1046
				end -- 1046
				local savedStr = formatSavedAt(slot.savedAt) -- 1048
				if savedStr ~= "" then -- 1048
					parts[#parts + 1] = "保存于 " .. savedStr -- 1050
				end -- 1050
				if slot.recovered then -- 1050
					parts[#parts + 1] = "备份恢复" -- 1053
				end -- 1053
				texts:put( -- 1055
					"xs", -- 1055
					table.concat(parts, "   ·   "), -- 1055
					titleX, -- 1055
					box.y + 26, -- 1055
					toColor(PALETTE.textDim), -- 1055
					0, -- 1055
					0.5, -- 1055
					"Left", -- 1055
					0.8, -- 1055
					0.88, -- 1055
					0.08 -- 1055
				) -- 1055
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1055
				texts:put( -- 1057
					"sm", -- 1057
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1057
					titleX + 118, -- 1057
					titleY, -- 1057
					toColor(PALETTE.rouge), -- 1057
					0, -- 1057
					0.5, -- 1057
					"Left", -- 1057
					1.4, -- 1057
					0.94, -- 1057
					0.08 -- 1057
				) -- 1057
				texts:put( -- 1058
					"xs", -- 1058
					slot.status == "unsupported" and "可用较新版本读取，或删除此档" or "可删除此档后重新保存", -- 1058
					titleX, -- 1058
					box.y + 26, -- 1058
					toColor(PALETTE.textDim), -- 1058
					0, -- 1058
					0.5, -- 1058
					"Left", -- 1058
					0.8, -- 1058
					0.82, -- 1058
					0.08 -- 1058
				) -- 1058
			else -- 1058
				texts:put( -- 1060
					"sm", -- 1060
					"空档", -- 1060
					titleX + 118, -- 1060
					titleY, -- 1060
					toColor(PALETTE.textDim), -- 1060
					0, -- 1060
					0.5, -- 1060
					"Left", -- 1060
					1.4, -- 1060
					0.72, -- 1060
					0.08 -- 1060
				) -- 1060
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and "按回车或点击右侧「存入此档」保存当前进度" or "游玩中可在暂歇菜单手动保存") -- 1061
				texts:put( -- 1064
					"xs", -- 1064
					emptyTip, -- 1064
					titleX, -- 1064
					box.y + 26, -- 1064
					toColor(PALETTE.textDim), -- 1064
					0, -- 1064
					0.5, -- 1064
					"Left", -- 1064
					0.8, -- 1064
					0.7, -- 1064
					0.08 -- 1064
				) -- 1064
			end -- 1064
			local btnW = 88 -- 1068
			local btnH = 30 -- 1069
			local btnGap = 8 -- 1070
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1071
			local actStartX = box.x + box.width - 18 - totalActW -- 1072
			local actY = box.y + (box.height - btnH) * 0.5 -- 1073
			local rowBtnBoxes = {} -- 1074
			local ai = 0 -- 1075
			do -- 1075
				ai = 0 -- 1076
				while ai < #acts do -- 1076
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1077
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1078
					local btnFocused = active and self.saveActionSelected == ai -- 1079
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1080
					local highlight = btnFocused or btnHover -- 1081
					local isDel = acts[ai + 1].id == "delete" -- 1082
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1083
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1086
					uiInkDraw:drawRect( -- 1089
						bx, -- 1089
						bg, -- 1089
						1, -- 1089
						toColor(bd, highlight and 235 or 135) -- 1089
					) -- 1089
					texts:put( -- 1090
						"xs", -- 1091
						acts[ai + 1].zh, -- 1092
						bx.x + bx.width * 0.5, -- 1093
						bx.y + bx.height * 0.5, -- 1094
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1095
						0.5, -- 1096
						0.5, -- 1097
						"Center", -- 1098
						0.8, -- 1099
						highlight and 1 or 0.86, -- 1100
						0.08 -- 1101
					) -- 1101
					ai = ai + 1 -- 1076
				end -- 1076
			end -- 1076
			if self.saveSelected == i then -- 1076
				activeActionBoxes = rowBtnBoxes -- 1105
			end -- 1105
			i = i + 1 -- 1008
		end -- 1008
	end -- 1008
	local backX = marginX -- 1109
	local backY = 38 + frame.safe.bottom * 0.45 -- 1110
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1111
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1112
	drawSilkKeycap( -- 1113
		uiInkDraw, -- 1113
		texts, -- 1113
		backX, -- 1113
		backY + 4, -- 1113
		52, -- 1113
		24, -- 1113
		"ESC", -- 1113
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1113
		0.92, -- 1113
		backHover -- 1113
	) -- 1113
	texts:put( -- 1114
		"sm", -- 1114
		fromPause and "返回暂停" or "返回标题", -- 1114
		backX + 64, -- 1114
		backY + 16, -- 1114
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1114
		0, -- 1114
		0.5, -- 1114
		"Left", -- 1114
		1.8, -- 1114
		0.9, -- 1114
		0.08 -- 1114
	) -- 1114
	texts:put( -- 1115
		"xs", -- 1115
		"上下选槽位   ·   左右选动作   ·   回车或点击确认", -- 1115
		w - marginX, -- 1115
		backY + 16, -- 1115
		toColor(PALETTE.textDim), -- 1115
		1, -- 1115
		0.5, -- 1115
		"Right", -- 1115
		1.2, -- 1115
		0.78, -- 1115
		0.08 -- 1115
	) -- 1115
	if self.saveConfirmKind ~= "" then -- 1115
		local isDel = self.saveConfirmKind == "delete" -- 1118
		local dlgRes = self:drawConfirmDialog( -- 1119
			frame, -- 1120
			uiDraw, -- 1121
			uiInkDraw, -- 1122
			uiArt, -- 1123
			texts, -- 1124
			w, -- 1125
			h, -- 1126
			isDel and "删除存档" or "覆盖存档", -- 1127
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1128
			isDel and "确认删除" or "确认覆盖", -- 1131
			"取消", -- 1132
			self.saveConfirmSel, -- 1133
			function(sel) -- 1134
				self.saveConfirmSel = sel -- 1135
			end -- 1134
		) -- 1134
		if dlgRes == "confirm" then -- 1134
			local kind = self.saveConfirmKind -- 1139
			local slotId = self.saveConfirmSlot -- 1140
			self.saveConfirmKind = "" -- 1141
			self:resetInput() -- 1142
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1143
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1144
		end -- 1144
		if dlgRes == "cancel" then -- 1144
			self.saveConfirmKind = "" -- 1147
			self:emitSound("back") -- 1148
			self:resetInput() -- 1149
		end -- 1149
		return {type = "none"} -- 1151
	end -- 1151
	if frame.click and backHover then -- 1151
		self:emitSound("back") -- 1155
		return backAction -- 1156
	end -- 1156
	if #activeActions > 0 then -- 1156
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1160
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1160
			self.saveActionSelected = hitAct -- 1162
			self:emitSound("hover") -- 1163
		end -- 1163
		if frame.keys.left then -- 1163
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1166
			self:emitSound("hover") -- 1167
		elseif frame.keys.right then -- 1167
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1169
			self:emitSound("hover") -- 1170
		end -- 1170
		local triggerIdx = -1 -- 1173
		if frame.click and hitAct >= 0 then -- 1173
			self.saveActionSelected = hitAct -- 1175
			triggerIdx = hitAct -- 1176
		elseif frame.keys.confirm then -- 1176
			triggerIdx = self.saveActionSelected -- 1178
		end -- 1178
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1178
			local chosen = activeActions[triggerIdx + 1] -- 1182
			local slot = slots[self.saveSelected + 1] -- 1183
			if chosen.id == "load" then -- 1183
				self:emitSound("start") -- 1185
				self:resetInput() -- 1186
				return {type = "loadSlot", slot = slot.id} -- 1187
			end -- 1187
			if chosen.id == "save" then -- 1187
				if slot.status ~= "missing" then -- 1187
					self.saveConfirmKind = "overwrite" -- 1191
					self.saveConfirmSlot = slot.id -- 1192
					self.saveConfirmSel = 1 -- 1193
					self:emitSound("confirm") -- 1194
					self:resetInput() -- 1195
					return {type = "none"} -- 1196
				end -- 1196
				self:emitSound("confirm") -- 1198
				self:resetInput() -- 1199
				return {type = "saveSlot", slot = slot.id} -- 1200
			end -- 1200
			if chosen.id == "delete" then -- 1200
				self.saveConfirmKind = "delete" -- 1203
				self.saveConfirmSlot = slot.id -- 1204
				self.saveConfirmSel = 1 -- 1205
				self:emitSound("confirm") -- 1206
				self:resetInput() -- 1207
				return {type = "none"} -- 1208
			end -- 1208
		end -- 1208
	end -- 1208
	return {type = "none"} -- 1213
end -- 926
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1216
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1226
	if frame.back or frame.rightClick then -- 1226
		self:emitSound("back") -- 1228
		return back -- 1229
	end -- 1229
	local extraH = math.max(0, h - 720) -- 1232
	local marginX = math.max( -- 1233
		96, -- 1233
		56 + math.max(frame.safe.left, frame.safe.right) -- 1233
	) -- 1233
	local splitTrack = #CHAPTERS > 8 -- 1234
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1235
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1236
	local rowGap = 68 -- 1237
	local trackX0 = marginX + 34 -- 1238
	local trackX1 = w - marginX - 34 -- 1239
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1240
	local stationBoxes = {} -- 1242
	local s = 0 -- 1243
	do -- 1243
		s = 0 -- 1244
		while s < #CHAPTERS do -- 1244
			local sx = trackX0 + s % perRow * stepX -- 1245
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1246
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1247
			s = s + 1 -- 1244
		end -- 1244
	end -- 1244
	local prevSelected = self.chapterSelected -- 1250
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1251
	local keys = frame.keys -- 1252
	if frame.click and hitStation >= 0 then -- 1252
		self.chapterSelected = hitStation -- 1254
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1254
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1256
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1257
	elseif keys.down and self.chapterSelected < perRow then -- 1257
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1259
	elseif keys.up and self.chapterSelected >= perRow then -- 1259
		self.chapterSelected = self.chapterSelected - perRow -- 1261
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1261
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1263
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1264
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1264
		self.chapterSelected = hitStation -- 1266
	end -- 1266
	if self.chapterSelected ~= prevSelected then -- 1266
		self:emitSound("hover") -- 1269
	end -- 1269
	uiDraw:drawRect( -- 1272
		Rect(0, 0, w, h), -- 1272
		Color(10, 12, 19, 198) -- 1272
	) -- 1272
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1274
	texts:put( -- 1275
		"banner", -- 1275
		"选择章节", -- 1275
		marginX, -- 1275
		topHeadY, -- 1275
		toColor(PALETTE.textBright), -- 1275
		0, -- 1275
		0.5, -- 1275
		"Left", -- 1275
		4.5, -- 1275
		0.96, -- 1275
		0.1 -- 1275
	) -- 1275
	drawHairline( -- 1276
		uiInkDraw, -- 1276
		uiArt, -- 1276
		"chap_top_line", -- 1276
		w * 0.5, -- 1276
		topHeadY - 34, -- 1276
		w - marginX * 2, -- 1276
		PALETTE.silkDim, -- 1276
		0.6, -- 1276
		true, -- 1276
		2 -- 1276
	) -- 1276
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1278
	local activeRoom = activeEntry.room -- 1279
	local theme = themeOf(activeRoom.key) -- 1280
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1281
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1282
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1283
	local winX = marginX -- 1284
	local winY = 266 + extraH * 0.44 -- 1285
	local winW = math.min( -- 1286
		520, -- 1286
		math.max(360, (w - marginX * 2) * 0.46) -- 1286
	) -- 1286
	local winH = 296 -- 1287
	local winBox = Rect(winX, winY, winW, winH) -- 1288
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1289
	uiArt:tryPlace( -- 1291
		"ink_frame_mask", -- 1291
		"chap_win_shadow", -- 1291
		winX + winW * 0.5, -- 1291
		winY + winH * 0.5, -- 1291
		winW + 40, -- 1291
		winH + 34, -- 1291
		{ -- 1291
			color = toColor(PALETTE.inkVoid), -- 1292
			opacity = 0.88, -- 1292
			layer = -2 -- 1292
		} -- 1292
	) -- 1292
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1294
	uiArt:tryPlace( -- 1295
		bgSlot, -- 1295
		"chap_win_art", -- 1295
		winX + winW * 0.5, -- 1295
		winY + 4, -- 1295
		winW - 8, -- 1295
		winH - 8, -- 1295
		{opacity = 0.92, layer = -1} -- 1295
	) -- 1295
	fillVGradRect( -- 1298
		uiInkDraw, -- 1298
		winX, -- 1298
		winY, -- 1298
		winW, -- 1298
		56, -- 1298
		Color(10, 12, 19, 200), -- 1298
		Color(10, 12, 19, 0) -- 1298
	) -- 1298
	fillVGradRect( -- 1299
		uiInkDraw, -- 1299
		winX, -- 1299
		winY + winH - 36, -- 1299
		winW, -- 1299
		36, -- 1299
		Color(10, 12, 19, 0), -- 1299
		Color(10, 12, 19, 130) -- 1299
	) -- 1299
	fillHGradRect( -- 1300
		uiInkDraw, -- 1300
		winX, -- 1300
		winY, -- 1300
		34, -- 1300
		winH, -- 1300
		Color(10, 12, 19, 135), -- 1300
		Color(10, 12, 19, 0) -- 1300
	) -- 1300
	fillHGradRect( -- 1301
		uiInkDraw, -- 1301
		winX + winW - 34, -- 1301
		winY, -- 1301
		34, -- 1301
		winH, -- 1301
		Color(10, 12, 19, 0), -- 1301
		Color(10, 12, 19, 135) -- 1301
	) -- 1301
	drawFiligreeCorners( -- 1302
		uiInkDraw, -- 1302
		uiArt, -- 1302
		"chap_win_frame", -- 1302
		winX, -- 1302
		winY, -- 1302
		winW, -- 1302
		winH, -- 1302
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1302
		winHover and 0.92 or 0.72, -- 1302
		34, -- 1302
		true, -- 1302
		3 -- 1302
	) -- 1302
	texts:put( -- 1304
		"xs", -- 1304
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1304
		winX + 20, -- 1304
		winY + 22, -- 1304
		toColor(PALETTE.textMid), -- 1304
		0, -- 1304
		0.5, -- 1304
		"Left", -- 1304
		1.8, -- 1304
		0.9, -- 1304
		0.08 -- 1304
	) -- 1304
	local infoX = winX + winW + 40 -- 1306
	local infoW = math.max(240, w - marginX - infoX) -- 1307
	local infoCenterY = winY + winH * 0.5 -- 1308
	drawMistCurve( -- 1309
		uiArt, -- 1309
		"chap_info_mist", -- 1309
		infoX + infoW * 0.5, -- 1309
		infoCenterY + 36, -- 1309
		math.min(420, infoW + 24), -- 1309
		88, -- 1309
		theme.accent, -- 1309
		0.22, -- 1309
		-1 -- 1309
	) -- 1309
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1311
	texts:put( -- 1312
		"xs", -- 1312
		theme.volumeTagZh, -- 1312
		infoX, -- 1312
		winY + winH - 44, -- 1312
		toColor(volCol), -- 1312
		0, -- 1312
		0.5, -- 1312
		"Left", -- 1312
		2.8, -- 1312
		0.92, -- 1312
		0.08 -- 1312
	) -- 1312
	local sep = " · " -- 1314
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1315
	local titleY = winY + winH - 98 -- 1316
	if theme.backdropKey ~= nil then -- 1316
		texts:put( -- 1318
			"lg", -- 1318
			activeTitleZh, -- 1318
			infoX, -- 1318
			titleY, -- 1318
			toColor(PALETTE.textBright) -- 1318
		) -- 1318
	elseif sIdx > 0 then -- 1318
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1320
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1321
		local lw = visualTextWidth(leftPart, 40) -- 1322
		texts:put( -- 1323
			"banner", -- 1323
			leftPart, -- 1323
			infoX, -- 1323
			titleY, -- 1323
			toColor(PALETTE.textBright), -- 1323
			0, -- 1323
			0.5, -- 1323
			"Left", -- 1323
			2, -- 1323
			1, -- 1323
			0.1 -- 1323
		) -- 1323
		drawBlossomDot( -- 1324
			uiInkDraw, -- 1324
			uiArt, -- 1324
			"chap_title_dot", -- 1324
			infoX + lw + 16, -- 1324
			titleY - 2, -- 1324
			11, -- 1324
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1324
			0.9, -- 1324
			4 -- 1324
		) -- 1324
		texts:put( -- 1325
			"banner", -- 1325
			rightPart, -- 1325
			infoX + lw + 32, -- 1325
			titleY, -- 1325
			toColor(PALETTE.textBright), -- 1325
			0, -- 1325
			0.5, -- 1325
			"Left", -- 1325
			2, -- 1325
			1, -- 1325
			0.1 -- 1325
		) -- 1325
	else -- 1325
		texts:put( -- 1327
			"banner", -- 1327
			activeTitleZh, -- 1327
			infoX, -- 1327
			titleY, -- 1327
			toColor(PALETTE.textBright), -- 1327
			0, -- 1327
			0.5, -- 1327
			"Left", -- 1327
			2.4, -- 1327
			1, -- 1327
			0.1 -- 1327
		) -- 1327
	end -- 1327
	drawHairline( -- 1330
		uiInkDraw, -- 1330
		uiArt, -- 1330
		"chap_info_line", -- 1330
		infoX + math.min(185, infoW * 0.5), -- 1330
		titleY - 36, -- 1330
		math.min(370, infoW), -- 1330
		PALETTE.silkDim, -- 1330
		0.58, -- 1330
		false, -- 1330
		2 -- 1330
	) -- 1330
	texts:put( -- 1331
		"sm", -- 1331
		activeWhisper, -- 1331
		infoX, -- 1331
		titleY - 72, -- 1331
		toColor(PALETTE.textMid), -- 1331
		0, -- 1331
		0.5, -- 1331
		"Left", -- 1331
		0.8, -- 1331
		0.94, -- 1331
		0.08 -- 1331
	) -- 1331
	local goX = infoX -- 1333
	local goY = winY + 26 -- 1334
	local goW = 220 -- 1335
	local goH = 42 -- 1336
	local goBox = Rect(goX, goY, goW, goH) -- 1337
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1338
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1339
	drawSilkRibbon( -- 1340
		uiDraw, -- 1340
		uiArt, -- 1340
		"chap_go_rib", -- 1340
		goX + 106, -- 1340
		goY + 21, -- 1340
		250, -- 1340
		40, -- 1340
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1340
		(goHover and 0.68 or 0.46) * breathe, -- 1340
		0 -- 1340
	) -- 1340
	drawHairline( -- 1341
		uiInkDraw, -- 1341
		uiArt, -- 1341
		"chap_go_line", -- 1341
		goX + 94, -- 1341
		goY + 3, -- 1341
		196, -- 1341
		PALETTE.silkLine, -- 1341
		goHover and 0.68 or 0.4, -- 1341
		false, -- 1341
		2 -- 1341
	) -- 1341
	drawBlossomDot( -- 1342
		uiInkDraw, -- 1342
		uiArt, -- 1342
		"chap_go_dot", -- 1342
		goX + 14, -- 1342
		goY + 21, -- 1342
		14, -- 1342
		PALETTE.rouge, -- 1342
		0.96, -- 1342
		4 -- 1342
	) -- 1342
	texts:put( -- 1343
		"md", -- 1343
		"入此卷章", -- 1343
		goX + 34, -- 1343
		goY + 21, -- 1343
		toColor(PALETTE.textBright), -- 1343
		0, -- 1343
		0.5, -- 1343
		"Left", -- 1343
		3.8, -- 1343
		1, -- 1343
		0.1 -- 1343
	) -- 1343
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1344
	texts:put( -- 1345
		"xs", -- 1345
		chapConfirmTag, -- 1345
		goX + 156, -- 1345
		goY + 21, -- 1345
		toColor(PALETTE.textDim), -- 1345
		0, -- 1345
		0.5, -- 1345
		"Left", -- 1345
		1, -- 1345
		0.82, -- 1345
		0.08 -- 1345
	) -- 1345
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1347
	local veilH = splitTrack and 156 or 126 -- 1348
	drawSilkVeil( -- 1349
		uiDraw, -- 1349
		uiArt, -- 1349
		"chap_track_veil", -- 1349
		w * 0.5, -- 1349
		veilCenterY, -- 1349
		w - marginX * 1.1, -- 1349
		veilH, -- 1349
		PALETTE.inkWash, -- 1349
		0.72, -- 1349
		-2 -- 1349
	) -- 1349
	drawMistCurve( -- 1350
		uiArt, -- 1350
		"chap_track_mist", -- 1350
		w * 0.5, -- 1350
		trackY, -- 1350
		trackX1 - trackX0 + 160, -- 1350
		74, -- 1350
		PALETTE.inkMist, -- 1350
		0.62, -- 1350
		-1 -- 1350
	) -- 1350
	uiInkDraw:drawSegment( -- 1351
		Vec2(trackX0, trackY), -- 1351
		Vec2(trackX1, trackY), -- 1351
		0.9, -- 1351
		toColor(PALETTE.silkDim, 145) -- 1351
	) -- 1351
	if splitTrack then -- 1351
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1354
		uiInkDraw:drawSegment( -- 1355
			Vec2(trackX0, trackY - rowGap), -- 1355
			Vec2(lastX, trackY - rowGap), -- 1355
			0.9, -- 1355
			toColor(PALETTE.silkDim, 145) -- 1355
		) -- 1355
	else -- 1355
		local midDivX = trackX0 + stepX * 3.5 -- 1357
		uiInkDraw:drawSegment( -- 1358
			Vec2(midDivX, trackY - 12), -- 1358
			Vec2(midDivX, trackY + 12), -- 1358
			0.8, -- 1358
			toColor(PALETTE.silkDim, 120) -- 1358
		) -- 1358
		texts:put( -- 1359
			"xs", -- 1359
			"上卷 · 孤城护童", -- 1359
			trackX0 + stepX * 1.5, -- 1359
			trackY + 52, -- 1359
			toColor(PALETTE.cyan), -- 1359
			0.5, -- 1359
			0.5, -- 1359
			"Center", -- 1359
			2.2, -- 1359
			0.88, -- 1359
			0.08 -- 1359
		) -- 1359
		texts:put( -- 1360
			"xs", -- 1360
			"下卷 · 独赴北塔", -- 1360
			trackX0 + stepX * 5.5, -- 1360
			trackY + 52, -- 1360
			toColor(PALETTE.amber), -- 1360
			0.5, -- 1360
			0.5, -- 1360
			"Center", -- 1360
			2.2, -- 1360
			0.88, -- 1360
			0.08 -- 1360
		) -- 1360
	end -- 1360
	local i = 0 -- 1363
	do -- 1363
		i = 0 -- 1364
		while i < #CHAPTERS do -- 1364
			local box = stationBoxes[i + 1] -- 1365
			local sx = box.x + box.width * 0.5 -- 1366
			local sy = box.y + box.height * 0.5 -- 1367
			local entry = CHAPTERS[i + 1] -- 1368
			local rt = themeOf(entry.room.key) -- 1369
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1370
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1371
			local active = self.chapterSelected == i -- 1372
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1373
			if active then -- 1373
				fillRadialGlow( -- 1376
					uiGlow, -- 1376
					sx, -- 1376
					sy, -- 1376
					26, -- 1376
					26, -- 1376
					toColor(PALETTE.rouge, 36 * breathe), -- 1376
					Color(182, 58, 56, 0), -- 1376
					12 -- 1376
				) -- 1376
				uiArt:tryPlace( -- 1377
					"ink_enso_fine", -- 1377
					"chap_st_ring_" .. tostring(i), -- 1377
					sx, -- 1377
					sy, -- 1377
					32, -- 1377
					32, -- 1377
					{ -- 1377
						color = toColor(PALETTE.silkLine), -- 1378
						opacity = 0.78, -- 1378
						angle = self.time * 18, -- 1378
						layer = 3 -- 1378
					} -- 1378
				) -- 1378
				drawBlossomDot( -- 1380
					uiInkDraw, -- 1380
					uiArt, -- 1380
					"chap_st_dot_" .. tostring(i), -- 1380
					sx, -- 1380
					sy, -- 1380
					17, -- 1380
					PALETTE.rouge, -- 1380
					0.98, -- 1380
					4 -- 1380
				) -- 1380
			else -- 1380
				uiArt:tryPlace( -- 1382
					"ink_enso_fine", -- 1382
					"chap_st_ring_" .. tostring(i), -- 1382
					sx, -- 1382
					sy, -- 1382
					16, -- 1382
					16, -- 1382
					{ -- 1382
						color = toColor(nodeCol), -- 1383
						opacity = 0.62, -- 1383
						layer = 3 -- 1383
					} -- 1383
				) -- 1383
				drawBlossomDot( -- 1385
					uiInkDraw, -- 1385
					uiArt, -- 1385
					"chap_st_dot_" .. tostring(i), -- 1385
					sx, -- 1385
					sy, -- 1385
					7, -- 1385
					PALETTE.silkLine, -- 1385
					0.72, -- 1385
					4 -- 1385
				) -- 1385
			end -- 1385
			if not splitTrack then -- 1385
				texts:put( -- 1389
					"xs", -- 1389
					rt.numeralZh, -- 1389
					sx, -- 1389
					sy + 25, -- 1389
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1389
					0.5, -- 1389
					0.5, -- 1389
					"Center", -- 1389
					0, -- 1389
					active and 1 or 0.88, -- 1389
					0.08 -- 1389
				) -- 1389
			end -- 1389
			texts:put( -- 1391
				"xs", -- 1391
				entryShortName, -- 1391
				sx, -- 1391
				sy - 26, -- 1391
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1391
				0.5, -- 1391
				0.5, -- 1391
				"Center", -- 1391
				1, -- 1391
				active and 1 or 0.84, -- 1391
				0.08 -- 1391
			) -- 1391
			i = i + 1 -- 1364
		end -- 1364
	end -- 1364
	local backX = marginX -- 1394
	local backY = 40 + frame.safe.bottom * 0.45 -- 1395
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1396
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1397
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1398
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1399
	drawSilkKeycap( -- 1400
		uiInkDraw, -- 1400
		texts, -- 1400
		backX, -- 1400
		backY + 5, -- 1400
		48, -- 1400
		24, -- 1400
		chapBackTag, -- 1400
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1400
		0.92, -- 1400
		backHover -- 1400
	) -- 1400
	texts:put( -- 1401
		"sm", -- 1401
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1401
		backX + 60, -- 1401
		backY + 17, -- 1401
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1401
		0, -- 1401
		0.5, -- 1401
		"Left", -- 1401
		1.8, -- 1401
		0.9, -- 1401
		0.08 -- 1401
	) -- 1401
	texts:put( -- 1402
		"xs", -- 1402
		chapFooter, -- 1402
		w - marginX, -- 1402
		backY + 17, -- 1402
		toColor(PALETTE.textDim), -- 1402
		1, -- 1402
		0.5, -- 1402
		"Right", -- 1402
		1.2, -- 1402
		0.75, -- 1402
		0.08 -- 1402
	) -- 1402
	if frame.click and backHover then -- 1402
		self:emitSound("back") -- 1405
		return back -- 1406
	end -- 1406
	local ____temp_2 -- 1409
	if frame.mode == "touch" then -- 1409
		____temp_2 = hitStation >= 0 and hitStation == prevSelected -- 1410
	else -- 1410
		____temp_2 = hitStation >= 0 -- 1411
	end -- 1411
	local stationConfirmed = ____temp_2 -- 1409
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1409
		self:emitSound("start") -- 1413
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1414
	end -- 1414
	return {type = "none"} -- 1420
end -- 1216
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1424
	if backLabel == nil then -- 1424
		backLabel = "返回标题" -- 1433
	end -- 1433
	local target = getActiveTarget() -- 1435
	local tabs = target.controlsGuideTabs -- 1436
	local hasMultipleTabs = #tabs > 1 -- 1437
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1437
		tabs, -- 1438
		function(____, t) return t.mode == self.controlsTab end -- 1438
	) < 0 then -- 1438
		self.controlsTab = __TS__ArrayFindIndex( -- 1439
			tabs, -- 1439
			function(____, t) return t.mode == frame.mode end -- 1439
		) >= 0 and frame.mode or tabs[1].mode -- 1439
	end -- 1439
	local marginX = math.max( -- 1441
		96, -- 1441
		56 + math.max(frame.safe.left, frame.safe.right) -- 1441
	) -- 1441
	local tabW = 92 -- 1442
	local tabH = 28 -- 1443
	local tabGap = 10 -- 1444
	local tabBoxes = {} -- 1445
	local hitTab = -1 -- 1446
	if hasMultipleTabs then -- 1446
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1448
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1449
		local k = 0 -- 1450
		do -- 1450
			k = 0 -- 1451
			while k < #tabs do -- 1451
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1452
				k = k + 1 -- 1451
			end -- 1451
		end -- 1451
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1454
		if frame.click and hitTab >= 0 then -- 1454
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1454
				self:emitSound("toggle") -- 1457
			end -- 1457
			self.controlsTab = tabs[hitTab + 1].mode -- 1459
			self.controlsTabManual = true -- 1460
		elseif frame.keys.left or frame.prevTab then -- 1460
			local cur = __TS__ArrayFindIndex( -- 1462
				tabs, -- 1462
				function(____, t) return t.mode == self.controlsTab end -- 1462
			) -- 1462
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1463
			self.controlsTabManual = true -- 1464
			self:emitSound("toggle") -- 1465
		elseif frame.keys.right or frame.nextTab then -- 1465
			local cur = __TS__ArrayFindIndex( -- 1467
				tabs, -- 1467
				function(____, t) return t.mode == self.controlsTab end -- 1467
			) -- 1467
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1468
			self.controlsTabManual = true -- 1469
			self:emitSound("toggle") -- 1470
		end -- 1470
	end -- 1470
	local backX = marginX -- 1474
	local backY = 40 + frame.safe.bottom * 0.45 -- 1475
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1476
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1477
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1477
		self:emitSound("back") -- 1479
		return {type = "backTitle"} -- 1480
	end -- 1480
	uiDraw:drawRect( -- 1482
		Rect(0, 0, w, h), -- 1482
		Color(10, 12, 19, 204) -- 1482
	) -- 1482
	local guide = target:controlsGuideRows(self.controlsTab) -- 1484
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1485
	texts:put( -- 1486
		"banner", -- 1486
		"执器要诀", -- 1486
		marginX, -- 1486
		topHeadY, -- 1486
		toColor(PALETTE.textBright), -- 1486
		0, -- 1486
		0.5, -- 1486
		"Left", -- 1486
		4.5, -- 1486
		0.96, -- 1486
		0.1 -- 1486
	) -- 1486
	texts:put( -- 1487
		"xs", -- 1487
		guide.subtitle, -- 1487
		marginX + 196, -- 1487
		topHeadY - 4, -- 1487
		toColor(PALETTE.textDim), -- 1487
		0, -- 1487
		0.5, -- 1487
		"Left", -- 1487
		1.8, -- 1487
		0.85, -- 1487
		0.08 -- 1487
	) -- 1487
	drawHairline( -- 1488
		uiInkDraw, -- 1488
		uiArt, -- 1488
		"ctrl_top_line", -- 1488
		w * 0.5, -- 1488
		topHeadY - 34, -- 1488
		w - marginX * 2, -- 1488
		PALETTE.silkDim, -- 1488
		0.6, -- 1488
		true, -- 1488
		2 -- 1488
	) -- 1488
	if hasMultipleTabs then -- 1488
		local ti = 0 -- 1491
		do -- 1491
			ti = 0 -- 1492
			while ti < #tabBoxes do -- 1492
				local tb = tabBoxes[ti + 1] -- 1493
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1494
				local hoverTab = hitTab == ti -- 1495
				uiInkDraw:drawRect( -- 1496
					tb, -- 1497
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1498
					0.9, -- 1499
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1500
				) -- 1500
				texts:put( -- 1502
					"xs", -- 1503
					tabs[ti + 1].label, -- 1504
					tb.x + tb.width * 0.5, -- 1505
					tb.y + tb.height * 0.5, -- 1506
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1507
					0.5, -- 1508
					0.5, -- 1509
					"Center", -- 1510
					0.8, -- 1511
					activeTab and 0.98 or 0.82, -- 1512
					0.08 -- 1513
				) -- 1513
				ti = ti + 1 -- 1492
			end -- 1492
		end -- 1492
	end -- 1492
	local extraH = math.max(0, h - 720) -- 1518
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1519
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1520
	drawFiligreeCorners( -- 1521
		uiInkDraw, -- 1521
		uiArt, -- 1521
		"ctrl_outer", -- 1521
		marginX, -- 1521
		areaY, -- 1521
		w - marginX * 2, -- 1521
		areaH, -- 1521
		PALETTE.silkDim, -- 1521
		0.52, -- 1521
		34, -- 1521
		false, -- 1521
		2 -- 1521
	) -- 1521
	local midX = w * 0.5 -- 1523
	uiArt:tryPlace( -- 1524
		"ink_vstream", -- 1524
		"ctrl_mid_stream", -- 1524
		midX, -- 1524
		areaY + areaH * 0.5, -- 1524
		32, -- 1524
		areaH - 18, -- 1524
		{ -- 1524
			color = toColor(PALETTE.silkDim), -- 1525
			opacity = 0.52, -- 1525
			layer = 1 -- 1525
		} -- 1525
	) -- 1525
	drawBlossomDot( -- 1527
		uiInkDraw, -- 1527
		uiArt, -- 1527
		"ctrl_mid_dot", -- 1527
		midX, -- 1527
		areaY + areaH * 0.5, -- 1527
		11, -- 1527
		PALETTE.silkLine, -- 1527
		0.62, -- 1527
		3 -- 1527
	) -- 1527
	local leftColX = marginX + 34 -- 1529
	local colW = midX - leftColX - 42 -- 1530
	local headY = areaY + areaH - 34 -- 1531
	local rowStep = 52 + extraH * 0.08 -- 1532
	drawBlossomDot( -- 1534
		uiInkDraw, -- 1534
		uiArt, -- 1534
		"ctrl_l_dot", -- 1534
		leftColX + 8, -- 1534
		headY, -- 1534
		12, -- 1534
		PALETTE.cyan, -- 1534
		0.88, -- 1534
		3 -- 1534
	) -- 1534
	texts:put( -- 1535
		"md", -- 1535
		"周戍 · 护送与交锋", -- 1535
		leftColX + 26, -- 1535
		headY, -- 1535
		toColor(PALETTE.cyanCore), -- 1535
		0, -- 1535
		0.5, -- 1535
		"Left", -- 1535
		2.4, -- 1535
		0.98, -- 1535
		0.08 -- 1535
	) -- 1535
	drawHairline( -- 1536
		uiInkDraw, -- 1536
		uiArt, -- 1536
		"ctrl_l_line", -- 1536
		leftColX + colW * 0.5, -- 1536
		headY - 24, -- 1536
		colW, -- 1536
		PALETTE.cyanDim, -- 1536
		0.58, -- 1536
		false, -- 1536
		2 -- 1536
	) -- 1536
	local i = 0 -- 1538
	local keycapW = 160 -- 1539
	do -- 1539
		i = 0 -- 1540
		while i < #guide.soldierRows do -- 1540
			local ry = headY - 66 - i * rowStep -- 1541
			drawSilkKeycap( -- 1542
				uiInkDraw, -- 1542
				texts, -- 1542
				leftColX + 2, -- 1542
				ry - 13, -- 1542
				keycapW, -- 1542
				26, -- 1542
				guide.soldierRows[i + 1][1], -- 1542
				PALETTE.cyan, -- 1542
				0.92, -- 1542
				false -- 1542
			) -- 1542
			texts:put( -- 1543
				"sm", -- 1543
				guide.soldierRows[i + 1][2], -- 1543
				leftColX + keycapW + 16, -- 1543
				ry, -- 1543
				toColor(PALETTE.textBright), -- 1543
				0, -- 1543
				0.5, -- 1543
				"Left", -- 1543
				0.8, -- 1543
				0.92, -- 1543
				0.08 -- 1543
			) -- 1543
			i = i + 1 -- 1540
		end -- 1540
	end -- 1540
	local rightColX = midX + 44 -- 1546
	drawBlossomDot( -- 1547
		uiInkDraw, -- 1547
		uiArt, -- 1547
		"ctrl_r_dot", -- 1547
		rightColX + 8, -- 1547
		headY, -- 1547
		12, -- 1547
		PALETTE.amber, -- 1547
		0.88, -- 1547
		3 -- 1547
	) -- 1547
	texts:put( -- 1548
		"md", -- 1548
		"小满 · 潜行与寻路", -- 1548
		rightColX + 26, -- 1548
		headY, -- 1548
		toColor(PALETTE.amberCore), -- 1548
		0, -- 1548
		0.5, -- 1548
		"Left", -- 1548
		2.4, -- 1548
		0.98, -- 1548
		0.08 -- 1548
	) -- 1548
	drawHairline( -- 1549
		uiInkDraw, -- 1549
		uiArt, -- 1549
		"ctrl_r_line", -- 1549
		rightColX + colW * 0.5, -- 1549
		headY - 24, -- 1549
		colW, -- 1549
		PALETTE.amberDim, -- 1549
		0.58, -- 1549
		false, -- 1549
		2 -- 1549
	) -- 1549
	do -- 1549
		i = 0 -- 1551
		while i < #guide.childRows do -- 1551
			local ry = headY - 66 - i * rowStep -- 1552
			drawSilkKeycap( -- 1553
				uiInkDraw, -- 1553
				texts, -- 1553
				rightColX + 2, -- 1553
				ry - 13, -- 1553
				keycapW, -- 1553
				26, -- 1553
				guide.childRows[i + 1][1], -- 1553
				PALETTE.amber, -- 1553
				0.92, -- 1553
				false -- 1553
			) -- 1553
			texts:put( -- 1554
				"sm", -- 1554
				guide.childRows[i + 1][2], -- 1554
				rightColX + keycapW + 16, -- 1554
				ry, -- 1554
				toColor(PALETTE.textBright), -- 1554
				0, -- 1554
				0.5, -- 1554
				"Left", -- 1554
				0.8, -- 1554
				0.92, -- 1554
				0.08 -- 1554
			) -- 1554
			i = i + 1 -- 1551
		end -- 1551
	end -- 1551
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1557
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1560
	local keyW = frame.mode == "touch" and 76 or 110 -- 1561
	drawSilkKeycap( -- 1562
		uiInkDraw, -- 1562
		texts, -- 1562
		backX, -- 1562
		backY + 5, -- 1562
		keyW, -- 1562
		24, -- 1562
		ctrlBackKey, -- 1562
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1562
		0.92, -- 1562
		backHover -- 1562
	) -- 1562
	texts:put( -- 1563
		"sm", -- 1563
		backLabel, -- 1563
		backX + keyW + 12, -- 1563
		backY + 17, -- 1563
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1563
		0, -- 1563
		0.5, -- 1563
		"Left", -- 1563
		1.8, -- 1563
		0.92, -- 1563
		0.08 -- 1563
	) -- 1563
	texts:put( -- 1564
		"xs", -- 1564
		ctrlRightHint, -- 1564
		w - marginX, -- 1564
		backY + 17, -- 1564
		toColor(PALETTE.textDim), -- 1564
		1, -- 1564
		0.5, -- 1564
		"Right", -- 1564
		1.2, -- 1564
		0.78, -- 1564
		0.08 -- 1564
	) -- 1564
	return {type = "none"} -- 1566
end -- 1424
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1570
	if frame.back then -- 1570
		self:emitSound("back") -- 1582
		return true -- 1583
	end -- 1583
	local target = getActiveTarget() -- 1586
	local rows = target:settingsRows() -- 1587
	local s = input.settings -- 1588
	if self.settingsSelected >= #rows then -- 1588
		self.settingsSelected = 0 -- 1590
	end -- 1590
	uiDraw:drawRect( -- 1593
		Rect(0, 0, w, h), -- 1593
		Color(10, 12, 19, 206) -- 1593
	) -- 1593
	local marginX = math.max( -- 1595
		96, -- 1595
		56 + math.max(frame.safe.left, frame.safe.right) -- 1595
	) -- 1595
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1596
	texts:put( -- 1597
		"banner", -- 1597
		target:settingsHeaderTitle(), -- 1597
		marginX, -- 1597
		topHeadY, -- 1597
		toColor(PALETTE.textBright), -- 1597
		0, -- 1597
		0.5, -- 1597
		"Left", -- 1597
		4, -- 1597
		0.96, -- 1597
		0.1 -- 1597
	) -- 1597
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1598
	texts:put( -- 1599
		"xs", -- 1599
		curSummary, -- 1599
		marginX + 224, -- 1599
		topHeadY - 4, -- 1599
		toColor(PALETTE.amberCore), -- 1599
		0, -- 1599
		0.5, -- 1599
		"Left", -- 1599
		1.4, -- 1599
		0.88, -- 1599
		0.08 -- 1599
	) -- 1599
	drawHairline( -- 1600
		uiInkDraw, -- 1600
		uiArt, -- 1600
		"set_top_line", -- 1600
		w * 0.5, -- 1600
		topHeadY - 30, -- 1600
		w - marginX * 2, -- 1600
		PALETTE.silkDim, -- 1600
		0.6, -- 1600
		true, -- 1600
		2 -- 1600
	) -- 1600
	local panelW = math.min(760, w - marginX * 2) -- 1602
	local panelX = (w - panelW) * 0.5 -- 1603
	local rowH = 34 -- 1604
	local rowStep = #rows <= 6 and 48 or 39 -- 1605
	local firstY = topHeadY - 76 -- 1606
	local boxes = {} -- 1608
	local i = 0 -- 1609
	do -- 1609
		i = 0 -- 1610
		while i < #rows do -- 1610
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1611
			i = i + 1 -- 1610
		end -- 1610
	end -- 1610
	local decMinX = panelX + panelW - 196 -- 1613
	local incMinX = panelX + panelW - 92 -- 1614
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1615
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1616
	local prevSetSel = self.settingsSelected -- 1617
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1618
	if self.settingsSelected ~= prevSetSel then -- 1618
		self:emitSound("hover") -- 1620
	end -- 1620
	local function applyDelta(rowId, delta) -- 1623
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1624
		if res == "back" then -- 1624
			self:emitSound("back") -- 1626
			return true -- 1627
		end -- 1627
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1627
			self:onAudioSettingsChanged(input) -- 1630
		end -- 1630
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1630
			self:onAssistSettingsChanged(input) -- 1633
		end -- 1633
		if res == "display" then -- 1633
			if self.onToggleFullscreen ~= nil then -- 1633
				self:onToggleFullscreen() -- 1637
			elseif canToggleFullscreen() then -- 1637
				do -- 1637
					pcall(function() -- 1637
						App.fullScreen = not App.fullScreen -- 1640
					end) -- 1640
				end -- 1640
			end -- 1640
		end -- 1640
		if res ~= "none" then -- 1640
			self:emitSound("toggle") -- 1647
		end -- 1647
		return false -- 1649
	end -- 1623
	do -- 1623
		i = 0 -- 1652
		while i < #rows do -- 1652
			local row = rows[i + 1] -- 1653
			local box = boxes[i + 1] -- 1654
			local cy = box.y + box.height * 0.5 -- 1655
			local active = self.settingsSelected == i -- 1656
			if active then -- 1656
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1659
				drawSilkRibbon( -- 1660
					uiDraw, -- 1660
					uiArt, -- 1660
					"set_rib_" .. tostring(i), -- 1660
					panelX + panelW * 0.5, -- 1660
					cy, -- 1660
					panelW + 24, -- 1660
					rowH, -- 1660
					PALETTE.rougeSoft, -- 1660
					0.48 * breathe, -- 1660
					0 -- 1660
				) -- 1660
				drawHairline( -- 1661
					uiInkDraw, -- 1661
					uiArt, -- 1661
					"set_line_" .. tostring(i), -- 1661
					panelX + panelW * 0.5, -- 1661
					box.y + 3, -- 1661
					panelW - 24, -- 1661
					PALETTE.silkLine, -- 1661
					0.42 * breathe, -- 1661
					false, -- 1661
					2 -- 1661
				) -- 1661
				drawBlossomDot( -- 1662
					uiInkDraw, -- 1662
					uiArt, -- 1662
					"set_dot_" .. tostring(i), -- 1662
					panelX + 18, -- 1662
					cy, -- 1662
					14, -- 1662
					PALETTE.rouge, -- 1662
					0.96, -- 1662
					4 -- 1662
				) -- 1662
				fillRadialGlow( -- 1663
					uiGlow, -- 1663
					panelX + 18, -- 1663
					cy, -- 1663
					20, -- 1663
					14, -- 1663
					toColor(PALETTE.rouge, 24 * breathe), -- 1663
					Color(182, 58, 56, 0), -- 1663
					10 -- 1663
				) -- 1663
			else -- 1663
				drawBlossomDot( -- 1665
					uiInkDraw, -- 1665
					uiArt, -- 1665
					"set_dot_" .. tostring(i), -- 1665
					panelX + 18, -- 1665
					cy, -- 1665
					7, -- 1665
					PALETTE.silkDim, -- 1665
					0.42, -- 1665
					3 -- 1665
				) -- 1665
			end -- 1665
			texts:put( -- 1668
				"sm", -- 1669
				row.title, -- 1670
				panelX + 42, -- 1671
				cy, -- 1672
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1673
				0, -- 1674
				0.5, -- 1675
				"Left", -- 1676
				active and 2.4 or 1.6, -- 1677
				active and 1 or 0.88, -- 1678
				0.08 -- 1679
			) -- 1679
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1682
			if val ~= "" then -- 1682
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1684
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1685
				if hoverDec then -- 1685
					uiInkDraw:drawRect( -- 1687
						Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1687
						toColor(PALETTE.rougeSoft, 90), -- 1687
						0.8, -- 1687
						toColor(PALETTE.amberCore, 165) -- 1687
					) -- 1687
				elseif hoverInc then -- 1687
					uiInkDraw:drawRect( -- 1689
						Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1689
						toColor(PALETTE.rougeSoft, 90), -- 1689
						0.8, -- 1689
						toColor(PALETTE.amberCore, 165) -- 1689
					) -- 1689
				end -- 1689
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1691
				local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1692
				texts:put( -- 1693
					"sm", -- 1693
					decorated, -- 1693
					panelX + panelW - 24, -- 1693
					cy, -- 1693
					toColor(valCol), -- 1693
					1, -- 1693
					0.5, -- 1693
					"Right", -- 1693
					1, -- 1693
					active and 1 or 0.86, -- 1693
					0.08 -- 1693
				) -- 1693
			end -- 1693
			i = i + 1 -- 1652
		end -- 1652
	end -- 1652
	local backY = 40 + frame.safe.bottom * 0.45 -- 1697
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1698
	texts:put( -- 1699
		"xs", -- 1699
		hint, -- 1699
		w * 0.5, -- 1699
		backY + 14, -- 1699
		toColor(PALETTE.textDim), -- 1699
		0.5, -- 1699
		0.5, -- 1699
		"Center", -- 1699
		1.2, -- 1699
		0.84, -- 1699
		0.08 -- 1699
	) -- 1699
	if frame.rightClick then -- 1699
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1699
			self.settingsSelected = hoverRow -- 1703
			applyDelta(rows[hoverRow + 1].id, -1) -- 1704
			self:resetInput() -- 1705
			return false -- 1706
		end -- 1706
		self:emitSound("back") -- 1708
		return true -- 1709
	end -- 1709
	if wheelOnValueRow then -- 1709
		self.settingsSelected = hoverRow -- 1712
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1713
		self:resetInput() -- 1714
		return false -- 1715
	end -- 1715
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1718
	if hit >= 0 then -- 1718
		self.settingsSelected = hit -- 1720
		local rowId = rows[hit + 1].id -- 1721
		local clickDelta = target.id == "windows" and 2 or 1 -- 1722
		if rowId ~= "back" then -- 1722
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1722
				clickDelta = -1 -- 1725
			elseif frame.pointer.x >= incMinX then -- 1725
				clickDelta = 1 -- 1727
			end -- 1727
		end -- 1727
		if applyDelta(rowId, clickDelta) then -- 1727
			return true -- 1731
		end -- 1731
		self:resetInput() -- 1733
		return false -- 1734
	end -- 1734
	if frame.keys.left or frame.prevTab then -- 1734
		local id = rows[self.settingsSelected + 1].id -- 1737
		if id ~= "back" then -- 1737
			applyDelta(id, -1) -- 1739
			self:resetInput() -- 1740
		end -- 1740
		return false -- 1742
	end -- 1742
	if frame.keys.right or frame.nextTab then -- 1742
		local id = rows[self.settingsSelected + 1].id -- 1745
		if id ~= "back" then -- 1745
			applyDelta(id, 1) -- 1747
			self:resetInput() -- 1748
		end -- 1748
		return false -- 1750
	end -- 1750
	if frame.keys.confirm then -- 1750
		local id = rows[self.settingsSelected + 1].id -- 1753
		if applyDelta(id, target.id == "windows" and 2 or 1) then -- 1753
			return true -- 1755
		end -- 1755
		self:resetInput() -- 1757
		return false -- 1758
	end -- 1758
	return false -- 1760
end -- 1570
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1768
	if assistHintsEnabled == nil then -- 1768
		assistHintsEnabled = true -- 1779
	end -- 1779
	if safeUi == nil then -- 1779
		safeUi = ZERO_SAFE_INSETS -- 1781
	end -- 1781
	if isMaleRoguelike == nil then -- 1781
		isMaleRoguelike = false -- 1782
	end -- 1782
	if showLedgerEntry == nil then -- 1782
		showLedgerEntry = false -- 1783
	end -- 1783
	if canSaveSlots == nil then -- 1783
		canSaveSlots = false -- 1785
	end -- 1785
	self.time = self.time + dt -- 1787
	local frame = self:readFrame(input, uiScale, safeUi) -- 1788
	if self.unsavedExit ~= nil then -- 1788
		local action = self.unsavedExit -- 1791
		local decision = self:drawConfirmDialog( -- 1792
			frame, -- 1793
			uiDraw, -- 1793
			uiInkDraw, -- 1793
			uiArt, -- 1793
			texts, -- 1793
			w, -- 1793
			h, -- 1793
			"自动存档失败", -- 1794
			"现在离开会丢失上次存档后的进度。", -- 1794
			action == "quit" and "仍要退出" or "仍要返回标题", -- 1795
			"留在游戏", -- 1795
			self.unsavedExitSel, -- 1796
			function(sel) -- 1796
				self.unsavedExitSel = sel -- 1796
			end -- 1796
		) -- 1796
		if decision ~= "none" then -- 1796
			self.unsavedExit = nil -- 1799
			self:emitSound(decision == "confirm" and "confirm" or "back") -- 1800
			self:resetInput() -- 1801
		end -- 1801
		return decision == "confirm" and ({type = action, discardUnsaved = true}) or ({type = "none"}) -- 1803
	end -- 1803
	if self.pauseShowControls then -- 1803
		local ctrlAct = self:drawControls( -- 1807
			frame, -- 1807
			uiDraw, -- 1807
			uiInkDraw, -- 1807
			uiArt, -- 1807
			uiGlow, -- 1807
			texts, -- 1807
			w, -- 1807
			h, -- 1807
			"返回暂停" -- 1807
		) -- 1807
		if ctrlAct.type == "backTitle" then -- 1807
			self.pauseShowControls = false -- 1809
			self:resetInput() -- 1810
		end -- 1810
		return {type = "none"} -- 1812
	end -- 1812
	if self.pauseShowSettings then -- 1812
		if self:drawPauseSettings( -- 1812
			frame, -- 1816
			input, -- 1816
			uiDraw, -- 1816
			uiInkDraw, -- 1816
			uiArt, -- 1816
			uiGlow, -- 1816
			texts, -- 1816
			w, -- 1816
			h -- 1816
		) then -- 1816
			self.pauseShowSettings = false -- 1817
			self:resetInput() -- 1818
		end -- 1818
		return {type = "none"} -- 1820
	end -- 1820
	if self.pauseShowSaves then -- 1820
		local saveAct = self:drawSavesPanel( -- 1824
			frame, -- 1824
			uiDraw, -- 1824
			uiInkDraw, -- 1824
			uiArt, -- 1824
			uiGlow, -- 1824
			texts, -- 1824
			w, -- 1824
			h, -- 1824
			true, -- 1824
			canSaveSlots -- 1824
		) -- 1824
		if saveAct.type == "backPause" then -- 1824
			self.pauseShowSaves = false -- 1826
			self:resetInput() -- 1827
			return {type = "none"} -- 1828
		end -- 1828
		if saveAct.type == "loadSlot" then -- 1828
			self.pauseShowSaves = false -- 1831
			return saveAct -- 1832
		end -- 1832
		return saveAct -- 1834
	end -- 1834
	if frame.back or frame.rightClick then -- 1834
		self.pauseShowControls = false -- 1838
		self.pauseShowSettings = false -- 1839
		self.pauseShowSaves = false -- 1840
		self:emitSound("pauseClose") -- 1841
		return {type = "resume"} -- 1842
	end -- 1842
	local allowFs = canToggleFullscreen() -- 1845
	local allowQuit = canQuitApp() -- 1846
	local pauseItems = __TS__ArrayFilter( -- 1847
		PAUSE_ITEMS, -- 1847
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1847
	) -- 1847
	if self.pauseSelected >= #pauseItems then -- 1847
		self.pauseSelected = 0 -- 1853
	end -- 1853
	uiDraw:drawRect( -- 1856
		Rect(0, 0, w, h), -- 1856
		Color(8, 10, 16, 102) -- 1856
	) -- 1856
	fillHGradRect( -- 1857
		uiDraw, -- 1857
		0, -- 1857
		0, -- 1857
		w * 0.27 + frame.safe.left, -- 1857
		h, -- 1857
		Color(9, 11, 18, 232), -- 1857
		Color(10, 13, 21, 198) -- 1857
	) -- 1857
	fillHGradRect( -- 1858
		uiDraw, -- 1858
		w * 0.27 + frame.safe.left, -- 1858
		0, -- 1858
		w * 0.21, -- 1858
		h, -- 1858
		Color(10, 13, 21, 198), -- 1858
		Color(10, 13, 21, 0) -- 1858
	) -- 1858
	local menuX = 110 + frame.safe.left * 0.6 -- 1860
	local veryCompact = #pauseItems >= 10 -- 1861
	local compact = #pauseItems > 8 -- 1862
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1863
	uiArt:tryPlace( -- 1864
		"ink_vstream", -- 1864
		"pause_vstream", -- 1864
		menuX - 32, -- 1864
		h * 0.5, -- 1864
		34, -- 1864
		h * 0.78, -- 1864
		{ -- 1864
			color = toColor(PALETTE.silkDim), -- 1865
			opacity = 0.48, -- 1865
			layer = 1 -- 1865
		} -- 1865
	) -- 1865
	drawMistCurve( -- 1867
		uiArt, -- 1867
		"pause_mist", -- 1867
		menuX + 118, -- 1867
		headY - 8, -- 1867
		290, -- 1867
		72, -- 1867
		PALETTE.jadeMist, -- 1867
		0.2, -- 1867
		-1 -- 1867
	) -- 1867
	texts:put( -- 1869
		"banner", -- 1869
		"暂歇", -- 1869
		menuX + 16, -- 1869
		headY, -- 1869
		toColor(PALETTE.textBright), -- 1869
		0, -- 1869
		0.5, -- 1869
		"Left", -- 1869
		10, -- 1869
		0.98, -- 1869
		0.1 -- 1869
	) -- 1869
	texts:put( -- 1870
		"xs", -- 1870
		"月夜暂驻 · 卷页留痕", -- 1870
		menuX + 18, -- 1870
		headY - 36, -- 1870
		toColor(PALETTE.textDim), -- 1870
		0, -- 1870
		0.5, -- 1870
		"Left", -- 1870
		2, -- 1870
		0.8, -- 1870
		0.08 -- 1870
	) -- 1870
	drawHairline( -- 1871
		uiInkDraw, -- 1871
		uiArt, -- 1871
		"pause_div", -- 1871
		menuX + 124, -- 1871
		headY - 56, -- 1871
		240, -- 1871
		PALETTE.silkDim, -- 1871
		0.58, -- 1871
		true, -- 1871
		2 -- 1871
	) -- 1871
	local rowStep = veryCompact and 37 or (compact and 42 or 46) -- 1873
	local rowH = veryCompact and 32 or (compact and 36 or 38) -- 1874
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1875
	local boxes = {} -- 1876
	local i = 0 -- 1877
	do -- 1877
		i = 0 -- 1878
		while i < #pauseItems do -- 1878
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1879
			i = i + 1 -- 1878
		end -- 1878
	end -- 1878
	local prevPauseSel = self.pauseSelected -- 1881
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1882
	if self.pauseSelected ~= prevPauseSel then -- 1882
		self:emitSound("hover") -- 1884
	end -- 1884
	do -- 1884
		i = 0 -- 1887
		while i < #pauseItems do -- 1887
			local iy = boxes[i + 1].y -- 1888
			local active = self.pauseSelected == i -- 1889
			local cy = iy + rowH * 0.5 -- 1890
			local shiftX = active and 10 or 0 -- 1891
			local item = pauseItems[i + 1] -- 1892
			local label = item.zh -- 1893
			if item.id == "retry" and isMaleRoguelike then -- 1893
				label = "重开本轮护送" -- 1895
			elseif item.id == "assist" then -- 1895
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1897
			elseif item.id == "fullscreen" then -- 1897
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1899
			elseif item.id == "settings" then -- 1899
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1901
			end -- 1901
			if active then -- 1901
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1905
				drawSilkRibbon( -- 1906
					uiDraw, -- 1906
					uiArt, -- 1906
					"pause_rib_" .. tostring(i), -- 1906
					menuX + 116, -- 1906
					cy, -- 1906
					282, -- 1906
					rowH, -- 1906
					PALETTE.rougeSoft, -- 1906
					0.54 * breathe, -- 1906
					0 -- 1906
				) -- 1906
				drawHairline( -- 1907
					uiInkDraw, -- 1907
					uiArt, -- 1907
					"pause_line_" .. tostring(i), -- 1907
					menuX + 106, -- 1907
					iy + 3, -- 1907
					210, -- 1907
					PALETTE.silkLine, -- 1907
					0.42 * breathe, -- 1907
					false, -- 1907
					2 -- 1907
				) -- 1907
				drawBlossomDot( -- 1908
					uiInkDraw, -- 1908
					uiArt, -- 1908
					"pause_dot_" .. tostring(i), -- 1908
					menuX + 12, -- 1908
					cy, -- 1908
					15, -- 1908
					PALETTE.rouge, -- 1908
					0.96, -- 1908
					4 -- 1908
				) -- 1908
				fillRadialGlow( -- 1909
					uiGlow, -- 1909
					menuX + 12, -- 1909
					cy, -- 1909
					22, -- 1909
					16, -- 1909
					toColor(PALETTE.rouge, 26 * breathe), -- 1909
					Color(182, 58, 56, 0), -- 1909
					10 -- 1909
				) -- 1909
			else -- 1909
				drawBlossomDot( -- 1911
					uiInkDraw, -- 1911
					uiArt, -- 1911
					"pause_dot_" .. tostring(i), -- 1911
					menuX + 12, -- 1911
					cy, -- 1911
					8, -- 1911
					PALETTE.silkDim, -- 1911
					0.4, -- 1911
					3 -- 1911
				) -- 1911
			end -- 1911
			texts:put( -- 1914
				compact and "sm" or "md", -- 1915
				label, -- 1916
				menuX + 32 + shiftX, -- 1917
				cy, -- 1918
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1919
				0, -- 1920
				0.5, -- 1921
				"Left", -- 1922
				active and 3.4 or 2.2, -- 1923
				active and 1 or 0.88, -- 1924
				0.1 -- 1925
			) -- 1925
			i = i + 1 -- 1887
		end -- 1887
	end -- 1887
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 1929
	texts:put( -- 1930
		"xs", -- 1930
		pauseFooter, -- 1930
		menuX + 12, -- 1930
		38 + frame.safe.bottom * 0.4, -- 1930
		toColor(PALETTE.textDim), -- 1930
		0, -- 1930
		0.5, -- 1930
		"Left", -- 1930
		1.2, -- 1930
		0.86, -- 1930
		0.08 -- 1930
	) -- 1930
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1932
	if hit >= 0 or frame.keys.confirm then -- 1932
		local idx = hit >= 0 and hit or self.pauseSelected -- 1934
		local id = pauseItems[idx + 1].id -- 1935
		if id == "controls" then -- 1935
			self.pauseShowControls = true -- 1937
			self:emitSound("confirm") -- 1938
			self:resetInput() -- 1939
			return {type = "none"} -- 1940
		end -- 1940
		if id == "settings" then -- 1940
			self:openPauseSettings() -- 1943
			self:emitSound("confirm") -- 1944
			return {type = "none"} -- 1945
		end -- 1945
		if id == "saves" then -- 1945
			self:openSaves(true) -- 1948
			self:emitSound("confirm") -- 1949
			return {type = "none"} -- 1950
		end -- 1950
		if id == "ledger" then -- 1950
			if onOpenLedger ~= nil then -- 1950
				onOpenLedger() -- 1954
			end -- 1954
			self.pauseShowControls = false -- 1956
			self.pauseShowSettings = false -- 1957
			self:emitSound("confirm") -- 1958
			return {type = "resume"} -- 1959
		end -- 1959
		if id == "assist" then -- 1959
			if onToggleAssist ~= nil then -- 1959
				onToggleAssist() -- 1963
			end -- 1963
			self:emitSound("toggle") -- 1965
			self:resetInput() -- 1966
			return {type = "none"} -- 1967
		end -- 1967
		if id == "fullscreen" then -- 1967
			self:emitSound("toggle") -- 1970
			self:resetInput() -- 1971
			return {type = "toggleFullscreen"} -- 1972
		end -- 1972
		self.pauseShowControls = false -- 1974
		self.pauseShowSettings = false -- 1975
		if id == "resume" then -- 1975
			self:emitSound("pauseClose") -- 1976
			return {type = "resume"} -- 1976
		end -- 1976
		if id == "retry" then -- 1976
			self:emitSound("confirm") -- 1977
			return {type = "retry"} -- 1977
		end -- 1977
		if id == "chapters" then -- 1977
			self:emitSound("confirm") -- 1978
			return {type = "openChapters"} -- 1978
		end -- 1978
		if id == "quit" then -- 1978
			self:emitSound("back") -- 1979
			return {type = "quit"} -- 1979
		end -- 1979
		self:emitSound("back") -- 1980
		return {type = "toTitle"} -- 1981
	end -- 1981
	return {type = "none"} -- 1983
end -- 1768
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1990
	if frame.back or frame.rightClick then -- 1990
		self:emitSound("back") -- 2001
		return {type = "backTitle"} -- 2002
	end -- 2002
	uiDraw:drawRect( -- 2006
		Rect(0, 0, w, h), -- 2006
		Color(7, 9, 15, 214) -- 2006
	) -- 2006
	local cx = w * 0.5 -- 2007
	local reunion = self.epilogueEnding == "reunion" -- 2008
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2009
	drawMistCurve( -- 2010
		uiArt, -- 2010
		"ep_mist", -- 2010
		cx, -- 2010
		h * 0.62, -- 2010
		620, -- 2010
		120, -- 2010
		accentCol, -- 2010
		0.2, -- 2010
		0 -- 2010
	) -- 2010
	fillRadialGlow( -- 2011
		uiGlow, -- 2011
		cx, -- 2011
		h * 0.68, -- 2011
		220, -- 2011
		140, -- 2011
		toColor(accentCol, 28), -- 2011
		Color(10, 14, 22, 0), -- 2011
		18 -- 2011
	) -- 2011
	local titleY = h * 0.72 -- 2014
	texts:put( -- 2015
		"title", -- 2015
		"向西守望", -- 2015
		cx - 18, -- 2015
		titleY, -- 2015
		toColor(PALETTE.textBright), -- 2015
		0.5, -- 2015
		0.5, -- 2015
		"Center", -- 2015
		12, -- 2015
		0.98, -- 2015
		0.12 -- 2015
	) -- 2015
	drawLoneSeal( -- 2016
		uiInkDraw, -- 2016
		uiArt, -- 2016
		texts, -- 2016
		"ep_seal", -- 2016
		cx + 148, -- 2016
		titleY - 2, -- 2016
		24, -- 2016
		46, -- 2016
		"守", -- 2016
		"望", -- 2016
		PALETTE.sealRed, -- 2016
		PALETTE.sealText, -- 2016
		0.94, -- 2016
		4 -- 2016
	) -- 2016
	drawHairline( -- 2017
		uiInkDraw, -- 2017
		uiArt, -- 2017
		"ep_div", -- 2017
		cx, -- 2017
		titleY - 46, -- 2017
		360, -- 2017
		PALETTE.silkDim, -- 2017
		0.62, -- 2017
		true, -- 2017
		2 -- 2017
	) -- 2017
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2019
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2020
	texts:put( -- 2023
		"md", -- 2023
		endingTitle, -- 2023
		cx, -- 2023
		titleY - 76, -- 2023
		toColor(PALETTE.amberCore), -- 2023
		0.5, -- 2023
		0.5, -- 2023
		"Center", -- 2023
		3.2, -- 2023
		0.96, -- 2023
		0.08 -- 2023
	) -- 2023
	texts:put( -- 2024
		"sm", -- 2024
		verse, -- 2024
		cx, -- 2024
		titleY - 114, -- 2024
		toColor(PALETTE.textMid), -- 2024
		0.5, -- 2024
		0.5, -- 2024
		"Center", -- 2024
		1, -- 2024
		0.92, -- 2024
		0.08 -- 2024
	) -- 2024
	if self.epilogueBothCleared then -- 2024
		drawSilkVeil( -- 2027
			uiDraw, -- 2027
			uiArt, -- 2027
			"ep_well_veil", -- 2027
			cx, -- 2027
			titleY - 152, -- 2027
			560, -- 2027
			30, -- 2027
			PALETTE.inkWarm, -- 2027
			0.68, -- 2027
			0 -- 2027
		) -- 2027
		texts:put( -- 2028
			"xs", -- 2028
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2028
			cx, -- 2028
			titleY - 152, -- 2028
			toColor(PALETTE.cyanCore), -- 2028
			0.5, -- 2028
			0.5, -- 2028
			"Center", -- 2028
			1, -- 2028
			0.9, -- 2028
			0.08 -- 2028
		) -- 2028
	end -- 2028
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2031
	local btnW = 286 -- 2036
	local btnH = 44 -- 2037
	local gap = 14 -- 2038
	local baseY = math.max(150, h * 0.34) -- 2039
	local boxes = {} -- 2040
	local i = 0 -- 2041
	do -- 2041
		i = 0 -- 2042
		while i < #items do -- 2042
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2043
			i = i + 1 -- 2042
		end -- 2042
	end -- 2042
	local prevEpSel = self.epilogueSelected -- 2045
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2046
	if self.epilogueSelected ~= prevEpSel then -- 2046
		self:emitSound("hover") -- 2048
	end -- 2048
	do -- 2048
		i = 0 -- 2051
		while i < #items do -- 2051
			local box = boxes[i + 1] -- 2052
			local active = self.epilogueSelected == i -- 2053
			local cy = box.y + box.height * 0.5 -- 2054
			if active then -- 2054
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2056
				drawSilkRibbon( -- 2057
					uiDraw, -- 2057
					uiArt, -- 2057
					"ep_rib_" .. tostring(i), -- 2057
					cx, -- 2057
					cy, -- 2057
					btnW + 24, -- 2057
					btnH, -- 2057
					PALETTE.rougeSoft, -- 2057
					0.62 * breathe, -- 2057
					0 -- 2057
				) -- 2057
				drawHairline( -- 2058
					uiInkDraw, -- 2058
					uiArt, -- 2058
					"ep_line_" .. tostring(i), -- 2058
					cx, -- 2058
					box.y + 3, -- 2058
					btnW - 44, -- 2058
					PALETTE.silkLine, -- 2058
					0.48 * breathe, -- 2058
					false, -- 2058
					2 -- 2058
				) -- 2058
				drawBlossomDot( -- 2059
					uiInkDraw, -- 2059
					uiArt, -- 2059
					"ep_dot_" .. tostring(i), -- 2059
					box.x + 22, -- 2059
					cy, -- 2059
					13, -- 2059
					PALETTE.rouge, -- 2059
					0.96, -- 2059
					4 -- 2059
				) -- 2059
			else -- 2059
				drawSilkVeil( -- 2061
					uiDraw, -- 2061
					uiArt, -- 2061
					"ep_idle_" .. tostring(i), -- 2061
					cx, -- 2061
					cy, -- 2061
					btnW, -- 2061
					btnH - 2, -- 2061
					PALETTE.inkWash, -- 2061
					0.58, -- 2061
					0 -- 2061
				) -- 2061
				drawBlossomDot( -- 2062
					uiInkDraw, -- 2062
					uiArt, -- 2062
					"ep_dot_" .. tostring(i), -- 2062
					box.x + 22, -- 2062
					cy, -- 2062
					8, -- 2062
					PALETTE.silkDim, -- 2062
					0.42, -- 2062
					3 -- 2062
				) -- 2062
			end -- 2062
			texts:put( -- 2064
				"sm", -- 2065
				items[i + 1].zh, -- 2066
				cx + 6, -- 2067
				cy, -- 2068
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2069
				0.5, -- 2070
				0.5, -- 2071
				"Center", -- 2072
				active and 2.6 or 1.6, -- 2073
				active and 1 or 0.88, -- 2074
				0.08 -- 2075
			) -- 2075
			i = i + 1 -- 2051
		end -- 2051
	end -- 2051
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2079
	texts:put( -- 2080
		"xs", -- 2080
		footer, -- 2080
		cx, -- 2080
		38 + frame.safe.bottom * 0.4, -- 2080
		toColor(PALETTE.textDim), -- 2080
		0.5, -- 2080
		0.5, -- 2080
		"Center", -- 2080
		1.2, -- 2080
		0.84, -- 2080
		0.08 -- 2080
	) -- 2080
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2082
	if hit >= 0 or frame.keys.confirm then -- 2082
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2084
		local id = items[idx + 1].id -- 2085
		if id == "history" then -- 2085
			self:emitSound("confirm") -- 2086
			return {type = "openHistory"} -- 2086
		end -- 2086
		if id == "replay" then -- 2086
			self:emitSound("start") -- 2087
			return {type = "replayStory"} -- 2087
		end -- 2087
		self:emitSound("back") -- 2088
		return {type = "backTitle"} -- 2089
	end -- 2089
	return {type = "none"} -- 2091
end -- 1990
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2098
	if frame.back or frame.rightClick then -- 2098
		self:emitSound("back") -- 2109
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2110
	end -- 2110
	local total = #HISTORY_CARDS -- 2113
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 then -- 2113
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2115
		self:emitSound("toggle") -- 2116
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 then -- 2116
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2118
		self:emitSound("toggle") -- 2119
	end -- 2119
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2121
	uiDraw:drawRect( -- 2123
		Rect(0, 0, w, h), -- 2123
		Color(7, 9, 15, 206) -- 2123
	) -- 2123
	local cx = w * 0.5 -- 2124
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2125
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2126
	local px = cx - pageW * 0.5 -- 2127
	local py = (h - pageH) * 0.5 + 14 -- 2128
	local midY = py + pageH * 0.5 -- 2129
	uiArt:tryPlace( -- 2131
		"ink_frame_mask", -- 2131
		"hist_shadow", -- 2131
		cx, -- 2131
		midY - 6, -- 2131
		pageW + 52, -- 2131
		pageH + 46, -- 2131
		{ -- 2131
			color = toColor(PALETTE.voidDark), -- 2132
			opacity = 0.84, -- 2132
			layer = -1 -- 2132
		} -- 2132
	) -- 2132
	if not uiArt:tryPlace( -- 2132
		"ink_song_paper", -- 2134
		"hist_paper", -- 2134
		cx, -- 2134
		midY, -- 2134
		pageW, -- 2134
		pageH, -- 2134
		{opacity = 0.98, layer = 1} -- 2134
	) then -- 2134
		uiDraw:drawRect( -- 2135
			Rect(px, py, pageW, pageH), -- 2135
			toColor(PALETTE.xuanPaper, 248), -- 2135
			1, -- 2135
			toColor(PALETTE.silkDim, 180) -- 2135
		) -- 2135
	end -- 2135
	fillRadialGlow( -- 2137
		uiGlow, -- 2137
		cx, -- 2137
		midY + 40, -- 2137
		260, -- 2137
		140, -- 2137
		Color(236, 224, 202, 16), -- 2137
		Color(236, 224, 202, 0), -- 2137
		14 -- 2137
	) -- 2137
	local inX = px + 42 -- 2140
	local inY = py + 32 -- 2141
	local inW = pageW - 84 -- 2142
	local inH = pageH - 64 -- 2143
	local redSilk = toColor(PALETTE.rouge, 118) -- 2144
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2145
	uiInkDraw:drawRect( -- 2146
		Rect(inX, inY, inW, inH), -- 2146
		Color(0, 0, 0, 0), -- 2146
		0.95, -- 2146
		redSilk -- 2146
	) -- 2146
	uiInkDraw:drawRect( -- 2147
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2147
		Color(0, 0, 0, 0), -- 2147
		0.55, -- 2147
		redSilkFaint -- 2147
	) -- 2147
	local headY = inY + inH - 30 -- 2150
	texts:put( -- 2151
		"md", -- 2151
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2151
		inX + 20, -- 2151
		headY, -- 2151
		toColor(PALETTE.xuanInk), -- 2151
		0, -- 2151
		0.5, -- 2151
		"Left", -- 2151
		2, -- 2151
		0.96, -- 2151
		0 -- 2151
	) -- 2151
	texts:put( -- 2152
		"xs", -- 2152
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2152
		inX + inW - 20, -- 2152
		headY, -- 2152
		toColor(PALETTE.rouge), -- 2152
		1, -- 2152
		0.5, -- 2152
		"Right", -- 2152
		1.8, -- 2152
		0.88, -- 2152
		0 -- 2152
	) -- 2152
	uiInkDraw:drawSegment( -- 2153
		Vec2(inX + 14, headY - 22), -- 2153
		Vec2(inX + inW - 14, headY - 22), -- 2153
		0.85, -- 2153
		redSilk -- 2153
	) -- 2153
	texts:put( -- 2156
		"xs", -- 2156
		card.subtitle, -- 2156
		inX + 20, -- 2156
		headY - 42, -- 2156
		toColor(PALETTE.xuanInkSub), -- 2156
		0, -- 2156
		0.5, -- 2156
		"Left", -- 2156
		1.4, -- 2156
		0.86, -- 2156
		0 -- 2156
	) -- 2156
	local function wrapZh(src, maxUnits) -- 2159
		local out = {} -- 2160
		local buf = "" -- 2161
		local units = 0 -- 2162
		local ci = 0 -- 2163
		while ci < #src do -- 2163
			local b = __TS__StringCharCodeAt(src, ci) -- 2165
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2166
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2167
			local u = b < 128 and 0.56 or 1.02 -- 2168
			if units + u > maxUnits and buf ~= "" then -- 2168
				out[#out + 1] = buf -- 2170
				buf = ch -- 2171
				units = u -- 2172
			else -- 2172
				buf = buf .. ch -- 2174
				units = units + u -- 2175
			end -- 2175
			ci = ci + step -- 2177
		end -- 2177
		if buf ~= "" then -- 2177
			out[#out + 1] = buf -- 2180
		end -- 2180
		return out -- 2182
	end -- 2159
	local charsPerLine = math.max( -- 2185
		24, -- 2185
		math.floor((inW - 44) / 20) -- 2185
	) -- 2185
	local cursorY = headY - 76 -- 2186
	local pi = 0 -- 2187
	do -- 2187
		pi = 0 -- 2188
		while pi < #card.paragraphs do -- 2188
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2189
			local li = 0 -- 2190
			do -- 2190
				li = 0 -- 2191
				while li < #lines do -- 2191
					texts:put( -- 2192
						"sm", -- 2192
						lines[li + 1], -- 2192
						inX + 22, -- 2192
						cursorY, -- 2192
						toColor(PALETTE.xuanInk), -- 2192
						0, -- 2192
						0.5, -- 2192
						"Left", -- 2192
						0.6, -- 2192
						0.94, -- 2192
						0 -- 2192
					) -- 2192
					cursorY = cursorY - 30 -- 2193
					li = li + 1 -- 2191
				end -- 2191
			end -- 2191
			cursorY = cursorY - 12 -- 2195
			pi = pi + 1 -- 2188
		end -- 2188
	end -- 2188
	local footY = inY + 26 -- 2199
	uiInkDraw:drawSegment( -- 2200
		Vec2(inX + 14, footY + 20), -- 2200
		Vec2(inX + inW - 14, footY + 20), -- 2200
		0.6, -- 2200
		redSilkFaint -- 2200
	) -- 2200
	texts:put( -- 2201
		"xs", -- 2201
		card.footnote, -- 2201
		inX + 20, -- 2201
		footY, -- 2201
		toColor(PALETTE.xuanInkSub), -- 2201
		0, -- 2201
		0.5, -- 2201
		"Left", -- 2201
		0.4, -- 2201
		0.84, -- 2201
		0 -- 2201
	) -- 2201
	local navY = math.max(30, py - 48) -- 2204
	local prevBox = Rect(cx - 290, navY, 132, 34) -- 2205
	local nextBox = Rect(cx + 158, navY, 132, 34) -- 2206
	local backBox = Rect(cx - 88, navY, 176, 34) -- 2207
	local function drawNavBtn(box, tag, label) -- 2209
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2210
		drawSilkVeil( -- 2211
			uiDraw, -- 2211
			uiArt, -- 2211
			"hist_btn_" .. tag, -- 2211
			box.x + box.width * 0.5, -- 2211
			box.y + box.height * 0.5, -- 2211
			box.width, -- 2211
			box.height, -- 2211
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2211
			hover and 0.86 or 0.72, -- 2211
			2 -- 2211
		) -- 2211
		texts:put( -- 2212
			"xs", -- 2212
			label, -- 2212
			box.x + box.width * 0.5, -- 2212
			box.y + box.height * 0.5, -- 2212
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2212
			0.5, -- 2212
			0.5, -- 2212
			"Center", -- 2212
			1.4, -- 2212
			0.94, -- 2212
			0.08 -- 2212
		) -- 2212
		return hover and frame.click -- 2213
	end -- 2209
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2209
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2217
		self:emitSound("toggle") -- 2218
	end -- 2218
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2218
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2221
		self:emitSound("toggle") -- 2222
	end -- 2222
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2222
		self:emitSound("back") -- 2225
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2226
	end -- 2226
	if frame.keys.confirm then -- 2226
		if self.historyCardIndex + 1 < total then -- 2226
			self.historyCardIndex = self.historyCardIndex + 1 -- 2231
			self:emitSound("toggle") -- 2232
		else -- 2232
			self:emitSound("back") -- 2234
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2235
		end -- 2235
	end -- 2235
	return {type = "none"} -- 2238
end -- 2098
return ____exports -- 2098