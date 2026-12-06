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
function ____exports.drawDiamond(draw, cx, cy, rx, ry, fill, borderW, borderCol) -- 740
	if borderW == nil then -- 740
		borderW = 0 -- 743
	end -- 743
	local pts = { -- 745
		Vec2(cx, cy + ry), -- 746
		Vec2(cx + rx, cy), -- 747
		Vec2(cx, cy - ry), -- 748
		Vec2(cx - rx, cy) -- 749
	} -- 749
	if borderW > 0 and borderCol ~= nil then -- 749
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 752
	else -- 752
		draw:drawPolygon(pts, fill) -- 754
	end -- 754
end -- 740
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
	xiaoman_journey = { -- 377
		"outside", -- 377
		"独赴北塔 · 向西守望", -- 377
		"独赴北塔", -- 377
		"城门已合。沿着悬挑栈台、荒村暗渠与夜松密林一路向北，去点亮北塔西窗的灯。", -- 377
		"贰", -- 377
		"第贰幕" -- 377
	}, -- 377
	["s1-crossroad"] = { -- 378
		"street", -- 378
		"街道 · 十字街", -- 378
		"十字街", -- 378
		"井背可退，转角火器压近。从街口选外街或布行继续北上。", -- 378
		"贰", -- 378
		"第贰章" -- 378
	}, -- 378
	["s2-drygoods"] = { -- 379
		"street", -- 379
		"街道 · 布行", -- 379
		"布行", -- 379
		"外街短跨或入布行放窗板，两路穿过敌阵同通牌楼。", -- 379
		"贰", -- 379
		"第贰章" -- 379
	}, -- 379
	["s3-archway"] = { -- 380
		"street", -- 380
		"街道 · 牌楼后巷", -- 380
		"牌楼后巷", -- 380
		"登装卸坡探清火线，或沿墙脚绕行，候检门前再汇合。", -- 380
		"贰", -- 380
		"第贰章" -- 380
	}, -- 380
	["c1-yard"] = { -- 381
		"checkpoint", -- 381
		"检查站 · 候检院", -- 381
		"候检院", -- 381
		"队栏与查验台层层挡路，转到门背抬起横锁方能带她过院。", -- 381
		"叁", -- 381
		"第叁章" -- 381
	}, -- 381
	["c2-granary"] = { -- 382
		"checkpoint", -- 382
		"检查站 · 军粮棚", -- 382
		"军粮棚", -- 382
		"先落木帘或架残盾，将红布车推入轮窝并抬起连杆锁。", -- 382
		"叁", -- 382
		"第叁章" -- 382
	}, -- 382
	gatepath = { -- 383
		"outside", -- 383
		"城外 · 兄妹同行", -- 383
		"兄妹同行", -- 383
		"城门未隔断二人。牵起她的手，沿平路往高石阶走去。", -- 383
		"伍", -- 383
		"第伍章" -- 383
	}, -- 383
	escort1 = { -- 384
		"outside", -- 384
		"城外巷路 · 第一段护送", -- 384
		"护送巷路", -- 384
		"背起跑乏的小满穿过巷口火线，借慢时换弹突出重围。", -- 384
		"伍", -- 384
		"第伍章" -- 384
	}, -- 384
	escort2 = { -- 385
		"checkpoint", -- 385
		"粮棚 · 第二段取材", -- 385
		"粮棚取材", -- 385
		"高低两路暗藏木纹筹与铃纹筹，沿途收齐好在工台改制。", -- 385
		"陆", -- 385
		"第陆章" -- 385
	}, -- 385
	escort3 = { -- 386
		"forest", -- 386
		"山腰工台 · 第三段改制", -- 386
		"山腰工台", -- 386
		"暂放小满，择引路灯铳或回声铳改制试射，再背起前行。", -- 386
		"陆", -- 386
		"第陆章" -- 386
	}, -- 386
	escort4 = { -- 387
		"forest", -- 387
		"山道 · 第四段脱身", -- 387
		"山道脱身", -- 387
		"窄道追兵紧逼，在慢时连线与伏身翻滚间夺出一条生路。", -- 387
		"柒", -- 387
		"第柒章" -- 387
	}, -- 387
	escort5 = { -- 388
		"tower", -- 388
		"塔前山道 · 第五段", -- 388
		"塔前山道", -- 388
		"北塔孤灯已在前方。带着改制火铳护她走完最后一段山路。", -- 388
		"柒", -- 388
		"第柒章" -- 388
	}, -- 388
	museum = { -- 389
		"prologue", -- 389
		"博物馆 · 西厅", -- 389
		"西厅", -- 389
		"玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 389
		"番", -- 389
		"番外" -- 389
	}, -- 389
	tutorial = { -- 390
		"checkpoint", -- 390
		"北城习场 · 初演指引", -- 390
		"北城习场", -- 390
		"先在这里练熟走位、掩体、机关与潜行，再踏上赴塔长路。", -- 390
		"习", -- 390
		"初习" -- 390
	} -- 390
} -- 390
local VARIANT_BACKDROPS = { -- 393
	city_night = "prologue", -- 394
	north_road = "escort_ridge", -- 395
	xiaoman_journey = "outside", -- 396
	["s1-crossroad"] = "crossroad_drygoods", -- 397
	["s2-drygoods"] = "crossroad_drygoods", -- 398
	["s3-archway"] = "archway_yard", -- 399
	["c1-yard"] = "archway_yard", -- 400
	["c2-granary"] = "granary", -- 401
	gatepath = "escort_ridge", -- 402
	escort1 = "escort_ridge", -- 403
	escort2 = "granary", -- 404
	escort3 = "forest", -- 405
	escort4 = "escort_ridge", -- 406
	escort5 = "tower", -- 407
	museum = "museum", -- 408
	tutorial = "archway_yard" -- 409
} -- 409
for key in pairs(ROOM_VARIANTS) do -- 412
	local baseKey, titleZh, shortNameZh, introWhisper, numZh, actZh = table.unpack(ROOM_VARIANTS[key], 1, 6) -- 413
	local base = ____exports.ROOM_THEMES[baseKey] -- 414
	local backdropKey = VARIANT_BACKDROPS[key] or baseKey -- 415
	local soldierPath = key == "gatepath" or key == "north_road" or __TS__StringStartsWith(key, "escort") -- 416
	____exports.ROOM_THEMES[key] = __TS__ObjectAssign({}, base, { -- 417
		key = key, -- 418
		backdropKey = backdropKey, -- 418
		titleZh = titleZh, -- 418
		shortNameZh = shortNameZh, -- 418
		introWhisper = introWhisper, -- 418
		numeralZh = numZh or (soldierPath and ____exports.ROOM_THEMES.outside.numeralZh or base.numeralZh), -- 419
		actCode = actZh or (soldierPath and ____exports.ROOM_THEMES.outside.actCode or base.actCode), -- 420
		lineTag = soldierPath and "周戍" or base.lineTag, -- 421
		volumeTagZh = soldierPath and "周戍线 · 护送" or base.volumeTagZh -- 422
	}) -- 422
end -- 422
function ____exports.themeOf(key) -- 426
	local t = ____exports.ROOM_THEMES[key] -- 427
	return t ~= nil and t or ____exports.ROOM_THEMES.prologue -- 428
end -- 426
local UPPER_DIGITS = { -- 431
	"零", -- 431
	"壹", -- 431
	"贰", -- 431
	"叁", -- 431
	"肆", -- 431
	"伍", -- 431
	"陆", -- 431
	"柒", -- 431
	"捌", -- 431
	"玖" -- 431
} -- 431
--- 将 0..100 整数转为传统中文大写数字（零、壹..拾、拾壹..玖拾玖、壹佰）
function ____exports.toChineseUpper(n) -- 434
	local v = math.max( -- 435
		0, -- 435
		math.min( -- 435
			100, -- 435
			math.floor(n) -- 435
		) -- 435
	) -- 435
	if v == 100 then -- 435
		return "壹佰" -- 437
	end -- 437
	if v < 10 then -- 437
		return UPPER_DIGITS[v + 1] -- 440
	end -- 440
	local tens = math.floor(v / 10) -- 442
	local ones = v % 10 -- 443
	local prefix = tens == 1 and "拾" or UPPER_DIGITS[tens + 1] .. "拾" -- 444
	return ones == 0 and prefix or prefix .. UPPER_DIGITS[ones + 1] -- 445
end -- 434
--- 顶点渐变四边形
function ____exports.fillGradQuad(draw, x0, y0, c00, x1, y1, c10, x2, y2, c11, x3, y3, c01) -- 449
	local p0 = Vec2(x0, y0) -- 456
	local p1 = Vec2(x1, y1) -- 457
	local p2 = Vec2(x2, y2) -- 458
	local p3 = Vec2(x3, y3) -- 459
	draw:drawVertices({ -- 460
		{p0, c00}, -- 461
		{p1, c10}, -- 461
		{p2, c11}, -- 461
		{p0, c00}, -- 462
		{p2, c11}, -- 462
		{p3, c01} -- 462
	}) -- 462
end -- 449
--- 竖直方向线性渐变矩形
function ____exports.fillVGradRect(draw, x, y, w, h, bottomCol, topCol) -- 467
	____exports.fillGradQuad( -- 472
		draw, -- 473
		x, -- 474
		y, -- 474
		bottomCol, -- 474
		x + w, -- 475
		y, -- 475
		bottomCol, -- 475
		x + w, -- 476
		y + h, -- 476
		topCol, -- 476
		x, -- 477
		y + h, -- 477
		topCol -- 477
	) -- 477
end -- 467
--- 水平方向线性渐变矩形
function ____exports.fillHGradRect(draw, x, y, w, h, leftCol, rightCol) -- 482
	____exports.fillGradQuad( -- 487
		draw, -- 488
		x, -- 489
		y, -- 489
		leftCol, -- 489
		x + w, -- 490
		y, -- 490
		rightCol, -- 490
		x + w, -- 491
		y + h, -- 491
		rightCol, -- 491
		x, -- 492
		y + h, -- 492
		leftCol -- 492
	) -- 492
end -- 482
--- 径向柔和光晕
function ____exports.fillRadialGlow(draw, cx, cy, rx, ry, innerCol, outerCol, segments) -- 497
	if segments == nil then -- 497
		segments = 18 -- 501
	end -- 501
	if rx <= 0.5 or ry <= 0.5 then -- 501
		return -- 504
	end -- 504
	local center = Vec2(cx, cy) -- 506
	local verts = {} -- 507
	local step = math.pi * 2 / segments -- 508
	local i = 0 -- 509
	do -- 509
		i = 0 -- 510
		while i < segments do -- 510
			local a0 = i * step -- 511
			local a1 = (i + 1) * step -- 512
			verts[#verts + 1] = {center, innerCol} -- 513
			verts[#verts + 1] = { -- 514
				Vec2( -- 514
					cx + math.cos(a0) * rx, -- 514
					cy + math.sin(a0) * ry -- 514
				), -- 514
				outerCol -- 514
			} -- 514
			verts[#verts + 1] = { -- 515
				Vec2( -- 515
					cx + math.cos(a1) * rx, -- 515
					cy + math.sin(a1) * ry -- 515
				), -- 515
				outerCol -- 515
			} -- 515
			i = i + 1 -- 510
		end -- 510
	end -- 510
	draw:drawVertices(verts) -- 517
end -- 497
--- 烟黛渐变轻幕（《饿殍》柔边字幕幕 / 顶部轻带，四周自然消融无硬框）
function ____exports.drawSilkVeil(fallbackDraw, art, id, cx, cy, w, h, tint, opacity, layer) -- 523
	if opacity == nil then -- 523
		opacity = 0.84 -- 528
	end -- 528
	if layer == nil then -- 528
		layer = -1 -- 529
	end -- 529
	if w <= 2 or h <= 2 or opacity <= 0.01 then -- 529
		return -- 532
	end -- 532
	if art:tryPlace( -- 532
		"ink_veil_strip", -- 534
		id, -- 534
		cx, -- 534
		cy, -- 534
		w, -- 534
		h, -- 534
		{ -- 534
			color = ____exports.toColor(tint, 255), -- 534
			opacity = opacity, -- 534
			layer = layer -- 534
		} -- 534
	) then -- 534
		return -- 535
	end -- 535
	local x = cx - w * 0.5 -- 537
	local y = cy - h * 0.5 -- 538
	local fadeW = w * 0.22 -- 539
	local midCol = ____exports.toColor( -- 540
		tint, -- 540
		math.floor(225 * opacity + 0.5) -- 540
	) -- 540
	local zeroCol = Color(tint.r, tint.g, tint.b, 0) -- 541
	____exports.fillHGradRect( -- 542
		fallbackDraw, -- 542
		x, -- 542
		y, -- 542
		fadeW, -- 542
		h, -- 542
		zeroCol, -- 542
		midCol -- 542
	) -- 542
	fallbackDraw:drawRect( -- 543
		Rect( -- 543
			x + fadeW, -- 543
			y, -- 543
			math.max(0, w - fadeW * 2), -- 543
			h -- 543
		), -- 543
		midCol -- 543
	) -- 543
	____exports.fillHGradRect( -- 544
		fallbackDraw, -- 544
		x + w - fadeW, -- 544
		y, -- 544
		fadeW, -- 544
		h, -- 544
		midCol, -- 544
		zeroCol -- 544
	) -- 544
end -- 523
--- 水袖游丝飞白飘带（用于菜单选中态轻拂高光，柔美弧线非粗重墨块）
function ____exports.drawSilkRibbon(fallbackDraw, art, id, cx, cy, w, h, tint, opacity, layer) -- 550
	if opacity == nil then -- 550
		opacity = 0.65 -- 555
	end -- 555
	if layer == nil then -- 555
		layer = 0 -- 556
	end -- 556
	if w <= 2 or h <= 2 or opacity <= 0.01 then -- 556
		return -- 559
	end -- 559
	if art:tryPlace( -- 559
		"ink_ribbon_sweep", -- 561
		id, -- 561
		cx, -- 561
		cy, -- 561
		w, -- 561
		h, -- 561
		{ -- 561
			color = ____exports.toColor(tint, 255), -- 561
			opacity = opacity, -- 561
			layer = layer -- 561
		} -- 561
	) then -- 561
		return -- 562
	end -- 562
	local x = cx - w * 0.5 -- 564
	local y = cy - h * 0.5 -- 565
	____exports.fillHGradRect( -- 566
		fallbackDraw, -- 566
		x, -- 566
		y, -- 566
		w * 0.65, -- 566
		h, -- 566
		____exports.toColor( -- 566
			tint, -- 566
			math.floor(160 * opacity + 0.5) -- 566
		), -- 566
		Color(tint.r, tint.g, tint.b, 0) -- 566
	) -- 566
end -- 550
--- 婉转烟岚流云曲线（赋予标题、驿道长卷、章名以轻盈流动感）
function ____exports.drawMistCurve(art, id, cx, cy, w, h, tint, opacity, layer, facing) -- 572
	if opacity == nil then -- 572
		opacity = 0.36 -- 576
	end -- 576
	if layer == nil then -- 576
		layer = -1 -- 577
	end -- 577
	if facing == nil then -- 577
		facing = 1 -- 578
	end -- 578
	if w <= 4 or h <= 4 or opacity <= 0.01 then -- 578
		return -- 581
	end -- 581
	art:tryPlace( -- 583
		"ink_mist_curve", -- 583
		id, -- 583
		cx, -- 583
		cy, -- 583
		w, -- 583
		h, -- 583
		{ -- 583
			color = ____exports.toColor(tint, 255), -- 583
			opacity = opacity, -- 583
			layer = layer, -- 583
			facing = facing -- 583
		} -- 583
	) -- 583
end -- 572
--- 霜月游丝细线（可选在中点缀一枚极精巧的宋明海棠菱花微结）
function ____exports.drawHairline(overlayDraw, art, id, cx, cy, w, col, alpha, withKnot, layer) -- 589
	if alpha == nil then -- 589
		alpha = 0.72 -- 594
	end -- 594
	if withKnot == nil then -- 594
		withKnot = false -- 595
	end -- 595
	if layer == nil then -- 595
		layer = 2 -- 596
	end -- 596
	if w <= 4 or alpha <= 0.01 then -- 596
		return -- 599
	end -- 599
	if not art:tryPlace( -- 599
		"ink_hairline", -- 601
		id, -- 601
		cx, -- 601
		cy, -- 601
		w, -- 601
		10, -- 601
		{ -- 601
			color = ____exports.toColor(col, 255), -- 601
			opacity = alpha, -- 601
			layer = layer -- 601
		} -- 601
	) then -- 601
		local half = w * 0.5 -- 602
		____exports.fillHGradRect( -- 603
			overlayDraw, -- 603
			cx - half, -- 603
			cy - 0.5, -- 603
			half, -- 603
			1, -- 603
			Color(col.r, col.g, col.b, 0), -- 603
			____exports.toColor(col, 190 * alpha) -- 603
		) -- 603
		____exports.fillHGradRect( -- 604
			overlayDraw, -- 604
			cx, -- 604
			cy - 0.5, -- 604
			half, -- 604
			1, -- 604
			____exports.toColor(col, 190 * alpha), -- 604
			Color(col.r, col.g, col.b, 0) -- 604
		) -- 604
	end -- 604
	if withKnot then -- 604
		art:tryPlace( -- 607
			"ink_knot_ornament", -- 607
			id .. "_knot", -- 607
			cx, -- 607
			cy, -- 607
			88, -- 607
			24, -- 607
			{ -- 607
				color = ____exports.toColor(col, 255), -- 607
				opacity = math.min(1, alpha * 1.15), -- 607
				layer = layer + 1 -- 607
			} -- 607
		) -- 607
	end -- 607
end -- 589
--- 宋明纤细海棠折角（取代笨重双线铁框与像素铜角，带留白呼吸感）
function ____exports.drawFiligreeCorners(overlayDraw, art, id, x, y, w, h, col, alpha, cornerSize, withHairBorder, layer) -- 614
	if alpha == nil then -- 614
		alpha = 0.78 -- 619
	end -- 619
	if cornerSize == nil then -- 619
		cornerSize = 34 -- 620
	end -- 620
	if withHairBorder == nil then -- 620
		withHairBorder = true -- 621
	end -- 621
	if layer == nil then -- 621
		layer = 2 -- 622
	end -- 622
	if alpha <= 0.01 then -- 622
		return -- 625
	end -- 625
	if withHairBorder then -- 625
		overlayDraw:drawRect( -- 628
			Rect(x, y, w, h), -- 628
			Color(0, 0, 0, 0), -- 628
			0.75, -- 628
			____exports.toColor(col, 78 * alpha) -- 628
		) -- 628
	end -- 628
	local half = cornerSize * 0.5 -- 630
	local c = ____exports.toColor(col, 255) -- 631
	local op = alpha -- 632
	art:tryPlace( -- 633
		"ink_corner_fine", -- 633
		id .. "_tl", -- 633
		x + half - 2, -- 633
		y + h - half + 2, -- 633
		cornerSize, -- 633
		cornerSize, -- 633
		{color = c, opacity = op, layer = layer} -- 633
	) -- 633
	art:tryPlace( -- 634
		"ink_corner_fine", -- 634
		id .. "_tr", -- 634
		x + w - half + 2, -- 634
		y + h - half + 2, -- 634
		cornerSize, -- 634
		cornerSize, -- 634
		{facing = -1, color = c, opacity = op, layer = layer} -- 634
	) -- 634
	art:tryPlace( -- 635
		"ink_corner_fine", -- 635
		id .. "_bl", -- 635
		x + half - 2, -- 635
		y + half - 2, -- 635
		cornerSize, -- 635
		cornerSize, -- 635
		{flipY = true, color = c, opacity = op, layer = layer} -- 635
	) -- 635
	art:tryPlace( -- 636
		"ink_corner_fine", -- 636
		id .. "_br", -- 636
		x + w - half + 2, -- 636
		y + half - 2, -- 636
		cornerSize, -- 636
		cornerSize, -- 636
		{ -- 636
			facing = -1, -- 636
			flipY = true, -- 636
			color = c, -- 636
			opacity = op, -- 636
			layer = layer -- 636
		} -- 636
	) -- 636
end -- 614
--- 文人孤印（全屏仅用于主标题落款与北塔登记簿落款，清瘦精致不泛滥）
function ____exports.drawLoneSeal(overlayDraw, art, texts, id, cx, cy, w, h, topChar, botChar, stampCol, textCol, alpha, layer) -- 642
	if alpha == nil then -- 642
		alpha = 0.94 -- 650
	end -- 650
	if layer == nil then -- 650
		layer = 4 -- 651
	end -- 651
	if alpha <= 0.01 then -- 651
		return -- 654
	end -- 654
	if not art:tryPlace( -- 654
		"ink_seal_slender", -- 656
		id, -- 656
		cx, -- 656
		cy, -- 656
		w, -- 656
		h, -- 656
		{ -- 656
			color = ____exports.toColor(stampCol, 255), -- 656
			opacity = alpha, -- 656
			layer = layer -- 656
		} -- 656
	) then -- 656
		overlayDraw:drawRect( -- 657
			Rect(cx - w * 0.42, cy - h * 0.44, w * 0.84, h * 0.88), -- 657
			____exports.toColor(stampCol, 225 * alpha) -- 657
		) -- 657
	end -- 657
	texts:put( -- 659
		"seal", -- 659
		topChar, -- 659
		cx, -- 659
		cy + h * 0.17, -- 659
		____exports.toColor(textCol), -- 659
		0.5, -- 659
		0.5, -- 659
		"Center", -- 659
		0, -- 659
		alpha, -- 659
		0 -- 659
	) -- 659
	texts:put( -- 660
		"seal", -- 660
		botChar, -- 660
		cx, -- 660
		cy - h * 0.18, -- 660
		____exports.toColor(textCol), -- 660
		0.5, -- 660
		0.5, -- 660
		"Center", -- 660
		0, -- 660
		alpha, -- 660
		0 -- 660
	) -- 660
end -- 642
--- 纤巧菱花花蕊点（替换笨重圆点与方印焦点）
function ____exports.drawBlossomDot(overlayDraw, art, id, cx, cy, size, col, alpha, layer) -- 664
	if alpha == nil then -- 664
		alpha = 0.92 -- 669
	end -- 669
	if layer == nil then -- 669
		layer = 4 -- 670
	end -- 670
	if alpha <= 0.01 then -- 670
		return -- 673
	end -- 673
	if not art:tryPlace( -- 673
		"ink_blossom_dot", -- 675
		id, -- 675
		cx, -- 675
		cy, -- 675
		size, -- 675
		size, -- 675
		{ -- 675
			color = ____exports.toColor(col, 255), -- 675
			opacity = alpha, -- 675
			layer = layer -- 675
		} -- 675
	) then -- 675
		____exports.drawDiamond( -- 676
			overlayDraw, -- 676
			cx, -- 676
			cy, -- 676
			size * 0.35, -- 676
			size * 0.35, -- 676
			____exports.toColor(col, 230 * alpha) -- 676
		) -- 676
	end -- 676
end -- 664
--- 清雅霜银发丝微框键位（去土黄、去厚底）
function ____exports.drawSilkKeycap(overlayDraw, texts, x, y, w, h, keyText, accent, alpha, urgent) -- 681
	if alpha == nil then -- 681
		alpha = 1 -- 687
	end -- 687
	if urgent == nil then -- 687
		urgent = false -- 688
	end -- 688
	local bg = urgent and ____exports.toColor(____exports.PALETTE.rougeSoft, 200 * alpha) or Color( -- 690
		14, -- 690
		17, -- 690
		25, -- 690
		math.floor(186 * alpha + 0.5) -- 690
	) -- 690
	local bd = ____exports.toColor(urgent and ____exports.PALETTE.crimsonCore or accent, (urgent and 225 or 165) * alpha) -- 691
	overlayDraw:drawRect( -- 692
		Rect(x, y, w, h), -- 692
		bg, -- 692
		0.85, -- 692
		bd -- 692
	) -- 692
	local tc = urgent and ____exports.toColor(____exports.PALETTE.sealText) or ____exports.toColor(____exports.PALETTE.textBright) -- 693
	texts:put( -- 694
		"xs", -- 694
		keyText, -- 694
		x + w * 0.5, -- 694
		y + h * 0.5, -- 694
		tc, -- 694
		0.5, -- 694
		0.5, -- 694
		"Center", -- 694
		0.5, -- 694
		alpha, -- 694
		urgent and 0 or 0.08 -- 694
	) -- 694
end -- 681
--- 以下四项仅为 stage/props/actors 既有调用保留兼容，新 UI 一律使用上述清雅水墨原语
function ____exports.fillSkewRect(draw, x, y, w, h, skew, fill, borderW, borderCol) -- 698
	if borderW == nil then -- 698
		borderW = 0 -- 701
	end -- 701
	if w <= 0 or h <= 0 then -- 701
		return -- 704
	end -- 704
	local pts = { -- 706
		Vec2(x, y), -- 707
		Vec2(x + w, y), -- 708
		Vec2(x + w + skew, y + h), -- 709
		Vec2(x + skew, y + h) -- 710
	} -- 710
	if borderW > 0 and borderCol ~= nil then -- 710
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 713
	else -- 713
		draw:drawPolygon(pts, fill) -- 715
	end -- 715
end -- 698
function ____exports.fillChamferBox(draw, x, y, w, h, cut, fill, borderW, borderCol) -- 719
	if borderW == nil then -- 719
		borderW = 0 -- 722
	end -- 722
	local c = math.min(cut, w * 0.3, h * 0.3) -- 724
	local pts = { -- 725
		Vec2(x, y), -- 726
		Vec2(x + w - c, y), -- 727
		Vec2(x + w, y + c), -- 728
		Vec2(x + w, y + h), -- 729
		Vec2(x + c, y + h), -- 730
		Vec2(x, y + h - c) -- 731
	} -- 731
	if borderW > 0 and borderCol ~= nil then -- 731
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 734
	else -- 734
		draw:drawPolygon(pts, fill) -- 736
	end -- 736
end -- 719
function ____exports.visualTextWidth(text, fontSize) -- 758
	local units = 0 -- 759
	local i = 0 -- 760
	do -- 760
		i = 0 -- 761
		while i < #text do -- 761
			local b = __TS__StringCharCodeAt(text, i) -- 762
			if b < 128 then -- 762
				units = units + 0.56 -- 764
			elseif b >= 192 then -- 764
				units = units + 1.02 -- 766
			end -- 766
			i = i + 1 -- 761
		end -- 761
	end -- 761
	return units * fontSize -- 769
end -- 758
function ____exports.drawHazardStripes(draw, x, y, w, h, pitch, col) -- 772
	local sw = pitch * 0.45 -- 777
	local cur = x - h -- 778
	while cur < x + w do -- 778
		local x0 = math.max(x, cur) -- 780
		local x1 = math.min(x + w, cur + sw) -- 781
		local tx0 = math.max(x, cur + h) -- 782
		local tx1 = math.min(x + w, cur + h + sw) -- 783
		if x1 > x0 and tx1 > tx0 then -- 783
			draw:drawPolygon( -- 785
				{ -- 785
					Vec2(x0, y), -- 786
					Vec2(x1, y), -- 787
					Vec2(tx1, y + h), -- 788
					Vec2(tx0, y + h) -- 789
				}, -- 789
				col -- 790
			) -- 790
		end -- 790
		cur = cur + pitch -- 792
	end -- 792
end -- 772
return ____exports -- 772