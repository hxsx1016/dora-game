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
function dirOf(path) -- 491
	local i = #path - 1 -- 492
	do -- 492
		while i >= 0 do -- 492
			local ch = __TS__StringCharAt(path, i) -- 494
			if ch == "/" or ch == "\\" then -- 494
				return __TS__StringSubstring(path, 0, i) -- 496
			end -- 496
			i = i - 1 -- 493
		end -- 493
	end -- 493
	return "" -- 499
end -- 499
--- 写入档案：写 `.tmp` → 校验 → 备份旧档到 `.prev`（校验成功才继续）→ 覆盖目标 → 回读校验。
-- 失败语义：
--   - 备份失败：不覆盖目标，清掉本次 `.tmp`（旧档完好），返回 false；
--   - 覆盖失败：尝试从 `.prev` 回滚；`.tmp` 保留为最新候选，返回 false；
--   - 校验失败：用 `.prev` 回滚；回滚失败则保留 `.tmp`，返回 false。
-- 未知版本原件（按路径保护）拒绝写入。
function ____exports.saveSave(state) -- 510
	return writeSaveFile( -- 511
		____exports.savePath(), -- 511
		formatSave(state), -- 511
		usePortableBackupsForProfile(), -- 511
		parseSave, -- 511
		fault -- 511
	) -- 511
end -- 510
function writeSaveFile(target, text, useBackups, parse, failure) -- 514
	if failure == nil then -- 514
		failure = "" -- 514
	end -- 514
	if failure == "write" then -- 514
		return false -- 515
	end -- 515
	ensureDir(dirOf(target)) -- 516
	local tmp = target .. ".tmp" -- 517
	local prev = prevPathFor(target, useBackups) -- 518
	local status = "missing" -- 519
	if ops:exist(target) then -- 519
		local original = ops:load(target) -- 521
		if original == nil then -- 521
			return false -- 522
		end -- 522
		status = parse(original).status -- 523
		if status == "unsupported" then -- 523
			return false -- 524
		end -- 524
		if status == "corrupt" and backupCorrupt(target, ".corrupt", useBackups) == "" then -- 524
			return false -- 525
		end -- 525
	end -- 525
	if status ~= "ok" and ops:exist(tmp) then -- 525
		local candidate = ops:load(tmp) -- 530
		if candidate == nil then -- 530
			return false -- 531
		end -- 531
		local candidateStatus = parse(candidate).status -- 532
		if candidateStatus == "unsupported" then -- 532
			return false -- 533
		end -- 533
		if candidateStatus == "ok" then -- 533
			if not copyVerified(tmp, target) then -- 533
				return false -- 535
			end -- 535
			status = "ok" -- 536
		end -- 536
	end -- 536
	if not preserveUnrecognizedFile(tmp, parse, useBackups) or status == "ok" and not preserveUnrecognizedFile(prev, parse, useBackups) then -- 536
		return false -- 541
	end -- 541
	if not ops:save(tmp, text) or not matchesText(tmp, text) then -- 541
		ops:remove(tmp) -- 543
		return false -- 544
	end -- 544
	if status == "ok" then -- 544
		ensureDir(dirOf(prev)) -- 547
		if not copyVerified(target, prev) then -- 547
			ops:remove(tmp) -- 549
			return false -- 550
		end -- 550
	end -- 550
	if failure == "replace" or not ops:copy(tmp, target) then -- 550
		if status == "ok" and not sameContent(target, prev) then -- 550
			copyVerified(prev, target) -- 554
		end -- 554
		return false -- 555
	end -- 555
	if failure == "verify" or not matchesText(target, text) then -- 555
		if status == "ok" and copyVerified(prev, target) then -- 555
			ops:remove(tmp) -- 558
		end -- 558
		return false -- 559
	end -- 559
	ops:remove(tmp) -- 561
	return true -- 562
end -- 562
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
--- 主件缺失时仍可读取有效恢复件；只有主件确实重建成功才报告已修复。
local function readRecoveryFiles(target, tmp, prev, parse, missingDetail) -- 398
	local status = "missing" -- 402
	local detail = missingDetail -- 403
	for ____, path in ipairs({tmp, prev}) do -- 404
		do -- 404
			if not ops:exist(path) then -- 404
				goto __continue84 -- 405
			end -- 405
			local parsed = parse(loadText(path)) -- 406
			if parsed.ok and parsed.state ~= nil then -- 406
				ensureDir(dirOf(target)) -- 408
				local restored = copyVerified(path, target) -- 409
				if restored and path == tmp then -- 409
					ops:remove(tmp) -- 410
				end -- 410
				detail = restored and "已从恢复文件重建主存档" or "已读取恢复文件，未能重建主存档" -- 411
				return { -- 412
					state = parsed.state, -- 412
					status = "ok", -- 412
					detail = detail, -- 412
					recovered = restored, -- 412
					backup = "" -- 412
				} -- 412
			end -- 412
			if status == "missing" then -- 412
				status = parsed.status -- 415
				detail = parsed.reason -- 416
			end -- 416
		end -- 416
		::__continue84:: -- 416
	end -- 416
	return { -- 419
		state = nil, -- 419
		status = status, -- 419
		detail = detail, -- 419
		recovered = false, -- 419
		backup = "" -- 419
	} -- 419
end -- 398
--- 读取档案。
-- 自愈顺序：
--   目标缺失 → 完整 `.tmp` → 完整 `.prev`；
--   目标损坏 → 完整 `.tmp`（最新候选）→ 完整 `.prev`。
-- 损坏/未知版本先派生备份；普通写档按原件版本判断能否覆盖。
function ____exports.loadSave() -- 429
	local target = absPath(effectiveSaveFile()) -- 430
	local useBackups = usePortableBackupsForProfile() -- 431
	local tmp = target .. ".tmp" -- 432
	local prev = prevPathFor(target, useBackups) -- 433
	if not ops:exist(target) then -- 433
		local result = readRecoveryFiles( -- 435
			target, -- 435
			tmp, -- 435
			prev, -- 435
			parseSave, -- 435
			"无档案，按新档起局" -- 435
		) -- 435
		local action = result.status == "ok" and "keep" or (result.status == "missing" and "none" or "reset") -- 436
		return __TS__ObjectAssign( -- 437
			{}, -- 437
			result, -- 437
			{ -- 437
				state = result.state or ____exports.emptySave(), -- 437
				action = action -- 437
			} -- 437
		) -- 437
	end -- 437
	local text = ops:load(target) -- 440
	local parsed = parseSave(text == nil and "" or text) -- 441
	if parsed.ok then -- 441
		if ops:exist(tmp) and sameContent(tmp, target) then -- 441
			ops:remove(tmp) -- 445
		end -- 445
		return { -- 447
			state = parsed.state, -- 448
			status = "ok", -- 448
			detail = parsed.reason, -- 449
			recovered = false, -- 450
			backup = "", -- 450
			action = "keep" -- 450
		} -- 450
	end -- 450
	if parsed.status == "corrupt" then -- 450
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 455
		if broken ~= "" and restoreFrom(tmp, target, false, parseSave) then -- 455
			return { -- 457
				state = parseSave(loadText(target)).state, -- 458
				status = "ok", -- 459
				detail = (("原档损坏（" .. parsed.reason) .. "），已用完整 .tmp 恢复，损坏件备份为 ") .. broken, -- 460
				recovered = true, -- 461
				backup = broken, -- 461
				action = "keep" -- 461
			} -- 461
		end -- 461
		if broken ~= "" and restoreFrom(prev, target, true, parseSave) then -- 461
			return { -- 465
				state = parseSave(loadText(target)).state, -- 466
				status = "ok", -- 467
				detail = (("原档损坏（" .. parsed.reason) .. "），已用 .prev 恢复，损坏件备份为 ") .. broken, -- 468
				recovered = true, -- 469
				backup = broken, -- 469
				action = "keep" -- 469
			} -- 469
		end -- 469
		return { -- 473
			state = ____exports.emptySave(), -- 474
			status = "corrupt", -- 474
			detail = (("档案损坏（" .. parsed.reason) .. "），原件保留") .. (broken ~= "" and "，损坏件备份为 " .. broken or "，备份失败（原件未动）"), -- 475
			recovered = false, -- 477
			backup = broken, -- 477
			action = "reset" -- 477
		} -- 477
	end -- 477
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 481
	return { -- 482
		state = ____exports.emptySave(), -- 483
		status = "unsupported", -- 483
		detail = (("档案版本不支持（" .. parsed.reason) .. "），原件保留") .. (backup ~= "" and "：" .. backup or "，备份失败（原件未动）"), -- 484
		recovered = false, -- 486
		backup = backup, -- 486
		action = "reset" -- 486
	} -- 486
end -- 429
--- 先清理可复活进度的候选件，失败时保留当前主文件供重试。
local function removeSaveFiles(target, useBackups) -- 566
	for ____, path in ipairs({ -- 567
		prevPathFor(target, useBackups), -- 567
		target .. ".tmp", -- 567
		target -- 567
	}) do -- 567
		if ops:exist(path) and not ops:remove(path) then -- 567
			return false -- 568
		end -- 568
	end -- 568
	return true -- 570
end -- 566
--- 恢复策略（给前端「档案损坏/版本不支持」页用）：把原件隔离到派生备份后删除。
-- 只有备份复制成功、内容与原件一致，才删除目标和可恢复候选。
function ____exports.resetSave() -- 577
	local target = absPath(effectiveSaveFile()) -- 578
	local useBackups = usePortableBackupsForProfile() -- 579
	local files = __TS__ArrayFilter( -- 580
		{ -- 580
			target, -- 580
			target .. ".tmp", -- 580
			prevPathFor(target, useBackups) -- 580
		}, -- 580
		function(____, path) return ops:exist(path) end -- 580
	) -- 580
	if #files == 0 then -- 580
		return false -- 581
	end -- 581
	for ____, path in ipairs(files) do -- 582
		if backupCorrupt(path, ".reset", useBackups) == "" then -- 582
			return false -- 583
		end -- 583
	end -- 583
	if not removeSaveFiles(target, useBackups) then -- 583
		return false -- 585
	end -- 585
	if ____exports.pendingMatchesCurrent() then -- 585
		____exports.clearProfilePending() -- 586
	end -- 586
	return true -- 587
end -- 577
--- 档案内容签名：用于「正式通关是否变化」的幂等判断。
function ____exports.saveSignature(state) -- 591
	return table.concat({ -- 592
		state.childCleared and "1" or "0", -- 593
		state.soldierCleared and "1" or "0", -- 594
		state.artifactOwned and "1" or "0", -- 595
		state.museumPhase, -- 596
		state.museumSeen and "1" or "0" -- 597
	}, "|") -- 597
end -- 591
____exports.SESSION_VERSION = 1 -- 605
____exports.SESSION_FILE = "watch-save/session.txt" -- 606
local customSessionFile = "" -- 698
local function effectiveSessionFile() -- 700
	if customSessionFile ~= "" then -- 700
		return customSessionFile -- 702
	end -- 702
	return isPortableSaveLayout() and ____exports.PORTABLE_AUTOSAVE_FILE or ____exports.SESSION_FILE -- 704
end -- 700
local function usePortableBackupsForSession() -- 707
	return customSessionFile == "" and isPortableSaveLayout() -- 708
end -- 707
function ____exports.getSlotFile(slot) -- 711
	if slot == "auto" then -- 711
		return effectiveSessionFile() -- 713
	end -- 713
	if customSessionFile ~= "" then -- 713
		return (customSessionFile .. ".slot") .. tostring(slot) -- 716
	end -- 716
	return isPortableSaveLayout() and ("slots/slot_" .. tostring(slot)) .. ".sav" or ("watch-save/slots/slot_" .. tostring(slot)) .. ".sav" -- 718
end -- 711
function ____exports.setSessionFile(path) -- 723
	customSessionFile = path -- 724
end -- 723
function ____exports.getSessionFile() -- 727
	return effectiveSessionFile() -- 728
end -- 727
function ____exports.nowUnixSeconds() -- 731
	local g = _G -- 732
	local ____temp_0 -- 733
	if g.os ~= nil then -- 733
		____temp_0 = g.os.time -- 733
	else -- 733
		____temp_0 = nil -- 733
	end -- 733
	local timeFn = ____temp_0 -- 733
	if type(timeFn) == "function" then -- 733
		local t = timeFn() -- 735
		if type(t) == "number" and t > 0 then -- 735
			return math.floor(t) -- 737
		end -- 737
	end -- 737
	return 0 -- 740
end -- 731
function ____exports.formatSavedAt(ts) -- 743
	if ts <= 0 then -- 743
		return "" -- 745
	end -- 745
	local g = _G -- 747
	local ____temp_1 -- 748
	if g.os ~= nil then -- 748
		____temp_1 = g.os.date -- 748
	else -- 748
		____temp_1 = nil -- 748
	end -- 748
	local dateFn = ____temp_1 -- 748
	if type(dateFn) == "function" then -- 748
		do -- 748
			local function ____catch() -- 748
				return true, "" -- 754
			end -- 754
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 754
				return true, dateFn("%Y-%m-%d %H:%M", ts) -- 751
			end) -- 751
			if not ____try then -- 751
				____hasReturned, ____returnValue = ____catch() -- 751
			end -- 751
			if ____hasReturned then -- 751
				return ____returnValue -- 750
			end -- 750
		end -- 750
	end -- 750
	return "" -- 757
end -- 743
function ____exports.formatPlayDuration(sec) -- 760
	local total = math.max( -- 761
		0, -- 761
		math.floor(sec) -- 761
	) -- 761
	if total <= 0 then -- 761
		return "" -- 763
	end -- 763
	local h = math.floor(total / 3600) -- 765
	local m = math.floor(total % 3600 / 60) -- 766
	local s = total % 60 -- 767
	local mm = m < 10 and "0" .. tostring(m) or "" .. tostring(m) -- 768
	local ss = s < 10 and "0" .. tostring(s) or "" .. tostring(s) -- 769
	if h > 0 then -- 769
		return (((tostring(h) .. ":") .. mm) .. ":") .. ss -- 771
	end -- 771
	return (mm .. ":") .. ss -- 773
end -- 760
local function parseBoolField(raw, fallback) -- 776
	if raw == nil then -- 776
		return fallback -- 778
	end -- 778
	if raw == "true" or raw == "1" then -- 778
		return true -- 781
	end -- 781
	if raw == "false" or raw == "0" then -- 781
		return false -- 784
	end -- 784
	return nil -- 786
end -- 776
local function parseListField(raw) -- 789
	if raw == nil or raw == "" then -- 789
		return {} -- 791
	end -- 791
	local parts = __TS__StringSplit(raw, ",") -- 793
	local out = {} -- 794
	local i = 0 -- 795
	do -- 795
		i = 0 -- 796
		while i < #parts do -- 796
			local item = __TS__StringTrim(parts[i + 1]) -- 797
			if item ~= "" then -- 797
				out[#out + 1] = item -- 799
			end -- 799
			i = i + 1 -- 796
		end -- 796
	end -- 796
	return out -- 802
end -- 789
local function parseGateEnemies(raw) -- 805
	if raw == nil then -- 805
		return nil -- 806
	end -- 806
	local enemies = {} -- 807
	for ____, item in ipairs(parseListField(raw)) do -- 808
		local fields = __TS__StringSplit(item, ":") -- 809
		if #fields ~= 4 or fields[2] ~= "0" and fields[2] ~= "1" then -- 809
			return nil -- 810
		end -- 810
		local x = intOf(fields[1], -1) -- 811
		local warnT = intOf(fields[3], -1) -- 812
		local fireCd = intOf(fields[4], -1) -- 813
		if x < 0 or warnT < 0 or fireCd < 0 then -- 813
			return nil -- 814
		end -- 814
		enemies[#enemies + 1] = {x = x, alive = fields[2] == "1", warnT = warnT, fireCd = fireCd} -- 815
	end -- 815
	return enemies -- 817
end -- 805
function ____exports.formatSession(s) -- 820
	return table.concat( -- 821
		{ -- 821
			"version=" .. tostring(____exports.SESSION_VERSION), -- 822
			"roomKey=" .. s.roomKey, -- 823
			"checkpoint=" .. tostring(math.floor(s.checkpoint + 0.5)), -- 824
			"seed=" .. tostring(math.floor(s.seed + 0.5)), -- 825
			"route=" .. s.route, -- 826
			"hp=" .. tostring(math.floor(s.hp + 0.5)), -- 827
			"maxHp=" .. tostring(math.floor(s.maxHp + 0.5)), -- 828
			"hpAtGate=" .. tostring(math.floor(s.hpAtGate + 0.5)), -- 829
			"maxHpAtGate=" .. tostring(math.floor(s.maxHpAtGate + 0.5)), -- 830
			"settled=" .. (s.settled and "true" or "false"), -- 831
			"phase=" .. s.phase, -- 832
			"countTick=" .. tostring(math.floor(s.countTick + 0.5)), -- 833
			"phaseTick=" .. tostring(math.floor(s.phaseTick + 0.5)), -- 834
			"handTicks=" .. tostring(math.floor(s.handTicks + 0.5)), -- 835
			"handDone=" .. (s.handDone and "true" or "false"), -- 836
			"lineSaid=" .. (s.lineSaid and "true" or "false"), -- 837
			"tied=" .. (s.tied and "true" or "false"), -- 838
			"carry=" .. (s.carry and "true" or "false"), -- 839
			"escortDone=" .. (s.escortDone and "true" or "false"), -- 840
			"craftedWeapon=" .. s.craftedWeapon, -- 841
			"equippedWeapon=" .. s.equippedWeapon, -- 842
			"wood=" .. tostring(math.floor(s.wood + 0.5)), -- 843
			"bell=" .. tostring(math.floor(s.bell + 0.5)), -- 844
			"scrap=" .. tostring(math.floor(s.scrap + 0.5)), -- 845
			"wedge=" .. tostring(math.floor(s.wedge + 0.5)), -- 846
			"ammo=" .. tostring(math.floor(s.ammo + 0.5)), -- 847
			"shield=" .. tostring(math.floor(s.shield + 0.5)), -- 848
			"pass=" .. tostring(math.floor(s.pass + 0.5)), -- 849
			"quickbelt=" .. tostring(math.floor(s.quickbelt + 0.5)), -- 850
			"taken=" .. table.concat(s.taken, ","), -- 851
			"segments=" .. table.concat(s.segments, ","), -- 852
			"cartAxle=" .. tostring(math.floor(s.cartAxle + 0.5)), -- 853
			"cartDocked=" .. (s.cartDocked and "true" or "false"), -- 854
			"campaignRoute=" .. (s.campaignRoute or ""), -- 855
			"joined=" .. (s.joined == true and "true" or "false"), -- 856
			"c1Latch=" .. (s.c1Latch == true and "true" or "false"), -- 857
			"c2Latch=" .. (s.c2Latch == true and "true" or "false"), -- 858
			"talentSeed=" .. tostring(math.floor((s.talentSeed or 0) + 0.5)), -- 859
			"talentRoom=" .. (s.talentRoom or ""), -- 860
			"talentOffers=" .. (s.talentOffers == nil and "" or table.concat(s.talentOffers, ",")), -- 861
			"talentRanks=" .. (s.talentRanks == nil and "" or table.concat(s.talentRanks, ",")), -- 862
			"escortAttempt=" .. tostring(math.floor((s.escortAttempt or 1) + 0.5)), -- 863
			"escortVariant=" .. tostring(math.floor((s.escortVariant or 0) + 0.5)), -- 864
			"talentDeferred=" .. (s.talentDeferred == true and "true" or "false"), -- 865
			"talentVitality=" .. tostring(math.floor((s.talentVitality or 0) + 0.5)), -- 866
			"talentReload=" .. tostring(math.floor((s.talentReload or 0) + 0.5)), -- 867
			"talentGuard=" .. tostring(math.floor((s.talentGuard or 0) + 0.5)), -- 868
			"talentCraft=" .. tostring(math.floor((s.talentCraft or 0) + 0.5)), -- 869
			"props=" .. (s.props == nil and "" or table.concat(s.props, ",")), -- 870
			"playerX=" .. tostring(s.playerX == nil and -1 or math.floor(s.playerX + 0.5)), -- 871
			"playerY=" .. tostring(s.playerY == nil and 0 or math.floor(s.playerY + 0.5)), -- 872
			"playerDepth=" .. tostring(s.playerDepth == nil and 0 or math.floor(s.playerDepth + 0.5)), -- 873
			"gateTick=" .. tostring(math.floor((s.gateTick or 0) + 0.5)), -- 874
			"gateEnemies=" .. table.concat( -- 875
				__TS__ArrayMap( -- 875
					s.gateEnemies or ({}), -- 875
					function(____, e) return table.concat( -- 875
						{ -- 876
							math.floor(e.x + 0.5), -- 876
							e.alive and 1 or 0, -- 876
							e.warnT, -- 876
							e.fireCd -- 876
						}, -- 876
						":" -- 876
					) end -- 876
				), -- 876
				"," -- 876
			), -- 876
			"gateInvuln=" .. tostring(s.gateInvuln or 0), -- 877
			"gateFailCount=" .. tostring(s.gateFailCount or 0), -- 878
			"gateNeedConfirm=" .. (s.gateNeedConfirm == true and "true" or "false"), -- 879
			"hasBottle=" .. (s.hasBottle == true and "true" or "false"), -- 880
			"villagePassed=" .. (s.villagePassed == true and "true" or "false"), -- 881
			"savedAt=" .. tostring(math.floor((s.savedAt ~= nil and s.savedAt > 0 and s.savedAt or ____exports.nowUnixSeconds()) + 0.5)), -- 882
			"playSeconds=" .. tostring(math.max( -- 883
				0, -- 883
				math.floor((s.playSeconds or 0) + 0.5) -- 883
			)), -- 883
			"" -- 884
		}, -- 884
		"\n" -- 885
	) -- 885
end -- 820
function ____exports.parseSession(text) -- 888
	if #text == 0 then -- 888
		return {ok = false, status = "corrupt", reason = "局中存档为空"} -- 890
	end -- 890
	local fields = readFields(text) -- 892
	local verRaw = fields.version -- 893
	if verRaw == nil then -- 893
		return {ok = false, status = "corrupt", reason = "缺少 version 行"} -- 895
	end -- 895
	local ver = intOf(verRaw, -1) -- 897
	if ver < 0 then -- 897
		return {ok = false, status = "corrupt", reason = "version 非法"} -- 899
	end -- 899
	if ver > ____exports.SESSION_VERSION then -- 899
		return { -- 902
			ok = false, -- 902
			status = "unsupported", -- 902
			reason = (("局中存档版本 " .. tostring(ver)) .. " 高于当前 ") .. tostring(____exports.SESSION_VERSION) -- 902
		} -- 902
	end -- 902
	local roomKey = fields.roomKey -- 904
	if roomKey == nil or roomKey == "" then -- 904
		return {ok = false, status = "corrupt", reason = "缺少 roomKey"} -- 906
	end -- 906
	local routeRaw = fields.route or "" -- 908
	if routeRaw ~= "" and routeRaw ~= "child" and routeRaw ~= "soldier" then -- 908
		return {ok = false, status = "corrupt", reason = "route 取值非法"} -- 910
	end -- 910
	local settled = parseBoolField(fields.settled, false) -- 912
	local handDone = parseBoolField(fields.handDone, false) -- 913
	local lineSaid = parseBoolField(fields.lineSaid, false) -- 914
	local tied = parseBoolField(fields.tied, false) -- 915
	local carry = parseBoolField(fields.carry, false) -- 916
	local escortDone = parseBoolField(fields.escortDone, false) -- 917
	local cartDocked = parseBoolField(fields.cartDocked, false) -- 918
	local joined = parseBoolField(fields.joined, false) -- 919
	local c1Latch = parseBoolField(fields.c1Latch, false) -- 920
	local c2Latch = parseBoolField(fields.c2Latch, false) -- 921
	if settled == nil or handDone == nil or lineSaid == nil or tied == nil or carry == nil or escortDone == nil or cartDocked == nil or joined == nil or c1Latch == nil or c2Latch == nil then -- 921
		return {ok = false, status = "corrupt", reason = "布尔字段非法"} -- 925
	end -- 925
	local campRouteRaw = fields.campaignRoute or "" -- 927
	if campRouteRaw ~= "" and campRouteRaw ~= "outer" and campRouteRaw ~= "drygoods" then -- 927
		return {ok = false, status = "corrupt", reason = "campaignRoute 取值非法"} -- 929
	end -- 929
	local hp = intOf(fields.hp or "3", -1) -- 931
	local maxHp = intOf(fields.maxHp or "3", -1) -- 932
	if hp < 0 or maxHp <= 0 then -- 932
		return {ok = false, status = "corrupt", reason = "血量字段非法"} -- 934
	end -- 934
	return { -- 936
		ok = true, -- 937
		status = "ok", -- 938
		reason = "ok", -- 939
		state = { -- 940
			roomKey = roomKey, -- 941
			checkpoint = intOf(fields.checkpoint or "0", 0), -- 942
			seed = intOf(fields.seed or "20261124", 20261124), -- 943
			route = routeRaw, -- 944
			hp = hp, -- 945
			maxHp = maxHp, -- 946
			hpAtGate = intOf(fields.hpAtGate or "-1", -1), -- 947
			maxHpAtGate = intOf(fields.maxHpAtGate or "-1", -1), -- 948
			settled = settled, -- 949
			phase = fields.phase or "", -- 950
			countTick = math.max( -- 951
				0, -- 951
				intOf(fields.countTick or "0", 0) -- 951
			), -- 951
			phaseTick = math.max( -- 952
				0, -- 952
				intOf(fields.phaseTick or "0", 0) -- 952
			), -- 952
			handTicks = math.max( -- 953
				0, -- 953
				intOf(fields.handTicks or "0", 0) -- 953
			), -- 953
			handDone = handDone, -- 954
			lineSaid = lineSaid, -- 955
			tied = tied, -- 956
			carry = carry, -- 957
			escortDone = escortDone, -- 958
			craftedWeapon = fields.craftedWeapon or "", -- 959
			equippedWeapon = fields.equippedWeapon or "", -- 960
			wood = math.max( -- 961
				0, -- 961
				intOf(fields.wood or "0", 0) -- 961
			), -- 961
			bell = math.max( -- 962
				0, -- 962
				intOf(fields.bell or "0", 0) -- 962
			), -- 962
			scrap = math.max( -- 963
				0, -- 963
				intOf(fields.scrap or "0", 0) -- 963
			), -- 963
			wedge = math.max( -- 964
				0, -- 964
				intOf(fields.wedge or "0", 0) -- 964
			), -- 964
			ammo = math.max( -- 965
				0, -- 965
				intOf(fields.ammo or "0", 0) -- 965
			), -- 965
			shield = math.max( -- 966
				0, -- 966
				intOf(fields.shield or "0", 0) -- 966
			), -- 966
			pass = math.max( -- 967
				0, -- 967
				intOf(fields.pass or "0", 0) -- 967
			), -- 967
			quickbelt = math.max( -- 968
				0, -- 968
				intOf(fields.quickbelt or "0", 0) -- 968
			), -- 968
			taken = parseListField(fields.taken), -- 969
			segments = parseListField(fields.segments), -- 970
			cartAxle = intOf(fields.cartAxle or "0", 0), -- 971
			cartDocked = cartDocked, -- 972
			campaignRoute = campRouteRaw, -- 973
			joined = joined, -- 974
			c1Latch = c1Latch, -- 975
			c2Latch = c2Latch, -- 976
			talentSeed = math.max( -- 977
				0, -- 977
				intOf(fields.talentSeed or "0", 0) -- 977
			), -- 977
			talentRoom = fields.talentRoom or "", -- 978
			talentOffers = parseListField(fields.talentOffers), -- 979
			talentRanks = parseListField(fields.talentRanks), -- 980
			escortAttempt = math.max( -- 981
				1, -- 981
				intOf(fields.escortAttempt or "1", 1) -- 981
			), -- 981
			escortVariant = math.max( -- 982
				0, -- 982
				intOf(fields.escortVariant or "0", 0) -- 982
			), -- 982
			talentDeferred = parseBoolField(fields.talentDeferred, false) == true, -- 983
			talentVitality = math.max( -- 984
				0, -- 984
				intOf(fields.talentVitality or "0", 0) -- 984
			), -- 984
			talentReload = math.max( -- 985
				0, -- 985
				intOf(fields.talentReload or "0", 0) -- 985
			), -- 985
			talentGuard = math.max( -- 986
				0, -- 986
				intOf(fields.talentGuard or "0", 0) -- 986
			), -- 986
			talentCraft = math.max( -- 987
				0, -- 987
				intOf(fields.talentCraft or "0", 0) -- 987
			), -- 987
			props = parseListField(fields.props), -- 988
			playerX = intOf(fields.playerX or "-1", -1), -- 989
			playerY = intOf(fields.playerY or "0", 0), -- 990
			playerDepth = intOf(fields.playerDepth or "0", 0), -- 991
			gateTick = math.max( -- 992
				0, -- 992
				intOf(fields.gateTick or "0", 0) -- 992
			), -- 992
			gateEnemies = parseGateEnemies(fields.gateEnemies), -- 993
			gateInvuln = math.max( -- 994
				0, -- 994
				intOf(fields.gateInvuln or "0", 0) -- 994
			), -- 994
			gateFailCount = math.max( -- 995
				0, -- 995
				intOf(fields.gateFailCount or "0", 0) -- 995
			), -- 995
			gateNeedConfirm = parseBoolField(fields.gateNeedConfirm, false) == true, -- 996
			hasBottle = parseBoolField(fields.hasBottle, false) == true, -- 997
			villagePassed = parseBoolField(fields.villagePassed, false) == true, -- 998
			savedAt = math.max( -- 999
				0, -- 999
				intOf(fields.savedAt or "0", 0) -- 999
			), -- 999
			playSeconds = math.max( -- 1000
				0, -- 1000
				intOf(fields.playSeconds or "0", 0) -- 1000
			) -- 1000
		} -- 1000
	} -- 1000
end -- 888
local function loadSessionAtPath(relFile, useBackups) -- 1005
	local target = absPath(relFile) -- 1006
	local tmp = target .. ".tmp" -- 1007
	local prev = prevPathFor(target, useBackups) -- 1008
	if not ops:exist(target) then -- 1008
		return readRecoveryFiles( -- 1010
			target, -- 1010
			tmp, -- 1010
			prev, -- 1010
			____exports.parseSession, -- 1010
			"无局中存档" -- 1010
		) -- 1010
	end -- 1010
	local parsed = ____exports.parseSession(loadText(target)) -- 1012
	if parsed.ok and parsed.state ~= nil then -- 1012
		if ops:exist(tmp) and sameContent(tmp, target) then -- 1012
			ops:remove(tmp) -- 1015
		end -- 1015
		return { -- 1017
			state = parsed.state, -- 1017
			status = "ok", -- 1017
			detail = "局中存档读取成功", -- 1017
			recovered = false, -- 1017
			backup = "" -- 1017
		} -- 1017
	end -- 1017
	if parsed.status == "corrupt" then -- 1017
		local broken = backupCorrupt(target, ".corrupt", useBackups) -- 1020
		if broken ~= "" and restoreFrom(tmp, target, false, ____exports.parseSession) then -- 1020
			local p = ____exports.parseSession(loadText(target)) -- 1022
			return { -- 1023
				state = p.state, -- 1023
				status = "ok", -- 1023
				detail = "原局中存档损坏，已用 .tmp 恢复", -- 1023
				recovered = true, -- 1023
				backup = broken -- 1023
			} -- 1023
		end -- 1023
		if broken ~= "" and restoreFrom(prev, target, true, ____exports.parseSession) then -- 1023
			local p = ____exports.parseSession(loadText(target)) -- 1026
			return { -- 1027
				state = p.state, -- 1027
				status = "ok", -- 1027
				detail = "原局中存档损坏，已用 .prev 恢复", -- 1027
				recovered = true, -- 1027
				backup = broken -- 1027
			} -- 1027
		end -- 1027
		return { -- 1029
			state = nil, -- 1029
			status = "corrupt", -- 1029
			detail = parsed.reason, -- 1029
			recovered = false, -- 1029
			backup = broken -- 1029
		} -- 1029
	end -- 1029
	local backup = backupCorrupt(target, ".unsupported", useBackups) -- 1031
	return { -- 1032
		state = nil, -- 1032
		status = "unsupported", -- 1032
		detail = parsed.reason, -- 1032
		recovered = false, -- 1032
		backup = backup -- 1032
	} -- 1032
end -- 1005
local function peekSlotSummary(slot) -- 1035
	local rel = ____exports.getSlotFile(slot) -- 1036
	local useBackups = usePortableBackupsForSession() -- 1037
	local target = absPath(rel) -- 1038
	local tmp = target .. ".tmp" -- 1039
	local prev = prevPathFor(target, useBackups) -- 1040
	local empty = { -- 1041
		id = slot, -- 1042
		exists = false, -- 1043
		status = "missing", -- 1044
		roomKey = "", -- 1045
		route = "", -- 1046
		hp = 0, -- 1047
		maxHp = 0, -- 1048
		savedAt = 0, -- 1049
		playSeconds = 0, -- 1050
		recovered = false -- 1051
	} -- 1051
	local candidates = {{path = target, rec = false}, {path = tmp, rec = true}, {path = prev, rec = true}} -- 1053
	local unreadableStatus = "missing" -- 1058
	local i = 0 -- 1059
	do -- 1059
		i = 0 -- 1060
		while i < #candidates do -- 1060
			do -- 1060
				local c = candidates[i + 1] -- 1061
				if not ops:exist(c.path) then -- 1061
					goto __continue189 -- 1063
				end -- 1063
				local parsed = ____exports.parseSession(loadText(c.path)) -- 1065
				if parsed.ok and parsed.state ~= nil then -- 1065
					return { -- 1067
						id = slot, -- 1068
						exists = true, -- 1069
						status = "ok", -- 1070
						roomKey = parsed.state.roomKey, -- 1071
						route = parsed.state.route, -- 1072
						hp = parsed.state.hp, -- 1073
						maxHp = parsed.state.maxHp, -- 1074
						savedAt = parsed.state.savedAt or 0, -- 1075
						playSeconds = parsed.state.playSeconds or 0, -- 1076
						recovered = c.rec -- 1077
					} -- 1077
				end -- 1077
				if unreadableStatus == "missing" then -- 1077
					unreadableStatus = parsed.status -- 1080
				end -- 1080
				if not c.rec and parsed.status == "unsupported" then -- 1080
					break -- 1081
				end -- 1081
			end -- 1081
			::__continue189:: -- 1081
			i = i + 1 -- 1060
		end -- 1060
	end -- 1060
	empty.status = unreadableStatus -- 1083
	return empty -- 1084
end -- 1035
function ____exports.hasSlotSave(slot) -- 1087
	return peekSlotSummary(slot).exists -- 1088
end -- 1087
function ____exports.loadSlot(slot) -- 1091
	return loadSessionAtPath( -- 1092
		____exports.getSlotFile(slot), -- 1092
		usePortableBackupsForSession() -- 1092
	) -- 1092
end -- 1091
function ____exports.saveSlot(slot, state) -- 1095
	return writeSaveFile( -- 1096
		absPath(____exports.getSlotFile(slot)), -- 1096
		____exports.formatSession(state), -- 1096
		usePortableBackupsForSession(), -- 1096
		____exports.parseSession -- 1096
	) -- 1096
end -- 1095
function ____exports.deleteSlot(slot) -- 1099
	return removeSaveFiles( -- 1100
		absPath(____exports.getSlotFile(slot)), -- 1100
		usePortableBackupsForSession() -- 1100
	) -- 1100
end -- 1099
function ____exports.listSaveSlots() -- 1103
	return { -- 1104
		peekSlotSummary("auto"), -- 1105
		peekSlotSummary(1), -- 1106
		peekSlotSummary(2), -- 1107
		peekSlotSummary(3) -- 1108
	} -- 1108
end -- 1103
function ____exports.hasAnySaveSlot() -- 1112
	return ____exports.hasSlotSave("auto") or ____exports.hasSlotSave(1) or ____exports.hasSlotSave(2) or ____exports.hasSlotSave(3) -- 1113
end -- 1112
function ____exports.hasSessionSave() -- 1116
	return ____exports.hasSlotSave("auto") -- 1117
end -- 1116
function ____exports.loadSession() -- 1120
	return ____exports.loadSlot("auto") -- 1121
end -- 1120
function ____exports.saveSession(state) -- 1124
	return ____exports.saveSlot("auto", state) -- 1125
end -- 1124
function ____exports.clearSession() -- 1128
	local target = absPath(____exports.getSlotFile("auto")) -- 1130
	local useBackups = usePortableBackupsForSession() -- 1131
	local files = {} -- 1132
	local needsBackup = false -- 1133
	for ____, path in ipairs({ -- 1134
		target, -- 1134
		target .. ".tmp", -- 1134
		prevPathFor(target, useBackups) -- 1134
	}) do -- 1134
		do -- 1134
			if not ops:exist(path) then -- 1134
				goto __continue204 -- 1135
			end -- 1135
			local text = ops:load(path) -- 1136
			if text == nil then -- 1136
				return false -- 1137
			end -- 1137
			local status = ____exports.parseSession(text).status -- 1138
			files[#files + 1] = {path = path, status = status} -- 1139
			if status ~= "ok" then -- 1139
				needsBackup = true -- 1140
			end -- 1140
		end -- 1140
		::__continue204:: -- 1140
	end -- 1140
	if needsBackup then -- 1140
		for ____, file in ipairs(files) do -- 1144
			local suffix = file.status == "ok" and ".reset" or "." .. file.status -- 1145
			if backupCorrupt(file.path, suffix, useBackups) == "" then -- 1145
				return false -- 1146
			end -- 1146
		end -- 1146
	end -- 1146
	return removeSaveFiles(target, useBackups) -- 1149
end -- 1128
return ____exports -- 1128