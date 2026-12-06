/**
 * 《向西守望》全篇对白真源（D01–D65 + 因果停步锚点 + 双线情绪递进）、无声方向字幕与片尾史话三卡。
 *
 * 叙事统一口径（方案 A · 红布荷包与军户铜腰牌重构版）：
 * - 周戍与小满为亲兄妹（父亲曾随信国公汤和筑宁村所城，领宁村所军户铜腰牌；周戍入海防戍军）；
 * - 三大具象锚点首尾贯通：① 母亲旧红布荷包（内藏「宁村所·周」父辈铜腰牌与托孤短笺）、② 两下轻敲暗号、③ 数到二十与西窗留灯；
 * - 关键因果停步对话（interactiveDialogue）允许玩家手动按 E / 左键 / 空格逐句读清，交代清楚「为什么带你走、去哪、给什么、怎么用、接下来干什么」；
 * - 全部对白按 tier 区分 A 级肖像演出（cinematic）与 B 级头顶跟随气泡（bark），与顶部操作指引严格分道；
 * - 静音游玩同步提供克制方括号声效字幕（[两下轻敲]、[门内回叩]、[砖地脆响] 等）。
 */

export type SpeakerId =
    | "zhoushu"
    | "xiaoman"
    | "father"
    | "mother"
    | "raider"
    | "scavenger"
    | "guard"
    | "narrator";

export type DialogueTier = "cinematic" | "bark";

export interface ScriptDialogueLine {
    id: string;
    who: string;
    speaker?: SpeakerId;
    tier?: DialogueTier;
    text: string;
    duration: number;
    urgent?: boolean;
    /** 已有完整人声配音（TTS/干声），不叠加开口提示音 */
    voiced?: boolean;
}

export function speakerIdOf(line: ScriptDialogueLine): SpeakerId {
    if (line.speaker !== undefined) {
        return line.speaker;
    }
    if (line.who === "周戍") return "zhoushu";
    if (line.who === "小满") return "xiaoman";
    if (line.who === "父亲") return "father";
    if (line.who === "母亲") return "mother";
    if (line.who === "袭城者") return "raider";
    if (line.who === "拾荒者") return "scavenger";
    if (line.who === "守卒") return "guard";
    return "narrator";
}

export function dialogueTierOf(line: ScriptDialogueLine): DialogueTier {
    return line.tier ?? "bark";
}

export interface HistoryCardSpec {
    id: string;
    indexZh: string;
    title: string;
    subtitle: string;
    paragraphs: string[];
    footnote: string;
}

/** 红布荷包内折纸托孤短笺原词（P03 展开特写、T3 值夜室交物与片尾登记簿可辨读） */
export const NEEDLE_NOTE_LINES = [
    "宁村所周氏女小满，托北塔收留。",
    "兄 周戍",
];
export const TOKEN_NOTE_LINES = NEEDLE_NOTE_LINES;

/** 安全停步因果对话序列（序章精简为柜前核心 2 句，其余自然拆为门槛与石牌楼的非阻塞行进对白） */
export const INTERACTIVE_STORY_SEQUENCES: Record<string, readonly string[]> = {
    prologue_brief: ["PB01", "PB02"],
    gate_pre_hold: ["GATE_PRE_01", "GATE_PRE_02"],
    north_bench_rest: ["BENCH_TALK_01", "BENCH_TALK_02", "BENCH_TALK_03"],
};

/** 序章非阻塞行进对话序列：经过周家门槛 / 石牌楼时边走边说，不再站桩打断节奏。 */
export const WALK_STORY_SEQUENCES: Record<string, readonly string[]> = {
    threshold_walk: ["PROLOGUE_WALK_01", "PROLOGUE_WALK_02"],
    archway_walk: ["ARCHWAY_WALK_01", "ARCHWAY_WALK_02"],
};

/** 现代纪念展厅古今海防对比铭牌规格（明洪武宁村所防倭 → 近代浙东海防抗战 → 向西守望不绝）。 */
export interface MuseumPlaqueSpec {
    readonly id: string;
    readonly dialogueId: string;
    readonly x: number;
    readonly era: string;
    readonly title: string;
    readonly text: string;
}

export const MUSEUM_PLAQUES: readonly MuseumPlaqueSpec[] = [
    {
        id: "plaque_ming_ningcun",
        dialogueId: "MUSEUM_PLAQUE_01",
        x: 380,
        era: "明洪武十九年 · 1386",
        title: "宁村所防倭旧城",
        text: "洪武十九年，信国公汤和奉诏经略浙东，于温州海畔筑宁村所城、置烽台望塔、分军户世守。石城迎潮，铜腰牌系户，护的是墙内寻常灶火。",
    },
    {
        id: "plaque_modern_coast",
        dialogueId: "MUSEUM_PLAQUE_02",
        x: 640,
        era: "近代浙东海防 · 抗战守土",
        title: "浙东海防抗战遗痕",
        text: "五百余载后烽烟再起东海，近代浙东军民仍依古城旧垒与海防高地筑壕拒敌、血肉守土——明初石城砖痕与近代海防弹迹，在展柜冷光下彼此重叠。",
    },
    {
        id: "plaque_west_watch",
        dialogueId: "MUSEUM_PLAQUE_03",
        x: 980,
        era: "古今相望 · 山河安然",
        title: "向西守望不绝",
        text: "玻璃柜中并置着一截浅麻斜补丁残袖、母亲红布荷包残角与半枚「宁村所·周」军户铜腰牌。古今易代，山河安然；向西敞开的那盏长灯，至今仍替归途亮着。",
    },
];

/** 全篇定稿对白表（D01–D65 + 因果停步锚点 + 双线情绪递进） */
export const SCRIPT_DIALOGUES: Record<string, ScriptDialogueLine> = {
    // ── P0 家门（开篇唤醒与逃柜：与 father_wake.ogg 及父亲撑床沿画面严格同轨） ──
    D30: { id: "D30", who: "父亲", speaker: "father", tier: "cinematic", text: "小满，快醒醒！别点灯，倭寇破城了！", duration: 2.0, urgent: true, voiced: true },
    D31: { id: "D31", who: "母亲", speaker: "mother", tier: "cinematic", text: "我把门顶上！小满——快从后屋躲进柜子里！", duration: 2.0, urgent: true },
    D32: { id: "D32", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "爹？娘？外头起火了……", duration: 1.5 },
    D33: { id: "D33", who: "袭城者", speaker: "raider", tier: "cinematic", text: "撞开门！里头还有喘气的，搜干净！", duration: 2.2, urgent: true },
    D34: { id: "D34", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "……娘，我藏好了。", duration: 1.6 },

    // ── P1 柜外轻敲（正式确立「敲两下，是哥」暗号与亲哥归来身份） ──
    D35: { id: "D35", who: "周戍", speaker: "zhoushu", tier: "bark", text: "小满？敲两下，是哥。我从兵房杀回来了，快出来。", duration: 2.8 },
    D36: { id: "D36", who: "小满", speaker: "xiaoman", tier: "bark", text: "……哥！真的是你！", duration: 1.8 },

    // ── 锚点 1：周家后屋柜前核心 2 句（简练有张力；其余拆入周家门槛/石牌楼的非阻塞行进对白） ──
    PB01: { id: "PB01", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "哥，外头起火了……爹娘还在前屋顶着门，咱们不去叫他们么？", duration: 3.2 },
    PB02: { id: "PB02", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "前屋已经被撞开了，爹娘拼命挡门就是把活路留给你。贴身揣好娘的红布荷包——里头有爹的「宁村所·周」铜腰牌和托孤短笺，跟紧哥出院门去北塔！", duration: 4.2 },
    // 兼容旧 ID，同时降级为轻量 bark 避免误阻塞
    PB03: { id: "PB03", who: "周戍", speaker: "zhoushu", tier: "bark", text: "听哥说：咱们出院门后穿过集市和军粮棚，去北城门出城，上北山找北塔。当年跟爹一起筑城的老守卒守在塔里，进了北塔就安全了。", duration: 4.0 },
    PB04: { id: "PB04", who: "周戍", speaker: "zhoushu", tier: "bark", text: "这个娘缝的旧红布荷包你贴身揣好——里头是爹当年领的「宁村所·周」铜腰牌，还有我提前写好的托孤短笺。", duration: 3.8 },
    PB05: { id: "PB05", who: "周戍", speaker: "zhoushu", tier: "bark", text: "城里乱兵多，万一走散别慌：抬头顺着北山那盏亮灯走。到了北塔门下轻敲两下，把铜腰牌和托孤短笺递进去，老守卒见牌认姓，定会开门收留你。", duration: 4.4 },
    PB06: { id: "PB06", who: "周戍", speaker: "zhoushu", tier: "bark", text: "待会儿紧跟哥的脚后跟，听见火铳响就躲在摊子、粮袋后头别露头；要是吓得腿软，哥敲两下木板，你就抬头看哥。", duration: 4.0 },

    // ── 非阻塞行进对白：周家门槛（x≈560）与石牌楼（x≈2780） ──
    PROLOGUE_WALK_01: { id: "PROLOGUE_WALK_01", who: "周戍", speaker: "zhoushu", tier: "bark", text: "听好：穿出集市和军粮棚，从北城门上北山找北塔。当年随爹筑城的老守卒守在塔里。", duration: 3.4 },
    PROLOGUE_WALK_02: { id: "PROLOGUE_WALK_02", who: "周戍", speaker: "zhoushu", tier: "bark", text: "听见火铳响就贴紧摊柜粮袋；要是怕得挪不动脚，哥敲两下木板，你就抬头瞧着哥。", duration: 3.4 },
    ARCHWAY_WALK_01: { id: "ARCHWAY_WALK_01", who: "周戍", speaker: "zhoushu", tier: "bark", text: "过了石牌楼就是候检院和军粮棚。万一乱兵把咱冲散，别慌——抬头顺着北山那盏亮灯走。", duration: 3.6 },
    ARCHWAY_WALK_02: { id: "ARCHWAY_WALK_02", who: "周戍", speaker: "zhoushu", tier: "bark", text: "到了北塔门下轻敲两下，把红布荷包里的「宁村所·周」铜腰牌与托孤短笺递进去，守卒见牌认姓，必会收留你。", duration: 4.0 },

    // ── P2 侧灶间（P03 特写递荷包与腰牌 + 兼容旧回放节拍） ──
    D01: { id: "D01", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "是我，别怕。这母亲缝的红布荷包里是「宁村所·周」铜腰牌和托孤短笺，贴身揣好。", duration: 3.0 },
    D02: { id: "D02", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，爹娘还在前屋……你不走么？", duration: 2.2 },
    D03: { id: "D03", who: "周戍", speaker: "zhoushu", tier: "bark", text: "前屋回不去了，我只有你了。跟紧哥，咱们穿集市出北城门去北塔。", duration: 2.8 },
    D37: { id: "D37", who: "小满", speaker: "xiaoman", tier: "bark", text: "方才娘顶着门，叫我躲进后屋。", duration: 2.2 },
    D38: { id: "D38", who: "周戍", speaker: "zhoushu", tier: "bark", text: "她护得对。先跟哥活下去。", duration: 2.0 },
    D57: { id: "D57", who: "小满", speaker: "xiaoman", tier: "bark", text: "爹说过，这宁村城墙是汤公带百姓筑的。", duration: 2.6 },
    D58: { id: "D58", who: "周戍", speaker: "zhoushu", tier: "bark", text: "墙是石头垒的，危急时候还得靠人守。", duration: 2.4 },

    // ── P3 井庭（井边红绳木桶 + 跨出院门望见集市与城墙） ──
    D21: { id: "D21", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "……这是娘打水用的红绳木桶，早起才补的箍。", duration: 2.8 },
    D22: { id: "D22", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "认得。娘系桶一直用红绳……收好心神，咱先出城。", duration: 2.6 },
    D39: { id: "D39", who: "周戍", speaker: "zhoushu", tier: "bark", text: "别回头，哥在门口等你。", duration: 2.2 },
    CITY_OUT_01: { id: "CITY_OUT_01", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，集市全烧乱了……你看前头，北城门就在那头！", duration: 3.0 },

    // ── S1 十字街 · 集市（对峙、血迹与两下轻敲安抚） ──
    D23: { id: "D23", who: "袭城者", speaker: "raider", tier: "bark", text: "外城都砸开了，剩你一个戍卒，还守着街口做甚？", duration: 2.8, urgent: true },
    D24: { id: "D24", who: "周戍", speaker: "zhoushu", tier: "bark", text: "里头还有人没撤出去！", duration: 2.2 },
    D40: { id: "D40", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，你手上有血……", duration: 2.2 },
    D41: { id: "D41", who: "周戍", speaker: "zhoushu", tier: "bark", text: "不是我的。别怕，前头穿过布行和牌楼就是检查站。", duration: 2.6 },
    D04: { id: "D04", who: "周戍", speaker: "zhoushu", tier: "bark", text: "咚、咚——瞧着哥，没事了，跟上。", duration: 2.2 },

    // ── S2 布行与外檐 ──
    D05: { id: "D05", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，布行墙上那块实木窗板好像能放下来挡枪！", duration: 2.6 },
    D42: { id: "D42", who: "周戍", speaker: "zhoushu", tier: "bark", text: "板子落稳了。别听外头，紧跟我穿过前头牌楼。", duration: 2.4 },

    // ── S3 牌楼后巷 ──
    D06: { id: "D06", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，我跟上了，没落下！", duration: 2.0 },

    // ── C1 候检院 ──
    C1A: { id: "C1A", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，候检院这扇侧门被横闩锁死了……", duration: 2.4 },
    C1B: { id: "C1B", who: "周戍", speaker: "zhoushu", tier: "bark", text: "别慌，横闩在门背。你先待栏后，哥绕过去掀开。", duration: 2.8 },
    C1C: { id: "C1C", who: "周戍", speaker: "zhoushu", tier: "bark", text: "闩开了！紧跟我进军粮棚，穿过去就是北城门。", duration: 2.4 },

    // ── C2 军粮棚 ──
    D07: { id: "D07", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥你看，地上石槽磨亮了——把红布板车推到槽底就能翘起门闩！", duration: 3.0 },
    D43: { id: "D43", who: "周戍", speaker: "zhoushu", tier: "bark", text: "抓紧我衣角，车轮响也别松手。", duration: 2.4 },
    D08: { id: "D08", who: "周戍", speaker: "zhoushu", tier: "bark", text: "眼尖！车轮落窝，推开门就是出城的北城门了！", duration: 2.6 },

    // ── 锚点 3：北城门绞盘房战前交代（阐明 35 秒守点与生死分叉因果） ──
    GATE_PRE_01: { id: "GATE_PRE_01", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "这就是北城门了。铁闸太沉，绞盘得转够三十五秒才能升到够人钻过去；而且落闩的机关在城里头。", duration: 3.8 },
    GATE_PRE_02: { id: "GATE_PRE_02", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "你躲去门洞大柱后头别探头。哥在这儿挡住三波追兵——要是撑住八成体力没受重伤，门一开我跟你一块儿冲出去；要是伤太重冲不出来，我留在里头落闩，你千万别回头！", duration: 4.4 },

    // ── G1 绞盘房（自然落稳「汤公筑城/爹修绞盘」文化伏笔） ──
    D09: { id: "D09", who: "周戍", speaker: "zhoushu", tier: "bark", text: "站那根大柱后头去，门响了也先别探头。", duration: 2.6 },
    D44: { id: "D44", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，门开了你先走。", duration: 2.0 },
    D45: { id: "D45", who: "周戍", speaker: "zhoushu", tier: "bark", text: "落闩的机关在门里头，得有人留着！快到门边来！", duration: 2.4 },
    D59: { id: "D59", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，这老绞盘是当年爹跟着汤公修的那座吧？", duration: 2.4 },
    D60: { id: "D60", who: "周戍", speaker: "zhoushu", tier: "bark", text: "嗯，汤公筑城就是为了护人。你躲柱后，哥替你起闸！", duration: 2.6 },

    // ── G2 守点受创预警（血量跌破 80% 时自然预告双线分岔因果 + 门洞小满惊慌回应） ──
    GATE_WOUND: { id: "GATE_WOUND", who: "周戍", speaker: "zhoushu", tier: "bark", text: "嘶……腿挨了一铳，待会儿怕是冲不出门了……", duration: 2.8, urgent: true },
    GATE_WOUND_XM: { id: "GATE_WOUND_XM", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥！你腿流血了——别守了，快过来！", duration: 2.4, urgent: true },
    GATE_WOUND_ZS: { id: "GATE_WOUND_ZS", who: "周戍", speaker: "zhoushu", tier: "bark", text: "别探头！躲柱后，再撑几息！", duration: 2.2, urgent: true },

    // ── G3 城门洞（因果顺畅：残血线点破伤势拉扯，P05 交付「数到二十」与「敲两下递腰牌字条」） ──
    D10: { id: "D10", who: "小满", speaker: "xiaoman", tier: "bark", text: "门升起来了！哥，你也一块儿出来呀！", duration: 2.2 },
    GATE_SEND_CHILD_XM: { id: "GATE_SEND_CHILD_XM", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥你腿上流了好多血，我扶你一块儿走！", duration: 2.4, urgent: true },
    GATE_SEND_CHILD_ZS: { id: "GATE_SEND_CHILD_ZS", who: "周戍", speaker: "zhoushu", tier: "bark", text: "城里守不住了，门栓得有人在里头落……小满，听哥一回，先出去！", duration: 2.8, urgent: true },
    D11: { id: "D11", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "门栓在里头，得有人落。小满，慢慢数到二十。哥要是还没出来，你就往北塔走。", duration: 4.2, voiced: true },
    D25: { id: "D25", who: "小满", speaker: "xiaoman", tier: "bark", text: "……要是中间数岔了呢？", duration: 2.2 },
    D26: { id: "D26", who: "周戍", speaker: "zhoushu", tier: "bark", text: "顺着往下数，不许重头来。", duration: 2.4 },
    D12: { id: "D12", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "到了北塔敲两下门，把红布荷包里的铜腰牌和托孤短笺递进去，守卒会收留你。", duration: 3.0 },
    D46: { id: "D46", who: "小满", speaker: "xiaoman", tier: "bark", text: "那你快点出来。", duration: 2.0 },
    D47: { id: "D47", who: "周戍", speaker: "zhoushu", tier: "bark", text: "你数慢一点。", duration: 2.0 },
    D61: { id: "D61", who: "小满", speaker: "xiaoman", tier: "bark", text: "汤公把城筑得这么牢……", duration: 2.4 },
    D62: { id: "D62", who: "周戍", speaker: "zhoushu", tier: "bark", text: "他筑的是墙，哥守的是你。", duration: 2.6 },

    // ── G4 外壕风台（双出口） ──
    D13: { id: "D13", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "……二十了。哥只是腿疼走得慢，我攥着腰牌先去北塔等你。", duration: 3.4 },
    D48: { id: "D48", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "小满——别数了，哥冲出来了！", duration: 2.2 },
    D49: { id: "D49", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "哥！", duration: 1.6 },
    D50: { id: "D50", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "抓紧我，咱们一起往北塔走。", duration: 2.4 },
    D51: { id: "D51", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，你的手一直在抖。", duration: 2.0 },
    D52: { id: "D52", who: "周戍", speaker: "zhoushu", tier: "bark", text: "留着路上再抖。抱紧领口，别松手。", duration: 2.4 },

    // ── G06 城外兄妹同行（启程与石阶背负自然过渡） ──
    G06A: { id: "G06A", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，北塔离城门还远么？", duration: 2.2 },
    G06B: { id: "G06B", who: "周戍", speaker: "zhoushu", tier: "bark", text: "你看山头那盏灯，还亮着。翻过前头残坊和山坡就到了。", duration: 2.8 },
    G06C: { id: "G06C", who: "周戍", speaker: "zhoushu", tier: "bark", text: "脚跑肿了吧？上来，哥背你翻过前头石阶。", duration: 2.6 },

    // ── 锚点 4B：男主线半山避风工棚歇息交心（手动翻页，承接改制武器） ──
    BENCH_TALK_01: { id: "BENCH_TALK_01", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "先在干草席上歇口气，这半山棚挡风。哥拿沿途拾的松木和铜铃去工台改改火铳，前头翻过峭壁就是北塔了。", duration: 4.0 },
    BENCH_TALK_02: { id: "BENCH_TALK_02", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "哥，我怀里一直紧紧揣着娘的红布荷包、爹的铜腰牌和你的托孤短笺……幸好你在城门冲出来了，没丢下我一个人。", duration: 3.8 },
    BENCH_TALK_03: { id: "BENCH_TALK_03", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "答应过带你活出去，哥说话算话。你在这儿烤暖手，等哥修好家伙试过枪，马上背你走完最后一段。", duration: 4.0 },

    // ── V1/V3 废弃村庄与排水暗渠（护粮流民动机、桌下恐惧喊哥、暗渠隔栅打听与情绪激动） ──
    V1_SCAV: { id: "V1_SCAV", who: "拾荒者", speaker: "scavenger", tier: "bark", text: "谁在废院里乱翻？城破了，这院里的存粮归我！", duration: 2.8, urgent: true },
    V2_UNDERTABLE: { id: "V2_UNDERTABLE", who: "小满", speaker: "xiaoman", tier: "bark", text: "咚、咚……哥说敲两下就不怕了……哥你快点来啊，我好怕……", duration: 3.2 },
    D27: { id: "D27", who: "拾荒者", speaker: "scavenger", tier: "cinematic", text: "沟底下藏了个娃娃？方才是你摔的瓦罐？", duration: 2.6 },
    D28: { id: "D28", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "大叔……你见着我哥么？守城的，穿着青布号衣。", duration: 2.8 },
    D29: { id: "D29", who: "拾荒者", speaker: "scavenger", tier: "cinematic", text: "没见着。我躲进村那会儿，这儿灶早就凉透了……快走吧。", duration: 3.0 },
    V3_DENIAL: { id: "V3_DENIAL", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "不可能！我哥只是腿伤了走得慢……他不会出事的对不对？！", duration: 3.4, urgent: true },

    // ── T2 / T3 北塔门廊与值夜室（收束敲两下、宁村所周氏铜腰牌认亲、汤公旧部与西窗留灯） ──
    D14: { id: "D14", who: "守卒", speaker: "guard", tier: "bark", text: "外头何人？", duration: 1.8 },
    D15: { id: "D15", who: "小满", speaker: "xiaoman", tier: "bark", text: "我……宁村城里出来的，哥教我敲两下门。", duration: 2.2 },
    D16: { id: "D16", who: "守卒", speaker: "guard", tier: "bark", text: "孩子，叫什么名？", duration: 1.6 },
    D17: { id: "D17", who: "小满", speaker: "xiaoman", tier: "bark", text: "小满。这是哥托我递来的母亲红布荷包——里头有爹的「宁村所·周」铜腰牌和托孤短笺。", duration: 2.8 },
    D63: { id: "D63", who: "守卒", speaker: "guard", tier: "bark", text: "「宁村所·周」的旧铜牌！你是当年跟着信国公汤和筑城的周家娃？", duration: 2.8 },
    D64: { id: "D64", who: "小满", speaker: "xiaoman", tier: "bark", text: "嗯，我爹给汤公搬过城墙石头。", duration: 2.0 },
    D18: { id: "D18", who: "守卒", speaker: "guard", tier: "cinematic", text: "托孤短笺上写着周戍——送你出城那人呢？", duration: 2.4 },
    D19: { id: "D19", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "哥腿伤了，还在城门那头落闩……我数得很慢了，数到二十，门里头就没声了……他会不会回不来了？", duration: 3.6 },
    D53: { id: "D53", who: "守卒", speaker: "guard", tier: "bark", text: "门外还有一位守城军爷？", duration: 1.8 },
    D54: { id: "D54", who: "小满", speaker: "xiaoman", tier: "bark", text: "是我哥周戍。城门是他放下的。", duration: 2.2 },
    D20: { id: "D20", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "朝西那盏灯，能留着吗？", duration: 3.0, voiced: true },
    D55: { id: "D55", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "哥，西窗上那盏灯还亮着。", duration: 2.4 },
    D56: { id: "D56", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "亮着。只要一路朝它走，就找得见。", duration: 2.6 },
    D65: { id: "D65", who: "守卒", speaker: "guard", tier: "cinematic", text: "当年汤公花甲之年还来海边筑城，守的就是墙里百姓。你们安歇吧，灯我替你们看着。", duration: 3.8 },

    // ── 男主护送线后半段（背上耳语、取材与工台试射） ──
    E1A: { id: "E1A", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥的背好热。火铳响的时候，我把脸埋进去就不怕了。", duration: 2.8 },
    E1B: { id: "E1B", who: "周戍", speaker: "zhoushu", tier: "bark", text: "抱紧领口。冲过前头残坊就离城远了。", duration: 2.6 },
    E2A: { id: "E2A", who: "小满", speaker: "xiaoman", tier: "bark", text: "路边梁上挂着铜铃和松木料，刚好能拿去修家伙。", duration: 2.6 },
    E2B: { id: "E2B", who: "周戍", speaker: "zhoushu", tier: "bark", text: "哥顺手收着。到半山工台，把火铳再改稳些。", duration: 2.6 },
    E3A: { id: "E3A", who: "周戍", speaker: "zhoushu", tier: "bark", text: "先在干草席上歇会儿，风灯暖着，哥去工台改铳。", duration: 2.6 },
    E3B: { id: "E3B", who: "小满", speaker: "xiaoman", tier: "bark", text: "我不累。哥，你手上有伤，慢些修。", duration: 2.4 },
    E3C: { id: "E3C", who: "小满", speaker: "xiaoman", tier: "bark", text: "铜铃铳响得好清亮！这回隔着远也能把追兵引开。", duration: 2.6 },
    E3C_LANTERN: { id: "E3C_LANTERN", who: "小满", speaker: "xiaoman", tier: "bark", text: "引路灯铳照得好亮！前头山道一眼就看清了。", duration: 2.6 },
    E4A: { id: "E4A", who: "小满", speaker: "xiaoman", tier: "bark", text: "山风好大……哥，北塔的屋檐我都看清楚了！", duration: 2.6 },
    E4B: { id: "E4B", who: "周戍", speaker: "zhoushu", tier: "bark", text: "快翻过这道窄崖了！抓牢，哥带你冲过去。", duration: 2.6 },
    E5A: { id: "E5A", who: "小满", speaker: "xiaoman", tier: "bark", text: "哥，天边泛白了——北塔的灯真的还亮着！", duration: 2.8 },
    E5B: { id: "E5B", who: "周戍", speaker: "zhoushu", tier: "bark", text: "亮着。穿过这道坡，咱们就能敲门了。", duration: 2.6 },

    // ── 女主单人线独行心境递进（城外焦灼 → 红布刺痛 → 寒风盼归 → 密林孤惧失控 → 溪湾含泪留灯） ──
    O1_GATE_SILENT: { id: "O1_GATE_SILENT", who: "小满", speaker: "xiaoman", tier: "bark", text: "城门里没声儿了……红布荷包和爹的腰牌还在怀里，哥一定只是腿疼走得慢。", duration: 3.4 },
    O2_RED_CLOTH: { id: "O2_RED_CLOTH", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "这块红布……跟荷包和哥袖口那道线一样。以前拉车，我都抓着哥衣角。", duration: 3.2 },
    O3_WIND: { id: "O3_WIND", who: "小满", speaker: "xiaoman", tier: "bark", text: "风好冷……哥怎么还没追上来？抬头看着北塔那盏灯，千万别走丢……", duration: 3.6 },
    F2_LONELY: { id: "F2_LONELY", who: "小满", speaker: "xiaoman", tier: "cinematic", text: "哥……你到底在哪儿啊？脚好疼，我走不动了……你是不是出事了……", duration: 3.6, urgent: true },
    F4_CREEK: { id: "F4_CREEK", who: "小满", speaker: "xiaoman", tier: "bark", text: "水里的灯晃了一下，和山坡上北塔的是同一盏……哥，你千万别出事，我这就去给你留灯。", duration: 3.8 },

    // ── 可选环境发现（静谧 A 级见闻卡，全部六处已接入世界星芒引导） ──
    OPT_PINWHEEL: { id: "OPT_PINWHEEL", who: "", speaker: "narrator", tier: "cinematic", text: "缺了一角的纸风车在墙影里旋成完整一圈，她伸指虚追半下，又快步跟回兄长身侧。", duration: 3.4 },
    OPT_SHADOWDISC: { id: "OPT_SHADOWDISC", who: "", speaker: "narrator", tier: "cinematic", text: "影戏盘轻轻一转，墙上原本错开的两道人影缓缓合到了一处，并肩而立。", duration: 3.4 },
    OPT_SHELL: { id: "OPT_SHELL", who: "", speaker: "narrator", tier: "cinematic", text: "盐棚檐角的贝壳风铃随海风轻碰出两声脆响，像极了兄长教过的两下暗号。", duration: 3.4 },
    OPT_NEEDLEBOX: { id: "OPT_NEEDLEBOX", who: "", speaker: "narrator", tier: "cinematic", text: "织房半开的窗台下放着旧针线匣，油灯微火静静照着半匹没来得及织完的麻布。", duration: 3.4 },
    OPT_HOLLOW: { id: "OPT_HOLLOW", who: "", speaker: "narrator", tier: "cinematic", text: "拨开老松树洞口的干叶，里头安稳蜷着几枚干松果，山风在这里轻了一半。", duration: 3.2 },
    OPT_LANTERN: { id: "OPT_LANTERN", who: "", speaker: "narrator", tier: "cinematic", text: "扶正被晓风吹斜的旧风灯，灯焰稳了下来，她拢手在灯罩边暖了一瞬。", duration: 3.2 },

    // ── 现代纪念展厅古今海防对比铭牌与西窗台词（明洪武宁村所防倭 → 近代浙东海防抗战 → 向西守望不绝） ──
    MUSEUM_PLAQUE_01: { id: "MUSEUM_PLAQUE_01", who: "展厅铭牌 · 洪武海防", speaker: "narrator", tier: "cinematic", text: "明洪武十九年（1386），信国公汤和于温州海畔筑宁村所城，置烽台望塔、分军户世守。石城迎潮，铜腰牌系户，护的是墙内寻常灶火。", duration: 4.4 },
    MUSEUM_PLAQUE_02: { id: "MUSEUM_PLAQUE_02", who: "展厅铭牌 · 近代抗战", speaker: "narrator", tier: "cinematic", text: "五百余载后烽烟再起东海，近代浙东军民仍依古城旧垒与海防高地筑壕拒敌、血肉守土——旧城砖痕与近代海防弹迹，在展柜冷光下彼此重叠。", duration: 4.6 },
    MUSEUM_PLAQUE_03: { id: "MUSEUM_PLAQUE_03", who: "展厅铭牌 · 向西守望", speaker: "narrator", tier: "cinematic", text: "展柜中并置着浅麻补线残袖、母亲红布荷包残角与半枚「宁村所·周」铜腰牌。古今易代，山河安然；向西敞开的长灯，至今仍替归途亮着。", duration: 4.6 },
    MUSEUM_DAWN: { id: "MUSEUM_DAWN", who: "周戍", speaker: "zhoushu", tier: "cinematic", text: "小满，外头天亮了。", duration: 3.0 },
};

/** 静音游玩方向性声效字幕（与实体动作/材质反馈互证） */
export const MUTE_SFX_CAPTIONS: Record<string, string> = {
    knockTwo: "[两下轻敲]",
    knockReply: "[门内回叩]",
    brickClink: "[砖地脆响]",
    basinRing: "[铁盆余响]",
    twigSnap: "[枯枝脆响]",
    cartDock: "[车轮落窝]",
    boardDrop: "[窗板闷震]",
    latchOpen: "[横闩脱开]",
    behindGateLock: "[门内落闩沉响]",
    behindGateShot: "[门内闷沉铳声]",
    behindGateThud: "[门板重撞后骤寂]",
};

/** 片尾三张可选史话卡片（与 docs/向西守望-剧情与剧本.md 严格一致） */
export const HISTORY_CARDS: HistoryCardSpec[] = [
    {
        id: "fortress",
        indexZh: "其一",
        title: "海隅筑城",
        subtitle: "洪武海防 · 宁村所与信国公汤和",
        paragraphs: [
            "洪武年间，信国公汤和（1326—1395）以花甲之年奉诏经略东南海防。据《明史》载，他偕熟谙海事的方鸣谦勘察形胜，沿海筑卫所城五十有九、选兵戍守、立烽台候望，使戍卒长驻海滨。",
            "浙东温州海畔的宁村所便是其中一座。城外是他勘定的潮汐形胜，门里住的是奉诏安顿下的军户人家——一块块军户腰牌与石头城墙落在潮声里，守的是江海，也护着墙内一户户寻常灶火。",
        ],
        footnote: "正史依据：《明史》卷一百二十六《汤和传》；地方建置记述：洪武十九至二十年（1386—1387）。",
    },
    {
        id: "hearth",
        indexZh: "其二",
        title: "井边烟火",
        subtitle: "浙东宁村所 · 十字街、古井与军户日常",
        paragraphs: [
            "浙东宁村所旧志里，记着十字街、老古井、兵房、水门与环城护城河，也记着一代代军户在墙内安家落户、垦田补网、白日晒网补桶、入夜登城望海的寻常日月。",
            "风浪与兵火起落有时，留在地名与残碑里的，往往是一口打水的井、一只补过箍的红绳木桶、一辆系着旧红布的木车，以及一只缝着浅麻线的旧红布荷包。",
        ],
        footnote: "本作人物周戍与小满为虚构军户兄妹，借海防器物与生活细部起兴，并非复原某一特定史事战例。",
    },
    {
        id: "lanterns",
        indexZh: "其三",
        title: "长灯不绝",
        subtitle: "温州汤和信俗 · 国家级非物质文化遗产",
        paragraphs: [
            "至嘉靖年间，沿海乡民已为汤和立庙奉祀；地方记述称宁村汤和庙始建于嘉靖七年（1528 年）。数百年来，祭祀、巡游、拦街福与拼字龙灯在龙湾一带代代相传。",
            "2008 年，「民间信俗（汤和信俗）」列入第二批国家级非物质文化遗产代表性项目名录（编号 X-85）。至今逢年过节，长龙在夜色里蜿蜒成「天下太平」四字——千灯照见的，仍是海边人家对一夜安稳最朴素的盼望。",
        ],
        footnote: "愿每一扇向西敞开的窗台，都能等到归来的人。",
    },
];

export function dialogueById(id: string): ScriptDialogueLine | undefined {
    return SCRIPT_DIALOGUES[id];
}
