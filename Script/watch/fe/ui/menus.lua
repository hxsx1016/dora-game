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
local TITLE_ITEMS = { -- 84
	{id = "start", zh = "开始游戏"}, -- 85
	{id = "chapters", zh = "选择章节"}, -- 86
	{id = "controls", zh = "操作说明"}, -- 87
	{id = "saves", zh = "读取存档"}, -- 88
	{id = "settings", zh = "游戏设置"}, -- 89
	{id = "quit", zh = "退出游戏"} -- 90
} -- 90
local CHAPTERS = (function() -- 105
	local out = {} -- 106
	local i = 0 -- 107
	do -- 107
		i = 0 -- 108
		while i < #ROOMS do -- 108
			do -- 108
				local room = ROOMS[i + 1] -- 109
				if room.key == "museum" or room.key == "street" or room.key == "checkpoint" then -- 109
					goto __continue4 -- 111
				end -- 111
				if room.key == "tower" then -- 111
					out[#out + 1] = { -- 114
						room = room, -- 115
						roomIndex = i, -- 116
						route = "child", -- 117
						titleOverride = "终章 · 北塔留灯", -- 118
						shortNameOverride = "北塔·留灯", -- 119
						lineTagOverride = "小满", -- 120
						whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。" -- 121
					} -- 121
					out[#out + 1] = { -- 123
						room = room, -- 124
						roomIndex = i, -- 125
						route = "soldier", -- 126
						titleOverride = "终章 · 北塔团圆", -- 127
						shortNameOverride = "北塔·团圆", -- 128
						lineTagOverride = "周戍", -- 129
						whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。" -- 130
					} -- 130
					goto __continue4 -- 132
				end -- 132
				out[#out + 1] = {room = room, roomIndex = i} -- 134
			end -- 134
			::__continue4:: -- 134
			i = i + 1 -- 108
		end -- 108
	end -- 108
	return out -- 136
end)() -- 105
local PAUSE_ITEMS = { -- 140
	{id = "resume", zh = "继续游戏"}, -- 141
	{id = "retry", zh = "重试检查点"}, -- 142
	{id = "controls", zh = "操作说明"}, -- 143
	{id = "assist", zh = "按键辅助：开"}, -- 144
	{id = "fullscreen", zh = "显示：窗口"}, -- 145
	{id = "chapters", zh = "选择章节"}, -- 146
	{id = "title", zh = "返回标题"}, -- 147
	{id = "quit", zh = "退出游戏"}, -- 148
	{id = "settings", zh = "操控设置"}, -- 149
	{id = "ledger", zh = "行军札记"}, -- 150
	{id = "saves", zh = "存取档案"} -- 151
} -- 151
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 154
local EPIGRAPH_RIGHT = { -- 155
	"城", -- 155
	"破", -- 155
	"那", -- 155
	"天", -- 155
	"", -- 155
	"他", -- 155
	"留", -- 155
	"下", -- 155
	"断", -- 155
	"后" -- 155
} -- 155
local EPIGRAPH_LEFT = { -- 156
	"她", -- 156
	"独", -- 156
	"自", -- 156
	"走", -- 156
	"向", -- 156
	"北", -- 156
	"塔" -- 156
} -- 156
local function hitIndex(boxes, pointer, inside) -- 183
	if not inside then -- 183
		return -1 -- 185
	end -- 185
	return __TS__ArrayFindIndex( -- 187
		boxes, -- 187
		function(____, box) return box:containsPoint(pointer) end -- 187
	) -- 187
end -- 183
____exports.MenuRenderer = __TS__Class() -- 190
local MenuRenderer = ____exports.MenuRenderer -- 190
MenuRenderer.name = "MenuRenderer" -- 190
function MenuRenderer.prototype.____constructor(self) -- 190
	self.selected = 0 -- 191
	self.chapterSelected = 0 -- 192
	self.pauseSelected = 0 -- 193
	self.settingsSelected = 0 -- 194
	self.saveSelected = 0 -- 195
	self.saveActionSelected = 0 -- 196
	self.epilogueSelected = 0 -- 197
	self.epilogueEnding = "lamp" -- 198
	self.epilogueBothCleared = false -- 199
	self.historyCardIndex = 0 -- 200
	self.historyFromEpilogue = false -- 201
	self.hasSession = false -- 203
	self.sessionLabel = "" -- 205
	self.saveSlots = {} -- 207
	self.controlsTab = "kbm" -- 213
	self.chaptersFromPause = false -- 229
	self.pauseShowControls = false -- 230
	self.pauseShowSettings = false -- 231
	self.pauseShowSaves = false -- 232
	self.titleConfirmNewGame = false -- 233
	self.titleConfirmSel = 1 -- 234
	self.saveConfirmKind = "" -- 235
	self.saveConfirmSlot = 1 -- 236
	self.saveConfirmSel = 1 -- 237
	self.controlsTabManual = false -- 238
	self.queuedKeys = {} -- 239
	self.queuedBack = false -- 240
	self.queuedSkip = false -- 241
	self.splashTime = 0 -- 242
	self.splashGuardT = 0 -- 243
	self.time = 0 -- 244
end -- 190
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 209
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 210
end -- 209
function MenuRenderer.prototype.emitSound(self, kind) -- 223
	if self.onUiSound ~= nil then -- 223
		self:onUiSound(kind) -- 225
	end -- 225
end -- 223
function MenuRenderer.prototype.resetSplash(self) -- 246
	self.splashTime = 0 -- 247
	self.splashGuardT = 0 -- 248
	self.queuedSkip = false -- 249
	self:resetInput() -- 250
end -- 246
function MenuRenderer.prototype.focusQuit(self, screen) -- 254
	if screen == "title" then -- 254
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 256
			TITLE_ITEMS, -- 258
			function(____, it) return it.id ~= "quit" end -- 258
		) -- 258
		local items = self.hasSession and ({ -- 259
			{id = "continue", zh = "继续游戏"}, -- 260
			table.unpack(baseItems) -- 260
		}) or baseItems -- 260
		local qIdx = __TS__ArrayFindIndex( -- 262
			items, -- 262
			function(____, it) return it.id == "quit" end -- 262
		) -- 262
		if qIdx >= 0 then -- 262
			self.selected = qIdx -- 264
		end -- 264
		self.titleConfirmNewGame = false -- 266
	elseif screen == "play" then -- 266
		self.pauseShowControls = false -- 268
		self.pauseShowSettings = false -- 269
		self.pauseShowSaves = false -- 270
		self.saveConfirmKind = "" -- 271
		local allowFs = canToggleFullscreen() -- 272
		local allowQuit = canQuitApp() -- 273
		local pauseItems = __TS__ArrayFilter( -- 274
			PAUSE_ITEMS, -- 274
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 274
		) -- 274
		local qIdx = __TS__ArrayFindIndex( -- 279
			pauseItems, -- 279
			function(____, item) return item.id == "quit" end -- 279
		) -- 279
		if qIdx >= 0 then -- 279
			self.pauseSelected = qIdx -- 281
		end -- 281
	end -- 281
	self:resetInput() -- 284
end -- 254
function MenuRenderer.prototype.isShowingPauseControls(self) -- 287
	return self.pauseShowControls -- 288
end -- 287
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 291
	return self.pauseShowSettings -- 292
end -- 291
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 295
	return self.pauseShowSaves -- 296
end -- 295
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 299
	return self.titleConfirmNewGame -- 300
end -- 299
function MenuRenderer.prototype.refreshSaveSlots(self) -- 303
	self.saveSlots = listSaveSlots() -- 304
	local auto = self.saveSlots[1] -- 305
	self.hasSession = auto.exists -- 306
	self:setSessionRoomKey(auto.roomKey) -- 307
end -- 303
function MenuRenderer.prototype.openSaves(self, fromPause) -- 310
	if fromPause == nil then -- 310
		fromPause = false -- 310
	end -- 310
	self:refreshSaveSlots() -- 311
	self.saveSelected = fromPause and 1 or 0 -- 312
	self.saveActionSelected = 0 -- 313
	self.saveConfirmKind = "" -- 314
	self.saveConfirmSel = 1 -- 315
	self.pauseShowControls = false -- 316
	self.pauseShowSettings = false -- 317
	self.pauseShowSaves = fromPause -- 318
	self:resetInput() -- 319
end -- 310
function MenuRenderer.prototype.openSettings(self) -- 322
	self.settingsSelected = 0 -- 323
	self.titleConfirmNewGame = false -- 324
	self:resetInput() -- 325
end -- 322
function MenuRenderer.prototype.openPauseSettings(self) -- 328
	self.pauseShowControls = false -- 329
	self.pauseShowSaves = false -- 330
	self.pauseShowSettings = true -- 331
	self.settingsSelected = 0 -- 332
	self:resetInput() -- 333
end -- 328
function MenuRenderer.prototype.openChapters(self, roomIndex) -- 336
	self.chaptersFromPause = roomIndex ~= nil -- 337
	self.chapterSelected = math.max( -- 338
		0, -- 338
		__TS__ArrayFindIndex( -- 338
			CHAPTERS, -- 338
			function(____, chapter) return chapter.roomIndex == roomIndex end -- 338
		) -- 338
	) -- 338
	self.pauseShowControls = false -- 339
	self.pauseShowSettings = false -- 340
	self.pauseShowSaves = false -- 341
	self.titleConfirmNewGame = false -- 342
	self:resetInput() -- 343
end -- 336
function MenuRenderer.prototype.openPause(self) -- 346
	self.pauseSelected = 0 -- 347
	self.pauseShowControls = false -- 348
	self.pauseShowSettings = false -- 349
	self.pauseShowSaves = false -- 350
	self.saveConfirmKind = "" -- 351
	self:resetInput() -- 352
end -- 346
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 355
	if ending == nil then -- 355
		ending = "lamp" -- 355
	end -- 355
	if bothCleared == nil then -- 355
		bothCleared = false -- 355
	end -- 355
	self.epilogueEnding = ending -- 356
	self.epilogueBothCleared = bothCleared -- 357
	self.epilogueSelected = 0 -- 358
	self:resetInput() -- 359
end -- 355
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 362
	if fromEpilogue == nil then -- 362
		fromEpilogue = true -- 362
	end -- 362
	self.historyFromEpilogue = fromEpilogue -- 363
	self.historyCardIndex = 0 -- 364
	self:resetInput() -- 365
end -- 362
function MenuRenderer.prototype.triggerBack(self) -- 369
	self.queuedBack = true -- 370
end -- 369
function MenuRenderer.prototype.resetInput(self) -- 374
	self.queuedKeys = {} -- 375
	self.queuedBack = false -- 376
	self.queuedSkip = false -- 377
	self.controlsTabManual = false -- 378
end -- 374
function MenuRenderer.prototype.onKeyEvent(self, key) -- 382
	self.queuedSkip = true -- 383
	if key == "Up" or key == "W" then -- 383
		self.queuedKeys.up = true -- 385
	elseif key == "Down" or key == "S" then -- 385
		self.queuedKeys.down = true -- 387
	elseif key == "Left" or key == "A" then -- 387
		self.queuedKeys.left = true -- 389
	elseif key == "Right" or key == "D" then -- 389
		self.queuedKeys.right = true -- 391
	elseif key == "Return" or key == "Space" then -- 391
		self.queuedKeys.confirm = true -- 393
	elseif key == "Escape" then -- 393
		self.queuedBack = true -- 395
	end -- 395
end -- 382
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 399
	local queued = self.queuedKeys -- 400
	local guarded = self.splashGuardT > 0 -- 401
	local useUiPtr = input.uiInside or input.uiPressed -- 404
	local rawX = useUiPtr and input.uiX or input.mx -- 405
	local rawY = useUiPtr and input.uiY or input.my -- 406
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 407
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 408
	local ____useUiPtr_0 -- 409
	if useUiPtr then -- 409
		____useUiPtr_0 = input.uiInside -- 409
	else -- 409
		____useUiPtr_0 = input.inside -- 409
	end -- 409
	local inside = ____useUiPtr_0 -- 409
	local ____useUiPtr_1 -- 410
	if useUiPtr then -- 410
		____useUiPtr_1 = input.uiInside and input.uiPressed -- 410
	else -- 410
		____useUiPtr_1 = input.inside and input.fire.pressed -- 410
	end -- 410
	local click = ____useUiPtr_1 -- 410
	local touchMode = input:isTouchMode() -- 411
	local frame = { -- 413
		keys = { -- 414
			up = queued.up == true or input.navUp, -- 415
			down = queued.down == true or input.navDown, -- 416
			left = queued.left == true or input.navLeft, -- 417
			right = queued.right == true or input.navRight, -- 418
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 419
		}, -- 419
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 421
		prevTab = input.navPrevTab, -- 422
		nextTab = input.navNextTab, -- 423
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 424
		pointer = Vec2(rawX / scale, rawY / scale), -- 425
		inside = inside, -- 426
		click = not guarded and click, -- 427
		rightClick = not guarded and input.uiRightPressed, -- 428
		wheelY = input.uiWheelY, -- 429
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 430
		mode = input.inputMode, -- 431
		layout = input.gamepadLayout, -- 432
		safe = safe -- 433
	} -- 433
	self.queuedKeys = {} -- 435
	self.queuedBack = false -- 436
	self.queuedSkip = false -- 437
	return frame -- 438
end -- 399
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 441
	if allowWheel == nil then -- 441
		allowWheel = true -- 441
	end -- 441
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 442
	if frame.click and hit >= 0 then -- 442
		return hit -- 444
	end -- 444
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 444
		return (selected + #boxes - 1) % #boxes -- 447
	end -- 447
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 447
		return (selected + 1) % #boxes -- 450
	end -- 450
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 452
end -- 441
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 455
	if safeUi == nil then -- 455
		safeUi = ZERO_SAFE_INSETS -- 471
	end -- 471
	self.time = self.time + dt -- 473
	if self.splashGuardT > 0 then -- 473
		self.splashGuardT = math.max( -- 475
			0, -- 475
			self.splashGuardT - math.min( -- 475
				0.05, -- 475
				math.max(0, dt) -- 475
			) -- 475
		) -- 475
	end -- 475
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 477
	if screen ~= "splash" or splashDissolving then -- 477
		local artW = math.max(w, h * 16 / 9) -- 479
		local artH = artW * 9 / 16 -- 480
		if not backdropArt:tryPlace( -- 480
			"title_backdrop", -- 481
			"menu_landscape", -- 481
			w * 0.5, -- 481
			(h - artH) * 0.5, -- 481
			artW, -- 481
			artH -- 481
		) then -- 481
			stage:drawMenuBackdrop( -- 482
				bgDraw, -- 482
				bgGlow, -- 482
				w, -- 482
				h, -- 482
				self.time -- 482
			) -- 482
		end -- 482
	end -- 482
	local frame = self:readFrame(input, uiScale, safeUi) -- 486
	w = w / uiScale -- 487
	h = h / uiScale -- 488
	if screen == "splash" then -- 488
		return self:drawSplash( -- 491
			dt, -- 491
			frame, -- 491
			uiDraw, -- 491
			uiArt, -- 491
			texts, -- 491
			w, -- 491
			h -- 491
		) -- 491
	end -- 491
	if screen == "title" then -- 491
		return self:drawTitle( -- 494
			frame, -- 494
			uiDraw, -- 494
			uiInkDraw, -- 494
			uiArt, -- 494
			uiGlow, -- 494
			texts, -- 494
			w, -- 494
			h -- 494
		) -- 494
	end -- 494
	if screen == "chapters" then -- 494
		return self:drawChapters( -- 497
			frame, -- 497
			uiDraw, -- 497
			uiInkDraw, -- 497
			uiArt, -- 497
			uiGlow, -- 497
			texts, -- 497
			w, -- 497
			h -- 497
		) -- 497
	end -- 497
	if screen == "saves" then -- 497
		return self:drawSavesPanel( -- 500
			frame, -- 500
			uiDraw, -- 500
			uiInkDraw, -- 500
			uiArt, -- 500
			uiGlow, -- 500
			texts, -- 500
			w, -- 500
			h, -- 500
			false, -- 500
			false -- 500
		) -- 500
	end -- 500
	if screen == "settings" then -- 500
		if self:drawPauseSettings( -- 500
			frame, -- 503
			input, -- 503
			uiDraw, -- 503
			uiInkDraw, -- 503
			uiArt, -- 503
			uiGlow, -- 503
			texts, -- 503
			w, -- 503
			h -- 503
		) then -- 503
			return {type = "backTitle"} -- 504
		end -- 504
		return {type = "none"} -- 506
	end -- 506
	if screen == "epilogue" then -- 506
		return self:drawEpilogue( -- 509
			frame, -- 509
			uiDraw, -- 509
			uiInkDraw, -- 509
			uiArt, -- 509
			uiGlow, -- 509
			texts, -- 509
			w, -- 509
			h -- 509
		) -- 509
	end -- 509
	if screen == "history" then -- 509
		return self:drawHistory( -- 512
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
	return self:drawControls( -- 514
		frame, -- 514
		uiDraw, -- 514
		uiInkDraw, -- 514
		uiArt, -- 514
		uiGlow, -- 514
		texts, -- 514
		w, -- 514
		h -- 514
	) -- 514
end -- 455
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 523
	local safeDt = math.min( -- 532
		0.1, -- 532
		math.max(0, dt) -- 532
	) -- 532
	self.splashTime = self.splashTime + safeDt -- 533
	local t = self.splashTime -- 534
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 536
	if wantSkip or t >= 4.65 then -- 536
		self.splashTime = 0 -- 538
		if wantSkip then -- 538
			self.splashGuardT = 0.18 -- 540
		end -- 540
		return {type = "splashDone"} -- 542
	end -- 542
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 545
	local bgR = t < 2.2 and 13 or 11 -- 546
	local bgG = t < 2.2 and 16 or 13 -- 547
	local bgB = t < 2.2 and 24 or 19 -- 548
	uiDraw:drawRect( -- 549
		Rect(0, 0, w, h), -- 549
		Color( -- 549
			bgR, -- 549
			bgG, -- 549
			bgB, -- 549
			math.floor(255 * fadeOutCurtain + 0.5) -- 549
		) -- 549
	) -- 549
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 551
		if localT <= 0 or localT >= endT then -- 551
			return 0 -- 552
		end -- 552
		if localT < fadeIn then -- 552
			local u = localT / fadeIn -- 554
			return u * u * (3 - 2 * u) -- 555
		end -- 555
		if localT <= holdEnd then -- 555
			return 1 -- 557
		end -- 557
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 558
		return 1 - u * u * (3 - 2 * u) -- 559
	end -- 551
	if t < 2.2 then -- 551
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 563
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 564
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 565
		if not uiArt:tryPlace( -- 565
			"brand_team_logo", -- 566
			"splash_team_logo", -- 566
			w * 0.5, -- 566
			h * 0.54, -- 566
			logoH * 2, -- 566
			logoH, -- 566
			{opacity = alpha, layer = 2} -- 566
		) then -- 566
			texts:put( -- 567
				"banner", -- 567
				"OUTSIDER", -- 567
				w * 0.5, -- 567
				h * 0.52, -- 567
				toColor(PALETTE.textBright), -- 567
				0.5, -- 567
				0.5, -- 567
				"Center", -- 567
				6, -- 567
				alpha, -- 567
				0 -- 567
			) -- 567
		end -- 567
		texts:put( -- 569
			"xs", -- 569
			"Powered by Dora SSR", -- 569
			w * 0.5, -- 569
			58 + frame.safe.bottom * 0.4, -- 569
			toColor(PALETTE.textDim), -- 569
			0.5, -- 569
			0.5, -- 569
			"Center", -- 569
			1.8, -- 569
			alpha * 0.62, -- 569
			0 -- 569
		) -- 569
	elseif t < 4.25 then -- 569
		local localT = t - 2.2 -- 571
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 572
		local sway = math.sin(localT * 1.1) * 8 -- 573
		drawMistCurve( -- 574
			uiArt, -- 574
			"splash_game_mist", -- 574
			w * 0.5 + sway, -- 574
			h * 0.46, -- 574
			560, -- 574
			110, -- 574
			PALETTE.jadeMist, -- 574
			0.16 * alpha, -- 574
			1 -- 574
		) -- 574
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 575
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 576
		if not uiArt:tryPlace( -- 576
			"brand_game_logo_h", -- 577
			"splash_game_logo", -- 577
			w * 0.5, -- 577
			h * 0.52, -- 577
			logoH * 2.4, -- 577
			logoH, -- 577
			{opacity = alpha, layer = 2} -- 577
		) then -- 577
			texts:put( -- 578
				"title", -- 578
				"向西守望", -- 578
				w * 0.5, -- 578
				h * 0.52, -- 578
				toColor(PALETTE.textBright), -- 578
				0.5, -- 578
				0.5, -- 578
				"Center", -- 578
				8, -- 578
				alpha, -- 578
				0 -- 578
			) -- 578
		end -- 578
	end -- 578
	if t >= 0.35 and t < 4.15 then -- 578
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 583
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 584
		texts:put( -- 585
			"xs", -- 585
			skipText, -- 585
			w - 48 - frame.safe.right * 0.6, -- 585
			36 + frame.safe.bottom * 0.4, -- 585
			toColor(PALETTE.textDim), -- 585
			1, -- 585
			0.5, -- 585
			"Right", -- 585
			1.4, -- 585
			hintA, -- 585
			0 -- 585
		) -- 585
	end -- 585
	return {type = "none"} -- 588
end -- 523
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 591
	fillHGradRect( -- 601
		uiDraw, -- 601
		0, -- 601
		0, -- 601
		w * 0.22 + frame.safe.left * 0.5, -- 601
		h, -- 601
		Color(9, 11, 18, 192), -- 601
		Color(9, 11, 18, 116) -- 601
	) -- 601
	fillHGradRect( -- 602
		uiDraw, -- 602
		w * 0.22 + frame.safe.left * 0.5, -- 602
		0, -- 602
		w * 0.28, -- 602
		h, -- 602
		Color(9, 11, 18, 116), -- 602
		Color(9, 11, 18, 0) -- 602
	) -- 602
	fillVGradRect( -- 603
		uiDraw, -- 603
		0, -- 603
		0, -- 603
		w, -- 603
		78, -- 603
		Color(8, 10, 16, 138), -- 603
		Color(8, 10, 16, 0) -- 603
	) -- 603
	local extraH = math.max(0, h - 720) -- 605
	local titleX = 148 + frame.safe.left * 0.6 -- 606
	local topY = h - 104 - frame.safe.top * 0.4 -- 607
	local charStep = 66 -- 608
	local sway = math.sin(self.time * 0.7) * 5 -- 609
	drawMistCurve( -- 610
		uiArt, -- 610
		"title_mist_wisp", -- 610
		titleX + 86 + sway, -- 610
		topY - 122, -- 610
		340, -- 610
		82, -- 610
		PALETTE.jadeMist, -- 610
		0.2, -- 610
		-1 -- 610
	) -- 610
	uiArt:tryPlace( -- 611
		"ink_petal_mist", -- 611
		"title_petals", -- 611
		titleX + 12, -- 611
		topY - 102, -- 611
		230, -- 611
		210, -- 611
		{ -- 611
			color = toColor(PALETTE.inkMist), -- 612
			opacity = 0.4, -- 612
			layer = -1 -- 612
		} -- 612
	) -- 612
	local placedBrandTitle = uiArt:tryPlace( -- 616
		"brand_game_logo_v", -- 616
		"title_brand_v", -- 616
		titleX + 22, -- 616
		topY - 106, -- 616
		240, -- 616
		304, -- 616
		{opacity = 0.98, layer = 3} -- 616
	) -- 616
	if not placedBrandTitle then -- 616
		uiArt:tryPlace( -- 620
			"ink_vstream", -- 620
			"title_vstream", -- 620
			titleX - 48, -- 620
			topY - 100, -- 620
			34, -- 620
			290, -- 620
			{ -- 620
				color = toColor(PALETTE.silkDim), -- 621
				opacity = 0.48, -- 621
				layer = 1 -- 621
			} -- 621
		) -- 621
		local c = 0 -- 623
		do -- 623
			c = 0 -- 624
			while c < #VERTICAL_TITLE do -- 624
				texts:put( -- 625
					"title", -- 626
					VERTICAL_TITLE[c + 1], -- 627
					titleX, -- 628
					topY - c * charStep, -- 629
					toColor(PALETTE.textBright), -- 630
					0.5, -- 631
					0.5, -- 632
					"Center", -- 633
					0, -- 634
					0.98, -- 635
					0.1, -- 636
					Color(8, 10, 16, 210) -- 637
				) -- 637
				c = c + 1 -- 624
			end -- 624
		end -- 624
		drawLoneSeal( -- 640
			uiInkDraw, -- 641
			uiArt, -- 642
			texts, -- 643
			"title_lone_seal", -- 644
			titleX + 46, -- 645
			topY - 3 * charStep + 8, -- 646
			26, -- 647
			52, -- 648
			"守", -- 649
			"望", -- 650
			PALETTE.sealRed, -- 651
			PALETTE.sealText, -- 652
			0.94, -- 653
			4 -- 654
		) -- 654
	end -- 654
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 659
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 660
	local poemStep = 22 -- 661
	local p = 0 -- 662
	do -- 662
		p = 0 -- 663
		while p < #EPIGRAPH_RIGHT do -- 663
			local ch = EPIGRAPH_RIGHT[p + 1] -- 664
			if ch ~= "" then -- 664
				texts:put( -- 666
					"xs", -- 666
					ch, -- 666
					colRightX, -- 666
					topY - 22 - p * poemStep, -- 666
					toColor(PALETTE.textMid), -- 666
					0.5, -- 666
					0.5, -- 666
					"Center", -- 666
					0, -- 666
					0.86, -- 666
					0.08 -- 666
				) -- 666
			end -- 666
			p = p + 1 -- 663
		end -- 663
	end -- 663
	do -- 663
		p = 0 -- 669
		while p < #EPIGRAPH_LEFT do -- 669
			texts:put( -- 670
				"xs", -- 670
				EPIGRAPH_LEFT[p + 1], -- 670
				colLeftX, -- 670
				topY - 68 - p * poemStep, -- 670
				toColor(PALETTE.amberCore), -- 670
				0.5, -- 670
				0.5, -- 670
				"Center", -- 670
				0, -- 670
				0.9, -- 670
				0.08 -- 670
			) -- 670
			p = p + 1 -- 669
		end -- 669
	end -- 669
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 674
		TITLE_ITEMS, -- 676
		function(____, it) return it.id ~= "quit" end -- 676
	) -- 676
	local items = self.hasSession and ({ -- 677
		{id = "continue", zh = "继续游戏"}, -- 678
		table.unpack(baseItems) -- 678
	}) or baseItems -- 678
	if self.selected >= #items then -- 678
		self.selected = 0 -- 681
	end -- 681
	local denseTitle = #items >= 6 -- 683
	local veryDenseTitle = #items >= 7 -- 684
	local menuX = 112 + frame.safe.left * 0.6 -- 685
	local btnW = 280 -- 686
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 687
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 688
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 689
	local boxes = {} -- 690
	local i = 0 -- 691
	do -- 691
		i = 0 -- 692
		while i < #items do -- 692
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 693
			i = i + 1 -- 692
		end -- 692
	end -- 692
	if not self.titleConfirmNewGame then -- 692
		local prevTitleSel = self.selected -- 697
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 698
		if self.selected ~= prevTitleSel then -- 698
			self:emitSound("hover") -- 700
		end -- 700
	end -- 700
	do -- 700
		i = 0 -- 704
		while i < #items do -- 704
			local by = boxes[i + 1].y -- 705
			local active = not self.titleConfirmNewGame and self.selected == i -- 706
			local cy = by + btnH * 0.5 -- 707
			local shiftX = active and 10 or 0 -- 708
			if active then -- 708
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 711
				drawSilkRibbon( -- 712
					uiDraw, -- 712
					uiArt, -- 712
					"title_rib_red_" .. tostring(i), -- 712
					menuX + 124, -- 712
					cy, -- 712
					290, -- 712
					btnH, -- 712
					PALETTE.rougeSoft, -- 712
					0.52 * breathe, -- 712
					0 -- 712
				) -- 712
				drawHairline( -- 713
					uiInkDraw, -- 713
					uiArt, -- 713
					"title_rib_line_" .. tostring(i), -- 713
					menuX + 114, -- 713
					by + 4, -- 713
					230, -- 713
					PALETTE.silkLine, -- 713
					0.42 * breathe, -- 713
					false, -- 713
					2 -- 713
				) -- 713
				drawBlossomDot( -- 714
					uiInkDraw, -- 714
					uiArt, -- 714
					"title_dot_" .. tostring(i), -- 714
					menuX + 14, -- 714
					cy, -- 714
					15, -- 714
					PALETTE.rouge, -- 714
					0.96, -- 714
					4 -- 714
				) -- 714
				fillRadialGlow( -- 715
					uiGlow, -- 715
					menuX + 14, -- 715
					cy, -- 715
					22, -- 715
					16, -- 715
					toColor(PALETTE.rouge, 28 * breathe), -- 715
					Color(182, 58, 56, 0), -- 715
					10 -- 715
				) -- 715
			else -- 715
				drawBlossomDot( -- 717
					uiInkDraw, -- 717
					uiArt, -- 717
					"title_dot_" .. tostring(i), -- 717
					menuX + 14, -- 717
					cy, -- 717
					8, -- 717
					PALETTE.silkDim, -- 717
					0.4, -- 717
					3 -- 717
				) -- 717
			end -- 717
			texts:put( -- 720
				veryDenseTitle and "sm" or "md", -- 721
				items[i + 1].zh, -- 722
				menuX + 34 + shiftX, -- 723
				cy, -- 724
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 725
				0, -- 726
				0.5, -- 727
				"Left", -- 728
				active and 4 or 2.6, -- 729
				active and 1 or 0.88, -- 730
				0.1 -- 731
			) -- 731
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 731
				texts:put( -- 734
					"xs", -- 735
					"· " .. self.sessionLabel, -- 736
					menuX + 168 + shiftX, -- 737
					cy, -- 738
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 739
					0, -- 740
					0.5, -- 741
					"Left", -- 742
					1.2, -- 743
					active and 0.92 or 0.72, -- 744
					0.08 -- 745
				) -- 745
			end -- 745
			i = i + 1 -- 704
		end -- 704
	end -- 704
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 750
	texts:put( -- 751
		"xs", -- 751
		titleHint, -- 751
		menuX + 12, -- 751
		34 + frame.safe.bottom * 0.45, -- 751
		toColor(PALETTE.textDim), -- 751
		0, -- 751
		0.5, -- 751
		"Left", -- 751
		1.4, -- 751
		0.88, -- 751
		0.08 -- 751
	) -- 751
	local badgeRight = w - frame.safe.right * 0.5 -- 754
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 755
	fillHGradRect( -- 756
		uiDraw, -- 756
		badgeRight - 270, -- 756
		0, -- 756
		270 + frame.safe.right * 0.5, -- 756
		86, -- 756
		Color(8, 10, 16, 0), -- 756
		Color(8, 10, 16, 204) -- 756
	) -- 756
	uiArt:tryPlace( -- 757
		"brand_team_badge", -- 757
		"title_team_badge", -- 757
		badgeRight - 118, -- 757
		badgeY, -- 757
		168, -- 757
		54, -- 757
		{opacity = 0.95, layer = 3} -- 757
	) -- 757
	if self.titleConfirmNewGame then -- 757
		local dlgRes = self:drawConfirmDialog( -- 762
			frame, -- 763
			uiDraw, -- 764
			uiInkDraw, -- 765
			uiArt, -- 766
			texts, -- 767
			w, -- 768
			h, -- 769
			"开启新旅程", -- 770
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 771
			"确认开始", -- 772
			"取消返回", -- 773
			self.titleConfirmSel, -- 774
			function(sel) -- 775
				self.titleConfirmSel = sel -- 776
			end -- 775
		) -- 775
		if dlgRes == "confirm" then -- 775
			self.titleConfirmNewGame = false -- 780
			self:emitSound("start") -- 781
			self:resetInput() -- 782
			return {type = "start"} -- 783
		end -- 783
		if dlgRes == "cancel" then -- 783
			self.titleConfirmNewGame = false -- 786
			self:emitSound("back") -- 787
			self:resetInput() -- 788
		end -- 788
		return {type = "none"} -- 790
	end -- 790
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 793
	if hit >= 0 or frame.keys.confirm then -- 793
		local idx = hit >= 0 and hit or self.selected -- 795
		local id = items[idx + 1].id -- 796
		if id == "continue" then -- 796
			self:emitSound("start") -- 797
			return {type = "continue"} -- 797
		end -- 797
		if id == "start" then -- 797
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 797
				self.titleConfirmNewGame = true -- 800
				self.titleConfirmSel = 1 -- 801
				self:emitSound("confirm") -- 802
				self:resetInput() -- 803
				return {type = "none"} -- 804
			end -- 804
			self:emitSound("start") -- 806
			return {type = "start"} -- 807
		end -- 807
		if id == "chapters" then -- 807
			self:emitSound("confirm") -- 809
			return {type = "openChapters"} -- 809
		end -- 809
		if id == "saves" then -- 809
			self:openSaves(false) -- 811
			self:emitSound("confirm") -- 812
			return {type = "openSaves"} -- 813
		end -- 813
		if id == "settings" then -- 813
			self:openSettings() -- 816
			self:emitSound("confirm") -- 817
			return {type = "openSettings"} -- 818
		end -- 818
		if id == "quit" then -- 818
			self:emitSound("back") -- 820
			return {type = "quit"} -- 820
		end -- 820
		self:emitSound("confirm") -- 821
		return {type = "openControls"} -- 822
	end -- 822
	return {type = "none"} -- 824
end -- 591
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 828
	if frame.back or frame.rightClick then -- 828
		return "cancel" -- 844
	end -- 844
	local dlgW = math.min(540, w - 120) -- 846
	local dlgH = 224 -- 847
	local dlgX = (w - dlgW) * 0.5 -- 848
	local dlgY = (h - dlgH) * 0.5 -- 849
	local btnW = 166 -- 850
	local btnH = 40 -- 851
	local btnGap = 28 -- 852
	local btnY = dlgY + 28 -- 853
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 854
	local btn1X = w * 0.5 + btnGap * 0.5 -- 855
	local boxes = { -- 856
		Rect(btn0X, btnY, btnW, btnH), -- 856
		Rect(btn1X, btnY, btnW, btnH) -- 856
	} -- 856
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 858
	local cur = selected -- 859
	if frame.click and hit >= 0 then -- 859
		cur = hit -- 861
	elseif frame.keys.left or frame.keys.up then -- 861
		cur = 0 -- 863
	elseif frame.keys.right or frame.keys.down then -- 863
		cur = 1 -- 865
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 865
		cur = hit -- 867
	end -- 867
	if cur ~= selected then -- 867
		setSelected(cur) -- 870
		self:emitSound("hover") -- 871
	end -- 871
	uiDraw:drawRect( -- 874
		Rect(0, 0, w, h), -- 874
		Color(6, 8, 14, 186) -- 874
	) -- 874
	uiDraw:drawRect( -- 875
		Rect(dlgX, dlgY, dlgW, dlgH), -- 875
		Color(14, 17, 26, 244) -- 875
	) -- 875
	drawFiligreeCorners( -- 876
		uiInkDraw, -- 876
		uiArt, -- 876
		"confirm_dlg_frame", -- 876
		dlgX, -- 876
		dlgY, -- 876
		dlgW, -- 876
		dlgH, -- 876
		PALETTE.silkLine, -- 876
		0.85, -- 876
		28, -- 876
		true, -- 876
		5 -- 876
	) -- 876
	texts:put( -- 877
		"lg", -- 877
		heading, -- 877
		w * 0.5, -- 877
		dlgY + dlgH - 44, -- 877
		toColor(PALETTE.textBright), -- 877
		0.5, -- 877
		0.5, -- 877
		"Center", -- 877
		3, -- 877
		0.98, -- 877
		0.1 -- 877
	) -- 877
	drawHairline( -- 878
		uiInkDraw, -- 878
		uiArt, -- 878
		"confirm_dlg_div", -- 878
		w * 0.5, -- 878
		dlgY + dlgH - 72, -- 878
		dlgW - 84, -- 878
		PALETTE.silkDim, -- 878
		0.56, -- 878
		true, -- 878
		4 -- 878
	) -- 878
	texts:put( -- 879
		"sm", -- 879
		message, -- 879
		w * 0.5, -- 879
		dlgY + dlgH - 110, -- 879
		toColor(PALETTE.textMid), -- 879
		0.5, -- 879
		0.5, -- 879
		"Center", -- 879
		0.8, -- 879
		0.94, -- 879
		0.08 -- 879
	) -- 879
	local labels = {confirmLabel, cancelLabel} -- 881
	local bi = 0 -- 882
	do -- 882
		bi = 0 -- 883
		while bi < 2 do -- 883
			local bx = boxes[bi + 1] -- 884
			local isSel = cur == bi -- 885
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 886
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 889
			uiInkDraw:drawRect( -- 892
				bx, -- 892
				fillCol, -- 892
				1.1, -- 892
				toColor(borderCol, isSel and 235 or 145) -- 892
			) -- 892
			texts:put( -- 893
				"sm", -- 894
				labels[bi + 1], -- 895
				bx.x + bx.width * 0.5, -- 896
				bx.y + bx.height * 0.5, -- 897
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 898
				0.5, -- 899
				0.5, -- 900
				"Center", -- 901
				2, -- 902
				isSel and 1 or 0.84, -- 903
				0.08 -- 904
			) -- 904
			bi = bi + 1 -- 883
		end -- 883
	end -- 883
	if frame.click and hit >= 0 or frame.keys.confirm then -- 883
		return cur == 0 and "confirm" or "cancel" -- 909
	end -- 909
	return "none" -- 911
end -- 828
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 915
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 927
	if #self.saveSlots == 0 then -- 927
		self:refreshSaveSlots() -- 929
	end -- 929
	local slots = self.saveSlots -- 931
	if self.saveSelected >= #slots then -- 931
		self.saveSelected = 0 -- 933
	end -- 933
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 933
		self:emitSound("back") -- 937
		return backAction -- 938
	end -- 938
	uiDraw:drawRect( -- 941
		Rect(0, 0, w, h), -- 941
		Color(10, 12, 19, 208) -- 941
	) -- 941
	local marginX = math.max( -- 943
		96, -- 943
		56 + math.max(frame.safe.left, frame.safe.right) -- 943
	) -- 943
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 944
	texts:put( -- 945
		"lg", -- 945
		fromPause and "存取档案" or "读取存档", -- 945
		marginX, -- 945
		topHeadY, -- 945
		toColor(PALETTE.textBright), -- 945
		0, -- 945
		0.5, -- 945
		"Left", -- 945
		4, -- 945
		0.98, -- 945
		0.1 -- 945
	) -- 945
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "便携目录 saves/ · 支持自动存档与三处独立槽位" -- 946
	texts:put( -- 949
		"xs", -- 949
		subDesc, -- 949
		marginX + 168, -- 949
		topHeadY - 2, -- 949
		toColor(PALETTE.amberCore), -- 949
		0, -- 949
		0.5, -- 949
		"Left", -- 949
		1.2, -- 949
		0.86, -- 949
		0.08 -- 949
	) -- 949
	drawHairline( -- 950
		uiInkDraw, -- 950
		uiArt, -- 950
		"saves_top_line", -- 950
		w * 0.5, -- 950
		topHeadY - 30, -- 950
		w - marginX * 2, -- 950
		PALETTE.silkDim, -- 950
		0.6, -- 950
		true, -- 950
		2 -- 950
	) -- 950
	local panelW = math.min(880, w - marginX * 2) -- 952
	local panelX = (w - panelW) * 0.5 -- 953
	local cardH = 92 -- 954
	local cardGap = 16 -- 955
	local firstTop = topHeadY - 58 -- 956
	local cardBoxes = {} -- 957
	local i = 0 -- 958
	do -- 958
		i = 0 -- 959
		while i < #slots do -- 959
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 960
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 961
			i = i + 1 -- 959
		end -- 959
	end -- 959
	local function actionsForSlot(slot) -- 964
		local acts = {} -- 965
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 965
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 967
		end -- 967
		if slot.exists then -- 967
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 970
		end -- 970
		if slot.status ~= "missing" then -- 970
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 973
		end -- 973
		return acts -- 975
	end -- 964
	if self.saveConfirmKind == "" then -- 964
		local prevSel = self.saveSelected -- 979
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 980
		if self.saveSelected ~= prevSel then -- 980
			self.saveActionSelected = 0 -- 982
			self:emitSound("hover") -- 983
		end -- 983
	end -- 983
	local function slotTitleOf(id) -- 987
		if id == "auto" then -- 987
			return "自动存档" -- 988
		end -- 988
		if id == 1 then -- 988
			return "档案一" -- 989
		end -- 989
		if id == 2 then -- 989
			return "档案二" -- 990
		end -- 990
		return "档案三" -- 991
	end -- 987
	local activeActionBoxes = {} -- 994
	local activeActions = {} -- 995
	do -- 995
		i = 0 -- 997
		while i < #slots do -- 997
			local slot = slots[i + 1] -- 998
			local box = cardBoxes[i + 1] -- 999
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1000
			local acts = actionsForSlot(slot) -- 1001
			if self.saveSelected == i then -- 1001
				activeActions = acts -- 1003
				if self.saveActionSelected >= #acts then -- 1003
					self.saveActionSelected = 0 -- 1005
				end -- 1005
			end -- 1005
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1009
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1010
			uiInkDraw:drawRect( -- 1011
				box, -- 1011
				cardBg, -- 1011
				active and 1.3 or 0.8, -- 1011
				toColor(cardBorder, active and 225 or 120) -- 1011
			) -- 1011
			if active then -- 1011
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1013
				drawSilkRibbon( -- 1014
					uiDraw, -- 1014
					uiArt, -- 1014
					"save_rib_" .. tostring(i), -- 1014
					panelX + panelW * 0.5, -- 1014
					box.y + box.height * 0.5, -- 1014
					panelW + 10, -- 1014
					box.height - 6, -- 1014
					PALETTE.rougeSoft, -- 1014
					0.24 * breathe, -- 1014
					0 -- 1014
				) -- 1014
				drawBlossomDot( -- 1015
					uiInkDraw, -- 1015
					uiArt, -- 1015
					"save_dot_" .. tostring(i), -- 1015
					box.x + 22, -- 1015
					box.y + box.height - 28, -- 1015
					13, -- 1015
					PALETTE.rouge, -- 1015
					0.96, -- 1015
					4 -- 1015
				) -- 1015
				fillRadialGlow( -- 1016
					uiGlow, -- 1016
					box.x + 22, -- 1016
					box.y + box.height - 28, -- 1016
					18, -- 1016
					14, -- 1016
					toColor(PALETTE.rouge, 24 * breathe), -- 1016
					Color(182, 58, 56, 0), -- 1016
					10 -- 1016
				) -- 1016
			else -- 1016
				drawBlossomDot( -- 1018
					uiInkDraw, -- 1018
					uiArt, -- 1018
					"save_dot_" .. tostring(i), -- 1018
					box.x + 22, -- 1018
					box.y + box.height - 28, -- 1018
					7, -- 1018
					PALETTE.silkDim, -- 1018
					0.48, -- 1018
					3 -- 1018
				) -- 1018
			end -- 1018
			local titleX = box.x + 44 -- 1021
			local titleY = box.y + box.height - 28 -- 1022
			texts:put( -- 1023
				"md", -- 1023
				slotTitleOf(slot.id), -- 1023
				titleX, -- 1023
				titleY, -- 1023
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1023
				0, -- 1023
				0.5, -- 1023
				"Left", -- 1023
				2.2, -- 1023
				active and 1 or 0.88, -- 1023
				0.08 -- 1023
			) -- 1023
			if slot.exists then -- 1023
				local rt = themeOf(slot.roomKey) -- 1026
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1027
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1028
				texts:put( -- 1029
					"sm", -- 1029
					chapTag, -- 1029
					titleX + 118, -- 1029
					titleY, -- 1029
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1029
					0, -- 1029
					0.5, -- 1029
					"Left", -- 1029
					1.4, -- 1029
					0.94, -- 1029
					0.08 -- 1029
				) -- 1029
				local parts = {} -- 1031
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1032
				local dur = formatPlayDuration(slot.playSeconds) -- 1033
				if dur ~= "" then -- 1033
					parts[#parts + 1] = "时长 " .. dur -- 1035
				end -- 1035
				local savedStr = formatSavedAt(slot.savedAt) -- 1037
				if savedStr ~= "" then -- 1037
					parts[#parts + 1] = "保存于 " .. savedStr -- 1039
				end -- 1039
				if slot.recovered then -- 1039
					parts[#parts + 1] = "备份恢复" -- 1042
				end -- 1042
				texts:put( -- 1044
					"xs", -- 1044
					table.concat(parts, "   ·   "), -- 1044
					titleX, -- 1044
					box.y + 26, -- 1044
					toColor(PALETTE.textDim), -- 1044
					0, -- 1044
					0.5, -- 1044
					"Left", -- 1044
					0.8, -- 1044
					0.88, -- 1044
					0.08 -- 1044
				) -- 1044
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1044
				texts:put( -- 1046
					"sm", -- 1046
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1046
					titleX + 118, -- 1046
					titleY, -- 1046
					toColor(PALETTE.rouge), -- 1046
					0, -- 1046
					0.5, -- 1046
					"Left", -- 1046
					1.4, -- 1046
					0.94, -- 1046
					0.08 -- 1046
				) -- 1046
				texts:put( -- 1047
					"xs", -- 1047
					slot.status == "unsupported" and "可用较新版本读取，或删除此档" or "可删除此档后重新保存", -- 1047
					titleX, -- 1047
					box.y + 26, -- 1047
					toColor(PALETTE.textDim), -- 1047
					0, -- 1047
					0.5, -- 1047
					"Left", -- 1047
					0.8, -- 1047
					0.82, -- 1047
					0.08 -- 1047
				) -- 1047
			else -- 1047
				texts:put( -- 1049
					"sm", -- 1049
					"空档", -- 1049
					titleX + 118, -- 1049
					titleY, -- 1049
					toColor(PALETTE.textDim), -- 1049
					0, -- 1049
					0.5, -- 1049
					"Left", -- 1049
					1.4, -- 1049
					0.72, -- 1049
					0.08 -- 1049
				) -- 1049
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and "按回车或点击右侧「存入此档」保存当前进度" or "游玩中可在暂歇菜单手动保存") -- 1050
				texts:put( -- 1053
					"xs", -- 1053
					emptyTip, -- 1053
					titleX, -- 1053
					box.y + 26, -- 1053
					toColor(PALETTE.textDim), -- 1053
					0, -- 1053
					0.5, -- 1053
					"Left", -- 1053
					0.8, -- 1053
					0.7, -- 1053
					0.08 -- 1053
				) -- 1053
			end -- 1053
			local btnW = 88 -- 1057
			local btnH = 30 -- 1058
			local btnGap = 8 -- 1059
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1060
			local actStartX = box.x + box.width - 18 - totalActW -- 1061
			local actY = box.y + (box.height - btnH) * 0.5 -- 1062
			local rowBtnBoxes = {} -- 1063
			local ai = 0 -- 1064
			do -- 1064
				ai = 0 -- 1065
				while ai < #acts do -- 1065
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1066
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1067
					local btnFocused = active and self.saveActionSelected == ai -- 1068
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1069
					local highlight = btnFocused or btnHover -- 1070
					local isDel = acts[ai + 1].id == "delete" -- 1071
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1072
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1075
					uiInkDraw:drawRect( -- 1078
						bx, -- 1078
						bg, -- 1078
						1, -- 1078
						toColor(bd, highlight and 235 or 135) -- 1078
					) -- 1078
					texts:put( -- 1079
						"xs", -- 1080
						acts[ai + 1].zh, -- 1081
						bx.x + bx.width * 0.5, -- 1082
						bx.y + bx.height * 0.5, -- 1083
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1084
						0.5, -- 1085
						0.5, -- 1086
						"Center", -- 1087
						0.8, -- 1088
						highlight and 1 or 0.86, -- 1089
						0.08 -- 1090
					) -- 1090
					ai = ai + 1 -- 1065
				end -- 1065
			end -- 1065
			if self.saveSelected == i then -- 1065
				activeActionBoxes = rowBtnBoxes -- 1094
			end -- 1094
			i = i + 1 -- 997
		end -- 997
	end -- 997
	local backX = marginX -- 1098
	local backY = 38 + frame.safe.bottom * 0.45 -- 1099
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1100
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1101
	drawSilkKeycap( -- 1102
		uiInkDraw, -- 1102
		texts, -- 1102
		backX, -- 1102
		backY + 4, -- 1102
		52, -- 1102
		24, -- 1102
		"ESC", -- 1102
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1102
		0.92, -- 1102
		backHover -- 1102
	) -- 1102
	texts:put( -- 1103
		"sm", -- 1103
		fromPause and "返回暂停" or "返回标题", -- 1103
		backX + 64, -- 1103
		backY + 16, -- 1103
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1103
		0, -- 1103
		0.5, -- 1103
		"Left", -- 1103
		1.8, -- 1103
		0.9, -- 1103
		0.08 -- 1103
	) -- 1103
	texts:put( -- 1104
		"xs", -- 1104
		"上下选槽位   ·   左右选动作   ·   回车或点击确认", -- 1104
		w - marginX, -- 1104
		backY + 16, -- 1104
		toColor(PALETTE.textDim), -- 1104
		1, -- 1104
		0.5, -- 1104
		"Right", -- 1104
		1.2, -- 1104
		0.78, -- 1104
		0.08 -- 1104
	) -- 1104
	if self.saveConfirmKind ~= "" then -- 1104
		local isDel = self.saveConfirmKind == "delete" -- 1107
		local dlgRes = self:drawConfirmDialog( -- 1108
			frame, -- 1109
			uiDraw, -- 1110
			uiInkDraw, -- 1111
			uiArt, -- 1112
			texts, -- 1113
			w, -- 1114
			h, -- 1115
			isDel and "删除存档" or "覆盖存档", -- 1116
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1117
			isDel and "确认删除" or "确认覆盖", -- 1120
			"取消", -- 1121
			self.saveConfirmSel, -- 1122
			function(sel) -- 1123
				self.saveConfirmSel = sel -- 1124
			end -- 1123
		) -- 1123
		if dlgRes == "confirm" then -- 1123
			local kind = self.saveConfirmKind -- 1128
			local slotId = self.saveConfirmSlot -- 1129
			self.saveConfirmKind = "" -- 1130
			self:resetInput() -- 1131
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1132
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1133
		end -- 1133
		if dlgRes == "cancel" then -- 1133
			self.saveConfirmKind = "" -- 1136
			self:emitSound("back") -- 1137
			self:resetInput() -- 1138
		end -- 1138
		return {type = "none"} -- 1140
	end -- 1140
	if frame.click and backHover then -- 1140
		self:emitSound("back") -- 1144
		return backAction -- 1145
	end -- 1145
	if #activeActions > 0 then -- 1145
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1149
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1149
			self.saveActionSelected = hitAct -- 1151
			self:emitSound("hover") -- 1152
		end -- 1152
		if frame.keys.left then -- 1152
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1155
			self:emitSound("hover") -- 1156
		elseif frame.keys.right then -- 1156
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1158
			self:emitSound("hover") -- 1159
		end -- 1159
		local triggerIdx = -1 -- 1162
		if frame.click and hitAct >= 0 then -- 1162
			self.saveActionSelected = hitAct -- 1164
			triggerIdx = hitAct -- 1165
		elseif frame.keys.confirm then -- 1165
			triggerIdx = self.saveActionSelected -- 1167
		end -- 1167
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1167
			local chosen = activeActions[triggerIdx + 1] -- 1171
			local slot = slots[self.saveSelected + 1] -- 1172
			if chosen.id == "load" then -- 1172
				self:emitSound("start") -- 1174
				self:resetInput() -- 1175
				return {type = "loadSlot", slot = slot.id} -- 1176
			end -- 1176
			if chosen.id == "save" then -- 1176
				if slot.status ~= "missing" then -- 1176
					self.saveConfirmKind = "overwrite" -- 1180
					self.saveConfirmSlot = slot.id -- 1181
					self.saveConfirmSel = 1 -- 1182
					self:emitSound("confirm") -- 1183
					self:resetInput() -- 1184
					return {type = "none"} -- 1185
				end -- 1185
				self:emitSound("confirm") -- 1187
				self:resetInput() -- 1188
				return {type = "saveSlot", slot = slot.id} -- 1189
			end -- 1189
			if chosen.id == "delete" then -- 1189
				self.saveConfirmKind = "delete" -- 1192
				self.saveConfirmSlot = slot.id -- 1193
				self.saveConfirmSel = 1 -- 1194
				self:emitSound("confirm") -- 1195
				self:resetInput() -- 1196
				return {type = "none"} -- 1197
			end -- 1197
		end -- 1197
	end -- 1197
	return {type = "none"} -- 1202
end -- 915
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1205
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1215
	if frame.back or frame.rightClick then -- 1215
		self:emitSound("back") -- 1217
		return back -- 1218
	end -- 1218
	local extraH = math.max(0, h - 720) -- 1221
	local marginX = math.max( -- 1222
		96, -- 1222
		56 + math.max(frame.safe.left, frame.safe.right) -- 1222
	) -- 1222
	local splitTrack = #CHAPTERS > 8 -- 1223
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1224
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1225
	local rowGap = 68 -- 1226
	local trackX0 = marginX + 34 -- 1227
	local trackX1 = w - marginX - 34 -- 1228
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1229
	local stationBoxes = {} -- 1231
	local s = 0 -- 1232
	do -- 1232
		s = 0 -- 1233
		while s < #CHAPTERS do -- 1233
			local sx = trackX0 + s % perRow * stepX -- 1234
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1235
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1236
			s = s + 1 -- 1233
		end -- 1233
	end -- 1233
	local prevSelected = self.chapterSelected -- 1239
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1240
	local keys = frame.keys -- 1241
	if frame.click and hitStation >= 0 then -- 1241
		self.chapterSelected = hitStation -- 1243
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1243
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1245
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1246
	elseif keys.down and self.chapterSelected < perRow then -- 1246
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1248
	elseif keys.up and self.chapterSelected >= perRow then -- 1248
		self.chapterSelected = self.chapterSelected - perRow -- 1250
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1250
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1252
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1253
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1253
		self.chapterSelected = hitStation -- 1255
	end -- 1255
	if self.chapterSelected ~= prevSelected then -- 1255
		self:emitSound("hover") -- 1258
	end -- 1258
	uiDraw:drawRect( -- 1261
		Rect(0, 0, w, h), -- 1261
		Color(10, 12, 19, 198) -- 1261
	) -- 1261
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1263
	texts:put( -- 1264
		"banner", -- 1264
		"选择章节", -- 1264
		marginX, -- 1264
		topHeadY, -- 1264
		toColor(PALETTE.textBright), -- 1264
		0, -- 1264
		0.5, -- 1264
		"Left", -- 1264
		4.5, -- 1264
		0.96, -- 1264
		0.1 -- 1264
	) -- 1264
	drawHairline( -- 1265
		uiInkDraw, -- 1265
		uiArt, -- 1265
		"chap_top_line", -- 1265
		w * 0.5, -- 1265
		topHeadY - 34, -- 1265
		w - marginX * 2, -- 1265
		PALETTE.silkDim, -- 1265
		0.6, -- 1265
		true, -- 1265
		2 -- 1265
	) -- 1265
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1267
	local activeRoom = activeEntry.room -- 1268
	local theme = themeOf(activeRoom.key) -- 1269
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1270
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1271
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1272
	local winX = marginX -- 1273
	local winY = 266 + extraH * 0.44 -- 1274
	local winW = math.min( -- 1275
		520, -- 1275
		math.max(360, (w - marginX * 2) * 0.46) -- 1275
	) -- 1275
	local winH = 296 -- 1276
	local winBox = Rect(winX, winY, winW, winH) -- 1277
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1278
	uiArt:tryPlace( -- 1280
		"ink_frame_mask", -- 1280
		"chap_win_shadow", -- 1280
		winX + winW * 0.5, -- 1280
		winY + winH * 0.5, -- 1280
		winW + 40, -- 1280
		winH + 34, -- 1280
		{ -- 1280
			color = toColor(PALETTE.inkVoid), -- 1281
			opacity = 0.88, -- 1281
			layer = -2 -- 1281
		} -- 1281
	) -- 1281
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1283
	uiArt:tryPlace( -- 1284
		bgSlot, -- 1284
		"chap_win_art", -- 1284
		winX + winW * 0.5, -- 1284
		winY + 4, -- 1284
		winW - 8, -- 1284
		winH - 8, -- 1284
		{opacity = 0.92, layer = -1} -- 1284
	) -- 1284
	fillVGradRect( -- 1287
		uiInkDraw, -- 1287
		winX, -- 1287
		winY, -- 1287
		winW, -- 1287
		56, -- 1287
		Color(10, 12, 19, 200), -- 1287
		Color(10, 12, 19, 0) -- 1287
	) -- 1287
	fillVGradRect( -- 1288
		uiInkDraw, -- 1288
		winX, -- 1288
		winY + winH - 36, -- 1288
		winW, -- 1288
		36, -- 1288
		Color(10, 12, 19, 0), -- 1288
		Color(10, 12, 19, 130) -- 1288
	) -- 1288
	fillHGradRect( -- 1289
		uiInkDraw, -- 1289
		winX, -- 1289
		winY, -- 1289
		34, -- 1289
		winH, -- 1289
		Color(10, 12, 19, 135), -- 1289
		Color(10, 12, 19, 0) -- 1289
	) -- 1289
	fillHGradRect( -- 1290
		uiInkDraw, -- 1290
		winX + winW - 34, -- 1290
		winY, -- 1290
		34, -- 1290
		winH, -- 1290
		Color(10, 12, 19, 0), -- 1290
		Color(10, 12, 19, 135) -- 1290
	) -- 1290
	drawFiligreeCorners( -- 1291
		uiInkDraw, -- 1291
		uiArt, -- 1291
		"chap_win_frame", -- 1291
		winX, -- 1291
		winY, -- 1291
		winW, -- 1291
		winH, -- 1291
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1291
		winHover and 0.92 or 0.72, -- 1291
		34, -- 1291
		true, -- 1291
		3 -- 1291
	) -- 1291
	texts:put( -- 1293
		"xs", -- 1293
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1293
		winX + 20, -- 1293
		winY + 22, -- 1293
		toColor(PALETTE.textMid), -- 1293
		0, -- 1293
		0.5, -- 1293
		"Left", -- 1293
		1.8, -- 1293
		0.9, -- 1293
		0.08 -- 1293
	) -- 1293
	local infoX = winX + winW + 40 -- 1295
	local infoW = math.max(240, w - marginX - infoX) -- 1296
	local infoCenterY = winY + winH * 0.5 -- 1297
	drawMistCurve( -- 1298
		uiArt, -- 1298
		"chap_info_mist", -- 1298
		infoX + infoW * 0.5, -- 1298
		infoCenterY + 36, -- 1298
		math.min(420, infoW + 24), -- 1298
		88, -- 1298
		theme.accent, -- 1298
		0.22, -- 1298
		-1 -- 1298
	) -- 1298
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1300
	texts:put( -- 1301
		"xs", -- 1301
		theme.volumeTagZh, -- 1301
		infoX, -- 1301
		winY + winH - 44, -- 1301
		toColor(volCol), -- 1301
		0, -- 1301
		0.5, -- 1301
		"Left", -- 1301
		2.8, -- 1301
		0.92, -- 1301
		0.08 -- 1301
	) -- 1301
	local sep = " · " -- 1303
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1304
	local titleY = winY + winH - 98 -- 1305
	if theme.backdropKey ~= nil then -- 1305
		texts:put( -- 1307
			"lg", -- 1307
			activeTitleZh, -- 1307
			infoX, -- 1307
			titleY, -- 1307
			toColor(PALETTE.textBright) -- 1307
		) -- 1307
	elseif sIdx > 0 then -- 1307
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1309
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1310
		local lw = visualTextWidth(leftPart, 40) -- 1311
		texts:put( -- 1312
			"banner", -- 1312
			leftPart, -- 1312
			infoX, -- 1312
			titleY, -- 1312
			toColor(PALETTE.textBright), -- 1312
			0, -- 1312
			0.5, -- 1312
			"Left", -- 1312
			2, -- 1312
			1, -- 1312
			0.1 -- 1312
		) -- 1312
		drawBlossomDot( -- 1313
			uiInkDraw, -- 1313
			uiArt, -- 1313
			"chap_title_dot", -- 1313
			infoX + lw + 16, -- 1313
			titleY - 2, -- 1313
			11, -- 1313
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1313
			0.9, -- 1313
			4 -- 1313
		) -- 1313
		texts:put( -- 1314
			"banner", -- 1314
			rightPart, -- 1314
			infoX + lw + 32, -- 1314
			titleY, -- 1314
			toColor(PALETTE.textBright), -- 1314
			0, -- 1314
			0.5, -- 1314
			"Left", -- 1314
			2, -- 1314
			1, -- 1314
			0.1 -- 1314
		) -- 1314
	else -- 1314
		texts:put( -- 1316
			"banner", -- 1316
			activeTitleZh, -- 1316
			infoX, -- 1316
			titleY, -- 1316
			toColor(PALETTE.textBright), -- 1316
			0, -- 1316
			0.5, -- 1316
			"Left", -- 1316
			2.4, -- 1316
			1, -- 1316
			0.1 -- 1316
		) -- 1316
	end -- 1316
	drawHairline( -- 1319
		uiInkDraw, -- 1319
		uiArt, -- 1319
		"chap_info_line", -- 1319
		infoX + math.min(185, infoW * 0.5), -- 1319
		titleY - 36, -- 1319
		math.min(370, infoW), -- 1319
		PALETTE.silkDim, -- 1319
		0.58, -- 1319
		false, -- 1319
		2 -- 1319
	) -- 1319
	texts:put( -- 1320
		"sm", -- 1320
		activeWhisper, -- 1320
		infoX, -- 1320
		titleY - 72, -- 1320
		toColor(PALETTE.textMid), -- 1320
		0, -- 1320
		0.5, -- 1320
		"Left", -- 1320
		0.8, -- 1320
		0.94, -- 1320
		0.08 -- 1320
	) -- 1320
	local goX = infoX -- 1322
	local goY = winY + 26 -- 1323
	local goW = 220 -- 1324
	local goH = 42 -- 1325
	local goBox = Rect(goX, goY, goW, goH) -- 1326
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1327
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1328
	drawSilkRibbon( -- 1329
		uiDraw, -- 1329
		uiArt, -- 1329
		"chap_go_rib", -- 1329
		goX + 106, -- 1329
		goY + 21, -- 1329
		250, -- 1329
		40, -- 1329
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1329
		(goHover and 0.68 or 0.46) * breathe, -- 1329
		0 -- 1329
	) -- 1329
	drawHairline( -- 1330
		uiInkDraw, -- 1330
		uiArt, -- 1330
		"chap_go_line", -- 1330
		goX + 94, -- 1330
		goY + 3, -- 1330
		196, -- 1330
		PALETTE.silkLine, -- 1330
		goHover and 0.68 or 0.4, -- 1330
		false, -- 1330
		2 -- 1330
	) -- 1330
	drawBlossomDot( -- 1331
		uiInkDraw, -- 1331
		uiArt, -- 1331
		"chap_go_dot", -- 1331
		goX + 14, -- 1331
		goY + 21, -- 1331
		14, -- 1331
		PALETTE.rouge, -- 1331
		0.96, -- 1331
		4 -- 1331
	) -- 1331
	texts:put( -- 1332
		"md", -- 1332
		"入此卷章", -- 1332
		goX + 34, -- 1332
		goY + 21, -- 1332
		toColor(PALETTE.textBright), -- 1332
		0, -- 1332
		0.5, -- 1332
		"Left", -- 1332
		3.8, -- 1332
		1, -- 1332
		0.1 -- 1332
	) -- 1332
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1333
	texts:put( -- 1334
		"xs", -- 1334
		chapConfirmTag, -- 1334
		goX + 156, -- 1334
		goY + 21, -- 1334
		toColor(PALETTE.textDim), -- 1334
		0, -- 1334
		0.5, -- 1334
		"Left", -- 1334
		1, -- 1334
		0.82, -- 1334
		0.08 -- 1334
	) -- 1334
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1336
	local veilH = splitTrack and 156 or 126 -- 1337
	drawSilkVeil( -- 1338
		uiDraw, -- 1338
		uiArt, -- 1338
		"chap_track_veil", -- 1338
		w * 0.5, -- 1338
		veilCenterY, -- 1338
		w - marginX * 1.1, -- 1338
		veilH, -- 1338
		PALETTE.inkWash, -- 1338
		0.72, -- 1338
		-2 -- 1338
	) -- 1338
	drawMistCurve( -- 1339
		uiArt, -- 1339
		"chap_track_mist", -- 1339
		w * 0.5, -- 1339
		trackY, -- 1339
		trackX1 - trackX0 + 160, -- 1339
		74, -- 1339
		PALETTE.inkMist, -- 1339
		0.62, -- 1339
		-1 -- 1339
	) -- 1339
	uiInkDraw:drawSegment( -- 1340
		Vec2(trackX0, trackY), -- 1340
		Vec2(trackX1, trackY), -- 1340
		0.9, -- 1340
		toColor(PALETTE.silkDim, 145) -- 1340
	) -- 1340
	if splitTrack then -- 1340
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1343
		uiInkDraw:drawSegment( -- 1344
			Vec2(trackX0, trackY - rowGap), -- 1344
			Vec2(lastX, trackY - rowGap), -- 1344
			0.9, -- 1344
			toColor(PALETTE.silkDim, 145) -- 1344
		) -- 1344
	else -- 1344
		local midDivX = trackX0 + stepX * 3.5 -- 1346
		uiInkDraw:drawSegment( -- 1347
			Vec2(midDivX, trackY - 12), -- 1347
			Vec2(midDivX, trackY + 12), -- 1347
			0.8, -- 1347
			toColor(PALETTE.silkDim, 120) -- 1347
		) -- 1347
		texts:put( -- 1348
			"xs", -- 1348
			"上卷 · 孤城护童", -- 1348
			trackX0 + stepX * 1.5, -- 1348
			trackY + 52, -- 1348
			toColor(PALETTE.cyan), -- 1348
			0.5, -- 1348
			0.5, -- 1348
			"Center", -- 1348
			2.2, -- 1348
			0.88, -- 1348
			0.08 -- 1348
		) -- 1348
		texts:put( -- 1349
			"xs", -- 1349
			"下卷 · 独赴北塔", -- 1349
			trackX0 + stepX * 5.5, -- 1349
			trackY + 52, -- 1349
			toColor(PALETTE.amber), -- 1349
			0.5, -- 1349
			0.5, -- 1349
			"Center", -- 1349
			2.2, -- 1349
			0.88, -- 1349
			0.08 -- 1349
		) -- 1349
	end -- 1349
	local i = 0 -- 1352
	do -- 1352
		i = 0 -- 1353
		while i < #CHAPTERS do -- 1353
			local box = stationBoxes[i + 1] -- 1354
			local sx = box.x + box.width * 0.5 -- 1355
			local sy = box.y + box.height * 0.5 -- 1356
			local entry = CHAPTERS[i + 1] -- 1357
			local rt = themeOf(entry.room.key) -- 1358
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1359
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1360
			local active = self.chapterSelected == i -- 1361
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1362
			if active then -- 1362
				fillRadialGlow( -- 1365
					uiGlow, -- 1365
					sx, -- 1365
					sy, -- 1365
					26, -- 1365
					26, -- 1365
					toColor(PALETTE.rouge, 36 * breathe), -- 1365
					Color(182, 58, 56, 0), -- 1365
					12 -- 1365
				) -- 1365
				uiArt:tryPlace( -- 1366
					"ink_enso_fine", -- 1366
					"chap_st_ring_" .. tostring(i), -- 1366
					sx, -- 1366
					sy, -- 1366
					32, -- 1366
					32, -- 1366
					{ -- 1366
						color = toColor(PALETTE.silkLine), -- 1367
						opacity = 0.78, -- 1367
						angle = self.time * 18, -- 1367
						layer = 3 -- 1367
					} -- 1367
				) -- 1367
				drawBlossomDot( -- 1369
					uiInkDraw, -- 1369
					uiArt, -- 1369
					"chap_st_dot_" .. tostring(i), -- 1369
					sx, -- 1369
					sy, -- 1369
					17, -- 1369
					PALETTE.rouge, -- 1369
					0.98, -- 1369
					4 -- 1369
				) -- 1369
			else -- 1369
				uiArt:tryPlace( -- 1371
					"ink_enso_fine", -- 1371
					"chap_st_ring_" .. tostring(i), -- 1371
					sx, -- 1371
					sy, -- 1371
					16, -- 1371
					16, -- 1371
					{ -- 1371
						color = toColor(nodeCol), -- 1372
						opacity = 0.62, -- 1372
						layer = 3 -- 1372
					} -- 1372
				) -- 1372
				drawBlossomDot( -- 1374
					uiInkDraw, -- 1374
					uiArt, -- 1374
					"chap_st_dot_" .. tostring(i), -- 1374
					sx, -- 1374
					sy, -- 1374
					7, -- 1374
					PALETTE.silkLine, -- 1374
					0.72, -- 1374
					4 -- 1374
				) -- 1374
			end -- 1374
			if not splitTrack then -- 1374
				texts:put( -- 1378
					"xs", -- 1378
					rt.numeralZh, -- 1378
					sx, -- 1378
					sy + 25, -- 1378
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1378
					0.5, -- 1378
					0.5, -- 1378
					"Center", -- 1378
					0, -- 1378
					active and 1 or 0.88, -- 1378
					0.08 -- 1378
				) -- 1378
			end -- 1378
			texts:put( -- 1380
				"xs", -- 1380
				entryShortName, -- 1380
				sx, -- 1380
				sy - 26, -- 1380
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1380
				0.5, -- 1380
				0.5, -- 1380
				"Center", -- 1380
				1, -- 1380
				active and 1 or 0.84, -- 1380
				0.08 -- 1380
			) -- 1380
			i = i + 1 -- 1353
		end -- 1353
	end -- 1353
	local backX = marginX -- 1383
	local backY = 40 + frame.safe.bottom * 0.45 -- 1384
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1385
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1386
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1387
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1388
	drawSilkKeycap( -- 1389
		uiInkDraw, -- 1389
		texts, -- 1389
		backX, -- 1389
		backY + 5, -- 1389
		48, -- 1389
		24, -- 1389
		chapBackTag, -- 1389
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1389
		0.92, -- 1389
		backHover -- 1389
	) -- 1389
	texts:put( -- 1390
		"sm", -- 1390
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1390
		backX + 60, -- 1390
		backY + 17, -- 1390
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1390
		0, -- 1390
		0.5, -- 1390
		"Left", -- 1390
		1.8, -- 1390
		0.9, -- 1390
		0.08 -- 1390
	) -- 1390
	texts:put( -- 1391
		"xs", -- 1391
		chapFooter, -- 1391
		w - marginX, -- 1391
		backY + 17, -- 1391
		toColor(PALETTE.textDim), -- 1391
		1, -- 1391
		0.5, -- 1391
		"Right", -- 1391
		1.2, -- 1391
		0.75, -- 1391
		0.08 -- 1391
	) -- 1391
	if frame.click and backHover then -- 1391
		self:emitSound("back") -- 1394
		return back -- 1395
	end -- 1395
	local ____temp_2 -- 1398
	if frame.mode == "touch" then -- 1398
		____temp_2 = hitStation >= 0 and hitStation == prevSelected -- 1399
	else -- 1399
		____temp_2 = hitStation >= 0 -- 1400
	end -- 1400
	local stationConfirmed = ____temp_2 -- 1398
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1398
		self:emitSound("start") -- 1402
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1403
	end -- 1403
	return {type = "none"} -- 1409
end -- 1205
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1413
	if backLabel == nil then -- 1413
		backLabel = "返回标题" -- 1422
	end -- 1422
	local target = getActiveTarget() -- 1424
	local tabs = target.controlsGuideTabs -- 1425
	local hasMultipleTabs = #tabs > 1 -- 1426
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1426
		tabs, -- 1427
		function(____, t) return t.mode == self.controlsTab end -- 1427
	) < 0 then -- 1427
		self.controlsTab = __TS__ArrayFindIndex( -- 1428
			tabs, -- 1428
			function(____, t) return t.mode == frame.mode end -- 1428
		) >= 0 and frame.mode or tabs[1].mode -- 1428
	end -- 1428
	local marginX = math.max( -- 1430
		96, -- 1430
		56 + math.max(frame.safe.left, frame.safe.right) -- 1430
	) -- 1430
	local tabW = 92 -- 1431
	local tabH = 28 -- 1432
	local tabGap = 10 -- 1433
	local tabBoxes = {} -- 1434
	local hitTab = -1 -- 1435
	if hasMultipleTabs then -- 1435
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1437
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1438
		local k = 0 -- 1439
		do -- 1439
			k = 0 -- 1440
			while k < #tabs do -- 1440
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1441
				k = k + 1 -- 1440
			end -- 1440
		end -- 1440
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1443
		if frame.click and hitTab >= 0 then -- 1443
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1443
				self:emitSound("toggle") -- 1446
			end -- 1446
			self.controlsTab = tabs[hitTab + 1].mode -- 1448
			self.controlsTabManual = true -- 1449
		elseif frame.keys.left or frame.prevTab then -- 1449
			local cur = __TS__ArrayFindIndex( -- 1451
				tabs, -- 1451
				function(____, t) return t.mode == self.controlsTab end -- 1451
			) -- 1451
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1452
			self.controlsTabManual = true -- 1453
			self:emitSound("toggle") -- 1454
		elseif frame.keys.right or frame.nextTab then -- 1454
			local cur = __TS__ArrayFindIndex( -- 1456
				tabs, -- 1456
				function(____, t) return t.mode == self.controlsTab end -- 1456
			) -- 1456
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1457
			self.controlsTabManual = true -- 1458
			self:emitSound("toggle") -- 1459
		end -- 1459
	end -- 1459
	local backX = marginX -- 1463
	local backY = 40 + frame.safe.bottom * 0.45 -- 1464
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1465
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1466
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1466
		self:emitSound("back") -- 1468
		return {type = "backTitle"} -- 1469
	end -- 1469
	uiDraw:drawRect( -- 1471
		Rect(0, 0, w, h), -- 1471
		Color(10, 12, 19, 204) -- 1471
	) -- 1471
	local guide = target:controlsGuideRows(self.controlsTab) -- 1473
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1474
	texts:put( -- 1475
		"banner", -- 1475
		"执器要诀", -- 1475
		marginX, -- 1475
		topHeadY, -- 1475
		toColor(PALETTE.textBright), -- 1475
		0, -- 1475
		0.5, -- 1475
		"Left", -- 1475
		4.5, -- 1475
		0.96, -- 1475
		0.1 -- 1475
	) -- 1475
	texts:put( -- 1476
		"xs", -- 1476
		guide.subtitle, -- 1476
		marginX + 196, -- 1476
		topHeadY - 4, -- 1476
		toColor(PALETTE.textDim), -- 1476
		0, -- 1476
		0.5, -- 1476
		"Left", -- 1476
		1.8, -- 1476
		0.85, -- 1476
		0.08 -- 1476
	) -- 1476
	drawHairline( -- 1477
		uiInkDraw, -- 1477
		uiArt, -- 1477
		"ctrl_top_line", -- 1477
		w * 0.5, -- 1477
		topHeadY - 34, -- 1477
		w - marginX * 2, -- 1477
		PALETTE.silkDim, -- 1477
		0.6, -- 1477
		true, -- 1477
		2 -- 1477
	) -- 1477
	if hasMultipleTabs then -- 1477
		local ti = 0 -- 1480
		do -- 1480
			ti = 0 -- 1481
			while ti < #tabBoxes do -- 1481
				local tb = tabBoxes[ti + 1] -- 1482
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1483
				local hoverTab = hitTab == ti -- 1484
				uiInkDraw:drawRect( -- 1485
					tb, -- 1486
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1487
					0.9, -- 1488
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1489
				) -- 1489
				texts:put( -- 1491
					"xs", -- 1492
					tabs[ti + 1].label, -- 1493
					tb.x + tb.width * 0.5, -- 1494
					tb.y + tb.height * 0.5, -- 1495
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1496
					0.5, -- 1497
					0.5, -- 1498
					"Center", -- 1499
					0.8, -- 1500
					activeTab and 0.98 or 0.82, -- 1501
					0.08 -- 1502
				) -- 1502
				ti = ti + 1 -- 1481
			end -- 1481
		end -- 1481
	end -- 1481
	local extraH = math.max(0, h - 720) -- 1507
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1508
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1509
	drawFiligreeCorners( -- 1510
		uiInkDraw, -- 1510
		uiArt, -- 1510
		"ctrl_outer", -- 1510
		marginX, -- 1510
		areaY, -- 1510
		w - marginX * 2, -- 1510
		areaH, -- 1510
		PALETTE.silkDim, -- 1510
		0.52, -- 1510
		34, -- 1510
		false, -- 1510
		2 -- 1510
	) -- 1510
	local midX = w * 0.5 -- 1512
	uiArt:tryPlace( -- 1513
		"ink_vstream", -- 1513
		"ctrl_mid_stream", -- 1513
		midX, -- 1513
		areaY + areaH * 0.5, -- 1513
		32, -- 1513
		areaH - 18, -- 1513
		{ -- 1513
			color = toColor(PALETTE.silkDim), -- 1514
			opacity = 0.52, -- 1514
			layer = 1 -- 1514
		} -- 1514
	) -- 1514
	drawBlossomDot( -- 1516
		uiInkDraw, -- 1516
		uiArt, -- 1516
		"ctrl_mid_dot", -- 1516
		midX, -- 1516
		areaY + areaH * 0.5, -- 1516
		11, -- 1516
		PALETTE.silkLine, -- 1516
		0.62, -- 1516
		3 -- 1516
	) -- 1516
	local leftColX = marginX + 34 -- 1518
	local colW = midX - leftColX - 42 -- 1519
	local headY = areaY + areaH - 34 -- 1520
	local rowStep = 52 + extraH * 0.08 -- 1521
	drawBlossomDot( -- 1523
		uiInkDraw, -- 1523
		uiArt, -- 1523
		"ctrl_l_dot", -- 1523
		leftColX + 8, -- 1523
		headY, -- 1523
		12, -- 1523
		PALETTE.cyan, -- 1523
		0.88, -- 1523
		3 -- 1523
	) -- 1523
	texts:put( -- 1524
		"md", -- 1524
		"周戍 · 护送与交锋", -- 1524
		leftColX + 26, -- 1524
		headY, -- 1524
		toColor(PALETTE.cyanCore), -- 1524
		0, -- 1524
		0.5, -- 1524
		"Left", -- 1524
		2.4, -- 1524
		0.98, -- 1524
		0.08 -- 1524
	) -- 1524
	drawHairline( -- 1525
		uiInkDraw, -- 1525
		uiArt, -- 1525
		"ctrl_l_line", -- 1525
		leftColX + colW * 0.5, -- 1525
		headY - 24, -- 1525
		colW, -- 1525
		PALETTE.cyanDim, -- 1525
		0.58, -- 1525
		false, -- 1525
		2 -- 1525
	) -- 1525
	local i = 0 -- 1527
	local keycapW = 160 -- 1528
	do -- 1528
		i = 0 -- 1529
		while i < #guide.soldierRows do -- 1529
			local ry = headY - 66 - i * rowStep -- 1530
			drawSilkKeycap( -- 1531
				uiInkDraw, -- 1531
				texts, -- 1531
				leftColX + 2, -- 1531
				ry - 13, -- 1531
				keycapW, -- 1531
				26, -- 1531
				guide.soldierRows[i + 1][1], -- 1531
				PALETTE.cyan, -- 1531
				0.92, -- 1531
				false -- 1531
			) -- 1531
			texts:put( -- 1532
				"sm", -- 1532
				guide.soldierRows[i + 1][2], -- 1532
				leftColX + keycapW + 16, -- 1532
				ry, -- 1532
				toColor(PALETTE.textBright), -- 1532
				0, -- 1532
				0.5, -- 1532
				"Left", -- 1532
				0.8, -- 1532
				0.92, -- 1532
				0.08 -- 1532
			) -- 1532
			i = i + 1 -- 1529
		end -- 1529
	end -- 1529
	local rightColX = midX + 44 -- 1535
	drawBlossomDot( -- 1536
		uiInkDraw, -- 1536
		uiArt, -- 1536
		"ctrl_r_dot", -- 1536
		rightColX + 8, -- 1536
		headY, -- 1536
		12, -- 1536
		PALETTE.amber, -- 1536
		0.88, -- 1536
		3 -- 1536
	) -- 1536
	texts:put( -- 1537
		"md", -- 1537
		"小满 · 潜行与寻路", -- 1537
		rightColX + 26, -- 1537
		headY, -- 1537
		toColor(PALETTE.amberCore), -- 1537
		0, -- 1537
		0.5, -- 1537
		"Left", -- 1537
		2.4, -- 1537
		0.98, -- 1537
		0.08 -- 1537
	) -- 1537
	drawHairline( -- 1538
		uiInkDraw, -- 1538
		uiArt, -- 1538
		"ctrl_r_line", -- 1538
		rightColX + colW * 0.5, -- 1538
		headY - 24, -- 1538
		colW, -- 1538
		PALETTE.amberDim, -- 1538
		0.58, -- 1538
		false, -- 1538
		2 -- 1538
	) -- 1538
	do -- 1538
		i = 0 -- 1540
		while i < #guide.childRows do -- 1540
			local ry = headY - 66 - i * rowStep -- 1541
			drawSilkKeycap( -- 1542
				uiInkDraw, -- 1542
				texts, -- 1542
				rightColX + 2, -- 1542
				ry - 13, -- 1542
				keycapW, -- 1542
				26, -- 1542
				guide.childRows[i + 1][1], -- 1542
				PALETTE.amber, -- 1542
				0.92, -- 1542
				false -- 1542
			) -- 1542
			texts:put( -- 1543
				"sm", -- 1543
				guide.childRows[i + 1][2], -- 1543
				rightColX + keycapW + 16, -- 1543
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
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1546
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1549
	local keyW = frame.mode == "touch" and 76 or 110 -- 1550
	drawSilkKeycap( -- 1551
		uiInkDraw, -- 1551
		texts, -- 1551
		backX, -- 1551
		backY + 5, -- 1551
		keyW, -- 1551
		24, -- 1551
		ctrlBackKey, -- 1551
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1551
		0.92, -- 1551
		backHover -- 1551
	) -- 1551
	texts:put( -- 1552
		"sm", -- 1552
		backLabel, -- 1552
		backX + keyW + 12, -- 1552
		backY + 17, -- 1552
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1552
		0, -- 1552
		0.5, -- 1552
		"Left", -- 1552
		1.8, -- 1552
		0.92, -- 1552
		0.08 -- 1552
	) -- 1552
	texts:put( -- 1553
		"xs", -- 1553
		ctrlRightHint, -- 1553
		w - marginX, -- 1553
		backY + 17, -- 1553
		toColor(PALETTE.textDim), -- 1553
		1, -- 1553
		0.5, -- 1553
		"Right", -- 1553
		1.2, -- 1553
		0.78, -- 1553
		0.08 -- 1553
	) -- 1553
	return {type = "none"} -- 1555
end -- 1413
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1559
	if frame.back then -- 1559
		self:emitSound("back") -- 1571
		return true -- 1572
	end -- 1572
	local target = getActiveTarget() -- 1575
	local rows = target:settingsRows() -- 1576
	local s = input.settings -- 1577
	if self.settingsSelected >= #rows then -- 1577
		self.settingsSelected = 0 -- 1579
	end -- 1579
	uiDraw:drawRect( -- 1582
		Rect(0, 0, w, h), -- 1582
		Color(10, 12, 19, 206) -- 1582
	) -- 1582
	local marginX = math.max( -- 1584
		96, -- 1584
		56 + math.max(frame.safe.left, frame.safe.right) -- 1584
	) -- 1584
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1585
	texts:put( -- 1586
		"banner", -- 1586
		target:settingsHeaderTitle(), -- 1586
		marginX, -- 1586
		topHeadY, -- 1586
		toColor(PALETTE.textBright), -- 1586
		0, -- 1586
		0.5, -- 1586
		"Left", -- 1586
		4, -- 1586
		0.96, -- 1586
		0.1 -- 1586
	) -- 1586
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1587
	texts:put( -- 1588
		"xs", -- 1588
		curSummary, -- 1588
		marginX + 224, -- 1588
		topHeadY - 4, -- 1588
		toColor(PALETTE.amberCore), -- 1588
		0, -- 1588
		0.5, -- 1588
		"Left", -- 1588
		1.4, -- 1588
		0.88, -- 1588
		0.08 -- 1588
	) -- 1588
	drawHairline( -- 1589
		uiInkDraw, -- 1589
		uiArt, -- 1589
		"set_top_line", -- 1589
		w * 0.5, -- 1589
		topHeadY - 30, -- 1589
		w - marginX * 2, -- 1589
		PALETTE.silkDim, -- 1589
		0.6, -- 1589
		true, -- 1589
		2 -- 1589
	) -- 1589
	local panelW = math.min(760, w - marginX * 2) -- 1591
	local panelX = (w - panelW) * 0.5 -- 1592
	local rowH = 34 -- 1593
	local rowStep = #rows <= 6 and 48 or 39 -- 1594
	local firstY = topHeadY - 76 -- 1595
	local boxes = {} -- 1597
	local i = 0 -- 1598
	do -- 1598
		i = 0 -- 1599
		while i < #rows do -- 1599
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1600
			i = i + 1 -- 1599
		end -- 1599
	end -- 1599
	local decMinX = panelX + panelW - 196 -- 1602
	local incMinX = panelX + panelW - 92 -- 1603
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1604
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1605
	local prevSetSel = self.settingsSelected -- 1606
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1607
	if self.settingsSelected ~= prevSetSel then -- 1607
		self:emitSound("hover") -- 1609
	end -- 1609
	local function applyDelta(rowId, delta) -- 1612
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1613
		if res == "back" then -- 1613
			self:emitSound("back") -- 1615
			return true -- 1616
		end -- 1616
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1616
			self:onAudioSettingsChanged(input) -- 1619
		end -- 1619
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1619
			self:onAssistSettingsChanged(input) -- 1622
		end -- 1622
		if res == "display" then -- 1622
			if self.onToggleFullscreen ~= nil then -- 1622
				self:onToggleFullscreen() -- 1626
			elseif canToggleFullscreen() then -- 1626
				do -- 1626
					pcall(function() -- 1626
						App.fullScreen = not App.fullScreen -- 1629
					end) -- 1629
				end -- 1629
			end -- 1629
		end -- 1629
		if res ~= "none" then -- 1629
			self:emitSound("toggle") -- 1636
		end -- 1636
		return false -- 1638
	end -- 1612
	do -- 1612
		i = 0 -- 1641
		while i < #rows do -- 1641
			local row = rows[i + 1] -- 1642
			local box = boxes[i + 1] -- 1643
			local cy = box.y + box.height * 0.5 -- 1644
			local active = self.settingsSelected == i -- 1645
			if active then -- 1645
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1648
				drawSilkRibbon( -- 1649
					uiDraw, -- 1649
					uiArt, -- 1649
					"set_rib_" .. tostring(i), -- 1649
					panelX + panelW * 0.5, -- 1649
					cy, -- 1649
					panelW + 24, -- 1649
					rowH, -- 1649
					PALETTE.rougeSoft, -- 1649
					0.48 * breathe, -- 1649
					0 -- 1649
				) -- 1649
				drawHairline( -- 1650
					uiInkDraw, -- 1650
					uiArt, -- 1650
					"set_line_" .. tostring(i), -- 1650
					panelX + panelW * 0.5, -- 1650
					box.y + 3, -- 1650
					panelW - 24, -- 1650
					PALETTE.silkLine, -- 1650
					0.42 * breathe, -- 1650
					false, -- 1650
					2 -- 1650
				) -- 1650
				drawBlossomDot( -- 1651
					uiInkDraw, -- 1651
					uiArt, -- 1651
					"set_dot_" .. tostring(i), -- 1651
					panelX + 18, -- 1651
					cy, -- 1651
					14, -- 1651
					PALETTE.rouge, -- 1651
					0.96, -- 1651
					4 -- 1651
				) -- 1651
				fillRadialGlow( -- 1652
					uiGlow, -- 1652
					panelX + 18, -- 1652
					cy, -- 1652
					20, -- 1652
					14, -- 1652
					toColor(PALETTE.rouge, 24 * breathe), -- 1652
					Color(182, 58, 56, 0), -- 1652
					10 -- 1652
				) -- 1652
			else -- 1652
				drawBlossomDot( -- 1654
					uiInkDraw, -- 1654
					uiArt, -- 1654
					"set_dot_" .. tostring(i), -- 1654
					panelX + 18, -- 1654
					cy, -- 1654
					7, -- 1654
					PALETTE.silkDim, -- 1654
					0.42, -- 1654
					3 -- 1654
				) -- 1654
			end -- 1654
			texts:put( -- 1657
				"sm", -- 1658
				row.title, -- 1659
				panelX + 42, -- 1660
				cy, -- 1661
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1662
				0, -- 1663
				0.5, -- 1664
				"Left", -- 1665
				active and 2.4 or 1.6, -- 1666
				active and 1 or 0.88, -- 1667
				0.08 -- 1668
			) -- 1668
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1671
			if val ~= "" then -- 1671
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1673
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1674
				if hoverDec then -- 1674
					uiInkDraw:drawRect( -- 1676
						Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1676
						toColor(PALETTE.rougeSoft, 90), -- 1676
						0.8, -- 1676
						toColor(PALETTE.amberCore, 165) -- 1676
					) -- 1676
				elseif hoverInc then -- 1676
					uiInkDraw:drawRect( -- 1678
						Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1678
						toColor(PALETTE.rougeSoft, 90), -- 1678
						0.8, -- 1678
						toColor(PALETTE.amberCore, 165) -- 1678
					) -- 1678
				end -- 1678
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1680
				local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1681
				texts:put( -- 1682
					"sm", -- 1682
					decorated, -- 1682
					panelX + panelW - 24, -- 1682
					cy, -- 1682
					toColor(valCol), -- 1682
					1, -- 1682
					0.5, -- 1682
					"Right", -- 1682
					1, -- 1682
					active and 1 or 0.86, -- 1682
					0.08 -- 1682
				) -- 1682
			end -- 1682
			i = i + 1 -- 1641
		end -- 1641
	end -- 1641
	local backY = 40 + frame.safe.bottom * 0.45 -- 1686
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1687
	texts:put( -- 1688
		"xs", -- 1688
		hint, -- 1688
		w * 0.5, -- 1688
		backY + 14, -- 1688
		toColor(PALETTE.textDim), -- 1688
		0.5, -- 1688
		0.5, -- 1688
		"Center", -- 1688
		1.2, -- 1688
		0.84, -- 1688
		0.08 -- 1688
	) -- 1688
	if frame.rightClick then -- 1688
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1688
			self.settingsSelected = hoverRow -- 1692
			applyDelta(rows[hoverRow + 1].id, -1) -- 1693
			self:resetInput() -- 1694
			return false -- 1695
		end -- 1695
		self:emitSound("back") -- 1697
		return true -- 1698
	end -- 1698
	if wheelOnValueRow then -- 1698
		self.settingsSelected = hoverRow -- 1701
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1702
		self:resetInput() -- 1703
		return false -- 1704
	end -- 1704
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1707
	if hit >= 0 then -- 1707
		self.settingsSelected = hit -- 1709
		local rowId = rows[hit + 1].id -- 1710
		local clickDelta = target.id == "windows" and 2 or 1 -- 1711
		if rowId ~= "back" then -- 1711
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1711
				clickDelta = -1 -- 1714
			elseif frame.pointer.x >= incMinX then -- 1714
				clickDelta = 1 -- 1716
			end -- 1716
		end -- 1716
		if applyDelta(rowId, clickDelta) then -- 1716
			return true -- 1720
		end -- 1720
		self:resetInput() -- 1722
		return false -- 1723
	end -- 1723
	if frame.keys.left or frame.prevTab then -- 1723
		local id = rows[self.settingsSelected + 1].id -- 1726
		if id ~= "back" then -- 1726
			applyDelta(id, -1) -- 1728
			self:resetInput() -- 1729
		end -- 1729
		return false -- 1731
	end -- 1731
	if frame.keys.right or frame.nextTab then -- 1731
		local id = rows[self.settingsSelected + 1].id -- 1734
		if id ~= "back" then -- 1734
			applyDelta(id, 1) -- 1736
			self:resetInput() -- 1737
		end -- 1737
		return false -- 1739
	end -- 1739
	if frame.keys.confirm then -- 1739
		local id = rows[self.settingsSelected + 1].id -- 1742
		if applyDelta(id, target.id == "windows" and 2 or 1) then -- 1742
			return true -- 1744
		end -- 1744
		self:resetInput() -- 1746
		return false -- 1747
	end -- 1747
	return false -- 1749
end -- 1559
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1757
	if assistHintsEnabled == nil then -- 1757
		assistHintsEnabled = true -- 1768
	end -- 1768
	if safeUi == nil then -- 1768
		safeUi = ZERO_SAFE_INSETS -- 1770
	end -- 1770
	if isMaleRoguelike == nil then -- 1770
		isMaleRoguelike = false -- 1771
	end -- 1771
	if showLedgerEntry == nil then -- 1771
		showLedgerEntry = false -- 1772
	end -- 1772
	if canSaveSlots == nil then -- 1772
		canSaveSlots = false -- 1774
	end -- 1774
	self.time = self.time + dt -- 1776
	local frame = self:readFrame(input, uiScale, safeUi) -- 1777
	if self.pauseShowControls then -- 1777
		local ctrlAct = self:drawControls( -- 1780
			frame, -- 1780
			uiDraw, -- 1780
			uiInkDraw, -- 1780
			uiArt, -- 1780
			uiGlow, -- 1780
			texts, -- 1780
			w, -- 1780
			h, -- 1780
			"返回暂停" -- 1780
		) -- 1780
		if ctrlAct.type == "backTitle" then -- 1780
			self.pauseShowControls = false -- 1782
			self:resetInput() -- 1783
		end -- 1783
		return {type = "none"} -- 1785
	end -- 1785
	if self.pauseShowSettings then -- 1785
		if self:drawPauseSettings( -- 1785
			frame, -- 1789
			input, -- 1789
			uiDraw, -- 1789
			uiInkDraw, -- 1789
			uiArt, -- 1789
			uiGlow, -- 1789
			texts, -- 1789
			w, -- 1789
			h -- 1789
		) then -- 1789
			self.pauseShowSettings = false -- 1790
			self:resetInput() -- 1791
		end -- 1791
		return {type = "none"} -- 1793
	end -- 1793
	if self.pauseShowSaves then -- 1793
		local saveAct = self:drawSavesPanel( -- 1797
			frame, -- 1797
			uiDraw, -- 1797
			uiInkDraw, -- 1797
			uiArt, -- 1797
			uiGlow, -- 1797
			texts, -- 1797
			w, -- 1797
			h, -- 1797
			true, -- 1797
			canSaveSlots -- 1797
		) -- 1797
		if saveAct.type == "backPause" then -- 1797
			self.pauseShowSaves = false -- 1799
			self:resetInput() -- 1800
			return {type = "none"} -- 1801
		end -- 1801
		if saveAct.type == "loadSlot" then -- 1801
			self.pauseShowSaves = false -- 1804
			return saveAct -- 1805
		end -- 1805
		return saveAct -- 1807
	end -- 1807
	if frame.back or frame.rightClick then -- 1807
		self.pauseShowControls = false -- 1811
		self.pauseShowSettings = false -- 1812
		self.pauseShowSaves = false -- 1813
		self:emitSound("pauseClose") -- 1814
		return {type = "resume"} -- 1815
	end -- 1815
	local allowFs = canToggleFullscreen() -- 1818
	local allowQuit = canQuitApp() -- 1819
	local pauseItems = __TS__ArrayFilter( -- 1820
		PAUSE_ITEMS, -- 1820
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1820
	) -- 1820
	if self.pauseSelected >= #pauseItems then -- 1820
		self.pauseSelected = 0 -- 1826
	end -- 1826
	uiDraw:drawRect( -- 1829
		Rect(0, 0, w, h), -- 1829
		Color(8, 10, 16, 102) -- 1829
	) -- 1829
	fillHGradRect( -- 1830
		uiDraw, -- 1830
		0, -- 1830
		0, -- 1830
		w * 0.27 + frame.safe.left, -- 1830
		h, -- 1830
		Color(9, 11, 18, 232), -- 1830
		Color(10, 13, 21, 198) -- 1830
	) -- 1830
	fillHGradRect( -- 1831
		uiDraw, -- 1831
		w * 0.27 + frame.safe.left, -- 1831
		0, -- 1831
		w * 0.21, -- 1831
		h, -- 1831
		Color(10, 13, 21, 198), -- 1831
		Color(10, 13, 21, 0) -- 1831
	) -- 1831
	local menuX = 110 + frame.safe.left * 0.6 -- 1833
	local veryCompact = #pauseItems >= 10 -- 1834
	local compact = #pauseItems > 8 -- 1835
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1836
	uiArt:tryPlace( -- 1837
		"ink_vstream", -- 1837
		"pause_vstream", -- 1837
		menuX - 32, -- 1837
		h * 0.5, -- 1837
		34, -- 1837
		h * 0.78, -- 1837
		{ -- 1837
			color = toColor(PALETTE.silkDim), -- 1838
			opacity = 0.48, -- 1838
			layer = 1 -- 1838
		} -- 1838
	) -- 1838
	drawMistCurve( -- 1840
		uiArt, -- 1840
		"pause_mist", -- 1840
		menuX + 118, -- 1840
		headY - 8, -- 1840
		290, -- 1840
		72, -- 1840
		PALETTE.jadeMist, -- 1840
		0.2, -- 1840
		-1 -- 1840
	) -- 1840
	texts:put( -- 1842
		"banner", -- 1842
		"暂歇", -- 1842
		menuX + 16, -- 1842
		headY, -- 1842
		toColor(PALETTE.textBright), -- 1842
		0, -- 1842
		0.5, -- 1842
		"Left", -- 1842
		10, -- 1842
		0.98, -- 1842
		0.1 -- 1842
	) -- 1842
	texts:put( -- 1843
		"xs", -- 1843
		"月夜暂驻 · 卷页留痕", -- 1843
		menuX + 18, -- 1843
		headY - 36, -- 1843
		toColor(PALETTE.textDim), -- 1843
		0, -- 1843
		0.5, -- 1843
		"Left", -- 1843
		2, -- 1843
		0.8, -- 1843
		0.08 -- 1843
	) -- 1843
	drawHairline( -- 1844
		uiInkDraw, -- 1844
		uiArt, -- 1844
		"pause_div", -- 1844
		menuX + 124, -- 1844
		headY - 56, -- 1844
		240, -- 1844
		PALETTE.silkDim, -- 1844
		0.58, -- 1844
		true, -- 1844
		2 -- 1844
	) -- 1844
	local rowStep = veryCompact and 37 or (compact and 42 or 46) -- 1846
	local rowH = veryCompact and 32 or (compact and 36 or 38) -- 1847
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1848
	local boxes = {} -- 1849
	local i = 0 -- 1850
	do -- 1850
		i = 0 -- 1851
		while i < #pauseItems do -- 1851
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1852
			i = i + 1 -- 1851
		end -- 1851
	end -- 1851
	local prevPauseSel = self.pauseSelected -- 1854
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1855
	if self.pauseSelected ~= prevPauseSel then -- 1855
		self:emitSound("hover") -- 1857
	end -- 1857
	do -- 1857
		i = 0 -- 1860
		while i < #pauseItems do -- 1860
			local iy = boxes[i + 1].y -- 1861
			local active = self.pauseSelected == i -- 1862
			local cy = iy + rowH * 0.5 -- 1863
			local shiftX = active and 10 or 0 -- 1864
			local item = pauseItems[i + 1] -- 1865
			local label = item.zh -- 1866
			if item.id == "retry" and isMaleRoguelike then -- 1866
				label = "重开本轮护送" -- 1868
			elseif item.id == "assist" then -- 1868
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1870
			elseif item.id == "fullscreen" then -- 1870
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1872
			elseif item.id == "settings" then -- 1872
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1874
			end -- 1874
			if active then -- 1874
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1878
				drawSilkRibbon( -- 1879
					uiDraw, -- 1879
					uiArt, -- 1879
					"pause_rib_" .. tostring(i), -- 1879
					menuX + 116, -- 1879
					cy, -- 1879
					282, -- 1879
					rowH, -- 1879
					PALETTE.rougeSoft, -- 1879
					0.54 * breathe, -- 1879
					0 -- 1879
				) -- 1879
				drawHairline( -- 1880
					uiInkDraw, -- 1880
					uiArt, -- 1880
					"pause_line_" .. tostring(i), -- 1880
					menuX + 106, -- 1880
					iy + 3, -- 1880
					210, -- 1880
					PALETTE.silkLine, -- 1880
					0.42 * breathe, -- 1880
					false, -- 1880
					2 -- 1880
				) -- 1880
				drawBlossomDot( -- 1881
					uiInkDraw, -- 1881
					uiArt, -- 1881
					"pause_dot_" .. tostring(i), -- 1881
					menuX + 12, -- 1881
					cy, -- 1881
					15, -- 1881
					PALETTE.rouge, -- 1881
					0.96, -- 1881
					4 -- 1881
				) -- 1881
				fillRadialGlow( -- 1882
					uiGlow, -- 1882
					menuX + 12, -- 1882
					cy, -- 1882
					22, -- 1882
					16, -- 1882
					toColor(PALETTE.rouge, 26 * breathe), -- 1882
					Color(182, 58, 56, 0), -- 1882
					10 -- 1882
				) -- 1882
			else -- 1882
				drawBlossomDot( -- 1884
					uiInkDraw, -- 1884
					uiArt, -- 1884
					"pause_dot_" .. tostring(i), -- 1884
					menuX + 12, -- 1884
					cy, -- 1884
					8, -- 1884
					PALETTE.silkDim, -- 1884
					0.4, -- 1884
					3 -- 1884
				) -- 1884
			end -- 1884
			texts:put( -- 1887
				compact and "sm" or "md", -- 1888
				label, -- 1889
				menuX + 32 + shiftX, -- 1890
				cy, -- 1891
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1892
				0, -- 1893
				0.5, -- 1894
				"Left", -- 1895
				active and 3.4 or 2.2, -- 1896
				active and 1 or 0.88, -- 1897
				0.1 -- 1898
			) -- 1898
			i = i + 1 -- 1860
		end -- 1860
	end -- 1860
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 1902
	texts:put( -- 1903
		"xs", -- 1903
		pauseFooter, -- 1903
		menuX + 12, -- 1903
		38 + frame.safe.bottom * 0.4, -- 1903
		toColor(PALETTE.textDim), -- 1903
		0, -- 1903
		0.5, -- 1903
		"Left", -- 1903
		1.2, -- 1903
		0.86, -- 1903
		0.08 -- 1903
	) -- 1903
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1905
	if hit >= 0 or frame.keys.confirm then -- 1905
		local idx = hit >= 0 and hit or self.pauseSelected -- 1907
		local id = pauseItems[idx + 1].id -- 1908
		if id == "controls" then -- 1908
			self.pauseShowControls = true -- 1910
			self:emitSound("confirm") -- 1911
			self:resetInput() -- 1912
			return {type = "none"} -- 1913
		end -- 1913
		if id == "settings" then -- 1913
			self:openPauseSettings() -- 1916
			self:emitSound("confirm") -- 1917
			return {type = "none"} -- 1918
		end -- 1918
		if id == "saves" then -- 1918
			self:openSaves(true) -- 1921
			self:emitSound("confirm") -- 1922
			return {type = "none"} -- 1923
		end -- 1923
		if id == "ledger" then -- 1923
			if onOpenLedger ~= nil then -- 1923
				onOpenLedger() -- 1927
			end -- 1927
			self.pauseShowControls = false -- 1929
			self.pauseShowSettings = false -- 1930
			self:emitSound("confirm") -- 1931
			return {type = "resume"} -- 1932
		end -- 1932
		if id == "assist" then -- 1932
			if onToggleAssist ~= nil then -- 1932
				onToggleAssist() -- 1936
			end -- 1936
			self:emitSound("toggle") -- 1938
			self:resetInput() -- 1939
			return {type = "none"} -- 1940
		end -- 1940
		if id == "fullscreen" then -- 1940
			self:emitSound("toggle") -- 1943
			self:resetInput() -- 1944
			return {type = "toggleFullscreen"} -- 1945
		end -- 1945
		self.pauseShowControls = false -- 1947
		self.pauseShowSettings = false -- 1948
		if id == "resume" then -- 1948
			self:emitSound("pauseClose") -- 1949
			return {type = "resume"} -- 1949
		end -- 1949
		if id == "retry" then -- 1949
			self:emitSound("confirm") -- 1950
			return {type = "retry"} -- 1950
		end -- 1950
		if id == "chapters" then -- 1950
			self:emitSound("confirm") -- 1951
			return {type = "openChapters"} -- 1951
		end -- 1951
		if id == "quit" then -- 1951
			self:emitSound("back") -- 1952
			return {type = "quit"} -- 1952
		end -- 1952
		self:emitSound("back") -- 1953
		return {type = "toTitle"} -- 1954
	end -- 1954
	return {type = "none"} -- 1956
end -- 1757
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1963
	if frame.back or frame.rightClick then -- 1963
		self:emitSound("back") -- 1974
		return {type = "backTitle"} -- 1975
	end -- 1975
	uiDraw:drawRect( -- 1979
		Rect(0, 0, w, h), -- 1979
		Color(7, 9, 15, 214) -- 1979
	) -- 1979
	local cx = w * 0.5 -- 1980
	local reunion = self.epilogueEnding == "reunion" -- 1981
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 1982
	drawMistCurve( -- 1983
		uiArt, -- 1983
		"ep_mist", -- 1983
		cx, -- 1983
		h * 0.62, -- 1983
		620, -- 1983
		120, -- 1983
		accentCol, -- 1983
		0.2, -- 1983
		0 -- 1983
	) -- 1983
	fillRadialGlow( -- 1984
		uiGlow, -- 1984
		cx, -- 1984
		h * 0.68, -- 1984
		220, -- 1984
		140, -- 1984
		toColor(accentCol, 28), -- 1984
		Color(10, 14, 22, 0), -- 1984
		18 -- 1984
	) -- 1984
	local titleY = h * 0.72 -- 1987
	texts:put( -- 1988
		"title", -- 1988
		"向西守望", -- 1988
		cx - 18, -- 1988
		titleY, -- 1988
		toColor(PALETTE.textBright), -- 1988
		0.5, -- 1988
		0.5, -- 1988
		"Center", -- 1988
		12, -- 1988
		0.98, -- 1988
		0.12 -- 1988
	) -- 1988
	drawLoneSeal( -- 1989
		uiInkDraw, -- 1989
		uiArt, -- 1989
		texts, -- 1989
		"ep_seal", -- 1989
		cx + 148, -- 1989
		titleY - 2, -- 1989
		24, -- 1989
		46, -- 1989
		"守", -- 1989
		"望", -- 1989
		PALETTE.sealRed, -- 1989
		PALETTE.sealText, -- 1989
		0.94, -- 1989
		4 -- 1989
	) -- 1989
	drawHairline( -- 1990
		uiInkDraw, -- 1990
		uiArt, -- 1990
		"ep_div", -- 1990
		cx, -- 1990
		titleY - 46, -- 1990
		360, -- 1990
		PALETTE.silkDim, -- 1990
		0.62, -- 1990
		true, -- 1990
		2 -- 1990
	) -- 1990
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 1992
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 1993
	texts:put( -- 1996
		"md", -- 1996
		endingTitle, -- 1996
		cx, -- 1996
		titleY - 76, -- 1996
		toColor(PALETTE.amberCore), -- 1996
		0.5, -- 1996
		0.5, -- 1996
		"Center", -- 1996
		3.2, -- 1996
		0.96, -- 1996
		0.08 -- 1996
	) -- 1996
	texts:put( -- 1997
		"sm", -- 1997
		verse, -- 1997
		cx, -- 1997
		titleY - 114, -- 1997
		toColor(PALETTE.textMid), -- 1997
		0.5, -- 1997
		0.5, -- 1997
		"Center", -- 1997
		1, -- 1997
		0.92, -- 1997
		0.08 -- 1997
	) -- 1997
	if self.epilogueBothCleared then -- 1997
		drawSilkVeil( -- 2000
			uiDraw, -- 2000
			uiArt, -- 2000
			"ep_well_veil", -- 2000
			cx, -- 2000
			titleY - 152, -- 2000
			560, -- 2000
			30, -- 2000
			PALETTE.inkWarm, -- 2000
			0.68, -- 2000
			0 -- 2000
		) -- 2000
		texts:put( -- 2001
			"xs", -- 2001
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2001
			cx, -- 2001
			titleY - 152, -- 2001
			toColor(PALETTE.cyanCore), -- 2001
			0.5, -- 2001
			0.5, -- 2001
			"Center", -- 2001
			1, -- 2001
			0.9, -- 2001
			0.08 -- 2001
		) -- 2001
	end -- 2001
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2004
	local btnW = 286 -- 2009
	local btnH = 44 -- 2010
	local gap = 14 -- 2011
	local baseY = math.max(150, h * 0.34) -- 2012
	local boxes = {} -- 2013
	local i = 0 -- 2014
	do -- 2014
		i = 0 -- 2015
		while i < #items do -- 2015
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2016
			i = i + 1 -- 2015
		end -- 2015
	end -- 2015
	local prevEpSel = self.epilogueSelected -- 2018
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2019
	if self.epilogueSelected ~= prevEpSel then -- 2019
		self:emitSound("hover") -- 2021
	end -- 2021
	do -- 2021
		i = 0 -- 2024
		while i < #items do -- 2024
			local box = boxes[i + 1] -- 2025
			local active = self.epilogueSelected == i -- 2026
			local cy = box.y + box.height * 0.5 -- 2027
			if active then -- 2027
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2029
				drawSilkRibbon( -- 2030
					uiDraw, -- 2030
					uiArt, -- 2030
					"ep_rib_" .. tostring(i), -- 2030
					cx, -- 2030
					cy, -- 2030
					btnW + 24, -- 2030
					btnH, -- 2030
					PALETTE.rougeSoft, -- 2030
					0.62 * breathe, -- 2030
					0 -- 2030
				) -- 2030
				drawHairline( -- 2031
					uiInkDraw, -- 2031
					uiArt, -- 2031
					"ep_line_" .. tostring(i), -- 2031
					cx, -- 2031
					box.y + 3, -- 2031
					btnW - 44, -- 2031
					PALETTE.silkLine, -- 2031
					0.48 * breathe, -- 2031
					false, -- 2031
					2 -- 2031
				) -- 2031
				drawBlossomDot( -- 2032
					uiInkDraw, -- 2032
					uiArt, -- 2032
					"ep_dot_" .. tostring(i), -- 2032
					box.x + 22, -- 2032
					cy, -- 2032
					13, -- 2032
					PALETTE.rouge, -- 2032
					0.96, -- 2032
					4 -- 2032
				) -- 2032
			else -- 2032
				drawSilkVeil( -- 2034
					uiDraw, -- 2034
					uiArt, -- 2034
					"ep_idle_" .. tostring(i), -- 2034
					cx, -- 2034
					cy, -- 2034
					btnW, -- 2034
					btnH - 2, -- 2034
					PALETTE.inkWash, -- 2034
					0.58, -- 2034
					0 -- 2034
				) -- 2034
				drawBlossomDot( -- 2035
					uiInkDraw, -- 2035
					uiArt, -- 2035
					"ep_dot_" .. tostring(i), -- 2035
					box.x + 22, -- 2035
					cy, -- 2035
					8, -- 2035
					PALETTE.silkDim, -- 2035
					0.42, -- 2035
					3 -- 2035
				) -- 2035
			end -- 2035
			texts:put( -- 2037
				"sm", -- 2038
				items[i + 1].zh, -- 2039
				cx + 6, -- 2040
				cy, -- 2041
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2042
				0.5, -- 2043
				0.5, -- 2044
				"Center", -- 2045
				active and 2.6 or 1.6, -- 2046
				active and 1 or 0.88, -- 2047
				0.08 -- 2048
			) -- 2048
			i = i + 1 -- 2024
		end -- 2024
	end -- 2024
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2052
	texts:put( -- 2053
		"xs", -- 2053
		footer, -- 2053
		cx, -- 2053
		38 + frame.safe.bottom * 0.4, -- 2053
		toColor(PALETTE.textDim), -- 2053
		0.5, -- 2053
		0.5, -- 2053
		"Center", -- 2053
		1.2, -- 2053
		0.84, -- 2053
		0.08 -- 2053
	) -- 2053
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2055
	if hit >= 0 or frame.keys.confirm then -- 2055
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2057
		local id = items[idx + 1].id -- 2058
		if id == "history" then -- 2058
			self:emitSound("confirm") -- 2059
			return {type = "openHistory"} -- 2059
		end -- 2059
		if id == "replay" then -- 2059
			self:emitSound("start") -- 2060
			return {type = "replayStory"} -- 2060
		end -- 2060
		self:emitSound("back") -- 2061
		return {type = "backTitle"} -- 2062
	end -- 2062
	return {type = "none"} -- 2064
end -- 1963
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2071
	if frame.back or frame.rightClick then -- 2071
		self:emitSound("back") -- 2082
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2083
	end -- 2083
	local total = #HISTORY_CARDS -- 2086
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 then -- 2086
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2088
		self:emitSound("toggle") -- 2089
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 then -- 2089
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2091
		self:emitSound("toggle") -- 2092
	end -- 2092
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2094
	uiDraw:drawRect( -- 2096
		Rect(0, 0, w, h), -- 2096
		Color(7, 9, 15, 206) -- 2096
	) -- 2096
	local cx = w * 0.5 -- 2097
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2098
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2099
	local px = cx - pageW * 0.5 -- 2100
	local py = (h - pageH) * 0.5 + 14 -- 2101
	local midY = py + pageH * 0.5 -- 2102
	uiArt:tryPlace( -- 2104
		"ink_frame_mask", -- 2104
		"hist_shadow", -- 2104
		cx, -- 2104
		midY - 6, -- 2104
		pageW + 52, -- 2104
		pageH + 46, -- 2104
		{ -- 2104
			color = toColor(PALETTE.voidDark), -- 2105
			opacity = 0.84, -- 2105
			layer = -1 -- 2105
		} -- 2105
	) -- 2105
	if not uiArt:tryPlace( -- 2105
		"ink_song_paper", -- 2107
		"hist_paper", -- 2107
		cx, -- 2107
		midY, -- 2107
		pageW, -- 2107
		pageH, -- 2107
		{opacity = 0.98, layer = 1} -- 2107
	) then -- 2107
		uiDraw:drawRect( -- 2108
			Rect(px, py, pageW, pageH), -- 2108
			toColor(PALETTE.xuanPaper, 248), -- 2108
			1, -- 2108
			toColor(PALETTE.silkDim, 180) -- 2108
		) -- 2108
	end -- 2108
	fillRadialGlow( -- 2110
		uiGlow, -- 2110
		cx, -- 2110
		midY + 40, -- 2110
		260, -- 2110
		140, -- 2110
		Color(236, 224, 202, 16), -- 2110
		Color(236, 224, 202, 0), -- 2110
		14 -- 2110
	) -- 2110
	local inX = px + 42 -- 2113
	local inY = py + 32 -- 2114
	local inW = pageW - 84 -- 2115
	local inH = pageH - 64 -- 2116
	local redSilk = toColor(PALETTE.rouge, 118) -- 2117
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2118
	uiInkDraw:drawRect( -- 2119
		Rect(inX, inY, inW, inH), -- 2119
		Color(0, 0, 0, 0), -- 2119
		0.95, -- 2119
		redSilk -- 2119
	) -- 2119
	uiInkDraw:drawRect( -- 2120
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2120
		Color(0, 0, 0, 0), -- 2120
		0.55, -- 2120
		redSilkFaint -- 2120
	) -- 2120
	local headY = inY + inH - 30 -- 2123
	texts:put( -- 2124
		"md", -- 2124
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2124
		inX + 20, -- 2124
		headY, -- 2124
		toColor(PALETTE.xuanInk), -- 2124
		0, -- 2124
		0.5, -- 2124
		"Left", -- 2124
		2, -- 2124
		0.96, -- 2124
		0 -- 2124
	) -- 2124
	texts:put( -- 2125
		"xs", -- 2125
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2125
		inX + inW - 20, -- 2125
		headY, -- 2125
		toColor(PALETTE.rouge), -- 2125
		1, -- 2125
		0.5, -- 2125
		"Right", -- 2125
		1.8, -- 2125
		0.88, -- 2125
		0 -- 2125
	) -- 2125
	uiInkDraw:drawSegment( -- 2126
		Vec2(inX + 14, headY - 22), -- 2126
		Vec2(inX + inW - 14, headY - 22), -- 2126
		0.85, -- 2126
		redSilk -- 2126
	) -- 2126
	texts:put( -- 2129
		"xs", -- 2129
		card.subtitle, -- 2129
		inX + 20, -- 2129
		headY - 42, -- 2129
		toColor(PALETTE.xuanInkSub), -- 2129
		0, -- 2129
		0.5, -- 2129
		"Left", -- 2129
		1.4, -- 2129
		0.86, -- 2129
		0 -- 2129
	) -- 2129
	local function wrapZh(src, maxUnits) -- 2132
		local out = {} -- 2133
		local buf = "" -- 2134
		local units = 0 -- 2135
		local ci = 0 -- 2136
		while ci < #src do -- 2136
			local b = __TS__StringCharCodeAt(src, ci) -- 2138
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2139
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2140
			local u = b < 128 and 0.56 or 1.02 -- 2141
			if units + u > maxUnits and buf ~= "" then -- 2141
				out[#out + 1] = buf -- 2143
				buf = ch -- 2144
				units = u -- 2145
			else -- 2145
				buf = buf .. ch -- 2147
				units = units + u -- 2148
			end -- 2148
			ci = ci + step -- 2150
		end -- 2150
		if buf ~= "" then -- 2150
			out[#out + 1] = buf -- 2153
		end -- 2153
		return out -- 2155
	end -- 2132
	local charsPerLine = math.max( -- 2158
		24, -- 2158
		math.floor((inW - 44) / 20) -- 2158
	) -- 2158
	local cursorY = headY - 76 -- 2159
	local pi = 0 -- 2160
	do -- 2160
		pi = 0 -- 2161
		while pi < #card.paragraphs do -- 2161
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2162
			local li = 0 -- 2163
			do -- 2163
				li = 0 -- 2164
				while li < #lines do -- 2164
					texts:put( -- 2165
						"sm", -- 2165
						lines[li + 1], -- 2165
						inX + 22, -- 2165
						cursorY, -- 2165
						toColor(PALETTE.xuanInk), -- 2165
						0, -- 2165
						0.5, -- 2165
						"Left", -- 2165
						0.6, -- 2165
						0.94, -- 2165
						0 -- 2165
					) -- 2165
					cursorY = cursorY - 30 -- 2166
					li = li + 1 -- 2164
				end -- 2164
			end -- 2164
			cursorY = cursorY - 12 -- 2168
			pi = pi + 1 -- 2161
		end -- 2161
	end -- 2161
	local footY = inY + 26 -- 2172
	uiInkDraw:drawSegment( -- 2173
		Vec2(inX + 14, footY + 20), -- 2173
		Vec2(inX + inW - 14, footY + 20), -- 2173
		0.6, -- 2173
		redSilkFaint -- 2173
	) -- 2173
	texts:put( -- 2174
		"xs", -- 2174
		card.footnote, -- 2174
		inX + 20, -- 2174
		footY, -- 2174
		toColor(PALETTE.xuanInkSub), -- 2174
		0, -- 2174
		0.5, -- 2174
		"Left", -- 2174
		0.4, -- 2174
		0.84, -- 2174
		0 -- 2174
	) -- 2174
	local navY = math.max(30, py - 48) -- 2177
	local prevBox = Rect(cx - 290, navY, 132, 34) -- 2178
	local nextBox = Rect(cx + 158, navY, 132, 34) -- 2179
	local backBox = Rect(cx - 88, navY, 176, 34) -- 2180
	local function drawNavBtn(box, tag, label) -- 2182
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2183
		drawSilkVeil( -- 2184
			uiDraw, -- 2184
			uiArt, -- 2184
			"hist_btn_" .. tag, -- 2184
			box.x + box.width * 0.5, -- 2184
			box.y + box.height * 0.5, -- 2184
			box.width, -- 2184
			box.height, -- 2184
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2184
			hover and 0.86 or 0.72, -- 2184
			2 -- 2184
		) -- 2184
		texts:put( -- 2185
			"xs", -- 2185
			label, -- 2185
			box.x + box.width * 0.5, -- 2185
			box.y + box.height * 0.5, -- 2185
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2185
			0.5, -- 2185
			0.5, -- 2185
			"Center", -- 2185
			1.4, -- 2185
			0.94, -- 2185
			0.08 -- 2185
		) -- 2185
		return hover and frame.click -- 2186
	end -- 2182
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2182
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2190
		self:emitSound("toggle") -- 2191
	end -- 2191
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2191
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2194
		self:emitSound("toggle") -- 2195
	end -- 2195
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2195
		self:emitSound("back") -- 2198
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2199
	end -- 2199
	if frame.keys.confirm then -- 2199
		if self.historyCardIndex + 1 < total then -- 2199
			self.historyCardIndex = self.historyCardIndex + 1 -- 2204
			self:emitSound("toggle") -- 2205
		else -- 2205
			self:emitSound("back") -- 2207
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2208
		end -- 2208
	end -- 2208
	return {type = "none"} -- 2211
end -- 2071
return ____exports -- 2071