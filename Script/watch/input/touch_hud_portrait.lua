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
____exports.PORTRAIT_TOUCH_DELEGATE = { -- 75
	computeStickGeom = function(self, vp, ovW, safeL, safeB, sc) -- 76
		local ps = math.max(0.25, vp.portraitScale) -- 77
		local deckH = vp.deckH / ps -- 78
		local unitPortrait = clamp( -- 79
			math.min( -- 79
				ovW / 400, -- 79
				math.max(180, deckH) / 340 -- 79
			), -- 79
			0.78, -- 79
			1.25 -- 79
		) -- 79
		local stickMaxR = math.floor(52 * unitPortrait * sc + 0.5) -- 80
		return { -- 81
			unitPortrait = unitPortrait, -- 82
			stickMaxR = stickMaxR, -- 83
			stickDefaultX = safeL + math.max( -- 84
				stickMaxR + 26, -- 84
				math.floor(ovW * 0.24 + 0.5) -- 84
			), -- 84
			stickDefaultY = math.max(safeB + stickMaxR + 24, deckH * 0.44), -- 85
			stickZoneMaxX = ovW * 0.5, -- 86
			stickZoneMaxY = math.max(40, deckH - 8) -- 87
		} -- 87
	end, -- 76
	pushTopButtons = function(self, buttons, vp, ovW, ovH, safeR, gameplayActive, p, isMuted, isFullscreen, allowFullscreen) -- 91
		local ps = math.max(0.25, vp.portraitScale) -- 92
		local topBarH = vp.topBarH / ps -- 93
		local safeT = vp.safe.top / ps -- 94
		local barContentH = math.max(32, topBarH - safeT) -- 95
		local topY = ovH - safeT - barContentH * 0.5 -- 96
		local pillH = math.min( -- 97
			30, -- 97
			math.max( -- 97
				26, -- 97
				math.floor(barContentH * 0.68 + 0.5) -- 97
			) -- 97
		) -- 97
		local rx = ovW - safeR - 10 -- 98
		if gameplayActive and p ~= nil and not p.paused then -- 98
			local pw = 62 -- 101
			rx = rx - pw -- 102
			buttons[#buttons + 1] = { -- 103
				id = "pause", -- 104
				x = rx + pw * 0.5, -- 105
				y = topY, -- 106
				r = 24, -- 107
				shape = "pill", -- 108
				rect = Rect(rx, topY - pillH * 0.5, pw, pillH), -- 109
				label = "暂歇", -- 110
				accent = "silk", -- 111
				active = false, -- 112
				highlighted = false, -- 113
				progress = 0, -- 114
				dimmed = false -- 115
			} -- 115
			rx = rx - 8 -- 117
		end -- 117
		local mw = 58 -- 120
		rx = rx - mw -- 121
		buttons[#buttons + 1] = { -- 122
			id = "mute", -- 123
			x = rx + mw * 0.5, -- 124
			y = topY, -- 125
			r = 22, -- 126
			shape = "pill", -- 127
			rect = Rect(rx, topY - pillH * 0.5, mw, pillH), -- 128
			label = isMuted and "静音" or "有声", -- 129
			accent = isMuted and "rouge" or "cyan", -- 130
			active = isMuted, -- 131
			highlighted = false, -- 132
			progress = 0, -- 133
			dimmed = false -- 134
		} -- 134
		rx = rx - 8 -- 136
		if allowFullscreen then -- 136
			local fw = 58 -- 139
			rx = rx - fw -- 140
			buttons[#buttons + 1] = { -- 141
				id = "fullscreen", -- 142
				x = rx + fw * 0.5, -- 143
				y = topY, -- 144
				r = 22, -- 145
				shape = "pill", -- 146
				rect = Rect(rx, topY - pillH * 0.5, fw, pillH), -- 147
				label = isFullscreen and "窗口" or "全屏", -- 148
				accent = "silk", -- 149
				active = isFullscreen, -- 150
				highlighted = false, -- 151
				progress = 0, -- 152
				dimmed = false -- 153
			} -- 153
		end -- 153
	end, -- 91
	pushMenuNavButtons = function(self, buttons, vp, ovW, safeL, safeR, safeB) -- 158
		local ps = math.max(0.25, vp.portraitScale) -- 159
		local deckH = vp.deckH / ps -- 160
		local cy = math.max(safeB + 84, deckH * 0.5) -- 161
		local leftX = safeL + math.max(82, ovW * 0.25) -- 162
		local step = math.min( -- 163
			56, -- 163
			math.max(44, ovW * 0.13) -- 163
		) -- 163
		local nr = math.min( -- 164
			28, -- 164
			math.max(22, ovW * 0.065) -- 164
		) -- 164
		buttons[#buttons + 1] = { -- 165
			id = "nav_up", -- 165
			x = leftX, -- 165
			y = cy + step, -- 165
			r = nr, -- 165
			label = "上", -- 165
			accent = "silk", -- 165
			active = false, -- 165
			highlighted = false, -- 165
			progress = 0, -- 165
			dimmed = false -- 165
		} -- 165
		buttons[#buttons + 1] = { -- 166
			id = "nav_down", -- 166
			x = leftX, -- 166
			y = cy - step, -- 166
			r = nr, -- 166
			label = "下", -- 166
			accent = "silk", -- 166
			active = false, -- 166
			highlighted = false, -- 166
			progress = 0, -- 166
			dimmed = false -- 166
		} -- 166
		buttons[#buttons + 1] = { -- 167
			id = "nav_left", -- 167
			x = leftX - step, -- 167
			y = cy, -- 167
			r = nr, -- 167
			label = "左", -- 167
			accent = "silk", -- 167
			active = false, -- 167
			highlighted = false, -- 167
			progress = 0, -- 167
			dimmed = false -- 167
		} -- 167
		buttons[#buttons + 1] = { -- 168
			id = "nav_right", -- 168
			x = leftX + step, -- 168
			y = cy, -- 168
			r = nr, -- 168
			label = "右", -- 168
			accent = "silk", -- 168
			active = false, -- 168
			highlighted = false, -- 168
			progress = 0, -- 168
			dimmed = false -- 168
		} -- 168
		local rightX = ovW - safeR - math.max(78, ovW * 0.23) -- 170
		buttons[#buttons + 1] = { -- 171
			id = "nav_confirm", -- 172
			x = rightX, -- 173
			y = cy + 28, -- 174
			r = 28, -- 175
			shape = "pill", -- 176
			rect = Rect(rightX - 50, cy + 6, 100, 44), -- 177
			label = "确认", -- 178
			accent = "rouge", -- 179
			active = false, -- 180
			highlighted = true, -- 181
			progress = 0, -- 182
			dimmed = false -- 183
		} -- 183
		buttons[#buttons + 1] = { -- 185
			id = "nav_back", -- 186
			x = rightX, -- 187
			y = cy - 30, -- 188
			r = 26, -- 189
			shape = "pill", -- 190
			rect = Rect(rightX - 50, cy - 50, 100, 42), -- 191
			label = "返回", -- 192
			accent = "silk", -- 193
			active = false, -- 194
			highlighted = false, -- 195
			progress = 0, -- 196
			dimmed = false -- 197
		} -- 197
	end, -- 158
	pushActionButtons = function(self, buttons, vp, ovW, safeR, safeB, geom, sc, p, isPlayMode, canBottleAim, nearLedge, interactMeta, router) -- 201
		local ps = math.max(0.25, vp.portraitScale) -- 202
		local deckH = vp.deckH / ps -- 203
		local u = geom.unitPortrait * sc -- 204
		local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 205
		local bottomY = math.max( -- 206
			safeB + math.floor(68 * u + 0.5), -- 206
			deckH * 0.36 -- 206
		) -- 206
		local bottleCancelCenter = { -- 208
			x = math.floor(ovW * 0.44 + 0.5), -- 209
			y = math.min( -- 210
				deckH - math.floor(34 * u + 0.5), -- 210
				bottomY + math.floor(112 * u + 0.5) -- 210
			), -- 210
			r = math.floor(32 * u + 0.5) -- 211
		} -- 211
		local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 214
		local gateWait = isPlayMode and p.phase == "gate-wait" -- 215
		local inLowCeiling = p:isUnderLowCeiling() or p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 10 and p.player.x <= p.room.arch.x1 + 10 and p.player.y <= p.room.arch.y + p.room.arch.h -- 216
		local fireVis = router:getFireStickVisual() -- 218
		if gateWait then -- 218
			local ____buttons_5 = buttons -- 221
			local ____temp_1 = ovW * 0.5 -- 223
			local ____math_max_result_2 = math.max( -- 224
				safeB + math.floor(78 * u + 0.5), -- 224
				deckH * 0.48 -- 224
			) -- 224
			local ____math_floor_result_3 = math.floor(48 * u + 0.5) -- 225
			local ____interactMeta_label_4 = interactMeta.label -- 226
			local ____temp_0 -- 227
			if interactMeta.subLabel ~= "" then -- 227
				____temp_0 = interactMeta.subLabel -- 227
			else -- 227
				____temp_0 = "按住不放" -- 227
			end -- 227
			____buttons_5[#____buttons_5 + 1] = { -- 221
				id = "interact", -- 222
				x = ____temp_1, -- 223
				y = ____math_max_result_2, -- 224
				r = ____math_floor_result_3, -- 225
				label = ____interactMeta_label_4, -- 226
				subLabel = ____temp_0, -- 227
				accent = "amber", -- 228
				active = router:isButtonHeld("interact"), -- 229
				highlighted = true, -- 230
				progress = interactMeta.progress, -- 231
				dimmed = false -- 232
			} -- 232
		elseif not p.childMode then -- 232
			if not peacefulRoom then -- 232
				buttons[#buttons + 1] = { -- 237
					id = "fire", -- 238
					x = rightX, -- 239
					y = bottomY + math.floor(8 * u + 0.5), -- 240
					r = math.floor(36 * u + 0.5), -- 241
					label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 242
					subLabel = fireVis.dragging and "" or "拖瞄", -- 243
					accent = "rouge", -- 244
					active = router:isButtonHeld("fire"), -- 245
					highlighted = p.reloadPendingEffect ~= "", -- 246
					progress = 0, -- 247
					dimmed = p.gripping -- 248
				} -- 248
				buttons[#buttons + 1] = { -- 250
					id = "cover", -- 251
					x = rightX - math.floor(88 * u + 0.5), -- 252
					y = bottomY + math.floor(62 * u + 0.5), -- 253
					r = math.floor(25 * u + 0.5), -- 254
					label = router.coverToggled and "离掩" or "掩体", -- 255
					accent = "cyan", -- 256
					active = router.coverToggled or p.coverHug, -- 257
					highlighted = p.coverNear and not router.coverToggled, -- 258
					progress = 0, -- 259
					dimmed = not p.coverNear and not router.coverToggled -- 260
				} -- 260
			end -- 260
			if not peacefulRoom or p.phase ~= "tower-end" then -- 260
				buttons[#buttons + 1] = { -- 264
					id = "jump", -- 265
					x = peacefulRoom and rightX or rightX - math.floor(84 * u + 0.5), -- 266
					y = peacefulRoom and bottomY + math.floor(8 * u + 0.5) or bottomY - math.floor(16 * u + 0.5), -- 267
					r = math.floor(28 * u + 0.5), -- 268
					label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 269
					accent = "cyan", -- 270
					active = router:isButtonHeld("jump"), -- 271
					highlighted = nearLedge, -- 272
					progress = 0, -- 273
					dimmed = p.gripping -- 274
				} -- 274
			end -- 274
			buttons[#buttons + 1] = { -- 277
				id = "interact", -- 278
				x = rightX - math.floor(8 * u + 0.5), -- 279
				y = bottomY + math.floor(88 * u + 0.5), -- 280
				r = math.floor(30 * u + 0.5), -- 281
				label = interactMeta.label, -- 282
				subLabel = interactMeta.subLabel, -- 283
				accent = interactMeta.urgent and "rouge" or "amber", -- 284
				active = router:isButtonHeld("interact"), -- 285
				highlighted = interactMeta.available, -- 286
				progress = interactMeta.progress, -- 287
				dimmed = not interactMeta.available -- 288
			} -- 288
			local ____temp_8 = isPlayMode and not peacefulRoom -- 290
			if ____temp_8 then -- 290
				local ____opt_6 = p.room.campaign -- 290
				____temp_8 = (____opt_6 and ____opt_6.reloadPuzzle) == true -- 290
			end -- 290
			if ____temp_8 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 290
				local fw = math.floor(62 * u + 0.5) -- 293
				local fh = math.floor(30 * u + 0.5) -- 294
				local fx = rightX - math.floor(92 * u + 0.5) -- 295
				local fy = math.min( -- 296
					deckH - math.floor(24 * u + 0.5), -- 296
					bottomY + math.floor(120 * u + 0.5) -- 296
				) -- 296
				buttons[#buttons + 1] = { -- 297
					id = "flare", -- 298
					x = fx, -- 299
					y = fy, -- 300
					r = math.floor(22 * u + 0.5), -- 301
					shape = "pill", -- 302
					rect = Rect(fx - fw * 0.5, fy - fh * 0.5, fw, fh), -- 303
					label = "换弹", -- 304
					accent = "amber", -- 305
					active = false, -- 306
					highlighted = false, -- 307
					progress = 0, -- 308
					dimmed = p.gripping -- 309
				} -- 309
			end -- 309
			if isPlayMode and p.archive.artifactOwned then -- 309
				local eq = p.equippedWeapon == "time_shuttler" -- 313
				local aw = math.floor(62 * u + 0.5) -- 314
				local ah = math.floor(30 * u + 0.5) -- 315
				local ax = rightX - math.floor(160 * u + 0.5) -- 316
				local ay = math.min( -- 317
					deckH - math.floor(24 * u + 0.5), -- 317
					bottomY + math.floor(120 * u + 0.5) -- 317
				) -- 317
				buttons[#buttons + 1] = { -- 318
					id = "artifact", -- 319
					x = ax, -- 320
					y = ay, -- 321
					r = math.floor(22 * u + 0.5), -- 322
					shape = "pill", -- 323
					rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 324
					label = eq and "收器" or "穿梭", -- 325
					accent = "amber", -- 326
					active = eq, -- 327
					highlighted = eq, -- 328
					progress = 0, -- 329
					dimmed = false -- 330
				} -- 330
			end -- 330
		else -- 330
			buttons[#buttons + 1] = { -- 335
				id = "jump", -- 336
				x = rightX, -- 337
				y = bottomY + math.floor(8 * u + 0.5), -- 338
				r = math.floor(32 * u + 0.5), -- 339
				label = "跳跃", -- 340
				accent = "amber", -- 341
				active = router:isButtonHeld("jump"), -- 342
				highlighted = false, -- 343
				progress = 0, -- 344
				dimmed = p.gripping or inLowCeiling -- 345
			} -- 345
			buttons[#buttons + 1] = { -- 347
				id = "crouch", -- 348
				x = rightX - math.floor(82 * u + 0.5), -- 349
				y = bottomY - math.floor(14 * u + 0.5), -- 350
				r = math.floor(27 * u + 0.5), -- 351
				label = router.crouchToggled and "起身" or "蹲伏", -- 352
				accent = "emerald", -- 353
				active = router.crouchToggled or p.player.crouch, -- 354
				highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 355
				progress = 0, -- 356
				dimmed = false -- 357
			} -- 357
			local sw = math.floor(60 * u + 0.5) -- 359
			local sh = math.floor(30 * u + 0.5) -- 360
			local sx = rightX - math.floor(148 * u + 0.5) -- 361
			local sy = bottomY - math.floor(14 * u + 0.5) -- 362
			buttons[#buttons + 1] = { -- 363
				id = "cover", -- 364
				x = sx, -- 365
				y = sy, -- 366
				r = math.floor(22 * u + 0.5), -- 367
				shape = "pill", -- 368
				toggle = true, -- 369
				rect = Rect(sx - sw * 0.5, sy - sh * 0.5, sw, sh), -- 370
				label = router.slowToggled and "常步" or "轻步", -- 371
				accent = "silk", -- 372
				active = router.slowToggled, -- 373
				highlighted = false, -- 374
				progress = 0, -- 375
				dimmed = false -- 376
			} -- 376
			buttons[#buttons + 1] = { -- 378
				id = "interact", -- 379
				x = rightX - math.floor(8 * u + 0.5), -- 380
				y = bottomY + math.floor(86 * u + 0.5), -- 381
				r = math.floor(31 * u + 0.5), -- 382
				label = interactMeta.label, -- 383
				subLabel = interactMeta.subLabel, -- 384
				accent = interactMeta.urgent and "rouge" or "amber", -- 385
				active = router:isButtonHeld("interact"), -- 386
				highlighted = interactMeta.available, -- 387
				progress = interactMeta.progress, -- 388
				dimmed = not interactMeta.available -- 389
			} -- 389
			if canBottleAim then -- 389
				buttons[#buttons + 1] = { -- 392
					id = "bottle", -- 393
					x = rightX - math.floor(86 * u + 0.5), -- 394
					y = bottomY + math.floor(58 * u + 0.5), -- 395
					r = math.floor(31 * u + 0.5), -- 396
					label = "投瓶", -- 397
					subLabel = "拖瞄", -- 398
					accent = "amber", -- 399
					active = router:isButtonHeld("bottle"), -- 400
					highlighted = true, -- 401
					progress = math.min(1, p.aimHold / 0.12), -- 402
					dimmed = false -- 403
				} -- 403
			end -- 403
		end -- 403
		return bottleCancelCenter -- 407
	end, -- 201
	drawFrame = function(self, deckDraw, padInkDraw, texts, ctx, lastPlay, w, h) -- 410
		local vp = ctx.viewport -- 411
		local sc = math.max(0.25, ctx.overlayScale) -- 412
		local stageX = vp.stageX / sc -- 413
		local stageY = vp.stageY / sc -- 414
		local stageW = vp.stageW / sc -- 415
		local stageH = vp.stageH / sc -- 416
		local deckH = vp.deckH / sc -- 417
		local safeL = vp.safe.left / sc -- 418
		local safeT = vp.safe.top / sc -- 419
		local safeB = vp.safe.bottom / sc -- 420
		local topY = stageY + stageH -- 421
		if topY < h then -- 421
			deckDraw:drawRect( -- 424
				Rect(0, topY, w, h - topY), -- 424
				toColor(PALETTE.inkVoid, 252) -- 424
			) -- 424
			deckDraw:drawSegment( -- 425
				Vec2(0, topY), -- 425
				Vec2(w, topY), -- 425
				1, -- 425
				toColor(PALETTE.silkDim, 140) -- 425
			) -- 425
			local barContentH = math.max(32, h - topY - safeT) -- 426
			local labelY = h - safeT - barContentH * 0.5 -- 427
			local topTitle = ctx.overlayActive and "向西守望 · 掌机竖屏" or (ctx.activeInputMode == "gamepad" and "向西守望 · 手柄竖屏" or "向西守望 · 键鼠竖屏") -- 428
			texts:put( -- 431
				"xs", -- 431
				topTitle, -- 431
				safeL + 12, -- 431
				labelY, -- 431
				toColor(PALETTE.amberCore), -- 431
				0, -- 431
				0.5, -- 431
				"Left", -- 431
				0.8, -- 431
				0.88, -- 431
				0.08 -- 431
			) -- 431
		end -- 431
		if stageX > 0 then -- 431
			deckDraw:drawRect( -- 435
				Rect(0, stageY, stageX, stageH), -- 435
				toColor(PALETTE.inkVoid, 255) -- 435
			) -- 435
			deckDraw:drawRect( -- 436
				Rect(stageX + stageW, stageY, w - stageX - stageW, stageH), -- 436
				toColor(PALETTE.inkVoid, 255) -- 436
			) -- 436
		end -- 436
		if deckH > 0 then -- 436
			fillVGradRect( -- 440
				deckDraw, -- 440
				0, -- 440
				0, -- 440
				w, -- 440
				deckH, -- 440
				toColor(PALETTE.voidDark, 255), -- 440
				toColor(PALETTE.inkWash, 255) -- 440
			) -- 440
			deckDraw:drawSegment( -- 441
				Vec2(0, deckH), -- 441
				Vec2(w, deckH), -- 441
				1.2, -- 441
				toColor(PALETTE.silkLine, 165) -- 441
			) -- 441
			deckDraw:drawSegment( -- 442
				Vec2(18, deckH - 4), -- 442
				Vec2(w - 18, deckH - 4), -- 442
				0.6, -- 442
				toColor(PALETTE.silkDim, 85) -- 442
			) -- 442
			drawDiamond( -- 443
				padInkDraw, -- 443
				w * 0.5, -- 443
				deckH, -- 443
				5, -- 443
				5, -- 443
				toColor(PALETTE.rouge, 220), -- 443
				0.9, -- 443
				toColor(PALETTE.silkLine, 180) -- 443
			) -- 443
			if not ctx.overlayActive then -- 443
				local isGp = ctx.activeInputMode == "gamepad" -- 447
				local inMenu = not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused -- 448
				local centerY = math.max(safeB + 48, deckH * 0.52) -- 449
				local modeTitle = isGp and "手柄操控中" or "键鼠操控中" -- 450
				local subHint = isGp and (inMenu and "摇杆 / 十字键择项 · 确认进入" or "左摇杆移动 · 右摇杆瞄准 · RT / X 开火") or (inMenu and "方向键 / 滚轮择项 · 左键确认 · 右键返回" or "WASD 移动 · 鼠标瞄射 · Q / 右键换弹") -- 451
				texts:put( -- 454
					"sm", -- 454
					modeTitle, -- 454
					w * 0.5, -- 454
					centerY + 14, -- 454
					toColor(PALETTE.amberCore), -- 454
					0.5, -- 454
					0.5, -- 454
					"Center", -- 454
					1, -- 454
					0.78, -- 454
					0.08 -- 454
				) -- 454
				texts:put( -- 455
					"xs", -- 455
					subHint, -- 455
					w * 0.5, -- 455
					centerY - 14, -- 455
					toColor(PALETTE.textDim), -- 455
					0.5, -- 455
					0.5, -- 455
					"Center", -- 455
					0.8, -- 455
					0.82, -- 455
					0.06 -- 455
				) -- 455
				local footY = math.max(safeB + 14, 16) -- 456
				texts:put( -- 457
					"xs", -- 457
					"轻触屏幕切回触屏操控台", -- 457
					w * 0.5, -- 457
					footY, -- 457
					toColor(PALETTE.silkDim), -- 457
					0.5, -- 457
					0.5, -- 457
					"Center", -- 457
					0.8, -- 457
					0.72, -- 457
					0.06 -- 457
				) -- 457
				return -- 458
			end -- 458
			local footY = math.max(safeB + 14, 16) -- 461
			local hint = "左摇杆走位 · 拖上屏或「开火」松手瞄射" -- 462
			if not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused then -- 462
				hint = "可点上屏菜单或用下方导航键" -- 464
			elseif lastPlay ~= nil and lastPlay.reloadOpen then -- 464
				hint = "单指一笔滑连九宫格至「终」 · 可重画或收起" -- 466
			elseif lastPlay ~= nil and lastPlay.craftBench.active then -- 466
				hint = "点选下方兵器方案预看 · 再点「确认打造」" -- 468
			elseif lastPlay ~= nil and lastPlay.escortFailed then -- 468
				hint = "折返山道 · 选择重整再赴或返回标题" -- 470
			elseif lastPlay ~= nil and lastPlay.talentModalActive then -- 470
				hint = "轻触下方军筹卡直接落印 · 或点「收束」观察地形" -- 472
			elseif ctx.modal then -- 472
				hint = "行军札记阅览中 · 点下方「合卷返回」" -- 474
			elseif lastPlay ~= nil and lastPlay.phase == "gate-wait" then -- 474
				hint = "按住「牵手」不放 · 护小满过城门" -- 476
			elseif ctx.childMode then -- 476
				hint = "左摇杆内圈轻步 · 右手蹲伏/跳跃/直接拖屏投瓶" -- 478
			end -- 478
			texts:put( -- 480
				"xs", -- 480
				hint, -- 480
				w * 0.5, -- 480
				footY, -- 480
				toColor(PALETTE.textDim), -- 480
				0.5, -- 480
				0.5, -- 480
				"Center", -- 480
				0.8, -- 480
				0.78, -- 480
				0.06 -- 480
			) -- 480
		end -- 480
	end -- 410
} -- 410
return ____exports -- 410
