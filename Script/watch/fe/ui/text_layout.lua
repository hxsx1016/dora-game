-- [ts]: text_layout.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__ArrayUnshift = ____lualib.__TS__ArrayUnshift -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local ____exports = {} -- 1
--- 正文字号候选：21px 优先，只有行数放不下才降档（现有全部台词在 21px 下 ≤2 行）。
____exports.DIALOGUE_FONTS = {{ -- 22
	bucket = "md", -- 23
	fontSize = 21, -- 23
	spacing = 1, -- 23
	lineStep = 28, -- 23
	maxLines = 2 -- 23
}, { -- 24
	bucket = "sm", -- 24
	fontSize = 18, -- 24
	spacing = 0.8, -- 24
	lineStep = 24, -- 24
	maxLines = 3 -- 24
}, { -- 25
	bucket = "xs", -- 25
	fontSize = 15, -- 25
	spacing = 0.5, -- 25
	lineStep = 20, -- 25
	maxLines = 4 -- 25
}} -- 25
--- A 级对白框：左侧 24 pad + 52 肖像 + 18 gap。
____exports.PANEL_RESERVED_LEFT = 94 -- 29
--- A 级对白框右侧内边距（与旧版一致）。
____exports.PANEL_RIGHT_PAD = 28 -- 31
--- 面板最小宽度（与旧版一致）。
____exports.PANEL_MIN_WIDTH = 540 -- 33
--- 行宽右侧额外安全余量，防止字宽表/字体回退带来的 1~3px 误差。
____exports.PANEL_LINE_SLACK = 6 -- 35
--- 中文排版避头标点：不能出现在行首。
____exports.NO_LINE_START = "。，、；：？！）】》」』”’…—·%" -- 38
--- 中文排版避尾标点：不能出现在行尾。（字库缺少对应尖括号字形，不纳入；见 tools/audit-assets.py）
____exports.NO_LINE_END = "（【《「『“‘" -- 40
--- LXGW Neo ZhiSong ASCII advance（0x20..0x7E，单位 em，来自 TTF hmtx，upem=2048）。
local ASCII_ADVANCE = { -- 43
	0.29, -- 44
	0.282, -- 44
	0.353, -- 44
	0.618, -- 44
	0.618, -- 44
	0.784, -- 44
	0.726, -- 44
	0.212, -- 44
	0.365, -- 44
	0.365, -- 44
	0.25, -- 45
	0.678, -- 45
	0.238, -- 45
	0.295, -- 45
	0.238, -- 45
	0.5, -- 45
	0.618, -- 45
	0.618, -- 45
	0.618, -- 45
	0.618, -- 45
	0.618, -- 46
	0.618, -- 46
	0.618, -- 46
	0.618, -- 46
	0.618, -- 46
	0.618, -- 46
	0.288, -- 46
	0.288, -- 46
	0.678, -- 46
	0.678, -- 46
	0.678, -- 47
	0.504, -- 47
	0.899, -- 47
	0.724, -- 47
	0.709, -- 47
	0.73, -- 47
	0.787, -- 47
	0.699, -- 47
	0.64, -- 47
	0.782, -- 47
	0.819, -- 48
	0.379, -- 48
	0.472, -- 48
	0.721, -- 48
	0.607, -- 48
	0.954, -- 48
	0.816, -- 48
	0.801, -- 48
	0.642, -- 48
	0.801, -- 48
	0.695, -- 49
	0.614, -- 49
	0.624, -- 49
	0.792, -- 49
	0.718, -- 49
	0.96, -- 49
	0.72, -- 49
	0.685, -- 49
	0.632, -- 49
	0.34, -- 49
	0.5, -- 50
	0.34, -- 50
	0.5, -- 50
	0.5, -- 50
	0.5, -- 50
	0.543, -- 50
	0.601, -- 50
	0.535, -- 50
	0.614, -- 50
	0.558, -- 50
	0.313, -- 51
	0.551, -- 51
	0.616, -- 51
	0.301, -- 51
	0.304, -- 51
	0.564, -- 51
	0.293, -- 51
	0.897, -- 51
	0.628, -- 51
	0.589, -- 51
	0.615, -- 52
	0.598, -- 52
	0.405, -- 52
	0.476, -- 52
	0.332, -- 52
	0.609, -- 52
	0.533, -- 52
	0.78, -- 52
	0.52, -- 52
	0.534, -- 52
	0.461, -- 53
	0.339, -- 53
	0.196, -- 53
	0.339, -- 53
	0.6 -- 53
} -- 53
local ASCII_FIRST = 32 -- 55
local WIDTH_SCALE = 1.01 -- 56
local CACHE_LIMIT = 512 -- 57
local TOKEN_WORD = 0 -- 58
local TOKEN_BREAK = 1 -- 59
local TOKEN_SPACE = 2 -- 60
local wrapCache = {} -- 82
local wrapCacheCount = 0 -- 83
local function asciiAdvance(b) -- 85
	local idx = b - ASCII_FIRST -- 86
	if idx >= 0 and idx < #ASCII_ADVANCE then -- 87
		return ASCII_ADVANCE[idx + 1] -- 88
	end -- 88
	return 0.6 -- 90
end -- 85
--- 单字符 advance（em）。b 为 UTF-8 首字节。
local function advanceEm(ch, b) -- 94
	if b < 128 then -- 95
		return asciiAdvance(b) -- 96
	end -- 96
	if ch == "·" then -- 98
		return 0.24 -- 99
	end -- 99
	if ch == "“" or ch == "”" then -- 101
		return 0.52 -- 102
	end -- 102
	if ch == "‘" or ch == "’" then -- 104
		return 0.32 -- 105
	end -- 105
	if b < 224 then -- 107
		return 0.62 -- 108
	end -- 108
	return 1 -- 110
end -- 94
--- 读取 text[i] 处的完整 UTF-8 字符（绝不按字节切字）。
local function readChar(text, i) -- 114
	local b = __TS__StringCharCodeAt(text, i) -- 115
	local step = 1 -- 116
	if b >= 240 then -- 117
		step = 4 -- 118
	elseif b >= 224 then -- 119
		step = 3 -- 120
	elseif b >= 192 then -- 121
		step = 2 -- 122
	end -- 122
	local ch = __TS__StringSlice(text, i, i + step) -- 124
	return { -- 125
		ch = ch, -- 125
		next = i + step, -- 125
		em = advanceEm(ch, b) -- 125
	} -- 125
end -- 114
local function isAsciiAlnum(b) -- 128
	return b >= 48 and b <= 57 or b >= 65 and b <= 90 or b >= 97 and b <= 122 -- 129
end -- 128
local function isAsciiSpace(b) -- 132
	return b == 32 or b == 9 or b == 13 -- 133
end -- 132
local function firstCharOf(text) -- 136
	if text == "" then -- 137
		return "" -- 138
	end -- 138
	return readChar(text, 0).ch -- 140
end -- 136
local function lastCharOf(text) -- 143
	if text == "" then -- 144
		return "" -- 145
	end -- 145
	local i = 0 -- 147
	local last = "" -- 148
	while i < #text do -- 149
		local c = readChar(text, i) -- 150
		last = c.ch -- 151
		i = c.next -- 152
	end -- 152
	return last -- 154
end -- 143
local function charInSet(ch, set) -- 157
	return ch ~= "" and (string.find(set, ch, nil, true) or 0) - 1 >= 0 -- 158
end -- 157
local function tokenNoStart(text) -- 161
	return charInSet( -- 162
		firstCharOf(text), -- 162
		____exports.NO_LINE_START -- 162
	) -- 162
end -- 161
local function tokenNoEnd(text) -- 165
	return charInSet( -- 166
		lastCharOf(text), -- 166
		____exports.NO_LINE_END -- 166
	) -- 166
end -- 165
local function makeToken(text, em, chars, kind) -- 169
	local isWord = kind == TOKEN_WORD -- 170
	local ____text_2 = text -- 172
	local ____em_3 = em -- 173
	local ____chars_4 = chars -- 174
	local ____kind_5 = kind -- 175
	local ____isWord_0 -- 176
	if isWord then -- 176
		____isWord_0 = tokenNoStart(text) -- 176
	else -- 176
		____isWord_0 = false -- 176
	end -- 176
	local ____isWord_1 -- 177
	if isWord then -- 177
		____isWord_1 = tokenNoEnd(text) -- 177
	else -- 177
		____isWord_1 = false -- 177
	end -- 177
	return { -- 171
		text = ____text_2, -- 172
		em = ____em_3, -- 173
		chars = ____chars_4, -- 174
		kind = ____kind_5, -- 175
		noStart = ____isWord_0, -- 176
		noEnd = ____isWord_1 -- 177
	} -- 177
end -- 169
--- 把段落切成排版 token：ASCII 单词整词、`——`/`……` 成对、其余逐字。
local function tokenize(text, maxWidth) -- 182
	local out = {} -- 183
	local i = 0 -- 184
	while i < #text do -- 185
		do -- 185
			local b = __TS__StringCharCodeAt(text, i) -- 186
			if b == 10 then -- 187
				out[#out + 1] = makeToken("\n", 0, 0, TOKEN_BREAK) -- 188
				i = i + 1 -- 189
				goto __continue26 -- 190
			end -- 190
			if isAsciiSpace(b) then -- 192
				out[#out + 1] = makeToken(" ", 0.29, 1, TOKEN_SPACE) -- 193
				i = i + 1 -- 194
				goto __continue26 -- 195
			end -- 195
			if isAsciiAlnum(b) then -- 197
				local j = i -- 198
				local em = 0 -- 199
				local count = 0 -- 200
				while j < #text do -- 201
					local bb = __TS__StringCharCodeAt(text, j) -- 202
					if not isAsciiAlnum(bb) then -- 203
						break -- 204
					end -- 204
					em = em + asciiAdvance(bb) -- 206
					count = count + 1 -- 207
					j = j + 1 -- 208
				end -- 208
				if count > 12 and em * 21 > maxWidth * 0.95 then -- 210
					local k = i -- 211
					while k < j do -- 212
						local c = readChar(text, k) -- 213
						out[#out + 1] = makeToken(c.ch, c.em, 1, TOKEN_WORD) -- 214
						k = c.next -- 215
					end -- 215
				else -- 215
					out[#out + 1] = makeToken( -- 218
						__TS__StringSlice(text, i, j), -- 218
						em, -- 218
						count, -- 218
						TOKEN_WORD -- 218
					) -- 218
				end -- 218
				i = j -- 220
				goto __continue26 -- 221
			end -- 221
			local c = readChar(text, i) -- 223
			if c.ch == "—" and c.next < #text then -- 224
				local n = readChar(text, c.next) -- 225
				if n.ch == "—" then -- 226
					out[#out + 1] = makeToken("——", 2, 2, TOKEN_WORD) -- 227
					i = n.next -- 228
					goto __continue26 -- 229
				end -- 229
			end -- 229
			if c.ch == "…" and c.next < #text then -- 232
				local n = readChar(text, c.next) -- 233
				if n.ch == "…" then -- 234
					out[#out + 1] = makeToken("……", 2, 2, TOKEN_WORD) -- 235
					i = n.next -- 236
					goto __continue26 -- 237
				end -- 237
			end -- 237
			out[#out + 1] = makeToken(c.ch, c.em, 1, TOKEN_WORD) -- 240
			i = c.next -- 241
		end -- 241
		::__continue26:: -- 241
	end -- 241
	return out -- 243
end -- 182
local function tokensWidth(tokens, fontSize, spacing) -- 246
	local em = 0 -- 247
	local chars = 0 -- 248
	local i = 0 -- 249
	do -- 249
		i = 0 -- 250
		while i < #tokens do -- 250
			em = em + tokens[i + 1].em -- 251
			chars = chars + tokens[i + 1].chars -- 252
			i = i + 1 -- 250
		end -- 250
	end -- 250
	if chars <= 0 then -- 254
		return 0 -- 255
	end -- 255
	return em * fontSize * WIDTH_SCALE + spacing * (chars - 1) -- 257
end -- 246
local function tokensText(tokens) -- 260
	local s = "" -- 261
	local i = 0 -- 262
	do -- 262
		i = 0 -- 263
		while i < #tokens do -- 263
			s = s .. tokens[i + 1].text -- 264
			i = i + 1 -- 263
		end -- 263
	end -- 263
	return s -- 266
end -- 260
local function trimTokensEnd(tokens) -- 269
	while #tokens > 0 and tokens[#tokens].kind == TOKEN_SPACE do -- 270
		table.remove(tokens) -- 271
	end -- 271
	while #tokens > 0 and tokens[1].kind == TOKEN_SPACE do -- 273
		table.remove(tokens, 1) -- 274
	end -- 274
end -- 269
local function tokenAddWidth(curChars, tk, fontSize, spacing) -- 278
	local em = tk.em * fontSize * WIDTH_SCALE -- 279
	if tk.chars <= 0 then -- 280
		return em -- 281
	end -- 281
	if curChars > 0 then -- 283
		return em + spacing * tk.chars -- 284
	end -- 284
	return em + spacing * (tk.chars - 1) -- 286
end -- 278
--- 贪心折行（含避头尾）。
local function greedyWrap(text, maxWidth, fontSize, spacing) -- 290
	local tokens = tokenize(text, maxWidth) -- 291
	local lines = {} -- 292
	local cur = {} -- 293
	local curWidth = 0 -- 294
	local curChars = 0 -- 295
	local i = 0 -- 296
	while i < #tokens do -- 297
		do -- 297
			local tk = tokens[i + 1] -- 298
			if tk.kind == TOKEN_BREAK then -- 299
				trimTokensEnd(cur) -- 300
				lines[#lines + 1] = cur -- 301
				cur = {} -- 302
				curWidth = 0 -- 303
				curChars = 0 -- 304
				i = i + 1 -- 305
				goto __continue53 -- 306
			end -- 306
			if tk.kind == TOKEN_SPACE and curChars == 0 then -- 308
				i = i + 1 -- 309
				goto __continue53 -- 310
			end -- 310
			local add = tokenAddWidth(curChars, tk, fontSize, spacing) -- 312
			if curChars > 0 and curWidth + add > maxWidth then -- 313
				if tk.kind == TOKEN_SPACE then -- 314
					trimTokensEnd(cur) -- 315
					lines[#lines + 1] = cur -- 316
					cur = {} -- 317
					curWidth = 0 -- 318
					curChars = 0 -- 319
					i = i + 1 -- 320
					goto __continue53 -- 321
				end -- 321
				local carry = {} -- 323
				local last = #cur > 0 and cur[#cur] or nil -- 324
				if last ~= nil and last.kind == TOKEN_SPACE then -- 325
					table.remove(cur) -- 326
					last = #cur > 0 and cur[#cur] or nil -- 327
				end -- 327
				if tk.noStart and last ~= nil and last.kind == TOKEN_WORD and #cur >= 2 then -- 329
					table.remove(cur) -- 330
					__TS__ArrayUnshift(carry, last) -- 331
					while #cur >= 2 do -- 332
						local prev = cur[#cur] -- 333
						if prev.kind == TOKEN_WORD and prev.noEnd then -- 334
							table.remove(cur) -- 335
							__TS__ArrayUnshift(carry, prev) -- 336
						else -- 336
							break -- 338
						end -- 338
					end -- 338
				elseif last ~= nil and last.kind == TOKEN_WORD and last.noEnd and #cur >= 2 then -- 341
					table.remove(cur) -- 342
					carry[#carry + 1] = last -- 343
				end -- 343
				trimTokensEnd(cur) -- 345
				lines[#lines + 1] = cur -- 346
				cur = {} -- 347
				curWidth = 0 -- 348
				curChars = 0 -- 349
				local m = 0 -- 350
				do -- 350
					m = 0 -- 351
					while m < #carry do -- 351
						local mv = carry[m + 1] -- 352
						curWidth = curWidth + tokenAddWidth(curChars, mv, fontSize, spacing) -- 353
						curChars = curChars + mv.chars -- 354
						cur[#cur + 1] = mv -- 355
						m = m + 1 -- 351
					end -- 351
				end -- 351
				curWidth = curWidth + tokenAddWidth(curChars, tk, fontSize, spacing) -- 357
				curChars = curChars + tk.chars -- 358
				cur[#cur + 1] = tk -- 359
				i = i + 1 -- 360
				goto __continue53 -- 361
			end -- 361
			cur[#cur + 1] = tk -- 363
			curWidth = curWidth + add -- 364
			curChars = curChars + tk.chars -- 365
			i = i + 1 -- 366
		end -- 366
		::__continue53:: -- 366
	end -- 366
	trimTokensEnd(cur) -- 368
	if #cur > 0 or #lines == 0 then -- 369
		lines[#lines + 1] = cur -- 370
	end -- 370
	return lines -- 372
end -- 290
--- 两行均衡：把首行末尾的「词 + 其后闭标点」逐步挪到次行行首，直到两行尽量等宽。
local function balanceTwoLines(line1, line2, fontSize, spacing, maxWidth) -- 376
	local guard = 0 -- 377
	while guard < 24 and #line1 >= 2 and #line2 > 0 do -- 378
		local w1 = tokensWidth(line1, fontSize, spacing) -- 379
		local w2 = tokensWidth(line2, fontSize, spacing) -- 380
		if w1 - w2 < fontSize * 1.05 then -- 381
			break -- 382
		end -- 382
		local idx = #line1 - 1 -- 384
		while idx > 0 and line1[idx + 1].kind == TOKEN_SPACE do -- 385
			idx = idx - 1 -- 386
		end -- 386
		if idx <= 0 then -- 388
			break -- 389
		end -- 389
		local start = idx -- 392
		while start > 0 and line1[start + 1].kind == TOKEN_WORD and line1[start + 1].noStart do -- 393
			start = start - 1 -- 394
		end -- 394
		if line1[start + 1].kind ~= TOKEN_WORD or line1[start + 1].noStart then -- 396
			break -- 397
		end -- 397
		local remainWord = false -- 399
		local k = 0 -- 400
		do -- 400
			k = 0 -- 401
			while k < start do -- 401
				if line1[k + 1].kind == TOKEN_WORD then -- 402
					remainWord = true -- 403
					break -- 404
				end -- 404
				k = k + 1 -- 401
			end -- 401
		end -- 401
		if not remainWord then -- 407
			break -- 408
		end -- 408
		local movedTokens = __TS__ArraySplice(line1, start, #line1 - start) -- 410
		if #line1 > 0 and tokenNoEnd(tokensText(line1)) then -- 411
			local m = 0 -- 412
			do -- 412
				m = 0 -- 413
				while m < #movedTokens do -- 413
					line1[#line1 + 1] = movedTokens[m + 1] -- 414
					m = m + 1 -- 413
				end -- 413
			end -- 413
			break -- 416
		end -- 416
		local count = #movedTokens -- 418
		local j = count - 1 -- 419
		do -- 419
			j = count - 1 -- 420
			while j >= 0 do -- 420
				__TS__ArrayUnshift(line2, movedTokens[j + 1]) -- 421
				j = j - 1 -- 420
			end -- 420
		end -- 420
		local nw1 = tokensWidth(line1, fontSize, spacing) -- 423
		local nw2 = tokensWidth(line2, fontSize, spacing) -- 424
		local oldMax = w1 > w2 and w1 or w2 -- 425
		local newMax = nw1 > nw2 and nw1 or nw2 -- 426
		if nw2 > maxWidth or nw1 > maxWidth or newMax >= oldMax then -- 427
			local r = 0 -- 428
			do -- 428
				r = 0 -- 429
				while r < count do -- 429
					table.remove(line2, 1) -- 430
					r = r + 1 -- 429
				end -- 429
			end -- 429
			do -- 429
				r = 0 -- 432
				while r < count do -- 432
					line1[#line1 + 1] = movedTokens[r + 1] -- 433
					r = r + 1 -- 432
				end -- 432
			end -- 432
			break -- 435
		end -- 435
		guard = guard + 1 -- 437
	end -- 437
end -- 376
local function buildWrapped(lines, fontSize, spacing) -- 441
	local outLines = {} -- 442
	local widths = {} -- 443
	local maxWidth = 0 -- 444
	local i = 0 -- 445
	do -- 445
		i = 0 -- 446
		while i < #lines do -- 446
			do -- 446
				local tokens = lines[i + 1] -- 447
				local hasWord = false -- 448
				local k = 0 -- 449
				do -- 449
					k = 0 -- 450
					while k < #tokens do -- 450
						if tokens[k + 1].kind == TOKEN_WORD then -- 451
							hasWord = true -- 452
							break -- 453
						end -- 453
						k = k + 1 -- 450
					end -- 450
				end -- 450
				if not hasWord then -- 456
					goto __continue90 -- 457
				end -- 457
				trimTokensEnd(tokens) -- 459
				local text = tokensText(tokens) -- 460
				local width = tokensWidth(tokens, fontSize, spacing) -- 461
				outLines[#outLines + 1] = text -- 462
				widths[#widths + 1] = width -- 463
				if width > maxWidth then -- 464
					maxWidth = width -- 465
				end -- 465
			end -- 465
			::__continue90:: -- 465
			i = i + 1 -- 446
		end -- 446
	end -- 446
	if #outLines == 0 then -- 468
		outLines[#outLines + 1] = "" -- 469
		widths[#widths + 1] = 0 -- 470
	end -- 470
	return {lines = outLines, widths = widths, maxWidth = maxWidth} -- 472
end -- 441
--- 量一行文本的渲染宽度（含逐字 spacing 与安全系数）。
function ____exports.measureTextWidth(text, fontSize, spacing) -- 476
	local i = 0 -- 477
	local em = 0 -- 478
	local chars = 0 -- 479
	while i < #text do -- 480
		do -- 480
			local b = __TS__StringCharCodeAt(text, i) -- 481
			if b == 10 then -- 482
				i = i + 1 -- 483
				goto __continue98 -- 484
			end -- 484
			local c = readChar(text, i) -- 486
			em = em + c.em -- 487
			chars = chars + 1 -- 488
			i = c.next -- 489
		end -- 489
		::__continue98:: -- 489
	end -- 489
	if chars <= 0 then -- 491
		return 0 -- 492
	end -- 492
	return em * fontSize * WIDTH_SCALE + spacing * (chars - 1) -- 494
end -- 476
local function wrapTextInternal(text, maxWidth, fontSize, spacing, balance) -- 497
	local key = (((((((tostring(math.floor(maxWidth + 0.5)) .. "|") .. tostring(fontSize)) .. "|") .. tostring(spacing)) .. "|") .. (balance and "b" or "g")) .. "|") .. text -- 498
	local hit = wrapCache[key] -- 499
	if hit ~= nil then -- 500
		return hit -- 501
	end -- 501
	local lines = greedyWrap(text, maxWidth, fontSize, spacing) -- 503
	if balance and #lines == 2 then -- 504
		balanceTwoLines( -- 505
			lines[1], -- 505
			lines[2], -- 505
			fontSize, -- 505
			spacing, -- 505
			maxWidth -- 505
		) -- 505
	end -- 505
	local wrapped = buildWrapped(lines, fontSize, spacing) -- 507
	if wrapCacheCount >= CACHE_LIMIT then -- 508
		wrapCache = {} -- 509
		wrapCacheCount = 0 -- 510
	end -- 510
	wrapCache[key] = wrapped -- 512
	wrapCacheCount = wrapCacheCount + 1 -- 513
	return wrapped -- 514
end -- 497
--- 按 maxWidth 折行（自动避头尾 + 两行均衡；对白正文用，结果缓存）。
function ____exports.wrapText(text, maxWidth, fontSize, spacing) -- 518
	return wrapTextInternal( -- 519
		text, -- 519
		maxWidth, -- 519
		fontSize, -- 519
		spacing, -- 519
		true -- 519
	) -- 519
end -- 518
--- 依次尝试 21/18/15px，取第一个行数不超过上限的字号；全部放不下时返回 15px 的结果。
function ____exports.wrapDialogueToFit(text, maxWidth) -- 523
	local last -- 524
	local i = 0 -- 525
	do -- 525
		i = 0 -- 526
		while i < #____exports.DIALOGUE_FONTS do -- 526
			local font = ____exports.DIALOGUE_FONTS[i + 1] -- 527
			local wrapped = ____exports.wrapText(text, maxWidth, font.fontSize, font.spacing) -- 528
			if #wrapped.lines <= font.maxLines then -- 529
				return {font = font, wrapped = wrapped} -- 530
			end -- 530
			last = {font = font, wrapped = wrapped} -- 532
			i = i + 1 -- 526
		end -- 526
	end -- 526
	if last ~= nil then -- 534
		return last -- 535
	end -- 535
	local fallbackFont = ____exports.DIALOGUE_FONTS[#____exports.DIALOGUE_FONTS] -- 537
	return { -- 538
		font = fallbackFont, -- 538
		wrapped = ____exports.wrapText(text, maxWidth, fallbackFont.fontSize, fallbackFont.spacing) -- 538
	} -- 538
end -- 523
--- 行首/行尾违禁标点的行数（供自动验收断言；正常应为 0）。
-- 第 1 行行首的「……」是作者有意的停顿语气，不算违例；从第 2 行起才做避头校验。
function ____exports.lineBreakViolations(lines) -- 545
	local bad = 0 -- 546
	local i = 0 -- 547
	do -- 547
		i = 0 -- 548
		while i < #lines do -- 548
			do -- 548
				local line = lines[i + 1] -- 549
				if line == "" then -- 550
					goto __continue113 -- 551
				end -- 551
				if i > 0 and tokenNoStart(line) then -- 553
					bad = bad + 1 -- 554
				end -- 554
				if tokenNoEnd(line) then -- 556
					bad = bad + 1 -- 557
				end -- 557
			end -- 557
			::__continue113:: -- 557
			i = i + 1 -- 548
		end -- 548
	end -- 548
	return bad -- 560
end -- 545
--- A 级对白框几何：先折行、再按最长行反推面板宽；底边固定、向上生长。
-- 单行时（bodyY[0]=cy-11 / cy+1、nameY=cy+17 / cy+25、panelH=74/88）与旧版逐像素一致。
function ____exports.layoutCinematicDialogue(params) -- 602
	local maxBodyAvail = math.max(220, params.maxW - ____exports.PANEL_RESERVED_LEFT - ____exports.PANEL_RIGHT_PAD) -- 603
	local bodyMax = math.max(180, maxBodyAvail - ____exports.PANEL_LINE_SLACK) -- 604
	local fitted = ____exports.wrapDialogueToFit(params.text, bodyMax) -- 605
	local font = fitted.font -- 606
	local wrapped = fitted.wrapped -- 607
	local hasSub = params.hasSub -- 608
	local subText = params.subText or "" -- 609
	local subWidth = hasSub and ____exports.measureTextWidth(subText, 15, 0.9) or 0 -- 610
	local contentW = math.max(wrapped.maxWidth, subWidth) -- 611
	local panelW = math.min( -- 612
		params.maxW, -- 612
		math.max(____exports.PANEL_MIN_WIDTH, ____exports.PANEL_RESERVED_LEFT + contentW + ____exports.PANEL_RIGHT_PAD) -- 612
	) -- 612
	local panelH = (hasSub and 88 or 74) + (#wrapped.lines - 1) * font.lineStep -- 613
	local bottomY = params.cy - (hasSub and 44 or 37) -- 614
	local topY = bottomY + panelH -- 615
	local centerY = bottomY + panelH * 0.5 -- 616
	local leftX = params.cx - panelW * 0.5 -- 617
	local name = params.who ~= "" and params.who or "见闻 · 细察" -- 618
	local nameWidth = ____exports.measureTextWidth(name, 15, 2) + 12 -- 619
	local nameY = topY - (hasSub and 19 or 20) -- 620
	local firstBodyY = topY - (hasSub and 43 or 48) -- 621
	local bodyY = {} -- 622
	local i = 0 -- 623
	do -- 623
		i = 0 -- 624
		while i < #wrapped.lines do -- 624
			bodyY[#bodyY + 1] = firstBodyY - i * font.lineStep -- 625
			i = i + 1 -- 624
		end -- 624
	end -- 624
	return { -- 627
		font = font, -- 628
		lines = wrapped.lines, -- 629
		lineWidths = wrapped.widths, -- 630
		name = name, -- 631
		nameWidth = nameWidth, -- 632
		subText = subText, -- 633
		subWidth = subWidth, -- 634
		panelW = panelW, -- 635
		panelH = panelH, -- 636
		leftX = leftX, -- 637
		textX = leftX + ____exports.PANEL_RESERVED_LEFT, -- 638
		bottomY = bottomY, -- 639
		topY = topY, -- 640
		centerY = centerY, -- 641
		nameY = nameY, -- 642
		bodyY = bodyY, -- 643
		subY = bottomY + 20, -- 644
		portraitCx = leftX + 24 + 26, -- 645
		portraitCy = centerY, -- 646
		dotX = leftX + panelW - 16, -- 647
		dotY = bottomY + 14, -- 648
		hairlineY = topY -- 649
	} -- 649
end -- 602
--- B 级气泡几何（相对气泡左下角、y 向上）：
-- - 单行：与旧版一致（名字与正文同一行、42 高、尖角在底部）；
-- - 多行：名字置顶、正文 1~2 行，高度按行数增长，底边/尖角固定。
function ____exports.layoutBarkDialogue(text, name, maxBubW) -- 672
	local nameWidth = ____exports.measureTextWidth(name, 15, 0.8) -- 673
	local innerCap = math.max(120, maxBubW - 47 - nameWidth) -- 674
	local sm = ____exports.DIALOGUE_FONTS[2] -- 675
	local inlineWrap = ____exports.wrapText(text, innerCap, sm.fontSize, sm.spacing) -- 676
	if #inlineWrap.lines <= 1 then -- 677
		local width = math.min( -- 678
			maxBubW, -- 678
			math.max(180, nameWidth + inlineWrap.maxWidth + 48) -- 678
		) -- 678
		return { -- 679
			font = sm, -- 680
			lines = inlineWrap.lines, -- 681
			lineWidths = inlineWrap.widths, -- 682
			stacked = false, -- 683
			width = width, -- 684
			height = 42, -- 685
			name = name, -- 686
			nameWidth = nameWidth, -- 687
			textX = 14 + nameWidth + 19, -- 688
			nameY = 21, -- 689
			bodyY = {21} -- 690
		} -- 690
	end -- 690
	local stackedCap = math.max(160, maxBubW - 28) -- 693
	local font = sm -- 694
	local wrapped = ____exports.wrapText(text, stackedCap, sm.fontSize, sm.spacing) -- 695
	if #wrapped.lines > 2 then -- 696
		font = ____exports.DIALOGUE_FONTS[3] -- 697
		wrapped = ____exports.wrapText(text, stackedCap, font.fontSize, font.spacing) -- 698
	end -- 698
	local topPad = 10 -- 700
	local nameRowH = 16 -- 701
	local nameBodyGap = 2 -- 702
	local bottomPad = 10 -- 703
	local lineCount = #wrapped.lines -- 704
	local height = topPad + nameRowH + nameBodyGap + (lineCount - 1) * font.lineStep + font.fontSize + bottomPad -- 705
	local width = math.min( -- 706
		maxBubW, -- 706
		math.max( -- 706
			180, -- 706
			math.max(nameWidth, wrapped.maxWidth) + 28 -- 706
		) -- 706
	) -- 706
	local bodyY = {} -- 707
	local i = 0 -- 708
	do -- 708
		i = 0 -- 709
		while i < lineCount do -- 709
			bodyY[#bodyY + 1] = topPad + nameRowH + nameBodyGap + font.fontSize * 0.5 + i * font.lineStep -- 710
			i = i + 1 -- 709
		end -- 709
	end -- 709
	return { -- 712
		font = font, -- 713
		lines = wrapped.lines, -- 714
		lineWidths = wrapped.widths, -- 715
		stacked = true, -- 716
		width = width, -- 717
		height = height, -- 718
		name = name, -- 719
		nameWidth = nameWidth, -- 720
		textX = 14, -- 721
		nameY = topPad + nameRowH * 0.5, -- 722
		bodyY = bodyY -- 723
	} -- 723
end -- 672
--- 卡片/字幕折行时优先考虑断行的标点。
local PREFERRED_BREAK_PUNCT = "。，、；：！？…—」』）】》”’" -- 728
--- 在首行里从后往前找最后一个标点断点；断点后余下文字并入次行仍放得下时采用。
local function preferPunctuationBreak(lines, maxWidth, fontSize, spacing) -- 731
	if #lines ~= 2 or lines[1] == "" then -- 732
		return lines -- 733
	end -- 733
	local head = lines[1] -- 735
	local scan = 0 -- 736
	local lastPunctStart = -1 -- 737
	local lastPunctLen = 0 -- 738
	while scan < #head do -- 739
		local c = readChar(head, scan) -- 740
		if charInSet(c.ch, PREFERRED_BREAK_PUNCT) then -- 741
			lastPunctStart = scan -- 742
			lastPunctLen = #c.ch -- 743
		end -- 743
		scan = c.next -- 745
	end -- 745
	if lastPunctStart < 0 then -- 747
		return lines -- 748
	end -- 748
	local line1 = __TS__StringSlice(head, 0, lastPunctStart + lastPunctLen) -- 750
	local line2 = __TS__StringSlice(head, lastPunctStart + lastPunctLen) .. lines[2] -- 751
	if line2 == "" then -- 752
		return lines -- 753
	end -- 753
	local w1 = ____exports.measureTextWidth(line1, fontSize, spacing) -- 755
	local w2 = ____exports.measureTextWidth(line2, fontSize, spacing) -- 756
	if w1 > maxWidth or w2 > maxWidth then -- 757
		return lines -- 758
	end -- 758
	return {line1, line2} -- 760
end -- 731
--- 字幕条/卡片类折行：不含面板几何，只返回行与宽度。
-- 不做两行均衡——手书/字幕只有一两句时，优先在标点处断开（如「宁村所周氏女小满，」/「托北塔收留。」），
-- 均衡会把「小满」这类姓名拆到两行。
function ____exports.wrapBlock(text, maxWidth, fontSize, spacing) -- 768
	local wrapped = wrapTextInternal( -- 769
		text, -- 769
		maxWidth, -- 769
		fontSize, -- 769
		spacing, -- 769
		false -- 769
	) -- 769
	if #wrapped.lines == 2 then -- 770
		local preferred = preferPunctuationBreak(wrapped.lines, maxWidth, fontSize, spacing) -- 771
		if preferred[1] ~= wrapped.lines[1] or preferred[2] ~= wrapped.lines[2] then -- 772
			local widths = { -- 773
				____exports.measureTextWidth(preferred[1], fontSize, spacing), -- 774
				____exports.measureTextWidth(preferred[2], fontSize, spacing) -- 775
			} -- 775
			return {lines = preferred, widths = widths, maxWidth = widths[1] > widths[2] and widths[1] or widths[2]} -- 777
		end -- 777
	end -- 777
	return wrapped -- 780
end -- 768
return ____exports -- 768
