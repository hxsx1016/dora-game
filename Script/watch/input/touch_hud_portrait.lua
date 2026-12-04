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
		if gameplayActive and p ~= nil and not p.paused then -- 100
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
		if allowFullscreen then -- 138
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
		local rightX = ovW - safeR - math.floor(68 * u + 0.5) -- 205
		local bottomY = math.max( -- 206
			safeB + math.floor(70 * u + 0.5), -- 206
			deckH * 0.4 -- 206
		) -- 206
		local postY = math.min( -- 207
			deckH - 26, -- 207
			geom.stickDefaultY + geom.stickMaxR + math.floor(42 * u + 0.5) -- 207
		) -- 207
		local bottleCancelCenter = { -- 208
			x = rightX - math.floor(14 * u + 0.5), -- 208
			y = bottomY + math.floor(10 * u + 0.5), -- 208
			r = math.floor(34 * u + 0.5) -- 208
		} -- 208
		local peacefulRoom = p.room.key == "museum" or p.room.key == "tower" -- 210
		local gateWait = isPlayMode and p.phase == "gate-wait" -- 211
		if gateWait then -- 213
			local ____buttons_5 = buttons -- 214
			local ____temp_1 = ovW * 0.5 -- 216
			local ____math_max_result_2 = math.max( -- 217
				safeB + math.floor(78 * u + 0.5), -- 217
				deckH * 0.48 -- 217
			) -- 217
			local ____math_floor_result_3 = math.floor(48 * u + 0.5) -- 218
			local ____interactMeta_label_4 = interactMeta.label -- 219
			local ____temp_0 -- 220
			if interactMeta.subLabel ~= "" then -- 220
				____temp_0 = interactMeta.subLabel -- 220
			else -- 220
				____temp_0 = "按住不放" -- 220
			end -- 220
			____buttons_5[#____buttons_5 + 1] = { -- 214
				id = "interact", -- 215
				x = ____temp_1, -- 216
				y = ____math_max_result_2, -- 217
				r = ____math_floor_result_3, -- 218
				label = ____interactMeta_label_4, -- 219
				subLabel = ____temp_0, -- 220
				accent = "amber", -- 221
				active = router:isButtonHeld("interact"), -- 222
				highlighted = true, -- 223
				progress = interactMeta.progress, -- 224
				dimmed = false -- 225
			} -- 225
		elseif not p.childMode then -- 227
			if not peacefulRoom then -- 228
				local cw = math.floor(86 * u + 0.5) -- 229
				local ch = math.floor(32 * u + 0.5) -- 230
				buttons[#buttons + 1] = { -- 231
					id = "cover", -- 232
					x = geom.stickDefaultX, -- 233
					y = postY, -- 234
					r = 24 * u, -- 235
					shape = "pill", -- 236
					toggle = true, -- 237
					rect = Rect(geom.stickDefaultX - cw * 0.5, postY - ch * 0.5, cw, ch), -- 238
					label = router.coverToggled and "离掩体" or "贴掩体", -- 239
					accent = "cyan", -- 240
					active = router.coverToggled or p.coverHug, -- 241
					highlighted = p.coverNear and not router.coverToggled, -- 242
					progress = 0, -- 243
					dimmed = not p.coverNear and not router.coverToggled -- 244
				} -- 244
				buttons[#buttons + 1] = { -- 246
					id = "fire", -- 247
					x = rightX, -- 248
					y = bottomY + math.floor(8 * u + 0.5), -- 249
					r = math.floor(36 * u + 0.5), -- 250
					label = router:getFireStickVisual().dragging and "松手射" or "开火", -- 251
					subLabel = "拖瞄", -- 252
					accent = "rouge", -- 253
					active = router:isButtonHeld("fire"), -- 254
					highlighted = p.reloadPendingEffect ~= "", -- 255
					progress = 0, -- 256
					dimmed = p.gripping -- 257
				} -- 257
			end -- 257
			if not peacefulRoom or p.phase ~= "tower-end" then -- 260
				buttons[#buttons + 1] = { -- 261
					id = "jump", -- 262
					x = peacefulRoom and rightX or rightX - math.floor(84 * u + 0.5), -- 263
					y = peacefulRoom and bottomY + math.floor(8 * u + 0.5) or bottomY - math.floor(16 * u + 0.5), -- 264
					r = math.floor(28 * u + 0.5), -- 265
					label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 266
					accent = "cyan", -- 267
					active = router:isButtonHeld("jump"), -- 268
					highlighted = nearLedge, -- 269
					progress = 0, -- 270
					dimmed = p.gripping -- 271
				} -- 271
			end -- 271
			buttons[#buttons + 1] = { -- 274
				id = "interact", -- 275
				x = rightX - math.floor(10 * u + 0.5), -- 276
				y = bottomY + math.floor(88 * u + 0.5), -- 277
				r = math.floor(30 * u + 0.5), -- 278
				label = interactMeta.label, -- 279
				subLabel = interactMeta.subLabel, -- 280
				accent = interactMeta.urgent and "rouge" or "amber", -- 281
				active = router:isButtonHeld("interact"), -- 282
				highlighted = interactMeta.available, -- 283
				progress = interactMeta.progress, -- 284
				dimmed = not interactMeta.available -- 285
			} -- 285
			local ____temp_8 = isPlayMode and p.room.key ~= "museum" and p.room.key ~= "tower" -- 287
			if ____temp_8 then -- 287
				local ____opt_6 = p.room.campaign -- 288
				____temp_8 = (____opt_6 and ____opt_6.reloadPuzzle) == true -- 287
			end -- 287
			if ____temp_8 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 287
				local flareY = p.archive.artifactOwned and bottomY + math.floor(126 * u + 0.5) or bottomY + math.floor(68 * u + 0.5) -- 290
				buttons[#buttons + 1] = { -- 291
					id = "flare", -- 292
					x = rightX - math.floor(90 * u + 0.5), -- 293
					y = flareY, -- 294
					r = math.floor(25 * u + 0.5), -- 295
					label = "换弹", -- 296
					accent = "amber", -- 297
					active = false, -- 298
					highlighted = false, -- 299
					progress = 0, -- 300
					dimmed = p.gripping -- 301
				} -- 301
			end -- 301
			if isPlayMode and p.archive.artifactOwned then -- 304
				local eq = p.equippedWeapon == "time_shuttler" -- 305
				buttons[#buttons + 1] = { -- 306
					id = "artifact", -- 307
					x = rightX - math.floor(90 * u + 0.5), -- 308
					y = bottomY + math.floor(68 * u + 0.5), -- 309
					r = math.floor(24 * u + 0.5), -- 310
					label = eq and "收器" or "穿梭", -- 311
					accent = "amber", -- 312
					active = eq, -- 313
					highlighted = eq, -- 314
					progress = 0, -- 315
					dimmed = false -- 316
				} -- 316
			end -- 316
		else -- 316
			local pw = math.floor(68 * u + 0.5) -- 320
			local ph = math.floor(32 * u + 0.5) -- 321
			buttons[#buttons + 1] = { -- 322
				id = "crouch", -- 323
				x = geom.stickDefaultX - math.floor(38 * u + 0.5), -- 324
				y = postY, -- 325
				r = 22 * u, -- 326
				shape = "pill", -- 327
				toggle = true, -- 328
				rect = Rect( -- 329
					geom.stickDefaultX - math.floor(38 * u + 0.5) - pw * 0.5, -- 329
					postY - ph * 0.5, -- 329
					pw, -- 329
					ph -- 329
				), -- 329
				label = router.crouchToggled and "起身" or "蹲伏", -- 330
				accent = "emerald", -- 331
				active = router.crouchToggled or p.player.crouch, -- 332
				highlighted = p.scavChase and not p.player.crouch, -- 333
				progress = 0, -- 334
				dimmed = false -- 335
			} -- 335
			buttons[#buttons + 1] = { -- 337
				id = "cover", -- 338
				x = geom.stickDefaultX + math.floor(38 * u + 0.5), -- 339
				y = postY, -- 340
				r = 22 * u, -- 341
				shape = "pill", -- 342
				toggle = true, -- 343
				rect = Rect( -- 344
					geom.stickDefaultX + math.floor(38 * u + 0.5) - pw * 0.5, -- 344
					postY - ph * 0.5, -- 344
					pw, -- 344
					ph -- 344
				), -- 344
				label = router.slowToggled and "常步" or "轻步", -- 345
				accent = "silk", -- 346
				active = router.slowToggled, -- 347
				highlighted = false, -- 348
				progress = 0, -- 349
				dimmed = false -- 350
			} -- 350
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
				dimmed = p.gripping -- 362
			} -- 362
			buttons[#buttons + 1] = { -- 364
				id = "interact", -- 365
				x = rightX - math.floor(8 * u + 0.5), -- 366
				y = bottomY + math.floor(86 * u + 0.5), -- 367
				r = math.floor(31 * u + 0.5), -- 368
				label = interactMeta.label, -- 369
				subLabel = interactMeta.subLabel, -- 370
				accent = interactMeta.urgent and "rouge" or "amber", -- 371
				active = router:isButtonHeld("interact"), -- 372
				highlighted = interactMeta.available, -- 373
				progress = interactMeta.progress, -- 374
				dimmed = not interactMeta.available -- 375
			} -- 375
			if canBottleAim then -- 377
				buttons[#buttons + 1] = { -- 378
					id = "bottle", -- 379
					x = rightX - math.floor(86 * u + 0.5), -- 380
					y = bottomY + math.floor(46 * u + 0.5), -- 381
					r = math.floor(32 * u + 0.5), -- 382
					label = "投瓶", -- 383
					subLabel = "拖瞄", -- 384
					accent = "amber", -- 385
					active = router:isButtonHeld("bottle"), -- 386
					highlighted = true, -- 387
					progress = math.min(1, p.aimHold / 0.12), -- 388
					dimmed = false -- 389
				} -- 389
			end -- 389
		end -- 389
		return bottleCancelCenter -- 393
	end, -- 201
	drawFrame = function(self, deckDraw, padInkDraw, texts, ctx, lastPlay, w, h) -- 396
		local vp = ctx.viewport -- 397
		local sc = math.max(0.25, ctx.overlayScale) -- 398
		local stageX = vp.stageX / sc -- 399
		local stageY = vp.stageY / sc -- 400
		local stageW = vp.stageW / sc -- 401
		local stageH = vp.stageH / sc -- 402
		local deckH = vp.deckH / sc -- 403
		local safeL = vp.safe.left / sc -- 404
		local safeT = vp.safe.top / sc -- 405
		local safeB = vp.safe.bottom / sc -- 406
		local topY = stageY + stageH -- 407
		if topY < h then -- 409
			deckDraw:drawRect( -- 410
				Rect(0, topY, w, h - topY), -- 410
				toColor(PALETTE.inkVoid, 252) -- 410
			) -- 410
			deckDraw:drawSegment( -- 411
				Vec2(0, topY), -- 411
				Vec2(w, topY), -- 411
				1, -- 411
				toColor(PALETTE.silkDim, 140) -- 411
			) -- 411
			local barContentH = math.max(32, h - topY - safeT) -- 412
			local labelY = h - safeT - barContentH * 0.5 -- 413
			texts:put( -- 414
				"xs", -- 414
				"向西守望 · 掌机竖屏", -- 414
				safeL + 12, -- 414
				labelY, -- 414
				toColor(PALETTE.amberCore), -- 414
				0, -- 414
				0.5, -- 414
				"Left", -- 414
				0.8, -- 414
				0.88, -- 414
				0.08 -- 414
			) -- 414
		end -- 414
		if stageX > 0 then -- 417
			deckDraw:drawRect( -- 418
				Rect(0, stageY, stageX, stageH), -- 418
				toColor(PALETTE.inkVoid, 255) -- 418
			) -- 418
			deckDraw:drawRect( -- 419
				Rect(stageX + stageW, stageY, w - stageX - stageW, stageH), -- 419
				toColor(PALETTE.inkVoid, 255) -- 419
			) -- 419
		end -- 419
		if deckH > 0 then -- 422
			fillVGradRect( -- 423
				deckDraw, -- 423
				0, -- 423
				0, -- 423
				w, -- 423
				deckH, -- 423
				toColor(PALETTE.voidDark, 255), -- 423
				toColor(PALETTE.inkWash, 255) -- 423
			) -- 423
			deckDraw:drawSegment( -- 424
				Vec2(0, deckH), -- 424
				Vec2(w, deckH), -- 424
				1.2, -- 424
				toColor(PALETTE.silkLine, 165) -- 424
			) -- 424
			deckDraw:drawSegment( -- 425
				Vec2(18, deckH - 4), -- 425
				Vec2(w - 18, deckH - 4), -- 425
				0.6, -- 425
				toColor(PALETTE.silkDim, 85) -- 425
			) -- 425
			drawDiamond( -- 426
				padInkDraw, -- 426
				w * 0.5, -- 426
				deckH, -- 426
				5, -- 426
				5, -- 426
				toColor(PALETTE.rouge, 220), -- 426
				0.9, -- 426
				toColor(PALETTE.silkLine, 180) -- 426
			) -- 426
			local footY = math.max(safeB + 14, 16) -- 428
			local inOverlayModal = lastPlay ~= nil and (lastPlay.reloadOpen or lastPlay.craftBench.active) -- 429
			local hint = inOverlayModal and "直接在上屏点按或一笔划连" or ((not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused) and "可点上屏菜单或用下方导航键" or (ctx.childMode and "左摇杆内圈轻步 · 蹲伏/轻步点按切换" or "左摇杆走位 · 点上屏或拖「开火」瞄射")) -- 430
			texts:put( -- 437
				"xs", -- 437
				hint, -- 437
				w * 0.5, -- 437
				footY, -- 437
				toColor(PALETTE.textDim), -- 437
				0.5, -- 437
				0.5, -- 437
				"Center", -- 437
				0.8, -- 437
				0.78, -- 437
				0.06 -- 437
			) -- 437
		end -- 437
	end -- 396
} -- 396
return ____exports -- 396
