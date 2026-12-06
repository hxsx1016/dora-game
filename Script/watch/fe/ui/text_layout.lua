-- [ts]: text_layout.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__ArrayUnshift = ____lualib.__TS__ArrayUnshift -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local ____exports = {} -- 1
local asciiAdvance, advanceEm, readChar, charInSet, preferPunctuationBreak, ASCII_ADVANCE, ASCII_FIRST, WIDTH_SCALE, PREFERRED_BREAK_PUNCT -- 1
function asciiAdvance(b) -- 85
	local idx = b - ASCII_FIRST -- 86
	if idx >= 0 and idx < #ASCII_ADVANCE then -- 86
		return ASCII_ADVANCE[idx + 1] -- 88
	end -- 88
	return 0.6 -- 90
end -- 90
function advanceEm(ch, b) -- 94
	if b < 128 then -- 94
		return asciiAdvance(b) -- 96
	end -- 96
	if ch == "·" then -- 96
		return 0.24 -- 99
	end -- 99
	if ch == "“" or ch == "”" then -- 99
		return 0.52 -- 102
	end -- 102
	if ch == "‘" or ch == "’" then -- 102
		return 0.32 -- 105
	end -- 105
	if b < 224 then -- 105
		return 0.62 -- 108
	end -- 108
	return 1 -- 110
end -- 110
function readChar(text, i) -- 114
	local b = __TS__StringCharCodeAt(text, i) -- 115
	local step = 1 -- 116
	if b >= 240 then -- 116
		step = 4 -- 118
	elseif b >= 224 then -- 118
		step = 3 -- 120
	elseif b >= 192 then -- 120
		step = 2 -- 122
	end -- 122
	local ch = __TS__StringSlice(text, i, i + step) -- 124
	return { -- 125
		ch = ch, -- 125
		next = i + step, -- 125
		em = advanceEm(ch, b) -- 125
	} -- 125
end -- 125
function charInSet(ch, set) -- 157
	return ch ~= "" and (string.find(set, ch, nil, true) or 0) - 1 >= 0 -- 158
end -- 158
--- 量一行文本的渲染宽度（含逐字 spacing 与安全系数）。
function ____exports.measureTextWidth(text, fontSize, spacing) -- 485
	local i = 0 -- 486
	local em = 0 -- 487
	local chars = 0 -- 488
	while i < #text do -- 488
		do -- 488
			local b = __TS__StringCharCodeAt(text, i) -- 490
			if b == 10 then -- 490
				i = i + 1 -- 492
				goto __continue100 -- 493
			end -- 493
			local c = readChar(text, i) -- 495
			em = em + c.em -- 496
			chars = chars + 1 -- 497
			i = c.next -- 498
		end -- 498
		::__continue100:: -- 498
	end -- 498
	if chars <= 0 then -- 498
		return 0 -- 501
	end -- 501
	return em * fontSize * WIDTH_SCALE + spacing * (chars - 1) -- 503
end -- 485
function preferPunctuationBreak(lines, maxWidth, fontSize, spacing) -- 777
	if #lines ~= 2 or lines[1] == "" then -- 777
		return lines -- 779
	end -- 779
	local head = lines[1] -- 781
	local scan = 0 -- 782
	local lastPunctStart = -1 -- 783
	local lastPunctLen = 0 -- 784
	while scan < #head do -- 784
		local c = readChar(head, scan) -- 786
		if charInSet(c.ch, PREFERRED_BREAK_PUNCT) then -- 786
			lastPunctStart = scan -- 788
			lastPunctLen = #c.ch -- 789
		end -- 789
		scan = c.next -- 791
	end -- 791
	if lastPunctStart < 0 then -- 791
		return lines -- 794
	end -- 794
	local line1 = __TS__StringSlice(head, 0, lastPunctStart + lastPunctLen) -- 796
	local line2 = __TS__StringSlice(head, lastPunctStart + lastPunctLen) .. lines[2] -- 797
	if line2 == "" then -- 797
		return lines -- 799
	end -- 799
	local w1 = ____exports.measureTextWidth(line1, fontSize, spacing) -- 801
	local w2 = ____exports.measureTextWidth(line2, fontSize, spacing) -- 802
	if w1 > maxWidth or w2 > maxWidth then -- 802
		return lines -- 804
	end -- 804
	return {line1, line2} -- 806
end -- 806
--- 正文字号候选：21px 优先，只有行数放不下才降档（现有全部台词在 21px 下 ≤2 行）。
____exports.DIALOGUE_FONTS = {{ -- 22
	bucket = "md", -- 23
	fontSize = 21, -- 23
	spacing = 1, -- 23
	lineStep = 28, -- 23
	maxLines = 2 -- 23
}, { -- 23
	bucket = "sm", -- 24
	fontSize = 18, -- 24
	spacing = 0.8, -- 24
	lineStep = 24, -- 24
	maxLines = 3 -- 24
}, { -- 24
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
ASCII_ADVANCE = { -- 43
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
ASCII_FIRST = 32 -- 55
WIDTH_SCALE = 1.01 -- 56
local CACHE_LIMIT = 512 -- 57
local TOKEN_WORD = 0 -- 58
local TOKEN_BREAK = 1 -- 59
local TOKEN_SPACE = 2 -- 60
local wrapCache = {} -- 82
local wrapCacheCount = 0 -- 83
local function isAsciiAlnum(b) -- 128
	return b >= 48 and b <= 57 or b >= 65 and b <= 90 or b >= 97 and b <= 122 -- 129
end -- 128
local function isAsciiSpace(b) -- 132
	return b == 32 or b == 9 or b == 13 -- 133
end -- 132
local function firstCharOf(text) -- 136
	if text == "" then -- 136
		return "" -- 138
	end -- 138
	return readChar(text, 0).ch -- 140
end -- 136
local function lastCharOf(text) -- 143
	if text == "" then -- 143
		return "" -- 145
	end -- 145
	local i = 0 -- 147
	local last = "" -- 148
	while i < #text do -- 148
		local c = readChar(text, i) -- 150
		last = c.ch -- 151
		i = c.next -- 152
	end -- 152
	return last -- 154
end -- 143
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
local function tokenize(text, maxWidth, fontSize, spacing) -- 182
	local out = {} -- 183
	local i = 0 -- 184
	while i < #text do -- 184
		do -- 184
			local b = __TS__StringCharCodeAt(text, i) -- 186
			if b == 10 then -- 186
				out[#out + 1] = makeToken("\n", 0, 0, TOKEN_BREAK) -- 188
				i = i + 1 -- 189
				goto __continue26 -- 190
			end -- 190
			if isAsciiSpace(b) then -- 190
				out[#out + 1] = makeToken(" ", 0.29, 1, TOKEN_SPACE) -- 193
				i = i + 1 -- 194
				goto __continue26 -- 195
			end -- 195
			if isAsciiAlnum(b) then -- 195
				local j = i -- 198
				local em = 0 -- 199
				local count = 0 -- 200
				while j < #text do -- 200
					local bb = __TS__StringCharCodeAt(text, j) -- 202
					if not isAsciiAlnum(bb) then -- 202
						break -- 204
					end -- 204
					em = em + asciiAdvance(bb) -- 206
					count = count + 1 -- 207
					j = j + 1 -- 208
				end -- 208
				local wordW = em * fontSize * WIDTH_SCALE + spacing * math.max(0, count - 1) -- 210
				if count > 1 and wordW > maxWidth * 0.95 then -- 210
					local k = i -- 212
					while k < j do -- 212
						local c = readChar(text, k) -- 214
						out[#out + 1] = makeToken(c.ch, c.em, 1, TOKEN_WORD) -- 215
						k = c.next -- 216
					end -- 216
				else -- 216
					out[#out + 1] = makeToken( -- 219
						__TS__StringSlice(text, i, j), -- 219
						em, -- 219
						count, -- 219
						TOKEN_WORD -- 219
					) -- 219
				end -- 219
				i = j -- 221
				goto __continue26 -- 222
			end -- 222
			local c = readChar(text, i) -- 224
			if c.ch == "—" and c.next < #text then -- 224
				local n = readChar(text, c.next) -- 226
				if n.ch == "—" then -- 226
					out[#out + 1] = makeToken("——", 2, 2, TOKEN_WORD) -- 228
					i = n.next -- 229
					goto __continue26 -- 230
				end -- 230
			end -- 230
			if c.ch == "…" and c.next < #text then -- 230
				local n = readChar(text, c.next) -- 234
				if n.ch == "…" then -- 234
					out[#out + 1] = makeToken("……", 2, 2, TOKEN_WORD) -- 236
					i = n.next -- 237
					goto __continue26 -- 238
				end -- 238
			end -- 238
			out[#out + 1] = makeToken(c.ch, c.em, 1, TOKEN_WORD) -- 241
			i = c.next -- 242
		end -- 242
		::__continue26:: -- 242
	end -- 242
	return out -- 244
end -- 182
local function tokensWidth(tokens, fontSize, spacing) -- 247
	local em = 0 -- 248
	local chars = 0 -- 249
	local i = 0 -- 250
	do -- 250
		i = 0 -- 251
		while i < #tokens do -- 251
			em = em + tokens[i + 1].em -- 252
			chars = chars + tokens[i + 1].chars -- 253
			i = i + 1 -- 251
		end -- 251
	end -- 251
	if chars <= 0 then -- 251
		return 0 -- 256
	end -- 256
	return em * fontSize * WIDTH_SCALE + spacing * (chars - 1) -- 258
end -- 247
local function tokensText(tokens) -- 261
	local s = "" -- 262
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < #tokens do -- 264
			s = s .. tokens[i + 1].text -- 265
			i = i + 1 -- 264
		end -- 264
	end -- 264
	return s -- 267
end -- 261
local function trimTokensEnd(tokens) -- 270
	while #tokens > 0 and tokens[#tokens].kind == TOKEN_SPACE do -- 270
		table.remove(tokens) -- 272
	end -- 272
	while #tokens > 0 and tokens[1].kind == TOKEN_SPACE do -- 272
		table.remove(tokens, 1) -- 275
	end -- 275
end -- 270
local function tokenAddWidth(curChars, tk, fontSize, spacing) -- 279
	local em = tk.em * fontSize * WIDTH_SCALE -- 280
	if tk.chars <= 0 then -- 280
		return em -- 282
	end -- 282
	if curChars > 0 then -- 282
		return em + spacing * tk.chars -- 285
	end -- 285
	return em + spacing * (tk.chars - 1) -- 287
end -- 279
--- 贪心折行（含连续避头尾）。
local function greedyWrap(text, maxWidth, fontSize, spacing) -- 291
	local tokens = tokenize(text, maxWidth, fontSize, spacing) -- 292
	local lines = {} -- 293
	local hasExplicitBreak = false -- 294
	local cur = {} -- 295
	local curWidth = 0 -- 296
	local curChars = 0 -- 297
	local i = 0 -- 298
	while i < #tokens do -- 298
		do -- 298
			local tk = tokens[i + 1] -- 300
			if tk.kind == TOKEN_BREAK then -- 300
				hasExplicitBreak = true -- 302
				trimTokensEnd(cur) -- 303
				lines[#lines + 1] = cur -- 304
				cur = {} -- 305
				curWidth = 0 -- 306
				curChars = 0 -- 307
				i = i + 1 -- 308
				goto __continue53 -- 309
			end -- 309
			if tk.kind == TOKEN_SPACE and curChars == 0 then -- 309
				i = i + 1 -- 312
				goto __continue53 -- 313
			end -- 313
			local add = tokenAddWidth(curChars, tk, fontSize, spacing) -- 315
			if curChars > 0 and curWidth + add > maxWidth then -- 315
				if tk.kind == TOKEN_SPACE then -- 315
					trimTokensEnd(cur) -- 318
					lines[#lines + 1] = cur -- 319
					cur = {} -- 320
					curWidth = 0 -- 321
					curChars = 0 -- 322
					i = i + 1 -- 323
					goto __continue53 -- 324
				end -- 324
				local carry = {} -- 326
				while #cur > 0 and cur[#cur].kind == TOKEN_SPACE do -- 326
					table.remove(cur) -- 328
				end -- 328
				if tk.noStart and #cur >= 2 then -- 328
					while #cur >= 2 do -- 328
						local tail = cur[#cur] -- 333
						if tail.kind ~= TOKEN_WORD then -- 333
							break -- 335
						end -- 335
						table.remove(cur) -- 337
						__TS__ArrayUnshift(carry, tail) -- 338
						if not tail.noStart then -- 338
							break -- 340
						end -- 340
					end -- 340
				end -- 340
				while #cur >= 2 do -- 340
					local prev = cur[#cur] -- 346
					if prev.kind == TOKEN_WORD and prev.noEnd then -- 346
						table.remove(cur) -- 348
						__TS__ArrayUnshift(carry, prev) -- 349
					else -- 349
						break -- 351
					end -- 351
				end -- 351
				trimTokensEnd(cur) -- 354
				lines[#lines + 1] = cur -- 355
				cur = {} -- 356
				curWidth = 0 -- 357
				curChars = 0 -- 358
				local m = 0 -- 359
				do -- 359
					m = 0 -- 360
					while m < #carry do -- 360
						local mv = carry[m + 1] -- 361
						curWidth = curWidth + tokenAddWidth(curChars, mv, fontSize, spacing) -- 362
						curChars = curChars + mv.chars -- 363
						cur[#cur + 1] = mv -- 364
						m = m + 1 -- 360
					end -- 360
				end -- 360
				curWidth = curWidth + tokenAddWidth(curChars, tk, fontSize, spacing) -- 366
				curChars = curChars + tk.chars -- 367
				cur[#cur + 1] = tk -- 368
				i = i + 1 -- 369
				goto __continue53 -- 370
			end -- 370
			cur[#cur + 1] = tk -- 372
			curWidth = curWidth + add -- 373
			curChars = curChars + tk.chars -- 374
			i = i + 1 -- 375
		end -- 375
		::__continue53:: -- 375
	end -- 375
	trimTokensEnd(cur) -- 377
	if #cur > 0 or #lines == 0 then -- 377
		lines[#lines + 1] = cur -- 379
	end -- 379
	return {lines = lines, hasExplicitBreak = hasExplicitBreak} -- 381
end -- 291
--- 两行均衡：把首行末尾的「词 + 其后闭标点」逐步挪到次行行首，直到两行尽量等宽。
local function balanceTwoLines(line1, line2, fontSize, spacing, maxWidth) -- 385
	local guard = 0 -- 386
	while guard < 24 and #line1 >= 2 and #line2 > 0 do -- 386
		local w1 = tokensWidth(line1, fontSize, spacing) -- 388
		local w2 = tokensWidth(line2, fontSize, spacing) -- 389
		if w1 - w2 < fontSize * 1.05 then -- 389
			break -- 391
		end -- 391
		local idx = #line1 - 1 -- 393
		while idx > 0 and line1[idx + 1].kind == TOKEN_SPACE do -- 393
			idx = idx - 1 -- 395
		end -- 395
		if idx <= 0 then -- 395
			break -- 398
		end -- 398
		local start = idx -- 401
		while start > 0 and line1[start + 1].kind == TOKEN_WORD and line1[start + 1].noStart do -- 401
			start = start - 1 -- 403
		end -- 403
		if line1[start + 1].kind ~= TOKEN_WORD or line1[start + 1].noStart then -- 403
			break -- 406
		end -- 406
		local remainWord = false -- 408
		local k = 0 -- 409
		do -- 409
			k = 0 -- 410
			while k < start do -- 410
				if line1[k + 1].kind == TOKEN_WORD then -- 410
					remainWord = true -- 412
					break -- 413
				end -- 413
				k = k + 1 -- 410
			end -- 410
		end -- 410
		if not remainWord then -- 410
			break -- 417
		end -- 417
		local movedTokens = __TS__ArraySplice(line1, start, #line1 - start) -- 419
		if #line1 > 0 and tokenNoEnd(tokensText(line1)) then -- 419
			local m = 0 -- 421
			do -- 421
				m = 0 -- 422
				while m < #movedTokens do -- 422
					line1[#line1 + 1] = movedTokens[m + 1] -- 423
					m = m + 1 -- 422
				end -- 422
			end -- 422
			break -- 425
		end -- 425
		local count = #movedTokens -- 427
		local j = count - 1 -- 428
		do -- 428
			j = count - 1 -- 429
			while j >= 0 do -- 429
				__TS__ArrayUnshift(line2, movedTokens[j + 1]) -- 430
				j = j - 1 -- 429
			end -- 429
		end -- 429
		local nw1 = tokensWidth(line1, fontSize, spacing) -- 432
		local nw2 = tokensWidth(line2, fontSize, spacing) -- 433
		local oldMax = w1 > w2 and w1 or w2 -- 434
		local newMax = nw1 > nw2 and nw1 or nw2 -- 435
		if nw2 > maxWidth or nw1 > maxWidth or newMax >= oldMax then -- 435
			local r = 0 -- 437
			do -- 437
				r = 0 -- 438
				while r < count do -- 438
					table.remove(line2, 1) -- 439
					r = r + 1 -- 438
				end -- 438
			end -- 438
			do -- 438
				r = 0 -- 441
				while r < count do -- 441
					line1[#line1 + 1] = movedTokens[r + 1] -- 442
					r = r + 1 -- 441
				end -- 441
			end -- 441
			break -- 444
		end -- 444
		guard = guard + 1 -- 446
	end -- 446
end -- 385
local function buildWrapped(lines, fontSize, spacing) -- 450
	local outLines = {} -- 451
	local widths = {} -- 452
	local maxWidth = 0 -- 453
	local i = 0 -- 454
	do -- 454
		i = 0 -- 455
		while i < #lines do -- 455
			do -- 455
				local tokens = lines[i + 1] -- 456
				local hasWord = false -- 457
				local k = 0 -- 458
				do -- 458
					k = 0 -- 459
					while k < #tokens do -- 459
						if tokens[k + 1].kind == TOKEN_WORD then -- 459
							hasWord = true -- 461
							break -- 462
						end -- 462
						k = k + 1 -- 459
					end -- 459
				end -- 459
				if not hasWord then -- 459
					goto __continue92 -- 466
				end -- 466
				trimTokensEnd(tokens) -- 468
				local text = tokensText(tokens) -- 469
				local width = tokensWidth(tokens, fontSize, spacing) -- 470
				outLines[#outLines + 1] = text -- 471
				widths[#widths + 1] = width -- 472
				if width > maxWidth then -- 472
					maxWidth = width -- 474
				end -- 474
			end -- 474
			::__continue92:: -- 474
			i = i + 1 -- 455
		end -- 455
	end -- 455
	if #outLines == 0 then -- 455
		outLines[#outLines + 1] = "" -- 478
		widths[#widths + 1] = 0 -- 479
	end -- 479
	return {lines = outLines, widths = widths, maxWidth = maxWidth} -- 481
end -- 450
local function wrapTextInternal(text, maxWidth, fontSize, spacing, mode) -- 506
	local key = (((((((tostring(math.floor(maxWidth + 0.5)) .. "|") .. tostring(fontSize)) .. "|") .. tostring(spacing)) .. "|") .. mode) .. "|") .. text -- 513
	local hit = wrapCache[key] -- 514
	if hit ~= nil then -- 514
		return hit -- 516
	end -- 516
	local res = greedyWrap(text, maxWidth, fontSize, spacing) -- 518
	local lines = res.lines -- 519
	if mode == "b" and not res.hasExplicitBreak and #lines == 2 then -- 519
		balanceTwoLines( -- 521
			lines[1], -- 521
			lines[2], -- 521
			fontSize, -- 521
			spacing, -- 521
			maxWidth -- 521
		) -- 521
	end -- 521
	local wrapped = buildWrapped(lines, fontSize, spacing) -- 523
	if mode == "p" and not res.hasExplicitBreak and #wrapped.lines == 2 then -- 523
		local preferred = preferPunctuationBreak(wrapped.lines, maxWidth, fontSize, spacing) -- 525
		if preferred[1] ~= wrapped.lines[1] or preferred[2] ~= wrapped.lines[2] then -- 525
			local widths = { -- 527
				____exports.measureTextWidth(preferred[1], fontSize, spacing), -- 528
				____exports.measureTextWidth(preferred[2], fontSize, spacing) -- 529
			} -- 529
			wrapped = {lines = preferred, widths = widths, maxWidth = widths[1] > widths[2] and widths[1] or widths[2]} -- 531
		end -- 531
	end -- 531
	if wrapCacheCount >= CACHE_LIMIT then -- 531
		wrapCache = {} -- 535
		wrapCacheCount = 0 -- 536
	end -- 536
	wrapCache[key] = wrapped -- 538
	wrapCacheCount = wrapCacheCount + 1 -- 539
	return wrapped -- 540
end -- 506
--- 按 maxWidth 折行（自动避头尾 + 两行均衡；对白正文用，结果缓存）。
function ____exports.wrapText(text, maxWidth, fontSize, spacing) -- 544
	return wrapTextInternal( -- 545
		text, -- 545
		maxWidth, -- 545
		fontSize, -- 545
		spacing, -- 545
		"b" -- 545
	) -- 545
end -- 544
--- 依次尝试 21/18/15px，取第一个行数不超过上限的字号；全部放不下时返回 15px 的结果。
function ____exports.wrapDialogueToFit(text, maxWidth) -- 549
	local last -- 550
	local i = 0 -- 551
	do -- 551
		i = 0 -- 552
		while i < #____exports.DIALOGUE_FONTS do -- 552
			local font = ____exports.DIALOGUE_FONTS[i + 1] -- 553
			local wrapped = ____exports.wrapText(text, maxWidth, font.fontSize, font.spacing) -- 554
			if #wrapped.lines <= font.maxLines then -- 554
				return {font = font, wrapped = wrapped} -- 556
			end -- 556
			last = {font = font, wrapped = wrapped} -- 558
			i = i + 1 -- 552
		end -- 552
	end -- 552
	if last ~= nil then -- 552
		return last -- 561
	end -- 561
	local fallbackFont = ____exports.DIALOGUE_FONTS[#____exports.DIALOGUE_FONTS] -- 563
	return { -- 564
		font = fallbackFont, -- 564
		wrapped = ____exports.wrapText(text, maxWidth, fallbackFont.fontSize, fallbackFont.spacing) -- 564
	} -- 564
end -- 549
--- 行首/行尾违禁标点的行数（供自动验收断言；正常应为 0）。
-- 第 1 行行首的「……」是作者有意的停顿语气，不算违例；从第 2 行起才做避头校验。
function ____exports.lineBreakViolations(lines) -- 571
	local bad = 0 -- 572
	local i = 0 -- 573
	do -- 573
		i = 0 -- 574
		while i < #lines do -- 574
			do -- 574
				local line = lines[i + 1] -- 575
				if line == "" then -- 575
					goto __continue117 -- 577
				end -- 577
				if i > 0 and tokenNoStart(line) then -- 577
					bad = bad + 1 -- 580
				end -- 580
				if tokenNoEnd(line) then -- 580
					bad = bad + 1 -- 583
				end -- 583
			end -- 583
			::__continue117:: -- 583
			i = i + 1 -- 574
		end -- 574
	end -- 574
	return bad -- 586
end -- 571
--- A 级对白框几何：先折行、再按最长行反推面板宽；底边固定、向上生长。
-- 单行时（bodyY[0]=cy-11 / cy+1、nameY=cy+17 / cy+25、panelH=74/88）与旧版逐像素一致。
function ____exports.layoutCinematicDialogue(params) -- 630
	local safeMaxW = math.max(200, params.maxW) -- 631
	local maxBodyAvail = math.max(60, safeMaxW - ____exports.PANEL_RESERVED_LEFT - ____exports.PANEL_RIGHT_PAD) -- 632
	local bodyMax = math.max(48, maxBodyAvail - ____exports.PANEL_LINE_SLACK) -- 633
	local fitted = ____exports.wrapDialogueToFit(params.text, bodyMax) -- 634
	local font = fitted.font -- 635
	local wrapped = fitted.wrapped -- 636
	local hasSub = params.hasSub -- 637
	local subText = params.subText or "" -- 638
	local subWrapped = hasSub and subText ~= "" and ____exports.wrapText(subText, bodyMax, 15, 0.9) or ({lines = {}, widths = {}, maxWidth = 0}) -- 639
	local subLines = subWrapped.lines -- 642
	local subWidth = hasSub and subWrapped.maxWidth or 0 -- 643
	local subLineStep = 20 -- 644
	local extraSubH = hasSub and #subLines > 1 and (#subLines - 1) * subLineStep or 0 -- 645
	local contentW = math.max(wrapped.maxWidth, subWidth) -- 646
	local minPanelW = math.min(safeMaxW, ____exports.PANEL_MIN_WIDTH) -- 647
	local panelW = math.min( -- 648
		safeMaxW, -- 648
		math.max(minPanelW, ____exports.PANEL_RESERVED_LEFT + contentW + ____exports.PANEL_RIGHT_PAD) -- 648
	) -- 648
	local panelH = (hasSub and 88 or 74) + (#wrapped.lines - 1) * font.lineStep + extraSubH -- 649
	local bottomY = params.cy - (hasSub and 44 or 37) -- 650
	local topY = bottomY + panelH -- 651
	local centerY = bottomY + panelH * 0.5 -- 652
	local leftX = params.cx - panelW * 0.5 -- 653
	local name = params.who ~= "" and params.who or "见闻 · 细察" -- 654
	local nameWidth = ____exports.measureTextWidth(name, 15, 2) + 12 -- 655
	local nameY = topY - (hasSub and 19 or 20) -- 656
	local firstBodyY = topY - (hasSub and 43 or 48) -- 657
	local bodyY = {} -- 658
	local i = 0 -- 659
	do -- 659
		i = 0 -- 660
		while i < #wrapped.lines do -- 660
			bodyY[#bodyY + 1] = firstBodyY - i * font.lineStep -- 661
			i = i + 1 -- 660
		end -- 660
	end -- 660
	local subYLines = {} -- 663
	local firstSubY = bottomY + 20 + extraSubH -- 664
	do -- 664
		i = 0 -- 665
		while i < #subLines do -- 665
			subYLines[#subYLines + 1] = firstSubY - i * subLineStep -- 666
			i = i + 1 -- 665
		end -- 665
	end -- 665
	return { -- 668
		font = font, -- 669
		lines = wrapped.lines, -- 670
		lineWidths = wrapped.widths, -- 671
		name = name, -- 672
		nameWidth = nameWidth, -- 673
		subText = subText, -- 674
		subLines = subLines, -- 675
		subWidth = subWidth, -- 676
		panelW = panelW, -- 677
		panelH = panelH, -- 678
		leftX = leftX, -- 679
		textX = leftX + ____exports.PANEL_RESERVED_LEFT, -- 680
		bottomY = bottomY, -- 681
		topY = topY, -- 682
		centerY = centerY, -- 683
		nameY = nameY, -- 684
		bodyY = bodyY, -- 685
		subY = firstSubY, -- 686
		subYLines = subYLines, -- 687
		portraitCx = leftX + 24 + 26, -- 688
		portraitCy = centerY, -- 689
		dotX = leftX + panelW - 16, -- 690
		dotY = bottomY + 14, -- 691
		hairlineY = topY -- 692
	} -- 692
end -- 630
--- B 级气泡几何（相对气泡左下角、y 向上）：
-- - 单行：与旧版一致（名字与正文同一行、42 高、尖角在底部）；
-- - 多行：名字置顶、正文 1~2 行，高度按行数增长，底边/尖角固定。
function ____exports.layoutBarkDialogue(text, name, maxBubW) -- 715
	local nameWidth = ____exports.measureTextWidth(name, 15, 0.8) -- 716
	local innerCap = math.max(120, maxBubW - 47 - nameWidth) -- 717
	local sm = ____exports.DIALOGUE_FONTS[2] -- 718
	local inlineWrap = ____exports.wrapText(text, innerCap, sm.fontSize, sm.spacing) -- 719
	if #inlineWrap.lines <= 1 then -- 719
		local width = math.min( -- 721
			maxBubW, -- 721
			math.max(180, nameWidth + inlineWrap.maxWidth + 48) -- 721
		) -- 721
		return { -- 722
			font = sm, -- 723
			lines = inlineWrap.lines, -- 724
			lineWidths = inlineWrap.widths, -- 725
			stacked = false, -- 726
			width = width, -- 727
			height = 42, -- 728
			name = name, -- 729
			nameWidth = nameWidth, -- 730
			textX = 14 + nameWidth + 19, -- 731
			nameY = 21, -- 732
			bodyY = {21} -- 733
		} -- 733
	end -- 733
	local stackedCap = math.max(160, maxBubW - 28) -- 736
	local font = sm -- 737
	local wrapped = ____exports.wrapText(text, stackedCap, sm.fontSize, sm.spacing) -- 738
	if #wrapped.lines > 2 then -- 738
		font = ____exports.DIALOGUE_FONTS[3] -- 740
		wrapped = ____exports.wrapText(text, stackedCap, font.fontSize, font.spacing) -- 741
	end -- 741
	local topPad = 10 -- 743
	local nameRowH = 16 -- 744
	local nameBodyGap = 2 -- 745
	local bottomPad = 10 -- 746
	local lineCount = #wrapped.lines -- 747
	local height = topPad + nameRowH + nameBodyGap + (lineCount - 1) * font.lineStep + font.fontSize + bottomPad -- 748
	local width = math.min( -- 749
		maxBubW, -- 749
		math.max( -- 749
			180, -- 749
			math.max(nameWidth, wrapped.maxWidth) + 28 -- 749
		) -- 749
	) -- 749
	local nameY = height - topPad - nameRowH * 0.5 -- 751
	local firstBodyY = height - topPad - nameRowH - nameBodyGap - font.fontSize * 0.5 -- 752
	local bodyY = {} -- 753
	local i = 0 -- 754
	do -- 754
		i = 0 -- 755
		while i < lineCount do -- 755
			bodyY[#bodyY + 1] = firstBodyY - i * font.lineStep -- 756
			i = i + 1 -- 755
		end -- 755
	end -- 755
	return { -- 758
		font = font, -- 759
		lines = wrapped.lines, -- 760
		lineWidths = wrapped.widths, -- 761
		stacked = true, -- 762
		width = width, -- 763
		height = height, -- 764
		name = name, -- 765
		nameWidth = nameWidth, -- 766
		textX = 14, -- 767
		nameY = nameY, -- 768
		bodyY = bodyY -- 769
	} -- 769
end -- 715
PREFERRED_BREAK_PUNCT = "。，、；：！？…—」』）】》”’" -- 774
--- 字幕条/卡片类折行：不含面板几何，只返回行与宽度。
-- 不做两行均衡——手书/字幕只有一两句时，优先在标点处断开（如「宁村所周氏女小满，」/「托北塔收留。」），
-- 均衡会把「小满」这类姓名拆到两行。
function ____exports.wrapBlock(text, maxWidth, fontSize, spacing) -- 814
	return wrapTextInternal( -- 815
		text, -- 815
		maxWidth, -- 815
		fontSize, -- 815
		spacing, -- 815
		"p" -- 815
	) -- 815
end -- 814
return ____exports -- 814