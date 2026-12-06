-- [ts]: save.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith -- 1
local __TS__StringCharAt = ____lualib.__TS__StringCharAt -- 1
local __TS__StringSubstring = ____lualib.__TS__StringSubstring -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayPush = ____lualib.__TS__ArrayPush -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local effectiveSaveFile, isManagedProfile, absPath, baseNameOf, ensureDir, prevPathFor, historyPathFor, readFields, intOf, formatSave, parseSave, normalize, sameContent, matchesText, backupCorrupt, copyVerified, preserveUnrecognizedFile, dirOf, rotateAutosaveHistory, writeSaveFile, ops, fault, customSaveFile, customSessionFile -- 1
local ____Dora = require("Dora") -- 23
local Content = ____Dora.Content -- 23
local ____rooms = require("Script.watch.rooms") -- 24
local roomIndexByKey = ____rooms.roomIndexByKey -- 24
local ____run = require("Script.watch.run") -- 25
local isMuseumPhase = ____run.isMuseumPhase -- 25
function effectiveSaveFile() -- 115
	if customSaveFile ~= "" then -- 115
		return customSaveFile -- 117
	end -- 117
	return ____exports.PROFILE_FILE -- 119
end -- 119
function isManagedProfile() -- 123
	return customSaveFile == "" -- 124
end -- 124
function absPath(path) -- 128
	if #path > 0 and (string.sub(path, 1, 1) == "/" or string.sub(path, 1, 1) == "\\") then -- 128
		return path -- 130
	end -- 130
	if #path >= 2 and string.sub(path, 2, 2) == ":" then -- 130
		return path -- 133
	end -- 133
	local base = Content.writablePath -- 135
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 136
	local norm = sep == "\\" and table.concat( -- 137
		__TS__StringSplit(path, "/"), -- 137
		"\\" -- 137
	) or path -- 137
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 138
	return (trimmed .. sep) .. norm -- 139
end -- 139
function baseNameOf(path) -- 142
	local i = #path - 1 -- 143
	do -- 143
		while i >= 0 do -- 143
			local ch = __TS__StringCharAt(path, i) -- 145
			if ch == "/" or ch == "\\" then -- 145
				return __TS__StringSubstring(path, i + 1) -- 147
			end -- 147
			i = i - 1 -- 144
		end -- 144
	end -- 144
	return path -- 150
end -- 150
function ensureDir(dir) -- 153
	if dir ~= "" and not ops:isdir(dir) then -- 153
		ops:mkdir(dir) -- 155
	end -- 155
end -- 155
function prevPathFor(target, useBackupsDir) -- 159
	if useBackupsDir then -- 159
		return absPath(((____exports.BACKUP_DIR .. "/") .. baseNameOf(target)) .. ".prev") -- 161
	end -- 161
	return target .. ".prev" -- 163
end -- 163
function historyPathFor(target, generation) -- 167
	return absPath((((____exports.BACKUP_DIR .. "/") .. baseNameOf(target)) .. ".") .. tostring(generation)) -- 168
end -- 168
function ____exports.savePath() -- 411
	return absPath(effectiveSaveFile()) -- 412
end -- 411
function ____exports.emptySave() -- 415
	return { -- 416
		childCleared = false, -- 417
		soldierCleared = false, -- 418
		artifactOwned = false, -- 419
		museumPhase = "locked", -- 420
		museumSeen = false -- 421
	} -- 421
end -- 415
function readFields(text) -- 426
	local fields = {} -- 427
	for ____, line in ipairs(__TS__StringSplit( -- 428
		normalize(text), -- 428
		"\n" -- 428
	)) do -- 428
		do -- 428
			local separator = (string.find(line, "=", nil, true) or 0) - 1 -- 429
			if separator <= 0 then -- 429
				goto __continue79 -- 430
			end -- 430
			local key = __TS__StringSubstring(line, 0, separator) -- 431
			if fields[key] == nil then -- 431
				fields[key] = __TS__StringSubstring(line, separator + 1) -- 432
			end -- 432
		end -- 432
		::__continue79:: -- 432
	end -- 432
	return fields -- 434
end -- 434
function intOf(text, fallback) -- 437
	if #text == 0 then -- 437
		return fallback -- 439
	end -- 439
	local i = 0 -- 441
	local sign = 1 -- 442
	if string.sub(text, 1, 1) == "-" then -- 442
		sign = -1 -- 444
		i = 1 -- 445
	end -- 445
	local n = 0 -- 447
	local digits = 0 -- 448
	do -- 448
		while i < #text do -- 448
			local c = __TS__StringCharCodeAt(text, i) -- 450
			if c < 48 or c > 57 then -- 450
				return fallback -- 452
			end -- 452
			n = n * 10 + (c - 48) -- 454
			digits = digits + 1 -- 455
			i = i + 1 -- 449
		end -- 449
	end -- 449
	if digits == 0 then -- 449
		return fallback -- 458
	end -- 458
	return sign * n -- 460
end -- 460
function formatSave(state) -- 463
	return table.concat( -- 464
		{ -- 464
			"version=" .. tostring(____exports.PROFILE_VERSION), -- 465
			"childCleared=" .. (state.childCleared and "true" or "false"), -- 466
			"soldierCleared=" .. (state.soldierCleared and "true" or "false"), -- 467
			"artifactOwned=" .. (state.artifactOwned and "true" or "false"), -- 468
			"museumPhase=" .. state.museumPhase, -- 469
			"museumSeen=" .. (state.museumSeen and "true" or "false"), -- 470
			"" -- 471
		}, -- 471
		"\n" -- 472
	) -- 472
end -- 472
function parseSave(text) -- 486
	local bad = { -- 487
		ok = false, -- 487
		status = "corrupt", -- 487
		reason = "", -- 487
		state = ____exports.emptySave() -- 487
	} -- 487
	if #text == 0 then -- 487
		bad.reason = "档案为空" -- 489
		return bad -- 490
	end -- 490
	local fields = readFields(text) -- 492
	local versionText = fields.version -- 493
	if versionText == nil then -- 493
		bad.reason = "缺少 version 行" -- 495
		return bad -- 496
	end -- 496
	local version = intOf(versionText, -1) -- 498
	if version < 0 then -- 498
		bad.reason = "version 不是十进制整数" -- 500
		return bad -- 501
	end -- 501
	if version > ____exports.PROFILE_VERSION then -- 501
		return { -- 504
			ok = false, -- 505
			status = "unsupported", -- 505
			reason = (("版本 " .. tostring(version)) .. " 高于 ") .. tostring(____exports.PROFILE_VERSION), -- 506
			state = ____exports.emptySave() -- 506
		} -- 506
	end -- 506
	if version < 1 then -- 506
		bad.reason = "version 非法 " .. tostring(version) -- 510
		return bad -- 511
	end -- 511
	local boolKeys = {"childCleared", "soldierCleared", "artifactOwned", "museumSeen"} -- 514
	local bools = {} -- 515
	local i = 0 -- 516
	do -- 516
		i = 0 -- 517
		while i < #boolKeys do -- 517
			local value = fields[boolKeys[i + 1]] -- 518
			if value == nil then -- 518
				bad.reason = "缺少字段 " .. boolKeys[i + 1] -- 520
				return bad -- 521
			end -- 521
			if value ~= "true" and value ~= "false" then -- 521
				bad.reason = ("字段 " .. boolKeys[i + 1]) .. " 不是布尔值" -- 524
				return bad -- 525
			end -- 525
			bools[#bools + 1] = value == "true" -- 527
			i = i + 1 -- 517
		end -- 517
	end -- 517
	local phase = fields.museumPhase -- 529
	if phase == nil then -- 529
		bad.reason = "缺少字段 museumPhase" -- 531
		return bad -- 532
	end -- 532
	if not isMuseumPhase(phase) then -- 532
		bad.reason = "museumPhase 不在枚举内" -- 535
		return bad -- 536
	end -- 536
	return { -- 538
		ok = true, -- 539
		status = "ok", -- 540
		reason = version == ____exports.PROFILE_VERSION and "版本 " .. tostring(version) or ("已从版本 " .. tostring(version)) .. " 迁移", -- 541
		state = { -- 542
			childCleared = bools[1], -- 543
			soldierCleared = bools[2], -- 544
			artifactOwned = bools[3], -- 545
			museumPhase = phase, -- 546
			museumSeen = bools[4] -- 547
		} -- 547
	} -- 547
end -- 547
function normalize(text) -- 552
	return table.concat( -- 553
		__TS__StringSplit( -- 553
			table.concat( -- 553
				__TS__StringSplit(text, "\r\n"), -- 553
				"\n" -- 553
			), -- 553
			"\r" -- 553
		), -- 553
		"\n" -- 553
	) -- 553
end -- 553
function sameContent(a, b) -- 557
	local text = ops:load(a) -- 558
	return text ~= nil and matchesText(b, text) -- 559
end -- 559
function matchesText(path, expected) -- 562
	local actual = ops:load(path) -- 563
	return actual ~= nil and normalize(actual) == normalize(expected) -- 564
end -- 564
function backupCorrupt(target, suffix, useBackupsDir) -- 568
	local original = ops:load(target) -- 569
	if original == nil then -- 569
		return "" -- 570
	end -- 570
	local prefix = useBackupsDir and absPath("backups/" .. baseNameOf(target)) or target -- 571
	do -- 571
		local n = 1 -- 572
		while n <= 9999 do -- 572
			local candidate = (prefix .. suffix) .. (n == 1 and "" or "." .. tostring(n)) -- 573
			if not ops:exist(candidate) then -- 573
				ensureDir(dirOf(candidate)) -- 575
				return ops:copy(target, candidate) and ops:load(candidate) == original and candidate or "" -- 576
			end -- 576
			if ops:load(candidate) == original then -- 576
				return candidate -- 578
			end -- 578
			n = n + 1 -- 572
		end -- 572
	end -- 572
	return "" -- 580
end -- 580
function copyVerified(from, to) -- 595
	return ops:copy(from, to) and sameContent(from, to) -- 596
end -- 596
function preserveUnrecognizedFile(path, parse, useBackups) -- 600
	if not ops:exist(path) then -- 600
		return true -- 601
	end -- 601
	local text = ops:load(path) -- 602
	if text == nil then -- 602
		return false -- 603
	end -- 603
	local status = parse(text).status -- 604
	if status == "ok" then -- 604
		return true -- 605
	end -- 605
	local suffix = status == "unsupported" and ".unsupported" or ".corrupt" -- 606
	return backupCorrupt(path, suffix, useBackups) ~= "" -- 607
end -- 607
function dirOf(path) -- 735
	local i = #path - 1 -- 736
	do -- 736
		while i >= 0 do -- 736
			local ch = __TS__StringCharAt(path, i) -- 738
			if ch == "/" or ch == "\\" then -- 738
				return __TS__StringSubstring(path, 0, i) -- 740
			end -- 740
			i = i - 1 -- 737
		end -- 737
	end -- 737
	return "" -- 743
end -- 743
--- 写入档案：写 `.tmp` → 校验 → 备份旧档到 `.prev`（校验成功才继续）→ 覆盖目标 → 回读校验。
-- 失败语义：
--   - 备份失败：不覆盖目标，清掉本次 `.tmp`（旧档完好），返回 false；
--   - 覆盖失败：尝试从 `.prev` 回滚；`.tmp` 保留为最新候选，返回 false；
--   - 校验失败：用 `.prev` 回滚；回滚失败则保留 `.tmp`，返回 false。
-- 未知版本原件（按路径保护）拒绝写入。
function ____exports.saveSave(state) -- 754
	return writeSaveFile( -- 755
		____exports.savePath(), -- 755
		formatSave(state), -- 755
		isManagedProfile(), -- 755
		parseSave, -- 755
		fault, -- 755
		false -- 755
	) -- 755
end -- 754
function rotateAutosaveHistory(target) -- 762
	local generation = ____exports.AUTOSAVE_HISTORY -- 763
	if ops:exist(historyPathFor(target, generation)) then -- 763
		ops:remove(historyPathFor(target, generation)) -- 764
	end -- 764
	do -- 764
		generation = ____exports.AUTOSAVE_HISTORY - 1 -- 765
		while generation >= 1 do -- 765
			do -- 765
				local from = historyPathFor(target, generation) -- 766
				if not ops:exist(from) then -- 766
					goto __continue152 -- 767
				end -- 767
				local to = historyPathFor(target, generation + 1) -- 768
				if not copyVerified(from, to) then -- 768
					goto __continue152 -- 769
				end -- 769
				ops:remove(from) -- 770
			end -- 770
			::__continue152:: -- 770
			generation = generation - 1 -- 765
		end -- 765
	end -- 765
	local prev = prevPathFor(target, true) -- 772
	if ops:exist(prev) then -- 772
		ensureDir(absPath(____exports.BACKUP_DIR)) -- 774
		if copyVerified( -- 774
			prev, -- 775
			historyPathFor(target, 1) -- 775
		) then -- 775
			ops:remove(prev) -- 777
		end -- 777
	end -- 777
end -- 777
function writeSaveFile(target, text, useBackups, parse, failure, keepHistory) -- 782
	if failure == nil then -- 782
		failure = "" -- 784
	end -- 784
	if keepHistory == nil then -- 784
		keepHistory = false -- 784
	end -- 784
	if failure == "write" then -- 784
		return false -- 786
	end -- 786
	ensureDir(dirOf(target)) -- 787
	local tmp = target .. ".tmp" -- 788
	local prev = prevPathFor(target, useBackups) -- 789
	local status = "missing" -- 790
	if ops:exist(target) then -- 790
		local original = ops:load(target) -- 792
		if original == nil then -- 792
			return false -- 793
		end -- 793
		status = parse(original).status -- 794
		if status == "unsupported" then -- 794
			return false -- 795
		end -- 795
		if status == "corrupt" and backupCorrupt(target, ".corrupt", useBackups) == "" then -- 795
			return false -- 796
		end -- 796
	end -- 796
	if status ~= "ok" and ops:exist(tmp) then -- 796
		local candidate = ops:load(tmp) -- 801
		if candidate == nil then -- 801
			return false -- 802
		end -- 802
		local candidateStatus = parse(candidate).status -- 803
		if candidateStatus == "unsupported" then -- 803
			return false -- 804
		end -- 804
		if candidateStatus == "ok" then -- 804
			if not copyVerified(tmp, target) then -- 804
				return false -- 806
			end -- 806
			status = "ok" -- 807
		end -- 807
	end -- 807
	if not preserveUnrecognizedFile(tmp, parse, useBackups) or status == "ok" and not preserveUnrecognizedFile(prev, parse, useBackups) then -- 807
		return false -- 812
	end -- 812
	if not ops:save(tmp, text) or not matchesText(tmp, text) then -- 812
		ops:remove(tmp) -- 814
		return false -- 815
	end -- 815
	if status == "ok" then -- 815
		ensureDir(dirOf(prev)) -- 818
		if not copyVerified(target, prev) then -- 818
			ops:remove(tmp) -- 820
			return false -- 821
		end -- 821
	end -- 821
	if failure == "replace" or not ops:copy(tmp, target) then -- 821
		if status == "ok" and not sameContent(target, prev) then -- 821
			copyVerified(prev, target) -- 825
		end -- 825
		return false -- 826
	end -- 826
	if failure == "verify" or not matchesText(target, text) then -- 826
		if status == "ok" and copyVerified(prev, target) then -- 826
			ops:remove(tmp) -- 829
		end -- 829
		return false -- 830
	end -- 830
	ops:remove(tmp) -- 832
	if keepHistory and useBackups then -- 832
		rotateAutosaveHistory(target) -- 834
	end -- 834
	return true -- 836
end -- 836
--- 当前写出的档案 schema 版本；新增可选字段保持 version=1（可平滑回退旧版），破坏性变更才递增并走 migrate* 升级。
____exports.PROFILE_VERSION = 1 -- 28
____exports.SESSION_VERSION = 1 -- 29
---
-- @deprecated 兼容旧脚本；等同 PROFILE_VERSION。
____exports.SAVE_VERSION = ____exports.PROFILE_VERSION -- 31
--- 旧版布局（只读迁移源，不再写入）。
____exports.SAVE_DIR = "watch-save" -- 34
____exports.SAVE_FILE = "watch-save/archive.txt" -- 35
____exports.LEGACY_SESSION_FILE = "watch-save/session.txt" -- 36
____exports.LEGACY_SETTINGS_FILE = "watch-save/controls.txt" -- 37
--- 三端统一布局。
____exports.PROFILE_FILE = "profile.sav" -- 40
____exports.AUTOSAVE_FILE = "autosave.sav" -- 41
---
-- @deprecated 兼容旧脚本；等同 PROFILE_FILE。
____exports.PORTABLE_PROFILE_FILE = ____exports.PROFILE_FILE -- 43
---
-- @deprecated 兼容旧脚本；等同 AUTOSAVE_FILE。
____exports.PORTABLE_AUTOSAVE_FILE = ____exports.AUTOSAVE_FILE -- 45
____exports.BACKUP_DIR = "backups" -- 46
____exports.SAVE_SLOT_COUNT = 3 -- 47
--- 自动档额外保留的历史代数（backups/autosave.sav.1..N）。
____exports.AUTOSAVE_HISTORY = 3 -- 49
local contentOps = { -- 86
	exist = function(____, path) return Content:exist(path) end, -- 87
	load = function(____, path) return Content:load(path) end, -- 88
	save = function(____, path, text) return Content:save(path, text) end, -- 89
	copy = function(____, from, to) return Content:copy(from, to) end, -- 90
	remove = function(____, path) return Content:remove(path) end, -- 91
	isdir = function(____, path) return Content:isdir(path) end, -- 92
	mkdir = function(____, path) return Content:mkdir(path) end -- 93
} -- 93
ops = contentOps -- 96
--- 测试注入文件操作层；传 undefined 恢复引擎默认。正式入口不调用。
function ____exports.setFileOpsForTest(next) -- 99
	ops = next == nil and contentOps or next -- 100
end -- 99
fault = "" -- 105
function ____exports.setSaveFault(value) -- 107
	fault = value -- 108
end -- 107
customSaveFile = "" -- 111
--- 跨 Play 实例的待落盘档案：携带目标路径，切换档案后不会写错档。
local pending = nil -- 113
local function legacyImportSpecs() -- 184
	local specs = {{legacy = ____exports.SAVE_FILE, canonical = ____exports.PROFILE_FILE, hasPrev = true, progress = true}, {legacy = ____exports.LEGACY_SESSION_FILE, canonical = ____exports.AUTOSAVE_FILE, hasPrev = true, progress = true}, {legacy = ____exports.LEGACY_SETTINGS_FILE, canonical = "settings.ini", hasPrev = false, progress = false}} -- 185
	local slot = 1 -- 190
	do -- 190
		while slot <= ____exports.SAVE_SLOT_COUNT do -- 190
			specs[#specs + 1] = { -- 192
				legacy = ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav", -- 193
				canonical = ("slots/slot_" .. tostring(slot)) .. ".sav", -- 194
				hasPrev = true, -- 195
				progress = true -- 196
			} -- 196
			slot = slot + 1 -- 191
		end -- 191
	end -- 191
	return specs -- 199
end -- 184
local function fileHasData(path, progress) -- 202
	if not ops:exist(path) or ops:isdir(path) then -- 202
		return false -- 204
	end -- 204
	if progress then -- 204
		return true -- 207
	end -- 207
	local raw = ops:load(path) -- 209
	if raw == nil then -- 209
		return false -- 211
	end -- 211
	local text = normalize(raw) -- 213
	local i = 0 -- 214
	do -- 214
		while i < #text do -- 214
			local ch = __TS__StringCharAt(text, i) -- 216
			if ch ~= " " and ch ~= "\n" and ch ~= "\r" and ch ~= "\t" then -- 216
				return true -- 218
			end -- 218
			i = i + 1 -- 215
		end -- 215
	end -- 215
	return false -- 221
end -- 202
local function legacyImportDone(canonicalRel) -- 224
	local marker = absPath(((____exports.BACKUP_DIR .. "/") .. baseNameOf(canonicalRel)) .. ".legacy-imported") -- 225
	return ops:exist(marker) and ops:load(marker) == "done" -- 226
end -- 224
--- 把一个旧布局文件（主件/临时件/上一版）复制到统一布局。
-- 只在目标尚未被统一布局占用时写入；复制后回读一致才算成功。
-- 旧件缺失或目标已被占用都属正常，不视为失败。
local function migrateLegacyFile(spec) -- 234
	if legacyImportDone(spec.canonical) then -- 234
		return true -- 236
	end -- 236
	local dest = absPath(spec.canonical) -- 238
	local destTmp = dest .. ".tmp" -- 239
	local destPrev = prevPathFor(dest, true) -- 240
	local legacyMain = absPath(spec.legacy) -- 241
	local legacyTmp = legacyMain .. ".tmp" -- 242
	local legacyPrev = legacyMain .. ".prev" -- 243
	local pendingRecovery = not fileHasData(dest, spec.progress) and (fileHasData(destTmp, spec.progress) or fileHasData(destPrev, spec.progress)) -- 245
	local ____pairs = {{src = legacyMain, dst = dest, isMain = true}, {src = legacyTmp, dst = destTmp, isMain = false}} -- 247
	if spec.hasPrev then -- 247
		____pairs[#____pairs + 1] = {src = legacyPrev, dst = destPrev, isMain = false} -- 252
	end -- 252
	local found = false -- 254
	local i = 0 -- 255
	do -- 255
		i = 0 -- 256
		while i < #____pairs do -- 256
			do -- 256
				local pair = ____pairs[i + 1] -- 257
				if not fileHasData(pair.src, spec.progress) then -- 257
					goto __continue41 -- 259
				end -- 259
				found = true -- 261
				if pendingRecovery and pair.isMain then -- 261
					goto __continue41 -- 263
				end -- 263
				if fileHasData(pair.dst, spec.progress) then -- 263
					goto __continue41 -- 266
				end -- 266
				ensureDir(dirOf(pair.dst)) -- 268
				local original = ops:load(pair.src) -- 269
				if original == nil then -- 269
					return false -- 271
				end -- 271
				local stage = pair.dst .. ".importing" -- 273
				if not ops:copy(pair.src, stage) or ops:load(stage) ~= original then -- 273
					ops:remove(stage) -- 275
					return false -- 276
				end -- 276
				if not ops:copy(stage, pair.dst) or ops:load(pair.dst) ~= original then -- 276
					ops:remove(stage) -- 279
					ops:remove(pair.dst) -- 280
					return false -- 281
				end -- 281
				ops:remove(stage) -- 283
			end -- 283
			::__continue41:: -- 283
			i = i + 1 -- 256
		end -- 256
	end -- 256
	if not found then -- 256
		return true -- 286
	end -- 286
	ensureDir(absPath(____exports.BACKUP_DIR)) -- 288
	return ops:save( -- 289
		absPath(((____exports.BACKUP_DIR .. "/") .. baseNameOf(spec.canonical)) .. ".legacy-imported"), -- 289
		"done" -- 289
	) -- 289
end -- 234
local layoutReadyRoot = "" -- 292
--- 启动时调用一次：建备份目录并把旧版 watch-save/ 进度迁移到统一布局（切目录或失败时自动重试）。
function ____exports.ensureSaveLayout() -- 295
	if customSaveFile ~= "" or customSessionFile ~= "" then -- 295
		return -- 297
	end -- 297
	local root = Content.writablePath -- 299
	if layoutReadyRoot == root then -- 299
		return -- 301
	end -- 301
	layoutReadyRoot = root -- 303
	ensureDir(absPath(____exports.BACKUP_DIR)) -- 304
	local specs = legacyImportSpecs() -- 305
	local i = 0 -- 306
	do -- 306
		i = 0 -- 307
		while i < #specs do -- 307
			migrateLegacyFile(specs[i + 1]) -- 309
			i = i + 1 -- 307
		end -- 307
	end -- 307
end -- 295
--- 只给回归脚本用：强制再跑一次旧布局迁移。
function ____exports.migrateLegacyLayoutForTest() -- 314
	layoutReadyRoot = "" -- 315
	____exports.ensureSaveLayout() -- 316
end -- 314
--- 旧布局是否尚未迁移完成（迁移标记存在后不再复活玩家已删除的旧档）。
local function legacyFallbackEnabled(canonicalRel) -- 320
	return customSaveFile == "" and customSessionFile == "" and not legacyImportDone(canonicalRel) -- 321
end -- 320
--- 旧布局候选恢复件（仅在迁移标记缺失且本次会话无法写入统一布局时启用）。
local function legacyRecoveryCandidates(legacyRel, hasPrev, canonicalRel) -- 325
	if not legacyFallbackEnabled(canonicalRel) then -- 325
		return {} -- 327
	end -- 327
	local base = absPath(legacyRel) -- 329
	local out = {} -- 330
	if ops:exist(base) then -- 330
		out[#out + 1] = base -- 332
	end -- 332
	if ops:exist(base .. ".tmp") then -- 332
		out[#out + 1] = base .. ".tmp" -- 335
	end -- 335
	if hasPrev and ops:exist(base .. ".prev") then -- 335
		out[#out + 1] = base .. ".prev" -- 338
	end -- 338
	return out -- 340
end -- 325
--- 写权限探测：在可写根目录写一个小探针文件再回读删除。
-- Android / Web 没有发布引导脚本，靠这一探针在标题页尽早暴露只读或磁盘写满。
function ____exports.probeSaveStorage() -- 347
	local probe = absPath(".save-rw-probe.tmp") -- 348
	do -- 348
		local function ____catch() -- 348
			return true, false -- 357
		end -- 357
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 357
			if not ops:save(probe, "ok") then -- 357
				return true, false -- 351
			end -- 351
			local ok = ops:load(probe) == "ok" -- 353
			ops:remove(probe) -- 354
			return true, ok -- 355
		end) -- 355
		if not ____try then -- 355
			____hasReturned, ____returnValue = ____catch() -- 355
		end -- 355
		if ____hasReturned then -- 355
			return ____returnValue -- 349
		end -- 349
	end -- 349
end -- 347
--- 存档根目录（给菜单/诊断显示用）。
function ____exports.saveRootPath() -- 362
	return Content.writablePath -- 363
end -- 362
--- 测试用：切到隔离档案文件；传空则回正式档案。写入时始终检查目标的实际版本。
function ____exports.setSaveFile(path) -- 367
	customSaveFile = path -- 368
end -- 367
--- 登记一份待落盘档案（同拍切房、写失败都由调用方重新登记）。
function ____exports.markProfilePending(state) -- 372
	pending = { -- 373
		state = state, -- 373
		file = effectiveSaveFile() -- 373
	} -- 373
end -- 372
function ____exports.profilePending() -- 376
	return pending ~= nil -- 377
end -- 376
--- 待落盘档案是否属于当前档案路径（切档后不应写错目标）。
function ____exports.pendingMatchesCurrent() -- 381
	return pending ~= nil and pending.file == effectiveSaveFile() -- 382
end -- 381
--- 把登记的档案落盘；成功才清登记，失败保留等下一帧重试。
-- 登记属于别的档案路径时不写、返回 false（调用方应显式丢弃或先切回）。
function ____exports.flushProfile() -- 389
	if pending == nil then -- 389
		return true -- 391
	end -- 391
	if pending.file ~= effectiveSaveFile() then -- 391
		return false -- 394
	end -- 394
	if not ____exports.saveSave(pending.state) then -- 394
		return false -- 397
	end -- 397
	pending = nil -- 399
	return true -- 400
end -- 389
function ____exports.clearProfilePending() -- 403
	pending = nil -- 404
end -- 403
function ____exports.getSaveFile() -- 407
	return effectiveSaveFile() -- 408
end -- 407
--- 读文本；读不到按空串处理（解析会判 corrupt）。
local function loadText(path) -- 584
	local text = ops:load(path) -- 585
	if text == nil then -- 585
		return "" -- 587
	end -- 587
	return text -- 589
end -- 584
local function restoreFrom(candidate, target, keepCandidate, parse) -- 610
	if not ops:exist(candidate) or parse(loadText(candidate)).status ~= "ok" then -- 610
		return false -- 611
	end -- 611
	ensureDir(dirOf(target)) -- 612
	if not copyVerified(candidate, target) then -- 612
		return false -- 613
	end -- 613
	if not keepCandidate then -- 613
		ops:remove(candidate) -- 614
	end -- 614
	return true -- 615
end -- 610
--- 主件缺失时仍可读取有效恢复件；只有主件确实重建成功才报告已修复。
local function readRecoveryFiles(target, candidates, parse, missingDetail) -- 627
	local status = "missing" -- 631
	local detail = missingDetail -- 632
	for ____, path in ipairs(candidates) do -- 633
		do -- 633
			if not ops:exist(path) then -- 633
				goto __continue124 -- 634
			end -- 634
			local parsed = parse(loadText(path)) -- 635
			if parsed.ok and parsed.state ~= nil then -- 635
				ensureDir(dirOf(target)) -- 637
				local restored = copyVerified(path, target) -- 638
				if restored and path == target .. ".tmp" then -- 638
					ops:remove(path) -- 640
				end -- 640
				detail = restored and "已从恢复文件重建主存档" or "已读取恢复文件，未能重建主存档" -- 641
				return { -- 642
					state = parsed.state, -- 642
					status = "ok", -- 642
					detail = detail, -- 642
					recovered = restored, -- 642
					backup = "" -- 642
				} -- 642
			end -- 642
			if status == "missing" then -- 642
				status = parsed.status -- 645
				detail = parsed.reason -- 646
			end -- 646
		end -- 646
		::__continue124:: -- 646
	end -- 646
	return { -- 649
		state = nil, -- 649
		status = status, -- 649
		detail = detail, -- 649
		recovered = false, -- 649
		backup = "" -- 649
	} -- 649
end -- 627
--- 恢复候选的展示名（写进提示文案便于玩家与客服定位）。
local function recoveryLabel(candidate) -- 653
	if __TS__StringEndsWith(candidate, ".tmp") then -- 653
		return ".tmp" -- 654
	end -- 654
	if __TS__StringEndsWith(candidate, ".prev") then -- 654
		return ".prev" -- 655
	end -- 655
	local tail = __TS__StringCharAt(candidate, #candidate - 1) -- 656
	if (string.find(candidate, ".", nil, true) or 0) - 1 >= 0 and tail >= "0" and tail <= "9" then -- 656
		return "自动档历史备份" -- 657
	end -- 657
	return "旧版布局文件" -- 658
end -- 653
--- 读取档案。
-- 自愈顺序：
--   目标缺失 → 完整 `.tmp` → 完整 `.prev` → 旧版 watch-save/ 迁移候选；
--   目标损坏 → 同上。
-- 损坏/未知版本先派生备份；普通写档按原件版本判断能否覆盖。
function ____exports.loadSave() -- 668
	____exports.ensureSaveLayout() -- 669
	local target = absPath(effectiveSaveFile()) -- 670
	local useBackups = isManagedProfile() -- 671
	local tmp = target .. ".tmp" -- 672
	local prev = prevPathFor(target, useBackups) -- 673
	local legacy = isManagedProfile() and legacyRecoveryCandidates(____exports.SAVE_FILE, true, ____exports.PROFILE_FILE) or ({}) -- 674
	local recoveryCandidates = __TS__ArrayConcat({tmp, prev}, legacy) -- 675
	if not ops:exist(target) then -- 675
		local result = readRecoveryFiles(target, recoveryCandidates, parseSave, "无档案，按新档起局") -- 677
		local action = result.status == "ok" and "keep" or (result.status == "missing" and "none" or "reset") -- 678
		return __TS__ObjectAssign( -- 679
			{}, -- 679
			result, -- 679
			{ -- 679
				state = result.state or ____exports.emptySave(), -- 679
				action = action -- 679
			} -- 679
		) -- 679
	end -- 679
	local text = ops:load(target) -- 682
	local parsed = parseSave(text == nil and "" or text) -- 683
	if parsed.ok then -- 683
		if ops:exist(tmp) and sameContent(tmp, target) then -- 683
			ops:remove(tmp) -- 687
		end -- 687
		return { -- 689
			state = parsed.state, -- 690
			status = "ok", -- 690
			detail = parsed.reason, -- 691
			recovered = false, -- 692
			backup = "", -- 692
			action = "keep" -- 692
		} -- 692
	end -- 692
	if parsed.status == "corrupt" then -- 692
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 697
		if broken ~= "" then -- 697
			for ____, candidate in ipairs(recoveryCandidates) do -- 699
				do -- 699
					if not ops:exist(candidate) then -- 699
						goto __continue140 -- 701
					end -- 701
					local consume = candidate == tmp -- 703
					if not restoreFrom(candidate, target, not consume, parseSave) then -- 703
						goto __continue140 -- 705
					end -- 705
					return { -- 707
						state = parseSave(loadText(target)).state, -- 708
						status = "ok", -- 709
						detail = (((("原档损坏（" .. parsed.reason) .. "），已用") .. recoveryLabel(candidate)) .. " 恢复，损坏件备份为 ") .. broken, -- 710
						recovered = true, -- 712
						backup = broken, -- 712
						action = "keep" -- 712
					} -- 712
				end -- 712
				::__continue140:: -- 712
			end -- 712
		end -- 712
		return { -- 717
			state = ____exports.emptySave(), -- 718
			status = "corrupt", -- 718
			detail = (("档案损坏（" .. parsed.reason) .. "），原件保留") .. (broken ~= "" and "，损坏件备份为 " .. broken or "，备份失败（原件未动）"), -- 719
			recovered = false, -- 721
			backup = broken, -- 721
			action = "reset" -- 721
		} -- 721
	end -- 721
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 725
	return { -- 726
		state = ____exports.emptySave(), -- 727
		status = "unsupported", -- 727
		detail = (("档案版本不支持（" .. parsed.reason) .. "），原件保留") .. (backup ~= "" and "：" .. backup or "，备份失败（原件未动）"), -- 728
		recovered = false, -- 730
		backup = backup, -- 730
		action = "reset" -- 730
	} -- 730
end -- 668
--- 先清理可复活进度的候选件（含自动档历史代），失败时保留当前主文件供重试。
local function removeSaveFiles(target, useBackups, includeHistory) -- 840
	if includeHistory == nil then -- 840
		includeHistory = false -- 840
	end -- 840
	local paths = {prevPathFor(target, useBackups)} -- 841
	if includeHistory and useBackups then -- 841
		local generation = 1 -- 843
		do -- 843
			while generation <= ____exports.AUTOSAVE_HISTORY do -- 843
				paths[#paths + 1] = historyPathFor(target, generation) -- 845
				generation = generation + 1 -- 844
			end -- 844
		end -- 844
	end -- 844
	__TS__ArrayPush(paths, target .. ".tmp", target) -- 848
	for ____, path in ipairs(paths) do -- 849
		if ops:exist(path) and not ops:remove(path) then -- 849
			return false -- 850
		end -- 850
	end -- 850
	return true -- 852
end -- 840
--- 恢复策略（给前端「档案损坏/版本不支持」页用）：把原件隔离到派生备份后删除。
-- 只有备份复制成功、内容与原件一致，才删除目标和可恢复候选。
function ____exports.resetSave() -- 859
	local target = absPath(effectiveSaveFile()) -- 860
	local useBackups = isManagedProfile() -- 861
	local files = __TS__ArrayFilter( -- 862
		{ -- 862
			target, -- 862
			target .. ".tmp", -- 862
			prevPathFor(target, useBackups) -- 862
		}, -- 862
		function(____, path) return ops:exist(path) end -- 862
	) -- 862
	if #files == 0 then -- 862
		return false -- 863
	end -- 863
	for ____, path in ipairs(files) do -- 864
		if backupCorrupt(path, ".reset", useBackups) == "" then -- 864
			return false -- 865
		end -- 865
	end -- 865
	if not removeSaveFiles(target, useBackups) then -- 865
		return false -- 867
	end -- 867
	if ____exports.pendingMatchesCurrent() then -- 867
		____exports.clearProfilePending() -- 868
	end -- 868
	return true -- 869
end -- 859
--- 档案内容签名：用于「正式通关是否变化」的幂等判断。
function ____exports.saveSignature(state) -- 873
	return table.concat({ -- 874
		state.childCleared and "1" or "0", -- 875
		state.soldierCleared and "1" or "0", -- 876
		state.artifactOwned and "1" or "0", -- 877
		state.museumPhase, -- 878
		state.museumSeen and "1" or "0" -- 879
	}, "|") -- 879
end -- 873
---
-- @deprecated 旧版局中档路径；仅作迁移源。
____exports.SESSION_FILE = ____exports.LEGACY_SESSION_FILE -- 888
customSessionFile = "" -- 984
local function effectiveSessionFile() -- 986
	if customSessionFile ~= "" then -- 986
		return customSessionFile -- 988
	end -- 988
	return ____exports.AUTOSAVE_FILE -- 990
end -- 986
--- 正式自动档（非测试隔离路径）才使用 backups/、历史代与旧布局迁移。
local function isManagedSession() -- 994
	return customSessionFile == "" -- 995
end -- 994
function ____exports.getSlotFile(slot) -- 998
	if slot == "auto" then -- 998
		return effectiveSessionFile() -- 1000
	end -- 1000
	if customSessionFile ~= "" then -- 1000
		return (customSessionFile .. ".slot") .. tostring(slot) -- 1003
	end -- 1003
	return ("slots/slot_" .. tostring(slot)) .. ".sav" -- 1005
end -- 998
function ____exports.setSessionFile(path) -- 1008
	customSessionFile = path -- 1009
end -- 1008
function ____exports.getSessionFile() -- 1012
	return effectiveSessionFile() -- 1013
end -- 1012
function ____exports.nowUnixSeconds() -- 1016
	local g = _G -- 1017
	local ____temp_0 -- 1018
	if g.os ~= nil then -- 1018
		____temp_0 = g.os.time -- 1018
	else -- 1018
		____temp_0 = nil -- 1018
	end -- 1018
	local timeFn = ____temp_0 -- 1018
	if type(timeFn) == "function" then -- 1018
		local t = timeFn() -- 1020
		if type(t) == "number" and t > 0 then -- 1020
			return math.floor(t) -- 1022
		end -- 1022
	end -- 1022
	return 0 -- 1025
end -- 1016
function ____exports.formatSavedAt(ts) -- 1028
	if ts <= 0 then -- 1028
		return "" -- 1030
	end -- 1030
	local g = _G -- 1032
	local ____temp_1 -- 1033
	if g.os ~= nil then -- 1033
		____temp_1 = g.os.date -- 1033
	else -- 1033
		____temp_1 = nil -- 1033
	end -- 1033
	local dateFn = ____temp_1 -- 1033
	if type(dateFn) == "function" then -- 1033
		do -- 1033
			local function ____catch() -- 1033
				return true, "" -- 1039
			end -- 1039
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 1039
				return true, dateFn("%Y-%m-%d %H:%M", ts) -- 1036
			end) -- 1036
			if not ____try then -- 1036
				____hasReturned, ____returnValue = ____catch() -- 1036
			end -- 1036
			if ____hasReturned then -- 1036
				return ____returnValue -- 1035
			end -- 1035
		end -- 1035
	end -- 1035
	return "" -- 1042
end -- 1028
function ____exports.formatPlayDuration(sec) -- 1045
	local total = math.max( -- 1046
		0, -- 1046
		math.floor(sec) -- 1046
	) -- 1046
	if total <= 0 then -- 1046
		return "" -- 1048
	end -- 1048
	local h = math.floor(total / 3600) -- 1050
	local m = math.floor(total % 3600 / 60) -- 1051
	local s = total % 60 -- 1052
	local mm = m < 10 and "0" .. tostring(m) or "" .. tostring(m) -- 1053
	local ss = s < 10 and "0" .. tostring(s) or "" .. tostring(s) -- 1054
	if h > 0 then -- 1054
		return (((tostring(h) .. ":") .. mm) .. ":") .. ss -- 1056
	end -- 1056
	return (mm .. ":") .. ss -- 1058
end -- 1045
local function parseBoolField(raw, fallback) -- 1061
	if raw == nil then -- 1061
		return fallback -- 1063
	end -- 1063
	if raw == "true" or raw == "1" then -- 1063
		return true -- 1066
	end -- 1066
	if raw == "false" or raw == "0" then -- 1066
		return false -- 1069
	end -- 1069
	return nil -- 1071
end -- 1061
local function parseListField(raw) -- 1074
	if raw == nil or raw == "" then -- 1074
		return {} -- 1076
	end -- 1076
	local parts = __TS__StringSplit(raw, ",") -- 1078
	local out = {} -- 1079
	local i = 0 -- 1080
	do -- 1080
		i = 0 -- 1081
		while i < #parts do -- 1081
			local item = __TS__StringTrim(parts[i + 1]) -- 1082
			if item ~= "" then -- 1082
				out[#out + 1] = item -- 1084
			end -- 1084
			i = i + 1 -- 1081
		end -- 1081
	end -- 1081
	return out -- 1087
end -- 1074
local function parseGateEnemies(raw) -- 1090
	if raw == nil then -- 1090
		return nil -- 1091
	end -- 1091
	local enemies = {} -- 1092
	for ____, item in ipairs(parseListField(raw)) do -- 1093
		local fields = __TS__StringSplit(item, ":") -- 1094
		if #fields ~= 4 or fields[2] ~= "0" and fields[2] ~= "1" then -- 1094
			return nil -- 1095
		end -- 1095
		local x = intOf(fields[1], -1) -- 1096
		local warnT = intOf(fields[3], -1) -- 1097
		local fireCd = intOf(fields[4], -1) -- 1098
		if x < 0 or warnT < 0 or fireCd < 0 then -- 1098
			return nil -- 1099
		end -- 1099
		enemies[#enemies + 1] = {x = x, alive = fields[2] == "1", warnT = warnT, fireCd = fireCd} -- 1100
	end -- 1100
	return enemies -- 1102
end -- 1090
function ____exports.formatSession(s) -- 1105
	return table.concat( -- 1106
		{ -- 1106
			"version=" .. tostring(____exports.SESSION_VERSION), -- 1107
			"roomKey=" .. s.roomKey, -- 1108
			"checkpoint=" .. tostring(math.floor(s.checkpoint + 0.5)), -- 1109
			"seed=" .. tostring(math.floor(s.seed + 0.5)), -- 1110
			"route=" .. s.route, -- 1111
			"hp=" .. tostring(math.floor(s.hp + 0.5)), -- 1112
			"maxHp=" .. tostring(math.floor(s.maxHp + 0.5)), -- 1113
			"hpAtGate=" .. tostring(math.floor(s.hpAtGate + 0.5)), -- 1114
			"maxHpAtGate=" .. tostring(math.floor(s.maxHpAtGate + 0.5)), -- 1115
			"settled=" .. (s.settled and "true" or "false"), -- 1116
			"phase=" .. s.phase, -- 1117
			"countTick=" .. tostring(math.floor(s.countTick + 0.5)), -- 1118
			"phaseTick=" .. tostring(math.floor(s.phaseTick + 0.5)), -- 1119
			"handTicks=" .. tostring(math.floor(s.handTicks + 0.5)), -- 1120
			"handDone=" .. (s.handDone and "true" or "false"), -- 1121
			"lineSaid=" .. (s.lineSaid and "true" or "false"), -- 1122
			"tied=" .. (s.tied and "true" or "false"), -- 1123
			"carry=" .. (s.carry and "true" or "false"), -- 1124
			"escortDone=" .. (s.escortDone and "true" or "false"), -- 1125
			"craftedWeapon=" .. s.craftedWeapon, -- 1126
			"equippedWeapon=" .. s.equippedWeapon, -- 1127
			"wood=" .. tostring(math.floor(s.wood + 0.5)), -- 1128
			"bell=" .. tostring(math.floor(s.bell + 0.5)), -- 1129
			"scrap=" .. tostring(math.floor(s.scrap + 0.5)), -- 1130
			"wedge=" .. tostring(math.floor(s.wedge + 0.5)), -- 1131
			"ammo=" .. tostring(math.floor(s.ammo + 0.5)), -- 1132
			"shield=" .. tostring(math.floor(s.shield + 0.5)), -- 1133
			"pass=" .. tostring(math.floor(s.pass + 0.5)), -- 1134
			"quickbelt=" .. tostring(math.floor(s.quickbelt + 0.5)), -- 1135
			"taken=" .. table.concat(s.taken, ","), -- 1136
			"segments=" .. table.concat(s.segments, ","), -- 1137
			"cartAxle=" .. tostring(math.floor(s.cartAxle + 0.5)), -- 1138
			"cartDocked=" .. (s.cartDocked and "true" or "false"), -- 1139
			"campaignRoute=" .. (s.campaignRoute or ""), -- 1140
			"joined=" .. (s.joined == true and "true" or "false"), -- 1141
			"c1Latch=" .. (s.c1Latch == true and "true" or "false"), -- 1142
			"c2Latch=" .. (s.c2Latch == true and "true" or "false"), -- 1143
			"talentSeed=" .. tostring(math.floor((s.talentSeed or 0) + 0.5)), -- 1144
			"talentRoom=" .. (s.talentRoom or ""), -- 1145
			"talentOffers=" .. (s.talentOffers == nil and "" or table.concat(s.talentOffers, ",")), -- 1146
			"talentRanks=" .. (s.talentRanks == nil and "" or table.concat(s.talentRanks, ",")), -- 1147
			"escortAttempt=" .. tostring(math.floor((s.escortAttempt or 1) + 0.5)), -- 1148
			"escortVariant=" .. tostring(math.floor((s.escortVariant or 0) + 0.5)), -- 1149
			"talentDeferred=" .. (s.talentDeferred == true and "true" or "false"), -- 1150
			"talentVitality=" .. tostring(math.floor((s.talentVitality or 0) + 0.5)), -- 1151
			"talentReload=" .. tostring(math.floor((s.talentReload or 0) + 0.5)), -- 1152
			"talentGuard=" .. tostring(math.floor((s.talentGuard or 0) + 0.5)), -- 1153
			"talentCraft=" .. tostring(math.floor((s.talentCraft or 0) + 0.5)), -- 1154
			"props=" .. (s.props == nil and "" or table.concat(s.props, ",")), -- 1155
			"playerX=" .. tostring(s.playerX == nil and -1 or math.floor(s.playerX + 0.5)), -- 1156
			"playerY=" .. tostring(s.playerY == nil and 0 or math.floor(s.playerY + 0.5)), -- 1157
			"playerDepth=" .. tostring(s.playerDepth == nil and 0 or math.floor(s.playerDepth + 0.5)), -- 1158
			"partnerX=" .. tostring(s.partnerX == nil and -1 or math.floor(s.partnerX + 0.5)), -- 1159
			"partnerY=" .. tostring(s.partnerY == nil and 0 or math.floor(s.partnerY + 0.5)), -- 1160
			"partnerDepth=" .. tostring(s.partnerDepth == nil and 0 or math.floor(s.partnerDepth + 0.5)), -- 1161
			"bracedShieldHp=" .. tostring(math.max( -- 1162
				0, -- 1162
				math.floor((s.bracedShieldHp or 0) + 0.5) -- 1162
			)), -- 1162
			"gateTick=" .. tostring(math.floor((s.gateTick or 0) + 0.5)), -- 1163
			"gateEnemies=" .. table.concat( -- 1164
				__TS__ArrayMap( -- 1164
					s.gateEnemies or ({}), -- 1164
					function(____, e) return table.concat( -- 1164
						{ -- 1165
							math.max( -- 1165
								0, -- 1165
								math.floor(e.x + 0.5) -- 1165
							), -- 1165
							e.alive and 1 or 0, -- 1165
							math.max( -- 1165
								0, -- 1165
								math.floor(e.warnT + 0.5) -- 1165
							), -- 1165
							math.max( -- 1165
								0, -- 1165
								math.floor(e.fireCd + 0.5) -- 1165
							) -- 1165
						}, -- 1165
						":" -- 1165
					) end -- 1165
				), -- 1165
				"," -- 1165
			), -- 1165
			"gateInvuln=" .. tostring(s.gateInvuln or 0), -- 1166
			"gateFailCount=" .. tostring(s.gateFailCount or 0), -- 1167
			"gateNeedConfirm=" .. (s.gateNeedConfirm == true and "true" or "false"), -- 1168
			"hasBottle=" .. (s.hasBottle == true and "true" or "false"), -- 1169
			"villagePassed=" .. (s.villagePassed == true and "true" or "false"), -- 1170
			"savedAt=" .. tostring(math.floor((s.savedAt ~= nil and s.savedAt > 0 and s.savedAt or ____exports.nowUnixSeconds()) + 0.5)), -- 1171
			"playSeconds=" .. tostring(math.max( -- 1172
				0, -- 1172
				math.floor((s.playSeconds or 0) + 0.5) -- 1172
			)), -- 1172
			"" -- 1173
		}, -- 1173
		"\n" -- 1174
	) -- 1174
end -- 1105
function ____exports.parseSession(text) -- 1177
	if #text == 0 then -- 1177
		return {ok = false, status = "corrupt", reason = "局中存档为空"} -- 1179
	end -- 1179
	local fields = readFields(text) -- 1181
	local verRaw = fields.version -- 1182
	if verRaw == nil then -- 1182
		return {ok = false, status = "corrupt", reason = "缺少 version 行"} -- 1184
	end -- 1184
	local ver = intOf(verRaw, -1) -- 1186
	if ver < 1 then -- 1186
		return {ok = false, status = "corrupt", reason = "version 非法"} -- 1188
	end -- 1188
	if ver > ____exports.SESSION_VERSION then -- 1188
		return { -- 1191
			ok = false, -- 1191
			status = "unsupported", -- 1191
			reason = (("局中存档版本 " .. tostring(ver)) .. " 高于当前 ") .. tostring(____exports.SESSION_VERSION) -- 1191
		} -- 1191
	end -- 1191
	local roomKey = fields.roomKey -- 1194
	if roomKey == nil or roomKey == "" then -- 1194
		return {ok = false, status = "corrupt", reason = "缺少 roomKey"} -- 1196
	end -- 1196
	if roomIndexByKey(roomKey) < 0 then -- 1196
		return {ok = false, status = "unsupported", reason = "当前版本不含存档中的关卡"} -- 1199
	end -- 1199
	local routeRaw = fields.route or "" -- 1201
	if routeRaw ~= "" and routeRaw ~= "child" and routeRaw ~= "soldier" then -- 1201
		return {ok = false, status = "corrupt", reason = "route 取值非法"} -- 1203
	end -- 1203
	local settled = parseBoolField(fields.settled, false) -- 1205
	local handDone = parseBoolField(fields.handDone, false) -- 1206
	local lineSaid = parseBoolField(fields.lineSaid, false) -- 1207
	local tied = parseBoolField(fields.tied, false) -- 1208
	local carry = parseBoolField(fields.carry, false) -- 1209
	local escortDone = parseBoolField(fields.escortDone, false) -- 1210
	local cartDocked = parseBoolField(fields.cartDocked, false) -- 1211
	local joined = parseBoolField(fields.joined, false) -- 1212
	local c1Latch = parseBoolField(fields.c1Latch, false) -- 1213
	local c2Latch = parseBoolField(fields.c2Latch, false) -- 1214
	if settled == nil or handDone == nil or lineSaid == nil or tied == nil or carry == nil or escortDone == nil or cartDocked == nil or joined == nil or c1Latch == nil or c2Latch == nil then -- 1214
		return {ok = false, status = "corrupt", reason = "布尔字段非法"} -- 1218
	end -- 1218
	local campRouteRaw = fields.campaignRoute or "" -- 1220
	if campRouteRaw ~= "" and campRouteRaw ~= "outer" and campRouteRaw ~= "drygoods" then -- 1220
		return {ok = false, status = "corrupt", reason = "campaignRoute 取值非法"} -- 1222
	end -- 1222
	local hp = intOf(fields.hp or "3", -1) -- 1224
	local maxHp = intOf(fields.maxHp or "3", -1) -- 1225
	if hp < 0 or maxHp <= 0 then -- 1225
		return {ok = false, status = "corrupt", reason = "血量字段非法"} -- 1227
	end -- 1227
	return { -- 1229
		ok = true, -- 1230
		status = "ok", -- 1231
		reason = "ok", -- 1232
		state = { -- 1233
			roomKey = roomKey, -- 1234
			checkpoint = intOf(fields.checkpoint or "0", 0), -- 1235
			seed = intOf(fields.seed or "20261124", 20261124), -- 1236
			route = routeRaw, -- 1237
			hp = hp, -- 1238
			maxHp = maxHp, -- 1239
			hpAtGate = intOf(fields.hpAtGate or "-1", -1), -- 1240
			maxHpAtGate = intOf(fields.maxHpAtGate or "-1", -1), -- 1241
			settled = settled, -- 1242
			phase = fields.phase or "", -- 1243
			countTick = math.max( -- 1244
				0, -- 1244
				intOf(fields.countTick or "0", 0) -- 1244
			), -- 1244
			phaseTick = math.max( -- 1245
				0, -- 1245
				intOf(fields.phaseTick or "0", 0) -- 1245
			), -- 1245
			handTicks = math.max( -- 1246
				0, -- 1246
				intOf(fields.handTicks or "0", 0) -- 1246
			), -- 1246
			handDone = handDone, -- 1247
			lineSaid = lineSaid, -- 1248
			tied = tied, -- 1249
			carry = carry, -- 1250
			escortDone = escortDone, -- 1251
			craftedWeapon = fields.craftedWeapon or "", -- 1252
			equippedWeapon = fields.equippedWeapon or "", -- 1253
			wood = math.max( -- 1254
				0, -- 1254
				intOf(fields.wood or "0", 0) -- 1254
			), -- 1254
			bell = math.max( -- 1255
				0, -- 1255
				intOf(fields.bell or "0", 0) -- 1255
			), -- 1255
			scrap = math.max( -- 1256
				0, -- 1256
				intOf(fields.scrap or "0", 0) -- 1256
			), -- 1256
			wedge = math.max( -- 1257
				0, -- 1257
				intOf(fields.wedge or "0", 0) -- 1257
			), -- 1257
			ammo = math.max( -- 1258
				0, -- 1258
				intOf(fields.ammo or "0", 0) -- 1258
			), -- 1258
			shield = math.max( -- 1259
				0, -- 1259
				intOf(fields.shield or "0", 0) -- 1259
			), -- 1259
			pass = math.max( -- 1260
				0, -- 1260
				intOf(fields.pass or "0", 0) -- 1260
			), -- 1260
			quickbelt = math.max( -- 1261
				0, -- 1261
				intOf(fields.quickbelt or "0", 0) -- 1261
			), -- 1261
			taken = parseListField(fields.taken), -- 1262
			segments = parseListField(fields.segments), -- 1263
			cartAxle = intOf(fields.cartAxle or "0", 0), -- 1264
			cartDocked = cartDocked, -- 1265
			campaignRoute = campRouteRaw, -- 1266
			joined = joined, -- 1267
			c1Latch = c1Latch, -- 1268
			c2Latch = c2Latch, -- 1269
			talentSeed = math.max( -- 1270
				0, -- 1270
				intOf(fields.talentSeed or "0", 0) -- 1270
			), -- 1270
			talentRoom = fields.talentRoom or "", -- 1271
			talentOffers = parseListField(fields.talentOffers), -- 1272
			talentRanks = parseListField(fields.talentRanks), -- 1273
			escortAttempt = math.max( -- 1274
				1, -- 1274
				intOf(fields.escortAttempt or "1", 1) -- 1274
			), -- 1274
			escortVariant = math.max( -- 1275
				0, -- 1275
				intOf(fields.escortVariant or "0", 0) -- 1275
			), -- 1275
			talentDeferred = parseBoolField(fields.talentDeferred, false) == true, -- 1276
			talentVitality = math.max( -- 1277
				0, -- 1277
				intOf(fields.talentVitality or "0", 0) -- 1277
			), -- 1277
			talentReload = math.max( -- 1278
				0, -- 1278
				intOf(fields.talentReload or "0", 0) -- 1278
			), -- 1278
			talentGuard = math.max( -- 1279
				0, -- 1279
				intOf(fields.talentGuard or "0", 0) -- 1279
			), -- 1279
			talentCraft = math.max( -- 1280
				0, -- 1280
				intOf(fields.talentCraft or "0", 0) -- 1280
			), -- 1280
			props = parseListField(fields.props), -- 1281
			playerX = intOf(fields.playerX or "-1", -1), -- 1282
			playerY = intOf(fields.playerY or "0", 0), -- 1283
			playerDepth = intOf(fields.playerDepth or "0", 0), -- 1284
			partnerX = fields.partnerX ~= nil and intOf(fields.partnerX, -1) or nil, -- 1285
			partnerY = fields.partnerY ~= nil and intOf(fields.partnerY, 0) or nil, -- 1286
			partnerDepth = fields.partnerDepth ~= nil and intOf(fields.partnerDepth, 0) or nil, -- 1287
			bracedShieldHp = math.max( -- 1288
				0, -- 1288
				intOf(fields.bracedShieldHp or "0", 0) -- 1288
			), -- 1288
			gateTick = math.max( -- 1289
				0, -- 1289
				intOf(fields.gateTick or "0", 0) -- 1289
			), -- 1289
			gateEnemies = parseGateEnemies(fields.gateEnemies), -- 1290
			gateInvuln = math.max( -- 1291
				0, -- 1291
				intOf(fields.gateInvuln or "0", 0) -- 1291
			), -- 1291
			gateFailCount = math.max( -- 1292
				0, -- 1292
				intOf(fields.gateFailCount or "0", 0) -- 1292
			), -- 1292
			gateNeedConfirm = parseBoolField(fields.gateNeedConfirm, false) == true, -- 1293
			hasBottle = parseBoolField(fields.hasBottle, false) == true, -- 1294
			villagePassed = parseBoolField(fields.villagePassed, false) == true, -- 1295
			savedAt = math.max( -- 1296
				0, -- 1296
				intOf(fields.savedAt or "0", 0) -- 1296
			), -- 1296
			playSeconds = math.max( -- 1297
				0, -- 1297
				intOf(fields.playSeconds or "0", 0) -- 1297
			) -- 1297
		} -- 1297
	} -- 1297
end -- 1177
local function legacySlotRel(slot) -- 1302
	return slot == "auto" and ____exports.LEGACY_SESSION_FILE or ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav" -- 1303
end -- 1302
--- 自动档历史代候选（仅受管自动档；手动槽不轮转）。
local function sessionHistoryCandidates(target, slot, useBackups) -- 1309
	local out = {} -- 1310
	if slot ~= "auto" or not useBackups then -- 1310
		return out -- 1312
	end -- 1312
	local generation = 1 -- 1314
	do -- 1314
		while generation <= ____exports.AUTOSAVE_HISTORY do -- 1314
			local path = historyPathFor(target, generation) -- 1316
			if ops:exist(path) then -- 1316
				out[#out + 1] = path -- 1318
			end -- 1318
			generation = generation + 1 -- 1315
		end -- 1315
	end -- 1315
	return out -- 1321
end -- 1309
--- 局中档恢复候选：本布局 .tmp/.prev → 自动档历史代 → 旧版 watch-save/ 布局。
local function sessionRecoveryCandidates(target, slot, useBackups) -- 1325
	local out = { -- 1326
		target .. ".tmp", -- 1326
		prevPathFor(target, useBackups) -- 1326
	} -- 1326
	local history = sessionHistoryCandidates(target, slot, useBackups) -- 1327
	local i = 0 -- 1328
	do -- 1328
		i = 0 -- 1329
		while i < #history do -- 1329
			out[#out + 1] = history[i + 1] -- 1330
			i = i + 1 -- 1329
		end -- 1329
	end -- 1329
	if useBackups then -- 1329
		local legacy = legacyRecoveryCandidates( -- 1333
			legacySlotRel(slot), -- 1333
			true, -- 1333
			____exports.getSlotFile(slot) -- 1333
		) -- 1333
		do -- 1333
			i = 0 -- 1334
			while i < #legacy do -- 1334
				out[#out + 1] = legacy[i + 1] -- 1335
				i = i + 1 -- 1334
			end -- 1334
		end -- 1334
	end -- 1334
	return out -- 1338
end -- 1325
local function loadSessionAtPath(relFile, useBackups, slot) -- 1341
	local target = absPath(relFile) -- 1342
	local candidates = sessionRecoveryCandidates(target, slot, useBackups) -- 1343
	if not ops:exist(target) then -- 1343
		return readRecoveryFiles(target, candidates, ____exports.parseSession, "无局中存档") -- 1345
	end -- 1345
	local parsed = ____exports.parseSession(loadText(target)) -- 1347
	if parsed.ok and parsed.state ~= nil then -- 1347
		local tmp = target .. ".tmp" -- 1349
		if ops:exist(tmp) and sameContent(tmp, target) then -- 1349
			ops:remove(tmp) -- 1351
		end -- 1351
		return { -- 1353
			state = parsed.state, -- 1353
			status = "ok", -- 1353
			detail = "局中存档读取成功", -- 1353
			recovered = false, -- 1353
			backup = "" -- 1353
		} -- 1353
	end -- 1353
	if parsed.status == "corrupt" then -- 1353
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 1356
		if broken ~= "" then -- 1356
			for ____, candidate in ipairs(candidates) do -- 1358
				do -- 1358
					if not ops:exist(candidate) then -- 1358
						goto __continue258 -- 1360
					end -- 1360
					local consume = candidate == target .. ".tmp" -- 1362
					if not restoreFrom(candidate, target, not consume, ____exports.parseSession) then -- 1362
						goto __continue258 -- 1364
					end -- 1364
					local p = ____exports.parseSession(loadText(target)) -- 1366
					return { -- 1367
						state = p.state, -- 1368
						status = "ok", -- 1368
						detail = ("原局中存档损坏，已用" .. recoveryLabel(candidate)) .. " 恢复", -- 1369
						recovered = true, -- 1370
						backup = broken -- 1370
					} -- 1370
				end -- 1370
				::__continue258:: -- 1370
			end -- 1370
		end -- 1370
		return { -- 1374
			state = nil, -- 1374
			status = "corrupt", -- 1374
			detail = parsed.reason, -- 1374
			recovered = false, -- 1374
			backup = broken -- 1374
		} -- 1374
	end -- 1374
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 1376
	return { -- 1377
		state = nil, -- 1377
		status = "unsupported", -- 1377
		detail = parsed.reason, -- 1377
		recovered = false, -- 1377
		backup = backup -- 1377
	} -- 1377
end -- 1341
local function peekSlotSummary(slot) -- 1380
	local rel = ____exports.getSlotFile(slot) -- 1381
	local useBackups = isManagedSession() -- 1382
	local target = absPath(rel) -- 1383
	local empty = { -- 1384
		id = slot, -- 1385
		exists = false, -- 1386
		status = "missing", -- 1387
		roomKey = "", -- 1388
		route = "", -- 1389
		hp = 0, -- 1390
		maxHp = 0, -- 1391
		savedAt = 0, -- 1392
		playSeconds = 0, -- 1393
		recovered = false -- 1394
	} -- 1394
	local candidates = {{path = target, rec = false}} -- 1396
	local recovery = sessionRecoveryCandidates(target, slot, useBackups) -- 1397
	local candidateIdx = 0 -- 1398
	do -- 1398
		while candidateIdx < #recovery do -- 1398
			candidates[#candidates + 1] = {path = recovery[candidateIdx + 1], rec = true} -- 1400
			candidateIdx = candidateIdx + 1 -- 1399
		end -- 1399
	end -- 1399
	local unreadableStatus = "missing" -- 1402
	local i = 0 -- 1403
	do -- 1403
		i = 0 -- 1404
		while i < #candidates do -- 1404
			do -- 1404
				local c = candidates[i + 1] -- 1405
				if not ops:exist(c.path) then -- 1405
					goto __continue266 -- 1407
				end -- 1407
				local parsed = ____exports.parseSession(loadText(c.path)) -- 1409
				if parsed.ok and parsed.state ~= nil then -- 1409
					return { -- 1411
						id = slot, -- 1412
						exists = true, -- 1413
						status = "ok", -- 1414
						roomKey = parsed.state.roomKey, -- 1415
						route = parsed.state.route, -- 1416
						hp = parsed.state.hp, -- 1417
						maxHp = parsed.state.maxHp, -- 1418
						savedAt = parsed.state.savedAt or 0, -- 1419
						playSeconds = parsed.state.playSeconds or 0, -- 1420
						recovered = c.rec -- 1421
					} -- 1421
				end -- 1421
				if unreadableStatus == "missing" then -- 1421
					unreadableStatus = parsed.status -- 1424
				end -- 1424
				if not c.rec and parsed.status == "unsupported" then -- 1424
					break -- 1425
				end -- 1425
			end -- 1425
			::__continue266:: -- 1425
			i = i + 1 -- 1404
		end -- 1404
	end -- 1404
	empty.status = unreadableStatus -- 1427
	return empty -- 1428
end -- 1380
function ____exports.hasSlotSave(slot) -- 1431
	return peekSlotSummary(slot).exists -- 1432
end -- 1431
function ____exports.loadSlot(slot) -- 1435
	____exports.ensureSaveLayout() -- 1436
	return loadSessionAtPath( -- 1437
		____exports.getSlotFile(slot), -- 1437
		isManagedSession(), -- 1437
		slot -- 1437
	) -- 1437
end -- 1435
function ____exports.saveSlot(slot, state) -- 1440
	if roomIndexByKey(state.roomKey) < 0 then -- 1440
		return false -- 1441
	end -- 1441
	____exports.ensureSaveLayout() -- 1442
	return writeSaveFile( -- 1444
		absPath(____exports.getSlotFile(slot)), -- 1445
		____exports.formatSession(state), -- 1445
		isManagedSession(), -- 1445
		____exports.parseSession, -- 1445
		"", -- 1445
		slot == "auto" -- 1445
	) -- 1445
end -- 1440
function ____exports.deleteSlot(slot) -- 1449
	return removeSaveFiles( -- 1450
		absPath(____exports.getSlotFile(slot)), -- 1450
		isManagedSession(), -- 1450
		slot == "auto" -- 1450
	) -- 1450
end -- 1449
function ____exports.listSaveSlots() -- 1453
	return { -- 1454
		peekSlotSummary("auto"), -- 1455
		peekSlotSummary(1), -- 1456
		peekSlotSummary(2), -- 1457
		peekSlotSummary(3) -- 1458
	} -- 1458
end -- 1453
function ____exports.hasAnySaveSlot() -- 1462
	return ____exports.hasSlotSave("auto") or ____exports.hasSlotSave(1) or ____exports.hasSlotSave(2) or ____exports.hasSlotSave(3) -- 1463
end -- 1462
function ____exports.hasSessionSave() -- 1466
	return ____exports.hasSlotSave("auto") -- 1467
end -- 1466
function ____exports.loadSession() -- 1470
	return ____exports.loadSlot("auto") -- 1471
end -- 1470
function ____exports.saveSession(state) -- 1474
	return ____exports.saveSlot("auto", state) -- 1475
end -- 1474
--- 自动档整组受管文件（主件 / .tmp / .prev / 历史代）；绝不纳入只读旧布局 watch-save/。
-- 若任一已存在文件读取失败，返回 undefined 以中止破坏性操作（绝不跳过备份直接删除）。
local function autoSessionGroup() -- 1482
	____exports.ensureSaveLayout() -- 1483
	local target = absPath(____exports.getSlotFile("auto")) -- 1484
	local useBackups = isManagedSession() -- 1485
	local files = {} -- 1486
	local candidates = __TS__ArrayConcat( -- 1487
		{ -- 1487
			target, -- 1487
			target .. ".tmp", -- 1487
			prevPathFor(target, useBackups) -- 1487
		}, -- 1487
		sessionHistoryCandidates(target, "auto", useBackups) -- 1488
	) -- 1488
	local i = 0 -- 1490
	do -- 1490
		i = 0 -- 1491
		while i < #candidates do -- 1491
			do -- 1491
				local path = candidates[i + 1] -- 1492
				if not ops:exist(path) then -- 1492
					goto __continue283 -- 1493
				end -- 1493
				if __TS__ArraySome( -- 1493
					files, -- 1494
					function(____, file) return file.path == path end -- 1494
				) then -- 1494
					goto __continue283 -- 1494
				end -- 1494
				local text = ops:load(path) -- 1495
				if text == nil then -- 1495
					return nil -- 1496
				end -- 1496
				files[#files + 1] = { -- 1497
					path = path, -- 1497
					status = ____exports.parseSession(text).status -- 1497
				} -- 1497
			end -- 1497
			::__continue283:: -- 1497
			i = i + 1 -- 1491
		end -- 1491
	end -- 1491
	return files -- 1499
end -- 1482
function ____exports.clearSession() -- 1502
	local target = absPath(____exports.getSlotFile("auto")) -- 1504
	local useBackups = isManagedSession() -- 1505
	local files = autoSessionGroup() -- 1506
	if files == nil then -- 1506
		return false -- 1507
	end -- 1507
	local needsBackup = __TS__ArraySome( -- 1508
		files, -- 1508
		function(____, file) return file.status ~= "ok" end -- 1508
	) -- 1508
	if needsBackup then -- 1508
		for ____, file in ipairs(files) do -- 1511
			local suffix = file.status == "ok" and ".reset" or "." .. file.status -- 1512
			if backupCorrupt(file.path, suffix, useBackups) == "" then -- 1512
				return false -- 1513
			end -- 1513
		end -- 1513
	end -- 1513
	for ____, file in ipairs(files) do -- 1516
		if not ops:remove(file.path) then -- 1516
			return false -- 1518
		end -- 1518
	end -- 1518
	return removeSaveFiles(target, useBackups, true) -- 1521
end -- 1502
--- 所有槽位（自动档 + 三个手动槽）中最近一次保存的槽位；用于「继续游戏」读最近进度。
function ____exports.findMostRecentSlot() -- 1525
	local slots = ____exports.listSaveSlots() -- 1526
	local best -- 1527
	local i = 0 -- 1528
	do -- 1528
		i = 0 -- 1529
		while i < #slots do -- 1529
			do -- 1529
				local slot = slots[i + 1] -- 1530
				if not slot.exists then -- 1530
					goto __continue300 -- 1531
				end -- 1531
				if best == nil then -- 1531
					best = slot -- 1533
					goto __continue300 -- 1534
				end -- 1534
				if slot.savedAt > best.savedAt then -- 1534
					best = slot -- 1538
				end -- 1538
			end -- 1538
			::__continue300:: -- 1538
			i = i + 1 -- 1529
		end -- 1529
	end -- 1529
	return best ~= nil and best.id or nil -- 1541
end -- 1525
--- 清除全部存档（设置/存档页「清除全部存档」入口）。
-- 先逐份隔离到 backups/*.reset（或测试隔离路径旁的 .reset），全部备份成功后才删除；
-- 任何一步失败都保留现场并返回 false。旧布局文件未迁移时也一并处理，避免删除后复活。
function ____exports.clearAllSaves() -- 1549
	____exports.ensureSaveLayout() -- 1550
	local files = {} -- 1551
	local function add(path, parse) -- 1552
		if not ops:exist(path) then -- 1552
			return true -- 1553
		end -- 1553
		if __TS__ArraySome( -- 1553
			files, -- 1554
			function(____, file) return file.path == path end -- 1554
		) then -- 1554
			return true -- 1554
		end -- 1554
		local text = ops:load(path) -- 1555
		if text == nil then -- 1555
			return false -- 1556
		end -- 1556
		files[#files + 1] = { -- 1557
			path = path, -- 1557
			status = parse(text).status -- 1557
		} -- 1557
		return true -- 1558
	end -- 1552
	local profileTarget = absPath(effectiveSaveFile()) -- 1560
	local profileBackups = isManagedProfile() -- 1561
	if not add(profileTarget, parseSave) or not add(profileTarget .. ".tmp", parseSave) or not add( -- 1561
		prevPathFor(profileTarget, profileBackups), -- 1564
		parseSave -- 1564
	) then -- 1564
		return false -- 1565
	end -- 1565
	local autoGroup = autoSessionGroup() -- 1567
	if autoGroup == nil then -- 1567
		return false -- 1569
	end -- 1569
	local i = 0 -- 1571
	do -- 1571
		i = 0 -- 1572
		while i < #autoGroup do -- 1572
			if not add(autoGroup[i + 1].path, ____exports.parseSession) then -- 1572
				return false -- 1573
			end -- 1573
			i = i + 1 -- 1572
		end -- 1572
	end -- 1572
	local slot = 1 -- 1575
	do -- 1575
		while slot <= ____exports.SAVE_SLOT_COUNT do -- 1575
			local slotId = slot == 1 and 1 or (slot == 2 and 2 or 3) -- 1577
			local target = absPath(____exports.getSlotFile(slotId)) -- 1578
			local backups = isManagedSession() -- 1579
			if not add(target, ____exports.parseSession) or not add(target .. ".tmp", ____exports.parseSession) or not add( -- 1579
				prevPathFor(target, backups), -- 1582
				____exports.parseSession -- 1582
			) then -- 1582
				return false -- 1583
			end -- 1583
			slot = slot + 1 -- 1576
		end -- 1576
	end -- 1576
	if #files == 0 then -- 1576
		____exports.clearProfilePending() -- 1587
		return true -- 1588
	end -- 1588
	local managedBackups = isManagedProfile() and isManagedSession() -- 1590
	do -- 1590
		i = 0 -- 1591
		while i < #files do -- 1591
			local suffix = files[i + 1].status == "ok" and ".reset" or "." .. files[i + 1].status -- 1592
			if backupCorrupt(files[i + 1].path, suffix, managedBackups) == "" then -- 1592
				return false -- 1594
			end -- 1594
			i = i + 1 -- 1591
		end -- 1591
	end -- 1591
	do -- 1591
		i = 0 -- 1597
		while i < #files do -- 1597
			if not ops:remove(files[i + 1].path) then -- 1597
				return false -- 1599
			end -- 1599
			i = i + 1 -- 1597
		end -- 1597
	end -- 1597
	if managedBackups then -- 1597
		ensureDir(absPath(____exports.BACKUP_DIR)) -- 1604
		local specs = legacyImportSpecs() -- 1605
		do -- 1605
			i = 0 -- 1606
			while i < #specs do -- 1606
				if ops:exist(absPath(specs[i + 1].legacy)) and not legacyImportDone(specs[i + 1].canonical) then -- 1606
					ops:save( -- 1608
						absPath(((____exports.BACKUP_DIR .. "/") .. baseNameOf(specs[i + 1].canonical)) .. ".legacy-imported"), -- 1608
						"done" -- 1608
					) -- 1608
				end -- 1608
				i = i + 1 -- 1606
			end -- 1606
		end -- 1606
	end -- 1606
	____exports.clearProfilePending() -- 1612
	return true -- 1613
end -- 1549
return ____exports -- 1549