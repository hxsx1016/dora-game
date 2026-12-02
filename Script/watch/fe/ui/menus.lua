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
local getReleaseConfig = ____platform.getReleaseConfig -- 27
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
	self.titleConfirmNewGame = false -- 234
	self.titleConfirmSel = 1 -- 235
	self.saveConfirmKind = "" -- 236
	self.saveConfirmSlot = 1 -- 237
	self.saveConfirmSel = 1 -- 238
	self.controlsTabManual = false -- 239
	self.queuedKeys = {} -- 240
	self.queuedBack = false -- 241
	self.queuedSkip = false -- 242
	self.splashTime = 0 -- 243
	self.splashGuardT = 0 -- 244
	self.time = 0 -- 245
end -- 191
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 210
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 211
end -- 210
function MenuRenderer.prototype.emitSound(self, kind) -- 224
	if self.onUiSound ~= nil then -- 224
		self:onUiSound(kind) -- 226
	end -- 226
end -- 224
function MenuRenderer.prototype.resetSplash(self) -- 247
	self.splashTime = 0 -- 248
	self.splashGuardT = 0 -- 249
	self.queuedSkip = false -- 250
	self:resetInput() -- 251
end -- 247
function MenuRenderer.prototype.focusQuit(self, screen) -- 255
	if screen == "title" then -- 255
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 257
			TITLE_ITEMS, -- 259
			function(____, it) return it.id ~= "quit" end -- 259
		) -- 259
		local items = self.hasSession and ({ -- 260
			{id = "continue", zh = "继续游戏"}, -- 261
			table.unpack(baseItems) -- 261
		}) or baseItems -- 261
		local qIdx = __TS__ArrayFindIndex( -- 263
			items, -- 263
			function(____, it) return it.id == "quit" end -- 263
		) -- 263
		if qIdx >= 0 then -- 263
			self.selected = qIdx -- 265
		end -- 265
		self.titleConfirmNewGame = false -- 267
	elseif screen == "play" then -- 267
		self.pauseShowControls = false -- 269
		self.pauseShowSettings = false -- 270
		self.pauseShowSaves = false -- 271
		self.saveConfirmKind = "" -- 272
		local allowFs = canToggleFullscreen() -- 273
		local allowQuit = canQuitApp() -- 274
		local pauseItems = __TS__ArrayFilter( -- 275
			PAUSE_ITEMS, -- 275
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 275
		) -- 275
		local qIdx = __TS__ArrayFindIndex( -- 280
			pauseItems, -- 280
			function(____, item) return item.id == "quit" end -- 280
		) -- 280
		if qIdx >= 0 then -- 280
			self.pauseSelected = qIdx -- 282
		end -- 282
	end -- 282
	self:resetInput() -- 285
end -- 255
function MenuRenderer.prototype.isShowingPauseControls(self) -- 288
	return self.pauseShowControls -- 289
end -- 288
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 292
	return self.pauseShowSettings -- 293
end -- 292
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 296
	return self.pauseShowSaves -- 297
end -- 296
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 300
	return self.titleConfirmNewGame -- 301
end -- 300
function MenuRenderer.prototype.refreshSaveSlots(self) -- 304
	self.saveSlots = listSaveSlots() -- 305
end -- 304
function MenuRenderer.prototype.openSaves(self, fromPause) -- 308
	if fromPause == nil then -- 308
		fromPause = false -- 308
	end -- 308
	self:refreshSaveSlots() -- 309
	self.saveSelected = fromPause and 1 or 0 -- 310
	self.saveActionSelected = 0 -- 311
	self.saveConfirmKind = "" -- 312
	self.saveConfirmSel = 1 -- 313
	self.pauseShowControls = false -- 314
	self.pauseShowSettings = false -- 315
	self.pauseShowSaves = fromPause -- 316
	self:resetInput() -- 317
end -- 308
function MenuRenderer.prototype.openSettings(self) -- 320
	self.settingsSelected = 0 -- 321
	self.titleConfirmNewGame = false -- 322
	self:resetInput() -- 323
end -- 320
function MenuRenderer.prototype.openPauseSettings(self) -- 326
	self.pauseShowControls = false -- 327
	self.pauseShowSaves = false -- 328
	self.pauseShowSettings = true -- 329
	self.settingsSelected = 0 -- 330
	self:resetInput() -- 331
end -- 326
function MenuRenderer.prototype.openChapters(self, roomIndex) -- 334
	self.chaptersFromPause = roomIndex ~= nil -- 335
	self.chapterSelected = math.max( -- 336
		0, -- 336
		__TS__ArrayFindIndex( -- 336
			CHAPTERS, -- 336
			function(____, chapter) return chapter.roomIndex == roomIndex end -- 336
		) -- 336
	) -- 336
	self.pauseShowControls = false -- 337
	self.pauseShowSettings = false -- 338
	self.pauseShowSaves = false -- 339
	self.titleConfirmNewGame = false -- 340
	self:resetInput() -- 341
end -- 334
function MenuRenderer.prototype.openPause(self) -- 344
	self.pauseSelected = 0 -- 345
	self.pauseShowControls = false -- 346
	self.pauseShowSettings = false -- 347
	self.pauseShowSaves = false -- 348
	self.saveConfirmKind = "" -- 349
	self:resetInput() -- 350
end -- 344
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 353
	if ending == nil then -- 353
		ending = "lamp" -- 353
	end -- 353
	if bothCleared == nil then -- 353
		bothCleared = false -- 353
	end -- 353
	self.epilogueEnding = ending -- 354
	self.epilogueBothCleared = bothCleared -- 355
	self.epilogueSelected = 0 -- 356
	self:resetInput() -- 357
end -- 353
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 360
	if fromEpilogue == nil then -- 360
		fromEpilogue = true -- 360
	end -- 360
	self.historyFromEpilogue = fromEpilogue -- 361
	self.historyCardIndex = 0 -- 362
	self:resetInput() -- 363
end -- 360
function MenuRenderer.prototype.triggerBack(self) -- 367
	self.queuedBack = true -- 368
end -- 367
function MenuRenderer.prototype.resetInput(self) -- 372
	self.queuedKeys = {} -- 373
	self.queuedBack = false -- 374
	self.queuedSkip = false -- 375
	self.controlsTabManual = false -- 376
end -- 372
function MenuRenderer.prototype.onKeyEvent(self, key) -- 380
	self.queuedSkip = true -- 381
	if key == "Up" or key == "W" then -- 381
		self.queuedKeys.up = true -- 383
	elseif key == "Down" or key == "S" then -- 383
		self.queuedKeys.down = true -- 385
	elseif key == "Left" or key == "A" then -- 385
		self.queuedKeys.left = true -- 387
	elseif key == "Right" or key == "D" then -- 387
		self.queuedKeys.right = true -- 389
	elseif key == "Return" or key == "Space" then -- 389
		self.queuedKeys.confirm = true -- 391
	elseif key == "Escape" then -- 391
		self.queuedBack = true -- 393
	end -- 393
end -- 380
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 397
	local queued = self.queuedKeys -- 398
	local guarded = self.splashGuardT > 0 -- 399
	local useUiPtr = input.uiInside or input.uiPressed -- 402
	local rawX = useUiPtr and input.uiX or input.mx -- 403
	local rawY = useUiPtr and input.uiY or input.my -- 404
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 405
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 406
	local ____useUiPtr_0 -- 407
	if useUiPtr then -- 407
		____useUiPtr_0 = input.uiInside -- 407
	else -- 407
		____useUiPtr_0 = input.inside -- 407
	end -- 407
	local inside = ____useUiPtr_0 -- 407
	local ____useUiPtr_1 -- 408
	if useUiPtr then -- 408
		____useUiPtr_1 = input.uiInside and input.uiPressed -- 408
	else -- 408
		____useUiPtr_1 = input.inside and input.fire.pressed -- 408
	end -- 408
	local click = ____useUiPtr_1 -- 408
	local touchMode = input:isTouchMode() -- 409
	local frame = { -- 411
		keys = { -- 412
			up = queued.up == true or input.navUp, -- 413
			down = queued.down == true or input.navDown, -- 414
			left = queued.left == true or input.navLeft, -- 415
			right = queued.right == true or input.navRight, -- 416
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 417
		}, -- 417
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 419
		prevTab = input.navPrevTab, -- 420
		nextTab = input.navNextTab, -- 421
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 422
		pointer = Vec2(rawX / scale, rawY / scale), -- 423
		inside = inside, -- 424
		click = not guarded and click, -- 425
		rightClick = not guarded and input.uiRightPressed, -- 426
		wheelY = input.uiWheelY, -- 427
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 428
		mode = input.inputMode, -- 429
		layout = input.gamepadLayout, -- 430
		safe = safe -- 431
	} -- 431
	self.queuedKeys = {} -- 433
	self.queuedBack = false -- 434
	self.queuedSkip = false -- 435
	return frame -- 436
end -- 397
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 439
	if allowWheel == nil then -- 439
		allowWheel = true -- 439
	end -- 439
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 440
	if frame.click and hit >= 0 then -- 440
		return hit -- 442
	end -- 442
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 442
		return (selected + #boxes - 1) % #boxes -- 445
	end -- 445
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 445
		return (selected + 1) % #boxes -- 448
	end -- 448
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 450
end -- 439
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 453
	if safeUi == nil then -- 453
		safeUi = ZERO_SAFE_INSETS -- 469
	end -- 469
	self.time = self.time + dt -- 471
	if self.splashGuardT > 0 then -- 471
		self.splashGuardT = math.max( -- 473
			0, -- 473
			self.splashGuardT - math.min( -- 473
				0.05, -- 473
				math.max(0, dt) -- 473
			) -- 473
		) -- 473
	end -- 473
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 475
	if screen ~= "splash" or splashDissolving then -- 475
		local artW = math.max(w, h * 16 / 9) -- 477
		local artH = artW * 9 / 16 -- 478
		if not backdropArt:tryPlace( -- 478
			"title_backdrop", -- 479
			"menu_landscape", -- 479
			w * 0.5, -- 479
			(h - artH) * 0.5, -- 479
			artW, -- 479
			artH -- 479
		) then -- 479
			stage:drawMenuBackdrop( -- 480
				bgDraw, -- 480
				bgGlow, -- 480
				w, -- 480
				h, -- 480
				self.time -- 480
			) -- 480
		end -- 480
	end -- 480
	local frame = self:readFrame(input, uiScale, safeUi) -- 484
	w = w / uiScale -- 485
	h = h / uiScale -- 486
	if screen == "splash" then -- 486
		return self:drawSplash( -- 489
			dt, -- 489
			frame, -- 489
			uiDraw, -- 489
			uiArt, -- 489
			texts, -- 489
			w, -- 489
			h -- 489
		) -- 489
	end -- 489
	if screen == "title" then -- 489
		return self:drawTitle( -- 492
			frame, -- 492
			uiDraw, -- 492
			uiInkDraw, -- 492
			uiArt, -- 492
			uiGlow, -- 492
			texts, -- 492
			w, -- 492
			h -- 492
		) -- 492
	end -- 492
	if screen == "chapters" then -- 492
		return self:drawChapters( -- 495
			frame, -- 495
			uiDraw, -- 495
			uiInkDraw, -- 495
			uiArt, -- 495
			uiGlow, -- 495
			texts, -- 495
			w, -- 495
			h -- 495
		) -- 495
	end -- 495
	if screen == "saves" then -- 495
		return self:drawSavesPanel( -- 498
			frame, -- 498
			uiDraw, -- 498
			uiInkDraw, -- 498
			uiArt, -- 498
			uiGlow, -- 498
			texts, -- 498
			w, -- 498
			h, -- 498
			false, -- 498
			false -- 498
		) -- 498
	end -- 498
	if screen == "settings" then -- 498
		if self:drawPauseSettings( -- 498
			frame, -- 501
			input, -- 501
			uiDraw, -- 501
			uiInkDraw, -- 501
			uiArt, -- 501
			uiGlow, -- 501
			texts, -- 501
			w, -- 501
			h -- 501
		) then -- 501
			return {type = "backTitle"} -- 502
		end -- 502
		return {type = "none"} -- 504
	end -- 504
	if screen == "epilogue" then -- 504
		return self:drawEpilogue( -- 507
			frame, -- 507
			uiDraw, -- 507
			uiInkDraw, -- 507
			uiArt, -- 507
			uiGlow, -- 507
			texts, -- 507
			w, -- 507
			h -- 507
		) -- 507
	end -- 507
	if screen == "history" then -- 507
		return self:drawHistory( -- 510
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
	return self:drawControls( -- 512
		frame, -- 512
		uiDraw, -- 512
		uiInkDraw, -- 512
		uiArt, -- 512
		uiGlow, -- 512
		texts, -- 512
		w, -- 512
		h -- 512
	) -- 512
end -- 453
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 521
	local safeDt = math.min( -- 530
		0.1, -- 530
		math.max(0, dt) -- 530
	) -- 530
	self.splashTime = self.splashTime + safeDt -- 531
	local t = self.splashTime -- 532
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 534
	if wantSkip or t >= 4.65 then -- 534
		self.splashTime = 0 -- 536
		if wantSkip then -- 536
			self.splashGuardT = 0.18 -- 538
		end -- 538
		return {type = "splashDone"} -- 540
	end -- 540
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 543
	local bgR = t < 2.2 and 13 or 11 -- 544
	local bgG = t < 2.2 and 16 or 13 -- 545
	local bgB = t < 2.2 and 24 or 19 -- 546
	uiDraw:drawRect( -- 547
		Rect(0, 0, w, h), -- 547
		Color( -- 547
			bgR, -- 547
			bgG, -- 547
			bgB, -- 547
			math.floor(255 * fadeOutCurtain + 0.5) -- 547
		) -- 547
	) -- 547
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 549
		if localT <= 0 or localT >= endT then -- 549
			return 0 -- 550
		end -- 550
		if localT < fadeIn then -- 550
			local u = localT / fadeIn -- 552
			return u * u * (3 - 2 * u) -- 553
		end -- 553
		if localT <= holdEnd then -- 553
			return 1 -- 555
		end -- 555
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 556
		return 1 - u * u * (3 - 2 * u) -- 557
	end -- 549
	if t < 2.2 then -- 549
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 561
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 562
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 563
		if not uiArt:tryPlace( -- 563
			"brand_team_logo", -- 564
			"splash_team_logo", -- 564
			w * 0.5, -- 564
			h * 0.54, -- 564
			logoH * 2, -- 564
			logoH, -- 564
			{opacity = alpha, layer = 2} -- 564
		) then -- 564
			texts:put( -- 565
				"banner", -- 565
				"OUTSIDER", -- 565
				w * 0.5, -- 565
				h * 0.52, -- 565
				toColor(PALETTE.textBright), -- 565
				0.5, -- 565
				0.5, -- 565
				"Center", -- 565
				6, -- 565
				alpha, -- 565
				0 -- 565
			) -- 565
		end -- 565
		texts:put( -- 567
			"xs", -- 567
			"Powered by Dora SSR", -- 567
			w * 0.5, -- 567
			58 + frame.safe.bottom * 0.4, -- 567
			toColor(PALETTE.textDim), -- 567
			0.5, -- 567
			0.5, -- 567
			"Center", -- 567
			1.8, -- 567
			alpha * 0.62, -- 567
			0 -- 567
		) -- 567
	elseif t < 4.25 then -- 567
		local localT = t - 2.2 -- 569
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 570
		local sway = math.sin(localT * 1.1) * 8 -- 571
		drawMistCurve( -- 572
			uiArt, -- 572
			"splash_game_mist", -- 572
			w * 0.5 + sway, -- 572
			h * 0.46, -- 572
			560, -- 572
			110, -- 572
			PALETTE.jadeMist, -- 572
			0.16 * alpha, -- 572
			1 -- 572
		) -- 572
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 573
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 574
		if not uiArt:tryPlace( -- 574
			"brand_game_logo_h", -- 575
			"splash_game_logo", -- 575
			w * 0.5, -- 575
			h * 0.52, -- 575
			logoH * 2.4, -- 575
			logoH, -- 575
			{opacity = alpha, layer = 2} -- 575
		) then -- 575
			texts:put( -- 576
				"title", -- 576
				"向西守望", -- 576
				w * 0.5, -- 576
				h * 0.52, -- 576
				toColor(PALETTE.textBright), -- 576
				0.5, -- 576
				0.5, -- 576
				"Center", -- 576
				8, -- 576
				alpha, -- 576
				0 -- 576
			) -- 576
		end -- 576
	end -- 576
	if t >= 0.35 and t < 4.15 then -- 576
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 581
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 582
		texts:put( -- 583
			"xs", -- 583
			skipText, -- 583
			w - 48 - frame.safe.right * 0.6, -- 583
			36 + frame.safe.bottom * 0.4, -- 583
			toColor(PALETTE.textDim), -- 583
			1, -- 583
			0.5, -- 583
			"Right", -- 583
			1.4, -- 583
			hintA, -- 583
			0 -- 583
		) -- 583
	end -- 583
	return {type = "none"} -- 586
end -- 521
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 589
	fillHGradRect( -- 599
		uiDraw, -- 599
		0, -- 599
		0, -- 599
		w * 0.22 + frame.safe.left * 0.5, -- 599
		h, -- 599
		Color(9, 11, 18, 192), -- 599
		Color(9, 11, 18, 116) -- 599
	) -- 599
	fillHGradRect( -- 600
		uiDraw, -- 600
		w * 0.22 + frame.safe.left * 0.5, -- 600
		0, -- 600
		w * 0.28, -- 600
		h, -- 600
		Color(9, 11, 18, 116), -- 600
		Color(9, 11, 18, 0) -- 600
	) -- 600
	fillVGradRect( -- 601
		uiDraw, -- 601
		0, -- 601
		0, -- 601
		w, -- 601
		78, -- 601
		Color(8, 10, 16, 138), -- 601
		Color(8, 10, 16, 0) -- 601
	) -- 601
	local extraH = math.max(0, h - 720) -- 603
	local titleX = 148 + frame.safe.left * 0.6 -- 604
	local topY = h - 104 - frame.safe.top * 0.4 -- 605
	local charStep = 66 -- 606
	local sway = math.sin(self.time * 0.7) * 5 -- 607
	drawMistCurve( -- 608
		uiArt, -- 608
		"title_mist_wisp", -- 608
		titleX + 86 + sway, -- 608
		topY - 122, -- 608
		340, -- 608
		82, -- 608
		PALETTE.jadeMist, -- 608
		0.2, -- 608
		-1 -- 608
	) -- 608
	uiArt:tryPlace( -- 609
		"ink_petal_mist", -- 609
		"title_petals", -- 609
		titleX + 12, -- 609
		topY - 102, -- 609
		230, -- 609
		210, -- 609
		{ -- 609
			color = toColor(PALETTE.inkMist), -- 610
			opacity = 0.4, -- 610
			layer = -1 -- 610
		} -- 610
	) -- 610
	local placedBrandTitle = uiArt:tryPlace( -- 614
		"brand_game_logo_v", -- 614
		"title_brand_v", -- 614
		titleX + 22, -- 614
		topY - 106, -- 614
		240, -- 614
		304, -- 614
		{opacity = 0.98, layer = 3} -- 614
	) -- 614
	if not placedBrandTitle then -- 614
		uiArt:tryPlace( -- 618
			"ink_vstream", -- 618
			"title_vstream", -- 618
			titleX - 48, -- 618
			topY - 100, -- 618
			34, -- 618
			290, -- 618
			{ -- 618
				color = toColor(PALETTE.silkDim), -- 619
				opacity = 0.48, -- 619
				layer = 1 -- 619
			} -- 619
		) -- 619
		local c = 0 -- 621
		do -- 621
			c = 0 -- 622
			while c < #VERTICAL_TITLE do -- 622
				texts:put( -- 623
					"title", -- 624
					VERTICAL_TITLE[c + 1], -- 625
					titleX, -- 626
					topY - c * charStep, -- 627
					toColor(PALETTE.textBright), -- 628
					0.5, -- 629
					0.5, -- 630
					"Center", -- 631
					0, -- 632
					0.98, -- 633
					0.1, -- 634
					Color(8, 10, 16, 210) -- 635
				) -- 635
				c = c + 1 -- 622
			end -- 622
		end -- 622
		drawLoneSeal( -- 638
			uiInkDraw, -- 639
			uiArt, -- 640
			texts, -- 641
			"title_lone_seal", -- 642
			titleX + 46, -- 643
			topY - 3 * charStep + 8, -- 644
			26, -- 645
			52, -- 646
			"守", -- 647
			"望", -- 648
			PALETTE.sealRed, -- 649
			PALETTE.sealText, -- 650
			0.94, -- 651
			4 -- 652
		) -- 652
	end -- 652
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 657
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 658
	local poemStep = 22 -- 659
	local p = 0 -- 660
	do -- 660
		p = 0 -- 661
		while p < #EPIGRAPH_RIGHT do -- 661
			local ch = EPIGRAPH_RIGHT[p + 1] -- 662
			if ch ~= "" then -- 662
				texts:put( -- 664
					"xs", -- 664
					ch, -- 664
					colRightX, -- 664
					topY - 22 - p * poemStep, -- 664
					toColor(PALETTE.textMid), -- 664
					0.5, -- 664
					0.5, -- 664
					"Center", -- 664
					0, -- 664
					0.86, -- 664
					0.08 -- 664
				) -- 664
			end -- 664
			p = p + 1 -- 661
		end -- 661
	end -- 661
	do -- 661
		p = 0 -- 667
		while p < #EPIGRAPH_LEFT do -- 667
			texts:put( -- 668
				"xs", -- 668
				EPIGRAPH_LEFT[p + 1], -- 668
				colLeftX, -- 668
				topY - 68 - p * poemStep, -- 668
				toColor(PALETTE.amberCore), -- 668
				0.5, -- 668
				0.5, -- 668
				"Center", -- 668
				0, -- 668
				0.9, -- 668
				0.08 -- 668
			) -- 668
			p = p + 1 -- 667
		end -- 667
	end -- 667
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 672
		TITLE_ITEMS, -- 674
		function(____, it) return it.id ~= "quit" end -- 674
	) -- 674
	local items = self.hasSession and ({ -- 675
		{id = "continue", zh = "继续游戏"}, -- 676
		table.unpack(baseItems) -- 676
	}) or baseItems -- 676
	if self.selected >= #items then -- 676
		self.selected = 0 -- 679
	end -- 679
	local denseTitle = #items >= 6 -- 681
	local veryDenseTitle = #items >= 7 -- 682
	local menuX = 112 + frame.safe.left * 0.6 -- 683
	local btnW = 280 -- 684
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 685
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 686
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 687
	local boxes = {} -- 688
	local i = 0 -- 689
	do -- 689
		i = 0 -- 690
		while i < #items do -- 690
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 691
			i = i + 1 -- 690
		end -- 690
	end -- 690
	if not self.titleConfirmNewGame then -- 690
		local prevTitleSel = self.selected -- 695
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 696
		if self.selected ~= prevTitleSel then -- 696
			self:emitSound("hover") -- 698
		end -- 698
	end -- 698
	do -- 698
		i = 0 -- 702
		while i < #items do -- 702
			local by = boxes[i + 1].y -- 703
			local active = not self.titleConfirmNewGame and self.selected == i -- 704
			local cy = by + btnH * 0.5 -- 705
			local shiftX = active and 10 or 0 -- 706
			if active then -- 706
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 709
				drawSilkRibbon( -- 710
					uiDraw, -- 710
					uiArt, -- 710
					"title_rib_red_" .. tostring(i), -- 710
					menuX + 124, -- 710
					cy, -- 710
					290, -- 710
					btnH, -- 710
					PALETTE.rougeSoft, -- 710
					0.52 * breathe, -- 710
					0 -- 710
				) -- 710
				drawHairline( -- 711
					uiInkDraw, -- 711
					uiArt, -- 711
					"title_rib_line_" .. tostring(i), -- 711
					menuX + 114, -- 711
					by + 4, -- 711
					230, -- 711
					PALETTE.silkLine, -- 711
					0.42 * breathe, -- 711
					false, -- 711
					2 -- 711
				) -- 711
				drawBlossomDot( -- 712
					uiInkDraw, -- 712
					uiArt, -- 712
					"title_dot_" .. tostring(i), -- 712
					menuX + 14, -- 712
					cy, -- 712
					15, -- 712
					PALETTE.rouge, -- 712
					0.96, -- 712
					4 -- 712
				) -- 712
				fillRadialGlow( -- 713
					uiGlow, -- 713
					menuX + 14, -- 713
					cy, -- 713
					22, -- 713
					16, -- 713
					toColor(PALETTE.rouge, 28 * breathe), -- 713
					Color(182, 58, 56, 0), -- 713
					10 -- 713
				) -- 713
			else -- 713
				drawBlossomDot( -- 715
					uiInkDraw, -- 715
					uiArt, -- 715
					"title_dot_" .. tostring(i), -- 715
					menuX + 14, -- 715
					cy, -- 715
					8, -- 715
					PALETTE.silkDim, -- 715
					0.4, -- 715
					3 -- 715
				) -- 715
			end -- 715
			texts:put( -- 718
				veryDenseTitle and "sm" or "md", -- 719
				items[i + 1].zh, -- 720
				menuX + 34 + shiftX, -- 721
				cy, -- 722
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 723
				0, -- 724
				0.5, -- 725
				"Left", -- 726
				active and 4 or 2.6, -- 727
				active and 1 or 0.88, -- 728
				0.1 -- 729
			) -- 729
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 729
				texts:put( -- 732
					"xs", -- 733
					"· " .. self.sessionLabel, -- 734
					menuX + 168 + shiftX, -- 735
					cy, -- 736
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 737
					0, -- 738
					0.5, -- 739
					"Left", -- 740
					1.2, -- 741
					active and 0.92 or 0.72, -- 742
					0.08 -- 743
				) -- 743
			end -- 743
			i = i + 1 -- 702
		end -- 702
	end -- 702
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 748
	texts:put( -- 749
		"xs", -- 749
		titleHint, -- 749
		menuX + 12, -- 749
		34 + frame.safe.bottom * 0.45, -- 749
		toColor(PALETTE.textDim), -- 749
		0, -- 749
		0.5, -- 749
		"Left", -- 749
		1.4, -- 749
		0.88, -- 749
		0.08 -- 749
	) -- 749
	local badgeRight = w - frame.safe.right * 0.5 -- 752
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 753
	fillHGradRect( -- 754
		uiDraw, -- 754
		badgeRight - 270, -- 754
		0, -- 754
		270 + frame.safe.right * 0.5, -- 754
		86, -- 754
		Color(8, 10, 16, 0), -- 754
		Color(8, 10, 16, 204) -- 754
	) -- 754
	uiArt:tryPlace( -- 755
		"brand_team_badge", -- 755
		"title_team_badge", -- 755
		badgeRight - 118, -- 755
		badgeY, -- 755
		168, -- 755
		54, -- 755
		{opacity = 0.95, layer = 3} -- 755
	) -- 755
	if self.titleConfirmNewGame then -- 755
		local dlgRes = self:drawConfirmDialog( -- 760
			frame, -- 761
			uiDraw, -- 762
			uiInkDraw, -- 763
			uiArt, -- 764
			texts, -- 765
			w, -- 766
			h, -- 767
			"开启新旅程", -- 768
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 769
			"确认开始", -- 770
			"取消返回", -- 771
			self.titleConfirmSel, -- 772
			function(sel) -- 773
				self.titleConfirmSel = sel -- 774
			end -- 773
		) -- 773
		if dlgRes == "confirm" then -- 773
			self.titleConfirmNewGame = false -- 778
			self:emitSound("start") -- 779
			self:resetInput() -- 780
			return {type = "start"} -- 781
		end -- 781
		if dlgRes == "cancel" then -- 781
			self.titleConfirmNewGame = false -- 784
			self:emitSound("back") -- 785
			self:resetInput() -- 786
		end -- 786
		return {type = "none"} -- 788
	end -- 788
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 791
	if hit >= 0 or frame.keys.confirm then -- 791
		local idx = hit >= 0 and hit or self.selected -- 793
		local id = items[idx + 1].id -- 794
		if id == "continue" then -- 794
			self:emitSound("start") -- 795
			return {type = "continue"} -- 795
		end -- 795
		if id == "start" then -- 795
			if self.hasSession then -- 795
				self.titleConfirmNewGame = true -- 798
				self.titleConfirmSel = 1 -- 799
				self:emitSound("confirm") -- 800
				self:resetInput() -- 801
				return {type = "none"} -- 802
			end -- 802
			self:emitSound("start") -- 804
			return {type = "start"} -- 805
		end -- 805
		if id == "chapters" then -- 805
			self:emitSound("confirm") -- 807
			return {type = "openChapters"} -- 807
		end -- 807
		if id == "saves" then -- 807
			self:openSaves(false) -- 809
			self:emitSound("confirm") -- 810
			return {type = "openSaves"} -- 811
		end -- 811
		if id == "settings" then -- 811
			self:openSettings() -- 814
			self:emitSound("confirm") -- 815
			return {type = "openSettings"} -- 816
		end -- 816
		if id == "quit" then -- 816
			self:emitSound("back") -- 818
			return {type = "quit"} -- 818
		end -- 818
		self:emitSound("confirm") -- 819
		return {type = "openControls"} -- 820
	end -- 820
	return {type = "none"} -- 822
end -- 589
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 826
	if frame.back or frame.rightClick then -- 826
		return "cancel" -- 842
	end -- 842
	local dlgW = math.min(540, w - 120) -- 844
	local dlgH = 224 -- 845
	local dlgX = (w - dlgW) * 0.5 -- 846
	local dlgY = (h - dlgH) * 0.5 -- 847
	local btnW = 166 -- 848
	local btnH = 40 -- 849
	local btnGap = 28 -- 850
	local btnY = dlgY + 28 -- 851
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 852
	local btn1X = w * 0.5 + btnGap * 0.5 -- 853
	local boxes = { -- 854
		Rect(btn0X, btnY, btnW, btnH), -- 854
		Rect(btn1X, btnY, btnW, btnH) -- 854
	} -- 854
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 856
	local cur = selected -- 857
	if frame.click and hit >= 0 then -- 857
		cur = hit -- 859
	elseif frame.keys.left or frame.keys.up then -- 859
		cur = 0 -- 861
	elseif frame.keys.right or frame.keys.down then -- 861
		cur = 1 -- 863
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 863
		cur = hit -- 865
	end -- 865
	if cur ~= selected then -- 865
		setSelected(cur) -- 868
		self:emitSound("hover") -- 869
	end -- 869
	uiDraw:drawRect( -- 872
		Rect(0, 0, w, h), -- 872
		Color(6, 8, 14, 186) -- 872
	) -- 872
	uiDraw:drawRect( -- 873
		Rect(dlgX, dlgY, dlgW, dlgH), -- 873
		Color(14, 17, 26, 244) -- 873
	) -- 873
	drawFiligreeCorners( -- 874
		uiInkDraw, -- 874
		uiArt, -- 874
		"confirm_dlg_frame", -- 874
		dlgX, -- 874
		dlgY, -- 874
		dlgW, -- 874
		dlgH, -- 874
		PALETTE.silkLine, -- 874
		0.85, -- 874
		28, -- 874
		true, -- 874
		5 -- 874
	) -- 874
	texts:put( -- 875
		"lg", -- 875
		heading, -- 875
		w * 0.5, -- 875
		dlgY + dlgH - 44, -- 875
		toColor(PALETTE.textBright), -- 875
		0.5, -- 875
		0.5, -- 875
		"Center", -- 875
		3, -- 875
		0.98, -- 875
		0.1 -- 875
	) -- 875
	drawHairline( -- 876
		uiInkDraw, -- 876
		uiArt, -- 876
		"confirm_dlg_div", -- 876
		w * 0.5, -- 876
		dlgY + dlgH - 72, -- 876
		dlgW - 84, -- 876
		PALETTE.silkDim, -- 876
		0.56, -- 876
		true, -- 876
		4 -- 876
	) -- 876
	texts:put( -- 877
		"sm", -- 877
		message, -- 877
		w * 0.5, -- 877
		dlgY + dlgH - 110, -- 877
		toColor(PALETTE.textMid), -- 877
		0.5, -- 877
		0.5, -- 877
		"Center", -- 877
		0.8, -- 877
		0.94, -- 877
		0.08 -- 877
	) -- 877
	local labels = {confirmLabel, cancelLabel} -- 879
	local bi = 0 -- 880
	do -- 880
		bi = 0 -- 881
		while bi < 2 do -- 881
			local bx = boxes[bi + 1] -- 882
			local isSel = cur == bi -- 883
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 884
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 887
			uiInkDraw:drawRect( -- 890
				bx, -- 890
				fillCol, -- 890
				1.1, -- 890
				toColor(borderCol, isSel and 235 or 145) -- 890
			) -- 890
			texts:put( -- 891
				"sm", -- 892
				labels[bi + 1], -- 893
				bx.x + bx.width * 0.5, -- 894
				bx.y + bx.height * 0.5, -- 895
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 896
				0.5, -- 897
				0.5, -- 898
				"Center", -- 899
				2, -- 900
				isSel and 1 or 0.84, -- 901
				0.08 -- 902
			) -- 902
			bi = bi + 1 -- 881
		end -- 881
	end -- 881
	if frame.click and hit >= 0 or frame.keys.confirm then -- 881
		return cur == 0 and "confirm" or "cancel" -- 907
	end -- 907
	return "none" -- 909
end -- 826
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 913
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 925
	if #self.saveSlots == 0 then -- 925
		self:refreshSaveSlots() -- 927
	end -- 927
	local slots = self.saveSlots -- 929
	if self.saveSelected >= #slots then -- 929
		self.saveSelected = 0 -- 931
	end -- 931
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 931
		self:emitSound("back") -- 935
		return backAction -- 936
	end -- 936
	uiDraw:drawRect( -- 939
		Rect(0, 0, w, h), -- 939
		Color(10, 12, 19, 208) -- 939
	) -- 939
	local target = getActiveTarget() -- 941
	local ____opt_2 = getReleaseConfig() -- 941
	local isPortableSave = (____opt_2 and ____opt_2.saveLayout) == "portable" -- 942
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
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 946
	texts:put( -- 951
		"xs", -- 951
		subDesc, -- 951
		marginX + 168, -- 951
		topHeadY - 2, -- 951
		toColor(PALETTE.amberCore), -- 951
		0, -- 951
		0.5, -- 951
		"Left", -- 951
		1.2, -- 951
		0.86, -- 951
		0.08 -- 951
	) -- 951
	drawHairline( -- 952
		uiInkDraw, -- 952
		uiArt, -- 952
		"saves_top_line", -- 952
		w * 0.5, -- 952
		topHeadY - 30, -- 952
		w - marginX * 2, -- 952
		PALETTE.silkDim, -- 952
		0.6, -- 952
		true, -- 952
		2 -- 952
	) -- 952
	local panelW = math.min(880, w - marginX * 2) -- 954
	local panelX = (w - panelW) * 0.5 -- 955
	local cardH = 92 -- 956
	local cardGap = 16 -- 957
	local firstTop = topHeadY - 58 -- 958
	local cardBoxes = {} -- 959
	local i = 0 -- 960
	do -- 960
		i = 0 -- 961
		while i < #slots do -- 961
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 962
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 963
			i = i + 1 -- 961
		end -- 961
	end -- 961
	local function actionsForSlot(slot) -- 966
		local acts = {} -- 967
		if fromPause and canSave and slot.id ~= "auto" then -- 967
			acts[#acts + 1] = {id = "save", zh = slot.exists and "覆盖保存" or "存入此档"} -- 969
		end -- 969
		if slot.exists then -- 969
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 972
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 973
		end -- 973
		return acts -- 975
	end -- 966
	if self.saveConfirmKind == "" then -- 966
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
					"原件已隔离于 backups 目录，可覆盖保存或忽略", -- 1047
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
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1050
				texts:put( -- 1059
					"xs", -- 1059
					emptyTip, -- 1059
					titleX, -- 1059
					box.y + 26, -- 1059
					toColor(PALETTE.textDim), -- 1059
					0, -- 1059
					0.5, -- 1059
					"Left", -- 1059
					0.8, -- 1059
					0.7, -- 1059
					0.08 -- 1059
				) -- 1059
			end -- 1059
			local btnW = 88 -- 1063
			local btnH = 30 -- 1064
			local btnGap = 8 -- 1065
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1066
			local actStartX = box.x + box.width - 18 - totalActW -- 1067
			local actY = box.y + (box.height - btnH) * 0.5 -- 1068
			local rowBtnBoxes = {} -- 1069
			local ai = 0 -- 1070
			do -- 1070
				ai = 0 -- 1071
				while ai < #acts do -- 1071
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1072
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1073
					local btnFocused = active and self.saveActionSelected == ai -- 1074
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1075
					local highlight = btnFocused or btnHover -- 1076
					local isDel = acts[ai + 1].id == "delete" -- 1077
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1078
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1081
					uiInkDraw:drawRect( -- 1084
						bx, -- 1084
						bg, -- 1084
						1, -- 1084
						toColor(bd, highlight and 235 or 135) -- 1084
					) -- 1084
					texts:put( -- 1085
						"xs", -- 1086
						acts[ai + 1].zh, -- 1087
						bx.x + bx.width * 0.5, -- 1088
						bx.y + bx.height * 0.5, -- 1089
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1090
						0.5, -- 1091
						0.5, -- 1092
						"Center", -- 1093
						0.8, -- 1094
						highlight and 1 or 0.86, -- 1095
						0.08 -- 1096
					) -- 1096
					ai = ai + 1 -- 1071
				end -- 1071
			end -- 1071
			if self.saveSelected == i then -- 1071
				activeActionBoxes = rowBtnBoxes -- 1100
			end -- 1100
			i = i + 1 -- 997
		end -- 997
	end -- 997
	local backX = marginX -- 1104
	local backY = 38 + frame.safe.bottom * 0.45 -- 1105
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1106
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1107
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1108
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1111
	drawSilkKeycap( -- 1112
		uiInkDraw, -- 1112
		texts, -- 1112
		backX, -- 1112
		backY + 4, -- 1112
		savesKeyW, -- 1112
		24, -- 1112
		savesBackKey, -- 1112
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1112
		0.92, -- 1112
		backHover -- 1112
	) -- 1112
	texts:put( -- 1113
		"sm", -- 1113
		fromPause and "返回暂停" or "返回标题", -- 1113
		backX + savesKeyW + 12, -- 1113
		backY + 16, -- 1113
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1113
		0, -- 1113
		0.5, -- 1113
		"Left", -- 1113
		1.8, -- 1113
		0.9, -- 1113
		0.08 -- 1113
	) -- 1113
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1114
	texts:put( -- 1119
		"xs", -- 1119
		savesRightHint, -- 1119
		w - marginX, -- 1119
		backY + 16, -- 1119
		toColor(PALETTE.textDim), -- 1119
		1, -- 1119
		0.5, -- 1119
		"Right", -- 1119
		1.2, -- 1119
		0.78, -- 1119
		0.08 -- 1119
	) -- 1119
	if self.saveConfirmKind ~= "" then -- 1119
		local isDel = self.saveConfirmKind == "delete" -- 1122
		local dlgRes = self:drawConfirmDialog( -- 1123
			frame, -- 1124
			uiDraw, -- 1125
			uiInkDraw, -- 1126
			uiArt, -- 1127
			texts, -- 1128
			w, -- 1129
			h, -- 1130
			isDel and "删除存档" or "覆盖存档", -- 1131
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1132
			isDel and "确认删除" or "确认覆盖", -- 1135
			"取消", -- 1136
			self.saveConfirmSel, -- 1137
			function(sel) -- 1138
				self.saveConfirmSel = sel -- 1139
			end -- 1138
		) -- 1138
		if dlgRes == "confirm" then -- 1138
			local kind = self.saveConfirmKind -- 1143
			local slotId = self.saveConfirmSlot -- 1144
			self.saveConfirmKind = "" -- 1145
			self:resetInput() -- 1146
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1147
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1148
		end -- 1148
		if dlgRes == "cancel" then -- 1148
			self.saveConfirmKind = "" -- 1151
			self:emitSound("back") -- 1152
			self:resetInput() -- 1153
		end -- 1153
		return {type = "none"} -- 1155
	end -- 1155
	if frame.click and backHover then -- 1155
		self:emitSound("back") -- 1159
		return backAction -- 1160
	end -- 1160
	if #activeActions > 0 then -- 1160
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1164
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1164
			self.saveActionSelected = hitAct -- 1166
			self:emitSound("hover") -- 1167
		end -- 1167
		if frame.keys.left then -- 1167
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1170
			self:emitSound("hover") -- 1171
		elseif frame.keys.right then -- 1171
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1173
			self:emitSound("hover") -- 1174
		end -- 1174
		local triggerIdx = -1 -- 1177
		if frame.click and hitAct >= 0 then -- 1177
			self.saveActionSelected = hitAct -- 1179
			triggerIdx = hitAct -- 1180
		elseif frame.keys.confirm then -- 1180
			triggerIdx = self.saveActionSelected -- 1182
		end -- 1182
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1182
			local chosen = activeActions[triggerIdx + 1] -- 1186
			local slot = slots[self.saveSelected + 1] -- 1187
			if chosen.id == "load" then -- 1187
				self:emitSound("start") -- 1189
				self:resetInput() -- 1190
				return {type = "loadSlot", slot = slot.id} -- 1191
			end -- 1191
			if chosen.id == "save" then -- 1191
				if slot.exists then -- 1191
					self.saveConfirmKind = "overwrite" -- 1195
					self.saveConfirmSlot = slot.id -- 1196
					self.saveConfirmSel = 1 -- 1197
					self:emitSound("confirm") -- 1198
					self:resetInput() -- 1199
					return {type = "none"} -- 1200
				end -- 1200
				self:emitSound("confirm") -- 1202
				self:resetInput() -- 1203
				return {type = "saveSlot", slot = slot.id} -- 1204
			end -- 1204
			if chosen.id == "delete" then -- 1204
				self.saveConfirmKind = "delete" -- 1207
				self.saveConfirmSlot = slot.id -- 1208
				self.saveConfirmSel = 1 -- 1209
				self:emitSound("confirm") -- 1210
				self:resetInput() -- 1211
				return {type = "none"} -- 1212
			end -- 1212
		end -- 1212
	end -- 1212
	return {type = "none"} -- 1217
end -- 913
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1220
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1230
	if frame.back or frame.rightClick then -- 1230
		self:emitSound("back") -- 1232
		return back -- 1233
	end -- 1233
	local extraH = math.max(0, h - 720) -- 1236
	local marginX = math.max( -- 1237
		96, -- 1237
		56 + math.max(frame.safe.left, frame.safe.right) -- 1237
	) -- 1237
	local splitTrack = #CHAPTERS > 8 -- 1238
	local perRow = splitTrack and math.ceil(#CHAPTERS / 2) or #CHAPTERS -- 1239
	local trackY = (splitTrack and 210 or 148) + extraH * 0.25 -- 1240
	local rowGap = 68 -- 1241
	local trackX0 = marginX + 34 -- 1242
	local trackX1 = w - marginX - 34 -- 1243
	local stepX = (trackX1 - trackX0) / math.max(1, perRow - 1) -- 1244
	local stationBoxes = {} -- 1246
	local s = 0 -- 1247
	do -- 1247
		s = 0 -- 1248
		while s < #CHAPTERS do -- 1248
			local sx = trackX0 + s % perRow * stepX -- 1249
			local sy = trackY - math.floor(s / perRow) * rowGap -- 1250
			stationBoxes[#stationBoxes + 1] = Rect(sx - stepX * 0.45, sy - 29, stepX * 0.9, 58) -- 1251
			s = s + 1 -- 1248
		end -- 1248
	end -- 1248
	local prevSelected = self.chapterSelected -- 1254
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1255
	local keys = frame.keys -- 1256
	if frame.click and hitStation >= 0 then -- 1256
		self.chapterSelected = hitStation -- 1258
	elseif keys.left or keys.right or not splitTrack and (keys.up or keys.down) then -- 1258
		local step = keys.left and -1 or (keys.right and 1 or 4) -- 1260
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1261
	elseif keys.down and self.chapterSelected < perRow then -- 1261
		self.chapterSelected = math.min(#CHAPTERS - 1, self.chapterSelected + perRow) -- 1263
	elseif keys.up and self.chapterSelected >= perRow then -- 1263
		self.chapterSelected = self.chapterSelected - perRow -- 1265
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1265
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1267
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1268
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1268
		self.chapterSelected = hitStation -- 1270
	end -- 1270
	if self.chapterSelected ~= prevSelected then -- 1270
		self:emitSound("hover") -- 1273
	end -- 1273
	uiDraw:drawRect( -- 1276
		Rect(0, 0, w, h), -- 1276
		Color(10, 12, 19, 198) -- 1276
	) -- 1276
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1278
	texts:put( -- 1279
		"banner", -- 1279
		"选择章节", -- 1279
		marginX, -- 1279
		topHeadY, -- 1279
		toColor(PALETTE.textBright), -- 1279
		0, -- 1279
		0.5, -- 1279
		"Left", -- 1279
		4.5, -- 1279
		0.96, -- 1279
		0.1 -- 1279
	) -- 1279
	drawHairline( -- 1280
		uiInkDraw, -- 1280
		uiArt, -- 1280
		"chap_top_line", -- 1280
		w * 0.5, -- 1280
		topHeadY - 34, -- 1280
		w - marginX * 2, -- 1280
		PALETTE.silkDim, -- 1280
		0.6, -- 1280
		true, -- 1280
		2 -- 1280
	) -- 1280
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1282
	local activeRoom = activeEntry.room -- 1283
	local theme = themeOf(activeRoom.key) -- 1284
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1285
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1286
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1287
	local winX = marginX -- 1288
	local winY = 266 + extraH * 0.44 -- 1289
	local winW = math.min( -- 1290
		520, -- 1290
		math.max(360, (w - marginX * 2) * 0.46) -- 1290
	) -- 1290
	local winH = 296 -- 1291
	local winBox = Rect(winX, winY, winW, winH) -- 1292
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1293
	uiArt:tryPlace( -- 1295
		"ink_frame_mask", -- 1295
		"chap_win_shadow", -- 1295
		winX + winW * 0.5, -- 1295
		winY + winH * 0.5, -- 1295
		winW + 40, -- 1295
		winH + 34, -- 1295
		{ -- 1295
			color = toColor(PALETTE.inkVoid), -- 1296
			opacity = 0.88, -- 1296
			layer = -2 -- 1296
		} -- 1296
	) -- 1296
	local bgSlot = "bgFar_" .. (theme.backdropKey or activeRoom.key) -- 1298
	uiArt:tryPlace( -- 1299
		bgSlot, -- 1299
		"chap_win_art", -- 1299
		winX + winW * 0.5, -- 1299
		winY + 4, -- 1299
		winW - 8, -- 1299
		winH - 8, -- 1299
		{opacity = 0.92, layer = -1} -- 1299
	) -- 1299
	fillVGradRect( -- 1302
		uiInkDraw, -- 1302
		winX, -- 1302
		winY, -- 1302
		winW, -- 1302
		56, -- 1302
		Color(10, 12, 19, 200), -- 1302
		Color(10, 12, 19, 0) -- 1302
	) -- 1302
	fillVGradRect( -- 1303
		uiInkDraw, -- 1303
		winX, -- 1303
		winY + winH - 36, -- 1303
		winW, -- 1303
		36, -- 1303
		Color(10, 12, 19, 0), -- 1303
		Color(10, 12, 19, 130) -- 1303
	) -- 1303
	fillHGradRect( -- 1304
		uiInkDraw, -- 1304
		winX, -- 1304
		winY, -- 1304
		34, -- 1304
		winH, -- 1304
		Color(10, 12, 19, 135), -- 1304
		Color(10, 12, 19, 0) -- 1304
	) -- 1304
	fillHGradRect( -- 1305
		uiInkDraw, -- 1305
		winX + winW - 34, -- 1305
		winY, -- 1305
		34, -- 1305
		winH, -- 1305
		Color(10, 12, 19, 0), -- 1305
		Color(10, 12, 19, 135) -- 1305
	) -- 1305
	drawFiligreeCorners( -- 1306
		uiInkDraw, -- 1306
		uiArt, -- 1306
		"chap_win_frame", -- 1306
		winX, -- 1306
		winY, -- 1306
		winW, -- 1306
		winH, -- 1306
		winHover and PALETTE.textBright or PALETTE.silkLine, -- 1306
		winHover and 0.92 or 0.72, -- 1306
		34, -- 1306
		true, -- 1306
		3 -- 1306
	) -- 1306
	texts:put( -- 1308
		"xs", -- 1308
		(theme.actCode .. "  ·  ") .. activeLineTag, -- 1308
		winX + 20, -- 1308
		winY + 22, -- 1308
		toColor(PALETTE.textMid), -- 1308
		0, -- 1308
		0.5, -- 1308
		"Left", -- 1308
		1.8, -- 1308
		0.9, -- 1308
		0.08 -- 1308
	) -- 1308
	local infoX = winX + winW + 40 -- 1310
	local infoW = math.max(240, w - marginX - infoX) -- 1311
	local infoCenterY = winY + winH * 0.5 -- 1312
	drawMistCurve( -- 1313
		uiArt, -- 1313
		"chap_info_mist", -- 1313
		infoX + infoW * 0.5, -- 1313
		infoCenterY + 36, -- 1313
		math.min(420, infoW + 24), -- 1313
		88, -- 1313
		theme.accent, -- 1313
		0.22, -- 1313
		-1 -- 1313
	) -- 1313
	local volCol = activeLineTag == "周戍" and PALETTE.cyan or PALETTE.amber -- 1315
	texts:put( -- 1316
		"xs", -- 1316
		theme.volumeTagZh, -- 1316
		infoX, -- 1316
		winY + winH - 44, -- 1316
		toColor(volCol), -- 1316
		0, -- 1316
		0.5, -- 1316
		"Left", -- 1316
		2.8, -- 1316
		0.92, -- 1316
		0.08 -- 1316
	) -- 1316
	local sep = " · " -- 1318
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 1319
	local titleY = winY + winH - 98 -- 1320
	if theme.backdropKey ~= nil then -- 1320
		texts:put( -- 1322
			"lg", -- 1322
			activeTitleZh, -- 1322
			infoX, -- 1322
			titleY, -- 1322
			toColor(PALETTE.textBright) -- 1322
		) -- 1322
	elseif sIdx > 0 then -- 1322
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 1324
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 1325
		local lw = visualTextWidth(leftPart, 40) -- 1326
		texts:put( -- 1327
			"banner", -- 1327
			leftPart, -- 1327
			infoX, -- 1327
			titleY, -- 1327
			toColor(PALETTE.textBright), -- 1327
			0, -- 1327
			0.5, -- 1327
			"Left", -- 1327
			2, -- 1327
			1, -- 1327
			0.1 -- 1327
		) -- 1327
		drawBlossomDot( -- 1328
			uiInkDraw, -- 1328
			uiArt, -- 1328
			"chap_title_dot", -- 1328
			infoX + lw + 16, -- 1328
			titleY - 2, -- 1328
			11, -- 1328
			activeRoom.key == "gate" and PALETTE.rouge or PALETTE.silkLine, -- 1328
			0.9, -- 1328
			4 -- 1328
		) -- 1328
		texts:put( -- 1329
			"banner", -- 1329
			rightPart, -- 1329
			infoX + lw + 32, -- 1329
			titleY, -- 1329
			toColor(PALETTE.textBright), -- 1329
			0, -- 1329
			0.5, -- 1329
			"Left", -- 1329
			2, -- 1329
			1, -- 1329
			0.1 -- 1329
		) -- 1329
	else -- 1329
		texts:put( -- 1331
			"banner", -- 1331
			activeTitleZh, -- 1331
			infoX, -- 1331
			titleY, -- 1331
			toColor(PALETTE.textBright), -- 1331
			0, -- 1331
			0.5, -- 1331
			"Left", -- 1331
			2.4, -- 1331
			1, -- 1331
			0.1 -- 1331
		) -- 1331
	end -- 1331
	drawHairline( -- 1334
		uiInkDraw, -- 1334
		uiArt, -- 1334
		"chap_info_line", -- 1334
		infoX + math.min(185, infoW * 0.5), -- 1334
		titleY - 36, -- 1334
		math.min(370, infoW), -- 1334
		PALETTE.silkDim, -- 1334
		0.58, -- 1334
		false, -- 1334
		2 -- 1334
	) -- 1334
	texts:put( -- 1335
		"sm", -- 1335
		activeWhisper, -- 1335
		infoX, -- 1335
		titleY - 72, -- 1335
		toColor(PALETTE.textMid), -- 1335
		0, -- 1335
		0.5, -- 1335
		"Left", -- 1335
		0.8, -- 1335
		0.94, -- 1335
		0.08 -- 1335
	) -- 1335
	local goX = infoX -- 1337
	local goY = winY + 26 -- 1338
	local goW = 220 -- 1339
	local goH = 42 -- 1340
	local goBox = Rect(goX, goY, goW, goH) -- 1341
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 1342
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1343
	drawSilkRibbon( -- 1344
		uiDraw, -- 1344
		uiArt, -- 1344
		"chap_go_rib", -- 1344
		goX + 106, -- 1344
		goY + 21, -- 1344
		250, -- 1344
		40, -- 1344
		goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 1344
		(goHover and 0.68 or 0.46) * breathe, -- 1344
		0 -- 1344
	) -- 1344
	drawHairline( -- 1345
		uiInkDraw, -- 1345
		uiArt, -- 1345
		"chap_go_line", -- 1345
		goX + 94, -- 1345
		goY + 3, -- 1345
		196, -- 1345
		PALETTE.silkLine, -- 1345
		goHover and 0.68 or 0.4, -- 1345
		false, -- 1345
		2 -- 1345
	) -- 1345
	drawBlossomDot( -- 1346
		uiInkDraw, -- 1346
		uiArt, -- 1346
		"chap_go_dot", -- 1346
		goX + 14, -- 1346
		goY + 21, -- 1346
		14, -- 1346
		PALETTE.rouge, -- 1346
		0.96, -- 1346
		4 -- 1346
	) -- 1346
	texts:put( -- 1347
		"md", -- 1347
		"入此卷章", -- 1347
		goX + 34, -- 1347
		goY + 21, -- 1347
		toColor(PALETTE.textBright), -- 1347
		0, -- 1347
		0.5, -- 1347
		"Left", -- 1347
		3.8, -- 1347
		1, -- 1347
		0.1 -- 1347
	) -- 1347
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 1348
	texts:put( -- 1349
		"xs", -- 1349
		chapConfirmTag, -- 1349
		goX + 156, -- 1349
		goY + 21, -- 1349
		toColor(PALETTE.textDim), -- 1349
		0, -- 1349
		0.5, -- 1349
		"Left", -- 1349
		1, -- 1349
		0.82, -- 1349
		0.08 -- 1349
	) -- 1349
	local veilCenterY = splitTrack and trackY - rowGap * 0.5 or trackY + 6 -- 1351
	local veilH = splitTrack and 156 or 126 -- 1352
	drawSilkVeil( -- 1353
		uiDraw, -- 1353
		uiArt, -- 1353
		"chap_track_veil", -- 1353
		w * 0.5, -- 1353
		veilCenterY, -- 1353
		w - marginX * 1.1, -- 1353
		veilH, -- 1353
		PALETTE.inkWash, -- 1353
		0.72, -- 1353
		-2 -- 1353
	) -- 1353
	drawMistCurve( -- 1354
		uiArt, -- 1354
		"chap_track_mist", -- 1354
		w * 0.5, -- 1354
		trackY, -- 1354
		trackX1 - trackX0 + 160, -- 1354
		74, -- 1354
		PALETTE.inkMist, -- 1354
		0.62, -- 1354
		-1 -- 1354
	) -- 1354
	uiInkDraw:drawSegment( -- 1355
		Vec2(trackX0, trackY), -- 1355
		Vec2(trackX1, trackY), -- 1355
		0.9, -- 1355
		toColor(PALETTE.silkDim, 145) -- 1355
	) -- 1355
	if splitTrack then -- 1355
		local lastX = trackX0 + (#CHAPTERS - perRow - 1) * stepX -- 1358
		uiInkDraw:drawSegment( -- 1359
			Vec2(trackX0, trackY - rowGap), -- 1359
			Vec2(lastX, trackY - rowGap), -- 1359
			0.9, -- 1359
			toColor(PALETTE.silkDim, 145) -- 1359
		) -- 1359
	else -- 1359
		local midDivX = trackX0 + stepX * 3.5 -- 1361
		uiInkDraw:drawSegment( -- 1362
			Vec2(midDivX, trackY - 12), -- 1362
			Vec2(midDivX, trackY + 12), -- 1362
			0.8, -- 1362
			toColor(PALETTE.silkDim, 120) -- 1362
		) -- 1362
		texts:put( -- 1363
			"xs", -- 1363
			"上卷 · 孤城护童", -- 1363
			trackX0 + stepX * 1.5, -- 1363
			trackY + 52, -- 1363
			toColor(PALETTE.cyan), -- 1363
			0.5, -- 1363
			0.5, -- 1363
			"Center", -- 1363
			2.2, -- 1363
			0.88, -- 1363
			0.08 -- 1363
		) -- 1363
		texts:put( -- 1364
			"xs", -- 1364
			"下卷 · 独赴北塔", -- 1364
			trackX0 + stepX * 5.5, -- 1364
			trackY + 52, -- 1364
			toColor(PALETTE.amber), -- 1364
			0.5, -- 1364
			0.5, -- 1364
			"Center", -- 1364
			2.2, -- 1364
			0.88, -- 1364
			0.08 -- 1364
		) -- 1364
	end -- 1364
	local i = 0 -- 1367
	do -- 1367
		i = 0 -- 1368
		while i < #CHAPTERS do -- 1368
			local box = stationBoxes[i + 1] -- 1369
			local sx = box.x + box.width * 0.5 -- 1370
			local sy = box.y + box.height * 0.5 -- 1371
			local entry = CHAPTERS[i + 1] -- 1372
			local rt = themeOf(entry.room.key) -- 1373
			local entryLineTag = entry.lineTagOverride or rt.lineTag -- 1374
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 1375
			local active = self.chapterSelected == i -- 1376
			local nodeCol = active and PALETTE.rouge or (entryLineTag == "周戍" and PALETTE.cyan or PALETTE.amber) -- 1377
			if active then -- 1377
				fillRadialGlow( -- 1380
					uiGlow, -- 1380
					sx, -- 1380
					sy, -- 1380
					26, -- 1380
					26, -- 1380
					toColor(PALETTE.rouge, 36 * breathe), -- 1380
					Color(182, 58, 56, 0), -- 1380
					12 -- 1380
				) -- 1380
				uiArt:tryPlace( -- 1381
					"ink_enso_fine", -- 1381
					"chap_st_ring_" .. tostring(i), -- 1381
					sx, -- 1381
					sy, -- 1381
					32, -- 1381
					32, -- 1381
					{ -- 1381
						color = toColor(PALETTE.silkLine), -- 1382
						opacity = 0.78, -- 1382
						angle = self.time * 18, -- 1382
						layer = 3 -- 1382
					} -- 1382
				) -- 1382
				drawBlossomDot( -- 1384
					uiInkDraw, -- 1384
					uiArt, -- 1384
					"chap_st_dot_" .. tostring(i), -- 1384
					sx, -- 1384
					sy, -- 1384
					17, -- 1384
					PALETTE.rouge, -- 1384
					0.98, -- 1384
					4 -- 1384
				) -- 1384
			else -- 1384
				uiArt:tryPlace( -- 1386
					"ink_enso_fine", -- 1386
					"chap_st_ring_" .. tostring(i), -- 1386
					sx, -- 1386
					sy, -- 1386
					16, -- 1386
					16, -- 1386
					{ -- 1386
						color = toColor(nodeCol), -- 1387
						opacity = 0.62, -- 1387
						layer = 3 -- 1387
					} -- 1387
				) -- 1387
				drawBlossomDot( -- 1389
					uiInkDraw, -- 1389
					uiArt, -- 1389
					"chap_st_dot_" .. tostring(i), -- 1389
					sx, -- 1389
					sy, -- 1389
					7, -- 1389
					PALETTE.silkLine, -- 1389
					0.72, -- 1389
					4 -- 1389
				) -- 1389
			end -- 1389
			if not splitTrack then -- 1389
				texts:put( -- 1393
					"xs", -- 1393
					rt.numeralZh, -- 1393
					sx, -- 1393
					sy + 25, -- 1393
					toColor(active and PALETTE.crimsonCore or PALETTE.textMid), -- 1393
					0.5, -- 1393
					0.5, -- 1393
					"Center", -- 1393
					0, -- 1393
					active and 1 or 0.88, -- 1393
					0.08 -- 1393
				) -- 1393
			end -- 1393
			texts:put( -- 1395
				"xs", -- 1395
				entryShortName, -- 1395
				sx, -- 1395
				sy - 26, -- 1395
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1395
				0.5, -- 1395
				0.5, -- 1395
				"Center", -- 1395
				1, -- 1395
				active and 1 or 0.84, -- 1395
				0.08 -- 1395
			) -- 1395
			i = i + 1 -- 1368
		end -- 1368
	end -- 1368
	local backX = marginX -- 1398
	local backY = 40 + frame.safe.bottom * 0.45 -- 1399
	local backBox = Rect(backX - 6, backY - 6, 210, 46) -- 1400
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1401
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 1402
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 1403
	drawSilkKeycap( -- 1404
		uiInkDraw, -- 1404
		texts, -- 1404
		backX, -- 1404
		backY + 5, -- 1404
		48, -- 1404
		24, -- 1404
		chapBackTag, -- 1404
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1404
		0.92, -- 1404
		backHover -- 1404
	) -- 1404
	texts:put( -- 1405
		"sm", -- 1405
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 1405
		backX + 60, -- 1405
		backY + 17, -- 1405
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1405
		0, -- 1405
		0.5, -- 1405
		"Left", -- 1405
		1.8, -- 1405
		0.9, -- 1405
		0.08 -- 1405
	) -- 1405
	texts:put( -- 1406
		"xs", -- 1406
		chapFooter, -- 1406
		w - marginX, -- 1406
		backY + 17, -- 1406
		toColor(PALETTE.textDim), -- 1406
		1, -- 1406
		0.5, -- 1406
		"Right", -- 1406
		1.2, -- 1406
		0.75, -- 1406
		0.08 -- 1406
	) -- 1406
	if frame.click and backHover then -- 1406
		self:emitSound("back") -- 1409
		return back -- 1410
	end -- 1410
	local ____temp_4 -- 1413
	if frame.mode == "touch" then -- 1413
		____temp_4 = hitStation >= 0 and hitStation == prevSelected -- 1414
	else -- 1414
		____temp_4 = hitStation >= 0 -- 1415
	end -- 1415
	local stationConfirmed = ____temp_4 -- 1413
	if keys.confirm or frame.click and (stationConfirmed or winHover or goHover) then -- 1413
		self:emitSound("start") -- 1417
		return {type = "jump", roomIndex = CHAPTERS[self.chapterSelected + 1].roomIndex, route = CHAPTERS[self.chapterSelected + 1].route} -- 1418
	end -- 1418
	return {type = "none"} -- 1424
end -- 1220
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 1428
	if backLabel == nil then -- 1428
		backLabel = "返回标题" -- 1437
	end -- 1437
	local target = getActiveTarget() -- 1439
	local tabs = target.controlsGuideTabs -- 1440
	local hasMultipleTabs = #tabs > 1 -- 1441
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 1441
		tabs, -- 1442
		function(____, t) return t.mode == self.controlsTab end -- 1442
	) < 0 then -- 1442
		self.controlsTab = __TS__ArrayFindIndex( -- 1443
			tabs, -- 1443
			function(____, t) return t.mode == frame.mode end -- 1443
		) >= 0 and frame.mode or tabs[1].mode -- 1443
	end -- 1443
	local marginX = math.max( -- 1445
		96, -- 1445
		56 + math.max(frame.safe.left, frame.safe.right) -- 1445
	) -- 1445
	local tabW = 92 -- 1446
	local tabH = 28 -- 1447
	local tabGap = 10 -- 1448
	local tabBoxes = {} -- 1449
	local hitTab = -1 -- 1450
	if hasMultipleTabs then -- 1450
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 1452
		local tabY = h - 82 - frame.safe.top * 0.35 -- 1453
		local k = 0 -- 1454
		do -- 1454
			k = 0 -- 1455
			while k < #tabs do -- 1455
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 1456
				k = k + 1 -- 1455
			end -- 1455
		end -- 1455
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 1458
		if frame.click and hitTab >= 0 then -- 1458
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 1458
				self:emitSound("toggle") -- 1461
			end -- 1461
			self.controlsTab = tabs[hitTab + 1].mode -- 1463
			self.controlsTabManual = true -- 1464
		elseif frame.keys.left or frame.prevTab then -- 1464
			local cur = __TS__ArrayFindIndex( -- 1466
				tabs, -- 1466
				function(____, t) return t.mode == self.controlsTab end -- 1466
			) -- 1466
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 1467
			self.controlsTabManual = true -- 1468
			self:emitSound("toggle") -- 1469
		elseif frame.keys.right or frame.nextTab then -- 1469
			local cur = __TS__ArrayFindIndex( -- 1471
				tabs, -- 1471
				function(____, t) return t.mode == self.controlsTab end -- 1471
			) -- 1471
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 1472
			self.controlsTabManual = true -- 1473
			self:emitSound("toggle") -- 1474
		end -- 1474
	end -- 1474
	local backX = marginX -- 1478
	local backY = 40 + frame.safe.bottom * 0.45 -- 1479
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 1480
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 1481
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 1481
		self:emitSound("back") -- 1483
		return {type = "backTitle"} -- 1484
	end -- 1484
	uiDraw:drawRect( -- 1486
		Rect(0, 0, w, h), -- 1486
		Color(10, 12, 19, 204) -- 1486
	) -- 1486
	local guide = target:controlsGuideRows(self.controlsTab) -- 1488
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 1489
	texts:put( -- 1490
		"banner", -- 1490
		"执器要诀", -- 1490
		marginX, -- 1490
		topHeadY, -- 1490
		toColor(PALETTE.textBright), -- 1490
		0, -- 1490
		0.5, -- 1490
		"Left", -- 1490
		4.5, -- 1490
		0.96, -- 1490
		0.1 -- 1490
	) -- 1490
	texts:put( -- 1491
		"xs", -- 1491
		guide.subtitle, -- 1491
		marginX + 196, -- 1491
		topHeadY - 4, -- 1491
		toColor(PALETTE.textDim), -- 1491
		0, -- 1491
		0.5, -- 1491
		"Left", -- 1491
		1.8, -- 1491
		0.85, -- 1491
		0.08 -- 1491
	) -- 1491
	drawHairline( -- 1492
		uiInkDraw, -- 1492
		uiArt, -- 1492
		"ctrl_top_line", -- 1492
		w * 0.5, -- 1492
		topHeadY - 34, -- 1492
		w - marginX * 2, -- 1492
		PALETTE.silkDim, -- 1492
		0.6, -- 1492
		true, -- 1492
		2 -- 1492
	) -- 1492
	if hasMultipleTabs then -- 1492
		local ti = 0 -- 1495
		do -- 1495
			ti = 0 -- 1496
			while ti < #tabBoxes do -- 1496
				local tb = tabBoxes[ti + 1] -- 1497
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 1498
				local hoverTab = hitTab == ti -- 1499
				uiInkDraw:drawRect( -- 1500
					tb, -- 1501
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 1502
					0.9, -- 1503
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 1504
				) -- 1504
				texts:put( -- 1506
					"xs", -- 1507
					tabs[ti + 1].label, -- 1508
					tb.x + tb.width * 0.5, -- 1509
					tb.y + tb.height * 0.5, -- 1510
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 1511
					0.5, -- 1512
					0.5, -- 1513
					"Center", -- 1514
					0.8, -- 1515
					activeTab and 0.98 or 0.82, -- 1516
					0.08 -- 1517
				) -- 1517
				ti = ti + 1 -- 1496
			end -- 1496
		end -- 1496
	end -- 1496
	local extraH = math.max(0, h - 720) -- 1522
	local areaY = 114 + frame.safe.bottom * 0.4 -- 1523
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 1524
	drawFiligreeCorners( -- 1525
		uiInkDraw, -- 1525
		uiArt, -- 1525
		"ctrl_outer", -- 1525
		marginX, -- 1525
		areaY, -- 1525
		w - marginX * 2, -- 1525
		areaH, -- 1525
		PALETTE.silkDim, -- 1525
		0.52, -- 1525
		34, -- 1525
		false, -- 1525
		2 -- 1525
	) -- 1525
	local midX = w * 0.5 -- 1527
	uiArt:tryPlace( -- 1528
		"ink_vstream", -- 1528
		"ctrl_mid_stream", -- 1528
		midX, -- 1528
		areaY + areaH * 0.5, -- 1528
		32, -- 1528
		areaH - 18, -- 1528
		{ -- 1528
			color = toColor(PALETTE.silkDim), -- 1529
			opacity = 0.52, -- 1529
			layer = 1 -- 1529
		} -- 1529
	) -- 1529
	drawBlossomDot( -- 1531
		uiInkDraw, -- 1531
		uiArt, -- 1531
		"ctrl_mid_dot", -- 1531
		midX, -- 1531
		areaY + areaH * 0.5, -- 1531
		11, -- 1531
		PALETTE.silkLine, -- 1531
		0.62, -- 1531
		3 -- 1531
	) -- 1531
	local leftColX = marginX + 34 -- 1533
	local colW = midX - leftColX - 42 -- 1534
	local headY = areaY + areaH - 34 -- 1535
	local rowStep = 52 + extraH * 0.08 -- 1536
	drawBlossomDot( -- 1538
		uiInkDraw, -- 1538
		uiArt, -- 1538
		"ctrl_l_dot", -- 1538
		leftColX + 8, -- 1538
		headY, -- 1538
		12, -- 1538
		PALETTE.cyan, -- 1538
		0.88, -- 1538
		3 -- 1538
	) -- 1538
	texts:put( -- 1539
		"md", -- 1539
		"周戍 · 护送与交锋", -- 1539
		leftColX + 26, -- 1539
		headY, -- 1539
		toColor(PALETTE.cyanCore), -- 1539
		0, -- 1539
		0.5, -- 1539
		"Left", -- 1539
		2.4, -- 1539
		0.98, -- 1539
		0.08 -- 1539
	) -- 1539
	drawHairline( -- 1540
		uiInkDraw, -- 1540
		uiArt, -- 1540
		"ctrl_l_line", -- 1540
		leftColX + colW * 0.5, -- 1540
		headY - 24, -- 1540
		colW, -- 1540
		PALETTE.cyanDim, -- 1540
		0.58, -- 1540
		false, -- 1540
		2 -- 1540
	) -- 1540
	local i = 0 -- 1542
	local keycapW = 160 -- 1543
	do -- 1543
		i = 0 -- 1544
		while i < #guide.soldierRows do -- 1544
			local ry = headY - 66 - i * rowStep -- 1545
			drawSilkKeycap( -- 1546
				uiInkDraw, -- 1546
				texts, -- 1546
				leftColX + 2, -- 1546
				ry - 13, -- 1546
				keycapW, -- 1546
				26, -- 1546
				guide.soldierRows[i + 1][1], -- 1546
				PALETTE.cyan, -- 1546
				0.92, -- 1546
				false -- 1546
			) -- 1546
			texts:put( -- 1547
				"sm", -- 1547
				guide.soldierRows[i + 1][2], -- 1547
				leftColX + keycapW + 16, -- 1547
				ry, -- 1547
				toColor(PALETTE.textBright), -- 1547
				0, -- 1547
				0.5, -- 1547
				"Left", -- 1547
				0.8, -- 1547
				0.92, -- 1547
				0.08 -- 1547
			) -- 1547
			i = i + 1 -- 1544
		end -- 1544
	end -- 1544
	local rightColX = midX + 44 -- 1550
	drawBlossomDot( -- 1551
		uiInkDraw, -- 1551
		uiArt, -- 1551
		"ctrl_r_dot", -- 1551
		rightColX + 8, -- 1551
		headY, -- 1551
		12, -- 1551
		PALETTE.amber, -- 1551
		0.88, -- 1551
		3 -- 1551
	) -- 1551
	texts:put( -- 1552
		"md", -- 1552
		"小满 · 潜行与寻路", -- 1552
		rightColX + 26, -- 1552
		headY, -- 1552
		toColor(PALETTE.amberCore), -- 1552
		0, -- 1552
		0.5, -- 1552
		"Left", -- 1552
		2.4, -- 1552
		0.98, -- 1552
		0.08 -- 1552
	) -- 1552
	drawHairline( -- 1553
		uiInkDraw, -- 1553
		uiArt, -- 1553
		"ctrl_r_line", -- 1553
		rightColX + colW * 0.5, -- 1553
		headY - 24, -- 1553
		colW, -- 1553
		PALETTE.amberDim, -- 1553
		0.58, -- 1553
		false, -- 1553
		2 -- 1553
	) -- 1553
	do -- 1553
		i = 0 -- 1555
		while i < #guide.childRows do -- 1555
			local ry = headY - 66 - i * rowStep -- 1556
			drawSilkKeycap( -- 1557
				uiInkDraw, -- 1557
				texts, -- 1557
				rightColX + 2, -- 1557
				ry - 13, -- 1557
				keycapW, -- 1557
				26, -- 1557
				guide.childRows[i + 1][1], -- 1557
				PALETTE.amber, -- 1557
				0.92, -- 1557
				false -- 1557
			) -- 1557
			texts:put( -- 1558
				"sm", -- 1558
				guide.childRows[i + 1][2], -- 1558
				rightColX + keycapW + 16, -- 1558
				ry, -- 1558
				toColor(PALETTE.textBright), -- 1558
				0, -- 1558
				0.5, -- 1558
				"Left", -- 1558
				0.8, -- 1558
				0.92, -- 1558
				0.08 -- 1558
			) -- 1558
			i = i + 1 -- 1555
		end -- 1555
	end -- 1555
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 1561
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 1564
	local keyW = frame.mode == "touch" and 76 or 110 -- 1565
	drawSilkKeycap( -- 1566
		uiInkDraw, -- 1566
		texts, -- 1566
		backX, -- 1566
		backY + 5, -- 1566
		keyW, -- 1566
		24, -- 1566
		ctrlBackKey, -- 1566
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1566
		0.92, -- 1566
		backHover -- 1566
	) -- 1566
	texts:put( -- 1567
		"sm", -- 1567
		backLabel, -- 1567
		backX + keyW + 12, -- 1567
		backY + 17, -- 1567
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1567
		0, -- 1567
		0.5, -- 1567
		"Left", -- 1567
		1.8, -- 1567
		0.92, -- 1567
		0.08 -- 1567
	) -- 1567
	texts:put( -- 1568
		"xs", -- 1568
		ctrlRightHint, -- 1568
		w - marginX, -- 1568
		backY + 17, -- 1568
		toColor(PALETTE.textDim), -- 1568
		1, -- 1568
		0.5, -- 1568
		"Right", -- 1568
		1.2, -- 1568
		0.78, -- 1568
		0.08 -- 1568
	) -- 1568
	return {type = "none"} -- 1570
end -- 1428
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1574
	if frame.back then -- 1574
		self:emitSound("back") -- 1586
		return true -- 1587
	end -- 1587
	local target = getActiveTarget() -- 1590
	local rows = target:settingsRows() -- 1591
	local s = input.settings -- 1592
	if self.settingsSelected >= #rows then -- 1592
		self.settingsSelected = 0 -- 1594
	end -- 1594
	uiDraw:drawRect( -- 1597
		Rect(0, 0, w, h), -- 1597
		Color(10, 12, 19, 206) -- 1597
	) -- 1597
	local marginX = math.max( -- 1599
		96, -- 1599
		56 + math.max(frame.safe.left, frame.safe.right) -- 1599
	) -- 1599
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 1600
	texts:put( -- 1601
		"banner", -- 1601
		target:settingsHeaderTitle(), -- 1601
		marginX, -- 1601
		topHeadY, -- 1601
		toColor(PALETTE.textBright), -- 1601
		0, -- 1601
		0.5, -- 1601
		"Left", -- 1601
		4, -- 1601
		0.96, -- 1601
		0.1 -- 1601
	) -- 1601
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 1602
	texts:put( -- 1603
		"xs", -- 1603
		curSummary, -- 1603
		marginX + 224, -- 1603
		topHeadY - 4, -- 1603
		toColor(PALETTE.amberCore), -- 1603
		0, -- 1603
		0.5, -- 1603
		"Left", -- 1603
		1.4, -- 1603
		0.88, -- 1603
		0.08 -- 1603
	) -- 1603
	drawHairline( -- 1604
		uiInkDraw, -- 1604
		uiArt, -- 1604
		"set_top_line", -- 1604
		w * 0.5, -- 1604
		topHeadY - 30, -- 1604
		w - marginX * 2, -- 1604
		PALETTE.silkDim, -- 1604
		0.6, -- 1604
		true, -- 1604
		2 -- 1604
	) -- 1604
	local panelW = math.min(760, w - marginX * 2) -- 1606
	local panelX = (w - panelW) * 0.5 -- 1607
	local rowH = 34 -- 1608
	local rowStep = #rows <= 6 and 48 or 39 -- 1609
	local firstY = topHeadY - 76 -- 1610
	local boxes = {} -- 1612
	local i = 0 -- 1613
	do -- 1613
		i = 0 -- 1614
		while i < #rows do -- 1614
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 1615
			i = i + 1 -- 1614
		end -- 1614
	end -- 1614
	local decMinX = panelX + panelW - 196 -- 1617
	local incMinX = panelX + panelW - 92 -- 1618
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 1619
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 1620
	local prevSetSel = self.settingsSelected -- 1621
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 1622
	if self.settingsSelected ~= prevSetSel then -- 1622
		self:emitSound("hover") -- 1624
	end -- 1624
	local function applyDelta(rowId, delta) -- 1627
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 1628
		if res == "back" then -- 1628
			self:emitSound("back") -- 1630
			return true -- 1631
		end -- 1631
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 1631
			self:onAudioSettingsChanged(input) -- 1634
		end -- 1634
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 1634
			self:onAssistSettingsChanged(input) -- 1637
		end -- 1637
		if res == "display" then -- 1637
			if self.onToggleFullscreen ~= nil then -- 1637
				self:onToggleFullscreen() -- 1641
			elseif canToggleFullscreen() then -- 1641
				do -- 1641
					pcall(function() -- 1641
						App.fullScreen = not App.fullScreen -- 1644
					end) -- 1644
				end -- 1644
			end -- 1644
		end -- 1644
		if res ~= "none" then -- 1644
			self:emitSound("toggle") -- 1651
		end -- 1651
		return false -- 1653
	end -- 1627
	do -- 1627
		i = 0 -- 1656
		while i < #rows do -- 1656
			local row = rows[i + 1] -- 1657
			local box = boxes[i + 1] -- 1658
			local cy = box.y + box.height * 0.5 -- 1659
			local active = self.settingsSelected == i -- 1660
			if active then -- 1660
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1663
				drawSilkRibbon( -- 1664
					uiDraw, -- 1664
					uiArt, -- 1664
					"set_rib_" .. tostring(i), -- 1664
					panelX + panelW * 0.5, -- 1664
					cy, -- 1664
					panelW + 24, -- 1664
					rowH, -- 1664
					PALETTE.rougeSoft, -- 1664
					0.48 * breathe, -- 1664
					0 -- 1664
				) -- 1664
				drawHairline( -- 1665
					uiInkDraw, -- 1665
					uiArt, -- 1665
					"set_line_" .. tostring(i), -- 1665
					panelX + panelW * 0.5, -- 1665
					box.y + 3, -- 1665
					panelW - 24, -- 1665
					PALETTE.silkLine, -- 1665
					0.42 * breathe, -- 1665
					false, -- 1665
					2 -- 1665
				) -- 1665
				drawBlossomDot( -- 1666
					uiInkDraw, -- 1666
					uiArt, -- 1666
					"set_dot_" .. tostring(i), -- 1666
					panelX + 18, -- 1666
					cy, -- 1666
					14, -- 1666
					PALETTE.rouge, -- 1666
					0.96, -- 1666
					4 -- 1666
				) -- 1666
				fillRadialGlow( -- 1667
					uiGlow, -- 1667
					panelX + 18, -- 1667
					cy, -- 1667
					20, -- 1667
					14, -- 1667
					toColor(PALETTE.rouge, 24 * breathe), -- 1667
					Color(182, 58, 56, 0), -- 1667
					10 -- 1667
				) -- 1667
			else -- 1667
				drawBlossomDot( -- 1669
					uiInkDraw, -- 1669
					uiArt, -- 1669
					"set_dot_" .. tostring(i), -- 1669
					panelX + 18, -- 1669
					cy, -- 1669
					7, -- 1669
					PALETTE.silkDim, -- 1669
					0.42, -- 1669
					3 -- 1669
				) -- 1669
			end -- 1669
			texts:put( -- 1672
				"sm", -- 1673
				row.title, -- 1674
				panelX + 42, -- 1675
				cy, -- 1676
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1677
				0, -- 1678
				0.5, -- 1679
				"Left", -- 1680
				active and 2.4 or 1.6, -- 1681
				active and 1 or 0.88, -- 1682
				0.08 -- 1683
			) -- 1683
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 1686
			if val ~= "" then -- 1686
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 1688
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 1689
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 1690
				if frame.mode == "touch" then -- 1690
					local decRect = Rect(decMinX, box.y + 4, 38, box.height - 8) -- 1692
					local incRect = Rect(panelX + panelW - 42, box.y + 4, 38, box.height - 8) -- 1693
					uiInkDraw:drawRect( -- 1694
						decRect, -- 1694
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1694
						0.9, -- 1694
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 1694
					) -- 1694
					uiInkDraw:drawRect( -- 1695
						incRect, -- 1695
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 1695
						0.9, -- 1695
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 1695
					) -- 1695
					texts:put( -- 1696
						"sm", -- 1696
						"-", -- 1696
						decRect.x + decRect.width * 0.5, -- 1696
						cy, -- 1696
						toColor(PALETTE.textBright), -- 1696
						0.5, -- 1696
						0.5, -- 1696
						"Center", -- 1696
						0.4, -- 1696
						0.95, -- 1696
						0.06 -- 1696
					) -- 1696
					texts:put( -- 1697
						"sm", -- 1697
						"+", -- 1697
						incRect.x + incRect.width * 0.5, -- 1697
						cy, -- 1697
						toColor(PALETTE.textBright), -- 1697
						0.5, -- 1697
						0.5, -- 1697
						"Center", -- 1697
						0.4, -- 1697
						0.95, -- 1697
						0.06 -- 1697
					) -- 1697
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 1698
					texts:put( -- 1699
						"sm", -- 1699
						val, -- 1699
						valCenterX, -- 1699
						cy, -- 1699
						toColor(valCol), -- 1699
						0.5, -- 1699
						0.5, -- 1699
						"Center", -- 1699
						0.8, -- 1699
						active and 1 or 0.88, -- 1699
						0.08 -- 1699
					) -- 1699
				else -- 1699
					if hoverDec then -- 1699
						uiInkDraw:drawRect( -- 1702
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 1702
							toColor(PALETTE.rougeSoft, 90), -- 1702
							0.8, -- 1702
							toColor(PALETTE.amberCore, 165) -- 1702
						) -- 1702
					elseif hoverInc then -- 1702
						uiInkDraw:drawRect( -- 1704
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 1704
							toColor(PALETTE.rougeSoft, 90), -- 1704
							0.8, -- 1704
							toColor(PALETTE.amberCore, 165) -- 1704
						) -- 1704
					end -- 1704
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 1706
					texts:put( -- 1707
						"sm", -- 1707
						decorated, -- 1707
						panelX + panelW - 24, -- 1707
						cy, -- 1707
						toColor(valCol), -- 1707
						1, -- 1707
						0.5, -- 1707
						"Right", -- 1707
						1, -- 1707
						active and 1 or 0.86, -- 1707
						0.08 -- 1707
					) -- 1707
				end -- 1707
			end -- 1707
			i = i + 1 -- 1656
		end -- 1656
	end -- 1656
	local backY = 40 + frame.safe.bottom * 0.45 -- 1712
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 1713
	texts:put( -- 1714
		"xs", -- 1714
		hint, -- 1714
		w * 0.5, -- 1714
		backY + 14, -- 1714
		toColor(PALETTE.textDim), -- 1714
		0.5, -- 1714
		0.5, -- 1714
		"Center", -- 1714
		1.2, -- 1714
		0.84, -- 1714
		0.08 -- 1714
	) -- 1714
	if frame.rightClick then -- 1714
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 1714
			self.settingsSelected = hoverRow -- 1718
			applyDelta(rows[hoverRow + 1].id, -1) -- 1719
			self:resetInput() -- 1720
			return false -- 1721
		end -- 1721
		self:emitSound("back") -- 1723
		return true -- 1724
	end -- 1724
	if wheelOnValueRow then -- 1724
		self.settingsSelected = hoverRow -- 1727
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 1728
		self:resetInput() -- 1729
		return false -- 1730
	end -- 1730
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1733
	if hit >= 0 then -- 1733
		self.settingsSelected = hit -- 1735
		local rowId = rows[hit + 1].id -- 1736
		local clickDelta = 2 -- 1737
		if rowId ~= "back" then -- 1737
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 1737
				clickDelta = -1 -- 1740
			elseif frame.pointer.x >= incMinX then -- 1740
				clickDelta = 1 -- 1742
			end -- 1742
		end -- 1742
		if applyDelta(rowId, clickDelta) then -- 1742
			return true -- 1746
		end -- 1746
		self:resetInput() -- 1748
		return false -- 1749
	end -- 1749
	if frame.keys.left or frame.prevTab then -- 1749
		local id = rows[self.settingsSelected + 1].id -- 1752
		if id ~= "back" then -- 1752
			applyDelta(id, -1) -- 1754
			self:resetInput() -- 1755
		end -- 1755
		return false -- 1757
	end -- 1757
	if frame.keys.right or frame.nextTab then -- 1757
		local id = rows[self.settingsSelected + 1].id -- 1760
		if id ~= "back" then -- 1760
			applyDelta(id, 1) -- 1762
			self:resetInput() -- 1763
		end -- 1763
		return false -- 1765
	end -- 1765
	if frame.keys.confirm then -- 1765
		local id = rows[self.settingsSelected + 1].id -- 1768
		if applyDelta(id, 2) then -- 1768
			return true -- 1770
		end -- 1770
		self:resetInput() -- 1772
		return false -- 1773
	end -- 1773
	return false -- 1775
end -- 1574
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 1783
	if assistHintsEnabled == nil then -- 1783
		assistHintsEnabled = true -- 1794
	end -- 1794
	if safeUi == nil then -- 1794
		safeUi = ZERO_SAFE_INSETS -- 1796
	end -- 1796
	if isMaleRoguelike == nil then -- 1796
		isMaleRoguelike = false -- 1797
	end -- 1797
	if showLedgerEntry == nil then -- 1797
		showLedgerEntry = false -- 1798
	end -- 1798
	if canSaveSlots == nil then -- 1798
		canSaveSlots = false -- 1800
	end -- 1800
	self.time = self.time + dt -- 1802
	local frame = self:readFrame(input, uiScale, safeUi) -- 1803
	if self.pauseShowControls then -- 1803
		local ctrlAct = self:drawControls( -- 1806
			frame, -- 1806
			uiDraw, -- 1806
			uiInkDraw, -- 1806
			uiArt, -- 1806
			uiGlow, -- 1806
			texts, -- 1806
			w, -- 1806
			h, -- 1806
			"返回暂停" -- 1806
		) -- 1806
		if ctrlAct.type == "backTitle" then -- 1806
			self.pauseShowControls = false -- 1808
			self:resetInput() -- 1809
		end -- 1809
		return {type = "none"} -- 1811
	end -- 1811
	if self.pauseShowSettings then -- 1811
		if self:drawPauseSettings( -- 1811
			frame, -- 1815
			input, -- 1815
			uiDraw, -- 1815
			uiInkDraw, -- 1815
			uiArt, -- 1815
			uiGlow, -- 1815
			texts, -- 1815
			w, -- 1815
			h -- 1815
		) then -- 1815
			self.pauseShowSettings = false -- 1816
			self:resetInput() -- 1817
		end -- 1817
		return {type = "none"} -- 1819
	end -- 1819
	if self.pauseShowSaves then -- 1819
		local saveAct = self:drawSavesPanel( -- 1823
			frame, -- 1823
			uiDraw, -- 1823
			uiInkDraw, -- 1823
			uiArt, -- 1823
			uiGlow, -- 1823
			texts, -- 1823
			w, -- 1823
			h, -- 1823
			true, -- 1823
			canSaveSlots -- 1823
		) -- 1823
		if saveAct.type == "backPause" then -- 1823
			self.pauseShowSaves = false -- 1825
			self:resetInput() -- 1826
			return {type = "none"} -- 1827
		end -- 1827
		if saveAct.type == "loadSlot" then -- 1827
			self.pauseShowSaves = false -- 1830
			return saveAct -- 1831
		end -- 1831
		return saveAct -- 1833
	end -- 1833
	if frame.back or frame.rightClick then -- 1833
		self.pauseShowControls = false -- 1837
		self.pauseShowSettings = false -- 1838
		self.pauseShowSaves = false -- 1839
		self:emitSound("pauseClose") -- 1840
		return {type = "resume"} -- 1841
	end -- 1841
	local allowFs = canToggleFullscreen() -- 1844
	local allowQuit = canQuitApp() -- 1845
	local pauseItems = __TS__ArrayFilter( -- 1846
		PAUSE_ITEMS, -- 1846
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 1846
	) -- 1846
	if self.pauseSelected >= #pauseItems then -- 1846
		self.pauseSelected = 0 -- 1852
	end -- 1852
	uiDraw:drawRect( -- 1855
		Rect(0, 0, w, h), -- 1855
		Color(8, 10, 16, 102) -- 1855
	) -- 1855
	fillHGradRect( -- 1856
		uiDraw, -- 1856
		0, -- 1856
		0, -- 1856
		w * 0.27 + frame.safe.left, -- 1856
		h, -- 1856
		Color(9, 11, 18, 232), -- 1856
		Color(10, 13, 21, 198) -- 1856
	) -- 1856
	fillHGradRect( -- 1857
		uiDraw, -- 1857
		w * 0.27 + frame.safe.left, -- 1857
		0, -- 1857
		w * 0.21, -- 1857
		h, -- 1857
		Color(10, 13, 21, 198), -- 1857
		Color(10, 13, 21, 0) -- 1857
	) -- 1857
	local menuX = 110 + frame.safe.left * 0.6 -- 1859
	local veryCompact = #pauseItems >= 10 -- 1860
	local compact = #pauseItems > 8 -- 1861
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 1862
	uiArt:tryPlace( -- 1863
		"ink_vstream", -- 1863
		"pause_vstream", -- 1863
		menuX - 32, -- 1863
		h * 0.5, -- 1863
		34, -- 1863
		h * 0.78, -- 1863
		{ -- 1863
			color = toColor(PALETTE.silkDim), -- 1864
			opacity = 0.48, -- 1864
			layer = 1 -- 1864
		} -- 1864
	) -- 1864
	drawMistCurve( -- 1866
		uiArt, -- 1866
		"pause_mist", -- 1866
		menuX + 118, -- 1866
		headY - 8, -- 1866
		290, -- 1866
		72, -- 1866
		PALETTE.jadeMist, -- 1866
		0.2, -- 1866
		-1 -- 1866
	) -- 1866
	texts:put( -- 1868
		"banner", -- 1868
		"暂歇", -- 1868
		menuX + 16, -- 1868
		headY, -- 1868
		toColor(PALETTE.textBright), -- 1868
		0, -- 1868
		0.5, -- 1868
		"Left", -- 1868
		10, -- 1868
		0.98, -- 1868
		0.1 -- 1868
	) -- 1868
	texts:put( -- 1869
		"xs", -- 1869
		"月夜暂驻 · 卷页留痕", -- 1869
		menuX + 18, -- 1869
		headY - 36, -- 1869
		toColor(PALETTE.textDim), -- 1869
		0, -- 1869
		0.5, -- 1869
		"Left", -- 1869
		2, -- 1869
		0.8, -- 1869
		0.08 -- 1869
	) -- 1869
	drawHairline( -- 1870
		uiInkDraw, -- 1870
		uiArt, -- 1870
		"pause_div", -- 1870
		menuX + 124, -- 1870
		headY - 56, -- 1870
		240, -- 1870
		PALETTE.silkDim, -- 1870
		0.58, -- 1870
		true, -- 1870
		2 -- 1870
	) -- 1870
	local rowStep = veryCompact and 37 or (compact and 42 or 46) -- 1872
	local rowH = veryCompact and 32 or (compact and 36 or 38) -- 1873
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 1874
	local boxes = {} -- 1875
	local i = 0 -- 1876
	do -- 1876
		i = 0 -- 1877
		while i < #pauseItems do -- 1877
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 1878
			i = i + 1 -- 1877
		end -- 1877
	end -- 1877
	local prevPauseSel = self.pauseSelected -- 1880
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 1881
	if self.pauseSelected ~= prevPauseSel then -- 1881
		self:emitSound("hover") -- 1883
	end -- 1883
	do -- 1883
		i = 0 -- 1886
		while i < #pauseItems do -- 1886
			local iy = boxes[i + 1].y -- 1887
			local active = self.pauseSelected == i -- 1888
			local cy = iy + rowH * 0.5 -- 1889
			local shiftX = active and 10 or 0 -- 1890
			local item = pauseItems[i + 1] -- 1891
			local label = item.zh -- 1892
			if item.id == "retry" and isMaleRoguelike then -- 1892
				label = "重开本轮护送" -- 1894
			elseif item.id == "assist" then -- 1894
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 1896
			elseif item.id == "fullscreen" then -- 1896
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 1898
			elseif item.id == "settings" then -- 1898
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 1900
			end -- 1900
			if active then -- 1900
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 1904
				drawSilkRibbon( -- 1905
					uiDraw, -- 1905
					uiArt, -- 1905
					"pause_rib_" .. tostring(i), -- 1905
					menuX + 116, -- 1905
					cy, -- 1905
					282, -- 1905
					rowH, -- 1905
					PALETTE.rougeSoft, -- 1905
					0.54 * breathe, -- 1905
					0 -- 1905
				) -- 1905
				drawHairline( -- 1906
					uiInkDraw, -- 1906
					uiArt, -- 1906
					"pause_line_" .. tostring(i), -- 1906
					menuX + 106, -- 1906
					iy + 3, -- 1906
					210, -- 1906
					PALETTE.silkLine, -- 1906
					0.42 * breathe, -- 1906
					false, -- 1906
					2 -- 1906
				) -- 1906
				drawBlossomDot( -- 1907
					uiInkDraw, -- 1907
					uiArt, -- 1907
					"pause_dot_" .. tostring(i), -- 1907
					menuX + 12, -- 1907
					cy, -- 1907
					15, -- 1907
					PALETTE.rouge, -- 1907
					0.96, -- 1907
					4 -- 1907
				) -- 1907
				fillRadialGlow( -- 1908
					uiGlow, -- 1908
					menuX + 12, -- 1908
					cy, -- 1908
					22, -- 1908
					16, -- 1908
					toColor(PALETTE.rouge, 26 * breathe), -- 1908
					Color(182, 58, 56, 0), -- 1908
					10 -- 1908
				) -- 1908
			else -- 1908
				drawBlossomDot( -- 1910
					uiInkDraw, -- 1910
					uiArt, -- 1910
					"pause_dot_" .. tostring(i), -- 1910
					menuX + 12, -- 1910
					cy, -- 1910
					8, -- 1910
					PALETTE.silkDim, -- 1910
					0.4, -- 1910
					3 -- 1910
				) -- 1910
			end -- 1910
			texts:put( -- 1913
				compact and "sm" or "md", -- 1914
				label, -- 1915
				menuX + 32 + shiftX, -- 1916
				cy, -- 1917
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1918
				0, -- 1919
				0.5, -- 1920
				"Left", -- 1921
				active and 3.4 or 2.2, -- 1922
				active and 1 or 0.88, -- 1923
				0.1 -- 1924
			) -- 1924
			i = i + 1 -- 1886
		end -- 1886
	end -- 1886
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 1928
	texts:put( -- 1929
		"xs", -- 1929
		pauseFooter, -- 1929
		menuX + 12, -- 1929
		38 + frame.safe.bottom * 0.4, -- 1929
		toColor(PALETTE.textDim), -- 1929
		0, -- 1929
		0.5, -- 1929
		"Left", -- 1929
		1.2, -- 1929
		0.86, -- 1929
		0.08 -- 1929
	) -- 1929
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1931
	if hit >= 0 or frame.keys.confirm then -- 1931
		local idx = hit >= 0 and hit or self.pauseSelected -- 1933
		local id = pauseItems[idx + 1].id -- 1934
		if id == "controls" then -- 1934
			self.pauseShowControls = true -- 1936
			self:emitSound("confirm") -- 1937
			self:resetInput() -- 1938
			return {type = "none"} -- 1939
		end -- 1939
		if id == "settings" then -- 1939
			self:openPauseSettings() -- 1942
			self:emitSound("confirm") -- 1943
			return {type = "none"} -- 1944
		end -- 1944
		if id == "saves" then -- 1944
			self:openSaves(true) -- 1947
			self:emitSound("confirm") -- 1948
			return {type = "none"} -- 1949
		end -- 1949
		if id == "ledger" then -- 1949
			if onOpenLedger ~= nil then -- 1949
				onOpenLedger() -- 1953
			end -- 1953
			self.pauseShowControls = false -- 1955
			self.pauseShowSettings = false -- 1956
			self:emitSound("confirm") -- 1957
			return {type = "resume"} -- 1958
		end -- 1958
		if id == "assist" then -- 1958
			if onToggleAssist ~= nil then -- 1958
				onToggleAssist() -- 1962
			end -- 1962
			self:emitSound("toggle") -- 1964
			self:resetInput() -- 1965
			return {type = "none"} -- 1966
		end -- 1966
		if id == "fullscreen" then -- 1966
			self:emitSound("toggle") -- 1969
			self:resetInput() -- 1970
			return {type = "toggleFullscreen"} -- 1971
		end -- 1971
		self.pauseShowControls = false -- 1973
		self.pauseShowSettings = false -- 1974
		if id == "resume" then -- 1974
			self:emitSound("pauseClose") -- 1975
			return {type = "resume"} -- 1975
		end -- 1975
		if id == "retry" then -- 1975
			self:emitSound("confirm") -- 1976
			return {type = "retry"} -- 1976
		end -- 1976
		if id == "chapters" then -- 1976
			self:emitSound("confirm") -- 1977
			return {type = "openChapters"} -- 1977
		end -- 1977
		if id == "quit" then -- 1977
			self:emitSound("back") -- 1978
			return {type = "quit"} -- 1978
		end -- 1978
		self:emitSound("back") -- 1979
		return {type = "toTitle"} -- 1980
	end -- 1980
	return {type = "none"} -- 1982
end -- 1783
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1989
	if frame.back or frame.rightClick then -- 1989
		self:emitSound("back") -- 2000
		return {type = "backTitle"} -- 2001
	end -- 2001
	uiDraw:drawRect( -- 2005
		Rect(0, 0, w, h), -- 2005
		Color(7, 9, 15, 214) -- 2005
	) -- 2005
	local cx = w * 0.5 -- 2006
	local reunion = self.epilogueEnding == "reunion" -- 2007
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2008
	drawMistCurve( -- 2009
		uiArt, -- 2009
		"ep_mist", -- 2009
		cx, -- 2009
		h * 0.62, -- 2009
		620, -- 2009
		120, -- 2009
		accentCol, -- 2009
		0.2, -- 2009
		0 -- 2009
	) -- 2009
	fillRadialGlow( -- 2010
		uiGlow, -- 2010
		cx, -- 2010
		h * 0.68, -- 2010
		220, -- 2010
		140, -- 2010
		toColor(accentCol, 28), -- 2010
		Color(10, 14, 22, 0), -- 2010
		18 -- 2010
	) -- 2010
	local titleY = h * 0.72 -- 2013
	texts:put( -- 2014
		"title", -- 2014
		"向西守望", -- 2014
		cx - 18, -- 2014
		titleY, -- 2014
		toColor(PALETTE.textBright), -- 2014
		0.5, -- 2014
		0.5, -- 2014
		"Center", -- 2014
		12, -- 2014
		0.98, -- 2014
		0.12 -- 2014
	) -- 2014
	drawLoneSeal( -- 2015
		uiInkDraw, -- 2015
		uiArt, -- 2015
		texts, -- 2015
		"ep_seal", -- 2015
		cx + 148, -- 2015
		titleY - 2, -- 2015
		24, -- 2015
		46, -- 2015
		"守", -- 2015
		"望", -- 2015
		PALETTE.sealRed, -- 2015
		PALETTE.sealText, -- 2015
		0.94, -- 2015
		4 -- 2015
	) -- 2015
	drawHairline( -- 2016
		uiInkDraw, -- 2016
		uiArt, -- 2016
		"ep_div", -- 2016
		cx, -- 2016
		titleY - 46, -- 2016
		360, -- 2016
		PALETTE.silkDim, -- 2016
		0.62, -- 2016
		true, -- 2016
		2 -- 2016
	) -- 2016
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2018
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2019
	texts:put( -- 2022
		"md", -- 2022
		endingTitle, -- 2022
		cx, -- 2022
		titleY - 76, -- 2022
		toColor(PALETTE.amberCore), -- 2022
		0.5, -- 2022
		0.5, -- 2022
		"Center", -- 2022
		3.2, -- 2022
		0.96, -- 2022
		0.08 -- 2022
	) -- 2022
	texts:put( -- 2023
		"sm", -- 2023
		verse, -- 2023
		cx, -- 2023
		titleY - 114, -- 2023
		toColor(PALETTE.textMid), -- 2023
		0.5, -- 2023
		0.5, -- 2023
		"Center", -- 2023
		1, -- 2023
		0.92, -- 2023
		0.08 -- 2023
	) -- 2023
	if self.epilogueBothCleared then -- 2023
		drawSilkVeil( -- 2026
			uiDraw, -- 2026
			uiArt, -- 2026
			"ep_well_veil", -- 2026
			cx, -- 2026
			titleY - 152, -- 2026
			560, -- 2026
			30, -- 2026
			PALETTE.inkWarm, -- 2026
			0.68, -- 2026
			0 -- 2026
		) -- 2026
		texts:put( -- 2027
			"xs", -- 2027
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2027
			cx, -- 2027
			titleY - 152, -- 2027
			toColor(PALETTE.cyanCore), -- 2027
			0.5, -- 2027
			0.5, -- 2027
			"Center", -- 2027
			1, -- 2027
			0.9, -- 2027
			0.08 -- 2027
		) -- 2027
	end -- 2027
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2030
	local btnW = 286 -- 2035
	local btnH = 44 -- 2036
	local gap = 14 -- 2037
	local baseY = math.max(150, h * 0.34) -- 2038
	local boxes = {} -- 2039
	local i = 0 -- 2040
	do -- 2040
		i = 0 -- 2041
		while i < #items do -- 2041
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2042
			i = i + 1 -- 2041
		end -- 2041
	end -- 2041
	local prevEpSel = self.epilogueSelected -- 2044
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2045
	if self.epilogueSelected ~= prevEpSel then -- 2045
		self:emitSound("hover") -- 2047
	end -- 2047
	do -- 2047
		i = 0 -- 2050
		while i < #items do -- 2050
			local box = boxes[i + 1] -- 2051
			local active = self.epilogueSelected == i -- 2052
			local cy = box.y + box.height * 0.5 -- 2053
			if active then -- 2053
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 2055
				drawSilkRibbon( -- 2056
					uiDraw, -- 2056
					uiArt, -- 2056
					"ep_rib_" .. tostring(i), -- 2056
					cx, -- 2056
					cy, -- 2056
					btnW + 24, -- 2056
					btnH, -- 2056
					PALETTE.rougeSoft, -- 2056
					0.62 * breathe, -- 2056
					0 -- 2056
				) -- 2056
				drawHairline( -- 2057
					uiInkDraw, -- 2057
					uiArt, -- 2057
					"ep_line_" .. tostring(i), -- 2057
					cx, -- 2057
					box.y + 3, -- 2057
					btnW - 44, -- 2057
					PALETTE.silkLine, -- 2057
					0.48 * breathe, -- 2057
					false, -- 2057
					2 -- 2057
				) -- 2057
				drawBlossomDot( -- 2058
					uiInkDraw, -- 2058
					uiArt, -- 2058
					"ep_dot_" .. tostring(i), -- 2058
					box.x + 22, -- 2058
					cy, -- 2058
					13, -- 2058
					PALETTE.rouge, -- 2058
					0.96, -- 2058
					4 -- 2058
				) -- 2058
			else -- 2058
				drawSilkVeil( -- 2060
					uiDraw, -- 2060
					uiArt, -- 2060
					"ep_idle_" .. tostring(i), -- 2060
					cx, -- 2060
					cy, -- 2060
					btnW, -- 2060
					btnH - 2, -- 2060
					PALETTE.inkWash, -- 2060
					0.58, -- 2060
					0 -- 2060
				) -- 2060
				drawBlossomDot( -- 2061
					uiInkDraw, -- 2061
					uiArt, -- 2061
					"ep_dot_" .. tostring(i), -- 2061
					box.x + 22, -- 2061
					cy, -- 2061
					8, -- 2061
					PALETTE.silkDim, -- 2061
					0.42, -- 2061
					3 -- 2061
				) -- 2061
			end -- 2061
			texts:put( -- 2063
				"sm", -- 2064
				items[i + 1].zh, -- 2065
				cx + 6, -- 2066
				cy, -- 2067
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2068
				0.5, -- 2069
				0.5, -- 2070
				"Center", -- 2071
				active and 2.6 or 1.6, -- 2072
				active and 1 or 0.88, -- 2073
				0.08 -- 2074
			) -- 2074
			i = i + 1 -- 2050
		end -- 2050
	end -- 2050
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 2078
	texts:put( -- 2079
		"xs", -- 2079
		footer, -- 2079
		cx, -- 2079
		38 + frame.safe.bottom * 0.4, -- 2079
		toColor(PALETTE.textDim), -- 2079
		0.5, -- 2079
		0.5, -- 2079
		"Center", -- 2079
		1.2, -- 2079
		0.84, -- 2079
		0.08 -- 2079
	) -- 2079
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2081
	if hit >= 0 or frame.keys.confirm then -- 2081
		local idx = hit >= 0 and hit or self.epilogueSelected -- 2083
		local id = items[idx + 1].id -- 2084
		if id == "history" then -- 2084
			self:emitSound("confirm") -- 2085
			return {type = "openHistory"} -- 2085
		end -- 2085
		if id == "replay" then -- 2085
			self:emitSound("start") -- 2086
			return {type = "replayStory"} -- 2086
		end -- 2086
		self:emitSound("back") -- 2087
		return {type = "backTitle"} -- 2088
	end -- 2088
	return {type = "none"} -- 2090
end -- 1989
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2097
	if frame.back or frame.rightClick then -- 2097
		self:emitSound("back") -- 2108
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2109
	end -- 2109
	local total = #HISTORY_CARDS -- 2112
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 then -- 2112
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2114
		self:emitSound("toggle") -- 2115
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 then -- 2115
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2117
		self:emitSound("toggle") -- 2118
	end -- 2118
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 2120
	uiDraw:drawRect( -- 2122
		Rect(0, 0, w, h), -- 2122
		Color(7, 9, 15, 206) -- 2122
	) -- 2122
	local cx = w * 0.5 -- 2123
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 2124
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 2125
	local px = cx - pageW * 0.5 -- 2126
	local py = (h - pageH) * 0.5 + 14 -- 2127
	local midY = py + pageH * 0.5 -- 2128
	uiArt:tryPlace( -- 2130
		"ink_frame_mask", -- 2130
		"hist_shadow", -- 2130
		cx, -- 2130
		midY - 6, -- 2130
		pageW + 52, -- 2130
		pageH + 46, -- 2130
		{ -- 2130
			color = toColor(PALETTE.voidDark), -- 2131
			opacity = 0.84, -- 2131
			layer = -1 -- 2131
		} -- 2131
	) -- 2131
	if not uiArt:tryPlace( -- 2131
		"ink_song_paper", -- 2133
		"hist_paper", -- 2133
		cx, -- 2133
		midY, -- 2133
		pageW, -- 2133
		pageH, -- 2133
		{opacity = 0.98, layer = 1} -- 2133
	) then -- 2133
		uiDraw:drawRect( -- 2134
			Rect(px, py, pageW, pageH), -- 2134
			toColor(PALETTE.xuanPaper, 248), -- 2134
			1, -- 2134
			toColor(PALETTE.silkDim, 180) -- 2134
		) -- 2134
	end -- 2134
	fillRadialGlow( -- 2136
		uiGlow, -- 2136
		cx, -- 2136
		midY + 40, -- 2136
		260, -- 2136
		140, -- 2136
		Color(236, 224, 202, 16), -- 2136
		Color(236, 224, 202, 0), -- 2136
		14 -- 2136
	) -- 2136
	local inX = px + 42 -- 2139
	local inY = py + 32 -- 2140
	local inW = pageW - 84 -- 2141
	local inH = pageH - 64 -- 2142
	local redSilk = toColor(PALETTE.rouge, 118) -- 2143
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 2144
	uiInkDraw:drawRect( -- 2145
		Rect(inX, inY, inW, inH), -- 2145
		Color(0, 0, 0, 0), -- 2145
		0.95, -- 2145
		redSilk -- 2145
	) -- 2145
	uiInkDraw:drawRect( -- 2146
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 2146
		Color(0, 0, 0, 0), -- 2146
		0.55, -- 2146
		redSilkFaint -- 2146
	) -- 2146
	local headY = inY + inH - 30 -- 2149
	texts:put( -- 2150
		"md", -- 2150
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 2150
		inX + 20, -- 2150
		headY, -- 2150
		toColor(PALETTE.xuanInk), -- 2150
		0, -- 2150
		0.5, -- 2150
		"Left", -- 2150
		2, -- 2150
		0.96, -- 2150
		0 -- 2150
	) -- 2150
	texts:put( -- 2151
		"xs", -- 2151
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 2151
		inX + inW - 20, -- 2151
		headY, -- 2151
		toColor(PALETTE.rouge), -- 2151
		1, -- 2151
		0.5, -- 2151
		"Right", -- 2151
		1.8, -- 2151
		0.88, -- 2151
		0 -- 2151
	) -- 2151
	uiInkDraw:drawSegment( -- 2152
		Vec2(inX + 14, headY - 22), -- 2152
		Vec2(inX + inW - 14, headY - 22), -- 2152
		0.85, -- 2152
		redSilk -- 2152
	) -- 2152
	texts:put( -- 2155
		"xs", -- 2155
		card.subtitle, -- 2155
		inX + 20, -- 2155
		headY - 42, -- 2155
		toColor(PALETTE.xuanInkSub), -- 2155
		0, -- 2155
		0.5, -- 2155
		"Left", -- 2155
		1.4, -- 2155
		0.86, -- 2155
		0 -- 2155
	) -- 2155
	local function wrapZh(src, maxUnits) -- 2158
		local out = {} -- 2159
		local buf = "" -- 2160
		local units = 0 -- 2161
		local ci = 0 -- 2162
		while ci < #src do -- 2162
			local b = __TS__StringCharCodeAt(src, ci) -- 2164
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 2165
			local ch = __TS__StringSlice(src, ci, ci + step) -- 2166
			local u = b < 128 and 0.56 or 1.02 -- 2167
			if units + u > maxUnits and buf ~= "" then -- 2167
				out[#out + 1] = buf -- 2169
				buf = ch -- 2170
				units = u -- 2171
			else -- 2171
				buf = buf .. ch -- 2173
				units = units + u -- 2174
			end -- 2174
			ci = ci + step -- 2176
		end -- 2176
		if buf ~= "" then -- 2176
			out[#out + 1] = buf -- 2179
		end -- 2179
		return out -- 2181
	end -- 2158
	local charsPerLine = math.max( -- 2184
		24, -- 2184
		math.floor((inW - 44) / 20) -- 2184
	) -- 2184
	local cursorY = headY - 76 -- 2185
	local pi = 0 -- 2186
	do -- 2186
		pi = 0 -- 2187
		while pi < #card.paragraphs do -- 2187
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 2188
			local li = 0 -- 2189
			do -- 2189
				li = 0 -- 2190
				while li < #lines do -- 2190
					texts:put( -- 2191
						"sm", -- 2191
						lines[li + 1], -- 2191
						inX + 22, -- 2191
						cursorY, -- 2191
						toColor(PALETTE.xuanInk), -- 2191
						0, -- 2191
						0.5, -- 2191
						"Left", -- 2191
						0.6, -- 2191
						0.94, -- 2191
						0 -- 2191
					) -- 2191
					cursorY = cursorY - 30 -- 2192
					li = li + 1 -- 2190
				end -- 2190
			end -- 2190
			cursorY = cursorY - 12 -- 2194
			pi = pi + 1 -- 2187
		end -- 2187
	end -- 2187
	local footY = inY + 26 -- 2198
	uiInkDraw:drawSegment( -- 2199
		Vec2(inX + 14, footY + 20), -- 2199
		Vec2(inX + inW - 14, footY + 20), -- 2199
		0.6, -- 2199
		redSilkFaint -- 2199
	) -- 2199
	texts:put( -- 2200
		"xs", -- 2200
		card.footnote, -- 2200
		inX + 20, -- 2200
		footY, -- 2200
		toColor(PALETTE.xuanInkSub), -- 2200
		0, -- 2200
		0.5, -- 2200
		"Left", -- 2200
		0.4, -- 2200
		0.84, -- 2200
		0 -- 2200
	) -- 2200
	local navY = math.max(30, py - 48) -- 2203
	local prevBox = Rect(cx - 290, navY, 132, 34) -- 2204
	local nextBox = Rect(cx + 158, navY, 132, 34) -- 2205
	local backBox = Rect(cx - 88, navY, 176, 34) -- 2206
	local function drawNavBtn(box, tag, label) -- 2208
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 2209
		drawSilkVeil( -- 2210
			uiDraw, -- 2210
			uiArt, -- 2210
			"hist_btn_" .. tag, -- 2210
			box.x + box.width * 0.5, -- 2210
			box.y + box.height * 0.5, -- 2210
			box.width, -- 2210
			box.height, -- 2210
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 2210
			hover and 0.86 or 0.72, -- 2210
			2 -- 2210
		) -- 2210
		texts:put( -- 2211
			"xs", -- 2211
			label, -- 2211
			box.x + box.width * 0.5, -- 2211
			box.y + box.height * 0.5, -- 2211
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 2211
			0.5, -- 2211
			0.5, -- 2211
			"Center", -- 2211
			1.4, -- 2211
			0.94, -- 2211
			0.08 -- 2211
		) -- 2211
		return hover and frame.click -- 2212
	end -- 2208
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 2208
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 2216
		self:emitSound("toggle") -- 2217
	end -- 2217
	if drawNavBtn(nextBox, "next", "下一篇") then -- 2217
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 2220
		self:emitSound("toggle") -- 2221
	end -- 2221
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 2221
		self:emitSound("back") -- 2224
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2225
	end -- 2225
	if frame.keys.confirm then -- 2225
		if self.historyCardIndex + 1 < total then -- 2225
			self.historyCardIndex = self.historyCardIndex + 1 -- 2230
			self:emitSound("toggle") -- 2231
		else -- 2231
			self:emitSound("back") -- 2233
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 2234
		end -- 2234
	end -- 2234
	return {type = "none"} -- 2237
end -- 2097
return ____exports -- 2097