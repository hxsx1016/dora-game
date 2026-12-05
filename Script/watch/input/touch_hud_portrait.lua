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
		local bandLayout = vp.portraitUi and vp.topBarH <= 0 -- 102
		if bandLayout and not gameplayActive then -- 102
			return -- 105
		end -- 105
		local topBarH = vp.topBarH / ps -- 107
		local safeT = vp.safe.top / ps -- 108
		local barContentH = math.max(32, topBarH - safeT) -- 109
		local topY = bandLayout and math.max(vp.infoBandY0 / ps + 24, vp.infoBandY1 / ps - 26) or ovH - safeT - barContentH * 0.5 -- 111
		local pillH = bandLayout and 28 or math.min( -- 114
			30, -- 114
			math.max( -- 114
				26, -- 114
				math.floor(barContentH * 0.68 + 0.5) -- 114
			) -- 114
		) -- 114
		local rx = ovW - safeR - 10 -- 115
		if gameplayActive and p ~= nil and not p.paused then -- 115
			local pw = 62 -- 118
			rx = rx - pw -- 119
			buttons[#buttons + 1] = { -- 120
				id = "pause", -- 121
				x = rx + pw * 0.5, -- 122
				y = topY, -- 123
				r = 24, -- 124
				shape = "pill", -- 125
				rect = Rect(rx, topY - pillH * 0.5, pw, pillH), -- 126
				label = "暂歇", -- 127
				accent = "silk", -- 128
				active = false, -- 129
				highlighted = false, -- 130
				progress = 0, -- 131
				dimmed = false -- 132
			} -- 132
			rx = rx - 8 -- 134
		end -- 134
		local mw = 58 -- 137
		rx = rx - mw -- 138
		buttons[#buttons + 1] = { -- 139
			id = "mute", -- 140
			x = rx + mw * 0.5, -- 141
			y = topY, -- 142
			r = 22, -- 143
			shape = "pill", -- 144
			rect = Rect(rx, topY - pillH * 0.5, mw, pillH), -- 145
			label = isMuted and "静音" or "有声", -- 146
			accent = isMuted and "rouge" or "cyan", -- 147
			active = isMuted, -- 148
			highlighted = false, -- 149
			progress = 0, -- 150
			dimmed = false -- 151
		} -- 151
		rx = rx - 8 -- 153
		if allowFullscreen then -- 153
			local fw = 58 -- 156
			rx = rx - fw -- 157
			buttons[#buttons + 1] = { -- 158
				id = "fullscreen", -- 159
				x = rx + fw * 0.5, -- 160
				y = topY, -- 161
				r = 22, -- 162
				shape = "pill", -- 163
				rect = Rect(rx, topY - pillH * 0.5, fw, pillH), -- 164
				label = isFullscreen and "窗口" or "全屏", -- 165
				accent = "silk", -- 166
				active = isFullscreen, -- 167
				highlighted = false, -- 168
				progress = 0, -- 169
				dimmed = false -- 170
			} -- 170
		end -- 170
	end, -- 100
	pushMenuNavButtons = function(self, buttons, vp, ovW, safeL, safeR, safeB) -- 175
		local ps = math.max(0.25, vp.portraitScale) -- 176
		local deckH = controlDeckDp(vp) -- 177
		local cy = math.max(safeB + 84, deckH * 0.5) -- 178
		local leftX = safeL + math.max(82, ovW * 0.25) -- 179
		local step = math.min( -- 180
			56, -- 180
			math.max(44, ovW * 0.13) -- 180
		) -- 180
		local nr = math.min( -- 181
			28, -- 181
			math.max(22, ovW * 0.065) -- 181
		) -- 181
		buttons[#buttons + 1] = { -- 182
			id = "nav_up", -- 182
			x = leftX, -- 182
			y = cy + step, -- 182
			r = nr, -- 182
			label = "上", -- 182
			accent = "silk", -- 182
			active = false, -- 182
			highlighted = false, -- 182
			progress = 0, -- 182
			dimmed = false -- 182
		} -- 182
		buttons[#buttons + 1] = { -- 183
			id = "nav_down", -- 183
			x = leftX, -- 183
			y = cy - step, -- 183
			r = nr, -- 183
			label = "下", -- 183
			accent = "silk", -- 183
			active = false, -- 183
			highlighted = false, -- 183
			progress = 0, -- 183
			dimmed = false -- 183
		} -- 183
		buttons[#buttons + 1] = { -- 184
			id = "nav_left", -- 184
			x = leftX - step, -- 184
			y = cy, -- 184
			r = nr, -- 184
			label = "左", -- 184
			accent = "silk", -- 184
			active = false, -- 184
			highlighted = false, -- 184
			progress = 0, -- 184
			dimmed = false -- 184
		} -- 184
		buttons[#buttons + 1] = { -- 185
			id = "nav_right", -- 185
			x = leftX + step, -- 185
			y = cy, -- 185
			r = nr, -- 185
			label = "右", -- 185
			accent = "silk", -- 185
			active = false, -- 185
			highlighted = false, -- 185
			progress = 0, -- 185
			dimmed = false -- 185
		} -- 185
		local rightX = ovW - safeR - math.max(78, ovW * 0.23) -- 187
		buttons[#buttons + 1] = { -- 188
			id = "nav_confirm", -- 189
			x = rightX, -- 190
			y = cy + 28, -- 191
			r = 28, -- 192
			shape = "pill", -- 193
			rect = Rect(rightX - 50, cy + 6, 100, 44), -- 194
			label = "确认", -- 195
			accent = "rouge", -- 196
			active = false, -- 197
			highlighted = true, -- 198
			progress = 0, -- 199
			dimmed = false -- 200
		} -- 200
		buttons[#buttons + 1] = { -- 202
			id = "nav_back", -- 203
			x = rightX, -- 204
			y = cy - 30, -- 205
			r = 26, -- 206
			shape = "pill", -- 207
			rect = Rect(rightX - 50, cy - 50, 100, 42), -- 208
			label = "返回", -- 209
			accent = "silk", -- 210
			active = false, -- 211
			highlighted = false, -- 212
			progress = 0, -- 213
			dimmed = false -- 214
		} -- 214
	end, -- 175
	pushActionButtons = function(self, buttons, vp, ovW, safeR, safeB, geom, sc, p, isPlayMode, canBottleAim, nearLedge, interactMeta, router) -- 218
		local ps = math.max(0.25, vp.portraitScale) -- 219
		local deckH = controlDeckDp(vp) -- 220
		local u = geom.unitPortrait * sc -- 221
		local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 222
		local bottomY = math.max( -- 223
			safeB + math.floor(68 * u + 0.5), -- 223
			deckH * 0.44 -- 223
		) -- 223
		local bottleCancelCenter = { -- 225
			x = math.floor(ovW * 0.44 + 0.5), -- 226
			y = math.min( -- 227
				deckH - math.floor(34 * u + 0.5), -- 227
				bottomY + math.floor(112 * u + 0.5) -- 227
			), -- 227
			r = math.floor(32 * u + 0.5) -- 228
		} -- 228
		local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 231
		local gateWait = isPlayMode and p.phase == "gate-wait" -- 232
		local inLowCeiling = p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 233
		local fireVis = router:getFireStickVisual() -- 235
		if gateWait then -- 235
			local ____buttons_5 = buttons -- 238
			local ____temp_1 = ovW * 0.5 -- 240
			local ____math_max_result_2 = math.max( -- 241
				safeB + math.floor(78 * u + 0.5), -- 241
				deckH * 0.58 -- 241
			) -- 241
			local ____math_floor_result_3 = math.floor(48 * u + 0.5) -- 242
			local ____interactMeta_label_4 = interactMeta.label -- 243
			local ____temp_0 -- 244
			if interactMeta.subLabel ~= "" then -- 244
				____temp_0 = interactMeta.subLabel -- 244
			else -- 244
				____temp_0 = "按住不放" -- 244
			end -- 244
			____buttons_5[#____buttons_5 + 1] = { -- 238
				id = "interact", -- 239
				x = ____temp_1, -- 240
				y = ____math_max_result_2, -- 241
				r = ____math_floor_result_3, -- 242
				label = ____interactMeta_label_4, -- 243
				subLabel = ____temp_0, -- 244
				accent = "amber", -- 245
				active = router:isButtonHeld("interact"), -- 246
				highlighted = true, -- 247
				progress = interactMeta.progress, -- 248
				dimmed = false -- 249
			} -- 249
		elseif not p.childMode then -- 249
			if not peacefulRoom then -- 249
				buttons[#buttons + 1] = { -- 254
					id = "fire", -- 255
					x = rightX, -- 256
					y = bottomY + math.floor(8 * u + 0.5), -- 257
					r = math.floor(36 * u + 0.5), -- 258
					label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 259
					subLabel = fireVis.dragging and "" or "拖瞄", -- 260
					accent = "rouge", -- 261
					active = router:isButtonHeld("fire"), -- 262
					highlighted = p.reloadPendingEffect ~= "", -- 263
					progress = 0, -- 264
					dimmed = p.gripping -- 265
				} -- 265
				buttons[#buttons + 1] = { -- 267
					id = "cover", -- 268
					x = rightX - math.floor(88 * u + 0.5), -- 269
					y = bottomY + math.floor(62 * u + 0.5), -- 270
					r = math.floor(25 * u + 0.5), -- 271
					label = router.coverToggled and "离掩" or "掩体", -- 272
					accent = "cyan", -- 273
					active = router.coverToggled or p.coverHug, -- 274
					highlighted = p.coverNear and not router.coverToggled, -- 275
					progress = 0, -- 276
					dimmed = not p.coverNear and not router.coverToggled -- 277
				} -- 277
			end -- 277
			if not peacefulRoom or p.phase ~= "tower-end" then -- 277
				buttons[#buttons + 1] = { -- 281
					id = "jump", -- 282
					x = peacefulRoom and rightX or rightX - math.floor(84 * u + 0.5), -- 283
					y = peacefulRoom and bottomY + math.floor(8 * u + 0.5) or bottomY - math.floor(16 * u + 0.5), -- 284
					r = math.floor(28 * u + 0.5), -- 285
					label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 286
					accent = "cyan", -- 287
					active = router:isButtonHeld("jump"), -- 288
					highlighted = nearLedge, -- 289
					progress = 0, -- 290
					dimmed = p.gripping -- 291
				} -- 291
			end -- 291
			buttons[#buttons + 1] = { -- 294
				id = "interact", -- 295
				x = rightX - math.floor(8 * u + 0.5), -- 296
				y = bottomY + math.floor(88 * u + 0.5), -- 297
				r = math.floor(30 * u + 0.5), -- 298
				label = interactMeta.label, -- 299
				subLabel = interactMeta.subLabel, -- 300
				accent = interactMeta.urgent and "rouge" or "amber", -- 301
				active = router:isButtonHeld("interact"), -- 302
				highlighted = interactMeta.available, -- 303
				progress = interactMeta.progress, -- 304
				dimmed = not interactMeta.available -- 305
			} -- 305
			local ____temp_8 = isPlayMode and not peacefulRoom -- 307
			if ____temp_8 then -- 307
				local ____opt_6 = p.room.campaign -- 307
				____temp_8 = (____opt_6 and ____opt_6.reloadPuzzle) == true -- 307
			end -- 307
			if ____temp_8 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 307
				local fw = math.floor(62 * u + 0.5) -- 310
				local fh = math.floor(30 * u + 0.5) -- 311
				local fx = rightX - math.floor(92 * u + 0.5) -- 312
				local fy = math.min( -- 313
					deckH - math.floor(24 * u + 0.5), -- 313
					bottomY + math.floor(120 * u + 0.5) -- 313
				) -- 313
				buttons[#buttons + 1] = { -- 314
					id = "flare", -- 315
					x = fx, -- 316
					y = fy, -- 317
					r = math.floor(22 * u + 0.5), -- 318
					shape = "pill", -- 319
					rect = Rect(fx - fw * 0.5, fy - fh * 0.5, fw, fh), -- 320
					label = "换弹", -- 321
					accent = "amber", -- 322
					active = false, -- 323
					highlighted = false, -- 324
					progress = 0, -- 325
					dimmed = p.gripping -- 326
				} -- 326
			end -- 326
			if isPlayMode and p.archive.artifactOwned then -- 326
				local eq = p.equippedWeapon == "time_shuttler" -- 330
				local aw = math.floor(62 * u + 0.5) -- 331
				local ah = math.floor(30 * u + 0.5) -- 332
				local ax = rightX - math.floor(160 * u + 0.5) -- 333
				local ay = math.min( -- 334
					deckH - math.floor(24 * u + 0.5), -- 334
					bottomY + math.floor(120 * u + 0.5) -- 334
				) -- 334
				buttons[#buttons + 1] = { -- 335
					id = "artifact", -- 336
					x = ax, -- 337
					y = ay, -- 338
					r = math.floor(22 * u + 0.5), -- 339
					shape = "pill", -- 340
					rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 341
					label = eq and "收器" or "穿梭", -- 342
					accent = "amber", -- 343
					active = eq, -- 344
					highlighted = eq, -- 345
					progress = 0, -- 346
					dimmed = false -- 347
				} -- 347
			end -- 347
		else -- 347
			buttons[#buttons + 1] = { -- 352
				id = "jump", -- 353
				x = rightX, -- 354
				y = bottomY + math.floor(8 * u + 0.5), -- 355
				r = math.floor(32 * u + 0.5), -- 356
				label = "跳跃", -- 357
				accent = "amber", -- 358
				active = router:isButtonHeld("jump"), -- 359
				highlighted = false, -- 360
				progress = 0, -- 361
				dimmed = p.gripping or inLowCeiling -- 362
			} -- 362
			buttons[#buttons + 1] = { -- 364
				id = "crouch", -- 365
				x = rightX - math.floor(82 * u + 0.5), -- 366
				y = bottomY - math.floor(14 * u + 0.5), -- 367
				r = math.floor(27 * u + 0.5), -- 368
				label = router.crouchToggled and "起身" or "蹲伏", -- 369
				accent = "emerald", -- 370
				active = router.crouchToggled or p.player.crouch, -- 371
				highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 372
				progress = 0, -- 373
				dimmed = false -- 374
			} -- 374
			local sw = math.floor(60 * u + 0.5) -- 376
			local sh = math.floor(30 * u + 0.5) -- 377
			local sx = rightX - math.floor(148 * u + 0.5) -- 378
			local sy = bottomY - math.floor(14 * u + 0.5) -- 379
			buttons[#buttons + 1] = { -- 380
				id = "cover", -- 381
				x = sx, -- 382
				y = sy, -- 383
				r = math.floor(22 * u + 0.5), -- 384
				shape = "pill", -- 385
				toggle = true, -- 386
				rect = Rect(sx - sw * 0.5, sy - sh * 0.5, sw, sh), -- 387
				label = router.slowToggled and "常步" or "轻步", -- 388
				accent = "silk", -- 389
				active = router.slowToggled, -- 390
				highlighted = false, -- 391
				progress = 0, -- 392
				dimmed = false -- 393
			} -- 393
			buttons[#buttons + 1] = { -- 395
				id = "interact", -- 396
				x = rightX - math.floor(8 * u + 0.5), -- 397
				y = bottomY + math.floor(86 * u + 0.5), -- 398
				r = math.floor(31 * u + 0.5), -- 399
				label = interactMeta.label, -- 400
				subLabel = interactMeta.subLabel, -- 401
				accent = interactMeta.urgent and "rouge" or "amber", -- 402
				active = router:isButtonHeld("interact"), -- 403
				highlighted = interactMeta.available, -- 404
				progress = interactMeta.progress, -- 405
				dimmed = not interactMeta.available -- 406
			} -- 406
			if canBottleAim then -- 406
				buttons[#buttons + 1] = { -- 409
					id = "bottle", -- 410
					x = rightX - math.floor(86 * u + 0.5), -- 411
					y = bottomY + math.floor(58 * u + 0.5), -- 412
					r = math.floor(31 * u + 0.5), -- 413
					label = "投瓶", -- 414
					subLabel = "拖瞄", -- 415
					accent = "amber", -- 416
					active = router:isButtonHeld("bottle"), -- 417
					highlighted = true, -- 418
					progress = math.min(1, p.aimHold / 0.12), -- 419
					dimmed = false -- 420
				} -- 420
			end -- 420
		end -- 420
		return bottleCancelCenter -- 424
	end, -- 218
	drawFrame = function(self, deckDraw, padInkDraw, texts, ctx, lastPlay, w, h) -- 427
		local vp = ctx.viewport -- 428
		local sc = math.max(0.25, ctx.overlayScale) -- 429
		local stageX = vp.stageX / sc -- 430
		local stageY = vp.stageY / sc -- 431
		local stageW = vp.stageW / sc -- 432
		local stageH = vp.stageH / sc -- 433
		local deckH = vp.portraitUi and vp.controlDeckTop > vp.safe.bottom and math.max(120, (vp.controlDeckTop - vp.safe.bottom) / sc) or vp.deckH / sc -- 434
		local safeL = vp.safe.left / sc -- 437
		local safeT = vp.safe.top / sc -- 438
		local safeB = vp.safe.bottom / sc -- 439
		local topY = stageY + stageH -- 440
		if topY < h then -- 440
			deckDraw:drawRect( -- 443
				Rect(0, topY, w, h - topY), -- 443
				toColor(PALETTE.inkVoid, 255) -- 443
			) -- 443
			deckDraw:drawSegment( -- 444
				Vec2(0, topY), -- 444
				Vec2(w, topY), -- 444
				1, -- 444
				toColor(PALETTE.silkDim, 140) -- 444
			) -- 444
			local barContentH = math.max(32, h - topY - safeT) -- 445
			local labelY = h - safeT - barContentH * 0.5 -- 446
			local lockSuffix = ctx.modeLocked == true and " · 已锁" or "" -- 447
			local topTitle = ctx.overlayActive and "向西守望 · 掌机竖屏" .. lockSuffix or (ctx.activeInputMode == "gamepad" and "向西守望 · 手柄竖屏" or "向西守望 · 键鼠竖屏") .. lockSuffix -- 448
			texts:put( -- 451
				"xs", -- 451
				topTitle, -- 451
				safeL + 12, -- 451
				labelY, -- 451
				toColor(PALETTE.amberCore), -- 451
				0, -- 451
				0.5, -- 451
				"Left", -- 451
				0.8, -- 451
				0.88, -- 451
				0.08 -- 451
			) -- 451
		end -- 451
		if stageX > 0 then -- 451
			deckDraw:drawRect( -- 455
				Rect(0, stageY, stageX, stageH), -- 455
				toColor(PALETTE.inkVoid, 255) -- 455
			) -- 455
			deckDraw:drawRect( -- 456
				Rect(stageX + stageW, stageY, w - stageX - stageW, stageH), -- 456
				toColor(PALETTE.inkVoid, 255) -- 456
			) -- 456
		end -- 456
		if deckH > 0 then -- 456
			fillVGradRect( -- 460
				deckDraw, -- 460
				0, -- 460
				0, -- 460
				w, -- 460
				deckH, -- 460
				toColor(PALETTE.voidDark, 255), -- 460
				toColor(PALETTE.inkWash, 255) -- 460
			) -- 460
			deckDraw:drawSegment( -- 461
				Vec2(0, deckH), -- 461
				Vec2(w, deckH), -- 461
				1.2, -- 461
				toColor(PALETTE.silkLine, 165) -- 461
			) -- 461
			deckDraw:drawSegment( -- 462
				Vec2(18, deckH - 4), -- 462
				Vec2(w - 18, deckH - 4), -- 462
				0.6, -- 462
				toColor(PALETTE.silkDim, 85) -- 462
			) -- 462
			drawDiamond( -- 463
				padInkDraw, -- 463
				w * 0.5, -- 463
				deckH, -- 463
				5, -- 463
				5, -- 463
				toColor(PALETTE.rouge, 220), -- 463
				0.9, -- 463
				toColor(PALETTE.silkLine, 180) -- 463
			) -- 463
			if not ctx.overlayActive then -- 463
				local isGp = ctx.activeInputMode == "gamepad" -- 467
				local inMenu = not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused -- 468
				local centerY = math.max(safeB + 48, deckH * 0.52) -- 469
				local modeTitle = isGp and "手柄操控中" or "键鼠操控中" -- 470
				local subHint = isGp and (inMenu and "摇杆 / 十字键择项 · 确认进入" or "左摇杆移动 · 右摇杆瞄准 · RT / X 开火") or (inMenu and "方向键 / 滚轮择项 · 左键确认 · 右键返回" or "WASD 移动 · 鼠标瞄射 · Q / 右键换弹") -- 471
				texts:put( -- 474
					"sm", -- 474
					modeTitle, -- 474
					w * 0.5, -- 474
					centerY + 14, -- 474
					toColor(PALETTE.amberCore), -- 474
					0.5, -- 474
					0.5, -- 474
					"Center", -- 474
					1, -- 474
					0.78, -- 474
					0.08 -- 474
				) -- 474
				texts:put( -- 475
					"xs", -- 475
					subHint, -- 475
					w * 0.5, -- 475
					centerY - 14, -- 475
					toColor(PALETTE.textDim), -- 475
					0.5, -- 475
					0.5, -- 475
					"Center", -- 475
					0.8, -- 475
					0.82, -- 475
					0.06 -- 475
				) -- 475
				local footY = math.max(safeB + 14, 16) -- 476
				local footHint = ctx.modeLocked == true and "操作模式已锁定 · 可在设置中解锁" or "轻触屏幕切回触屏操控台" -- 477
				texts:put( -- 480
					"xs", -- 480
					footHint, -- 480
					w * 0.5, -- 480
					footY, -- 480
					toColor(PALETTE.silkDim), -- 480
					0.5, -- 480
					0.5, -- 480
					"Center", -- 480
					0.8, -- 480
					0.72, -- 480
					0.06 -- 480
				) -- 480
				return -- 481
			end -- 481
			local footY = math.max(safeB + 14, 16) -- 484
			local hint = "左摇杆走位 · 拖上屏或「开火」松手瞄射" -- 485
			if not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused then -- 485
				hint = "可点上屏菜单或用下方导航键" -- 487
			elseif lastPlay ~= nil and lastPlay.reloadOpen then -- 487
				hint = "单指一笔滑连九宫格至「终」 · 可重画或收起" -- 489
			elseif lastPlay ~= nil and lastPlay.craftBench.active then -- 489
				hint = "点选下方兵器方案预看 · 再点「确认打造」" -- 491
			elseif lastPlay ~= nil and lastPlay.escortFailed then -- 491
				hint = "折返山道 · 选择重整再赴或返回标题" -- 493
			elseif lastPlay ~= nil and lastPlay.talentModalActive then -- 493
				hint = "轻触下方军筹卡直接落印 · 或点「收束」观察地形" -- 495
			elseif ctx.modal then -- 495
				hint = "行军札记阅览中 · 点下方「合卷返回」" -- 497
			elseif lastPlay ~= nil and lastPlay.phase == "gate-wait" then -- 497
				hint = "按住「牵手」不放 · 护小满过城门" -- 499
			elseif ctx.childMode then -- 499
				hint = "左摇杆内圈轻步 · 右手蹲伏/跳跃/直接拖屏投瓶" -- 501
			end -- 501
			texts:put( -- 503
				"xs", -- 503
				hint, -- 503
				w * 0.5, -- 503
				footY, -- 503
				toColor(PALETTE.textDim), -- 503
				0.5, -- 503
				0.5, -- 503
				"Center", -- 503
				0.8, -- 503
				0.78, -- 503
				0.06 -- 503
			) -- 503
		end -- 503
	end -- 427
} -- 427
return ____exports -- 427
