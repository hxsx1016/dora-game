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
		if not p.childMode then -- 208
			local cw = math.floor(86 * u + 0.5) -- 211
			local ch = math.floor(32 * u + 0.5) -- 212
			buttons[#buttons + 1] = { -- 213
				id = "cover", -- 214
				x = geom.stickDefaultX, -- 215
				y = postY, -- 216
				r = 24 * u, -- 217
				shape = "pill", -- 218
				toggle = true, -- 219
				rect = Rect(geom.stickDefaultX - cw * 0.5, postY - ch * 0.5, cw, ch), -- 220
				label = router.coverToggled and "离掩体" or "贴掩体", -- 221
				accent = "cyan", -- 222
				active = router.coverToggled or p.coverHug, -- 223
				highlighted = p.coverNear and not router.coverToggled, -- 224
				progress = 0, -- 225
				dimmed = not p.coverNear and not router.coverToggled -- 226
			} -- 226
			buttons[#buttons + 1] = { -- 228
				id = "fire", -- 229
				x = rightX, -- 230
				y = bottomY + math.floor(8 * u + 0.5), -- 231
				r = math.floor(36 * u + 0.5), -- 232
				label = router:getFireStickVisual().dragging and "松手射" or "开火", -- 233
				subLabel = "拖瞄", -- 234
				accent = "rouge", -- 235
				active = router:isButtonHeld("fire"), -- 236
				highlighted = p.reloadPendingEffect ~= "", -- 237
				progress = 0, -- 238
				dimmed = p.gripping -- 239
			} -- 239
			buttons[#buttons + 1] = { -- 241
				id = "jump", -- 242
				x = rightX - math.floor(84 * u + 0.5), -- 243
				y = bottomY - math.floor(16 * u + 0.5), -- 244
				r = math.floor(28 * u + 0.5), -- 245
				label = nearLedge and "翻越" or "翻滚", -- 246
				accent = "cyan", -- 247
				active = router:isButtonHeld("jump"), -- 248
				highlighted = nearLedge, -- 249
				progress = 0, -- 250
				dimmed = p.gripping -- 251
			} -- 251
			buttons[#buttons + 1] = { -- 253
				id = "interact", -- 254
				x = rightX - math.floor(10 * u + 0.5), -- 255
				y = bottomY + math.floor(88 * u + 0.5), -- 256
				r = math.floor(30 * u + 0.5), -- 257
				label = interactMeta.label, -- 258
				subLabel = interactMeta.subLabel, -- 259
				accent = interactMeta.urgent and "rouge" or "amber", -- 260
				active = router:isButtonHeld("interact"), -- 261
				highlighted = interactMeta.available, -- 262
				progress = interactMeta.progress, -- 263
				dimmed = not interactMeta.available -- 264
			} -- 264
			local ____temp_2 = isPlayMode and p.room.key ~= "museum" and p.room.key ~= "tower" -- 266
			if ____temp_2 then -- 266
				local ____opt_0 = p.room.campaign -- 266
				____temp_2 = (____opt_0 and ____opt_0.reloadPuzzle) == true -- 266
			end -- 266
			if ____temp_2 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 266
				local flareY = p.archive.artifactOwned and bottomY + math.floor(126 * u + 0.5) or bottomY + math.floor(68 * u + 0.5) -- 269
				buttons[#buttons + 1] = { -- 270
					id = "flare", -- 271
					x = rightX - math.floor(90 * u + 0.5), -- 272
					y = flareY, -- 273
					r = math.floor(25 * u + 0.5), -- 274
					label = "换弹", -- 275
					accent = "amber", -- 276
					active = false, -- 277
					highlighted = false, -- 278
					progress = 0, -- 279
					dimmed = p.gripping -- 280
				} -- 280
			end -- 280
			if isPlayMode and p.archive.artifactOwned then -- 280
				local eq = p.equippedWeapon == "time_shuttler" -- 284
				buttons[#buttons + 1] = { -- 285
					id = "artifact", -- 286
					x = rightX - math.floor(90 * u + 0.5), -- 287
					y = bottomY + math.floor(68 * u + 0.5), -- 288
					r = math.floor(24 * u + 0.5), -- 289
					label = eq and "收器" or "穿梭", -- 290
					accent = "amber", -- 291
					active = eq, -- 292
					highlighted = eq, -- 293
					progress = 0, -- 294
					dimmed = false -- 295
				} -- 295
			end -- 295
		else -- 295
			local pw = math.floor(68 * u + 0.5) -- 299
			local ph = math.floor(32 * u + 0.5) -- 300
			buttons[#buttons + 1] = { -- 301
				id = "crouch", -- 302
				x = geom.stickDefaultX - math.floor(38 * u + 0.5), -- 303
				y = postY, -- 304
				r = 22 * u, -- 305
				shape = "pill", -- 306
				toggle = true, -- 307
				rect = Rect( -- 308
					geom.stickDefaultX - math.floor(38 * u + 0.5) - pw * 0.5, -- 308
					postY - ph * 0.5, -- 308
					pw, -- 308
					ph -- 308
				), -- 308
				label = router.crouchToggled and "起身" or "蹲伏", -- 309
				accent = "emerald", -- 310
				active = router.crouchToggled or p.player.crouch, -- 311
				highlighted = p.scavChase and not p.player.crouch, -- 312
				progress = 0, -- 313
				dimmed = false -- 314
			} -- 314
			buttons[#buttons + 1] = { -- 316
				id = "cover", -- 317
				x = geom.stickDefaultX + math.floor(38 * u + 0.5), -- 318
				y = postY, -- 319
				r = 22 * u, -- 320
				shape = "pill", -- 321
				toggle = true, -- 322
				rect = Rect( -- 323
					geom.stickDefaultX + math.floor(38 * u + 0.5) - pw * 0.5, -- 323
					postY - ph * 0.5, -- 323
					pw, -- 323
					ph -- 323
				), -- 323
				label = router.slowToggled and "常步" or "轻步", -- 324
				accent = "silk", -- 325
				active = router.slowToggled, -- 326
				highlighted = false, -- 327
				progress = 0, -- 328
				dimmed = false -- 329
			} -- 329
			buttons[#buttons + 1] = { -- 331
				id = "jump", -- 332
				x = rightX, -- 333
				y = bottomY + math.floor(8 * u + 0.5), -- 334
				r = math.floor(32 * u + 0.5), -- 335
				label = "跳跃", -- 336
				accent = "amber", -- 337
				active = router:isButtonHeld("jump"), -- 338
				highlighted = false, -- 339
				progress = 0, -- 340
				dimmed = p.gripping -- 341
			} -- 341
			buttons[#buttons + 1] = { -- 343
				id = "interact", -- 344
				x = rightX - math.floor(8 * u + 0.5), -- 345
				y = bottomY + math.floor(86 * u + 0.5), -- 346
				r = math.floor(31 * u + 0.5), -- 347
				label = interactMeta.label, -- 348
				subLabel = interactMeta.subLabel, -- 349
				accent = interactMeta.urgent and "rouge" or "amber", -- 350
				active = router:isButtonHeld("interact"), -- 351
				highlighted = interactMeta.available, -- 352
				progress = interactMeta.progress, -- 353
				dimmed = not interactMeta.available -- 354
			} -- 354
			if canBottleAim then -- 354
				buttons[#buttons + 1] = { -- 357
					id = "bottle", -- 358
					x = rightX - math.floor(86 * u + 0.5), -- 359
					y = bottomY + math.floor(46 * u + 0.5), -- 360
					r = math.floor(32 * u + 0.5), -- 361
					label = "投瓶", -- 362
					subLabel = "拖瞄", -- 363
					accent = "amber", -- 364
					active = router:isButtonHeld("bottle"), -- 365
					highlighted = true, -- 366
					progress = math.min(1, p.aimHold / 0.12), -- 367
					dimmed = false -- 368
				} -- 368
			end -- 368
		end -- 368
		return bottleCancelCenter -- 372
	end, -- 201
	drawFrame = function(self, deckDraw, padInkDraw, texts, ctx, lastPlay, w, h) -- 375
		local vp = ctx.viewport -- 376
		local sc = math.max(0.25, ctx.overlayScale) -- 377
		local stageX = vp.stageX / sc -- 378
		local stageY = vp.stageY / sc -- 379
		local stageW = vp.stageW / sc -- 380
		local stageH = vp.stageH / sc -- 381
		local deckH = vp.deckH / sc -- 382
		local safeL = vp.safe.left / sc -- 383
		local safeT = vp.safe.top / sc -- 384
		local safeB = vp.safe.bottom / sc -- 385
		local topY = stageY + stageH -- 386
		if topY < h then -- 386
			deckDraw:drawRect( -- 389
				Rect(0, topY, w, h - topY), -- 389
				toColor(PALETTE.inkVoid, 252) -- 389
			) -- 389
			deckDraw:drawSegment( -- 390
				Vec2(0, topY), -- 390
				Vec2(w, topY), -- 390
				1, -- 390
				toColor(PALETTE.silkDim, 140) -- 390
			) -- 390
			local barContentH = math.max(32, h - topY - safeT) -- 391
			local labelY = h - safeT - barContentH * 0.5 -- 392
			texts:put( -- 393
				"xs", -- 393
				"向西守望 · 掌机竖屏", -- 393
				safeL + 12, -- 393
				labelY, -- 393
				toColor(PALETTE.amberCore), -- 393
				0, -- 393
				0.5, -- 393
				"Left", -- 393
				0.8, -- 393
				0.88, -- 393
				0.08 -- 393
			) -- 393
		end -- 393
		if stageX > 0 then -- 393
			deckDraw:drawRect( -- 397
				Rect(0, stageY, stageX, stageH), -- 397
				toColor(PALETTE.inkVoid, 255) -- 397
			) -- 397
			deckDraw:drawRect( -- 398
				Rect(stageX + stageW, stageY, w - stageX - stageW, stageH), -- 398
				toColor(PALETTE.inkVoid, 255) -- 398
			) -- 398
		end -- 398
		if deckH > 0 then -- 398
			fillVGradRect( -- 402
				deckDraw, -- 402
				0, -- 402
				0, -- 402
				w, -- 402
				deckH, -- 402
				toColor(PALETTE.voidDark, 255), -- 402
				toColor(PALETTE.inkWash, 255) -- 402
			) -- 402
			deckDraw:drawSegment( -- 403
				Vec2(0, deckH), -- 403
				Vec2(w, deckH), -- 403
				1.2, -- 403
				toColor(PALETTE.silkLine, 165) -- 403
			) -- 403
			deckDraw:drawSegment( -- 404
				Vec2(18, deckH - 4), -- 404
				Vec2(w - 18, deckH - 4), -- 404
				0.6, -- 404
				toColor(PALETTE.silkDim, 85) -- 404
			) -- 404
			drawDiamond( -- 405
				padInkDraw, -- 405
				w * 0.5, -- 405
				deckH, -- 405
				5, -- 405
				5, -- 405
				toColor(PALETTE.rouge, 220), -- 405
				0.9, -- 405
				toColor(PALETTE.silkLine, 180) -- 405
			) -- 405
			local footY = math.max(safeB + 14, 16) -- 407
			local inOverlayModal = lastPlay ~= nil and (lastPlay.reloadOpen or lastPlay.craftBench.active) -- 408
			local hint = inOverlayModal and "直接在上屏点按或一笔划连" or ((not ctx.gameplayActive or lastPlay ~= nil and lastPlay.paused) and "可点上屏菜单或用下方导航键" or (ctx.childMode and "左摇杆内圈轻步 · 蹲伏/轻步点按切换" or "左摇杆走位 · 点上屏或拖「开火」瞄射")) -- 409
			texts:put( -- 416
				"xs", -- 416
				hint, -- 416
				w * 0.5, -- 416
				footY, -- 416
				toColor(PALETTE.textDim), -- 416
				0.5, -- 416
				0.5, -- 416
				"Center", -- 416
				0.8, -- 416
				0.78, -- 416
				0.06 -- 416
			) -- 416
		end -- 416
	end -- 375
} -- 375
return ____exports -- 375