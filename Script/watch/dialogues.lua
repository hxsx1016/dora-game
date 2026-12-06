-- [ts]: dialogues.ts
local ____exports = {} -- 1
function ____exports.speakerIdOf(line) -- 36
	if line.speaker ~= nil then -- 36
		return line.speaker -- 38
	end -- 38
	if line.who == "周戍" then -- 38
		return "zhoushu" -- 40
	end -- 40
	if line.who == "小满" then -- 40
		return "xiaoman" -- 41
	end -- 41
	if line.who == "父亲" then -- 41
		return "father" -- 42
	end -- 42
	if line.who == "母亲" then -- 42
		return "mother" -- 43
	end -- 43
	if line.who == "袭城者" then -- 43
		return "raider" -- 44
	end -- 44
	if line.who == "拾荒者" then -- 44
		return "scavenger" -- 45
	end -- 45
	if line.who == "守卒" then -- 45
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
--- 安全停步因果对话序列（序章精简为柜前核心 2 句，其余自然拆为门槛与石牌楼的非阻塞行进对白）
____exports.INTERACTIVE_STORY_SEQUENCES = {prologue_brief = {"PB01", "PB02"}, gate_pre_hold = {"GATE_PRE_01", "GATE_PRE_02"}, north_bench_rest = {"BENCH_TALK_01", "BENCH_TALK_02", "BENCH_TALK_03"}} -- 71
--- 序章非阻塞行进对话序列：经过周家门槛 / 石牌楼时边走边说，不再站桩打断节奏。
____exports.WALK_STORY_SEQUENCES = {threshold_walk = {"PROLOGUE_WALK_01", "PROLOGUE_WALK_02"}, archway_walk = {"ARCHWAY_WALK_01", "ARCHWAY_WALK_02"}} -- 78
____exports.MUSEUM_PLAQUES = {{ -- 93
	id = "plaque_ming_ningcun", -- 95
	dialogueId = "MUSEUM_PLAQUE_01", -- 96
	x = 380, -- 97
	era = "明洪武十九年 · 1386", -- 98
	title = "宁村所防倭旧城", -- 99
	text = "洪武十九年，信国公汤和奉诏经略浙东，于温州海畔筑宁村所城、置烽台望塔、分军户世守。石城迎潮，铜腰牌系户，护的是墙内寻常灶火。" -- 100
}, { -- 100
	id = "plaque_modern_coast", -- 103
	dialogueId = "MUSEUM_PLAQUE_02", -- 104
	x = 640, -- 105
	era = "近代浙东海防 · 抗战守土", -- 106
	title = "浙东海防抗战遗痕", -- 107
	text = "五百余载后烽烟再起东海，近代浙东军民仍依古城旧垒与海防高地筑壕拒敌、血肉守土——明初石城砖痕与近代海防弹迹，在展柜冷光下彼此重叠。" -- 108
}, { -- 108
	id = "plaque_west_watch", -- 111
	dialogueId = "MUSEUM_PLAQUE_03", -- 112
	x = 980, -- 113
	era = "古今相望 · 山河安然", -- 114
	title = "向西守望不绝", -- 115
	text = "玻璃柜中并置着一截浅麻斜补丁残袖、母亲红布荷包残角与半枚「宁村所·周」军户铜腰牌。古今易代，山河安然；向西敞开的那盏长灯，至今仍替归途亮着。" -- 116
}} -- 116
--- 全篇定稿对白表（D01–D65 + 因果停步锚点 + 双线情绪递进）
____exports.SCRIPT_DIALOGUES = { -- 121
	D30 = { -- 123
		id = "D30", -- 123
		who = "父亲", -- 123
		speaker = "father", -- 123
		tier = "cinematic", -- 123
		text = "小满，快醒醒！别点灯，倭寇破城了！", -- 123
		duration = 2, -- 123
		urgent = true, -- 123
		voiced = true -- 123
	}, -- 123
	D31 = { -- 124
		id = "D31", -- 124
		who = "母亲", -- 124
		speaker = "mother", -- 124
		tier = "cinematic", -- 124
		text = "我把门顶上！小满——快从后屋躲进柜子里！", -- 124
		duration = 2, -- 124
		urgent = true -- 124
	}, -- 124
	D32 = { -- 125
		id = "D32", -- 125
		who = "小满", -- 125
		speaker = "xiaoman", -- 125
		tier = "cinematic", -- 125
		text = "爹？娘？外头起火了……", -- 125
		duration = 1.5 -- 125
	}, -- 125
	D33 = { -- 126
		id = "D33", -- 126
		who = "袭城者", -- 126
		speaker = "raider", -- 126
		tier = "cinematic", -- 126
		text = "撞开门！里头还有喘气的，搜干净！", -- 126
		duration = 2.2, -- 126
		urgent = true -- 126
	}, -- 126
	D34 = { -- 127
		id = "D34", -- 127
		who = "小满", -- 127
		speaker = "xiaoman", -- 127
		tier = "cinematic", -- 127
		text = "……娘，我藏好了。", -- 127
		duration = 1.6 -- 127
	}, -- 127
	D35 = { -- 130
		id = "D35", -- 130
		who = "周戍", -- 130
		speaker = "zhoushu", -- 130
		tier = "bark", -- 130
		text = "小满？敲两下，是哥。我从兵房杀回来了，快出来。", -- 130
		duration = 2.8 -- 130
	}, -- 130
	D36 = { -- 131
		id = "D36", -- 131
		who = "小满", -- 131
		speaker = "xiaoman", -- 131
		tier = "bark", -- 131
		text = "……哥！真的是你！", -- 131
		duration = 1.8 -- 131
	}, -- 131
	PB01 = { -- 134
		id = "PB01", -- 134
		who = "小满", -- 134
		speaker = "xiaoman", -- 134
		tier = "cinematic", -- 134
		text = "哥，外头起火了……爹娘还在前屋顶着门，咱们不去叫他们么？", -- 134
		duration = 3.2 -- 134
	}, -- 134
	PB02 = { -- 135
		id = "PB02", -- 135
		who = "周戍", -- 135
		speaker = "zhoushu", -- 135
		tier = "cinematic", -- 135
		text = "前屋已经被撞开了，爹娘拼命挡门就是把活路留给你。贴身揣好娘的红布荷包——里头有爹的「宁村所·周」铜腰牌和托孤短笺，跟紧哥出院门去北塔！", -- 135
		duration = 4.2 -- 135
	}, -- 135
	PB03 = { -- 137
		id = "PB03", -- 137
		who = "周戍", -- 137
		speaker = "zhoushu", -- 137
		tier = "bark", -- 137
		text = "听哥说：咱们出院门后穿过集市和军粮棚，去北城门出城，上北山找北塔。当年跟爹一起筑城的老守卒守在塔里，进了北塔就安全了。", -- 137
		duration = 4 -- 137
	}, -- 137
	PB04 = { -- 138
		id = "PB04", -- 138
		who = "周戍", -- 138
		speaker = "zhoushu", -- 138
		tier = "bark", -- 138
		text = "这个娘缝的旧红布荷包你贴身揣好——里头是爹当年领的「宁村所·周」铜腰牌，还有我提前写好的托孤短笺。", -- 138
		duration = 3.8 -- 138
	}, -- 138
	PB05 = { -- 139
		id = "PB05", -- 139
		who = "周戍", -- 139
		speaker = "zhoushu", -- 139
		tier = "bark", -- 139
		text = "城里乱兵多，万一走散别慌：抬头顺着北山那盏亮灯走。到了北塔门下轻敲两下，把铜腰牌和托孤短笺递进去，老守卒见牌认姓，定会开门收留你。", -- 139
		duration = 4.4 -- 139
	}, -- 139
	PB06 = { -- 140
		id = "PB06", -- 140
		who = "周戍", -- 140
		speaker = "zhoushu", -- 140
		tier = "bark", -- 140
		text = "待会儿紧跟哥的脚后跟，听见火铳响就躲在摊子、粮袋后头别露头；要是吓得腿软，哥敲两下木板，你就抬头看哥。", -- 140
		duration = 4 -- 140
	}, -- 140
	PROLOGUE_WALK_01 = { -- 143
		id = "PROLOGUE_WALK_01", -- 143
		who = "周戍", -- 143
		speaker = "zhoushu", -- 143
		tier = "bark", -- 143
		text = "听好：穿出集市和军粮棚，从北城门上北山找北塔。当年随爹筑城的老守卒守在塔里。", -- 143
		duration = 3.4 -- 143
	}, -- 143
	PROLOGUE_WALK_02 = { -- 144
		id = "PROLOGUE_WALK_02", -- 144
		who = "周戍", -- 144
		speaker = "zhoushu", -- 144
		tier = "bark", -- 144
		text = "听见火铳响就贴紧摊柜粮袋；要是怕得挪不动脚，哥敲两下木板，你就抬头瞧着哥。", -- 144
		duration = 3.4 -- 144
	}, -- 144
	ARCHWAY_WALK_01 = { -- 145
		id = "ARCHWAY_WALK_01", -- 145
		who = "周戍", -- 145
		speaker = "zhoushu", -- 145
		tier = "bark", -- 145
		text = "过了石牌楼就是候检院和军粮棚。万一乱兵把咱冲散，别慌——抬头顺着北山那盏亮灯走。", -- 145
		duration = 3.6 -- 145
	}, -- 145
	ARCHWAY_WALK_02 = { -- 146
		id = "ARCHWAY_WALK_02", -- 146
		who = "周戍", -- 146
		speaker = "zhoushu", -- 146
		tier = "bark", -- 146
		text = "到了北塔门下轻敲两下，把红布荷包里的「宁村所·周」铜腰牌与托孤短笺递进去，守卒见牌认姓，必会收留你。", -- 146
		duration = 4 -- 146
	}, -- 146
	D01 = { -- 149
		id = "D01", -- 149
		who = "周戍", -- 149
		speaker = "zhoushu", -- 149
		tier = "cinematic", -- 149
		text = "是我，别怕。这母亲缝的红布荷包里是「宁村所·周」铜腰牌和托孤短笺，贴身揣好。", -- 149
		duration = 3 -- 149
	}, -- 149
	D02 = { -- 150
		id = "D02", -- 150
		who = "小满", -- 150
		speaker = "xiaoman", -- 150
		tier = "bark", -- 150
		text = "哥，爹娘还在前屋……你不走么？", -- 150
		duration = 2.2 -- 150
	}, -- 150
	D03 = { -- 151
		id = "D03", -- 151
		who = "周戍", -- 151
		speaker = "zhoushu", -- 151
		tier = "bark", -- 151
		text = "前屋回不去了，我只有你了。跟紧哥，咱们穿集市出北城门去北塔。", -- 151
		duration = 2.8 -- 151
	}, -- 151
	D37 = { -- 152
		id = "D37", -- 152
		who = "小满", -- 152
		speaker = "xiaoman", -- 152
		tier = "bark", -- 152
		text = "方才娘顶着门，叫我躲进后屋。", -- 152
		duration = 2.2 -- 152
	}, -- 152
	D38 = { -- 153
		id = "D38", -- 153
		who = "周戍", -- 153
		speaker = "zhoushu", -- 153
		tier = "bark", -- 153
		text = "她护得对。先跟哥活下去。", -- 153
		duration = 2 -- 153
	}, -- 153
	D57 = { -- 154
		id = "D57", -- 154
		who = "小满", -- 154
		speaker = "xiaoman", -- 154
		tier = "bark", -- 154
		text = "爹说过，这宁村城墙是汤公带百姓筑的。", -- 154
		duration = 2.6 -- 154
	}, -- 154
	D58 = { -- 155
		id = "D58", -- 155
		who = "周戍", -- 155
		speaker = "zhoushu", -- 155
		tier = "bark", -- 155
		text = "墙是石头垒的，危急时候还得靠人守。", -- 155
		duration = 2.4 -- 155
	}, -- 155
	D21 = { -- 158
		id = "D21", -- 158
		who = "小满", -- 158
		speaker = "xiaoman", -- 158
		tier = "cinematic", -- 158
		text = "……这是娘打水用的红绳木桶，早起才补的箍。", -- 158
		duration = 2.8 -- 158
	}, -- 158
	D22 = { -- 159
		id = "D22", -- 159
		who = "周戍", -- 159
		speaker = "zhoushu", -- 159
		tier = "cinematic", -- 159
		text = "认得。娘系桶一直用红绳……收好心神，咱先出城。", -- 159
		duration = 2.6 -- 159
	}, -- 159
	D39 = { -- 160
		id = "D39", -- 160
		who = "周戍", -- 160
		speaker = "zhoushu", -- 160
		tier = "bark", -- 160
		text = "别回头，哥在门口等你。", -- 160
		duration = 2.2 -- 160
	}, -- 160
	CITY_OUT_01 = { -- 161
		id = "CITY_OUT_01", -- 161
		who = "小满", -- 161
		speaker = "xiaoman", -- 161
		tier = "bark", -- 161
		text = "哥，集市全烧乱了……你看前头，北城门就在那头！", -- 161
		duration = 3 -- 161
	}, -- 161
	D23 = { -- 164
		id = "D23", -- 164
		who = "袭城者", -- 164
		speaker = "raider", -- 164
		tier = "bark", -- 164
		text = "外城都砸开了，剩你一个戍卒，还守着街口做甚？", -- 164
		duration = 2.8, -- 164
		urgent = true -- 164
	}, -- 164
	D24 = { -- 165
		id = "D24", -- 165
		who = "周戍", -- 165
		speaker = "zhoushu", -- 165
		tier = "bark", -- 165
		text = "里头还有人没撤出去！", -- 165
		duration = 2.2 -- 165
	}, -- 165
	D40 = { -- 166
		id = "D40", -- 166
		who = "小满", -- 166
		speaker = "xiaoman", -- 166
		tier = "bark", -- 166
		text = "哥，你手上有血……", -- 166
		duration = 2.2 -- 166
	}, -- 166
	D41 = { -- 167
		id = "D41", -- 167
		who = "周戍", -- 167
		speaker = "zhoushu", -- 167
		tier = "bark", -- 167
		text = "不是我的。别怕，前头穿过布行和牌楼就是检查站。", -- 167
		duration = 2.6 -- 167
	}, -- 167
	D04 = { -- 168
		id = "D04", -- 168
		who = "周戍", -- 168
		speaker = "zhoushu", -- 168
		tier = "bark", -- 168
		text = "咚、咚——瞧着哥，没事了，跟上。", -- 168
		duration = 2.2 -- 168
	}, -- 168
	D05 = { -- 171
		id = "D05", -- 171
		who = "小满", -- 171
		speaker = "xiaoman", -- 171
		tier = "bark", -- 171
		text = "哥，布行墙上那块实木窗板好像能放下来挡枪！", -- 171
		duration = 2.6 -- 171
	}, -- 171
	D42 = { -- 172
		id = "D42", -- 172
		who = "周戍", -- 172
		speaker = "zhoushu", -- 172
		tier = "bark", -- 172
		text = "板子落稳了。别听外头，紧跟我穿过前头牌楼。", -- 172
		duration = 2.4 -- 172
	}, -- 172
	D06 = { -- 175
		id = "D06", -- 175
		who = "小满", -- 175
		speaker = "xiaoman", -- 175
		tier = "bark", -- 175
		text = "哥，我跟上了，没落下！", -- 175
		duration = 2 -- 175
	}, -- 175
	C1A = { -- 178
		id = "C1A", -- 178
		who = "小满", -- 178
		speaker = "xiaoman", -- 178
		tier = "bark", -- 178
		text = "哥，候检院这扇侧门被横闩锁死了……", -- 178
		duration = 2.4 -- 178
	}, -- 178
	C1B = { -- 179
		id = "C1B", -- 179
		who = "周戍", -- 179
		speaker = "zhoushu", -- 179
		tier = "bark", -- 179
		text = "别慌，横闩在门背。你先待栏后，哥绕过去掀开。", -- 179
		duration = 2.8 -- 179
	}, -- 179
	C1C = { -- 180
		id = "C1C", -- 180
		who = "周戍", -- 180
		speaker = "zhoushu", -- 180
		tier = "bark", -- 180
		text = "闩开了！紧跟我进军粮棚，穿过去就是北城门。", -- 180
		duration = 2.4 -- 180
	}, -- 180
	D07 = { -- 183
		id = "D07", -- 183
		who = "小满", -- 183
		speaker = "xiaoman", -- 183
		tier = "bark", -- 183
		text = "哥你看，地上石槽磨亮了——把红布板车推到槽底就能翘起门闩！", -- 183
		duration = 3 -- 183
	}, -- 183
	D43 = { -- 184
		id = "D43", -- 184
		who = "周戍", -- 184
		speaker = "zhoushu", -- 184
		tier = "bark", -- 184
		text = "抓紧我衣角，车轮响也别松手。", -- 184
		duration = 2.4 -- 184
	}, -- 184
	D08 = { -- 185
		id = "D08", -- 185
		who = "周戍", -- 185
		speaker = "zhoushu", -- 185
		tier = "bark", -- 185
		text = "眼尖！车轮落窝，推开门就是出城的北城门了！", -- 185
		duration = 2.6 -- 185
	}, -- 185
	GATE_PRE_01 = { -- 188
		id = "GATE_PRE_01", -- 188
		who = "周戍", -- 188
		speaker = "zhoushu", -- 188
		tier = "cinematic", -- 188
		text = "这就是北城门了。铁闸太沉，绞盘得转够三十五秒才能升到够人钻过去；而且落闩的机关在城里头。", -- 188
		duration = 3.8 -- 188
	}, -- 188
	GATE_PRE_02 = { -- 189
		id = "GATE_PRE_02", -- 189
		who = "周戍", -- 189
		speaker = "zhoushu", -- 189
		tier = "cinematic", -- 189
		text = "你躲去门洞大柱后头别探头。哥在这儿挡住三波追兵——要是撑住八成体力没受重伤，门一开我跟你一块儿冲出去；要是伤太重冲不出来，我留在里头落闩，你千万别回头！", -- 189
		duration = 4.4 -- 189
	}, -- 189
	D09 = { -- 192
		id = "D09", -- 192
		who = "周戍", -- 192
		speaker = "zhoushu", -- 192
		tier = "bark", -- 192
		text = "站那根大柱后头去，门响了也先别探头。", -- 192
		duration = 2.6 -- 192
	}, -- 192
	D44 = { -- 193
		id = "D44", -- 193
		who = "小满", -- 193
		speaker = "xiaoman", -- 193
		tier = "bark", -- 193
		text = "哥，门开了你先走。", -- 193
		duration = 2 -- 193
	}, -- 193
	D45 = { -- 194
		id = "D45", -- 194
		who = "周戍", -- 194
		speaker = "zhoushu", -- 194
		tier = "bark", -- 194
		text = "落闩的机关在门里头，得有人留着！快到门边来！", -- 194
		duration = 2.4 -- 194
	}, -- 194
	D59 = { -- 195
		id = "D59", -- 195
		who = "小满", -- 195
		speaker = "xiaoman", -- 195
		tier = "bark", -- 195
		text = "哥，这老绞盘是当年爹跟着汤公修的那座吧？", -- 195
		duration = 2.4 -- 195
	}, -- 195
	D60 = { -- 196
		id = "D60", -- 196
		who = "周戍", -- 196
		speaker = "zhoushu", -- 196
		tier = "bark", -- 196
		text = "嗯，汤公筑城就是为了护人。你躲柱后，哥替你起闸！", -- 196
		duration = 2.6 -- 196
	}, -- 196
	GATE_WOUND = { -- 199
		id = "GATE_WOUND", -- 199
		who = "周戍", -- 199
		speaker = "zhoushu", -- 199
		tier = "bark", -- 199
		text = "嘶……腿挨了一铳，待会儿怕是冲不出门了……", -- 199
		duration = 2.8, -- 199
		urgent = true -- 199
	}, -- 199
	GATE_WOUND_XM = { -- 200
		id = "GATE_WOUND_XM", -- 200
		who = "小满", -- 200
		speaker = "xiaoman", -- 200
		tier = "bark", -- 200
		text = "哥！你腿流血了——别守了，快过来！", -- 200
		duration = 2.4, -- 200
		urgent = true -- 200
	}, -- 200
	GATE_WOUND_ZS = { -- 201
		id = "GATE_WOUND_ZS", -- 201
		who = "周戍", -- 201
		speaker = "zhoushu", -- 201
		tier = "bark", -- 201
		text = "别探头！躲柱后，再撑几息！", -- 201
		duration = 2.2, -- 201
		urgent = true -- 201
	}, -- 201
	D10 = { -- 204
		id = "D10", -- 204
		who = "小满", -- 204
		speaker = "xiaoman", -- 204
		tier = "bark", -- 204
		text = "门升起来了！哥，你也一块儿出来呀！", -- 204
		duration = 2.2 -- 204
	}, -- 204
	GATE_SEND_CHILD_XM = { -- 205
		id = "GATE_SEND_CHILD_XM", -- 205
		who = "小满", -- 205
		speaker = "xiaoman", -- 205
		tier = "bark", -- 205
		text = "哥你腿上流了好多血，我扶你一块儿走！", -- 205
		duration = 2.4, -- 205
		urgent = true -- 205
	}, -- 205
	GATE_SEND_CHILD_ZS = { -- 206
		id = "GATE_SEND_CHILD_ZS", -- 206
		who = "周戍", -- 206
		speaker = "zhoushu", -- 206
		tier = "bark", -- 206
		text = "城里守不住了，门栓得有人在里头落……小满，听哥一回，先出去！", -- 206
		duration = 2.8, -- 206
		urgent = true -- 206
	}, -- 206
	D11 = { -- 207
		id = "D11", -- 207
		who = "周戍", -- 207
		speaker = "zhoushu", -- 207
		tier = "cinematic", -- 207
		text = "门栓在里头，得有人落。小满，慢慢数到二十。哥要是还没出来，你就往北塔走。", -- 207
		duration = 4.2, -- 207
		voiced = true -- 207
	}, -- 207
	D25 = { -- 208
		id = "D25", -- 208
		who = "小满", -- 208
		speaker = "xiaoman", -- 208
		tier = "bark", -- 208
		text = "……要是中间数岔了呢？", -- 208
		duration = 2.2 -- 208
	}, -- 208
	D26 = { -- 209
		id = "D26", -- 209
		who = "周戍", -- 209
		speaker = "zhoushu", -- 209
		tier = "bark", -- 209
		text = "顺着往下数，不许重头来。", -- 209
		duration = 2.4 -- 209
	}, -- 209
	D12 = { -- 210
		id = "D12", -- 210
		who = "周戍", -- 210
		speaker = "zhoushu", -- 210
		tier = "cinematic", -- 210
		text = "到了北塔敲两下门，把红布荷包里的铜腰牌和托孤短笺递进去，守卒会收留你。", -- 210
		duration = 3 -- 210
	}, -- 210
	D46 = { -- 211
		id = "D46", -- 211
		who = "小满", -- 211
		speaker = "xiaoman", -- 211
		tier = "bark", -- 211
		text = "那你快点出来。", -- 211
		duration = 2 -- 211
	}, -- 211
	D47 = { -- 212
		id = "D47", -- 212
		who = "周戍", -- 212
		speaker = "zhoushu", -- 212
		tier = "bark", -- 212
		text = "你数慢一点。", -- 212
		duration = 2 -- 212
	}, -- 212
	D61 = { -- 213
		id = "D61", -- 213
		who = "小满", -- 213
		speaker = "xiaoman", -- 213
		tier = "bark", -- 213
		text = "汤公把城筑得这么牢……", -- 213
		duration = 2.4 -- 213
	}, -- 213
	D62 = { -- 214
		id = "D62", -- 214
		who = "周戍", -- 214
		speaker = "zhoushu", -- 214
		tier = "bark", -- 214
		text = "他筑的是墙，哥守的是你。", -- 214
		duration = 2.6 -- 214
	}, -- 214
	D13 = { -- 217
		id = "D13", -- 217
		who = "小满", -- 217
		speaker = "xiaoman", -- 217
		tier = "cinematic", -- 217
		text = "……二十了。哥只是腿疼走得慢，我攥着腰牌先去北塔等你。", -- 217
		duration = 3.4 -- 217
	}, -- 217
	D48 = { -- 218
		id = "D48", -- 218
		who = "周戍", -- 218
		speaker = "zhoushu", -- 218
		tier = "cinematic", -- 218
		text = "小满——别数了，哥冲出来了！", -- 218
		duration = 2.2 -- 218
	}, -- 218
	D49 = { -- 219
		id = "D49", -- 219
		who = "小满", -- 219
		speaker = "xiaoman", -- 219
		tier = "cinematic", -- 219
		text = "哥！", -- 219
		duration = 1.6 -- 219
	}, -- 219
	D50 = { -- 220
		id = "D50", -- 220
		who = "周戍", -- 220
		speaker = "zhoushu", -- 220
		tier = "cinematic", -- 220
		text = "抓紧我，咱们一起往北塔走。", -- 220
		duration = 2.4 -- 220
	}, -- 220
	D51 = { -- 221
		id = "D51", -- 221
		who = "小满", -- 221
		speaker = "xiaoman", -- 221
		tier = "bark", -- 221
		text = "哥，你的手一直在抖。", -- 221
		duration = 2 -- 221
	}, -- 221
	D52 = { -- 222
		id = "D52", -- 222
		who = "周戍", -- 222
		speaker = "zhoushu", -- 222
		tier = "bark", -- 222
		text = "留着路上再抖。抱紧领口，别松手。", -- 222
		duration = 2.4 -- 222
	}, -- 222
	G06A = { -- 225
		id = "G06A", -- 225
		who = "小满", -- 225
		speaker = "xiaoman", -- 225
		tier = "bark", -- 225
		text = "哥，北塔离城门还远么？", -- 225
		duration = 2.2 -- 225
	}, -- 225
	G06B = { -- 226
		id = "G06B", -- 226
		who = "周戍", -- 226
		speaker = "zhoushu", -- 226
		tier = "bark", -- 226
		text = "你看山头那盏灯，还亮着。翻过前头残坊和山坡就到了。", -- 226
		duration = 2.8 -- 226
	}, -- 226
	G06C = { -- 227
		id = "G06C", -- 227
		who = "周戍", -- 227
		speaker = "zhoushu", -- 227
		tier = "bark", -- 227
		text = "脚跑肿了吧？上来，哥背你翻过前头石阶。", -- 227
		duration = 2.6 -- 227
	}, -- 227
	BENCH_TALK_01 = { -- 230
		id = "BENCH_TALK_01", -- 230
		who = "周戍", -- 230
		speaker = "zhoushu", -- 230
		tier = "cinematic", -- 230
		text = "先在干草席上歇口气，这半山棚挡风。哥拿沿途拾的松木和铜铃去工台改改火铳，前头翻过峭壁就是北塔了。", -- 230
		duration = 4 -- 230
	}, -- 230
	BENCH_TALK_02 = { -- 231
		id = "BENCH_TALK_02", -- 231
		who = "小满", -- 231
		speaker = "xiaoman", -- 231
		tier = "cinematic", -- 231
		text = "哥，我怀里一直紧紧揣着娘的红布荷包、爹的铜腰牌和你的托孤短笺……幸好你在城门冲出来了，没丢下我一个人。", -- 231
		duration = 3.8 -- 231
	}, -- 231
	BENCH_TALK_03 = { -- 232
		id = "BENCH_TALK_03", -- 232
		who = "周戍", -- 232
		speaker = "zhoushu", -- 232
		tier = "cinematic", -- 232
		text = "答应过带你活出去，哥说话算话。你在这儿烤暖手，等哥修好家伙试过枪，马上背你走完最后一段。", -- 232
		duration = 4 -- 232
	}, -- 232
	V1_SCAV = { -- 235
		id = "V1_SCAV", -- 235
		who = "拾荒者", -- 235
		speaker = "scavenger", -- 235
		tier = "bark", -- 235
		text = "谁在废院里乱翻？城破了，这院里的存粮归我！", -- 235
		duration = 2.8, -- 235
		urgent = true -- 235
	}, -- 235
	V2_UNDERTABLE = { -- 236
		id = "V2_UNDERTABLE", -- 236
		who = "小满", -- 236
		speaker = "xiaoman", -- 236
		tier = "bark", -- 236
		text = "咚、咚……哥说敲两下就不怕了……哥你快点来啊，我好怕……", -- 236
		duration = 3.2 -- 236
	}, -- 236
	D27 = { -- 237
		id = "D27", -- 237
		who = "拾荒者", -- 237
		speaker = "scavenger", -- 237
		tier = "cinematic", -- 237
		text = "沟底下藏了个娃娃？方才是你摔的瓦罐？", -- 237
		duration = 2.6 -- 237
	}, -- 237
	D28 = { -- 238
		id = "D28", -- 238
		who = "小满", -- 238
		speaker = "xiaoman", -- 238
		tier = "cinematic", -- 238
		text = "大叔……你见着我哥么？守城的，穿着青布号衣。", -- 238
		duration = 2.8 -- 238
	}, -- 238
	D29 = { -- 239
		id = "D29", -- 239
		who = "拾荒者", -- 239
		speaker = "scavenger", -- 239
		tier = "cinematic", -- 239
		text = "没见着。我躲进村那会儿，这儿灶早就凉透了……快走吧。", -- 239
		duration = 3 -- 239
	}, -- 239
	V3_DENIAL = { -- 240
		id = "V3_DENIAL", -- 240
		who = "小满", -- 240
		speaker = "xiaoman", -- 240
		tier = "cinematic", -- 240
		text = "不可能！我哥只是腿伤了走得慢……他不会出事的对不对？！", -- 240
		duration = 3.4, -- 240
		urgent = true -- 240
	}, -- 240
	D14 = { -- 243
		id = "D14", -- 243
		who = "守卒", -- 243
		speaker = "guard", -- 243
		tier = "bark", -- 243
		text = "外头何人？", -- 243
		duration = 1.8 -- 243
	}, -- 243
	D15 = { -- 244
		id = "D15", -- 244
		who = "小满", -- 244
		speaker = "xiaoman", -- 244
		tier = "bark", -- 244
		text = "我……宁村城里出来的，哥教我敲两下门。", -- 244
		duration = 2.2 -- 244
	}, -- 244
	D16 = { -- 245
		id = "D16", -- 245
		who = "守卒", -- 245
		speaker = "guard", -- 245
		tier = "bark", -- 245
		text = "孩子，叫什么名？", -- 245
		duration = 1.6 -- 245
	}, -- 245
	D17 = { -- 246
		id = "D17", -- 246
		who = "小满", -- 246
		speaker = "xiaoman", -- 246
		tier = "bark", -- 246
		text = "小满。这是哥托我递来的母亲红布荷包——里头有爹的「宁村所·周」铜腰牌和托孤短笺。", -- 246
		duration = 2.8 -- 246
	}, -- 246
	D63 = { -- 247
		id = "D63", -- 247
		who = "守卒", -- 247
		speaker = "guard", -- 247
		tier = "bark", -- 247
		text = "「宁村所·周」的旧铜牌！你是当年跟着信国公汤和筑城的周家娃？", -- 247
		duration = 2.8 -- 247
	}, -- 247
	D64 = { -- 248
		id = "D64", -- 248
		who = "小满", -- 248
		speaker = "xiaoman", -- 248
		tier = "bark", -- 248
		text = "嗯，我爹给汤公搬过城墙石头。", -- 248
		duration = 2 -- 248
	}, -- 248
	D18 = { -- 249
		id = "D18", -- 249
		who = "守卒", -- 249
		speaker = "guard", -- 249
		tier = "cinematic", -- 249
		text = "托孤短笺上写着周戍——送你出城那人呢？", -- 249
		duration = 2.4 -- 249
	}, -- 249
	D19 = { -- 250
		id = "D19", -- 250
		who = "小满", -- 250
		speaker = "xiaoman", -- 250
		tier = "cinematic", -- 250
		text = "哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？", -- 250
		duration = 3.6 -- 250
	}, -- 250
	D53 = { -- 251
		id = "D53", -- 251
		who = "守卒", -- 251
		speaker = "guard", -- 251
		tier = "bark", -- 251
		text = "门外还有一位守城军爷？", -- 251
		duration = 1.8 -- 251
	}, -- 251
	D54 = { -- 252
		id = "D54", -- 252
		who = "小满", -- 252
		speaker = "xiaoman", -- 252
		tier = "bark", -- 252
		text = "是我哥周戍。城门是他放下的。", -- 252
		duration = 2.2 -- 252
	}, -- 252
	D20 = { -- 253
		id = "D20", -- 253
		who = "小满", -- 253
		speaker = "xiaoman", -- 253
		tier = "cinematic", -- 253
		text = "朝西那盏灯，能留着吗？", -- 253
		duration = 3, -- 253
		voiced = true -- 253
	}, -- 253
	D55 = { -- 254
		id = "D55", -- 254
		who = "小满", -- 254
		speaker = "xiaoman", -- 254
		tier = "cinematic", -- 254
		text = "哥，西窗上那盏灯还亮着。", -- 254
		duration = 2.4 -- 254
	}, -- 254
	D56 = { -- 255
		id = "D56", -- 255
		who = "周戍", -- 255
		speaker = "zhoushu", -- 255
		tier = "cinematic", -- 255
		text = "亮着。只要一路朝它走，就找得见。", -- 255
		duration = 2.6 -- 255
	}, -- 255
	D65 = { -- 256
		id = "D65", -- 256
		who = "守卒", -- 256
		speaker = "guard", -- 256
		tier = "cinematic", -- 256
		text = "当年汤公花甲之年还来海边筑城，守的就是墙里百姓。你们安歇吧，灯我替你们看着。", -- 256
		duration = 3.8 -- 256
	}, -- 256
	E1A = { -- 259
		id = "E1A", -- 259
		who = "小满", -- 259
		speaker = "xiaoman", -- 259
		tier = "bark", -- 259
		text = "哥的背好热。火铳响的时候，我把脸埋进去就不怕了。", -- 259
		duration = 2.8 -- 259
	}, -- 259
	E1B = { -- 260
		id = "E1B", -- 260
		who = "周戍", -- 260
		speaker = "zhoushu", -- 260
		tier = "bark", -- 260
		text = "抱紧领口。冲过前头残坊就离城远了。", -- 260
		duration = 2.6 -- 260
	}, -- 260
	E2A = { -- 261
		id = "E2A", -- 261
		who = "小满", -- 261
		speaker = "xiaoman", -- 261
		tier = "bark", -- 261
		text = "路边梁上挂着铜铃和松木料，刚好能拿去修家伙。", -- 261
		duration = 2.6 -- 261
	}, -- 261
	E2B = { -- 262
		id = "E2B", -- 262
		who = "周戍", -- 262
		speaker = "zhoushu", -- 262
		tier = "bark", -- 262
		text = "哥顺手收着。到半山工台，把火铳再改稳些。", -- 262
		duration = 2.6 -- 262
	}, -- 262
	E3A = { -- 263
		id = "E3A", -- 263
		who = "周戍", -- 263
		speaker = "zhoushu", -- 263
		tier = "bark", -- 263
		text = "先在干草席上歇会儿，风灯暖着，哥去工台改铳。", -- 263
		duration = 2.6 -- 263
	}, -- 263
	E3B = { -- 264
		id = "E3B", -- 264
		who = "小满", -- 264
		speaker = "xiaoman", -- 264
		tier = "bark", -- 264
		text = "我不累。哥，你手上有伤，慢些修。", -- 264
		duration = 2.4 -- 264
	}, -- 264
	E3C = { -- 265
		id = "E3C", -- 265
		who = "小满", -- 265
		speaker = "xiaoman", -- 265
		tier = "bark", -- 265
		text = "铜铃铳响得好清亮！这回隔着远也能把追兵引开。", -- 265
		duration = 2.6 -- 265
	}, -- 265
	E3C_LANTERN = { -- 266
		id = "E3C_LANTERN", -- 266
		who = "小满", -- 266
		speaker = "xiaoman", -- 266
		tier = "bark", -- 266
		text = "引路灯铳照得好亮！前头山道一眼就看清了。", -- 266
		duration = 2.6 -- 266
	}, -- 266
	E4A = { -- 267
		id = "E4A", -- 267
		who = "小满", -- 267
		speaker = "xiaoman", -- 267
		tier = "bark", -- 267
		text = "山风好大……哥，北塔的屋檐我都看清楚了！", -- 267
		duration = 2.6 -- 267
	}, -- 267
	E4B = { -- 268
		id = "E4B", -- 268
		who = "周戍", -- 268
		speaker = "zhoushu", -- 268
		tier = "bark", -- 268
		text = "快翻过这道窄崖了！抓牢，哥带你冲过去。", -- 268
		duration = 2.6 -- 268
	}, -- 268
	E5A = { -- 269
		id = "E5A", -- 269
		who = "小满", -- 269
		speaker = "xiaoman", -- 269
		tier = "bark", -- 269
		text = "哥，天边泛白了——北塔的灯真的还亮着！", -- 269
		duration = 2.8 -- 269
	}, -- 269
	E5B = { -- 270
		id = "E5B", -- 270
		who = "周戍", -- 270
		speaker = "zhoushu", -- 270
		tier = "bark", -- 270
		text = "亮着。穿过这道坡，咱们就能敲门了。", -- 270
		duration = 2.6 -- 270
	}, -- 270
	O1_GATE_SILENT = { -- 273
		id = "O1_GATE_SILENT", -- 273
		who = "小满", -- 273
		speaker = "xiaoman", -- 273
		tier = "bark", -- 273
		text = "城门里没声儿了……红布荷包和爹的腰牌还在怀里，哥一定只是腿疼走得慢。", -- 273
		duration = 3.4 -- 273
	}, -- 273
	O2_RED_CLOTH = { -- 274
		id = "O2_RED_CLOTH", -- 274
		who = "小满", -- 274
		speaker = "xiaoman", -- 274
		tier = "cinematic", -- 274
		text = "这块红布……跟荷包和哥袖口那道线一样。以前拉车，我都抓着哥衣角。", -- 274
		duration = 3.2 -- 274
	}, -- 274
	O3_WIND = { -- 275
		id = "O3_WIND", -- 275
		who = "小满", -- 275
		speaker = "xiaoman", -- 275
		tier = "bark", -- 275
		text = "风好冷……哥怎么还没追上来？抬头看着北塔那盏灯，千万别走丢……", -- 275
		duration = 3.6 -- 275
	}, -- 275
	F2_LONELY = { -- 276
		id = "F2_LONELY", -- 276
		who = "小满", -- 276
		speaker = "xiaoman", -- 276
		tier = "cinematic", -- 276
		text = "哥……你到底在哪儿啊？脚好疼，我走不动了……你是不是出事了……", -- 276
		duration = 3.6, -- 276
		urgent = true -- 276
	}, -- 276
	F4_CREEK = { -- 277
		id = "F4_CREEK", -- 277
		who = "小满", -- 277
		speaker = "xiaoman", -- 277
		tier = "bark", -- 277
		text = "水里的灯晃了一下，和山坡上北塔的是同一盏……哥，你千万别出事，我这就去给你留灯。", -- 277
		duration = 3.8 -- 277
	}, -- 277
	OPT_PINWHEEL = { -- 280
		id = "OPT_PINWHEEL", -- 280
		who = "", -- 280
		speaker = "narrator", -- 280
		tier = "cinematic", -- 280
		text = "缺了一角的纸风车在墙影里旋成完整一圈，她伸指虚追半下，又快步跟回兄长身侧。", -- 280
		duration = 3.4 -- 280
	}, -- 280
	OPT_SHADOWDISC = { -- 281
		id = "OPT_SHADOWDISC", -- 281
		who = "", -- 281
		speaker = "narrator", -- 281
		tier = "cinematic", -- 281
		text = "影戏盘轻轻一转，墙上原本错开的两道人影缓缓合到了一处，并肩而立。", -- 281
		duration = 3.4 -- 281
	}, -- 281
	OPT_SHELL = { -- 282
		id = "OPT_SHELL", -- 282
		who = "", -- 282
		speaker = "narrator", -- 282
		tier = "cinematic", -- 282
		text = "盐棚檐角的贝壳风铃随海风轻碰出两声脆响，像极了兄长教过的两下暗号。", -- 282
		duration = 3.4 -- 282
	}, -- 282
	OPT_NEEDLEBOX = { -- 283
		id = "OPT_NEEDLEBOX", -- 283
		who = "", -- 283
		speaker = "narrator", -- 283
		tier = "cinematic", -- 283
		text = "织房半开的窗台下放着旧针线匣，油灯微火静静照着半匹没来得及织完的麻布。", -- 283
		duration = 3.4 -- 283
	}, -- 283
	OPT_HOLLOW = { -- 284
		id = "OPT_HOLLOW", -- 284
		who = "", -- 284
		speaker = "narrator", -- 284
		tier = "cinematic", -- 284
		text = "拨开老松树洞口的干叶，里头安稳蜷着几枚干松果，山风在这里轻了一半。", -- 284
		duration = 3.2 -- 284
	}, -- 284
	OPT_LANTERN = { -- 285
		id = "OPT_LANTERN", -- 285
		who = "", -- 285
		speaker = "narrator", -- 285
		tier = "cinematic", -- 285
		text = "扶正被晓风吹斜的旧风灯，灯焰稳了下来，她拢手在灯罩边暖了一瞬。", -- 285
		duration = 3.2 -- 285
	}, -- 285
	MUSEUM_PLAQUE_01 = { -- 288
		id = "MUSEUM_PLAQUE_01", -- 288
		who = "展厅铭牌 · 洪武海防", -- 288
		speaker = "narrator", -- 288
		tier = "cinematic", -- 288
		text = "明洪武十九年（1386），信国公汤和于温州海畔筑宁村所城，置烽台望塔、分军户世守。石城迎潮，铜腰牌系户，护的是墙内寻常灶火。", -- 288
		duration = 4.4 -- 288
	}, -- 288
	MUSEUM_PLAQUE_02 = { -- 289
		id = "MUSEUM_PLAQUE_02", -- 289
		who = "展厅铭牌 · 近代抗战", -- 289
		speaker = "narrator", -- 289
		tier = "cinematic", -- 289
		text = "五百余载后烽烟再起东海，近代浙东军民仍依古城旧垒与海防高地筑壕拒敌、血肉守土——旧城砖痕与近代海防弹迹，在展柜冷光下彼此重叠。", -- 289
		duration = 4.6 -- 289
	}, -- 289
	MUSEUM_PLAQUE_03 = { -- 290
		id = "MUSEUM_PLAQUE_03", -- 290
		who = "展厅铭牌 · 向西守望", -- 290
		speaker = "narrator", -- 290
		tier = "cinematic", -- 290
		text = "展柜中并置着浅麻补线残袖、母亲红布荷包残角与半枚「宁村所·周」铜腰牌。古今易代，山河安然；向西敞开的长灯，至今仍替归途亮着。", -- 290
		duration = 4.6 -- 290
	}, -- 290
	MUSEUM_DAWN = { -- 291
		id = "MUSEUM_DAWN", -- 291
		who = "周戍", -- 291
		speaker = "zhoushu", -- 291
		tier = "cinematic", -- 291
		text = "小满，外头天亮了。", -- 291
		duration = 3 -- 291
	} -- 291
} -- 291
--- 静音游玩方向性声效字幕（与实体动作/材质反馈互证）
____exports.MUTE_SFX_CAPTIONS = { -- 295
	knockTwo = "[两下轻敲]", -- 296
	knockReply = "[门内回叩]", -- 297
	brickClink = "[砖地脆响]", -- 298
	basinRing = "[铁盆余响]", -- 299
	twigSnap = "[枯枝脆响]", -- 300
	cartDock = "[车轮落窝]", -- 301
	boardDrop = "[窗板闷震]", -- 302
	latchOpen = "[横闩脱开]", -- 303
	behindGateLock = "[门内落闩沉响]", -- 304
	behindGateShot = "[门内闷沉铳声]", -- 305
	behindGateThud = "[门板重撞后骤寂]" -- 306
} -- 306
--- 片尾三张可选史话卡片（与 docs/向西守望-剧情与剧本.md 严格一致）
____exports.HISTORY_CARDS = {{ -- 310
	id = "fortress", -- 312
	indexZh = "其一", -- 313
	title = "海隅筑城", -- 314
	subtitle = "洪武海防 · 宁村所与信国公汤和", -- 315
	paragraphs = {"洪武年间，信国公汤和（1326—1395）以花甲之年奉诏经略东南海防。据《明史》载，他偕熟谙海事的方鸣谦勘察形胜，沿海筑卫所城五十有九、选兵戍守、立烽台候望，使戍卒长驻海滨。", "浙东温州海畔的宁村所便是其中一座。城外是他勘定的潮汐形胜，门里住的是奉诏安顿下的军户人家——一块块军户腰牌与石头城墙落在潮声里，守的是江海，也护着墙内一户户寻常灶火。"}, -- 316
	footnote = "正史依据：《明史》卷一百二十六《汤和传》；地方建置记述：洪武十九至二十年（1386—1387）。" -- 320
}, { -- 320
	id = "hearth", -- 323
	indexZh = "其二", -- 324
	title = "井边烟火", -- 325
	subtitle = "浙东宁村所 · 十字街、古井与军户日常", -- 326
	paragraphs = {"浙东宁村所旧志里，记着十字街、老古井、兵房、水门与环城护城河，也记着一代代军户在墙内安家落户、垦田补网、白日晒网补桶、入夜登城望海的寻常日月。", "风浪与兵火起落有时，留在地名与残碑里的，往往是一口打水的井、一只补过箍的红绳木桶、一辆系着旧红布的木车，以及一只缝着浅麻线的旧红布荷包。"}, -- 327
	footnote = "本作人物周戍与小满为虚构军户兄妹，借海防器物与生活细部起兴，并非复原某一特定史事战例。" -- 331
}, { -- 331
	id = "lanterns", -- 334
	indexZh = "其三", -- 335
	title = "长灯不绝", -- 336
	subtitle = "温州汤和信俗 · 国家级非物质文化遗产", -- 337
	paragraphs = {"至嘉靖年间，沿海乡民已为汤和立庙奉祀；地方记述称宁村汤和庙始建于嘉靖七年（1528 年）。数百年来，祭祀、巡游、拦街福与拼字龙灯在龙湾一带代代相传。", "2008 年，「民间信俗（汤和信俗）」列入第二批国家级非物质文化遗产代表性项目名录（编号 X-85）。至今逢年过节，长龙在夜色里蜿蜒成「天下太平」四字——千灯照见的，仍是海边人家对一夜安稳最朴素的盼望。"}, -- 338
	footnote = "愿每一扇向西敞开的窗台，都能等到归来的人。" -- 342
}} -- 342
function ____exports.dialogueById(id) -- 346
	return ____exports.SCRIPT_DIALOGUES[id] -- 347
end -- 346
return ____exports -- 346