-- [ts]: save.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith -- 1
local __TS__StringCharAt = ____lualib.__TS__StringCharAt -- 1
local __TS__StringSubstring = ____lualib.__TS__StringSubstring -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local isPortableSaveLayout, effectiveSaveFile, usePortableBackupsForProfile, absPath, baseNameOf, ensureDir, prevPathFor, readFields, intOf, formatSave, parseSave, normalize, sameContent, matchesText, backupCorrupt, copyVerified, preserveUnrecognizedFile, dirOf, writeSaveFile, migrateLegacySessionPositions, ops, fault, customSaveFile -- 1
local ____Dora = require("Dora") -- 11
local Content = ____Dora.Content -- 11
local ____rooms = require("Script.watch.rooms") -- 12
local migrateRoomKey = ____rooms.migrateRoomKey -- 12
local roomIndexByKey = ____rooms.roomIndexByKey -- 12
local ____run = require("Script.watch.run") -- 13
local isMuseumPhase = ____run.isMuseumPhase -- 13
local ____target_types = require("Script.watch.target_types") -- 14
local getReleaseConfig = ____target_types.getReleaseConfig -- 14
function isPortableSaveLayout() -- 24
	local cfg = getReleaseConfig() -- 25
	return cfg ~= nil and cfg.saveLayout == "portable" -- 26
end -- 26
function effectiveSaveFile() -- 92
	if customSaveFile ~= "" then -- 92
		return customSaveFile -- 94
	end -- 94
	return isPortableSaveLayout() and ____exports.PORTABLE_PROFILE_FILE or ____exports.SAVE_FILE -- 96
end -- 96
function usePortableBackupsForProfile() -- 99
	return customSaveFile == "" and isPortableSaveLayout() -- 100
end -- 100
function absPath(path) -- 104
	if #path > 0 and (string.sub(path, 1, 1) == "/" or string.sub(path, 1, 1) == "\\") then -- 104
		return path -- 106
	end -- 106
	if #path >= 2 and string.sub(path, 2, 2) == ":" then -- 106
		return path -- 109
	end -- 109
	local base = Content.writablePath -- 111
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 112
	local norm = sep == "\\" and table.concat( -- 113
		__TS__StringSplit(path, "/"), -- 113
		"\\" -- 113
	) or path -- 113
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 114
	return (trimmed .. sep) .. norm -- 115
end -- 115
function baseNameOf(path) -- 118
	local i = #path - 1 -- 119
	do -- 119
		while i >= 0 do -- 119
			local ch = __TS__StringCharAt(path, i) -- 121
			if ch == "/" or ch == "\\" then -- 121
				return __TS__StringSubstring(path, i + 1) -- 123
			end -- 123
			i = i - 1 -- 120
		end -- 120
	end -- 120
	return path -- 126
end -- 126
function ensureDir(dir) -- 129
	if dir ~= "" and not ops:isdir(dir) then -- 129
		ops:mkdir(dir) -- 131
	end -- 131
end -- 131
function prevPathFor(target, useBackupsDir) -- 135
	if useBackupsDir then -- 135
		return absPath(("backups/" .. baseNameOf(target)) .. ".prev") -- 137
	end -- 137
	return target .. ".prev" -- 139
end -- 139
function ____exports.savePath() -- 187
	return absPath(effectiveSaveFile()) -- 188
end -- 187
function ____exports.emptySave() -- 191
	return { -- 192
		childCleared = false, -- 193
		soldierCleared = false, -- 194
		artifactOwned = false, -- 195
		museumPhase = "locked", -- 196
		museumSeen = false -- 197
	} -- 197
end -- 191
function readFields(text) -- 202
	local fields = {} -- 203
	for ____, line in ipairs(__TS__StringSplit( -- 204
		normalize(text), -- 204
		"\n" -- 204
	)) do -- 204
		do -- 204
			local separator = (string.find(line, "=", nil, true) or 0) - 1 -- 205
			if separator <= 0 then -- 205
				goto __continue39 -- 206
			end -- 206
			local key = __TS__StringSubstring(line, 0, separator) -- 207
			if fields[key] == nil then -- 207
				fields[key] = __TS__StringSubstring(line, separator + 1) -- 208
			end -- 208
		end -- 208
		::__continue39:: -- 208
	end -- 208
	return fields -- 210
end -- 210
function intOf(text, fallback) -- 213
	if #text == 0 then -- 213
		return fallback -- 215
	end -- 215
	local i = 0 -- 217
	local sign = 1 -- 218
	if string.sub(text, 1, 1) == "-" then -- 218
		sign = -1 -- 220
		i = 1 -- 221
	end -- 221
	local n = 0 -- 223
	local digits = 0 -- 224
	do -- 224
		while i < #text do -- 224
			local c = __TS__StringCharCodeAt(text, i) -- 226
			if c < 48 or c > 57 then -- 226
				return fallback -- 228
			end -- 228
			n = n * 10 + (c - 48) -- 230
			digits = digits + 1 -- 231
			i = i + 1 -- 225
		end -- 225
	end -- 225
	if digits == 0 then -- 225
		return fallback -- 234
	end -- 234
	return sign * n -- 236
end -- 236
function formatSave(state) -- 239
	return table.concat( -- 240
		{ -- 240
			"version=" .. tostring(____exports.SAVE_VERSION), -- 241
			"childCleared=" .. (state.childCleared and "true" or "false"), -- 242
			"soldierCleared=" .. (state.soldierCleared and "true" or "false"), -- 243
			"artifactOwned=" .. (state.artifactOwned and "true" or "false"), -- 244
			"museumPhase=" .. state.museumPhase, -- 245
			"museumSeen=" .. (state.museumSeen and "true" or "false"), -- 246
			"" -- 247
		}, -- 247
		"\n" -- 248
	) -- 248
end -- 248
function parseSave(text) -- 262
	local bad = { -- 263
		ok = false, -- 263
		status = "corrupt", -- 263
		reason = "", -- 263
		state = ____exports.emptySave() -- 263
	} -- 263
	if #text == 0 then -- 263
		bad.reason = "档案为空" -- 265
		return bad -- 266
	end -- 266
	local fields = readFields(text) -- 268
	local versionText = fields.version -- 269
	if versionText == nil then -- 269
		bad.reason = "缺少 version 行" -- 271
		return bad -- 272
	end -- 272
	local version = intOf(versionText, -1) -- 274
	if version < 0 then -- 274
		bad.reason = "version 不是十进制整数" -- 276
		return bad -- 277
	end -- 277
	if version > ____exports.SAVE_VERSION then -- 277
		return { -- 280
			ok = false, -- 280
			status = "unsupported", -- 280
			reason = (("版本 " .. tostring(version)) .. " 高于 ") .. tostring(____exports.SAVE_VERSION), -- 280
			state = ____exports.emptySave() -- 280
		} -- 280
	end -- 280
	if version ~= ____exports.SAVE_VERSION then -- 280
		bad.reason = "不支持的旧版本 " .. tostring(version) -- 283
		return bad -- 284
	end -- 284
	local boolKeys = {"childCleared", "soldierCleared", "artifactOwned", "museumSeen"} -- 286
	local bools = {} -- 287
	local i = 0 -- 288
	do -- 288
		i = 0 -- 289
		while i < #boolKeys do -- 289
			local value = fields[boolKeys[i + 1]] -- 290
			if value == nil then -- 290
				bad.reason = "缺少字段 " .. boolKeys[i + 1] -- 292
				return bad -- 293
			end -- 293
			if value ~= "true" and value ~= "false" then -- 293
				bad.reason = ("字段 " .. boolKeys[i + 1]) .. " 不是布尔值" -- 296
				return bad -- 297
			end -- 297
			bools[#bools + 1] = value == "true" -- 299
			i = i + 1 -- 289
		end -- 289
	end -- 289
	local phase = fields.museumPhase -- 301
	if phase == nil then -- 301
		bad.reason = "缺少字段 museumPhase" -- 303
		return bad -- 304
	end -- 304
	if not isMuseumPhase(phase) then -- 304
		bad.reason = "museumPhase 不在枚举内" -- 307
		return bad -- 308
	end -- 308
	return { -- 310
		ok = true, -- 311
		status = "ok", -- 312
		reason = "版本 " .. tostring(version), -- 313
		state = { -- 314
			childCleared = bools[1], -- 315
			soldierCleared = bools[2], -- 316
			artifactOwned = bools[3], -- 317
			museumPhase = phase, -- 318
			museumSeen = bools[4] -- 319
		} -- 319
	} -- 319
end -- 319
function normalize(text) -- 324
	return table.concat( -- 325
		__TS__StringSplit( -- 325
			table.concat( -- 325
				__TS__StringSplit(text, "\r\n"), -- 325
				"\n" -- 325
			), -- 325
			"\r" -- 325
		), -- 325
		"\n" -- 325
	) -- 325
end -- 325
function sameContent(a, b) -- 329
	local text = ops:load(a) -- 330
	return text ~= nil and matchesText(b, text) -- 331
end -- 331
function matchesText(path, expected) -- 334
	local actual = ops:load(path) -- 335
	return actual ~= nil and normalize(actual) == normalize(expected) -- 336
end -- 336
function backupCorrupt(target, suffix, useBackupsDir) -- 340
	local original = ops:load(target) -- 341
	if original == nil then -- 341
		return "" -- 342
	end -- 342
	local prefix = useBackupsDir and absPath("backups/" .. baseNameOf(target)) or target -- 343
	do -- 343
		local n = 1 -- 344
		while n <= 9999 do -- 344
			local candidate = (prefix .. suffix) .. (n == 1 and "" or "." .. tostring(n)) -- 345
			if not ops:exist(candidate) then -- 345
				ensureDir(dirOf(candidate)) -- 347
				return ops:copy(target, candidate) and ops:load(candidate) == original and candidate or "" -- 348
			end -- 348
			if ops:load(candidate) == original then -- 348
				return candidate -- 350
			end -- 350
			n = n + 1 -- 344
		end -- 344
	end -- 344
	return "" -- 352
end -- 352
function copyVerified(from, to) -- 367
	return ops:copy(from, to) and sameContent(from, to) -- 368
end -- 368
function preserveUnrecognizedFile(path, parse, useBackups) -- 372
	if not ops:exist(path) then -- 372
		return true -- 373
	end -- 373
	local text = ops:load(path) -- 374
	if text == nil then -- 374
		return false -- 375
	end -- 375
	local status = parse(text).status -- 376
	if status == "ok" then -- 376
		return true -- 377
	end -- 377
	local suffix = status == "unsupported" and ".unsupported" or ".corrupt" -- 378
	return backupCorrupt(path, suffix, useBackups) ~= "" -- 379
end -- 379
function dirOf(path) -- 492
	local i = #path - 1 -- 493
	do -- 493
		while i >= 0 do -- 493
			local ch = __TS__StringCharAt(path, i) -- 495
			if ch == "/" or ch == "\\" then -- 495
				return __TS__StringSubstring(path, 0, i) -- 497
			end -- 497
			i = i - 1 -- 494
		end -- 494
	end -- 494
	return "" -- 500
end -- 500
--- 写入档案：写 `.tmp` → 校验 → 备份旧档到 `.prev`（校验成功才继续）→ 覆盖目标 → 回读校验。
-- 失败语义：
--   - 备份失败：不覆盖目标，清掉本次 `.tmp`（旧档完好），返回 false；
--   - 覆盖失败：尝试从 `.prev` 回滚；`.tmp` 保留为最新候选，返回 false；
--   - 校验失败：用 `.prev` 回滚；回滚失败则保留 `.tmp`，返回 false。
-- 未知版本原件（按路径保护）拒绝写入。
function ____exports.saveSave(state) -- 511
	return writeSaveFile( -- 512
		____exports.savePath(), -- 512
		formatSave(state), -- 512
		usePortableBackupsForProfile(), -- 512
		parseSave, -- 512
		fault -- 512
	) -- 512
end -- 511
function writeSaveFile(target, text, useBackups, parse, failure) -- 515
	if failure == nil then -- 515
		failure = "" -- 515
	end -- 515
	if failure == "write" then -- 515
		return false -- 516
	end -- 516
	ensureDir(dirOf(target)) -- 517
	local tmp = target .. ".tmp" -- 518
	local prev = prevPathFor(target, useBackups) -- 519
	local status = "missing" -- 520
	if ops:exist(target) then -- 520
		local original = ops:load(target) -- 522
		if original == nil then -- 522
			return false -- 523
		end -- 523
		status = parse(original).status -- 524
		if status == "unsupported" then -- 524
			return false -- 525
		end -- 525
		if status == "corrupt" and backupCorrupt(target, ".corrupt", useBackups) == "" then -- 525
			return false -- 526
		end -- 526
	end -- 526
	if status ~= "ok" and ops:exist(tmp) then -- 526
		local candidate = ops:load(tmp) -- 531
		if candidate == nil then -- 531
			return false -- 532
		end -- 532
		local candidateStatus = parse(candidate).status -- 533
		if candidateStatus == "unsupported" then -- 533
			return false -- 534
		end -- 534
		if candidateStatus == "ok" then -- 534
			if not copyVerified(tmp, target) then -- 534
				return false -- 536
			end -- 536
			status = "ok" -- 537
		end -- 537
	end -- 537
	if not preserveUnrecognizedFile(tmp, parse, useBackups) or status == "ok" and not preserveUnrecognizedFile(prev, parse, useBackups) then -- 537
		return false -- 542
	end -- 542
	if not ops:save(tmp, text) or not matchesText(tmp, text) then -- 542
		ops:remove(tmp) -- 544
		return false -- 545
	end -- 545
	if status == "ok" then -- 545
		ensureDir(dirOf(prev)) -- 548
		if not copyVerified(target, prev) then -- 548
			ops:remove(tmp) -- 550
			return false -- 551
		end -- 551
	end -- 551
	if failure == "replace" or not ops:copy(tmp, target) then -- 551
		if status == "ok" and not sameContent(target, prev) then -- 551
			copyVerified(prev, target) -- 555
		end -- 555
		return false -- 556
	end -- 556
	if failure == "verify" or not matchesText(target, text) then -- 556
		if status == "ok" and copyVerified(prev, target) then -- 556
			ops:remove(tmp) -- 559
		end -- 559
		return false -- 560
	end -- 560
	ops:remove(tmp) -- 562
	return true -- 563
end -- 563
function migrateLegacySessionPositions(rawKey, s) -- 1027
	if rawKey == "street" or rawKey == "s1-crossroad" then -- 1027
		s.phase = "city-explore" -- 1029
		s.joined = true -- 1030
		s.checkpoint = 980 -- 1031
		s.playerX = 990 -- 1032
		s.playerY = 0 -- 1033
		s.playerDepth = 0 -- 1034
		s.partnerX = 945 -- 1035
		s.partnerY = 0 -- 1036
		s.partnerDepth = 0 -- 1037
	elseif rawKey == "s2-drygoods" then -- 1037
		s.phase = "city-explore" -- 1039
		s.joined = true -- 1040
		s.checkpoint = 980 -- 1041
		s.playerX = 1660 -- 1042
		s.playerY = 0 -- 1043
		s.playerDepth = 0 -- 1044
		s.partnerX = 1615 -- 1045
		s.partnerY = 0 -- 1046
		s.partnerDepth = 0 -- 1047
	elseif rawKey == "s3-archway" or rawKey == "c1-yard" then -- 1047
		s.phase = "city-explore" -- 1049
		s.joined = true -- 1050
		s.checkpoint = 2780 -- 1051
		s.playerX = 2790 -- 1052
		s.playerY = 0 -- 1053
		s.playerDepth = 0 -- 1054
		s.partnerX = 2745 -- 1055
		s.partnerY = 0 -- 1056
		s.partnerDepth = 0 -- 1057
	elseif rawKey == "c2-granary" or rawKey == "checkpoint" then -- 1057
		s.phase = "city-explore" -- 1059
		s.joined = true -- 1060
		s.c1Latch = true -- 1061
		s.checkpoint = 3940 -- 1062
		s.playerX = 3940 -- 1063
		s.playerY = 0 -- 1064
		s.playerDepth = 0 -- 1065
		s.partnerX = 3895 -- 1066
		s.partnerY = 0 -- 1067
		s.partnerDepth = 0 -- 1068
		s.cartAxle = s.cartDocked and 4940 or 4600 -- 1069
	elseif rawKey == "gate" then -- 1069
		s.joined = true -- 1071
		s.c1Latch = true -- 1072
		s.c2Latch = true -- 1073
		s.cartDocked = true -- 1074
		s.cartAxle = 4940 -- 1075
		s.checkpoint = 5560 -- 1076
		if s.phase == "" or (string.find(s.phase, "gate-", nil, true) or 0) - 1 ~= 0 then -- 1076
			s.phase = "gate-idle" -- 1078
		end -- 1078
		local shiftX = 5680 -- 1080
		s.playerX = s.playerX ~= nil and s.playerX >= 0 and s.playerX + shiftX or 5798 -- 1081
		s.partnerX = s.partnerX ~= nil and s.partnerX >= 0 and s.partnerX + shiftX or 6640 -- 1082
		if s.gateEnemies ~= nil then -- 1082
			do -- 1082
				local i = 0 -- 1084
				while i < #s.gateEnemies do -- 1084
					local ____s_gateEnemies_index_2, ____x_3 = s.gateEnemies[i + 1], "x" -- 1084
					____s_gateEnemies_index_2[____x_3] = ____s_gateEnemies_index_2[____x_3] + shiftX -- 1085
					i = i + 1 -- 1084
				end -- 1084
			end -- 1084
		end -- 1084
	elseif rawKey == "gatepath" then -- 1084
		s.phase = "run" -- 1089
		s.joined = true -- 1090
		s.checkpoint = 0 -- 1091
		s.playerX = 80 -- 1092
		s.playerY = 0 -- 1093
		s.playerDepth = 0 -- 1094
		s.partnerX = 130 -- 1095
		s.partnerY = 0 -- 1096
		s.partnerDepth = 0 -- 1097
	elseif rawKey == "escort1" or rawKey == "escort2" then -- 1097
		s.phase = "run" -- 1099
		s.joined = true -- 1100
		s.carry = true -- 1101
		s.checkpoint = 760 -- 1102
		s.playerX = 780 -- 1103
		s.playerY = 0 -- 1104
		s.playerDepth = 0 -- 1105
		s.partnerX = nil -- 1106
		if s.talentRoom == rawKey then -- 1106
			s.talentRoom = "north_road_a" -- 1107
		end -- 1107
	elseif rawKey == "escort3" then -- 1107
		s.phase = "run" -- 1109
		s.joined = true -- 1110
		s.carry = false -- 1111
		s.checkpoint = 2480 -- 1112
		s.playerX = 2480 -- 1113
		s.playerY = 0 -- 1114
		s.playerDepth = 0 -- 1115
		s.partnerX = 2515 -- 1116
		s.partnerY = 0 -- 1117
		s.partnerDepth = 18 -- 1118
		if s.talentRoom == rawKey then -- 1118
			s.talentRoom = "north_road_b" -- 1119
		end -- 1119
	elseif rawKey == "escort4" or rawKey == "escort5" then -- 1119
		s.phase = "run" -- 1121
		s.joined = true -- 1122
		s.carry = true -- 1123
		s.checkpoint = 3140 -- 1124
		s.playerX = 3440 -- 1125
		s.playerY = 0 -- 1126
		s.playerDepth = 0 -- 1127
		s.partnerX = nil -- 1128
		if s.talentRoom == rawKey then -- 1128
			s.talentRoom = "north_road_c" -- 1129
		end -- 1129
	end -- 1129
end -- 1129
____exports.SAVE_VERSION = 1 -- 16
____exports.SAVE_DIR = "watch-save" -- 17
____exports.SAVE_FILE = "watch-save/archive.txt" -- 18
____exports.PORTABLE_PROFILE_FILE = "profile.sav" -- 19
____exports.PORTABLE_AUTOSAVE_FILE = "autosave.sav" -- 20
____exports.SAVE_SLOT_COUNT = 3 -- 21
local contentOps = { -- 63
	exist = function(____, path) return Content:exist(path) end, -- 64
	load = function(____, path) return Content:load(path) end, -- 65
	save = function(____, path, text) return Content:save(path, text) end, -- 66
	copy = function(____, from, to) return Content:copy(from, to) end, -- 67
	remove = function(____, path) return Content:remove(path) end, -- 68
	isdir = function(____, path) return Content:isdir(path) end, -- 69
	mkdir = function(____, path) return Content:mkdir(path) end -- 70
} -- 70
ops = contentOps -- 73
--- 测试注入文件操作层；传 undefined 恢复引擎默认。正式入口不调用。
function ____exports.setFileOpsForTest(next) -- 76
	ops = next == nil and contentOps or next -- 77
end -- 76
fault = "" -- 82
function ____exports.setSaveFault(value) -- 84
	fault = value -- 85
end -- 84
customSaveFile = "" -- 88
--- 跨 Play 实例的待落盘档案：携带目标路径，切换档案后不会写错档。
local pending = nil -- 90
--- 测试用：切到隔离档案文件；传空则回正式档案。写入时始终检查目标的实际版本。
function ____exports.setSaveFile(path) -- 143
	customSaveFile = path -- 144
end -- 143
--- 登记一份待落盘档案（同拍切房、写失败都由调用方重新登记）。
function ____exports.markProfilePending(state) -- 148
	pending = { -- 149
		state = state, -- 149
		file = effectiveSaveFile() -- 149
	} -- 149
end -- 148
function ____exports.profilePending() -- 152
	return pending ~= nil -- 153
end -- 152
--- 待落盘档案是否属于当前档案路径（切档后不应写错目标）。
function ____exports.pendingMatchesCurrent() -- 157
	return pending ~= nil and pending.file == effectiveSaveFile() -- 158
end -- 157
--- 把登记的档案落盘；成功才清登记，失败保留等下一帧重试。
-- 登记属于别的档案路径时不写、返回 false（调用方应显式丢弃或先切回）。
function ____exports.flushProfile() -- 165
	if pending == nil then -- 165
		return true -- 167
	end -- 167
	if pending.file ~= effectiveSaveFile() then -- 167
		return false -- 170
	end -- 170
	if not ____exports.saveSave(pending.state) then -- 170
		return false -- 173
	end -- 173
	pending = nil -- 175
	return true -- 176
end -- 165
function ____exports.clearProfilePending() -- 179
	pending = nil -- 180
end -- 179
function ____exports.getSaveFile() -- 183
	return effectiveSaveFile() -- 184
end -- 183
--- 读文本；读不到按空串处理（解析会判 corrupt）。
local function loadText(path) -- 356
	local text = ops:load(path) -- 357
	if text == nil then -- 357
		return "" -- 359
	end -- 359
	return text -- 361
end -- 356
local function restoreFrom(candidate, target, keepCandidate, parse) -- 382
	if not ops:exist(candidate) or parse(loadText(candidate)).status ~= "ok" then -- 382
		return false -- 383
	end -- 383
	ensureDir(dirOf(target)) -- 384
	if not copyVerified(candidate, target) then -- 384
		return false -- 385
	end -- 385
	if not keepCandidate then -- 385
		ops:remove(candidate) -- 386
	end -- 386
	return true -- 387
end -- 382
--- 主件缺失时仍可读取有效恢复件；只有主件确实重建成功才报告已修复。
local function readRecoveryFiles(target, tmp, prev, parse, missingDetail) -- 399
	local status = "missing" -- 403
	local detail = missingDetail -- 404
	for ____, path in ipairs({tmp, prev}) do -- 405
		do -- 405
			if not ops:exist(path) then -- 405
				goto __continue84 -- 406
			end -- 406
			local parsed = parse(loadText(path)) -- 407
			if parsed.ok and parsed.state ~= nil then -- 407
				ensureDir(dirOf(target)) -- 409
				local restored = copyVerified(path, target) -- 410
				if restored and path == tmp then -- 410
					ops:remove(tmp) -- 411
				end -- 411
				detail = restored and "已从恢复文件重建主存档" or "已读取恢复文件，未能重建主存档" -- 412
				return { -- 413
					state = parsed.state, -- 413
					status = "ok", -- 413
					detail = detail, -- 413
					recovered = restored, -- 413
					backup = "" -- 413
				} -- 413
			end -- 413
			if status == "missing" then -- 413
				status = parsed.status -- 416
				detail = parsed.reason -- 417
			end -- 417
		end -- 417
		::__continue84:: -- 417
	end -- 417
	return { -- 420
		state = nil, -- 420
		status = status, -- 420
		detail = detail, -- 420
		recovered = false, -- 420
		backup = "" -- 420
	} -- 420
end -- 399
--- 读取档案。
-- 自愈顺序：
--   目标缺失 → 完整 `.tmp` → 完整 `.prev`；
--   目标损坏 → 完整 `.tmp`（最新候选）→ 完整 `.prev`。
-- 损坏/未知版本先派生备份；普通写档按原件版本判断能否覆盖。
function ____exports.loadSave() -- 430
	local target = absPath(effectiveSaveFile()) -- 431
	local useBackups = usePortableBackupsForProfile() -- 432
	local tmp = target .. ".tmp" -- 433
	local prev = prevPathFor(target, useBackups) -- 434
	if not ops:exist(target) then -- 434
		local result = readRecoveryFiles( -- 436
			target, -- 436
			tmp, -- 436
			prev, -- 436
			parseSave, -- 436
			"无档案，按新档起局" -- 436
		) -- 436
		local action = result.status == "ok" and "keep" or (result.status == "missing" and "none" or "reset") -- 437
		return __TS__ObjectAssign( -- 438
			{}, -- 438
			result, -- 438
			{ -- 438
				state = result.state or ____exports.emptySave(), -- 438
				action = action -- 438
			} -- 438
		) -- 438
	end -- 438
	local text = ops:load(target) -- 441
	local parsed = parseSave(text == nil and "" or text) -- 442
	if parsed.ok then -- 442
		if ops:exist(tmp) and sameContent(tmp, target) then -- 442
			ops:remove(tmp) -- 446
		end -- 446
		return { -- 448
			state = parsed.state, -- 449
			status = "ok", -- 449
			detail = parsed.reason, -- 450
			recovered = false, -- 451
			backup = "", -- 451
			action = "keep" -- 451
		} -- 451
	end -- 451
	if parsed.status == "corrupt" then -- 451
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 456
		if broken ~= "" and restoreFrom(tmp, target, false, parseSave) then -- 456
			return { -- 458
				state = parseSave(loadText(target)).state, -- 459
				status = "ok", -- 460
				detail = (("原档损坏（" .. parsed.reason) .. "），已用完整 .tmp 恢复，损坏件备份为 ") .. broken, -- 461
				recovered = true, -- 462
				backup = broken, -- 462
				action = "keep" -- 462
			} -- 462
		end -- 462
		if broken ~= "" and restoreFrom(prev, target, true, parseSave) then -- 462
			return { -- 466
				state = parseSave(loadText(target)).state, -- 467
				status = "ok", -- 468
				detail = (("原档损坏（" .. parsed.reason) .. "），已用 .prev 恢复，损坏件备份为 ") .. broken, -- 469
				recovered = true, -- 470
				backup = broken, -- 470
				action = "keep" -- 470
			} -- 470
		end -- 470
		return { -- 474
			state = ____exports.emptySave(), -- 475
			status = "corrupt", -- 475
			detail = (("档案损坏（" .. parsed.reason) .. "），原件保留") .. (broken ~= "" and "，损坏件备份为 " .. broken or "，备份失败（原件未动）"), -- 476
			recovered = false, -- 478
			backup = broken, -- 478
			action = "reset" -- 478
		} -- 478
	end -- 478
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 482
	return { -- 483
		state = ____exports.emptySave(), -- 484
		status = "unsupported", -- 484
		detail = (("档案版本不支持（" .. parsed.reason) .. "），原件保留") .. (backup ~= "" and "：" .. backup or "，备份失败（原件未动）"), -- 485
		recovered = false, -- 487
		backup = backup, -- 487
		action = "reset" -- 487
	} -- 487
end -- 430
--- 先清理可复活进度的候选件，失败时保留当前主文件供重试。
local function removeSaveFiles(target, useBackups) -- 567
	for ____, path in ipairs({ -- 568
		prevPathFor(target, useBackups), -- 568
		target .. ".tmp", -- 568
		target -- 568
	}) do -- 568
		if ops:exist(path) and not ops:remove(path) then -- 568
			return false -- 569
		end -- 569
	end -- 569
	return true -- 571
end -- 567
--- 恢复策略（给前端「档案损坏/版本不支持」页用）：把原件隔离到派生备份后删除。
-- 只有备份复制成功、内容与原件一致，才删除目标和可恢复候选。
function ____exports.resetSave() -- 578
	local target = absPath(effectiveSaveFile()) -- 579
	local useBackups = usePortableBackupsForProfile() -- 580
	local files = __TS__ArrayFilter( -- 581
		{ -- 581
			target, -- 581
			target .. ".tmp", -- 581
			prevPathFor(target, useBackups) -- 581
		}, -- 581
		function(____, path) return ops:exist(path) end -- 581
	) -- 581
	if #files == 0 then -- 581
		return false -- 582
	end -- 582
	for ____, path in ipairs(files) do -- 583
		if backupCorrupt(path, ".reset", useBackups) == "" then -- 583
			return false -- 584
		end -- 584
	end -- 584
	if not removeSaveFiles(target, useBackups) then -- 584
		return false -- 586
	end -- 586
	if ____exports.pendingMatchesCurrent() then -- 586
		____exports.clearProfilePending() -- 587
	end -- 587
	return true -- 588
end -- 578
--- 档案内容签名：用于「正式通关是否变化」的幂等判断。
function ____exports.saveSignature(state) -- 592
	return table.concat({ -- 593
		state.childCleared and "1" or "0", -- 594
		state.soldierCleared and "1" or "0", -- 595
		state.artifactOwned and "1" or "0", -- 596
		state.museumPhase, -- 597
		state.museumSeen and "1" or "0" -- 598
	}, "|") -- 598
end -- 592
____exports.SESSION_VERSION = 1 -- 606
____exports.SESSION_FILE = "watch-save/session.txt" -- 607
local customSessionFile = "" -- 703
local function effectiveSessionFile() -- 705
	if customSessionFile ~= "" then -- 705
		return customSessionFile -- 707
	end -- 707
	return isPortableSaveLayout() and ____exports.PORTABLE_AUTOSAVE_FILE or ____exports.SESSION_FILE -- 709
end -- 705
local function usePortableBackupsForSession() -- 712
	return customSessionFile == "" and isPortableSaveLayout() -- 713
end -- 712
function ____exports.getSlotFile(slot) -- 716
	if slot == "auto" then -- 716
		return effectiveSessionFile() -- 718
	end -- 718
	if customSessionFile ~= "" then -- 718
		return (customSessionFile .. ".slot") .. tostring(slot) -- 721
	end -- 721
	return isPortableSaveLayout() and ("slots/slot_" .. tostring(slot)) .. ".sav" or ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav" -- 723
end -- 716
function ____exports.setSessionFile(path) -- 728
	customSessionFile = path -- 729
end -- 728
function ____exports.getSessionFile() -- 732
	return effectiveSessionFile() -- 733
end -- 732
function ____exports.nowUnixSeconds() -- 736
	local g = _G -- 737
	local ____temp_0 -- 738
	if g.os ~= nil then -- 738
		____temp_0 = g.os.time -- 738
	else -- 738
		____temp_0 = nil -- 738
	end -- 738
	local timeFn = ____temp_0 -- 738
	if type(timeFn) == "function" then -- 738
		local t = timeFn() -- 740
		if type(t) == "number" and t > 0 then -- 740
			return math.floor(t) -- 742
		end -- 742
	end -- 742
	return 0 -- 745
end -- 736
function ____exports.formatSavedAt(ts) -- 748
	if ts <= 0 then -- 748
		return "" -- 750
	end -- 750
	local g = _G -- 752
	local ____temp_1 -- 753
	if g.os ~= nil then -- 753
		____temp_1 = g.os.date -- 753
	else -- 753
		____temp_1 = nil -- 753
	end -- 753
	local dateFn = ____temp_1 -- 753
	if type(dateFn) == "function" then -- 753
		do -- 753
			local function ____catch() -- 753
				return true, "" -- 759
			end -- 759
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 759
				return true, dateFn("%Y-%m-%d %H:%M", ts) -- 756
			end) -- 756
			if not ____try then -- 756
				____hasReturned, ____returnValue = ____catch() -- 756
			end -- 756
			if ____hasReturned then -- 756
				return ____returnValue -- 755
			end -- 755
		end -- 755
	end -- 755
	return "" -- 762
end -- 748
function ____exports.formatPlayDuration(sec) -- 765
	local total = math.max( -- 766
		0, -- 766
		math.floor(sec) -- 766
	) -- 766
	if total <= 0 then -- 766
		return "" -- 768
	end -- 768
	local h = math.floor(total / 3600) -- 770
	local m = math.floor(total % 3600 / 60) -- 771
	local s = total % 60 -- 772
	local mm = m < 10 and "0" .. tostring(m) or "" .. tostring(m) -- 773
	local ss = s < 10 and "0" .. tostring(s) or "" .. tostring(s) -- 774
	if h > 0 then -- 774
		return (((tostring(h) .. ":") .. mm) .. ":") .. ss -- 776
	end -- 776
	return (mm .. ":") .. ss -- 778
end -- 765
local function parseBoolField(raw, fallback) -- 781
	if raw == nil then -- 781
		return fallback -- 783
	end -- 783
	if raw == "true" or raw == "1" then -- 783
		return true -- 786
	end -- 786
	if raw == "false" or raw == "0" then -- 786
		return false -- 789
	end -- 789
	return nil -- 791
end -- 781
local function parseListField(raw) -- 794
	if raw == nil or raw == "" then -- 794
		return {} -- 796
	end -- 796
	local parts = __TS__StringSplit(raw, ",") -- 798
	local out = {} -- 799
	local i = 0 -- 800
	do -- 800
		i = 0 -- 801
		while i < #parts do -- 801
			local item = __TS__StringTrim(parts[i + 1]) -- 802
			if item ~= "" then -- 802
				out[#out + 1] = item -- 804
			end -- 804
			i = i + 1 -- 801
		end -- 801
	end -- 801
	return out -- 807
end -- 794
local function parseGateEnemies(raw) -- 810
	if raw == nil then -- 810
		return nil -- 811
	end -- 811
	local enemies = {} -- 812
	for ____, item in ipairs(parseListField(raw)) do -- 813
		local fields = __TS__StringSplit(item, ":") -- 814
		if #fields ~= 4 or fields[2] ~= "0" and fields[2] ~= "1" then -- 814
			return nil -- 815
		end -- 815
		local x = intOf(fields[1], -1) -- 816
		local warnT = intOf(fields[3], -1) -- 817
		local fireCd = intOf(fields[4], -1) -- 818
		if x < 0 or warnT < 0 or fireCd < 0 then -- 818
			return nil -- 819
		end -- 819
		enemies[#enemies + 1] = {x = x, alive = fields[2] == "1", warnT = warnT, fireCd = fireCd} -- 820
	end -- 820
	return enemies -- 822
end -- 810
function ____exports.formatSession(s) -- 825
	return table.concat( -- 826
		{ -- 826
			"version=" .. tostring(____exports.SESSION_VERSION), -- 827
			"roomKey=" .. s.roomKey, -- 828
			"checkpoint=" .. tostring(math.floor(s.checkpoint + 0.5)), -- 829
			"seed=" .. tostring(math.floor(s.seed + 0.5)), -- 830
			"route=" .. s.route, -- 831
			"hp=" .. tostring(math.floor(s.hp + 0.5)), -- 832
			"maxHp=" .. tostring(math.floor(s.maxHp + 0.5)), -- 833
			"hpAtGate=" .. tostring(math.floor(s.hpAtGate + 0.5)), -- 834
			"maxHpAtGate=" .. tostring(math.floor(s.maxHpAtGate + 0.5)), -- 835
			"settled=" .. (s.settled and "true" or "false"), -- 836
			"phase=" .. s.phase, -- 837
			"countTick=" .. tostring(math.floor(s.countTick + 0.5)), -- 838
			"phaseTick=" .. tostring(math.floor(s.phaseTick + 0.5)), -- 839
			"handTicks=" .. tostring(math.floor(s.handTicks + 0.5)), -- 840
			"handDone=" .. (s.handDone and "true" or "false"), -- 841
			"lineSaid=" .. (s.lineSaid and "true" or "false"), -- 842
			"tied=" .. (s.tied and "true" or "false"), -- 843
			"carry=" .. (s.carry and "true" or "false"), -- 844
			"escortDone=" .. (s.escortDone and "true" or "false"), -- 845
			"craftedWeapon=" .. s.craftedWeapon, -- 846
			"equippedWeapon=" .. s.equippedWeapon, -- 847
			"wood=" .. tostring(math.floor(s.wood + 0.5)), -- 848
			"bell=" .. tostring(math.floor(s.bell + 0.5)), -- 849
			"scrap=" .. tostring(math.floor(s.scrap + 0.5)), -- 850
			"wedge=" .. tostring(math.floor(s.wedge + 0.5)), -- 851
			"ammo=" .. tostring(math.floor(s.ammo + 0.5)), -- 852
			"shield=" .. tostring(math.floor(s.shield + 0.5)), -- 853
			"pass=" .. tostring(math.floor(s.pass + 0.5)), -- 854
			"quickbelt=" .. tostring(math.floor(s.quickbelt + 0.5)), -- 855
			"taken=" .. table.concat(s.taken, ","), -- 856
			"segments=" .. table.concat(s.segments, ","), -- 857
			"cartAxle=" .. tostring(math.floor(s.cartAxle + 0.5)), -- 858
			"cartDocked=" .. (s.cartDocked and "true" or "false"), -- 859
			"campaignRoute=" .. (s.campaignRoute or ""), -- 860
			"joined=" .. (s.joined == true and "true" or "false"), -- 861
			"c1Latch=" .. (s.c1Latch == true and "true" or "false"), -- 862
			"c2Latch=" .. (s.c2Latch == true and "true" or "false"), -- 863
			"talentSeed=" .. tostring(math.floor((s.talentSeed or 0) + 0.5)), -- 864
			"talentRoom=" .. (s.talentRoom or ""), -- 865
			"talentOffers=" .. (s.talentOffers == nil and "" or table.concat(s.talentOffers, ",")), -- 866
			"talentRanks=" .. (s.talentRanks == nil and "" or table.concat(s.talentRanks, ",")), -- 867
			"escortAttempt=" .. tostring(math.floor((s.escortAttempt or 1) + 0.5)), -- 868
			"escortVariant=" .. tostring(math.floor((s.escortVariant or 0) + 0.5)), -- 869
			"talentDeferred=" .. (s.talentDeferred == true and "true" or "false"), -- 870
			"talentVitality=" .. tostring(math.floor((s.talentVitality or 0) + 0.5)), -- 871
			"talentReload=" .. tostring(math.floor((s.talentReload or 0) + 0.5)), -- 872
			"talentGuard=" .. tostring(math.floor((s.talentGuard or 0) + 0.5)), -- 873
			"talentCraft=" .. tostring(math.floor((s.talentCraft or 0) + 0.5)), -- 874
			"props=" .. (s.props == nil and "" or table.concat(s.props, ",")), -- 875
			"playerX=" .. tostring(s.playerX == nil and -1 or math.floor(s.playerX + 0.5)), -- 876
			"playerY=" .. tostring(s.playerY == nil and 0 or math.floor(s.playerY + 0.5)), -- 877
			"playerDepth=" .. tostring(s.playerDepth == nil and 0 or math.floor(s.playerDepth + 0.5)), -- 878
			"partnerX=" .. tostring(s.partnerX == nil and -1 or math.floor(s.partnerX + 0.5)), -- 879
			"partnerY=" .. tostring(s.partnerY == nil and 0 or math.floor(s.partnerY + 0.5)), -- 880
			"partnerDepth=" .. tostring(s.partnerDepth == nil and 0 or math.floor(s.partnerDepth + 0.5)), -- 881
			"bracedShieldHp=" .. tostring(math.max( -- 882
				0, -- 882
				math.floor((s.bracedShieldHp or 0) + 0.5) -- 882
			)), -- 882
			"gateTick=" .. tostring(math.floor((s.gateTick or 0) + 0.5)), -- 883
			"gateEnemies=" .. table.concat( -- 884
				__TS__ArrayMap( -- 884
					s.gateEnemies or ({}), -- 884
					function(____, e) return table.concat( -- 884
						{ -- 885
							math.max( -- 885
								0, -- 885
								math.floor(e.x + 0.5) -- 885
							), -- 885
							e.alive and 1 or 0, -- 885
							math.max( -- 885
								0, -- 885
								math.floor(e.warnT + 0.5) -- 885
							), -- 885
							math.max( -- 885
								0, -- 885
								math.floor(e.fireCd + 0.5) -- 885
							) -- 885
						}, -- 885
						":" -- 885
					) end -- 885
				), -- 885
				"," -- 885
			), -- 885
			"gateInvuln=" .. tostring(s.gateInvuln or 0), -- 886
			"gateFailCount=" .. tostring(s.gateFailCount or 0), -- 887
			"gateNeedConfirm=" .. (s.gateNeedConfirm == true and "true" or "false"), -- 888
			"hasBottle=" .. (s.hasBottle == true and "true" or "false"), -- 889
			"villagePassed=" .. (s.villagePassed == true and "true" or "false"), -- 890
			"savedAt=" .. tostring(math.floor((s.savedAt ~= nil and s.savedAt > 0 and s.savedAt or ____exports.nowUnixSeconds()) + 0.5)), -- 891
			"playSeconds=" .. tostring(math.max( -- 892
				0, -- 892
				math.floor((s.playSeconds or 0) + 0.5) -- 892
			)), -- 892
			"" -- 893
		}, -- 893
		"\n" -- 894
	) -- 894
end -- 825
function ____exports.parseSession(text) -- 897
	if #text == 0 then -- 897
		return {ok = false, status = "corrupt", reason = "局中存档为空"} -- 899
	end -- 899
	local fields = readFields(text) -- 901
	local verRaw = fields.version -- 902
	if verRaw == nil then -- 902
		return {ok = false, status = "corrupt", reason = "缺少 version 行"} -- 904
	end -- 904
	local ver = intOf(verRaw, -1) -- 906
	if ver < 0 then -- 906
		return {ok = false, status = "corrupt", reason = "version 非法"} -- 908
	end -- 908
	if ver > ____exports.SESSION_VERSION then -- 908
		return { -- 911
			ok = false, -- 911
			status = "unsupported", -- 911
			reason = (("局中存档版本 " .. tostring(ver)) .. " 高于当前 ") .. tostring(____exports.SESSION_VERSION) -- 911
		} -- 911
	end -- 911
	local rawRoomKey = fields.roomKey -- 913
	if rawRoomKey == nil or rawRoomKey == "" then -- 913
		return {ok = false, status = "corrupt", reason = "缺少 roomKey"} -- 915
	end -- 915
	local roomKey = migrateRoomKey(rawRoomKey) -- 917
	if roomIndexByKey(roomKey) < 0 then -- 917
		return {ok = false, status = "unsupported", reason = "当前版本不含存档中的关卡"} -- 919
	end -- 919
	local routeRaw = fields.route or "" -- 921
	if routeRaw ~= "" and routeRaw ~= "child" and routeRaw ~= "soldier" then -- 921
		return {ok = false, status = "corrupt", reason = "route 取值非法"} -- 923
	end -- 923
	local settled = parseBoolField(fields.settled, false) -- 925
	local handDone = parseBoolField(fields.handDone, false) -- 926
	local lineSaid = parseBoolField(fields.lineSaid, false) -- 927
	local tied = parseBoolField(fields.tied, false) -- 928
	local carry = parseBoolField(fields.carry, false) -- 929
	local escortDone = parseBoolField(fields.escortDone, false) -- 930
	local cartDocked = parseBoolField(fields.cartDocked, false) -- 931
	local joined = parseBoolField(fields.joined, false) -- 932
	local c1Latch = parseBoolField(fields.c1Latch, false) -- 933
	local c2Latch = parseBoolField(fields.c2Latch, false) -- 934
	if settled == nil or handDone == nil or lineSaid == nil or tied == nil or carry == nil or escortDone == nil or cartDocked == nil or joined == nil or c1Latch == nil or c2Latch == nil then -- 934
		return {ok = false, status = "corrupt", reason = "布尔字段非法"} -- 938
	end -- 938
	local campRouteRaw = fields.campaignRoute or "" -- 940
	if campRouteRaw ~= "" and campRouteRaw ~= "outer" and campRouteRaw ~= "drygoods" then -- 940
		return {ok = false, status = "corrupt", reason = "campaignRoute 取值非法"} -- 942
	end -- 942
	local hp = intOf(fields.hp or "5", -1) -- 944
	local maxHp = intOf(fields.maxHp or "5", -1) -- 945
	if hp < 0 or maxHp <= 0 then -- 945
		return {ok = false, status = "corrupt", reason = "血量字段非法"} -- 947
	end -- 947
	local state = { -- 949
		roomKey = roomKey, -- 950
		checkpoint = intOf(fields.checkpoint or "0", 0), -- 951
		seed = intOf(fields.seed or "20261124", 20261124), -- 952
		route = routeRaw, -- 953
		hp = hp, -- 954
		maxHp = maxHp, -- 955
		hpAtGate = intOf(fields.hpAtGate or "-1", -1), -- 956
		maxHpAtGate = intOf(fields.maxHpAtGate or "-1", -1), -- 957
		settled = settled, -- 958
		phase = fields.phase or "", -- 959
		countTick = math.max( -- 960
			0, -- 960
			intOf(fields.countTick or "0", 0) -- 960
		), -- 960
		phaseTick = math.max( -- 961
			0, -- 961
			intOf(fields.phaseTick or "0", 0) -- 961
		), -- 961
		handTicks = math.max( -- 962
			0, -- 962
			intOf(fields.handTicks or "0", 0) -- 962
		), -- 962
		handDone = handDone, -- 963
		lineSaid = lineSaid, -- 964
		tied = tied, -- 965
		carry = carry, -- 966
		escortDone = escortDone, -- 967
		craftedWeapon = fields.craftedWeapon or "", -- 968
		equippedWeapon = fields.equippedWeapon or "", -- 969
		wood = math.max( -- 970
			0, -- 970
			intOf(fields.wood or "0", 0) -- 970
		), -- 970
		bell = math.max( -- 971
			0, -- 971
			intOf(fields.bell or "0", 0) -- 971
		), -- 971
		scrap = math.max( -- 972
			0, -- 972
			intOf(fields.scrap or "0", 0) -- 972
		), -- 972
		wedge = math.max( -- 973
			0, -- 973
			intOf(fields.wedge or "0", 0) -- 973
		), -- 973
		ammo = math.max( -- 974
			0, -- 974
			intOf(fields.ammo or "0", 0) -- 974
		), -- 974
		shield = math.max( -- 975
			0, -- 975
			intOf(fields.shield or "0", 0) -- 975
		), -- 975
		pass = math.max( -- 976
			0, -- 976
			intOf(fields.pass or "0", 0) -- 976
		), -- 976
		quickbelt = math.max( -- 977
			0, -- 977
			intOf(fields.quickbelt or "0", 0) -- 977
		), -- 977
		taken = parseListField(fields.taken), -- 978
		segments = parseListField(fields.segments), -- 979
		cartAxle = intOf(fields.cartAxle or "0", 0), -- 980
		cartDocked = cartDocked, -- 981
		campaignRoute = campRouteRaw, -- 982
		joined = joined, -- 983
		c1Latch = c1Latch, -- 984
		c2Latch = c2Latch, -- 985
		talentSeed = math.max( -- 986
			0, -- 986
			intOf(fields.talentSeed or "0", 0) -- 986
		), -- 986
		talentRoom = fields.talentRoom or "", -- 987
		talentOffers = parseListField(fields.talentOffers), -- 988
		talentRanks = parseListField(fields.talentRanks), -- 989
		escortAttempt = math.max( -- 990
			1, -- 990
			intOf(fields.escortAttempt or "1", 1) -- 990
		), -- 990
		escortVariant = math.max( -- 991
			0, -- 991
			intOf(fields.escortVariant or "0", 0) -- 991
		), -- 991
		talentDeferred = parseBoolField(fields.talentDeferred, false) == true, -- 992
		talentVitality = math.max( -- 993
			0, -- 993
			intOf(fields.talentVitality or "0", 0) -- 993
		), -- 993
		talentReload = math.max( -- 994
			0, -- 994
			intOf(fields.talentReload or "0", 0) -- 994
		), -- 994
		talentGuard = math.max( -- 995
			0, -- 995
			intOf(fields.talentGuard or "0", 0) -- 995
		), -- 995
		talentCraft = math.max( -- 996
			0, -- 996
			intOf(fields.talentCraft or "0", 0) -- 996
		), -- 996
		props = parseListField(fields.props), -- 997
		playerX = intOf(fields.playerX or "-1", -1), -- 998
		playerY = intOf(fields.playerY or "0", 0), -- 999
		playerDepth = intOf(fields.playerDepth or "0", 0), -- 1000
		partnerX = fields.partnerX ~= nil and intOf(fields.partnerX, -1) or nil, -- 1001
		partnerY = fields.partnerY ~= nil and intOf(fields.partnerY, 0) or nil, -- 1002
		partnerDepth = fields.partnerDepth ~= nil and intOf(fields.partnerDepth, 0) or nil, -- 1003
		bracedShieldHp = math.max( -- 1004
			0, -- 1004
			intOf(fields.bracedShieldHp or "0", 0) -- 1004
		), -- 1004
		gateTick = math.max( -- 1005
			0, -- 1005
			intOf(fields.gateTick or "0", 0) -- 1005
		), -- 1005
		gateEnemies = parseGateEnemies(fields.gateEnemies), -- 1006
		gateInvuln = math.max( -- 1007
			0, -- 1007
			intOf(fields.gateInvuln or "0", 0) -- 1007
		), -- 1007
		gateFailCount = math.max( -- 1008
			0, -- 1008
			intOf(fields.gateFailCount or "0", 0) -- 1008
		), -- 1008
		gateNeedConfirm = parseBoolField(fields.gateNeedConfirm, false) == true, -- 1009
		hasBottle = parseBoolField(fields.hasBottle, false) == true, -- 1010
		villagePassed = parseBoolField(fields.villagePassed, false) == true, -- 1011
		savedAt = math.max( -- 1012
			0, -- 1012
			intOf(fields.savedAt or "0", 0) -- 1012
		), -- 1012
		playSeconds = math.max( -- 1013
			0, -- 1013
			intOf(fields.playSeconds or "0", 0) -- 1013
		) -- 1013
	} -- 1013
	if rawRoomKey ~= roomKey then -- 1013
		migrateLegacySessionPositions(rawRoomKey, state) -- 1016
	end -- 1016
	return {ok = true, status = "ok", reason = "ok", state = state} -- 1018
end -- 897
local function loadSessionAtPath(relFile, useBackups) -- 1133
	local target = absPath(relFile) -- 1134
	local tmp = target .. ".tmp" -- 1135
	local prev = prevPathFor(target, useBackups) -- 1136
	if not ops:exist(target) then -- 1136
		return readRecoveryFiles( -- 1138
			target, -- 1138
			tmp, -- 1138
			prev, -- 1138
			____exports.parseSession, -- 1138
			"无局中存档" -- 1138
		) -- 1138
	end -- 1138
	local parsed = ____exports.parseSession(loadText(target)) -- 1140
	if parsed.ok and parsed.state ~= nil then -- 1140
		if ops:exist(tmp) and sameContent(tmp, target) then -- 1140
			ops:remove(tmp) -- 1143
		end -- 1143
		return { -- 1145
			state = parsed.state, -- 1145
			status = "ok", -- 1145
			detail = "局中存档读取成功", -- 1145
			recovered = false, -- 1145
			backup = "" -- 1145
		} -- 1145
	end -- 1145
	if parsed.status == "corrupt" then -- 1145
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 1148
		if broken ~= "" and restoreFrom(tmp, target, false, ____exports.parseSession) then -- 1148
			local p = ____exports.parseSession(loadText(target)) -- 1150
			return { -- 1151
				state = p.state, -- 1151
				status = "ok", -- 1151
				detail = "原局中存档损坏，已用 .tmp 恢复", -- 1151
				recovered = true, -- 1151
				backup = broken -- 1151
			} -- 1151
		end -- 1151
		if broken ~= "" and restoreFrom(prev, target, true, ____exports.parseSession) then -- 1151
			local p = ____exports.parseSession(loadText(target)) -- 1154
			return { -- 1155
				state = p.state, -- 1155
				status = "ok", -- 1155
				detail = "原局中存档损坏，已用 .prev 恢复", -- 1155
				recovered = true, -- 1155
				backup = broken -- 1155
			} -- 1155
		end -- 1155
		return { -- 1157
			state = nil, -- 1157
			status = "corrupt", -- 1157
			detail = parsed.reason, -- 1157
			recovered = false, -- 1157
			backup = broken -- 1157
		} -- 1157
	end -- 1157
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 1159
	return { -- 1160
		state = nil, -- 1160
		status = "unsupported", -- 1160
		detail = parsed.reason, -- 1160
		recovered = false, -- 1160
		backup = backup -- 1160
	} -- 1160
end -- 1133
local function peekSlotSummary(slot) -- 1163
	local rel = ____exports.getSlotFile(slot) -- 1164
	local useBackups = usePortableBackupsForSession() -- 1165
	local target = absPath(rel) -- 1166
	local tmp = target .. ".tmp" -- 1167
	local prev = prevPathFor(target, useBackups) -- 1168
	local empty = { -- 1169
		id = slot, -- 1170
		exists = false, -- 1171
		status = "missing", -- 1172
		roomKey = "", -- 1173
		route = "", -- 1174
		hp = 0, -- 1175
		maxHp = 0, -- 1176
		savedAt = 0, -- 1177
		playSeconds = 0, -- 1178
		recovered = false -- 1179
	} -- 1179
	local candidates = {{path = target, rec = false}, {path = tmp, rec = true}, {path = prev, rec = true}} -- 1181
	local unreadableStatus = "missing" -- 1186
	local i = 0 -- 1187
	do -- 1187
		i = 0 -- 1188
		while i < #candidates do -- 1188
			do -- 1188
				local c = candidates[i + 1] -- 1189
				if not ops:exist(c.path) then -- 1189
					goto __continue208 -- 1191
				end -- 1191
				local parsed = ____exports.parseSession(loadText(c.path)) -- 1193
				if parsed.ok and parsed.state ~= nil then -- 1193
					return { -- 1195
						id = slot, -- 1196
						exists = true, -- 1197
						status = "ok", -- 1198
						roomKey = parsed.state.roomKey, -- 1199
						route = parsed.state.route, -- 1200
						hp = parsed.state.hp, -- 1201
						maxHp = parsed.state.maxHp, -- 1202
						savedAt = parsed.state.savedAt or 0, -- 1203
						playSeconds = parsed.state.playSeconds or 0, -- 1204
						recovered = c.rec -- 1205
					} -- 1205
				end -- 1205
				if unreadableStatus == "missing" then -- 1205
					unreadableStatus = parsed.status -- 1208
				end -- 1208
				if not c.rec and parsed.status == "unsupported" then -- 1208
					break -- 1209
				end -- 1209
			end -- 1209
			::__continue208:: -- 1209
			i = i + 1 -- 1188
		end -- 1188
	end -- 1188
	empty.status = unreadableStatus -- 1211
	return empty -- 1212
end -- 1163
function ____exports.hasSlotSave(slot) -- 1215
	return peekSlotSummary(slot).exists -- 1216
end -- 1215
function ____exports.loadSlot(slot) -- 1219
	return loadSessionAtPath( -- 1220
		____exports.getSlotFile(slot), -- 1220
		usePortableBackupsForSession() -- 1220
	) -- 1220
end -- 1219
function ____exports.saveSlot(slot, state) -- 1223
	if roomIndexByKey(state.roomKey) < 0 then -- 1223
		return false -- 1224
	end -- 1224
	return writeSaveFile( -- 1225
		absPath(____exports.getSlotFile(slot)), -- 1225
		____exports.formatSession(state), -- 1225
		usePortableBackupsForSession(), -- 1225
		____exports.parseSession -- 1225
	) -- 1225
end -- 1223
function ____exports.deleteSlot(slot) -- 1228
	return removeSaveFiles( -- 1229
		absPath(____exports.getSlotFile(slot)), -- 1229
		usePortableBackupsForSession() -- 1229
	) -- 1229
end -- 1228
function ____exports.listSaveSlots() -- 1232
	return { -- 1233
		peekSlotSummary("auto"), -- 1234
		peekSlotSummary(1), -- 1235
		peekSlotSummary(2), -- 1236
		peekSlotSummary(3) -- 1237
	} -- 1237
end -- 1232
function ____exports.hasAnySaveSlot() -- 1241
	return ____exports.hasSlotSave("auto") or ____exports.hasSlotSave(1) or ____exports.hasSlotSave(2) or ____exports.hasSlotSave(3) -- 1242
end -- 1241
function ____exports.hasSessionSave() -- 1245
	return ____exports.hasSlotSave("auto") -- 1246
end -- 1245
function ____exports.loadSession() -- 1249
	return ____exports.loadSlot("auto") -- 1250
end -- 1249
function ____exports.saveSession(state) -- 1253
	return ____exports.saveSlot("auto", state) -- 1254
end -- 1253
function ____exports.clearSession() -- 1257
	local target = absPath(____exports.getSlotFile("auto")) -- 1259
	local useBackups = usePortableBackupsForSession() -- 1260
	local files = {} -- 1261
	local needsBackup = false -- 1262
	for ____, path in ipairs({ -- 1263
		target, -- 1263
		target .. ".tmp", -- 1263
		prevPathFor(target, useBackups) -- 1263
	}) do -- 1263
		do -- 1263
			if not ops:exist(path) then -- 1263
				goto __continue224 -- 1264
			end -- 1264
			local text = ops:load(path) -- 1265
			if text == nil then -- 1265
				return false -- 1266
			end -- 1266
			local status = ____exports.parseSession(text).status -- 1267
			files[#files + 1] = {path = path, status = status} -- 1268
			if status ~= "ok" then -- 1268
				needsBackup = true -- 1269
			end -- 1269
		end -- 1269
		::__continue224:: -- 1269
	end -- 1269
	if needsBackup then -- 1269
		for ____, file in ipairs(files) do -- 1273
			local suffix = file.status == "ok" and ".reset" or "." .. file.status -- 1274
			if backupCorrupt(file.path, suffix, useBackups) == "" then -- 1274
				return false -- 1275
			end -- 1275
		end -- 1275
	end -- 1275
	return removeSaveFiles(target, useBackups) -- 1278
end -- 1257
return ____exports -- 1257