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
local isPortableSaveLayout, effectiveSaveFile, usePortableBackupsForProfile, absPath, baseNameOf, ensureDir, prevPathFor, readFields, intOf, formatSave, parseSave, normalize, sameContent, matchesText, backupCorrupt, copyVerified, preserveUnrecognizedFile, dirOf, writeSaveFile, ops, fault, customSaveFile -- 1
local ____Dora = require("Dora") -- 11
local Content = ____Dora.Content -- 11
local ____rooms = require("Script.watch.rooms") -- 12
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
local customSessionFile = "" -- 699
local function effectiveSessionFile() -- 701
	if customSessionFile ~= "" then -- 701
		return customSessionFile -- 703
	end -- 703
	return isPortableSaveLayout() and ____exports.PORTABLE_AUTOSAVE_FILE or ____exports.SESSION_FILE -- 705
end -- 701
local function usePortableBackupsForSession() -- 708
	return customSessionFile == "" and isPortableSaveLayout() -- 709
end -- 708
function ____exports.getSlotFile(slot) -- 712
	if slot == "auto" then -- 712
		return effectiveSessionFile() -- 714
	end -- 714
	if customSessionFile ~= "" then -- 714
		return (customSessionFile .. ".slot") .. tostring(slot) -- 717
	end -- 717
	return isPortableSaveLayout() and ("slots/slot_" .. tostring(slot)) .. ".sav" or ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav" -- 719
end -- 712
function ____exports.setSessionFile(path) -- 724
	customSessionFile = path -- 725
end -- 724
function ____exports.getSessionFile() -- 728
	return effectiveSessionFile() -- 729
end -- 728
function ____exports.nowUnixSeconds() -- 732
	local g = _G -- 733
	local ____temp_0 -- 734
	if g.os ~= nil then -- 734
		____temp_0 = g.os.time -- 734
	else -- 734
		____temp_0 = nil -- 734
	end -- 734
	local timeFn = ____temp_0 -- 734
	if type(timeFn) == "function" then -- 734
		local t = timeFn() -- 736
		if type(t) == "number" and t > 0 then -- 736
			return math.floor(t) -- 738
		end -- 738
	end -- 738
	return 0 -- 741
end -- 732
function ____exports.formatSavedAt(ts) -- 744
	if ts <= 0 then -- 744
		return "" -- 746
	end -- 746
	local g = _G -- 748
	local ____temp_1 -- 749
	if g.os ~= nil then -- 749
		____temp_1 = g.os.date -- 749
	else -- 749
		____temp_1 = nil -- 749
	end -- 749
	local dateFn = ____temp_1 -- 749
	if type(dateFn) == "function" then -- 749
		do -- 749
			local function ____catch() -- 749
				return true, "" -- 755
			end -- 755
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 755
				return true, dateFn("%Y-%m-%d %H:%M", ts) -- 752
			end) -- 752
			if not ____try then -- 752
				____hasReturned, ____returnValue = ____catch() -- 752
			end -- 752
			if ____hasReturned then -- 752
				return ____returnValue -- 751
			end -- 751
		end -- 751
	end -- 751
	return "" -- 758
end -- 744
function ____exports.formatPlayDuration(sec) -- 761
	local total = math.max( -- 762
		0, -- 762
		math.floor(sec) -- 762
	) -- 762
	if total <= 0 then -- 762
		return "" -- 764
	end -- 764
	local h = math.floor(total / 3600) -- 766
	local m = math.floor(total % 3600 / 60) -- 767
	local s = total % 60 -- 768
	local mm = m < 10 and "0" .. tostring(m) or "" .. tostring(m) -- 769
	local ss = s < 10 and "0" .. tostring(s) or "" .. tostring(s) -- 770
	if h > 0 then -- 770
		return (((tostring(h) .. ":") .. mm) .. ":") .. ss -- 772
	end -- 772
	return (mm .. ":") .. ss -- 774
end -- 761
local function parseBoolField(raw, fallback) -- 777
	if raw == nil then -- 777
		return fallback -- 779
	end -- 779
	if raw == "true" or raw == "1" then -- 779
		return true -- 782
	end -- 782
	if raw == "false" or raw == "0" then -- 782
		return false -- 785
	end -- 785
	return nil -- 787
end -- 777
local function parseListField(raw) -- 790
	if raw == nil or raw == "" then -- 790
		return {} -- 792
	end -- 792
	local parts = __TS__StringSplit(raw, ",") -- 794
	local out = {} -- 795
	local i = 0 -- 796
	do -- 796
		i = 0 -- 797
		while i < #parts do -- 797
			local item = __TS__StringTrim(parts[i + 1]) -- 798
			if item ~= "" then -- 798
				out[#out + 1] = item -- 800
			end -- 800
			i = i + 1 -- 797
		end -- 797
	end -- 797
	return out -- 803
end -- 790
local function parseGateEnemies(raw) -- 806
	if raw == nil then -- 806
		return nil -- 807
	end -- 807
	local enemies = {} -- 808
	for ____, item in ipairs(parseListField(raw)) do -- 809
		local fields = __TS__StringSplit(item, ":") -- 810
		if #fields ~= 4 or fields[2] ~= "0" and fields[2] ~= "1" then -- 810
			return nil -- 811
		end -- 811
		local x = intOf(fields[1], -1) -- 812
		local warnT = intOf(fields[3], -1) -- 813
		local fireCd = intOf(fields[4], -1) -- 814
		if x < 0 or warnT < 0 or fireCd < 0 then -- 814
			return nil -- 815
		end -- 815
		enemies[#enemies + 1] = {x = x, alive = fields[2] == "1", warnT = warnT, fireCd = fireCd} -- 816
	end -- 816
	return enemies -- 818
end -- 806
function ____exports.formatSession(s) -- 821
	return table.concat( -- 822
		{ -- 822
			"version=" .. tostring(____exports.SESSION_VERSION), -- 823
			"roomKey=" .. s.roomKey, -- 824
			"checkpoint=" .. tostring(math.floor(s.checkpoint + 0.5)), -- 825
			"seed=" .. tostring(math.floor(s.seed + 0.5)), -- 826
			"route=" .. s.route, -- 827
			"hp=" .. tostring(math.floor(s.hp + 0.5)), -- 828
			"maxHp=" .. tostring(math.floor(s.maxHp + 0.5)), -- 829
			"hpAtGate=" .. tostring(math.floor(s.hpAtGate + 0.5)), -- 830
			"maxHpAtGate=" .. tostring(math.floor(s.maxHpAtGate + 0.5)), -- 831
			"settled=" .. (s.settled and "true" or "false"), -- 832
			"phase=" .. s.phase, -- 833
			"countTick=" .. tostring(math.floor(s.countTick + 0.5)), -- 834
			"phaseTick=" .. tostring(math.floor(s.phaseTick + 0.5)), -- 835
			"handTicks=" .. tostring(math.floor(s.handTicks + 0.5)), -- 836
			"handDone=" .. (s.handDone and "true" or "false"), -- 837
			"lineSaid=" .. (s.lineSaid and "true" or "false"), -- 838
			"tied=" .. (s.tied and "true" or "false"), -- 839
			"carry=" .. (s.carry and "true" or "false"), -- 840
			"escortDone=" .. (s.escortDone and "true" or "false"), -- 841
			"craftedWeapon=" .. s.craftedWeapon, -- 842
			"equippedWeapon=" .. s.equippedWeapon, -- 843
			"wood=" .. tostring(math.floor(s.wood + 0.5)), -- 844
			"bell=" .. tostring(math.floor(s.bell + 0.5)), -- 845
			"scrap=" .. tostring(math.floor(s.scrap + 0.5)), -- 846
			"wedge=" .. tostring(math.floor(s.wedge + 0.5)), -- 847
			"ammo=" .. tostring(math.floor(s.ammo + 0.5)), -- 848
			"shield=" .. tostring(math.floor(s.shield + 0.5)), -- 849
			"pass=" .. tostring(math.floor(s.pass + 0.5)), -- 850
			"quickbelt=" .. tostring(math.floor(s.quickbelt + 0.5)), -- 851
			"taken=" .. table.concat(s.taken, ","), -- 852
			"segments=" .. table.concat(s.segments, ","), -- 853
			"cartAxle=" .. tostring(math.floor(s.cartAxle + 0.5)), -- 854
			"cartDocked=" .. (s.cartDocked and "true" or "false"), -- 855
			"campaignRoute=" .. (s.campaignRoute or ""), -- 856
			"joined=" .. (s.joined == true and "true" or "false"), -- 857
			"c1Latch=" .. (s.c1Latch == true and "true" or "false"), -- 858
			"c2Latch=" .. (s.c2Latch == true and "true" or "false"), -- 859
			"talentSeed=" .. tostring(math.floor((s.talentSeed or 0) + 0.5)), -- 860
			"talentRoom=" .. (s.talentRoom or ""), -- 861
			"talentOffers=" .. (s.talentOffers == nil and "" or table.concat(s.talentOffers, ",")), -- 862
			"talentRanks=" .. (s.talentRanks == nil and "" or table.concat(s.talentRanks, ",")), -- 863
			"escortAttempt=" .. tostring(math.floor((s.escortAttempt or 1) + 0.5)), -- 864
			"escortVariant=" .. tostring(math.floor((s.escortVariant or 0) + 0.5)), -- 865
			"talentDeferred=" .. (s.talentDeferred == true and "true" or "false"), -- 866
			"talentVitality=" .. tostring(math.floor((s.talentVitality or 0) + 0.5)), -- 867
			"talentReload=" .. tostring(math.floor((s.talentReload or 0) + 0.5)), -- 868
			"talentGuard=" .. tostring(math.floor((s.talentGuard or 0) + 0.5)), -- 869
			"talentCraft=" .. tostring(math.floor((s.talentCraft or 0) + 0.5)), -- 870
			"props=" .. (s.props == nil and "" or table.concat(s.props, ",")), -- 871
			"playerX=" .. tostring(s.playerX == nil and -1 or math.floor(s.playerX + 0.5)), -- 872
			"playerY=" .. tostring(s.playerY == nil and 0 or math.floor(s.playerY + 0.5)), -- 873
			"playerDepth=" .. tostring(s.playerDepth == nil and 0 or math.floor(s.playerDepth + 0.5)), -- 874
			"gateTick=" .. tostring(math.floor((s.gateTick or 0) + 0.5)), -- 875
			"gateEnemies=" .. table.concat( -- 876
				__TS__ArrayMap( -- 876
					s.gateEnemies or ({}), -- 876
					function(____, e) return table.concat( -- 876
						{ -- 877
							math.floor(e.x + 0.5), -- 877
							e.alive and 1 or 0, -- 877
							e.warnT, -- 877
							e.fireCd -- 877
						}, -- 877
						":" -- 877
					) end -- 877
				), -- 877
				"," -- 877
			), -- 877
			"gateInvuln=" .. tostring(s.gateInvuln or 0), -- 878
			"gateFailCount=" .. tostring(s.gateFailCount or 0), -- 879
			"gateNeedConfirm=" .. (s.gateNeedConfirm == true and "true" or "false"), -- 880
			"hasBottle=" .. (s.hasBottle == true and "true" or "false"), -- 881
			"villagePassed=" .. (s.villagePassed == true and "true" or "false"), -- 882
			"savedAt=" .. tostring(math.floor((s.savedAt ~= nil and s.savedAt > 0 and s.savedAt or ____exports.nowUnixSeconds()) + 0.5)), -- 883
			"playSeconds=" .. tostring(math.max( -- 884
				0, -- 884
				math.floor((s.playSeconds or 0) + 0.5) -- 884
			)), -- 884
			"" -- 885
		}, -- 885
		"\n" -- 886
	) -- 886
end -- 821
function ____exports.parseSession(text) -- 889
	if #text == 0 then -- 889
		return {ok = false, status = "corrupt", reason = "局中存档为空"} -- 891
	end -- 891
	local fields = readFields(text) -- 893
	local verRaw = fields.version -- 894
	if verRaw == nil then -- 894
		return {ok = false, status = "corrupt", reason = "缺少 version 行"} -- 896
	end -- 896
	local ver = intOf(verRaw, -1) -- 898
	if ver < 0 then -- 898
		return {ok = false, status = "corrupt", reason = "version 非法"} -- 900
	end -- 900
	if ver > ____exports.SESSION_VERSION then -- 900
		return { -- 903
			ok = false, -- 903
			status = "unsupported", -- 903
			reason = (("局中存档版本 " .. tostring(ver)) .. " 高于当前 ") .. tostring(____exports.SESSION_VERSION) -- 903
		} -- 903
	end -- 903
	local roomKey = fields.roomKey -- 905
	if roomKey == nil or roomKey == "" then -- 905
		return {ok = false, status = "corrupt", reason = "缺少 roomKey"} -- 907
	end -- 907
	if roomIndexByKey(roomKey) < 0 then -- 907
		return {ok = false, status = "unsupported", reason = "当前版本不含存档中的关卡"} -- 910
	end -- 910
	local routeRaw = fields.route or "" -- 912
	if routeRaw ~= "" and routeRaw ~= "child" and routeRaw ~= "soldier" then -- 912
		return {ok = false, status = "corrupt", reason = "route 取值非法"} -- 914
	end -- 914
	local settled = parseBoolField(fields.settled, false) -- 916
	local handDone = parseBoolField(fields.handDone, false) -- 917
	local lineSaid = parseBoolField(fields.lineSaid, false) -- 918
	local tied = parseBoolField(fields.tied, false) -- 919
	local carry = parseBoolField(fields.carry, false) -- 920
	local escortDone = parseBoolField(fields.escortDone, false) -- 921
	local cartDocked = parseBoolField(fields.cartDocked, false) -- 922
	local joined = parseBoolField(fields.joined, false) -- 923
	local c1Latch = parseBoolField(fields.c1Latch, false) -- 924
	local c2Latch = parseBoolField(fields.c2Latch, false) -- 925
	if settled == nil or handDone == nil or lineSaid == nil or tied == nil or carry == nil or escortDone == nil or cartDocked == nil or joined == nil or c1Latch == nil or c2Latch == nil then -- 925
		return {ok = false, status = "corrupt", reason = "布尔字段非法"} -- 929
	end -- 929
	local campRouteRaw = fields.campaignRoute or "" -- 931
	if campRouteRaw ~= "" and campRouteRaw ~= "outer" and campRouteRaw ~= "drygoods" then -- 931
		return {ok = false, status = "corrupt", reason = "campaignRoute 取值非法"} -- 933
	end -- 933
	local hp = intOf(fields.hp or "3", -1) -- 935
	local maxHp = intOf(fields.maxHp or "3", -1) -- 936
	if hp < 0 or maxHp <= 0 then -- 936
		return {ok = false, status = "corrupt", reason = "血量字段非法"} -- 938
	end -- 938
	return { -- 940
		ok = true, -- 941
		status = "ok", -- 942
		reason = "ok", -- 943
		state = { -- 944
			roomKey = roomKey, -- 945
			checkpoint = intOf(fields.checkpoint or "0", 0), -- 946
			seed = intOf(fields.seed or "20261124", 20261124), -- 947
			route = routeRaw, -- 948
			hp = hp, -- 949
			maxHp = maxHp, -- 950
			hpAtGate = intOf(fields.hpAtGate or "-1", -1), -- 951
			maxHpAtGate = intOf(fields.maxHpAtGate or "-1", -1), -- 952
			settled = settled, -- 953
			phase = fields.phase or "", -- 954
			countTick = math.max( -- 955
				0, -- 955
				intOf(fields.countTick or "0", 0) -- 955
			), -- 955
			phaseTick = math.max( -- 956
				0, -- 956
				intOf(fields.phaseTick or "0", 0) -- 956
			), -- 956
			handTicks = math.max( -- 957
				0, -- 957
				intOf(fields.handTicks or "0", 0) -- 957
			), -- 957
			handDone = handDone, -- 958
			lineSaid = lineSaid, -- 959
			tied = tied, -- 960
			carry = carry, -- 961
			escortDone = escortDone, -- 962
			craftedWeapon = fields.craftedWeapon or "", -- 963
			equippedWeapon = fields.equippedWeapon or "", -- 964
			wood = math.max( -- 965
				0, -- 965
				intOf(fields.wood or "0", 0) -- 965
			), -- 965
			bell = math.max( -- 966
				0, -- 966
				intOf(fields.bell or "0", 0) -- 966
			), -- 966
			scrap = math.max( -- 967
				0, -- 967
				intOf(fields.scrap or "0", 0) -- 967
			), -- 967
			wedge = math.max( -- 968
				0, -- 968
				intOf(fields.wedge or "0", 0) -- 968
			), -- 968
			ammo = math.max( -- 969
				0, -- 969
				intOf(fields.ammo or "0", 0) -- 969
			), -- 969
			shield = math.max( -- 970
				0, -- 970
				intOf(fields.shield or "0", 0) -- 970
			), -- 970
			pass = math.max( -- 971
				0, -- 971
				intOf(fields.pass or "0", 0) -- 971
			), -- 971
			quickbelt = math.max( -- 972
				0, -- 972
				intOf(fields.quickbelt or "0", 0) -- 972
			), -- 972
			taken = parseListField(fields.taken), -- 973
			segments = parseListField(fields.segments), -- 974
			cartAxle = intOf(fields.cartAxle or "0", 0), -- 975
			cartDocked = cartDocked, -- 976
			campaignRoute = campRouteRaw, -- 977
			joined = joined, -- 978
			c1Latch = c1Latch, -- 979
			c2Latch = c2Latch, -- 980
			talentSeed = math.max( -- 981
				0, -- 981
				intOf(fields.talentSeed or "0", 0) -- 981
			), -- 981
			talentRoom = fields.talentRoom or "", -- 982
			talentOffers = parseListField(fields.talentOffers), -- 983
			talentRanks = parseListField(fields.talentRanks), -- 984
			escortAttempt = math.max( -- 985
				1, -- 985
				intOf(fields.escortAttempt or "1", 1) -- 985
			), -- 985
			escortVariant = math.max( -- 986
				0, -- 986
				intOf(fields.escortVariant or "0", 0) -- 986
			), -- 986
			talentDeferred = parseBoolField(fields.talentDeferred, false) == true, -- 987
			talentVitality = math.max( -- 988
				0, -- 988
				intOf(fields.talentVitality or "0", 0) -- 988
			), -- 988
			talentReload = math.max( -- 989
				0, -- 989
				intOf(fields.talentReload or "0", 0) -- 989
			), -- 989
			talentGuard = math.max( -- 990
				0, -- 990
				intOf(fields.talentGuard or "0", 0) -- 990
			), -- 990
			talentCraft = math.max( -- 991
				0, -- 991
				intOf(fields.talentCraft or "0", 0) -- 991
			), -- 991
			props = parseListField(fields.props), -- 992
			playerX = intOf(fields.playerX or "-1", -1), -- 993
			playerY = intOf(fields.playerY or "0", 0), -- 994
			playerDepth = intOf(fields.playerDepth or "0", 0), -- 995
			gateTick = math.max( -- 996
				0, -- 996
				intOf(fields.gateTick or "0", 0) -- 996
			), -- 996
			gateEnemies = parseGateEnemies(fields.gateEnemies), -- 997
			gateInvuln = math.max( -- 998
				0, -- 998
				intOf(fields.gateInvuln or "0", 0) -- 998
			), -- 998
			gateFailCount = math.max( -- 999
				0, -- 999
				intOf(fields.gateFailCount or "0", 0) -- 999
			), -- 999
			gateNeedConfirm = parseBoolField(fields.gateNeedConfirm, false) == true, -- 1000
			hasBottle = parseBoolField(fields.hasBottle, false) == true, -- 1001
			villagePassed = parseBoolField(fields.villagePassed, false) == true, -- 1002
			savedAt = math.max( -- 1003
				0, -- 1003
				intOf(fields.savedAt or "0", 0) -- 1003
			), -- 1003
			playSeconds = math.max( -- 1004
				0, -- 1004
				intOf(fields.playSeconds or "0", 0) -- 1004
			) -- 1004
		} -- 1004
	} -- 1004
end -- 889
local function loadSessionAtPath(relFile, useBackups) -- 1009
	local target = absPath(relFile) -- 1010
	local tmp = target .. ".tmp" -- 1011
	local prev = prevPathFor(target, useBackups) -- 1012
	if not ops:exist(target) then -- 1012
		return readRecoveryFiles( -- 1014
			target, -- 1014
			tmp, -- 1014
			prev, -- 1014
			____exports.parseSession, -- 1014
			"无局中存档" -- 1014
		) -- 1014
	end -- 1014
	local parsed = ____exports.parseSession(loadText(target)) -- 1016
	if parsed.ok and parsed.state ~= nil then -- 1016
		if ops:exist(tmp) and sameContent(tmp, target) then -- 1016
			ops:remove(tmp) -- 1019
		end -- 1019
		return { -- 1021
			state = parsed.state, -- 1021
			status = "ok", -- 1021
			detail = "局中存档读取成功", -- 1021
			recovered = false, -- 1021
			backup = "" -- 1021
		} -- 1021
	end -- 1021
	if parsed.status == "corrupt" then -- 1021
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 1024
		if broken ~= "" and restoreFrom(tmp, target, false, ____exports.parseSession) then -- 1024
			local p = ____exports.parseSession(loadText(target)) -- 1026
			return { -- 1027
				state = p.state, -- 1027
				status = "ok", -- 1027
				detail = "原局中存档损坏，已用 .tmp 恢复", -- 1027
				recovered = true, -- 1027
				backup = broken -- 1027
			} -- 1027
		end -- 1027
		if broken ~= "" and restoreFrom(prev, target, true, ____exports.parseSession) then -- 1027
			local p = ____exports.parseSession(loadText(target)) -- 1030
			return { -- 1031
				state = p.state, -- 1031
				status = "ok", -- 1031
				detail = "原局中存档损坏，已用 .prev 恢复", -- 1031
				recovered = true, -- 1031
				backup = broken -- 1031
			} -- 1031
		end -- 1031
		return { -- 1033
			state = nil, -- 1033
			status = "corrupt", -- 1033
			detail = parsed.reason, -- 1033
			recovered = false, -- 1033
			backup = broken -- 1033
		} -- 1033
	end -- 1033
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 1035
	return { -- 1036
		state = nil, -- 1036
		status = "unsupported", -- 1036
		detail = parsed.reason, -- 1036
		recovered = false, -- 1036
		backup = backup -- 1036
	} -- 1036
end -- 1009
local function peekSlotSummary(slot) -- 1039
	local rel = ____exports.getSlotFile(slot) -- 1040
	local useBackups = usePortableBackupsForSession() -- 1041
	local target = absPath(rel) -- 1042
	local tmp = target .. ".tmp" -- 1043
	local prev = prevPathFor(target, useBackups) -- 1044
	local empty = { -- 1045
		id = slot, -- 1046
		exists = false, -- 1047
		status = "missing", -- 1048
		roomKey = "", -- 1049
		route = "", -- 1050
		hp = 0, -- 1051
		maxHp = 0, -- 1052
		savedAt = 0, -- 1053
		playSeconds = 0, -- 1054
		recovered = false -- 1055
	} -- 1055
	local candidates = {{path = target, rec = false}, {path = tmp, rec = true}, {path = prev, rec = true}} -- 1057
	local unreadableStatus = "missing" -- 1062
	local i = 0 -- 1063
	do -- 1063
		i = 0 -- 1064
		while i < #candidates do -- 1064
			do -- 1064
				local c = candidates[i + 1] -- 1065
				if not ops:exist(c.path) then -- 1065
					goto __continue190 -- 1067
				end -- 1067
				local parsed = ____exports.parseSession(loadText(c.path)) -- 1069
				if parsed.ok and parsed.state ~= nil then -- 1069
					return { -- 1071
						id = slot, -- 1072
						exists = true, -- 1073
						status = "ok", -- 1074
						roomKey = parsed.state.roomKey, -- 1075
						route = parsed.state.route, -- 1076
						hp = parsed.state.hp, -- 1077
						maxHp = parsed.state.maxHp, -- 1078
						savedAt = parsed.state.savedAt or 0, -- 1079
						playSeconds = parsed.state.playSeconds or 0, -- 1080
						recovered = c.rec -- 1081
					} -- 1081
				end -- 1081
				if unreadableStatus == "missing" then -- 1081
					unreadableStatus = parsed.status -- 1084
				end -- 1084
				if not c.rec and parsed.status == "unsupported" then -- 1084
					break -- 1085
				end -- 1085
			end -- 1085
			::__continue190:: -- 1085
			i = i + 1 -- 1064
		end -- 1064
	end -- 1064
	empty.status = unreadableStatus -- 1087
	return empty -- 1088
end -- 1039
function ____exports.hasSlotSave(slot) -- 1091
	return peekSlotSummary(slot).exists -- 1092
end -- 1091
function ____exports.loadSlot(slot) -- 1095
	return loadSessionAtPath( -- 1096
		____exports.getSlotFile(slot), -- 1096
		usePortableBackupsForSession() -- 1096
	) -- 1096
end -- 1095
function ____exports.saveSlot(slot, state) -- 1099
	if roomIndexByKey(state.roomKey) < 0 then -- 1099
		return false -- 1100
	end -- 1100
	return writeSaveFile( -- 1101
		absPath(____exports.getSlotFile(slot)), -- 1101
		____exports.formatSession(state), -- 1101
		usePortableBackupsForSession(), -- 1101
		____exports.parseSession -- 1101
	) -- 1101
end -- 1099
function ____exports.deleteSlot(slot) -- 1104
	return removeSaveFiles( -- 1105
		absPath(____exports.getSlotFile(slot)), -- 1105
		usePortableBackupsForSession() -- 1105
	) -- 1105
end -- 1104
function ____exports.listSaveSlots() -- 1108
	return { -- 1109
		peekSlotSummary("auto"), -- 1110
		peekSlotSummary(1), -- 1111
		peekSlotSummary(2), -- 1112
		peekSlotSummary(3) -- 1113
	} -- 1113
end -- 1108
function ____exports.hasAnySaveSlot() -- 1117
	return ____exports.hasSlotSave("auto") or ____exports.hasSlotSave(1) or ____exports.hasSlotSave(2) or ____exports.hasSlotSave(3) -- 1118
end -- 1117
function ____exports.hasSessionSave() -- 1121
	return ____exports.hasSlotSave("auto") -- 1122
end -- 1121
function ____exports.loadSession() -- 1125
	return ____exports.loadSlot("auto") -- 1126
end -- 1125
function ____exports.saveSession(state) -- 1129
	return ____exports.saveSlot("auto", state) -- 1130
end -- 1129
function ____exports.clearSession() -- 1133
	local target = absPath(____exports.getSlotFile("auto")) -- 1135
	local useBackups = usePortableBackupsForSession() -- 1136
	local files = {} -- 1137
	local needsBackup = false -- 1138
	for ____, path in ipairs({ -- 1139
		target, -- 1139
		target .. ".tmp", -- 1139
		prevPathFor(target, useBackups) -- 1139
	}) do -- 1139
		do -- 1139
			if not ops:exist(path) then -- 1139
				goto __continue206 -- 1140
			end -- 1140
			local text = ops:load(path) -- 1141
			if text == nil then -- 1141
				return false -- 1142
			end -- 1142
			local status = ____exports.parseSession(text).status -- 1143
			files[#files + 1] = {path = path, status = status} -- 1144
			if status ~= "ok" then -- 1144
				needsBackup = true -- 1145
			end -- 1145
		end -- 1145
		::__continue206:: -- 1145
	end -- 1145
	if needsBackup then -- 1145
		for ____, file in ipairs(files) do -- 1149
			local suffix = file.status == "ok" and ".reset" or "." .. file.status -- 1150
			if backupCorrupt(file.path, suffix, useBackups) == "" then -- 1150
				return false -- 1151
			end -- 1151
		end -- 1151
	end -- 1151
	return removeSaveFiles(target, useBackups) -- 1154
end -- 1133
return ____exports -- 1133