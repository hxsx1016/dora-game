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
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 22
local PROLOGUE_GIVE_TICKS = ____play.PROLOGUE_GIVE_TICKS -- 22
local ____dialogues = require("Script.watch.dialogues") -- 23
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 23
local ____narrative = require("Script.watch.fe.ui.narrative") -- 27
local drawCinematicDialoguePanel = ____narrative.drawCinematicDialoguePanel -- 27
local ____text_layout = require("Script.watch.fe.ui.text_layout") -- 28
local wrapBlock = ____text_layout.wrapBlock -- 28
local ____target = require("Script.watch.target") -- 29
local getActiveTarget = ____target.getActiveTarget -- 29
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 31
local G05_PIXEL_RETURN_END = ____gate_transition.G05_PIXEL_RETURN_END -- 32
local G05_PIXEL_RETURN_START = ____gate_transition.G05_PIXEL_RETURN_START -- 33
local createGateTransitionPlugin = ____gate_transition.createGateTransitionPlugin -- 35
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 37
local clamp01 = ____lowpoly.clamp01 -- 37
local smoothstep = ____lowpoly.smoothstep -- 37
local ____theme = require("Script.watch.fe.theme") -- 38
local PALETTE = ____theme.PALETTE -- 39
local drawHairline = ____theme.drawHairline -- 41
local drawSilkVeil = ____theme.drawSilkVeil -- 42
local fillRadialGlow = ____theme.fillRadialGlow -- 43
local fillVGradRect = ____theme.fillVGradRect -- 44
local lerpRGBA = ____theme.lerpRGBA -- 45
local rgba = ____theme.rgba -- 46
local toColor = ____theme.toColor -- 47
local GATE_AUDIO_ROOT = "assets/audio/gate/" -- 92
local LINE_P05 = "小满，慢慢数到二十。哥要是还没出来，你就往北塔走。" -- 93
local LINE_P05_KNOCK = "到了北塔敲两下门，把布袋里的铜腰牌和字条递进去。" -- 94
local LINE_G05 = "我们走吧。" -- 95
--- 统一明初守卒补线青布袖口色板（与《明朝全局美术设定》完全一致，灰度亮度差 > 60%）
____exports.CUFF_PALETTE = { -- 98
	indigoBase = rgba(34, 52, 74, 255), -- 99
	indigoShadow = rgba(18, 28, 42, 255), -- 100
	indigoFold = rgba(54, 78, 104, 255), -- 101
	patchDark = rgba(24, 38, 56, 255), -- 102
	hemEdge = rgba(68, 92, 118, 255), -- 103
	armWrapLinen = rgba(154, 142, 120, 255), -- 104
	armWrapShadow = rgba(102, 92, 78, 255), -- 105
	stitchThread = rgba(232, 224, 204, 255), -- 107
	stitchPinhole = rgba(14, 19, 28, 255), -- 108
	skinBase = rgba(188, 146, 116, 255), -- 109
	skinShadow = rgba(138, 102, 78, 255), -- 110
	skinLight = rgba(216, 178, 148, 255), -- 111
	childSkin = rgba(226, 196, 170, 255), -- 112
	childSkinShadow = rgba(176, 144, 120, 255), -- 113
	childSleeve = rgba(164, 142, 114, 255), -- 114
	childCord = rgba(168, 56, 52, 255) -- 115
} -- 115
local function rotPt(ox, oy, lx, ly, cosA, sinA, scale) -- 118
	local sx = lx * scale -- 119
	local sy = ly * scale -- 120
	return Vec2(ox + sx * cosA - sy * sinA, oy + sx * sinA + sy * cosA) -- 121
end -- 118
local function tinted(base, warmth, opacity) -- 124
	local warmTarget = rgba( -- 125
		math.min(255, base.r + 22), -- 126
		math.min(255, base.g + 12), -- 127
		math.max(0, base.b - 10), -- 128
		base.a -- 129
	) -- 129
	local mixed = lerpRGBA( -- 131
		base, -- 131
		warmTarget, -- 131
		clamp01(warmth) -- 131
	) -- 131
	return toColor( -- 132
		mixed, -- 132
		math.floor(mixed.a * clamp01(opacity) + 0.5) -- 132
	) -- 132
end -- 124
--- 统一「补过一道浅线的青布袖口」视觉组件：
-- P03 擦碎瓷、P05 城门拉袖、G05 风台重逢 与 Wave 2 E02 博物馆回柜四镜严格共用本函数。
function ____exports.drawPatchedCuff(draw, glow, opts) -- 139
	local op = clamp01(opts.opacity or 1) -- 144
	if op <= 0.01 then -- 144
		return -- 146
	end -- 146
	local ox = opts.wristX -- 148
	local oy = opts.wristY -- 149
	local s = math.max(0.2, opts.scale) -- 150
	local cosA = math.cos(opts.angleRad) -- 151
	local sinA = math.sin(opts.angleRad) -- 152
	local w = clamp01(opts.warmth or 0) -- 153
	local pull = clamp01(opts.cuffPullBack or 0) * 28 -- 154
	local function pt(lx, ly) -- 155
		return rotPt( -- 155
			ox, -- 155
			oy, -- 155
			lx, -- 155
			ly, -- 155
			cosA, -- 155
			sinA, -- 155
			s -- 155
		) -- 155
	end -- 155
	local hl = clamp01(opts.stitchHighlight or 0.25) -- 156
	if opts.uiArt ~= nil then -- 156
		local framePath = (opts.pose == "clasp" or opts.pose == "pinch") and "assets/art/cutscene_cuff_rig.clip|cuff_zhou_clasp" or "assets/art/cutscene_cuff_rig.clip|cuff_zhou_open" -- 160
		local key = opts.instanceKey or "patched_cuff_zhou" -- 163
		local spriteW = 368 * s -- 164
		local spriteH = 166 * s -- 165
		local anchorOffset = pull * 0.55 -- 166
		local placedPos = pt(-anchorOffset, 0) -- 167
		local tintCol = tinted( -- 168
			rgba(232, 238, 246, 255), -- 168
			w * 0.72, -- 168
			1 -- 168
		) -- 168
		if opts.uiArt:tryPlacePath( -- 168
			framePath, -- 169
			key, -- 169
			placedPos.x, -- 169
			placedPos.y, -- 169
			spriteW, -- 169
			spriteH, -- 169
			{ -- 169
				anchorX = 0.57, -- 170
				anchorY = 0.5, -- 171
				angle = -(opts.angleRad * 180) / math.pi, -- 172
				color = tintCol, -- 173
				opacity = op, -- 174
				smooth = true, -- 175
				layer = opts.layer or 4 -- 176
			} -- 176
		) then -- 176
			if hl > 0.08 then -- 176
				local stitchPos = pt(-58 - anchorOffset, -6) -- 179
				fillRadialGlow( -- 180
					glow, -- 181
					stitchPos.x, -- 182
					stitchPos.y, -- 183
					36 * s, -- 184
					22 * s, -- 185
					toColor( -- 186
						____exports.CUFF_PALETTE.stitchThread, -- 186
						math.floor(52 * hl * op + 0.5) -- 186
					), -- 186
					toColor(____exports.CUFF_PALETTE.stitchThread, 0), -- 187
					12 -- 188
				) -- 188
			end -- 188
			return -- 191
		end -- 191
	end -- 191
	local cuffFront = 6 - pull -- 196
	draw:drawPolygon( -- 197
		{ -- 197
			pt(-250, -48), -- 198
			pt(cuffFront, -36), -- 199
			pt(cuffFront, 38), -- 200
			pt(-250, 52) -- 201
		}, -- 201
		tinted(____exports.CUFF_PALETTE.indigoBase, w, op), -- 202
		1.4, -- 202
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op) -- 202
	) -- 202
	draw:drawPolygon( -- 205
		{ -- 205
			pt(-250, -48), -- 206
			pt(cuffFront, -36), -- 207
			pt(cuffFront, -8), -- 208
			pt(-250, -14) -- 209
		}, -- 209
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op * 0.88) -- 210
	) -- 210
	draw:drawPolygon( -- 213
		{ -- 213
			pt(-230, 14), -- 214
			pt(cuffFront - 6, 10), -- 215
			pt(cuffFront - 4, 32), -- 216
			pt(-230, 40) -- 217
		}, -- 217
		tinted(____exports.CUFF_PALETTE.indigoFold, w, op * 0.52) -- 218
	) -- 218
	draw:drawSegment( -- 219
		pt(-185, 16), -- 219
		pt(cuffFront - 18, 12), -- 219
		1.2 * s, -- 219
		tinted(____exports.CUFF_PALETTE.hemEdge, w, op * 0.55) -- 219
	) -- 219
	draw:drawSegment( -- 220
		pt(-160, -10), -- 220
		pt(cuffFront - 26, -6), -- 220
		1.1 * s, -- 220
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op * 0.75) -- 220
	) -- 220
	draw:drawPolygon( -- 223
		{ -- 223
			pt(cuffFront - 8, -28), -- 224
			pt(cuffFront + 16, -24), -- 225
			pt(cuffFront + 16, 26), -- 226
			pt(cuffFront - 8, 28) -- 227
		}, -- 227
		tinted(____exports.CUFF_PALETTE.armWrapLinen, w, op), -- 228
		1, -- 228
		tinted(____exports.CUFF_PALETTE.armWrapShadow, w, op) -- 228
	) -- 228
	draw:drawSegment( -- 229
		pt(cuffFront + 3, -25), -- 229
		pt(cuffFront + 7, 25), -- 229
		1.3 * s, -- 229
		tinted(____exports.CUFF_PALETTE.armWrapShadow, w, op * 0.72) -- 229
	) -- 229
	draw:drawPolygon( -- 232
		{ -- 232
			pt(cuffFront - 16, -37), -- 233
			pt(cuffFront + 2, -36), -- 234
			pt(cuffFront + 2, 38), -- 235
			pt(cuffFront - 16, 39) -- 236
		}, -- 236
		tinted(____exports.CUFF_PALETTE.indigoBase, w, op), -- 237
		1.3, -- 237
		tinted(____exports.CUFF_PALETTE.hemEdge, w, op * 0.85) -- 237
	) -- 237
	local pX0 = cuffFront - 72 -- 240
	local pX1 = cuffFront - 18 -- 241
	local pY0 = -16 -- 242
	local pY1 = 22 -- 243
	draw:drawPolygon( -- 244
		{ -- 244
			pt(pX0, pY0), -- 245
			pt(pX1, pY0 + 3), -- 246
			pt(pX1 - 2, pY1), -- 247
			pt(pX0 + 3, pY1 - 2) -- 248
		}, -- 248
		tinted(____exports.CUFF_PALETTE.patchDark, w, op), -- 249
		1.1, -- 249
		tinted(____exports.CUFF_PALETTE.indigoShadow, w, op) -- 249
	) -- 249
	local seamStartX = pX0 + 6 -- 252
	local seamStartY = pY0 + 5 -- 253
	local seamEndX = pX1 - 7 -- 254
	local seamEndY = pY1 - 5 -- 255
	draw:drawSegment( -- 256
		pt(seamStartX, seamStartY), -- 257
		pt(seamEndX, seamEndY), -- 258
		1.5 * s, -- 259
		tinted(____exports.CUFF_PALETTE.stitchPinhole, w, op * 0.92) -- 260
	) -- 260
	local stitchCol = tinted(____exports.CUFF_PALETTE.stitchThread, w * 0.4, op) -- 263
	local pinCol = tinted(____exports.CUFF_PALETTE.stitchPinhole, w, op * 0.92) -- 264
	local stitches = 6 -- 265
	local k = 0 -- 266
	do -- 266
		k = 0 -- 267
		while k < stitches do -- 267
			local t = (k + 0.5) / stitches -- 268
			local mx = seamStartX + (seamEndX - seamStartX) * t -- 269
			local my = seamStartY + (seamEndY - seamStartY) * t -- 270
			local nx = -4.8 -- 271
			local ny = 6.2 -- 272
			local a = pt(mx - nx, my - ny) -- 273
			local b = pt(mx + nx, my + ny) -- 274
			draw:drawDot(a, 1.3 * s, pinCol) -- 275
			draw:drawDot(b, 1.3 * s, pinCol) -- 276
			draw:drawSegment(a, b, 2 * s, stitchCol) -- 277
			if hl > 0.05 then -- 277
				glow:drawSegment( -- 279
					a, -- 279
					b, -- 279
					2.4 * s, -- 279
					toColor( -- 279
						____exports.CUFF_PALETTE.stitchThread, -- 279
						math.floor(74 * hl * op + 0.5) -- 279
					) -- 279
				) -- 279
			end -- 279
			k = k + 1 -- 267
		end -- 267
	end -- 267
	local handBase = cuffFront + 14 -- 284
	local skinCol = tinted(____exports.CUFF_PALETTE.skinBase, w, op) -- 285
	local skinSh = tinted(____exports.CUFF_PALETTE.skinShadow, w, op) -- 286
	local skinHi = tinted(____exports.CUFF_PALETTE.skinLight, w, op * 0.85) -- 287
	if opts.pose == "wipe" then -- 287
		draw:drawPolygon( -- 291
			{ -- 291
				pt(handBase - 4, -20), -- 292
				pt(handBase + 46, -24), -- 293
				pt(handBase + 54, 4), -- 294
				pt(handBase + 38, 22), -- 295
				pt(handBase - 4, 20) -- 296
			}, -- 296
			skinCol, -- 297
			1.1, -- 297
			skinSh -- 297
		) -- 297
		draw:drawSegment( -- 298
			pt(handBase + 16, -2), -- 298
			pt(handBase + 52, -6), -- 298
			1.4 * s, -- 298
			skinSh -- 298
		) -- 298
		draw:drawSegment( -- 299
			pt(handBase + 14, 10), -- 299
			pt(handBase + 46, 8), -- 299
			1.4 * s, -- 299
			skinSh -- 299
		) -- 299
	elseif opts.pose == "pinch" then -- 299
		draw:drawPolygon( -- 302
			{ -- 302
				pt(handBase - 4, -22), -- 303
				pt(handBase + 44, -18), -- 304
				pt(handBase + 54, 6), -- 305
				pt(handBase + 28, 26), -- 306
				pt(handBase - 4, 22) -- 307
			}, -- 307
			skinCol, -- 308
			1.1, -- 308
			skinSh -- 308
		) -- 308
		draw:drawSegment( -- 309
			pt(handBase + 24, 16), -- 309
			pt(handBase + 52, 4), -- 309
			6.2 * s, -- 309
			skinHi -- 309
		) -- 309
		draw:drawSegment( -- 310
			pt(handBase + 30, -14), -- 310
			pt(handBase + 54, -4), -- 310
			5.6 * s, -- 310
			skinCol -- 310
		) -- 310
	elseif opts.pose == "clasp" then -- 310
		draw:drawPolygon( -- 313
			{ -- 313
				pt(handBase - 2, -22), -- 314
				pt(handBase + 52, -20), -- 315
				pt(handBase + 66, 2), -- 316
				pt(handBase + 44, 26), -- 317
				pt(handBase - 2, 22) -- 318
			}, -- 318
			skinCol, -- 319
			1.2, -- 319
			skinSh -- 319
		) -- 319
		draw:drawSegment( -- 320
			pt(handBase + 26, 20), -- 320
			pt(handBase + 58, 12), -- 320
			6.5 * s, -- 320
			skinHi -- 320
		) -- 320
		draw:drawSegment( -- 321
			pt(handBase + 46, -14), -- 321
			pt(handBase + 72, -10), -- 321
			5.2 * s, -- 321
			skinCol -- 321
		) -- 321
		draw:drawSegment( -- 322
			pt(handBase + 48, -2), -- 322
			pt(handBase + 76, 1), -- 322
			5.4 * s, -- 322
			skinCol -- 322
		) -- 322
	else -- 322
		local reachExt = opts.pose == "reach" and 10 or 0 -- 325
		draw:drawPolygon( -- 326
			{ -- 326
				pt(handBase - 4, -20), -- 327
				pt(handBase + 44 + reachExt, -18), -- 328
				pt(handBase + 56 + reachExt, 4), -- 329
				pt(handBase + 34 + reachExt * 0.5, 24), -- 330
				pt(handBase - 4, 20) -- 331
			}, -- 331
			skinCol, -- 332
			1.1, -- 332
			skinSh -- 332
		) -- 332
		draw:drawSegment( -- 334
			pt(handBase + 42 + reachExt, -14), -- 334
			pt(handBase + 74 + reachExt, -16), -- 334
			4.6 * s, -- 334
			skinCol -- 334
		) -- 334
		draw:drawSegment( -- 335
			pt(handBase + 46 + reachExt, -4), -- 335
			pt(handBase + 80 + reachExt, -3), -- 335
			4.8 * s, -- 335
			skinCol -- 335
		) -- 335
		draw:drawSegment( -- 336
			pt(handBase + 44 + reachExt, 6), -- 336
			pt(handBase + 76 + reachExt, 9), -- 336
			4.6 * s, -- 336
			skinCol -- 336
		) -- 336
		draw:drawSegment( -- 337
			pt(handBase + 26 + reachExt * 0.5, 18), -- 337
			pt(handBase + 56 + reachExt * 0.6, 28), -- 337
			5.2 * s, -- 337
			skinHi -- 337
		) -- 337
	end -- 337
end -- 139
--- 绘制小满伸出的小手（优先使用手绘 cutscene_cuff_rig.clip 幼童红袄手腕部件）
local function drawChildHand(draw, ox, oy, angleRad, scale, pose, opacity, withCompassCord, uiArt, instanceKey, layer) -- 342
	if withCompassCord == nil then -- 342
		withCompassCord = true -- 350
	end -- 350
	if instanceKey == nil then -- 350
		instanceKey = "cuff_child_hand" -- 352
	end -- 352
	if layer == nil then -- 352
		layer = 5 -- 353
	end -- 353
	local op = clamp01(opacity) -- 355
	if op <= 0.01 then -- 355
		return -- 357
	end -- 357
	local s = math.max(0.2, scale) -- 359
	if uiArt ~= nil then -- 359
		if pose == "two_fingers" then -- 359
			if uiArt:tryPlacePath( -- 359
				"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_peek", -- 363
				instanceKey .. "_peek", -- 364
				ox, -- 365
				oy, -- 366
				116 * s, -- 367
				134 * s, -- 368
				{ -- 369
					anchorX = 0.5, -- 370
					anchorY = 0.16, -- 371
					angle = 90, -- 372
					opacity = op, -- 373
					smooth = true, -- 374
					layer = layer -- 375
				} -- 375
			) then -- 375
				return -- 378
			end -- 378
		else -- 378
			local relDeg = -((angleRad - math.pi) * 180) / math.pi -- 381
			if uiArt:tryPlacePath( -- 381
				"assets/art/cutscene_cuff_rig.clip|cuff_xiaoman_reach", -- 383
				instanceKey .. "_reach", -- 384
				ox, -- 385
				oy, -- 386
				298 * s, -- 387
				132 * s, -- 388
				{ -- 389
					anchorX = 0.43, -- 390
					anchorY = 0.52, -- 391
					angle = relDeg, -- 392
					opacity = op, -- 393
					smooth = true, -- 394
					layer = layer -- 395
				} -- 395
			) then -- 395
				if withCompassCord then -- 395
					local cosA = math.cos(angleRad) -- 399
					local sinA = math.sin(angleRad) -- 400
					local p1 = rotPt( -- 401
						ox, -- 401
						oy, -- 401
						-12, -- 401
						-16, -- 401
						cosA, -- 401
						sinA, -- 401
						s -- 401
					) -- 401
					local p2 = rotPt( -- 402
						ox, -- 402
						oy, -- 402
						-6, -- 402
						16, -- 402
						cosA, -- 402
						sinA, -- 402
						s -- 402
					) -- 402
					draw:drawSegment( -- 403
						p1, -- 403
						p2, -- 403
						2.2 * s, -- 403
						toColor( -- 403
							____exports.CUFF_PALETTE.childCord, -- 403
							math.floor(165 * op + 0.5) -- 403
						) -- 403
					) -- 403
				end -- 403
				return -- 405
			end -- 405
		end -- 405
	end -- 405
	local cosA = math.cos(angleRad) -- 410
	local sinA = math.sin(angleRad) -- 411
	local function pt(lx, ly) -- 412
		return rotPt( -- 412
			ox, -- 412
			oy, -- 412
			lx, -- 412
			ly, -- 412
			cosA, -- 412
			sinA, -- 412
			s -- 412
		) -- 412
	end -- 412
	local skin = toColor( -- 413
		____exports.CUFF_PALETTE.childSkin, -- 413
		math.floor(255 * op + 0.5) -- 413
	) -- 413
	local sh = toColor( -- 414
		____exports.CUFF_PALETTE.childSkinShadow, -- 414
		math.floor(255 * op + 0.5) -- 414
	) -- 414
	local sleeve = toColor( -- 415
		____exports.CUFF_PALETTE.childSleeve, -- 415
		math.floor(255 * op + 0.5) -- 415
	) -- 415
	if pose == "two_fingers" then -- 415
		draw:drawSegment( -- 419
			pt(-18, -4), -- 419
			pt(18, -5), -- 419
			5 * s, -- 419
			skin -- 419
		) -- 419
		draw:drawSegment( -- 420
			pt(-16, 6), -- 420
			pt(22, 7), -- 420
			5 * s, -- 420
			skin -- 420
		) -- 420
		draw:drawDot( -- 421
			pt(18, -5), -- 421
			2.5 * s, -- 421
			sh -- 421
		) -- 421
		draw:drawDot( -- 422
			pt(22, 7), -- 422
			2.5 * s, -- 422
			sh -- 422
		) -- 422
		return -- 423
	end -- 423
	draw:drawPolygon( -- 427
		{ -- 427
			pt(-135, -24), -- 428
			pt(-6, -18), -- 429
			pt(-6, 18), -- 430
			pt(-135, 26) -- 431
		}, -- 431
		sleeve, -- 432
		1.1, -- 432
		sh -- 432
	) -- 432
	if withCompassCord then -- 432
		draw:drawSegment( -- 436
			pt(-10, -18), -- 436
			pt(-4, 18), -- 436
			2.6 * s, -- 436
			toColor( -- 436
				____exports.CUFF_PALETTE.childCord, -- 436
				math.floor(235 * op + 0.5) -- 436
			) -- 436
		) -- 436
		draw:drawSegment( -- 437
			pt(-4, -18), -- 437
			pt(2, 18), -- 437
			2.2 * s, -- 437
			toColor( -- 437
				____exports.CUFF_PALETTE.childCord, -- 437
				math.floor(200 * op + 0.5) -- 437
			) -- 437
		) -- 437
	end -- 437
	draw:drawPolygon( -- 441
		{ -- 441
			pt(-4, -15), -- 442
			pt(28, -14), -- 443
			pt(34, 2), -- 444
			pt(22, 17), -- 445
			pt(-4, 15) -- 446
		}, -- 446
		skin, -- 447
		1, -- 447
		sh -- 447
	) -- 447
	if pose == "clutch" or pose == "clasp" then -- 447
		draw:drawSegment( -- 451
			pt(24, -11), -- 451
			pt(44, -6), -- 451
			4 * s, -- 451
			skin -- 451
		) -- 451
		draw:drawSegment( -- 452
			pt(26, -2), -- 452
			pt(47, 2), -- 452
			4.2 * s, -- 452
			skin -- 452
		) -- 452
		draw:drawSegment( -- 453
			pt(24, 6), -- 453
			pt(43, 9), -- 453
			4 * s, -- 453
			skin -- 453
		) -- 453
		draw:drawSegment( -- 454
			pt(16, 14), -- 454
			pt(34, 16), -- 454
			4.2 * s, -- 454
			skin -- 454
		) -- 454
	else -- 454
		draw:drawSegment( -- 457
			pt(26, -12), -- 457
			pt(52, -16), -- 457
			3.6 * s, -- 457
			skin -- 457
		) -- 457
		draw:drawSegment( -- 458
			pt(29, -4), -- 458
			pt(57, -5), -- 458
			3.8 * s, -- 458
			skin -- 458
		) -- 458
		draw:drawSegment( -- 459
			pt(28, 4), -- 459
			pt(54, 7), -- 459
			3.6 * s, -- 459
			skin -- 459
		) -- 459
		draw:drawSegment( -- 460
			pt(24, 11), -- 460
			pt(46, 17), -- 460
			3.4 * s, -- 460
			skin -- 460
		) -- 460
		draw:drawSegment( -- 461
			pt(14, 15), -- 461
			pt(34, 26), -- 461
			4 * s, -- 461
			skin -- 461
		) -- 461
	end -- 461
end -- 342
--- 仅在 G05 重逢抬镜后绘制全幅冷月蹲姿周戍重逢插画（去生硬小弹窗框，自然融于全屏遮幅）
local function drawZhouShuReunionPortrait(draw, _inkDraw, art, glow, w, h, tiltOffsetY, alpha) -- 466
	local a = clamp01(alpha) -- 476
	if a <= 0.01 then -- 476
		return -- 478
	end -- 478
	local barH = math.floor(h * 0.068 + 0.5) -- 480
	local viewH = math.max(120, h - barH * 2) -- 481
	local scaleCover = math.max(w / 960, (viewH + 40) / 540) -- 482
	local imgW = 960 * scaleCover -- 483
	local imgH = 540 * scaleCover -- 484
	local cy = h * 0.5 - tiltOffsetY -- 485
	local placed = art:tryPlacePath( -- 487
		"assets/art/cg_g05_reunion.png", -- 488
		"g05_zhoushu_reunion_cg", -- 489
		w * 0.5, -- 490
		cy, -- 491
		imgW, -- 492
		imgH, -- 493
		{ -- 494
			anchorX = 0.5, -- 495
			anchorY = 0.5, -- 496
			opacity = a, -- 497
			smooth = true, -- 498
			layer = 1 -- 499
		} -- 499
	) -- 499
	if not placed then -- 499
		fillVGradRect( -- 503
			draw, -- 504
			0, -- 505
			barH, -- 506
			w, -- 507
			viewH, -- 508
			Color( -- 509
				10, -- 509
				15, -- 509
				24, -- 509
				math.floor(230 * a + 0.5) -- 509
			), -- 509
			Color( -- 510
				22, -- 510
				34, -- 510
				52, -- 510
				math.floor(238 * a + 0.5) -- 510
			) -- 510
		) -- 510
		art:tryPlace( -- 512
			"soldier_offer", -- 513
			"g05_zhoushu_closeup", -- 514
			w * 0.58, -- 515
			barH + 20, -- 516
			190, -- 517
			260, -- 518
			{opacity = a, layer = 2} -- 519
		) -- 519
	end -- 519
	fillVGradRect( -- 523
		draw, -- 523
		0, -- 523
		barH, -- 523
		w, -- 523
		72, -- 523
		Color( -- 523
			6, -- 523
			9, -- 523
			14, -- 523
			math.floor(145 * a + 0.5) -- 523
		), -- 523
		Color(6, 9, 14, 0) -- 523
	) -- 523
	fillVGradRect( -- 524
		draw, -- 524
		0, -- 524
		h - barH - 64, -- 524
		w, -- 524
		64, -- 524
		Color(6, 9, 14, 0), -- 524
		Color( -- 524
			6, -- 524
			9, -- 524
			14, -- 524
			math.floor(135 * a + 0.5) -- 524
		) -- 524
	) -- 524
	fillRadialGlow( -- 525
		glow, -- 525
		w * 0.54, -- 525
		h * 0.58, -- 525
		w * 0.34, -- 525
		h * 0.34, -- 525
		Color( -- 525
			196, -- 525
			214, -- 525
			232, -- 525
			math.floor(32 * a + 0.5) -- 525
		), -- 525
		Color(110, 142, 174, 0), -- 525
		16 -- 525
	) -- 525
end -- 466
____exports.CuffShotsPlugin = __TS__Class() -- 528
local CuffShotsPlugin = ____exports.CuffShotsPlugin -- 528
CuffShotsPlugin.name = "CuffShotsPlugin" -- 528
function CuffShotsPlugin.prototype.____constructor(self) -- 528
	self.id = "fe-01-cuff-shots" -- 529
	self.animTime = 0 -- 531
	self.prevPhase = "" -- 532
	self.activeShot = "" -- 533
	self.rehearsalShot = "" -- 536
	self.rehearsalTime = 0 -- 537
	self.rehearsalDuration = 3 -- 538
	self.rehearsalAutoAdvance = true -- 539
	self.p03Progress = 0 -- 542
	self.p05Progress = 0 -- 543
	self.p05ExitTimer = -1 -- 544
	self.g05SleeveExtend = 0 -- 545
	self.g05ReunionElapsed = 0 -- 546
	self.g05LineTriggered = false -- 547
	self.g05AbortVisualCount = 0 -- 548
	self.lastReleasedAbortCount = 0 -- 549
end -- 528
function CuffShotsPlugin.prototype.onBindPlay(self, p, _view) -- 551
	self.animTime = 0 -- 552
	self.prevPhase = p.phase -- 553
	self.activeShot = "" -- 554
	self.p03Progress = 0 -- 555
	self.p05Progress = 0 -- 556
	self.p05ExitTimer = -1 -- 557
	self.g05SleeveExtend = 0 -- 558
	self.g05ReunionElapsed = 0 -- 559
	self.g05LineTriggered = false -- 560
	self.g05AbortVisualCount = 0 -- 561
	self.lastReleasedAbortCount = 0 -- 562
end -- 551
function CuffShotsPlugin.prototype.rehearseShot(self, shot, fixedTime) -- 570
	self.rehearsalShot = shot -- 571
	if shot == "" then -- 571
		self.rehearsalTime = 0 -- 573
		self.rehearsalAutoAdvance = true -- 574
		return -- 575
	end -- 575
	self.rehearsalDuration = shot == "P03" and 3 or 4 -- 577
	if fixedTime ~= nil then -- 577
		self.rehearsalTime = math.max( -- 579
			0, -- 579
			math.min(self.rehearsalDuration, fixedTime) -- 579
		) -- 579
		self.rehearsalAutoAdvance = false -- 580
	else -- 580
		self.rehearsalTime = 0 -- 582
		self.rehearsalAutoAdvance = true -- 583
	end -- 583
end -- 570
function CuffShotsPlugin.prototype.stopRehearsalShot(self) -- 587
	self:rehearseShot("") -- 588
end -- 587
function CuffShotsPlugin.prototype.getDebugState(self) -- 591
	return { -- 592
		activeShot = self.activeShot, -- 593
		rehearsalShot = self.rehearsalShot, -- 594
		rehearsalTime = self.rehearsalTime, -- 595
		rehearsalDuration = self.rehearsalDuration, -- 596
		p03Progress = self.p03Progress, -- 597
		p05ExitTimer = self.p05ExitTimer, -- 598
		g05SleeveExtend = self.g05SleeveExtend, -- 599
		g05ReunionElapsed = self.g05ReunionElapsed, -- 600
		g05LineTriggered = self.g05LineTriggered, -- 601
		g05AbortVisualCount = self.g05AbortVisualCount -- 602
	} -- 602
end -- 591
function CuffShotsPlugin.prototype.update(self, ctx) -- 606
	local p = ctx.p -- 607
	local view = ctx.view -- 608
	local dt = ctx.paused and 0 or ctx.worldDt -- 609
	self.animTime = self.animTime + dt -- 610
	if self.rehearsalShot ~= "" then -- 610
		self.activeShot = self.rehearsalShot -- 614
		if self.rehearsalAutoAdvance and dt > 0 then -- 614
			self.rehearsalTime = math.min(self.rehearsalDuration, self.rehearsalTime + dt) -- 616
		end -- 616
		if not ctx.paused then -- 616
			self:triggerRehearsalAudio(ctx) -- 619
		end -- 619
		self.prevPhase = p.phase -- 621
		return -- 622
	end -- 622
	self.activeShot = "" -- 625
	if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-give" then -- 625
		self.activeShot = "P03" -- 629
		self.p03Progress = clamp01(p.phaseTick / PROLOGUE_GIVE_TICKS) -- 630
		if not ctx.paused and self.p03Progress >= 0.18 then -- 630
			ctx.audio:playOnce( -- 632
				"cuff:p03:wipe:" .. tostring(ctx.events.roomSessionId), -- 633
				"sfx", -- 634
				GATE_AUDIO_ROOT .. "cloth_wipe_wood.ogg", -- 635
				0.86, -- 636
				"cuff:p03:cloth_wipe_wood", -- 637
				p.ticks -- 638
			) -- 638
		end -- 638
		if not ctx.paused and self.p03Progress >= 0.62 then -- 638
			ctx.audio:playOnce( -- 642
				"cuff:p03:compass:" .. tostring(ctx.events.roomSessionId), -- 643
				"sfx", -- 644
				"assets/audio/interact/compass_handover.ogg", -- 645
				0.82, -- 646
				"cuff:p03:compass_handover", -- 647
				p.ticks -- 648
			) -- 648
		end -- 648
		self.prevPhase = p.phase -- 651
		return -- 652
	else -- 652
		self.p03Progress = 0 -- 654
	end -- 654
	if (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-farewell" then -- 654
		self.activeShot = "P05" -- 659
		self.p05Progress = clamp01(p.phaseTick / GATE_FAREWELL_TICKS) -- 660
		self.p05ExitTimer = p.phaseTick / 60 -- 661
		if not ctx.paused then -- 661
			if self.p05Progress >= 0.14 then -- 661
				ctx.audio:playOnce( -- 664
					"cuff:p05:line:" .. tostring(ctx.events.roomSessionId), -- 665
					"voice", -- 666
					GATE_AUDIO_ROOT .. "line_farewell.ogg", -- 667
					0.88, -- 668
					"cuff:p05:line_farewell", -- 669
					p.ticks -- 670
				) -- 670
			end -- 670
			if self.p05Progress >= 0.7 then -- 670
				ctx.audio:playOnce( -- 674
					"cuff:p05:slam:" .. tostring(ctx.events.roomSessionId), -- 675
					"sfx", -- 676
					GATE_AUDIO_ROOT .. "gate_slam.ogg", -- 677
					0.92, -- 678
					"cuff:p05:gate_slam", -- 679
					p.ticks -- 680
				) -- 680
			end -- 680
		end -- 680
		self.prevPhase = p.phase -- 684
		return -- 685
	else -- 685
		self.p05Progress = 0 -- 687
		self.p05ExitTimer = -1 -- 688
	end -- 688
	local inGateReunion = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-wait" or p.phase == "gate-hand" or p.phase == "gate-count" and view.storyRoute == "soldier" and (view.gateReunion.active or view.gateReunion.completed)) -- 692
	if inGateReunion then -- 692
		self.activeShot = "G05" -- 700
		local gr = view.gateReunion -- 701
		local completed = p.phase == "gate-hand" or gr.completed -- 702
		if gr.releasedAbortCount > self.lastReleasedAbortCount then -- 702
			self.g05AbortVisualCount = self.g05AbortVisualCount + (gr.releasedAbortCount - self.lastReleasedAbortCount) -- 705
			self.lastReleasedAbortCount = gr.releasedAbortCount -- 706
			if not ctx.paused and view.isRehearsal then -- 706
				ctx.audio:playOnce( -- 708
					(("cuff:g05:release:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(gr.releasedAbortCount), -- 709
					"sfx", -- 710
					GATE_AUDIO_ROOT .. "reunion_release.ogg", -- 711
					0.72, -- 712
					"cuff:g05:reunion_release", -- 713
					p.ticks -- 714
				) -- 714
			end -- 714
		end -- 714
		if completed then -- 714
			self.g05SleeveExtend = 1 -- 720
			if dt > 0 then -- 720
				self.g05ReunionElapsed = self.g05ReunionElapsed + dt -- 722
			end -- 722
			if not ctx.paused and not self.g05LineTriggered then -- 722
				if view.isRehearsal then -- 722
					ctx.audio:playOnce( -- 726
						"cuff:g05:clasp:" .. tostring(ctx.events.roomSessionId), -- 727
						"sfx", -- 728
						GATE_AUDIO_ROOT .. "reunion_hold.ogg", -- 729
						0.88, -- 730
						"cuff:g05:hand_held", -- 731
						p.ticks -- 732
					) -- 732
				end -- 732
				if self.g05ReunionElapsed >= 0.8 or p.phase == "gate-hand" and p.phaseTick >= 42 then -- 732
					self.g05LineTriggered = true -- 736
					ctx.audio:playOnce( -- 737
						"cuff:g05:line:" .. tostring(ctx.events.roomSessionId), -- 738
						"voice", -- 739
						GATE_AUDIO_ROOT .. "line_reunion.ogg", -- 740
						0.94, -- 741
						"cuff:g05:line_reunion", -- 742
						p.ticks -- 743
					) -- 743
				end -- 743
			end -- 743
		else -- 743
			self.g05ReunionElapsed = 0 -- 748
			self.g05LineTriggered = false -- 749
			if gr.holding or gr.holdProgress > 0.001 then -- 749
				if gr.holdProgress >= self.g05SleeveExtend then -- 749
					self.g05SleeveExtend = gr.holdProgress -- 753
				elseif dt > 0 then -- 753
					self.g05SleeveExtend = math.max(gr.holdProgress, self.g05SleeveExtend - dt * 4) -- 755
				end -- 755
			elseif dt > 0 and self.g05SleeveExtend > 0 then -- 755
				self.g05SleeveExtend = math.max(0, self.g05SleeveExtend - dt * 2.8) -- 759
			end -- 759
		end -- 759
	else -- 759
		self.g05SleeveExtend = 0 -- 763
		self.g05ReunionElapsed = 0 -- 764
		self.g05LineTriggered = false -- 765
		self.lastReleasedAbortCount = view.gateReunion.releasedAbortCount -- 766
	end -- 766
	self.prevPhase = p.phase -- 769
end -- 606
function CuffShotsPlugin.prototype.triggerRehearsalAudio(self, ctx) -- 772
	local sid = ctx.events.roomSessionId -- 773
	local t = self.rehearsalTime -- 774
	if self.rehearsalShot == "P03" and t >= 0.85 then -- 774
		ctx.audio:playOnce( -- 776
			"reh:p03:wipe:" .. tostring(sid), -- 776
			"sfx", -- 776
			GATE_AUDIO_ROOT .. "cloth_wipe_wood.ogg", -- 776
			0.88, -- 776
			"cuff:p03:cloth_wipe_wood", -- 776
			ctx.p.ticks -- 776
		) -- 776
	elseif self.rehearsalShot == "P05" then -- 776
		if t >= 0.9 then -- 776
			ctx.audio:playOnce( -- 779
				"reh:p05:line:" .. tostring(sid), -- 779
				"voice", -- 779
				GATE_AUDIO_ROOT .. "line_farewell.ogg", -- 779
				0.9, -- 779
				"cuff:p05:line_farewell", -- 779
				ctx.p.ticks -- 779
			) -- 779
		end -- 779
		if t >= 2.75 then -- 779
			ctx.audio:playOnce( -- 782
				"reh:p05:slam:" .. tostring(sid), -- 782
				"sfx", -- 782
				GATE_AUDIO_ROOT .. "gate_slam.ogg", -- 782
				0.94, -- 782
				"cuff:p05:gate_slam", -- 782
				ctx.p.ticks -- 782
			) -- 782
			ctx.audio:playLoop( -- 783
				"reh_p05_water", -- 783
				"water", -- 783
				GATE_AUDIO_ROOT .. "water_moat_loop.ogg", -- 783
				0.42, -- 783
				ctx.p.ticks -- 783
			) -- 783
		end -- 783
	elseif self.rehearsalShot == "G05" then -- 783
		if t >= 0.05 then -- 783
			ctx.audio:playOnce( -- 787
				"reh:g05:knock1:" .. tostring(sid), -- 787
				"sfx", -- 787
				GATE_AUDIO_ROOT .. "knock_wall.ogg", -- 787
				0.88, -- 787
				"knock:gate:1", -- 787
				ctx.p.ticks -- 787
			) -- 787
		end -- 787
		if t >= 0.25 then -- 787
			ctx.audio:playOnce( -- 790
				"reh:g05:knock2:" .. tostring(sid), -- 790
				"sfx", -- 790
				GATE_AUDIO_ROOT .. "knock_wall.ogg", -- 790
				0.92, -- 790
				"knock:gate:2", -- 790
				ctx.p.ticks -- 790
			) -- 790
		end -- 790
		if t >= 1.55 then -- 790
			ctx.audio:playOnce( -- 793
				"reh:g05:clasp:" .. tostring(sid), -- 793
				"sfx", -- 793
				GATE_AUDIO_ROOT .. "reunion_hold.ogg", -- 793
				0.88, -- 793
				"cuff:g05:hand_held", -- 793
				ctx.p.ticks -- 793
			) -- 793
		end -- 793
		if t >= 2.35 then -- 793
			ctx.audio:playOnce( -- 796
				"reh:g05:line:" .. tostring(sid), -- 796
				"voice", -- 796
				GATE_AUDIO_ROOT .. "line_reunion.ogg", -- 796
				0.94, -- 796
				"cuff:g05:line_reunion", -- 796
				ctx.p.ticks -- 796
			) -- 796
		end -- 796
	end -- 796
end -- 772
function CuffShotsPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 801
	if self.activeShot == "" then -- 801
		return false -- 809
	end -- 809
	local w = ctx.uiW -- 811
	local h = ctx.uiH -- 812
	if self.activeShot == "P03" then -- 812
		local prog = self.rehearsalShot == "P03" and clamp01(self.rehearsalTime / self.rehearsalDuration) or self.p03Progress -- 815
		self:renderP03Shot( -- 818
			uiDraw, -- 818
			uiInkDraw, -- 818
			uiArt, -- 818
			uiGlow, -- 818
			ctx, -- 818
			w, -- 818
			h, -- 818
			prog -- 818
		) -- 818
		return true -- 819
	end -- 819
	if self.activeShot == "P05" then -- 819
		local prog = self.rehearsalShot == "P05" and clamp01(self.rehearsalTime / self.rehearsalDuration) or self.p05Progress -- 823
		self:renderP05FullShot( -- 826
			uiDraw, -- 826
			uiInkDraw, -- 826
			uiArt, -- 826
			uiGlow, -- 826
			ctx, -- 826
			w, -- 826
			h, -- 826
			prog -- 826
		) -- 826
		return true -- 827
	end -- 827
	if self.activeShot == "G05" then -- 827
		if self.rehearsalShot == "G05" then -- 827
			self:renderG05RehearsalShot( -- 832
				uiDraw, -- 832
				uiInkDraw, -- 832
				uiArt, -- 832
				uiGlow, -- 832
				ctx, -- 832
				w, -- 832
				h, -- 832
				self.rehearsalTime -- 832
			) -- 832
			return true -- 833
		end -- 833
		self:renderG05LiveShot( -- 835
			uiDraw, -- 835
			uiInkDraw, -- 835
			uiArt, -- 835
			uiGlow, -- 835
			ctx, -- 835
			w, -- 835
			h -- 835
		) -- 835
		return true -- 836
	end -- 836
	return false -- 839
end -- 801
function CuffShotsPlugin.prototype.renderP03Shot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, prog) -- 848
	local fade = smoothstep(0, 0.08, prog) * (1 - smoothstep(0.92, 1, prog)) -- 858
	local barH = math.floor(h * 0.075 + 0.5) -- 860
	local bx = 0 -- 861
	local by = barH -- 862
	local boxW = w -- 863
	local boxH = math.max(120, h - barH * 2) -- 864
	uiDraw:drawRect( -- 866
		Rect(0, 0, w, h), -- 866
		Color( -- 866
			7, -- 866
			9, -- 866
			14, -- 866
			math.floor(232 * fade + 0.5) -- 866
		) -- 866
	) -- 866
	fillVGradRect( -- 867
		uiDraw, -- 867
		bx, -- 867
		by, -- 867
		boxW, -- 867
		boxH, -- 867
		Color( -- 867
			12, -- 867
			11, -- 867
			15, -- 867
			math.floor(248 * fade + 0.5) -- 867
		), -- 867
		Color( -- 867
			22, -- 867
			22, -- 867
			28, -- 867
			math.floor(248 * fade + 0.5) -- 867
		) -- 867
	) -- 867
	local rimY = by + boxH * 0.36 -- 869
	uiArt:tryPlacePath( -- 870
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 870
		"p03_cabinet_rim_tex", -- 870
		w * 0.5, -- 870
		(by + rimY) * 0.5, -- 870
		w, -- 870
		math.max(12, rimY - by), -- 870
		{ -- 870
			color = Color(126, 104, 86, 255), -- 871
			opacity = 0.92 * fade, -- 872
			smooth = true, -- 873
			layer = 1 -- 874
		} -- 874
	) -- 874
	uiDraw:drawSegment( -- 876
		Vec2(bx, rimY), -- 876
		Vec2(bx + boxW, rimY), -- 876
		2.2, -- 876
		Color( -- 876
			142, -- 876
			114, -- 876
			88, -- 876
			math.floor(215 * fade + 0.5) -- 876
		) -- 876
	) -- 876
	local crackX = bx + boxW * 0.72 -- 878
	uiDraw:drawRect( -- 879
		Rect(crackX, rimY, boxW - (crackX - bx), by + boxH - rimY), -- 879
		Color( -- 879
			6, -- 879
			7, -- 879
			11, -- 879
			math.floor(248 * fade + 0.5) -- 879
		) -- 879
	) -- 879
	uiArt:tryPlacePath( -- 880
		"assets/art/tex_diorama_ming.clip|ming_timber", -- 880
		"p03_cabinet_door_tex", -- 880
		crackX + 40 + (boxW - (crackX + 40)) * 0.5, -- 880
		rimY + (by + boxH - rimY) * 0.5, -- 880
		math.max(12, boxW - (crackX + 40)), -- 880
		math.max(12, by + boxH - rimY), -- 880
		{ -- 880
			color = Color(96, 78, 62, 255), -- 881
			opacity = 0.98 * fade, -- 882
			smooth = true, -- 883
			layer = 5 -- 884
		} -- 884
	) -- 884
	fillRadialGlow( -- 886
		uiGlow, -- 886
		crackX - 18, -- 886
		rimY + 42, -- 886
		190, -- 886
		120, -- 886
		Color( -- 886
			166, -- 886
			192, -- 886
			218, -- 886
			math.floor(48 * fade + 0.5) -- 886
		), -- 886
		Color(64, 92, 124, 0), -- 886
		16 -- 886
	) -- 886
	local wipeT = smoothstep(0.3, 0.66, prog) -- 889
	local shardOffsets = {{ -- 890
		x = -72, -- 891
		y = 8, -- 891
		dx = 46, -- 891
		dy = -38, -- 891
		r = 9 -- 891
	}, { -- 891
		x = -34, -- 892
		y = 12, -- 892
		dx = 64, -- 892
		dy = -46, -- 892
		r = 7 -- 892
	}, { -- 892
		x = 4, -- 893
		y = 6, -- 893
		dx = 82, -- 893
		dy = -52, -- 893
		r = 10 -- 893
	}, { -- 893
		x = 32, -- 894
		y = 10, -- 894
		dx = 74, -- 894
		dy = -34, -- 894
		r = 6 -- 894
	}} -- 894
	local shardAlpha = fade * (1 - smoothstep(0.58, 0.74, prog)) -- 896
	if shardAlpha > 0.02 then -- 896
		local si = 0 -- 898
		do -- 898
			si = 0 -- 899
			while si < #shardOffsets do -- 899
				local sh = shardOffsets[si + 1] -- 900
				local sx = bx + boxW * 0.52 + sh.x + sh.dx * wipeT * wipeT -- 901
				local sy = rimY + sh.y + sh.dy * wipeT * wipeT -- 902
				uiInkDraw:drawPolygon( -- 903
					{ -- 903
						Vec2(sx - sh.r, sy - sh.r * 0.4), -- 904
						Vec2(sx + sh.r * 0.9, sy - sh.r * 0.6), -- 905
						Vec2(sx + sh.r * 0.2, sy + sh.r * 0.8) -- 906
					}, -- 906
					Color( -- 907
						212, -- 907
						218, -- 907
						224, -- 907
						math.floor(235 * shardAlpha + 0.5) -- 907
					), -- 907
					0.9, -- 907
					Color( -- 907
						92, -- 907
						108, -- 907
						126, -- 907
						math.floor(200 * shardAlpha + 0.5) -- 907
					) -- 907
				) -- 907
				si = si + 1 -- 899
			end -- 899
		end -- 899
	end -- 899
	local fingerEnter = smoothstep(0.04, 0.24, prog) -- 912
	local handOut = smoothstep(0.7, 0.9, prog) -- 913
	if handOut > 0.05 then -- 913
		drawChildHand( -- 915
			uiDraw, -- 916
			crackX + 34 - handOut * 78, -- 917
			rimY + 58, -- 918
			math.pi, -- 919
			1.18, -- 920
			"open_fingers", -- 921
			fade * handOut, -- 922
			false, -- 923
			uiArt, -- 924
			"p03_child_hand", -- 925
			4 -- 926
		) -- 926
	elseif fingerEnter > 0.02 then -- 926
		drawChildHand( -- 929
			uiDraw, -- 930
			crackX + 18 - fingerEnter * 26, -- 931
			rimY + 52, -- 932
			math.pi, -- 933
			1.16, -- 934
			"two_fingers", -- 935
			fade * fingerEnter, -- 936
			false, -- 937
			uiArt, -- 938
			"p03_child_peek", -- 939
			4 -- 940
		) -- 940
	end -- 940
	local sleeveEnter = smoothstep(0.22, 0.36, prog) -- 945
	if sleeveEnter > 0.01 then -- 945
		local reachT = smoothstep(0.66, 0.88, prog) -- 947
		local wx = w * 0.06 + sleeveEnter * (w * 0.14) + math.sin(wipeT * math.pi) * 92 + reachT * 84 -- 948
		local wy = rimY + 52 - math.sin(wipeT * math.pi) * 28 + reachT * 12 -- 949
		local ang = -0.14 * math.sin(wipeT * math.pi) + 0.04 * reachT -- 950
		local pose = reachT > 0.2 and "reach" or "wipe" -- 951
		____exports.drawPatchedCuff( -- 952
			uiDraw, -- 952
			uiGlow, -- 952
			{ -- 952
				wristX = wx, -- 953
				wristY = wy, -- 954
				angleRad = ang, -- 955
				scale = 1.48, -- 956
				pose = pose, -- 957
				opacity = fade * sleeveEnter, -- 958
				stitchHighlight = 0.35 + 0.35 * math.sin(wipeT * math.pi), -- 959
				warmth = 0.18, -- 960
				uiArt = uiArt, -- 961
				instanceKey = "p03_zhou_cuff", -- 962
				layer = 4 -- 963
			} -- 963
		) -- 963
	end -- 963
	local noteIn = smoothstep(0.3, 0.48, prog) -- 967
	local noteAlpha = fade * noteIn -- 968
	if noteAlpha > 0.02 then -- 968
		local cardW = 334 -- 970
		local cardH = 128 -- 971
		local cardCx = w * 0.69 -- 972
		local cardCy = by + boxH * 0.74 - (1 - noteIn) * 14 -- 973
		local lx = cardCx - cardW * 0.5 -- 974
		local cy0 = cardCy - cardH * 0.5 -- 975
		fillRadialGlow( -- 977
			uiGlow, -- 977
			cardCx, -- 977
			cardCy, -- 977
			200, -- 977
			96, -- 977
			Color( -- 977
				238, -- 977
				212, -- 977
				166, -- 977
				math.floor(44 * noteAlpha + 0.5) -- 977
			), -- 977
			Color(238, 212, 166, 0), -- 977
			14 -- 977
		) -- 977
		if not uiArt:tryPlace( -- 977
			"ink_song_paper", -- 978
			"p03_note_paper", -- 978
			cardCx, -- 978
			cardCy, -- 978
			cardW, -- 978
			cardH, -- 978
			{opacity = 0.96 * noteAlpha, layer = 6} -- 978
		) then -- 978
			uiDraw:drawRect( -- 979
				Rect(lx, cy0, cardW, cardH), -- 979
				toColor( -- 979
					PALETTE.xuanPaper, -- 979
					math.floor(244 * noteAlpha + 0.5) -- 979
				), -- 979
				1, -- 979
				toColor( -- 979
					PALETTE.rouge, -- 979
					math.floor(150 * noteAlpha + 0.5) -- 979
				) -- 979
			) -- 979
		end -- 979
		uiInkDraw:drawRect( -- 981
			Rect(lx + 8, cy0 + 8, cardW - 16, cardH - 16), -- 981
			Color(0, 0, 0, 0), -- 981
			0.9, -- 981
			toColor( -- 981
				PALETTE.rouge, -- 981
				math.floor(128 * noteAlpha + 0.5) -- 981
			) -- 981
		) -- 981
		uiInkDraw:drawRect( -- 982
			Rect(lx + 11, cy0 + 11, cardW - 22, cardH - 22), -- 982
			Color(0, 0, 0, 0), -- 982
			0.5, -- 982
			toColor( -- 982
				PALETTE.rouge, -- 982
				math.floor(64 * noteAlpha + 0.5) -- 982
			) -- 982
		) -- 982
		uiArt:tryPlacePath( -- 985
			"assets/art/sprites_fe.clip|tower_pouch_note", -- 985
			"p03_pouch_icon", -- 985
			lx + 46, -- 985
			cardCy + 12, -- 985
			54, -- 985
			42, -- 985
			{ -- 985
				anchorX = 0.5, -- 986
				anchorY = 0.5, -- 986
				preserveAspect = true, -- 986
				smooth = false, -- 986
				opacity = 0.98 * noteAlpha, -- 986
				layer = 7 -- 986
			} -- 986
		) -- 986
		uiArt:tryPlacePath( -- 988
			"assets/art/sprites.clip|compass", -- 988
			"p03_compass_icon", -- 988
			lx + 46, -- 988
			cardCy - 26, -- 988
			30, -- 988
			24, -- 988
			{ -- 988
				anchorX = 0.5, -- 989
				anchorY = 0.5, -- 989
				preserveAspect = true, -- 989
				smooth = false, -- 989
				opacity = 0.98 * noteAlpha, -- 989
				layer = 7 -- 989
			} -- 989
		) -- 989
		local tx = lx + 86 -- 993
		local note = wrapBlock(NEEDLE_NOTE_LINES[1], cardW - 86 - 18 - 6, 18, 0.8) -- 994
		ctx.texts:put( -- 995
			"xs", -- 995
			"红布袋 · 宁村所铜腰牌与手书", -- 995
			tx, -- 995
			cardCy + 34, -- 995
			toColor(PALETTE.rouge), -- 995
			0, -- 995
			0.5, -- 995
			"Left", -- 995
			1, -- 995
			0.92 * noteAlpha, -- 995
			0 -- 995
		) -- 995
		uiInkDraw:drawSegment( -- 996
			Vec2(tx, cardCy + 20), -- 996
			Vec2(lx + cardW - 18, cardCy + 20), -- 996
			0.75, -- 996
			toColor( -- 996
				PALETTE.rouge, -- 996
				math.floor(92 * noteAlpha + 0.5) -- 996
			) -- 996
		) -- 996
		local ni = 0 -- 997
		do -- 997
			ni = 0 -- 998
			while ni < #note.lines do -- 998
				ctx.texts:put( -- 999
					"sm", -- 999
					note.lines[ni + 1], -- 999
					tx, -- 999
					cardCy + 4 - ni * 24, -- 999
					toColor(PALETTE.xuanInk), -- 999
					0, -- 999
					0.5, -- 999
					"Left", -- 999
					0.8, -- 999
					0.98 * noteAlpha, -- 999
					0 -- 999
				) -- 999
				ni = ni + 1 -- 998
			end -- 998
		end -- 998
		ctx.texts:put( -- 1001
			"xs", -- 1001
			"—— " .. NEEDLE_NOTE_LINES[2], -- 1001
			lx + cardW - 20, -- 1001
			cardCy - 46, -- 1001
			toColor(PALETTE.xuanInkSub), -- 1001
			1, -- 1001
			0.5, -- 1001
			"Right", -- 1001
			1.4, -- 1001
			0.9 * noteAlpha, -- 1001
			0 -- 1001
		) -- 1001
	end -- 1001
	uiInkDraw:drawRect( -- 1005
		Rect(0, by, 14, boxH), -- 1005
		Color( -- 1005
			7, -- 1005
			9, -- 1005
			14, -- 1005
			math.floor(140 * fade + 0.5) -- 1005
		) -- 1005
	) -- 1005
	uiInkDraw:drawRect( -- 1008
		Rect(0, 0, w, barH), -- 1008
		Color( -- 1008
			6, -- 1008
			8, -- 1008
			12, -- 1008
			math.floor(245 * fade + 0.5) -- 1008
		) -- 1008
	) -- 1008
	uiInkDraw:drawRect( -- 1009
		Rect(0, h - barH, w, barH), -- 1009
		Color( -- 1009
			6, -- 1009
			8, -- 1009
			12, -- 1009
			math.floor(245 * fade + 0.5) -- 1009
		) -- 1009
	) -- 1009
	uiInkDraw:drawSegment( -- 1010
		Vec2(0, barH), -- 1010
		Vec2(w, barH), -- 1010
		0.9, -- 1010
		toColor( -- 1010
			PALETTE.silkDim, -- 1010
			math.floor(86 * fade + 0.5) -- 1010
		) -- 1010
	) -- 1010
	uiInkDraw:drawSegment( -- 1011
		Vec2(0, h - barH), -- 1011
		Vec2(w, h - barH), -- 1011
		0.9, -- 1011
		toColor( -- 1011
			PALETTE.silkDim, -- 1011
			math.floor(86 * fade + 0.5) -- 1011
		) -- 1011
	) -- 1011
	if self.rehearsalShot == "P03" then -- 1011
		local subText = prog < 0.68 and "青布袖口掠过柜沿，轻轻拂开了碎瓷。" or "别怕，哥来了。这是娘缝的红布袋，里头是爹的宁村所铜腰牌和写给北塔的字条，替我贴身揣紧。" -- 1013
		drawCinematicDialoguePanel( -- 1016
			uiDraw, -- 1016
			uiInkDraw, -- 1016
			uiGlow, -- 1016
			uiArt, -- 1016
			ctx.texts, -- 1016
			{ -- 1016
				speaker = prog < 0.68 and "narrator" or "zhoushu", -- 1017
				who = prog < 0.68 and "" or "周戍", -- 1018
				text = subText, -- 1019
				alpha = fade, -- 1020
				elapsed = prog * 3, -- 1021
				cx = w * 0.5, -- 1022
				cy = 52, -- 1023
				maxW = w - 64, -- 1024
				slotPrefix = "p03_reh", -- 1025
				pulsePhase = self.animTime -- 1026
			} -- 1026
		) -- 1026
	end -- 1026
end -- 848
function CuffShotsPlugin.prototype.renderP05FullShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, prog) -- 1037
	local fade = smoothstep(0, 0.06, prog) * (1 - smoothstep(0.95, 1, prog)) -- 1047
	local barH = math.floor(h * 0.075 + 0.5) -- 1048
	local bx = 0 -- 1049
	local by = barH -- 1050
	local boxW = w -- 1051
	local boxH = math.max(120, h - barH * 2) -- 1052
	local isChildRoute = self.rehearsalShot == "" and (ctx.view.storyRoute == "child" or ctx.view.storyRoute ~= "soldier" and ctx.p.maxHp > 0 and ctx.p.hp * 100 < GATE_ROUTE_PERCENT * ctx.p.maxHp) -- 1054
	uiDraw:drawRect( -- 1060
		Rect(0, 0, w, h), -- 1060
		Color( -- 1060
			7, -- 1060
			9, -- 1060
			14, -- 1060
			math.floor(238 * fade + 0.5) -- 1060
		) -- 1060
	) -- 1060
	fillVGradRect( -- 1062
		uiDraw, -- 1062
		bx, -- 1062
		by, -- 1062
		boxW, -- 1062
		boxH, -- 1062
		Color( -- 1062
			12, -- 1062
			19, -- 1062
			30, -- 1062
			math.floor(248 * fade + 0.5) -- 1062
		), -- 1062
		Color( -- 1062
			24, -- 1062
			38, -- 1062
			54, -- 1062
			math.floor(248 * fade + 0.5) -- 1062
		) -- 1062
	) -- 1062
	uiArt:tryPlacePath( -- 1063
		"assets/art/tex_diorama_ming.clip|ming_water", -- 1063
		"p05_moat_water", -- 1063
		w * 0.65, -- 1063
		by + boxH * 0.26, -- 1063
		w * 0.75, -- 1063
		boxH * 0.52, -- 1063
		{ -- 1063
			color = Color(124, 152, 178, 255), -- 1064
			opacity = 0.42 * fade, -- 1065
			smooth = true, -- 1066
			layer = 0 -- 1067
		} -- 1067
	) -- 1067
	fillRadialGlow( -- 1069
		uiGlow, -- 1069
		bx + boxW * 0.66, -- 1069
		by + boxH * 0.34, -- 1069
		280, -- 1069
		96, -- 1069
		Color( -- 1069
			152, -- 1069
			194, -- 1069
			224, -- 1069
			math.floor(78 * fade + 0.5) -- 1069
		), -- 1069
		Color(40, 70, 108, 0), -- 1069
		16 -- 1069
	) -- 1069
	local releaseT = smoothstep(0.68, 0.94, prog) -- 1071
	local pinchT = smoothstep(0.24, 0.42, prog) * (1 - releaseT) -- 1072
	if isChildRoute then -- 1072
		local fireAlive = clamp01(1 - releaseT * 1.15) -- 1076
		if fireAlive > 0.01 then -- 1076
			local fireFlicker = 0.78 + 0.22 * math.sin(self.animTime * 15 + math.sin(self.animTime * 6.3)) -- 1078
			fillRadialGlow( -- 1079
				uiGlow, -- 1080
				bx + boxW * 0.14, -- 1081
				by + boxH * 0.56, -- 1082
				boxW * 0.46, -- 1083
				boxH * 0.64, -- 1084
				Color( -- 1085
					214, -- 1085
					78, -- 1085
					42, -- 1085
					math.floor(118 * fireAlive * fireFlicker * fade + 0.5) -- 1085
				), -- 1085
				Color(148, 32, 24, 0), -- 1086
				16 -- 1087
			) -- 1087
			local ei = 0 -- 1090
			do -- 1090
				ei = 0 -- 1091
				while ei < 9 do -- 1091
					local phase = (self.animTime * (0.45 + ei % 3 * 0.18) + ei * 0.17) % 1 -- 1092
					local ex = bx + boxW * (0.04 + ei * 0.047 % 0.36) + math.sin(self.animTime * 3.4 + ei) * 14 -- 1093
					local ey = by + boxH * (0.14 + phase * 0.76) -- 1094
					local ea = math.floor(165 * fireAlive * fade * math.sin(phase * math.pi) + 0.5) -- 1095
					uiGlow:drawDot( -- 1096
						Vec2(ex, ey), -- 1096
						1.8 + ei % 3 * 0.8, -- 1096
						Color(246, 152, 74, ea) -- 1096
					) -- 1096
					ei = ei + 1 -- 1091
				end -- 1091
			end -- 1091
		end -- 1091
	end -- 1091
	local tugBack = isChildRoute and math.sin(smoothstep(0.42, 0.68, prog) * math.pi) * (1 - releaseT) or 0 -- 1102
	local trembleX = isChildRoute and math.sin(self.animTime * 34) * (1.8 + tugBack * 2.2) * (1 - releaseT) or 0 -- 1105
	local trembleY = isChildRoute and math.cos(self.animTime * 29) * (1.4 + tugBack * 1.6) * (1 - releaseT) or 0 -- 1106
	local cuffX = w * 0.4 - releaseT * 310 + tugBack * 18 + trembleX -- 1109
	local cuffY = by + boxH * 0.5 + trembleY -- 1110
	____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1111
		wristX = cuffX, -- 1112
		wristY = cuffY, -- 1113
		angleRad = -0.05 + tugBack * 0.04, -- 1114
		scale = 1.28, -- 1115
		pose = pinchT > 0.25 and "pinch" or "open", -- 1116
		opacity = fade * (1 - releaseT * 0.88), -- 1117
		stitchHighlight = 0.45 + 0.3 * pinchT + (isChildRoute and 0.15 or 0), -- 1118
		warmth = isChildRoute and 0.34 * (1 - releaseT) or 0.12, -- 1119
		uiArt = uiArt, -- 1120
		instanceKey = "p05_zhou_cuff", -- 1121
		layer = 4 -- 1122
	}) -- 1122
	if isChildRoute then -- 1122
		local stainA = math.floor(188 * fade * (1 - releaseT * 0.92) + 0.5) -- 1126
		if stainA > 4 then -- 1126
			uiInkDraw:drawEllipse( -- 1128
				Vec2(cuffX - 24, cuffY - 12), -- 1128
				18, -- 1128
				9, -- 1128
				Color(138, 28, 32, stainA) -- 1128
			) -- 1128
			uiInkDraw:drawEllipse( -- 1129
				Vec2(cuffX - 8, cuffY - 6), -- 1129
				11, -- 1129
				5.5, -- 1129
				Color( -- 1129
					164, -- 1129
					38, -- 1129
					40, -- 1129
					math.floor(stainA * 0.88 + 0.5) -- 1129
				) -- 1129
			) -- 1129
			uiInkDraw:drawDot( -- 1130
				Vec2(cuffX + 10, cuffY - 14), -- 1130
				3.4, -- 1130
				Color( -- 1130
					152, -- 1130
					32, -- 1130
					34, -- 1130
					math.floor(stainA * 0.82 + 0.5) -- 1130
				) -- 1130
			) -- 1130
		end -- 1130
	end -- 1130
	local childHandX = w * 0.56 + releaseT * 46 - tugBack * 34 - trembleX * 0.7 -- 1135
	local childHandY = by + boxH * 0.46 - releaseT * 14 + tugBack * 6 + trembleY * 0.6 -- 1136
	drawChildHand( -- 1137
		uiDraw, -- 1138
		childHandX, -- 1139
		childHandY, -- 1140
		math.pi + 0.1 - tugBack * 0.05, -- 1141
		1.28, -- 1142
		releaseT > 0.35 and "open_fingers" or "clutch", -- 1143
		fade, -- 1144
		true, -- 1145
		uiArt, -- 1146
		"p05_child_hand", -- 1147
		5 -- 1148
	) -- 1148
	if releaseT > 0.01 then -- 1148
		local dropH = boxH * releaseT * 0.92 -- 1153
		local gateW = w * 0.48 -- 1154
		uiArt:tryPlacePath( -- 1155
			"assets/art/tex_diorama_ming.clip|ming_timber", -- 1155
			"p05_gate_drop", -- 1155
			gateW * 0.5, -- 1155
			by + boxH - dropH * 0.5, -- 1155
			gateW, -- 1155
			math.max(8, dropH), -- 1155
			{ -- 1155
				color = Color(86, 74, 62, 255), -- 1156
				opacity = 0.96 * fade, -- 1157
				smooth = true, -- 1158
				layer = 6 -- 1159
			} -- 1159
		) -- 1159
		uiInkDraw:drawSegment( -- 1161
			Vec2(0, by + boxH - dropH), -- 1161
			Vec2(gateW, by + boxH - dropH), -- 1161
			2.8, -- 1161
			Color( -- 1161
				138, -- 1161
				122, -- 1161
				102, -- 1161
				math.floor(220 * fade + 0.5) -- 1161
			) -- 1161
		) -- 1161
		if isChildRoute then -- 1161
			uiInkDraw:drawRect( -- 1164
				Rect(0, by, w, boxH), -- 1164
				Color( -- 1164
					12, -- 1164
					20, -- 1164
					34, -- 1164
					math.floor(64 * releaseT * fade + 0.5) -- 1164
				) -- 1164
			) -- 1164
		end -- 1164
	end -- 1164
	uiInkDraw:drawRect( -- 1169
		Rect(0, 0, w, barH), -- 1169
		Color( -- 1169
			6, -- 1169
			8, -- 1169
			12, -- 1169
			math.floor(245 * fade + 0.5) -- 1169
		) -- 1169
	) -- 1169
	uiInkDraw:drawRect( -- 1170
		Rect(0, h - barH, w, barH), -- 1170
		Color( -- 1170
			6, -- 1170
			8, -- 1170
			12, -- 1170
			math.floor(245 * fade + 0.5) -- 1170
		) -- 1170
	) -- 1170
	uiInkDraw:drawSegment( -- 1171
		Vec2(0, barH), -- 1171
		Vec2(w, barH), -- 1171
		0.9, -- 1171
		toColor( -- 1171
			PALETTE.silkDim, -- 1171
			math.floor(86 * fade + 0.5) -- 1171
		) -- 1171
	) -- 1171
	uiInkDraw:drawSegment( -- 1172
		Vec2(0, h - barH), -- 1172
		Vec2(w, h - barH), -- 1172
		0.9, -- 1172
		toColor( -- 1172
			PALETTE.silkDim, -- 1172
			math.floor(86 * fade + 0.5) -- 1172
		) -- 1172
	) -- 1172
	if isChildRoute then -- 1172
		local pleaAlpha = fade * smoothstep(0.32, 0.42, prog) * (1 - smoothstep(0.76, 0.88, prog)) -- 1176
		if pleaAlpha > 0.02 then -- 1176
			local pleaText = "小满：「哥！你别关门……要是数到二十你还没出来呢？！」" -- 1178
			local maxPleaW = math.max( -- 1179
				260, -- 1179
				math.min(w - 64, 520) -- 1179
			) -- 1179
			local pleaWrapped = wrapBlock(pleaText, maxPleaW - 28, 18, 0.9) -- 1180
			local veilW = math.min( -- 1181
				w - 32, -- 1181
				math.max(320, pleaWrapped.maxWidth + 44) -- 1181
			) -- 1181
			local veilH = 38 + (#pleaWrapped.lines - 1) * 24 -- 1182
			local pleaCx = math.max( -- 1183
				veilW * 0.5 + 16, -- 1183
				math.min(w - veilW * 0.5 - 16, w * 0.58) -- 1183
			) + math.sin(self.animTime * 28) * 1.1 -- 1183
			local pleaCy = h - barH - math.max(42, veilH * 0.5 + 14) -- 1184
			drawSilkVeil( -- 1185
				uiDraw, -- 1185
				uiArt, -- 1185
				"p05_child_plea_veil", -- 1185
				pleaCx, -- 1185
				pleaCy, -- 1185
				veilW, -- 1185
				veilH, -- 1185
				PALETTE.inkWarm, -- 1185
				0.84 * pleaAlpha, -- 1185
				5 -- 1185
			) -- 1185
			drawHairline( -- 1186
				uiInkDraw, -- 1186
				uiArt, -- 1186
				"p05_child_plea_line", -- 1186
				pleaCx, -- 1186
				pleaCy - veilH * 0.5 + 1, -- 1186
				veilW * 0.78, -- 1186
				PALETTE.rouge, -- 1186
				0.68 * pleaAlpha, -- 1186
				true, -- 1186
				6 -- 1186
			) -- 1186
			local firstY = pleaCy + (#pleaWrapped.lines - 1) * 12 -- 1187
			local pi = 0 -- 1188
			do -- 1188
				pi = 0 -- 1189
				while pi < #pleaWrapped.lines do -- 1189
					ctx.texts:put( -- 1190
						"sm", -- 1190
						pleaWrapped.lines[pi + 1], -- 1190
						pleaCx, -- 1190
						firstY - pi * 24, -- 1190
						toColor(PALETTE.crimsonCore), -- 1190
						0.5, -- 1190
						0.5, -- 1190
						"Center", -- 1190
						0.9, -- 1190
						0.98 * pleaAlpha, -- 1190
						0.08 -- 1190
					) -- 1190
					pi = pi + 1 -- 1189
				end -- 1189
			end -- 1189
		end -- 1189
	end -- 1189
	local lineAlpha = fade * smoothstep(0.12, 0.24, prog) * (1 - smoothstep(0.88, 0.99, prog)) -- 1196
	if lineAlpha > 0.02 then -- 1196
		local knockAlpha = smoothstep(0.36, 0.5, prog) -- 1198
		drawCinematicDialoguePanel( -- 1199
			uiDraw, -- 1199
			uiInkDraw, -- 1199
			uiGlow, -- 1199
			uiArt, -- 1199
			ctx.texts, -- 1199
			{ -- 1199
				speaker = "zhoushu", -- 1200
				who = "周戍", -- 1201
				text = LINE_P05, -- 1202
				subText = LINE_P05_KNOCK, -- 1203
				subAlpha = knockAlpha, -- 1204
				alpha = lineAlpha, -- 1205
				elapsed = math.max(0, (prog - 0.12) * 3.6), -- 1206
				cx = w * 0.5, -- 1207
				cy = 56, -- 1208
				maxW = w - 64, -- 1209
				slotPrefix = "p05_dlg", -- 1210
				pulsePhase = self.animTime -- 1211
			} -- 1211
		) -- 1211
	end -- 1211
end -- 1037
function CuffShotsPlugin.prototype.renderP05ExitBridge(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, t) -- 1217
	local enter = smoothstep(0, 0.12, t) -- 1227
	local out = smoothstep(0.66, 1, t) -- 1228
	local alpha = enter * (1 - out) -- 1229
	if alpha <= 0.02 then -- 1229
		return -- 1231
	end -- 1231
	local pinchT = smoothstep(0.14, 0.34, t) * (1 - out) -- 1233
	____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1234
		wristX = w * 0.27 - out * 260, -- 1235
		wristY = h * 0.4, -- 1236
		angleRad = -0.05, -- 1237
		scale = 1.04, -- 1238
		pose = pinchT > 0.25 and "pinch" or "open", -- 1239
		opacity = alpha * 0.95, -- 1240
		stitchHighlight = 0.45 + 0.28 * pinchT, -- 1241
		uiArt = uiArt, -- 1242
		instanceKey = "p05_live_zhou_cuff", -- 1243
		layer = 4 -- 1244
	}) -- 1244
	drawChildHand( -- 1246
		uiDraw, -- 1247
		w * 0.39 + out * 30, -- 1248
		h * 0.37 - out * 10, -- 1249
		math.pi + 0.1, -- 1250
		1.02, -- 1251
		out > 0.32 and "open_fingers" or "clutch", -- 1252
		alpha * 0.94, -- 1253
		true, -- 1254
		uiArt, -- 1255
		"p05_live_child_hand", -- 1256
		5 -- 1257
	) -- 1257
	local lineAlpha = smoothstep(0.08, 0.22, t) * (1 - smoothstep(0.82, 0.98, t)) -- 1259
	if lineAlpha > 0.02 then -- 1259
		local knockAlpha = smoothstep(0.32, 0.48, t) -- 1261
		drawCinematicDialoguePanel( -- 1262
			uiDraw, -- 1262
			uiInkDraw, -- 1262
			uiGlow, -- 1262
			uiArt, -- 1262
			ctx.texts, -- 1262
			{ -- 1262
				speaker = "zhoushu", -- 1263
				who = "周戍", -- 1264
				text = LINE_P05, -- 1265
				subText = LINE_P05_KNOCK, -- 1266
				subAlpha = knockAlpha, -- 1267
				alpha = lineAlpha, -- 1268
				elapsed = math.max(0, t * 3.6), -- 1269
				cx = w * 0.5, -- 1270
				cy = 96, -- 1271
				maxW = w - 64, -- 1272
				slotPrefix = "p05_live_dlg", -- 1273
				pulsePhase = self.animTime -- 1274
			} -- 1274
		) -- 1274
	end -- 1274
end -- 1217
function CuffShotsPlugin.prototype.renderG05LiveShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h) -- 1284
	local view = ctx.view -- 1293
	local gr = view.gateReunion -- 1294
	local completed = ctx.p.phase == "gate-hand" or gr.completed -- 1295
	local ext = clamp01(self.g05SleeveExtend) -- 1296
	if not completed then -- 1296
		if ext > 0.008 then -- 1296
			local veilA = math.floor(138 * clamp01(ext * 1.15) + 0.5) -- 1300
			fillVGradRect( -- 1301
				uiDraw, -- 1301
				0, -- 1301
				h * 0.26, -- 1301
				w, -- 1301
				h * 0.18, -- 1301
				Color(8, 11, 18, 0), -- 1301
				Color(8, 11, 18, veilA) -- 1301
			) -- 1301
			fillVGradRect( -- 1302
				uiDraw, -- 1302
				0, -- 1302
				h * 0.44, -- 1302
				w, -- 1302
				h * 0.18, -- 1302
				Color(8, 11, 18, veilA), -- 1302
				Color(8, 11, 18, 0) -- 1302
			) -- 1302
			local cuffX = -56 + ext * (w * 0.42 + 56) -- 1304
			local cuffY = h * 0.44 + math.sin(self.animTime * 2.2) * 2 -- 1305
			____exports.drawPatchedCuff( -- 1306
				uiDraw, -- 1306
				uiGlow, -- 1306
				{ -- 1306
					wristX = cuffX, -- 1307
					wristY = cuffY, -- 1308
					angleRad = -0.05, -- 1309
					scale = 1.22, -- 1310
					pose = ext > 0.82 and "clasp" or "reach", -- 1311
					opacity = clamp01(0.32 + ext * 0.68), -- 1312
					stitchHighlight = 0.35 + 0.6 * ext, -- 1313
					uiArt = uiArt, -- 1314
					instanceKey = "g05_live_zhou_cuff", -- 1315
					layer = 4 -- 1316
				} -- 1316
			) -- 1316
			local childX = w * 0.66 - ext * (w * 0.13) -- 1319
			local childY = h * 0.41 + ext * 14 -- 1320
			drawChildHand( -- 1321
				uiDraw, -- 1322
				childX, -- 1323
				childY, -- 1324
				math.pi + 0.08, -- 1325
				1.2, -- 1326
				ext > 0.88 and "clasp" or "reach_up", -- 1327
				clamp01(0.25 + ext * 0.75), -- 1328
				true, -- 1329
				uiArt, -- 1330
				"g05_live_child_hand", -- 1331
				5 -- 1332
			) -- 1332
			local barW = 240 -- 1336
			local bx0 = w * 0.5 - barW * 0.5 -- 1337
			local by0 = 18 -- 1338
			uiInkDraw:drawSegment( -- 1339
				Vec2(bx0, by0), -- 1339
				Vec2(bx0 + barW, by0), -- 1339
				1.2, -- 1339
				toColor(PALETTE.silkDim, 110) -- 1339
			) -- 1339
			uiInkDraw:drawSegment( -- 1340
				Vec2(bx0, by0), -- 1340
				Vec2(bx0 + barW * ext, by0), -- 1340
				2.4, -- 1340
				toColor(PALETTE.amberCore, 230) -- 1340
			) -- 1340
		else -- 1340
			local peekPulse = 0.5 + 0.5 * math.sin(self.animTime * 2.4) -- 1342
			____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1343
				wristX = -120 + peekPulse * 18, -- 1344
				wristY = h * 0.44, -- 1345
				angleRad = -0.04, -- 1346
				scale = 1.16, -- 1347
				pose = "open", -- 1348
				opacity = 0.42 + 0.24 * peekPulse, -- 1349
				stitchHighlight = 0.35 * peekPulse, -- 1350
				uiArt = uiArt, -- 1351
				instanceKey = "g05_live_zhou_cuff", -- 1352
				layer = 4 -- 1353
			}) -- 1353
		end -- 1353
		if view.assistHintsEnabled then -- 1353
			drawSilkVeil( -- 1358
				uiDraw, -- 1358
				uiArt, -- 1358
				"g05_assist_veil", -- 1358
				w * 0.5, -- 1358
				h - 26, -- 1358
				280, -- 1358
				28, -- 1358
				PALETTE.inkWash, -- 1358
				0.72, -- 1358
				7 -- 1358
			) -- 1358
			ctx.texts:put( -- 1359
				"xs", -- 1360
				getActiveTarget():adaptHintSentence("按住 E 牵住伸来的袖口", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1361
				w * 0.5, -- 1362
				h - 26, -- 1363
				toColor(PALETTE.amberCore), -- 1364
				0.5, -- 1365
				0.5, -- 1366
				"Center", -- 1367
				1.2, -- 1368
				0.9, -- 1369
				0.08 -- 1370
			) -- 1370
		end -- 1370
		return -- 1373
	end -- 1373
	local t = self.g05ReunionElapsed -- 1377
	local claspPull = smoothstep(0, 0.35, t) -- 1378
	local tilt = smoothstep(G05_PIXEL_RETURN_START, G05_PIXEL_RETURN_END, t) -- 1379
	local armDropY = tilt * (h * 0.3) -- 1380
	local portraitAlpha = smoothstep(0.28, 0.85, t) -- 1383
	if portraitAlpha > 0.02 then -- 1383
		drawZhouShuReunionPortrait( -- 1385
			uiDraw, -- 1385
			uiInkDraw, -- 1385
			uiArt, -- 1385
			uiGlow, -- 1385
			w, -- 1385
			h, -- 1385
			(1 - portraitAlpha) * 28, -- 1385
			portraitAlpha -- 1385
		) -- 1385
	end -- 1385
	local claspFade = 1 - smoothstep(0.55, 1.08, t) -- 1389
	if claspFade > 0.02 then -- 1389
		____exports.drawPatchedCuff(uiDraw, uiGlow, { -- 1391
			wristX = w * 0.44, -- 1392
			wristY = h * 0.42 - armDropY, -- 1393
			angleRad = -0.05 + tilt * 0.22, -- 1394
			scale = 1.22, -- 1395
			pose = "clasp", -- 1396
			opacity = claspFade, -- 1397
			stitchHighlight = 0.72 * (1 - tilt * 0.5), -- 1398
			cuffPullBack = claspPull * 0.85, -- 1399
			warmth = tilt * 0.32, -- 1400
			uiArt = uiArt, -- 1401
			instanceKey = "g05_live_zhou_cuff", -- 1402
			layer = 4 -- 1403
		}) -- 1403
		drawChildHand( -- 1405
			uiDraw, -- 1406
			w * 0.56, -- 1407
			h * 0.4 - armDropY, -- 1408
			math.pi + 0.05 - tilt * 0.14, -- 1409
			1.2, -- 1410
			"clasp", -- 1411
			claspFade, -- 1412
			true, -- 1413
			uiArt, -- 1414
			"g05_live_child_hand", -- 1415
			5 -- 1416
		) -- 1416
	end -- 1416
	local barH = math.floor(h * 0.068 + 0.5) -- 1420
	if portraitAlpha > 0.05 then -- 1420
		uiInkDraw:drawRect( -- 1422
			Rect(0, 0, w, barH), -- 1422
			Color( -- 1422
				6, -- 1422
				8, -- 1422
				12, -- 1422
				math.floor(244 * portraitAlpha + 0.5) -- 1422
			) -- 1422
		) -- 1422
		uiInkDraw:drawRect( -- 1423
			Rect(0, h - barH, w, barH), -- 1423
			Color( -- 1423
				6, -- 1423
				8, -- 1423
				12, -- 1423
				math.floor(244 * portraitAlpha + 0.5) -- 1423
			) -- 1423
		) -- 1423
	end -- 1423
	local lineAlpha = smoothstep(0.75, 0.98, t) -- 1427
	if lineAlpha > 0.02 then -- 1427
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
				elapsed = math.max(0, t - 0.75), -- 1434
				cx = w * 0.5, -- 1435
				cy = 54, -- 1436
				maxW = w - 64, -- 1437
				slotPrefix = "g05_dlg", -- 1438
				pulsePhase = self.animTime -- 1439
			} -- 1439
		) -- 1439
	end -- 1439
end -- 1284
function CuffShotsPlugin.prototype.renderG05RehearsalShot(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, w, h, t) -- 1445
	local holdExt = smoothstep(0.55, 1.45, t) -- 1455
	local tilt = smoothstep(1.55, 2.55, t) -- 1456
	local claspPull = smoothstep(1.4, 1.75, t) -- 1457
	local armDropY = tilt * (h * 0.28) -- 1458
	local barH = math.floor(h * 0.072 + 0.5) -- 1459
	uiDraw:drawRect( -- 1461
		Rect(0, 0, w, h), -- 1461
		Color(7, 9, 14, 248) -- 1461
	) -- 1461
	local bgTop = lerpRGBA( -- 1462
		rgba(16, 24, 36, 250), -- 1462
		rgba(20, 26, 36, 250), -- 1462
		tilt -- 1462
	) -- 1462
	local bgBot = lerpRGBA( -- 1463
		rgba(10, 15, 24, 250), -- 1463
		rgba(14, 18, 26, 250), -- 1463
		tilt -- 1463
	) -- 1463
	fillVGradRect( -- 1464
		uiDraw, -- 1464
		0, -- 1464
		barH, -- 1464
		w, -- 1464
		h - barH * 2, -- 1464
		toColor(bgBot), -- 1464
		toColor(bgTop) -- 1464
	) -- 1464
	if tilt > 0.04 then -- 1464
		drawZhouShuReunionPortrait( -- 1467
			uiDraw, -- 1467
			uiInkDraw, -- 1467
			uiArt, -- 1467
			uiGlow, -- 1467
			w, -- 1467
			h, -- 1467
			(1 - tilt) * 28, -- 1467
			tilt -- 1467
		) -- 1467
	end -- 1467
	local handFade = 1 - smoothstep(1.75, 2.38, t) -- 1470
	if handFade > 0.02 then -- 1470
		____exports.drawPatchedCuff( -- 1472
			uiDraw, -- 1472
			uiGlow, -- 1472
			{ -- 1472
				wristX = w * 0.06 + holdExt * (w * 0.38), -- 1473
				wristY = h * 0.48 - armDropY, -- 1474
				angleRad = -0.05 + tilt * 0.2, -- 1475
				scale = 1.24, -- 1476
				pose = t >= 1.4 and "clasp" or "reach", -- 1477
				opacity = clamp01(0.28 + holdExt * 0.72) * handFade, -- 1478
				stitchHighlight = 0.45 + 0.45 * holdExt * (1 - tilt * 0.4), -- 1479
				cuffPullBack = claspPull * 0.85, -- 1480
				warmth = tilt * 0.32, -- 1481
				uiArt = uiArt, -- 1482
				instanceKey = "g05_reh_zhou_cuff", -- 1483
				layer = 4 -- 1484
			} -- 1484
		) -- 1484
		drawChildHand( -- 1486
			uiDraw, -- 1487
			w * 0.68 - holdExt * (w * 0.12), -- 1488
			h * 0.44 - armDropY, -- 1489
			math.pi + 0.06, -- 1490
			1.22, -- 1491
			t >= 1.4 and "clasp" or "reach_up", -- 1492
			clamp01(0.35 + holdExt * 0.65) * handFade, -- 1493
			true, -- 1494
			uiArt, -- 1495
			"g05_reh_child_hand", -- 1496
			5 -- 1497
		) -- 1497
	end -- 1497
	uiInkDraw:drawRect( -- 1501
		Rect(0, 0, w, barH), -- 1501
		Color(6, 8, 12, 246) -- 1501
	) -- 1501
	uiInkDraw:drawRect( -- 1502
		Rect(0, h - barH, w, barH), -- 1502
		Color(6, 8, 12, 246) -- 1502
	) -- 1502
	uiInkDraw:drawSegment( -- 1503
		Vec2(0, barH), -- 1503
		Vec2(w, barH), -- 1503
		0.9, -- 1503
		toColor(PALETTE.silkDim, 86) -- 1503
	) -- 1503
	uiInkDraw:drawSegment( -- 1504
		Vec2(0, h - barH), -- 1504
		Vec2(w, h - barH), -- 1504
		0.9, -- 1504
		toColor(PALETTE.silkDim, 86) -- 1504
	) -- 1504
	local lineAlpha = smoothstep(2.35, 2.65, t) -- 1506
	if lineAlpha > 0.02 then -- 1506
		drawCinematicDialoguePanel( -- 1508
			uiDraw, -- 1508
			uiInkDraw, -- 1508
			uiGlow, -- 1508
			uiArt, -- 1508
			ctx.texts, -- 1508
			{ -- 1508
				speaker = "zhoushu", -- 1509
				who = "周戍", -- 1510
				text = LINE_G05, -- 1511
				alpha = lineAlpha, -- 1512
				elapsed = math.max(0, t - 2.35), -- 1513
				cx = w * 0.5, -- 1514
				cy = 54, -- 1515
				maxW = w - 64, -- 1516
				slotPrefix = "g05_reh_dlg", -- 1517
				pulsePhase = self.animTime -- 1518
			} -- 1518
		) -- 1518
	end -- 1518
end -- 1445
function ____exports.createCuffShotsPlugin() -- 1524
	return __TS__New(____exports.CuffShotsPlugin) -- 1525
end -- 1524
--- 供 M1 合流接线与本地验收脚本使用的一键注册辅助：
-- M1 在 frontend.ts 仅需调用 registerFe01Plugins(this)（不修改热点文件大块代码）。
function ____exports.registerFe01Plugins(fe) -- 1532
	local gateTransition = createGateTransitionPlugin() -- 1536
	local cuffShots = ____exports.createCuffShotsPlugin() -- 1537
	fe:registerPlugin(gateTransition) -- 1538
	fe:registerPlugin(cuffShots) -- 1539
	return {gateTransition = gateTransition, cuffShots = cuffShots} -- 1540
end -- 1532
return ____exports -- 1532