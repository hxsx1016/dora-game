-- [ts]: touch_hud_portrait.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local Rect = ____Dora.Rect -- 7
local Vec2 = ____Dora.Vec2 -- 7
local ____theme = require("Script.watch.fe.theme") -- 12
local PALETTE = ____theme.PALETTE -- 12
local drawDiamond = ____theme.drawDiamond -- 12
local fillVGradRect = ____theme.fillVGradRect -- 12
local toColor = ____theme.toColor -- 12
local function clamp(v, lo, hi) -- 14
	return v < lo and lo or (v > hi and hi or v) -- 15
end -- 14
--- 竖屏操控台可见高度（dp）：新全屏布局用「操控台顶边−底安全区」，紧凑旧布局沿用 deckH。
local function controlDeckDp(vp) -- 19
	local ps = math.max(0.25, vp.portraitScale) -- 20
	if vp.portraitUi and vp.controlDeckTop > vp.safe.bottom then -- 20
		return math.max(120, (vp.controlDeckTop - vp.safe.bottom) / ps) -- 22
	end -- 22
	return math.max(120, vp.deckH / ps) -- 24
end -- 19
____exports.PORTRAIT_TOUCH_DELEGATE = { -- 84
	computeStickGeom = function(self, vp, ovW, safeL, safeB, sc) -- 85
		local ps = math.max(0.25, vp.portraitScale) -- 86
		local deckH = controlDeckDp(vp) -- 87
		local unitPortrait = clamp( -- 88
			math.min( -- 88
				ovW / 400, -- 88
				math.max(180, deckH) / 340 -- 88
			), -- 88
			0.78, -- 88
			1.25 -- 88
		) -- 88
		local stickMaxR = math.floor(52 * unitPortrait * sc + 0.5) -- 89
		return { -- 90
			unitPortrait = unitPortrait, -- 91
			stickMaxR = stickMaxR, -- 92
			stickDefaultX = safeL + math.max( -- 93
				stickMaxR + 26, -- 93
				math.floor(ovW * 0.24 + 0.5) -- 93
			), -- 93
			stickDefaultY = math.max(safeB + stickMaxR + 24, deckH * 0.52), -- 94
			stickZoneMaxX = ovW * 0.5, -- 95
			stickZoneMaxY = math.max(40, deckH - 8) -- 96
		} -- 96
	end, -- 85
	pushTopButtons = function(self, buttons, vp, ovW, ovH, safeR, gameplayActive, p, isMuted, isFullscreen, allowFullscreen) -- 100
		local ps = math.max(0.25, vp.portraitScale) -- 101
		local bandLayout = vp.isPortrait and vp.topBarH <= 0 -- 102
		if bandLayout and (not gameplayActive or p ~= nil and p.paused) then -- 102
			return -- 105
		end -- 105
		local topBarH = vp.topBarH / ps -- 107
		local safeT = vp.safe.top / ps -- 108
		local barContentH = math.max(32, topBarH - safeT) -- 109
		local bandPillY = ovH - safeT - barContentH * 0.5 -- 112
		if bandLayout and vp.infoBandY1 > vp.infoBandY0 then -- 112
			local bandDesignH = math.min( -- 114
				(vp.infoBandY1 - vp.infoBandY0) / math.max(0.25, vp.uiFullScale), -- 114
				286 -- 114
			) -- 114
			local bandPx = bandDesignH * math.max(0.25, vp.uiFullScale) -- 115
			local contentTop = vp.infoBandY1 - math.max(0, (vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5) -- 116
			bandPillY = contentTop / ps - 26 -- 117
		end -- 117
		local topY = bandLayout and bandPillY or ovH - safeT - barContentH * 0.5 -- 119
		local pillH = bandLayout and 28 or math.min( -- 120
			30, -- 120
			math.max( -- 120
				26, -- 120
				math.floor(barContentH * 0.68 + 0.5) -- 120
			) -- 120
		) -- 120
		local rx = ovW - safeR - 10 -- 121
		if gameplayActive and p ~= nil and not p.paused then -- 121
			local pw = 62 -- 124
			rx = rx - pw -- 125
			buttons[#buttons + 1] = { -- 126
				id = "pause", -- 127
				x = rx + pw * 0.5, -- 128
				y = topY, -- 129
				r = 24, -- 130
				shape = "pill", -- 131
				rect = Rect(rx, topY - pillH * 0.5, pw, pillH), -- 132
				label = "暂歇", -- 133
				accent = "silk", -- 134
				active = false, -- 135
				highlighted = false, -- 136
				progress = 0, -- 137
				dimmed = false -- 138
			} -- 138
			rx = rx - 8 -- 140
		end -- 140
		local mw = 58 -- 143
		rx = rx - mw -- 144
		buttons[#buttons + 1] = { -- 145
			id = "mute", -- 146
			x = rx + mw * 0.5, -- 147
			y = topY, -- 148
			r = 22, -- 149
			shape = "pill", -- 150
			rect = Rect(rx, topY - pillH * 0.5, mw, pillH), -- 151
			label = isMuted and "静音" or "有声", -- 152
			accent = isMuted and "rouge" or "cyan", -- 153
			active = isMuted, -- 154
			highlighted = false, -- 155
			progress = 0, -- 156
			dimmed = false -- 157
		} -- 157
		rx = rx - 8 -- 159
		if allowFullscreen then -- 159
			local fw = 58 -- 162
			rx = rx - fw -- 163
			buttons[#buttons + 1] = { -- 164
				id = "fullscreen", -- 165
				x = rx + fw * 0.5, -- 166
				y = topY, -- 167
				r = 22, -- 168
				shape = "pill", -- 169
				rect = Rect(rx, topY - pillH * 0.5, fw, pillH), -- 170
				label = isFullscreen and "窗口" or "全屏", -- 171
				accent = "silk", -- 172
				active = isFullscreen, -- 173
				highlighted = false, -- 174
				progress = 0, -- 175
				dimmed = false -- 176
			} -- 176
		end -- 176
	end, -- 100
	pushMenuNavButtons = function(self, buttons, vp, ovW, safeL, safeR, safeB) -- 181
		local ps = math.max(0.25, vp.portraitScale) -- 182
		local deckH = controlDeckDp(vp) -- 183
		local cy = math.max(safeB + 84, deckH * 0.5) -- 184
		local leftX = safeL + math.max(82, ovW * 0.25) -- 185
		local step = math.min( -- 186
			56, -- 186
			math.max(44, ovW * 0.13) -- 186
		) -- 186
		local nr = math.min( -- 187
			28, -- 187
			math.max(22, ovW * 0.065) -- 187
		) -- 187
		buttons[#buttons + 1] = { -- 188
			id = "nav_up", -- 188
			x = leftX, -- 188
			y = cy + step, -- 188
			r = nr, -- 188
			label = "上", -- 188
			accent = "silk", -- 188
			active = false, -- 188
			highlighted = false, -- 188
			progress = 0, -- 188
			dimmed = false -- 188
		} -- 188
		buttons[#buttons + 1] = { -- 189
			id = "nav_down", -- 189
			x = leftX, -- 189
			y = cy - step, -- 189
			r = nr, -- 189
			label = "下", -- 189
			accent = "silk", -- 189
			active = false, -- 189
			highlighted = false, -- 189
			progress = 0, -- 189
			dimmed = false -- 189
		} -- 189
		buttons[#buttons + 1] = { -- 190
			id = "nav_left", -- 190
			x = leftX - step, -- 190
			y = cy, -- 190
			r = nr, -- 190
			label = "左", -- 190
			accent = "silk", -- 190
			active = false, -- 190
			highlighted = false, -- 190
			progress = 0, -- 190
			dimmed = false -- 190
		} -- 190
		buttons[#buttons + 1] = { -- 191
			id = "nav_right", -- 191
			x = leftX + step, -- 191
			y = cy, -- 191
			r = nr, -- 191
			label = "右", -- 191
			accent = "silk", -- 191
			active = false, -- 191
			highlighted = false, -- 191
			progress = 0, -- 191
			dimmed = false -- 191
		} -- 191
		local rightX = ovW - safeR - math.max(78, ovW * 0.23) -- 193
		buttons[#buttons + 1] = { -- 194
			id = "nav_confirm", -- 195
			x = rightX, -- 196
			y = cy + 28, -- 197
			r = 28, -- 198
			shape = "pill", -- 199
			rect = Rect(rightX - 50, cy + 6, 100, 44), -- 200
			label = "确认", -- 201
			accent = "rouge", -- 202
			active = false, -- 203
			highlighted = true, -- 204
			progress = 0, -- 205
			dimmed = false -- 206
		} -- 206
		buttons[#buttons + 1] = { -- 208
			id = "nav_back", -- 209
			x = rightX, -- 210
			y = cy - 30, -- 211
			r = 26, -- 212
			shape = "pill", -- 213
			rect = Rect(rightX - 50, cy - 50, 100, 42), -- 214
			label = "返回", -- 215
			accent = "silk", -- 216
			active = false, -- 217
			highlighted = false, -- 218
			progress = 0, -- 219
			dimmed = false -- 220
		} -- 220
	end, -- 181
	pushActionButtons = function(self, buttons, vp, ovW, safeR, safeB, geom, sc, p, isPlayMode, canBottleAim, nearLedge, interactMeta, router) -- 224
		local ps = math.max(0.25, vp.portraitScale) -- 225
		local deckH = controlDeckDp(vp) -- 226
		local u = geom.unitPortrait * sc -- 227
		local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 228
		local bottomY = math.max( -- 229
			safeB + math.floor(68 * u + 0.5), -- 229
			deckH * 0.44 -- 229
		) -- 229
		local bottleCancelCenter = { -- 231
			x = math.floor(ovW * 0.44 + 0.5), -- 232
			y = math.min( -- 233
				deckH - math.floor(34 * u + 0.5), -- 233
				bottomY + math.floor(112 * u + 0.5) -- 233
			), -- 233
			r = math.floor(32 * u + 0.5) -- 234
		} -- 234
		local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 237
		local gateWait = isPlayMode and p.phase == "gate-wait" -- 238
		local inLowCeiling = p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 239
		local fireVis = router:getFireStickVisual() -- 241
		if gateWait then -- 241
			local ____buttons_5 = buttons -- 244
			local ____temp_1 = ovW * 0.5 -- 246
			local ____math_max_result_2 = math.max( -- 247
				safeB + math.floor(78 * u + 0.5), -- 247
				deckH * 0.58 -- 247
			) -- 247
			local ____math_floor_result_3 = math.floor(48 * u + 0.5) -- 248
			local ____interactMeta_label_4 = interactMeta.label -- 249
			local ____temp_0 -- 250
			if interactMeta.subLabel ~= "" then -- 250
				____temp_0 = interactMeta.subLabel -- 250
			else -- 250
				____temp_0 = "按住不放" -- 250
			end -- 250
			____buttons_5[#____buttons_5 + 1] = { -- 244
				id = "interact", -- 245
				x = ____temp_1, -- 246
				y = ____math_max_result_2, -- 247
				r = ____math_floor_result_3, -- 248
				label = ____interactMeta_label_4, -- 249
				subLabel = ____temp_0, -- 250
				accent = "amber", -- 251
				active = router:isButtonHeld("interact"), -- 252
				highlighted = true, -- 253
				progress = interactMeta.progress, -- 254
				dimmed = false -- 255
			} -- 255
		elseif not p.childMode then -- 255
			if not peacefulRoom then -- 255
				buttons[#buttons + 1] = { -- 260
					id = "fire", -- 261
					x = rightX, -- 262
					y = bottomY + math.floor(8 * u + 0.5), -- 263
					r = math.floor(36 * u + 0.5), -- 264
					label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 265
					subLabel = fireVis.dragging and "" or "拖瞄", -- 266
					accent = "rouge", -- 267
					active = router:isButtonHeld("fire"), -- 268
					highlighted = p.reloadPendingEffect ~= "", -- 269
					progress = 0, -- 270
					dimmed = p.gripping -- 271
				} -- 271
				buttons[#buttons + 1] = { -- 273
					id = "cover", -- 274
					x = rightX - math.floor(88 * u + 0.5), -- 275
					y = bottomY + math.floor(62 * u + 0.5), -- 276
					r = math.floor(25 * u + 0.5), -- 277
					label = router.coverToggled and "离掩" or "掩体", -- 278
					accent = "cyan", -- 279
					active = router.coverToggled or p.coverHug, -- 280
					highlighted = p.coverNear and not router.coverToggled, -- 281
					progress = 0, -- 282
					dimmed = not p.coverNear and not router.coverToggled -- 283
				} -- 283
			end -- 283
			if not peacefulRoom or p.phase ~= "tower-end" then -- 283
				buttons[#buttons + 1] = { -- 287
					id = "jump", -- 288
					x = peacefulRoom and rightX or rightX - math.floor(84 * u + 0.5), -- 289
					y = peacefulRoom and bottomY + math.floor(8 * u + 0.5) or bottomY - math.floor(16 * u + 0.5), -- 290
					r = math.floor(28 * u + 0.5), -- 291
					label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 292
					accent = "cyan", -- 293
					active = router:isButtonHeld("jump"), -- 294
					highlighted = nearLedge, -- 295
					progress = 0, -- 296
					dimmed = p.gripping -- 297
				} -- 297
			end -- 297
			buttons[#buttons + 1] = { -- 300
				id = "interact", -- 301
				x = rightX - math.floor(8 * u + 0.5), -- 302
				y = bottomY + math.floor(88 * u + 0.5), -- 303
				r = math.floor(30 * u + 0.5), -- 304
				label = interactMeta.label, -- 305
				subLabel = interactMeta.subLabel, -- 306
				accent = interactMeta.urgent and "rouge" or "amber", -- 307
				active = router:isButtonHeld("interact"), -- 308
				highlighted = interactMeta.available, -- 309
				progress = interactMeta.progress, -- 310
				dimmed = not interactMeta.available -- 311
			} -- 311
			local ____temp_8 = isPlayMode and not peacefulRoom -- 313
			if ____temp_8 then -- 313
				local ____opt_6 = p.room.campaign -- 313
				____temp_8 = (____opt_6 and ____opt_6.reloadPuzzle) == true -- 313
			end -- 313
			if ____temp_8 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 313
				local fw = math.floor(62 * u + 0.5) -- 316
				local fh = math.floor(30 * u + 0.5) -- 317
				local fx = rightX - math.floor(92 * u + 0.5) -- 318
				local fy = math.min( -- 319
					deckH - math.floor(24 * u + 0.5), -- 319
					bottomY + math.floor(120 * u + 0.5) -- 319
				) -- 319
				buttons[#buttons + 1] = { -- 320
					id = "flare", -- 321
					x = fx, -- 322
					y = fy, -- 323
					r = math.floor(22 * u + 0.5), -- 324
					shape = "pill", -- 325
					rect = Rect(fx - fw * 0.5, fy - fh * 0.5, fw, fh), -- 326
					label = "换弹", -- 327
					accent = "amber", -- 328
					active = false, -- 329
					highlighted = false, -- 330
					progress = 0, -- 331
					dimmed = p.gripping -- 332
				} -- 332
			end -- 332
			if isPlayMode and p.archive.artifactOwned then -- 332
				local eq = p.equippedWeapon == "time_shuttler" -- 336
				local aw = math.floor(62 * u + 0.5) -- 337
				local ah = math.floor(30 * u + 0.5) -- 338
				local ax = rightX - math.floor(160 * u + 0.5) -- 339
				local ay = math.min( -- 340
					deckH - math.floor(24 * u + 0.5), -- 340
					bottomY + math.floor(120 * u + 0.5) -- 340
				) -- 340
				buttons[#buttons + 1] = { -- 341
					id = "artifact", -- 342
					x = ax, -- 343
					y = ay, -- 344
					r = math.floor(22 * u + 0.5), -- 345
					shape = "pill", -- 346
					rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 347
					label = eq and "收器" or "穿梭", -- 348
					accent = "amber", -- 349
					active = eq, -- 350
					highlighted = eq, -- 351
					progress = 0, -- 352
					dimmed = false -- 353
				} -- 353
			end -- 353
		else -- 353
			buttons[#buttons + 1] = { -- 358
				id = "jump", -- 359
				x = rightX, -- 360
				y = bottomY + math.floor(8 * u + 0.5), -- 361
				r = math.floor(32 * u + 0.5), -- 362
				label = "跳跃", -- 363
				accent = "amber", -- 364
				active = router:isButtonHeld("jump"), -- 365
				highlighted = false, -- 366
				progress = 0, -- 367
				dimmed = p.gripping or inLowCeiling -- 368
			} -- 368
			buttons[#buttons + 1] = { -- 370
				id = "crouch", -- 371
				x = rightX - math.floor(82 * u + 0.5), -- 372
				y = bottomY - math.floor(14 * u + 0.5), -- 373
				r = math.floor(27 * u + 0.5), -- 374
				label = router.crouchToggled and "起身" or "蹲伏", -- 375
				accent = "emerald", -- 376
				active = router.crouchToggled or p.player.crouch, -- 377
				highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 378
				progress = 0, -- 379
				dimmed = false -- 380
			} -- 380
			local sw = math.floor(60 * u + 0.5) -- 382
			local sh = math.floor(30 * u + 0.5) -- 383
			local sx = rightX - math.floor(148 * u + 0.5) -- 384
			local sy = bottomY - math.floor(14 * u + 0.5) -- 385
			buttons[#buttons + 1] = { -- 386
				id = "cover", -- 387
				x = sx, -- 388
				y = sy, -- 389
				r = math.floor(22 * u + 0.5), -- 390
				shape = "pill", -- 391
				toggle = true, -- 392
				rect = Rect(sx - sw * 0.5, sy - sh * 0.5, sw, sh), -- 393
				label = router.slowToggled and "常步" or "轻步", -- 394
				accent = "silk", -- 395
				active = router.slowToggled, -- 396
				highlighted = false, -- 397
				progress = 0, -- 398
				dimmed = false -- 399
			} -- 399
			buttons[#buttons + 1] = { -- 401
				id = "interact", -- 402
				x = rightX - math.floor(8 * u + 0.5), -- 403
				y = bottomY + math.floor(86 * u + 0.5), -- 404
				r = math.floor(31 * u + 0.5), -- 405
				label = interactMeta.label, -- 406
				subLabel = interactMeta.subLabel, -- 407
				accent = interactMeta.urgent and "rouge" or "amber", -- 408
				active = router:isButtonHeld("interact"), -- 409
				highlighted = interactMeta.available, -- 410
				progress = interactMeta.progress, -- 411
				dimmed = not interactMeta.available -- 412
			} -- 412
			if canBottleAim then -- 412
				buttons[#buttons + 1] = { -- 415
					id = "bottle", -- 416
					x = rightX - math.floor(86 * u + 0.5), -- 417
					y = bottomY + math.floor(58 * u + 0.5), -- 418
					r = math.floor(31 * u + 0.5), -- 419
					label = "投瓶", -- 420
					subLabel = "拖瞄", -- 421
					accent = "amber", -- 422
					active = router:isButtonHeld("bottle"), -- 423
					highlighted = true, -- 424
					progress = math.min(1, p.aimHold / 0.12), -- 425
					dimmed = false -- 426
				} -- 426
			end -- 426
		end -- 426
		return bottleCancelCenter -- 430
	end, -- 224
	drawFrame = function(self, deckDraw, padInkDraw, texts, ctx, lastPlay, w, h) -- 433
		local vp = ctx.viewport -- 434
		local sc = math.max(0.25, ctx.overlayScale) -- 435
		local stageX = vp.stageX / sc -- 436
		local stageY = vp.stageY / sc -- 437
		local stageW = vp.stageW / sc -- 438
		local stageH = vp.stageH / sc -- 439
		local deckH = vp.portraitUi and vp.controlDeckTop > vp.safe.bottom and math.max(120, (vp.controlDeckTop - vp.safe.bottom) / sc) or vp.deckH / sc -- 440
		local safeL = vp.safe.left / sc -- 443
		local safeT = vp.safe.top / sc -- 444
		local safeB = vp.safe.bottom / sc -- 445
		local topY = stageY + stageH -- 446
		if topY < h then -- 446
			deckDraw:drawRect( -- 449
				Rect(0, topY, w, h - topY), -- 449
				toColor(PALETTE.inkVoid, 255) -- 449
			) -- 449
			deckDraw:drawSegment( -- 450
				Vec2(0, topY), -- 450
				Vec2(w, topY), -- 450
				1, -- 450
				toColor(PALETTE.silkDim, 140) -- 450
			) -- 450
			local barContentH = math.max(32, h - topY - safeT) -- 451
			local labelY = h - safeT - barContentH * 0.5 -- 452
			local lockSuffix = ctx.modeLocked == true and " · 已锁" or "" -- 453
			local topTitle = ctx.overlayActive and "向西守望 · 掌机竖屏" .. lockSuffix or (ctx.activeInputMode == "gamepad" and "向西守望 · 手柄竖屏" or "向西守望 · 键鼠竖屏") .. lockSuffix -- 454
			texts:put( -- 457
				"xs", -- 457
				topTitle, -- 457
				safeL + 12, -- 457
				labelY, -- 457
				toColor(PALETTE.amberCore), -- 457
				0, -- 457
				0.5, -- 457
				"Left", -- 457
				0.8, -- 457
				0.88, -- 457
				0.08 -- 457
			) -- 457
		end -- 457
		if stageX > 0 then -- 457
			deckDraw:drawRect( -- 461
				Rect(0, stageY, stageX, stageH), -- 461
				toColor(PALETTE.inkVoid, 255) -- 461
			) -- 461
			deckDraw:drawRect( -- 462
				Rect(stageX + stageW, stageY, w - stageX - stageW, stageH), -- 462
				toColor(PALETTE.inkVoid, 255) -- 462
			) -- 462
		end -- 462
		if deckH > 0 then -- 462
			fillVGradRect( -- 466
				deckDraw, -- 466
				0, -- 466
				0, -- 466
				w, -- 466
				deckH, -- 466
				toColor(PALETTE.voidDark, 255), -- 466
				toColor(PALETTE.inkWash, 255) -- 466
			) -- 466
			deckDraw:drawSegment( -- 467
				Vec2(0, deckH), -- 467
				Vec2(w, deckH), -- 467
				1.2, -- 467
				toColor(PALETTE.silkLine, 165) -- 467
			) -- 467
			deckDraw:drawSegment( -- 468
				Vec2(18, deckH - 4), -- 468
				Vec2(w - 18, deckH - 4), -- 468
				0.6, -- 468
				toColor(PALETTE.silkDim, 85) -- 468
			) -- 468
			drawDiamond( -- 469
				padInkDraw, -- 469
				w * 0.5, -- 469
				deckH, -- 469
				5, -- 469
				5, -- 469
				toColor(PALETTE.rouge, 220), -- 469
				0.9, -- 469
				toColor(PALETTE.silkLine, 180) -- 469
			) -- 469
			if not ctx.overlayActive then -- 469
				local isGp = ctx.activeInputMode == "gamepad" -- 473
				local inMenu = not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused -- 474
				local centerY = math.max(safeB + 48, deckH * 0.52) -- 475
				local modeTitle = isGp and "手柄操控中" or "键鼠操控中" -- 476
				local subHint = isGp and (inMenu and "摇杆 / 十字键择项 · 确认进入" or "左摇杆移动 · 右摇杆瞄准 · RT / X 开火") or (inMenu and "方向键 / 滚轮择项 · 左键确认 · 右键返回" or "WASD 移动 · 鼠标瞄射 · Q / 右键换弹") -- 477
				texts:put( -- 480
					"sm", -- 480
					modeTitle, -- 480
					w * 0.5, -- 480
					centerY + 14, -- 480
					toColor(PALETTE.amberCore), -- 480
					0.5, -- 480
					0.5, -- 480
					"Center", -- 480
					1, -- 480
					0.78, -- 480
					0.08 -- 480
				) -- 480
				texts:put( -- 481
					"xs", -- 481
					subHint, -- 481
					w * 0.5, -- 481
					centerY - 14, -- 481
					toColor(PALETTE.textDim), -- 481
					0.5, -- 481
					0.5, -- 481
					"Center", -- 481
					0.8, -- 481
					0.82, -- 481
					0.06 -- 481
				) -- 481
				local footY = math.max(safeB + 14, 16) -- 482
				local footHint = ctx.modeLocked == true and "操作模式已锁定 · 可在设置中解锁" or "轻触屏幕切回触屏操控台" -- 483
				texts:put( -- 486
					"xs", -- 486
					footHint, -- 486
					w * 0.5, -- 486
					footY, -- 486
					toColor(PALETTE.silkDim), -- 486
					0.5, -- 486
					0.5, -- 486
					"Center", -- 486
					0.8, -- 486
					0.72, -- 486
					0.06 -- 486
				) -- 486
				return -- 487
			end -- 487
			local footY = math.max(safeB + 14, 16) -- 490
			local hint = "左摇杆走位 · 拖上屏或「开火」松手瞄射" -- 491
			if not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused then -- 491
				hint = "可点上屏菜单或用下方导航键" -- 493
			elseif lastPlay ~= nil and lastPlay.reloadOpen then -- 493
				hint = "单指一笔滑连九宫格至「终」 · 可重画或收起" -- 495
			elseif lastPlay ~= nil and lastPlay.craftBench.active then -- 495
				hint = "点选下方兵器方案预看 · 再点「确认打造」" -- 497
			elseif lastPlay ~= nil and lastPlay.escortFailed then -- 497
				hint = "折返山道 · 选择重整再赴或返回标题" -- 499
			elseif lastPlay ~= nil and lastPlay.talentModalActive then -- 499
				hint = "轻触下方军筹卡直接落印 · 或点「收束」观察地形" -- 501
			elseif ctx.modal then -- 501
				hint = "行军札记阅览中 · 点下方「合卷返回」" -- 503
			elseif lastPlay ~= nil and lastPlay.phase == "gate-wait" then -- 503
				hint = "按住「牵手」不放 · 护小满过城门" -- 505
			elseif ctx.childMode then -- 505
				hint = "左摇杆内圈轻步 · 右手蹲伏/跳跃/直接拖屏投瓶" -- 507
			end -- 507
			texts:put( -- 509
				"xs", -- 509
				hint, -- 509
				w * 0.5, -- 509
				footY, -- 509
				toColor(PALETTE.textDim), -- 509
				0.5, -- 509
				0.5, -- 509
				"Center", -- 509
				0.8, -- 509
				0.78, -- 509
				0.06 -- 509
			) -- 509
		end -- 509
	end -- 433
} -- 433
return ____exports -- 433
