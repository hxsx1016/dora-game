-- [ts]: theme.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 8
local Color = ____Dora.Color -- 8
local Rect = ____Dora.Rect -- 8
local Vec2 = ____Dora.Vec2 -- 8
function ____exports.drawDiamond(draw, cx, cy, rx, ry, fill, borderW, borderCol) -- 734
	if borderW == nil then -- 737
		borderW = 0 -- 737
	end -- 737
	local pts = { -- 739
		Vec2(cx, cy + ry), -- 740
		Vec2(cx + rx, cy), -- 741
		Vec2(cx, cy - ry), -- 742
		Vec2(cx - rx, cy) -- 743
	} -- 743
	if borderW > 0 and borderCol ~= nil then -- 745
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 746
	else -- 746
		draw:drawPolygon(pts, fill) -- 748
	end -- 748
end -- 734
function ____exports.rgba(r, g, b, a) -- 19
	if a == nil then -- 19
		a = 255 -- 19
	end -- 19
	return {r = r, g = g, b = b, a = a} -- 20
end -- 19
function ____exports.toColor(c, alphaOverride) -- 23
	local a = alphaOverride ~= nil and math.max( -- 24
		0, -- 24
		math.min( -- 24
			255, -- 24
			math.floor(alphaOverride + 0.5) -- 24
		) -- 24
	) or c.a -- 24
	return Color(c.r, c.g, c.b, a) -- 25
end -- 23
function ____exports.lerpRGBA(a, b, t) -- 28
	local k = math.max( -- 29
		0, -- 29
		math.min(1, t) -- 29
	) -- 29
	return { -- 30
		r = math.floor(a.r + (b.r - a.r) * k + 0.5), -- 31
		g = math.floor(a.g + (b.g - a.g) * k + 0.5), -- 32
		b = math.floor(a.b + (b.b - a.b) * k + 0.5), -- 33
		a = math.floor(a.a + (b.a - a.a) * k + 0.5) -- 34
	} -- 34
end -- 28
--- 宋明清雅色板（彻底剔除浊土黄，保持鸦青冷月与清丽胭脂的高级克制对比）
____exports.PALETTE = { -- 39
	voidDark = ____exports.rgba(11, 13, 19, 255), -- 41
	panelBg = ____exports.rgba(16, 19, 27, 218), -- 42
	panelBgDeep = ____exports.rgba(12, 14, 21, 236), -- 43
	steelDark = ____exports.rgba(26, 30, 39, 255), -- 44
	steelMid = ____exports.rgba(44, 50, 62, 255), -- 45
	steelLight = ____exports.rgba(102, 112, 124, 255), -- 46
	rimSilver = ____exports.rgba(176, 184, 192, 255), -- 47
	cyanCore = ____exports.rgba(235, 238, 236, 255), -- 50
	cyan = ____exports.rgba(154, 178, 188, 255), -- 51
	cyanDim = ____exports.rgba(94, 112, 124, 255), -- 52
	cyanGlow = ____exports.rgba(154, 178, 188, 64), -- 53
	amberCore = ____exports.rgba(244, 234, 214, 255), -- 56
	amber = ____exports.rgba(214, 186, 146, 255), -- 57
	amberDim = ____exports.rgba(132, 118, 102, 255), -- 58
	amberGlow = ____exports.rgba(214, 186, 146, 60), -- 59
	crimsonCore = ____exports.rgba(246, 208, 200, 255), -- 62
	crimson = ____exports.rgba(188, 68, 64, 255), -- 63
	crimsonDeep = ____exports.rgba(124, 38, 42, 255), -- 64
	crimsonGlow = ____exports.rgba(188, 68, 64, 62), -- 65
	emerald = ____exports.rgba(152, 178, 152, 255), -- 68
	emeraldDim = ____exports.rgba(92, 118, 102, 255), -- 69
	textBright = ____exports.rgba(244, 242, 236, 255), -- 72
	textMid = ____exports.rgba(208, 210, 212, 255), -- 73
	textDim = ____exports.rgba(164, 170, 178, 255), -- 74
	inkVoid = ____exports.rgba(10, 12, 18, 255), -- 77
	inkWash = ____exports.rgba(14, 17, 25, 255), -- 78
	inkMist = ____exports.rgba(28, 34, 46, 255), -- 79
	inkWarm = ____exports.rgba(34, 22, 27, 255), -- 80
	silkLine = ____exports.rgba(196, 202, 208, 255), -- 81
	silkDim = ____exports.rgba(118, 126, 138, 255), -- 82
	jadeMist = ____exports.rgba(164, 184, 190, 255), -- 83
	rouge = ____exports.rgba(182, 58, 56, 255), -- 84
	rougeSoft = ____exports.rgba(148, 46, 48, 255), -- 85
	xuanWarm = ____exports.rgba(232, 226, 214, 255), -- 86
	xuanInk = ____exports.rgba(32, 30, 32, 255), -- 87
	xuanInkSub = ____exports.rgba(92, 86, 82, 255), -- 88
	xuanPaper = ____exports.rgba(232, 227, 216, 255), -- 89
	sealRed = ____exports.rgba(168, 46, 44, 255), -- 90
	sealRedBright = ____exports.rgba(198, 64, 60, 255), -- 91
	sealText = ____exports.rgba(248, 244, 236, 255), -- 92
	cinnabar = ____exports.rgba(182, 58, 56, 255), -- 93
	cinnabarDeep = ____exports.rgba(116, 36, 40, 255), -- 94
	bronzeLine = ____exports.rgba(178, 184, 192, 255), -- 95
	bronzeDim = ____exports.rgba(114, 122, 134, 255), -- 96
	moonPale = ____exports.rgba(232, 236, 234, 255), -- 97
	cartWood = ____exports.rgba(104, 73, 55, 255), -- 100
	cartMetal = ____exports.rgba(125, 110, 97, 255), -- 101
	clothRed = ____exports.rgba(168, 52, 48, 255), -- 102
	clothRedHighlight = ____exports.rgba(210, 90, 78, 255) -- 103
} -- 103
____exports.ROOM_THEMES = { -- 139
	prologue = { -- 140
		key = "prologue", -- 141
		numeralZh = "壹", -- 142
		actCode = "第壹章", -- 143
		titleZh = "序章 · 倒柜后", -- 144
		shortNameZh = "倒柜后", -- 145
		titleEn = "孤城护童", -- 146
		lineTag = "周戍", -- 147
		volumeTagZh = "上卷 · 孤城护童", -- 148
		skyTop = ____exports.rgba(9, 12, 20, 255), -- 149
		skyMid = ____exports.rgba(16, 22, 34, 255), -- 150
		skyHorizon = ____exports.rgba(28, 38, 54, 255), -- 151
		farBuilding = ____exports.rgba(14, 18, 28, 255), -- 152
		midBuilding = ____exports.rgba(22, 26, 38, 255), -- 153
		fogBottom = ____exports.rgba(44, 58, 78, 62), -- 154
		groundTop = ____exports.rgba(46, 52, 62, 255), -- 155
		groundBody = ____exports.rgba(17, 20, 28, 255), -- 156
		groundRim = ____exports.rgba(154, 178, 188, 195), -- 157
		accent = ____exports.PALETTE.cyan, -- 158
		beamColor = ____exports.rgba(140, 168, 184, 34), -- 159
		ambient = "ash", -- 160
		showSearchlights = false, -- 161
		showTowerBeacon = false, -- 162
		showMoon = true, -- 163
		moonXFrac = 0.78, -- 164
		moonYFrac = 0.78, -- 165
		defaultZoom = 1.12, -- 166
		introWhisper = "城破前夜，月光斜漏旧仓。她在倒塌的柜子后面。" -- 167
	}, -- 167
	street = { -- 169
		key = "street", -- 170
		numeralZh = "贰", -- 171
		actCode = "第贰章", -- 172
		titleZh = "街道 · 封锁线", -- 173
		shortNameZh = "封锁线", -- 174
		titleEn = "孤城护童", -- 175
		lineTag = "周戍", -- 176
		volumeTagZh = "上卷 · 孤城护童", -- 177
		skyTop = ____exports.rgba(10, 12, 20, 255), -- 178
		skyMid = ____exports.rgba(20, 24, 36, 255), -- 179
		skyHorizon = ____exports.rgba(38, 36, 48, 255), -- 180
		farBuilding = ____exports.rgba(16, 19, 28, 255), -- 181
		midBuilding = ____exports.rgba(24, 27, 38, 255), -- 182
		fogBottom = ____exports.rgba(66, 54, 68, 64), -- 183
		groundTop = ____exports.rgba(48, 52, 60, 255), -- 184
		groundBody = ____exports.rgba(18, 20, 28, 255), -- 185
		groundRim = ____exports.rgba(154, 178, 188, 190), -- 186
		accent = ____exports.PALETTE.cyan, -- 187
		beamColor = ____exports.rgba(148, 170, 184, 34), -- 188
		ambient = "ash", -- 189
		showSearchlights = false, -- 190
		showTowerBeacon = false, -- 191
		showMoon = true, -- 192
		moonXFrac = 0.82, -- 193
		moonYFrac = 0.8, -- 194
		defaultZoom = 1, -- 195
		introWhisper = "夜雾漫过长街，带她穿过火线，莫让枪声压住她的步子。" -- 196
	}, -- 196
	checkpoint = { -- 198
		key = "checkpoint", -- 199
		numeralZh = "叁", -- 200
		actCode = "第叁章", -- 201
		titleZh = "检查站 · 装卸台", -- 202
		shortNameZh = "装卸台", -- 203
		titleEn = "孤城护童", -- 204
		lineTag = "周戍", -- 205
		volumeTagZh = "上卷 · 孤城护童", -- 206
		skyTop = ____exports.rgba(9, 12, 20, 255), -- 207
		skyMid = ____exports.rgba(18, 25, 38, 255), -- 208
		skyHorizon = ____exports.rgba(32, 44, 60, 255), -- 209
		farBuilding = ____exports.rgba(15, 21, 32, 255), -- 210
		midBuilding = ____exports.rgba(22, 30, 42, 255), -- 211
		fogBottom = ____exports.rgba(48, 68, 86, 58), -- 212
		groundTop = ____exports.rgba(46, 54, 64, 255), -- 213
		groundBody = ____exports.rgba(16, 20, 28, 255), -- 214
		groundRim = ____exports.rgba(154, 178, 188, 200), -- 215
		accent = ____exports.PALETTE.cyan, -- 216
		beamColor = ____exports.rgba(140, 172, 188, 36), -- 217
		ambient = "ash", -- 218
		showSearchlights = false, -- 219
		showTowerBeacon = false, -- 220
		showMoon = true, -- 221
		moonXFrac = 0.74, -- 222
		moonYFrac = 0.82, -- 223
		defaultZoom = 1, -- 224
		introWhisper = "红布在夜风里轻晃，把板车推进装卸窝，城门才会放行。" -- 225
	}, -- 225
	gate = { -- 227
		key = "gate", -- 228
		numeralZh = "肆", -- 229
		actCode = "第肆章", -- 230
		titleZh = "城门 · 四十五秒", -- 231
		shortNameZh = "四十五秒", -- 232
		titleEn = "死守断后", -- 233
		lineTag = "周戍", -- 234
		volumeTagZh = "上卷 · 孤城护童", -- 235
		skyTop = ____exports.rgba(14, 10, 14, 255), -- 236
		skyMid = ____exports.rgba(28, 17, 22, 255), -- 237
		skyHorizon = ____exports.rgba(56, 28, 30, 255), -- 238
		farBuilding = ____exports.rgba(20, 15, 20, 255), -- 239
		midBuilding = ____exports.rgba(30, 21, 26, 255), -- 240
		fogBottom = ____exports.rgba(118, 42, 42, 62), -- 241
		groundTop = ____exports.rgba(54, 48, 52, 255), -- 242
		groundBody = ____exports.rgba(18, 16, 21, 255), -- 243
		groundRim = ____exports.rgba(116, 76, 72, 168), -- 244
		accent = ____exports.PALETTE.rouge, -- 245
		beamColor = ____exports.rgba(196, 76, 62, 38), -- 246
		ambient = "ash", -- 247
		showSearchlights = false, -- 248
		showTowerBeacon = false, -- 249
		showMoon = true, -- 250
		moonXFrac = 0.22, -- 251
		moonYFrac = 0.8, -- 252
		defaultZoom = 0.92, -- 253
		introWhisper = "把她送到门洞，自己留下来，守住绞盘最后的四十五秒。" -- 254
	}, -- 254
	outside = { -- 256
		key = "outside", -- 257
		numeralZh = "伍", -- 258
		actCode = "第伍章", -- 259
		titleZh = "城墙外 · 拱与红布", -- 260
		shortNameZh = "拱与红布", -- 261
		titleEn = "独赴北塔", -- 262
		lineTag = "小满", -- 263
		volumeTagZh = "下卷 · 独赴北塔", -- 264
		skyTop = ____exports.rgba(9, 12, 20, 255), -- 265
		skyMid = ____exports.rgba(16, 24, 38, 255), -- 266
		skyHorizon = ____exports.rgba(30, 42, 60, 255), -- 267
		farBuilding = ____exports.rgba(14, 19, 30, 255), -- 268
		midBuilding = ____exports.rgba(20, 28, 42, 255), -- 269
		fogBottom = ____exports.rgba(48, 64, 88, 58), -- 270
		groundTop = ____exports.rgba(48, 54, 64, 255), -- 271
		groundBody = ____exports.rgba(16, 20, 28, 255), -- 272
		groundRim = ____exports.rgba(184, 176, 162, 185), -- 273
		accent = ____exports.PALETTE.amber, -- 274
		beamColor = ____exports.rgba(176, 166, 146, 28), -- 275
		ambient = "drizzle", -- 276
		showSearchlights = false, -- 277
		showTowerBeacon = true, -- 278
		showMoon = true, -- 279
		moonXFrac = 0.68, -- 280
		moonYFrac = 0.82, -- 281
		defaultZoom = 0.96, -- 282
		introWhisper = "数到二十，门后再无应声。拉开车辙，伏身穿过石拱。" -- 283
	}, -- 283
	village = { -- 285
		key = "village", -- 286
		numeralZh = "陆", -- 287
		actCode = "第陆章", -- 288
		titleZh = "废弃村庄 · 砖地一响", -- 289
		shortNameZh = "砖地一响", -- 290
		titleEn = "独赴北塔", -- 291
		lineTag = "小满", -- 292
		volumeTagZh = "下卷 · 独赴北塔", -- 293
		skyTop = ____exports.rgba(10, 12, 18, 255), -- 294
		skyMid = ____exports.rgba(18, 23, 33, 255), -- 295
		skyHorizon = ____exports.rgba(36, 40, 50, 255), -- 296
		farBuilding = ____exports.rgba(15, 19, 26, 255), -- 297
		midBuilding = ____exports.rgba(24, 28, 36, 255), -- 298
		fogBottom = ____exports.rgba(74, 68, 60, 54), -- 299
		groundTop = ____exports.rgba(54, 54, 58, 255), -- 300
		groundBody = ____exports.rgba(18, 20, 25, 255), -- 301
		groundRim = ____exports.rgba(202, 184, 152, 185), -- 302
		accent = ____exports.PALETTE.amber, -- 303
		beamColor = ____exports.rgba(212, 174, 118, 24), -- 304
		ambient = "drizzle", -- 305
		showSearchlights = false, -- 306
		showTowerBeacon = true, -- 307
		showMoon = true, -- 308
		moonXFrac = 0.78, -- 309
		moonYFrac = 0.82, -- 310
		defaultZoom = 1, -- 311
		introWhisper = "残垣旧院里有拾荒者游荡。掷瓶引响，趁隙潜过案底。" -- 312
	}, -- 312
	forest = { -- 314
		key = "forest", -- 315
		numeralZh = "柒", -- 316
		actCode = "第柒章", -- 317
		titleZh = "北塔森林 · 听风辨步", -- 318
		shortNameZh = "听风辨步", -- 319
		titleEn = "独赴北塔", -- 320
		lineTag = "小满", -- 321
		volumeTagZh = "下卷 · 独赴北塔", -- 322
		skyTop = ____exports.rgba(8, 12, 16, 255), -- 323
		skyMid = ____exports.rgba(14, 24, 28, 255), -- 324
		skyHorizon = ____exports.rgba(26, 44, 46, 255), -- 325
		farBuilding = ____exports.rgba(12, 20, 24, 255), -- 326
		midBuilding = ____exports.rgba(18, 30, 32, 255), -- 327
		fogBottom = ____exports.rgba(52, 86, 82, 56), -- 328
		groundTop = ____exports.rgba(36, 52, 48, 255), -- 329
		groundBody = ____exports.rgba(14, 22, 22, 255), -- 330
		groundRim = ____exports.rgba(152, 178, 152, 190), -- 331
		accent = ____exports.PALETTE.emerald, -- 332
		beamColor = ____exports.rgba(148, 178, 146, 24), -- 333
		ambient = "spores", -- 334
		showSearchlights = false, -- 335
		showTowerBeacon = true, -- 336
		showMoon = true, -- 337
		moonXFrac = 0.72, -- 338
		moonYFrac = 0.84, -- 339
		defaultZoom = 1, -- 340
		introWhisper = "松涛起落，猎犬先人闻步。屏息伏于草影，向北塔行去。" -- 341
	}, -- 341
	tower = { -- 343
		key = "tower", -- 344
		numeralZh = "捌", -- 345
		actCode = "终章", -- 346
		titleZh = "北塔 · 最后一行", -- 347
		shortNameZh = "最后一行", -- 348
		titleEn = "归途尾声", -- 349
		lineTag = "尾声", -- 350
		volumeTagZh = "终章 · 北塔守望", -- 351
		skyTop = ____exports.rgba(10, 13, 21, 255), -- 352
		skyMid = ____exports.rgba(20, 28, 44, 255), -- 353
		skyHorizon = ____exports.rgba(48, 52, 66, 255), -- 354
		farBuilding = ____exports.rgba(16, 21, 32, 255), -- 355
		midBuilding = ____exports.rgba(24, 30, 44, 255), -- 356
		fogBottom = ____exports.rgba(214, 186, 146, 44), -- 357
		groundTop = ____exports.rgba(60, 60, 66, 255), -- 358
		groundBody = ____exports.rgba(19, 21, 28, 255), -- 359
		groundRim = ____exports.rgba(232, 214, 182, 210), -- 360
		accent = ____exports.PALETTE.amber, -- 361
		beamColor = ____exports.rgba(236, 198, 132, 40), -- 362
		ambient = "motes", -- 363
		showSearchlights = false, -- 364
		showTowerBeacon = true, -- 365
		showMoon = true, -- 366
		moonXFrac = 0.24, -- 367
		moonYFrac = 0.8, -- 368
		defaultZoom = 1.12, -- 369
		introWhisper = "孤灯犹明。走到北塔门前，照他教过的节奏，轻敲两下。" -- 370
	} -- 370
} -- 370
local ROOM_VARIANTS = { -- 374
	["s1-crossroad"] = { -- 375
		"street", -- 375
		"街道 · 十字街", -- 375
		"十字街", -- 375
		"井背可退，转角火器压近。从街口选外街或布行继续北上。", -- 375
		"贰", -- 375
		"第贰章" -- 375
	}, -- 375
	["s2-drygoods"] = { -- 376
		"street", -- 376
		"街道 · 布行", -- 376
		"布行", -- 376
		"外街短跨或入布行放窗板，两路穿过敌阵同通牌楼。", -- 376
		"贰", -- 376
		"第贰章" -- 376
	}, -- 376
	["s3-archway"] = { -- 377
		"street", -- 377
		"街道 · 牌楼后巷", -- 377
		"牌楼后巷", -- 377
		"登装卸坡探清火线，或沿墙脚绕行，候检门前再汇合。", -- 377
		"贰", -- 377
		"第贰章" -- 377
	}, -- 377
	["c1-yard"] = { -- 378
		"checkpoint", -- 378
		"检查站 · 候检院", -- 378
		"候检院", -- 378
		"队栏与查验台层层挡路，转到门背抬起横锁方能带她过院。", -- 378
		"叁", -- 378
		"第叁章" -- 378
	}, -- 378
	["c2-granary"] = { -- 379
		"checkpoint", -- 379
		"检查站 · 军粮棚", -- 379
		"军粮棚", -- 379
		"先落木帘或架残盾，将红布车推入轮窝并抬起连杆锁。", -- 379
		"叁", -- 379
		"第叁章" -- 379
	}, -- 379
	gatepath = { -- 380
		"outside", -- 380
		"城外 · 兄妹同行", -- 380
		"兄妹同行", -- 380
		"城门未隔断二人。牵起她的手，沿平路往高石阶走去。", -- 380
		"伍", -- 380
		"第伍章" -- 380
	}, -- 380
	escort1 = { -- 381
		"outside", -- 381
		"城外巷路 · 第一段护送", -- 381
		"护送巷路", -- 381
		"背起跑乏的小满穿过巷口火线，借慢时换弹突出重围。", -- 381
		"伍", -- 381
		"第伍章" -- 381
	}, -- 381
	escort2 = { -- 382
		"checkpoint", -- 382
		"粮棚 · 第二段取材", -- 382
		"粮棚取材", -- 382
		"高低两路暗藏木纹筹与铃纹筹，沿途收齐好在工台改制。", -- 382
		"陆", -- 382
		"第陆章" -- 382
	}, -- 382
	escort3 = { -- 383
		"forest", -- 383
		"山腰工台 · 第三段改制", -- 383
		"山腰工台", -- 383
		"暂放小满，择引路灯铳或回声铳改制试射，再背起前行。", -- 383
		"陆", -- 383
		"第陆章" -- 383
	}, -- 383
	escort4 = { -- 384
		"forest", -- 384
		"山道 · 第四段脱身", -- 384
		"山道脱身", -- 384
		"窄道追兵紧逼，在慢时连线与伏身翻滚间夺出一条生路。", -- 384
		"柒", -- 384
		"第柒章" -- 384
	}, -- 384
	escort5 = { -- 385
		"tower", -- 385
		"塔前山道 · 第五段", -- 385
		"塔前山道", -- 385
		"北塔孤灯已在前方。带着改制火铳护她走完最后一段山路。", -- 385
		"柒", -- 385
		"第柒章" -- 385
	}, -- 385
	museum = { -- 386
		"prologue", -- 386
		"博物馆 · 西厅", -- 386
		"西厅", -- 386
		"玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 386
		"番", -- 386
		"番外" -- 386
	}, -- 386
	tutorial = { -- 387
		"checkpoint", -- 387
		"北城习场 · 初演指引", -- 387
		"北城习场", -- 387
		"先在这里练熟走位、掩体、机关与潜行，再踏上赴塔长路。", -- 387
		"习", -- 387
		"初习" -- 387
	} -- 387
} -- 387
local VARIANT_BACKDROPS = { -- 390
	["s1-crossroad"] = "crossroad_drygoods", -- 391
	["s2-drygoods"] = "crossroad_drygoods", -- 392
	["s3-archway"] = "archway_yard", -- 393
	["c1-yard"] = "archway_yard", -- 394
	["c2-granary"] = "granary", -- 395
	gatepath = "escort_ridge", -- 396
	escort1 = "escort_ridge", -- 397
	escort2 = "granary", -- 398
	escort3 = "forest", -- 399
	escort4 = "escort_ridge", -- 400
	escort5 = "tower", -- 401
	museum = "museum", -- 402
	tutorial = "archway_yard" -- 403
} -- 403
for key in pairs(ROOM_VARIANTS) do -- 406
	local baseKey, titleZh, shortNameZh, introWhisper, numZh, actZh = table.unpack(ROOM_VARIANTS[key], 1, 6) -- 407
	local base = ____exports.ROOM_THEMES[baseKey] -- 408
	local backdropKey = VARIANT_BACKDROPS[key] or baseKey -- 409
	local soldierPath = key == "gatepath" or __TS__StringStartsWith(key, "escort") -- 410
	____exports.ROOM_THEMES[key] = __TS__ObjectAssign({}, base, { -- 411
		key = key, -- 412
		backdropKey = backdropKey, -- 412
		titleZh = titleZh, -- 412
		shortNameZh = shortNameZh, -- 412
		introWhisper = introWhisper, -- 412
		numeralZh = numZh or (soldierPath and ____exports.ROOM_THEMES.outside.numeralZh or base.numeralZh), -- 413
		actCode = actZh or (soldierPath and ____exports.ROOM_THEMES.outside.actCode or base.actCode), -- 414
		lineTag = soldierPath and "周戍" or base.lineTag, -- 415
		volumeTagZh = soldierPath and "周戍线 · 护送" or base.volumeTagZh -- 416
	}) -- 416
end -- 416
function ____exports.themeOf(key) -- 420
	local t = ____exports.ROOM_THEMES[key] -- 421
	return t ~= nil and t or ____exports.ROOM_THEMES.prologue -- 422
end -- 420
local UPPER_DIGITS = { -- 425
	"零", -- 425
	"壹", -- 425
	"贰", -- 425
	"叁", -- 425
	"肆", -- 425
	"伍", -- 425
	"陆", -- 425
	"柒", -- 425
	"捌", -- 425
	"玖" -- 425
} -- 425
--- 将 0..100 整数转为传统中文大写数字（零、壹..拾、拾壹..玖拾玖、壹佰）
function ____exports.toChineseUpper(n) -- 428
	local v = math.max( -- 429
		0, -- 429
		math.min( -- 429
			100, -- 429
			math.floor(n) -- 429
		) -- 429
	) -- 429
	if v == 100 then -- 430
		return "壹佰" -- 431
	end -- 431
	if v < 10 then -- 433
		return UPPER_DIGITS[v + 1] -- 434
	end -- 434
	local tens = math.floor(v / 10) -- 436
	local ones = v % 10 -- 437
	local prefix = tens == 1 and "拾" or UPPER_DIGITS[tens + 1] .. "拾" -- 438
	return ones == 0 and prefix or prefix .. UPPER_DIGITS[ones + 1] -- 439
end -- 428
--- 顶点渐变四边形
function ____exports.fillGradQuad(draw, x0, y0, c00, x1, y1, c10, x2, y2, c11, x3, y3, c01) -- 443
	local p0 = Vec2(x0, y0) -- 450
	local p1 = Vec2(x1, y1) -- 451
	local p2 = Vec2(x2, y2) -- 452
	local p3 = Vec2(x3, y3) -- 453
	draw:drawVertices({ -- 454
		{p0, c00}, -- 455
		{p1, c10}, -- 455
		{p2, c11}, -- 455
		{p0, c00}, -- 456
		{p2, c11}, -- 456
		{p3, c01} -- 456
	}) -- 456
end -- 443
--- 竖直方向线性渐变矩形
function ____exports.fillVGradRect(draw, x, y, w, h, bottomCol, topCol) -- 461
	____exports.fillGradQuad( -- 466
		draw, -- 467
		x, -- 468
		y, -- 468
		bottomCol, -- 468
		x + w, -- 469
		y, -- 469
		bottomCol, -- 469
		x + w, -- 470
		y + h, -- 470
		topCol, -- 470
		x, -- 471
		y + h, -- 471
		topCol -- 471
	) -- 471
end -- 461
--- 水平方向线性渐变矩形
function ____exports.fillHGradRect(draw, x, y, w, h, leftCol, rightCol) -- 476
	____exports.fillGradQuad( -- 481
		draw, -- 482
		x, -- 483
		y, -- 483
		leftCol, -- 483
		x + w, -- 484
		y, -- 484
		rightCol, -- 484
		x + w, -- 485
		y + h, -- 485
		rightCol, -- 485
		x, -- 486
		y + h, -- 486
		leftCol -- 486
	) -- 486
end -- 476
--- 径向柔和光晕
function ____exports.fillRadialGlow(draw, cx, cy, rx, ry, innerCol, outerCol, segments) -- 491
	if segments == nil then -- 495
		segments = 18 -- 495
	end -- 495
	if rx <= 0.5 or ry <= 0.5 then -- 497
		return -- 498
	end -- 498
	local center = Vec2(cx, cy) -- 500
	local verts = {} -- 501
	local step = math.pi * 2 / segments -- 502
	local i = 0 -- 503
	do -- 503
		i = 0 -- 504
		while i < segments do -- 504
			local a0 = i * step -- 505
			local a1 = (i + 1) * step -- 506
			verts[#verts + 1] = {center, innerCol} -- 507
			verts[#verts + 1] = { -- 508
				Vec2( -- 508
					cx + math.cos(a0) * rx, -- 508
					cy + math.sin(a0) * ry -- 508
				), -- 508
				outerCol -- 508
			} -- 508
			verts[#verts + 1] = { -- 509
				Vec2( -- 509
					cx + math.cos(a1) * rx, -- 509
					cy + math.sin(a1) * ry -- 509
				), -- 509
				outerCol -- 509
			} -- 509
			i = i + 1 -- 504
		end -- 504
	end -- 504
	draw:drawVertices(verts) -- 511
end -- 491
--- 烟黛渐变轻幕（《饿殍》柔边字幕幕 / 顶部轻带，四周自然消融无硬框）
function ____exports.drawSilkVeil(fallbackDraw, art, id, cx, cy, w, h, tint, opacity, layer) -- 517
	if opacity == nil then -- 522
		opacity = 0.84 -- 522
	end -- 522
	if layer == nil then -- 523
		layer = -1 -- 523
	end -- 523
	if w <= 2 or h <= 2 or opacity <= 0.01 then -- 525
		return -- 526
	end -- 526
	if art:tryPlace( -- 528
		"ink_veil_strip", -- 528
		id, -- 528
		cx, -- 528
		cy, -- 528
		w, -- 528
		h, -- 528
		{ -- 528
			color = ____exports.toColor(tint, 255), -- 528
			opacity = opacity, -- 528
			layer = layer -- 528
		} -- 528
	) then -- 528
		return -- 529
	end -- 529
	local x = cx - w * 0.5 -- 531
	local y = cy - h * 0.5 -- 532
	local fadeW = w * 0.22 -- 533
	local midCol = ____exports.toColor( -- 534
		tint, -- 534
		math.floor(225 * opacity + 0.5) -- 534
	) -- 534
	local zeroCol = Color(tint.r, tint.g, tint.b, 0) -- 535
	____exports.fillHGradRect( -- 536
		fallbackDraw, -- 536
		x, -- 536
		y, -- 536
		fadeW, -- 536
		h, -- 536
		zeroCol, -- 536
		midCol -- 536
	) -- 536
	fallbackDraw:drawRect( -- 537
		Rect( -- 537
			x + fadeW, -- 537
			y, -- 537
			math.max(0, w - fadeW * 2), -- 537
			h -- 537
		), -- 537
		midCol -- 537
	) -- 537
	____exports.fillHGradRect( -- 538
		fallbackDraw, -- 538
		x + w - fadeW, -- 538
		y, -- 538
		fadeW, -- 538
		h, -- 538
		midCol, -- 538
		zeroCol -- 538
	) -- 538
end -- 517
--- 水袖游丝飞白飘带（用于菜单选中态轻拂高光，柔美弧线非粗重墨块）
function ____exports.drawSilkRibbon(fallbackDraw, art, id, cx, cy, w, h, tint, opacity, layer) -- 544
	if opacity == nil then -- 549
		opacity = 0.65 -- 549
	end -- 549
	if layer == nil then -- 550
		layer = 0 -- 550
	end -- 550
	if w <= 2 or h <= 2 or opacity <= 0.01 then -- 552
		return -- 553
	end -- 553
	if art:tryPlace( -- 555
		"ink_ribbon_sweep", -- 555
		id, -- 555
		cx, -- 555
		cy, -- 555
		w, -- 555
		h, -- 555
		{ -- 555
			color = ____exports.toColor(tint, 255), -- 555
			opacity = opacity, -- 555
			layer = layer -- 555
		} -- 555
	) then -- 555
		return -- 556
	end -- 556
	local x = cx - w * 0.5 -- 558
	local y = cy - h * 0.5 -- 559
	____exports.fillHGradRect( -- 560
		fallbackDraw, -- 560
		x, -- 560
		y, -- 560
		w * 0.65, -- 560
		h, -- 560
		____exports.toColor( -- 560
			tint, -- 560
			math.floor(160 * opacity + 0.5) -- 560
		), -- 560
		Color(tint.r, tint.g, tint.b, 0) -- 560
	) -- 560
end -- 544
--- 婉转烟岚流云曲线（赋予标题、驿道长卷、章名以轻盈流动感）
function ____exports.drawMistCurve(art, id, cx, cy, w, h, tint, opacity, layer, facing) -- 566
	if opacity == nil then -- 570
		opacity = 0.36 -- 570
	end -- 570
	if layer == nil then -- 571
		layer = -1 -- 571
	end -- 571
	if facing == nil then -- 572
		facing = 1 -- 572
	end -- 572
	if w <= 4 or h <= 4 or opacity <= 0.01 then -- 574
		return -- 575
	end -- 575
	art:tryPlace( -- 577
		"ink_mist_curve", -- 577
		id, -- 577
		cx, -- 577
		cy, -- 577
		w, -- 577
		h, -- 577
		{ -- 577
			color = ____exports.toColor(tint, 255), -- 577
			opacity = opacity, -- 577
			layer = layer, -- 577
			facing = facing -- 577
		} -- 577
	) -- 577
end -- 566
--- 霜月游丝细线（可选在中点缀一枚极精巧的宋明海棠菱花微结）
function ____exports.drawHairline(overlayDraw, art, id, cx, cy, w, col, alpha, withKnot, layer) -- 583
	if alpha == nil then -- 588
		alpha = 0.72 -- 588
	end -- 588
	if withKnot == nil then -- 589
		withKnot = false -- 589
	end -- 589
	if layer == nil then -- 590
		layer = 2 -- 590
	end -- 590
	if w <= 4 or alpha <= 0.01 then -- 592
		return -- 593
	end -- 593
	if not art:tryPlace( -- 595
		"ink_hairline", -- 595
		id, -- 595
		cx, -- 595
		cy, -- 595
		w, -- 595
		10, -- 595
		{ -- 595
			color = ____exports.toColor(col, 255), -- 595
			opacity = alpha, -- 595
			layer = layer -- 595
		} -- 595
	) then -- 595
		local half = w * 0.5 -- 596
		____exports.fillHGradRect( -- 597
			overlayDraw, -- 597
			cx - half, -- 597
			cy - 0.5, -- 597
			half, -- 597
			1, -- 597
			Color(col.r, col.g, col.b, 0), -- 597
			____exports.toColor(col, 190 * alpha) -- 597
		) -- 597
		____exports.fillHGradRect( -- 598
			overlayDraw, -- 598
			cx, -- 598
			cy - 0.5, -- 598
			half, -- 598
			1, -- 598
			____exports.toColor(col, 190 * alpha), -- 598
			Color(col.r, col.g, col.b, 0) -- 598
		) -- 598
	end -- 598
	if withKnot then -- 600
		art:tryPlace( -- 601
			"ink_knot_ornament", -- 601
			id .. "_knot", -- 601
			cx, -- 601
			cy, -- 601
			88, -- 601
			24, -- 601
			{ -- 601
				color = ____exports.toColor(col, 255), -- 601
				opacity = math.min(1, alpha * 1.15), -- 601
				layer = layer + 1 -- 601
			} -- 601
		) -- 601
	end -- 601
end -- 583
--- 宋明纤细海棠折角（取代笨重双线铁框与像素铜角，带留白呼吸感）
function ____exports.drawFiligreeCorners(overlayDraw, art, id, x, y, w, h, col, alpha, cornerSize, withHairBorder, layer) -- 608
	if alpha == nil then -- 613
		alpha = 0.78 -- 613
	end -- 613
	if cornerSize == nil then -- 614
		cornerSize = 34 -- 614
	end -- 614
	if withHairBorder == nil then -- 615
		withHairBorder = true -- 615
	end -- 615
	if layer == nil then -- 616
		layer = 2 -- 616
	end -- 616
	if alpha <= 0.01 then -- 618
		return -- 619
	end -- 619
	if withHairBorder then -- 621
		overlayDraw:drawRect( -- 622
			Rect(x, y, w, h), -- 622
			Color(0, 0, 0, 0), -- 622
			0.75, -- 622
			____exports.toColor(col, 78 * alpha) -- 622
		) -- 622
	end -- 622
	local half = cornerSize * 0.5 -- 624
	local c = ____exports.toColor(col, 255) -- 625
	local op = alpha -- 626
	art:tryPlace( -- 627
		"ink_corner_fine", -- 627
		id .. "_tl", -- 627
		x + half - 2, -- 627
		y + h - half + 2, -- 627
		cornerSize, -- 627
		cornerSize, -- 627
		{color = c, opacity = op, layer = layer} -- 627
	) -- 627
	art:tryPlace( -- 628
		"ink_corner_fine", -- 628
		id .. "_tr", -- 628
		x + w - half + 2, -- 628
		y + h - half + 2, -- 628
		cornerSize, -- 628
		cornerSize, -- 628
		{facing = -1, color = c, opacity = op, layer = layer} -- 628
	) -- 628
	art:tryPlace( -- 629
		"ink_corner_fine", -- 629
		id .. "_bl", -- 629
		x + half - 2, -- 629
		y + half - 2, -- 629
		cornerSize, -- 629
		cornerSize, -- 629
		{flipY = true, color = c, opacity = op, layer = layer} -- 629
	) -- 629
	art:tryPlace( -- 630
		"ink_corner_fine", -- 630
		id .. "_br", -- 630
		x + w - half + 2, -- 630
		y + half - 2, -- 630
		cornerSize, -- 630
		cornerSize, -- 630
		{ -- 630
			facing = -1, -- 630
			flipY = true, -- 630
			color = c, -- 630
			opacity = op, -- 630
			layer = layer -- 630
		} -- 630
	) -- 630
end -- 608
--- 文人孤印（全屏仅用于主标题落款与北塔登记簿落款，清瘦精致不泛滥）
function ____exports.drawLoneSeal(overlayDraw, art, texts, id, cx, cy, w, h, topChar, botChar, stampCol, textCol, alpha, layer) -- 636
	if alpha == nil then -- 644
		alpha = 0.94 -- 644
	end -- 644
	if layer == nil then -- 645
		layer = 4 -- 645
	end -- 645
	if alpha <= 0.01 then -- 647
		return -- 648
	end -- 648
	if not art:tryPlace( -- 650
		"ink_seal_slender", -- 650
		id, -- 650
		cx, -- 650
		cy, -- 650
		w, -- 650
		h, -- 650
		{ -- 650
			color = ____exports.toColor(stampCol, 255), -- 650
			opacity = alpha, -- 650
			layer = layer -- 650
		} -- 650
	) then -- 650
		overlayDraw:drawRect( -- 651
			Rect(cx - w * 0.42, cy - h * 0.44, w * 0.84, h * 0.88), -- 651
			____exports.toColor(stampCol, 225 * alpha) -- 651
		) -- 651
	end -- 651
	texts:put( -- 653
		"seal", -- 653
		topChar, -- 653
		cx, -- 653
		cy + h * 0.17, -- 653
		____exports.toColor(textCol), -- 653
		0.5, -- 653
		0.5, -- 653
		"Center", -- 653
		0, -- 653
		alpha, -- 653
		0 -- 653
	) -- 653
	texts:put( -- 654
		"seal", -- 654
		botChar, -- 654
		cx, -- 654
		cy - h * 0.18, -- 654
		____exports.toColor(textCol), -- 654
		0.5, -- 654
		0.5, -- 654
		"Center", -- 654
		0, -- 654
		alpha, -- 654
		0 -- 654
	) -- 654
end -- 636
--- 纤巧菱花花蕊点（替换笨重圆点与方印焦点）
function ____exports.drawBlossomDot(overlayDraw, art, id, cx, cy, size, col, alpha, layer) -- 658
	if alpha == nil then -- 663
		alpha = 0.92 -- 663
	end -- 663
	if layer == nil then -- 664
		layer = 4 -- 664
	end -- 664
	if alpha <= 0.01 then -- 666
		return -- 667
	end -- 667
	if not art:tryPlace( -- 669
		"ink_blossom_dot", -- 669
		id, -- 669
		cx, -- 669
		cy, -- 669
		size, -- 669
		size, -- 669
		{ -- 669
			color = ____exports.toColor(col, 255), -- 669
			opacity = alpha, -- 669
			layer = layer -- 669
		} -- 669
	) then -- 669
		____exports.drawDiamond( -- 670
			overlayDraw, -- 670
			cx, -- 670
			cy, -- 670
			size * 0.35, -- 670
			size * 0.35, -- 670
			____exports.toColor(col, 230 * alpha) -- 670
		) -- 670
	end -- 670
end -- 658
--- 清雅霜银发丝微框键位（去土黄、去厚底）
function ____exports.drawSilkKeycap(overlayDraw, texts, x, y, w, h, keyText, accent, alpha, urgent) -- 675
	if alpha == nil then -- 681
		alpha = 1 -- 681
	end -- 681
	if urgent == nil then -- 682
		urgent = false -- 682
	end -- 682
	local bg = urgent and ____exports.toColor(____exports.PALETTE.rougeSoft, 200 * alpha) or Color( -- 684
		14, -- 684
		17, -- 684
		25, -- 684
		math.floor(186 * alpha + 0.5) -- 684
	) -- 684
	local bd = ____exports.toColor(urgent and ____exports.PALETTE.crimsonCore or accent, (urgent and 225 or 165) * alpha) -- 685
	overlayDraw:drawRect( -- 686
		Rect(x, y, w, h), -- 686
		bg, -- 686
		0.85, -- 686
		bd -- 686
	) -- 686
	local tc = urgent and ____exports.toColor(____exports.PALETTE.sealText) or ____exports.toColor(____exports.PALETTE.textBright) -- 687
	texts:put( -- 688
		"xs", -- 688
		keyText, -- 688
		x + w * 0.5, -- 688
		y + h * 0.5, -- 688
		tc, -- 688
		0.5, -- 688
		0.5, -- 688
		"Center", -- 688
		0.5, -- 688
		alpha, -- 688
		urgent and 0 or 0.08 -- 688
	) -- 688
end -- 675
--- 以下四项仅为 stage/props/actors 既有调用保留兼容，新 UI 一律使用上述清雅水墨原语
function ____exports.fillSkewRect(draw, x, y, w, h, skew, fill, borderW, borderCol) -- 692
	if borderW == nil then -- 695
		borderW = 0 -- 695
	end -- 695
	if w <= 0 or h <= 0 then -- 697
		return -- 698
	end -- 698
	local pts = { -- 700
		Vec2(x, y), -- 701
		Vec2(x + w, y), -- 702
		Vec2(x + w + skew, y + h), -- 703
		Vec2(x + skew, y + h) -- 704
	} -- 704
	if borderW > 0 and borderCol ~= nil then -- 706
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 707
	else -- 707
		draw:drawPolygon(pts, fill) -- 709
	end -- 709
end -- 692
function ____exports.fillChamferBox(draw, x, y, w, h, cut, fill, borderW, borderCol) -- 713
	if borderW == nil then -- 716
		borderW = 0 -- 716
	end -- 716
	local c = math.min(cut, w * 0.3, h * 0.3) -- 718
	local pts = { -- 719
		Vec2(x, y), -- 720
		Vec2(x + w - c, y), -- 721
		Vec2(x + w, y + c), -- 722
		Vec2(x + w, y + h), -- 723
		Vec2(x + c, y + h), -- 724
		Vec2(x, y + h - c) -- 725
	} -- 725
	if borderW > 0 and borderCol ~= nil then -- 727
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 728
	else -- 728
		draw:drawPolygon(pts, fill) -- 730
	end -- 730
end -- 713
function ____exports.visualTextWidth(text, fontSize) -- 752
	local units = 0 -- 753
	local i = 0 -- 754
	do -- 754
		i = 0 -- 755
		while i < #text do -- 755
			local b = __TS__StringCharCodeAt(text, i) -- 756
			if b < 128 then -- 757
				units = units + 0.56 -- 758
			elseif b >= 192 then -- 759
				units = units + 1.02 -- 760
			end -- 760
			i = i + 1 -- 755
		end -- 755
	end -- 755
	return units * fontSize -- 763
end -- 752
function ____exports.drawHazardStripes(draw, x, y, w, h, pitch, col) -- 766
	local sw = pitch * 0.45 -- 771
	local cur = x - h -- 772
	while cur < x + w do -- 773
		local x0 = math.max(x, cur) -- 774
		local x1 = math.min(x + w, cur + sw) -- 775
		local tx0 = math.max(x, cur + h) -- 776
		local tx1 = math.min(x + w, cur + h + sw) -- 777
		if x1 > x0 and tx1 > tx0 then -- 778
			draw:drawPolygon( -- 779
				{ -- 779
					Vec2(x0, y), -- 780
					Vec2(x1, y), -- 781
					Vec2(tx1, y + h), -- 782
					Vec2(tx0, y + h) -- 783
				}, -- 783
				col -- 784
			) -- 784
		end -- 784
		cur = cur + pitch -- 786
	end -- 786
end -- 766
return ____exports -- 766
