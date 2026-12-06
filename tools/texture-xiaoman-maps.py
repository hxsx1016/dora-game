#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Upgrade all five Xiaoman-line room GLBs with world-scale box UVs, tangents, and calibrated 14-slot Ming PBR textures.

Key upgrades:
- Expands from 8 architectural slots to 14 architectural + wilderness natural slots:
  M_xm3d_stone, stone_dark, wood, wood_dark, plaster, earth, metal, void,
  foliage_pine, bark, moss_rock, trail_dirt, water, soft_soil.
- Calibrates sRGB BaseColor into physically realistic dark-Ming albedo values (sRGB 56-142 instead of crushed 22-68)
  so directional moonlight, warm lanterns, and edge bevels separate walkable paths, obstacles, foliage, and backdrops
  within 0.5 seconds while preserving atmospheric nocturnal mood.
"""

import io
import json
import math
import os
import struct
import sys

try:
    from PIL import Image as _PilImage
except ImportError:
    _PilImage = None

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(SCRIPT_DIR)
sys.path.insert(0, SCRIPT_DIR)

from glb_voxel_lib import GlbBuilder, clamp_u8, encode_png_rgba

ASSET_DIR = os.path.join(ROOT, "assets", "xiaoman3d")
ROOMS = ("outside", "village", "forest", "tower", "gate")
WORLD_CHUNKS = ("xm_world_0", "xm_world_1", "xm_world_2", "xm_world_3", "xm_world_4")


# ---------------------------------------------------------------- Deterministic Noise

def _hash2(ix: int, iy: int, seed: int) -> float:
    n = (ix * 374761393 + iy * 668265263 + seed * 1442695041) & 0xFFFFFFFF
    n = ((n ^ (n >> 13)) * 1274126177) & 0xFFFFFFFF
    return ((n ^ (n >> 16)) & 0xFFFFFF) / 16777216.0


def _tile_noise(u: float, v: float, period: int, seed: int) -> float:
    x = (u % 1.0) * period
    y = (v % 1.0) * period
    x0 = int(math.floor(x)) % period
    y0 = int(math.floor(y)) % period
    x1 = (x0 + 1) % period
    y1 = (y0 + 1) % period
    fx = x - math.floor(x)
    fy = y - math.floor(y)
    sx = fx * fx * (3.0 - 2.0 * fx)
    sy = fy * fy * (3.0 - 2.0 * fy)
    n00 = _hash2(x0, y0, seed)
    n10 = _hash2(x1, y0, seed)
    n01 = _hash2(x0, y1, seed)
    n11 = _hash2(x1, y1, seed)
    nx0 = n00 + (n10 - n00) * sx
    nx1 = n01 + (n11 - n01) * sx
    return nx0 + (nx1 - nx0) * sy


def _fbm(u: float, v: float, base_p: int, seed: int) -> float:
    val = 0.0
    amp = 0.55
    p = base_p
    for o in range(3):
        val += amp * _tile_noise(u, v, p, seed + o * 31)
        p *= 2
        amp *= 0.48
    return val / 0.945


# ---------------------------------------------------------------- Calibrated 14-Slot Ming PBR Synthesis

def _encode_opaque_png(size: int, rgba: bytearray, target_size: int = 0) -> bytes:
    """将不透明贴图编码为最紧 RGB 无损 PNG（无 Pillow 时回退原始 RGBA 编码）。"""
    if _PilImage is None:
        return encode_png_rgba(size, size, rgba)
    im = _PilImage.frombytes("RGBA", (size, size), bytes(rgba)).convert("RGB")
    if target_size > 0 and target_size != size:
        im = im.resize((target_size, target_size), _PilImage.Resampling.BILINEAR)
    buf = io.BytesIO()
    im.save(buf, format="PNG", optimize=True, compress_level=9)
    return buf.getvalue()


def make_pbr_maps(mat_name: str, room: str, size: int = 128, compact: bool = False):
    """Synthesize (albedo_png, normal_png, mr_png) with physically calibrated dark-Ming reflectance."""
    albedo = bytearray(size * size * 4)
    mr = bytearray(size * size * 4)  # glTF: G=roughness, B=metallic
    height = [0.0] * (size * size)

    is_world_chunk = room.startswith("xm_world_")
    room_tint = {
        "outside": (0.95, 0.99, 1.06),
        "village": (0.98, 0.99, 1.03),
        "forest":  (0.92, 1.02, 0.96),
        "tower":   (0.99, 0.98, 1.01),
        "gate":    (0.93, 0.97, 1.06),
    }.get(room, (0.96, 0.99, 1.02))
    if is_world_chunk:
        room_tint = (0.96, 0.99, 1.02)

    for py in range(size):
        v = py / size
        for px in range(size):
            u = px / size
            idx = py * size + px
            o = idx * 4

            if mat_name in ("M_xm3d_stone", "M_xm3d_stone_dark"):
                dark = (mat_name == "M_xm3d_stone_dark")
                row = int(v * 6.0)
                rv = (v * 6.0) - row
                bu = (u * 3.0 + (0.5 if (row % 2) else 0.0)) % 1.0
                brick_id = int((u * 3.0 + (0.5 if (row % 2) else 0.0))) % 3
                mortar = (rv < 0.08 or rv > 0.95 or bu < 0.05 or bu > 0.965)
                grain = _fbm(u, v, 8, 101 + (17 if dark else 0))
                moss = _fbm(u, v, 4, 211)
                brick_var = (_hash2(brick_id, row, 77) - 0.5) * 20.0

                if dark:
                    br, bg, bb = 72, 78, 90
                else:
                    br, bg, bb = (118, 126, 138) if room == "village" else ((108, 115, 127) if is_world_chunk else (102, 110, 122))

                if mortar:
                    r, g, b = br * 0.42, bg * 0.44, bb * 0.48
                    h = 0.14 + grain * 0.14
                    rough = 0.95
                else:
                    bevel = 1.15 if (not dark and (rv < 0.14 or bu < 0.10)) else 1.0
                    shade = (0.78 + grain * 0.40) * bevel
                    r = (br + brick_var) * shade
                    g = (bg + brick_var) * shade
                    b = (bb + brick_var) * shade
                    if room == "forest" and moss > 0.58:
                        m = min(0.75, (moss - 0.58) * 1.5)
                        r = r * (1 - m) + 52 * m
                        g = g * (1 - m) + 86 * m
                        b = b * (1 - m) + 64 * m
                    h = 0.66 + grain * 0.28
                    rough = 0.70 + grain * 0.20 - (0.12 if moss > 0.65 else 0.0)
                metal = 0.04

            elif mat_name in ("M_xm3d_wood", "M_xm3d_wood_dark"):
                dark = (mat_name == "M_xm3d_wood_dark")
                plank = int(v * 5.0)
                pv = (v * 5.0) - plank
                seam = (pv < 0.055 or pv > 0.965)
                fiber = _tile_noise(u, v * 0.25, 16, 307 + plank * 13) * 0.6 + _fbm(u, v * 4.0, 4, 331) * 0.4
                pvar = (_hash2(plank, 3, 41) - 0.5) * 16.0
                br, bg, bb = (74, 58, 44) if dark else (118, 92, 66)
                if seam:
                    r, g, b = br * 0.42, bg * 0.40, bb * 0.40
                    h = 0.18
                    rough = 0.95
                else:
                    s = 0.76 + fiber * 0.42
                    r, g, b = (br + pvar) * s, (bg + pvar) * s, (bb + pvar) * s
                    h = 0.58 + fiber * 0.34
                    rough = 0.76 + (1.0 - fiber) * 0.16
                metal = 0.0

            elif mat_name == "M_xm3d_plaster":
                n1 = _fbm(u, v, 6, 409)
                n2 = _fbm(u, v, 12, 433)
                peel = n1 < 0.30
                if peel:
                    r, g, b = 92 * (0.8 + n2 * 0.3), 82 * (0.8 + n2 * 0.3), 74 * (0.8 + n2 * 0.3)
                    h = 0.35 + n2 * 0.20
                    rough = 0.92
                else:
                    s = 0.80 + n1 * 0.30 + (n2 - 0.5) * 0.12
                    r, g, b = 124 * s, 126 * s, 132 * s
                    h = 0.72 + n2 * 0.16
                    rough = 0.84 + n2 * 0.10
                metal = 0.0

            elif mat_name == "M_xm3d_earth":
                n1 = _fbm(u, v, 8, 503)
                peb = _tile_noise(u, v, 24, 541)
                if room == "forest":
                    # 深苔林地（与浅褐踩实土径形成清晰边界）
                    br, bg, bb = 54, 72, 58
                else:
                    br, bg, bb = 78, 73, 66
                s = 0.74 + n1 * 0.42 + (peb - 0.5) * 0.18
                r, g, b = br * s, bg * s, bb * s
                h = 0.45 + n1 * 0.35 + peb * 0.20
                rough = 0.88 + peb * 0.10
                metal = 0.0

            elif mat_name == "M_xm3d_trail_dirt":
                # 踩实林间/院内步行小径（偏暖浅褐，一眼辨认可通行路径）
                n1 = _fbm(u, v, 6, 569)
                peb = _tile_noise(u, v, 20, 587)
                rut = math.sin(v * 2.0 * math.pi * 2.0 + n1 * 1.6) * 0.08
                br, bg, bb = (106, 94, 78) if room == "forest" else (96, 91, 84)
                s = 0.80 + n1 * 0.34 + (peb - 0.5) * 0.16 + rut
                r, g, b = br * s, bg * s, bb * s
                h = 0.50 + n1 * 0.28 + peb * 0.18
                rough = 0.86 + peb * 0.10
                metal = 0.0

            elif mat_name == "M_xm3d_soft_soil":
                # 空村翻松深褐软土（暗暖颗粒土坑，明确传达「投瓶无声」）
                clod = _tile_noise(u, v, 14, 613)
                fine = _tile_noise(u, v, 32, 619)
                s = 0.64 + clod * 0.48 + (fine - 0.5) * 0.24
                r, g, b = 66 * s, 51 * s, 39 * s
                h = 0.25 + clod * 0.55 + fine * 0.20
                rough = 0.96
                metal = 0.0

            elif mat_name == "M_xm3d_bark":
                # 竖向粗裂古松树皮与盘根（强烈纵沟肌理）
                ridge = _tile_noise(u * 3.0, v * 0.35, 16, 733)
                cracks = _fbm(u * 2.5, v * 0.5, 8, 751)
                furrow = ridge * 0.65 + cracks * 0.35
                moss_patch = _fbm(u, v, 4, 769)
                if furrow < 0.34:
                    r, g, b = 46, 36, 28
                    h = 0.18
                else:
                    s = 0.78 + furrow * 0.46
                    r, g, b = 82 * s, 64 * s, 48 * s
                    h = 0.55 + furrow * 0.40
                if room == "forest" and moss_patch > 0.66:
                    m = min(0.65, (moss_patch - 0.66) * 1.8)
                    r = r * (1 - m) + 52 * m
                    g = g * (1 - m) + 84 * m
                    b = b * (1 - m) + 60 * m
                rough = 0.90
                metal = 0.0

            elif mat_name == "M_xm3d_foliage_pine":
                # 苍松针叶冠簇：细密青绿针叶 + 冷月霜青叶尖高光
                clump = _fbm(u, v, 6, 809)
                needles = _tile_noise(u, v, 28, 827)
                tips = clump * 0.58 + needles * 0.42
                if tips > 0.62:
                    t = (tips - 0.62) / 0.38
                    r = 56 + 38 * t
                    g = 96 + 44 * t
                    b = 76 + 38 * t
                else:
                    s = 0.68 + tips * 0.52
                    r, g, b = 46 * s, 84 * s, 66 * s
                h = 0.30 + needles * 0.42 + clump * 0.28
                rough = 0.84
                metal = 0.0

            elif mat_name == "M_xm3d_moss_rock":
                # 苔藓山岩 / 溪岸卵石：冷灰石脊 + 斑驳青苔
                rock = _fbm(u, v, 6, 863)
                speck = _tile_noise(u, v, 24, 881)
                moss = _fbm(u, v, 4, 907)
                s = 0.76 + rock * 0.38 + (speck - 0.5) * 0.14
                r, g, b = 96 * s, 105 * s, 110 * s
                if moss > 0.54:
                    m = min(0.78, (moss - 0.54) * 1.6)
                    r = r * (1 - m) + 58 * m
                    g = g * (1 - m) + 96 * m
                    b = b * (1 - m) + 74 * m
                h = 0.42 + rock * 0.42 + speck * 0.16
                rough = 0.82
                metal = 0.02

            elif mat_name == "M_xm3d_water":
                # 独立冷月夜水（护城河 / 旧渠 / 溪湾）：明显冷青波纹与月光反光
                rip = math.sin((v * 7.0 + _fbm(u, v, 4, 601) * 1.5) * 2.0 * math.pi) * 0.5 + 0.5
                shimmer = _tile_noise(u * 2.0, v * 4.0, 12, 631)
                s = 0.72 + rip * 0.52 + shimmer * 0.20
                br, bg, bb = (38, 70, 88) if room == "gate" else (42, 78, 96)
                r, g, b = br * s, bg * s, bb * s
                h = 0.35 + rip * 0.50
                rough = 0.18 + (1.0 - rip) * 0.16
                metal = 0.28

            elif mat_name == "M_xm3d_metal":
                n = _fbm(u, v, 10, 653)
                s = 0.76 + n * 0.46
                r, g, b = 82 * s, 92 * s, 106 * s
                h = 0.50 + n * 0.35
                rough = 0.36 + (1.0 - n) * 0.22
                metal = 0.55

            elif mat_name == "M_xm3d_beacon_warm":
                n = _fbm(u, v, 6, 733)
                r, g, b = 248 + n * 7, 198 + n * 24, 114 + n * 26
                h = 0.50 + n * 0.08
                rough = 0.72
                metal = 0.0

            else:  # M_xm3d_void
                n = _fbm(u, v, 6, 701)
                r, g, b = 12 + n * 6, 13 + n * 6, 16 + n * 8
                h = 0.5
                rough = 0.98
                metal = 0.0

            albedo[o]     = clamp_u8(r * room_tint[0])
            albedo[o + 1] = clamp_u8(g * room_tint[1])
            albedo[o + 2] = clamp_u8(b * room_tint[2])
            albedo[o + 3] = 255

            mr[o]     = 255
            mr[o + 1] = clamp_u8(rough * 255.0)
            mr[o + 2] = clamp_u8(metal * 255.0)
            mr[o + 3] = 255
            height[idx] = h

    # Tangent-space normal map from tileable heightfield
    normal = bytearray(size * size * 4)
    strength = 2.6 if mat_name != "M_xm3d_void" else 0.0
    for py in range(size):
        ym = (py - 1) % size
        yp = (py + 1) % size
        for px in range(size):
            xm = (px - 1) % size
            xp = (px + 1) % size
            dx = (height[py * size + xp] - height[py * size + xm]) * strength
            dy = (height[yp * size + px] - height[ym * size + px]) * strength
            nx, ny, nz = -dx, -dy, 1.0
            inv = 1.0 / math.sqrt(nx * nx + ny * ny + nz * nz)
            o = (py * size + px) * 4
            normal[o]     = clamp_u8((nx * inv * 0.5 + 0.5) * 255.0)
            normal[o + 1] = clamp_u8((ny * inv * 0.5 + 0.5) * 255.0)
            normal[o + 2] = clamp_u8((nz * inv * 0.5 + 0.5) * 255.0)
            normal[o + 3] = 255

    if compact:
        aux_size = max(48, (size * 2) // 3)
        return (
            _encode_opaque_png(size, albedo),
            _encode_opaque_png(size, normal, aux_size),
            _encode_opaque_png(size, mr, aux_size),
        )
    return (
        encode_png_rgba(size, size, albedo),
        encode_png_rgba(size, size, normal),
        encode_png_rgba(size, size, mr),
    )


# ---------------------------------------------------------------- GLB Reader & Box-UV Rebuilder

def read_glb(path: str):
    with open(path, "rb") as f:
        data = f.read()
    magic, ver, length = struct.unpack_from("<4sII", data, 0)
    assert magic == b"glTF" and ver == 2, f"Invalid GLB: {path}"
    jlen, jtype = struct.unpack_from("<I4s", data, 12)
    assert jtype == b"JSON"
    gltf = json.loads(data[20:20 + jlen].decode("utf-8"))
    boff = 20 + jlen
    blen, btype = struct.unpack_from("<I4s", data, boff)
    assert btype == b"BIN\x00"
    bin_chunk = data[boff + 8:boff + 8 + blen]
    return gltf, bin_chunk


def read_accessor(gltf, bin_chunk, acc_idx: int):
    acc = gltf["accessors"][acc_idx]
    bv = gltf["bufferViews"][acc["bufferView"]]
    offset = bv.get("byteOffset", 0) + acc.get("byteOffset", 0)
    count = acc["count"]
    ctype = acc["componentType"]
    atype = acc["type"]
    fmt_char = {5120: "b", 5121: "B", 5122: "h", 5123: "H", 5125: "I", 5126: "f"}[ctype]
    ncomp = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[atype]
    comp_size = struct.calcsize("<" + fmt_char)
    stride = bv.get("byteStride", comp_size * ncomp)
    out = []
    for i in range(count):
        base = offset + i * stride
        vals = struct.unpack_from(f"<{ncomp}{fmt_char}", bin_chunk, base)
        out.append(vals[0] if ncomp == 1 else vals)
    return out


def box_uv_and_tangent(p, n, tile_scale: float = 0.85):
    """World-space triplanar/box UV projection + orthogonal tangent for a vertex (x,y,z) and normal (nx,ny,nz)."""
    ax, ay, az = abs(n[0]), abs(n[1]), abs(n[2])
    if ay >= ax and ay >= az:
        u = p[0] * tile_scale
        v = p[2] * tile_scale
        tang = (1.0, 0.0, 0.0, 1.0)
    elif ax >= az:
        u = (-p[2] if n[0] >= 0 else p[2]) * tile_scale
        v = -p[1] * tile_scale
        tang = (0.0, 0.0, -1.0 if n[0] >= 0 else 1.0, 1.0)
    else:
        u = (p[0] if n[2] >= 0 else -p[0]) * tile_scale
        v = -p[1] * tile_scale
        tang = (1.0 if n[2] >= 0 else -1.0, 0.0, 0.0, 1.0)
    return (u, v), tang


def process_room(room: str):
    path = os.path.join(ASSET_DIR, f"{room}.glb")
    gltf, bin_chunk = read_glb(path)

    old_mats = gltf.get("materials", [])
    old_meshes = gltf.get("meshes", [])
    old_nodes = gltf.get("nodes", [])
    is_world_chunk = room.startswith("xm_world_")
    tex_size = 96 if is_world_chunk else 128

    glb = GlbBuilder(generator="tools/texture-xiaoman-maps.py")
    sampler_repeat = glb.add_sampler(mag=9729, min_f=9729, wrap_s=10497, wrap_t=10497)

    new_mat_map = {}
    for m_idx, m in enumerate(old_mats):
        mname = m.get("name", "M_xm3d_stone")
        alb_png, nrm_png, mr_png = make_pbr_maps(mname, room, size=tex_size, compact=is_world_chunk)
        t_alb = glb.add_png_texture(alb_png, sampler_repeat, name=f"{room}_{mname}_alb")
        t_nrm = glb.add_png_texture(nrm_png, sampler_repeat, name=f"{room}_{mname}_nrm")
        t_mr  = glb.add_png_texture(mr_png, sampler_repeat, name=f"{room}_{mname}_mr")
        emissive = None
        if mname == "M_xm3d_water":
            emissive = (0.09, 0.16, 0.19)
        elif mname == "M_xm3d_foliage_pine":
            emissive = (0.03, 0.06, 0.05)
        elif mname == "M_xm3d_trail_dirt":
            emissive = (0.03, 0.025, 0.02)
        elif mname == "M_xm3d_beacon_warm":
            emissive = (0.92, 0.68, 0.30)
        new_mat_map[m_idx] = glb.add_material(
            mname,
            base_color=(1.0, 1.0, 1.0, 1.0),
            metallic=1.0,
            roughness=1.0,
            base_tex=t_alb,
            normal_tex=t_nrm,
            mr_tex=t_mr,
            emissive_tex=t_alb if emissive else None,
            emissive_factor=emissive,
        )

    new_mesh_map = {}
    total_tris = 0
    for mesh_idx, mesh in enumerate(old_meshes):
        prims_out = []
        for prim in mesh.get("primitives", []):
            attrs = prim["attributes"]
            positions = read_accessor(gltf, bin_chunk, attrs["POSITION"])
            normals = read_accessor(gltf, bin_chunk, attrs["NORMAL"]) if "NORMAL" in attrs else None
            if "indices" in prim:
                indices = read_accessor(gltf, bin_chunk, prim["indices"])
            else:
                indices = list(range(len(positions)))

            old_m_idx = prim.get("material", 0)
            mname = old_mats[old_m_idx].get("name", "") if old_m_idx < len(old_mats) else ""
            if "wood" in mname or "bark" in mname:
                tscale = 0.72
            elif "stone" in mname or "rock" in mname:
                tscale = 0.95
            elif "foliage" in mname:
                tscale = 1.25
            else:
                tscale = 0.85

            out_pos, out_nrm, out_uv, out_tng, out_idx = [], [], [], [], []
            vert_cache = {} if is_world_chunk else None
            for t in range(0, len(indices), 3):
                i0, i1, i2 = indices[t], indices[t + 1], indices[t + 2]
                p0, p1, p2 = positions[i0], positions[i1], positions[i2]
                e1 = (p1[0] - p0[0], p1[1] - p0[1], p1[2] - p0[2])
                e2 = (p2[0] - p0[0], p2[1] - p0[1], p2[2] - p0[2])
                fnx = e1[1] * e2[2] - e1[2] * e2[1]
                fny = e1[2] * e2[0] - e1[0] * e2[2]
                fnz = e1[0] * e2[1] - e1[1] * e2[0]
                flen = math.sqrt(fnx * fnx + fny * fny + fnz * fnz)
                if flen < 1e-10:
                    continue
                fn = (fnx / flen, fny / flen, fnz / flen)
                tri_indices = []
                for vi, vp in ((i0, p0), (i1, p1), (i2, p2)):
                    vn = normals[vi] if normals is not None else fn
                    uv, tang = box_uv_and_tangent(vp, fn, tscale)
                    if vert_cache is not None:
                        key = (
                            round(vp[0], 4), round(vp[1], 4), round(vp[2], 4),
                            round(vn[0], 3), round(vn[1], 3), round(vn[2], 3),
                            round(uv[0], 4), round(uv[1], 4),
                            int(tang[0]), int(tang[2]),
                        )
                        cached = vert_cache.get(key)
                        if cached is not None:
                            tri_indices.append(cached)
                            continue
                        new_i = len(out_pos) // 3
                        vert_cache[key] = new_i
                        out_pos.extend(vp)
                        out_nrm.extend(vn)
                        out_uv.extend(uv)
                        out_tng.extend(tang)
                        tri_indices.append(new_i)
                    else:
                        new_i = len(out_pos) // 3
                        out_pos.extend(vp)
                        out_nrm.extend(vn)
                        out_uv.extend(uv)
                        out_tng.extend(tang)
                        tri_indices.append(new_i)
                out_idx.extend(tri_indices)
                total_tris += 1

            prims_out.append((
                {"positions": out_pos, "normals": out_nrm, "uvs": out_uv, "tangents": out_tng, "indices": out_idx},
                new_mat_map[old_m_idx],
            ))
        new_mesh_map[mesh_idx] = glb.add_mesh(mesh.get("name", f"{room}_mesh_{mesh_idx}"), prims_out)

    for node in old_nodes:
        glb.add_node(
            node.get("name", "node"),
            mesh=new_mesh_map[node["mesh"]] if "mesh" in node else None,
            translation=node.get("translation"),
            rotation=node.get("rotation"),
            scale=node.get("scale"),
        )

    nbytes = glb.save(path)
    print(f"[map-pbr] {room:<12s} {nbytes:7d}B  {total_tris:4d} tris  mats={len(new_mat_map)} ({tex_size}px calibrated PBR + UV + TBN)")


def main():
    for room in ROOMS:
        process_room(room)
    for chunk in WORLD_CHUNKS:
        if os.path.exists(os.path.join(ASSET_DIR, f"{chunk}.glb")):
            process_room(chunk)


if __name__ == "__main__":
    main()
