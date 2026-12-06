#!/usr/bin/env python3
"""按运行期实际用到的字符集子集化标题行书字体，正文宋体保留 GB2312 级常用字基线。

规则与 tools/audit-assets.py 的字符提取逻辑保持一致：
- 扫描 init.ts、Script/watch/**/*.ts 与 tools/*-boot.lua 的字符串字面量（跳过注释行），取全部非 ASCII 字符；
- 再加上可打印 ASCII（0x20–0x7E）与换行；
- 默认策略：
  - 正文宋体 lxgw-neo-zhisong.ttf 直接沿用 art-source/font-src/ 下的 3,815 常用汉字基线（~1.3 MB），
    避免后续任意新增中文文案或错误提示反复撞字库缺字墙；
  - 标题行书 longcang-brush.ttf 用完整运行期字符集子集化（~634 KB）；
  - 如确需连同正文一起子集化，可显式传入 --include-body。

用法（在仓库根目录）：
    python3 tools/build-font-subset.py [--dry-run] [--include-body]
    # 原始字库必须位于 art-source/font-src/，禁止回退读取已被子集化的 assets/font/*.ttf

依赖：fonttools。生成的 TTF 直接提交，CI 不依赖该依赖；audit-assets.py 会继续
校验“所有界面与启动引导文案字都在字库里”。
"""

from __future__ import annotations

import argparse
import io
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FONT_DIR = ROOT / "assets" / "font"
# 上游原始 OFL 字库保存在 art-source/font-src（不随包分发），保证子集化可重复执行。
FONT_SOURCE_DIR = ROOT / "art-source" / "font-src"
BODY_FONT = "lxgw-neo-zhisong.ttf"
BRUSH_FONT = "longcang-brush.ttf"
STRING_LIT_RE = re.compile(r'"([^"\\]*(?:\\.[^"\\]*)*)"|\'([^\'\\]*(?:\\.[^\'\\]*)*)\'|`([^`\\]*(?:\\.[^`\\]*)*)`')


def collect_charset() -> str:
    chars: set[str] = set()
    ts_targets = [ROOT / "init.ts", *sorted((ROOT / "Script" / "watch").rglob("*.ts"))]
    lua_boot_targets = sorted((ROOT / "tools").glob("*-boot.lua"))
    for path in (*ts_targets, *lua_boot_targets):
        if not path.is_file():
            continue
        is_lua = path.suffix == ".lua"
        for line in path.read_text(encoding="utf-8").splitlines():
            stripped = line.strip()
            if is_lua:
                if stripped.startswith("--"):
                    continue
            elif stripped.startswith("//") or stripped.startswith("*"):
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
    parser.add_argument(
        "--include-body",
        action="store_true",
        help="同时对正文宋体 lxgw-neo-zhisong.ttf 做子集化（默认直接沿用 art-source/font-src 的 3,815 字基线）",
    )
    args = parser.parse_args()

    text = collect_charset()
    cjk = sum(1 for ch in text if 0x4E00 <= ord(ch) <= 0x9FFF)
    print(f"运行期字符集：{len(text)} 个字符（CJK {cjk}）")

    subset_targets = [BRUSH_FONT]
    if args.include_body:
        subset_targets.insert(0, BODY_FONT)
    else:
        body_src = FONT_SOURCE_DIR / BODY_FONT
        body_dst = FONT_DIR / BODY_FONT
        if not body_src.is_file():
            raise SystemExit(
                f"缺少原始字库: {body_src}（拒绝回退读取 assets/font/ 防止对子集二次裁剪）"
            )
        if not args.dry_run:
            shutil.copyfile(body_src, body_dst)
        print(f"  {BODY_FONT}: 保持 art-source/font-src 基线（{body_src.stat().st_size / 1024:.0f} KB）")

    for name in subset_targets:
        source = FONT_SOURCE_DIR / name
        if not source.is_file():
            raise SystemExit(
                f"缺少原始字库: {source}（拒绝回退读取 assets/font/ 防止对子集二次裁剪）"
            )
        old, new, glyphs = subset_font(source, text, args.dry_run, FONT_DIR / name)
        delta_pct = (100.0 * (new - old) / old) if old > 0 else 0.0
        print(
            f"  {name}: {old / 1024:.0f} KB -> {new / 1024:.0f} KB"
            f"（{glyphs} 字形，{delta_pct:+.1f}%）"
        )
    return 0


if __name__ == "__main__":
    sys.exit(main())
