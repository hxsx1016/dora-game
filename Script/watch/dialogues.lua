-- [ts]: dialogues.ts
local ____exports = {} -- 1
function ____exports.speakerIdOf(line) -- 36
	if line.speaker ~= nil then -- 37
		return line.speaker -- 38
	end -- 38
	if line.who == "周戍" then -- 40
		return "zhoushu" -- 40
	end -- 40
	if line.who == "小满" then -- 41
		return "xiaoman" -- 41
	end -- 41
	if line.who == "父亲" then -- 42
		return "father" -- 42
	end -- 42
	if line.who == "母亲" then -- 43
		return "mother" -- 43
	end -- 43
	if line.who == "袭城者" then -- 44
		return "raider" -- 44
	end -- 44
	if line.who == "拾荒者" then -- 45
		return "scavenger" -- 45
	end -- 45
	if line.who == "守卒" then -- 46
		return "guard" -- 46
	end -- 46
	return "narrator" -- 47
end -- 36
function ____exports.dialogueTierOf(line) -- 50
	return line.tier or "bark" -- 51
end -- 50
--- 红布荷包内折纸托孤短笺原词（P03 展开特写、T3 值夜室交物与片尾登记簿可辨读）
____exports.NEEDLE_NOTE_LINES = {"宁村所周氏女小满，托北塔收留。", "兄 周戍"} -- 64
____exports.TOKEN_NOTE_LINES = ____exports.NEEDLE_NOTE_LINES -- 68
--- 四大安全停步因果对话序列（正式模式可按 E / 空格 / 左键逐句阅读，不被赶路和战斗吞字）
____exports.INTERACTIVE_STORY_SEQUENCES = {prologue_brief = { -- 71
	"PB01", -- 72
	"PB02", -- 72
	"PB03", -- 72
	"PB04", -- 72
	"PB05", -- 72
	"PB06" -- 72
}, gate_pre_hold = {"GATE_PRE_01", "GATE_PRE_02"}, north_bench_rest = {"BENCH_TALK_01", "BENCH_TALK_02", "BENCH_TALK_03"}} -- 73
--- 全篇定稿对白表（D01–D65 + 因果停步锚点 + 双线情绪递进）
____exports.SCRIPT_DIALOGUES = { -- 78
	D30 = { -- 80
		id = "D30", -- 80
		who = "父亲", -- 80
		speaker = "father", -- 80
		tier = "cinematic", -- 80
		text = "小满，快醒醒！别点灯，倭寇破城了！", -- 80
		duration = 2, -- 80
		urgent = true, -- 80
		voiced = true -- 80
	}, -- 80
	D31 = { -- 81
		id = "D31", -- 81
		who = "母亲", -- 81
		speaker = "mother", -- 81
		tier = "cinematic", -- 81
		text = "我把门顶上！小满——快从后屋躲进柜子里！", -- 81
		duration = 2, -- 81
		urgent = true -- 81
	}, -- 81
	D32 = { -- 82
		id = "D32", -- 82
		who = "小满", -- 82
		speaker = "xiaoman", -- 82
		tier = "cinematic", -- 82
		text = "爹？娘？外头起火了……", -- 82
		duration = 1.5 -- 82
	}, -- 82
	D33 = { -- 83
		id = "D33", -- 83
		who = "袭城者", -- 83
		speaker = "raider", -- 83
		tier = "cinematic", -- 83
		text = "撞开门！里头还有喘气的，搜干净！", -- 83
		duration = 2.2, -- 83
		urgent = true -- 83
	}, -- 83
	D34 = { -- 84
		id = "D34", -- 84
		who = "小满", -- 84
		speaker = "xiaoman", -- 84
		tier = "cinematic", -- 84
		text = "……娘，我藏好了。", -- 84
		duration = 1.6 -- 84
	}, -- 84
	D35 = { -- 87
		id = "D35", -- 87
		who = "周戍", -- 87
		speaker = "zhoushu", -- 87
		tier = "bark", -- 87
		text = "小满？敲两下，是哥。我从兵房杀回来了，快出来。", -- 87
		duration = 2.8 -- 87
	}, -- 87
	D36 = { -- 88
		id = "D36", -- 88
		who = "小满", -- 88
		speaker = "xiaoman", -- 88
		tier = "bark", -- 88
		text = "……哥！真的是你！", -- 88
		duration = 1.8 -- 88
	}, -- 88
	PB01 = { -- 91
		id = "PB01", -- 91
		who = "小满", -- 91
		speaker = "xiaoman", -- 91
		tier = "cinematic", -- 91
		text = "哥，外头起火了……爹娘还在前屋顶着门，咱们不去叫他们么？", -- 91
		duration = 3.4 -- 91
	}, -- 91
	PB02 = { -- 92
		id = "PB02", -- 92
		who = "周戍", -- 92
		speaker = "zhoushu", -- 92
		tier = "cinematic", -- 92
		text = "前屋已经被撞开了，爹娘拼命挡门，就是为了把活路留给你。现在家里只剩咱兄妹俩，哥怎么都得带你活出去。", -- 92
		duration = 4.2 -- 92
	}, -- 92
	PB03 = { -- 93
		id = "PB03", -- 93
		who = "周戍", -- 93
		speaker = "zhoushu", -- 93
		tier = "cinematic", -- 93
		text = "听哥说：咱们出院门后穿过集市和军粮棚，去北城门出城，上北山找北塔。当年跟爹一起筑城的老守卒守在塔里，进了北塔就安全了。", -- 93
		duration = 4.4 -- 93
	}, -- 93
	PB04 = { -- 94
		id = "PB04", -- 94
		who = "周戍", -- 94
		speaker = "zhoushu", -- 94
		tier = "cinematic", -- 94
		text = "这个娘缝的旧红布荷包你贴身揣好——里头是爹当年领的「宁村所·周」铜腰牌，还有我提前写好的托孤字条。", -- 94
		duration = 4.2 -- 94
	}, -- 94
	PB05 = { -- 95
		id = "PB05", -- 95
		who = "周戍", -- 95
		speaker = "zhoushu", -- 95
		tier = "cinematic", -- 95
		text = "城里乱兵多，万一走散别慌：抬头顺着北山那盏亮灯走。到了北塔门下，照刚才哥敲柜门那样轻敲两下，把腰牌和字条递进去，老守卒见牌认姓，定会开门收留你。", -- 95
		duration = 4.8 -- 95
	}, -- 95
	PB06 = { -- 96
		id = "PB06", -- 96
		who = "周戍", -- 96
		speaker = "zhoushu", -- 96
		tier = "cinematic", -- 96
		text = "待会儿紧跟哥的脚后跟，听见火铳响就躲在摊子、粮袋后头别露头；要是吓得腿软，哥敲两下木板，你就抬头看哥。来，咱们出院门！", -- 96
		duration = 4.4 -- 96
	}, -- 96
	D01 = { -- 99
		id = "D01", -- 99
		who = "周戍", -- 99
		speaker = "zhoushu", -- 99
		tier = "cinematic", -- 99
		text = "是我，别怕。这红布荷包里是爹的铜腰牌和写给北塔的字条，贴身揣好。", -- 99
		duration = 3 -- 99
	}, -- 99
	D02 = { -- 100
		id = "D02", -- 100
		who = "小满", -- 100
		speaker = "xiaoman", -- 100
		tier = "bark", -- 100
		text = "哥，爹娘还在前屋……你不走么？", -- 100
		duration = 2.2 -- 100
	}, -- 100
	D03 = { -- 101
		id = "D03", -- 101
		who = "周戍", -- 101
		speaker = "zhoushu", -- 101
		tier = "bark", -- 101
		text = "前屋回不去了，我只有你了。跟紧哥，咱们穿集市出北城门去北塔。", -- 101
		duration = 2.8 -- 101
	}, -- 101
	D37 = { -- 102
		id = "D37", -- 102
		who = "小满", -- 102
		speaker = "xiaoman", -- 102
		tier = "bark", -- 102
		text = "方才娘顶着门，叫我躲进后屋。", -- 102
		duration = 2.2 -- 102
	}, -- 102
	D38 = { -- 103
		id = "D38", -- 103
		who = "周戍", -- 103
		speaker = "zhoushu", -- 103
		tier = "bark", -- 103
		text = "她护得对。先跟哥活下去。", -- 103
		duration = 2 -- 103
	}, -- 103
	D57 = { -- 104
		id = "D57", -- 104
		who = "小满", -- 104
		speaker = "xiaoman", -- 104
		tier = "bark", -- 104
		text = "爹说过，这宁村城墙是汤公带百姓筑的。", -- 104
		duration = 2.6 -- 104
	}, -- 104
	D58 = { -- 105
		id = "D58", -- 105
		who = "周戍", -- 105
		speaker = "zhoushu", -- 105
		tier = "bark", -- 105
		text = "墙是石头垒的，危急时候还得靠人守。", -- 105
		duration = 2.4 -- 105
	}, -- 105
	D21 = { -- 108
		id = "D21", -- 108
		who = "小满", -- 108
		speaker = "xiaoman", -- 108
		tier = "cinematic", -- 108
		text = "……这是娘打水用的红绳木桶，早起才补的箍。", -- 108
		duration = 2.8 -- 108
	}, -- 108
	D22 = { -- 109
		id = "D22", -- 109
		who = "周戍", -- 109
		speaker = "zhoushu", -- 109
		tier = "cinematic", -- 109
		text = "认得。娘系桶一直用红绳……收好心神，咱先出城。", -- 109
		duration = 2.6 -- 109
	}, -- 109
	D39 = { -- 110
		id = "D39", -- 110
		who = "周戍", -- 110
		speaker = "zhoushu", -- 110
		tier = "bark", -- 110
		text = "别回头，哥在门口等你。", -- 110
		duration = 2.2 -- 110
	}, -- 110
	CITY_OUT_01 = { -- 111
		id = "CITY_OUT_01", -- 111
		who = "小满", -- 111
		speaker = "xiaoman", -- 111
		tier = "bark", -- 111
		text = "哥，集市全烧乱了……你看前头，北城门就在那头！", -- 111
		duration = 3 -- 111
	}, -- 111
	D23 = { -- 114
		id = "D23", -- 114
		who = "袭城者", -- 114
		speaker = "raider", -- 114
		tier = "bark", -- 114
		text = "外城都砸开了，剩你一个戍卒，还守着街口做甚？", -- 114
		duration = 2.8, -- 114
		urgent = true -- 114
	}, -- 114
	D24 = { -- 115
		id = "D24", -- 115
		who = "周戍", -- 115
		speaker = "zhoushu", -- 115
		tier = "bark", -- 115
		text = "里头还有人没撤出去！", -- 115
		duration = 2.2 -- 115
	}, -- 115
	D40 = { -- 116
		id = "D40", -- 116
		who = "小满", -- 116
		speaker = "xiaoman", -- 116
		tier = "bark", -- 116
		text = "哥，你手上有血……", -- 116
		duration = 2.2 -- 116
	}, -- 116
	D41 = { -- 117
		id = "D41", -- 117
		who = "周戍", -- 117
		speaker = "zhoushu", -- 117
		tier = "bark", -- 117
		text = "不是我的。别怕，前头穿过布行和牌楼就是检查站。", -- 117
		duration = 2.6 -- 117
	}, -- 117
	D04 = { -- 118
		id = "D04", -- 118
		who = "周戍", -- 118
		speaker = "zhoushu", -- 118
		tier = "bark", -- 118
		text = "咚、咚——瞧着哥，没事了，跟上。", -- 118
		duration = 2.2 -- 118
	}, -- 118
	D05 = { -- 121
		id = "D05", -- 121
		who = "小满", -- 121
		speaker = "xiaoman", -- 121
		tier = "bark", -- 121
		text = "哥，布行墙上那块实木窗板好像能放下来挡枪！", -- 121
		duration = 2.6 -- 121
	}, -- 121
	D42 = { -- 122
		id = "D42", -- 122
		who = "周戍", -- 122
		speaker = "zhoushu", -- 122
		tier = "bark", -- 122
		text = "板子落稳了。别听外头，紧跟我穿过前头牌楼。", -- 122
		duration = 2.4 -- 122
	}, -- 122
	D06 = { -- 125
		id = "D06", -- 125
		who = "小满", -- 125
		speaker = "xiaoman", -- 125
		tier = "bark", -- 125
		text = "哥，我跟上了，没落下！", -- 125
		duration = 2 -- 125
	}, -- 125
	C1A = { -- 128
		id = "C1A", -- 128
		who = "小满", -- 128
		speaker = "xiaoman", -- 128
		tier = "bark", -- 128
		text = "哥，候检院这扇侧门被横闩锁死了……", -- 128
		duration = 2.4 -- 128
	}, -- 128
	C1B = { -- 129
		id = "C1B", -- 129
		who = "周戍", -- 129
		speaker = "zhoushu", -- 129
		tier = "bark", -- 129
		text = "别慌，横闩在门背。你先待栏后，哥绕过去掀开。", -- 129
		duration = 2.8 -- 129
	}, -- 129
	C1C = { -- 130
		id = "C1C", -- 130
		who = "周戍", -- 130
		speaker = "zhoushu", -- 130
		tier = "bark", -- 130
		text = "闩开了！紧跟我进军粮棚，穿过去就是北城门。", -- 130
		duration = 2.4 -- 130
	}, -- 130
	D07 = { -- 133
		id = "D07", -- 133
		who = "小满", -- 133
		speaker = "xiaoman", -- 133
		tier = "bark", -- 133
		text = "哥你看，地上石槽磨亮了——把红布板车推到槽底就能翘起门闩！", -- 133
		duration = 3 -- 133
	}, -- 133
	D43 = { -- 134
		id = "D43", -- 134
		who = "周戍", -- 134
		speaker = "zhoushu", -- 134
		tier = "bark", -- 134
		text = "抓紧我衣角，车轮响也别松手。", -- 134
		duration = 2.4 -- 134
	}, -- 134
	D08 = { -- 135
		id = "D08", -- 135
		who = "周戍", -- 135
		speaker = "zhoushu", -- 135
		tier = "bark", -- 135
		text = "眼尖！车轮落窝，推开门就是出城的北城门了！", -- 135
		duration = 2.6 -- 135
	}, -- 135
	GATE_PRE_01 = { -- 138
		id = "GATE_PRE_01", -- 138
		who = "周戍", -- 138
		speaker = "zhoushu", -- 138
		tier = "cinematic", -- 138
		text = "这就是北城门了。铁闸太沉，绞盘得转够四十五秒才能升到够人钻过去；而且落闩的机关在城里头。", -- 138
		duration = 4 -- 138
	}, -- 138
	GATE_PRE_02 = { -- 139
		id = "GATE_PRE_02", -- 139
		who = "周戍", -- 139
		speaker = "zhoushu", -- 139
		tier = "cinematic", -- 139
		text = "你躲去门洞大柱后头别探头。哥在这儿挡住追兵——要是没受重伤，门一开我跟你一块儿冲出去；要是伤太重冲不出来，我留在里头落闩，你千万别回头！", -- 139
		duration = 4.6 -- 139
	}, -- 139
	D09 = { -- 142
		id = "D09", -- 142
		who = "周戍", -- 142
		speaker = "zhoushu", -- 142
		tier = "bark", -- 142
		text = "站那根大柱后头去，门响了也先别探头。", -- 142
		duration = 2.6 -- 142
	}, -- 142
	D44 = { -- 143
		id = "D44", -- 143
		who = "小满", -- 143
		speaker = "xiaoman", -- 143
		tier = "bark", -- 143
		text = "哥，门开了你先走。", -- 143
		duration = 2 -- 143
	}, -- 143
	D45 = { -- 144
		id = "D45", -- 144
		who = "周戍", -- 144
		speaker = "zhoushu", -- 144
		tier = "bark", -- 144
		text = "落闩的机关在门里头，得有人留着！快到门边来！", -- 144
		duration = 2.4 -- 144
	}, -- 144
	D59 = { -- 145
		id = "D59", -- 145
		who = "小满", -- 145
		speaker = "xiaoman", -- 145
		tier = "bark", -- 145
		text = "哥，这老绞盘是当年爹跟着汤公修的那座吧？", -- 145
		duration = 2.4 -- 145
	}, -- 145
	D60 = { -- 146
		id = "D60", -- 146
		who = "周戍", -- 146
		speaker = "zhoushu", -- 146
		tier = "bark", -- 146
		text = "嗯，汤公筑城就是为了护人。你躲柱后，哥替你起闸！", -- 146
		duration = 2.6 -- 146
	}, -- 146
	GATE_WOUND = { -- 149
		id = "GATE_WOUND", -- 149
		who = "周戍", -- 149
		speaker = "zhoushu", -- 149
		tier = "bark", -- 149
		text = "嘶……腿挨了一铳，待会儿怕是冲不出门了……", -- 149
		duration = 2.8, -- 149
		urgent = true -- 149
	}, -- 149
	GATE_WOUND_XM = { -- 150
		id = "GATE_WOUND_XM", -- 150
		who = "小满", -- 150
		speaker = "xiaoman", -- 150
		tier = "bark", -- 150
		text = "哥！你腿流血了——别守了，快过来！", -- 150
		duration = 2.4, -- 150
		urgent = true -- 150
	}, -- 150
	GATE_WOUND_ZS = { -- 151
		id = "GATE_WOUND_ZS", -- 151
		who = "周戍", -- 151
		speaker = "zhoushu", -- 151
		tier = "bark", -- 151
		text = "别探头！躲柱后，再撑几息！", -- 151
		duration = 2.2, -- 151
		urgent = true -- 151
	}, -- 151
	D10 = { -- 154
		id = "D10", -- 154
		who = "小满", -- 154
		speaker = "xiaoman", -- 154
		tier = "bark", -- 154
		text = "门升起来了！哥，你也一块儿出来呀！", -- 154
		duration = 2.2 -- 154
	}, -- 154
	GATE_SEND_CHILD_XM = { -- 155
		id = "GATE_SEND_CHILD_XM", -- 155
		who = "小满", -- 155
		speaker = "xiaoman", -- 155
		tier = "bark", -- 155
		text = "哥你腿上流了好多血，我扶你一块儿走！", -- 155
		duration = 2.4, -- 155
		urgent = true -- 155
	}, -- 155
	GATE_SEND_CHILD_ZS = { -- 156
		id = "GATE_SEND_CHILD_ZS", -- 156
		who = "周戍", -- 156
		speaker = "zhoushu", -- 156
		tier = "bark", -- 156
		text = "城里守不住了，门栓得有人在里头落……小满，听哥一回，先出去！", -- 156
		duration = 2.8, -- 156
		urgent = true -- 156
	}, -- 156
	D11 = { -- 157
		id = "D11", -- 157
		who = "周戍", -- 157
		speaker = "zhoushu", -- 157
		tier = "cinematic", -- 157
		text = "门栓在里头，得有人落。小满，慢慢数到二十。哥要是还没出来，你就往北塔走。", -- 157
		duration = 4.2, -- 157
		voiced = true -- 157
	}, -- 157
	D25 = { -- 158
		id = "D25", -- 158
		who = "小满", -- 158
		speaker = "xiaoman", -- 158
		tier = "bark", -- 158
		text = "……要是中间数岔了呢？", -- 158
		duration = 2.2 -- 158
	}, -- 158
	D26 = { -- 159
		id = "D26", -- 159
		who = "周戍", -- 159
		speaker = "zhoushu", -- 159
		tier = "bark", -- 159
		text = "顺着往下数，不许重头来。", -- 159
		duration = 2.4 -- 159
	}, -- 159
	D12 = { -- 160
		id = "D12", -- 160
		who = "周戍", -- 160
		speaker = "zhoushu", -- 160
		tier = "cinematic", -- 160
		text = "到了北塔敲两下门，把荷包里的铜腰牌和字条递进去，守卒会收留你。", -- 160
		duration = 3 -- 160
	}, -- 160
	D46 = { -- 161
		id = "D46", -- 161
		who = "小满", -- 161
		speaker = "xiaoman", -- 161
		tier = "bark", -- 161
		text = "那你快点出来。", -- 161
		duration = 2 -- 161
	}, -- 161
	D47 = { -- 162
		id = "D47", -- 162
		who = "周戍", -- 162
		speaker = "zhoushu", -- 162
		tier = "bark", -- 162
		text = "你数慢一点。", -- 162
		duration = 2 -- 162
	}, -- 162
	D61 = { -- 163
		id = "D61", -- 163
		who = "小满", -- 163
		speaker = "xiaoman", -- 163
		tier = "bark", -- 163
		text = "汤公把城筑得这么牢……", -- 163
		duration = 2.4 -- 163
	}, -- 163
	D62 = { -- 164
		id = "D62", -- 164
		who = "周戍", -- 164
		speaker = "zhoushu", -- 164
		tier = "bark", -- 164
		text = "他筑的是墙，哥守的是你。", -- 164
		duration = 2.6 -- 164
	}, -- 164
	D13 = { -- 167
		id = "D13", -- 167
		who = "小满", -- 167
		speaker = "xiaoman", -- 167
		tier = "cinematic", -- 167
		text = "……二十了。哥只是腿疼走得慢，我攥着腰牌先去北塔等你。", -- 167
		duration = 3.4 -- 167
	}, -- 167
	D48 = { -- 168
		id = "D48", -- 168
		who = "周戍", -- 168
		speaker = "zhoushu", -- 168
		tier = "cinematic", -- 168
		text = "小满——别数了，哥冲出来了！", -- 168
		duration = 2.2 -- 168
	}, -- 168
	D49 = { -- 169
		id = "D49", -- 169
		who = "小满", -- 169
		speaker = "xiaoman", -- 169
		tier = "cinematic", -- 169
		text = "哥！", -- 169
		duration = 1.6 -- 169
	}, -- 169
	D50 = { -- 170
		id = "D50", -- 170
		who = "周戍", -- 170
		speaker = "zhoushu", -- 170
		tier = "cinematic", -- 170
		text = "抓紧我，咱们一起往北塔走。", -- 170
		duration = 2.4 -- 170
	}, -- 170
	D51 = { -- 171
		id = "D51", -- 171
		who = "小满", -- 171
		speaker = "xiaoman", -- 171
		tier = "bark", -- 171
		text = "哥，你的手一直在抖。", -- 171
		duration = 2 -- 171
	}, -- 171
	D52 = { -- 172
		id = "D52", -- 172
		who = "周戍", -- 172
		speaker = "zhoushu", -- 172
		tier = "bark", -- 172
		text = "留着路上再抖。抱紧领口，别松手。", -- 172
		duration = 2.4 -- 172
	}, -- 172
	G06A = { -- 175
		id = "G06A", -- 175
		who = "小满", -- 175
		speaker = "xiaoman", -- 175
		tier = "bark", -- 175
		text = "哥，北塔离城门还远么？", -- 175
		duration = 2.2 -- 175
	}, -- 175
	G06B = { -- 176
		id = "G06B", -- 176
		who = "周戍", -- 176
		speaker = "zhoushu", -- 176
		tier = "bark", -- 176
		text = "你看山头那盏灯，还亮着。翻过前头残坊和山坡就到了。", -- 176
		duration = 2.8 -- 176
	}, -- 176
	G06C = { -- 177
		id = "G06C", -- 177
		who = "周戍", -- 177
		speaker = "zhoushu", -- 177
		tier = "bark", -- 177
		text = "脚跑肿了吧？上来，哥背你翻过前头石阶。", -- 177
		duration = 2.6 -- 177
	}, -- 177
	BENCH_TALK_01 = { -- 180
		id = "BENCH_TALK_01", -- 180
		who = "周戍", -- 180
		speaker = "zhoushu", -- 180
		tier = "cinematic", -- 180
		text = "先在干草席上歇口气，这半山棚挡风。哥拿沿途拾的松木和铜铃去工台改改火铳，前头翻过峭壁就是北塔了。", -- 180
		duration = 4 -- 180
	}, -- 180
	BENCH_TALK_02 = { -- 181
		id = "BENCH_TALK_02", -- 181
		who = "小满", -- 181
		speaker = "xiaoman", -- 181
		tier = "cinematic", -- 181
		text = "哥，我怀里一直紧紧揣着爹的铜腰牌和你的字条……幸好你在城门冲出来了，没丢下我一个人。", -- 181
		duration = 3.8 -- 181
	}, -- 181
	BENCH_TALK_03 = { -- 182
		id = "BENCH_TALK_03", -- 182
		who = "周戍", -- 182
		speaker = "zhoushu", -- 182
		tier = "cinematic", -- 182
		text = "答应过带你活出去，哥说话算话。你在这儿烤暖手，等哥修好家伙试过枪，马上背你走完最后一段。", -- 182
		duration = 4 -- 182
	}, -- 182
	V1_SCAV = { -- 185
		id = "V1_SCAV", -- 185
		who = "拾荒者", -- 185
		speaker = "scavenger", -- 185
		tier = "bark", -- 185
		text = "谁在废院里乱翻？城破了，这院里的存粮归我！", -- 185
		duration = 2.8, -- 185
		urgent = true -- 185
	}, -- 185
	V2_UNDERTABLE = { -- 186
		id = "V2_UNDERTABLE", -- 186
		who = "小满", -- 186
		speaker = "xiaoman", -- 186
		tier = "bark", -- 186
		text = "咚、咚……哥说敲两下就不怕了……哥你快点来啊，我好怕……", -- 186
		duration = 3.2 -- 186
	}, -- 186
	D27 = { -- 187
		id = "D27", -- 187
		who = "拾荒者", -- 187
		speaker = "scavenger", -- 187
		tier = "cinematic", -- 187
		text = "沟底下藏了个娃娃？方才是你摔的瓦罐？", -- 187
		duration = 2.6 -- 187
	}, -- 187
	D28 = { -- 188
		id = "D28", -- 188
		who = "小满", -- 188
		speaker = "xiaoman", -- 188
		tier = "cinematic", -- 188
		text = "大叔……你见着我哥么？守城的，穿着青布号衣。", -- 188
		duration = 2.8 -- 188
	}, -- 188
	D29 = { -- 189
		id = "D29", -- 189
		who = "拾荒者", -- 189
		speaker = "scavenger", -- 189
		tier = "cinematic", -- 189
		text = "没见着。我躲进村那会儿，这儿灶早就凉透了……快走吧。", -- 189
		duration = 3 -- 189
	}, -- 189
	V3_DENIAL = { -- 190
		id = "V3_DENIAL", -- 190
		who = "小满", -- 190
		speaker = "xiaoman", -- 190
		tier = "cinematic", -- 190
		text = "不可能！我哥只是腿伤了走得慢……他不会出事的对不对？！", -- 190
		duration = 3.4, -- 190
		urgent = true -- 190
	}, -- 190
	D14 = { -- 193
		id = "D14", -- 193
		who = "守卒", -- 193
		speaker = "guard", -- 193
		tier = "bark", -- 193
		text = "外头何人？", -- 193
		duration = 1.8 -- 193
	}, -- 193
	D15 = { -- 194
		id = "D15", -- 194
		who = "小满", -- 194
		speaker = "xiaoman", -- 194
		tier = "bark", -- 194
		text = "我……宁村城里出来的，哥教我敲两下门。", -- 194
		duration = 2.2 -- 194
	}, -- 194
	D16 = { -- 195
		id = "D16", -- 195
		who = "守卒", -- 195
		speaker = "guard", -- 195
		tier = "bark", -- 195
		text = "孩子，叫什么名？", -- 195
		duration = 1.6 -- 195
	}, -- 195
	D17 = { -- 196
		id = "D17", -- 196
		who = "小满", -- 196
		speaker = "xiaoman", -- 196
		tier = "bark", -- 196
		text = "小满。这是哥托我递来的红布荷包——里头有爹的铜腰牌和字条。", -- 196
		duration = 2.8 -- 196
	}, -- 196
	D63 = { -- 197
		id = "D63", -- 197
		who = "守卒", -- 197
		speaker = "guard", -- 197
		tier = "bark", -- 197
		text = "「宁村所·周」的旧铜牌！你是当年跟着信国公汤和筑城的周家娃？", -- 197
		duration = 2.8 -- 197
	}, -- 197
	D64 = { -- 198
		id = "D64", -- 198
		who = "小满", -- 198
		speaker = "xiaoman", -- 198
		tier = "bark", -- 198
		text = "嗯，我爹给汤公搬过城墙石头。", -- 198
		duration = 2 -- 198
	}, -- 198
	D18 = { -- 199
		id = "D18", -- 199
		who = "守卒", -- 199
		speaker = "guard", -- 199
		tier = "cinematic", -- 199
		text = "字条上写着周戍——送你出城那人呢？", -- 199
		duration = 2.4 -- 199
	}, -- 199
	D19 = { -- 200
		id = "D19", -- 200
		who = "小满", -- 200
		speaker = "xiaoman", -- 200
		tier = "cinematic", -- 200
		text = "哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？", -- 200
		duration = 3.6 -- 200
	}, -- 200
	D53 = { -- 201
		id = "D53", -- 201
		who = "守卒", -- 201
		speaker = "guard", -- 201
		tier = "bark", -- 201
		text = "门外还有一位守城军爷？", -- 201
		duration = 1.8 -- 201
	}, -- 201
	D54 = { -- 202
		id = "D54", -- 202
		who = "小满", -- 202
		speaker = "xiaoman", -- 202
		tier = "bark", -- 202
		text = "是我哥周戍。城门是他放下的。", -- 202
		duration = 2.2 -- 202
	}, -- 202
	D20 = { -- 203
		id = "D20", -- 203
		who = "小满", -- 203
		speaker = "xiaoman", -- 203
		tier = "cinematic", -- 203
		text = "朝西那盏灯，能留着吗？", -- 203
		duration = 3, -- 203
		voiced = true -- 203
	}, -- 203
	D55 = { -- 204
		id = "D55", -- 204
		who = "小满", -- 204
		speaker = "xiaoman", -- 204
		tier = "cinematic", -- 204
		text = "哥，西窗上那盏灯还亮着。", -- 204
		duration = 2.4 -- 204
	}, -- 204
	D56 = { -- 205
		id = "D56", -- 205
		who = "周戍", -- 205
		speaker = "zhoushu", -- 205
		tier = "cinematic", -- 205
		text = "亮着。只要一路朝它走，就找得见。", -- 205
		duration = 2.6 -- 205
	}, -- 205
	D65 = { -- 206
		id = "D65", -- 206
		who = "守卒", -- 206
		speaker = "guard", -- 206
		tier = "cinematic", -- 206
		text = "当年汤公花甲之年还来海边筑城，守的就是墙里百姓。你们安歇吧，灯我替你们看着。", -- 206
		duration = 3.8 -- 206
	}, -- 206
	E1A = { -- 209
		id = "E1A", -- 209
		who = "小满", -- 209
		speaker = "xiaoman", -- 209
		tier = "bark", -- 209
		text = "哥的背好热。火铳响的时候，我把脸埋进去就不怕了。", -- 209
		duration = 2.8 -- 209
	}, -- 209
	E1B = { -- 210
		id = "E1B", -- 210
		who = "周戍", -- 210
		speaker = "zhoushu", -- 210
		tier = "bark", -- 210
		text = "抱紧领口。冲过前头残坊就离城远了。", -- 210
		duration = 2.6 -- 210
	}, -- 210
	E2A = { -- 211
		id = "E2A", -- 211
		who = "小满", -- 211
		speaker = "xiaoman", -- 211
		tier = "bark", -- 211
		text = "路边梁上挂着铜铃和松木料，刚好能拿去修家伙。", -- 211
		duration = 2.6 -- 211
	}, -- 211
	E2B = { -- 212
		id = "E2B", -- 212
		who = "周戍", -- 212
		speaker = "zhoushu", -- 212
		tier = "bark", -- 212
		text = "哥顺手收着。到半山工台，把火铳再改稳些。", -- 212
		duration = 2.6 -- 212
	}, -- 212
	E3A = { -- 213
		id = "E3A", -- 213
		who = "周戍", -- 213
		speaker = "zhoushu", -- 213
		tier = "bark", -- 213
		text = "先在干草席上歇会儿，风灯暖着，哥去工台改铳。", -- 213
		duration = 2.6 -- 213
	}, -- 213
	E3B = { -- 214
		id = "E3B", -- 214
		who = "小满", -- 214
		speaker = "xiaoman", -- 214
		tier = "bark", -- 214
		text = "我不累。哥，你手上有伤，慢些修。", -- 214
		duration = 2.4 -- 214
	}, -- 214
	E3C = { -- 215
		id = "E3C", -- 215
		who = "小满", -- 215
		speaker = "xiaoman", -- 215
		tier = "bark", -- 215
		text = "铜铃铳响得好清亮！这回隔着远也能把追兵引开。", -- 215
		duration = 2.6 -- 215
	}, -- 215
	E3C_LANTERN = { -- 216
		id = "E3C_LANTERN", -- 216
		who = "小满", -- 216
		speaker = "xiaoman", -- 216
		tier = "bark", -- 216
		text = "引路灯铳照得好亮！前头山道一眼就看清了。", -- 216
		duration = 2.6 -- 216
	}, -- 216
	E4A = { -- 217
		id = "E4A", -- 217
		who = "小满", -- 217
		speaker = "xiaoman", -- 217
		tier = "bark", -- 217
		text = "山风好大……哥，北塔的屋檐我都看清楚了！", -- 217
		duration = 2.6 -- 217
	}, -- 217
	E4B = { -- 218
		id = "E4B", -- 218
		who = "周戍", -- 218
		speaker = "zhoushu", -- 218
		tier = "bark", -- 218
		text = "快翻过这道窄崖了！抓牢，哥带你冲过去。", -- 218
		duration = 2.6 -- 218
	}, -- 218
	E5A = { -- 219
		id = "E5A", -- 219
		who = "小满", -- 219
		speaker = "xiaoman", -- 219
		tier = "bark", -- 219
		text = "哥，天边泛白了——北塔的灯真的还亮着！", -- 219
		duration = 2.8 -- 219
	}, -- 219
	E5B = { -- 220
		id = "E5B", -- 220
		who = "周戍", -- 220
		speaker = "zhoushu", -- 220
		tier = "bark", -- 220
		text = "亮着。穿过这道坡，咱们就能敲门了。", -- 220
		duration = 2.6 -- 220
	}, -- 220
	O1_GATE_SILENT = { -- 223
		id = "O1_GATE_SILENT", -- 223
		who = "小满", -- 223
		speaker = "xiaoman", -- 223
		tier = "bark", -- 223
		text = "城门里没声儿了……红布荷包和爹的腰牌还在怀里，哥一定只是腿疼走得慢。", -- 223
		duration = 3.4 -- 223
	}, -- 223
	O2_RED_CLOTH = { -- 224
		id = "O2_RED_CLOTH", -- 224
		who = "小满", -- 224
		speaker = "xiaoman", -- 224
		tier = "cinematic", -- 224
		text = "这块红布……跟荷包和哥袖口那道线一样。以前拉车，我都抓着哥衣角。", -- 224
		duration = 3.2 -- 224
	}, -- 224
	O3_WIND = { -- 225
		id = "O3_WIND", -- 225
		who = "小满", -- 225
		speaker = "xiaoman", -- 225
		tier = "bark", -- 225
		text = "风好冷……哥怎么还没追上来？抬头看着北塔那盏灯，千万别走丢……", -- 225
		duration = 3.6 -- 225
	}, -- 225
	F2_LONELY = { -- 226
		id = "F2_LONELY", -- 226
		who = "小满", -- 226
		speaker = "xiaoman", -- 226
		tier = "cinematic", -- 226
		text = "哥……你到底在哪儿啊？脚好疼，我走不动了……你是不是出事了……", -- 226
		duration = 3.6, -- 226
		urgent = true -- 226
	}, -- 226
	F4_CREEK = { -- 227
		id = "F4_CREEK", -- 227
		who = "小满", -- 227
		speaker = "xiaoman", -- 227
		tier = "bark", -- 227
		text = "水里的灯晃了一下，和山坡上北塔的是同一盏……哥，你千万别出事，我这就去给你留灯。", -- 227
		duration = 3.8 -- 227
	}, -- 227
	OPT_PINWHEEL = { -- 230
		id = "OPT_PINWHEEL", -- 230
		who = "", -- 230
		speaker = "narrator", -- 230
		tier = "cinematic", -- 230
		text = "缺了一角的纸风车在墙影里旋成完整一圈，她伸指虚追半下，又快步跟回兄长身侧。", -- 230
		duration = 3.4 -- 230
	}, -- 230
	OPT_SHADOWDISC = { -- 231
		id = "OPT_SHADOWDISC", -- 231
		who = "", -- 231
		speaker = "narrator", -- 231
		tier = "cinematic", -- 231
		text = "影戏盘轻轻一转，墙上原本错开的两道人影缓缓合到了一处，并肩而立。", -- 231
		duration = 3.4 -- 231
	}, -- 231
	OPT_SHELL = { -- 232
		id = "OPT_SHELL", -- 232
		who = "", -- 232
		speaker = "narrator", -- 232
		tier = "cinematic", -- 232
		text = "盐棚檐角的贝壳风铃随海风轻碰出两声脆响，像极了兄长教过的两下暗号。", -- 232
		duration = 3.4 -- 232
	}, -- 232
	OPT_NEEDLEBOX = { -- 233
		id = "OPT_NEEDLEBOX", -- 233
		who = "", -- 233
		speaker = "narrator", -- 233
		tier = "cinematic", -- 233
		text = "织房半开的窗台下放着旧针线匣，油灯微火静静照着半匹没来得及织完的麻布。", -- 233
		duration = 3.4 -- 233
	}, -- 233
	OPT_HOLLOW = { -- 234
		id = "OPT_HOLLOW", -- 234
		who = "", -- 234
		speaker = "narrator", -- 234
		tier = "cinematic", -- 234
		text = "拨开老松树洞口的干叶，里头安稳蜷着几枚干松果，山风在这里轻了一半。", -- 234
		duration = 3.2 -- 234
	}, -- 234
	OPT_LANTERN = { -- 235
		id = "OPT_LANTERN", -- 235
		who = "", -- 235
		speaker = "narrator", -- 235
		tier = "cinematic", -- 235
		text = "扶正被晓风吹斜的旧风灯，灯焰稳了下来，她拢手在灯罩边暖了一瞬。", -- 235
		duration = 3.2 -- 235
	} -- 235
} -- 235
--- 静音游玩方向性声效字幕（与实体动作/材质反馈互证）
____exports.MUTE_SFX_CAPTIONS = { -- 239
	knockTwo = "[两下轻敲]", -- 240
	knockReply = "[门内回叩]", -- 241
	brickClink = "[砖地脆响]", -- 242
	basinRing = "[铁盆余响]", -- 243
	twigSnap = "[枯枝脆响]", -- 244
	cartDock = "[车轮落窝]", -- 245
	boardDrop = "[窗板闷震]", -- 246
	latchOpen = "[横闩脱开]", -- 247
	behindGateLock = "[门内落闩沉响]", -- 248
	behindGateShot = "[门内闷沉铳声]", -- 249
	behindGateThud = "[门板重撞后骤寂]" -- 250
} -- 250
--- 片尾三张可选史话卡片（与 docs/向西守望-剧情与剧本.md 严格一致）
____exports.HISTORY_CARDS = {{ -- 254
	id = "fortress", -- 256
	indexZh = "其一", -- 257
	title = "海隅筑城", -- 258
	subtitle = "洪武海防 · 宁村所与信国公汤和", -- 259
	paragraphs = {"洪武年间，信国公汤和（1326—1395）以花甲之年奉诏经略东南海防。据《明史》载，他偕熟谙海事的方鸣谦勘察形胜，沿海筑卫所城五十有九、选兵戍守、立烽台候望，使戍卒长驻海滨。", "浙东温州海畔的宁村所便是其中一座。城外是他勘定的潮汐形胜，门里住的是奉诏安顿下的军户人家——一块块军户腰牌与石头城墙落在潮声里，守的是江海，也护着墙内一户户寻常灶火。"}, -- 260
	footnote = "正史依据：《明史》卷一百二十六《汤和传》；地方建置记述：洪武十九至二十年（1386—1387）。" -- 264
}, { -- 266
	id = "hearth", -- 267
	indexZh = "其二", -- 268
	title = "井边烟火", -- 269
	subtitle = "浙东宁村所 · 十字街、古井与军户日常", -- 270
	paragraphs = {"浙东宁村所旧志里，记着十字街、老古井、兵房、水门与环城护城河，也记着一代代军户在墙内安家落户、垦田补网、白日晒网补桶、入夜登城望海的寻常日月。", "风浪与兵火起落有时，留在地名与残碑里的，往往是一口打水的井、一只补过箍的红绳木桶、一辆系着旧红布的木车，以及一只缝着浅麻线的旧红布荷包。"}, -- 271
	footnote = "本作人物周戍与小满为虚构军户兄妹，借海防器物与生活细部起兴，并非复原某一特定史事战例。" -- 275
}, { -- 277
	id = "lanterns", -- 278
	indexZh = "其三", -- 279
	title = "长灯不绝", -- 280
	subtitle = "温州汤和信俗 · 国家级非物质文化遗产", -- 281
	paragraphs = {"至嘉靖年间，沿海乡民已为汤和立庙奉祀；地方记述称宁村汤和庙始建于嘉靖七年（1528 年）。数百年来，祭祀、巡游、拦街福与拼字龙灯在龙湾一带代代相传。", "2008 年，「民间信俗（汤和信俗）」列入第二批国家级非物质文化遗产代表性项目名录（编号 X-85）。至今逢年过节，长龙在夜色里蜿蜒成「天下太平」四字——千灯照见的，仍是海边人家对一夜安稳最朴素的盼望。"}, -- 282
	footnote = "愿每一扇向西敞开的窗台，都能等到归来的人。" -- 286
}} -- 286
function ____exports.dialogueById(id) -- 290
	return ____exports.SCRIPT_DIALOGUES[id] -- 291
end -- 290
return ____exports -- 290
