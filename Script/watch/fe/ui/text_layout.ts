/**
 * 对白排版核心（纯逻辑，不 import Dora/UI，便于验收脚本与 Node 静态测试复用）：
 * - 字宽：CJK/全角按实测 1.0em，ASCII 用 LXGW Neo ZhiSong 的 hmtx 实测表；
 *   计入 TextPool.put 的逐字 spacing，并留 1% 全局安全余量；
 * - 遍历：与 menus.ts 的 wrapZh 一致，按 UTF-8 首字节步进（TSTL→Lua 下字符串为字节数组，
 *   s.length 为字节数、s.charCodeAt 为首字节、s.slice 为 string.sub），绝不使用 UTF-16 语义；
 * - 中文避头尾：闭标点/省略号/破折号不落行首，开标点不留行尾，`——`/`……` 不拆；
 * - ASCII 单词优先整词，超长词才硬断；两行时做一次均衡，避免一长一短的孤行；
 * - 折行结果按「文本+字号+行宽+字距」缓存，稳态零重复计算；
 * - A 级对白框 / B 级气泡的几何：单行时与旧版逐像素一致，多行时底边固定、向上生长。
 */

export interface DialogueFont {
    bucket: "md" | "sm" | "xs";
    fontSize: number;
    spacing: number;
    lineStep: number;
    maxLines: number;
}

/** 正文字号候选：21px 优先，只有行数放不下才降档（现有全部台词在 21px 下 ≤2 行）。 */
export const DIALOGUE_FONTS: DialogueFont[] = [
    { bucket: "md", fontSize: 21, spacing: 1.0, lineStep: 28, maxLines: 2 },
    { bucket: "sm", fontSize: 18, spacing: 0.8, lineStep: 24, maxLines: 3 },
    { bucket: "xs", fontSize: 15, spacing: 0.5, lineStep: 20, maxLines: 4 },
];

/** A 级对白框：左侧 24 pad + 52 肖像 + 18 gap。 */
export const PANEL_RESERVED_LEFT = 94;
/** A 级对白框右侧内边距（与旧版一致）。 */
export const PANEL_RIGHT_PAD = 28;
/** 面板最小宽度（与旧版一致）。 */
export const PANEL_MIN_WIDTH = 540;
/** 行宽右侧额外安全余量，防止字宽表/字体回退带来的 1~3px 误差。 */
export const PANEL_LINE_SLACK = 6;

/** 中文排版避头标点：不能出现在行首。 */
export const NO_LINE_START = "。，、；：？！）】》」』”’…—·%";
/** 中文排版避尾标点：不能出现在行尾。（字库缺少对应尖括号字形，不纳入；见 tools/audit-assets.py） */
export const NO_LINE_END = "（【《「『“‘";

/** LXGW Neo ZhiSong ASCII advance（0x20..0x7E，单位 em，来自 TTF hmtx，upem=2048）。 */
const ASCII_ADVANCE: number[] = [
    0.290, 0.282, 0.353, 0.618, 0.618, 0.784, 0.726, 0.212, 0.365, 0.365,
    0.250, 0.678, 0.238, 0.295, 0.238, 0.500, 0.618, 0.618, 0.618, 0.618,
    0.618, 0.618, 0.618, 0.618, 0.618, 0.618, 0.288, 0.288, 0.678, 0.678,
    0.678, 0.504, 0.899, 0.724, 0.709, 0.730, 0.787, 0.699, 0.640, 0.782,
    0.819, 0.379, 0.472, 0.721, 0.607, 0.954, 0.816, 0.801, 0.642, 0.801,
    0.695, 0.614, 0.624, 0.792, 0.718, 0.960, 0.720, 0.685, 0.632, 0.340,
    0.500, 0.340, 0.500, 0.500, 0.500, 0.543, 0.601, 0.535, 0.614, 0.558,
    0.313, 0.551, 0.616, 0.301, 0.304, 0.564, 0.293, 0.897, 0.628, 0.589,
    0.615, 0.598, 0.405, 0.476, 0.332, 0.609, 0.533, 0.780, 0.520, 0.534,
    0.461, 0.339, 0.196, 0.339, 0.600,
];
const ASCII_FIRST = 32;
const WIDTH_SCALE = 1.01;
const CACHE_LIMIT = 512;
const TOKEN_WORD = 0;
const TOKEN_BREAK = 1;
const TOKEN_SPACE = 2;

export interface WrappedText {
    lines: string[];
    widths: number[];
    maxWidth: number;
}

export interface FittedText {
    font: DialogueFont;
    wrapped: WrappedText;
}

interface Token {
    text: string;
    em: number;
    chars: number;
    kind: number;
    noStart: boolean;
    noEnd: boolean;
}

let wrapCache: Record<string, WrappedText> = {};
let wrapCacheCount = 0;

function asciiAdvance(b: number): number {
    const idx = b - ASCII_FIRST;
    if (idx >= 0 && idx < ASCII_ADVANCE.length) {
        return ASCII_ADVANCE[idx];
    }
    return 0.6;
}

/** 单字符 advance（em）。b 为 UTF-8 首字节。 */
function advanceEm(ch: string, b: number): number {
    if (b < 128) {
        return asciiAdvance(b);
    }
    if (ch === "·") {
        return 0.24;
    }
    if (ch === "“" || ch === "”") {
        return 0.52;
    }
    if (ch === "‘" || ch === "’") {
        return 0.32;
    }
    if (b < 224) {
        return 0.62;
    }
    return 1.0;
}

/** 读取 text[i] 处的完整 UTF-8 字符（绝不按字节切字）。 */
function readChar(text: string, i: number): { ch: string; next: number; em: number } {
    const b = text.charCodeAt(i);
    let step = 1;
    if (b >= 240) {
        step = 4;
    } else if (b >= 224) {
        step = 3;
    } else if (b >= 192) {
        step = 2;
    }
    const ch = text.slice(i, i + step);
    return { ch: ch, next: i + step, em: advanceEm(ch, b) };
}

function isAsciiAlnum(b: number): boolean {
    return (b >= 48 && b <= 57) || (b >= 65 && b <= 90) || (b >= 97 && b <= 122);
}

function isAsciiSpace(b: number): boolean {
    return b === 32 || b === 9 || b === 13;
}

function firstCharOf(text: string): string {
    if (text === "") {
        return "";
    }
    return readChar(text, 0).ch;
}

function lastCharOf(text: string): string {
    if (text === "") {
        return "";
    }
    let i = 0;
    let last = "";
    while (i < text.length) {
        const c = readChar(text, i);
        last = c.ch;
        i = c.next;
    }
    return last;
}

function charInSet(ch: string, set: string): boolean {
    return ch !== "" && set.indexOf(ch) >= 0;
}

function tokenNoStart(text: string): boolean {
    return charInSet(firstCharOf(text), NO_LINE_START);
}

function tokenNoEnd(text: string): boolean {
    return charInSet(lastCharOf(text), NO_LINE_END);
}

function makeToken(text: string, em: number, chars: number, kind: number): Token {
    const isWord = kind === TOKEN_WORD;
    return {
        text: text,
        em: em,
        chars: chars,
        kind: kind,
        noStart: isWord ? tokenNoStart(text) : false,
        noEnd: isWord ? tokenNoEnd(text) : false,
    };
}

/** 把段落切成排版 token：ASCII 单词整词、`——`/`……` 成对、其余逐字。 */
function tokenize(text: string, maxWidth: number, fontSize: number, spacing: number): Token[] {
    const out: Token[] = [];
    let i = 0;
    while (i < text.length) {
        const b = text.charCodeAt(i);
        if (b === 10) {
            out.push(makeToken("\n", 0, 0, TOKEN_BREAK));
            i += 1;
            continue;
        }
        if (isAsciiSpace(b)) {
            out.push(makeToken(" ", 0.29, 1, TOKEN_SPACE));
            i += 1;
            continue;
        }
        if (isAsciiAlnum(b)) {
            let j = i;
            let em = 0;
            let count = 0;
            while (j < text.length) {
                const bb = text.charCodeAt(j);
                if (!isAsciiAlnum(bb)) {
                    break;
                }
                em += asciiAdvance(bb);
                count += 1;
                j += 1;
            }
            const wordW = em * fontSize * WIDTH_SCALE + spacing * Math.max(0, count - 1);
            if (count > 1 && wordW > maxWidth * 0.95) {
                let k = i;
                while (k < j) {
                    const c = readChar(text, k);
                    out.push(makeToken(c.ch, c.em, 1, TOKEN_WORD));
                    k = c.next;
                }
            } else {
                out.push(makeToken(text.slice(i, j), em, count, TOKEN_WORD));
            }
            i = j;
            continue;
        }
        const c = readChar(text, i);
        if (c.ch === "—" && c.next < text.length) {
            const n = readChar(text, c.next);
            if (n.ch === "—") {
                out.push(makeToken("——", 2.0, 2, TOKEN_WORD));
                i = n.next;
                continue;
            }
        }
        if (c.ch === "…" && c.next < text.length) {
            const n = readChar(text, c.next);
            if (n.ch === "…") {
                out.push(makeToken("……", 2.0, 2, TOKEN_WORD));
                i = n.next;
                continue;
            }
        }
        out.push(makeToken(c.ch, c.em, 1, TOKEN_WORD));
        i = c.next;
    }
    return out;
}

function tokensWidth(tokens: Token[], fontSize: number, spacing: number): number {
    let em = 0;
    let chars = 0;
    let i = 0;
    for (i = 0; i < tokens.length; i += 1) {
        em += tokens[i].em;
        chars += tokens[i].chars;
    }
    if (chars <= 0) {
        return 0;
    }
    return em * fontSize * WIDTH_SCALE + spacing * (chars - 1);
}

function tokensText(tokens: Token[]): string {
    let s = "";
    let i = 0;
    for (i = 0; i < tokens.length; i += 1) {
        s += tokens[i].text;
    }
    return s;
}

function trimTokensEnd(tokens: Token[]): void {
    while (tokens.length > 0 && tokens[tokens.length - 1].kind === TOKEN_SPACE) {
        tokens.pop();
    }
    while (tokens.length > 0 && tokens[0].kind === TOKEN_SPACE) {
        tokens.shift();
    }
}

function tokenAddWidth(curChars: number, tk: Token, fontSize: number, spacing: number): number {
    const em = tk.em * fontSize * WIDTH_SCALE;
    if (tk.chars <= 0) {
        return em;
    }
    if (curChars > 0) {
        return em + spacing * tk.chars;
    }
    return em + spacing * (tk.chars - 1);
}

/** 贪心折行（含连续避头尾）。 */
function greedyWrap(text: string, maxWidth: number, fontSize: number, spacing: number): { lines: Token[][]; hasExplicitBreak: boolean } {
    const tokens = tokenize(text, maxWidth, fontSize, spacing);
    const lines: Token[][] = [];
    let hasExplicitBreak = false;
    let cur: Token[] = [];
    let curWidth = 0;
    let curChars = 0;
    let i = 0;
    while (i < tokens.length) {
        const tk = tokens[i];
        if (tk.kind === TOKEN_BREAK) {
            hasExplicitBreak = true;
            trimTokensEnd(cur);
            lines.push(cur);
            cur = [];
            curWidth = 0;
            curChars = 0;
            i += 1;
            continue;
        }
        if (tk.kind === TOKEN_SPACE && curChars === 0) {
            i += 1;
            continue;
        }
        const add = tokenAddWidth(curChars, tk, fontSize, spacing);
        if (curChars > 0 && curWidth + add > maxWidth) {
            if (tk.kind === TOKEN_SPACE) {
                trimTokensEnd(cur);
                lines.push(cur);
                cur = [];
                curWidth = 0;
                curChars = 0;
                i += 1;
                continue;
            }
            const carry: Token[] = [];
            while (cur.length > 0 && cur[cur.length - 1].kind === TOKEN_SPACE) {
                cur.pop();
            }
            if (tk.noStart && cur.length >= 2) {
                // 若次行开头为避头标点，连同行尾连续的避头标点与前一个正文 token 一同下移
                while (cur.length >= 2) {
                    const tail = cur[cur.length - 1];
                    if (tail.kind !== TOKEN_WORD) {
                        break;
                    }
                    cur.pop();
                    carry.unshift(tail);
                    if (!tail.noStart) {
                        break;
                    }
                }
            }
            // 下移任意残留在行尾的连续避尾开标点（如「（“）
            while (cur.length >= 2) {
                const prev = cur[cur.length - 1];
                if (prev.kind === TOKEN_WORD && prev.noEnd) {
                    cur.pop();
                    carry.unshift(prev);
                } else {
                    break;
                }
            }
            trimTokensEnd(cur);
            lines.push(cur);
            cur = [];
            curWidth = 0;
            curChars = 0;
            let m = 0;
            for (m = 0; m < carry.length; m += 1) {
                const mv = carry[m];
                curWidth += tokenAddWidth(curChars, mv, fontSize, spacing);
                curChars += mv.chars;
                cur.push(mv);
            }
            curWidth += tokenAddWidth(curChars, tk, fontSize, spacing);
            curChars += tk.chars;
            cur.push(tk);
            i += 1;
            continue;
        }
        cur.push(tk);
        curWidth += add;
        curChars += tk.chars;
        i += 1;
    }
    trimTokensEnd(cur);
    if (cur.length > 0 || lines.length === 0) {
        lines.push(cur);
    }
    return { lines, hasExplicitBreak };
}

/** 两行均衡：把首行末尾的「词 + 其后闭标点」逐步挪到次行行首，直到两行尽量等宽。 */
function balanceTwoLines(line1: Token[], line2: Token[], fontSize: number, spacing: number, maxWidth: number): void {
    let guard = 0;
    while (guard < 24 && line1.length >= 2 && line2.length > 0) {
        const w1 = tokensWidth(line1, fontSize, spacing);
        const w2 = tokensWidth(line2, fontSize, spacing);
        if (w1 - w2 < fontSize * 1.05) {
            break;
        }
        let idx = line1.length - 1;
        while (idx > 0 && line1[idx].kind === TOKEN_SPACE) {
            idx -= 1;
        }
        if (idx <= 0) {
            break;
        }
        // 行尾若是闭标点（。，」……），连同前一个正文 token 一起搬走，避免次行以标点开头
        let start = idx;
        while (start > 0 && line1[start].kind === TOKEN_WORD && line1[start].noStart) {
            start -= 1;
        }
        if (line1[start].kind !== TOKEN_WORD || line1[start].noStart) {
            break;
        }
        let remainWord = false;
        let k = 0;
        for (k = 0; k < start; k += 1) {
            if (line1[k].kind === TOKEN_WORD) {
                remainWord = true;
                break;
            }
        }
        if (!remainWord) {
            break;
        }
        const movedTokens: Token[] = line1.splice(start, line1.length - start);
        if (line1.length > 0 && tokenNoEnd(tokensText(line1))) {
            let m = 0;
            for (m = 0; m < movedTokens.length; m += 1) {
                line1.push(movedTokens[m]);
            }
            break;
        }
        const count = movedTokens.length;
        let j = count - 1;
        for (j = count - 1; j >= 0; j -= 1) {
            line2.unshift(movedTokens[j]);
        }
        const nw1 = tokensWidth(line1, fontSize, spacing);
        const nw2 = tokensWidth(line2, fontSize, spacing);
        const oldMax = w1 > w2 ? w1 : w2;
        const newMax = nw1 > nw2 ? nw1 : nw2;
        if (nw2 > maxWidth || nw1 > maxWidth || newMax >= oldMax) {
            let r = 0;
            for (r = 0; r < count; r += 1) {
                line2.shift();
            }
            for (r = 0; r < count; r += 1) {
                line1.push(movedTokens[r]);
            }
            break;
        }
        guard += 1;
    }
}

function buildWrapped(lines: Token[][], fontSize: number, spacing: number): WrappedText {
    const outLines: string[] = [];
    const widths: number[] = [];
    let maxWidth = 0;
    let i = 0;
    for (i = 0; i < lines.length; i += 1) {
        const tokens = lines[i];
        let hasWord = false;
        let k = 0;
        for (k = 0; k < tokens.length; k += 1) {
            if (tokens[k].kind === TOKEN_WORD) {
                hasWord = true;
                break;
            }
        }
        if (!hasWord) {
            continue;
        }
        trimTokensEnd(tokens);
        const text = tokensText(tokens);
        const width = tokensWidth(tokens, fontSize, spacing);
        outLines.push(text);
        widths.push(width);
        if (width > maxWidth) {
            maxWidth = width;
        }
    }
    if (outLines.length === 0) {
        outLines.push("");
        widths.push(0);
    }
    return { lines: outLines, widths: widths, maxWidth: maxWidth };
}

/** 量一行文本的渲染宽度（含逐字 spacing 与安全系数）。 */
export function measureTextWidth(text: string, fontSize: number, spacing: number): number {
    let i = 0;
    let em = 0;
    let chars = 0;
    while (i < text.length) {
        const b = text.charCodeAt(i);
        if (b === 10) {
            i += 1;
            continue;
        }
        const c = readChar(text, i);
        em += c.em;
        chars += 1;
        i = c.next;
    }
    if (chars <= 0) {
        return 0;
    }
    return em * fontSize * WIDTH_SCALE + spacing * (chars - 1);
}

function wrapTextInternal(
    text: string,
    maxWidth: number,
    fontSize: number,
    spacing: number,
    mode: "b" | "g" | "p",
): WrappedText {
    const key = Math.round(maxWidth) + "|" + fontSize + "|" + spacing + "|" + mode + "|" + text;
    const hit = wrapCache[key];
    if (hit !== undefined) {
        return hit;
    }
    const res = greedyWrap(text, maxWidth, fontSize, spacing);
    const lines = res.lines;
    if (mode === "b" && !res.hasExplicitBreak && lines.length === 2) {
        balanceTwoLines(lines[0], lines[1], fontSize, spacing, maxWidth);
    }
    let wrapped = buildWrapped(lines, fontSize, spacing);
    if (mode === "p" && !res.hasExplicitBreak && wrapped.lines.length === 2) {
        const preferred = preferPunctuationBreak(wrapped.lines, maxWidth, fontSize, spacing);
        if (preferred[0] !== wrapped.lines[0] || preferred[1] !== wrapped.lines[1]) {
            const widths: number[] = [
                measureTextWidth(preferred[0], fontSize, spacing),
                measureTextWidth(preferred[1], fontSize, spacing),
            ];
            wrapped = { lines: preferred, widths: widths, maxWidth: widths[0] > widths[1] ? widths[0] : widths[1] };
        }
    }
    if (wrapCacheCount >= CACHE_LIMIT) {
        wrapCache = {};
        wrapCacheCount = 0;
    }
    wrapCache[key] = wrapped;
    wrapCacheCount += 1;
    return wrapped;
}

/** 按 maxWidth 折行（自动避头尾 + 两行均衡；对白正文用，结果缓存）。 */
export function wrapText(text: string, maxWidth: number, fontSize: number, spacing: number): WrappedText {
    return wrapTextInternal(text, maxWidth, fontSize, spacing, "b");
}

/** 依次尝试 21/18/15px，取第一个行数不超过上限的字号；全部放不下时返回 15px 的结果。 */
export function wrapDialogueToFit(text: string, maxWidth: number): FittedText {
    let last: FittedText | undefined;
    let i = 0;
    for (i = 0; i < DIALOGUE_FONTS.length; i += 1) {
        const font = DIALOGUE_FONTS[i];
        const wrapped = wrapText(text, maxWidth, font.fontSize, font.spacing);
        if (wrapped.lines.length <= font.maxLines) {
            return { font: font, wrapped: wrapped };
        }
        last = { font: font, wrapped: wrapped };
    }
    if (last !== undefined) {
        return last;
    }
    const fallbackFont = DIALOGUE_FONTS[DIALOGUE_FONTS.length - 1];
    return { font: fallbackFont, wrapped: wrapText(text, maxWidth, fallbackFont.fontSize, fallbackFont.spacing) };
}

/**
 * 行首/行尾违禁标点的行数（供自动验收断言；正常应为 0）。
 * 第 1 行行首的「……」是作者有意的停顿语气，不算违例；从第 2 行起才做避头校验。
 */
export function lineBreakViolations(lines: string[]): number {
    let bad = 0;
    let i = 0;
    for (i = 0; i < lines.length; i += 1) {
        const line = lines[i];
        if (line === "") {
            continue;
        }
        if (i > 0 && tokenNoStart(line)) {
            bad += 1;
        }
        if (tokenNoEnd(line)) {
            bad += 1;
        }
    }
    return bad;
}

export interface CinematicDialogueParams {
    text: string;
    who: string;
    subText?: string;
    hasSub: boolean;
    cx: number;
    cy: number;
    maxW: number;
}

export interface CinematicDialogueLayout {
    font: DialogueFont;
    lines: string[];
    lineWidths: number[];
    name: string;
    nameWidth: number;
    subText: string;
    subLines: string[];
    subWidth: number;
    panelW: number;
    panelH: number;
    leftX: number;
    textX: number;
    bottomY: number;
    topY: number;
    centerY: number;
    nameY: number;
    bodyY: number[];
    subY: number;
    subYLines: number[];
    portraitCx: number;
    portraitCy: number;
    dotX: number;
    dotY: number;
    hairlineY: number;
}

/**
 * A 级对白框几何：先折行、再按最长行反推面板宽；底边固定、向上生长。
 * 单行时（bodyY[0]=cy-11 / cy+1、nameY=cy+17 / cy+25、panelH=74/88）与旧版逐像素一致。
 */
export function layoutCinematicDialogue(params: CinematicDialogueParams): CinematicDialogueLayout {
    const safeMaxW = Math.max(200, params.maxW);
    const maxBodyAvail = Math.max(60, safeMaxW - PANEL_RESERVED_LEFT - PANEL_RIGHT_PAD);
    const bodyMax = Math.max(48, maxBodyAvail - PANEL_LINE_SLACK);
    const fitted = wrapDialogueToFit(params.text, bodyMax);
    const font = fitted.font;
    const wrapped = fitted.wrapped;
    const hasSub = params.hasSub;
    const subText = params.subText ?? "";
    const subWrapped = hasSub && subText !== ""
        ? wrapText(subText, bodyMax, 15, 0.9)
        : { lines: [] as string[], widths: [] as number[], maxWidth: 0 };
    const subLines = subWrapped.lines;
    const subWidth = hasSub ? subWrapped.maxWidth : 0;
    const subLineStep = 20;
    const extraSubH = hasSub && subLines.length > 1 ? (subLines.length - 1) * subLineStep : 0;
    const contentW = Math.max(wrapped.maxWidth, subWidth);
    const minPanelW = Math.min(safeMaxW, PANEL_MIN_WIDTH);
    const panelW = Math.min(safeMaxW, Math.max(minPanelW, PANEL_RESERVED_LEFT + contentW + PANEL_RIGHT_PAD));
    const panelH = (hasSub ? 88 : 74) + (wrapped.lines.length - 1) * font.lineStep + extraSubH;
    const bottomY = params.cy - (hasSub ? 44 : 37);
    const topY = bottomY + panelH;
    const centerY = bottomY + panelH * 0.5;
    const leftX = params.cx - panelW * 0.5;
    const name = params.who !== "" ? params.who : "见闻 · 细察";
    const nameWidth = measureTextWidth(name, 15, 2.0) + 12;
    const nameY = topY - (hasSub ? 19 : 20);
    const firstBodyY = topY - (hasSub ? 43 : 48);
    const bodyY: number[] = [];
    let i = 0;
    for (i = 0; i < wrapped.lines.length; i += 1) {
        bodyY.push(firstBodyY - i * font.lineStep);
    }
    const subYLines: number[] = [];
    const firstSubY = bottomY + 20 + extraSubH;
    for (i = 0; i < subLines.length; i += 1) {
        subYLines.push(firstSubY - i * subLineStep);
    }
    return {
        font: font,
        lines: wrapped.lines,
        lineWidths: wrapped.widths,
        name: name,
        nameWidth: nameWidth,
        subText: subText,
        subLines: subLines,
        subWidth: subWidth,
        panelW: panelW,
        panelH: panelH,
        leftX: leftX,
        textX: leftX + PANEL_RESERVED_LEFT,
        bottomY: bottomY,
        topY: topY,
        centerY: centerY,
        nameY: nameY,
        bodyY: bodyY,
        subY: firstSubY,
        subYLines: subYLines,
        portraitCx: leftX + 24 + 26,
        portraitCy: centerY,
        dotX: leftX + panelW - 16,
        dotY: bottomY + 14,
        hairlineY: topY,
    };
}

export interface BarkDialogueLayout {
    font: DialogueFont;
    lines: string[];
    lineWidths: number[];
    stacked: boolean;
    width: number;
    height: number;
    name: string;
    nameWidth: number;
    textX: number;
    nameY: number;
    bodyY: number[];
}

/**
 * B 级气泡几何（相对气泡左下角、y 向上）：
 * - 单行：与旧版一致（名字与正文同一行、42 高、尖角在底部）；
 * - 多行：名字置顶、正文 1~2 行，高度按行数增长，底边/尖角固定。
 */
export function layoutBarkDialogue(text: string, name: string, maxBubW: number): BarkDialogueLayout {
    const nameWidth = measureTextWidth(name, 15, 0.8);
    const innerCap = Math.max(120, maxBubW - 47 - nameWidth);
    const sm = DIALOGUE_FONTS[1];
    const inlineWrap = wrapText(text, innerCap, sm.fontSize, sm.spacing);
    if (inlineWrap.lines.length <= 1) {
        const width = Math.min(maxBubW, Math.max(180, nameWidth + inlineWrap.maxWidth + 48));
        return {
            font: sm,
            lines: inlineWrap.lines,
            lineWidths: inlineWrap.widths,
            stacked: false,
            width: width,
            height: 42,
            name: name,
            nameWidth: nameWidth,
            textX: 14 + nameWidth + 19,
            nameY: 21,
            bodyY: [21],
        };
    }
    const stackedCap = Math.max(160, maxBubW - 28);
    let font = sm;
    let wrapped = wrapText(text, stackedCap, sm.fontSize, sm.spacing);
    if (wrapped.lines.length > 2) {
        font = DIALOGUE_FONTS[2];
        wrapped = wrapText(text, stackedCap, font.fontSize, font.spacing);
    }
    const topPad = 10;
    const nameRowH = 16;
    const nameBodyGap = 2;
    const bottomPad = 10;
    const lineCount = wrapped.lines.length;
    const height = topPad + nameRowH + nameBodyGap + (lineCount - 1) * font.lineStep + font.fontSize + bottomPad;
    const width = Math.min(maxBubW, Math.max(180, Math.max(nameWidth, wrapped.maxWidth) + 28));
    // 气泡坐标系原点在左下角、Y 轴向上：名签置顶，正文由上而下排布。
    const nameY = height - topPad - nameRowH * 0.5;
    const firstBodyY = height - topPad - nameRowH - nameBodyGap - font.fontSize * 0.5;
    const bodyY: number[] = [];
    let i = 0;
    for (i = 0; i < lineCount; i += 1) {
        bodyY.push(firstBodyY - i * font.lineStep);
    }
    return {
        font: font,
        lines: wrapped.lines,
        lineWidths: wrapped.widths,
        stacked: true,
        width: width,
        height: height,
        name: name,
        nameWidth: nameWidth,
        textX: 14,
        nameY: nameY,
        bodyY: bodyY,
    };
}

/** 卡片/字幕折行时优先考虑断行的标点。 */
const PREFERRED_BREAK_PUNCT = "。，、；：！？…—」』）】》”’";

/** 在首行里从后往前找最后一个标点断点；断点后余下文字并入次行仍放得下时采用。 */
function preferPunctuationBreak(lines: string[], maxWidth: number, fontSize: number, spacing: number): string[] {
    if (lines.length !== 2 || lines[0] === "") {
        return lines;
    }
    const head = lines[0];
    let scan = 0;
    let lastPunctStart = -1;
    let lastPunctLen = 0;
    while (scan < head.length) {
        const c = readChar(head, scan);
        if (charInSet(c.ch, PREFERRED_BREAK_PUNCT)) {
            lastPunctStart = scan;
            lastPunctLen = c.ch.length;
        }
        scan = c.next;
    }
    if (lastPunctStart < 0) {
        return lines;
    }
    const line1 = head.slice(0, lastPunctStart + lastPunctLen);
    const line2 = head.slice(lastPunctStart + lastPunctLen) + lines[1];
    if (line2 === "") {
        return lines;
    }
    const w1 = measureTextWidth(line1, fontSize, spacing);
    const w2 = measureTextWidth(line2, fontSize, spacing);
    if (w1 > maxWidth || w2 > maxWidth) {
        return lines;
    }
    return [line1, line2];
}

/**
 * 字幕条/卡片类折行：不含面板几何，只返回行与宽度。
 * 不做两行均衡——手书/字幕只有一两句时，优先在标点处断开（如「宁村所周氏女小满，」/「托北塔收留。」），
 * 均衡会把「小满」这类姓名拆到两行。
 */
export function wrapBlock(text: string, maxWidth: number, fontSize: number, spacing: number): WrappedText {
    return wrapTextInternal(text, maxWidth, fontSize, spacing, "p");
}
