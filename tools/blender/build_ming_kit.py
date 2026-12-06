#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""《向西守望》明代温州宁村所 3D 建筑套件与程序化 PBR 材质库 (Blender 4.2.9 LTS).

坐标系严格遵循 3d_contract.md 单一真源:
- 1m = 52u (U2M = 1 / 52)
- Blender X = game_x / 52
- Blender Y = game_depth / 52   (导出 glTF Y-up 时映射为 glTF_Z = -game_depth / 52)
- Blender Z = game_y / 52       (高度向上 -> glTF_Y = game_y / 52)
- 相机位于 -Y 侧 (glTF +Z) 略俯视看向 +Y 背景建筑侧 (glTF -Z)。
"""

from __future__ import annotations

import io
import math
import zipfile
from pathlib import Path
from typing import Dict, List, Optional, Sequence, Tuple

import bmesh
import bpy
import numpy as np
from mathutils import Vector

# ----------------------------------------------------------------------------
# 黄金米制常量与纵深真源 (3d_contract.md)
# ----------------------------------------------------------------------------

UNITS_PER_METER = 52.0
U2M = 1.0 / UNITS_PER_METER

LANE_SPACING = 60.0
LANE_MARGIN = 35.0
LANE_DEPTH = {"lower": -LANE_SPACING, "middle": 0.0, "upper": LANE_SPACING}
LANE_ROAD = (-95.0, 95.0)

OUTSIDE_DEPTH = (-140.0, 115.0)
VILLAGE_DEPTH = (-130.0, 95.0)
FOREST_DEPTH = (-140.0, 100.0)
TOWER_DEPTH = (-108.0, 110.0)
MUSEUM_DEPTH = (-115.0, 115.0)


def u(val: float) -> float:
    return float(val) * U2M


def lane_ranges(lanes: Sequence[str]) -> List[Tuple[float, float]]:
    ordered = ("lower", "middle", "upper")
    out: List[List[float]] = []
    run: Optional[List[float]] = None
    for ln in ordered:
        if ln not in lanes:
            run = None
            continue
        c = LANE_DEPTH[ln]
        if run is None:
            run = [c - LANE_MARGIN, c + LANE_MARGIN]
            out.append(run)
        else:
            run[1] = c + LANE_MARGIN
    return [(a, b) for a, b in out]


def det_rand(seed: int) -> float:
    n = (int(seed) * 374761393 + 668265263) & 0xFFFFFFFF
    n = ((n ^ (n >> 13)) * 1274126177) & 0xFFFFFFFF
    return ((n ^ (n >> 16)) & 0xFFFFFF) / 16777216.0


def det_range(seed: int, lo: float, hi: float) -> float:
    return lo + (hi - lo) * det_rand(seed)


# ----------------------------------------------------------------------------
# 向量化周期噪声与精致程序化 24-bit RGB 明代 PBR 纹理生成器
# ----------------------------------------------------------------------------

def _tile_noise(size: int, period: int, seed: int) -> np.ndarray:
    rng = np.random.default_rng(seed)
    grid = rng.random((period, period), dtype=np.float32)
    coords = (np.arange(size, dtype=np.float32) / size) * period
    i0 = np.floor(coords).astype(np.int32) % period
    i1 = (i0 + 1) % period
    f = coords - np.floor(coords)
    s = f * f * (3.0 - 2.0 * f)
    sy = s[:, None]
    sx = s[None, :]
    g00 = grid[np.ix_(i0, i0)]
    g10 = grid[np.ix_(i0, i1)]
    g01 = grid[np.ix_(i1, i0)]
    g11 = grid[np.ix_(i1, i1)]
    nx0 = g00 + (g10 - g00) * sx
    nx1 = g01 + (g11 - g01) * sx
    return nx0 + (nx1 - nx0) * sy


def _fbm(size: int, base_p: int, seed: int, octaves: int = 4) -> np.ndarray:
    val = np.zeros((size, size), dtype=np.float32)
    amp = 0.55
    total = 0.0
    p = base_p
    for o in range(octaves):
        val += amp * _tile_noise(size, min(size // 2, p), seed + o * 97)
        total += amp
        p *= 2
        amp *= 0.5
    return val / max(1e-6, total)


def _height_to_normal(height: np.ndarray, strength: float = 2.2) -> np.ndarray:
    dx = (np.roll(height, -1, axis=1) - np.roll(height, 1, axis=1)) * 0.5 * strength
    dy = (np.roll(height, -1, axis=0) - np.roll(height, 1, axis=0)) * 0.5 * strength
    nx = -dx
    ny = -dy
    nz = np.ones_like(height, dtype=np.float32)
    inv = 1.0 / np.sqrt(nx * nx + ny * ny + nz * nz + 1e-8)
    rgb = np.stack([nx * inv * 0.5 + 0.5, ny * inv * 0.5 + 0.5, nz * inv * 0.5 + 0.5], axis=-1)
    return np.clip(rgb, 0.0, 1.0).astype(np.float32)


def _pack_mr(rough: np.ndarray, metal: np.ndarray) -> np.ndarray:
    r = np.ones_like(rough, dtype=np.float32)
    return np.clip(np.stack([r, rough, metal], axis=-1), 0.0, 1.0).astype(np.float32)


def _downsample2x(arr: np.ndarray) -> np.ndarray:
    h, w, c = arr.shape
    return arr.reshape(h // 2, 2, w // 2, 2, c).mean(axis=(1, 3)).astype(np.float32)


# 共享明代 PBR 材质配置: (uv_scale, double_sided, emissive_rgb_or_None)
MATERIAL_META: Dict[str, Tuple[float, bool, Optional[Tuple[float, float, float]]]] = {
    "M_ming_brick":            (0.55, False, None),
    "M_ming_brick_dark":       (0.55, False, None),
    "M_ming_plaster":          (0.38, False, None),
    "M_ming_tile":             (1.00, False, None),
    "M_ming_wood":             (0.68, False, None),
    "M_ming_wood_dark":        (0.68, False, None),
    "M_ming_flagstone":        (0.48, False, None),
    "M_ming_earth":            (0.50, False, None),
    "M_ming_soft_soil":        (0.75, False, None),
    "M_ming_hard_brick_floor": (0.82, False, None),
    "M_ming_moss_rock":        (0.36, False, None),
    "M_ming_bark":             (0.75, False, None),
    "M_ming_pine":             (0.85, False, None),
    "M_ming_cloth":            (1.10, True,  None),
    "M_ming_iron":             (1.10, False, None),
    "M_ming_water":            (0.42, False, (0.04, 0.09, 0.14)),
    "M_ming_glow_warm":        (1.00, False, (1.00, 0.72, 0.28)),
    "M_ming_sky":              (1.00, True,  (0.08, 0.13, 0.22)),
    "M_museum_terrazzo":       (0.52, False, None),
    "M_museum_wall":           (0.38, False, None),
    "M_museum_bronze":         (0.82, False, None),
    "M_museum_glass":          (0.22, True,  (0.14, 0.18, 0.25)),
    "M_museum_light":          (1.00, False, (0.98, 0.88, 0.68)),
}

_TEX_CACHE: Dict[str, Tuple[np.ndarray, np.ndarray, np.ndarray]] = {}


def _synth_pbr_arrays(name: str) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """合成写实克制的明代 24-bit RGB PBR 贴图 (Albedo + Normal + MetallicRoughness)。"""
    if name in _TEX_CACHE:
        return _TEX_CACHE[name]

    hero = name in ("M_ming_brick", "M_ming_flagstone", "M_ming_plaster", "M_ming_wood", "M_museum_terrazzo")
    S = 512 if hero else (128 if name in ("M_ming_glow_warm", "M_museum_glass", "M_museum_light") else 256)
    yy, xx = np.mgrid[0:S, 0:S].astype(np.float32) / S

    metal = np.full((S, S), 0.02, dtype=np.float32)
    rough = np.full((S, S), 0.84, dtype=np.float32)
    height = np.full((S, S), 0.5, dtype=np.float32)
    n_strength = 2.0

    if name in ("M_ming_brick", "M_ming_brick_dark"):
        dark = (name == "M_ming_brick_dark")
        rows = 10.0
        cols = 5.0
        rv = (yy * rows) % 1.0
        row_i = np.floor(yy * rows).astype(np.int32)
        u_shift = xx * cols + (row_i % 2) * 0.5
        bu = u_shift % 1.0
        col_i = np.floor(u_shift).astype(np.int32) % int(cols)

        rng = np.random.default_rng(109 if dark else 101)
        b_var = rng.uniform(-0.08, 0.08, (int(rows), int(cols))).astype(np.float32)
        b_warm = rng.uniform(-0.03, 0.03, (int(rows), int(cols))).astype(np.float32)
        per_brick = b_var[row_i % int(rows), col_i]
        per_warm = b_warm[row_i % int(rows), col_i]

        # 柔和自然灰缝（绝不画死黑网格线！）
        mortar_mask = (rv < 0.055) | (rv > 0.96) | (bu < 0.032) | (bu > 0.978)
        grain = _fbm(S, 14, 203 if dark else 201, 4)
        weather = _fbm(S, 4, 211, 3)

        base = np.array([0.24, 0.26, 0.30] if dark else [0.36, 0.39, 0.43], dtype=np.float32)
        shade = (0.82 + grain * 0.30 + per_brick) * (0.84 + 0.28 * weather)
        alb = base[None, None, :] * shade[:, :, None]
        alb[:, :, 0] += per_warm * 0.4
        alb[:, :, 2] -= per_warm * 0.3
        mortar_col = base * (0.64 if dark else 0.60)
        alb = np.where(mortar_mask[:, :, None], mortar_col[None, None, :] * (0.85 + 0.25 * grain[:, :, None]), alb)
        # 温和海防潮气与青苔微渍
        moss_m = np.clip((weather - 0.64) * 1.4, 0.0, 0.32) * (~mortar_mask)
        alb[:, :, 0] = alb[:, :, 0] * (1.0 - moss_m) + 0.18 * moss_m
        alb[:, :, 1] = alb[:, :, 1] * (1.0 - moss_m) + 0.24 * moss_m
        alb[:, :, 2] = alb[:, :, 2] * (1.0 - moss_m) + 0.20 * moss_m

        height = np.where(mortar_mask, 0.26 + grain * 0.10, 0.58 + grain * 0.26 + per_brick * 0.4)
        rough = np.where(mortar_mask, 0.94, np.clip(0.76 + grain * 0.14 - weather * 0.10, 0.58, 0.92))
        metal[:] = 0.03
        n_strength = 2.4

    elif name == "M_ming_plaster":
        grain = _fbm(S, 6, 301, 4)
        fine = _fbm(S, 24, 307, 3)
        rain_streak = _tile_noise(S, 20, 313) * 0.35 + _fbm(S, 5, 317, 3) * 0.65
        base = np.array([0.62, 0.61, 0.58], dtype=np.float32)
        shade = 0.84 + grain * 0.22 + (fine - 0.5) * 0.07 - np.clip(rain_streak - 0.58, 0.0, 0.38) * 0.34
        alb = base[None, None, :] * shade[:, :, None]
        peel = (grain < 0.21)
        alb = np.where(peel[:, :, None], alb * 0.76, alb)
        height = np.where(peel, 0.38 + fine * 0.10, 0.58 + fine * 0.14 + grain * 0.12)
        rough = np.clip(0.84 + fine * 0.10, 0.76, 0.95)
        n_strength = 1.6

    elif name == "M_ming_tile":
        flutes = 10.0
        courses = 6.0
        u_wave = np.sin(xx * flutes * 2.0 * math.pi)
        course_v = (yy * courses) % 1.0
        lap_shadow = (course_v < 0.10)
        grain = _fbm(S, 12, 401, 3)
        base = np.array([0.23, 0.26, 0.30], dtype=np.float32)
        shade = (0.76 + 0.26 * (u_wave * 0.5 + 0.5) + grain * 0.18) * np.where(lap_shadow, 0.68, 1.0)
        alb = base[None, None, :] * shade[:, :, None]
        height = 0.45 + 0.36 * (u_wave * 0.5 + 0.5) - np.where(lap_shadow, 0.18, 0.0) + grain * 0.08
        rough = np.clip(0.62 + grain * 0.20, 0.48, 0.86)
        metal[:] = 0.05
        n_strength = 3.8

    elif name in ("M_ming_wood", "M_ming_wood_dark"):
        dark = (name == "M_ming_wood_dark")
        # 温润沧桑老杉木：细腻竖向木纤维 + 柔和板缝，彻底摒弃夸张波浪条纹！
        planks = 5.0
        pu = (xx * planks) % 1.0
        p_idx = np.floor(xx * planks).astype(np.int32)
        seam = (pu < 0.022) | (pu > 0.982)
        rng = np.random.default_rng(509 if dark else 501)
        p_var = rng.uniform(-0.06, 0.06, int(planks)).astype(np.float32)[p_idx]
        # 细长纤维沿 Y 拉伸
        fiber_hi = _tile_noise(S, 48, 523 if dark else 519) * 0.5 + _tile_noise(S, 24, 541) * 0.5
        # 沿竖向混合柔和年轮
        streak = _fbm(S, 10, 513 if dark else 511, 3)
        ring = 0.5 + 0.5 * np.sin((xx * 18.0 + streak * 1.15) * 2.0 * math.pi)
        weather = _fbm(S, 5, 557, 3)

        base = np.array([0.21, 0.16, 0.12] if dark else [0.36, 0.28, 0.20], dtype=np.float32)
        shade = (0.80 + ring * 0.12 + fiber_hi * 0.14 + p_var) * (0.86 + 0.24 * weather)
        alb = base[None, None, :] * shade[:, :, None]
        alb = np.where(seam[:, :, None], base[None, None, :] * 0.52, alb)
        height = np.where(seam, 0.24, 0.54 + ring * 0.14 + fiber_hi * 0.16)
        rough = np.where(seam, 0.94, np.clip((0.78 if dark else 0.70) + fiber_hi * 0.14, 0.56, 0.90))
        n_strength = 1.8

    elif name == "M_ming_flagstone":
        # 江南雨夜青石板：柔和浅灰缝 + 细腻石纹 + 真实雨渍低粗糙度微反光
        rows = 5.0
        cols = 3.0
        rv = (yy * rows) % 1.0
        ri = np.floor(yy * rows).astype(np.int32)
        ush = xx * cols + (ri % 2) * 0.45
        bu = ush % 1.0
        ci = np.floor(ush).astype(np.int32) % int(cols)
        rng = np.random.default_rng(601)
        s_var = rng.uniform(-0.07, 0.07, (int(rows), int(cols))).astype(np.float32)[ri % int(rows), ci]
        joint = (rv < 0.042) | (rv > 0.968) | (bu < 0.030) | (bu > 0.978)
        rim = (~joint) & ((rv < 0.08) | (bu < 0.055))
        grain = _fbm(S, 10, 607, 4)
        puddle = _fbm(S, 4, 613, 3)
        wet = np.clip((puddle - 0.50) * 2.2, 0.0, 1.0) * (~joint)

        base = np.array([0.34, 0.38, 0.43], dtype=np.float32)
        shade = (0.82 + grain * 0.26 + s_var) * np.where(rim, 1.09, 1.0) * (1.0 - wet * 0.16)
        alb = base[None, None, :] * shade[:, :, None]
        alb = np.where(joint[:, :, None], base[None, None, :] * 0.50, alb)
        height = np.where(joint, 0.22, 0.58 + grain * 0.22 + s_var * 0.4)
        rough = np.where(joint, 0.92, np.clip(0.66 - wet * 0.38 + grain * 0.10, 0.22, 0.84))
        metal[:] = 0.04 + wet * 0.06
        n_strength = 2.4

    elif name == "M_ming_hard_brick_floor":
        # 空村硬砖地：清脆拼缝 + 明亮斜边，与暗哑软土在黑白灰度下亦 100% 区分
        rows = 8.0
        cols = 4.0
        rv = (yy * rows) % 1.0
        ri = np.floor(yy * rows).astype(np.int32)
        ush = xx * cols + (ri % 2) * 0.5
        bu = ush % 1.0
        ci = np.floor(ush).astype(np.int32) % int(cols)
        rng = np.random.default_rng(641)
        b_var = rng.uniform(-0.05, 0.06, (int(rows), int(cols))).astype(np.float32)[ri % int(rows), ci]
        joint = (rv < 0.07) | (rv > 0.95) | (bu < 0.045) | (bu > 0.965)
        bright_edge = (~joint) & ((rv < 0.15) | (bu < 0.10))
        grain = _fbm(S, 12, 647, 3)
        base = np.array([0.48, 0.51, 0.55], dtype=np.float32)
        shade = (0.88 + grain * 0.20 + b_var) * np.where(bright_edge, 1.15, 1.0)
        alb = np.clip(base[None, None, :] * shade[:, :, None], 0.0, 0.90)
        alb = np.where(joint[:, :, None], np.array([0.19, 0.20, 0.23], dtype=np.float32), alb)
        height = np.where(joint, 0.18, 0.65 + grain * 0.16)
        rough = np.where(joint, 0.94, np.clip(0.58 + grain * 0.14, 0.46, 0.76))
        n_strength = 2.8

    elif name == "M_ming_earth":
        n1 = _fbm(S, 6, 701, 4)
        n2 = _fbm(S, 18, 709, 3)
        base = np.array([0.34, 0.29, 0.23], dtype=np.float32)
        shade = 0.74 + n1 * 0.34 + (n2 - 0.5) * 0.16
        alb = base[None, None, :] * shade[:, :, None]
        # 细微青草苔痕点缀，自然柔和
        moss = np.clip((n1 - 0.62) * 1.4, 0.0, 0.35)
        alb[:, :, 0] = alb[:, :, 0] * (1.0 - moss) + 0.18 * moss
        alb[:, :, 1] = alb[:, :, 1] * (1.0 - moss) + 0.24 * moss
        alb[:, :, 2] = alb[:, :, 2] * (1.0 - moss) + 0.16 * moss
        height = 0.44 + n1 * 0.30 + n2 * 0.20
        rough = np.clip(0.86 + n1 * 0.10, 0.78, 0.96)
        n_strength = 2.2

    elif name == "M_ming_soft_soil":
        n1 = _fbm(S, 10, 733, 4)
        clod = _fbm(S, 28, 739, 3)
        base = np.array([0.21, 0.17, 0.13], dtype=np.float32)
        shade = 0.70 + n1 * 0.30 + (clod - 0.5) * 0.22
        alb = base[None, None, :] * shade[:, :, None]
        height = 0.36 + n1 * 0.30 + clod * 0.26
        rough[:] = 0.96
        n_strength = 2.8

    elif name == "M_ming_moss_rock":
        # 写实浙东湿润海防花岗岩与青苔（柔和自然层理，彻底消除生硬卡通黑边！）
        rock = _fbm(S, 5, 809, 4)
        strata = _fbm(S, 12, 811, 4)
        moss = _fbm(S, 4, 821, 3)
        # 柔和岩理层次
        layer = 0.5 + 0.5 * np.sin((yy * 5.0 + rock * 1.8) * math.pi)
        base = np.array([0.26, 0.29, 0.31], dtype=np.float32)
        shade = 0.72 + rock * 0.34 + strata * 0.18 + (layer - 0.5) * 0.12
        alb = base[None, None, :] * shade[:, :, None]
        # 渐变柔和暗绿青苔
        m = np.clip((moss - 0.48) * 1.65, 0.0, 0.62)
        alb[:, :, 0] = alb[:, :, 0] * (1.0 - m) + 0.14 * m
        alb[:, :, 1] = alb[:, :, 1] * (1.0 - m) + 0.23 * m
        alb[:, :, 2] = alb[:, :, 2] * (1.0 - m) + 0.16 * m
        height = 0.38 + rock * 0.36 + strata * 0.22
        rough = np.clip(0.84 + strata * 0.10 - m * 0.08, 0.70, 0.95)
        n_strength = 2.6

    elif name == "M_ming_bark":
        warp = _fbm(S, 6, 907, 3)
        ridge = 0.5 + 0.5 * np.sin((xx * 16.0 + warp * 2.2) * math.pi)
        scale = _fbm(S, 20, 911, 3)
        base = np.array([0.26, 0.20, 0.15], dtype=np.float32)
        shade = 0.66 + ridge * 0.34 + scale * 0.18
        alb = base[None, None, :] * shade[:, :, None]
        height = 0.28 + ridge * 0.44 + scale * 0.22
        rough[:] = 0.92
        n_strength = 3.2

    elif name == "M_ming_pine":
        clump = _fbm(S, 8, 941, 4)
        needles = _fbm(S, 28, 947, 3)
        base = np.array([0.14, 0.25, 0.18], dtype=np.float32)
        shade = 0.66 + clump * 0.42 + (needles - 0.5) * 0.24
        alb = base[None, None, :] * shade[:, :, None]
        alb[:, :, 1] += clump * 0.035
        height = 0.35 + clump * 0.38 + needles * 0.24
        rough = np.clip(0.86 + needles * 0.08, 0.78, 0.95)
        n_strength = 2.8

    elif name == "M_ming_cloth":
        weave = 0.5 + 0.22 * np.sin(xx * 64.0 * math.pi) + 0.22 * np.sin(yy * 64.0 * math.pi)
        fold = _fbm(S, 5, 1009, 3)
        base = np.array([0.55, 0.49, 0.39], dtype=np.float32)
        shade = 0.78 + fold * 0.28 + (weave - 0.5) * 0.10
        alb = base[None, None, :] * shade[:, :, None]
        height = 0.42 + fold * 0.30 + weave * 0.16
        rough[:] = 0.92
        n_strength = 1.9

    elif name == "M_ming_iron":
        ham = _fbm(S, 14, 1103, 4)
        base = np.array([0.23, 0.26, 0.30], dtype=np.float32)
        alb = base[None, None, :] * (0.76 + ham * 0.34)[:, :, None]
        height = 0.45 + ham * 0.30
        rough = np.clip(0.36 + ham * 0.20, 0.28, 0.62)
        metal[:] = 0.80
        n_strength = 1.8

    elif name == "M_ming_water":
        w1 = np.sin((xx * 7.0 + yy * 3.0) * 2.0 * math.pi)
        w2 = np.sin((yy * 11.0 - xx * 4.0) * 2.0 * math.pi)
        n1 = _fbm(S, 8, 1201, 3)
        ripple = 0.5 + 0.20 * w1 + 0.16 * w2 + (n1 - 0.5) * 0.20
        base = np.array([0.09, 0.18, 0.28], dtype=np.float32)
        alb = base[None, None, :] * (0.78 + ripple * 0.40)[:, :, None]
        height = ripple
        rough = np.clip(0.12 + n1 * 0.08, 0.08, 0.24)
        metal[:] = 0.22
        n_strength = 1.4

    elif name == "M_ming_glow_warm":
        dx = (xx - 0.5) * 2.0
        dy = (yy - 0.5) * 2.0
        rad = np.clip(1.0 - (dx * dx + dy * dy) * 0.32, 0.48, 1.0)
        alb = np.stack([
            np.clip(1.00 * rad, 0.0, 1.0),
            np.clip(0.76 * rad, 0.0, 1.0),
            np.clip(0.34 * rad, 0.0, 1.0),
        ], axis=-1).astype(np.float32)
        rough[:] = 0.65
        n_strength = 0.3

    elif name == "M_ming_sky":
        H, W = 256, 512
        vy, _ = np.mgrid[0:H, 0:W].astype(np.float32)
        t = vy / H
        cloud = _fbm(H, 4, 1301, 3)
        cloud = np.tile(cloud, (1, 2))
        hor = np.array([0.13, 0.20, 0.32], dtype=np.float32)
        zen = np.array([0.03, 0.06, 0.12], dtype=np.float32)
        w_t = np.power(np.clip(t, 0.0, 1.0), 0.68)[:, :, None]
        alb = hor[None, None, :] * (1.0 - w_t) + zen[None, None, :] * w_t
        alb += (cloud[:, :, None] - 0.5) * 0.04 * (1.0 - w_t * 0.6)
        alb = np.clip(alb, 0.0, 1.0).astype(np.float32)
        nrm = np.full((H, W, 3), [0.5, 0.5, 1.0], dtype=np.float32)
        mr = np.full((H, W, 3), [1.0, 0.98, 0.0], dtype=np.float32)
        _TEX_CACHE[name] = (alb, nrm, mr)
        return alb, nrm, mr

    elif name == "M_museum_terrazzo":
        fine = _fbm(S, 14, 1409, 3)
        fleck = _tile_noise(S, 64, 1423)
        fleck2 = _tile_noise(S, 48, 1427)
        grid = (xx < 0.010) | (yy < 0.010)
        base = np.array([0.44, 0.46, 0.48], dtype=np.float32)
        alb = base[None, None, :] * (0.90 + fine * 0.14)[:, :, None]
        alb = np.where((fleck > 0.85)[:, :, None], alb * 1.16, alb)
        alb = np.where((fleck2 < 0.13)[:, :, None], alb * 0.80, alb)
        alb = np.where(grid[:, :, None], np.array([0.28, 0.26, 0.23], dtype=np.float32), alb)
        height = np.where(grid, 0.28, 0.55 + fine * 0.06)
        rough = np.where(grid, 0.68, np.clip(0.34 + fine * 0.10, 0.26, 0.48))
        metal = np.where(grid, 0.35, 0.05).astype(np.float32)
        n_strength = 1.0

    elif name == "M_museum_wall":
        grain = _fbm(S, 10, 1511, 4)
        seam_y = ((yy * 4.0) % 1.0) < 0.012
        seam_x = ((xx * 2.0) % 1.0) < 0.010
        seam = seam_y | seam_x
        base = np.array([0.26, 0.28, 0.31], dtype=np.float32)
        alb = base[None, None, :] * (0.88 + grain * 0.18)[:, :, None]
        alb = np.where(seam[:, :, None], base[None, None, :] * 0.72, alb)
        height = np.where(seam, 0.36, 0.56 + grain * 0.10)
        rough = np.clip(0.76 + grain * 0.10, 0.66, 0.88)
        n_strength = 1.1

    elif name == "M_museum_bronze":
        brush = _fbm(S, 24, 1601, 3) * 0.4 + _tile_noise(S, 8, 1607) * 0.6
        base = np.array([0.52, 0.41, 0.28], dtype=np.float32)
        alb = base[None, None, :] * (0.84 + brush * 0.26)[:, :, None]
        height = 0.50 + brush * 0.12
        rough = np.clip(0.30 + brush * 0.14, 0.22, 0.48)
        metal[:] = 0.84
        n_strength = 0.9

    elif name == "M_museum_glass":
        t = yy
        low = np.array([0.38, 0.30, 0.26], dtype=np.float32)
        high = np.array([0.14, 0.20, 0.32], dtype=np.float32)
        alb = low[None, None, :] * (1.0 - t[:, :, None]) + high[None, None, :] * t[:, :, None]
        rough[:] = 0.12
        metal[:] = 0.22
        n_strength = 0.2

    elif name == "M_museum_light":
        alb = np.full((S, S, 3), [0.98, 0.92, 0.78], dtype=np.float32)
        rough[:] = 0.40
        n_strength = 0.2

    else:
        alb = np.full((S, S, 3), [0.5, 0.5, 0.5], dtype=np.float32)

    alb = np.clip(alb, 0.0, 1.0).astype(np.float32)
    nrm = _height_to_normal(height, n_strength)
    mr = _pack_mr(rough, metal)

    if hero and S == 512:
        nrm = _downsample2x(nrm)
        mr = _downsample2x(mr)

    _TEX_CACHE[name] = (alb, nrm, mr)
    return alb, nrm, mr


def _make_blender_image(img_name: str, rgb: np.ndarray, colorspace: str) -> bpy.types.Image:
    h, w, _ = rgb.shape
    img = bpy.data.images.new(img_name, width=w, height=h, alpha=False)
    img.colorspace_settings.name = colorspace
    rgba = np.ones((h, w, 4), dtype=np.float32)
    rgba[:, :, :3] = rgb
    img.pixels.foreach_set(rgba.ravel())
    img.pack()
    return img


def get_or_create_material(name: str) -> bpy.types.Material:
    if name in bpy.data.materials:
        return bpy.data.materials[name]

    _, double_sided, emissive = MATERIAL_META[name]
    alb, nrm, mr = _synth_pbr_arrays(name)

    mat = bpy.data.materials.new(name=name)
    mat.use_nodes = True
    mat.use_backface_culling = not double_sided
    nt = mat.node_tree
    bsdf = nt.nodes["Principled BSDF"]

    t_alb = nt.nodes.new("ShaderNodeTexImage")
    t_alb.image = _make_blender_image(f"{name}_alb", alb, "sRGB")
    nt.links.new(t_alb.outputs["Color"], bsdf.inputs["Base Color"])

    t_mr = nt.nodes.new("ShaderNodeTexImage")
    t_mr.image = _make_blender_image(f"{name}_mr", mr, "Non-Color")
    sep = nt.nodes.new("ShaderNodeSeparateColor")
    nt.links.new(t_mr.outputs["Color"], sep.inputs["Color"])
    nt.links.new(sep.outputs["Green"], bsdf.inputs["Roughness"])
    nt.links.new(sep.outputs["Blue"], bsdf.inputs["Metallic"])

    if name not in ("M_ming_sky", "M_ming_glow_warm", "M_museum_light"):
        t_nrm = nt.nodes.new("ShaderNodeTexImage")
        t_nrm.image = _make_blender_image(f"{name}_nrm", nrm, "Non-Color")
        nmap = nt.nodes.new("ShaderNodeNormalMap")
        nmap.inputs["Strength"].default_value = 0.80
        nt.links.new(t_nrm.outputs["Color"], nmap.inputs["Color"])
        nt.links.new(nmap.outputs["Normal"], bsdf.inputs["Normal"])

    if emissive is not None:
        bsdf.inputs["Emission Color"].default_value = (emissive[0], emissive[1], emissive[2], 1.0)
        bsdf.inputs["Emission Strength"].default_value = 1.0

    return mat


# ----------------------------------------------------------------------------
# 明代建筑与自然地形精雕 BMesh 构建器 (杜绝共面 z-fight，追求雕塑级剪影)
# ----------------------------------------------------------------------------

class MingMapBuilder:
    def __init__(self, map_name: str):
        self.map_name = map_name
        self.bms: Dict[str, bmesh.types.BMesh] = {}
        self.landmarks: List[dict] = []

    def _bm(self, mat: str) -> bmesh.types.BMesh:
        bm = self.bms.get(mat)
        if bm is None:
            bm = bmesh.new()
            self.bms[mat] = bm
        return bm

    def mark_landmark(self, name: str, x_u: float, depth_u: float, expected_y_u: float):
        self.landmarks.append({
            "name": name,
            "x_u": round(x_u, 2),
            "depth_u": round(depth_u, 2),
            "expected_y_u": round(expected_y_u, 2),
        })

    def _add_face_checked(self, bm: bmesh.types.BMesh, verts: Sequence[bmesh.types.BMVert], smooth: bool):
        try:
            f = bm.faces.new(verts)
            f.smooth = smooth
            return f
        except ValueError:
            return None

    # ---- 基础几何 ----

    def hex8(self, mat: str, pts8: Sequence[Tuple[float, float, float]], smooth: bool = False):
        bm = self._bm(mat)
        vs = [bm.verts.new(p) for p in pts8]
        quads = (
            (0, 2, 3, 1),
            (4, 5, 7, 6),
            (0, 4, 6, 2),
            (1, 3, 7, 5),
            (0, 1, 5, 4),
            (2, 6, 7, 3),
        )
        for q in quads:
            self._add_face_checked(bm, (vs[q[0]], vs[q[1]], vs[q[2]], vs[q[3]]), smooth)

    def box(self, mat: str, x0: float, x1: float, y0: float, y1: float, z0: float, z1: float, smooth: bool = False):
        if x1 <= x0 + 1e-5 or y1 <= y0 + 1e-5 or z1 <= z0 + 1e-5:
            return
        pts = [
            (x0, y0, z0), (x1, y0, z0), (x0, y1, z0), (x1, y1, z0),
            (x0, y0, z1), (x1, y0, z1), (x0, y1, z1), (x1, y1, z1),
        ]
        self.hex8(mat, pts, smooth=smooth)

    def taper_box(
        self, mat: str, x0: float, x1: float, y0: float, y1: float, z0: float, z1: float,
        in_x0: float = 0.0, in_x1: float = 0.0, in_y0: float = 0.0, in_y1: float = 0.0,
        z1_front: Optional[float] = None, z1_back: Optional[float] = None,
        z1_left: Optional[float] = None, z1_right: Optional[float] = None,
        smooth: bool = False,
    ):
        tx0, tx1 = x0 + in_x0, x1 - in_x1
        ty0, ty1 = y0 + in_y0, y1 - in_y1
        zf = z1 if z1_front is None else z1_front
        zb = z1 if z1_back is None else z1_back
        if z1_left is not None or z1_right is not None:
            zl = z1 if z1_left is None else z1_left
            zr = z1 if z1_right is None else z1_right
            z_fl, z_fr, z_bl, z_br = zl, zr, zl, zr
        else:
            z_fl, z_fr, z_bl, z_br = zf, zf, zb, zb
        pts = [
            (x0, y0, z0), (x1, y0, z0), (x0, y1, z0), (x1, y1, z0),
            (tx0, ty0, z_fl), (tx1, ty0, z_fr), (tx0, ty1, z_bl), (tx1, ty1, z_br),
        ]
        self.hex8(mat, pts, smooth=smooth)

    def bevel_box(
        self, mat: str, x0: float, x1: float, y0: float, y1: float, z0: float, z1: float,
        bevel: float = 0.025, bottom_bevel: bool = False,
    ):
        dx, dy, dz = x1 - x0, y1 - y0, z1 - z0
        if dx <= 1e-4 or dy <= 1e-4 or dz <= 1e-4:
            return
        b = min(bevel, dx * 0.24, dy * 0.24, dz * 0.30)
        if b < 0.004:
            self.box(mat, x0, x1, y0, y1, z0, z1)
            return
        z_bot = z0 + b if bottom_bevel else z0
        z_top = z1 - b
        if bottom_bevel:
            self.taper_box(mat, x0 + b, x1 - b, y0 + b, y1 - b, z0, z_bot,
                           in_x0=-b, in_x1=-b, in_y0=-b, in_y1=-b)
        self.box(mat, x0, x1, y0, y1, z_bot, z_top)
        self.taper_box(mat, x0, x1, y0, y1, z_top, z1, in_x0=b, in_x1=b, in_y0=b, in_y1=b)

    def cylinder(
        self, mat: str, cx: float, cy: float, z0: float, z1: float,
        r0: float, r1: Optional[float] = None, segs: int = 10,
        tilt_x: float = 0.0, tilt_y: float = 0.0, cap_bot: bool = True, cap_top: bool = True,
        smooth: bool = True,
    ):
        if r1 is None:
            r1 = r0
        bm = self._bm(mat)
        bot_v = []
        top_v = []
        for i in range(segs):
            a = (2.0 * math.pi * i) / segs
            ca, sa = math.cos(a), math.sin(a)
            bot_v.append(bm.verts.new((cx + r0 * ca, cy + r0 * sa, z0)))
            top_v.append(bm.verts.new((cx + tilt_x + r1 * ca, cy + tilt_y + r1 * sa, z1)))
        for i in range(segs):
            ni = (i + 1) % segs
            self._add_face_checked(bm, (bot_v[i], bot_v[ni], top_v[ni], top_v[i]), smooth)
        if cap_bot and r0 > 1e-4:
            self._add_face_checked(bm, list(reversed(bot_v)), False)
        if cap_top and r1 > 1e-4:
            self._add_face_checked(bm, top_v, False)

    def icosphere_blob(
        self, mat: str, cx: float, cy: float, cz: float,
        rx: float, ry: float, rz: float, subdiv: int = 2,
        seed: int = 1, noise_amp: float = 0.14, flatten_bot: float = 0.0,
        smooth: bool = False,
    ):
        bm = self._bm(mat)
        ret = bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=1.0)
        verts = ret["verts"]
        for idx, v in enumerate(verts):
            co = v.co
            # 空间平滑低频起伏，自然有雕塑感
            w = 0.55 * math.sin(co.x * 3.1 + seed) * math.cos(co.y * 2.7 - seed * 0.7) + 0.45 * (det_rand(seed * 919 + idx * 37) - 0.5) * 2.0
            n = 1.0 + w * noise_amp
            x = co.x * rx * n
            y = co.y * ry * n
            z = co.z * rz * n
            if flatten_bot > 0.0 and z < -rz * (1.0 - flatten_bot):
                z = -rz * (1.0 - flatten_bot)
            v.co = Vector((cx + x, cy + y, cz + z))
        if smooth:
            vset = set(verts)
            for v in verts:
                for f in v.link_faces:
                    if all(fv in vset for fv in f.verts):
                        f.smooth = True

    def terrain_grid(
        self, mat: str, x0: float, x1: float, y0: float, y1: float,
        nx: int, ny: int, z_fn, thickness: float = 0.45, smooth: bool = True,
    ):
        bm = self._bm(mat)
        grid = []
        for iy in range(ny + 1):
            ty = iy / ny
            y = y0 + (y1 - y0) * ty
            row = []
            for ix in range(nx + 1):
                tx = ix / nx
                x = x0 + (x1 - x0) * tx
                z = float(z_fn(x, y, tx, ty))
                row.append(bm.verts.new((x, y, z)))
            grid.append(row)
        for iy in range(ny):
            for ix in range(nx):
                self._add_face_checked(
                    bm,
                    (grid[iy][ix], grid[iy][ix + 1], grid[iy + 1][ix + 1], grid[iy + 1][ix]),
                    smooth,
                )
        z_bot = min(v.co.z for row in grid for v in row) - thickness
        front_bot = [bm.verts.new((v.co.x, v.co.y, z_bot)) for v in grid[0]]
        for ix in range(nx):
            self._add_face_checked(bm, (front_bot[ix], front_bot[ix + 1], grid[0][ix + 1], grid[0][ix]), False)

    # ---- 精确玩法地面、石阶与无共面重叠青砖券洞 ----

    def flat_road_slab(
        self, mat: str, x0: float, x1: float, y0: float, y1: float,
        z_top: float = 0.0, thickness: float = 0.42, curb_mat: Optional[str] = "M_ming_brick_dark",
        add_curbs: bool = True,
    ):
        self.box(mat, x0, x1, y0, y1, z_top - thickness, z_top)
        if add_curbs and curb_mat is not None:
            # 严格置于路面外侧，绝不与 y0..y1 顶面共面重叠！
            self.bevel_box(curb_mat, x0, x1, y1 + 0.005, y1 + 0.24, z_top - 0.12, z_top + 0.08, bevel=0.02)
            self.bevel_box(curb_mat, x0, x1, y0 - 0.22, y0 - 0.005, z_top - 0.14, z_top + 0.05, bevel=0.02)

    def wheel_ruts(self, x0: float, x1: float, y_center: float, z_top: float, gauge: float = 0.56):
        """精致车辙青石导槽（凸起仅 8mm 贴合路面，不共面闪面）。"""
        for s in (-0.5, 0.5):
            yc = y_center + s * gauge
            self.bevel_box("M_ming_brick_dark", x0, x1, yc - 0.055, yc + 0.055, z_top + 0.001, z_top + 0.011, bevel=0.004)

    def stair_flight(
        self, mat_tread: str, mat_riser: str,
        x0_u: float, x1_u: float, d0_u: float, d1_u: float,
        y0_u: float, y1_u: float, steps: int, cheek_walls: bool = True,
    ):
        n = steps + 1
        step_w = (x1_u - x0_u) / n
        y0m, y1m = u(d0_u), u(d1_u)
        for k in range(n):
            sx0 = u(x0_u + step_w * k)
            sx1 = u(x0_u + step_w * (k + 1))
            top_u = y0_u + (y1_u - y0_u) * (k / max(1, n - 1))
            top_m = u(top_u)
            if top_m <= 0.005:
                self.box(mat_tread, sx0, sx1, y0m, y1m, -0.18, -0.002)
                continue
            nos = min(0.025, (sx1 - sx0) * 0.10)
            tread_h = min(0.065, top_m * 0.45)
            self.box(mat_riser, sx0 + nos, sx1, y0m + 0.02, y1m - 0.02, -0.18, top_m - tread_h)
            self.bevel_box(mat_tread, sx0, sx1, y0m, y1m, top_m - tread_h, top_m, bevel=0.014)
        if cheek_walls and abs(y1_u - y0_u) > 4.0:
            x0m, x1m = u(x0_u), u(x1_u)
            self.taper_box(
                mat_riser, x0m, x1m, y1m + 0.005, y1m + 0.22, -0.15, max(u(y0_u), u(y1_u)) + 0.22,
                z1_left=u(y0_u) + 0.22, z1_right=u(y1_u) + 0.22,
            )
            self.taper_box(
                mat_riser, x0m, x1m, y0m - 0.14, y0m - 0.005, -0.15, max(u(y0_u), u(y1_u)) + 0.07,
                z1_left=u(y0_u) + 0.07, z1_right=u(y1_u) + 0.07,
            )

    def brick_archway(
        self, mat_wall: str, mat_trim: str,
        x0: float, x1: float, y0: float, y1: float,
        z_floor: float, z_spring: float, z_crown: float, z_top: float,
        segs: int = 14, jamb_w: float = 0.0, trim_out: float = 0.055,
    ):
        """无共面重叠的明代青砖券洞（当 jamb_w=0 时仅构建 [x0, x1] 拱跨体与前后外凸券石环，绝不与邻墙打架！）。"""
        cx = 0.5 * (x0 + x1)
        rx = 0.5 * (x1 - x0)
        rz = max(0.06, z_crown - z_spring)

        if jamb_w > 0.005:
            self.box(mat_wall, x0 - jamb_w, x0, y0, y1, z_floor, z_top)
            self.box(mat_wall, x1, x1 + jamb_w, y0, y1, z_floor, z_top)

        # 拱脚石 (严格凸出于墙面外侧，绝不共面)
        imp_w = max(0.18, jamb_w if jamb_w > 0 else 0.18)
        self.bevel_box(mat_trim, x0 - imp_w, x0 + 0.02, y0 - trim_out, y0 - 0.004,
                       z_spring - 0.11, z_spring + 0.02, bevel=0.014)
        self.bevel_box(mat_trim, x1 - 0.02, x1 + imp_w, y0 - trim_out, y0 - 0.004,
                       z_spring - 0.11, z_spring + 0.02, bevel=0.014)
        self.bevel_box(mat_trim, x0 - imp_w, x0 + 0.02, y1 + 0.004, y1 + trim_out,
                       z_spring - 0.11, z_spring + 0.02, bevel=0.014)
        self.bevel_box(mat_trim, x1 - 0.02, x1 + imp_w, y1 + 0.004, y1 + trim_out,
                       z_spring - 0.11, z_spring + 0.02, bevel=0.014)

        ring_t = min(0.18, max(0.09, rx * 0.19))
        for i in range(segs):
            a0 = math.pi * (1.0 - i / segs)
            a1 = math.pi * (1.0 - (i + 1) / segs)
            px0 = cx + rx * math.cos(a0)
            pz0 = z_spring + rz * math.sin(a0)
            px1 = cx + rx * math.cos(a1)
            pz1 = z_spring + rz * math.sin(a1)

            pts_spandrel = [
                (px0, y0, pz0), (px1, y0, pz1), (px0, y1, pz0), (px1, y1, pz1),
                (px0, y0, z_top), (px1, y0, z_top), (px0, y1, z_top), (px1, y1, z_top),
            ]
            self.hex8(mat_wall, pts_spandrel, smooth=False)

            ox0 = cx + (rx + ring_t) * math.cos(a0)
            oz0 = min(z_top - 0.01, z_spring + (rz + ring_t) * math.sin(a0))
            ox1 = cx + (rx + ring_t) * math.cos(a1)
            oz1 = min(z_top - 0.01, z_spring + (rz + ring_t) * math.sin(a1))
            is_key = (i == segs // 2 or i == (segs - 1) // 2)
            ext = trim_out * (1.45 if is_key else 1.0)
            # 券石环紧贴墙外表面，绝不切进墙面共面
            for fy0, fy1 in ((y0 - ext, y0 - 0.003), (y1 + 0.003, y1 + ext)):
                pts_v = [
                    (px0, fy0, pz0), (px1, fy0, pz1), (px0, fy1, pz0), (px1, fy1, pz1),
                    (ox0, fy0, oz0), (ox1, fy0, oz1), (ox0, fy1, oz0), (ox1, fy1, oz1),
                ]
                self.hex8(mat_trim, pts_v, smooth=False)

    # ---- 江南明代建筑组件 ----

    def pitched_roof(
        self, mat_tile: str, mat_wood: str, mat_ridge: str,
        x0: float, x1: float, y0: float, y1: float,
        z_eave: float, ridge_h: float,
        overhang_x: float = 0.24, overhang_y: float = 0.34,
        rib_step: float = 0.36, front_only: bool = False,
    ):
        """精雕江南明代筒瓦坡屋顶：瓦垄楞条、瓦当滴水檐头、翘角脊尾、外露椽子与博风板。"""
        rx0, rx1 = x0 - overhang_x, x1 + overhang_x
        ry0, ry1 = y0 - overhang_y, y1 + overhang_y
        ymid = ry1 if front_only else 0.5 * (ry0 + ry1)
        z_ridge = z_eave + ridge_h
        slab_t = 0.11

        pts_front = [
            (rx0, ry0, z_eave - slab_t), (rx1, ry0, z_eave - slab_t),
            (rx0, ymid, z_ridge - slab_t), (rx1, ymid, z_ridge - slab_t),
            (rx0, ry0, z_eave), (rx1, ry0, z_eave),
            (rx0, ymid, z_ridge), (rx1, ymid, z_ridge),
        ]
        self.hex8(mat_tile, pts_front)

        if not front_only:
            pts_back = [
                (rx0, ymid, z_ridge - slab_t), (rx1, ymid, z_ridge - slab_t),
                (rx0, ry1, z_eave - slab_t), (rx1, ry1, z_eave - slab_t),
                (rx0, ymid, z_ridge), (rx1, ymid, z_ridge),
                (rx0, ry1, z_eave), (rx1, ry1, z_eave),
            ]
            self.hex8(mat_tile, pts_back)

        # 立体筒瓦瓦垄与檐口瓦当滴水圆头
        if rib_step > 0.0:
            x = rx0 + 0.14
            while x < rx1 - 0.10:
                rw = 0.044
                rh = 0.056
                pts_rib = [
                    (x - rw, ry0 - 0.03, z_eave - 0.005), (x + rw, ry0 - 0.03, z_eave - 0.005),
                    (x - rw, ymid, z_ridge - 0.005), (x + rw, ymid, z_ridge - 0.005),
                    (x - rw * 0.68, ry0 - 0.03, z_eave + rh), (x + rw * 0.68, ry0 - 0.03, z_eave + rh),
                    (x - rw * 0.68, ymid, z_ridge + rh), (x + rw * 0.68, ymid, z_ridge + rh),
                ]
                self.hex8(mat_tile, pts_rib)
                # 瓦当滴水檐端饰块
                self.bevel_box(mat_ridge, x - rw * 0.9, x + rw * 0.9, ry0 - 0.06, ry0 - 0.01,
                               z_eave - 0.045, z_eave + 0.045, bevel=0.01)
                x += rib_step

        # 正脊与江南微翘起脊尾
        self.bevel_box(mat_ridge, rx0 - 0.05, rx1 + 0.05, ymid - 0.12, ymid + 0.12, z_ridge - 0.01, z_ridge + 0.24, bevel=0.03)
        for ex in (rx0 - 0.07, rx1 + 0.07):
            self.taper_box(mat_ridge, ex - 0.11, ex + 0.11, ymid - 0.14, ymid + 0.14, z_ridge + 0.14, z_ridge + 0.48, in_x0=0.035, in_x1=0.035)
        # 博风斜檐压边 (左右侧垂脊)
        for sx in (rx0 - 0.02, rx1 - 0.07):
            pts_verge = [
                (sx, ry0 - 0.04, z_eave), (sx + 0.09, ry0 - 0.04, z_eave),
                (sx, ymid, z_ridge), (sx + 0.09, ymid, z_ridge),
                (sx, ry0 - 0.04, z_eave + 0.12), (sx + 0.09, ry0 - 0.04, z_eave + 0.12),
                (sx, ymid, z_ridge + 0.12), (sx + 0.09, ymid, z_ridge + 0.12),
            ]
            self.hex8(mat_ridge, pts_verge)

        # 封檐飞椽与密集外露椽头
        self.box(mat_wood, rx0 + 0.04, rx1 - 0.04, ry0 + 0.05, ry0 + 0.15, z_eave - 0.19, z_eave - 0.09)
        rx = rx0 + 0.18
        while rx < rx1 - 0.14:
            self.box(mat_wood, rx - 0.032, rx + 0.032, ry0 - 0.05, ry0 + 0.25, z_eave - 0.18, z_eave - 0.085)
            rx += 0.44

    def horse_head_wall(
        self, x_center: float, thick: float, y0: float, y1: float,
        z0: float, z_base_top: float, tiers: int = 3, tier_h: float = 0.46,
    ):
        hx = thick * 0.5
        ymid = 0.5 * (y0 + y1)
        half_d = 0.5 * (y1 - y0)
        self.box("M_ming_brick_dark", x_center - hx - 0.02, x_center + hx + 0.02, y0, y1, z0, z0 + 0.56)
        self.box("M_ming_plaster", x_center - hx, x_center + hx, y0, y1, z0 + 0.56, z_base_top)
        for t in range(tiers):
            frac = 1.0 - (t / max(1, tiers)) * 0.66
            ty0 = ymid - half_d * frac
            ty1 = ymid + half_d * frac
            tz0 = z_base_top + t * tier_h
            tz1 = tz0 + tier_h
            self.box("M_ming_plaster", x_center - hx, x_center + hx, ty0, ty1, tz0, tz1)
            self.bevel_box(
                "M_ming_tile",
                x_center - hx - 0.10, x_center + hx + 0.10,
                ty0 - 0.08, ty1 + 0.08, tz1, tz1 + 0.12, bevel=0.022,
            )
            # 阶梯翘角小吻头
            self.taper_box(
                "M_ming_brick_dark",
                x_center - hx - 0.04, x_center + hx + 0.04,
                ty0 - 0.06, ty0 + 0.12, tz1 + 0.12, tz1 + 0.24, in_y0=0.04,
            )

    def jiangnan_shopfront(
        self, x0: float, x1: float, y_front: float, depth: float, z0: float,
        stories: int = 1, bays: int = 3, has_balcony: bool = False,
        has_banner: bool = False, has_matou: bool = True, seed: int = 1,
        ruined: bool = False,
    ):
        """《南都繁会图》精雕江南铺面：台基、柱础、雀替斗拱、直棂十字窗、排门、挑廊、瓦顶马头墙。"""
        y_back = y_front + depth
        h1 = 2.75 + det_range(seed + 1, -0.10, 0.14)
        h2 = 2.15 + det_range(seed + 2, -0.08, 0.14) if stories >= 2 else 0.0
        z_eave1 = z0 + h1
        z_top = z_eave1 + h2

        self.bevel_box("M_ming_brick_dark", x0 - 0.06, x1 + 0.06, y_front - 0.14, y_back, z0 - 0.24, z0 + 0.24, bevel=0.025)
        self.box("M_ming_plaster", x0, x1, y_front + 0.44, y_back, z0 + 0.24, z_top)
        # 退缩暗内堂背板 (用 M_ming_wood_dark 代替多余 void 材质，减少材质槽！)
        self.box("M_ming_wood_dark", x0 + 0.18, x1 - 0.18, y_front + 0.34, y_front + 0.43, z0 + 0.24, z_eave1 - 0.26)

        bay_w = (x1 - x0) / bays
        for i in range(bays + 1):
            px = x0 + i * bay_w
            self.cylinder("M_ming_brick", px, y_front + 0.04, z0 + 0.24, z0 + 0.42, 0.14, 0.11, segs=10)
            self.cylinder("M_ming_wood_dark", px, y_front + 0.04, z0 + 0.42, z_eave1, 0.095, 0.088, segs=10)
            # 阶梯式明代斗拱雀替托木
            if i < bays:
                self.bevel_box("M_ming_wood", px + 0.08, px + 0.38, y_front - 0.03, y_front + 0.10, z_eave1 - 0.34, z_eave1 - 0.20, bevel=0.01)
                self.box("M_ming_wood_dark", px + 0.08, px + 0.24, y_front - 0.02, y_front + 0.09, z_eave1 - 0.46, z_eave1 - 0.34)
            if i > 0:
                self.bevel_box("M_ming_wood", px - 0.38, px - 0.08, y_front - 0.03, y_front + 0.10, z_eave1 - 0.34, z_eave1 - 0.20, bevel=0.01)
                self.box("M_ming_wood_dark", px - 0.24, px - 0.08, y_front - 0.02, y_front + 0.09, z_eave1 - 0.46, z_eave1 - 0.34)

        self.bevel_box("M_ming_wood_dark", x0 - 0.08, x1 + 0.08, y_front - 0.06, y_front + 0.18, z_eave1 - 0.20, z_eave1 + 0.02, bevel=0.015)

        for b in range(bays):
            bx0 = x0 + b * bay_w + 0.12
            bx1 = x0 + (b + 1) * bay_w - 0.12
            if b == bays // 2:
                # 铺面石门槛 + 半掩双扉木排门
                self.bevel_box("M_ming_flagstone", bx0, bx1, y_front + 0.02, y_front + 0.24, z0 + 0.24, z0 + 0.32, bevel=0.01)
                self.box("M_ming_wood", bx0, bx0 + (bx1 - bx0) * 0.26, y_front + 0.15, y_front + 0.27, z0 + 0.32, z_eave1 - 0.34)
                self.box("M_ming_wood", bx1 - (bx1 - bx0) * 0.26, bx1, y_front + 0.15, y_front + 0.27, z0 + 0.32, z_eave1 - 0.34)
                # 门头素木匾框
                self.bevel_box("M_ming_wood_dark", bx0 + 0.14, bx1 - 0.14, y_front - 0.12, y_front - 0.02, z_eave1 - 0.56, z_eave1 - 0.20, bevel=0.015)
                self.box("M_ming_wood", bx0 + 0.20, bx1 - 0.20, y_front - 0.13, y_front - 0.11, z_eave1 - 0.50, z_eave1 - 0.26)
            else:
                self.box("M_ming_wood", bx0, bx1, y_front + 0.14, y_front + 0.28, z0 + 0.24, z0 + 1.12)
                self.bevel_box("M_ming_wood_dark", bx0 - 0.02, bx1 + 0.02, y_front + 0.08, y_front + 0.30, z0 + 1.12, z0 + 1.22, bevel=0.012)
                # 精致十字冰裂直棂窗格
                n_bars = max(3, int((bx1 - bx0) / 0.22))
                for k in range(1, n_bars):
                    kx = bx0 + (bx1 - bx0) * (k / n_bars)
                    self.box("M_ming_wood", kx - 0.020, kx + 0.020, y_front + 0.17, y_front + 0.23, z0 + 1.22, z_eave1 - 0.36)
                for hz in (z0 + 1.65, z0 + 2.08):
                    if hz < z_eave1 - 0.42:
                        self.box("M_ming_wood", bx0, bx1, y_front + 0.17, y_front + 0.23, hz - 0.018, hz + 0.018)

        if stories >= 2:
            self.pitched_roof(
                "M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                x0, x1, y_front - 0.18, y_front + 0.52,
                z_eave1 + 0.02, 0.34, overhang_x=0.14, overhang_y=0.30, rib_step=0.38, front_only=True,
            )
            y_bal = y_front - 0.34 if has_balcony else y_front
            if has_balcony:
                self.bevel_box("M_ming_wood_dark", x0 - 0.05, x1 + 0.05, y_bal, y_front + 0.42, z_eave1 + 0.18, z_eave1 + 0.34, bevel=0.015)
                self.box("M_ming_wood", x0, x1, y_bal + 0.02, y_bal + 0.10, z_eave1 + 0.96, z_eave1 + 1.04)
                self.box("M_ming_wood", x0, x1, y_bal + 0.03, y_bal + 0.09, z_eave1 + 0.54, z_eave1 + 0.60)
                x_p = x0
                while x_p <= x1 + 0.02:
                    self.box("M_ming_wood_dark", x_p - 0.04, x_p + 0.04, y_bal + 0.01, y_bal + 0.11, z_eave1 + 0.34, z_eave1 + 1.07)
                    x_p += 0.52
            for i in range(bays + 1):
                px = x0 + i * bay_w
                self.cylinder("M_ming_wood_dark", px, y_bal + 0.08, z_eave1 + 0.34, z_top, 0.08, 0.075, segs=8)
            self.box("M_ming_wood_dark", x0 - 0.06, x1 + 0.06, y_bal, y_bal + 0.16, z_top - 0.18, z_top)
            for b in range(bays):
                bx0 = x0 + b * bay_w + 0.24
                bx1 = x0 + (b + 1) * bay_w - 0.24
                self.box("M_ming_wood_dark", bx0, bx1, y_front + 0.34, y_front + 0.43, z_eave1 + 0.58, z_top - 0.32)
                self.box("M_ming_wood", bx0 - 0.05, bx1 + 0.05, y_front + 0.24, y_front + 0.36, z_eave1 + 0.52, z_eave1 + 0.60)
                self.box("M_ming_wood", bx0 - 0.05, bx1 + 0.05, y_front + 0.24, y_front + 0.36, z_top - 0.34, z_top - 0.26)
                for k in range(1, 4):
                    kx = bx0 + (bx1 - bx0) * (k / 4.0)
                    self.box("M_ming_wood", kx - 0.02, kx + 0.02, y_front + 0.26, y_front + 0.32, z_eave1 + 0.60, z_top - 0.34)
                self.box("M_ming_wood", bx0, bx1, y_front + 0.26, y_front + 0.32, z_eave1 + 1.15, z_eave1 + 1.20)

        ridge_h = 1.28 if stories == 1 else 1.48
        if ruined:
            mid_x = 0.5 * (x0 + x1)
            self.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                              x0, mid_x + 0.35, y_front, y_back, z_top, ridge_h, rib_step=0.38)
            for rx in (mid_x + 0.6, x1 - 0.5):
                if rx < x1:
                    self.taper_box("M_ming_wood_dark", rx - 0.07, rx + 0.07, y_front - 0.15, y_back,
                                   z_top - 0.12, z_top + 0.9, z1_front=z_top, z1_back=z_top + 0.9)
        else:
            self.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                              x0, x1, y_front - (0.32 if (stories >= 2 and has_balcony) else 0.0), y_back,
                              z_top, ridge_h, rib_step=0.38)

        if has_matou:
            self.horse_head_wall(x0 - 0.10, 0.26, y_front - 0.08, y_back + 0.06, z0, z_top + 0.15, tiers=3, tier_h=0.44)
            self.horse_head_wall(x1 + 0.10, 0.26, y_front - 0.08, y_back + 0.06, z0, z_top + 0.15, tiers=3, tier_h=0.44)

        if has_banner:
            bx = x0 + bay_w * (0.85 if seed % 2 == 0 else (bays - 0.85))
            pole_z = z_eave1 - 0.10
            self.taper_box("M_ming_wood", bx - 0.03, bx + 0.03, y_front - 0.88, y_front + 0.05,
                           pole_z - 0.14, pole_z + 0.18, z1_front=pole_z + 0.18, z1_back=pole_z - 0.08)
            self.box("M_ming_cloth", bx - 0.02, bx + 0.02, y_front - 0.78, y_front - 0.34, pole_z - 1.15, pole_z + 0.04)
            self.box("M_ming_wood_dark", bx - 0.03, bx + 0.03, y_front - 0.80, y_front - 0.32, pole_z - 1.18, pole_z - 1.12)

    def fortress_wall(
        self, x0: float, x1: float, y_front: float, thick: float, z0: float, height: float,
        crenellations: bool = True, merlon_w: float = 0.82, gap_w: float = 0.44,
        buttresses: bool = True,
    ):
        """明代海防青砖城墙：收分墙体、砖垛扶壁、青石腰线、雉堞箭孔、吐水石槽。"""
        y_back = y_front + thick
        batter = min(0.28, height * 0.055)
        self.bevel_box("M_ming_brick_dark", x0, x1, y_front - 0.14, y_back + 0.10, z0 - 0.30, z0 + 0.55, bevel=0.04)
        self.taper_box("M_ming_brick", x0, x1, y_front, y_back, z0 + 0.55, z0 + height - 0.22,
                       in_y0=batter, in_y1=batter * 0.4)
        # 规律砖砌扶壁垛增强城墙厚重立面光影
        if buttresses and (x1 - x0) > 4.0 and height > 2.2:
            bx = x0 + 2.6
            while bx < x1 - 2.0:
                self.taper_box("M_ming_brick_dark", bx - 0.34, bx + 0.34, y_front - 0.24, y_front + 0.02,
                               z0, z0 + height - 0.35, in_y0=0.18, in_x0=0.04, in_x1=0.04)
                bx += 5.4
        self.bevel_box("M_ming_brick_dark", x0 - 0.04, x1 + 0.04, y_front + batter - 0.12, y_back - batter * 0.4 + 0.10,
                       z0 + height - 0.22, z0 + height, bevel=0.03)
        if crenellations:
            my0 = y_front + batter - 0.04
            my1 = my0 + 0.36
            x = x0 + 0.15
            while x + merlon_w <= x1 - 0.10:
                mx_mid = x + merlon_w * 0.5
                self.box("M_ming_brick", x, mx_mid - 0.06, my0, my1, z0 + height, z0 + height + 0.72)
                self.box("M_ming_brick", mx_mid + 0.06, x + merlon_w, my0, my1, z0 + height, z0 + height + 0.72)
                self.box("M_ming_brick", mx_mid - 0.06, mx_mid + 0.06, my0, my1, z0 + height, z0 + height + 0.26)
                self.box("M_ming_brick", mx_mid - 0.06, mx_mid + 0.06, my0, my1, z0 + height + 0.54, z0 + height + 0.72)
                self.bevel_box("M_ming_brick_dark", x - 0.03, x + merlon_w + 0.03, my0 - 0.03, my1 + 0.03,
                               z0 + height + 0.72, z0 + height + 0.82, bevel=0.02)
                x += merlon_w + gap_w
            sx = x0 + 1.8
            while sx < x1 - 1.2:
                self.box("M_ming_brick_dark", sx - 0.09, sx + 0.09, y_front + batter - 0.48, y_front + batter + 0.06,
                         z0 + height - 0.34, z0 + height - 0.22)
                sx += 4.2

    def stone_paifang(self, cx: float, y_min: float, y_max: float, z0: float = 0.0):
        main_h = 4.35
        side_h = 3.30
        pillars = [
            (y_min - 0.95, side_h, 0.22),
            (y_min + 0.20, main_h, 0.28),
            (y_max - 0.20, main_h, 0.28),
            (y_max + 0.95, side_h, 0.22),
        ]
        for py, ph, pw in pillars:
            self.bevel_box("M_ming_brick_dark", cx - pw * 1.45, cx + pw * 1.45, py - pw * 0.9, py + pw * 0.9,
                           z0, z0 + 0.62, bevel=0.04)
            self.bevel_box("M_ming_brick", cx - pw * 0.65, cx + pw * 0.65, py - pw * 0.65, py + pw * 0.65,
                           z0 + 0.62, z0 + ph, bevel=0.025)
        y1, y2 = y_min + 0.20, y_max - 0.20
        self.bevel_box("M_ming_brick", cx - 0.24, cx + 0.24, y1 - 0.25, y2 + 0.25, z0 + 3.05, z0 + 3.40, bevel=0.03)
        self.bevel_box("M_ming_brick_dark", cx - 0.20, cx + 0.20, y1 + 0.45, y2 - 0.45, z0 + 3.40, z0 + 4.10, bevel=0.025)
        self.bevel_box("M_ming_brick", cx - 0.26, cx + 0.26, y1 - 0.32, y2 + 0.32, z0 + 4.10, z0 + 4.40, bevel=0.03)
        self.pitched_roof("M_ming_tile", "M_ming_brick_dark", "M_ming_brick",
                          cx - 0.42, cx + 0.42, y1 - 0.45, y2 + 0.45,
                          z0 + 4.42, 0.62, overhang_x=0.22, overhang_y=0.26, rib_step=0.0)
        for ya, yb in ((y_min - 0.95, y_min + 0.20), (y_max - 0.20, y_max + 0.95)):
            self.bevel_box("M_ming_brick", cx - 0.18, cx + 0.18, ya, yb, z0 + 2.72, z0 + 3.04, bevel=0.02)
            self.pitched_roof("M_ming_tile", "M_ming_brick_dark", "M_ming_brick",
                              cx - 0.32, cx + 0.32, ya - 0.18, yb + 0.18,
                              z0 + 3.24, 0.44, overhang_x=0.18, overhang_y=0.18, rib_step=0.0)

    def ming_watchtower(
        self, cx: float, cy: float, z0: float,
        width: float = 3.0, depth: float = 3.0, height: float = 6.2,
        west_glow: bool = True, glow_dir: str = "-Y",
    ):
        """明代宁村海防砖石望塔：唯一一豆温暖西窗孤灯 + 精致攒尖灰瓦亭顶（绝不双灯重叠！）。"""
        hw, hd = width * 0.5, depth * 0.5
        self.bevel_box("M_ming_brick_dark", cx - hw - 0.35, cx + hw + 0.35, cy - hd - 0.35, cy + hd + 0.35,
                       z0 - 1.2, z0 + 0.75, bevel=0.06)
        in_t = width * 0.12
        z_deck = z0 + height * 0.62
        self.taper_box("M_ming_brick", cx - hw, cx + hw, cy - hd, cy + hd, z0 + 0.75, z_deck,
                       in_x0=in_t, in_x1=in_t, in_y0=in_t, in_y1=in_t)
        # 腰线石圈与细窄箭孔
        zh = z0 + height * 0.34
        iw = hw - in_t * 0.45 + 0.08
        id_ = hd - in_t * 0.45 + 0.08
        self.bevel_box("M_ming_brick_dark", cx - iw, cx + iw, cy - id_, cy + id_, zh, zh + 0.15, bevel=0.025)

        # 顶层挑檐垛台与木构望楼
        tw = hw - in_t + 0.22
        td = hd - in_t + 0.22
        self.bevel_box("M_ming_brick_dark", cx - tw, cx + tw, cy - td, cy + td, z_deck, z_deck + 0.28, bevel=0.04)
        pw, pd = tw - 0.28, td - 0.28
        z_pav = z_deck + height * 0.26
        for sx in (-1, 1):
            for sy in (-1, 1):
                self.cylinder("M_ming_wood_dark", cx + sx * pw, cy + sy * pd, z_deck + 0.28, z_pav, 0.09, 0.085, segs=8)
        self.box("M_ming_brick_dark", cx - pw + 0.04, cx + pw - 0.04, cy - pd + 0.04, cy + pd - 0.04, z_deck + 0.28, z_pav - 0.06)
        # 优雅微翘攒尖四坡灰瓦屋顶 + 宝顶塔刹
        roof_h = height * 0.24
        self.taper_box("M_ming_tile", cx - tw - 0.46, cx + tw + 0.46, cy - td - 0.46, cy + td + 0.46,
                       z_pav - 0.06, z_pav + roof_h * 0.55, in_x0=tw * 0.55, in_x1=tw * 0.55, in_y0=td * 0.55, in_y1=td * 0.55)
        self.taper_box("M_ming_tile", cx - tw * 0.52, cx + tw * 0.52, cy - td * 0.52, cy + td * 0.52,
                       z_pav + roof_h * 0.55, z_pav + roof_h, in_x0=tw * 0.44, in_x1=tw * 0.44, in_y0=td * 0.44, in_y1=td * 0.44)
        self.cylinder("M_ming_brick_dark", cx, cy, z_pav + roof_h - 0.05, z_pav + roof_h + 0.55, 0.12, 0.03, segs=8)

        # 唯一一豆暖黄西窗孤灯（精雕细木十字窗棂，绝不出现双窗重叠！）
        if west_glow:
            wz0 = z_deck + 0.42
            wz1 = z_pav - 0.16
            if glow_dir == "-Y":
                self.box("M_ming_wood_dark", cx - 0.42, cx + 0.42, cy - pd - 0.08, cy - pd + 0.04, wz0 - 0.07, wz1 + 0.07)
                self.box("M_ming_glow_warm", cx - 0.34, cx + 0.34, cy - pd - 0.10, cy - pd - 0.02, wz0, wz1)
                self.box("M_ming_wood_dark", cx - 0.022, cx + 0.022, cy - pd - 0.12, cy - pd - 0.09, wz0, wz1)
            else:
                self.box("M_ming_wood_dark", cx - pw - 0.08, cx - pw + 0.04, cy - 0.40, cy + 0.40, wz0 - 0.07, wz1 + 0.07)
                self.box("M_ming_glow_warm", cx - pw - 0.10, cx - pw - 0.02, cy - 0.32, cy + 0.32, wz0, wz1)

    # ---- 精确玩法掩体与家具 ----

    def ming_cabinet(self, x0_u: float, w_u: float, d0_u: float, d1_u: float, y0_u: float, h_u: float, style: str = "counter"):
        x0, x1 = u(x0_u), u(x0_u + w_u)
        y0, y1 = u(d0_u), u(d1_u)
        z0, z1 = u(y0_u), u(y0_u + h_u)
        top_t = min(0.08, (z1 - z0) * 0.16)
        ins = min(0.035, (x1 - x0) * 0.06, (y1 - y0) * 0.06)
        self.box("M_ming_wood_dark", x0 + ins, x1 - ins, y0 + ins, y1 - ins, z0, z1 - top_t)
        self.bevel_box("M_ming_wood", x0, x1, y0, y1, z1 - top_t, z1, bevel=0.016)
        st = min(0.07, (x1 - x0) * 0.12)
        for sx in (x0 + ins, x1 - ins - st):
            self.box("M_ming_wood", sx, sx + st, y0 + ins * 0.4, y0 + ins - 0.002, z0, z1 - top_t)
        self.box("M_ming_wood", x0 + ins, x1 - ins, y0 + ins * 0.3, y0 + ins - 0.002, z0, z0 + 0.08)
        n_pan = max(1, min(4, int((x1 - x0) / 0.55)))
        pw = (x1 - x0 - 2 * ins - st * 2) / n_pan
        for k in range(n_pan):
            px0 = x0 + ins + st + k * pw + 0.03
            px1 = x0 + ins + st + (k + 1) * pw - 0.03
            if px1 > px0 + 0.06:
                self.bevel_box("M_ming_wood", px0, px1, y0 + ins - 0.022, y0 + ins - 0.002,
                               z0 + 0.12, z1 - top_t - 0.08, bevel=0.010)
                if style == "workbench":
                    self.box("M_ming_iron", 0.5 * (px0 + px1) - 0.04, 0.5 * (px0 + px1) + 0.04,
                             y0 + ins - 0.032, y0 + ins - 0.022, z1 - top_t - 0.22, z1 - top_t - 0.16)

    def ming_stone_cover(self, x0_u: float, w_u: float, d0_u: float, d1_u: float, y0_u: float, h_u: float, ruined: bool = False):
        x0, x1 = u(x0_u), u(x0_u + w_u)
        y0, y1 = u(d0_u), u(d1_u)
        z0, z1 = u(y0_u), u(y0_u + h_u)
        cap_h = min(0.11, (z1 - z0) * 0.22)
        self.bevel_box("M_ming_brick_dark", x0 - 0.03, x1 + 0.03, y0 - 0.03, y1 + 0.03, z0, z0 + 0.12, bevel=0.02)
        self.box("M_ming_brick", x0, x1, y0, y1, z0 + 0.12, z1 - cap_h)
        self.bevel_box("M_ming_brick_dark", x0 - 0.025, x1 + 0.025, y0 - 0.025, y1 + 0.025, z1 - cap_h, z1, bevel=0.02)
        if ruined:
            self.bevel_box("M_ming_brick", x0 - 0.18, x0 - 0.035, y0 + 0.06, y0 + 0.26, z0, z0 + 0.14, bevel=0.015)
            self.bevel_box("M_ming_brick_dark", x1 + 0.035, x1 + 0.18, y1 - 0.28, y1 - 0.08, z0, z0 + 0.12, bevel=0.015)

    def ming_fence(self, x0_u: float, w_u: float, d0_u: float, d1_u: float, y0_u: float, h_u: float):
        """明代候检木栅：扎实三纵木桩与顶压横木 (确保中心实测高度严格对齐 z1)。"""
        x0, x1 = u(x0_u), u(x0_u + w_u)
        y0, y1 = u(d0_u), u(d1_u)
        z0, z1 = u(y0_u), u(y0_u + h_u)
        yc = 0.5 * (y0 + y1)
        ys = (y0 + 0.12, yc, y1 - 0.12) if (y1 - y0) > 0.7 else (yc,)
        for py in ys:
            n_posts = max(3, int((x1 - x0) / 0.45) + 1)
            for i in range(n_posts):
                px = x0 + (x1 - x0) * (i / max(1, n_posts - 1))
                self.bevel_box("M_ming_wood_dark", px - 0.055, px + 0.055, py - 0.055, py + 0.055, z0, z1 - 0.06, bevel=0.012)
            # 顶部严格到达 z1 的压栏横枋
            self.bevel_box("M_ming_wood", x0, x1, py - 0.065, py + 0.065, z1 - 0.08, z1, bevel=0.012)
            self.bevel_box("M_ming_wood", x0, x1, py - 0.035, py + 0.035, z0 + (z1 - z0) * 0.42, z0 + (z1 - z0) * 0.52, bevel=0.008)
        if (y1 - y0) > 0.7:
            for ex in (x0 + 0.08, 0.5 * (x0 + x1), x1 - 0.08):
                self.bevel_box("M_ming_wood_dark", ex - 0.05, ex + 0.05, y0 + 0.12, y1 - 0.12, z1 - 0.09, z1, bevel=0.01)

    def ming_grain_sacks(self, x0_u: float, w_u: float, d0_u: float, d1_u: float, y0_u: float, h_u: float, seed: int = 1, subdiv: int = 2):
        """军粮棚满垛麻布粮袋：防潮木仓板 + 交错咬合满叠圆润粮袋（顶面中心稳达 z1）。"""
        x0, x1 = u(x0_u), u(x0_u + w_u)
        y0, y1 = u(d0_u), u(d1_u)
        z0, z1 = u(y0_u), u(y0_u + h_u)
        self.box("M_ming_wood_dark", x0, x1, y0, y1, z0, z0 + 0.09)
        avail_h = max(0.24, z1 - z0 - 0.09)
        layers = max(2, min(4, int(round(avail_h / 0.25))))
        lh = avail_h / layers
        nx = max(2, int(round((x1 - x0) / 0.52)))
        ny = max(2, int(round((y1 - y0) / 0.52)))
        for ly in range(layers):
            shrink = ly * 0.025
            lx0, lx1 = x0 + shrink, x1 - shrink
            ly0, ly1 = y0 + shrink, y1 - shrink
            sx = (lx1 - lx0) / nx
            sy = (ly1 - ly0) / ny
            zc = z0 + 0.09 + (ly + 0.5) * lh
            for ix in range(nx):
                for iy in range(ny):
                    s = seed * 131 + ly * 37 + ix * 17 + iy * 7
                    cx = lx0 + (ix + 0.5) * sx
                    cy = ly0 + (iy + 0.5) * sy
                    self.icosphere_blob(
                        "M_ming_cloth", cx, cy, zc,
                        rx=sx * 0.58, ry=sy * 0.58, rz=lh * 0.54,
                        subdiv=subdiv, seed=s, noise_amp=0.07, flatten_bot=0.22, smooth=True,
                    )
        self.icosphere_blob(
            "M_ming_cloth", 0.5 * (x0 + x1), 0.5 * (y0 + y1), z1 - lh * 0.44,
            rx=min(0.46, (x1 - x0) * 0.34), ry=min(0.44, (y1 - y0) * 0.34), rz=lh * 0.46,
            subdiv=subdiv, seed=seed * 313, noise_amp=0.04, flatten_bot=0.25, smooth=True,
        )

    def ming_gate_post(self, x0_u: float, w_u: float, d0_u: float, d1_u: float, y0_u: float, h_u: float, is_stone: bool = True, front_slim: bool = False):
        x0, x1 = u(x0_u), u(x0_u + w_u)
        y0, y1 = u(d0_u), u(d1_u)
        z0, z1 = u(y0_u), u(y0_u + h_u)
        cx = 0.5 * (x0 + x1)
        pw = min(0.42, (x1 - x0) * (0.72 if front_slim else 0.90))
        cy = (y0 + 0.22) if front_slim else 0.5 * (y0 + y1)
        pd = min(0.40, (y1 - y0) * (0.38 if front_slim else 0.68))
        mat_body = "M_ming_brick" if is_stone else "M_ming_wood_dark"
        mat_cap = "M_ming_brick_dark" if is_stone else "M_ming_wood"
        self.bevel_box("M_ming_brick_dark", cx - pw * 0.62, cx + pw * 0.62, cy - pd * 0.62, cy + pd * 0.62, z0, z0 + 0.34, bevel=0.03)
        self.bevel_box(mat_body, cx - pw * 0.5, cx + pw * 0.5, cy - pd * 0.5, cy + pd * 0.5, z0 + 0.34, z1 - 0.14, bevel=0.022)
        self.bevel_box(mat_cap, cx - pw * 0.64, cx + pw * 0.64, cy - pd * 0.64, cy + pd * 0.64, z1 - 0.14, z1, bevel=0.025)

    def ming_well(self, cx_u: float, cy_u: float, z0_u: float = 0.0, outer_r_u: float = 20.0, h_u: float = 14.0):
        cx, cy, z0 = u(cx_u), u(cy_u), u(z0_u)
        r_out, h = u(outer_r_u), u(h_u)
        r_in = r_out * 0.66
        self.cylinder("M_ming_flagstone", cx, cy, z0 - 0.04, z0 + 0.055, r_out + 0.24, r_out + 0.22, segs=8, smooth=False)
        segs = 8
        for i in range(segs):
            a0 = (2.0 * math.pi * i) / segs
            a1 = (2.0 * math.pi * (i + 1)) / segs
            pts = [
                (cx + r_in * math.cos(a0), cy + r_in * math.sin(a0), z0 + 0.055),
                (cx + r_out * math.cos(a0), cy + r_out * math.sin(a0), z0 + 0.055),
                (cx + r_in * math.cos(a1), cy + r_in * math.sin(a1), z0 + 0.055),
                (cx + r_out * math.cos(a1), cy + r_out * math.sin(a1), z0 + 0.055),
                (cx + r_in * math.cos(a0), cy + r_in * math.sin(a0), z0 + h),
                (cx + r_out * math.cos(a0), cy + r_out * math.sin(a0), z0 + h),
                (cx + r_in * math.cos(a1), cy + r_in * math.sin(a1), z0 + h),
                (cx + r_out * math.cos(a1), cy + r_out * math.sin(a1), z0 + h),
            ]
            self.hex8("M_ming_moss_rock", pts)
        self.cylinder("M_ming_water", cx, cy, z0 - 0.05, z0 + 0.075, r_in * 0.96, r_in * 0.96, segs=8, smooth=False)

    def ming_stove(self, x0_u: float, w_u: float, d0_u: float, d1_u: float, z0_u: float = 0.0, h_u: float = 20.0):
        x0, x1 = u(x0_u), u(x0_u + w_u)
        y0, y1 = u(d0_u), u(d1_u)
        z0, z1 = u(z0_u), u(z0_u + h_u)
        self.bevel_box("M_ming_brick", x0, x1, y0, y1, z0, z1 - 0.04, bevel=0.02)
        self.bevel_box("M_ming_plaster", x0 + 0.03, x1 - 0.03, y0 + 0.03, y1 - 0.03, z1 - 0.04, z1, bevel=0.015)
        cx = 0.5 * (x0 + x1)
        cy = 0.5 * (y0 + y1)
        self.box("M_ming_wood_dark", cx - 0.12, cx + 0.12, y0 - 0.015, y0 + 0.02, z0 + 0.04, z0 + 0.22)
        self.cylinder("M_ming_brick_dark", cx, cy, z1 + 0.002, z1 + 0.055, min(0.24, (x1 - x0) * 0.32), min(0.18, (x1 - x0) * 0.24), segs=12)
        self.bevel_box("M_ming_brick_dark", x0 + 0.06, x0 + 0.34, y1 - 0.28, y1 + 0.04, z1, z1 + 1.15, bevel=0.02)

    def ming_table_heavy(self, x0_u: float, x1_u: float, d0_u: float, d1_u: float, clear_u: float, top_u: float):
        x0, x1 = u(x0_u), u(x1_u)
        y0, y1 = u(d0_u), u(d1_u)
        z_bot, z_top = u(clear_u), u(top_u)
        self.bevel_box("M_ming_wood", x0, x1, y0, y1, z_bot, z_top, bevel=0.015)
        leg = 0.115
        ins_x = 0.07
        ins_y = 0.06
        legs_xy = [
            (x0 + ins_x, y0 + ins_y),
            (x1 - ins_x - leg, y0 + ins_y),
            (x0 + ins_x, y1 - ins_y - leg),
            (x1 - ins_x - leg, y1 - ins_y - leg),
        ]
        for lx, ly in legs_xy:
            self.bevel_box("M_ming_wood_dark", lx, lx + leg, ly, ly + leg, 0.0, z_bot - 0.002, bevel=0.012)
        self.box("M_ming_wood_dark", x0 + ins_x + 0.02, x0 + ins_x + leg - 0.02, y0 + ins_y + leg, y1 - ins_y - leg, 0.18, 0.25)
        self.box("M_ming_wood_dark", x1 - ins_x - leg + 0.02, x1 - ins_x - 0.02, y0 + ins_y + leg, y1 - ins_y - leg, 0.18, 0.25)

    # ---- 自然景观：雕塑感中式盘山古松、海防岩崖、碎瓦残骸 ----

    def ming_pine_tree(self, cx: float, cy: float, z0: float, height: float = 4.6, lean_x: float = 0.25, seed: int = 1):
        """浙东海防盘山古松：流畅收分深扎树根裙基（绝不露方块/绝不悬空）、曲折虬干、层叠云片雕塑松冠。"""
        segs = 6
        px, py, pz = cx, cy, z0 - 0.65  # 深埋 65cm 根基彻底杜绝坡地悬空！
        r_base = max(0.14, height * 0.048)
        # 流畅外扩喇叭形古松根基裙座，自然扎入斜坡土石
        self.cylinder("M_ming_bark", cx, cy, z0 - 0.68, z0 + 0.34, r_base * 1.62, r_base * 0.96, segs=8, smooth=True)
        # 曲折主干
        pts = [(px, py, z0)]
        total_h = height * 0.86 + 0.65
        for i in range(segs):
            t0 = i / segs
            t1 = (i + 1) / segs
            dz = total_h / segs
            dx = (lean_x * (0.24 + 0.14 * math.sin(seed + i * 1.3)) + det_range(seed * 31 + i, -0.10, 0.10)) if i > 0 else 0.0
            dy = det_range(seed * 53 + i, -0.08, 0.08) if i > 0 else 0.0
            r0 = r_base * (1.08 - t0 * 0.68)
            r1 = r_base * (1.08 - t1 * 0.68)
            self.cylinder("M_ming_bark", px, py, pz - 0.04, pz + dz + 0.04, r0, r1, segs=8, tilt_x=dx, tilt_y=dy, smooth=True)
            px += dx
            py += dy
            pz += dz
            pts.append((px, py, pz))

        # 3 层中式平展虬枝 + 丰富多簇云片松针团（彻底摆脱僵硬菱形！）
        tiers = [
            (pts[3], (-1.05 if lean_x >= 0 else 1.05), -0.16, 1.02, 0.34),
            (pts[4], (0.95 if lean_x >= 0 else -0.95),   0.14, 1.15, 0.38),
            (pts[6], lean_x * 0.40,                       0.00, 1.30, 0.44),
        ]
        scale = height / 4.6
        for ti, ((bx, by, bz), off_x, off_y, rad_xy, rad_z) in enumerate(tiers):
            s = seed * 101 + ti * 29
            ex = bx + off_x * scale * det_range(s, 0.85, 1.15)
            ey = by + off_y * scale
            ez = bz + det_range(s + 1, 0.06, 0.22) * scale
            if abs(ex - bx) > 0.22:
                mx0, mx1 = min(bx, ex), max(bx, ex)
                my0, my1 = min(by, ey) - 0.045, max(by, ey) + 0.045
                self.taper_box("M_ming_bark", mx0, mx1, my0, my1, bz - 0.05, ez + 0.04,
                               z1_left=bz + 0.04 if bx < ex else ez + 0.04,
                               z1_right=ez + 0.04 if bx < ex else bz + 0.04)
            # 每层云片由 3 团错落有机球瓣叠成柔和中国松冠剪影！
            sub_pads = [
                (0.0, 0.0, 0.14, 1.00, 1.00),
                (-0.48 * rad_xy, -0.18 * rad_xy, 0.06, 0.68, 0.82),
                ( 0.46 * rad_xy,  0.16 * rad_xy, 0.20, 0.64, 0.78),
            ]
            for pi, (dxp, dyp, dzp, kxy, kz) in enumerate(sub_pads):
                self.icosphere_blob(
                    "M_ming_pine",
                    ex + dxp * scale, ey + dyp * scale, ez + dzp * scale,
                    rx=rad_xy * kxy * scale, ry=rad_xy * 0.76 * kxy * scale, rz=rad_z * kz * scale,
                    subdiv=2, seed=s + pi * 13 + 3, noise_amp=0.16, flatten_bot=0.32, smooth=False,
                )

    def rock_cluster(self, cx: float, cy: float, z0: float, sx: float, sy: float, sz: float, seed: int = 1, count: int = 3):
        for i in range(count):
            s = seed * 73 + i * 19
            ox = det_range(s, -sx * 0.42, sx * 0.42) if i > 0 else 0.0
            oy = det_range(s + 1, -sy * 0.35, sy * 0.35) if i > 0 else 0.0
            k = 1.0 if i == 0 else det_range(s + 2, 0.50, 0.78)
            self.icosphere_blob(
                "M_ming_moss_rock", cx + ox, cy + oy, z0 + sz * k * 0.28,
                rx=sx * k * 0.55, ry=sy * k * 0.52, rz=sz * k * 0.50,
                subdiv=2, seed=s + 5, noise_amp=0.22, flatten_bot=0.35, smooth=False,
            )

    def foreground_bollard(self, cx: float, cy: float, z0: float = 0.0, h: float = 0.46):
        self.bevel_box("M_ming_brick_dark", cx - 0.16, cx + 0.16, cy - 0.16, cy + 0.16, z0 - 0.25, z0 + h * 0.80, bevel=0.03)
        self.taper_box("M_ming_brick", cx - 0.15, cx + 0.15, cy - 0.15, cy + 0.15, z0 + h * 0.80, z0 + h,
                       in_x0=0.04, in_x1=0.04, in_y0=0.04, in_y1=0.04)

    def foreground_ruin_corner(self, cx: float, cy: float, z0: float = 0.0, w: float = 0.85, h: float = 0.48):
        self.bevel_box("M_ming_brick_dark", cx - w * 0.5, cx + w * 0.18, cy - 0.16, cy + 0.14, z0 - 0.25, z0 + h, bevel=0.025)
        self.bevel_box("M_ming_brick", cx + w * 0.19, cx + w * 0.55, cy - 0.14, cy + 0.12, z0 - 0.25, z0 + h * 0.56, bevel=0.02)

    def broken_cart_prop(self, cx: float, cy: float, z0: float = 0.0):
        self.taper_box("M_ming_wood_dark", cx - 0.65, cx + 0.65, cy - 0.36, cy + 0.36, z0, z0 + 0.48,
                       z1_left=z0 + 0.24, z1_right=z0 + 0.56)
        self.box("M_ming_wood", cx - 0.72, cx - 0.652, cy - 0.32, cy + 0.32, z0 + 0.08, z0 + 0.38)
        self.cylinder("M_ming_wood_dark", cx + 0.35, cy - 0.44, z0 + 0.02, z0 + 0.12, 0.34, 0.34, segs=12)
        self.cylinder("M_ming_brick_dark", cx + 0.35, cy - 0.44, z0 + 0.01, z0 + 0.14, 0.09, 0.09, segs=10)

    def rubble_scatter(self, cx: float, cy: float, z0: float = 0.0, radius: float = 0.65, count: int = 5, seed: int = 1):
        """散落青砖瓦砾细节（紧贴地面不挡路，极大提升沧桑电影质感）。"""
        for i in range(count):
            s = seed * 59 + i * 17
            ox = det_range(s, -radius, radius)
            oy = det_range(s + 1, -radius * 0.5, radius * 0.5)
            bw = det_range(s + 2, 0.10, 0.22)
            bd = det_range(s + 3, 0.08, 0.16)
            bh = det_range(s + 4, 0.04, 0.11)
            mat = "M_ming_tile" if (i % 3 == 0) else ("M_ming_brick" if i % 2 == 0 else "M_ming_brick_dark")
            self.bevel_box(mat, cx + ox - bw * 0.5, cx + ox + bw * 0.5, cy + oy - bd * 0.5, cy + oy + bd * 0.5,
                           z0 + 0.002, z0 + bh, bevel=0.01)

    def ming_lantern_post(
        self, cx: float, cy: float, z0: float = 0.0, height: float = 2.45,
        arm_dx: float = 0.52, arm_dy: float = 0.0, with_banner: bool = False,
    ):
        """明代纤细挑檐灯杆：鼓形石柱础 + 八角老杉木细杆 + 雀替挑臂 + 暖黄木框油纸灯笼（可选素色布招幌）。"""
        self.bevel_box("M_ming_brick_dark", cx - 0.16, cx + 0.16, cy - 0.16, cy + 0.16, z0, z0 + 0.24, bevel=0.025)
        self.cylinder("M_ming_brick", cx, cy, z0 + 0.24, z0 + 0.36, 0.13, 0.10, segs=8, smooth=False)
        self.cylinder("M_ming_wood_dark", cx, cy, z0 + 0.36, z0 + height, 0.072, 0.062, segs=8, smooth=True)
        # 杆顶小瓦帽
        self.taper_box("M_ming_tile", cx - 0.14, cx + 0.14, cy - 0.14, cy + 0.14, z0 + height, z0 + height + 0.12,
                       in_x0=0.09, in_x1=0.09, in_y0=0.09, in_y1=0.09)
        # 挑臂与斜撑雀替
        ax0, ax1 = min(cx, cx + arm_dx), max(cx, cx + arm_dx)
        ay0, ay1 = min(cy, cy + arm_dy) - 0.032, max(cy, cy + arm_dy) + 0.032
        z_arm = z0 + height - 0.16
        self.bevel_box("M_ming_wood_dark", ax0 - 0.04, ax1 + 0.04, ay0, ay1, z_arm, z_arm + 0.075, bevel=0.01)
        # 雀替斜撑
        bx0 = cx + (0.04 if arm_dx >= 0 else -0.24)
        self.box("M_ming_wood", bx0, bx0 + 0.20, cy - 0.024, cy + 0.024, z_arm - 0.16, z_arm)
        # 挂灯铁钩与木框暖黄油纸明式灯笼
        lx, ly = cx + arm_dx, cy + arm_dy
        self.cylinder("M_ming_wood_dark", lx, ly, z_arm - 0.16, z_arm, 0.016, 0.016, segs=6)
        lz1 = z_arm - 0.16
        lz0 = lz1 - 0.34
        self.bevel_box("M_ming_wood_dark", lx - 0.13, lx + 0.13, ly - 0.13, ly + 0.13, lz1 - 0.03, lz1 + 0.02, bevel=0.01)
        self.bevel_box("M_ming_wood_dark", lx - 0.12, lx + 0.12, ly - 0.12, ly + 0.12, lz0 - 0.02, lz0 + 0.03, bevel=0.01)
        self.box("M_ming_glow_warm", lx - 0.095, lx + 0.095, ly - 0.095, ly + 0.095, lz0 + 0.03, lz1 - 0.03)
        for sx in (-0.102, 0.102):
            for sy in (-0.102, 0.102):
                self.box("M_ming_wood_dark", lx + sx - 0.012, lx + sx + 0.012, ly + sy - 0.012, ly + sy + 0.012, lz0 + 0.02, lz1 - 0.02)
        if with_banner:
            bx = cx - arm_dx * 0.55
            self.box("M_ming_wood", min(cx, bx) - 0.04, max(cx, bx) + 0.04, cy - 0.025, cy + 0.025, z_arm - 0.30, z_arm - 0.24)
            self.box("M_ming_cloth", bx - 0.16, bx + 0.16, cy - 0.016, cy + 0.016, z_arm - 1.18, z_arm - 0.30)
            self.box("M_ming_wood_dark", bx - 0.18, bx + 0.18, cy - 0.024, cy + 0.024, z_arm - 1.21, z_arm - 1.16)

    def museum_relief_niche(self, cx: float, y_wall: float, z0: float, z1: float, width: float, with_relief: bool = True):
        """现代海防纪念馆嵌入式历史展板相框与浅浮雕陈列龛（暖灰背板 + 黄铜细框 + 柔光洗墙顶灯）。"""
        hw = width * 0.5
        x0, x1 = cx - hw, cx + hw
        # 凹龛外沿黄铜细框 (严格凸出于 y_wall - 0.08..y_wall - 0.004，绝不共面!)
        ft = 0.048
        self.bevel_box("M_museum_bronze", x0 - ft, x1 + ft, y_wall - 0.09, y_wall - 0.004, z0 - ft, z0, bevel=0.008)
        self.bevel_box("M_museum_bronze", x0 - ft, x1 + ft, y_wall - 0.09, y_wall - 0.004, z1, z1 + ft, bevel=0.008)
        self.bevel_box("M_museum_bronze", x0 - ft, x0, y_wall - 0.09, y_wall - 0.004, z0, z1, bevel=0.008)
        self.bevel_box("M_museum_bronze", x1, x1 + ft, y_wall - 0.09, y_wall - 0.004, z0, z1, bevel=0.008)
        # 内部暖灰水磨石/石材衬底背板 (凸出 1.5cm，层次干净分明)
        self.box("M_museum_terrazzo", x0 + 0.01, x1 - 0.01, y_wall - 0.025, y_wall - 0.003, z0 + 0.01, z1 - 0.01)
        if with_relief:
            # 浅浮雕海防古图/城垣山势几何刻纹（黄铜与灰石层叠）
            self.bevel_box("M_museum_wall", x0 + 0.16, x1 - 0.16, y_wall - 0.055, y_wall - 0.026,
                           z0 + 0.16, z0 + (z1 - z0) * 0.44, bevel=0.012)
            # 浅浮雕小城垛/望塔徽记
            for k in range(3):
                rx = x0 + 0.28 + k * ((width - 0.56) / 2.5)
                self.bevel_box("M_museum_bronze", rx, rx + 0.18, y_wall - 0.068, y_wall - 0.026,
                               z0 + (z1 - z0) * 0.44, z0 + (z1 - z0) * 0.62 + (k % 2) * 0.12, bevel=0.008)
            # 上方铭文铜条带
            self.box("M_museum_bronze", x0 + 0.24, x1 - 0.24, y_wall - 0.045, y_wall - 0.026, z1 - 0.24, z1 - 0.19)
            self.box("M_museum_bronze", x0 + 0.36, x1 - 0.36, y_wall - 0.045, y_wall - 0.026, z1 - 0.34, z1 - 0.31)
        # 顶沿内藏柔和洗墙灯槽
        self.box("M_museum_bronze", x0 + 0.10, x1 - 0.10, y_wall - 0.22, y_wall - 0.02, z1 + 0.14, z1 + 0.20)
        self.box("M_museum_light",  x0 + 0.16, x1 - 0.16, y_wall - 0.19, y_wall - 0.08, z1 + 0.11, z1 + 0.14)

    # ---- UV 投影、合成与 GLB 导出 ----

    @staticmethod
    def _apply_world_box_uv(bm: bmesh.types.BMesh, uv_scale: float):
        uv_layer = bm.loops.layers.uv.verify()
        bm.normal_update()
        for f in bm.faces:
            n = f.normal
            ax, ay, az = abs(n.x), abs(n.y), abs(n.z)
            for loop in f.loops:
                co = loop.vert.co
                if az >= ax and az >= ay:
                    u_c, v_c = co.x * uv_scale, co.y * uv_scale
                elif ax >= ay:
                    u_c, v_c = co.y * uv_scale, co.z * uv_scale
                else:
                    u_c, v_c = co.x * uv_scale, co.z * uv_scale
                loop[uv_layer].uv = (u_c, v_c)

    def build_blender_scene(self) -> Tuple[bpy.types.Object, dict]:
        bpy.ops.wm.read_factory_settings(use_empty=True)
        scene = bpy.context.scene

        merged_bm = bmesh.new()
        uv_dst = merged_bm.loops.layers.uv.verify()
        mat_names: List[str] = []
        mat_objs: List[bpy.types.Material] = []

        for mat_name, src_bm in self.bms.items():
            if len(src_bm.faces) == 0:
                src_bm.free()
                continue
            mat_idx = len(mat_names)
            mat_names.append(mat_name)
            mat_objs.append(get_or_create_material(mat_name))

            uv_scale = MATERIAL_META[mat_name][0]
            if mat_name == "M_ming_sky":
                uv_src = src_bm.loops.layers.uv.verify()
                zs = [v.co.z for v in src_bm.verts]
                zmin, zmax = min(zs), max(zs)
                span = max(1e-4, zmax - zmin)
                for f in src_bm.faces:
                    for lp in f.loops:
                        co = lp.vert.co
                        ang = (math.atan2(co.y, co.x) / math.tau) + 0.5
                        lp[uv_src].uv = (ang, (co.z - zmin) / span)
            else:
                self._apply_world_box_uv(src_bm, uv_scale)

            uv_src = src_bm.loops.layers.uv.verify()
            bmesh.ops.triangulate(src_bm, faces=src_bm.faces[:])
            vmap = {}
            for v in src_bm.verts:
                vmap[v] = merged_bm.verts.new(v.co)
            for f in src_bm.faces:
                nv = [vmap[v] for v in f.verts]
                try:
                    nf = merged_bm.faces.new(nv)
                except ValueError:
                    continue
                nf.material_index = mat_idx
                nf.smooth = f.smooth
                for src_lp, dst_lp in zip(f.loops, nf.loops):
                    dst_lp[uv_dst].uv = src_lp[uv_src].uv
            src_bm.free()
        self.bms.clear()

        merged_bm.normal_update()
        mesh = bpy.data.meshes.new(f"{self.map_name}_mesh")
        merged_bm.to_mesh(mesh)
        tris = len(merged_bm.faces)
        verts = len(merged_bm.verts)
        if verts > 0:
            xs = [v.co.x for v in merged_bm.verts]
            ys = [v.co.y for v in merged_bm.verts]
            zs = [v.co.z for v in merged_bm.verts]
            bounds_m = {
                "x": [round(min(xs), 3), round(max(xs), 3)],
                "y_depth": [round(min(ys), 3), round(max(ys), 3)],
                "z_height": [round(min(zs), 3), round(max(zs), 3)],
            }
        else:
            bounds_m = {"x": [0, 0], "y_depth": [0, 0], "z_height": [0, 0]}
        merged_bm.free()

        for m in mat_objs:
            mesh.materials.append(m)
        mesh.update()

        obj = bpy.data.objects.new(self.map_name, mesh)
        scene.collection.objects.link(obj)
        stats = {
            "name": self.map_name,
            "triangles": tris,
            "vertices": verts,
            "materials": mat_names,
            "material_count": len(mat_names),
            "bounds_m": bounds_m,
            "landmarks": self.landmarks,
        }
        return obj, stats

    def export_glb(self, out_path: Path, jpeg_quality: int = 80) -> dict:
        out_path.parent.mkdir(parents=True, exist_ok=True)
        _, stats = self.build_blender_scene()

        bpy.ops.export_scene.gltf(
            filepath=str(out_path),
            export_format="GLB",
            export_yup=True,
            export_tangents=True,
            export_normals=True,
            export_texcoords=True,
            export_materials="EXPORT",
            export_image_format="JPEG",
            export_image_quality=jpeg_quality,
            export_draco_mesh_compression_enable=False,
            export_animations=False,
        )

        raw_bytes = out_path.stat().st_size
        buf = io.BytesIO()
        with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
            zf.write(out_path, out_path.name)
        zip_bytes = len(buf.getvalue())

        stats["file"] = out_path.name
        stats["raw_bytes"] = raw_bytes
        stats["zip_bytes"] = zip_bytes
        return stats
