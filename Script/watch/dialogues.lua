-- [ts]: dialogues.ts
local ____exports = {} -- 1
function ____exports.speakerIdOf(line) -- 35
	if line.speaker ~= nil then -- 36
		return line.speaker -- 37
	end -- 37
	if line.who == "周戍" then -- 39
		return "zhoushu" -- 39
	end -- 39
	if line.who == "小满" then -- 40
		return "xiaoman" -- 40
	end -- 40
	if line.who == "父亲" then -- 41
		return "father" -- 41
	end -- 41
	if line.who == "母亲" then -- 42
		return "mother" -- 42
	end -- 42
	if line.who == "袭城者" then -- 43
		return "raider" -- 43
	end -- 43
	if line.who == "拾荒者" then -- 44
		return "scavenger" -- 44
	end -- 44
	if line.who == "守卒" then -- 45
		return "guard" -- 45
	end -- 45
	return "narrator" -- 46
end -- 35
function ____exports.dialogueTierOf(line) -- 49
	return line.tier or "bark" -- 50
end -- 49
--- 针套内折纸手书原词（T3 值夜室交物与片尾可辨读）
____exports.NEEDLE_NOTE_LINES = {"女童小满，托北塔收留。", "周戍"} -- 63
--- 全篇定稿对白表（D01–D65 + G06，兄妹关系 + 数到二十统一口径）
____exports.SCRIPT_DIALOGUES = { -- 69
	D30 = { -- 71
		id = "D30", -- 71
		who = "父亲", -- 71
		speaker = "father", -- 71
		tier = "cinematic", -- 71
		text = "小满，快醒醒！别点灯，倭寇破城了！", -- 71
		duration = 2, -- 71
		urgent = true, -- 71
		voiced = true -- 71
	}, -- 71
	D31 = { -- 72
		id = "D31", -- 72
		who = "母亲", -- 72
		speaker = "mother", -- 72
		tier = "cinematic", -- 72
		text = "我把门顶上！小满——快从后屋躲进柜子里！", -- 72
		duration = 2, -- 72
		urgent = true -- 72
	}, -- 72
	D32 = { -- 73
		id = "D32", -- 73
		who = "小满", -- 73
		speaker = "xiaoman", -- 73
		tier = "cinematic", -- 73
		text = "爹？娘？外头起火了……", -- 73
		duration = 1.5 -- 73
	}, -- 73
	D33 = { -- 74
		id = "D33", -- 74
		who = "袭城者", -- 74
		speaker = "raider", -- 74
		tier = "cinematic", -- 74
		text = "里头还有喘气的。搜干净！", -- 74
		duration = 2.2, -- 74
		urgent = true -- 74
	}, -- 74
	D34 = { -- 75
		id = "D34", -- 75
		who = "小满", -- 75
		speaker = "xiaoman", -- 75
		tier = "cinematic", -- 75
		text = "……娘。", -- 75
		duration = 1.6 -- 75
	}, -- 75
	D35 = {id = "D35", who = "周戍", text = "小满？小满，应一声。是哥。", duration = 2.8}, -- 78
	D36 = {id = "D36", who = "小满", text = "……哥？", duration = 1.8}, -- 79
	D01 = {id = "D01", who = "周戍", text = "是我，别怕。……这个沉，替我揣怀里。", duration = 3}, -- 82
	D02 = {id = "D02", who = "小满", text = "……你不走么？", duration = 2}, -- 83
	D03 = {id = "D03", who = "周戍", text = "我只有你了。起来，一道走。", duration = 2.8}, -- 84
	D37 = {id = "D37", who = "小满", text = "我听见娘叫我跑。", duration = 2.2}, -- 85
	D38 = {id = "D38", who = "周戍", text = "她叫得对。", duration = 2}, -- 86
	D57 = {id = "D57", who = "小满", text = "爹说过，这城墙是汤公带人筑的。", duration = 2.8}, -- 87
	D58 = {id = "D58", who = "周戍", text = "墙是死的，得有人守。", duration = 2.4}, -- 88
	D21 = {id = "D21", who = "小满", text = "……这是娘用的桶。早起才补的箍，还漏水呢。", duration = 3.2}, -- 91
	D22 = {id = "D22", who = "周戍", text = "认得。娘系桶，一直用红绳。", duration = 2.6}, -- 92
	D39 = {id = "D39", who = "周戍", text = "洗把手。哥在门口等你。", duration = 2.4}, -- 93
	D23 = { -- 96
		id = "D23", -- 96
		who = "袭城者", -- 96
		text = "外城都砸开了，剩你一个，还占着街口做甚？", -- 96
		duration = 3, -- 96
		urgent = true -- 96
	}, -- 96
	D24 = {id = "D24", who = "周戍", text = "里头还有人没走。", duration = 2.4}, -- 97
	D40 = {id = "D40", who = "小满", text = "哥，你手上有血。", duration = 2.2}, -- 98
	D41 = {id = "D41", who = "周戍", text = "不是我的。", duration = 2}, -- 99
	D04 = {id = "D04", who = "周戍", text = "瞧我。……好了，跟上。", duration = 2.4}, -- 100
	D05 = {id = "D05", who = "小满", text = "窗上那块木板……好像能落下来。", duration = 2.8}, -- 103
	D42 = {id = "D42", who = "周戍", text = "别听外头。跟着我走。", duration = 2.4}, -- 104
	D06 = {id = "D06", who = "小满", text = "没落下。", duration = 2}, -- 107
	C1A = {id = "C1A", who = "小满", text = "哥，这院子堵死了……", duration = 2.4}, -- 110
	C1B = {id = "C1B", who = "周戍", text = "绕栏后走。横闩在门背，我替你掀开。", duration = 2.8}, -- 111
	C1C = {id = "C1C", who = "周戍", text = "闩开了，紧跟我进粮棚。", duration = 2.2}, -- 112
	D07 = {id = "D07", who = "小满", text = "车轮压过这儿——你看，石槽磨亮了。", duration = 3}, -- 115
	D43 = {id = "D43", who = "周戍", text = "抓紧我衣角。车轮响，也别松手。", duration = 2.8}, -- 116
	D08 = {id = "D08", who = "周戍", text = "眼尖。走，闩起了。", duration = 2.4}, -- 117
	D09 = {id = "D09", who = "周戍", text = "站那根大柱后头去。门响了，也先莫探头。", duration = 3}, -- 120
	D44 = {id = "D44", who = "小满", text = "哥，门开了你先走。", duration = 2.2}, -- 121
	D45 = {id = "D45", who = "周戍", text = "门开了，你先走。", duration = 2.2}, -- 122
	D59 = {id = "D59", who = "小满", text = "这绞盘，爹也修过？", duration = 2.4}, -- 123
	D60 = {id = "D60", who = "周戍", text = "嗯。他教过我。", duration = 2.2}, -- 124
	GATE_WOUND = { -- 127
		id = "GATE_WOUND", -- 127
		who = "周戍", -- 127
		speaker = "zhoushu", -- 127
		tier = "bark", -- 127
		text = "嘶……腿挨了一铳，待会儿怕是冲不出门了……", -- 127
		duration = 2.8, -- 127
		urgent = true -- 127
	}, -- 127
	D10 = { -- 130
		id = "D10", -- 130
		who = "小满", -- 130
		speaker = "xiaoman", -- 130
		tier = "bark", -- 130
		text = "门开了！哥，你也出来呀！", -- 130
		duration = 2 -- 130
	}, -- 130
	D11 = { -- 131
		id = "D11", -- 131
		who = "周戍", -- 131
		speaker = "zhoushu", -- 131
		tier = "cinematic", -- 131
		text = "门栓在里头，得有人落。小满，慢慢数到二十。哥要是还没出来，你就往北塔走。", -- 131
		duration = 4.2, -- 131
		voiced = true -- 131
	}, -- 131
	D25 = { -- 132
		id = "D25", -- 132
		who = "小满", -- 132
		speaker = "xiaoman", -- 132
		tier = "bark", -- 132
		text = "……要是中间数岔了呢？", -- 132
		duration = 2.2 -- 132
	}, -- 132
	D26 = { -- 133
		id = "D26", -- 133
		who = "周戍", -- 133
		speaker = "zhoushu", -- 133
		tier = "bark", -- 133
		text = "顺着往下数，不许重头来。", -- 133
		duration = 2.4 -- 133
	}, -- 133
	D12 = { -- 134
		id = "D12", -- 134
		who = "周戍", -- 134
		speaker = "zhoushu", -- 134
		tier = "cinematic", -- 134
		text = "到了北塔敲两下门，把针套里的字递进去。", -- 134
		duration = 2.8 -- 134
	}, -- 134
	D46 = {id = "D46", who = "小满", text = "那你快点。", duration = 2}, -- 135
	D47 = {id = "D47", who = "周戍", text = "数慢一点。", duration = 2}, -- 136
	D61 = {id = "D61", who = "小满", text = "汤公把城筑得这么牢……", duration = 2.4}, -- 137
	D62 = {id = "D62", who = "周戍", text = "他筑的是墙。我守的是你。", duration = 2.8}, -- 138
	D13 = {id = "D13", who = "小满", text = "……二十了。我往北去了。", duration = 3.2}, -- 141
	D48 = {id = "D48", who = "周戍", text = "小满——别数了。", duration = 2.2}, -- 142
	D49 = {id = "D49", who = "小满", text = "哥！", duration = 1.6}, -- 143
	D50 = {id = "D50", who = "周戍", text = "走。一起往北。", duration = 2.4}, -- 144
	D51 = {id = "D51", who = "小满", text = "你的手在抖。", duration = 2.2}, -- 145
	D52 = {id = "D52", who = "周戍", text = "留着路上再抖。", duration = 2.4}, -- 146
	G06A = { -- 149
		id = "G06A", -- 149
		who = "小满", -- 149
		speaker = "xiaoman", -- 149
		tier = "bark", -- 149
		text = "去哪儿？", -- 149
		duration = 1.8 -- 149
	}, -- 149
	G06B = { -- 150
		id = "G06B", -- 150
		who = "周戍", -- 150
		speaker = "zhoushu", -- 150
		tier = "bark", -- 150
		text = "北塔。你看山头那盏灯，还亮着。", -- 150
		duration = 2.6 -- 150
	}, -- 150
	G06C = { -- 151
		id = "G06C", -- 151
		who = "周戍", -- 151
		speaker = "zhoushu", -- 151
		tier = "bark", -- 151
		text = "脚跑肿了吧？上来，哥背你翻过前头石阶。", -- 151
		duration = 2.8 -- 151
	}, -- 151
	V1_SCAV = { -- 154
		id = "V1_SCAV", -- 154
		who = "拾荒者", -- 154
		speaker = "scavenger", -- 154
		tier = "bark", -- 154
		text = "谁在院里翻东西？城破了，这院里的存粮归我！", -- 154
		duration = 2.8, -- 154
		urgent = true -- 154
	}, -- 154
	D27 = { -- 155
		id = "D27", -- 155
		who = "拾荒者", -- 155
		speaker = "scavenger", -- 155
		tier = "cinematic", -- 155
		text = "沟底下藏了个娃娃？方才是你摔的瓦罐？", -- 155
		duration = 3 -- 155
	}, -- 155
	D28 = { -- 156
		id = "D28", -- 156
		who = "小满", -- 156
		speaker = "xiaoman", -- 156
		tier = "cinematic", -- 156
		text = "大叔……你见着我哥么？守城的，穿着青布号衣。", -- 156
		duration = 3 -- 156
	}, -- 156
	D29 = { -- 157
		id = "D29", -- 157
		who = "拾荒者", -- 157
		speaker = "scavenger", -- 157
		tier = "cinematic", -- 157
		text = "没见着。我躲进村那会儿，灶早就凉透了……快走吧。", -- 157
		duration = 3.2 -- 157
	}, -- 157
	D14 = {id = "D14", who = "守卒", text = "外头何人？", duration = 2}, -- 160
	D15 = {id = "D15", who = "小满", text = "我……城里出来的。", duration = 2.2}, -- 161
	D16 = {id = "D16", who = "守卒", text = "叫什么名？", duration = 2}, -- 162
	D17 = {id = "D17", who = "小满", text = "小满。", duration = 1.8}, -- 163
	D63 = {id = "D63", who = "守卒", text = "周？当年跟着信国公筑城的周家？", duration = 3}, -- 164
	D64 = {id = "D64", who = "小满", text = "我爹给他搬过石头。", duration = 2.4}, -- 165
	D18 = {id = "D18", who = "守卒", text = "送你出城那人呢？", duration = 2.2}, -- 166
	D19 = {id = "D19", who = "小满", text = "周戍。还在城门那头。", duration = 2.6}, -- 167
	D53 = {id = "D53", who = "守卒", text = "门外还有一位？", duration = 2.2}, -- 168
	D54 = {id = "D54", who = "小满", text = "我哥。门是他放下的。", duration = 2.6}, -- 169
	D20 = {id = "D20", who = "小满", text = "西窗上那盏灯……能留着么？", duration = 3.2}, -- 170
	D55 = {id = "D55", who = "小满", text = "哥，灯还亮着。", duration = 2.4}, -- 171
	D56 = {id = "D56", who = "周戍", text = "亮着。走过来就看得见。", duration = 2.6}, -- 172
	D65 = {id = "D65", who = "守卒", text = "信国公老了还往海边赶。你们走吧，灯我替你们看着。", duration = 3.8}, -- 173
	E1A = {id = "E1A", who = "小满", text = "哥，你的背好热。火铳声响的时候，我把脸埋进去就好。", duration = 3}, -- 176
	E1B = {id = "E1B", who = "周戍", text = "抱紧领口，莫松手。过了前头残坊就安静些。", duration = 2.8}, -- 177
	E2A = {id = "E2A", who = "小满", text = "粮棚里这铜铃声，听着像城门口挂的那一只。", duration = 2.8}, -- 178
	E2B = {id = "E2B", who = "周戍", text = "顺手收着。到山腰工台，哥替你把火铳再修稳些。", duration = 3}, -- 179
	E3A = {id = "E3A", who = "周戍", text = "先在干草席上坐会儿。风灯暖着，你歇一歇。", duration = 3}, -- 180
	E3B = {id = "E3B", who = "小满", text = "我不累。哥，你手上的灰我都看得见，慢些修。", duration = 2.8}, -- 181
	E3C = { -- 182
		id = "E3C", -- 182
		who = "小满", -- 182
		speaker = "xiaoman", -- 182
		tier = "bark", -- 182
		text = "铜铃铳响得好清亮！这回隔着远也能把追兵引开。", -- 182
		duration = 2.6 -- 182
	}, -- 182
	E3C_LANTERN = { -- 183
		id = "E3C_LANTERN", -- 183
		who = "小满", -- 183
		speaker = "xiaoman", -- 183
		tier = "bark", -- 183
		text = "引路灯铳照得好亮！前头山道一眼就看清了。", -- 183
		duration = 2.6 -- 183
	}, -- 183
	E4A = {id = "E4A", who = "小满", text = "山风好大……北塔的屋檐我都看清楚了。", duration = 2.8}, -- 184
	E4B = {id = "E4B", who = "周戍", text = "快翻过这道窄崖了。抓牢，哥带你冲过去。", duration = 2.8}, -- 185
	E5A = {id = "E5A", who = "小满", text = "哥，天边泛白了——北塔的灯真的还亮着！", duration = 3}, -- 186
	E5B = {id = "E5B", who = "周戍", text = "亮着。穿过这道坡，咱们就能敲门了。", duration = 2.8}, -- 187
	O3_WIND = {id = "O3_WIND", who = "小满", text = "盐埂的风好冷……指南针还指着北，灯就在那头。", duration = 3.2}, -- 190
	F4_CREEK = {id = "F4_CREEK", who = "小满", text = "水里的那一点灯，和山坡上的是同一盏。", duration = 3.2}, -- 191
	OPT_PINWHEEL = {id = "OPT_PINWHEEL", who = "", text = "缺了一角的纸风车在墙影里旋成完整一圈，她伸指虚追半下便快步跟回兄长身侧。", duration = 3.4}, -- 194
	OPT_SHADOWDISC = {id = "OPT_SHADOWDISC", who = "", text = "影戏盘轻轻一转，墙上原本错开的两道人影缓缓合到了一处，并肩而立。", duration = 3.4}, -- 195
	OPT_SHELL = {id = "OPT_SHELL", who = "", text = "盐棚檐角的贝壳风铃随海风轻碰出两声脆响，像极了城门那两下暗号。", duration = 3.4}, -- 196
	OPT_NEEDLEBOX = {id = "OPT_NEEDLEBOX", who = "", text = "织房半开的窗台下放着旧针线匣，油灯暖黄的火苗静静照着半匹未织完的麻布。", duration = 3.4}, -- 197
	OPT_HOLLOW = {id = "OPT_HOLLOW", who = "", text = "拨开老松树洞口的干叶，里头安稳蜷着几枚干松果，风声在这里轻了一半。", duration = 3.2}, -- 198
	OPT_LANTERN = {id = "OPT_LANTERN", who = "", text = "扶正被晓风吹斜的旧风灯，灯焰稳了下来，她拢手在灯罩边暖了一瞬。", duration = 3.2} -- 199
} -- 199
--- 静音游玩方向性声效字幕（与实体动作/材质反馈互证）
____exports.MUTE_SFX_CAPTIONS = { -- 203
	knockTwo = "[两下轻敲]", -- 204
	knockReply = "[门内回叩]", -- 205
	brickClink = "[砖地脆响]", -- 206
	basinRing = "[铁盆余响]", -- 207
	twigSnap = "[枯枝脆响]", -- 208
	cartDock = "[车轮落窝]", -- 209
	boardDrop = "[窗板闷震]", -- 210
	latchOpen = "[横闩脱开]" -- 211
} -- 211
--- 片尾三张可选史话卡片（与 docs/向西守望-剧情与剧本.md 严格一致）
____exports.HISTORY_CARDS = {{ -- 215
	id = "fortress", -- 217
	indexZh = "其一", -- 218
	title = "海隅筑城", -- 219
	subtitle = "洪武海防 · 宁村所与信国公汤和", -- 220
	paragraphs = {"洪武年间，信国公汤和（1326—1395）以花甲之年奉诏经略东南海防。据《明史》载，他偕熟谙海事的方鸣谦勘察形胜，沿海筑卫所城五十有九、选兵戍守、立烽台候望，使戍卒长驻海滨。", "浙东温州海畔的宁村所便是其中一座。城外是他勘定的潮汐形胜，门里住的是奉诏安顿下的军户人家——一座座石头城墙落在潮声里，守的是江海，也护着墙内一户户寻常灶火。"}, -- 221
	footnote = "正史依据：《明史》卷一百二十六《汤和传》；地方建置记述：洪武十九至二十年（1386—1387）。" -- 225
}, { -- 227
	id = "hearth", -- 228
	indexZh = "其二", -- 229
	title = "井边烟火", -- 230
	subtitle = "浙东宁村所 · 十字街、古井与军户日常", -- 231
	paragraphs = {"浙东宁村所旧志里，记着十字街、老古井、兵房、水门与环城护城河，也记着一代代军户在墙内安家落户、垦田补网、白日晒网补桶、入夜登城望海的寻常日月。", "风浪与兵火起落有时，留在地名与残碑里的，往往是一口打水的井、一只补过箍的红绳木桶、一辆系着旧红布的木车，以及一件灯下还没缝完的粗布衣。"}, -- 232
	footnote = "本作人物周戍与小满为虚构军户兄妹，借海防器物与生活细部起兴，并非复原某一特定史事战例。" -- 236
}, { -- 238
	id = "lanterns", -- 239
	indexZh = "其三", -- 240
	title = "长灯不绝", -- 241
	subtitle = "温州汤和信俗 · 国家级非物质文化遗产", -- 242
	paragraphs = {"至嘉靖年间，沿海乡民已为汤和立庙奉祀；地方记述称宁村汤和庙始建于嘉靖七年（1528 年）。数百年来，祭祀、巡游、拦街福与拼字龙灯在龙湾一带代代相传。", "2008 年，「民间信俗（汤和信俗）」列入第二批国家级非物质文化遗产代表性项目名录（编号 X-85）。至今逢年过节，长龙在夜色里蜿蜒成「天下太平」四字——千灯照见的，仍是海边人家对一夜安稳最朴素的盼望。"}, -- 243
	footnote = "愿每一扇向西敞开的窗台，都能等到归来的人。" -- 247
}} -- 247
function ____exports.dialogueById(id) -- 251
	return ____exports.SCRIPT_DIALOGUES[id] -- 252
end -- 251
return ____exports -- 251
