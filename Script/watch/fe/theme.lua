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
function ____exports.drawDiamond(draw, cx, cy, rx, ry, fill, borderW, borderCol) -- 738
	if borderW == nil then -- 741
		borderW = 0 -- 741
	end -- 741
	local pts = { -- 743
		Vec2(cx, cy + ry), -- 744
		Vec2(cx + rx, cy), -- 745
		Vec2(cx, cy - ry), -- 746
		Vec2(cx - rx, cy) -- 747
	} -- 747
	if borderW > 0 and borderCol ~= nil then -- 749
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 750
	else -- 750
		draw:drawPolygon(pts, fill) -- 752
	end -- 752
end -- 738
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
	city_night = { -- 375
		"prologue", -- 375
		"宁村夜城 · 穿城赴门", -- 375
		"宁村夜城", -- 375
		"护紧怀里的红布袋与宁村所铜腰牌，从周家后屋穿过集市与军粮棚，直赴北城门。", -- 375
		"壹", -- 375
		"第壹幕" -- 375
	}, -- 375
	north_road = { -- 376
		"outside", -- 376
		"北塔山道 · 破晓护送", -- 376
		"北塔山道", -- 376
		"背起小满沿城外山道北上，在山腰避风棚改制火铳，护她直抵北塔灯下。", -- 376
		"贰", -- 376
		"第贰幕" -- 376
	}, -- 376
	["s1-crossroad"] = { -- 377
		"street", -- 377
		"街道 · 十字街", -- 377
		"十字街", -- 377
		"井背可退，转角火器压近。从街口选外街或布行继续北上。", -- 377
		"贰", -- 377
		"第贰章" -- 377
	}, -- 377
	["s2-drygoods"] = { -- 378
		"street", -- 378
		"街道 · 布行", -- 378
		"布行", -- 378
		"外街短跨或入布行放窗板，两路穿过敌阵同通牌楼。", -- 378
		"贰", -- 378
		"第贰章" -- 378
	}, -- 378
	["s3-archway"] = { -- 379
		"street", -- 379
		"街道 · 牌楼后巷", -- 379
		"牌楼后巷", -- 379
		"登装卸坡探清火线，或沿墙脚绕行，候检门前再汇合。", -- 379
		"贰", -- 379
		"第贰章" -- 379
	}, -- 379
	["c1-yard"] = { -- 380
		"checkpoint", -- 380
		"检查站 · 候检院", -- 380
		"候检院", -- 380
		"队栏与查验台层层挡路，转到门背抬起横锁方能带她过院。", -- 380
		"叁", -- 380
		"第叁章" -- 380
	}, -- 380
	["c2-granary"] = { -- 381
		"checkpoint", -- 381
		"检查站 · 军粮棚", -- 381
		"军粮棚", -- 381
		"先落木帘或架残盾，将红布车推入轮窝并抬起连杆锁。", -- 381
		"叁", -- 381
		"第叁章" -- 381
	}, -- 381
	gatepath = { -- 382
		"outside", -- 382
		"城外 · 兄妹同行", -- 382
		"兄妹同行", -- 382
		"城门未隔断二人。牵起她的手，沿平路往高石阶走去。", -- 382
		"伍", -- 382
		"第伍章" -- 382
	}, -- 382
	escort1 = { -- 383
		"outside", -- 383
		"城外巷路 · 第一段护送", -- 383
		"护送巷路", -- 383
		"背起跑乏的小满穿过巷口火线，借慢时换弹突出重围。", -- 383
		"伍", -- 383
		"第伍章" -- 383
	}, -- 383
	escort2 = { -- 384
		"checkpoint", -- 384
		"粮棚 · 第二段取材", -- 384
		"粮棚取材", -- 384
		"高低两路暗藏木纹筹与铃纹筹，沿途收齐好在工台改制。", -- 384
		"陆", -- 384
		"第陆章" -- 384
	}, -- 384
	escort3 = { -- 385
		"forest", -- 385
		"山腰工台 · 第三段改制", -- 385
		"山腰工台", -- 385
		"暂放小满，择引路灯铳或回声铳改制试射，再背起前行。", -- 385
		"陆", -- 385
		"第陆章" -- 385
	}, -- 385
	escort4 = { -- 386
		"forest", -- 386
		"山道 · 第四段脱身", -- 386
		"山道脱身", -- 386
		"窄道追兵紧逼，在慢时连线与伏身翻滚间夺出一条生路。", -- 386
		"柒", -- 386
		"第柒章" -- 386
	}, -- 386
	escort5 = { -- 387
		"tower", -- 387
		"塔前山道 · 第五段", -- 387
		"塔前山道", -- 387
		"北塔孤灯已在前方。带着改制火铳护她走完最后一段山路。", -- 387
		"柒", -- 387
		"第柒章" -- 387
	}, -- 387
	museum = { -- 388
		"prologue", -- 388
		"博物馆 · 西厅", -- 388
		"西厅", -- 388
		"玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 388
		"番", -- 388
		"番外" -- 388
	}, -- 388
	tutorial = { -- 389
		"checkpoint", -- 389
		"北城习场 · 初演指引", -- 389
		"北城习场", -- 389
		"先在这里练熟走位、掩体、机关与潜行，再踏上赴塔长路。", -- 389
		"习", -- 389
		"初习" -- 389
	} -- 389
} -- 389
local VARIANT_BACKDROPS = { -- 392
	city_night = "prologue", -- 393
	north_road = "escort_ridge", -- 394
	["s1-crossroad"] = "crossroad_drygoods", -- 395
	["s2-drygoods"] = "crossroad_drygoods", -- 396
	["s3-archway"] = "archway_yard", -- 397
	["c1-yard"] = "archway_yard", -- 398
	["c2-granary"] = "granary", -- 399
	gatepath = "escort_ridge", -- 400
	escort1 = "escort_ridge", -- 401
	escort2 = "granary", -- 402
	escort3 = "forest", -- 403
	escort4 = "escort_ridge", -- 404
	escort5 = "tower", -- 405
	museum = "museum", -- 406
	tutorial = "archway_yard" -- 407
} -- 407
for key in pairs(ROOM_VARIANTS) do -- 410
	local baseKey, titleZh, shortNameZh, introWhisper, numZh, actZh = table.unpack(ROOM_VARIANTS[key], 1, 6) -- 411
	local base = ____exports.ROOM_THEMES[baseKey] -- 412
	local backdropKey = VARIANT_BACKDROPS[key] or baseKey -- 413
	local soldierPath = key == "gatepath" or key == "north_road" or __TS__StringStartsWith(key, "escort") -- 414
	____exports.ROOM_THEMES[key] = __TS__ObjectAssign({}, base, { -- 415
		key = key, -- 416
		backdropKey = backdropKey, -- 416
		titleZh = titleZh, -- 416
		shortNameZh = shortNameZh, -- 416
		introWhisper = introWhisper, -- 416
		numeralZh = numZh or (soldierPath and ____exports.ROOM_THEMES.outside.numeralZh or base.numeralZh), -- 417
		actCode = actZh or (soldierPath and ____exports.ROOM_THEMES.outside.actCode or base.actCode), -- 418
		lineTag = soldierPath and "周戍" or base.lineTag, -- 419
		volumeTagZh = soldierPath and "周戍线 · 护送" or base.volumeTagZh -- 420
	}) -- 420
end -- 420
function ____exports.themeOf(key) -- 424
	local t = ____exports.ROOM_THEMES[key] -- 425
	return t ~= nil and t or ____exports.ROOM_THEMES.prologue -- 426
end -- 424
local UPPER_DIGITS = { -- 429
	"零", -- 429
	"壹", -- 429
	"贰", -- 429
	"叁", -- 429
	"肆", -- 429
	"伍", -- 429
	"陆", -- 429
	"柒", -- 429
	"捌", -- 429
	"玖" -- 429
} -- 429
--- 将 0..100 整数转为传统中文大写数字（零、壹..拾、拾壹..玖拾玖、壹佰）
function ____exports.toChineseUpper(n) -- 432
	local v = math.max( -- 433
		0, -- 433
		math.min( -- 433
			100, -- 433
			math.floor(n) -- 433
		) -- 433
	) -- 433
	if v == 100 then -- 434
		return "壹佰" -- 435
	end -- 435
	if v < 10 then -- 437
		return UPPER_DIGITS[v + 1] -- 438
	end -- 438
	local tens = math.floor(v / 10) -- 440
	local ones = v % 10 -- 441
	local prefix = tens == 1 and "拾" or UPPER_DIGITS[tens + 1] .. "拾" -- 442
	return ones == 0 and prefix or prefix .. UPPER_DIGITS[ones + 1] -- 443
end -- 432
--- 顶点渐变四边形
function ____exports.fillGradQuad(draw, x0, y0, c00, x1, y1, c10, x2, y2, c11, x3, y3, c01) -- 447
	local p0 = Vec2(x0, y0) -- 454
	local p1 = Vec2(x1, y1) -- 455
	local p2 = Vec2(x2, y2) -- 456
	local p3 = Vec2(x3, y3) -- 457
	draw:drawVertices({ -- 458
		{p0, c00}, -- 459
		{p1, c10}, -- 459
		{p2, c11}, -- 459
		{p0, c00}, -- 460
		{p2, c11}, -- 460
		{p3, c01} -- 460
	}) -- 460
end -- 447
--- 竖直方向线性渐变矩形
function ____exports.fillVGradRect(draw, x, y, w, h, bottomCol, topCol) -- 465
	____exports.fillGradQuad( -- 470
		draw, -- 471
		x, -- 472
		y, -- 472
		bottomCol, -- 472
		x + w, -- 473
		y, -- 473
		bottomCol, -- 473
		x + w, -- 474
		y + h, -- 474
		topCol, -- 474
		x, -- 475
		y + h, -- 475
		topCol -- 475
	) -- 475
end -- 465
--- 水平方向线性渐变矩形
function ____exports.fillHGradRect(draw, x, y, w, h, leftCol, rightCol) -- 480
	____exports.fillGradQuad( -- 485
		draw, -- 486
		x, -- 487
		y, -- 487
		leftCol, -- 487
		x + w, -- 488
		y, -- 488
		rightCol, -- 488
		x + w, -- 489
		y + h, -- 489
		rightCol, -- 489
		x, -- 490
		y + h, -- 490
		leftCol -- 490
	) -- 490
end -- 480
--- 径向柔和光晕
function ____exports.fillRadialGlow(draw, cx, cy, rx, ry, innerCol, outerCol, segments) -- 495
	if segments == nil then -- 499
		segments = 18 -- 499
	end -- 499
	if rx <= 0.5 or ry <= 0.5 then -- 501
		return -- 502
	end -- 502
	local center = Vec2(cx, cy) -- 504
	local verts = {} -- 505
	local step = math.pi * 2 / segments -- 506
	local i = 0 -- 507
	do -- 507
		i = 0 -- 508
		while i < segments do -- 508
			local a0 = i * step -- 509
			local a1 = (i + 1) * step -- 510
			verts[#verts + 1] = {center, innerCol} -- 511
			verts[#verts + 1] = { -- 512
				Vec2( -- 512
					cx + math.cos(a0) * rx, -- 512
					cy + math.sin(a0) * ry -- 512
				), -- 512
				outerCol -- 512
			} -- 512
			verts[#verts + 1] = { -- 513
				Vec2( -- 513
					cx + math.cos(a1) * rx, -- 513
					cy + math.sin(a1) * ry -- 513
				), -- 513
				outerCol -- 513
			} -- 513
			i = i + 1 -- 508
		end -- 508
	end -- 508
	draw:drawVertices(verts) -- 515
end -- 495
--- 烟黛渐变轻幕（《饿殍》柔边字幕幕 / 顶部轻带，四周自然消融无硬框）
function ____exports.drawSilkVeil(fallbackDraw, art, id, cx, cy, w, h, tint, opacity, layer) -- 521
	if opacity == nil then -- 526
		opacity = 0.84 -- 526
	end -- 526
	if layer == nil then -- 527
		layer = -1 -- 527
	end -- 527
	if w <= 2 or h <= 2 or opacity <= 0.01 then -- 529
		return -- 530
	end -- 530
	if art:tryPlace( -- 532
		"ink_veil_strip", -- 532
		id, -- 532
		cx, -- 532
		cy, -- 532
		w, -- 532
		h, -- 532
		{ -- 532
			color = ____exports.toColor(tint, 255), -- 532
			opacity = opacity, -- 532
			layer = layer -- 532
		} -- 532
	) then -- 532
		return -- 533
	end -- 533
	local x = cx - w * 0.5 -- 535
	local y = cy - h * 0.5 -- 536
	local fadeW = w * 0.22 -- 537
	local midCol = ____exports.toColor( -- 538
		tint, -- 538
		math.floor(225 * opacity + 0.5) -- 538
	) -- 538
	local zeroCol = Color(tint.r, tint.g, tint.b, 0) -- 539
	____exports.fillHGradRect( -- 540
		fallbackDraw, -- 540
		x, -- 540
		y, -- 540
		fadeW, -- 540
		h, -- 540
		zeroCol, -- 540
		midCol -- 540
	) -- 540
	fallbackDraw:drawRect( -- 541
		Rect( -- 541
			x + fadeW, -- 541
			y, -- 541
			math.max(0, w - fadeW * 2), -- 541
			h -- 541
		), -- 541
		midCol -- 541
	) -- 541
	____exports.fillHGradRect( -- 542
		fallbackDraw, -- 542
		x + w - fadeW, -- 542
		y, -- 542
		fadeW, -- 542
		h, -- 542
		midCol, -- 542
		zeroCol -- 542
	) -- 542
end -- 521
--- 水袖游丝飞白飘带（用于菜单选中态轻拂高光，柔美弧线非粗重墨块）
function ____exports.drawSilkRibbon(fallbackDraw, art, id, cx, cy, w, h, tint, opacity, layer) -- 548
	if opacity == nil then -- 553
		opacity = 0.65 -- 553
	end -- 553
	if layer == nil then -- 554
		layer = 0 -- 554
	end -- 554
	if w <= 2 or h <= 2 or opacity <= 0.01 then -- 556
		return -- 557
	end -- 557
	if art:tryPlace( -- 559
		"ink_ribbon_sweep", -- 559
		id, -- 559
		cx, -- 559
		cy, -- 559
		w, -- 559
		h, -- 559
		{ -- 559
			color = ____exports.toColor(tint, 255), -- 559
			opacity = opacity, -- 559
			layer = layer -- 559
		} -- 559
	) then -- 559
		return -- 560
	end -- 560
	local x = cx - w * 0.5 -- 562
	local y = cy - h * 0.5 -- 563
	____exports.fillHGradRect( -- 564
		fallbackDraw, -- 564
		x, -- 564
		y, -- 564
		w * 0.65, -- 564
		h, -- 564
		____exports.toColor( -- 564
			tint, -- 564
			math.floor(160 * opacity + 0.5) -- 564
		), -- 564
		Color(tint.r, tint.g, tint.b, 0) -- 564
	) -- 564
end -- 548
--- 婉转烟岚流云曲线（赋予标题、驿道长卷、章名以轻盈流动感）
function ____exports.drawMistCurve(art, id, cx, cy, w, h, tint, opacity, layer, facing) -- 570
	if opacity == nil then -- 574
		opacity = 0.36 -- 574
	end -- 574
	if layer == nil then -- 575
		layer = -1 -- 575
	end -- 575
	if facing == nil then -- 576
		facing = 1 -- 576
	end -- 576
	if w <= 4 or h <= 4 or opacity <= 0.01 then -- 578
		return -- 579
	end -- 579
	art:tryPlace( -- 581
		"ink_mist_curve", -- 581
		id, -- 581
		cx, -- 581
		cy, -- 581
		w, -- 581
		h, -- 581
		{ -- 581
			color = ____exports.toColor(tint, 255), -- 581
			opacity = opacity, -- 581
			layer = layer, -- 581
			facing = facing -- 581
		} -- 581
	) -- 581
end -- 570
--- 霜月游丝细线（可选在中点缀一枚极精巧的宋明海棠菱花微结）
function ____exports.drawHairline(overlayDraw, art, id, cx, cy, w, col, alpha, withKnot, layer) -- 587
	if alpha == nil then -- 592
		alpha = 0.72 -- 592
	end -- 592
	if withKnot == nil then -- 593
		withKnot = false -- 593
	end -- 593
	if layer == nil then -- 594
		layer = 2 -- 594
	end -- 594
	if w <= 4 or alpha <= 0.01 then -- 596
		return -- 597
	end -- 597
	if not art:tryPlace( -- 599
		"ink_hairline", -- 599
		id, -- 599
		cx, -- 599
		cy, -- 599
		w, -- 599
		10, -- 599
		{ -- 599
			color = ____exports.toColor(col, 255), -- 599
			opacity = alpha, -- 599
			layer = layer -- 599
		} -- 599
	) then -- 599
		local half = w * 0.5 -- 600
		____exports.fillHGradRect( -- 601
			overlayDraw, -- 601
			cx - half, -- 601
			cy - 0.5, -- 601
			half, -- 601
			1, -- 601
			Color(col.r, col.g, col.b, 0), -- 601
			____exports.toColor(col, 190 * alpha) -- 601
		) -- 601
		____exports.fillHGradRect( -- 602
			overlayDraw, -- 602
			cx, -- 602
			cy - 0.5, -- 602
			half, -- 602
			1, -- 602
			____exports.toColor(col, 190 * alpha), -- 602
			Color(col.r, col.g, col.b, 0) -- 602
		) -- 602
	end -- 602
	if withKnot then -- 604
		art:tryPlace( -- 605
			"ink_knot_ornament", -- 605
			id .. "_knot", -- 605
			cx, -- 605
			cy, -- 605
			88, -- 605
			24, -- 605
			{ -- 605
				color = ____exports.toColor(col, 255), -- 605
				opacity = math.min(1, alpha * 1.15), -- 605
				layer = layer + 1 -- 605
			} -- 605
		) -- 605
	end -- 605
end -- 587
--- 宋明纤细海棠折角（取代笨重双线铁框与像素铜角，带留白呼吸感）
function ____exports.drawFiligreeCorners(overlayDraw, art, id, x, y, w, h, col, alpha, cornerSize, withHairBorder, layer) -- 612
	if alpha == nil then -- 617
		alpha = 0.78 -- 617
	end -- 617
	if cornerSize == nil then -- 618
		cornerSize = 34 -- 618
	end -- 618
	if withHairBorder == nil then -- 619
		withHairBorder = true -- 619
	end -- 619
	if layer == nil then -- 620
		layer = 2 -- 620
	end -- 620
	if alpha <= 0.01 then -- 622
		return -- 623
	end -- 623
	if withHairBorder then -- 625
		overlayDraw:drawRect( -- 626
			Rect(x, y, w, h), -- 626
			Color(0, 0, 0, 0), -- 626
			0.75, -- 626
			____exports.toColor(col, 78 * alpha) -- 626
		) -- 626
	end -- 626
	local half = cornerSize * 0.5 -- 628
	local c = ____exports.toColor(col, 255) -- 629
	local op = alpha -- 630
	art:tryPlace( -- 631
		"ink_corner_fine", -- 631
		id .. "_tl", -- 631
		x + half - 2, -- 631
		y + h - half + 2, -- 631
		cornerSize, -- 631
		cornerSize, -- 631
		{color = c, opacity = op, layer = layer} -- 631
	) -- 631
	art:tryPlace( -- 632
		"ink_corner_fine", -- 632
		id .. "_tr", -- 632
		x + w - half + 2, -- 632
		y + h - half + 2, -- 632
		cornerSize, -- 632
		cornerSize, -- 632
		{facing = -1, color = c, opacity = op, layer = layer} -- 632
	) -- 632
	art:tryPlace( -- 633
		"ink_corner_fine", -- 633
		id .. "_bl", -- 633
		x + half - 2, -- 633
		y + half - 2, -- 633
		cornerSize, -- 633
		cornerSize, -- 633
		{flipY = true, color = c, opacity = op, layer = layer} -- 633
	) -- 633
	art:tryPlace( -- 634
		"ink_corner_fine", -- 634
		id .. "_br", -- 634
		x + w - half + 2, -- 634
		y + half - 2, -- 634
		cornerSize, -- 634
		cornerSize, -- 634
		{ -- 634
			facing = -1, -- 634
			flipY = true, -- 634
			color = c, -- 634
			opacity = op, -- 634
			layer = layer -- 634
		} -- 634
	) -- 634
end -- 612
--- 文人孤印（全屏仅用于主标题落款与北塔登记簿落款，清瘦精致不泛滥）
function ____exports.drawLoneSeal(overlayDraw, art, texts, id, cx, cy, w, h, topChar, botChar, stampCol, textCol, alpha, layer) -- 640
	if alpha == nil then -- 648
		alpha = 0.94 -- 648
	end -- 648
	if layer == nil then -- 649
		layer = 4 -- 649
	end -- 649
	if alpha <= 0.01 then -- 651
		return -- 652
	end -- 652
	if not art:tryPlace( -- 654
		"ink_seal_slender", -- 654
		id, -- 654
		cx, -- 654
		cy, -- 654
		w, -- 654
		h, -- 654
		{ -- 654
			color = ____exports.toColor(stampCol, 255), -- 654
			opacity = alpha, -- 654
			layer = layer -- 654
		} -- 654
	) then -- 654
		overlayDraw:drawRect( -- 655
			Rect(cx - w * 0.42, cy - h * 0.44, w * 0.84, h * 0.88), -- 655
			____exports.toColor(stampCol, 225 * alpha) -- 655
		) -- 655
	end -- 655
	texts:put( -- 657
		"seal", -- 657
		topChar, -- 657
		cx, -- 657
		cy + h * 0.17, -- 657
		____exports.toColor(textCol), -- 657
		0.5, -- 657
		0.5, -- 657
		"Center", -- 657
		0, -- 657
		alpha, -- 657
		0 -- 657
	) -- 657
	texts:put( -- 658
		"seal", -- 658
		botChar, -- 658
		cx, -- 658
		cy - h * 0.18, -- 658
		____exports.toColor(textCol), -- 658
		0.5, -- 658
		0.5, -- 658
		"Center", -- 658
		0, -- 658
		alpha, -- 658
		0 -- 658
	) -- 658
end -- 640
--- 纤巧菱花花蕊点（替换笨重圆点与方印焦点）
function ____exports.drawBlossomDot(overlayDraw, art, id, cx, cy, size, col, alpha, layer) -- 662
	if alpha == nil then -- 667
		alpha = 0.92 -- 667
	end -- 667
	if layer == nil then -- 668
		layer = 4 -- 668
	end -- 668
	if alpha <= 0.01 then -- 670
		return -- 671
	end -- 671
	if not art:tryPlace( -- 673
		"ink_blossom_dot", -- 673
		id, -- 673
		cx, -- 673
		cy, -- 673
		size, -- 673
		size, -- 673
		{ -- 673
			color = ____exports.toColor(col, 255), -- 673
			opacity = alpha, -- 673
			layer = layer -- 673
		} -- 673
	) then -- 673
		____exports.drawDiamond( -- 674
			overlayDraw, -- 674
			cx, -- 674
			cy, -- 674
			size * 0.35, -- 674
			size * 0.35, -- 674
			____exports.toColor(col, 230 * alpha) -- 674
		) -- 674
	end -- 674
end -- 662
--- 清雅霜银发丝微框键位（去土黄、去厚底）
function ____exports.drawSilkKeycap(overlayDraw, texts, x, y, w, h, keyText, accent, alpha, urgent) -- 679
	if alpha == nil then -- 685
		alpha = 1 -- 685
	end -- 685
	if urgent == nil then -- 686
		urgent = false -- 686
	end -- 686
	local bg = urgent and ____exports.toColor(____exports.PALETTE.rougeSoft, 200 * alpha) or Color( -- 688
		14, -- 688
		17, -- 688
		25, -- 688
		math.floor(186 * alpha + 0.5) -- 688
	) -- 688
	local bd = ____exports.toColor(urgent and ____exports.PALETTE.crimsonCore or accent, (urgent and 225 or 165) * alpha) -- 689
	overlayDraw:drawRect( -- 690
		Rect(x, y, w, h), -- 690
		bg, -- 690
		0.85, -- 690
		bd -- 690
	) -- 690
	local tc = urgent and ____exports.toColor(____exports.PALETTE.sealText) or ____exports.toColor(____exports.PALETTE.textBright) -- 691
	texts:put( -- 692
		"xs", -- 692
		keyText, -- 692
		x + w * 0.5, -- 692
		y + h * 0.5, -- 692
		tc, -- 692
		0.5, -- 692
		0.5, -- 692
		"Center", -- 692
		0.5, -- 692
		alpha, -- 692
		urgent and 0 or 0.08 -- 692
	) -- 692
end -- 679
--- 以下四项仅为 stage/props/actors 既有调用保留兼容，新 UI 一律使用上述清雅水墨原语
function ____exports.fillSkewRect(draw, x, y, w, h, skew, fill, borderW, borderCol) -- 696
	if borderW == nil then -- 699
		borderW = 0 -- 699
	end -- 699
	if w <= 0 or h <= 0 then -- 701
		return -- 702
	end -- 702
	local pts = { -- 704
		Vec2(x, y), -- 705
		Vec2(x + w, y), -- 706
		Vec2(x + w + skew, y + h), -- 707
		Vec2(x + skew, y + h) -- 708
	} -- 708
	if borderW > 0 and borderCol ~= nil then -- 710
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 711
	else -- 711
		draw:drawPolygon(pts, fill) -- 713
	end -- 713
end -- 696
function ____exports.fillChamferBox(draw, x, y, w, h, cut, fill, borderW, borderCol) -- 717
	if borderW == nil then -- 720
		borderW = 0 -- 720
	end -- 720
	local c = math.min(cut, w * 0.3, h * 0.3) -- 722
	local pts = { -- 723
		Vec2(x, y), -- 724
		Vec2(x + w - c, y), -- 725
		Vec2(x + w, y + c), -- 726
		Vec2(x + w, y + h), -- 727
		Vec2(x + c, y + h), -- 728
		Vec2(x, y + h - c) -- 729
	} -- 729
	if borderW > 0 and borderCol ~= nil then -- 731
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 732
	else -- 732
		draw:drawPolygon(pts, fill) -- 734
	end -- 734
end -- 717
function ____exports.visualTextWidth(text, fontSize) -- 756
	local units = 0 -- 757
	local i = 0 -- 758
	do -- 758
		i = 0 -- 759
		while i < #text do -- 759
			local b = __TS__StringCharCodeAt(text, i) -- 760
			if b < 128 then -- 761
				units = units + 0.56 -- 762
			elseif b >= 192 then -- 763
				units = units + 1.02 -- 764
			end -- 764
			i = i + 1 -- 759
		end -- 759
	end -- 759
	return units * fontSize -- 767
end -- 756
function ____exports.drawHazardStripes(draw, x, y, w, h, pitch, col) -- 770
	local sw = pitch * 0.45 -- 775
	local cur = x - h -- 776
	while cur < x + w do -- 777
		local x0 = math.max(x, cur) -- 778
		local x1 = math.min(x + w, cur + sw) -- 779
		local tx0 = math.max(x, cur + h) -- 780
		local tx1 = math.min(x + w, cur + h + sw) -- 781
		if x1 > x0 and tx1 > tx0 then -- 782
			draw:drawPolygon( -- 783
				{ -- 783
					Vec2(x0, y), -- 784
					Vec2(x1, y), -- 785
					Vec2(tx1, y + h), -- 786
					Vec2(tx0, y + h) -- 787
				}, -- 787
				col -- 788
			) -- 788
		end -- 788
		cur = cur + pitch -- 790
	end -- 790
end -- 770
return ____exports -- 770
