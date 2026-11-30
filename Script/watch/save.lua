-- [ts]: save.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringEndsWith = ____lualib.__TS__StringEndsWith -- 1
local __TS__StringCharAt = ____lualib.__TS__StringCharAt -- 1
local __TS__StringSubstring = ____lualib.__TS__StringSubstring -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local isPortableSaveLayout, effectiveSaveFile, usePortableBackupsForProfile, absPath, baseNameOf, ensureDir, prevPathFor, readFields, intOf, formatSave, parseSave, normalize, sameContent, matchesText, backupCorrupt, copyVerified, preserveUnrecognizedFile, dirOf, writeSaveFile, ops, fault, customSaveFile -- 1
local ____Dora = require("Dora") -- 11
local Content = ____Dora.Content -- 11
local ____run = require("Script.watch.run") -- 12
local isMuseumPhase = ____run.isMuseumPhase -- 12
local ____target_types = require("Script.watch.target_types") -- 13
local getReleaseConfig = ____target_types.getReleaseConfig -- 13
function isPortableSaveLayout() -- 23
	local cfg = getReleaseConfig() -- 24
	return cfg ~= nil and cfg.saveLayout == "portable" -- 25
end -- 25
function effectiveSaveFile() -- 91
	if customSaveFile ~= "" then -- 91
		return customSaveFile -- 93
	end -- 93
	return isPortableSaveLayout() and ____exports.PORTABLE_PROFILE_FILE or ____exports.SAVE_FILE -- 95
end -- 95
function usePortableBackupsForProfile() -- 98
	return customSaveFile == "" and isPortableSaveLayout() -- 99
end -- 99
function absPath(path) -- 103
	if #path > 0 and (string.sub(path, 1, 1) == "/" or string.sub(path, 1, 1) == "\\") then -- 103
		return path -- 105
	end -- 105
	if #path >= 2 and string.sub(path, 2, 2) == ":" then -- 105
		return path -- 108
	end -- 108
	local base = Content.writablePath -- 110
	local sep = (string.find(base, "\\", nil, true) or 0) - 1 >= 0 and (string.find(base, "/", nil, true) or 0) - 1 < 0 and "\\" or "/" -- 111
	local norm = sep == "\\" and table.concat( -- 112
		__TS__StringSplit(path, "/"), -- 112
		"\\" -- 112
	) or path -- 112
	local trimmed = (__TS__StringEndsWith(base, "/") or __TS__StringEndsWith(base, "\\")) and string.sub(base, 1, -2) or base -- 113
	return (trimmed .. sep) .. norm -- 114
end -- 114
function baseNameOf(path) -- 117
	local i = #path - 1 -- 118
	do -- 118
		while i >= 0 do -- 118
			local ch = __TS__StringCharAt(path, i) -- 120
			if ch == "/" or ch == "\\" then -- 120
				return __TS__StringSubstring(path, i + 1) -- 122
			end -- 122
			i = i - 1 -- 119
		end -- 119
	end -- 119
	return path -- 125
end -- 125
function ensureDir(dir) -- 128
	if dir ~= "" and not ops:isdir(dir) then -- 128
		ops:mkdir(dir) -- 130
	end -- 130
end -- 130
function prevPathFor(target, useBackupsDir) -- 134
	if useBackupsDir then -- 134
		return absPath(("backups/" .. baseNameOf(target)) .. ".prev") -- 136
	end -- 136
	return target .. ".prev" -- 138
end -- 138
function ____exports.savePath() -- 186
	return absPath(effectiveSaveFile()) -- 187
end -- 186
function ____exports.emptySave() -- 190
	return { -- 191
		childCleared = false, -- 192
		soldierCleared = false, -- 193
		artifactOwned = false, -- 194
		museumPhase = "locked", -- 195
		museumSeen = false -- 196
	} -- 196
end -- 190
function readFields(text) -- 201
	local fields = {} -- 202
	for ____, line in ipairs(__TS__StringSplit( -- 203
		normalize(text), -- 203
		"\n" -- 203
	)) do -- 203
		do -- 203
			local separator = (string.find(line, "=", nil, true) or 0) - 1 -- 204
			if separator <= 0 then -- 204
				goto __continue39 -- 205
			end -- 205
			local key = __TS__StringSubstring(line, 0, separator) -- 206
			if fields[key] == nil then -- 206
				fields[key] = __TS__StringSubstring(line, separator + 1) -- 207
			end -- 207
		end -- 207
		::__continue39:: -- 207
	end -- 207
	return fields -- 209
end -- 209
function intOf(text, fallback) -- 212
	if #text == 0 then -- 212
		return fallback -- 214
	end -- 214
	local i = 0 -- 216
	local sign = 1 -- 217
	if string.sub(text, 1, 1) == "-" then -- 217
		sign = -1 -- 219
		i = 1 -- 220
	end -- 220
	local n = 0 -- 222
	local digits = 0 -- 223
	do -- 223
		while i < #text do -- 223
			local c = __TS__StringCharCodeAt(text, i) -- 225
			if c < 48 or c > 57 then -- 225
				return fallback -- 227
			end -- 227
			n = n * 10 + (c - 48) -- 229
			digits = digits + 1 -- 230
			i = i + 1 -- 224
		end -- 224
	end -- 224
	if digits == 0 then -- 224
		return fallback -- 233
	end -- 233
	return sign * n -- 235
end -- 235
function formatSave(state) -- 238
	return table.concat( -- 239
		{ -- 239
			"version=" .. tostring(____exports.SAVE_VERSION), -- 240
			"childCleared=" .. (state.childCleared and "true" or "false"), -- 241
			"soldierCleared=" .. (state.soldierCleared and "true" or "false"), -- 242
			"artifactOwned=" .. (state.artifactOwned and "true" or "false"), -- 243
			"museumPhase=" .. state.museumPhase, -- 244
			"museumSeen=" .. (state.museumSeen and "true" or "false"), -- 245
			"" -- 246
		}, -- 246
		"\n" -- 247
	) -- 247
end -- 247
function parseSave(text) -- 261
	local bad = { -- 262
		ok = false, -- 262
		status = "corrupt", -- 262
		reason = "", -- 262
		state = ____exports.emptySave() -- 262
	} -- 262
	if #text == 0 then -- 262
		bad.reason = "档案为空" -- 264
		return bad -- 265
	end -- 265
	local fields = readFields(text) -- 267
	local versionText = fields.version -- 268
	if versionText == nil then -- 268
		bad.reason = "缺少 version 行" -- 270
		return bad -- 271
	end -- 271
	local version = intOf(versionText, -1) -- 273
	if version < 0 then -- 273
		bad.reason = "version 不是十进制整数" -- 275
		return bad -- 276
	end -- 276
	if version > ____exports.SAVE_VERSION then -- 276
		return { -- 279
			ok = false, -- 279
			status = "unsupported", -- 279
			reason = (("版本 " .. tostring(version)) .. " 高于 ") .. tostring(____exports.SAVE_VERSION), -- 279
			state = ____exports.emptySave() -- 279
		} -- 279
	end -- 279
	if version ~= ____exports.SAVE_VERSION then -- 279
		bad.reason = "不支持的旧版本 " .. tostring(version) -- 282
		return bad -- 283
	end -- 283
	local boolKeys = {"childCleared", "soldierCleared", "artifactOwned", "museumSeen"} -- 285
	local bools = {} -- 286
	local i = 0 -- 287
	do -- 287
		i = 0 -- 288
		while i < #boolKeys do -- 288
			local value = fields[boolKeys[i + 1]] -- 289
			if value == nil then -- 289
				bad.reason = "缺少字段 " .. boolKeys[i + 1] -- 291
				return bad -- 292
			end -- 292
			if value ~= "true" and value ~= "false" then -- 292
				bad.reason = ("字段 " .. boolKeys[i + 1]) .. " 不是布尔值" -- 295
				return bad -- 296
			end -- 296
			bools[#bools + 1] = value == "true" -- 298
			i = i + 1 -- 288
		end -- 288
	end -- 288
	local phase = fields.museumPhase -- 300
	if phase == nil then -- 300
		bad.reason = "缺少字段 museumPhase" -- 302
		return bad -- 303
	end -- 303
	if not isMuseumPhase(phase) then -- 303
		bad.reason = "museumPhase 不在枚举内" -- 306
		return bad -- 307
	end -- 307
	return { -- 309
		ok = true, -- 310
		status = "ok", -- 311
		reason = "版本 " .. tostring(version), -- 312
		state = { -- 313
			childCleared = bools[1], -- 314
			soldierCleared = bools[2], -- 315
			artifactOwned = bools[3], -- 316
			museumPhase = phase, -- 317
			museumSeen = bools[4] -- 318
		} -- 318
	} -- 318
end -- 318
function normalize(text) -- 323
	return table.concat( -- 324
		__TS__StringSplit( -- 324
			table.concat( -- 324
				__TS__StringSplit(text, "\r\n"), -- 324
				"\n" -- 324
			), -- 324
			"\r" -- 324
		), -- 324
		"\n" -- 324
	) -- 324
end -- 324
function sameContent(a, b) -- 328
	local text = ops:load(a) -- 329
	return text ~= nil and matchesText(b, text) -- 330
end -- 330
function matchesText(path, expected) -- 333
	local actual = ops:load(path) -- 334
	return actual ~= nil and normalize(actual) == normalize(expected) -- 335
end -- 335
function backupCorrupt(target, suffix, useBackupsDir) -- 339
	local original = ops:load(target) -- 340
	if original == nil then -- 340
		return "" -- 341
	end -- 341
	local prefix = useBackupsDir and absPath("backups/" .. baseNameOf(target)) or target -- 342
	do -- 342
		local n = 1 -- 343
		while n <= 9999 do -- 343
			local candidate = (prefix .. suffix) .. (n == 1 and "" or "." .. tostring(n)) -- 344
			if not ops:exist(candidate) then -- 344
				ensureDir(dirOf(candidate)) -- 346
				return ops:copy(target, candidate) and ops:load(candidate) == original and candidate or "" -- 347
			end -- 347
			if ops:load(candidate) == original then -- 347
				return candidate -- 349
			end -- 349
			n = n + 1 -- 343
		end -- 343
	end -- 343
	return "" -- 351
end -- 351
function copyVerified(from, to) -- 366
	return ops:copy(from, to) and sameContent(from, to) -- 367
end -- 367
function preserveUnrecognizedFile(path, parse, useBackups) -- 371
	if not ops:exist(path) then -- 371
		return true -- 372
	end -- 372
	local text = ops:load(path) -- 373
	if text == nil then -- 373
		return false -- 374
	end -- 374
	local status = parse(text).status -- 375
	if status == "ok" then -- 375
		return true -- 376
	end -- 376
	local suffix = status == "unsupported" and ".unsupported" or ".corrupt" -- 377
	return backupCorrupt(path, suffix, useBackups) ~= "" -- 378
end -- 378
function dirOf(path) -- 473
	local i = #path - 1 -- 474
	do -- 474
		while i >= 0 do -- 474
			local ch = __TS__StringCharAt(path, i) -- 476
			if ch == "/" or ch == "\\" then -- 476
				return __TS__StringSubstring(path, 0, i) -- 478
			end -- 478
			i = i - 1 -- 475
		end -- 475
	end -- 475
	return "" -- 481
end -- 481
--- 写入档案：写 `.tmp` → 校验 → 备份旧档到 `.prev`（校验成功才继续）→ 覆盖目标 → 回读校验。
-- 失败语义：
--   - 备份失败：不覆盖目标，清掉本次 `.tmp`（旧档完好），返回 false；
--   - 覆盖失败：尝试从 `.prev` 回滚；`.tmp` 保留为最新候选，返回 false；
--   - 校验失败：用 `.prev` 回滚；回滚失败则保留 `.tmp`，返回 false。
-- 未知版本原件（按路径保护）拒绝写入。
function ____exports.saveSave(state) -- 492
	return writeSaveFile( -- 493
		____exports.savePath(), -- 493
		formatSave(state), -- 493
		usePortableBackupsForProfile(), -- 493
		parseSave, -- 493
		fault -- 493
	) -- 493
end -- 492
function writeSaveFile(target, text, useBackups, parse, failure) -- 496
	if failure == nil then -- 496
		failure = "" -- 496
	end -- 496
	if failure == "write" then -- 496
		return false -- 497
	end -- 497
	ensureDir(dirOf(target)) -- 498
	local tmp = target .. ".tmp" -- 499
	local prev = prevPathFor(target, useBackups) -- 500
	local status = "missing" -- 501
	if ops:exist(target) then -- 501
		local original = ops:load(target) -- 503
		if original == nil then -- 503
			return false -- 504
		end -- 504
		status = parse(original).status -- 505
		if status == "unsupported" then -- 505
			return false -- 506
		end -- 506
		if status == "corrupt" and backupCorrupt(target, ".corrupt", useBackups) == "" then -- 506
			return false -- 507
		end -- 507
	end -- 507
	if status ~= "ok" and ops:exist(tmp) then -- 507
		local candidate = ops:load(tmp) -- 512
		if candidate == nil then -- 512
			return false -- 513
		end -- 513
		local candidateStatus = parse(candidate).status -- 514
		if candidateStatus == "unsupported" then -- 514
			return false -- 515
		end -- 515
		if candidateStatus == "ok" then -- 515
			if not copyVerified(tmp, target) then -- 515
				return false -- 517
			end -- 517
			status = "ok" -- 518
		end -- 518
	end -- 518
	if not preserveUnrecognizedFile(tmp, parse, useBackups) or status == "ok" and not preserveUnrecognizedFile(prev, parse, useBackups) then -- 518
		return false -- 523
	end -- 523
	if not ops:save(tmp, text) or not matchesText(tmp, text) then -- 523
		ops:remove(tmp) -- 525
		return false -- 526
	end -- 526
	if status == "ok" then -- 526
		ensureDir(dirOf(prev)) -- 529
		if not copyVerified(target, prev) then -- 529
			ops:remove(tmp) -- 531
			return false -- 532
		end -- 532
	end -- 532
	if failure == "replace" or not ops:copy(tmp, target) then -- 532
		if status == "ok" and not sameContent(target, prev) then -- 532
			copyVerified(prev, target) -- 536
		end -- 536
		return false -- 537
	end -- 537
	if failure == "verify" or not matchesText(target, text) then -- 537
		if status == "ok" and copyVerified(prev, target) then -- 537
			ops:remove(tmp) -- 540
		end -- 540
		return false -- 541
	end -- 541
	ops:remove(tmp) -- 543
	return true -- 544
end -- 544
____exports.SAVE_VERSION = 1 -- 15
____exports.SAVE_DIR = "watch-save" -- 16
____exports.SAVE_FILE = "watch-save/archive.txt" -- 17
____exports.PORTABLE_PROFILE_FILE = "profile.sav" -- 18
____exports.PORTABLE_AUTOSAVE_FILE = "autosave.sav" -- 19
____exports.SAVE_SLOT_COUNT = 3 -- 20
local contentOps = { -- 62
	exist = function(____, path) return Content:exist(path) end, -- 63
	load = function(____, path) return Content:load(path) end, -- 64
	save = function(____, path, text) return Content:save(path, text) end, -- 65
	copy = function(____, from, to) return Content:copy(from, to) end, -- 66
	remove = function(____, path) return Content:remove(path) end, -- 67
	isdir = function(____, path) return Content:isdir(path) end, -- 68
	mkdir = function(____, path) return Content:mkdir(path) end -- 69
} -- 69
ops = contentOps -- 72
--- 测试注入文件操作层；传 undefined 恢复引擎默认。正式入口不调用。
function ____exports.setFileOpsForTest(next) -- 75
	ops = next == nil and contentOps or next -- 76
end -- 75
fault = "" -- 81
function ____exports.setSaveFault(value) -- 83
	fault = value -- 84
end -- 83
customSaveFile = "" -- 87
--- 跨 Play 实例的待落盘档案：携带目标路径，切换档案后不会写错档。
local pending = nil -- 89
--- 测试用：切到隔离档案文件；传空则回正式档案。写入时始终检查目标的实际版本。
function ____exports.setSaveFile(path) -- 142
	customSaveFile = path -- 143
end -- 142
--- 登记一份待落盘档案（同拍切房、写失败都由调用方重新登记）。
function ____exports.markProfilePending(state) -- 147
	pending = { -- 148
		state = state, -- 148
		file = effectiveSaveFile() -- 148
	} -- 148
end -- 147
function ____exports.profilePending() -- 151
	return pending ~= nil -- 152
end -- 151
--- 待落盘档案是否属于当前档案路径（切档后不应写错目标）。
function ____exports.pendingMatchesCurrent() -- 156
	return pending ~= nil and pending.file == effectiveSaveFile() -- 157
end -- 156
--- 把登记的档案落盘；成功才清登记，失败保留等下一帧重试。
-- 登记属于别的档案路径时不写、返回 false（调用方应显式丢弃或先切回）。
function ____exports.flushProfile() -- 164
	if pending == nil then -- 164
		return true -- 166
	end -- 166
	if pending.file ~= effectiveSaveFile() then -- 166
		return false -- 169
	end -- 169
	if not ____exports.saveSave(pending.state) then -- 169
		return false -- 172
	end -- 172
	pending = nil -- 174
	return true -- 175
end -- 164
function ____exports.clearProfilePending() -- 178
	pending = nil -- 179
end -- 178
function ____exports.getSaveFile() -- 182
	return effectiveSaveFile() -- 183
end -- 182
--- 读文本；读不到按空串处理（解析会判 corrupt）。
local function loadText(path) -- 355
	local text = ops:load(path) -- 356
	if text == nil then -- 356
		return "" -- 358
	end -- 358
	return text -- 360
end -- 355
local function restoreFrom(candidate, target, keepCandidate, parse) -- 381
	if not ops:exist(candidate) or parse(loadText(candidate)).status ~= "ok" then -- 381
		return false -- 382
	end -- 382
	ensureDir(dirOf(target)) -- 383
	if not copyVerified(candidate, target) then -- 383
		return false -- 384
	end -- 384
	if not keepCandidate then -- 384
		ops:remove(candidate) -- 385
	end -- 385
	return true -- 386
end -- 381
--- 读取档案。
-- 自愈顺序：
--   目标缺失 → 完整 `.tmp` → 完整 `.prev`；
--   目标损坏 → 完整 `.tmp`（最新候选）→ 完整 `.prev`。
-- 损坏/未知版本先派生备份；普通写档按原件版本判断能否覆盖。
function ____exports.loadSave() -- 396
	local target = absPath(effectiveSaveFile()) -- 397
	local useBackups = usePortableBackupsForProfile() -- 398
	local tmp = target .. ".tmp" -- 399
	local prev = prevPathFor(target, useBackups) -- 400
	local recovered = false -- 401
	local recoveryDetail = "" -- 402
	if not ops:exist(target) then -- 402
		if restoreFrom(tmp, target, false, parseSave) then -- 402
			recovered = true -- 406
			recoveryDetail = "目标缺失，已用完整 .tmp 恢复" -- 407
		elseif restoreFrom(prev, target, true, parseSave) then -- 407
			recovered = true -- 409
			recoveryDetail = "目标缺失，已用完整 .prev 恢复" -- 410
		end -- 410
	end -- 410
	if not ops:exist(target) then -- 410
		return { -- 415
			state = ____exports.emptySave(), -- 416
			status = "missing", -- 416
			detail = "无档案，按新档起局" .. (recovered and ("（" .. recoveryDetail) .. "）" or ""), -- 417
			recovered = recovered, -- 418
			backup = "", -- 418
			action = "none" -- 418
		} -- 418
	end -- 418
	local text = ops:load(target) -- 422
	local parsed = parseSave(text == nil and "" or text) -- 423
	if parsed.ok then -- 423
		if ops:exist(tmp) and sameContent(tmp, target) then -- 423
			ops:remove(tmp) -- 427
		end -- 427
		return { -- 429
			state = parsed.state, -- 430
			status = "ok", -- 430
			detail = parsed.reason .. (recovered and ("（" .. recoveryDetail) .. "）" or ""), -- 431
			recovered = recovered, -- 432
			backup = "", -- 432
			action = "keep" -- 432
		} -- 432
	end -- 432
	if parsed.status == "corrupt" then -- 432
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 437
		if broken ~= "" and restoreFrom(tmp, target, false, parseSave) then -- 437
			return { -- 439
				state = parseSave(loadText(target)).state, -- 440
				status = "ok", -- 441
				detail = (("原档损坏（" .. parsed.reason) .. "），已用完整 .tmp 恢复，损坏件备份为 ") .. broken, -- 442
				recovered = true, -- 443
				backup = broken, -- 443
				action = "keep" -- 443
			} -- 443
		end -- 443
		if broken ~= "" and restoreFrom(prev, target, true, parseSave) then -- 443
			return { -- 447
				state = parseSave(loadText(target)).state, -- 448
				status = "ok", -- 449
				detail = (("原档损坏（" .. parsed.reason) .. "），已用 .prev 恢复，损坏件备份为 ") .. broken, -- 450
				recovered = true, -- 451
				backup = broken, -- 451
				action = "keep" -- 451
			} -- 451
		end -- 451
		return { -- 455
			state = ____exports.emptySave(), -- 456
			status = "corrupt", -- 456
			detail = (("档案损坏（" .. parsed.reason) .. "），原件保留") .. (broken ~= "" and "，损坏件备份为 " .. broken or "，备份失败（原件未动）"), -- 457
			recovered = false, -- 459
			backup = broken, -- 459
			action = "reset" -- 459
		} -- 459
	end -- 459
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 463
	return { -- 464
		state = ____exports.emptySave(), -- 465
		status = "unsupported", -- 465
		detail = (("档案版本不支持（" .. parsed.reason) .. "），原件保留") .. (backup ~= "" and "：" .. backup or "，备份失败（原件未动）"), -- 466
		recovered = recovered, -- 468
		backup = backup, -- 468
		action = "reset" -- 468
	} -- 468
end -- 396
--- 先清理可复活进度的候选件，失败时保留当前主文件供重试。
local function removeSaveFiles(target, useBackups) -- 548
	for ____, path in ipairs({ -- 549
		prevPathFor(target, useBackups), -- 549
		target .. ".tmp", -- 549
		target -- 549
	}) do -- 549
		if ops:exist(path) and not ops:remove(path) then -- 549
			return false -- 550
		end -- 550
	end -- 550
	return true -- 552
end -- 548
--- 恢复策略（给前端「档案损坏/版本不支持」页用）：把原件隔离到派生备份后删除。
-- 只有备份复制成功、内容与原件一致，才删除目标和可恢复候选。
function ____exports.resetSave() -- 559
	local target = absPath(effectiveSaveFile()) -- 560
	if not ops:exist(target) then -- 560
		return false -- 562
	end -- 562
	local backup = backupCorrupt( -- 564
		target, -- 564
		".reset", -- 564
		usePortableBackupsForProfile() -- 564
	) -- 564
	if backup == "" then -- 564
		return false -- 566
	end -- 566
	if not removeSaveFiles( -- 566
		target, -- 568
		usePortableBackupsForProfile() -- 568
	) then -- 568
		return false -- 568
	end -- 568
	if ____exports.pendingMatchesCurrent() then -- 568
		____exports.clearProfilePending() -- 569
	end -- 569
	return true -- 570
end -- 559
--- 档案内容签名：用于「正式通关是否变化」的幂等判断。
function ____exports.saveSignature(state) -- 574
	return table.concat({ -- 575
		state.childCleared and "1" or "0", -- 576
		state.soldierCleared and "1" or "0", -- 577
		state.artifactOwned and "1" or "0", -- 578
		state.museumPhase, -- 579
		state.museumSeen and "1" or "0" -- 580
	}, "|") -- 580
end -- 574
____exports.SESSION_VERSION = 1 -- 588
____exports.SESSION_FILE = "watch-save/session.txt" -- 589
local customSessionFile = "" -- 687
local function effectiveSessionFile() -- 689
	if customSessionFile ~= "" then -- 689
		return customSessionFile -- 691
	end -- 691
	return isPortableSaveLayout() and ____exports.PORTABLE_AUTOSAVE_FILE or ____exports.SESSION_FILE -- 693
end -- 689
local function usePortableBackupsForSession() -- 696
	return customSessionFile == "" and isPortableSaveLayout() -- 697
end -- 696
function ____exports.getSlotFile(slot) -- 700
	if slot == "auto" then -- 700
		return effectiveSessionFile() -- 702
	end -- 702
	if customSessionFile ~= "" then -- 702
		return (customSessionFile .. ".slot") .. tostring(slot) -- 705
	end -- 705
	return isPortableSaveLayout() and ("slots/slot_" .. tostring(slot)) .. ".sav" or ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav" -- 707
end -- 700
function ____exports.setSessionFile(path) -- 712
	customSessionFile = path -- 713
end -- 712
function ____exports.getSessionFile() -- 716
	return effectiveSessionFile() -- 717
end -- 716
function ____exports.nowUnixSeconds() -- 720
	local g = _G -- 721
	local ____temp_0 -- 722
	if g.os ~= nil then -- 722
		____temp_0 = g.os.time -- 722
	else -- 722
		____temp_0 = nil -- 722
	end -- 722
	local timeFn = ____temp_0 -- 722
	if type(timeFn) == "function" then -- 722
		local t = timeFn() -- 724
		if type(t) == "number" and t > 0 then -- 724
			return math.floor(t) -- 726
		end -- 726
	end -- 726
	return 0 -- 729
end -- 720
function ____exports.formatSavedAt(ts) -- 732
	if ts <= 0 then -- 732
		return "" -- 734
	end -- 734
	local g = _G -- 736
	local ____temp_1 -- 737
	if g.os ~= nil then -- 737
		____temp_1 = g.os.date -- 737
	else -- 737
		____temp_1 = nil -- 737
	end -- 737
	local dateFn = ____temp_1 -- 737
	if type(dateFn) == "function" then -- 737
		do -- 737
			local function ____catch() -- 737
				return true, "" -- 743
			end -- 743
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 743
				return true, dateFn("%Y-%m-%d %H:%M", ts) -- 740
			end) -- 740
			if not ____try then -- 740
				____hasReturned, ____returnValue = ____catch() -- 740
			end -- 740
			if ____hasReturned then -- 740
				return ____returnValue -- 739
			end -- 739
		end -- 739
	end -- 739
	return "" -- 746
end -- 732
function ____exports.formatPlayDuration(sec) -- 749
	local total = math.max( -- 750
		0, -- 750
		math.floor(sec) -- 750
	) -- 750
	if total <= 0 then -- 750
		return "" -- 752
	end -- 752
	local h = math.floor(total / 3600) -- 754
	local m = math.floor(total % 3600 / 60) -- 755
	local s = total % 60 -- 756
	local mm = m < 10 and "0" .. tostring(m) or "" .. tostring(m) -- 757
	local ss = s < 10 and "0" .. tostring(s) or "" .. tostring(s) -- 758
	if h > 0 then -- 758
		return (((tostring(h) .. ":") .. mm) .. ":") .. ss -- 760
	end -- 760
	return (mm .. ":") .. ss -- 762
end -- 749
local function parseBoolField(raw, fallback) -- 765
	if raw == nil then -- 765
		return fallback -- 767
	end -- 767
	if raw == "true" or raw == "1" then -- 767
		return true -- 770
	end -- 770
	if raw == "false" or raw == "0" then -- 770
		return false -- 773
	end -- 773
	return nil -- 775
end -- 765
local function parseListField(raw) -- 778
	if raw == nil or raw == "" then -- 778
		return {} -- 780
	end -- 780
	local parts = __TS__StringSplit(raw, ",") -- 782
	local out = {} -- 783
	local i = 0 -- 784
	do -- 784
		i = 0 -- 785
		while i < #parts do -- 785
			local item = __TS__StringTrim(parts[i + 1]) -- 786
			if item ~= "" then -- 786
				out[#out + 1] = item -- 788
			end -- 788
			i = i + 1 -- 785
		end -- 785
	end -- 785
	return out -- 791
end -- 778
local function parseGateEnemies(raw) -- 794
	if raw == nil then -- 794
		return nil -- 795
	end -- 795
	local enemies = {} -- 796
	for ____, item in ipairs(parseListField(raw)) do -- 797
		local fields = __TS__StringSplit(item, ":") -- 798
		if #fields ~= 4 or fields[2] ~= "0" and fields[2] ~= "1" then -- 798
			return nil -- 799
		end -- 799
		local x = intOf(fields[1], -1) -- 800
		local warnT = intOf(fields[3], -1) -- 801
		local fireCd = intOf(fields[4], -1) -- 802
		if x < 0 or warnT < 0 or fireCd < 0 then -- 802
			return nil -- 803
		end -- 803
		enemies[#enemies + 1] = {x = x, alive = fields[2] == "1", warnT = warnT, fireCd = fireCd} -- 804
	end -- 804
	return enemies -- 806
end -- 794
function ____exports.formatSession(s) -- 809
	return table.concat( -- 810
		{ -- 810
			"version=" .. tostring(____exports.SESSION_VERSION), -- 811
			"roomKey=" .. s.roomKey, -- 812
			"checkpoint=" .. tostring(math.floor(s.checkpoint + 0.5)), -- 813
			"seed=" .. tostring(math.floor(s.seed + 0.5)), -- 814
			"route=" .. s.route, -- 815
			"hp=" .. tostring(math.floor(s.hp + 0.5)), -- 816
			"maxHp=" .. tostring(math.floor(s.maxHp + 0.5)), -- 817
			"hpAtGate=" .. tostring(math.floor(s.hpAtGate + 0.5)), -- 818
			"maxHpAtGate=" .. tostring(math.floor(s.maxHpAtGate + 0.5)), -- 819
			"settled=" .. (s.settled and "true" or "false"), -- 820
			"phase=" .. s.phase, -- 821
			"countTick=" .. tostring(math.floor(s.countTick + 0.5)), -- 822
			"phaseTick=" .. tostring(math.floor(s.phaseTick + 0.5)), -- 823
			"handTicks=" .. tostring(math.floor(s.handTicks + 0.5)), -- 824
			"handDone=" .. (s.handDone and "true" or "false"), -- 825
			"lineSaid=" .. (s.lineSaid and "true" or "false"), -- 826
			"tied=" .. (s.tied and "true" or "false"), -- 827
			"carry=" .. (s.carry and "true" or "false"), -- 828
			"escortDone=" .. (s.escortDone and "true" or "false"), -- 829
			"craftedWeapon=" .. s.craftedWeapon, -- 830
			"equippedWeapon=" .. s.equippedWeapon, -- 831
			"wood=" .. tostring(math.floor(s.wood + 0.5)), -- 832
			"bell=" .. tostring(math.floor(s.bell + 0.5)), -- 833
			"scrap=" .. tostring(math.floor(s.scrap + 0.5)), -- 834
			"wedge=" .. tostring(math.floor(s.wedge + 0.5)), -- 835
			"ammo=" .. tostring(math.floor(s.ammo + 0.5)), -- 836
			"shield=" .. tostring(math.floor(s.shield + 0.5)), -- 837
			"pass=" .. tostring(math.floor(s.pass + 0.5)), -- 838
			"quickbelt=" .. tostring(math.floor(s.quickbelt + 0.5)), -- 839
			"taken=" .. table.concat(s.taken, ","), -- 840
			"segments=" .. table.concat(s.segments, ","), -- 841
			"cartAxle=" .. tostring(math.floor(s.cartAxle + 0.5)), -- 842
			"cartDocked=" .. (s.cartDocked and "true" or "false"), -- 843
			"campaignRoute=" .. (s.campaignRoute or ""), -- 844
			"joined=" .. (s.joined == true and "true" or "false"), -- 845
			"c1Latch=" .. (s.c1Latch == true and "true" or "false"), -- 846
			"c2Latch=" .. (s.c2Latch == true and "true" or "false"), -- 847
			"talentSeed=" .. tostring(math.floor((s.talentSeed or 0) + 0.5)), -- 848
			"talentRoom=" .. (s.talentRoom or ""), -- 849
			"talentOffers=" .. (s.talentOffers == nil and "" or table.concat(s.talentOffers, ",")), -- 850
			"talentRanks=" .. (s.talentRanks == nil and "" or table.concat(s.talentRanks, ",")), -- 851
			"escortAttempt=" .. tostring(math.floor((s.escortAttempt or 1) + 0.5)), -- 852
			"escortVariant=" .. tostring(math.floor((s.escortVariant or 0) + 0.5)), -- 853
			"talentDeferred=" .. (s.talentDeferred == true and "true" or "false"), -- 854
			"talentVitality=" .. tostring(math.floor((s.talentVitality or 0) + 0.5)), -- 855
			"talentReload=" .. tostring(math.floor((s.talentReload or 0) + 0.5)), -- 856
			"talentGuard=" .. tostring(math.floor((s.talentGuard or 0) + 0.5)), -- 857
			"talentCraft=" .. tostring(math.floor((s.talentCraft or 0) + 0.5)), -- 858
			"props=" .. (s.props == nil and "" or table.concat(s.props, ",")), -- 859
			"playerX=" .. tostring(s.playerX == nil and -1 or math.floor(s.playerX + 0.5)), -- 860
			"playerY=" .. tostring(s.playerY == nil and 0 or math.floor(s.playerY + 0.5)), -- 861
			"playerDepth=" .. tostring(s.playerDepth == nil and 0 or math.floor(s.playerDepth + 0.5)), -- 862
			"gateTick=" .. tostring(math.floor((s.gateTick or 0) + 0.5)), -- 863
			"gateEnemies=" .. table.concat( -- 864
				__TS__ArrayMap( -- 864
					s.gateEnemies or ({}), -- 864
					function(____, e) return table.concat( -- 864
						{ -- 865
							math.floor(e.x + 0.5), -- 865
							e.alive and 1 or 0, -- 865
							e.warnT, -- 865
							e.fireCd -- 865
						}, -- 865
						":" -- 865
					) end -- 865
				), -- 865
				"," -- 865
			), -- 865
			"gateInvuln=" .. tostring(s.gateInvuln or 0), -- 866
			"gateFailCount=" .. tostring(s.gateFailCount or 0), -- 867
			"gateNeedConfirm=" .. (s.gateNeedConfirm == true and "true" or "false"), -- 868
			"hasBottle=" .. (s.hasBottle == true and "true" or "false"), -- 869
			"villagePassed=" .. (s.villagePassed == true and "true" or "false"), -- 870
			"savedAt=" .. tostring(math.floor((s.savedAt ~= nil and s.savedAt > 0 and s.savedAt or ____exports.nowUnixSeconds()) + 0.5)), -- 871
			"playSeconds=" .. tostring(math.max( -- 872
				0, -- 872
				math.floor((s.playSeconds or 0) + 0.5) -- 872
			)), -- 872
			"" -- 873
		}, -- 873
		"\n" -- 874
	) -- 874
end -- 809
function ____exports.parseSession(text) -- 877
	if #text == 0 then -- 877
		return {ok = false, status = "corrupt", reason = "局中存档为空"} -- 879
	end -- 879
	local fields = readFields(text) -- 881
	local verRaw = fields.version -- 882
	if verRaw == nil then -- 882
		return {ok = false, status = "corrupt", reason = "缺少 version 行"} -- 884
	end -- 884
	local ver = intOf(verRaw, -1) -- 886
	if ver < 0 then -- 886
		return {ok = false, status = "corrupt", reason = "version 非法"} -- 888
	end -- 888
	if ver > ____exports.SESSION_VERSION then -- 888
		return { -- 891
			ok = false, -- 891
			status = "unsupported", -- 891
			reason = (("局中存档版本 " .. tostring(ver)) .. " 高于当前 ") .. tostring(____exports.SESSION_VERSION) -- 891
		} -- 891
	end -- 891
	local roomKey = fields.roomKey -- 893
	if roomKey == nil or roomKey == "" then -- 893
		return {ok = false, status = "corrupt", reason = "缺少 roomKey"} -- 895
	end -- 895
	local routeRaw = fields.route or "" -- 897
	if routeRaw ~= "" and routeRaw ~= "child" and routeRaw ~= "soldier" then -- 897
		return {ok = false, status = "corrupt", reason = "route 取值非法"} -- 899
	end -- 899
	local settled = parseBoolField(fields.settled, false) -- 901
	local handDone = parseBoolField(fields.handDone, false) -- 902
	local lineSaid = parseBoolField(fields.lineSaid, false) -- 903
	local tied = parseBoolField(fields.tied, false) -- 904
	local carry = parseBoolField(fields.carry, false) -- 905
	local escortDone = parseBoolField(fields.escortDone, false) -- 906
	local cartDocked = parseBoolField(fields.cartDocked, false) -- 907
	local joined = parseBoolField(fields.joined, false) -- 908
	local c1Latch = parseBoolField(fields.c1Latch, false) -- 909
	local c2Latch = parseBoolField(fields.c2Latch, false) -- 910
	if settled == nil or handDone == nil or lineSaid == nil or tied == nil or carry == nil or escortDone == nil or cartDocked == nil or joined == nil or c1Latch == nil or c2Latch == nil then -- 910
		return {ok = false, status = "corrupt", reason = "布尔字段非法"} -- 914
	end -- 914
	local campRouteRaw = fields.campaignRoute or "" -- 916
	if campRouteRaw ~= "" and campRouteRaw ~= "outer" and campRouteRaw ~= "drygoods" then -- 916
		return {ok = false, status = "corrupt", reason = "campaignRoute 取值非法"} -- 918
	end -- 918
	local hp = intOf(fields.hp or "3", -1) -- 920
	local maxHp = intOf(fields.maxHp or "3", -1) -- 921
	if hp < 0 or maxHp <= 0 then -- 921
		return {ok = false, status = "corrupt", reason = "血量字段非法"} -- 923
	end -- 923
	return { -- 925
		ok = true, -- 926
		status = "ok", -- 927
		reason = "ok", -- 928
		state = { -- 929
			roomKey = roomKey, -- 930
			checkpoint = intOf(fields.checkpoint or "0", 0), -- 931
			seed = intOf(fields.seed or "20261124", 20261124), -- 932
			route = routeRaw, -- 933
			hp = hp, -- 934
			maxHp = maxHp, -- 935
			hpAtGate = intOf(fields.hpAtGate or "-1", -1), -- 936
			maxHpAtGate = intOf(fields.maxHpAtGate or "-1", -1), -- 937
			settled = settled, -- 938
			phase = fields.phase or "", -- 939
			countTick = math.max( -- 940
				0, -- 940
				intOf(fields.countTick or "0", 0) -- 940
			), -- 940
			phaseTick = math.max( -- 941
				0, -- 941
				intOf(fields.phaseTick or "0", 0) -- 941
			), -- 941
			handTicks = math.max( -- 942
				0, -- 942
				intOf(fields.handTicks or "0", 0) -- 942
			), -- 942
			handDone = handDone, -- 943
			lineSaid = lineSaid, -- 944
			tied = tied, -- 945
			carry = carry, -- 946
			escortDone = escortDone, -- 947
			craftedWeapon = fields.craftedWeapon or "", -- 948
			equippedWeapon = fields.equippedWeapon or "", -- 949
			wood = math.max( -- 950
				0, -- 950
				intOf(fields.wood or "0", 0) -- 950
			), -- 950
			bell = math.max( -- 951
				0, -- 951
				intOf(fields.bell or "0", 0) -- 951
			), -- 951
			scrap = math.max( -- 952
				0, -- 952
				intOf(fields.scrap or "0", 0) -- 952
			), -- 952
			wedge = math.max( -- 953
				0, -- 953
				intOf(fields.wedge or "0", 0) -- 953
			), -- 953
			ammo = math.max( -- 954
				0, -- 954
				intOf(fields.ammo or "0", 0) -- 954
			), -- 954
			shield = math.max( -- 955
				0, -- 955
				intOf(fields.shield or "0", 0) -- 955
			), -- 955
			pass = math.max( -- 956
				0, -- 956
				intOf(fields.pass or "0", 0) -- 956
			), -- 956
			quickbelt = math.max( -- 957
				0, -- 957
				intOf(fields.quickbelt or "0", 0) -- 957
			), -- 957
			taken = parseListField(fields.taken), -- 958
			segments = parseListField(fields.segments), -- 959
			cartAxle = intOf(fields.cartAxle or "0", 0), -- 960
			cartDocked = cartDocked, -- 961
			campaignRoute = campRouteRaw, -- 962
			joined = joined, -- 963
			c1Latch = c1Latch, -- 964
			c2Latch = c2Latch, -- 965
			talentSeed = math.max( -- 966
				0, -- 966
				intOf(fields.talentSeed or "0", 0) -- 966
			), -- 966
			talentRoom = fields.talentRoom or "", -- 967
			talentOffers = parseListField(fields.talentOffers), -- 968
			talentRanks = parseListField(fields.talentRanks), -- 969
			escortAttempt = math.max( -- 970
				1, -- 970
				intOf(fields.escortAttempt or "1", 1) -- 970
			), -- 970
			escortVariant = math.max( -- 971
				0, -- 971
				intOf(fields.escortVariant or "0", 0) -- 971
			), -- 971
			talentDeferred = parseBoolField(fields.talentDeferred, false) == true, -- 972
			talentVitality = math.max( -- 973
				0, -- 973
				intOf(fields.talentVitality or "0", 0) -- 973
			), -- 973
			talentReload = math.max( -- 974
				0, -- 974
				intOf(fields.talentReload or "0", 0) -- 974
			), -- 974
			talentGuard = math.max( -- 975
				0, -- 975
				intOf(fields.talentGuard or "0", 0) -- 975
			), -- 975
			talentCraft = math.max( -- 976
				0, -- 976
				intOf(fields.talentCraft or "0", 0) -- 976
			), -- 976
			props = parseListField(fields.props), -- 977
			playerX = intOf(fields.playerX or "-1", -1), -- 978
			playerY = intOf(fields.playerY or "0", 0), -- 979
			playerDepth = intOf(fields.playerDepth or "0", 0), -- 980
			gateTick = math.max( -- 981
				0, -- 981
				intOf(fields.gateTick or "0", 0) -- 981
			), -- 981
			gateEnemies = parseGateEnemies(fields.gateEnemies), -- 982
			gateInvuln = math.max( -- 983
				0, -- 983
				intOf(fields.gateInvuln or "0", 0) -- 983
			), -- 983
			gateFailCount = math.max( -- 984
				0, -- 984
				intOf(fields.gateFailCount or "0", 0) -- 984
			), -- 984
			gateNeedConfirm = parseBoolField(fields.gateNeedConfirm, false) == true, -- 985
			hasBottle = parseBoolField(fields.hasBottle, false) == true, -- 986
			villagePassed = parseBoolField(fields.villagePassed, false) == true, -- 987
			savedAt = math.max( -- 988
				0, -- 988
				intOf(fields.savedAt or "0", 0) -- 988
			), -- 988
			playSeconds = math.max( -- 989
				0, -- 989
				intOf(fields.playSeconds or "0", 0) -- 989
			) -- 989
		} -- 989
	} -- 989
end -- 877
local function loadSessionAtPath(relFile, useBackups) -- 994
	local target = absPath(relFile) -- 995
	local tmp = target .. ".tmp" -- 996
	local prev = prevPathFor(target, useBackups) -- 997
	if not ops:exist(target) then -- 997
		if restoreFrom(tmp, target, false, ____exports.parseSession) then -- 997
			local p = ____exports.parseSession(loadText(target)) -- 1000
			return { -- 1001
				state = p.state, -- 1001
				status = "ok", -- 1001
				detail = "由 .tmp 恢复局中存档", -- 1001
				recovered = true, -- 1001
				backup = "" -- 1001
			} -- 1001
		end -- 1001
		if restoreFrom(prev, target, true, ____exports.parseSession) then -- 1001
			local p = ____exports.parseSession(loadText(target)) -- 1004
			return { -- 1005
				state = p.state, -- 1005
				status = "ok", -- 1005
				detail = "由 .prev 恢复局中存档", -- 1005
				recovered = true, -- 1005
				backup = "" -- 1005
			} -- 1005
		end -- 1005
		return { -- 1007
			state = nil, -- 1007
			status = "missing", -- 1007
			detail = "无局中存档", -- 1007
			recovered = false, -- 1007
			backup = "" -- 1007
		} -- 1007
	end -- 1007
	local parsed = ____exports.parseSession(loadText(target)) -- 1009
	if parsed.ok and parsed.state ~= nil then -- 1009
		if ops:exist(tmp) and sameContent(tmp, target) then -- 1009
			ops:remove(tmp) -- 1012
		end -- 1012
		return { -- 1014
			state = parsed.state, -- 1014
			status = "ok", -- 1014
			detail = "局中存档读取成功", -- 1014
			recovered = false, -- 1014
			backup = "" -- 1014
		} -- 1014
	end -- 1014
	if parsed.status == "corrupt" then -- 1014
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 1017
		if broken ~= "" and restoreFrom(tmp, target, false, ____exports.parseSession) then -- 1017
			local p = ____exports.parseSession(loadText(target)) -- 1019
			return { -- 1020
				state = p.state, -- 1020
				status = "ok", -- 1020
				detail = "原局中存档损坏，已用 .tmp 恢复", -- 1020
				recovered = true, -- 1020
				backup = broken -- 1020
			} -- 1020
		end -- 1020
		if broken ~= "" and restoreFrom(prev, target, true, ____exports.parseSession) then -- 1020
			local p = ____exports.parseSession(loadText(target)) -- 1023
			return { -- 1024
				state = p.state, -- 1024
				status = "ok", -- 1024
				detail = "原局中存档损坏，已用 .prev 恢复", -- 1024
				recovered = true, -- 1024
				backup = broken -- 1024
			} -- 1024
		end -- 1024
		return { -- 1026
			state = nil, -- 1026
			status = "corrupt", -- 1026
			detail = parsed.reason, -- 1026
			recovered = false, -- 1026
			backup = broken -- 1026
		} -- 1026
	end -- 1026
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 1028
	return { -- 1029
		state = nil, -- 1029
		status = "unsupported", -- 1029
		detail = parsed.reason, -- 1029
		recovered = false, -- 1029
		backup = backup -- 1029
	} -- 1029
end -- 994
local function peekSlotSummary(slot) -- 1032
	local rel = ____exports.getSlotFile(slot) -- 1033
	local useBackups = usePortableBackupsForSession() -- 1034
	local target = absPath(rel) -- 1035
	local tmp = target .. ".tmp" -- 1036
	local prev = prevPathFor(target, useBackups) -- 1037
	local empty = { -- 1038
		id = slot, -- 1039
		exists = false, -- 1040
		status = "missing", -- 1041
		roomKey = "", -- 1042
		route = "", -- 1043
		hp = 0, -- 1044
		maxHp = 0, -- 1045
		savedAt = 0, -- 1046
		playSeconds = 0, -- 1047
		recovered = false -- 1048
	} -- 1048
	local candidates = {{path = target, rec = false}, {path = tmp, rec = true}, {path = prev, rec = true}} -- 1050
	local primaryStatus = "missing" -- 1055
	local i = 0 -- 1056
	do -- 1056
		i = 0 -- 1057
		while i < #candidates do -- 1057
			do -- 1057
				local c = candidates[i + 1] -- 1058
				if not ops:exist(c.path) then -- 1058
					goto __continue184 -- 1060
				end -- 1060
				local parsed = ____exports.parseSession(loadText(c.path)) -- 1062
				if parsed.ok and parsed.state ~= nil then -- 1062
					return { -- 1064
						id = slot, -- 1065
						exists = true, -- 1066
						status = "ok", -- 1067
						roomKey = parsed.state.roomKey, -- 1068
						route = parsed.state.route, -- 1069
						hp = parsed.state.hp, -- 1070
						maxHp = parsed.state.maxHp, -- 1071
						savedAt = parsed.state.savedAt or 0, -- 1072
						playSeconds = parsed.state.playSeconds or 0, -- 1073
						recovered = c.rec -- 1074
					} -- 1074
				end -- 1074
				if i == 0 then -- 1074
					primaryStatus = parsed.status -- 1078
					if primaryStatus == "unsupported" then -- 1078
						break -- 1079
					end -- 1079
				end -- 1079
			end -- 1079
			::__continue184:: -- 1079
			i = i + 1 -- 1057
		end -- 1057
	end -- 1057
	if primaryStatus ~= "missing" then -- 1057
		empty.status = primaryStatus -- 1083
	end -- 1083
	return empty -- 1085
end -- 1032
function ____exports.hasSlotSave(slot) -- 1088
	return peekSlotSummary(slot).exists -- 1089
end -- 1088
function ____exports.loadSlot(slot) -- 1092
	return loadSessionAtPath( -- 1093
		____exports.getSlotFile(slot), -- 1093
		usePortableBackupsForSession() -- 1093
	) -- 1093
end -- 1092
function ____exports.saveSlot(slot, state) -- 1096
	return writeSaveFile( -- 1097
		absPath(____exports.getSlotFile(slot)), -- 1097
		____exports.formatSession(state), -- 1097
		usePortableBackupsForSession(), -- 1097
		____exports.parseSession -- 1097
	) -- 1097
end -- 1096
function ____exports.deleteSlot(slot) -- 1100
	return removeSaveFiles( -- 1101
		absPath(____exports.getSlotFile(slot)), -- 1101
		usePortableBackupsForSession() -- 1101
	) -- 1101
end -- 1100
function ____exports.listSaveSlots() -- 1104
	return { -- 1105
		peekSlotSummary("auto"), -- 1106
		peekSlotSummary(1), -- 1107
		peekSlotSummary(2), -- 1108
		peekSlotSummary(3) -- 1109
	} -- 1109
end -- 1104
function ____exports.hasAnySaveSlot() -- 1113
	return ____exports.hasSlotSave("auto") or ____exports.hasSlotSave(1) or ____exports.hasSlotSave(2) or ____exports.hasSlotSave(3) -- 1114
end -- 1113
function ____exports.hasSessionSave() -- 1117
	return ____exports.hasSlotSave("auto") -- 1118
end -- 1117
function ____exports.loadSession() -- 1121
	return ____exports.loadSlot("auto") -- 1122
end -- 1121
function ____exports.saveSession(state) -- 1125
	return ____exports.saveSlot("auto", state) -- 1126
end -- 1125
function ____exports.clearSession() -- 1129
	local target = absPath(____exports.getSlotFile("auto")) -- 1131
	local useBackups = usePortableBackupsForSession() -- 1132
	local files = {} -- 1133
	local needsBackup = false -- 1134
	for ____, path in ipairs({ -- 1135
		target, -- 1135
		target .. ".tmp", -- 1135
		prevPathFor(target, useBackups) -- 1135
	}) do -- 1135
		do -- 1135
			if not ops:exist(path) then -- 1135
				goto __continue200 -- 1136
			end -- 1136
			local text = ops:load(path) -- 1137
			if text == nil then -- 1137
				return false -- 1138
			end -- 1138
			local status = ____exports.parseSession(text).status -- 1139
			files[#files + 1] = {path = path, status = status} -- 1140
			if status ~= "ok" then -- 1140
				needsBackup = true -- 1141
			end -- 1141
		end -- 1141
		::__continue200:: -- 1141
	end -- 1141
	if needsBackup then -- 1141
		for ____, file in ipairs(files) do -- 1145
			local suffix = file.status == "ok" and ".reset" or "." .. file.status -- 1146
			if backupCorrupt(file.path, suffix, useBackups) == "" then -- 1146
				return false -- 1147
			end -- 1147
		end -- 1147
	end -- 1147
	return removeSaveFiles(target, useBackups) -- 1150
end -- 1129
return ____exports -- 1129