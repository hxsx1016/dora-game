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
local ____target = require("Script.watch.target") -- 26
local getActiveTarget = ____target.getActiveTarget -- 26
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 28
local G05_PIXEL_RETURN_END = ____gate_transition.G05_PIXEL_RETURN_END -- 29
local G05_PIXEL_RETURN_START = ____gate_transition.G05_PIXEL_RETURN_START -- 30
local createGateTransitionPlugin = ____gate_transition.createGateTransitionPlugin -- 32
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 34
local clamp01 = ____lowpoly.clamp01 -- 34
local smoothstep = ____lowpoly.smoothstep -- 34
local ____theme = require("Script.watch.fe.theme") -- 35
local PALETTE = ____theme.PALETTE -- 36
local drawHairline = ____theme.drawHairline -- 38
local drawInteractionDiamond = ____theme.drawInteractionDiamond -- 39
local drawSilkVeil = ____theme.drawSilkVeil -- 40
local fillRadialGlow = ____theme.fillRadialGlow -- 41
local fillVGradRect = ____theme.fillVGradRect -- 42
local lerpRGBA = ____theme.lerpRGBA -- 43
local rgba = ____theme.rgba -- 44
local toColor = ____theme.toColor -- 45
local GATE_AUDIO_ROOT = "assets/audio/gate/" -- 90
local LINE_P05 = "「小满，慢慢数到二十。哥要是还没出来，你就往北塔走。」" -- 91
local LINE_G05 = "「我们走吧。」" -- 92
local P03_PAGES = {"assets/art/slides/p03_handover_1.png", "assets/art/slides/p03_handover_2.png", "assets/art/slides/p03_handover_3.png"} -- 93
local P03_SECONDS = PROLOGUE_GIVE_TICKS / 60 -- 98
local P03_WIPE_AT = 0.72 / P03_SECONDS -- 99
local P03_SET_DOWN_AT = 1.78 / P03_SECONDS -- 100
--- 统一明初守卒补线青布袖口色板（与《明朝全局美术设定》完全一致，灰度亮度差 > 60%）
____exports.CUFF_PALETTE = { -- 103
	indigoBase = rgba(34, 52, 74, 255), -- 104
	indigoShadow = rgba(18, 28, 42, 255), -- 105
	indigoFold = rgba(54, 78, 104, 255), -- 106
	patchDark = rgba(24, 38, 56, 255), -- 107
	hemEdge = rgba(68, 92, 118, 255), -- 108
	armWrapLinen = rgba(154, 142, 120, 255), -- 109
	armWrapShadow = rgba(102, 92, 78, 255), -- 110
	stitchThread = rgba(232, 224, 204, 255), -- 112
	stitchPinhole = rgba(14, 19, 28, 255), -- 113
	skinBase = rgba(188, 146, 116, 255), -- 114
	skinShadow = rgba(138, 102, 78, 255), -- 115
	skinLight = rgba(216, 178, 148, 255), -- 116
	childSkin = rgba(226, 196, 170, 255), -- 117
	childSkinShadow = rgba(176, 144, 120, 255), -- 118
	childSleeve = rgba(164, 142, 114, 255), -- 119
	childCord = rgba(168, 56, 52, 255) -- 120
} -- 120
local function rotPt(ox, oy, lx, ly, cosA, sinA, scale) -- 123
	local sx = lx * scale -- 124
	local sy = ly * scale -- 125
	return Vec2(ox + sx * cosA - sy * sinA, oy + sx * sinA + sy * cosA) -- 126
end -- 123
local function tinted(base, warmth, opacity) -- 129
	local warmTarget = rgba( -- 130
		math.min(255, base.r + 22), -- 131
		math.min(255, base.g + 12), -- 132
		math.max(0, base.b - 10), -- 133
		base.a -- 134
	) -- 134
	local mixed = lerpRGBA( -- 136
		base, -- 136
		warmTarget, -- 136
		clamp01(warmth) -- 136
	) -- 136
	return toColor( -- 137
		mixed, -- 137
		math.floor(mixed.a * clamp01(opacity) + 0.5) -- 137
	) -- 137
end -- 129
--- 统一「补过一道浅线的青布袖口」视觉组件：
-- P03 序列帧保留同样的补线造型；P05、G05、E02 在运行时直接共用本函数。
function ____exports.drawPatchedCuff(draw, glow, opts) -- 144
	local op = clamp01(opts.opacity or 1) -- 149
	if op <= 0.01 then -- 149
		return -- 151
	end -- 151
	local ox = opts.wristX -- 153
	local oy = opts.wristY -- 154
	local s = math.max(0.2, opts.scale) -- 155
	local cosA = math.cos(opts.angleRad) -- 156
	local sinA = math.sin(opts.angleRad) -- 157
	local w = clamp01(opts.warmth or 0) -- 158
	local pull = clamp01(opts.cuffPullBack or 0) * 28 -- 159
	local function pt(lx, ly) -- 160
		return rotPt( -- 160
			ox, -- 160
			oy, -- 160
			lx, -- 160
			ly, -- 160
			cosA, -- 160
			sinA, -- 160
			s -- 160
		) -- 160
	end -- 160
	local hl = clamp01(opts.stitchHighlight or 0.25) -- 161
	if opts.uiArt ~= nil then -- 161
		local framePath = (opts.pose == "clasp" or opts.pose == "pinch") and "assets/art/cutscene_cuff_rig.clip|cuff_zhou_clasp" or "assets/art/cutscene_cuff_rig.clip|cuff_zhou_open" -- 165
		local key = opts.instanceKey or "patched_cuff_zhou" -- 168
		local spriteW = 368 * s -- 169
		local spriteH = 166 * s -- 170
		local anchorOffset = pull * 0.55 -- 171
		local placedPos = pt(-anchorOffset, 0) -- 172
		local tintCol = tinted( -- 173
			rgba(232, 238, 246, 255), -- 173
			w * 0.72, -- 173
			1 -- 173
		) -- 173
		if opts.uiArt:tryPlacePath( -- 173
			framePath, -- 174
			key, -- 174
			placedPos.x, -- 174
			placedPos.y, -- 174
			spriteW, -- 174
			spriteH, -- 174
			{ -- 174
				anchorX = 0.57, -- 175
				anchorY = 0.5, -- 176
				angle = -(opts.angleRad * 180) / math.pi, -- 177
				color = tintCol, -- 178
				opacity = op, -- 179
				smooth = true, -- 180
				layer = opts.layer or 4 -- 181
			} -- 181
		) then -- 181
			if hl > 0.08 then -- 181
				local stitchPos = pt(-58 - anchorOffset, -6) -- 184
				fillRadialGlow( -- 185
					glow, -- 186
					stitchPos.x, -- 187
					stitchPos.y, -- 188
					36 * s, -- 189
					22 * s, -- 190
					toColor( -- 191
						____exports.CUFF_PALETTE.stitchThread, -- 191
						math.floor(52 * hl * op + 0.5) -- 191
					), -- 191
					toColor(____exports.CUFF_PALETTE.stitchThread, 0), -- 192
					12 -- 193
				) -- 193
			end -- 193
			return -- 196
		end -- 196
	end -- 196
	local cuffFront = 6 - pull -- 201
	draw:drawPolygon( -- 202
		{ -- 202
			pt(-250, -48), -- 203
			pt(cuffFront, -36), -- 204
			pt(cuffFront, 38), -- 205
			pt(-250, 52) -- 206
		}, -- 206
		tinted(____exports.CUFF_PALETTE.indigoBase, w, op), -- 207
		1.4, -- 207
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op) -- 207
	) -- 207
	draw:drawPolygon( -- 210
		{ -- 210
			pt(-250, -48), -- 211
			pt(cuffFront, -36), -- 212
			pt(cuffFront, -8), -- 213
			pt(-250, -14) -- 214
		}, -- 214
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op * 0.88) -- 215
	) -- 215
	draw:drawPolygon( -- 218
		{ -- 218
			pt(-230, 14), -- 219
			pt(cuffFront - 6, 10), -- 220
			pt(cuffFront - 4, 32), -- 221
			pt(-230, 40) -- 222
		}, -- 222
		tinted(____exports.CUFF_PALETTE.indigoFold, w, op * 0.52) -- 223
	) -- 223
	draw:drawSegment( -- 224
		pt(-185, 16), -- 224
		pt(cuffFront - 18, 12), -- 224
		1.2 * s, -- 224
		tinted(____exports.CUFF_PALETTE.hemEdge, w, op * 0.55) -- 224
	) -- 224
	draw:drawSegment( -- 225
		pt(-160, -10), -- 225
		pt(cuffFront - 26, -6), -- 225
		1.1 * s, -- 225
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op * 0.75) -- 225
	) -- 225
	draw:drawPolygon( -- 228
		{ -- 228
			pt(cuffFront - 8, -28), -- 229
			pt(cuffFront + 16, -24), -- 230
			pt(cuffFront + 16, 26), -- 231
			pt(cuffFront - 8, 28) -- 232
		}, -- 232
		tinted(____exports.CUFF_PALETTE.armWrapLinen, w, op), -- 233
		1, -- 233
		tinted(____exports.CUFF_PALETTE.armWrapShadow, w, op) -- 233
	) -- 233
	draw:drawSegment( -- 234
		pt(cuffFront + 3, -25), -- 234
		pt(cuffFront + 7, 25), -- 234
		1.3 * s, -- 234
		tinted(____exports.CUFF_PALETTE.armWrapShadow, w, op * 0.72) -- 234
	) -- 234
	draw:drawPolygon( -- 237
		{ -- 237
			pt(cuffFront - 16, -37), -- 238
			pt(cuffFront + 2, -36), -- 239
			pt(cuffFront + 2, 38), -- 240
			pt(cuffFront - 16, 39) -- 241
		}, -- 241
		tinted(____exports.CUFF_PALETTE.indigoBase, w, op), -- 242
		1.3, -- 242
		tinted(____exports.CUFF_PALETTE.hemEdge, w, op * 0.85) -- 242
	) -- 242
	local pX0 = cuffFront - 72 -- 245
	local pX1 = cuffFront - 18 -- 246
	local pY0 = -16 -- 247
	local pY1 = 22 -- 248
	draw:drawPolygon( -- 249
		{ -- 249
			pt(pX0, pY0), -- 250
			pt(pX1, pY0 + 3), -- 251
			pt(pX1 - 2, pY1), -- 252
			pt(pX0 + 3, pY1 - 2) -- 253
		}, -- 253
		tinted(____exports.CUFF_PALETTE.patchDark, w, op), -- 254
		1.1, -- 254
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op) -- 254
	) -- 254
	local seamStartX = pX0 + 6 -- 257
	local seamStartY = pY0 + 5 -- 258
	local seamEndX = pX1 - 7 -- 259
	local seamEndY = pY1 - 5 -- 260
	draw:drawSegment( -- 261
		pt(seamStartX, seamStartY), -- 262
		pt(seamEndX, seamEndY), -- 263
		1.5 * s, -- 264
		tinted(____exports.CUFF_PALETTE.stitchPinhole, w, op * 0.92) -- 265
	) -- 265
	local stitchCol = tinted(____exports.CUFF_PALETTE.stitchThread, w * 0.4, op) -- 268
	local pinCol = tinted(____exports.CUFF_PALETTE.stitchPinhole, w, op * 0.92) -- 269
	local stitches = 6 -- 270
	local k = 0 -- 271
	do -- 271
		k = 0 -- 272
		while k < stitches do -- 272
			local t = (k + 0.5) / stitches -- 273
			local mx = seamStartX + (seamEndX - seamStartX) * t -- 274
			local my = seamStartY + (seamEndY - seamStartY) * t -- 275
			local nx = -4.8 -- 276
			local ny = 6.2 -- 277
			local a = pt(mx - nx, my - ny) -- 278
			local b = pt(mx + nx, my + ny) -- 279
			draw:drawDot(a, 1.3 * s, pinCol) -- 280
			draw:drawDot(b, 1.3 * s, pinCol) -- 281
			draw:drawSegment(a, b, 2 * s, stitchCol) -- 282
			if hl > 0.05 then -- 282
				glow:drawSegment( -- 284
					a, -- 284
					b, -- 284
					2.4 * s, -- 284
					toColor( -- 284
						____exports.CUFF_PALETTE.stitchThread, -- 284
						math.floor(74 * hl * op + 0.5) -- 284
					) -- 284
				) -- 284
			end -- 284
			k = k + 1 -- 272
		end -- 272
	end -- 272
	local handBase = cuffFront + 14 -- 289
	local skinCol = tinted(____exports.CUFF_PALETTE.skinBase, w, op) -- 290
	local skinSh = tinted(____exports.CUFF_PALETTE.skinShadow, w, op) -- 291
	local skinHi = tinted(____exports.CUFF_PALETTE.skinLight, w, op * 0.85) -- 292
	if opts.pose == "wipe" then -- 292
		draw:drawPolygon( -- 296
			{ -- 296
				pt(handBase - 4, -20), -- 297
				pt(handBase + 46, -24), -- 298
				pt(handBase + 54, 4), -- 299
				pt(handBase + 38, 22), -- 300
				pt(handBase - 4, 20) -- 301
			}, -- 301
			skinCol, -- 302
			1.1, -- 302
			skinSh -- 302
		) -- 302
		draw:drawSegment( -- 303
			pt(handBase + 16, -2), -- 303
			pt(handBase + 52, -6), -- 303
			1.4 * s, -- 303
			skinSh -- 303
		) -- 303
		draw:drawSegment( -- 304
			pt(handBase + 14, 10), -- 304
			pt(handBase + 46, 8), -- 304
			1.4 * s, -- 304
			skinSh -- 304
		) -- 304
	elseif opts.pose == "pinch" then -- 304
		draw:drawPolygon( -- 307
			{ -- 307
				pt(handBase - 4, -22), -- 308
				pt(handBase + 44, -18), -- 309
				pt(handBase + 54, 6), -- 310
				pt(handBase + 28, 26), -- 311
				pt(handBase - 4, 22) -- 312
			}, -- 312
			skinCol, -- 313
			1.1, -- 313
			skinSh -- 313
		) -- 313
		draw:drawSegment( -- 314
			pt(handBase + 24, 16), -- 314
			pt(handBase + 52, 4), -- 314
			6.2 * s, -- 314
			skinHi -- 314
		) -- 314
		draw:drawSegment( -- 315
			pt(handBase + 30, -14), -- 315
			pt(handBase + 54, -4), -- 315
			5.6 * s, -- 315
			skinCol -- 315
		) -- 315
	elseif opts.pose == "clasp" then -- 315
		draw:drawPolygon( -- 318
			{ -- 318
				pt(handBase - 2, -22), -- 319
				pt(handBase + 52, -20), -- 320
				pt(handBase + 66, 2), -- 321
				pt(handBase + 44, 26), -- 322
				pt(handBase - 2, 22) -- 323
			}, -- 323
			skinCol, -- 324
			1.2, -- 324
			skinSh -- 324
		) -- 324
		draw:drawSegment( -- 325
			pt(handBase + 26, 20), -- 325
			pt(handBase + 58, 12), -- 325
			6.5 * s, -- 325
			skinHi -- 325
		) -- 325
		draw:drawSegment( -- 326
			pt(handBase + 46, -14), -- 326
			pt(handBase + 72, -10), -- 326
			5.2 * s, -- 326
			skinCol -- 326
		) -- 326
		draw:drawSegment( -- 327
			pt(handBase + 48, -2), -- 327
			pt(handBase + 76, 1), -- 327
			5.4 * s, -- 327
			skinCol -- 327
		) -- 327
	else -- 327
		local reachExt = opts.pose == "reach" and 10 or 0 -- 330
		draw:drawPolygon( -- 331
			{ -- 331
				pt(handBase - 4, -20), -- 332
				pt(handBase + 44 + reachExt, -18), -- 333
				pt(handBase + 56 + reachExt, 4), -- 334
				pt(handBase + 34 + reachExt * 0.5, 24), -- 335
				pt(handBase - 4, 20) -- 336
			}, -- 336
			skinCol, -- 337
			1.1, -- 337
			skinSh -- 337
		) -- 337
		draw:drawSegment( -- 339
			pt(handBase + 42 + reachExt, -14), -- 339
			pt(handBase + 74 + reachExt, -16), -- 339
			4.6 * s, -- 339
			skinCol -- 339
		) -- 339
		draw:drawSegment( -- 340
			pt(handBase + 46 + reachExt, -4), -- 340
			pt(handBase + 80 + reachExt, -3), -- 340
			4.8 * s, -- 340
			skinCol -- 340
		) -- 340
		draw:drawSegment( -- 341
			pt(handBase + 44 + reachExt, 6), -- 341
			pt(handBase + 76 + reachExt, 9), -- 341
			4.6 * s, -- 341
			skinCol -- 341
		) -- 341
		draw:drawSegment( -- 342
			pt(handBase + 26 + reachExt * 0.5, 18), -- 342
			pt(handBase + 56 + reachExt * 0.6, 28), -- 342
			5.2 * s, -- 342
			skinHi -- 342
		) -- 342
	end -- 342
end -- 144
--- 绘制小满伸出的小手（优先使用手绘 cutscene_cuff_rig.clip 幼童红袄手腕部件）
local function drawChildHand(draw, ox, oy, angleRad, scale, pose, opacity, withCompassCord, uiArt, instanceKey, layer) -- 347
	if withCompassCord == nil then -- 347
		withCompassCord = true -- 355
	end -- 355
	if instanceKey == nil then -- 355
		instanceKey = "cuff_child_hand" -- 357
	end -- 357
	if layer == nil then -- 357
		layer = 5 -- 358
	end -- 358
	local op = clamp01(opacity) -- 360
	if op <= 0.01 then -- 360
		return -- 362
	end -- 362
	local s = math.max(0.2, scale) -- 364
	if uiArt ~= nil then -- 364
		if pose == "two_fingers" then -- 364
			if uiArt:tryPlacePath( -- 364
				"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_peek", -- 368
				instanceKey .. "_peek", -- 369
				ox, -- 370
				oy, -- 371
				116 * s, -- 372
				134 * s, -- 373
				{ -- 374
					anchorX = 0.5, -- 375
					anchorY = 0.16, -- 376
					angle = 90, -- 377
					opacity = op, -- 378
					smooth = true, -- 379
					layer = layer -- 380
				} -- 380
			) then -- 380
				return -- 383
			end -- 383
		else -- 383
			local relDeg = -((angleRad - math.pi) * 180) / math.pi -- 386
			if uiArt:tryPlacePath( -- 386
				"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_reach", -- 388
				instanceKey .. "_reach", -- 389
				ox, -- 390
				oy, -- 391
				298 * s, -- 392
				132 * s, -- 393
				{ -- 394
					anchorX = 0.43, -- 395
					anchorY = 0.52, -- 396
					angle = relDeg, -- 397
					opacity = op, -- 398
					smooth = true, -- 399
					layer = layer -- 400
				} -- 400
			) then -- 400
				if withCompassCord then -- 400
					local cosA = math.cos(angleRad) -- 404
					local sinA = math.sin(angleRad) -- 405
					local p1 = rotPt( -- 406
						ox, -- 406
						oy, -- 406
						-12, -- 406
						-16, -- 406
						cosA, -- 406
						sinA, -- 406
						s -- 406
					) -- 406
					local p2 = rotPt( -- 407
						ox, -- 407
						oy, -- 407
						-6, -- 407
						16, -- 407
						cosA, -- 407
						sinA, -- 407
						s -- 407
					) -- 407
					draw:drawSegment( -- 408
						p1, -- 408
						p2, -- 408
						2.2 * s, -- 408
						toColor( -- 408
							____exports.CUFF_PALETTE.childCord, -- 408
							math.floor(165 * op + 0.5) -- 408
						) -- 408
					) -- 408
				end -- 408
				return -- 410
			end -- 410
		end -- 410
	end -- 410
	local cosA = math.cos(angleRad) -- 415
	local sinA = math.sin(angleRad) -- 416
	local function pt(lx, ly) -- 417
		return rotPt( -- 417
			ox, -- 417
			oy, -- 417
			lx, -- 417
			ly, -- 417
			cosA, -- 417
			sinA, -- 417
			s -- 417
		) -- 417
	end -- 417
	local skin = toColor( -- 418
		____exports.CUFF_PALETTE.childSkin, -- 418
		math.floor(255 * op + 0.5) -- 418
	) -- 418
	local sh = toColor( -- 419
		____exports.CUFF_PALETTE.childSkinShadow, -- 419
		math.floor(255 * op + 0.5) -- 419
	) -- 419
	local sleeve = toColor( -- 420
		____exports.CUFF_PALETTE.childSleeve, -- 420
		math.floor(255 * op + 0.5) -- 420
	) -- 420
	if pose == "two_fingers" then -- 420
		draw:drawSegment( -- 424
			pt(-18, -4), -- 424
			pt(18, -5), -- 424
			5 * s, -- 424
			skin -- 424
		) -- 424
		draw:drawSegment( -- 425
			pt(-16, 6), -- 425
			pt(22, 7), -- 425
			5 * s, -- 425
			skin -- 425
		) -- 425
		draw:drawDot( -- 426
			pt(18, -5), -- 426
			2.5 * s, -- 426
			sh -- 426
		) -- 426
		draw:drawDot( -- 427
			pt(22, 7), -- 427
			2.5 * s, -- 427
			sh -- 427
		) -- 427
		return -- 428
	end -- 428
	draw:drawPolygon( -- 432
		{ -- 432
			pt(-135, -24), -- 433
			pt(-6, -18), -- 434
			pt(-6, 18), -- 435
			pt(-135, 26) -- 436
		}, -- 436
		sleeve, -- 437
		1.1, -- 437
		sh -- 437
	) -- 437
	if withCompassCord then -- 437
		draw:drawSegment( -- 441
			pt(-10, -18), -- 441
			pt(-4, 18), -- 441
			2.6 * s, -- 441
			toColor( -- 441
				____exports.CUFF_PALETTE.childCord, -- 441
				math.floor(235 * op + 0.5) -- 441
			) -- 441
		) -- 441
		draw:drawSegment( -- 442
			pt(-4, -18), -- 442
			pt(2, 18), -- 442
			2.2 * s, -- 442
			toColor( -- 442
				____exports.CUFF_PALETTE.childCord, -- 442
				math.floor(200 * op + 0.5) -- 442
			) -- 442
		) -- 442
	end -- 442
	draw:drawPolygon( -- 446
		{ -- 446
			pt(-4, -15), -- 447
			pt(28, -14), -- 448
			pt(34, 2), -- 449
			pt(22, 17), -- 450
			pt(-4, 15) -- 451
		}, -- 451
		skin, -- 452
		1, -- 452
		sh -- 452
	) -- 452
	if pose == "clutch" or pose == "clasp" then -- 452
		draw:drawSegment( -- 456
			pt(24, -11), -- 456
			pt(44, -6), -- 456
			4 * s, -- 456
			skin -- 456
		) -- 456
		draw:drawSegment( -- 457
			pt(26, -2), -- 457
			pt(47, 2), -- 457
			4.2 * s, -- 457
			skin -- 457
		) -- 457
		draw:drawSegment( -- 458
			pt(24, 6), -- 458
			pt(43, 9), -- 458
			4 * s, -- 458
			skin -- 458
		) -- 458
		draw:drawSegment( -- 459
			pt(16, 14), -- 459
			pt(34, 16), -- 459
			4.2 * s, -- 459
			skin -- 459
		) -- 459
	else -- 459
		draw:drawSegment( -- 462
			pt(26, -12), -- 462
			pt(52, -16), -- 462
			3.6 * s, -- 462
			skin -- 462
		) -- 462
		draw:drawSegment( -- 463
			pt(29, -4), -- 463
			pt(57, -5), -- 463
			3.8 * s, -- 463
			skin -- 463
		) -- 463
		draw:drawSegment( -- 464
			pt(28, 4), -- 464
			pt(54, 7), -- 464
			3.6 * s, -- 464
			skin -- 464
		) -- 464
		draw:drawSegment( -- 465
			pt(24, 11), -- 465
			pt(46, 17), -- 465
			3.4 * s, -- 465
			skin -- 465
		) -- 465
		draw:drawSegment( -- 466
			pt(14, 15), -- 466
			pt(34, 26), -- 466
			4 * s, -- 466
			skin -- 466
		) -- 466
	end -- 466
end -- 347
--- 仅在 G05 重逢抬镜后绘制全幅冷月蹲姿周戍重逢插画（去生硬小弹窗框，自然融于全屏遮幅）
local function drawZhouShuReunionPortrait(draw, _inkDraw, art, glow, w, h, tiltOffsetY, alpha) -- 471
	local a = clamp01(alpha) -- 481
	if a <= 0.01 then -- 481
		return -- 483
	end -- 483
	local barH = math.floor(h * 0.068 + 0.5) -- 485
	local viewH = math.max(120, h - barH * 2) -- 486
	local scaleCover = math.max(w / 960, (viewH + 40) / 540) -- 487
	local imgW = 960 * scaleCover -- 488
	local imgH = 540 * scaleCover -- 489
	local cy = h * 0.5 - tiltOffsetY -- 490
	local placed = art:tryPlacePath( -- 492
		"assets/art/cg_g05_reunion.png", -- 493
		"g05_zhoushu_reunion_cg", -- 494
		w * 0.5, -- 495
		cy, -- 496
		imgW, -- 497
		imgH, -- 498
		{ -- 499
			anchorX = 0.5, -- 500
			anchorY = 0.5, -- 501
			opacity = a, -- 502
			smooth = true, -- 503
			layer = 1 -- 504
		} -- 504
	) -- 504
	if not placed then -- 504
		fillVGradRect( -- 508
			draw, -- 509
			0, -- 510
			barH, -- 511
			w, -- 512
			viewH, -- 513
			Color( -- 514
				10, -- 514
				15, -- 514
				24, -- 514
				math.floor(230 * a + 0.5) -- 514
			), -- 514
			Color( -- 515
				22, -- 515
				34, -- 515
				52, -- 515
				math.floor(238 * a + 0.5) -- 515
			) -- 515
		) -- 515
		art:tryPlace( -- 517
			"soldier_offer", -- 518
			"g05_zhoushu_closeup", -- 519
			w * 0.58, -- 520
			barH + 20, -- 521
			190, -- 522
			260, -- 523
			{opacity = a, layer = 2} -- 524
		) -- 524
	end -- 524
	fillVGradRect( -- 528
		draw, -- 528
		0, -- 528
		barH, -- 528
		w, -- 528
		72, -- 528
		Color( -- 528
			6, -- 528
			9, -- 528
			14, -- 528
			math.floor(145 * a + 0.5) -- 528
		), -- 528
		Color(6, 9, 14, 0) -- 528
	) -- 528
	fillVGradRect( -- 529
		draw, -- 529
		0, -- 529
		h - barH - 64, -- 529
		w, -- 529
		64, -- 529
		Color(6, 9, 14, 0), -- 529
		Color( -- 529
			6, -- 529
			9, -- 529
			14, -- 529
			math.floor(135 * a + 0.5) -- 529
		) -- 529
	) -- 529
	fillRadialGlow( -- 530
		glow, -- 530
		w * 0.54, -- 530
		h * 0.58, -- 530
		w * 0.34, -- 530
		h * 0.34, -- 530
		Color( -- 530
			196, -- 530
			214, -- 530
			232, -- 530
			math.floor(32 * a + 0.5) -- 530
		), -- 530
		Color(110, 142, 174, 0), -- 530
		16 -- 530
	) -- 530
end -- 471
____exports.CuffShotsPlugin = __TS__Class() -- 533
local CuffShotsPlugin = ____exports.CuffShotsPlugin -- 533
CuffShotsPlugin.name = "CuffShotsPlugin" -- 533
function CuffShotsPlugin.prototype.____constructor(self) -- 533
	self.id = "fe-01-cuff-shots" -- 534
	self.animTime = 0 -- 536
	self.prevPhase = "" -- 537
	self.activeShot = "" -- 538
	self.rehearsalShot = "" -- 541
	self.rehearsalTime = 0 -- 542
	self.rehearsalDuration = 3 -- 543
	self.rehearsalAutoAdvance = true -- 544
	self.p03Progress = 0 -- 547
	self.p05Progress = 0 -- 548
	self.p05ExitTimer = -1 -- 549
	self.g05SleeveExtend = 0 -- 550
	self.g05ReunionElapsed = 0 -- 551
	self.g05LineTriggered = false -- 552
	self.g05AbortVisualCount = 0 -- 553
	self.lastReleasedAbortCount = 0 -- 554
end -- 533
function CuffShotsPlugin.prototype.onBindPlay(self, p, _view) -- 556
	self.animTime = 0 -- 557
	self.prevPhase = p.phase -- 558
	self.activeShot = "" -- 559
	self.p03Progress = 0 -- 560
	self.p05Progress = 0 -- 561
	self.p05ExitTimer = -1 -- 562
	self.g05SleeveExtend = 0 -- 563
	self.g05ReunionElapsed = 0 -- 564
	self.g05LineTriggered = false -- 565
	self.g05AbortVisualCount = 0 -- 566
	self.lastReleasedAbortCount = 0 -- 567
end -- 556
function CuffShotsPlugin.prototype.rehearseShot(self, shot, fixedTime) -- 575
	self.rehearsalShot = shot -- 576
	if shot == "" then -- 576
		self.rehearsalTime = 0 -- 578
		self.rehearsalAutoAdvance = true -- 579
		return -- 580
	end -- 580
	self.rehearsalDuration = shot == "P03" and P03_SECONDS or 4 -- 582
	if fixedTime ~= nil then -- 582
		self.rehearsalTime = math.max( -- 584
			0, -- 584
			math.min(self.rehearsalDuration, fixedTime) -- 584
		) -- 584
		self.rehearsalAutoAdvance = false -- 585
	else -- 585
		self.rehearsalTime = 0 -- 587
		self.rehearsalAutoAdvance = true -- 588
	end -- 588
end -- 575
function CuffShotsPlugin.prototype.stopRehearsalShot(self) -- 592
	self:rehearseShot("") -- 593
end -- 592
function CuffShotsPlugin.prototype.getDebugState(self) -- 596
	return { -- 597
		activeShot = self.activeShot, -- 598
		rehearsalShot = self.rehearsalShot, -- 599
		rehearsalTime = self.rehearsalTime, -- 600
		rehearsalDuration = self.rehearsalDuration, -- 601
		p03Progress = self.p03Progress, -- 602
		p05ExitTimer = self.p05ExitTimer, -- 603
		g05SleeveExtend = self.g05SleeveExtend, -- 604
		g05ReunionElapsed = self.g05ReunionElapsed, -- 605
		g05LineTriggered = self.g05LineTriggered, -- 606
		g05AbortVisualCount = self.g05AbortVisualCount -- 607
	} -- 607
end -- 596
function CuffShotsPlugin.prototype.update(self, ctx) -- 611
	local p = ctx.p -- 612
	local view = ctx.view -- 613
	local dt = ctx.paused and 0 or ctx.worldDt -- 614
	self.animTime = self.animTime + dt -- 615
	if self.rehearsalShot ~= "" then -- 615
		self.activeShot = self.rehearsalShot -- 619
		if self.rehearsalAutoAdvance and dt > 0 then -- 619
			self.rehearsalTime = math.min(self.rehearsalDuration, self.rehearsalTime + dt) -- 621
		end -- 621
		if not ctx.paused then -- 621
			self:triggerRehearsalAudio(ctx) -- 624
		end -- 624
		self.prevPhase = p.phase -- 626
		return -- 627
	end -- 627
	self.activeShot = "" -- 630
	if p.room.key == "prologue" and p.phase == "prologue-give" then -- 630
		self.activeShot = "P03" -- 634
		self.p03Progress = clamp01(p.phaseTick / PROLOGUE_GIVE_TICKS) -- 635
		if not ctx.paused and self.p03Progress >= P03_WIPE_AT then -- 635
			ctx.audio:playOnce( -- 637
				"cuff:p03:wipe:" .. tostring(ctx.events.roomSessionId), -- 638
				"sfx", -- 639
				GATE_AUDIO_ROOT .. "cloth_wipe_wood.wav", -- 640
				0.86, -- 641
				"cuff:p03:cloth_wipe_wood", -- 642
				p.ticks -- 643
			) -- 643
		end -- 643
		if not ctx.paused and self.p03Progress >= P03_SET_DOWN_AT then -- 643
			ctx.audio:playOnce( -- 647
				"cuff:p03:compass:" .. tostring(ctx.events.roomSessionId), -- 648
				"sfx", -- 649
				"assets/audio/interact/compass_handover.wav", -- 650
				0.82, -- 651
				"cuff:p03:compass_handover", -- 652
				p.ticks -- 653
			) -- 653
		end -- 653
		self.prevPhase = p.phase -- 656
		return -- 657
	else -- 657
		self.p03Progress = 0 -- 659
	end -- 659
	if p.room.key == "gate" and p.phase == "gate-farewell" then -- 659
		self.activeShot = "P05" -- 664
		self.p05Progress = clamp01(p.phaseTick / GATE_FAREWELL_TICKS) -- 665
		self.p05ExitTimer = p.phaseTick / 60 -- 666
		if not ctx.paused then -- 666
			if self.p05Progress >= 0.14 then -- 666
				ctx.audio:playOnce( -- 669
					"cuff:p05:line:" .. tostring(ctx.events.roomSessionId), -- 670
					"voice", -- 671
					GATE_AUDIO_ROOT .. "line_farewell.wav", -- 672
					0.88, -- 673
					"cuff:p05:line_farewell", -- 674
					p.ticks -- 675
				) -- 675
			end -- 675
			if self.p05Progress >= 0.7 then -- 675
				ctx.audio:playOnce( -- 679
					"cuff:p05:slam:" .. tostring(ctx.events.roomSessionId), -- 680
					"sfx", -- 681
					GATE_AUDIO_ROOT .. "gate_slam.wav", -- 682
					0.92, -- 683
					"cuff:p05:gate_slam", -- 684
					p.ticks -- 685
				) -- 685
			end -- 685
		end -- 685
		self.prevPhase = p.phase -- 689
		return -- 690
	else -- 690
		self.p05Progress = 0 -- 692
		self.p05ExitTimer = -1 -- 693
	end -- 693
	local inGateReunion = p.room.key == "gate" and (p.phase == "gate-wait" or p.phase == "gate-hand" or p.phase == "gate-count" and view.storyRoute == "soldier" and (view.gateReunion.active or view.gateReunion.completed)) -- 697
	if inGateReunion then -- 697
		self.activeShot = "G05" -- 705
		local gr = view.gateReunion -- 706
		local completed = p.phase == "gate-hand" or gr.completed -- 707
		if gr.releasedAbortCount > self.lastReleasedAbortCount then -- 707
			self.g05AbortVisualCount = self.g05AbortVisualCount + (gr.releasedAbortCount - self.lastReleasedAbortCount) -- 710
			self.lastReleasedAbortCount = gr.releasedAbortCount -- 711
			if not ctx.paused and view.isRehearsal then -- 711
				ctx.audio:playOnce( -- 713
					(("cuff:g05:release:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(gr.releasedAbortCount), -- 714
					"sfx", -- 715
					GATE_AUDIO_ROOT .. "reunion_release.wav", -- 716
					0.72, -- 717
					"cuff:g05:reunion_release", -- 718
					p.ticks -- 719
				) -- 719
			end -- 719
		end -- 719
		if completed then -- 719
			self.g05SleeveExtend = 1 -- 725
			if dt > 0 then -- 725
				self.g05ReunionElapsed = self.g05ReunionElapsed + dt -- 727
			end -- 727
			if not ctx.paused and not self.g05LineTriggered then -- 727
				if view.isRehearsal then -- 727
					ctx.audio:playOnce( -- 731
						"cuff:g05:clasp:" .. tostring(ctx.events.roomSessionId), -- 732
						"sfx", -- 733
						GATE_AUDIO_ROOT .. "reunion_hold.wav", -- 734
						0.88, -- 735
						"cuff:g05:hand_held", -- 736
						p.ticks -- 737
					) -- 737
				end -- 737
				if self.g05ReunionElapsed >= 0.8 or p.phase == "gate-hand" and p.phaseTick >= 42 then -- 737
					self.g05LineTriggered = true -- 741
					ctx.audio:playOnce( -- 742
						"cuff:g05:line:" .. tostring(ctx.events.roomSessionId), -- 743
						"voice", -- 744
						GATE_AUDIO_ROOT .. "line_reunion.wav", -- 745
						0.94, -- 746
						"cuff:g05:line_reunion", -- 747
						p.ticks -- 748
					) -- 748
				end -- 748
			end -- 748
		else -- 748
			self.g05ReunionElapsed = 0 -- 753
			self.g05LineTriggered = false -- 754
			if gr.holding or gr.holdProgress > 0.001 then -- 754
				if gr.holdProgress >= self.g05SleeveExtend then -- 754
					self.g05SleeveExtend = gr.holdProgress -- 758
				elseif dt > 0 then -- 758
					self.g05SleeveExtend = math.max(gr.holdProgress, self.g05SleeveExtend - dt * 4) -- 760
				end -- 760
			elseif dt > 0 and self.g05SleeveExtend > 0 then -- 760
				self.g05SleeveExtend = math.max(0, self.g05SleeveExtend - dt * 2.8) -- 764
			end -- 764
		end -- 764
	else -- 764
		self.g05SleeveExtend = 0 -- 768
		self.g05ReunionElapsed = 0 -- 769
		self.g05LineTriggered = false -- 770
		self.lastReleasedAbortCount = view.gateReunion.releasedAbortCount -- 771
	end -- 771
	self.prevPhase = p.phase -- 774
end -- 611
function CuffShotsPlugin.prototype.triggerRehearsalAudio(self, ctx) -- 777
	local sid = ctx.events.roomSessionId -- 778
	local t = self.rehearsalTime -- 779
	if self.rehearsalShot == "P03" then -- 779
		if t >= P03_WIPE_AT * P03_SECONDS then -- 779
			ctx.audio:playOnce( -- 782
				"reh:p03:wipe:" .. tostring(sid), -- 782
				"sfx", -- 782
				GATE_AUDIO_ROOT .. "cloth_wipe_wood.wav", -- 782
				0.88, -- 782
				"cuff:p03:cloth_wipe_wood", -- 782
				ctx.p.ticks -- 782
			) -- 782
		end -- 782
		if t >= P03_SET_DOWN_AT * P03_SECONDS then -- 782
			ctx.audio:playOnce( -- 785
				"reh:p03:pouch:" .. tostring(sid), -- 785
				"sfx", -- 785
				"assets/audio/interact/compass_handover.wav", -- 785
				0.82, -- 785
				"cuff:p03:compass_handover", -- 785
				ctx.p.ticks -- 785
			) -- 785
		end -- 785
	elseif self.rehearsalShot == "P05" then -- 785
		if t >= 0.9 then -- 785
			ctx.audio:playOnce( -- 789
				"reh:p05:line:" .. tostring(sid), -- 789
				"voice", -- 789
				GATE_AUDIO_ROOT .. "line_farewell.wav", -- 789
				0.9, -- 789
				"cuff:p05:line_farewell", -- 789
				ctx.p.ticks -- 789
			) -- 789
		end -- 789
		if t >= 2.75 then -- 789
			ctx.audio:playOnce( -- 792
				"reh:p05:slam:" .. tostring(sid), -- 792
				"sfx", -- 792
				GATE_AUDIO_ROOT .. "gate_slam.wav", -- 792
				0.94, -- 792
				"cuff:p05:gate_slam", -- 792
				ctx.p.ticks -- 792
			) -- 792
			ctx.audio:playLoop( -- 793
				"reh_p05_water", -- 793
				"water", -- 793
				GATE_AUDIO_ROOT .. "water_moat_loop.wav", -- 793
				0.42, -- 793
				ctx.p.ticks -- 793
			) -- 793
		end -- 793
	elseif self.rehearsalShot == "G05" then -- 793
		if t >= 0.05 then -- 793
			ctx.audio:playOnce( -- 797
				"reh:g05:knock1:" .. tostring(sid), -- 797
				"sfx", -- 797
				GATE_AUDIO_ROOT .. "knock_wall.wav", -- 797
				0.88, -- 797
				"knock:gate:1", -- 797
				ctx.p.ticks -- 797
			) -- 797
		end -- 797
		if t >= 0.25 then -- 797
			ctx.audio:playOnce( -- 800
				"reh:g05:knock2:" .. tostring(sid), -- 800
				"sfx", -- 800
				GATE_AUDIO_ROOT .. "knock_wall.wav", -- 800
				0.92, -- 800
				"knock:gate:2", -- 800
				ctx.p.ticks -- 800
			) -- 800
		end -- 800
		if t >= 1.55 then -- 800
			ctx.audio:playOnce( -- 803
				"reh:g05:clasp:" .. tostring(sid), -- 803
				"sfx", -- 803
				GATE_AUDIO_ROOT .. "reunion_hold.wav", -- 803
				0.88, -- 803
				"cuff:g05:hand_held", -- 803
				ctx.p.ticks -- 803
			) -- 803
		end -- 803
		if t >= 2.35 then -- 803
			ctx.audio:playOnce( -- 806
				"reh:g05:line:" .. tostring(sid), -- 806
				"voice", -- 806
				GATE_AUDIO_ROOT .. "line_reunion.wav", -- 806
				0.94, -- 806
				"cuff:g05:line_reunion", -- 806
				ctx.p.ticks -- 806
			) -- 806
		end -- 806
	end -- 806
end -- 777
function CuffShotsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 811
	if self.activeShot == "" then -- 811
		return false -- 819
	end -- 819
	local w = ctx.uiW -- 821
	local h = ctx.uiH -- 822
	if self.activeShot == "P03" then -- 822
		local prog = self.rehearsalShot == "P03" and clamp01(self.rehearsalTime / self.rehearsalDuration) or self.p03Progress -- 825
		self:renderP03Shot( -- 828
			uiDraw, -- 828
			uiArt, -- 828
			ctx, -- 828
			w, -- 828
			h, -- 828
			prog -- 828
		) -- 828
		return true -- 829
	end -- 829
	if self.activeShot == "P05" then -- 829
		local prog = self.rehearsalShot == "P05" and clamp01(self.rehearsalTime / self.rehearsalDuration) or self.p05Progress -- 833
		self:renderP05FullShot( -- 836
			uiDraw, -- 836
			uiInkDraw, -- 836
			uiArt, -- 836
			uiGlow, -- 836
			ctx, -- 836
			w, -- 836
			h, -- 836
			prog -- 836
		) -- 836
		return true -- 837
	end -- 837
	if self.activeShot == "G05" then -- 837
		if self.rehearsalShot == "G05" then -- 837
			self:renderG05RehearsalShot( -- 842
				uiDraw, -- 842
				uiInkDraw, -- 842
				uiArt, -- 842
				uiGlow, -- 842
				ctx, -- 842
				w, -- 842
				h, -- 842
				self.rehearsalTime -- 842
			) -- 842
			return true -- 843
		end -- 843
		self:renderG05LiveShot( -- 845
			uiDraw, -- 845
			uiInkDraw, -- 845
			uiArt, -- 845
			uiGlow, -- 845
			ctx, -- 845
			w, -- 845
			h -- 845
		) -- 845
		return true -- 846
	end -- 846
	return false -- 849
end -- 811
function CuffShotsPlugin.prototype.renderP03Shot(self, uiDraw, uiArt, ctx, w, h, prog) -- 853
	local frame = math.min( -- 862
		59, -- 862
		math.floor(prog * 60 + 0.000001) -- 862
	) -- 862
	local cell = frame % 20 -- 863
	local scale = math.max((w + 2) / 480, (h + 2) / 270) -- 864
	uiDraw:drawRect( -- 865
		Rect(0, 0, w, h), -- 865
		Color(7, 9, 14, 255) -- 865
	) -- 865
	if not uiArt:tryPlaceSheetFrame( -- 865
		P03_PAGES[math.floor(frame / 20) + 1], -- 866
		"p03_handover", -- 866
		Rect( -- 867
			cell % 4 * 480, -- 867
			math.floor(cell / 4) * 270, -- 867
			480, -- 867
			270 -- 867
		), -- 867
		w * 0.5, -- 868
		h * 0.5, -- 868
		480 * scale, -- 868
		270 * scale -- 868
	) then -- 868
		uiArt:tryPlace( -- 869
			"slide_cuff_p03_01", -- 869
			"p03_handover_fallback", -- 869
			w * 0.5, -- 869
			h * 0.5, -- 869
			480 * scale, -- 869
			270 * scale -- 869
		) -- 869
	end -- 869
	if self.rehearsalShot == "P03" and ctx.p.phase ~= "prologue-give" then -- 869
		local ____opt_0 = ctx.safeUi -- 869
		local cy = 42 + (____opt_0 and ____opt_0.bottom or 0) * 0.5 -- 872
		drawSilkVeil( -- 873
			uiDraw, -- 873
			uiArt, -- 873
			"p03_sub_veil", -- 873
			w * 0.5, -- 873
			cy, -- 873
			620, -- 873
			42, -- 873
			PALETTE.inkWash, -- 873
			0.82, -- 873
			1 -- 873
		) -- 873
		ctx.texts:put( -- 874
			"sm", -- 874
			"周戍：「是我，别怕。……这个沉，替我揣怀里。」", -- 874
			w * 0.5, -- 874
			cy, -- 874
			toColor(PALETTE.textBright), -- 875
			0.5, -- 875
			0.5, -- 875
			"Center", -- 875
			1, -- 875
			1, -- 875
			0.08 -- 875
		) -- 875
	end -- 875
end -- 853
function CuffShotsPlugin.prototype.renderP05FullShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, prog) -- 885
	local fade = smoothstep(0, 0.06, prog) * (1 - smoothstep(0.95, 1, prog)) -- 895
	local barH = math.floor(h * 0.075 + 0.5) -- 896
	local bx = 0 -- 897
	local by = barH -- 898
	local boxW = w -- 899
	local boxH = math.max(120, h - barH * 2) -- 900
	uiDraw:drawRect( -- 902
		Rect(0, 0, w, h), -- 902
		Color( -- 902
			7, -- 902
			9, -- 902
			14, -- 902
			math.floor(238 * fade + 0.5) -- 902
		) -- 902
	) -- 902
	fillVGradRect( -- 904
		uiDraw, -- 904
		bx, -- 904
		by, -- 904
		boxW, -- 904
		boxH, -- 904
		Color( -- 904
			12, -- 904
			19, -- 904
			30, -- 904
			math.floor(248 * fade + 0.5) -- 904
		), -- 904
		Color( -- 904
			24, -- 904
			38, -- 904
			54, -- 904
			math.floor(248 * fade + 0.5) -- 904
		) -- 904
	) -- 904
	uiArt:tryPlacePath( -- 905
		"assets/art/tex_diorama_ming.clip|ming_water", -- 905
		"p05_moat_water", -- 905
		w * 0.65, -- 905
		by + boxH * 0.26, -- 905
		w * 0.75, -- 905
		boxH * 0.52, -- 905
		{ -- 905
			color = Color(124, 152, 178, 255), -- 906
			opacity = 0.42 * fade, -- 907
			smooth = true, -- 908
			layer = 0 -- 909
		} -- 909
	) -- 909
	fillRadialGlow( -- 911
		uiGlow, -- 911
		bx + boxW * 0.66, -- 911
		by + boxH * 0.34, -- 911
		280, -- 911
		96, -- 911
		Color( -- 911
			152, -- 911
			194, -- 911
			224, -- 911
			math.floor(78 * fade + 0.5) -- 911
		), -- 911
		Color(40, 70, 108, 0), -- 911
		16 -- 911
	) -- 911
	local releaseT = smoothstep(0.68, 0.94, prog) -- 913
	local pinchT = smoothstep(0.24, 0.42, prog) * (1 - releaseT) -- 914
	local cuffX = w * 0.4 - releaseT * 310 -- 917
	local cuffY = by + boxH * 0.5 -- 918
	____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 919
		wristX = cuffX, -- 920
		wristY = cuffY, -- 921
		angleRad = -0.05, -- 922
		scale = 1.28, -- 923
		pose = pinchT > 0.25 and "pinch" or "open", -- 924
		opacity = fade * (1 - releaseT * 0.88), -- 925
		stitchHighlight = 0.45 + 0.3 * pinchT, -- 926
		warmth = 0.12, -- 927
		uiArt = uiArt, -- 928
		instanceKey = "p05_zhou_cuff", -- 929
		layer = 4 -- 930
	}) -- 930
	local childHandX = w * 0.56 + releaseT * 46 -- 934
	local childHandY = by + boxH * 0.46 - releaseT * 14 -- 935
	drawChildHand( -- 936
		uiDraw, -- 937
		childHandX, -- 938
		childHandY, -- 939
		math.pi + 0.1, -- 940
		1.28, -- 941
		releaseT > 0.35 and "open_fingers" or "clutch", -- 942
		fade, -- 943
		true, -- 944
		uiArt, -- 945
		"p05_child_hand", -- 946
		5 -- 947
	) -- 947
	if releaseT > 0.01 then -- 947
		local dropH = boxH * releaseT * 0.92 -- 952
		local gateW = w * 0.48 -- 953
		uiArt:tryPlacePath( -- 954
			"assets/art/tex_diorama_ming.clip|ming_timber", -- 954
			"p05_gate_drop", -- 954
			gateW * 0.5, -- 954
			by + boxH - dropH * 0.5, -- 954
			gateW, -- 954
			math.max(8, dropH), -- 954
			{ -- 954
				color = Color(86, 74, 62, 255), -- 955
				opacity = 0.96 * fade, -- 956
				smooth = true, -- 957
				layer = 6 -- 958
			} -- 958
		) -- 958
		uiInkDraw:drawSegment( -- 960
			Vec2(0, by + boxH - dropH), -- 960
			Vec2(gateW, by + boxH - dropH), -- 960
			2.8, -- 960
			Color( -- 960
				138, -- 960
				122, -- 960
				102, -- 960
				math.floor(220 * fade + 0.5) -- 960
			) -- 960
		) -- 960
	end -- 960
	uiInkDraw:drawRect( -- 964
		Rect(0, 0, w, barH), -- 964
		Color( -- 964
			6, -- 964
			8, -- 964
			12, -- 964
			math.floor(245 * fade + 0.5) -- 964
		) -- 964
	) -- 964
	uiInkDraw:drawRect( -- 965
		Rect(0, h - barH, w, barH), -- 965
		Color( -- 965
			6, -- 965
			8, -- 965
			12, -- 965
			math.floor(245 * fade + 0.5) -- 965
		) -- 965
	) -- 965
	uiInkDraw:drawSegment( -- 966
		Vec2(0, barH), -- 966
		Vec2(w, barH), -- 966
		0.9, -- 966
		toColor( -- 966
			PALETTE.silkDim, -- 966
			math.floor(86 * fade + 0.5) -- 966
		) -- 966
	) -- 966
	uiInkDraw:drawSegment( -- 967
		Vec2(0, h - barH), -- 967
		Vec2(w, h - barH), -- 967
		0.9, -- 967
		toColor( -- 967
			PALETTE.silkDim, -- 967
			math.floor(86 * fade + 0.5) -- 967
		) -- 967
	) -- 967
	local lineAlpha = fade * smoothstep(0.18, 0.3, prog) * (1 - smoothstep(0.86, 0.98, prog)) -- 970
	if lineAlpha > 0.02 then -- 970
		drawSilkVeil( -- 972
			uiDraw, -- 972
			uiArt, -- 972
			"p05_sub_veil", -- 972
			w * 0.5, -- 972
			42, -- 972
			740, -- 972
			44, -- 972
			PALETTE.inkWash, -- 972
			0.86 * lineAlpha, -- 972
			7 -- 972
		) -- 972
		drawHairline( -- 973
			uiInkDraw, -- 973
			uiArt, -- 973
			"p05_sub_line", -- 973
			w * 0.5, -- 973
			62, -- 973
			520, -- 973
			PALETTE.silkDim, -- 973
			0.52 * lineAlpha, -- 973
			true, -- 973
			8 -- 973
		) -- 973
		ctx.texts:put( -- 974
			"sm", -- 974
			LINE_P05, -- 974
			w * 0.5, -- 974
			42, -- 974
			toColor(PALETTE.textBright), -- 974
			0.5, -- 974
			0.5, -- 974
			"Center", -- 974
			0.8, -- 974
			lineAlpha, -- 974
			0.08 -- 974
		) -- 974
	end -- 974
end -- 885
function CuffShotsPlugin.prototype.renderP05ExitBridge(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, t) -- 979
	local enter = smoothstep(0, 0.12, t) -- 989
	local out = smoothstep(0.66, 1, t) -- 990
	local alpha = enter * (1 - out) -- 991
	if alpha <= 0.02 then -- 991
		return -- 993
	end -- 993
	local pinchT = smoothstep(0.14, 0.34, t) * (1 - out) -- 995
	____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 996
		wristX = w * 0.27 - out * 260, -- 997
		wristY = h * 0.4, -- 998
		angleRad = -0.05, -- 999
		scale = 1.04, -- 1000
		pose = pinchT > 0.25 and "pinch" or "open", -- 1001
		opacity = alpha * 0.95, -- 1002
		stitchHighlight = 0.45 + 0.28 * pinchT, -- 1003
		uiArt = uiArt, -- 1004
		instanceKey = "p05_live_zhou_cuff", -- 1005
		layer = 4 -- 1006
	}) -- 1006
	drawChildHand( -- 1008
		uiDraw, -- 1009
		w * 0.39 + out * 30, -- 1010
		h * 0.37 - out * 10, -- 1011
		math.pi + 0.1, -- 1012
		1.02, -- 1013
		out > 0.32 and "open_fingers" or "clutch", -- 1014
		alpha * 0.94, -- 1015
		true, -- 1016
		uiArt, -- 1017
		"p05_live_child_hand", -- 1018
		5 -- 1019
	) -- 1019
	local lineAlpha = smoothstep(0.08, 0.22, t) * (1 - smoothstep(0.82, 0.98, t)) -- 1021
	if lineAlpha > 0.02 then -- 1021
		local subY = 92 -- 1023
		drawSilkVeil( -- 1024
			uiDraw, -- 1024
			uiArt, -- 1024
			"p05_live_veil", -- 1024
			w * 0.5, -- 1024
			subY, -- 1024
			760, -- 1024
			44, -- 1024
			PALETTE.inkWash, -- 1024
			0.86 * lineAlpha, -- 1024
			7 -- 1024
		) -- 1024
		drawHairline( -- 1025
			uiInkDraw, -- 1025
			uiArt, -- 1025
			"p05_live_line", -- 1025
			w * 0.5, -- 1025
			subY + 20, -- 1025
			520, -- 1025
			PALETTE.silkDim, -- 1025
			0.52 * lineAlpha, -- 1025
			true, -- 1025
			8 -- 1025
		) -- 1025
		ctx.texts:put( -- 1026
			"sm", -- 1026
			LINE_P05, -- 1026
			w * 0.5, -- 1026
			subY, -- 1026
			toColor(PALETTE.textBright), -- 1026
			0.5, -- 1026
			0.5, -- 1026
			"Center", -- 1026
			0.8, -- 1026
			lineAlpha, -- 1026
			0.08 -- 1026
		) -- 1026
	end -- 1026
end -- 979
function CuffShotsPlugin.prototype.renderG05LiveShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 1035
	local view = ctx.view -- 1044
	local gr = view.gateReunion -- 1045
	local completed = ctx.p.phase == "gate-hand" or gr.completed -- 1046
	local ext = clamp01(self.g05SleeveExtend) -- 1047
	if not completed then -- 1047
		if ext > 0.008 then -- 1047
			local veilA = math.floor(138 * clamp01(ext * 1.15) + 0.5) -- 1051
			fillVGradRect( -- 1052
				uiDraw, -- 1052
				0, -- 1052
				h * 0.26, -- 1052
				w, -- 1052
				h * 0.18, -- 1052
				Color(8, 11, 18, 0), -- 1052
				Color(8, 11, 18, veilA) -- 1052
			) -- 1052
			fillVGradRect( -- 1053
				uiDraw, -- 1053
				0, -- 1053
				h * 0.44, -- 1053
				w, -- 1053
				h * 0.18, -- 1053
				Color(8, 11, 18, veilA), -- 1053
				Color(8, 11, 18, 0) -- 1053
			) -- 1053
			local cuffX = -56 + ext * (w * 0.42 + 56) -- 1055
			local cuffY = h * 0.44 + math.sin(self.animTime * 2.2) * 2 -- 1056
			____exports.drawPatchedCuff( -- 1057
				uiDraw, -- 1057
				uiGlow, -- 1057
				{ -- 1057
					wristX = cuffX, -- 1058
					wristY = cuffY, -- 1059
					angleRad = -0.05, -- 1060
					scale = 1.22, -- 1061
					pose = ext > 0.82 and "clasp" or "reach", -- 1062
					opacity = clamp01(0.32 + ext * 0.68), -- 1063
					stitchHighlight = 0.35 + 0.6 * ext, -- 1064
					uiArt = uiArt, -- 1065
					instanceKey = "g05_live_zhou_cuff", -- 1066
					layer = 4 -- 1067
				} -- 1067
			) -- 1067
			local childX = w * 0.66 - ext * (w * 0.13) -- 1070
			local childY = h * 0.41 + ext * 14 -- 1071
			drawChildHand( -- 1072
				uiDraw, -- 1073
				childX, -- 1074
				childY, -- 1075
				math.pi + 0.08, -- 1076
				1.2, -- 1077
				ext > 0.88 and "clasp" or "reach_up", -- 1078
				clamp01(0.25 + ext * 0.75), -- 1079
				true, -- 1080
				uiArt, -- 1081
				"g05_live_child_hand", -- 1082
				5 -- 1083
			) -- 1083
			local barW = 240 -- 1087
			local bx0 = w * 0.5 - barW * 0.5 -- 1088
			local by0 = 18 -- 1089
			uiInkDraw:drawSegment( -- 1090
				Vec2(bx0, by0), -- 1090
				Vec2(bx0 + barW, by0), -- 1090
				1.2, -- 1090
				toColor(PALETTE.silkDim, 110) -- 1090
			) -- 1090
			uiInkDraw:drawSegment( -- 1091
				Vec2(bx0, by0), -- 1091
				Vec2(bx0 + barW * ext, by0), -- 1091
				2.4, -- 1091
				toColor(PALETTE.amberCore, 230) -- 1091
			) -- 1091
		else -- 1091
			local peekPulse = 0.5 + 0.5 * math.sin(self.animTime * 2.4) -- 1093
			____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1094
				wristX = -120 + peekPulse * 18, -- 1095
				wristY = h * 0.44, -- 1096
				angleRad = -0.04, -- 1097
				scale = 1.16, -- 1098
				pose = "open", -- 1099
				opacity = 0.42 + 0.24 * peekPulse, -- 1100
				stitchHighlight = 0.35 * peekPulse, -- 1101
				uiArt = uiArt, -- 1102
				instanceKey = "g05_live_zhou_cuff", -- 1103
				layer = 4 -- 1104
			}) -- 1104
		end -- 1104
		do -- 1104
			drawInteractionDiamond( -- 1109
				uiInkDraw, -- 1109
				w * 0.5 - 124, -- 1109
				h - 26, -- 1109
				true, -- 1109
				0.95 -- 1109
			) -- 1109
			drawSilkVeil( -- 1110
				uiDraw, -- 1110
				uiArt, -- 1110
				"g05_assist_veil", -- 1110
				w * 0.5, -- 1110
				h - 26, -- 1110
				280, -- 1110
				28, -- 1110
				PALETTE.inkWash, -- 1110
				0.72, -- 1110
				7 -- 1110
			) -- 1110
			ctx.texts:put( -- 1111
				"xs", -- 1112
				getActiveTarget():adaptHintSentence((ctx.p.handArmed or view.isRehearsal) and "按住 E 牵住伸来的袖口" or "松开再按住 E 牵手", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1113
				w * 0.5, -- 1115
				h - 26, -- 1116
				toColor(PALETTE.amberCore), -- 1117
				0.5, -- 1118
				0.5, -- 1119
				"Center", -- 1120
				1.2, -- 1121
				0.9, -- 1122
				0.08 -- 1123
			) -- 1123
		end -- 1123
		return -- 1126
	end -- 1126
	local t = self.g05ReunionElapsed -- 1130
	local claspPull = smoothstep(0, 0.35, t) -- 1131
	local tilt = smoothstep(G05_PIXEL_RETURN_START, G05_PIXEL_RETURN_END, t) -- 1132
	local armDropY = tilt * (h * 0.3) -- 1133
	local portraitAlpha = smoothstep(0.28, 0.85, t) -- 1136
	if portraitAlpha > 0.02 then -- 1136
		drawZhouShuReunionPortrait( -- 1138
			uiDraw, -- 1138
			uiInkDraw, -- 1138
			uiArt, -- 1138
			uiGlow, -- 1138
			w, -- 1138
			h, -- 1138
			(1 - portraitAlpha) * 28, -- 1138
			portraitAlpha -- 1138
		) -- 1138
	end -- 1138
	local claspFade = 1 - smoothstep(0.55, 1.08, t) -- 1142
	if claspFade > 0.02 then -- 1142
		____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1144
			wristX = w * 0.44, -- 1145
			wristY = h * 0.42 - armDropY, -- 1146
			angleRad = -0.05 + tilt * 0.22, -- 1147
			scale = 1.22, -- 1148
			pose = "clasp", -- 1149
			opacity = claspFade, -- 1150
			stitchHighlight = 0.72 * (1 - tilt * 0.5), -- 1151
			cuffPullBack = claspPull * 0.85, -- 1152
			warmth = tilt * 0.32, -- 1153
			uiArt = uiArt, -- 1154
			instanceKey = "g05_live_zhou_cuff", -- 1155
			layer = 4 -- 1156
		}) -- 1156
		drawChildHand( -- 1158
			uiDraw, -- 1159
			w * 0.56, -- 1160
			h * 0.4 - armDropY, -- 1161
			math.pi + 0.05 - tilt * 0.14, -- 1162
			1.2, -- 1163
			"clasp", -- 1164
			claspFade, -- 1165
			true, -- 1166
			uiArt, -- 1167
			"g05_live_child_hand", -- 1168
			5 -- 1169
		) -- 1169
	end -- 1169
	local barH = math.floor(h * 0.068 + 0.5) -- 1173
	if portraitAlpha > 0.05 then -- 1173
		uiInkDraw:drawRect( -- 1175
			Rect(0, 0, w, barH), -- 1175
			Color( -- 1175
				6, -- 1175
				8, -- 1175
				12, -- 1175
				math.floor(244 * portraitAlpha + 0.5) -- 1175
			) -- 1175
		) -- 1175
		uiInkDraw:drawRect( -- 1176
			Rect(0, h - barH, w, barH), -- 1176
			Color( -- 1176
				6, -- 1176
				8, -- 1176
				12, -- 1176
				math.floor(244 * portraitAlpha + 0.5) -- 1176
			) -- 1176
		) -- 1176
	end -- 1176
	local lineAlpha = smoothstep(0.75, 0.98, t) -- 1180
	if lineAlpha > 0.02 then -- 1180
		drawSilkVeil( -- 1182
			uiDraw, -- 1182
			uiArt, -- 1182
			"g05_line_veil", -- 1182
			w * 0.5, -- 1182
			42, -- 1182
			420, -- 1182
			44, -- 1182
			PALETTE.inkWash, -- 1182
			0.86 * lineAlpha, -- 1182
			7 -- 1182
		) -- 1182
		drawHairline( -- 1183
			uiInkDraw, -- 1183
			uiArt, -- 1183
			"g05_line_bar", -- 1183
			w * 0.5, -- 1183
			62, -- 1183
			260, -- 1183
			PALETTE.amber, -- 1183
			0.58 * lineAlpha, -- 1183
			true, -- 1183
			8 -- 1183
		) -- 1183
		ctx.texts:put( -- 1184
			"sm", -- 1184
			LINE_G05, -- 1184
			w * 0.5, -- 1184
			42, -- 1184
			toColor(PALETTE.textBright), -- 1184
			0.5, -- 1184
			0.5, -- 1184
			"Center", -- 1184
			2.2, -- 1184
			lineAlpha, -- 1184
			0.08 -- 1184
		) -- 1184
	end -- 1184
end -- 1035
function CuffShotsPlugin.prototype.renderG05RehearsalShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, t) -- 1189
	local holdExt = smoothstep(0.55, 1.45, t) -- 1199
	local tilt = smoothstep(1.55, 2.55, t) -- 1200
	local claspPull = smoothstep(1.4, 1.75, t) -- 1201
	local armDropY = tilt * (h * 0.28) -- 1202
	local barH = math.floor(h * 0.072 + 0.5) -- 1203
	uiDraw:drawRect( -- 1205
		Rect(0, 0, w, h), -- 1205
		Color(7, 9, 14, 248) -- 1205
	) -- 1205
	local bgTop = lerpRGBA( -- 1206
		rgba(16, 24, 36, 250), -- 1206
		rgba(20, 26, 36, 250), -- 1206
		tilt -- 1206
	) -- 1206
	local bgBot = lerpRGBA( -- 1207
		rgba(10, 15, 24, 250), -- 1207
		rgba(14, 18, 26, 250), -- 1207
		tilt -- 1207
	) -- 1207
	fillVGradRect( -- 1208
		uiDraw, -- 1208
		0, -- 1208
		barH, -- 1208
		w, -- 1208
		h - barH * 2, -- 1208
		toColor(bgBot), -- 1208
		toColor(bgTop) -- 1208
	) -- 1208
	if tilt > 0.04 then -- 1208
		drawZhouShuReunionPortrait( -- 1211
			uiDraw, -- 1211
			uiInkDraw, -- 1211
			uiArt, -- 1211
			uiGlow, -- 1211
			w, -- 1211
			h, -- 1211
			(1 - tilt) * 28, -- 1211
			tilt -- 1211
		) -- 1211
	end -- 1211
	local handFade = 1 - smoothstep(1.75, 2.38, t) -- 1214
	if handFade > 0.02 then -- 1214
		____exports.drawPatchedCuff( -- 1216
			uiDraw, -- 1216
			uiGlow, -- 1216
			{ -- 1216
				wristX = w * 0.06 + holdExt * (w * 0.38), -- 1217
				wristY = h * 0.48 - armDropY, -- 1218
				angleRad = -0.05 + tilt * 0.2, -- 1219
				scale = 1.24, -- 1220
				pose = t >= 1.4 and "clasp" or "reach", -- 1221
				opacity = clamp01(0.28 + holdExt * 0.72) * handFade, -- 1222
				stitchHighlight = 0.45 + 0.45 * holdExt * (1 - tilt * 0.4), -- 1223
				cuffPullBack = claspPull * 0.85, -- 1224
				warmth = tilt * 0.32, -- 1225
				uiArt = uiArt, -- 1226
				instanceKey = "g05_reh_zhou_cuff", -- 1227
				layer = 4 -- 1228
			} -- 1228
		) -- 1228
		drawChildHand( -- 1230
			uiDraw, -- 1231
			w * 0.68 - holdExt * (w * 0.12), -- 1232
			h * 0.44 - armDropY, -- 1233
			math.pi + 0.06, -- 1234
			1.22, -- 1235
			t >= 1.4 and "clasp" or "reach_up", -- 1236
			clamp01(0.35 + holdExt * 0.65) * handFade, -- 1237
			true, -- 1238
			uiArt, -- 1239
			"g05_reh_child_hand", -- 1240
			5 -- 1241
		) -- 1241
	end -- 1241
	uiInkDraw:drawRect( -- 1245
		Rect(0, 0, w, barH), -- 1245
		Color(6, 8, 12, 246) -- 1245
	) -- 1245
	uiInkDraw:drawRect( -- 1246
		Rect(0, h - barH, w, barH), -- 1246
		Color(6, 8, 12, 246) -- 1246
	) -- 1246
	uiInkDraw:drawSegment( -- 1247
		Vec2(0, barH), -- 1247
		Vec2(w, barH), -- 1247
		0.9, -- 1247
		toColor(PALETTE.silkDim, 86) -- 1247
	) -- 1247
	uiInkDraw:drawSegment( -- 1248
		Vec2(0, h - barH), -- 1248
		Vec2(w, h - barH), -- 1248
		0.9, -- 1248
		toColor(PALETTE.silkDim, 86) -- 1248
	) -- 1248
	local lineAlpha = smoothstep(2.35, 2.65, t) -- 1250
	if lineAlpha > 0.02 then -- 1250
		drawSilkVeil( -- 1252
			uiDraw, -- 1252
			uiArt, -- 1252
			"g05_reh_veil", -- 1252
			w * 0.5, -- 1252
			42, -- 1252
			420, -- 1252
			44, -- 1252
			PALETTE.inkWash, -- 1252
			0.86 * lineAlpha, -- 1252
			7 -- 1252
		) -- 1252
		drawHairline( -- 1253
			uiInkDraw, -- 1253
			uiArt, -- 1253
			"g05_reh_bar", -- 1253
			w * 0.5, -- 1253
			62, -- 1253
			260, -- 1253
			PALETTE.amber, -- 1253
			0.58 * lineAlpha, -- 1253
			true, -- 1253
			8 -- 1253
		) -- 1253
		ctx.texts:put( -- 1254
			"sm", -- 1254
			LINE_G05, -- 1254
			w * 0.5, -- 1254
			42, -- 1254
			toColor(PALETTE.textBright), -- 1254
			0.5, -- 1254
			0.5, -- 1254
			"Center", -- 1254
			2.2, -- 1254
			lineAlpha, -- 1254
			0.08 -- 1254
		) -- 1254
	end -- 1254
end -- 1189
function ____exports.createCuffShotsPlugin() -- 1259
	return __TS__New(____exports.CuffShotsPlugin) -- 1260
end -- 1259
--- 供 M1 合流接线与本地验收脚本使用的一键注册辅助：
-- M1 在 frontend.ts 仅需调用 registerFe01Plugins(this)（不修改热点文件大块代码）。
function ____exports.registerFe01Plugins(fe) -- 1267
	local gateTransition = createGateTransitionPlugin() -- 1271
	local cuffShots = ____exports.createCuffShotsPlugin() -- 1272
	fe:registerPlugin(gateTransition) -- 1273
	fe:registerPlugin(cuffShots) -- 1274
	return {gateTransition = gateTransition, cuffShots = cuffShots} -- 1275
end -- 1267
return ____exports -- 1267