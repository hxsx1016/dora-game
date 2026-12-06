#!/usr/bin/env python3
"""《向西守望》PCM 波形级音频回归验收器（基于 SDL_AUDIODRIVER=disk 实时 Float32 录音）。

用法：
  1. 离线分析已有录音：python3 tools/verify-audio-pcm.py --analyze /path/to/pcm.raw
  2. 直接驱动本机 Dora SSR 录制并校验：
     python3 tools/verify-audio-pcm.py --dora-bin /path/to/dora-ssr --dora-assets /path/to/Assets

硬门禁（防「城外北道换弹永久 NaN/+0.937 直流死音 + 切焦点阶跃爆音」回归）：
  - 全程 0 NaN / 0 Inf；
  - 任意 200ms 窗口直流偏移 |mean| < 0.05（彻底杜绝 SSE +0.93697 DC 轨）；
  - 换弹期间、退出换弹后、回焦恢复后交流有效值 ac_rms > 0.005（证实音频持续真实发声、绝不丢声）；
  - 失焦完全冻结段（中间 1.0s 静默期）静音 ac_rms < 0.0005 且 peak < 0.002；
  - 换弹切换与失焦/回焦过渡期间相邻采样最大跳变 max_jump < 0.15（杜绝爆音阶跃）。
"""

from __future__ import annotations

import argparse
import math
import os
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SAMPLE_RATE = 44100
CHANNELS = 2
WINDOW_SEC = 0.2


def analyze_pcm(raw_path: Path) -> tuple[bool, list[str]]:
    data = raw_path.read_bytes()
    if len(data) < SAMPLE_RATE * CHANNELS * 4 * 9:
        return False, [f"PCM 文件过短：{len(data)} bytes（预期 >= 9 秒立体声 Float32）"]

    count = len(data) // 4
    samples = struct.unpack(f"<{count}f", data[: count * 4])
    frames = count // CHANNELS
    dur = frames / SAMPLE_RATE
    # Dora 冷启动到脚本开始运行存在 ~0.4~1.2s 偏差；脚本固定在 elapsed=11.6s+0.1s 关机，
    # 用 (dur - 11.7) 对齐各相位窗口，兼容快慢机器。
    offset = max(0.0, dur - 11.7)

    nan_total = 0
    inf_total = 0
    win_frames = int(SAMPLE_RATE * WINDOW_SEC)
    win_count = frames // win_frames

    max_abs_mean = 0.0
    max_jump_all = 0.0
    max_jump_t = 0.0

    # 分段观测指标
    reload_rms_vals: list[float] = []
    post_reload_rms_vals: list[float] = []
    suspended_rms_vals: list[float] = []
    suspended_peak_vals: list[float] = []
    post_resume_rms_vals: list[float] = []

    prev_l = 0.0
    prev_r = 0.0
    for w in range(win_count):
        t0 = w * WINDOW_SEC
        t1 = (w + 1) * WINDOW_SEC
        start = w * win_frames * CHANNELS
        end = (w + 1) * win_frames * CHANNELS
        chunk = samples[start:end]

        s_sum = 0.0
        finite_n = 0
        w_peak = 0.0
        w_jump = 0.0
        for i in range(0, len(chunk), 2):
            l = chunk[i]
            r = chunk[i + 1]
            if math.isnan(l) or math.isnan(r):
                nan_total += 1
                continue
            if math.isinf(l) or math.isinf(r):
                inf_total += 1
                continue
            s_sum += l + r
            finite_n += 2
            al = abs(l)
            ar = abs(r)
            if al > w_peak:
                w_peak = al
            if ar > w_peak:
                w_peak = ar
            jl = abs(l - prev_l)
            jr = abs(r - prev_r)
            if jl > w_jump:
                w_jump = jl
            if jr > w_jump:
                w_jump = jr
            prev_l, prev_r = l, r

        mean = (s_sum / finite_n) if finite_n > 0 else 0.0
        var_sum = 0.0
        for v in chunk:
            if math.isfinite(v):
                dv = v - mean
                var_sum += dv * dv
        ac_rms = math.sqrt(var_sum / finite_n) if finite_n > 0 else 0.0

        if abs(mean) > max_abs_mean:
            max_abs_mean = abs(mean)
        if w_jump > max_jump_all:
            max_jump_all = w_jump
            max_jump_t = t0

        if offset + 3.4 <= t0 and t1 <= offset + 5.0:
            reload_rms_vals.append(ac_rms)
        if offset + 5.6 <= t0 and t1 <= offset + 6.8:
            post_reload_rms_vals.append(ac_rms)
        if offset + 7.5 <= t0 and t1 <= offset + 9.1:
            suspended_rms_vals.append(ac_rms)
            suspended_peak_vals.append(w_peak)
        if offset + 9.9 <= t0 and t1 <= offset + 11.3:
            post_resume_rms_vals.append(ac_rms)

    def avg(xs: list[float]) -> float:
        return sum(xs) / len(xs) if xs else 0.0

    reload_rms = avg(reload_rms_vals)
    post_reload_rms = avg(post_reload_rms_vals)
    susp_rms = max(suspended_rms_vals) if suspended_rms_vals else 1.0
    susp_peak = max(suspended_peak_vals) if suspended_peak_vals else 1.0
    post_resume_rms = avg(post_resume_rms_vals)

    report = [
        f"PCM 录制总时长: {dur:.2f}s ({frames} frames, {len(data)} bytes)",
        f"  nan={nan_total} inf={inf_total} max_|mean|={max_abs_mean:.5f} max_jump={max_jump_all:.5f} (at t={max_jump_t:.1f}s)",
        f"  换弹慢时 ac_rms={reload_rms:.5f} | 退出换弹 ac_rms={post_reload_rms:.5f}",
        f"  失焦冻结 max_ac_rms={susp_rms:.5f} max_peak={susp_peak:.5f} | 回焦恢复 ac_rms={post_resume_rms:.5f}",
    ]

    failures: list[str] = []
    if nan_total > 0 or inf_total > 0:
        failures.append(f"检测到非有限样本: nan={nan_total}, inf={inf_total}")
    if max_abs_mean >= 0.05:
        failures.append(f"检测到直流轨偏置: max_|mean|={max_abs_mean:.5f} >= 0.05（疑似 SoLoud NaN -> +0.937 锁死）")
    if reload_rms <= 0.005:
        failures.append(f"换弹慢时期间音频丢失: ac_rms={reload_rms:.5f} <= 0.005")
    if post_reload_rms <= 0.005:
        failures.append(f"退出换弹后音频丢失: ac_rms={post_reload_rms:.5f} <= 0.005")
    if susp_rms >= 0.0005 or susp_peak >= 0.002:
        failures.append(f"失焦冻结期间未完全静音: max_ac_rms={susp_rms:.5f} max_peak={susp_peak:.5f}")
    if post_resume_rms <= 0.005:
        failures.append(f"回焦恢复后音频丢失: ac_rms={post_resume_rms:.5f} <= 0.005")
    if max_jump_all >= 0.15:
        failures.append(f"检测到爆音阶跃跳变: max_jump={max_jump_all:.5f} >= 0.15 (t={max_jump_t:.1f}s)")

    if failures:
        report.extend("FAIL pcm: " + msg for msg in failures)
        return False, report
    report.append("PASS pcm: 全部 7 项实时波形门禁通过（0 NaN / 0 直流轨 / 换弹与焦点恢复不丢声 / 0 阶跃爆音）")
    return True, report


def run_capture(dora_bin: Path, dora_assets: Path, dora_lib: Path | None, keep_raw: Path | None) -> int:
    scratch_base = Path(os.environ.get("BUILD_SCRATCH_ROOT", str(Path.home() / ".build")))
    scratch_base.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix="watch-pcm-", dir=str(scratch_base)))
    try:
        runner = work / "runner"
        (runner / "Script").mkdir(parents=True)
        for name in ("Shader", "Font"):
            src = dora_assets / name
            if src.exists():
                os.symlink(src, runner / name)
        os.symlink(dora_assets / "Script" / "Lib", runner / "Script" / "Lib")

        raw_file = keep_raw if keep_raw is not None else (work / "sdlaudio.raw")
        raw_file.parent.mkdir(parents=True, exist_ok=True)

        init_lua = f"""
local Dora = require("Dora")
local WT = "{ROOT.as_posix()}"
Dora.Content.searchPaths = {{
  WT,
  WT .. "/Script",
  "{(dora_assets / 'Script' / 'Lib').as_posix()}",
  "{(dora_assets / 'Script' / 'Lib' / 'Dora' / 'en').as_posix()}",
  "{dora_assets.as_posix()}",
}}
package.path = WT .. "/?.lua;" .. WT .. "/?/init.lua;" .. "{(dora_assets / 'Script' / 'Lib').as_posix()}/?.lua;" .. package.path
dofile(WT .. "/tools/verify-audio-pcm.lua")
"""
        (runner / "Script" / "init.lua").write_text(init_lua, encoding="utf-8")

        tmp_dir = work / "tmp"
        writable_dir = work / "writable"
        tmp_dir.mkdir(parents=True, exist_ok=True)
        writable_dir.mkdir(parents=True, exist_ok=True)

        env = os.environ.copy()
        env["TMPDIR"] = str(tmp_dir)
        env["LIBGL_ALWAYS_SOFTWARE"] = "1"
        env["SDL_AUDIODRIVER"] = "disk"
        env["SDL_DISKAUDIOFILE"] = str(raw_file)
        if dora_lib is not None and dora_lib.exists():
            prev_ld = env.get("LD_LIBRARY_PATH", "")
            env["LD_LIBRARY_PATH"] = f"{dora_lib}:{prev_ld}" if prev_ld else str(dora_lib)

        cmd = [str(dora_bin), "--asset", str(runner), "--writable", str(writable_dir)]
        if shutil.which("xvfb-run"):
            cmd = ["xvfb-run", "-a", *cmd]

        import time
        proc = None
        for attempt in range(1, 6):
            proc = subprocess.run(cmd, env=env, capture_output=True, text=True, timeout=45)
            combined = proc.stdout + "\n" + proc.stderr
            if "Dora GUI is already running" in combined and not raw_file.exists() and attempt < 5:
                time.sleep(2.0)
                continue
            break

        assert proc is not None
        combined = proc.stdout + "\n" + proc.stderr
        for line in combined.splitlines():
            if "[PCM-PROBE" in line or "[error]" in line:
                print(line)

        if not raw_file.exists():
            print(f"FAIL pcm: 未生成录音文件 {raw_file}", file=sys.stderr)
            print(combined.strip(), file=sys.stderr)
            return 1

        ok, lines = analyze_pcm(raw_file)
        for line in lines:
            print(line)
        return 0 if ok else 1
    finally:
        shutil.rmtree(work, ignore_errors=True)


def main() -> int:
    parser = argparse.ArgumentParser(description="《向西守望》PCM 波形级音频回归测试")
    parser.add_argument("--analyze", type=Path, help="仅离线分析已录制的 Float32 PCM 文件")
    parser.add_argument(
        "--dora-bin",
        type=Path,
        default=Path.home() / ".local/opt/dora-ssr/squashfs-root/usr/bin/dora-ssr",
        help="Dora SSR 可执行文件路径",
    )
    parser.add_argument(
        "--dora-assets",
        type=Path,
        default=Path.home() / ".local/opt/dora-ssr/squashfs-root/usr/share/dora-ssr/Assets",
        help="Dora SSR 内置 Assets 路径",
    )
    parser.add_argument(
        "--dora-lib",
        type=Path,
        default=Path.home() / ".local/opt/dora-ssr/squashfs-root/usr/lib",
        help="Dora SSR 动态库目录（AppImage 展开时）",
    )
    parser.add_argument("--keep-raw", type=Path, help="保留录制出的原始 Float32 PCM 路径")
    args = parser.parse_args()

    if args.analyze is not None:
        ok, lines = analyze_pcm(args.analyze)
        for line in lines:
            print(line)
        return 0 if ok else 1

    if not args.dora_bin.exists():
        print(f"找不到 Dora SSR 可执行文件: {args.dora_bin}", file=sys.stderr)
        return 2
    return run_capture(args.dora_bin, args.dora_assets, args.dora_lib, args.keep_raw)


if __name__ == "__main__":
    sys.exit(main())
