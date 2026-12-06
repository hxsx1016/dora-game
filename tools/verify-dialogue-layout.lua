-- 《向西守望》对白折行与面板边界静态验收
--
-- 覆盖：114 条剧本对白 + 11 条互动因果对白 + 过场/Tower 硬编码长句 + B 级气泡 + 手书卡，
--       断言折行后每行不超框、面板不超 maxW、中文避头尾无违例、单行像素几何与旧版一致。
--
-- 用法 1（引擎项目上下文，推荐）：
--     dofile("tools/verify-dialogue-layout.lua")
--
-- 用法 2（无引擎的 CLI 快速自检，走 Dora CLI 的裸 Lua 5.5 状态，字符串语义与游戏内一致）：
--     LUA_PATH="<repo>/?.lua;<repo>/?/init.lua;<Dora>/Assets/Script/Lib/?.lua;;" \
--     DORA_CLI_SCRIPT=tools/verify-dialogue-layout.lua Dora cli verify-dialogue-layout
--
-- 依赖：Script/watch/fe/ui/text_layout.lua 与 Script/watch/dialogues.lua（均为纯数据/纯逻辑模块）。

local tl = require("Script.watch.fe.ui.text_layout")
local dlg = require("Script.watch.dialogues")

local pass = 0
local fail = 0

local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS  %-46s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL  %-46s %s", tag, detail or ""))
	end
end

local function maxOf(t)
	local m = -1e9
	for i = 1, #t do
		if t[i] > m then
			m = t[i]
		end
	end
	return m
end

local function checkCinematic(id, line, hasSub, cy, maxW)
	local subText = hasSub and "按 E / 空格 / 左键 继续  (3/6)" or nil
	local L = tl.layoutCinematicDialogue({
		text = line.text,
		who = line.who,
		subText = subText,
		hasSub = hasSub,
		cx = maxW / 2 + 28,
		cy = cy,
		maxW = maxW,
	})
	local inner = L.panelW - tl.PANEL_RESERVED_LEFT - tl.PANEL_RIGHT_PAD
	local overflow = maxOf(L.lineWidths) - inner
	local viol = tl.lineBreakViolations(L.lines)
	local ok = overflow <= 0.5 and viol == 0 and L.panelW <= maxW + 0.5 and #L.lines <= 4
	-- 单行回归：与旧版逐像素一致
	if not hasSub and #L.lines == 1 then
		ok = ok and math.abs(L.nameY - (cy + 17)) <= 0.5 and math.abs(L.bodyY[1] - (cy - 11)) <= 0.5
			and L.panelH == 74 and L.panelW >= 540
	elseif hasSub and #L.lines == 1 then
		ok = ok and math.abs(L.nameY - (cy + 25)) <= 0.5 and math.abs(L.bodyY[1] - (cy + 1)) <= 0.5
			and math.abs(L.subY - (cy - 24)) <= 0.5 and L.panelH == 88
	end
	if not hasSub and #L.lines > 1 then
		ok = ok and math.abs(L.bottomY - (cy - 37)) <= 0.5
	end
	if not ok then
		fail = fail + 1
		print(string.format("FAIL  cinematic %-18s lines=%d overflow=%.1f viol=%d panelW=%.0f",
			id, #L.lines, overflow, viol, L.panelW))
		return nil
	end
	pass = pass + 1
	return L
end

local seal = { zhoushu = "兄", xiaoman = "妹", father = "父", mother = "母", raider = "寇", scavenger = "民", guard = "卒" }

local function checkBark(id, line)
	local maxBubW = math.min(1280 - 64, 520)
	local name = line.who ~= "" and line.who or (seal[line.speaker] or "记")
	local L = tl.layoutBarkDialogue(line.text, name, maxBubW)
	local left = L.stacked and 14 or L.textX
	local overflow = left + maxOf(L.lineWidths) - (L.width - 14)
	local ok = L.width <= maxBubW + 0.5 and overflow <= 0.5 and tl.lineBreakViolations(L.lines) == 0
	if not L.stacked then
		ok = ok and L.height == 42 and L.nameY == 21 and L.bodyY[1] == 21
	else
		-- Dora Y 轴向上：堆叠气泡内名签置顶，正文由上而下递减排布
		ok = ok and L.nameY > L.bodyY[1] and L.nameY < L.height and L.bodyY[#L.bodyY] > 0
		for bi = 2, #L.bodyY do
			ok = ok and L.bodyY[bi - 1] > L.bodyY[bi]
		end
	end
	if not ok then
		fail = fail + 1
		print(string.format("FAIL  bark %-22s lines=%d stacked=%s w=%.0f h=%.0f overflow=%.1f",
			id, #L.lines, tostring(L.stacked), L.width, L.height, overflow))
		return nil
	end
	pass = pass + 1
	return L
end

-- ---------------------------------------------------------------- 1. 全部剧本对白 + 互动序列
local ids = {}
for id in pairs(dlg.SCRIPT_DIALOGUES) do
	ids[#ids + 1] = id
end
table.sort(ids)

local cinematicCount, barkCount, wrappedCount, maxLines = 0, 0, 0, 0
for _, id in ipairs(ids) do
	local line = dlg.SCRIPT_DIALOGUES[id]
	if (line.tier or "bark") == "cinematic" then
		for _, maxW in ipairs({ 1224, 1100, 960 }) do
			local L = checkCinematic(id .. "@" .. maxW, line, false, 54, maxW)
			cinematicCount = cinematicCount + 1
			if L ~= nil then
				if #L.lines > 1 then
					wrappedCount = wrappedCount + 1
				end
				if #L.lines > maxLines then
					maxLines = #L.lines
				end
			end
		end
	else
		checkBark(id, line)
		barkCount = barkCount + 1
	end
end
check("1.1 cinematic 对白在 1224/1100/960 三档均不越框且无避头尾违例", fail == 0,
	string.format("checked=%d wrapped=%d maxLines=%d", cinematicCount, wrappedCount, maxLines))
check("1.2 bark 气泡单行/折行均不越气泡且无避头尾违例", fail == 0,
	string.format("bark=%d", barkCount))

-- ---------------------------------------------------------------- 2. 互动因果对白（带 15px 副行）
local interactiveChecked = 0
for _, seq in pairs(dlg.INTERACTIVE_STORY_SEQUENCES) do
	for _, id in ipairs(seq) do
		local line = dlg.SCRIPT_DIALOGUES[id]
		if line ~= nil then
			interactiveChecked = interactiveChecked + 1
			checkCinematic(id .. "@interactive", line, true, 62, 1224)
			local L = tl.layoutCinematicDialogue({
				text = line.text, who = line.who, hasSub = true,
				subText = "按 E / 空格 / 左键 继续  (5/6)", cx = 640, cy = 62, maxW = 1224,
			})
			if #L.lines > 2 then
				fail = fail + 1
				print("FAIL  interactive lines>2 " .. id .. " lines=" .. #L.lines)
			end
		end
	end
end
check("2.1 互动因果对白（含副行提示）全部 ≤2 行", interactiveChecked >= 11,
	string.format("checked=%d", interactiveChecked))

-- ---------------------------------------------------------------- 3. 过场 / Tower 硬编码长句与手书卡
local longCutscene = {
	{ id = "F03_ANSWER_BROTHER", maxW = 780, cy = 94,
	  text = "「哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？」",
	  who = "小满" },
	{ id = "P03_NOTE_LINE", maxW = 1216, cy = 52,
	  text = "别怕，哥来了。这是娘缝的红布袋，里头是爹的宁村所铜腰牌和写给北塔的字条，替我贴身揣紧。",
	  who = "周戍" },
}
for _, item in ipairs(longCutscene) do
	local L = tl.layoutCinematicDialogue({
		text = item.text, who = item.who, hasSub = false, cx = 640, cy = item.cy, maxW = item.maxW,
	})
	local inner = L.panelW - tl.PANEL_RESERVED_LEFT - tl.PANEL_RIGHT_PAD
	local overflow = maxOf(L.lineWidths) - inner
	check("3.1 过场长句不越框 " .. item.id,
		overflow <= 0.5 and L.panelW <= item.maxW + 0.5 and tl.lineBreakViolations(L.lines) == 0,
		string.format("lines=%d overflow=%.1f panelW=%.0f", #L.lines, overflow, L.panelW))
end

-- 手书卡：三处不同卡宽（右上角微卡 196、P03 特写卡 230、Tower 桌面卡 220）
local note = dlg.NEEDLE_NOTE_LINES[1]
local cardChecks = {
	{ name = "note-peek", width = 196, font = 18, spacing = 0.6 },
	{ name = "p03-card", width = 230, font = 18, spacing = 0.8 },
	{ name = "tower-card", width = 220, font = 15, spacing = 0.6 },
}
for _, card in ipairs(cardChecks) do
	local W = tl.wrapBlock(note, card.width, card.font, card.spacing)
	check("3.2 手书卡折行不越卡 " .. card.name,
		#W.lines >= 1 and maxOf(W.widths) <= card.width + 0.5,
		string.format("lines=%d maxW=%.1f cap=%d", #W.lines, maxOf(W.widths), card.width))
end

-- ---------------------------------------------------------------- 4. 极端长文本防御（降档 / 行数增长不溢出）
local longText = string.rep("这座城市在雨里安静得像一页没有写完的家书，", 8)
local L = tl.layoutCinematicDialogue({ text = longText, who = "周戍", hasSub = false, cx = 640, cy = 54, maxW = 1224 })
local inner = L.panelW - tl.PANEL_RESERVED_LEFT - tl.PANEL_RIGHT_PAD
check("4.1 超长文本自动降档且每行仍不越框",
	maxOf(L.lineWidths) <= inner + 0.5 and L.panelW <= 1224.5,
	string.format("lines=%d font=%d maxW=%.1f inner=%.1f", #L.lines, L.font.fontSize, maxOf(L.lineWidths), inner))
check("4.2 超长文本总行数有界（≤4 行），面板可容纳",
	#L.lines <= 4, string.format("lines=%d panelH=%.0f", #L.lines, L.panelH))

-- ---------------------------------------------------------------- 5. 面板几何回归
local short = tl.layoutCinematicDialogue({ text = "我们走吧。", who = "周戍", hasSub = false, cx = 640, cy = 54, maxW = 1224 })
check("5.1 单行短句几何与旧版逐像素一致",
	#short.lines == 1 and short.panelH == 74 and short.panelW >= 540
		and math.abs(short.nameY - 71) <= 0.5 and math.abs(short.bodyY[1] - 43) <= 0.5,
	string.format("panelW=%.1f nameY=%.1f bodyY=%.1f", short.panelW, short.nameY, short.bodyY[1]))
local two = tl.layoutCinematicDialogue({ text = dlg.SCRIPT_DIALOGUES.PB05.text, who = "周戍", hasSub = false, cx = 640, cy = 54, maxW = 1224 })
check("5.2 两行面板底边固定、高度按行增长",
	#two.lines == 2 and math.abs(two.bottomY - 17) <= 0.5 and two.panelH == 74 + two.font.lineStep,
	string.format("lines=%d bottomY=%.1f panelH=%.0f", #two.lines, two.bottomY, two.panelH))
-- 5.3 堆叠气泡 Y 轴方向（名签在最上方，正文由上而下递减）
local stackedBark = tl.layoutBarkDialogue("这座城市在雨里安静得像一页没有写完的家书，我们得趁夜色再往北走。", "周戍", 320)
check("5.3 堆叠气泡 Y 轴向上顺序正确（nameY > bodyY[1] > bodyY[2]）",
	stackedBark.stacked and #stackedBark.bodyY >= 2
		and stackedBark.nameY > stackedBark.bodyY[1]
		and stackedBark.bodyY[1] > stackedBark.bodyY[2]
		and stackedBark.bodyY[#stackedBark.bodyY] > 0,
	string.format("h=%.1f nameY=%.1f b1=%.1f b2=%.1f", stackedBark.height, stackedBark.nameY, stackedBark.bodyY[1] or -1, stackedBark.bodyY[2] or -1))
-- 5.4 竖屏窄面板下长 subText 自动折行不越框
local narrowSub = tl.layoutCinematicDialogue({
	text = dlg.SCRIPT_DIALOGUES.PB05.text,
	who = "周戍",
	subText = "按 E 轻叩两声木门，等屋里灯影动后再推门进去查看。",
	hasSub = true,
	cx = 240,
	cy = 56,
	maxW = 480,
})
local narrowInner = narrowSub.panelW - tl.PANEL_RESERVED_LEFT - tl.PANEL_RIGHT_PAD
check("5.4 竖屏窄面板长 subText 自动折行不越框",
	narrowSub.panelW <= 480.5 and narrowSub.subWidth <= narrowInner + 0.5 and #narrowSub.subLines >= 2,
	string.format("panelW=%.0f subLines=%d subW=%.1f inner=%.1f", narrowSub.panelW, #narrowSub.subLines, narrowSub.subWidth, narrowInner))

print(string.format("==== 对白排版验收汇总：PASS %d / FAIL %d ====", pass, fail))
if fail > 0 then
	return 1
end
return 0
