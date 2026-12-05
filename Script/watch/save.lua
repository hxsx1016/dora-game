-- [ts]: save.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith -- 1
local __TS__StringCharAt = ____lualib.__TS__StringCharAt -- 1
local __TS__StringSubstring = ____lualib.__TS__StringSubstring -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__ArrayConcat = ____lualib.__TS__ArrayConcat -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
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
function ____exports.savePath() -- 403
	return absPath(effectiveSaveFile()) -- 404
end -- 403
function ____exports.emptySave() -- 407
	return { -- 408
		childCleared = false, -- 409
		soldierCleared = false, -- 410
		artifactOwned = false, -- 411
		museumPhase = "locked", -- 412
		museumSeen = false -- 413
	} -- 413
end -- 407
function readFields(text) -- 418
	local fields = {} -- 419
	for ____, line in ipairs(__TS__StringSplit( -- 420
		normalize(text), -- 420
		"\n" -- 420
	)) do -- 420
		do -- 420
			local separator = (string.find(line, "=", nil, true) or 0) - 1 -- 421
			if separator <= 0 then -- 421
				goto __continue78 -- 422
			end -- 422
			local key = __TS__StringSubstring(line, 0, separator) -- 423
			if fields[key] == nil then -- 423
				fields[key] = __TS__StringSubstring(line, separator + 1) -- 424
			end -- 424
		end -- 424
		::__continue78:: -- 424
	end -- 424
	return fields -- 426
end -- 426
function intOf(text, fallback) -- 429
	if #text == 0 then -- 429
		return fallback -- 431
	end -- 431
	local i = 0 -- 433
	local sign = 1 -- 434
	if string.sub(text, 1, 1) == "-" then -- 434
		sign = -1 -- 436
		i = 1 -- 437
	end -- 437
	local n = 0 -- 439
	local digits = 0 -- 440
	do -- 440
		while i < #text do -- 440
			local c = __TS__StringCharCodeAt(text, i) -- 442
			if c < 48 or c > 57 then -- 442
				return fallback -- 444
			end -- 444
			n = n * 10 + (c - 48) -- 446
			digits = digits + 1 -- 447
			i = i + 1 -- 441
		end -- 441
	end -- 441
	if digits == 0 then -- 441
		return fallback -- 450
	end -- 450
	return sign * n -- 452
end -- 452
function formatSave(state) -- 455
	return table.concat( -- 456
		{ -- 456
			"version=" .. tostring(____exports.PROFILE_VERSION), -- 457
			"childCleared=" .. (state.childCleared and "true" or "false"), -- 458
			"soldierCleared=" .. (state.soldierCleared and "true" or "false"), -- 459
			"artifactOwned=" .. (state.artifactOwned and "true" or "false"), -- 460
			"museumPhase=" .. state.museumPhase, -- 461
			"museumSeen=" .. (state.museumSeen and "true" or "false"), -- 462
			"" -- 463
		}, -- 463
		"\n" -- 464
	) -- 464
end -- 464
function parseSave(text) -- 478
	local bad = { -- 479
		ok = false, -- 479
		status = "corrupt", -- 479
		reason = "", -- 479
		state = ____exports.emptySave() -- 479
	} -- 479
	if #text == 0 then -- 479
		bad.reason = "档案为空" -- 481
		return bad -- 482
	end -- 482
	local fields = readFields(text) -- 484
	local versionText = fields.version -- 485
	if versionText == nil then -- 485
		bad.reason = "缺少 version 行" -- 487
		return bad -- 488
	end -- 488
	local version = intOf(versionText, -1) -- 490
	if version < 0 then -- 490
		bad.reason = "version 不是十进制整数" -- 492
		return bad -- 493
	end -- 493
	if version > ____exports.PROFILE_VERSION then -- 493
		return { -- 496
			ok = false, -- 497
			status = "unsupported", -- 497
			reason = (("版本 " .. tostring(version)) .. " 高于 ") .. tostring(____exports.PROFILE_VERSION), -- 498
			state = ____exports.emptySave() -- 498
		} -- 498
	end -- 498
	if version < 1 then -- 498
		bad.reason = "version 非法 " .. tostring(version) -- 502
		return bad -- 503
	end -- 503
	local boolKeys = {"childCleared", "soldierCleared", "artifactOwned", "museumSeen"} -- 507
	local bools = {} -- 508
	local i = 0 -- 509
	do -- 509
		i = 0 -- 510
		while i < #boolKeys do -- 510
			local value = fields[boolKeys[i + 1]] -- 511
			if value == nil then -- 511
				bad.reason = "缺少字段 " .. boolKeys[i + 1] -- 513
				return bad -- 514
			end -- 514
			if value ~= "true" and value ~= "false" then -- 514
				bad.reason = ("字段 " .. boolKeys[i + 1]) .. " 不是布尔值" -- 517
				return bad -- 518
			end -- 518
			bools[#bools + 1] = value == "true" -- 520
			i = i + 1 -- 510
		end -- 510
	end -- 510
	local phase = fields.museumPhase -- 522
	if phase == nil then -- 522
		bad.reason = "缺少字段 museumPhase" -- 524
		return bad -- 525
	end -- 525
	if not isMuseumPhase(phase) then -- 525
		bad.reason = "museumPhase 不在枚举内" -- 528
		return bad -- 529
	end -- 529
	return { -- 531
		ok = true, -- 532
		status = "ok", -- 533
		reason = version == ____exports.PROFILE_VERSION and "版本 " .. tostring(version) or ("已从版本 " .. tostring(version)) .. " 迁移", -- 534
		state = { -- 535
			childCleared = bools[1], -- 536
			soldierCleared = bools[2], -- 537
			artifactOwned = bools[3], -- 538
			museumPhase = phase, -- 539
			museumSeen = bools[4] -- 540
		} -- 540
	} -- 540
end -- 540
function normalize(text) -- 545
	return table.concat( -- 546
		__TS__StringSplit( -- 546
			table.concat( -- 546
				__TS__StringSplit(text, "\r\n"), -- 546
				"\n" -- 546
			), -- 546
			"\r" -- 546
		), -- 546
		"\n" -- 546
	) -- 546
end -- 546
function sameContent(a, b) -- 550
	local text = ops:load(a) -- 551
	return text ~= nil and matchesText(b, text) -- 552
end -- 552
function matchesText(path, expected) -- 555
	local actual = ops:load(path) -- 556
	return actual ~= nil and normalize(actual) == normalize(expected) -- 557
end -- 557
function backupCorrupt(target, suffix, useBackupsDir) -- 561
	local original = ops:load(target) -- 562
	if original == nil then -- 562
		return "" -- 563
	end -- 563
	local prefix = useBackupsDir and absPath("backups/" .. baseNameOf(target)) or target -- 564
	do -- 564
		local n = 1 -- 565
		while n <= 9999 do -- 565
			local candidate = (prefix .. suffix) .. (n == 1 and "" or "." .. tostring(n)) -- 566
			if not ops:exist(candidate) then -- 566
				ensureDir(dirOf(candidate)) -- 568
				return ops:copy(target, candidate) and ops:load(candidate) == original and candidate or "" -- 569
			end -- 569
			if ops:load(candidate) == original then -- 569
				return candidate -- 571
			end -- 571
			n = n + 1 -- 565
		end -- 565
	end -- 565
	return "" -- 573
end -- 573
function copyVerified(from, to) -- 588
	return ops:copy(from, to) and sameContent(from, to) -- 589
end -- 589
function preserveUnrecognizedFile(path, parse, useBackups) -- 593
	if not ops:exist(path) then -- 593
		return true -- 594
	end -- 594
	local text = ops:load(path) -- 595
	if text == nil then -- 595
		return false -- 596
	end -- 596
	local status = parse(text).status -- 597
	if status == "ok" then -- 597
		return true -- 598
	end -- 598
	local suffix = status == "unsupported" and ".unsupported" or ".corrupt" -- 599
	return backupCorrupt(path, suffix, useBackups) ~= "" -- 600
end -- 600
function dirOf(path) -- 728
	local i = #path - 1 -- 729
	do -- 729
		while i >= 0 do -- 729
			local ch = __TS__StringCharAt(path, i) -- 731
			if ch == "/" or ch == "\\" then -- 731
				return __TS__StringSubstring(path, 0, i) -- 733
			end -- 733
			i = i - 1 -- 730
		end -- 730
	end -- 730
	return "" -- 736
end -- 736
--- 写入档案：写 `.tmp` → 校验 → 备份旧档到 `.prev`（校验成功才继续）→ 覆盖目标 → 回读校验。
-- 失败语义：
--   - 备份失败：不覆盖目标，清掉本次 `.tmp`（旧档完好），返回 false；
--   - 覆盖失败：尝试从 `.prev` 回滚；`.tmp` 保留为最新候选，返回 false；
--   - 校验失败：用 `.prev` 回滚；回滚失败则保留 `.tmp`，返回 false。
-- 未知版本原件（按路径保护）拒绝写入。
function ____exports.saveSave(state) -- 747
	return writeSaveFile( -- 748
		____exports.savePath(), -- 748
		formatSave(state), -- 748
		isManagedProfile(), -- 748
		parseSave, -- 748
		fault, -- 748
		false -- 748
	) -- 748
end -- 747
function rotateAutosaveHistory(target) -- 755
	local generation = ____exports.AUTOSAVE_HISTORY -- 756
	if ops:exist(historyPathFor(target, generation)) then -- 756
		ops:remove(historyPathFor(target, generation)) -- 757
	end -- 757
	do -- 757
		generation = ____exports.AUTOSAVE_HISTORY - 1 -- 758
		while generation >= 1 do -- 758
			do -- 758
				local from = historyPathFor(target, generation) -- 759
				if not ops:exist(from) then -- 759
					goto __continue151 -- 760
				end -- 760
				local to = historyPathFor(target, generation + 1) -- 761
				if not copyVerified(from, to) then -- 761
					goto __continue151 -- 762
				end -- 762
				ops:remove(from) -- 763
			end -- 763
			::__continue151:: -- 763
			generation = generation - 1 -- 758
		end -- 758
	end -- 758
	local prev = prevPathFor(target, true) -- 765
	if ops:exist(prev) then -- 765
		ensureDir(absPath(____exports.BACKUP_DIR)) -- 767
		copyVerified( -- 768
			prev, -- 768
			historyPathFor(target, 1) -- 768
		) -- 768
	end -- 768
end -- 768
function writeSaveFile(target, text, useBackups, parse, failure, keepHistory) -- 772
	if failure == nil then -- 772
		failure = "" -- 774
	end -- 774
	if keepHistory == nil then -- 774
		keepHistory = false -- 774
	end -- 774
	if failure == "write" then -- 774
		return false -- 776
	end -- 776
	ensureDir(dirOf(target)) -- 777
	local tmp = target .. ".tmp" -- 778
	local prev = prevPathFor(target, useBackups) -- 779
	local status = "missing" -- 780
	if ops:exist(target) then -- 780
		local original = ops:load(target) -- 782
		if original == nil then -- 782
			return false -- 783
		end -- 783
		status = parse(original).status -- 784
		if status == "unsupported" then -- 784
			return false -- 785
		end -- 785
		if status == "corrupt" and backupCorrupt(target, ".corrupt", useBackups) == "" then -- 785
			return false -- 786
		end -- 786
	end -- 786
	if status ~= "ok" and ops:exist(tmp) then -- 786
		local candidate = ops:load(tmp) -- 791
		if candidate == nil then -- 791
			return false -- 792
		end -- 792
		local candidateStatus = parse(candidate).status -- 793
		if candidateStatus == "unsupported" then -- 793
			return false -- 794
		end -- 794
		if candidateStatus == "ok" then -- 794
			if not copyVerified(tmp, target) then -- 794
				return false -- 796
			end -- 796
			status = "ok" -- 797
		end -- 797
	end -- 797
	if not preserveUnrecognizedFile(tmp, parse, useBackups) or status == "ok" and not preserveUnrecognizedFile(prev, parse, useBackups) then -- 797
		return false -- 802
	end -- 802
	if not ops:save(tmp, text) or not matchesText(tmp, text) then -- 802
		ops:remove(tmp) -- 804
		return false -- 805
	end -- 805
	if status == "ok" then -- 805
		ensureDir(dirOf(prev)) -- 808
		if not copyVerified(target, prev) then -- 808
			ops:remove(tmp) -- 810
			return false -- 811
		end -- 811
	end -- 811
	if failure == "replace" or not ops:copy(tmp, target) then -- 811
		if status == "ok" and not sameContent(target, prev) then -- 811
			copyVerified(prev, target) -- 815
		end -- 815
		return false -- 816
	end -- 816
	if failure == "verify" or not matchesText(target, text) then -- 816
		if status == "ok" and copyVerified(prev, target) then -- 816
			ops:remove(tmp) -- 819
		end -- 819
		return false -- 820
	end -- 820
	ops:remove(tmp) -- 822
	if keepHistory and useBackups then -- 822
		rotateAutosaveHistory(target) -- 824
	end -- 824
	return true -- 826
end -- 826
--- 当前写出的档案 schema 版本；读取更旧版本时走 migrate* 升级。
____exports.PROFILE_VERSION = 2 -- 28
____exports.SESSION_VERSION = 2 -- 29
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
				if not ops:copy(pair.src, pair.dst) or ops:load(pair.dst) ~= original then -- 271
					ops:remove(pair.dst) -- 274
					return false -- 275
				end -- 275
			end -- 275
			::__continue41:: -- 275
			i = i + 1 -- 256
		end -- 256
	end -- 256
	if not found then -- 256
		return true -- 279
	end -- 279
	ensureDir(absPath(____exports.BACKUP_DIR)) -- 281
	return ops:save( -- 282
		absPath(((____exports.BACKUP_DIR .. "/") .. baseNameOf(spec.canonical)) .. ".legacy-imported"), -- 282
		"done" -- 282
	) -- 282
end -- 234
local layoutReady = false -- 285
--- 启动时调用一次：建备份目录并把旧版 watch-save/ 进度迁移到统一布局（失败下次再试）。
function ____exports.ensureSaveLayout() -- 288
	if layoutReady then -- 288
		return -- 290
	end -- 290
	layoutReady = true -- 292
	if customSaveFile ~= "" or customSessionFile ~= "" then -- 292
		return -- 294
	end -- 294
	ensureDir(absPath(____exports.BACKUP_DIR)) -- 296
	local specs = legacyImportSpecs() -- 297
	local i = 0 -- 298
	do -- 298
		i = 0 -- 299
		while i < #specs do -- 299
			migrateLegacyFile(specs[i + 1]) -- 301
			i = i + 1 -- 299
		end -- 299
	end -- 299
end -- 288
--- 只给回归脚本用：强制再跑一次旧布局迁移。
function ____exports.migrateLegacyLayoutForTest() -- 306
	layoutReady = false -- 307
	____exports.ensureSaveLayout() -- 308
end -- 306
--- 旧布局是否尚未迁移完成（迁移标记存在后不再复活玩家已删除的旧档）。
local function legacyFallbackEnabled(canonicalRel) -- 312
	return customSaveFile == "" and customSessionFile == "" and not legacyImportDone(canonicalRel) -- 313
end -- 312
--- 旧布局候选恢复件（仅在迁移标记缺失且本次会话无法写入统一布局时启用）。
local function legacyRecoveryCandidates(legacyRel, hasPrev, canonicalRel) -- 317
	if not legacyFallbackEnabled(canonicalRel) then -- 317
		return {} -- 319
	end -- 319
	local base = absPath(legacyRel) -- 321
	local out = {} -- 322
	if ops:exist(base) then -- 322
		out[#out + 1] = base -- 324
	end -- 324
	if ops:exist(base .. ".tmp") then -- 324
		out[#out + 1] = base .. ".tmp" -- 327
	end -- 327
	if hasPrev and ops:exist(base .. ".prev") then -- 327
		out[#out + 1] = base .. ".prev" -- 330
	end -- 330
	return out -- 332
end -- 317
--- 写权限探测：在可写根目录写一个小探针文件再回读删除。
-- Android / Web 没有发布引导脚本，靠这一探针在标题页尽早暴露只读或磁盘写满。
function ____exports.probeSaveStorage() -- 339
	local probe = absPath(".save-rw-probe.tmp") -- 340
	do -- 340
		local function ____catch() -- 340
			return true, false -- 349
		end -- 349
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 349
			if not ops:save(probe, "ok") then -- 349
				return true, false -- 343
			end -- 343
			local ok = ops:load(probe) == "ok" -- 345
			ops:remove(probe) -- 346
			return true, ok -- 347
		end) -- 347
		if not ____try then -- 347
			____hasReturned, ____returnValue = ____catch() -- 347
		end -- 347
		if ____hasReturned then -- 347
			return ____returnValue -- 341
		end -- 341
	end -- 341
end -- 339
--- 存档根目录（给菜单/诊断显示用）。
function ____exports.saveRootPath() -- 354
	return Content.writablePath -- 355
end -- 354
--- 测试用：切到隔离档案文件；传空则回正式档案。写入时始终检查目标的实际版本。
function ____exports.setSaveFile(path) -- 359
	customSaveFile = path -- 360
end -- 359
--- 登记一份待落盘档案（同拍切房、写失败都由调用方重新登记）。
function ____exports.markProfilePending(state) -- 364
	pending = { -- 365
		state = state, -- 365
		file = effectiveSaveFile() -- 365
	} -- 365
end -- 364
function ____exports.profilePending() -- 368
	return pending ~= nil -- 369
end -- 368
--- 待落盘档案是否属于当前档案路径（切档后不应写错目标）。
function ____exports.pendingMatchesCurrent() -- 373
	return pending ~= nil and pending.file == effectiveSaveFile() -- 374
end -- 373
--- 把登记的档案落盘；成功才清登记，失败保留等下一帧重试。
-- 登记属于别的档案路径时不写、返回 false（调用方应显式丢弃或先切回）。
function ____exports.flushProfile() -- 381
	if pending == nil then -- 381
		return true -- 383
	end -- 383
	if pending.file ~= effectiveSaveFile() then -- 383
		return false -- 386
	end -- 386
	if not ____exports.saveSave(pending.state) then -- 386
		return false -- 389
	end -- 389
	pending = nil -- 391
	return true -- 392
end -- 381
function ____exports.clearProfilePending() -- 395
	pending = nil -- 396
end -- 395
function ____exports.getSaveFile() -- 399
	return effectiveSaveFile() -- 400
end -- 399
--- 读文本；读不到按空串处理（解析会判 corrupt）。
local function loadText(path) -- 577
	local text = ops:load(path) -- 578
	if text == nil then -- 578
		return "" -- 580
	end -- 580
	return text -- 582
end -- 577
local function restoreFrom(candidate, target, keepCandidate, parse) -- 603
	if not ops:exist(candidate) or parse(loadText(candidate)).status ~= "ok" then -- 603
		return false -- 604
	end -- 604
	ensureDir(dirOf(target)) -- 605
	if not copyVerified(candidate, target) then -- 605
		return false -- 606
	end -- 606
	if not keepCandidate then -- 606
		ops:remove(candidate) -- 607
	end -- 607
	return true -- 608
end -- 603
--- 主件缺失时仍可读取有效恢复件；只有主件确实重建成功才报告已修复。
local function readRecoveryFiles(target, candidates, parse, missingDetail) -- 620
	local status = "missing" -- 624
	local detail = missingDetail -- 625
	for ____, path in ipairs(candidates) do -- 626
		do -- 626
			if not ops:exist(path) then -- 626
				goto __continue123 -- 627
			end -- 627
			local parsed = parse(loadText(path)) -- 628
			if parsed.ok and parsed.state ~= nil then -- 628
				ensureDir(dirOf(target)) -- 630
				local restored = copyVerified(path, target) -- 631
				if restored and path == target .. ".tmp" then -- 631
					ops:remove(path) -- 633
				end -- 633
				detail = restored and "已从恢复文件重建主存档" or "已读取恢复文件，未能重建主存档" -- 634
				return { -- 635
					state = parsed.state, -- 635
					status = "ok", -- 635
					detail = detail, -- 635
					recovered = restored, -- 635
					backup = "" -- 635
				} -- 635
			end -- 635
			if status == "missing" then -- 635
				status = parsed.status -- 638
				detail = parsed.reason -- 639
			end -- 639
		end -- 639
		::__continue123:: -- 639
	end -- 639
	return { -- 642
		state = nil, -- 642
		status = status, -- 642
		detail = detail, -- 642
		recovered = false, -- 642
		backup = "" -- 642
	} -- 642
end -- 620
--- 恢复候选的展示名（写进提示文案便于玩家与客服定位）。
local function recoveryLabel(candidate) -- 646
	if __TS__StringEndsWith(candidate, ".tmp") then -- 646
		return ".tmp" -- 647
	end -- 647
	if __TS__StringEndsWith(candidate, ".prev") then -- 647
		return ".prev" -- 648
	end -- 648
	local tail = __TS__StringCharAt(candidate, #candidate - 1) -- 649
	if (string.find(candidate, ".", nil, true) or 0) - 1 >= 0 and tail >= "0" and tail <= "9" then -- 649
		return "自动档历史备份" -- 650
	end -- 650
	return "旧版布局文件" -- 651
end -- 646
--- 读取档案。
-- 自愈顺序：
--   目标缺失 → 完整 `.tmp` → 完整 `.prev` → 旧版 watch-save/ 迁移候选；
--   目标损坏 → 同上。
-- 损坏/未知版本先派生备份；普通写档按原件版本判断能否覆盖。
function ____exports.loadSave() -- 661
	____exports.ensureSaveLayout() -- 662
	local target = absPath(effectiveSaveFile()) -- 663
	local useBackups = isManagedProfile() -- 664
	local tmp = target .. ".tmp" -- 665
	local prev = prevPathFor(target, useBackups) -- 666
	local legacy = isManagedProfile() and legacyRecoveryCandidates(____exports.SAVE_FILE, true, ____exports.PROFILE_FILE) or ({}) -- 667
	local recoveryCandidates = __TS__ArrayConcat({tmp, prev}, legacy) -- 668
	if not ops:exist(target) then -- 668
		local result = readRecoveryFiles(target, recoveryCandidates, parseSave, "无档案，按新档起局") -- 670
		local action = result.status == "ok" and "keep" or (result.status == "missing" and "none" or "reset") -- 671
		return __TS__ObjectAssign( -- 672
			{}, -- 672
			result, -- 672
			{ -- 672
				state = result.state or ____exports.emptySave(), -- 672
				action = action -- 672
			} -- 672
		) -- 672
	end -- 672
	local text = ops:load(target) -- 675
	local parsed = parseSave(text == nil and "" or text) -- 676
	if parsed.ok then -- 676
		if ops:exist(tmp) and sameContent(tmp, target) then -- 676
			ops:remove(tmp) -- 680
		end -- 680
		return { -- 682
			state = parsed.state, -- 683
			status = "ok", -- 683
			detail = parsed.reason, -- 684
			recovered = false, -- 685
			backup = "", -- 685
			action = "keep" -- 685
		} -- 685
	end -- 685
	if parsed.status == "corrupt" then -- 685
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 690
		if broken ~= "" then -- 690
			for ____, candidate in ipairs(recoveryCandidates) do -- 692
				do -- 692
					if not ops:exist(candidate) then -- 692
						goto __continue139 -- 694
					end -- 694
					local consume = candidate == tmp -- 696
					if not restoreFrom(candidate, target, not consume, parseSave) then -- 696
						goto __continue139 -- 698
					end -- 698
					return { -- 700
						state = parseSave(loadText(target)).state, -- 701
						status = "ok", -- 702
						detail = (((("原档损坏（" .. parsed.reason) .. "），已用") .. recoveryLabel(candidate)) .. " 恢复，损坏件备份为 ") .. broken, -- 703
						recovered = true, -- 705
						backup = broken, -- 705
						action = "keep" -- 705
					} -- 705
				end -- 705
				::__continue139:: -- 705
			end -- 705
		end -- 705
		return { -- 710
			state = ____exports.emptySave(), -- 711
			status = "corrupt", -- 711
			detail = (("档案损坏（" .. parsed.reason) .. "），原件保留") .. (broken ~= "" and "，损坏件备份为 " .. broken or "，备份失败（原件未动）"), -- 712
			recovered = false, -- 714
			backup = broken, -- 714
			action = "reset" -- 714
		} -- 714
	end -- 714
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 718
	return { -- 719
		state = ____exports.emptySave(), -- 720
		status = "unsupported", -- 720
		detail = (("档案版本不支持（" .. parsed.reason) .. "），原件保留") .. (backup ~= "" and "：" .. backup or "，备份失败（原件未动）"), -- 721
		recovered = false, -- 723
		backup = backup, -- 723
		action = "reset" -- 723
	} -- 723
end -- 661
--- 先清理可复活进度的候选件，失败时保留当前主文件供重试。
local function removeSaveFiles(target, useBackups) -- 830
	for ____, path in ipairs({ -- 831
		prevPathFor(target, useBackups), -- 831
		target .. ".tmp", -- 831
		target -- 831
	}) do -- 831
		if ops:exist(path) and not ops:remove(path) then -- 831
			return false -- 832
		end -- 832
	end -- 832
	return true -- 834
end -- 830
--- 恢复策略（给前端「档案损坏/版本不支持」页用）：把原件隔离到派生备份后删除。
-- 只有备份复制成功、内容与原件一致，才删除目标和可恢复候选。
function ____exports.resetSave() -- 841
	local target = absPath(effectiveSaveFile()) -- 842
	local useBackups = isManagedProfile() -- 843
	local files = __TS__ArrayFilter( -- 844
		{ -- 844
			target, -- 844
			target .. ".tmp", -- 844
			prevPathFor(target, useBackups) -- 844
		}, -- 844
		function(____, path) return ops:exist(path) end -- 844
	) -- 844
	if #files == 0 then -- 844
		return false -- 845
	end -- 845
	for ____, path in ipairs(files) do -- 846
		if backupCorrupt(path, ".reset", useBackups) == "" then -- 846
			return false -- 847
		end -- 847
	end -- 847
	if not removeSaveFiles(target, useBackups) then -- 847
		return false -- 849
	end -- 849
	if ____exports.pendingMatchesCurrent() then -- 849
		____exports.clearProfilePending() -- 850
	end -- 850
	return true -- 851
end -- 841
--- 档案内容签名：用于「正式通关是否变化」的幂等判断。
function ____exports.saveSignature(state) -- 855
	return table.concat({ -- 856
		state.childCleared and "1" or "0", -- 857
		state.soldierCleared and "1" or "0", -- 858
		state.artifactOwned and "1" or "0", -- 859
		state.museumPhase, -- 860
		state.museumSeen and "1" or "0" -- 861
	}, "|") -- 861
end -- 855
---
-- @deprecated 旧版局中档路径；仅作迁移源。
____exports.SESSION_FILE = ____exports.LEGACY_SESSION_FILE -- 870
customSessionFile = "" -- 966
local function effectiveSessionFile() -- 968
	if customSessionFile ~= "" then -- 968
		return customSessionFile -- 970
	end -- 970
	return ____exports.AUTOSAVE_FILE -- 972
end -- 968
--- 正式自动档（非测试隔离路径）才使用 backups/、历史代与旧布局迁移。
local function isManagedSession() -- 976
	return customSessionFile == "" -- 977
end -- 976
function ____exports.getSlotFile(slot) -- 980
	if slot == "auto" then -- 980
		return effectiveSessionFile() -- 982
	end -- 982
	if customSessionFile ~= "" then -- 982
		return (customSessionFile .. ".slot") .. tostring(slot) -- 985
	end -- 985
	return ("slots/slot_" .. tostring(slot)) .. ".sav" -- 987
end -- 980
function ____exports.setSessionFile(path) -- 990
	customSessionFile = path -- 991
end -- 990
function ____exports.getSessionFile() -- 994
	return effectiveSessionFile() -- 995
end -- 994
function ____exports.nowUnixSeconds() -- 998
	local g = _G -- 999
	local ____temp_0 -- 1000
	if g.os ~= nil then -- 1000
		____temp_0 = g.os.time -- 1000
	else -- 1000
		____temp_0 = nil -- 1000
	end -- 1000
	local timeFn = ____temp_0 -- 1000
	if type(timeFn) == "function" then -- 1000
		local t = timeFn() -- 1002
		if type(t) == "number" and t > 0 then -- 1002
			return math.floor(t) -- 1004
		end -- 1004
	end -- 1004
	return 0 -- 1007
end -- 998
function ____exports.formatSavedAt(ts) -- 1010
	if ts <= 0 then -- 1010
		return "" -- 1012
	end -- 1012
	local g = _G -- 1014
	local ____temp_1 -- 1015
	if g.os ~= nil then -- 1015
		____temp_1 = g.os.date -- 1015
	else -- 1015
		____temp_1 = nil -- 1015
	end -- 1015
	local dateFn = ____temp_1 -- 1015
	if type(dateFn) == "function" then -- 1015
		do -- 1015
			local function ____catch() -- 1015
				return true, "" -- 1021
			end -- 1021
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 1021
				return true, dateFn("%Y-%m-%d %H:%M", ts) -- 1018
			end) -- 1018
			if not ____try then -- 1018
				____hasReturned, ____returnValue = ____catch() -- 1018
			end -- 1018
			if ____hasReturned then -- 1018
				return ____returnValue -- 1017
			end -- 1017
		end -- 1017
	end -- 1017
	return "" -- 1024
end -- 1010
function ____exports.formatPlayDuration(sec) -- 1027
	local total = math.max( -- 1028
		0, -- 1028
		math.floor(sec) -- 1028
	) -- 1028
	if total <= 0 then -- 1028
		return "" -- 1030
	end -- 1030
	local h = math.floor(total / 3600) -- 1032
	local m = math.floor(total % 3600 / 60) -- 1033
	local s = total % 60 -- 1034
	local mm = m < 10 and "0" .. tostring(m) or "" .. tostring(m) -- 1035
	local ss = s < 10 and "0" .. tostring(s) or "" .. tostring(s) -- 1036
	if h > 0 then -- 1036
		return (((tostring(h) .. ":") .. mm) .. ":") .. ss -- 1038
	end -- 1038
	return (mm .. ":") .. ss -- 1040
end -- 1027
local function parseBoolField(raw, fallback) -- 1043
	if raw == nil then -- 1043
		return fallback -- 1045
	end -- 1045
	if raw == "true" or raw == "1" then -- 1045
		return true -- 1048
	end -- 1048
	if raw == "false" or raw == "0" then -- 1048
		return false -- 1051
	end -- 1051
	return nil -- 1053
end -- 1043
local function parseListField(raw) -- 1056
	if raw == nil or raw == "" then -- 1056
		return {} -- 1058
	end -- 1058
	local parts = __TS__StringSplit(raw, ",") -- 1060
	local out = {} -- 1061
	local i = 0 -- 1062
	do -- 1062
		i = 0 -- 1063
		while i < #parts do -- 1063
			local item = __TS__StringTrim(parts[i + 1]) -- 1064
			if item ~= "" then -- 1064
				out[#out + 1] = item -- 1066
			end -- 1066
			i = i + 1 -- 1063
		end -- 1063
	end -- 1063
	return out -- 1069
end -- 1056
local function parseGateEnemies(raw) -- 1072
	if raw == nil then -- 1072
		return nil -- 1073
	end -- 1073
	local enemies = {} -- 1074
	for ____, item in ipairs(parseListField(raw)) do -- 1075
		local fields = __TS__StringSplit(item, ":") -- 1076
		if #fields ~= 4 or fields[2] ~= "0" and fields[2] ~= "1" then -- 1076
			return nil -- 1077
		end -- 1077
		local x = intOf(fields[1], -1) -- 1078
		local warnT = intOf(fields[3], -1) -- 1079
		local fireCd = intOf(fields[4], -1) -- 1080
		if x < 0 or warnT < 0 or fireCd < 0 then -- 1080
			return nil -- 1081
		end -- 1081
		enemies[#enemies + 1] = {x = x, alive = fields[2] == "1", warnT = warnT, fireCd = fireCd} -- 1082
	end -- 1082
	return enemies -- 1084
end -- 1072
function ____exports.formatSession(s) -- 1087
	return table.concat( -- 1088
		{ -- 1088
			"version=" .. tostring(____exports.SESSION_VERSION), -- 1089
			"roomKey=" .. s.roomKey, -- 1090
			"checkpoint=" .. tostring(math.floor(s.checkpoint + 0.5)), -- 1091
			"seed=" .. tostring(math.floor(s.seed + 0.5)), -- 1092
			"route=" .. s.route, -- 1093
			"hp=" .. tostring(math.floor(s.hp + 0.5)), -- 1094
			"maxHp=" .. tostring(math.floor(s.maxHp + 0.5)), -- 1095
			"hpAtGate=" .. tostring(math.floor(s.hpAtGate + 0.5)), -- 1096
			"maxHpAtGate=" .. tostring(math.floor(s.maxHpAtGate + 0.5)), -- 1097
			"settled=" .. (s.settled and "true" or "false"), -- 1098
			"phase=" .. s.phase, -- 1099
			"countTick=" .. tostring(math.floor(s.countTick + 0.5)), -- 1100
			"phaseTick=" .. tostring(math.floor(s.phaseTick + 0.5)), -- 1101
			"handTicks=" .. tostring(math.floor(s.handTicks + 0.5)), -- 1102
			"handDone=" .. (s.handDone and "true" or "false"), -- 1103
			"lineSaid=" .. (s.lineSaid and "true" or "false"), -- 1104
			"tied=" .. (s.tied and "true" or "false"), -- 1105
			"carry=" .. (s.carry and "true" or "false"), -- 1106
			"escortDone=" .. (s.escortDone and "true" or "false"), -- 1107
			"craftedWeapon=" .. s.craftedWeapon, -- 1108
			"equippedWeapon=" .. s.equippedWeapon, -- 1109
			"wood=" .. tostring(math.floor(s.wood + 0.5)), -- 1110
			"bell=" .. tostring(math.floor(s.bell + 0.5)), -- 1111
			"scrap=" .. tostring(math.floor(s.scrap + 0.5)), -- 1112
			"wedge=" .. tostring(math.floor(s.wedge + 0.5)), -- 1113
			"ammo=" .. tostring(math.floor(s.ammo + 0.5)), -- 1114
			"shield=" .. tostring(math.floor(s.shield + 0.5)), -- 1115
			"pass=" .. tostring(math.floor(s.pass + 0.5)), -- 1116
			"quickbelt=" .. tostring(math.floor(s.quickbelt + 0.5)), -- 1117
			"taken=" .. table.concat(s.taken, ","), -- 1118
			"segments=" .. table.concat(s.segments, ","), -- 1119
			"cartAxle=" .. tostring(math.floor(s.cartAxle + 0.5)), -- 1120
			"cartDocked=" .. (s.cartDocked and "true" or "false"), -- 1121
			"campaignRoute=" .. (s.campaignRoute or ""), -- 1122
			"joined=" .. (s.joined == true and "true" or "false"), -- 1123
			"c1Latch=" .. (s.c1Latch == true and "true" or "false"), -- 1124
			"c2Latch=" .. (s.c2Latch == true and "true" or "false"), -- 1125
			"talentSeed=" .. tostring(math.floor((s.talentSeed or 0) + 0.5)), -- 1126
			"talentRoom=" .. (s.talentRoom or ""), -- 1127
			"talentOffers=" .. (s.talentOffers == nil and "" or table.concat(s.talentOffers, ",")), -- 1128
			"talentRanks=" .. (s.talentRanks == nil and "" or table.concat(s.talentRanks, ",")), -- 1129
			"escortAttempt=" .. tostring(math.floor((s.escortAttempt or 1) + 0.5)), -- 1130
			"escortVariant=" .. tostring(math.floor((s.escortVariant or 0) + 0.5)), -- 1131
			"talentDeferred=" .. (s.talentDeferred == true and "true" or "false"), -- 1132
			"talentVitality=" .. tostring(math.floor((s.talentVitality or 0) + 0.5)), -- 1133
			"talentReload=" .. tostring(math.floor((s.talentReload or 0) + 0.5)), -- 1134
			"talentGuard=" .. tostring(math.floor((s.talentGuard or 0) + 0.5)), -- 1135
			"talentCraft=" .. tostring(math.floor((s.talentCraft or 0) + 0.5)), -- 1136
			"props=" .. (s.props == nil and "" or table.concat(s.props, ",")), -- 1137
			"playerX=" .. tostring(s.playerX == nil and -1 or math.floor(s.playerX + 0.5)), -- 1138
			"playerY=" .. tostring(s.playerY == nil and 0 or math.floor(s.playerY + 0.5)), -- 1139
			"playerDepth=" .. tostring(s.playerDepth == nil and 0 or math.floor(s.playerDepth + 0.5)), -- 1140
			"partnerX=" .. tostring(s.partnerX == nil and -1 or math.floor(s.partnerX + 0.5)), -- 1141
			"partnerY=" .. tostring(s.partnerY == nil and 0 or math.floor(s.partnerY + 0.5)), -- 1142
			"partnerDepth=" .. tostring(s.partnerDepth == nil and 0 or math.floor(s.partnerDepth + 0.5)), -- 1143
			"bracedShieldHp=" .. tostring(math.max( -- 1144
				0, -- 1144
				math.floor((s.bracedShieldHp or 0) + 0.5) -- 1144
			)), -- 1144
			"gateTick=" .. tostring(math.floor((s.gateTick or 0) + 0.5)), -- 1145
			"gateEnemies=" .. table.concat( -- 1146
				__TS__ArrayMap( -- 1146
					s.gateEnemies or ({}), -- 1146
					function(____, e) return table.concat( -- 1146
						{ -- 1147
							math.max( -- 1147
								0, -- 1147
								math.floor(e.x + 0.5) -- 1147
							), -- 1147
							e.alive and 1 or 0, -- 1147
							math.max( -- 1147
								0, -- 1147
								math.floor(e.warnT + 0.5) -- 1147
							), -- 1147
							math.max( -- 1147
								0, -- 1147
								math.floor(e.fireCd + 0.5) -- 1147
							) -- 1147
						}, -- 1147
						":" -- 1147
					) end -- 1147
				), -- 1147
				"," -- 1147
			), -- 1147
			"gateInvuln=" .. tostring(s.gateInvuln or 0), -- 1148
			"gateFailCount=" .. tostring(s.gateFailCount or 0), -- 1149
			"gateNeedConfirm=" .. (s.gateNeedConfirm == true and "true" or "false"), -- 1150
			"hasBottle=" .. (s.hasBottle == true and "true" or "false"), -- 1151
			"villagePassed=" .. (s.villagePassed == true and "true" or "false"), -- 1152
			"savedAt=" .. tostring(math.floor((s.savedAt ~= nil and s.savedAt > 0 and s.savedAt or ____exports.nowUnixSeconds()) + 0.5)), -- 1153
			"playSeconds=" .. tostring(math.max( -- 1154
				0, -- 1154
				math.floor((s.playSeconds or 0) + 0.5) -- 1154
			)), -- 1154
			"" -- 1155
		}, -- 1155
		"\n" -- 1156
	) -- 1156
end -- 1087
function ____exports.parseSession(text) -- 1159
	if #text == 0 then -- 1159
		return {ok = false, status = "corrupt", reason = "局中存档为空"} -- 1161
	end -- 1161
	local fields = readFields(text) -- 1163
	local verRaw = fields.version -- 1164
	if verRaw == nil then -- 1164
		return {ok = false, status = "corrupt", reason = "缺少 version 行"} -- 1166
	end -- 1166
	local ver = intOf(verRaw, -1) -- 1168
	if ver < 1 then -- 1168
		return {ok = false, status = "corrupt", reason = "version 非法"} -- 1170
	end -- 1170
	if ver > ____exports.SESSION_VERSION then -- 1170
		return { -- 1173
			ok = false, -- 1173
			status = "unsupported", -- 1173
			reason = (("局中存档版本 " .. tostring(ver)) .. " 高于当前 ") .. tostring(____exports.SESSION_VERSION) -- 1173
		} -- 1173
	end -- 1173
	local roomKey = fields.roomKey -- 1176
	if roomKey == nil or roomKey == "" then -- 1176
		return {ok = false, status = "corrupt", reason = "缺少 roomKey"} -- 1178
	end -- 1178
	if roomIndexByKey(roomKey) < 0 then -- 1178
		return {ok = false, status = "unsupported", reason = "当前版本不含存档中的关卡"} -- 1181
	end -- 1181
	local routeRaw = fields.route or "" -- 1183
	if routeRaw ~= "" and routeRaw ~= "child" and routeRaw ~= "soldier" then -- 1183
		return {ok = false, status = "corrupt", reason = "route 取值非法"} -- 1185
	end -- 1185
	local settled = parseBoolField(fields.settled, false) -- 1187
	local handDone = parseBoolField(fields.handDone, false) -- 1188
	local lineSaid = parseBoolField(fields.lineSaid, false) -- 1189
	local tied = parseBoolField(fields.tied, false) -- 1190
	local carry = parseBoolField(fields.carry, false) -- 1191
	local escortDone = parseBoolField(fields.escortDone, false) -- 1192
	local cartDocked = parseBoolField(fields.cartDocked, false) -- 1193
	local joined = parseBoolField(fields.joined, false) -- 1194
	local c1Latch = parseBoolField(fields.c1Latch, false) -- 1195
	local c2Latch = parseBoolField(fields.c2Latch, false) -- 1196
	if settled == nil or handDone == nil or lineSaid == nil or tied == nil or carry == nil or escortDone == nil or cartDocked == nil or joined == nil or c1Latch == nil or c2Latch == nil then -- 1196
		return {ok = false, status = "corrupt", reason = "布尔字段非法"} -- 1200
	end -- 1200
	local campRouteRaw = fields.campaignRoute or "" -- 1202
	if campRouteRaw ~= "" and campRouteRaw ~= "outer" and campRouteRaw ~= "drygoods" then -- 1202
		return {ok = false, status = "corrupt", reason = "campaignRoute 取值非法"} -- 1204
	end -- 1204
	local hp = intOf(fields.hp or "3", -1) -- 1206
	local maxHp = intOf(fields.maxHp or "3", -1) -- 1207
	if hp < 0 or maxHp <= 0 then -- 1207
		return {ok = false, status = "corrupt", reason = "血量字段非法"} -- 1209
	end -- 1209
	return { -- 1211
		ok = true, -- 1212
		status = "ok", -- 1213
		reason = "ok", -- 1214
		state = { -- 1215
			roomKey = roomKey, -- 1216
			checkpoint = intOf(fields.checkpoint or "0", 0), -- 1217
			seed = intOf(fields.seed or "20261124", 20261124), -- 1218
			route = routeRaw, -- 1219
			hp = hp, -- 1220
			maxHp = maxHp, -- 1221
			hpAtGate = intOf(fields.hpAtGate or "-1", -1), -- 1222
			maxHpAtGate = intOf(fields.maxHpAtGate or "-1", -1), -- 1223
			settled = settled, -- 1224
			phase = fields.phase or "", -- 1225
			countTick = math.max( -- 1226
				0, -- 1226
				intOf(fields.countTick or "0", 0) -- 1226
			), -- 1226
			phaseTick = math.max( -- 1227
				0, -- 1227
				intOf(fields.phaseTick or "0", 0) -- 1227
			), -- 1227
			handTicks = math.max( -- 1228
				0, -- 1228
				intOf(fields.handTicks or "0", 0) -- 1228
			), -- 1228
			handDone = handDone, -- 1229
			lineSaid = lineSaid, -- 1230
			tied = tied, -- 1231
			carry = carry, -- 1232
			escortDone = escortDone, -- 1233
			craftedWeapon = fields.craftedWeapon or "", -- 1234
			equippedWeapon = fields.equippedWeapon or "", -- 1235
			wood = math.max( -- 1236
				0, -- 1236
				intOf(fields.wood or "0", 0) -- 1236
			), -- 1236
			bell = math.max( -- 1237
				0, -- 1237
				intOf(fields.bell or "0", 0) -- 1237
			), -- 1237
			scrap = math.max( -- 1238
				0, -- 1238
				intOf(fields.scrap or "0", 0) -- 1238
			), -- 1238
			wedge = math.max( -- 1239
				0, -- 1239
				intOf(fields.wedge or "0", 0) -- 1239
			), -- 1239
			ammo = math.max( -- 1240
				0, -- 1240
				intOf(fields.ammo or "0", 0) -- 1240
			), -- 1240
			shield = math.max( -- 1241
				0, -- 1241
				intOf(fields.shield or "0", 0) -- 1241
			), -- 1241
			pass = math.max( -- 1242
				0, -- 1242
				intOf(fields.pass or "0", 0) -- 1242
			), -- 1242
			quickbelt = math.max( -- 1243
				0, -- 1243
				intOf(fields.quickbelt or "0", 0) -- 1243
			), -- 1243
			taken = parseListField(fields.taken), -- 1244
			segments = parseListField(fields.segments), -- 1245
			cartAxle = intOf(fields.cartAxle or "0", 0), -- 1246
			cartDocked = cartDocked, -- 1247
			campaignRoute = campRouteRaw, -- 1248
			joined = joined, -- 1249
			c1Latch = c1Latch, -- 1250
			c2Latch = c2Latch, -- 1251
			talentSeed = math.max( -- 1252
				0, -- 1252
				intOf(fields.talentSeed or "0", 0) -- 1252
			), -- 1252
			talentRoom = fields.talentRoom or "", -- 1253
			talentOffers = parseListField(fields.talentOffers), -- 1254
			talentRanks = parseListField(fields.talentRanks), -- 1255
			escortAttempt = math.max( -- 1256
				1, -- 1256
				intOf(fields.escortAttempt or "1", 1) -- 1256
			), -- 1256
			escortVariant = math.max( -- 1257
				0, -- 1257
				intOf(fields.escortVariant or "0", 0) -- 1257
			), -- 1257
			talentDeferred = parseBoolField(fields.talentDeferred, false) == true, -- 1258
			talentVitality = math.max( -- 1259
				0, -- 1259
				intOf(fields.talentVitality or "0", 0) -- 1259
			), -- 1259
			talentReload = math.max( -- 1260
				0, -- 1260
				intOf(fields.talentReload or "0", 0) -- 1260
			), -- 1260
			talentGuard = math.max( -- 1261
				0, -- 1261
				intOf(fields.talentGuard or "0", 0) -- 1261
			), -- 1261
			talentCraft = math.max( -- 1262
				0, -- 1262
				intOf(fields.talentCraft or "0", 0) -- 1262
			), -- 1262
			props = parseListField(fields.props), -- 1263
			playerX = intOf(fields.playerX or "-1", -1), -- 1264
			playerY = intOf(fields.playerY or "0", 0), -- 1265
			playerDepth = intOf(fields.playerDepth or "0", 0), -- 1266
			partnerX = fields.partnerX ~= nil and intOf(fields.partnerX, -1) or nil, -- 1267
			partnerY = fields.partnerY ~= nil and intOf(fields.partnerY, 0) or nil, -- 1268
			partnerDepth = fields.partnerDepth ~= nil and intOf(fields.partnerDepth, 0) or nil, -- 1269
			bracedShieldHp = math.max( -- 1270
				0, -- 1270
				intOf(fields.bracedShieldHp or "0", 0) -- 1270
			), -- 1270
			gateTick = math.max( -- 1271
				0, -- 1271
				intOf(fields.gateTick or "0", 0) -- 1271
			), -- 1271
			gateEnemies = parseGateEnemies(fields.gateEnemies), -- 1272
			gateInvuln = math.max( -- 1273
				0, -- 1273
				intOf(fields.gateInvuln or "0", 0) -- 1273
			), -- 1273
			gateFailCount = math.max( -- 1274
				0, -- 1274
				intOf(fields.gateFailCount or "0", 0) -- 1274
			), -- 1274
			gateNeedConfirm = parseBoolField(fields.gateNeedConfirm, false) == true, -- 1275
			hasBottle = parseBoolField(fields.hasBottle, false) == true, -- 1276
			villagePassed = parseBoolField(fields.villagePassed, false) == true, -- 1277
			savedAt = math.max( -- 1278
				0, -- 1278
				intOf(fields.savedAt or "0", 0) -- 1278
			), -- 1278
			playSeconds = math.max( -- 1279
				0, -- 1279
				intOf(fields.playSeconds or "0", 0) -- 1279
			) -- 1279
		} -- 1279
	} -- 1279
end -- 1159
local function legacySlotRel(slot) -- 1284
	return slot == "auto" and ____exports.LEGACY_SESSION_FILE or ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav" -- 1285
end -- 1284
--- 自动档历史代候选（仅受管自动档；手动槽不轮转）。
local function sessionHistoryCandidates(target, slot, useBackups) -- 1291
	local out = {} -- 1292
	if slot ~= "auto" or not useBackups then -- 1292
		return out -- 1294
	end -- 1294
	local generation = 1 -- 1296
	do -- 1296
		while generation <= ____exports.AUTOSAVE_HISTORY do -- 1296
			local path = historyPathFor(target, generation) -- 1298
			if ops:exist(path) then -- 1298
				out[#out + 1] = path -- 1300
			end -- 1300
			generation = generation + 1 -- 1297
		end -- 1297
	end -- 1297
	return out -- 1303
end -- 1291
--- 局中档恢复候选：本布局 .tmp/.prev → 自动档历史代 → 旧版 watch-save/ 布局。
local function sessionRecoveryCandidates(target, slot, useBackups) -- 1307
	local out = { -- 1308
		target .. ".tmp", -- 1308
		prevPathFor(target, useBackups) -- 1308
	} -- 1308
	local history = sessionHistoryCandidates(target, slot, useBackups) -- 1309
	local i = 0 -- 1310
	do -- 1310
		i = 0 -- 1311
		while i < #history do -- 1311
			out[#out + 1] = history[i + 1] -- 1312
			i = i + 1 -- 1311
		end -- 1311
	end -- 1311
	if useBackups then -- 1311
		local legacy = legacyRecoveryCandidates( -- 1315
			legacySlotRel(slot), -- 1315
			true, -- 1315
			____exports.getSlotFile(slot) -- 1315
		) -- 1315
		do -- 1315
			i = 0 -- 1316
			while i < #legacy do -- 1316
				out[#out + 1] = legacy[i + 1] -- 1317
				i = i + 1 -- 1316
			end -- 1316
		end -- 1316
	end -- 1316
	return out -- 1320
end -- 1307
local function loadSessionAtPath(relFile, useBackups, slot) -- 1323
	local target = absPath(relFile) -- 1324
	local candidates = sessionRecoveryCandidates(target, slot, useBackups) -- 1325
	if not ops:exist(target) then -- 1325
		return readRecoveryFiles(target, candidates, ____exports.parseSession, "无局中存档") -- 1327
	end -- 1327
	local parsed = ____exports.parseSession(loadText(target)) -- 1329
	if parsed.ok and parsed.state ~= nil then -- 1329
		local tmp = target .. ".tmp" -- 1331
		if ops:exist(tmp) and sameContent(tmp, target) then -- 1331
			ops:remove(tmp) -- 1333
		end -- 1333
		return { -- 1335
			state = parsed.state, -- 1335
			status = "ok", -- 1335
			detail = "局中存档读取成功", -- 1335
			recovered = false, -- 1335
			backup = "" -- 1335
		} -- 1335
	end -- 1335
	if parsed.status == "corrupt" then -- 1335
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 1338
		if broken ~= "" then -- 1338
			for ____, candidate in ipairs(candidates) do -- 1340
				do -- 1340
					if not ops:exist(candidate) then -- 1340
						goto __continue253 -- 1342
					end -- 1342
					local consume = candidate == target .. ".tmp" -- 1344
					if not restoreFrom(candidate, target, not consume, ____exports.parseSession) then -- 1344
						goto __continue253 -- 1346
					end -- 1346
					local p = ____exports.parseSession(loadText(target)) -- 1348
					return { -- 1349
						state = p.state, -- 1350
						status = "ok", -- 1350
						detail = ("原局中存档损坏，已用" .. recoveryLabel(candidate)) .. " 恢复", -- 1351
						recovered = true, -- 1352
						backup = broken -- 1352
					} -- 1352
				end -- 1352
				::__continue253:: -- 1352
			end -- 1352
		end -- 1352
		return { -- 1356
			state = nil, -- 1356
			status = "corrupt", -- 1356
			detail = parsed.reason, -- 1356
			recovered = false, -- 1356
			backup = broken -- 1356
		} -- 1356
	end -- 1356
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 1358
	return { -- 1359
		state = nil, -- 1359
		status = "unsupported", -- 1359
		detail = parsed.reason, -- 1359
		recovered = false, -- 1359
		backup = backup -- 1359
	} -- 1359
end -- 1323
local function peekSlotSummary(slot) -- 1362
	local rel = ____exports.getSlotFile(slot) -- 1363
	local useBackups = isManagedSession() -- 1364
	local target = absPath(rel) -- 1365
	local empty = { -- 1366
		id = slot, -- 1367
		exists = false, -- 1368
		status = "missing", -- 1369
		roomKey = "", -- 1370
		route = "", -- 1371
		hp = 0, -- 1372
		maxHp = 0, -- 1373
		savedAt = 0, -- 1374
		playSeconds = 0, -- 1375
		recovered = false -- 1376
	} -- 1376
	local candidates = {{path = target, rec = false}} -- 1378
	local recovery = sessionRecoveryCandidates(target, slot, useBackups) -- 1379
	local candidateIdx = 0 -- 1380
	do -- 1380
		while candidateIdx < #recovery do -- 1380
			candidates[#candidates + 1] = {path = recovery[candidateIdx + 1], rec = true} -- 1382
			candidateIdx = candidateIdx + 1 -- 1381
		end -- 1381
	end -- 1381
	local unreadableStatus = "missing" -- 1384
	local i = 0 -- 1385
	do -- 1385
		i = 0 -- 1386
		while i < #candidates do -- 1386
			do -- 1386
				local c = candidates[i + 1] -- 1387
				if not ops:exist(c.path) then -- 1387
					goto __continue261 -- 1389
				end -- 1389
				local parsed = ____exports.parseSession(loadText(c.path)) -- 1391
				if parsed.ok and parsed.state ~= nil then -- 1391
					return { -- 1393
						id = slot, -- 1394
						exists = true, -- 1395
						status = "ok", -- 1396
						roomKey = parsed.state.roomKey, -- 1397
						route = parsed.state.route, -- 1398
						hp = parsed.state.hp, -- 1399
						maxHp = parsed.state.maxHp, -- 1400
						savedAt = parsed.state.savedAt or 0, -- 1401
						playSeconds = parsed.state.playSeconds or 0, -- 1402
						recovered = c.rec -- 1403
					} -- 1403
				end -- 1403
				if unreadableStatus == "missing" then -- 1403
					unreadableStatus = parsed.status -- 1406
				end -- 1406
				if not c.rec and parsed.status == "unsupported" then -- 1406
					break -- 1407
				end -- 1407
			end -- 1407
			::__continue261:: -- 1407
			i = i + 1 -- 1386
		end -- 1386
	end -- 1386
	empty.status = unreadableStatus -- 1409
	return empty -- 1410
end -- 1362
function ____exports.hasSlotSave(slot) -- 1413
	return peekSlotSummary(slot).exists -- 1414
end -- 1413
function ____exports.loadSlot(slot) -- 1417
	____exports.ensureSaveLayout() -- 1418
	return loadSessionAtPath( -- 1419
		____exports.getSlotFile(slot), -- 1419
		isManagedSession(), -- 1419
		slot -- 1419
	) -- 1419
end -- 1417
function ____exports.saveSlot(slot, state) -- 1422
	if roomIndexByKey(state.roomKey) < 0 then -- 1422
		return false -- 1423
	end -- 1423
	____exports.ensureSaveLayout() -- 1424
	return writeSaveFile( -- 1426
		absPath(____exports.getSlotFile(slot)), -- 1427
		____exports.formatSession(state), -- 1427
		isManagedSession(), -- 1427
		____exports.parseSession, -- 1427
		"", -- 1427
		slot == "auto" -- 1427
	) -- 1427
end -- 1422
function ____exports.deleteSlot(slot) -- 1431
	return removeSaveFiles( -- 1432
		absPath(____exports.getSlotFile(slot)), -- 1432
		isManagedSession() -- 1432
	) -- 1432
end -- 1431
function ____exports.listSaveSlots() -- 1435
	return { -- 1436
		peekSlotSummary("auto"), -- 1437
		peekSlotSummary(1), -- 1438
		peekSlotSummary(2), -- 1439
		peekSlotSummary(3) -- 1440
	} -- 1440
end -- 1435
function ____exports.hasAnySaveSlot() -- 1444
	return ____exports.hasSlotSave("auto") or ____exports.hasSlotSave(1) or ____exports.hasSlotSave(2) or ____exports.hasSlotSave(3) -- 1445
end -- 1444
function ____exports.hasSessionSave() -- 1448
	return ____exports.hasSlotSave("auto") -- 1449
end -- 1448
function ____exports.loadSession() -- 1452
	return ____exports.loadSlot("auto") -- 1453
end -- 1452
function ____exports.saveSession(state) -- 1456
	return ____exports.saveSlot("auto", state) -- 1457
end -- 1456
--- 自动档整组文件（主件 / .tmp / .prev / 历史代 / 旧布局候选）。
-- 开新局、片尾与"清除全部存档"都按整组处理，避免删了主件又被恢复件复活。
local function autoSessionGroup() -- 1464
	____exports.ensureSaveLayout() -- 1465
	local target = absPath(____exports.getSlotFile("auto")) -- 1466
	local useBackups = isManagedSession() -- 1467
	local files = {} -- 1468
	local candidates = __TS__ArrayConcat( -- 1469
		{ -- 1469
			target, -- 1469
			target .. ".tmp", -- 1469
			prevPathFor(target, useBackups) -- 1469
		}, -- 1469
		sessionRecoveryCandidates(target, "auto", useBackups) -- 1470
	) -- 1470
	local i = 0 -- 1472
	do -- 1472
		i = 0 -- 1473
		while i < #candidates do -- 1473
			do -- 1473
				local path = candidates[i + 1] -- 1474
				if not ops:exist(path) then -- 1474
					goto __continue278 -- 1475
				end -- 1475
				if __TS__ArraySome( -- 1475
					files, -- 1476
					function(____, file) return file.path == path end -- 1476
				) then -- 1476
					goto __continue278 -- 1476
				end -- 1476
				local text = ops:load(path) -- 1477
				if text == nil then -- 1477
					goto __continue278 -- 1478
				end -- 1478
				files[#files + 1] = { -- 1479
					path = path, -- 1479
					status = ____exports.parseSession(text).status -- 1479
				} -- 1479
			end -- 1479
			::__continue278:: -- 1479
			i = i + 1 -- 1473
		end -- 1473
	end -- 1473
	return files -- 1481
end -- 1464
function ____exports.clearSession() -- 1484
	local target = absPath(____exports.getSlotFile("auto")) -- 1486
	local useBackups = isManagedSession() -- 1487
	local files = autoSessionGroup() -- 1488
	local needsBackup = __TS__ArraySome( -- 1489
		files, -- 1489
		function(____, file) return file.status ~= "ok" end -- 1489
	) -- 1489
	if needsBackup then -- 1489
		for ____, file in ipairs(files) do -- 1492
			local suffix = file.status == "ok" and ".reset" or "." .. file.status -- 1493
			if backupCorrupt(file.path, suffix, useBackups) == "" then -- 1493
				return false -- 1494
			end -- 1494
		end -- 1494
	end -- 1494
	for ____, file in ipairs(files) do -- 1497
		if not ops:remove(file.path) then -- 1497
			return false -- 1499
		end -- 1499
	end -- 1499
	return removeSaveFiles(target, useBackups) -- 1502
end -- 1484
--- 所有槽位（自动档 + 三个手动槽）中最近一次保存的槽位；用于「继续游戏」读最近进度。
function ____exports.findMostRecentSlot() -- 1506
	local slots = ____exports.listSaveSlots() -- 1507
	local best -- 1508
	local i = 0 -- 1509
	do -- 1509
		i = 0 -- 1510
		while i < #slots do -- 1510
			do -- 1510
				local slot = slots[i + 1] -- 1511
				if not slot.exists then -- 1511
					goto __continue294 -- 1512
				end -- 1512
				if best == nil then -- 1512
					best = slot -- 1514
					goto __continue294 -- 1515
				end -- 1515
				if slot.savedAt > best.savedAt then -- 1515
					best = slot -- 1519
				end -- 1519
			end -- 1519
			::__continue294:: -- 1519
			i = i + 1 -- 1510
		end -- 1510
	end -- 1510
	return best ~= nil and best.id or nil -- 1522
end -- 1506
--- 清除全部存档（设置/存档页「清除全部存档」入口）。
-- 先逐份隔离到 backups/*.reset（或测试隔离路径旁的 .reset），全部备份成功后才删除；
-- 任何一步失败都保留现场并返回 false。旧布局文件未迁移时也一并处理，避免删除后复活。
function ____exports.clearAllSaves() -- 1530
	____exports.ensureSaveLayout() -- 1531
	local files = {} -- 1532
	local function add(path, parse) -- 1533
		if not ops:exist(path) then -- 1533
			return -- 1534
		end -- 1534
		if __TS__ArraySome( -- 1534
			files, -- 1535
			function(____, file) return file.path == path end -- 1535
		) then -- 1535
			return -- 1535
		end -- 1535
		files[#files + 1] = { -- 1536
			path = path, -- 1536
			status = parse(loadText(path)).status -- 1536
		} -- 1536
	end -- 1533
	local profileTarget = absPath(effectiveSaveFile()) -- 1538
	local profileBackups = isManagedProfile() -- 1539
	add(profileTarget, parseSave) -- 1540
	add(profileTarget .. ".tmp", parseSave) -- 1541
	add( -- 1542
		prevPathFor(profileTarget, profileBackups), -- 1542
		parseSave -- 1542
	) -- 1542
	local profileLegacy = isManagedProfile() and legacyRecoveryCandidates(____exports.SAVE_FILE, true, ____exports.PROFILE_FILE) or ({}) -- 1543
	local i = 0 -- 1544
	do -- 1544
		i = 0 -- 1545
		while i < #profileLegacy do -- 1545
			add(profileLegacy[i + 1], parseSave) -- 1546
			i = i + 1 -- 1545
		end -- 1545
	end -- 1545
	local autoGroup = autoSessionGroup() -- 1548
	do -- 1548
		i = 0 -- 1549
		while i < #autoGroup do -- 1549
			add(autoGroup[i + 1].path, ____exports.parseSession) -- 1550
			i = i + 1 -- 1549
		end -- 1549
	end -- 1549
	local slot = 1 -- 1552
	do -- 1552
		while slot <= ____exports.SAVE_SLOT_COUNT do -- 1552
			local slotId = slot == 1 and 1 or (slot == 2 and 2 or 3) -- 1554
			local target = absPath(____exports.getSlotFile(slotId)) -- 1555
			local backups = isManagedSession() -- 1556
			add(target, ____exports.parseSession) -- 1557
			add(target .. ".tmp", ____exports.parseSession) -- 1558
			add( -- 1559
				prevPathFor(target, backups), -- 1559
				____exports.parseSession -- 1559
			) -- 1559
			local legacy = isManagedSession() and legacyRecoveryCandidates( -- 1560
				legacySlotRel(slotId), -- 1560
				true, -- 1560
				____exports.getSlotFile(slotId) -- 1560
			) or ({}) -- 1560
			local k = 0 -- 1561
			do -- 1561
				k = 0 -- 1562
				while k < #legacy do -- 1562
					add(legacy[k + 1], ____exports.parseSession) -- 1563
					k = k + 1 -- 1562
				end -- 1562
			end -- 1562
			slot = slot + 1 -- 1553
		end -- 1553
	end -- 1553
	if #files == 0 then -- 1553
		____exports.clearProfilePending() -- 1567
		return true -- 1568
	end -- 1568
	local managedBackups = isManagedProfile() and isManagedSession() -- 1570
	do -- 1570
		i = 0 -- 1571
		while i < #files do -- 1571
			local suffix = files[i + 1].status == "ok" and ".reset" or "." .. files[i + 1].status -- 1572
			if backupCorrupt(files[i + 1].path, suffix, managedBackups) == "" then -- 1572
				return false -- 1574
			end -- 1574
			i = i + 1 -- 1571
		end -- 1571
	end -- 1571
	do -- 1571
		i = 0 -- 1577
		while i < #files do -- 1577
			if not ops:remove(files[i + 1].path) then -- 1577
				return false -- 1579
			end -- 1579
			i = i + 1 -- 1577
		end -- 1577
	end -- 1577
	____exports.clearProfilePending() -- 1582
	return true -- 1583
end -- 1530
return ____exports -- 1530