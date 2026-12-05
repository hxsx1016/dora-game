#!/usr/bin/env python3
"""按运行期实际用到的字符集子集化游戏字体，降低三端包体。

规则与 tools/audit-assets.py 的字符提取逻辑保持一致：
- 扫描 init.ts 与 Script/watch/**/*.ts 的字符串字面量（跳过注释行），取全部非 ASCII 字符；
- 再加上可打印 ASCII（0x20–0x7E）与换行；
- 正文宋体 lxgw-neo-zhisong.ttf 与行书 longcang-brush.ttf 都用同一字符集子集化；
  行书虽然只用于标题/印章，但 audit 的 banner 启发式较窄，保守保留完整界面字符集。

用法（在仓库根目录）：
    python3 tools/build-font-subset.py [--dry-run]
    # 原始字库放在 art-source/font-src/，输出覆盖 assets/font/*.ttf

依赖：fonttools。子集化后的 TTF 直接提交，CI 不依赖该依赖；audit-assets.py 会继续
校验“所有界面文案字都在字库里”，新增文案忘记重跑本脚本时会直接报缺字。
"""

from __future__ import annotations

import argparse
import io
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FONT_DIR = ROOT / "assets" / "font"
# 上游原始 OFL 字库保存在 art-source/font-src（不随包分发），保证子集化可重复执行；
# 若原始字库缺失则回退到 assets/font（仅适用于首次子集化）。
FONT_SOURCE_DIR = ROOT / "art-source" / "font-src"
FONTS = ["lxgw-neo-zhisong.ttf", "longcang-brush.ttf"]
STRING_LIT_RE = re.compile(r'"([^"\\]*(?:\\.[^"\\]*)*)"|\'([^\'\\]*(?:\\.[^\'\\]*)*)\'|`([^`\\]*(?:\\.[^`\\]*)*)`')


def collect_charset() -> str:
    chars: set[str] = set()
    targets = [ROOT / "init.ts", *sorted((ROOT / "Script" / "watch").rglob("*.ts"))]
    for path in targets:
        if not path.is_file():
            continue
        for line in path.read_text(encoding="utf-8").splitlines():
            stripped = line.strip()
            if stripped.startswith("//") or stripped.startswith("*"):
                continue
            for match in STRING_LIT_RE.finditer(line):
                literal = next(group for group in match.groups() if group is not None)
                for ch in literal:
                    if ord(ch) >= 0x80:
                        chars.add(ch)
    for code in range(0x20, 0x7F):
        chars.add(chr(code))
    chars.update("\n\t")
    return "".join(sorted(chars))


def subset_font(source: Path, text: str, dry_run: bool, target: Path | None = None) -> tuple[int, int, int]:
    from fontTools import subset

    options = subset.Options()
    options.name_IDs = ["*"]
    options.name_legacy = False
    options.name_languages = ["*"]
    options.layout_features = ["*"]
    options.notdef_outline = True
    options.recalc_bounds = True
    font = subset.load_font(str(source), options)
    subsetter = subset.Subsetter(options=options)
    subsetter.populate(text=text)
    subsetter.subset(font)
    buffer = io.BytesIO()
    font.save(buffer)
    data = buffer.getvalue()
    old = target.stat().st_size if target is not None and target.exists() else source.stat().st_size
    glyph_count = len(font.getBestCmap() or {})
    if not dry_run:
        (target or source).write_bytes(data)
    return old, len(data), glyph_count


def main() -> int:
    parser = argparse.ArgumentParser(description="按运行期字符集子集化字体")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    text = collect_charset()
    cjk = sum(1 for ch in text if 0x4E00 <= ord(ch) <= 0x9FFF)
    print(f"运行期字符集：{len(text)} 个字符（CJK {cjk}）")
    for name in FONTS:
        source = FONT_SOURCE_DIR / name
        if not source.is_file():
            source = FONT_DIR / name
            print(f"  提示：art-source/font-src 缺少 {name}，回退使用 assets/font 现字库")
        if not source.is_file():
            raise SystemExit(f"缺少字体: {source}")
        old, new, glyphs = subset_font(source, text, args.dry_run, FONT_DIR / name)
        print(
            f"  {name}: {old / 1024:.0f} KB -> {new / 1024:.0f} KB"
            f"（{glyphs} 字形，-{100 * (1 - new / old):.1f}%）"
        )
    return 0


if __name__ == "__main__":
    sys.exit(main())
