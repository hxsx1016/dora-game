-- [ts]: cuff_shots.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 21
local Color = ____Dora.Color -- 21
local Rect = ____Dora.Rect -- 21
local Vec2 = ____Dora.Vec2 -- 21
local ____play = require("Script.watch.play") -- 22
local GATE_FAREWELL_TICKS = ____play.GATE_FAREWELL_TICKS -- 22
local PROLOGUE_GIVE_TICKS = ____play.PROLOGUE_GIVE_TICKS -- 22
local ____dialogues = require("Script.watch.dialogues") -- 23
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 23
local ____narrative = require("Script.watch.fe.ui.narrative") -- 27
local drawCinematicDialoguePanel = ____narrative.drawCinematicDialoguePanel -- 27
local ____target = require("Script.watch.target") -- 28
local getActiveTarget = ____target.getActiveTarget -- 28
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 30
local G05_PIXEL_RETURN_END = ____gate_transition.G05_PIXEL_RETURN_END -- 31
local G05_PIXEL_RETURN_START = ____gate_transition.G05_PIXEL_RETURN_START -- 32
local createGateTransitionPlugin = ____gate_transition.createGateTransitionPlugin -- 34
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 36
local clamp01 = ____lowpoly.clamp01 -- 36
local smoothstep = ____lowpoly.smoothstep -- 36
local ____theme = require("Script.watch.fe.theme") -- 37
local PALETTE = ____theme.PALETTE -- 38
local drawSilkVeil = ____theme.drawSilkVeil -- 41
local fillRadialGlow = ____theme.fillRadialGlow -- 42
local fillVGradRect = ____theme.fillVGradRect -- 43
local lerpRGBA = ____theme.lerpRGBA -- 44
local rgba = ____theme.rgba -- 45
local toColor = ____theme.toColor -- 46
local GATE_AUDIO_ROOT = "assets/audio/gate/" -- 91
local LINE_P05 = "小满，慢慢数到二十。哥要是还没出来，你就往北塔走。" -- 92
local LINE_P05_KNOCK = "到了北塔敲两下门，把针套里的字递进去。" -- 93
local LINE_G05 = "我们走吧。" -- 94
--- 统一明初守卒补线青布袖口色板（与《明朝全局美术设定》完全一致，灰度亮度差 > 60%）
____exports.CUFF_PALETTE = { -- 97
	indigoBase = rgba(34, 52, 74, 255), -- 98
	indigoShadow = rgba(18, 28, 42, 255), -- 99
	indigoFold = rgba(54, 78, 104, 255), -- 100
	patchDark = rgba(24, 38, 56, 255), -- 101
	hemEdge = rgba(68, 92, 118, 255), -- 102
	armWrapLinen = rgba(154, 142, 120, 255), -- 103
	armWrapShadow = rgba(102, 92, 78, 255), -- 104
	stitchThread = rgba(232, 224, 204, 255), -- 106
	stitchPinhole = rgba(14, 19, 28, 255), -- 107
	skinBase = rgba(188, 146, 116, 255), -- 108
	skinShadow = rgba(138, 102, 78, 255), -- 109
	skinLight = rgba(216, 178, 148, 255), -- 110
	childSkin = rgba(226, 196, 170, 255), -- 111
	childSkinShadow = rgba(176, 144, 120, 255), -- 112
	childSleeve = rgba(164, 142, 114, 255), -- 113
	childCord = rgba(168, 56, 52, 255) -- 114
} -- 114
local function rotPt(ox, oy, lx, ly, cosA, sinA, scale) -- 117
	local sx = lx * scale -- 118
	local sy = ly * scale -- 119
	return Vec2(ox + sx * cosA - sy * sinA, oy + sx * sinA + sy * cosA) -- 120
end -- 117
local function tinted(base, warmth, opacity) -- 123
	local warmTarget = rgba( -- 124
		math.min(255, base.r + 22), -- 125
		math.min(255, base.g + 12), -- 126
		math.max(0, base.b - 10), -- 127
		base.a -- 128
	) -- 128
	local mixed = lerpRGBA( -- 130
		base, -- 130
		warmTarget, -- 130
		clamp01(warmth) -- 130
	) -- 130
	return toColor( -- 131
		mixed, -- 131
		math.floor(mixed.a * clamp01(opacity) + 0.5) -- 131
	) -- 131
end -- 123
--- 统一「补过一道浅线的青布袖口」视觉组件：
-- P03 擦碎瓷、P05 城门拉袖、G05 风台重逢 与 Wave 2 E02 博物馆回柜四镜严格共用本函数。
function ____exports.drawPatchedCuff(draw, glow, opts) -- 138
	local op = clamp01(opts.opacity or 1) -- 143
	if op <= 0.01 then -- 144
		return -- 145
	end -- 145
	local ox = opts.wristX -- 147
	local oy = opts.wristY -- 148
	local s = math.max(0.2, opts.scale) -- 149
	local cosA = math.cos(opts.angleRad) -- 150
	local sinA = math.sin(opts.angleRad) -- 151
	local w = clamp01(opts.warmth or 0) -- 152
	local pull = clamp01(opts.cuffPullBack or 0) * 28 -- 153
	local function pt(lx, ly) -- 154
		return rotPt( -- 154
			ox, -- 154
			oy, -- 154
			lx, -- 154
			ly, -- 154
			cosA, -- 154
			sinA, -- 154
			s -- 154
		) -- 154
	end -- 154
	local hl = clamp01(opts.stitchHighlight or 0.25) -- 155
	if opts.uiArt ~= nil then -- 158
		local framePath = (opts.pose == "clasp" or opts.pose == "pinch") and "assets/art/cutscene_cuff_rig.clip|cuff_zhou_clasp" or "assets/art/cutscene_cuff_rig.clip|cuff_zhou_open" -- 159
		local key = opts.instanceKey or "patched_cuff_zhou" -- 162
		local spriteW = 368 * s -- 163
		local spriteH = 166 * s -- 164
		local anchorOffset = pull * 0.55 -- 165
		local placedPos = pt(-anchorOffset, 0) -- 166
		local tintCol = tinted( -- 167
			rgba(232, 238, 246, 255), -- 167
			w * 0.72, -- 167
			1 -- 167
		) -- 167
		if opts.uiArt:tryPlacePath( -- 168
			framePath, -- 168
			key, -- 168
			placedPos.x, -- 168
			placedPos.y, -- 168
			spriteW, -- 168
			spriteH, -- 168
			{ -- 168
				anchorX = 0.57, -- 169
				anchorY = 0.5, -- 170
				angle = -(opts.angleRad * 180) / math.pi, -- 171
				color = tintCol, -- 172
				opacity = op, -- 173
				smooth = true, -- 174
				layer = opts.layer or 4 -- 175
			} -- 175
		) then -- 175
			if hl > 0.08 then -- 177
				local stitchPos = pt(-58 - anchorOffset, -6) -- 178
				fillRadialGlow( -- 179
					glow, -- 180
					stitchPos.x, -- 181
					stitchPos.y, -- 182
					36 * s, -- 183
					22 * s, -- 184
					toColor( -- 185
						____exports.CUFF_PALETTE.stitchThread, -- 185
						math.floor(52 * hl * op + 0.5) -- 185
					), -- 185
					toColor(____exports.CUFF_PALETTE.stitchThread, 0), -- 186
					12 -- 187
				) -- 187
			end -- 187
			return -- 190
		end -- 190
	end -- 190
	local cuffFront = 6 - pull -- 195
	draw:drawPolygon( -- 196
		{ -- 196
			pt(-250, -48), -- 197
			pt(cuffFront, -36), -- 198
			pt(cuffFront, 38), -- 199
			pt(-250, 52) -- 200
		}, -- 200
		tinted(____exports.CUFF_PALETTE.indigoBase, w, op), -- 201
		1.4, -- 201
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op) -- 201
	) -- 201
	draw:drawPolygon( -- 204
		{ -- 204
			pt(-250, -48), -- 205
			pt(cuffFront, -36), -- 206
			pt(cuffFront, -8), -- 207
			pt(-250, -14) -- 208
		}, -- 208
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op * 0.88) -- 209
	) -- 209
	draw:drawPolygon( -- 212
		{ -- 212
			pt(-230, 14), -- 213
			pt(cuffFront - 6, 10), -- 214
			pt(cuffFront - 4, 32), -- 215
			pt(-230, 40) -- 216
		}, -- 216
		tinted(____exports.CUFF_PALETTE.indigoFold, w, op * 0.52) -- 217
	) -- 217
	draw:drawSegment( -- 218
		pt(-185, 16), -- 218
		pt(cuffFront - 18, 12), -- 218
		1.2 * s, -- 218
		tinted(____exports.CUFF_PALETTE.hemEdge, w, op * 0.55) -- 218
	) -- 218
	draw:drawSegment( -- 219
		pt(-160, -10), -- 219
		pt(cuffFront - 26, -6), -- 219
		1.1 * s, -- 219
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op * 0.75) -- 219
	) -- 219
	draw:drawPolygon( -- 222
		{ -- 222
			pt(cuffFront - 8, -28), -- 223
			pt(cuffFront + 16, -24), -- 224
			pt(cuffFront + 16, 26), -- 225
			pt(cuffFront - 8, 28) -- 226
		}, -- 226
		tinted(____exports.CUFF_PALETTE.armWrapLinen, w, op), -- 227
		1, -- 227
		tinted(____exports.CUFF_PALETTE.armWrapShadow, w, op) -- 227
	) -- 227
	draw:drawSegment( -- 228
		pt(cuffFront + 3, -25), -- 228
		pt(cuffFront + 7, 25), -- 228
		1.3 * s, -- 228
		tinted(____exports.CUFF_PALETTE.armWrapShadow, w, op * 0.72) -- 228
	) -- 228
	draw:drawPolygon( -- 231
		{ -- 231
			pt(cuffFront - 16, -37), -- 232
			pt(cuffFront + 2, -36), -- 233
			pt(cuffFront + 2, 38), -- 234
			pt(cuffFront - 16, 39) -- 235
		}, -- 235
		tinted(____exports.CUFF_PALETTE.indigoBase, w, op), -- 236
		1.3, -- 236
		tinted(____exports.CUFF_PALETTE.hemEdge, w, op * 0.85) -- 236
	) -- 236
	local pX0 = cuffFront - 72 -- 239
	local pX1 = cuffFront - 18 -- 240
	local pY0 = -16 -- 241
	local pY1 = 22 -- 242
	draw:drawPolygon( -- 243
		{ -- 243
			pt(pX0, pY0), -- 244
			pt(pX1, pY0 + 3), -- 245
			pt(pX1 - 2, pY1), -- 246
			pt(pX0 + 3, pY1 - 2) -- 247
		}, -- 247
		tinted(____exports.CUFF_PALETTE.patchDark, w, op), -- 248
		1.1, -- 248
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op) -- 248
	) -- 248
	local seamStartX = pX0 + 6 -- 251
	local seamStartY = pY0 + 5 -- 252
	local seamEndX = pX1 - 7 -- 253
	local seamEndY = pY1 - 5 -- 254
	draw:drawSegment( -- 255
		pt(seamStartX, seamStartY), -- 256
		pt(seamEndX, seamEndY), -- 257
		1.5 * s, -- 258
		tinted(____exports.CUFF_PALETTE.stitchPinhole, w, op * 0.92) -- 259
	) -- 259
	local stitchCol = tinted(____exports.CUFF_PALETTE.stitchThread, w * 0.4, op) -- 262
	local pinCol = tinted(____exports.CUFF_PALETTE.stitchPinhole, w, op * 0.92) -- 263
	local stitches = 6 -- 264
	local k = 0 -- 265
	do -- 265
		k = 0 -- 266
		while k < stitches do -- 266
			local t = (k + 0.5) / stitches -- 267
			local mx = seamStartX + (seamEndX - seamStartX) * t -- 268
			local my = seamStartY + (seamEndY - seamStartY) * t -- 269
			local nx = -4.8 -- 270
			local ny = 6.2 -- 271
			local a = pt(mx - nx, my - ny) -- 272
			local b = pt(mx + nx, my + ny) -- 273
			draw:drawDot(a, 1.3 * s, pinCol) -- 274
			draw:drawDot(b, 1.3 * s, pinCol) -- 275
			draw:drawSegment(a, b, 2 * s, stitchCol) -- 276
			if hl > 0.05 then -- 277
				glow:drawSegment( -- 278
					a, -- 278
					b, -- 278
					2.4 * s, -- 278
					toColor( -- 278
						____exports.CUFF_PALETTE.stitchThread, -- 278
						math.floor(74 * hl * op + 0.5) -- 278
					) -- 278
				) -- 278
			end -- 278
			k = k + 1 -- 266
		end -- 266
	end -- 266
	local handBase = cuffFront + 14 -- 283
	local skinCol = tinted(____exports.CUFF_PALETTE.skinBase, w, op) -- 284
	local skinSh = tinted(____exports.CUFF_PALETTE.skinShadow, w, op) -- 285
	local skinHi = tinted(____exports.CUFF_PALETTE.skinLight, w, op * 0.85) -- 286
	if opts.pose == "wipe" then -- 288
		draw:drawPolygon( -- 290
			{ -- 290
				pt(handBase - 4, -20), -- 291
				pt(handBase + 46, -24), -- 292
				pt(handBase + 54, 4), -- 293
				pt(handBase + 38, 22), -- 294
				pt(handBase - 4, 20) -- 295
			}, -- 295
			skinCol, -- 296
			1.1, -- 296
			skinSh -- 296
		) -- 296
		draw:drawSegment( -- 297
			pt(handBase + 16, -2), -- 297
			pt(handBase + 52, -6), -- 297
			1.4 * s, -- 297
			skinSh -- 297
		) -- 297
		draw:drawSegment( -- 298
			pt(handBase + 14, 10), -- 298
			pt(handBase + 46, 8), -- 298
			1.4 * s, -- 298
			skinSh -- 298
		) -- 298
	elseif opts.pose == "pinch" then -- 299
		draw:drawPolygon( -- 301
			{ -- 301
				pt(handBase - 4, -22), -- 302
				pt(handBase + 44, -18), -- 303
				pt(handBase + 54, 6), -- 304
				pt(handBase + 28, 26), -- 305
				pt(handBase - 4, 22) -- 306
			}, -- 306
			skinCol, -- 307
			1.1, -- 307
			skinSh -- 307
		) -- 307
		draw:drawSegment( -- 308
			pt(handBase + 24, 16), -- 308
			pt(handBase + 52, 4), -- 308
			6.2 * s, -- 308
			skinHi -- 308
		) -- 308
		draw:drawSegment( -- 309
			pt(handBase + 30, -14), -- 309
			pt(handBase + 54, -4), -- 309
			5.6 * s, -- 309
			skinCol -- 309
		) -- 309
	elseif opts.pose == "clasp" then -- 310
		draw:drawPolygon( -- 312
			{ -- 312
				pt(handBase - 2, -22), -- 313
				pt(handBase + 52, -20), -- 314
				pt(handBase + 66, 2), -- 315
				pt(handBase + 44, 26), -- 316
				pt(handBase - 2, 22) -- 317
			}, -- 317
			skinCol, -- 318
			1.2, -- 318
			skinSh -- 318
		) -- 318
		draw:drawSegment( -- 319
			pt(handBase + 26, 20), -- 319
			pt(handBase + 58, 12), -- 319
			6.5 * s, -- 319
			skinHi -- 319
		) -- 319
		draw:drawSegment( -- 320
			pt(handBase + 46, -14), -- 320
			pt(handBase + 72, -10), -- 320
			5.2 * s, -- 320
			skinCol -- 320
		) -- 320
		draw:drawSegment( -- 321
			pt(handBase + 48, -2), -- 321
			pt(handBase + 76, 1), -- 321
			5.4 * s, -- 321
			skinCol -- 321
		) -- 321
	else -- 321
		local reachExt = opts.pose == "reach" and 10 or 0 -- 324
		draw:drawPolygon( -- 325
			{ -- 325
				pt(handBase - 4, -20), -- 326
				pt(handBase + 44 + reachExt, -18), -- 327
				pt(handBase + 56 + reachExt, 4), -- 328
				pt(handBase + 34 + reachExt * 0.5, 24), -- 329
				pt(handBase - 4, 20) -- 330
			}, -- 330
			skinCol, -- 331
			1.1, -- 331
			skinSh -- 331
		) -- 331
		draw:drawSegment( -- 333
			pt(handBase + 42 + reachExt, -14), -- 333
			pt(handBase + 74 + reachExt, -16), -- 333
			4.6 * s, -- 333
			skinCol -- 333
		) -- 333
		draw:drawSegment( -- 334
			pt(handBase + 46 + reachExt, -4), -- 334
			pt(handBase + 80 + reachExt, -3), -- 334
			4.8 * s, -- 334
			skinCol -- 334
		) -- 334
		draw:drawSegment( -- 335
			pt(handBase + 44 + reachExt, 6), -- 335
			pt(handBase + 76 + reachExt, 9), -- 335
			4.6 * s, -- 335
			skinCol -- 335
		) -- 335
		draw:drawSegment( -- 336
			pt(handBase + 26 + reachExt * 0.5, 18), -- 336
			pt(handBase + 56 + reachExt * 0.6, 28), -- 336
			5.2 * s, -- 336
			skinHi -- 336
		) -- 336
	end -- 336
end -- 138
--- 绘制小满伸出的小手（优先使用手绘 cutscene_cuff_rig.clip 幼童红袄手腕部件）
local function drawChildHand(draw, ox, oy, angleRad, scale, pose, opacity, withCompassCord, uiArt, instanceKey, layer) -- 341
	if withCompassCord == nil then -- 349
		withCompassCord = true -- 349
	end -- 349
	if instanceKey == nil then -- 351
		instanceKey = "cuff_child_hand" -- 351
	end -- 351
	if layer == nil then -- 352
		layer = 5 -- 352
	end -- 352
	local op = clamp01(opacity) -- 354
	if op <= 0.01 then -- 355
		return -- 356
	end -- 356
	local s = math.max(0.2, scale) -- 358
	if uiArt ~= nil then -- 359
		if pose == "two_fingers" then -- 360
			if uiArt:tryPlacePath( -- 361
				"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_peek", -- 362
				instanceKey .. "_peek", -- 363
				ox, -- 364
				oy, -- 365
				116 * s, -- 366
				134 * s, -- 367
				{ -- 368
					anchorX = 0.5, -- 369
					anchorY = 0.16, -- 370
					angle = 90, -- 371
					opacity = op, -- 372
					smooth = true, -- 373
					layer = layer -- 374
				} -- 374
			) then -- 374
				return -- 377
			end -- 377
		else -- 377
			local relDeg = -((angleRad - math.pi) * 180) / math.pi -- 380
			if uiArt:tryPlacePath( -- 381
				"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_reach", -- 382
				instanceKey .. "_reach", -- 383
				ox, -- 384
				oy, -- 385
				298 * s, -- 386
				132 * s, -- 387
				{ -- 388
					anchorX = 0.43, -- 389
					anchorY = 0.52, -- 390
					angle = relDeg, -- 391
					opacity = op, -- 392
					smooth = true, -- 393
					layer = layer -- 394
				} -- 394
			) then -- 394
				if withCompassCord then -- 397
					local cosA = math.cos(angleRad) -- 398
					local sinA = math.sin(angleRad) -- 399
					local p1 = rotPt( -- 400
						ox, -- 400
						oy, -- 400
						-12, -- 400
						-16, -- 400
						cosA, -- 400
						sinA, -- 400
						s -- 400
					) -- 400
					local p2 = rotPt( -- 401
						ox, -- 401
						oy, -- 401
						-6, -- 401
						16, -- 401
						cosA, -- 401
						sinA, -- 401
						s -- 401
					) -- 401
					draw:drawSegment( -- 402
						p1, -- 402
						p2, -- 402
						2.2 * s, -- 402
						toColor( -- 402
							____exports.CUFF_PALETTE.childCord, -- 402
							math.floor(165 * op + 0.5) -- 402
						) -- 402
					) -- 402
				end -- 402
				return -- 404
			end -- 404
		end -- 404
	end -- 404
	local cosA = math.cos(angleRad) -- 409
	local sinA = math.sin(angleRad) -- 410
	local function pt(lx, ly) -- 411
		return rotPt( -- 411
			ox, -- 411
			oy, -- 411
			lx, -- 411
			ly, -- 411
			cosA, -- 411
			sinA, -- 411
			s -- 411
		) -- 411
	end -- 411
	local skin = toColor( -- 412
		____exports.CUFF_PALETTE.childSkin, -- 412
		math.floor(255 * op + 0.5) -- 412
	) -- 412
	local sh = toColor( -- 413
		____exports.CUFF_PALETTE.childSkinShadow, -- 413
		math.floor(255 * op + 0.5) -- 413
	) -- 413
	local sleeve = toColor( -- 414
		____exports.CUFF_PALETTE.childSleeve, -- 414
		math.floor(255 * op + 0.5) -- 414
	) -- 414
	if pose == "two_fingers" then -- 416
		draw:drawSegment( -- 418
			pt(-18, -4), -- 418
			pt(18, -5), -- 418
			5 * s, -- 418
			skin -- 418
		) -- 418
		draw:drawSegment( -- 419
			pt(-16, 6), -- 419
			pt(22, 7), -- 419
			5 * s, -- 419
			skin -- 419
		) -- 419
		draw:drawDot( -- 420
			pt(18, -5), -- 420
			2.5 * s, -- 420
			sh -- 420
		) -- 420
		draw:drawDot( -- 421
			pt(22, 7), -- 421
			2.5 * s, -- 421
			sh -- 421
		) -- 421
		return -- 422
	end -- 422
	draw:drawPolygon( -- 426
		{ -- 426
			pt(-135, -24), -- 427
			pt(-6, -18), -- 428
			pt(-6, 18), -- 429
			pt(-135, 26) -- 430
		}, -- 430
		sleeve, -- 431
		1.1, -- 431
		sh -- 431
	) -- 431
	if withCompassCord then -- 433
		draw:drawSegment( -- 435
			pt(-10, -18), -- 435
			pt(-4, 18), -- 435
			2.6 * s, -- 435
			toColor( -- 435
				____exports.CUFF_PALETTE.childCord, -- 435
				math.floor(235 * op + 0.5) -- 435
			) -- 435
		) -- 435
		draw:drawSegment( -- 436
			pt(-4, -18), -- 436
			pt(2, 18), -- 436
			2.2 * s, -- 436
			toColor( -- 436
				____exports.CUFF_PALETTE.childCord, -- 436
				math.floor(200 * op + 0.5) -- 436
			) -- 436
		) -- 436
	end -- 436
	draw:drawPolygon( -- 440
		{ -- 440
			pt(-4, -15), -- 441
			pt(28, -14), -- 442
			pt(34, 2), -- 443
			pt(22, 17), -- 444
			pt(-4, 15) -- 445
		}, -- 445
		skin, -- 446
		1, -- 446
		sh -- 446
	) -- 446
	if pose == "clutch" or pose == "clasp" then -- 448
		draw:drawSegment( -- 450
			pt(24, -11), -- 450
			pt(44, -6), -- 450
			4 * s, -- 450
			skin -- 450
		) -- 450
		draw:drawSegment( -- 451
			pt(26, -2), -- 451
			pt(47, 2), -- 451
			4.2 * s, -- 451
			skin -- 451
		) -- 451
		draw:drawSegment( -- 452
			pt(24, 6), -- 452
			pt(43, 9), -- 452
			4 * s, -- 452
			skin -- 452
		) -- 452
		draw:drawSegment( -- 453
			pt(16, 14), -- 453
			pt(34, 16), -- 453
			4.2 * s, -- 453
			skin -- 453
		) -- 453
	else -- 453
		draw:drawSegment( -- 456
			pt(26, -12), -- 456
			pt(52, -16), -- 456
			3.6 * s, -- 456
			skin -- 456
		) -- 456
		draw:drawSegment( -- 457
			pt(29, -4), -- 457
			pt(57, -5), -- 457
			3.8 * s, -- 457
			skin -- 457
		) -- 457
		draw:drawSegment( -- 458
			pt(28, 4), -- 458
			pt(54, 7), -- 458
			3.6 * s, -- 458
			skin -- 458
		) -- 458
		draw:drawSegment( -- 459
			pt(24, 11), -- 459
			pt(46, 17), -- 459
			3.4 * s, -- 459
			skin -- 459
		) -- 459
		draw:drawSegment( -- 460
			pt(14, 15), -- 460
			pt(34, 26), -- 460
			4 * s, -- 460
			skin -- 460
		) -- 460
	end -- 460
end -- 341
--- 仅在 G05 重逢抬镜后绘制全幅冷月蹲姿周戍重逢插画（去生硬小弹窗框，自然融于全屏遮幅）
local function drawZhouShuReunionPortrait(draw, _inkDraw, art, glow, w, h, tiltOffsetY, alpha) -- 465
	local a = clamp01(alpha) -- 475
	if a <= 0.01 then -- 476
		return -- 477
	end -- 477
	local barH = math.floor(h * 0.068 + 0.5) -- 479
	local viewH = math.max(120, h - barH * 2) -- 480
	local scaleCover = math.max(w / 960, (viewH + 40) / 540) -- 481
	local imgW = 960 * scaleCover -- 482
	local imgH = 540 * scaleCover -- 483
	local cy = h * 0.5 - tiltOffsetY -- 484
	local placed = art:tryPlacePath( -- 486
		"assets/art/cg_g05_reunion.png", -- 487
		"g05_zhoushu_reunion_cg", -- 488
		w * 0.5, -- 489
		cy, -- 490
		imgW, -- 491
		imgH, -- 492
		{ -- 493
			anchorX = 0.5, -- 494
			anchorY = 0.5, -- 495
			opacity = a, -- 496
			smooth = true, -- 497
			layer = 1 -- 498
		} -- 498
	) -- 498
	if not placed then -- 501
		fillVGradRect( -- 502
			draw, -- 503
			0, -- 504
			barH, -- 505
			w, -- 506
			viewH, -- 507
			Color( -- 508
				10, -- 508
				15, -- 508
				24, -- 508
				math.floor(230 * a + 0.5) -- 508
			), -- 508
			Color( -- 509
				22, -- 509
				34, -- 509
				52, -- 509
				math.floor(238 * a + 0.5) -- 509
			) -- 509
		) -- 509
		art:tryPlace( -- 511
			"soldier_offer", -- 512
			"g05_zhoushu_closeup", -- 513
			w * 0.58, -- 514
			barH + 20, -- 515
			190, -- 516
			260, -- 517
			{opacity = a, layer = 2} -- 518
		) -- 518
	end -- 518
	fillVGradRect( -- 522
		draw, -- 522
		0, -- 522
		barH, -- 522
		w, -- 522
		72, -- 522
		Color( -- 522
			6, -- 522
			9, -- 522
			14, -- 522
			math.floor(145 * a + 0.5) -- 522
		), -- 522
		Color(6, 9, 14, 0) -- 522
	) -- 522
	fillVGradRect( -- 523
		draw, -- 523
		0, -- 523
		h - barH - 64, -- 523
		w, -- 523
		64, -- 523
		Color(6, 9, 14, 0), -- 523
		Color( -- 523
			6, -- 523
			9, -- 523
			14, -- 523
			math.floor(135 * a + 0.5) -- 523
		) -- 523
	) -- 523
	fillRadialGlow( -- 524
		glow, -- 524
		w * 0.54, -- 524
		h * 0.58, -- 524
		w * 0.34, -- 524
		h * 0.34, -- 524
		Color( -- 524
			196, -- 524
			214, -- 524
			232, -- 524
			math.floor(32 * a + 0.5) -- 524
		), -- 524
		Color(110, 142, 174, 0), -- 524
		16 -- 524
	) -- 524
end -- 465
____exports.CuffShotsPlugin = __TS__Class() -- 527
local CuffShotsPlugin = ____exports.CuffShotsPlugin -- 527
CuffShotsPlugin.name = "CuffShotsPlugin" -- 527
function CuffShotsPlugin.prototype.____constructor(self) -- 527
	self.id = "fe-01-cuff-shots" -- 528
	self.animTime = 0 -- 530
	self.prevPhase = "" -- 531
	self.activeShot = "" -- 532
	self.rehearsalShot = "" -- 535
	self.rehearsalTime = 0 -- 536
	self.rehearsalDuration = 3 -- 537
	self.rehearsalAutoAdvance = true -- 538
	self.p03Progress = 0 -- 541
	self.p05Progress = 0 -- 542
	self.p05ExitTimer = -1 -- 543
	self.g05SleeveExtend = 0 -- 544
	self.g05ReunionElapsed = 0 -- 545
	self.g05LineTriggered = false -- 546
	self.g05AbortVisualCount = 0 -- 547
	self.lastReleasedAbortCount = 0 -- 548
end -- 527
function CuffShotsPlugin.prototype.onBindPlay(self, p, _view) -- 550
	self.animTime = 0 -- 551
	self.prevPhase = p.phase -- 552
	self.activeShot = "" -- 553
	self.p03Progress = 0 -- 554
	self.p05Progress = 0 -- 555
	self.p05ExitTimer = -1 -- 556
	self.g05SleeveExtend = 0 -- 557
	self.g05ReunionElapsed = 0 -- 558
	self.g05LineTriggered = false -- 559
	self.g05AbortVisualCount = 0 -- 560
	self.lastReleasedAbortCount = 0 -- 561
end -- 550
function CuffShotsPlugin.prototype.rehearseShot(self, shot, fixedTime) -- 569
	self.rehearsalShot = shot -- 570
	if shot == "" then -- 571
		self.rehearsalTime = 0 -- 572
		self.rehearsalAutoAdvance = true -- 573
		return -- 574
	end -- 574
	self.rehearsalDuration = shot == "P03" and 3 or 4 -- 576
	if fixedTime ~= nil then -- 577
		self.rehearsalTime = math.max( -- 578
			0, -- 578
			math.min(self.rehearsalDuration, fixedTime) -- 578
		) -- 578
		self.rehearsalAutoAdvance = false -- 579
	else -- 579
		self.rehearsalTime = 0 -- 581
		self.rehearsalAutoAdvance = true -- 582
	end -- 582
end -- 569
function CuffShotsPlugin.prototype.stopRehearsalShot(self) -- 586
	self:rehearseShot("") -- 587
end -- 586
function CuffShotsPlugin.prototype.getDebugState(self) -- 590
	return { -- 591
		activeShot = self.activeShot, -- 592
		rehearsalShot = self.rehearsalShot, -- 593
		rehearsalTime = self.rehearsalTime, -- 594
		rehearsalDuration = self.rehearsalDuration, -- 595
		p03Progress = self.p03Progress, -- 596
		p05ExitTimer = self.p05ExitTimer, -- 597
		g05SleeveExtend = self.g05SleeveExtend, -- 598
		g05ReunionElapsed = self.g05ReunionElapsed, -- 599
		g05LineTriggered = self.g05LineTriggered, -- 600
		g05AbortVisualCount = self.g05AbortVisualCount -- 601
	} -- 601
end -- 590
function CuffShotsPlugin.prototype.update(self, ctx) -- 605
	local p = ctx.p -- 606
	local view = ctx.view -- 607
	local dt = ctx.paused and 0 or ctx.worldDt -- 608
	self.animTime = self.animTime + dt -- 609
	if self.rehearsalShot ~= "" then -- 612
		self.activeShot = self.rehearsalShot -- 613
		if self.rehearsalAutoAdvance and dt > 0 then -- 614
			self.rehearsalTime = math.min(self.rehearsalDuration, self.rehearsalTime + dt) -- 615
		end -- 615
		if not ctx.paused then -- 617
			self:triggerRehearsalAudio(ctx) -- 618
		end -- 618
		self.prevPhase = p.phase -- 620
		return -- 621
	end -- 621
	self.activeShot = "" -- 624
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 627
		self.activeShot = "P03" -- 628
		self.p03Progress = clamp01(p.phaseTick / PROLOGUE_GIVE_TICKS) -- 629
		if not ctx.paused and self.p03Progress >= 0.18 then -- 630
			ctx.audio:playOnce( -- 631
				"cuff:p03:wipe:" .. tostring(ctx.events.roomSessionId), -- 632
				"sfx", -- 633
				GATE_AUDIO_ROOT .. "cloth_wipe_wood.wav", -- 634
				0.86, -- 635
				"cuff:p03:cloth_wipe_wood", -- 636
				p.ticks -- 637
			) -- 637
		end -- 637
		if not ctx.paused and self.p03Progress >= 0.62 then -- 640
			ctx.audio:playOnce( -- 641
				"cuff:p03:compass:" .. tostring(ctx.events.roomSessionId), -- 642
				"sfx", -- 643
				"assets/audio/interact/compass_handover.wav", -- 644
				0.82, -- 645
				"cuff:p03:compass_handover", -- 646
				p.ticks -- 647
			) -- 647
		end -- 647
		self.prevPhase = p.phase -- 650
		return -- 651
	else -- 651
		self.p03Progress = 0 -- 653
	end -- 653
	if p.room.key == "gate" and p.phase == "gate-farewell" then -- 657
		self.activeShot = "P05" -- 658
		self.p05Progress = clamp01(p.phaseTick / GATE_FAREWELL_TICKS) -- 659
		self.p05ExitTimer = p.phaseTick / 60 -- 660
		if not ctx.paused then -- 661
			if self.p05Progress >= 0.14 then -- 662
				ctx.audio:playOnce( -- 663
					"cuff:p05:line:" .. tostring(ctx.events.roomSessionId), -- 664
					"voice", -- 665
					GATE_AUDIO_ROOT .. "line_farewell.wav", -- 666
					0.88, -- 667
					"cuff:p05:line_farewell", -- 668
					p.ticks -- 669
				) -- 669
			end -- 669
			if self.p05Progress >= 0.7 then -- 672
				ctx.audio:playOnce( -- 673
					"cuff:p05:slam:" .. tostring(ctx.events.roomSessionId), -- 674
					"sfx", -- 675
					GATE_AUDIO_ROOT .. "gate_slam.wav", -- 676
					0.92, -- 677
					"cuff:p05:gate_slam", -- 678
					p.ticks -- 679
				) -- 679
			end -- 679
		end -- 679
		self.prevPhase = p.phase -- 683
		return -- 684
	else -- 684
		self.p05Progress = 0 -- 686
		self.p05ExitTimer = -1 -- 687
	end -- 687
	local inGateReunion = p.room.key == "gate" and (p.phase == "gate-wait" or p.phase == "gate-hand" or p.phase == "gate-count" and view.storyRoute == "soldier" and (view.gateReunion.active or view.gateReunion.completed)) -- 691
	if inGateReunion then -- 698
		self.activeShot = "G05" -- 699
		local gr = view.gateReunion -- 700
		local completed = p.phase == "gate-hand" or gr.completed -- 701
		if gr.releasedAbortCount > self.lastReleasedAbortCount then -- 703
			self.g05AbortVisualCount = self.g05AbortVisualCount + (gr.releasedAbortCount - self.lastReleasedAbortCount) -- 704
			self.lastReleasedAbortCount = gr.releasedAbortCount -- 705
			if not ctx.paused and view.isRehearsal then -- 706
				ctx.audio:playOnce( -- 707
					(("cuff:g05:release:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(gr.releasedAbortCount), -- 708
					"sfx", -- 709
					GATE_AUDIO_ROOT .. "reunion_release.wav", -- 710
					0.72, -- 711
					"cuff:g05:reunion_release", -- 712
					p.ticks -- 713
				) -- 713
			end -- 713
		end -- 713
		if completed then -- 718
			self.g05SleeveExtend = 1 -- 719
			if dt > 0 then -- 720
				self.g05ReunionElapsed = self.g05ReunionElapsed + dt -- 721
			end -- 721
			if not ctx.paused and not self.g05LineTriggered then -- 723
				if view.isRehearsal then -- 724
					ctx.audio:playOnce( -- 725
						"cuff:g05:clasp:" .. tostring(ctx.events.roomSessionId), -- 726
						"sfx", -- 727
						GATE_AUDIO_ROOT .. "reunion_hold.wav", -- 728
						0.88, -- 729
						"cuff:g05:hand_held", -- 730
						p.ticks -- 731
					) -- 731
				end -- 731
				if self.g05ReunionElapsed >= 0.8 or p.phase == "gate-hand" and p.phaseTick >= 42 then -- 734
					self.g05LineTriggered = true -- 735
					ctx.audio:playOnce( -- 736
						"cuff:g05:line:" .. tostring(ctx.events.roomSessionId), -- 737
						"voice", -- 738
						GATE_AUDIO_ROOT .. "line_reunion.wav", -- 739
						0.94, -- 740
						"cuff:g05:line_reunion", -- 741
						p.ticks -- 742
					) -- 742
				end -- 742
			end -- 742
		else -- 742
			self.g05ReunionElapsed = 0 -- 747
			self.g05LineTriggered = false -- 748
			if gr.holding or gr.holdProgress > 0.001 then -- 749
				if gr.holdProgress >= self.g05SleeveExtend then -- 751
					self.g05SleeveExtend = gr.holdProgress -- 752
				elseif dt > 0 then -- 753
					self.g05SleeveExtend = math.max(gr.holdProgress, self.g05SleeveExtend - dt * 4) -- 754
				end -- 754
			elseif dt > 0 and self.g05SleeveExtend > 0 then -- 756
				self.g05SleeveExtend = math.max(0, self.g05SleeveExtend - dt * 2.8) -- 758
			end -- 758
		end -- 758
	else -- 758
		self.g05SleeveExtend = 0 -- 762
		self.g05ReunionElapsed = 0 -- 763
		self.g05LineTriggered = false -- 764
		self.lastReleasedAbortCount = view.gateReunion.releasedAbortCount -- 765
	end -- 765
	self.prevPhase = p.phase -- 768
end -- 605
function CuffShotsPlugin.prototype.triggerRehearsalAudio(self, ctx) -- 771
	local sid = ctx.events.roomSessionId -- 772
	local t = self.rehearsalTime -- 773
	if self.rehearsalShot == "P03" and t >= 0.85 then -- 774
		ctx.audio:playOnce( -- 775
			"reh:p03:wipe:" .. tostring(sid), -- 775
			"sfx", -- 775
			GATE_AUDIO_ROOT .. "cloth_wipe_wood.wav", -- 775
			0.88, -- 775
			"cuff:p03:cloth_wipe_wood", -- 775
			ctx.p.ticks -- 775
		) -- 775
	elseif self.rehearsalShot == "P05" then -- 776
		if t >= 0.9 then -- 777
			ctx.audio:playOnce( -- 778
				"reh:p05:line:" .. tostring(sid), -- 778
				"voice", -- 778
				GATE_AUDIO_ROOT .. "line_farewell.wav", -- 778
				0.9, -- 778
				"cuff:p05:line_farewell", -- 778
				ctx.p.ticks -- 778
			) -- 778
		end -- 778
		if t >= 2.75 then -- 780
			ctx.audio:playOnce( -- 781
				"reh:p05:slam:" .. tostring(sid), -- 781
				"sfx", -- 781
				GATE_AUDIO_ROOT .. "gate_slam.wav", -- 781
				0.94, -- 781
				"cuff:p05:gate_slam", -- 781
				ctx.p.ticks -- 781
			) -- 781
			ctx.audio:playLoop( -- 782
				"reh_p05_water", -- 782
				"water", -- 782
				GATE_AUDIO_ROOT .. "water_moat_loop.ogg", -- 782
				0.42, -- 782
				ctx.p.ticks -- 782
			) -- 782
		end -- 782
	elseif self.rehearsalShot == "G05" then -- 784
		if t >= 0.05 then -- 785
			ctx.audio:playOnce( -- 786
				"reh:g05:knock1:" .. tostring(sid), -- 786
				"sfx", -- 786
				GATE_AUDIO_ROOT .. "knock_wall.wav", -- 786
				0.88, -- 786
				"knock:gate:1", -- 786
				ctx.p.ticks -- 786
			) -- 786
		end -- 786
		if t >= 0.25 then -- 788
			ctx.audio:playOnce( -- 789
				"reh:g05:knock2:" .. tostring(sid), -- 789
				"sfx", -- 789
				GATE_AUDIO_ROOT .. "knock_wall.wav", -- 789
				0.92, -- 789
				"knock:gate:2", -- 789
				ctx.p.ticks -- 789
			) -- 789
		end -- 789
		if t >= 1.55 then -- 791
			ctx.audio:playOnce( -- 792
				"reh:g05:clasp:" .. tostring(sid), -- 792
				"sfx", -- 792
				GATE_AUDIO_ROOT .. "reunion_hold.wav", -- 792
				0.88, -- 792
				"cuff:g05:hand_held", -- 792
				ctx.p.ticks -- 792
			) -- 792
		end -- 792
		if t >= 2.35 then -- 794
			ctx.audio:playOnce( -- 795
				"reh:g05:line:" .. tostring(sid), -- 795
				"voice", -- 795
				GATE_AUDIO_ROOT .. "line_reunion.wav", -- 795
				0.94, -- 795
				"cuff:g05:line_reunion", -- 795
				ctx.p.ticks -- 795
			) -- 795
		end -- 795
	end -- 795
end -- 771
function CuffShotsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 800
	if self.activeShot == "" then -- 807
		return false -- 808
	end -- 808
	local w = ctx.uiW -- 810
	local h = ctx.uiH -- 811
	if self.activeShot == "P03" then -- 813
		local prog = self.rehearsalShot == "P03" and clamp01(self.rehearsalTime / self.rehearsalDuration) or self.p03Progress -- 814
		self:renderP03Shot( -- 817
			uiDraw, -- 817
			uiInkDraw, -- 817
			uiArt, -- 817
			uiGlow, -- 817
			ctx, -- 817
			w, -- 817
			h, -- 817
			prog -- 817
		) -- 817
		return true -- 818
	end -- 818
	if self.activeShot == "P05" then -- 821
		local prog = self.rehearsalShot == "P05" and clamp01(self.rehearsalTime / self.rehearsalDuration) or self.p05Progress -- 822
		self:renderP05FullShot( -- 825
			uiDraw, -- 825
			uiInkDraw, -- 825
			uiArt, -- 825
			uiGlow, -- 825
			ctx, -- 825
			w, -- 825
			h, -- 825
			prog -- 825
		) -- 825
		return true -- 826
	end -- 826
	if self.activeShot == "G05" then -- 829
		if self.rehearsalShot == "G05" then -- 830
			self:renderG05RehearsalShot( -- 831
				uiDraw, -- 831
				uiInkDraw, -- 831
				uiArt, -- 831
				uiGlow, -- 831
				ctx, -- 831
				w, -- 831
				h, -- 831
				self.rehearsalTime -- 831
			) -- 831
			return true -- 832
		end -- 832
		self:renderG05LiveShot( -- 834
			uiDraw, -- 834
			uiInkDraw, -- 834
			uiArt, -- 834
			uiGlow, -- 834
			ctx, -- 834
			w, -- 834
			h -- 834
		) -- 834
		return true -- 835
	end -- 835
	return false -- 838
end -- 800
function CuffShotsPlugin.prototype.renderP03Shot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, prog) -- 847
	local fade = smoothstep(0, 0.08, prog) * (1 - smoothstep(0.92, 1, prog)) -- 857
	local barH = math.floor(h * 0.075 + 0.5) -- 859
	local bx = 0 -- 860
	local by = barH -- 861
	local boxW = w -- 862
	local boxH = math.max(120, h - barH * 2) -- 863
	uiDraw:drawRect( -- 865
		Rect(0, 0, w, h), -- 865
		Color( -- 865
			7, -- 865
			9, -- 865
			14, -- 865
			math.floor(232 * fade + 0.5) -- 865
		) -- 865
	) -- 865
	fillVGradRect( -- 866
		uiDraw, -- 866
		bx, -- 866
		by, -- 866
		boxW, -- 866
		boxH, -- 866
		Color( -- 866
			12, -- 866
			11, -- 866
			15, -- 866
			math.floor(248 * fade + 0.5) -- 866
		), -- 866
		Color( -- 866
			22, -- 866
			22, -- 866
			28, -- 866
			math.floor(248 * fade + 0.5) -- 866
		) -- 866
	) -- 866
	local rimY = by + boxH * 0.36 -- 868
	uiArt:tryPlacePath( -- 869
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 869
		"p03_cabinet_rim_tex", -- 869
		w * 0.5, -- 869
		(by + rimY) * 0.5, -- 869
		w, -- 869
		math.max(12, rimY - by), -- 869
		{ -- 869
			color = Color(126, 104, 86, 255), -- 870
			opacity = 0.92 * fade, -- 871
			smooth = true, -- 872
			layer = 1 -- 873
		} -- 873
	) -- 873
	uiDraw:drawSegment( -- 875
		Vec2(bx, rimY), -- 875
		Vec2(bx + boxW, rimY), -- 875
		2.2, -- 875
		Color( -- 875
			142, -- 875
			114, -- 875
			88, -- 875
			math.floor(215 * fade + 0.5) -- 875
		) -- 875
	) -- 875
	local crackX = bx + boxW * 0.72 -- 877
	uiDraw:drawRect( -- 878
		Rect(crackX, rimY, boxW - (crackX - bx), by + boxH - rimY), -- 878
		Color( -- 878
			6, -- 878
			7, -- 878
			11, -- 878
			math.floor(248 * fade + 0.5) -- 878
		) -- 878
	) -- 878
	uiArt:tryPlacePath( -- 879
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 879
		"p03_cabinet_door_tex", -- 879
		crackX + 40 + (boxW - (crackX + 40)) * 0.5, -- 879
		rimY + (by + boxH - rimY) * 0.5, -- 879
		math.max(12, boxW - (crackX + 40)), -- 879
		math.max(12, by + boxH - rimY), -- 879
		{ -- 879
			color = Color(96, 78, 62, 255), -- 880
			opacity = 0.98 * fade, -- 881
			smooth = true, -- 882
			layer = 5 -- 883
		} -- 883
	) -- 883
	fillRadialGlow( -- 885
		uiGlow, -- 885
		crackX - 18, -- 885
		rimY + 42, -- 885
		190, -- 885
		120, -- 885
		Color( -- 885
			166, -- 885
			192, -- 885
			218, -- 885
			math.floor(48 * fade + 0.5) -- 885
		), -- 885
		Color(64, 92, 124, 0), -- 885
		16 -- 885
	) -- 885
	local wipeT = smoothstep(0.3, 0.66, prog) -- 888
	local shardOffsets = {{ -- 889
		x = -72, -- 890
		y = 8, -- 890
		dx = 46, -- 890
		dy = -38, -- 890
		r = 9 -- 890
	}, { -- 891
		x = -34, -- 891
		y = 12, -- 891
		dx = 64, -- 891
		dy = -46, -- 891
		r = 7 -- 891
	}, { -- 892
		x = 4, -- 892
		y = 6, -- 892
		dx = 82, -- 892
		dy = -52, -- 892
		r = 10 -- 892
	}, { -- 893
		x = 32, -- 893
		y = 10, -- 893
		dx = 74, -- 893
		dy = -34, -- 893
		r = 6 -- 893
	}} -- 893
	local shardAlpha = fade * (1 - smoothstep(0.58, 0.74, prog)) -- 895
	if shardAlpha > 0.02 then -- 896
		local si = 0 -- 897
		do -- 897
			si = 0 -- 898
			while si < #shardOffsets do -- 898
				local sh = shardOffsets[si + 1] -- 899
				local sx = bx + boxW * 0.52 + sh.x + sh.dx * wipeT * wipeT -- 900
				local sy = rimY + sh.y + sh.dy * wipeT * wipeT -- 901
				uiInkDraw:drawPolygon( -- 902
					{ -- 902
						Vec2(sx - sh.r, sy - sh.r * 0.4), -- 903
						Vec2(sx + sh.r * 0.9, sy - sh.r * 0.6), -- 904
						Vec2(sx + sh.r * 0.2, sy + sh.r * 0.8) -- 905
					}, -- 905
					Color( -- 906
						212, -- 906
						218, -- 906
						224, -- 906
						math.floor(235 * shardAlpha + 0.5) -- 906
					), -- 906
					0.9, -- 906
					Color( -- 906
						92, -- 906
						108, -- 906
						126, -- 906
						math.floor(200 * shardAlpha + 0.5) -- 906
					) -- 906
				) -- 906
				si = si + 1 -- 898
			end -- 898
		end -- 898
	end -- 898
	local fingerEnter = smoothstep(0.04, 0.24, prog) -- 911
	local handOut = smoothstep(0.7, 0.9, prog) -- 912
	if handOut > 0.05 then -- 913
		drawChildHand( -- 914
			uiDraw, -- 915
			crackX + 34 - handOut * 78, -- 916
			rimY + 58, -- 917
			math.pi, -- 918
			1.18, -- 919
			"open_fingers", -- 920
			fade * handOut, -- 921
			false, -- 922
			uiArt, -- 923
			"p03_child_hand", -- 924
			4 -- 925
		) -- 925
	elseif fingerEnter > 0.02 then -- 927
		drawChildHand( -- 928
			uiDraw, -- 929
			crackX + 18 - fingerEnter * 26, -- 930
			rimY + 52, -- 931
			math.pi, -- 932
			1.16, -- 933
			"two_fingers", -- 934
			fade * fingerEnter, -- 935
			false, -- 936
			uiArt, -- 937
			"p03_child_peek", -- 938
			4 -- 939
		) -- 939
	end -- 939
	local sleeveEnter = smoothstep(0.22, 0.36, prog) -- 944
	if sleeveEnter > 0.01 then -- 945
		local reachT = smoothstep(0.66, 0.88, prog) -- 946
		local wx = w * 0.06 + sleeveEnter * (w * 0.14) + math.sin(wipeT * math.pi) * 92 + reachT * 84 -- 947
		local wy = rimY + 52 - math.sin(wipeT * math.pi) * 28 + reachT * 12 -- 948
		local ang = -0.14 * math.sin(wipeT * math.pi) + 0.04 * reachT -- 949
		local pose = reachT > 0.2 and "reach" or "wipe" -- 950
		____exports.drawPatchedCuff( -- 951
			uiDraw, -- 951
			uiGlow, -- 951
			{ -- 951
				wristX = wx, -- 952
				wristY = wy, -- 953
				angleRad = ang, -- 954
				scale = 1.48, -- 955
				pose = pose, -- 956
				opacity = fade * sleeveEnter, -- 957
				stitchHighlight = 0.35 + 0.35 * math.sin(wipeT * math.pi), -- 958
				warmth = 0.18, -- 959
				uiArt = uiArt, -- 960
				instanceKey = "p03_zhou_cuff", -- 961
				layer = 4 -- 962
			} -- 962
		) -- 962
	end -- 962
	local noteIn = smoothstep(0.3, 0.48, prog) -- 966
	local noteAlpha = fade * noteIn -- 967
	if noteAlpha > 0.02 then -- 968
		local cardW = 334 -- 969
		local cardH = 128 -- 970
		local cardCx = w * 0.69 -- 971
		local cardCy = by + boxH * 0.74 - (1 - noteIn) * 14 -- 972
		local lx = cardCx - cardW * 0.5 -- 973
		local cy0 = cardCy - cardH * 0.5 -- 974
		fillRadialGlow( -- 976
			uiGlow, -- 976
			cardCx, -- 976
			cardCy, -- 976
			200, -- 976
			96, -- 976
			Color( -- 976
				238, -- 976
				212, -- 976
				166, -- 976
				math.floor(44 * noteAlpha + 0.5) -- 976
			), -- 976
			Color(238, 212, 166, 0), -- 976
			14 -- 976
		) -- 976
		if not uiArt:tryPlace( -- 977
			"ink_song_paper", -- 977
			"p03_note_paper", -- 977
			cardCx, -- 977
			cardCy, -- 977
			cardW, -- 977
			cardH, -- 977
			{opacity = 0.96 * noteAlpha, layer = 6} -- 977
		) then -- 977
			uiDraw:drawRect( -- 978
				Rect(lx, cy0, cardW, cardH), -- 978
				toColor( -- 978
					PALETTE.xuanPaper, -- 978
					math.floor(244 * noteAlpha + 0.5) -- 978
				), -- 978
				1, -- 978
				toColor( -- 978
					PALETTE.rouge, -- 978
					math.floor(150 * noteAlpha + 0.5) -- 978
				) -- 978
			) -- 978
		end -- 978
		uiInkDraw:drawRect( -- 980
			Rect(lx + 8, cy0 + 8, cardW - 16, cardH - 16), -- 980
			Color(0, 0, 0, 0), -- 980
			0.9, -- 980
			toColor( -- 980
				PALETTE.rouge, -- 980
				math.floor(128 * noteAlpha + 0.5) -- 980
			) -- 980
		) -- 980
		uiInkDraw:drawRect( -- 981
			Rect(lx + 11, cy0 + 11, cardW - 22, cardH - 22), -- 981
			Color(0, 0, 0, 0), -- 981
			0.5, -- 981
			toColor( -- 981
				PALETTE.rouge, -- 981
				math.floor(64 * noteAlpha + 0.5) -- 981
			) -- 981
		) -- 981
		uiArt:tryPlacePath( -- 984
			"assets/art/sprites_fe.clip|tower_pouch_note", -- 984
			"p03_pouch_icon", -- 984
			lx + 46, -- 984
			cardCy + 12, -- 984
			54, -- 984
			42, -- 984
			{ -- 984
				anchorX = 0.5, -- 985
				anchorY = 0.5, -- 985
				preserveAspect = true, -- 985
				smooth = false, -- 985
				opacity = 0.98 * noteAlpha, -- 985
				layer = 7 -- 985
			} -- 985
		) -- 985
		uiArt:tryPlacePath( -- 987
			"assets/art/sprites.clip|compass", -- 987
			"p03_compass_icon", -- 987
			lx + 46, -- 987
			cardCy - 26, -- 987
			30, -- 987
			24, -- 987
			{ -- 987
				anchorX = 0.5, -- 988
				anchorY = 0.5, -- 988
				preserveAspect = true, -- 988
				smooth = false, -- 988
				opacity = 0.98 * noteAlpha, -- 988
				layer = 7 -- 988
			} -- 988
		) -- 988
		local tx = lx + 86 -- 992
		ctx.texts:put( -- 993
			"xs", -- 993
			"青布针套 · 内藏指南针与手书", -- 993
			tx, -- 993
			cardCy + 34, -- 993
			toColor(PALETTE.rouge), -- 993
			0, -- 993
			0.5, -- 993
			"Left", -- 993
			1, -- 993
			0.92 * noteAlpha, -- 993
			0 -- 993
		) -- 993
		uiInkDraw:drawSegment( -- 994
			Vec2(tx, cardCy + 20), -- 994
			Vec2(lx + cardW - 18, cardCy + 20), -- 994
			0.75, -- 994
			toColor( -- 994
				PALETTE.rouge, -- 994
				math.floor(92 * noteAlpha + 0.5) -- 994
			) -- 994
		) -- 994
		ctx.texts:put( -- 995
			"sm", -- 995
			NEEDLE_NOTE_LINES[1], -- 995
			tx, -- 995
			cardCy - 2, -- 995
			toColor(PALETTE.xuanInk), -- 995
			0, -- 995
			0.5, -- 995
			"Left", -- 995
			0.8, -- 995
			0.98 * noteAlpha, -- 995
			0 -- 995
		) -- 995
		ctx.texts:put( -- 996
			"xs", -- 996
			"—— " .. NEEDLE_NOTE_LINES[2], -- 996
			lx + cardW - 20, -- 996
			cardCy - 32, -- 996
			toColor(PALETTE.xuanInkSub), -- 996
			1, -- 996
			0.5, -- 996
			"Right", -- 996
			1.4, -- 996
			0.9 * noteAlpha, -- 996
			0 -- 996
		) -- 996
	end -- 996
	uiInkDraw:drawRect( -- 1000
		Rect(0, by, 14, boxH), -- 1000
		Color( -- 1000
			7, -- 1000
			9, -- 1000
			14, -- 1000
			math.floor(140 * fade + 0.5) -- 1000
		) -- 1000
	) -- 1000
	uiInkDraw:drawRect( -- 1003
		Rect(0, 0, w, barH), -- 1003
		Color( -- 1003
			6, -- 1003
			8, -- 1003
			12, -- 1003
			math.floor(245 * fade + 0.5) -- 1003
		) -- 1003
	) -- 1003
	uiInkDraw:drawRect( -- 1004
		Rect(0, h - barH, w, barH), -- 1004
		Color( -- 1004
			6, -- 1004
			8, -- 1004
			12, -- 1004
			math.floor(245 * fade + 0.5) -- 1004
		) -- 1004
	) -- 1004
	uiInkDraw:drawSegment( -- 1005
		Vec2(0, barH), -- 1005
		Vec2(w, barH), -- 1005
		0.9, -- 1005
		toColor( -- 1005
			PALETTE.silkDim, -- 1005
			math.floor(86 * fade + 0.5) -- 1005
		) -- 1005
	) -- 1005
	uiInkDraw:drawSegment( -- 1006
		Vec2(0, h - barH), -- 1006
		Vec2(w, h - barH), -- 1006
		0.9, -- 1006
		toColor( -- 1006
			PALETTE.silkDim, -- 1006
			math.floor(86 * fade + 0.5) -- 1006
		) -- 1006
	) -- 1006
	if self.rehearsalShot == "P03" then -- 1007
		local subText = prog < 0.68 and "青布袖口掠过柜沿，轻轻拂开了碎瓷。" or "是我，别怕。这针套里是指南针和写给北塔的字条，替我揣怀里。" -- 1008
		drawCinematicDialoguePanel( -- 1011
			uiDraw, -- 1011
			uiInkDraw, -- 1011
			uiGlow, -- 1011
			uiArt, -- 1011
			ctx.texts, -- 1011
			{ -- 1011
				speaker = prog < 0.68 and "narrator" or "zhoushu", -- 1012
				who = prog < 0.68 and "" or "周戍", -- 1013
				text = subText, -- 1014
				alpha = fade, -- 1015
				elapsed = prog * 3, -- 1016
				cx = w * 0.5, -- 1017
				cy = 52, -- 1018
				maxW = w - 64, -- 1019
				slotPrefix = "p03_reh", -- 1020
				pulsePhase = self.animTime -- 1021
			} -- 1021
		) -- 1021
	end -- 1021
end -- 847
function CuffShotsPlugin.prototype.renderP05FullShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, prog) -- 1032
	local fade = smoothstep(0, 0.06, prog) * (1 - smoothstep(0.95, 1, prog)) -- 1042
	local barH = math.floor(h * 0.075 + 0.5) -- 1043
	local bx = 0 -- 1044
	local by = barH -- 1045
	local boxW = w -- 1046
	local boxH = math.max(120, h - barH * 2) -- 1047
	uiDraw:drawRect( -- 1049
		Rect(0, 0, w, h), -- 1049
		Color( -- 1049
			7, -- 1049
			9, -- 1049
			14, -- 1049
			math.floor(238 * fade + 0.5) -- 1049
		) -- 1049
	) -- 1049
	fillVGradRect( -- 1051
		uiDraw, -- 1051
		bx, -- 1051
		by, -- 1051
		boxW, -- 1051
		boxH, -- 1051
		Color( -- 1051
			12, -- 1051
			19, -- 1051
			30, -- 1051
			math.floor(248 * fade + 0.5) -- 1051
		), -- 1051
		Color( -- 1051
			24, -- 1051
			38, -- 1051
			54, -- 1051
			math.floor(248 * fade + 0.5) -- 1051
		) -- 1051
	) -- 1051
	uiArt:tryPlacePath( -- 1052
		"assets/art/tex_diorama_ming.clip|ming_water", -- 1052
		"p05_moat_water", -- 1052
		w * 0.65, -- 1052
		by + boxH * 0.26, -- 1052
		w * 0.75, -- 1052
		boxH * 0.52, -- 1052
		{ -- 1052
			color = Color(124, 152, 178, 255), -- 1053
			opacity = 0.42 * fade, -- 1054
			smooth = true, -- 1055
			layer = 0 -- 1056
		} -- 1056
	) -- 1056
	fillRadialGlow( -- 1058
		uiGlow, -- 1058
		bx + boxW * 0.66, -- 1058
		by + boxH * 0.34, -- 1058
		280, -- 1058
		96, -- 1058
		Color( -- 1058
			152, -- 1058
			194, -- 1058
			224, -- 1058
			math.floor(78 * fade + 0.5) -- 1058
		), -- 1058
		Color(40, 70, 108, 0), -- 1058
		16 -- 1058
	) -- 1058
	local releaseT = smoothstep(0.68, 0.94, prog) -- 1060
	local pinchT = smoothstep(0.24, 0.42, prog) * (1 - releaseT) -- 1061
	local cuffX = w * 0.4 - releaseT * 310 -- 1064
	local cuffY = by + boxH * 0.5 -- 1065
	____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1066
		wristX = cuffX, -- 1067
		wristY = cuffY, -- 1068
		angleRad = -0.05, -- 1069
		scale = 1.28, -- 1070
		pose = pinchT > 0.25 and "pinch" or "open", -- 1071
		opacity = fade * (1 - releaseT * 0.88), -- 1072
		stitchHighlight = 0.45 + 0.3 * pinchT, -- 1073
		warmth = 0.12, -- 1074
		uiArt = uiArt, -- 1075
		instanceKey = "p05_zhou_cuff", -- 1076
		layer = 4 -- 1077
	}) -- 1077
	local childHandX = w * 0.56 + releaseT * 46 -- 1081
	local childHandY = by + boxH * 0.46 - releaseT * 14 -- 1082
	drawChildHand( -- 1083
		uiDraw, -- 1084
		childHandX, -- 1085
		childHandY, -- 1086
		math.pi + 0.1, -- 1087
		1.28, -- 1088
		releaseT > 0.35 and "open_fingers" or "clutch", -- 1089
		fade, -- 1090
		true, -- 1091
		uiArt, -- 1092
		"p05_child_hand", -- 1093
		5 -- 1094
	) -- 1094
	if releaseT > 0.01 then -- 1098
		local dropH = boxH * releaseT * 0.92 -- 1099
		local gateW = w * 0.48 -- 1100
		uiArt:tryPlacePath( -- 1101
			"assets/art/tex_diorama_ming.clip|ming_timber", -- 1101
			"p05_gate_drop", -- 1101
			gateW * 0.5, -- 1101
			by + boxH - dropH * 0.5, -- 1101
			gateW, -- 1101
			math.max(8, dropH), -- 1101
			{ -- 1101
				color = Color(86, 74, 62, 255), -- 1102
				opacity = 0.96 * fade, -- 1103
				smooth = true, -- 1104
				layer = 6 -- 1105
			} -- 1105
		) -- 1105
		uiInkDraw:drawSegment( -- 1107
			Vec2(0, by + boxH - dropH), -- 1107
			Vec2(gateW, by + boxH - dropH), -- 1107
			2.8, -- 1107
			Color( -- 1107
				138, -- 1107
				122, -- 1107
				102, -- 1107
				math.floor(220 * fade + 0.5) -- 1107
			) -- 1107
		) -- 1107
	end -- 1107
	uiInkDraw:drawRect( -- 1111
		Rect(0, 0, w, barH), -- 1111
		Color( -- 1111
			6, -- 1111
			8, -- 1111
			12, -- 1111
			math.floor(245 * fade + 0.5) -- 1111
		) -- 1111
	) -- 1111
	uiInkDraw:drawRect( -- 1112
		Rect(0, h - barH, w, barH), -- 1112
		Color( -- 1112
			6, -- 1112
			8, -- 1112
			12, -- 1112
			math.floor(245 * fade + 0.5) -- 1112
		) -- 1112
	) -- 1112
	uiInkDraw:drawSegment( -- 1113
		Vec2(0, barH), -- 1113
		Vec2(w, barH), -- 1113
		0.9, -- 1113
		toColor( -- 1113
			PALETTE.silkDim, -- 1113
			math.floor(86 * fade + 0.5) -- 1113
		) -- 1113
	) -- 1113
	uiInkDraw:drawSegment( -- 1114
		Vec2(0, h - barH), -- 1114
		Vec2(w, h - barH), -- 1114
		0.9, -- 1114
		toColor( -- 1114
			PALETTE.silkDim, -- 1114
			math.floor(86 * fade + 0.5) -- 1114
		) -- 1114
	) -- 1114
	local lineAlpha = fade * smoothstep(0.12, 0.24, prog) * (1 - smoothstep(0.88, 0.99, prog)) -- 1117
	if lineAlpha > 0.02 then -- 1118
		local knockAlpha = smoothstep(0.36, 0.5, prog) -- 1119
		drawCinematicDialoguePanel( -- 1120
			uiDraw, -- 1120
			uiInkDraw, -- 1120
			uiGlow, -- 1120
			uiArt, -- 1120
			ctx.texts, -- 1120
			{ -- 1120
				speaker = "zhoushu", -- 1121
				who = "周戍", -- 1122
				text = LINE_P05, -- 1123
				subText = LINE_P05_KNOCK, -- 1124
				subAlpha = knockAlpha, -- 1125
				alpha = lineAlpha, -- 1126
				elapsed = math.max(0, (prog - 0.12) * 3.6), -- 1127
				cx = w * 0.5, -- 1128
				cy = 56, -- 1129
				maxW = w - 64, -- 1130
				slotPrefix = "p05_dlg", -- 1131
				pulsePhase = self.animTime -- 1132
			} -- 1132
		) -- 1132
	end -- 1132
end -- 1032
function CuffShotsPlugin.prototype.renderP05ExitBridge(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, t) -- 1138
	local enter = smoothstep(0, 0.12, t) -- 1148
	local out = smoothstep(0.66, 1, t) -- 1149
	local alpha = enter * (1 - out) -- 1150
	if alpha <= 0.02 then -- 1151
		return -- 1152
	end -- 1152
	local pinchT = smoothstep(0.14, 0.34, t) * (1 - out) -- 1154
	____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1155
		wristX = w * 0.27 - out * 260, -- 1156
		wristY = h * 0.4, -- 1157
		angleRad = -0.05, -- 1158
		scale = 1.04, -- 1159
		pose = pinchT > 0.25 and "pinch" or "open", -- 1160
		opacity = alpha * 0.95, -- 1161
		stitchHighlight = 0.45 + 0.28 * pinchT, -- 1162
		uiArt = uiArt, -- 1163
		instanceKey = "p05_live_zhou_cuff", -- 1164
		layer = 4 -- 1165
	}) -- 1165
	drawChildHand( -- 1167
		uiDraw, -- 1168
		w * 0.39 + out * 30, -- 1169
		h * 0.37 - out * 10, -- 1170
		math.pi + 0.1, -- 1171
		1.02, -- 1172
		out > 0.32 and "open_fingers" or "clutch", -- 1173
		alpha * 0.94, -- 1174
		true, -- 1175
		uiArt, -- 1176
		"p05_live_child_hand", -- 1177
		5 -- 1178
	) -- 1178
	local lineAlpha = smoothstep(0.08, 0.22, t) * (1 - smoothstep(0.82, 0.98, t)) -- 1180
	if lineAlpha > 0.02 then -- 1181
		local knockAlpha = smoothstep(0.32, 0.48, t) -- 1182
		drawCinematicDialoguePanel( -- 1183
			uiDraw, -- 1183
			uiInkDraw, -- 1183
			uiGlow, -- 1183
			uiArt, -- 1183
			ctx.texts, -- 1183
			{ -- 1183
				speaker = "zhoushu", -- 1184
				who = "周戍", -- 1185
				text = LINE_P05, -- 1186
				subText = LINE_P05_KNOCK, -- 1187
				subAlpha = knockAlpha, -- 1188
				alpha = lineAlpha, -- 1189
				elapsed = math.max(0, t * 3.6), -- 1190
				cx = w * 0.5, -- 1191
				cy = 96, -- 1192
				maxW = w - 64, -- 1193
				slotPrefix = "p05_live_dlg", -- 1194
				pulsePhase = self.animTime -- 1195
			} -- 1195
		) -- 1195
	end -- 1195
end -- 1138
function CuffShotsPlugin.prototype.renderG05LiveShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 1205
	local view = ctx.view -- 1214
	local gr = view.gateReunion -- 1215
	local completed = ctx.p.phase == "gate-hand" or gr.completed -- 1216
	local ext = clamp01(self.g05SleeveExtend) -- 1217
	if not completed then -- 1219
		if ext > 0.008 then -- 1220
			local veilA = math.floor(138 * clamp01(ext * 1.15) + 0.5) -- 1221
			fillVGradRect( -- 1222
				uiDraw, -- 1222
				0, -- 1222
				h * 0.26, -- 1222
				w, -- 1222
				h * 0.18, -- 1222
				Color(8, 11, 18, 0), -- 1222
				Color(8, 11, 18, veilA) -- 1222
			) -- 1222
			fillVGradRect( -- 1223
				uiDraw, -- 1223
				0, -- 1223
				h * 0.44, -- 1223
				w, -- 1223
				h * 0.18, -- 1223
				Color(8, 11, 18, veilA), -- 1223
				Color(8, 11, 18, 0) -- 1223
			) -- 1223
			local cuffX = -56 + ext * (w * 0.42 + 56) -- 1225
			local cuffY = h * 0.44 + math.sin(self.animTime * 2.2) * 2 -- 1226
			____exports.drawPatchedCuff( -- 1227
				uiDraw, -- 1227
				uiGlow, -- 1227
				{ -- 1227
					wristX = cuffX, -- 1228
					wristY = cuffY, -- 1229
					angleRad = -0.05, -- 1230
					scale = 1.22, -- 1231
					pose = ext > 0.82 and "clasp" or "reach", -- 1232
					opacity = clamp01(0.32 + ext * 0.68), -- 1233
					stitchHighlight = 0.35 + 0.6 * ext, -- 1234
					uiArt = uiArt, -- 1235
					instanceKey = "g05_live_zhou_cuff", -- 1236
					layer = 4 -- 1237
				} -- 1237
			) -- 1237
			local childX = w * 0.66 - ext * (w * 0.13) -- 1240
			local childY = h * 0.41 + ext * 14 -- 1241
			drawChildHand( -- 1242
				uiDraw, -- 1243
				childX, -- 1244
				childY, -- 1245
				math.pi + 0.08, -- 1246
				1.2, -- 1247
				ext > 0.88 and "clasp" or "reach_up", -- 1248
				clamp01(0.25 + ext * 0.75), -- 1249
				true, -- 1250
				uiArt, -- 1251
				"g05_live_child_hand", -- 1252
				5 -- 1253
			) -- 1253
			local barW = 240 -- 1257
			local bx0 = w * 0.5 - barW * 0.5 -- 1258
			local by0 = 18 -- 1259
			uiInkDraw:drawSegment( -- 1260
				Vec2(bx0, by0), -- 1260
				Vec2(bx0 + barW, by0), -- 1260
				1.2, -- 1260
				toColor(PALETTE.silkDim, 110) -- 1260
			) -- 1260
			uiInkDraw:drawSegment( -- 1261
				Vec2(bx0, by0), -- 1261
				Vec2(bx0 + barW * ext, by0), -- 1261
				2.4, -- 1261
				toColor(PALETTE.amberCore, 230) -- 1261
			) -- 1261
		else -- 1261
			local peekPulse = 0.5 + 0.5 * math.sin(self.animTime * 2.4) -- 1263
			____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1264
				wristX = -120 + peekPulse * 18, -- 1265
				wristY = h * 0.44, -- 1266
				angleRad = -0.04, -- 1267
				scale = 1.16, -- 1268
				pose = "open", -- 1269
				opacity = 0.42 + 0.24 * peekPulse, -- 1270
				stitchHighlight = 0.35 * peekPulse, -- 1271
				uiArt = uiArt, -- 1272
				instanceKey = "g05_live_zhou_cuff", -- 1273
				layer = 4 -- 1274
			}) -- 1274
		end -- 1274
		if view.assistHintsEnabled then -- 1278
			drawSilkVeil( -- 1279
				uiDraw, -- 1279
				uiArt, -- 1279
				"g05_assist_veil", -- 1279
				w * 0.5, -- 1279
				h - 26, -- 1279
				280, -- 1279
				28, -- 1279
				PALETTE.inkWash, -- 1279
				0.72, -- 1279
				7 -- 1279
			) -- 1279
			ctx.texts:put( -- 1280
				"xs", -- 1281
				getActiveTarget():adaptHintSentence("按住 E 牵住伸来的袖口", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1282
				w * 0.5, -- 1283
				h - 26, -- 1284
				toColor(PALETTE.amberCore), -- 1285
				0.5, -- 1286
				0.5, -- 1287
				"Center", -- 1288
				1.2, -- 1289
				0.9, -- 1290
				0.08 -- 1291
			) -- 1291
		end -- 1291
		return -- 1294
	end -- 1294
	local t = self.g05ReunionElapsed -- 1298
	local claspPull = smoothstep(0, 0.35, t) -- 1299
	local tilt = smoothstep(G05_PIXEL_RETURN_START, G05_PIXEL_RETURN_END, t) -- 1300
	local armDropY = tilt * (h * 0.3) -- 1301
	local portraitAlpha = smoothstep(0.28, 0.85, t) -- 1304
	if portraitAlpha > 0.02 then -- 1305
		drawZhouShuReunionPortrait( -- 1306
			uiDraw, -- 1306
			uiInkDraw, -- 1306
			uiArt, -- 1306
			uiGlow, -- 1306
			w, -- 1306
			h, -- 1306
			(1 - portraitAlpha) * 28, -- 1306
			portraitAlpha -- 1306
		) -- 1306
	end -- 1306
	local claspFade = 1 - smoothstep(0.55, 1.08, t) -- 1310
	if claspFade > 0.02 then -- 1311
		____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1312
			wristX = w * 0.44, -- 1313
			wristY = h * 0.42 - armDropY, -- 1314
			angleRad = -0.05 + tilt * 0.22, -- 1315
			scale = 1.22, -- 1316
			pose = "clasp", -- 1317
			opacity = claspFade, -- 1318
			stitchHighlight = 0.72 * (1 - tilt * 0.5), -- 1319
			cuffPullBack = claspPull * 0.85, -- 1320
			warmth = tilt * 0.32, -- 1321
			uiArt = uiArt, -- 1322
			instanceKey = "g05_live_zhou_cuff", -- 1323
			layer = 4 -- 1324
		}) -- 1324
		drawChildHand( -- 1326
			uiDraw, -- 1327
			w * 0.56, -- 1328
			h * 0.4 - armDropY, -- 1329
			math.pi + 0.05 - tilt * 0.14, -- 1330
			1.2, -- 1331
			"clasp", -- 1332
			claspFade, -- 1333
			true, -- 1334
			uiArt, -- 1335
			"g05_live_child_hand", -- 1336
			5 -- 1337
		) -- 1337
	end -- 1337
	local barH = math.floor(h * 0.068 + 0.5) -- 1341
	if portraitAlpha > 0.05 then -- 1342
		uiInkDraw:drawRect( -- 1343
			Rect(0, 0, w, barH), -- 1343
			Color( -- 1343
				6, -- 1343
				8, -- 1343
				12, -- 1343
				math.floor(244 * portraitAlpha + 0.5) -- 1343
			) -- 1343
		) -- 1343
		uiInkDraw:drawRect( -- 1344
			Rect(0, h - barH, w, barH), -- 1344
			Color( -- 1344
				6, -- 1344
				8, -- 1344
				12, -- 1344
				math.floor(244 * portraitAlpha + 0.5) -- 1344
			) -- 1344
		) -- 1344
	end -- 1344
	local lineAlpha = smoothstep(0.75, 0.98, t) -- 1348
	if lineAlpha > 0.02 then -- 1349
		drawCinematicDialoguePanel( -- 1350
			uiDraw, -- 1350
			uiInkDraw, -- 1350
			uiGlow, -- 1350
			uiArt, -- 1350
			ctx.texts, -- 1350
			{ -- 1350
				speaker = "zhoushu", -- 1351
				who = "周戍", -- 1352
				text = LINE_G05, -- 1353
				alpha = lineAlpha, -- 1354
				elapsed = math.max(0, t - 0.75), -- 1355
				cx = w * 0.5, -- 1356
				cy = 54, -- 1357
				maxW = w - 64, -- 1358
				slotPrefix = "g05_dlg", -- 1359
				pulsePhase = self.animTime -- 1360
			} -- 1360
		) -- 1360
	end -- 1360
end -- 1205
function CuffShotsPlugin.prototype.renderG05RehearsalShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, t) -- 1366
	local holdExt = smoothstep(0.55, 1.45, t) -- 1376
	local tilt = smoothstep(1.55, 2.55, t) -- 1377
	local claspPull = smoothstep(1.4, 1.75, t) -- 1378
	local armDropY = tilt * (h * 0.28) -- 1379
	local barH = math.floor(h * 0.072 + 0.5) -- 1380
	uiDraw:drawRect( -- 1382
		Rect(0, 0, w, h), -- 1382
		Color(7, 9, 14, 248) -- 1382
	) -- 1382
	local bgTop = lerpRGBA( -- 1383
		rgba(16, 24, 36, 250), -- 1383
		rgba(20, 26, 36, 250), -- 1383
		tilt -- 1383
	) -- 1383
	local bgBot = lerpRGBA( -- 1384
		rgba(10, 15, 24, 250), -- 1384
		rgba(14, 18, 26, 250), -- 1384
		tilt -- 1384
	) -- 1384
	fillVGradRect( -- 1385
		uiDraw, -- 1385
		0, -- 1385
		barH, -- 1385
		w, -- 1385
		h - barH * 2, -- 1385
		toColor(bgBot), -- 1385
		toColor(bgTop) -- 1385
	) -- 1385
	if tilt > 0.04 then -- 1387
		drawZhouShuReunionPortrait( -- 1388
			uiDraw, -- 1388
			uiInkDraw, -- 1388
			uiArt, -- 1388
			uiGlow, -- 1388
			w, -- 1388
			h, -- 1388
			(1 - tilt) * 28, -- 1388
			tilt -- 1388
		) -- 1388
	end -- 1388
	local handFade = 1 - smoothstep(1.75, 2.38, t) -- 1391
	if handFade > 0.02 then -- 1392
		____exports.drawPatchedCuff( -- 1393
			uiDraw, -- 1393
			uiGlow, -- 1393
			{ -- 1393
				wristX = w * 0.06 + holdExt * (w * 0.38), -- 1394
				wristY = h * 0.48 - armDropY, -- 1395
				angleRad = -0.05 + tilt * 0.2, -- 1396
				scale = 1.24, -- 1397
				pose = t >= 1.4 and "clasp" or "reach", -- 1398
				opacity = clamp01(0.28 + holdExt * 0.72) * handFade, -- 1399
				stitchHighlight = 0.45 + 0.45 * holdExt * (1 - tilt * 0.4), -- 1400
				cuffPullBack = claspPull * 0.85, -- 1401
				warmth = tilt * 0.32, -- 1402
				uiArt = uiArt, -- 1403
				instanceKey = "g05_reh_zhou_cuff", -- 1404
				layer = 4 -- 1405
			} -- 1405
		) -- 1405
		drawChildHand( -- 1407
			uiDraw, -- 1408
			w * 0.68 - holdExt * (w * 0.12), -- 1409
			h * 0.44 - armDropY, -- 1410
			math.pi + 0.06, -- 1411
			1.22, -- 1412
			t >= 1.4 and "clasp" or "reach_up", -- 1413
			clamp01(0.35 + holdExt * 0.65) * handFade, -- 1414
			true, -- 1415
			uiArt, -- 1416
			"g05_reh_child_hand", -- 1417
			5 -- 1418
		) -- 1418
	end -- 1418
	uiInkDraw:drawRect( -- 1422
		Rect(0, 0, w, barH), -- 1422
		Color(6, 8, 12, 246) -- 1422
	) -- 1422
	uiInkDraw:drawRect( -- 1423
		Rect(0, h - barH, w, barH), -- 1423
		Color(6, 8, 12, 246) -- 1423
	) -- 1423
	uiInkDraw:drawSegment( -- 1424
		Vec2(0, barH), -- 1424
		Vec2(w, barH), -- 1424
		0.9, -- 1424
		toColor(PALETTE.silkDim, 86) -- 1424
	) -- 1424
	uiInkDraw:drawSegment( -- 1425
		Vec2(0, h - barH), -- 1425
		Vec2(w, h - barH), -- 1425
		0.9, -- 1425
		toColor(PALETTE.silkDim, 86) -- 1425
	) -- 1425
	local lineAlpha = smoothstep(2.35, 2.65, t) -- 1427
	if lineAlpha > 0.02 then -- 1428
		drawCinematicDialoguePanel( -- 1429
			uiDraw, -- 1429
			uiInkDraw, -- 1429
			uiGlow, -- 1429
			uiArt, -- 1429
			ctx.texts, -- 1429
			{ -- 1429
				speaker = "zhoushu", -- 1430
				who = "周戍", -- 1431
				text = LINE_G05, -- 1432
				alpha = lineAlpha, -- 1433
				elapsed = math.max(0, t - 2.35), -- 1434
				cx = w * 0.5, -- 1435
				cy = 54, -- 1436
				maxW = w - 64, -- 1437
				slotPrefix = "g05_reh_dlg", -- 1438
				pulsePhase = self.animTime -- 1439
			} -- 1439
		) -- 1439
	end -- 1439
end -- 1366
function ____exports.createCuffShotsPlugin() -- 1445
	return __TS__New(____exports.CuffShotsPlugin) -- 1446
end -- 1445
--- 供 M1 合流接线与本地验收脚本使用的一键注册辅助：
-- M1 在 frontend.ts 仅需调用 registerFe01Plugins(this)（不修改热点文件大块代码）。
function ____exports.registerFe01Plugins(fe) -- 1453
	local gateTransition = createGateTransitionPlugin() -- 1457
	local cuffShots = ____exports.createCuffShotsPlugin() -- 1458
	fe:registerPlugin(gateTransition) -- 1459
	fe:registerPlugin(cuffShots) -- 1460
	return {gateTransition = gateTransition, cuffShots = cuffShots} -- 1461
end -- 1453
return ____exports -- 1453
