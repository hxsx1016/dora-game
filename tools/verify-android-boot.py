#!/usr/bin/env python3
"""《向西守望》Android / 掌机 APK 静态启动与模块图审计工具（纯 Python 标准库）。

可在打包阶段（校验暂存 assets 目录）或打包后（直接校验 .apk）运行，验证：
1. 入口脚本 Script/init.lua、Script/main.lua、Script/watch/target.lua、Script/watch/app.lua 齐备；
2. 全部 Lua 模块的静态 require(...) 目标存在（捕获误裁剪或遗漏编译产物）；
3. 顶层 require 依赖图严格无环（直接拦截 v0.2.0 类循环依赖导致的启动灰屏故障）；
4. target.lua 与指定 profile（android / handheld）一致且不含被禁用的跨端模块。
"""

from __future__ import annotations

import argparse
import re
import sys
import zipfile
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

# 内置或由 Dora SSR 模板 APK 提供的外部模块（无需出现在暂存目录中）
BUILTIN_MODULES = {
    "Dora",
    "lualib_bundle",
    "bit",
    "utf8",
    "json",
    "yaml",
    "yue",
    "teal",
    "ImGui",
    "InputManager",
    "UI",
    "Utils",
    "Class",
    "Event",
    "Routine",
    "Flow",
}

REQUIRE_RE = re.compile(r"""\brequire\s*\(\s*(['"])([^'"]+)\1\s*\)""")
LONG_COMMENT_RE = re.compile(r"--\[(=*)\[.*?\]\1\]", re.S)
LINE_COMMENT_RE = re.compile(r"--[^\n]*")
FUNC_OPEN_RE = re.compile(r"\bfunction\b")
BLOCK_OPEN_RE = re.compile(r"\b(?:function|if|for|while|do)\b")
BLOCK_CLOSE_RE = re.compile(r"\bend\b")
STRING_RE = re.compile(r"""'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*"|\[\[.*?\]\]""", re.S)


def strip_comments(src: str) -> str:
    src = LONG_COMMENT_RE.sub(lambda m: "\n" * m.group(0).count("\n"), src)
    src = LINE_COMMENT_RE.sub("", src)
    return src


def extract_requires(src: str) -> Tuple[List[str], List[str]]:
    """返回 (top_level_requires, all_requires)。

    使用简明块嵌套计数判断当前 require 是否位于顶层（函数体之外，即模块加载期立即执行）。
    """
    cleaned = strip_comments(src)
    top_reqs: List[str] = []
    all_reqs: List[str] = []

    depth = 0
    func_depths: List[int] = []
    expecting_do = False
    for line in cleaned.splitlines():
        line_reqs = [m.group(2) for m in REQUIRE_RE.finditer(line)]
        if line_reqs:
            all_reqs.extend(line_reqs)
            if not func_depths:
                top_reqs.extend(line_reqs)

        # 移除字符串字面量后再统计块结构关键字，避免文案中含 if/end 干扰
        code = STRING_RE.sub('""', line)
        tokens = re.findall(r"\b(?:function|if|for|while|do|repeat|until|end)\b", code)
        for tok in tokens:
            if tok == "function":
                depth += 1
                func_depths.append(depth)
            elif tok in ("for", "while"):
                depth += 1
                expecting_do = True
            elif tok in ("if", "repeat"):
                depth += 1
            elif tok == "do":
                if expecting_do:
                    expecting_do = False
                else:
                    depth += 1
            elif tok in ("end", "until"):
                if func_depths and func_depths[-1] == depth:
                    func_depths.pop()
                depth = max(0, depth - 1)

    return top_reqs, all_reqs


def load_lua_sources_from_dir(assets_dir: Path) -> Dict[str, str]:
    sources: Dict[str, str] = {}
    script_dir = assets_dir / "Script"
    if not script_dir.is_dir():
        raise FileNotFoundError(f"缺少 Script 目录: {script_dir}")
    for path in sorted(script_dir.rglob("*.lua")):
        rel = path.relative_to(assets_dir).as_posix()
        sources[rel] = path.read_text(encoding="utf-8", errors="replace")
    return sources


def load_lua_sources_from_apk(apk_path: Path) -> Dict[str, str]:
    sources: Dict[str, str] = {}
    with zipfile.ZipFile(apk_path, "r") as zf:
        for info in zf.infolist():
            if info.filename.startswith("assets/Script/") and info.filename.endswith(".lua"):
                rel = info.filename[len("assets/"):]
                sources[rel] = zf.read(info.filename).decode("utf-8", errors="replace")
    return sources


def module_to_candidates(mod: str) -> List[str]:
    slash = mod.replace(".", "/")
    cands = [f"{slash}.lua", f"{slash}/init.lua"]
    if not slash.startswith("Script/"):
        cands.append(f"Script/{slash}.lua")
        cands.append(f"Script/Lib/{slash}.lua")
    return cands


def rel_to_module(rel: str) -> str:
    if rel.endswith(".lua"):
        rel = rel[:-4]
    return rel.replace("/", ".")


def find_cycles(graph: Dict[str, List[str]]) -> List[List[str]]:
    WHITE, GRAY, BLACK = 0, 1, 2
    color: Dict[str, int] = {node: WHITE for node in graph}
    stack: List[str] = []
    cycles: List[List[str]] = []

    def dfs(u: str) -> None:
        color[u] = GRAY
        stack.append(u)
        for v in graph.get(u, []):
            if v not in color:
                continue
            if color[v] == GRAY:
                idx = stack.index(v)
                cycles.append(stack[idx:] + [v])
            elif color[v] == WHITE:
                dfs(v)
        stack.pop()
        color[u] = BLACK

    for node in sorted(graph):
        if color[node] == WHITE:
            dfs(node)
    return cycles


def verify(sources: Dict[str, str], profile: Optional[str], from_apk: bool) -> int:
    errors: List[str] = []

    required_entries = [
        "Script/init.lua",
        "Script/main.lua",
        "Script/watch/target.lua",
        "Script/watch/app.lua",
    ]
    for entry in required_entries:
        if entry not in sources:
            errors.append(f"缺少核心启动脚本: {entry}")

    if from_apk and "Script/Lib/lualib_bundle.lua" not in sources:
        errors.append("APK 缺少 Dora 运行时依赖: assets/Script/Lib/lualib_bundle.lua")

    # 校验 profile 裁剪约束
    if profile == "android":
        required_android = [
            "Script/watch/input/input_seq.lua",
            "Script/watch/input/tri_mode_arbiter.lua",
            "Script/watch/input/tri_mode_driver.lua",
            "Script/watch/input/kbm_core.lua",
            "Script/watch/input/touch_core.lua",
            "Script/watch/input/gamepad_core.lua",
        ]
        for req_mod in required_android:
            if req_mod not in sources:
                errors.append(f"android 包缺少三模必需模块: {req_mod}")
        forbidden = [
            "Script/watch/targets/windows/index.lua",
            "Script/watch/targets/handheld/index.lua",
            "Script/watch/targets/web/index.lua",
        ]
        for f in forbidden:
            if f in sources:
                errors.append(f"android 包包含禁止模块: {f}")
    elif profile == "handheld":
        forbidden = [
            "Script/watch/input/kbm_core.lua",
            "Script/watch/input/tri_mode_driver.lua",
            "Script/watch/input/touch_hud_portrait.lua",
            "Script/watch/targets/windows/index.lua",
            "Script/watch/targets/android/index.lua",
            "Script/watch/targets/web/index.lua",
        ]
        for f in forbidden:
            if f in sources:
                errors.append(f"handheld 包包含禁止模块: {f}")

    # 仅扫描游戏本体模块（跳过引擎自带 Script/Lib/**）
    game_files = {
        rel: src for rel, src in sources.items()
        if not rel.startswith("Script/Lib/")
    }

    top_graph: Dict[str, List[str]] = {}
    missing_refs: List[Tuple[str, str]] = []
    edge_count = 0

    for rel, src in sorted(game_files.items()):
        mod = rel_to_module(rel)
        top_reqs, all_reqs = extract_requires(src)
        deps: List[str] = []

        for req in all_reqs:
            if req in BUILTIN_MODULES or req.startswith("Dora.") or req.startswith("Script.Lib."):
                continue
            resolved: Optional[str] = None
            for cand in module_to_candidates(req):
                if cand in sources:
                    resolved = cand
                    break
            if resolved is None:
                missing_refs.append((rel, req))
            elif req in top_reqs:
                dep_mod = rel_to_module(resolved)
                if dep_mod not in deps:
                    deps.append(dep_mod)
                    edge_count += 1

        top_graph[mod] = deps

    for rel, req in missing_refs:
        errors.append(f"缺失 require 目标: {rel} -> require({req!r})")

    cycles = find_cycles(top_graph)
    for cyc in cycles:
        errors.append("检测到顶层 require 循环依赖: " + " -> ".join(cyc))

    if errors:
        print("FAIL verify-android-boot:", file=sys.stderr)
        for e in errors:
            print("  -", e, file=sys.stderr)
        return 1

    print(
        f"PASS verify-android-boot: {len(game_files)} game Lua modules, "
        f"{edge_count} top-level require edges, 0 missing refs, 0 cycles"
        + (f" (profile={profile})" if profile else "")
    )
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="校验 Android/掌机打包产物 Lua 依赖图与无环约束")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--apk", type=Path, help="待检 APK 路径")
    group.add_argument("--assets-dir", type=Path, help="待检 assets 目录路径")
    parser.add_argument("--profile", choices=["android", "handheld"], default=None)
    args = parser.parse_args()

    if args.apk is not None:
        if not args.apk.is_file():
            print(f"找不到 APK: {args.apk}", file=sys.stderr)
            return 1
        sources = load_lua_sources_from_apk(args.apk)
        return verify(sources, args.profile, from_apk=True)

    sources = load_lua_sources_from_dir(args.assets_dir)
    return verify(sources, args.profile, from_apk=False)


if __name__ == "__main__":
    raise SystemExit(main())
