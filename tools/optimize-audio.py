#!/usr/bin/env python3
"""把运行时 WAV 音效/人声批量转码为 OGG Vorbis，并同步改写仓库内的全部音频引用。

背景：v0.2.12 的三平台发行包中，206 个 PCM WAV（48kHz/16bit/立体声）占约 28 MiB，
是包体内最大的一块可压缩空间。Dora SSR 的音频层（SoLoud + stb_vorbis）完整支持
OGG Vorbis，且 BGM/环境音本来就全部使用 OGG。本脚本用 Vorbis q6（约 1/8 体积）
转码全部 WAV，并把代码、工具、CI 中的 `.wav` 引用统一改成 `.ogg`。

用法（在仓库根目录）：
    python3 tools/optimize-audio.py --ffmpeg /path/to/ffmpeg [--quality 6] [--dry-run]
                                  [--skip-loops] [--no-rewrite]

说明：
- 默认转换 assets/audio/**/*.wav 全部文件（含 *_loop.wav；实测转码后循环接缝 < 0.025，
  可被 tools/audit-audio.py 的 OGG 循环校验覆盖）。如担心循环接缝可用 --skip-loops 保留 WAV。
- 转码后删除原 WAV，并在以下范围内把 `.wav` 文本引用替换为 `.ogg`：
  init.ts、Script/watch/**/*.{ts,lua}、tools/**/*.{lua,sh,py,mjs,cjs}（排除本脚本与 audit-audio.py）、
  .github/workflows/*.yml、assets/audio/**/*.md（清单文档）。
- 该脚本只在“重制素材”时需要执行；转换结果与改动后的引用会直接提交，CI 不依赖 ffmpeg。
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIO_ROOT = ROOT / "assets" / "audio"
REF_GLOBS = [
    "init.ts",
    "Script/watch/**/*.ts",
    "Script/watch/**/*.lua",
    "tools/*.lua",
    "tools/*.sh",
    "tools/*.py",
    "tools/*.mjs",
    "tools/*.cjs",
    ".github/workflows/*.yml",
    "assets/audio/**/*.md",
]
REWRITE_EXCLUDE = {
    Path(__file__).resolve(),
    (ROOT / "tools" / "audit-audio.py").resolve(),
}
WAV_REF_RE = re.compile(r"\.wav\b")


def find_ffmpeg(explicit: str | None) -> str:
    if explicit:
        path = Path(explicit)
        if not path.is_file():
            raise SystemExit(f"ffmpeg 不存在: {explicit}")
        return str(path)
    found = shutil.which("ffmpeg")
    if not found:
        raise SystemExit("找不到 ffmpeg：请用 --ffmpeg 指定可执行文件路径")
    return found


def convert_wavs(ffmpeg: str, quality: int, skip_loops: bool, dry_run: bool) -> list[Path]:
    wavs = sorted(p for p in AUDIO_ROOT.rglob("*.wav") if p.is_file())
    converted: list[Path] = []
    for wav in wavs:
        if skip_loops and wav.stem.endswith("_loop"):
            continue
        ogg = wav.with_suffix(".ogg")
        if ogg.exists():
            raise SystemExit(f"目标文件已存在，拒绝覆盖: {ogg.relative_to(ROOT)}")
        if dry_run:
            converted.append(ogg)
            continue
        tmp = ogg.with_suffix(".ogg.tmp")
        cmd = [
            ffmpeg, "-hide_banner", "-loglevel", "error", "-y",
            "-i", str(wav),
            "-c:a", "libvorbis", "-q:a", str(quality), "-ar", "48000",
            "-f", "ogg", str(tmp),
        ]
        subprocess.run(cmd, check=True)
        if tmp.stat().st_size <= 0:
            raise SystemExit(f"转码结果为空: {wav.relative_to(ROOT)}")
        tmp.replace(ogg)
        wav.unlink()
        converted.append(ogg)
    return converted


def rewrite_refs(dry_run: bool) -> list[tuple[str, int]]:
    changed: list[tuple[str, int]] = []
    files: list[Path] = []
    for pattern in REF_GLOBS:
        files.extend(sorted(ROOT.glob(pattern)))
    seen: set[Path] = set()
    for path in files:
        resolved = path.resolve()
        if not path.is_file() or resolved in seen or resolved in REWRITE_EXCLUDE:
            continue
        seen.add(resolved)
        try:
            text = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        if ".wav" not in text:
            continue
        new_text, count = WAV_REF_RE.subn(".ogg", text)
        if count == 0:
            continue
        changed.append((str(path.relative_to(ROOT)), count))
        if not dry_run:
            path.write_text(new_text, encoding="utf-8")
    return changed


def main() -> int:
    parser = argparse.ArgumentParser(description="WAV -> OGG Vorbis 批量转码并改写引用")
    parser.add_argument("--ffmpeg", default=None, help="ffmpeg 可执行文件路径（默认从 PATH 查找）")
    parser.add_argument("--quality", type=int, default=6, help="Vorbis 质量 0-10（默认 6）")
    parser.add_argument("--skip-loops", action="store_true", help="保留 *_loop.wav（担心循环接缝时使用）")
    parser.add_argument("--no-rewrite", action="store_true", help="只转码，不改写文本引用")
    parser.add_argument("--dry-run", action="store_true", help="只打印计划，不写文件")
    args = parser.parse_args()

    if not AUDIO_ROOT.is_dir():
        raise SystemExit(f"缺少音频目录: {AUDIO_ROOT}")
    ffmpeg = find_ffmpeg(args.ffmpeg)
    converted = convert_wavs(ffmpeg, args.quality, args.skip_loops, args.dry_run)
    print(f"{'[dry-run] ' if args.dry_run else ''}转码完成：{len(converted)} 个 WAV -> OGG q{args.quality}")
    if not args.no_rewrite:
        changed = rewrite_refs(args.dry_run)
        for path, count in changed:
            print(f"  refs {path}: {count}")
        print(f"引用改写：{len(changed)} 个文件")
    return 0


if __name__ == "__main__":
    sys.exit(main())
