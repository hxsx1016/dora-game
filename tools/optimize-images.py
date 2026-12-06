#!/usr/bin/env python3
"""无损/近无损压缩运行时 PNG，降低三端包体。

策略（在 v0.2.12 素材上实测约 -6.5 MB / 25%）：
1. 全部 PNG 先做 oxipng 无损重压缩（像素不变）；
2. 对“完全不透明”的图（背景、CG、品牌图；oxipng 后为 RGB）再做 256 色调色板量化
   （libimagequant，Floyd–Steinberg 抖动），并校验 PSNR >= 40 dB 才采用；
   这类图只占 21 张，但占 PNG 体积的三分之一，量化后约 -55%。
3. 带透明通道的立绘/图集只做无损压缩，不做量化。

用法（在仓库根目录）：
    python3 tools/optimize-images.py [--dry-run] [--report out.json]

依赖：pillow、oxipng（pip 包 pyoxipng）、imagequant（pip 包 libimagequant 绑定）。
该脚本只在重制素材时执行，转换结果直接提交，CI 不依赖上述依赖。
"""

from __future__ import annotations

import argparse
import io
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "assets"
PSNR_MIN = 40.0
# 水墨 UI 图集与品牌主视觉禁用 256 色有损抖动，仅做无损 oxipng 压缩。
NO_QUANT_EXACT = {
    "assets/art/ui_ink.png",
    "assets/art/brand/game_logo_h.png",
    "assets/art/brand/game_logo_v.png",
}
NO_QUANT_PREFIXES = (
    "assets/art/cg_",
)


def is_quant_excluded(rel_path: str) -> bool:
    return rel_path in NO_QUANT_EXACT or any(rel_path.startswith(p) for p in NO_QUANT_PREFIXES)


def psnr_rgb(a, b) -> float:
    import numpy as np

    diff = a[..., :3].astype(np.float32) - b[..., :3].astype(np.float32)
    mse = float(np.mean(diff * diff))
    if mse <= 0:
        return 99.0
    return 10.0 * float(np.log10(255.0 * 255.0 / mse))


def optimize_png(path: Path, dry_run: bool) -> dict:
    import numpy as np
    from PIL import Image
    import oxipng
    import imagequant

    original = path.read_bytes()
    rel = path.relative_to(ROOT).as_posix()
    record = {"path": rel, "old": len(original)}
    try:
        lossless = oxipng.optimize_from_memory(original, level=4)
    except Exception:
        lossless = original
    best = lossless
    kind = "oxipng"
    image = Image.open(io.BytesIO(original))
    if image.mode == "RGB" and not is_quant_excluded(rel):
        rgba = image.convert("RGBA")
        try:
            quantized = imagequant.quantize_pil_image(rgba, dithering_level=1.0, max_colors=256)
            buffer = io.BytesIO()
            quantized.save(buffer, format="PNG", optimize=True)
            quant_bytes = buffer.getvalue()
            decoded = np.asarray(quantized.convert("RGB"))
            src = np.asarray(image)
            score = psnr_rgb(src, decoded)
            record["psnr"] = round(score, 2)
            if score >= PSNR_MIN:
                try:
                    quant_bytes = oxipng.optimize_from_memory(quant_bytes, level=4)
                except Exception:
                    pass
                if len(quant_bytes) < len(best):
                    best = quant_bytes
                    kind = "quant256"
        except Exception as exc:  # pragma: no cover - 素材异常时保留无损结果
            record["quant_error"] = str(exc)
    record["new"] = len(best)
    record["kind"] = kind
    if not dry_run and len(best) < len(original):
        path.write_bytes(best)
        record["written"] = True
    return record


def main() -> int:
    parser = argparse.ArgumentParser(description="运行时 PNG 无损/近无损压缩")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--report", default="", help="可选：把逐文件结果写入 JSON")
    args = parser.parse_args()

    files = sorted(p for p in ASSETS.rglob("*.png") if p.is_file())
    if not files:
        raise SystemExit(f"未找到 PNG: {ASSETS}")
    rows = [optimize_png(p, args.dry_run) for p in files]
    old_total = sum(r["old"] for r in rows)
    new_total = sum(r["new"] for r in rows)
    quant = [r for r in rows if r["kind"] == "quant256"]
    print(
        f"{'[dry-run] ' if args.dry_run else ''}PNG {len(rows)} 张："
        f"{old_total / 1e6:.2f} MB -> {new_total / 1e6:.2f} MB（-{(old_total - new_total) / 1e6:.2f} MB，"
        f"{100 * (1 - new_total / old_total):.1f}%）；256 色 {len(quant)} 张"
    )
    for row in sorted(rows, key=lambda r: r["old"] - r["new"], reverse=True)[:8]:
        if row["old"] > row["new"]:
            print(f"  {row['old'] - row['new']:>8} B  {row['kind']:8s}  {row['path']}")
    if args.report:
        Path(args.report).write_text(json.dumps(rows, ensure_ascii=False, indent=1), encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
