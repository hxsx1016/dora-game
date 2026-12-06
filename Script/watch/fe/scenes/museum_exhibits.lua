-- [ts]: museum_exhibits.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local ____exports = {} -- 1
local placeSolidPanel, drawFoldedPatchedSleeve, drawMuseumPlaque, resolveExhibitLines, drawModalButton, renderExhibitModalArt -- 1
local ____Dora = require("Dora") -- 16
local Color = ____Dora.Color -- 16
local Rect = ____Dora.Rect -- 16
local Vec2 = ____Dora.Vec2 -- 16
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 19
local CUFF_PALETTE = ____cuff_shots.CUFF_PALETTE -- 19
local ____theme = require("Script.watch.fe.theme") -- 21
local PALETTE = ____theme.PALETTE -- 22
local drawBlossomDot = ____theme.drawBlossomDot -- 23
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 24
local drawHairline = ____theme.drawHairline -- 25
local fillGradQuad = ____theme.fillGradQuad -- 26
local fillRadialGlow = ____theme.fillRadialGlow -- 27
local toColor = ____theme.toColor -- 28
local ____target = require("Script.watch.target") -- 30
local getActiveTarget = ____target.getActiveTarget -- 30
function placeSolidPanel(uiArt, id, cx, cy, w, h, col, opacity, layer) -- 157
	return uiArt:tryPlace( -- 168
		"ink_frame_mask", -- 168
		id, -- 168
		cx, -- 168
		cy, -- 168
		w, -- 168
		h, -- 168
		{color = col, opacity = opacity, layer = layer} -- 168
	) -- 168
end -- 168
function drawFoldedPatchedSleeve(uiArt, uiInkDraw, idPrefix, cx, cy, w, h, layer, drawStitches) -- 176
	placeSolidPanel( -- 187
		uiArt, -- 187
		idPrefix .. "_base", -- 187
		cx, -- 187
		cy, -- 187
		w, -- 187
		h, -- 187
		toColor(CUFF_PALETTE.indigoBase), -- 187
		0.96, -- 187
		layer -- 187
	) -- 187
	placeSolidPanel( -- 188
		uiArt, -- 188
		idPrefix .. "_fold", -- 188
		cx + w * 0.18, -- 188
		cy + h * 0.04, -- 188
		w * 0.42, -- 188
		h * 0.84, -- 188
		toColor(CUFF_PALETTE.indigoFold), -- 188
		0.88, -- 188
		layer + 1 -- 188
	) -- 188
	if drawStitches then -- 188
		local stitchCol = toColor(CUFF_PALETTE.stitchThread, 220) -- 190
		local startX = cx - w * 0.08 -- 191
		local stepX = w * 0.28 / 5 -- 192
		local i = 0 -- 193
		do -- 193
			i = 0 -- 194
			while i < 6 do -- 194
				local sx = startX + i * stepX -- 195
				uiInkDraw:drawSegment( -- 196
					Vec2(sx - 1.5, cy - h * 0.22), -- 197
					Vec2(sx + 1.5, cy + h * 0.22), -- 198
					1.2, -- 199
					stitchCol -- 200
				) -- 200
				i = i + 1 -- 194
			end -- 194
		end -- 194
	end -- 194
end -- 194
function drawMuseumPlaque(uiArt, uiInkDraw, texts, key, cx, cy, label, active, seen, breathe) -- 442
	local pw = 176 -- 454
	local ph = 26 -- 455
	placeSolidPanel( -- 456
		uiArt, -- 457
		"fe06_plq_" .. key, -- 458
		cx, -- 459
		cy, -- 460
		pw, -- 461
		ph, -- 462
		active and Color(34, 29, 24, 255) or Color(18, 22, 29, 255), -- 463
		active and 0.9 or 0.78, -- 464
		-1 -- 464
	) -- 464
	uiInkDraw:drawRect( -- 467
		Rect(cx - pw * 0.5, cy - ph * 0.5, pw, ph), -- 468
		Color(0, 0, 0, 0), -- 469
		active and 1.1 or 0.7, -- 470
		active and toColor( -- 471
			PALETTE.amber, -- 472
			math.floor(215 * breathe + 0.5) -- 472
		) or Color(134, 144, 158, seen and 135 or 95) -- 472
	) -- 472
	local dotCol = active and PALETTE.amberCore or (seen and PALETTE.emerald or PALETTE.silkDim) -- 476
	drawBlossomDot( -- 477
		uiInkDraw, -- 477
		uiArt, -- 477
		"fe06_plq_dot_" .. key, -- 477
		cx - pw * 0.5 + 11, -- 477
		cy, -- 477
		active and 7 or 5.5, -- 477
		dotCol, -- 477
		active and 0.95 or 0.72, -- 477
		0 -- 477
	) -- 477
	texts:put( -- 478
		"xs", -- 479
		label, -- 480
		cx + 6, -- 481
		cy, -- 482
		toColor(active and PALETTE.amberCore or (seen and PALETTE.textMid or PALETTE.textDim)), -- 483
		0.5, -- 484
		0.5, -- 485
		"Center", -- 486
		0.4, -- 487
		active and 0.98 or 0.84, -- 488
		0.08 -- 489
	) -- 489
end -- 489
function resolveExhibitLines(ex, archive) -- 615
	if ex.artKind ~= "tower_ledger" then -- 615
		return __TS__ArraySlice(ex.lines) -- 617
	end -- 617
	local base = __TS__ArraySlice(ex.lines, 0, 3) -- 619
	if archive.childCleared and archive.soldierCleared then -- 619
		base[#base + 1] = "附记：留灯与团圆俱全，簿页两行皆有回响。" -- 621
	elseif archive.childCleared then -- 621
		base[#base + 1] = "附记：已记「留灯」一卷，簿页末行尚待归人。" -- 623
	elseif archive.soldierCleared then -- 623
		base[#base + 1] = "附记：已记「团圆」一卷，簿页并书「小满」「周戍」。" -- 625
	else -- 625
		base[#base + 1] = "附记：末页第二行或空悬待归、或并书「周戍」。" -- 627
	end -- 627
	return base -- 629
end -- 629
function drawModalButton(uiArt, uiInkDraw, texts, id, rect, label, hover, primary) -- 632
	local cx = rect.x + rect.width * 0.5 -- 642
	local cy = rect.y + rect.height * 0.5 -- 643
	local bgCol = primary and (hover and Color(78, 54, 34, 255) or Color(46, 36, 26, 255)) or (hover and Color(38, 46, 58, 255) or Color(24, 30, 40, 255)) -- 644
	local borderCol = primary and toColor(PALETTE.amber, hover and 235 or 175) or toColor(PALETTE.silkLine, hover and 210 or 125) -- 647
	placeSolidPanel( -- 650
		uiArt, -- 650
		"fe06_mbtn_" .. id, -- 650
		cx, -- 650
		cy, -- 650
		rect.width, -- 650
		rect.height, -- 650
		bgCol, -- 650
		0.94, -- 650
		26 -- 650
	) -- 650
	uiInkDraw:drawRect( -- 651
		rect, -- 651
		Color(0, 0, 0, 0), -- 651
		hover and 1.3 or 0.9, -- 651
		borderCol -- 651
	) -- 651
	texts:put( -- 652
		"xs", -- 652
		label, -- 652
		cx, -- 652
		cy, -- 652
		toColor(primary and PALETTE.amberCore or PALETTE.textBright), -- 652
		0.5, -- 652
		0.5, -- 652
		"Center", -- 652
		0.8, -- 652
		0.96, -- 652
		0.08 -- 652
	) -- 652
end -- 652
function renderExhibitModalArt(uiArt, uiInkDraw, texts, ex, archive, cx, cy, aw, ah) -- 655
	if ex.artKind == "coastal_map" then -- 655
		uiArt:tryPlace( -- 668
			"sh_stele_banner", -- 668
			"fe06_mart_stele", -- 668
			cx - 58, -- 668
			cy + 44, -- 668
			108, -- 668
			118, -- 668
			{opacity = 0.96, layer = 24} -- 668
		) -- 668
		uiArt:tryPlace( -- 672
			"sh_museum_plate_wall", -- 672
			"fe06_mart_map_plate", -- 672
			cx + 48, -- 672
			cy + 46, -- 672
			128, -- 672
			166, -- 672
			{opacity = 0.95, layer = 24} -- 672
		) -- 672
		uiArt:tryPlace( -- 676
			"sh_museum_compass_relic", -- 676
			"fe06_mart_compass_relic", -- 676
			cx, -- 676
			cy - 96, -- 676
			178, -- 676
			108, -- 676
			{opacity = 0.96, layer = 25} -- 676
		) -- 676
		texts:put( -- 680
			"xs", -- 680
			"宁村所海防图谱与测海仪轨", -- 680
			cx, -- 680
			cy - ah * 0.5 + 22, -- 680
			toColor(PALETTE.textDim), -- 680
			0.5, -- 680
			0.5, -- 680
			"Center", -- 680
			0.6, -- 680
			0.84, -- 680
			0.06 -- 680
		) -- 680
		return -- 681
	end -- 681
	if ex.artKind == "garrison_case" then -- 681
		placeSolidPanel( -- 686
			uiArt, -- 686
			"fe06_mart_g_velvet", -- 686
			cx, -- 686
			cy - 58, -- 686
			aw - 44, -- 686
			24, -- 686
			Color(28, 32, 42, 255), -- 686
			0.94, -- 686
			24 -- 686
		) -- 686
		uiArt:tryPlace( -- 687
			"fe_weapon_echo_gun", -- 687
			"fe06_mart_gun", -- 687
			cx + 6, -- 687
			cy + 56, -- 687
			224, -- 687
			82, -- 687
			{angle = -6, opacity = 0.98, layer = 25} -- 687
		) -- 687
		uiArt:tryPlace( -- 692
			"fe_gear_rattan_shield", -- 692
			"fe06_mart_shield", -- 692
			cx - 64, -- 692
			cy - 22, -- 692
			74, -- 692
			96, -- 692
			{opacity = 0.96, layer = 25} -- 692
		) -- 692
		uiArt:tryPlace( -- 696
			"fe_red_cloth", -- 696
			"fe06_mart_cloth", -- 696
			cx + 52, -- 696
			cy - 30, -- 696
			88, -- 696
			62, -- 696
			{angle = 6, opacity = 0.98, layer = 25} -- 696
		) -- 696
		texts:put( -- 701
			"xs", -- 701
			"火绳鸟铳 · 藤牌 · 补针旧红布", -- 701
			cx, -- 701
			cy - ah * 0.5 + 22, -- 701
			toColor(PALETTE.textDim), -- 701
			0.5, -- 701
			0.5, -- 701
			"Center", -- 701
			0.6, -- 701
			0.84, -- 701
			0.06 -- 701
		) -- 701
		return -- 702
	end -- 702
	if ex.artKind == "plate_wall" then -- 702
		local pw = math.min(aw - 42, 240) -- 707
		local ph = math.min( -- 708
			ah - 64, -- 708
			math.floor(pw * (256 / 196) + 0.5) -- 708
		) -- 708
		placeSolidPanel( -- 709
			uiArt, -- 709
			"fe06_mart_pw_mat", -- 709
			cx, -- 709
			cy + 8, -- 709
			pw + 18, -- 709
			ph + 18, -- 709
			Color(232, 226, 212, 255), -- 709
			0.94, -- 709
			24 -- 709
		) -- 709
		uiArt:tryPlace( -- 710
			"sh_museum_plate_wall", -- 710
			"fe06_mart_pw_img", -- 710
			cx, -- 710
			cy + 8, -- 710
			pw, -- 710
			ph, -- 710
			{opacity = 0.98, layer = 25} -- 710
		) -- 710
		texts:put( -- 714
			"xs", -- 714
			"洪武筑城 · 汤和巡海刻本复原", -- 714
			cx, -- 714
			cy - ah * 0.5 + 22, -- 714
			toColor(PALETTE.textDim), -- 714
			0.5, -- 714
			0.5, -- 714
			"Center", -- 714
			0.6, -- 714
			0.84, -- 714
			0.06 -- 714
		) -- 714
		return -- 715
	end -- 715
	if ex.artKind == "master_vitrine" then -- 715
		placeSolidPanel( -- 720
			uiArt, -- 720
			"fe06_mart_mv_velvet", -- 720
			cx, -- 720
			cy - 78, -- 720
			aw - 46, -- 720
			22, -- 720
			Color(26, 30, 40, 255), -- 720
			0.94, -- 720
			24 -- 720
		) -- 720
		uiArt:tryPlacePath( -- 721
			"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 722
			"fe06_mart_pouch", -- 723
			cx - 40, -- 724
			cy + 40, -- 725
			154, -- 726
			158, -- 727
			{ -- 728
				anchorX = 0.5, -- 729
				anchorY = 0.5, -- 730
				angle = -4, -- 731
				opacity = 0.98, -- 732
				smooth = true, -- 733
				layer = 25 -- 734
			} -- 734
		) -- 734
		uiArt:tryPlace( -- 737
			"fe_tower_pouch_note", -- 737
			"fe06_mart_note", -- 737
			cx + 68, -- 737
			cy + 28, -- 737
			92, -- 737
			72, -- 737
			{opacity = 0.96, layer = 25} -- 737
		) -- 737
		drawFoldedPatchedSleeve( -- 741
			uiArt, -- 741
			uiInkDraw, -- 741
			"fe06_mart_sleeve", -- 741
			cx + 18, -- 741
			cy - 66, -- 741
			144, -- 741
			42, -- 741
			25, -- 741
			true -- 741
		) -- 741
		texts:put( -- 742
			"xs", -- 742
			"红布袋 · 宁村所铜腰牌 · 六针青袖", -- 742
			cx, -- 742
			cy - ah * 0.5 + 22, -- 742
			toColor(PALETTE.textDim), -- 742
			0.5, -- 742
			0.5, -- 742
			"Center", -- 742
			0.6, -- 742
			0.84, -- 742
			0.06 -- 742
		) -- 742
		return -- 743
	end -- 743
	uiArt:tryPlace( -- 747
		"sh_museum_plate_lamp", -- 747
		"fe06_mart_lamp_plate", -- 747
		cx - 54, -- 747
		cy + 48, -- 747
		128, -- 747
		166, -- 747
		{opacity = 0.96, layer = 24} -- 747
	) -- 747
	uiArt:tryPlace( -- 751
		"fe_tower_lantern_detail", -- 751
		"fe06_mart_tower_lamp", -- 751
		cx + 70, -- 751
		cy + 54, -- 751
		54, -- 751
		92, -- 751
		{opacity = 0.96, layer = 25} -- 751
	) -- 751
	local bookW = math.min(aw - 28, 252) -- 755
	local bookH = 98 -- 756
	local bookCy = cy - 92 -- 757
	uiArt:tryPlace( -- 758
		"ink_song_paper", -- 758
		"fe06_mart_book", -- 758
		cx, -- 758
		bookCy, -- 758
		bookW, -- 758
		bookH, -- 758
		{ -- 758
			color = Color(236, 230, 214, 255), -- 759
			opacity = 0.96, -- 760
			layer = 25 -- 761
		} -- 761
	) -- 761
	uiInkDraw:drawRect( -- 763
		Rect(cx - bookW * 0.5, bookCy - bookH * 0.5, bookW, bookH), -- 763
		Color(0, 0, 0, 0), -- 763
		1, -- 763
		Color(108, 96, 80, 170) -- 763
	) -- 763
	uiInkDraw:drawSegment( -- 764
		Vec2(cx, bookCy - bookH * 0.5 + 8), -- 764
		Vec2(cx, bookCy + bookH * 0.5 - 8), -- 764
		0.8, -- 764
		Color(138, 122, 102, 145) -- 764
	) -- 764
	texts:put( -- 765
		"xs", -- 765
		"北塔收籍", -- 765
		cx - bookW * 0.25, -- 765
		bookCy + 20, -- 765
		toColor(PALETTE.xuanInkSub), -- 765
		0.5, -- 765
		0.5, -- 765
		"Center", -- 765
		0.8, -- 765
		0.92, -- 765
		0 -- 765
	) -- 765
	texts:put( -- 766
		"sm", -- 766
		"小满", -- 766
		cx - bookW * 0.25, -- 766
		bookCy - 14, -- 766
		toColor(PALETTE.xuanInk), -- 766
		0.5, -- 766
		0.5, -- 766
		"Center", -- 766
		2, -- 766
		0.95, -- 766
		0 -- 766
	) -- 766
	local line2 = archive.soldierCleared and "周戍" or "（待归）" -- 767
	texts:put( -- 768
		"sm", -- 768
		line2, -- 768
		cx + bookW * 0.25, -- 768
		bookCy - 14, -- 768
		toColor(archive.soldierCleared and PALETTE.xuanInk or PALETTE.xuanInkSub), -- 768
		0.5, -- 768
		0.5, -- 768
		"Center", -- 768
		1.4, -- 768
		archive.soldierCleared and 0.95 or 0.72, -- 768
		0 -- 768
	) -- 768
end -- 768
____exports.MUSEUM_EXHIBITS = { -- 62
	{ -- 63
		id = "coastal_map", -- 64
		indexNum = "01", -- 65
		code = "馆藏 01", -- 66
		plaqueLabel = "01 · 东南海防舆图", -- 67
		shortName = "海防舆图", -- 68
		title = "东南海防舆图与宁村所建置", -- 69
		era = "明洪武二十年 · 温州宁村千户所", -- 70
		worldX = 113, -- 71
		reach = 74, -- 72
		artKind = "coastal_map", -- 73
		lines = {"洪武二十年，信国公汤和奉诏筑温州宁村所城，", "扼浙南江海要冲，置兵房、水门与北路望塔。", "白日晒网补桶，入夜登城望海；同一道海塘，", "自明初卫所烽烟一路守至近现代浙南海防抗战。"} -- 74
	}, -- 74
	{ -- 81
		id = "garrison_relics", -- 82
		indexNum = "02", -- 83
		code = "馆藏 02", -- 84
		plaqueLabel = "02 · 守城器物与旧红布", -- 85
		shortName = "守城器物", -- 86
		title = "明代守城鸟铳、藤牌与旧红布", -- 87
		era = "明代海防遗存 · 军粮棚与城外栈台", -- 88
		worldX = 283, -- 89
		reach = 74, -- 90
		artKind = "garrison_case", -- 91
		lines = {"柜内陈列明式火绳鸟铳残件、藤牌与旧红布。", "红布边角犹存细密补针，昔年城内军粮棚与", "城外检修板车柄上皆系此布——危夜出城时，", "认准这抹暗红借势推车，替孩子护出一条生道。"} -- 92
	}, -- 92
	{ -- 99
		id = "ming_fort_print", -- 100
		indexNum = "03", -- 101
		code = "馆藏 03", -- 102
		plaqueLabel = "03 · 筑城巡海版画", -- 103
		shortName = "筑城版画", -- 104
		title = "《宁村所筑城巡海图》木刻版画", -- 105
		era = "宋明雕版复刻 · 浙南海防史迹", -- 106
		worldX = 456, -- 107
		reach = 74, -- 108
		artKind = "plate_wall", -- 109
		lines = {"据浙南地方志与海防图谱复刻。灰砖所城依山", "临海，十字街、牌楼与候检院串联城中南北。", "画中无名戍卒与渔户军户并肩守海；岁月更迭，", "近现代烽火再起时，仍有人彻夜望海不退。"} -- 110
	}, -- 110
	{ -- 117
		id = "waist_token_case", -- 118
		indexNum = "04", -- 119
		code = "馆藏 04", -- 120
		plaqueLabel = "04 · 宁村所铜腰牌", -- 121
		shortName = "铜腰牌展柜", -- 122
		title = "宁村所周氏铜腰牌、红布袋与补线青袖", -- 123
		era = "明初温州宁村所 · 主展柜核心藏品", -- 124
		worldX = 638, -- 125
		reach = 82, -- 126
		artKind = "master_vitrine", -- 127
		isMasterCase = true, -- 128
		lines = { -- 129
			"母亲手缝的暗红布袋，内盛父辈所传", -- 130
			"「宁村所周」铜腰牌与一纸泛黄短书；", -- 131
			"旁侧平放一截留有六针斜补线的暗靛青布袖。", -- 132
			"城破那夜，周戍在倒柜边把布袋递进妹妹掌心，", -- 133
			"门后二十声数罢，便成跨夜不灭的信约。" -- 134
		} -- 134
	}, -- 134
	{ -- 137
		id = "tower_ledger", -- 138
		indexNum = "05", -- 139
		code = "馆藏 05", -- 140
		plaqueLabel = "05 · 北塔夜灯与收籍簿", -- 141
		shortName = "北塔收籍簿", -- 142
		title = "北塔西窗夜灯版画与收籍簿复刻件", -- 143
		era = "明初北山望塔 · 守望史迹陈列", -- 144
		worldX = 810, -- 145
		reach = 78, -- 146
		artKind = "tower_ledger", -- 147
		lines = {"北山望塔值夜室宣纸收籍簿与西窗油灯版画。", "拂晓前，塔中老卒蘸墨落笔，写下「小满」；", "那盏挪去西窗的油灯，替未归之人亮到天明。", "附记：末页第二行随归途而定，留待观者印证。"} -- 148
	} -- 148
} -- 148
--- 查找距离玩家最近的展品索引（无命中返回 -1）。
function ____exports.findNearestExhibit(hallWalkX) -- 207
	local bestIdx = -1 -- 208
	local bestDist = 99999 -- 209
	local i = 0 -- 210
	do -- 210
		i = 0 -- 211
		while i < #____exports.MUSEUM_EXHIBITS do -- 211
			local ex = ____exports.MUSEUM_EXHIBITS[i + 1] -- 212
			local dist = math.abs(hallWalkX - ex.worldX) -- 213
			if dist <= ex.reach and dist < bestDist then -- 213
				bestDist = dist -- 215
				bestIdx = i -- 216
			end -- 216
			i = i + 1 -- 211
		end -- 211
	end -- 211
	return bestIdx -- 219
end -- 207
--- 渲染大厅内全部 5 处实体展陈、挂画版画镶嵌、独立玻璃展柜与展签铭牌。
-- 返回本帧可点击的展品屏幕热区（供键鼠/触屏直接点击打开观展卡）。
function ____exports.renderMuseumHallExhibits(uiDraw, uiInkDraw, uiArt, uiGlow, texts, toScreenX, floorY, w, h, nearExhibitIdx, inspected, inLampTurn, animTime, paintedHall, suppressOverlays) -- 226
	if suppressOverlays == nil then -- 226
		suppressOverlays = false -- 241
	end -- 241
	local hitBoxes = {} -- 243
	local breathe = 0.78 + 0.22 * math.sin(animTime * 2.6) -- 244
	local headerSx = toScreenX(116) -- 247
	if headerSx > -220 and headerSx < w + 220 then -- 247
		local hw = 252 -- 249
		local hh = 56 -- 250
		local hy = 556 -- 251
		placeSolidPanel( -- 252
			uiArt, -- 252
			"fe06_header_plate", -- 252
			headerSx, -- 252
			hy, -- 252
			hw, -- 252
			hh, -- 252
			Color(16, 20, 27, 255), -- 252
			0.78, -- 252
			-3 -- 252
		) -- 252
		if not suppressOverlays then -- 252
			drawHairline( -- 254
				uiInkDraw, -- 254
				uiArt, -- 254
				"fe06_header_rule", -- 254
				headerSx, -- 254
				hy - 22, -- 254
				hw - 36, -- 254
				PALETTE.amber, -- 254
				0.42, -- 254
				false, -- 254
				-2 -- 254
			) -- 254
			texts:put( -- 255
				"xs", -- 255
				"宁村海防抗战纪念展厅", -- 255
				headerSx, -- 255
				hy + 10, -- 255
				toColor(PALETTE.textBright), -- 255
				0.5, -- 255
				0.5, -- 255
				"Center", -- 255
				1.8, -- 255
				0.92, -- 255
				0.1 -- 255
			) -- 255
			texts:put( -- 256
				"xs", -- 256
				"温州宁村 · 明初至近现代守望史迹", -- 256
				headerSx, -- 256
				hy - 11, -- 256
				toColor(PALETTE.amber), -- 256
				0.5, -- 256
				0.5, -- 256
				"Center", -- 256
				0.6, -- 256
				0.8, -- 256
				0.08 -- 256
			) -- 256
		end -- 256
	end -- 256
	local ex0Sx = toScreenX(113) -- 261
	if ex0Sx > -180 and ex0Sx < w + 180 then -- 261
		local active0 = not inLampTurn and not suppressOverlays and nearExhibitIdx == 0 -- 263
		if not suppressOverlays then -- 263
			drawMuseumPlaque( -- 265
				uiArt, -- 265
				uiInkDraw, -- 265
				texts, -- 265
				"ex0", -- 265
				ex0Sx, -- 265
				234, -- 265
				"01 · 东南海防舆图", -- 265
				active0, -- 265
				inspected.coastal_map == true, -- 265
				breathe -- 265
			) -- 265
			if active0 then -- 265
				fillRadialGlow( -- 267
					uiGlow, -- 267
					ex0Sx, -- 267
					385, -- 267
					118, -- 267
					128, -- 267
					Color(236, 212, 168, 34), -- 267
					Color(236, 212, 168, 0), -- 267
					16 -- 267
				) -- 267
			end -- 267
		end -- 267
		hitBoxes[#hitBoxes + 1] = { -- 270
			idx = 0, -- 270
			rect = Rect(ex0Sx - 98, 214, 196, 286) -- 270
		} -- 270
	end -- 270
	local ex1Sx = toScreenX(283) -- 274
	if ex1Sx > -180 and ex1Sx < w + 180 then -- 274
		local active1 = not inLampTurn and not suppressOverlays and nearExhibitIdx == 1 -- 276
		local caseW = 132 -- 277
		local pedBottom = 132 -- 278
		local pedTop = 242 -- 279
		local glassTop = 352 -- 280
		local pedH = pedTop - pedBottom -- 281
		local glassH = glassTop - pedTop -- 282
		placeSolidPanel( -- 285
			uiArt, -- 285
			"fe06_ex1_shadow", -- 285
			ex1Sx, -- 285
			pedBottom - 4, -- 285
			caseW + 18, -- 285
			12, -- 285
			Color(6, 8, 12, 255), -- 285
			0.65, -- 285
			-4 -- 285
		) -- 285
		placeSolidPanel( -- 287
			uiArt, -- 287
			"fe06_ex1_ped", -- 287
			ex1Sx, -- 287
			pedBottom + pedH * 0.5, -- 287
			caseW, -- 287
			pedH, -- 287
			Color(30, 35, 43, 255), -- 287
			0.96, -- 287
			-3 -- 287
		) -- 287
		placeSolidPanel( -- 288
			uiArt, -- 288
			"fe06_ex1_ped_top", -- 288
			ex1Sx, -- 288
			pedTop - 4, -- 288
			caseW - 8, -- 288
			12, -- 288
			Color(48, 54, 64, 255), -- 288
			0.94, -- 288
			-2 -- 288
		) -- 288
		placeSolidPanel( -- 290
			uiArt, -- 290
			"fe06_ex1_glass_bg", -- 290
			ex1Sx, -- 290
			pedTop + glassH * 0.5, -- 290
			caseW - 6, -- 290
			glassH, -- 290
			Color(128, 148, 170, 255), -- 290
			0.24, -- 290
			-2 -- 290
		) -- 290
		placeSolidPanel( -- 291
			uiArt, -- 291
			"fe06_ex1_velvet", -- 291
			ex1Sx, -- 291
			pedTop + 10, -- 291
			caseW - 22, -- 291
			14, -- 291
			Color(20, 24, 31, 255), -- 291
			0.92, -- 291
			-2 -- 291
		) -- 291
		uiArt:tryPlace( -- 293
			"fe_weapon_echo_gun", -- 293
			"fe06_ex1_gun", -- 293
			ex1Sx - 2, -- 293
			pedTop + 62, -- 293
			108, -- 293
			38, -- 293
			{angle = -8, opacity = 0.96, layer = -1} -- 293
		) -- 293
		uiArt:tryPlace( -- 298
			"fe_gear_rattan_shield", -- 298
			"fe06_ex1_shield", -- 298
			ex1Sx - 34, -- 298
			pedTop + 34, -- 298
			34, -- 298
			44, -- 298
			{opacity = 0.95, layer = -1} -- 298
		) -- 298
		uiArt:tryPlace( -- 302
			"fe_red_cloth", -- 302
			"fe06_ex1_cloth", -- 302
			ex1Sx + 30, -- 302
			pedTop + 26, -- 302
			40, -- 302
			28, -- 302
			{angle = 6, opacity = 0.96, layer = -1} -- 302
		) -- 302
		if not suppressOverlays then -- 302
			fillRadialGlow( -- 309
				uiGlow, -- 309
				ex1Sx, -- 309
				glassTop - 10, -- 309
				82, -- 309
				118, -- 309
				Color(238, 224, 194, active1 and 66 or 42), -- 309
				Color(200, 180, 142, 0), -- 309
				14 -- 309
			) -- 309
			uiInkDraw:drawRect( -- 310
				Rect(ex1Sx - (caseW - 6) * 0.5, pedTop, caseW - 6, glassH), -- 311
				Color(0, 0, 0, 0), -- 312
				1.1, -- 313
				Color(190, 206, 224, active1 and 155 or 108) -- 314
			) -- 314
			fillGradQuad( -- 316
				uiInkDraw, -- 317
				ex1Sx - 26, -- 318
				glassTop - 4, -- 318
				Color(224, 238, 252, 26), -- 318
				ex1Sx + 8, -- 319
				glassTop - 4, -- 319
				Color(240, 248, 255, 44), -- 319
				ex1Sx - 12, -- 320
				pedTop + 4, -- 320
				Color(224, 238, 252, 10), -- 320
				ex1Sx - 42, -- 321
				pedTop + 4, -- 321
				Color(224, 238, 252, 0) -- 321
			) -- 321
			drawMuseumPlaque( -- 324
				uiArt, -- 324
				uiInkDraw, -- 324
				texts, -- 324
				"ex1", -- 324
				ex1Sx, -- 324
				192, -- 324
				"02 · 守城器物与旧红布", -- 324
				active1, -- 324
				inspected.garrison_relics == true, -- 324
				breathe -- 324
			) -- 324
		end -- 324
		hitBoxes[#hitBoxes + 1] = { -- 326
			idx = 1, -- 326
			rect = Rect(ex1Sx - caseW * 0.5 - 6, pedBottom, caseW + 12, glassTop - pedBottom + 10) -- 326
		} -- 326
	end -- 326
	local ex2Sx = toScreenX(456) -- 330
	if ex2Sx > -180 and ex2Sx < w + 180 then -- 330
		local active2 = not inLampTurn and not suppressOverlays and nearExhibitIdx == 2 -- 332
		placeSolidPanel( -- 334
			uiArt, -- 334
			"fe06_ex2_mat", -- 334
			ex2Sx, -- 334
			395, -- 334
			178, -- 334
			198, -- 334
			Color(226, 220, 206, 255), -- 334
			0.96, -- 334
			-4 -- 334
		) -- 334
		uiArt:tryPlace( -- 335
			"sh_museum_plate_wall", -- 335
			"fe06_ex2_plate", -- 335
			ex2Sx, -- 335
			395, -- 335
			152, -- 335
			184, -- 335
			{opacity = 0.96, layer = -3} -- 335
		) -- 335
		if not suppressOverlays then -- 335
			if active2 then -- 335
				fillRadialGlow( -- 341
					uiGlow, -- 341
					ex2Sx, -- 341
					395, -- 341
					118, -- 341
					134, -- 341
					Color(238, 214, 170, 38), -- 341
					Color(238, 214, 170, 0), -- 341
					16 -- 341
				) -- 341
			end -- 341
			drawMuseumPlaque( -- 343
				uiArt, -- 343
				uiInkDraw, -- 343
				texts, -- 343
				"ex2", -- 343
				ex2Sx, -- 343
				234, -- 343
				"03 · 筑城巡海版画", -- 343
				active2, -- 343
				inspected.ming_fort_print == true, -- 343
				breathe -- 343
			) -- 343
		end -- 343
		hitBoxes[#hitBoxes + 1] = { -- 345
			idx = 2, -- 345
			rect = Rect(ex2Sx - 100, 214, 200, 306) -- 345
		} -- 345
	end -- 345
	local ex3Sx = toScreenX(638) -- 349
	if ex3Sx > -220 and ex3Sx < w + 220 then -- 349
		local active3 = not inLampTurn and not suppressOverlays and nearExhibitIdx == 3 -- 351
		local pedW = 145 -- 352
		local pedTop = 256 -- 353
		local glassH = 104 -- 354
		if not paintedHall then -- 354
			uiDraw:drawRect( -- 356
				Rect(ex3Sx - pedW * 0.5, floorY, pedW, pedTop - floorY), -- 356
				Color(26, 31, 39, 252), -- 356
				1.2, -- 356
				Color(96, 106, 118, 185) -- 356
			) -- 356
			uiDraw:drawRect( -- 357
				Rect(ex3Sx - pedW * 0.48, pedTop, pedW * 0.96, glassH), -- 357
				Color(16, 22, 30, 165), -- 357
				1.4, -- 357
				Color(180, 196, 214, 195) -- 357
			) -- 357
		end -- 357
		placeSolidPanel( -- 360
			uiArt, -- 360
			"fe06_ex3_velvet", -- 360
			ex3Sx, -- 360
			pedTop + 8, -- 360
			112, -- 360
			16, -- 360
			Color(20, 24, 32, 255), -- 360
			0.94, -- 360
			-3 -- 360
		) -- 360
		uiArt:tryPlacePath( -- 362
			"assets/art/cutscene_cuff_rig.clip|needle_pouch_compass", -- 363
			"fe06_hall_pouch_token", -- 364
			ex3Sx - 16, -- 365
			pedTop + 44, -- 366
			60, -- 367
			62, -- 368
			{ -- 369
				anchorX = 0.5, -- 370
				anchorY = 0.5, -- 371
				angle = -4, -- 372
				opacity = 0.98, -- 373
				smooth = true, -- 374
				layer = -1 -- 375
			} -- 375
		) -- 375
		uiArt:tryPlace( -- 378
			"fe_tower_pouch_note", -- 378
			"fe06_hall_letter", -- 378
			ex3Sx + 28, -- 378
			pedTop + 36, -- 378
			40, -- 378
			32, -- 378
			{opacity = 0.94, layer = -2} -- 378
		) -- 378
		drawFoldedPatchedSleeve( -- 382
			uiArt, -- 382
			uiInkDraw, -- 382
			"fe06_hall_sleeve", -- 382
			ex3Sx + 22, -- 382
			pedTop + 17, -- 382
			44, -- 382
			16, -- 382
			-1, -- 382
			false -- 382
		) -- 382
		if not suppressOverlays then -- 382
			fillGradQuad( -- 385
				uiInkDraw, -- 386
				ex3Sx - 28, -- 387
				pedTop + glassH - 2, -- 387
				Color(230, 240, 252, 30), -- 387
				ex3Sx + 14, -- 388
				pedTop + glassH - 2, -- 388
				Color(242, 248, 255, 56), -- 388
				ex3Sx - 10, -- 389
				pedTop + 4, -- 389
				Color(230, 240, 252, 14), -- 389
				ex3Sx - 48, -- 390
				pedTop + 4, -- 390
				Color(230, 240, 252, 0) -- 390
			) -- 390
			fillRadialGlow( -- 392
				uiGlow, -- 392
				ex3Sx, -- 392
				pedTop + glassH - 12, -- 392
				92, -- 392
				134, -- 392
				Color(232, 238, 248, active3 and 72 or 48), -- 392
				Color(168, 192, 220, 0), -- 392
				16 -- 392
			) -- 392
			drawMuseumPlaque( -- 393
				uiArt, -- 393
				uiInkDraw, -- 393
				texts, -- 393
				"ex3", -- 393
				ex3Sx, -- 393
				186, -- 393
				"04 · 宁村所铜腰牌", -- 393
				active3, -- 393
				inspected.waist_token_case == true, -- 393
				breathe -- 393
			) -- 393
		end -- 393
		hitBoxes[#hitBoxes + 1] = { -- 395
			idx = 3, -- 395
			rect = Rect(ex3Sx - 78, 108, 156, 260) -- 395
		} -- 395
	end -- 395
	local ex4Sx = toScreenX(810) -- 399
	if ex4Sx > -200 and ex4Sx < w + 200 then -- 399
		local active4 = not inLampTurn and not suppressOverlays and nearExhibitIdx == 4 -- 401
		placeSolidPanel( -- 403
			uiArt, -- 403
			"fe06_ex4_mat", -- 403
			ex4Sx, -- 403
			384, -- 403
			166, -- 403
			188, -- 403
			Color(224, 220, 208, 255), -- 403
			0.96, -- 403
			-4 -- 403
		) -- 403
		uiArt:tryPlace( -- 404
			"sh_museum_plate_lamp", -- 404
			"fe06_ex4_plate", -- 404
			ex4Sx, -- 404
			384, -- 404
			144, -- 404
			174, -- 404
			{opacity = 0.96, layer = -3} -- 404
		) -- 404
		local lecW = 148 -- 409
		local lecBot = 132 -- 410
		local lecPedTop = 198 -- 411
		local lecGlassTop = 256 -- 412
		placeSolidPanel( -- 413
			uiArt, -- 413
			"fe06_ex4_shadow", -- 413
			ex4Sx, -- 413
			lecBot - 4, -- 413
			lecW + 16, -- 413
			10, -- 413
			Color(6, 8, 12, 255), -- 413
			0.62, -- 413
			-4 -- 413
		) -- 413
		placeSolidPanel( -- 414
			uiArt, -- 414
			"fe06_ex4_ped", -- 414
			ex4Sx, -- 414
			(lecBot + lecPedTop) * 0.5, -- 414
			lecW, -- 414
			lecPedTop - lecBot, -- 414
			Color(30, 35, 43, 255), -- 414
			0.96, -- 414
			-3 -- 414
		) -- 414
		placeSolidPanel( -- 415
			uiArt, -- 415
			"fe06_ex4_glass", -- 415
			ex4Sx, -- 415
			(lecPedTop + lecGlassTop) * 0.5, -- 415
			lecW - 8, -- 415
			lecGlassTop - lecPedTop, -- 415
			Color(134, 152, 174, 255), -- 415
			0.22, -- 415
			-2 -- 415
		) -- 415
		uiArt:tryPlace( -- 417
			"ink_song_paper", -- 417
			"fe06_ex4_ledger", -- 417
			ex4Sx - 20, -- 417
			lecPedTop + 20, -- 417
			62, -- 417
			34, -- 417
			{ -- 417
				color = Color(238, 232, 218, 255), -- 418
				opacity = 0.96, -- 419
				layer = -1 -- 420
			} -- 420
		) -- 420
		uiArt:tryPlace( -- 422
			"fe_tower_lantern_detail", -- 422
			"fe06_ex4_lantern", -- 422
			ex4Sx + 34, -- 422
			lecPedTop + 28, -- 422
			30, -- 422
			50, -- 422
			{opacity = 0.96, layer = -1} -- 422
		) -- 422
		if not suppressOverlays then -- 422
			uiInkDraw:drawRect( -- 427
				Rect(ex4Sx - (lecW - 8) * 0.5, lecPedTop, lecW - 8, lecGlassTop - lecPedTop), -- 428
				Color(0, 0, 0, 0), -- 429
				1, -- 430
				Color(194, 208, 224, active4 and 150 or 100) -- 431
			) -- 431
			fillRadialGlow( -- 433
				uiGlow, -- 433
				ex4Sx + 34, -- 433
				lecPedTop + 30, -- 433
				44, -- 433
				48, -- 433
				Color(248, 214, 156, active4 and 76 or 48), -- 433
				Color(248, 214, 156, 0), -- 433
				14 -- 433
			) -- 433
			drawMuseumPlaque( -- 434
				uiArt, -- 434
				uiInkDraw, -- 434
				texts, -- 434
				"ex4", -- 434
				ex4Sx, -- 434
				162, -- 434
				"05 · 北塔夜灯与收籍簿", -- 434
				active4, -- 434
				inspected.tower_ledger == true, -- 434
				breathe -- 434
			) -- 434
		end -- 434
		hitBoxes[#hitBoxes + 1] = { -- 436
			idx = 4, -- 436
			rect = Rect(ex4Sx - 96, lecBot, 192, 370) -- 436
		} -- 436
	end -- 436
	return hitBoxes -- 439
end -- 226
--- 渲染观展特写卡（高可读宋明馆藏风居中展卡，键鼠/手柄/触屏三端可翻阅关闭）。
function ____exports.renderMuseumExhibitModal(uiDraw, uiInkDraw, uiArt, uiGlow, texts, exhibitIdx, archive, inspected, w, h, inputMode, gamepadLayout, pointerUi, pointerInside) -- 494
	if pointerInside == nil then -- 494
		pointerInside = false -- 508
	end -- 508
	local ex = ____exports.MUSEUM_EXHIBITS[exhibitIdx + 1] or ____exports.MUSEUM_EXHIBITS[1] -- 510
	placeSolidPanel( -- 513
		uiArt, -- 513
		"fe06_modal_scrim", -- 513
		w * 0.5, -- 513
		h * 0.5, -- 513
		w * 1.35, -- 513
		h * 1.35, -- 513
		Color(7, 9, 14, 255), -- 513
		0.84, -- 513
		20 -- 513
	) -- 513
	local cardW = math.min(860, w - 72) -- 516
	local cardH = math.min(476, h - 92) -- 517
	local cardX = (w - cardW) * 0.5 -- 518
	local cardY = (h - cardH) * 0.5 -- 519
	local panel = Rect(cardX, cardY, cardW, cardH) -- 520
	placeSolidPanel( -- 523
		uiArt, -- 523
		"fe06_modal_bg", -- 523
		w * 0.5, -- 523
		h * 0.5, -- 523
		cardW + 44, -- 523
		cardH + 44, -- 523
		Color(15, 19, 27, 255), -- 523
		0.96, -- 523
		21 -- 523
	) -- 523
	placeSolidPanel( -- 524
		uiArt, -- 524
		"fe06_modal_bg_core", -- 524
		w * 0.5, -- 524
		h * 0.5, -- 524
		cardW + 16, -- 524
		cardH + 16, -- 524
		Color(17, 21, 29, 255), -- 524
		0.98, -- 524
		22 -- 524
	) -- 524
	uiInkDraw:drawRect( -- 525
		panel, -- 525
		Color(0, 0, 0, 0), -- 525
		1.3, -- 525
		toColor(PALETTE.amber, 165) -- 525
	) -- 525
	uiInkDraw:drawRect( -- 526
		Rect(cardX + 7, cardY + 7, cardW - 14, cardH - 14), -- 526
		Color(0, 0, 0, 0), -- 526
		0.7, -- 526
		toColor(PALETTE.silkDim, 85) -- 526
	) -- 526
	drawFiligreeCorners( -- 527
		uiInkDraw, -- 527
		uiArt, -- 527
		"fe06_modal_corner", -- 527
		cardX + 12, -- 527
		cardY + 12, -- 527
		cardW - 24, -- 527
		cardH - 24, -- 527
		PALETTE.amber, -- 527
		0.72, -- 527
		22, -- 527
		false, -- 527
		23 -- 527
	) -- 527
	local artW = math.floor(cardW * 0.39 + 0.5) -- 530
	local artH = cardH - 84 -- 531
	local artX = cardX + 28 -- 532
	local artY = cardY + 46 -- 533
	local artCx = artX + artW * 0.5 -- 534
	local artCy = artY + artH * 0.5 -- 535
	placeSolidPanel( -- 536
		uiArt, -- 536
		"fe06_modal_art_well", -- 536
		artCx, -- 536
		artCy, -- 536
		artW + 18, -- 536
		artH + 18, -- 536
		Color(11, 14, 20, 255), -- 536
		0.96, -- 536
		23 -- 536
	) -- 536
	uiInkDraw:drawRect( -- 537
		Rect(artX, artY, artW, artH), -- 537
		Color(0, 0, 0, 0), -- 537
		0.9, -- 537
		Color(122, 134, 148, 128) -- 537
	) -- 537
	fillRadialGlow( -- 538
		uiGlow, -- 538
		artCx, -- 538
		artCy + artH * 0.12, -- 538
		artW * 0.58, -- 538
		artH * 0.52, -- 538
		Color(232, 212, 174, 44), -- 538
		Color(232, 212, 174, 0), -- 538
		18 -- 538
	) -- 538
	renderExhibitModalArt( -- 540
		uiArt, -- 540
		uiInkDraw, -- 540
		texts, -- 540
		ex, -- 540
		archive, -- 540
		artCx, -- 540
		artCy, -- 540
		artW, -- 540
		artH -- 540
	) -- 540
	local infoX = artX + artW + 30 -- 543
	local infoW = cardX + cardW - infoX - 28 -- 544
	local topY = cardY + cardH - 44 -- 545
	local seenCount = 0 -- 547
	local i = 0 -- 548
	do -- 548
		i = 0 -- 549
		while i < #____exports.MUSEUM_EXHIBITS do -- 549
			if inspected[____exports.MUSEUM_EXHIBITS[i + 1].id] then -- 549
				seenCount = seenCount + 1 -- 551
			end -- 551
			i = i + 1 -- 549
		end -- 549
	end -- 549
	texts:put( -- 556
		"xs", -- 556
		(((ex.code .. "  ·  ") .. tostring(exhibitIdx + 1)) .. " / ") .. tostring(#____exports.MUSEUM_EXHIBITS), -- 556
		infoX, -- 556
		topY, -- 556
		toColor(PALETTE.amber), -- 556
		0, -- 556
		0.5, -- 556
		"Left", -- 556
		1.4, -- 556
		0.94, -- 556
		0.08 -- 556
	) -- 556
	texts:put( -- 557
		"xs", -- 557
		(("已观展 " .. tostring(seenCount)) .. " / ") .. tostring(#____exports.MUSEUM_EXHIBITS), -- 557
		infoX + infoW, -- 557
		topY, -- 557
		toColor(PALETTE.textDim), -- 557
		1, -- 557
		0.5, -- 557
		"Right", -- 557
		0.8, -- 557
		0.86, -- 557
		0.08 -- 557
	) -- 557
	texts:put( -- 560
		"md", -- 560
		ex.title, -- 560
		infoX, -- 560
		topY - 38, -- 560
		toColor(PALETTE.textBright), -- 560
		0, -- 560
		0.5, -- 560
		"Left", -- 560
		1.2, -- 560
		0.98, -- 560
		0.12 -- 560
	) -- 560
	texts:put( -- 562
		"xs", -- 562
		ex.era, -- 562
		infoX, -- 562
		topY - 68, -- 562
		toColor(PALETTE.jadeMist), -- 562
		0, -- 562
		0.5, -- 562
		"Left", -- 562
		0.8, -- 562
		0.88, -- 562
		0.08 -- 562
	) -- 562
	drawHairline( -- 564
		uiInkDraw, -- 564
		uiArt, -- 564
		"fe06_modal_div", -- 564
		infoX + infoW * 0.5, -- 564
		topY - 88, -- 564
		infoW, -- 564
		PALETTE.silkDim, -- 564
		0.48, -- 564
		false, -- 564
		23 -- 564
	) -- 564
	local bodyLines = resolveExhibitLines(ex, archive) -- 567
	local bodyTopY = topY - 116 -- 568
	local lineStep = 31 -- 569
	do -- 569
		i = 0 -- 570
		while i < #bodyLines do -- 570
			local isNoteLine = ex.artKind == "tower_ledger" and i == #bodyLines - 1 -- 571
			texts:put( -- 572
				"sm", -- 573
				bodyLines[i + 1], -- 574
				infoX, -- 575
				bodyTopY - i * lineStep, -- 576
				toColor(isNoteLine and PALETTE.amberCore or PALETTE.textMid), -- 577
				0, -- 578
				0.5, -- 579
				"Left", -- 580
				0.5, -- 581
				isNoteLine and 0.96 or 0.92, -- 582
				0.08 -- 583
			) -- 583
			i = i + 1 -- 570
		end -- 570
	end -- 570
	local btnH = 36 -- 588
	local btnY = cardY + 24 -- 589
	local prevW = 112 -- 590
	local nextW = 112 -- 591
	local closeW = 136 -- 592
	local prevBtn = Rect(infoX, btnY, prevW, btnH) -- 593
	local nextBtn = Rect(infoX + prevW + 14, btnY, nextW, btnH) -- 594
	local closeBtn = Rect(infoX + infoW - closeW, btnY, closeW, btnH) -- 595
	local prevHover = pointerInside and pointerUi ~= nil and prevBtn:containsPoint(pointerUi) -- 597
	local nextHover = pointerInside and pointerUi ~= nil and nextBtn:containsPoint(pointerUi) -- 598
	local closeHover = pointerInside and pointerUi ~= nil and closeBtn:containsPoint(pointerUi) -- 599
	drawModalButton( -- 601
		uiArt, -- 601
		uiInkDraw, -- 601
		texts, -- 601
		"prev", -- 601
		prevBtn, -- 601
		"‹ 上一件", -- 601
		prevHover, -- 601
		false -- 601
	) -- 601
	drawModalButton( -- 602
		uiArt, -- 602
		uiInkDraw, -- 602
		texts, -- 602
		"next", -- 602
		nextBtn, -- 602
		"下一件 ›", -- 602
		nextHover, -- 602
		false -- 602
	) -- 602
	local closeLabel = getActiveTarget():adaptHintSentence("[E] 收起展签", inputMode, gamepadLayout) -- 603
	drawModalButton( -- 604
		uiArt, -- 604
		uiInkDraw, -- 604
		texts, -- 604
		"close", -- 604
		closeBtn, -- 604
		closeLabel, -- 604
		closeHover, -- 604
		true -- 604
	) -- 604
	local navTip = inputMode == "touch" and "轻触左右按钮切换馆藏，点卡外收起" or getActiveTarget():adaptHintSentence("[A/D] 切换展品  ·  [Esc] 收起", inputMode, gamepadLayout) -- 607
	texts:put( -- 610
		"xs", -- 610
		navTip, -- 610
		artCx, -- 610
		cardY + 24, -- 610
		toColor(PALETTE.textDim), -- 610
		0.5, -- 610
		0.5, -- 610
		"Center", -- 610
		0.5, -- 610
		0.78, -- 610
		0.06 -- 610
	) -- 610
	return {panel = panel, prevBtn = prevBtn, nextBtn = nextBtn, closeBtn = closeBtn} -- 612
end -- 494
return ____exports -- 494