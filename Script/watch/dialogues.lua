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
--- 针套内折纸手书原词（P03 展开特写、T3 值夜室交物与片尾登记簿可辨读）
____exports.NEEDLE_NOTE_LINES = {"女童小满，托北塔收留。", "周戍"} -- 64
--- 全篇定稿对白表（D01–D65 + G06 + 过渡衔接，三锚点闭环 + 兄妹关系 + 数到二十统一口径）
____exports.SCRIPT_DIALOGUES = { -- 70
	D30 = { -- 72
		id = "D30", -- 72
		who = "父亲", -- 72
		speaker = "father", -- 72
		tier = "cinematic", -- 72
		text = "小满，快醒醒！别点灯，倭寇破城了！", -- 72
		duration = 2, -- 72
		urgent = true, -- 72
		voiced = true -- 72
	}, -- 72
	D31 = { -- 73
		id = "D31", -- 73
		who = "母亲", -- 73
		speaker = "mother", -- 73
		tier = "cinematic", -- 73
		text = "我把门顶上！小满——快从后屋躲进柜子里！", -- 73
		duration = 2, -- 73
		urgent = true -- 73
	}, -- 73
	D32 = { -- 74
		id = "D32", -- 74
		who = "小满", -- 74
		speaker = "xiaoman", -- 74
		tier = "cinematic", -- 74
		text = "爹？娘？外头起火了……", -- 74
		duration = 1.5 -- 74
	}, -- 74
	D33 = { -- 75
		id = "D33", -- 75
		who = "袭城者", -- 75
		speaker = "raider", -- 75
		tier = "cinematic", -- 75
		text = "撞开门！里头还有喘气的，搜干净！", -- 75
		duration = 2.2, -- 75
		urgent = true -- 75
	}, -- 75
	D34 = { -- 76
		id = "D34", -- 76
		who = "小满", -- 76
		speaker = "xiaoman", -- 76
		tier = "cinematic", -- 76
		text = "……娘，我藏好了。", -- 76
		duration = 1.6 -- 76
	}, -- 76
	D35 = { -- 79
		id = "D35", -- 79
		who = "周戍", -- 79
		speaker = "zhoushu", -- 79
		tier = "bark", -- 79
		text = "小满？敲两下，是哥。别怕，出来。", -- 79
		duration = 2.6 -- 79
	}, -- 79
	D36 = { -- 80
		id = "D36", -- 80
		who = "小满", -- 80
		speaker = "xiaoman", -- 80
		tier = "bark", -- 80
		text = "……哥！真的是你！", -- 80
		duration = 1.8 -- 80
	}, -- 80
	D01 = { -- 83
		id = "D01", -- 83
		who = "周戍", -- 83
		speaker = "zhoushu", -- 83
		tier = "cinematic", -- 83
		text = "是我，别怕。这针套里是指南针和写给北塔的字条，替我揣怀里。", -- 83
		duration = 3 -- 83
	}, -- 83
	D02 = { -- 84
		id = "D02", -- 84
		who = "小满", -- 84
		speaker = "xiaoman", -- 84
		tier = "bark", -- 84
		text = "哥，爹娘还在前屋……你不走么？", -- 84
		duration = 2.2 -- 84
	}, -- 84
	D03 = { -- 85
		id = "D03", -- 85
		who = "周戍", -- 85
		speaker = "zhoushu", -- 85
		tier = "bark", -- 85
		text = "前屋回不去了，我只有你了。跟紧哥，咱们出城去北塔。", -- 85
		duration = 2.8 -- 85
	}, -- 85
	D37 = { -- 86
		id = "D37", -- 86
		who = "小满", -- 86
		speaker = "xiaoman", -- 86
		tier = "bark", -- 86
		text = "方才娘顶着门，叫我躲进后屋。", -- 86
		duration = 2.2 -- 86
	}, -- 86
	D38 = { -- 87
		id = "D38", -- 87
		who = "周戍", -- 87
		speaker = "zhoushu", -- 87
		tier = "bark", -- 87
		text = "她护得对。先跟哥活下去。", -- 87
		duration = 2 -- 87
	}, -- 87
	D57 = { -- 88
		id = "D57", -- 88
		who = "小满", -- 88
		speaker = "xiaoman", -- 88
		tier = "bark", -- 88
		text = "爹说过，这宁村城墙是汤公带百姓筑的。", -- 88
		duration = 2.6 -- 88
	}, -- 88
	D58 = { -- 89
		id = "D58", -- 89
		who = "周戍", -- 89
		speaker = "zhoushu", -- 89
		tier = "bark", -- 89
		text = "墙是石头垒的，危急时候还得靠人守。", -- 89
		duration = 2.4 -- 89
	}, -- 89
	D21 = { -- 92
		id = "D21", -- 92
		who = "小满", -- 92
		speaker = "xiaoman", -- 92
		tier = "cinematic", -- 92
		text = "……这是娘打水用的红绳木桶，早起才补的箍。", -- 92
		duration = 2.8 -- 92
	}, -- 92
	D22 = { -- 93
		id = "D22", -- 93
		who = "周戍", -- 93
		speaker = "zhoushu", -- 93
		tier = "cinematic", -- 93
		text = "认得。娘系桶一直用红绳……收好心神，咱先出城。", -- 93
		duration = 2.6 -- 93
	}, -- 93
	D39 = { -- 94
		id = "D39", -- 94
		who = "周戍", -- 94
		speaker = "zhoushu", -- 94
		tier = "bark", -- 94
		text = "别回头，哥在门口等你。", -- 94
		duration = 2.2 -- 94
	}, -- 94
	D23 = { -- 97
		id = "D23", -- 97
		who = "袭城者", -- 97
		speaker = "raider", -- 97
		tier = "bark", -- 97
		text = "外城都砸开了，剩你一个戍卒，还守着街口做甚？", -- 97
		duration = 2.8, -- 97
		urgent = true -- 97
	}, -- 97
	D24 = { -- 98
		id = "D24", -- 98
		who = "周戍", -- 98
		speaker = "zhoushu", -- 98
		tier = "bark", -- 98
		text = "里头还有人没撤出去！", -- 98
		duration = 2.2 -- 98
	}, -- 98
	D40 = { -- 99
		id = "D40", -- 99
		who = "小满", -- 99
		speaker = "xiaoman", -- 99
		tier = "bark", -- 99
		text = "哥，你手上有血……", -- 99
		duration = 2.2 -- 99
	}, -- 99
	D41 = { -- 100
		id = "D41", -- 100
		who = "周戍", -- 100
		speaker = "zhoushu", -- 100
		tier = "bark", -- 100
		text = "不是我的。别怕，前头穿过布行就是检查站。", -- 100
		duration = 2.6 -- 100
	}, -- 100
	D04 = { -- 101
		id = "D04", -- 101
		who = "周戍", -- 101
		speaker = "zhoushu", -- 101
		tier = "bark", -- 101
		text = "咚、咚——瞧着哥，没事了，跟上。", -- 101
		duration = 2.2 -- 101
	}, -- 101
	D05 = { -- 104
		id = "D05", -- 104
		who = "小满", -- 104
		speaker = "xiaoman", -- 104
		tier = "bark", -- 104
		text = "哥，窗上那块木板好像能放下来挡枪！", -- 104
		duration = 2.6 -- 104
	}, -- 104
	D42 = { -- 105
		id = "D42", -- 105
		who = "周戍", -- 105
		speaker = "zhoushu", -- 105
		tier = "bark", -- 105
		text = "板子落稳了。别听外头，紧跟我穿过牌楼。", -- 105
		duration = 2.4 -- 105
	}, -- 105
	D06 = { -- 108
		id = "D06", -- 108
		who = "小满", -- 108
		speaker = "xiaoman", -- 108
		tier = "bark", -- 108
		text = "哥，我跟上了，没落下！", -- 108
		duration = 2 -- 108
	}, -- 108
	C1A = { -- 111
		id = "C1A", -- 111
		who = "小满", -- 111
		speaker = "xiaoman", -- 111
		tier = "bark", -- 111
		text = "哥，这候检院子堵死了……", -- 111
		duration = 2.2 -- 111
	}, -- 111
	C1B = { -- 112
		id = "C1B", -- 112
		who = "周戍", -- 112
		speaker = "zhoushu", -- 112
		tier = "bark", -- 112
		text = "别慌，横闩在门背。你先待栏后，哥绕过去掀开。", -- 112
		duration = 2.8 -- 112
	}, -- 112
	C1C = { -- 113
		id = "C1C", -- 113
		who = "周戍", -- 113
		speaker = "zhoushu", -- 113
		tier = "bark", -- 113
		text = "闩开了！紧跟我进军粮棚。", -- 113
		duration = 2.2 -- 113
	}, -- 113
	D07 = { -- 116
		id = "D07", -- 116
		who = "小满", -- 116
		speaker = "xiaoman", -- 116
		tier = "bark", -- 116
		text = "哥你看，石槽磨亮了——把红布板车推过去就能起闩！", -- 116
		duration = 2.8 -- 116
	}, -- 116
	D43 = { -- 117
		id = "D43", -- 117
		who = "周戍", -- 117
		speaker = "zhoushu", -- 117
		tier = "bark", -- 117
		text = "抓紧我衣角，车轮响也别松手。", -- 117
		duration = 2.4 -- 117
	}, -- 117
	D08 = { -- 118
		id = "D08", -- 118
		who = "周戍", -- 118
		speaker = "zhoushu", -- 118
		tier = "bark", -- 118
		text = "眼尖！车轮落窝，前头就是出城的城门了！", -- 118
		duration = 2.4 -- 118
	}, -- 118
	D09 = { -- 121
		id = "D09", -- 121
		who = "周戍", -- 121
		speaker = "zhoushu", -- 121
		tier = "bark", -- 121
		text = "站那根大柱后头去，门响了也先别探头。", -- 121
		duration = 2.6 -- 121
	}, -- 121
	D44 = { -- 122
		id = "D44", -- 122
		who = "小满", -- 122
		speaker = "xiaoman", -- 122
		tier = "bark", -- 122
		text = "哥，门开了你先走。", -- 122
		duration = 2 -- 122
	}, -- 122
	D45 = { -- 123
		id = "D45", -- 123
		who = "周戍", -- 123
		speaker = "zhoushu", -- 123
		tier = "bark", -- 123
		text = "落闩的机关在门里头，得有人留着！快到门边来！", -- 123
		duration = 2.4 -- 123
	}, -- 123
	D59 = { -- 124
		id = "D59", -- 124
		who = "小满", -- 124
		speaker = "xiaoman", -- 124
		tier = "bark", -- 124
		text = "哥，这老绞盘是当年爹跟着汤公修的那座吧？", -- 124
		duration = 2.4 -- 124
	}, -- 124
	D60 = { -- 125
		id = "D60", -- 125
		who = "周戍", -- 125
		speaker = "zhoushu", -- 125
		tier = "bark", -- 125
		text = "嗯，汤公筑城就是为了护人。你躲柱后，哥替你起闸！", -- 125
		duration = 2.6 -- 125
	}, -- 125
	GATE_WOUND = { -- 128
		id = "GATE_WOUND", -- 128
		who = "周戍", -- 128
		speaker = "zhoushu", -- 128
		tier = "bark", -- 128
		text = "嘶……腿挨了一铳，待会儿怕是冲不出门了……", -- 128
		duration = 2.8, -- 128
		urgent = true -- 128
	}, -- 128
	GATE_WOUND_XM = { -- 129
		id = "GATE_WOUND_XM", -- 129
		who = "小满", -- 129
		speaker = "xiaoman", -- 129
		tier = "bark", -- 129
		text = "哥！你腿流血了——别守了，快过来！", -- 129
		duration = 2.4, -- 129
		urgent = true -- 129
	}, -- 129
	GATE_WOUND_ZS = { -- 130
		id = "GATE_WOUND_ZS", -- 130
		who = "周戍", -- 130
		speaker = "zhoushu", -- 130
		tier = "bark", -- 130
		text = "别探头！躲柱后，再撑几息！", -- 130
		duration = 2.2, -- 130
		urgent = true -- 130
	}, -- 130
	D10 = { -- 133
		id = "D10", -- 133
		who = "小满", -- 133
		speaker = "xiaoman", -- 133
		tier = "bark", -- 133
		text = "门升起来了！哥，你也一块儿出来呀！", -- 133
		duration = 2.2 -- 133
	}, -- 133
	GATE_SEND_CHILD_XM = { -- 134
		id = "GATE_SEND_CHILD_XM", -- 134
		who = "小满", -- 134
		speaker = "xiaoman", -- 134
		tier = "bark", -- 134
		text = "哥你腿上流了好多血，我扶你一块儿走！", -- 134
		duration = 2.4, -- 134
		urgent = true -- 134
	}, -- 134
	GATE_SEND_CHILD_ZS = { -- 135
		id = "GATE_SEND_CHILD_ZS", -- 135
		who = "周戍", -- 135
		speaker = "zhoushu", -- 135
		tier = "bark", -- 135
		text = "城里守不住了，门栓得有人在里头落……小满，听哥一回，先出去！", -- 135
		duration = 2.8, -- 135
		urgent = true -- 135
	}, -- 135
	D11 = { -- 136
		id = "D11", -- 136
		who = "周戍", -- 136
		speaker = "zhoushu", -- 136
		tier = "cinematic", -- 136
		text = "门栓在里头，得有人落。小满，慢慢数到二十。哥要是还没出来，你就往北塔走。", -- 136
		duration = 4.2, -- 136
		voiced = true -- 136
	}, -- 136
	D25 = { -- 137
		id = "D25", -- 137
		who = "小满", -- 137
		speaker = "xiaoman", -- 137
		tier = "bark", -- 137
		text = "……要是中间数岔了呢？", -- 137
		duration = 2.2 -- 137
	}, -- 137
	D26 = { -- 138
		id = "D26", -- 138
		who = "周戍", -- 138
		speaker = "zhoushu", -- 138
		tier = "bark", -- 138
		text = "顺着往下数，不许重头来。", -- 138
		duration = 2.4 -- 138
	}, -- 138
	D12 = { -- 139
		id = "D12", -- 139
		who = "周戍", -- 139
		speaker = "zhoushu", -- 139
		tier = "cinematic", -- 139
		text = "到了北塔敲两下门，把针套里的字递进去，守卒会收留你。", -- 139
		duration = 2.8 -- 139
	}, -- 139
	D46 = { -- 140
		id = "D46", -- 140
		who = "小满", -- 140
		speaker = "xiaoman", -- 140
		tier = "bark", -- 140
		text = "那你快点出来。", -- 140
		duration = 2 -- 140
	}, -- 140
	D47 = { -- 141
		id = "D47", -- 141
		who = "周戍", -- 141
		speaker = "zhoushu", -- 141
		tier = "bark", -- 141
		text = "你数慢一点。", -- 141
		duration = 2 -- 141
	}, -- 141
	D61 = { -- 142
		id = "D61", -- 142
		who = "小满", -- 142
		speaker = "xiaoman", -- 142
		tier = "bark", -- 142
		text = "汤公把城筑得这么牢……", -- 142
		duration = 2.4 -- 142
	}, -- 142
	D62 = { -- 143
		id = "D62", -- 143
		who = "周戍", -- 143
		speaker = "zhoushu", -- 143
		tier = "bark", -- 143
		text = "他筑的是墙，哥守的是你。", -- 143
		duration = 2.6 -- 143
	}, -- 143
	D13 = { -- 146
		id = "D13", -- 146
		who = "小满", -- 146
		speaker = "xiaoman", -- 146
		tier = "cinematic", -- 146
		text = "……二十了。哥只是腿疼走得慢，我先去北塔等你。", -- 146
		duration = 3.2 -- 146
	}, -- 146
	D48 = { -- 147
		id = "D48", -- 147
		who = "周戍", -- 147
		speaker = "zhoushu", -- 147
		tier = "cinematic", -- 147
		text = "小满——别数了，哥冲出来了！", -- 147
		duration = 2.2 -- 147
	}, -- 147
	D49 = { -- 148
		id = "D49", -- 148
		who = "小满", -- 148
		speaker = "xiaoman", -- 148
		tier = "cinematic", -- 148
		text = "哥！", -- 148
		duration = 1.6 -- 148
	}, -- 148
	D50 = { -- 149
		id = "D50", -- 149
		who = "周戍", -- 149
		speaker = "zhoushu", -- 149
		tier = "cinematic", -- 149
		text = "抓紧我，咱们一起往北塔走。", -- 149
		duration = 2.4 -- 149
	}, -- 149
	D51 = { -- 150
		id = "D51", -- 150
		who = "小满", -- 150
		speaker = "xiaoman", -- 150
		tier = "bark", -- 150
		text = "哥，你的手一直在抖。", -- 150
		duration = 2 -- 150
	}, -- 150
	D52 = { -- 151
		id = "D52", -- 151
		who = "周戍", -- 151
		speaker = "zhoushu", -- 151
		tier = "bark", -- 151
		text = "留着路上再抖。抱紧领口，别松手。", -- 151
		duration = 2.4 -- 151
	}, -- 151
	G06A = { -- 154
		id = "G06A", -- 154
		who = "小满", -- 154
		speaker = "xiaoman", -- 154
		tier = "bark", -- 154
		text = "去哪儿？", -- 154
		duration = 1.8 -- 154
	}, -- 154
	G06B = { -- 155
		id = "G06B", -- 155
		who = "周戍", -- 155
		speaker = "zhoushu", -- 155
		tier = "bark", -- 155
		text = "北塔。你看山头那盏灯，还亮着。", -- 155
		duration = 2.6 -- 155
	}, -- 155
	G06C = { -- 156
		id = "G06C", -- 156
		who = "周戍", -- 156
		speaker = "zhoushu", -- 156
		tier = "bark", -- 156
		text = "脚跑肿了吧？上来，哥背你翻过前头石阶。", -- 156
		duration = 2.6 -- 156
	}, -- 156
	V1_SCAV = { -- 159
		id = "V1_SCAV", -- 159
		who = "拾荒者", -- 159
		speaker = "scavenger", -- 159
		tier = "bark", -- 159
		text = "谁在废院里乱翻？城破了，这院里的存粮归我！", -- 159
		duration = 2.8, -- 159
		urgent = true -- 159
	}, -- 159
	V2_UNDERTABLE = { -- 160
		id = "V2_UNDERTABLE", -- 160
		who = "小满", -- 160
		speaker = "xiaoman", -- 160
		tier = "bark", -- 160
		text = "咚、咚……哥说敲两下就不怕了……哥你快点来啊，我好怕……", -- 160
		duration = 3.2 -- 160
	}, -- 160
	D27 = { -- 161
		id = "D27", -- 161
		who = "拾荒者", -- 161
		speaker = "scavenger", -- 161
		tier = "cinematic", -- 161
		text = "沟底下藏了个娃娃？方才是你摔的瓦罐？", -- 161
		duration = 2.6 -- 161
	}, -- 161
	D28 = { -- 162
		id = "D28", -- 162
		who = "小满", -- 162
		speaker = "xiaoman", -- 162
		tier = "cinematic", -- 162
		text = "大叔……你见着我哥么？守城的，穿着青布号衣。", -- 162
		duration = 2.8 -- 162
	}, -- 162
	D29 = { -- 163
		id = "D29", -- 163
		who = "拾荒者", -- 163
		speaker = "scavenger", -- 163
		tier = "cinematic", -- 163
		text = "没见着。我躲进村那会儿，这儿灶早就凉透了……快走吧。", -- 163
		duration = 3 -- 163
	}, -- 163
	V3_DENIAL = { -- 164
		id = "V3_DENIAL", -- 164
		who = "小满", -- 164
		speaker = "xiaoman", -- 164
		tier = "cinematic", -- 164
		text = "不可能！我哥只是腿伤了走得慢……他不会出事的对不对？！", -- 164
		duration = 3.4, -- 164
		urgent = true -- 164
	}, -- 164
	D14 = { -- 167
		id = "D14", -- 167
		who = "守卒", -- 167
		speaker = "guard", -- 167
		tier = "bark", -- 167
		text = "外头何人？", -- 167
		duration = 1.8 -- 167
	}, -- 167
	D15 = { -- 168
		id = "D15", -- 168
		who = "小满", -- 168
		speaker = "xiaoman", -- 168
		tier = "bark", -- 168
		text = "我……宁村城里出来的，哥教我敲两下门。", -- 168
		duration = 2.2 -- 168
	}, -- 168
	D16 = { -- 169
		id = "D16", -- 169
		who = "守卒", -- 169
		speaker = "guard", -- 169
		tier = "bark", -- 169
		text = "孩子，叫什么名？", -- 169
		duration = 1.6 -- 169
	}, -- 169
	D17 = { -- 170
		id = "D17", -- 170
		who = "小满", -- 170
		speaker = "xiaoman", -- 170
		tier = "bark", -- 170
		text = "小满。这是哥托我递来的针套和字条。", -- 170
		duration = 2.2 -- 170
	}, -- 170
	D63 = { -- 171
		id = "D63", -- 171
		who = "守卒", -- 171
		speaker = "guard", -- 171
		tier = "bark", -- 171
		text = "姓周？当年跟着信国公汤和筑宁村城的周家？", -- 171
		duration = 2.4 -- 171
	}, -- 171
	D64 = { -- 172
		id = "D64", -- 172
		who = "小满", -- 172
		speaker = "xiaoman", -- 172
		tier = "bark", -- 172
		text = "嗯，我爹给汤公搬过城墙石头。", -- 172
		duration = 2 -- 172
	}, -- 172
	D18 = { -- 173
		id = "D18", -- 173
		who = "守卒", -- 173
		speaker = "guard", -- 173
		tier = "cinematic", -- 173
		text = "字条上写着周戍——送你出城那人呢？", -- 173
		duration = 2.4 -- 173
	}, -- 173
	D19 = { -- 174
		id = "D19", -- 174
		who = "小满", -- 174
		speaker = "xiaoman", -- 174
		tier = "cinematic", -- 174
		text = "哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？", -- 174
		duration = 3.6 -- 174
	}, -- 174
	D53 = { -- 175
		id = "D53", -- 175
		who = "守卒", -- 175
		speaker = "guard", -- 175
		tier = "bark", -- 175
		text = "门外还有一位守城军爷？", -- 175
		duration = 1.8 -- 175
	}, -- 175
	D54 = { -- 176
		id = "D54", -- 176
		who = "小满", -- 176
		speaker = "xiaoman", -- 176
		tier = "bark", -- 176
		text = "是我哥周戍。城门是他放下的。", -- 176
		duration = 2.2 -- 176
	}, -- 176
	D20 = { -- 177
		id = "D20", -- 177
		who = "小满", -- 177
		speaker = "xiaoman", -- 177
		tier = "cinematic", -- 177
		text = "朝西那盏灯，能留着吗？", -- 177
		duration = 3, -- 177
		voiced = true -- 177
	}, -- 177
	D55 = { -- 178
		id = "D55", -- 178
		who = "小满", -- 178
		speaker = "xiaoman", -- 178
		tier = "cinematic", -- 178
		text = "哥，西窗上那盏灯还亮着。", -- 178
		duration = 2.4 -- 178
	}, -- 178
	D56 = { -- 179
		id = "D56", -- 179
		who = "周戍", -- 179
		speaker = "zhoushu", -- 179
		tier = "cinematic", -- 179
		text = "亮着。只要一路朝它走，就找得见。", -- 179
		duration = 2.6 -- 179
	}, -- 179
	D65 = { -- 180
		id = "D65", -- 180
		who = "守卒", -- 180
		speaker = "guard", -- 180
		tier = "cinematic", -- 180
		text = "当年汤公花甲之年还来海边筑城，守的就是墙里百姓。你们安歇吧，灯我替你们看着。", -- 180
		duration = 3.8 -- 180
	}, -- 180
	E1A = { -- 183
		id = "E1A", -- 183
		who = "小满", -- 183
		speaker = "xiaoman", -- 183
		tier = "bark", -- 183
		text = "哥的背好热。火铳响的时候，我把脸埋进去就不怕了。", -- 183
		duration = 2.8 -- 183
	}, -- 183
	E1B = { -- 184
		id = "E1B", -- 184
		who = "周戍", -- 184
		speaker = "zhoushu", -- 184
		tier = "bark", -- 184
		text = "抱紧领口。冲过前头残坊就离城远了。", -- 184
		duration = 2.6 -- 184
	}, -- 184
	E2A = { -- 185
		id = "E2A", -- 185
		who = "小满", -- 185
		speaker = "xiaoman", -- 185
		tier = "bark", -- 185
		text = "粮棚梁上挂着铜铃和松木料，刚好能拿去修家伙。", -- 185
		duration = 2.6 -- 185
	}, -- 185
	E2B = { -- 186
		id = "E2B", -- 186
		who = "周戍", -- 186
		speaker = "zhoushu", -- 186
		tier = "bark", -- 186
		text = "哥顺手收着。到山腰工台，把火铳再改稳些。", -- 186
		duration = 2.6 -- 186
	}, -- 186
	E3A = { -- 187
		id = "E3A", -- 187
		who = "周戍", -- 187
		speaker = "zhoushu", -- 187
		tier = "bark", -- 187
		text = "先在干草席上歇会儿，风灯暖着，哥去工台改铳。", -- 187
		duration = 2.6 -- 187
	}, -- 187
	E3B = { -- 188
		id = "E3B", -- 188
		who = "小满", -- 188
		speaker = "xiaoman", -- 188
		tier = "bark", -- 188
		text = "我不累。哥，你手上有伤，慢些修。", -- 188
		duration = 2.4 -- 188
	}, -- 188
	E3C = { -- 189
		id = "E3C", -- 189
		who = "小满", -- 189
		speaker = "xiaoman", -- 189
		tier = "bark", -- 189
		text = "铜铃铳响得好清亮！这回隔着远也能把追兵引开。", -- 189
		duration = 2.6 -- 189
	}, -- 189
	E3C_LANTERN = { -- 190
		id = "E3C_LANTERN", -- 190
		who = "小满", -- 190
		speaker = "xiaoman", -- 190
		tier = "bark", -- 190
		text = "引路灯铳照得好亮！前头山道一眼就看清了。", -- 190
		duration = 2.6 -- 190
	}, -- 190
	E4A = { -- 191
		id = "E4A", -- 191
		who = "小满", -- 191
		speaker = "xiaoman", -- 191
		tier = "bark", -- 191
		text = "山风好大……哥，北塔的屋檐我都看清楚了！", -- 191
		duration = 2.6 -- 191
	}, -- 191
	E4B = { -- 192
		id = "E4B", -- 192
		who = "周戍", -- 192
		speaker = "zhoushu", -- 192
		tier = "bark", -- 192
		text = "快翻过这道窄崖了！抓牢，哥带你冲过去。", -- 192
		duration = 2.6 -- 192
	}, -- 192
	E5A = { -- 193
		id = "E5A", -- 193
		who = "小满", -- 193
		speaker = "xiaoman", -- 193
		tier = "bark", -- 193
		text = "哥，天边泛白了——北塔的灯真的还亮着！", -- 193
		duration = 2.8 -- 193
	}, -- 193
	E5B = { -- 194
		id = "E5B", -- 194
		who = "周戍", -- 194
		speaker = "zhoushu", -- 194
		tier = "bark", -- 194
		text = "亮着。穿过这道坡，咱们就能敲门了。", -- 194
		duration = 2.6 -- 194
	}, -- 194
	O1_GATE_SILENT = { -- 197
		id = "O1_GATE_SILENT", -- 197
		who = "小满", -- 197
		speaker = "xiaoman", -- 197
		tier = "bark", -- 197
		text = "城门里没声儿了……针套还在怀里，哥一定只是腿疼走得慢。", -- 197
		duration = 3.4 -- 197
	}, -- 197
	O2_RED_CLOTH = { -- 198
		id = "O2_RED_CLOTH", -- 198
		who = "小满", -- 198
		speaker = "xiaoman", -- 198
		tier = "cinematic", -- 198
		text = "这块红布……跟哥袖口那道线一样。以前拉车，我都抓着哥衣角。", -- 198
		duration = 3.2 -- 198
	}, -- 198
	O3_WIND = { -- 199
		id = "O3_WIND", -- 199
		who = "小满", -- 199
		speaker = "xiaoman", -- 199
		tier = "bark", -- 199
		text = "风好冷……哥怎么还没追上来？说好了就差几步的……北塔灯就在那头。", -- 199
		duration = 3.6 -- 199
	}, -- 199
	F2_LONELY = { -- 200
		id = "F2_LONELY", -- 200
		who = "小满", -- 200
		speaker = "xiaoman", -- 200
		tier = "cinematic", -- 200
		text = "哥……你到底在哪儿啊？脚好疼，我走不动了……你是不是出事了……", -- 200
		duration = 3.6, -- 200
		urgent = true -- 200
	}, -- 200
	F4_CREEK = { -- 201
		id = "F4_CREEK", -- 201
		who = "小满", -- 201
		speaker = "xiaoman", -- 201
		tier = "bark", -- 201
		text = "水里的灯晃了一下，和山坡上北塔的是同一盏……哥，你千万别出事，我这就去给你留灯。", -- 201
		duration = 3.8 -- 201
	}, -- 201
	OPT_PINWHEEL = { -- 204
		id = "OPT_PINWHEEL", -- 204
		who = "", -- 204
		speaker = "narrator", -- 204
		tier = "cinematic", -- 204
		text = "缺了一角的纸风车在墙影里旋成完整一圈，她伸指虚追半下，又快步跟回兄长身侧。", -- 204
		duration = 3.4 -- 204
	}, -- 204
	OPT_SHADOWDISC = { -- 205
		id = "OPT_SHADOWDISC", -- 205
		who = "", -- 205
		speaker = "narrator", -- 205
		tier = "cinematic", -- 205
		text = "影戏盘轻轻一转，墙上原本错开的两道人影缓缓合到了一处，并肩而立。", -- 205
		duration = 3.4 -- 205
	}, -- 205
	OPT_SHELL = { -- 206
		id = "OPT_SHELL", -- 206
		who = "", -- 206
		speaker = "narrator", -- 206
		tier = "cinematic", -- 206
		text = "盐棚檐角的贝壳风铃随海风轻碰出两声脆响，像极了兄长教过的两下暗号。", -- 206
		duration = 3.4 -- 206
	}, -- 206
	OPT_NEEDLEBOX = { -- 207
		id = "OPT_NEEDLEBOX", -- 207
		who = "", -- 207
		speaker = "narrator", -- 207
		tier = "cinematic", -- 207
		text = "织房半开的窗台下放着旧针线匣，油灯微火静静照着半匹没来得及织完的麻布。", -- 207
		duration = 3.4 -- 207
	}, -- 207
	OPT_HOLLOW = { -- 208
		id = "OPT_HOLLOW", -- 208
		who = "", -- 208
		speaker = "narrator", -- 208
		tier = "cinematic", -- 208
		text = "拨开老松树洞口的干叶，里头安稳蜷着几枚干松果，山风在这里轻了一半。", -- 208
		duration = 3.2 -- 208
	}, -- 208
	OPT_LANTERN = { -- 209
		id = "OPT_LANTERN", -- 209
		who = "", -- 209
		speaker = "narrator", -- 209
		tier = "cinematic", -- 209
		text = "扶正被晓风吹斜的旧风灯，灯焰稳了下来，她拢手在灯罩边暖了一瞬。", -- 209
		duration = 3.2 -- 209
	} -- 209
} -- 209
--- 静音游玩方向性声效字幕（与实体动作/材质反馈互证）
____exports.MUTE_SFX_CAPTIONS = { -- 213
	knockTwo = "[两下轻敲]", -- 214
	knockReply = "[门内回叩]", -- 215
	brickClink = "[砖地脆响]", -- 216
	basinRing = "[铁盆余响]", -- 217
	twigSnap = "[枯枝脆响]", -- 218
	cartDock = "[车轮落窝]", -- 219
	boardDrop = "[窗板闷震]", -- 220
	latchOpen = "[横闩脱开]", -- 221
	behindGateLock = "[门内落闩沉响]", -- 222
	behindGateShot = "[门内闷沉铳声]", -- 223
	behindGateThud = "[门板重撞后骤寂]" -- 224
} -- 224
--- 片尾三张可选史话卡片（与 docs/向西守望-剧情与剧本.md 严格一致）
____exports.HISTORY_CARDS = {{ -- 228
	id = "fortress", -- 230
	indexZh = "其一", -- 231
	title = "海隅筑城", -- 232
	subtitle = "洪武海防 · 宁村所与信国公汤和", -- 233
	paragraphs = {"洪武年间，信国公汤和（1326—1395）以花甲之年奉诏经略东南海防。据《明史》载，他偕熟谙海事的方鸣谦勘察形胜，沿海筑卫所城五十有九、选兵戍守、立烽台候望，使戍卒长驻海滨。", "浙东温州海畔的宁村所便是其中一座。城外是他勘定的潮汐形胜，门里住的是奉诏安顿下的军户人家——一座座石头城墙落在潮声里，守的是江海，也护着墙内一户户寻常灶火。"}, -- 234
	footnote = "正史依据：《明史》卷一百二十六《汤和传》；地方建置记述：洪武十九至二十年（1386—1387）。" -- 238
}, { -- 240
	id = "hearth", -- 241
	indexZh = "其二", -- 242
	title = "井边烟火", -- 243
	subtitle = "浙东宁村所 · 十字街、古井与军户日常", -- 244
	paragraphs = {"浙东宁村所旧志里，记着十字街、老古井、兵房、水门与环城护城河，也记着一代代军户在墙内安家落户、垦田补网、白日晒网补桶、入夜登城望海的寻常日月。", "风浪与兵火起落有时，留在地名与残碑里的，往往是一口打水的井、一只补过箍的红绳木桶、一辆系着旧红布的木车，以及一件灯下还没缝完的粗布衣。"}, -- 245
	footnote = "本作人物周戍与小满为虚构军户兄妹，借海防器物与生活细部起兴，并非复原某一特定史事战例。" -- 249
}, { -- 251
	id = "lanterns", -- 252
	indexZh = "其三", -- 253
	title = "长灯不绝", -- 254
	subtitle = "温州汤和信俗 · 国家级非物质文化遗产", -- 255
	paragraphs = {"至嘉靖年间，沿海乡民已为汤和立庙奉祀；地方记述称宁村汤和庙始建于嘉靖七年（1528 年）。数百年来，祭祀、巡游、拦街福与拼字龙灯在龙湾一带代代相传。", "2008 年，「民间信俗（汤和信俗）」列入第二批国家级非物质文化遗产代表性项目名录（编号 X-85）。至今逢年过节，长龙在夜色里蜿蜒成「天下太平」四字——千灯照见的，仍是海边人家对一夜安稳最朴素的盼望。"}, -- 256
	footnote = "愿每一扇向西敞开的窗台，都能等到归来的人。" -- 260
}} -- 260
function ____exports.dialogueById(id) -- 264
	return ____exports.SCRIPT_DIALOGUES[id] -- 265
end -- 264
return ____exports -- 264
