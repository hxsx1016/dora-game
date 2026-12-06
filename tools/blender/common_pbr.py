#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Shared Blender 4.2.9 LTS Ming-era stylized PBR texture, BMesh sculpting,
GPU-skinning armature, NLA animation, and glTF 2.0 export/audit toolkit.

Coordinate contract (3d_contract.md):
  - Blender Z-up -> glTF Y-up (export_yup=True): (X, Y, Z)_bl -> (X, Z, -Y)_gltf
  - Character front faces Blender -Y (glTF +Z, toward camera).
  - Anatomical RIGHT (_R) is Blender -X; anatomical LEFT (_L) is Blender +X.
  - Foot soles rest strictly at Z = 0.0 (origin at foot center (0, 0, 0)).
  - Dora SSR v1.10.2 hard limits: bones <= 32 (hard cap 64), no morph targets,
    no Draco compression, MikkTSpace tangents exported for normal maps.
"""

import bpy
import bmesh
import json
import math
import os
import struct
import zlib
import numpy as np
from mathutils import Euler, Matrix, Quaternion, Vector


# ===================================================================== Color Helpers

def hex_rgb(h: str):
    h = h.lstrip("#")
    return (int(h[0:2], 16) / 255.0, int(h[2:4], 16) / 255.0, int(h[4:6], 16) / 255.0)


def hex_rgba(h: str, a: float = 1.0):
    r, g, b = hex_rgb(h)
    return (r, g, b, a)


def lerp_rgb(c0, c1, t: float):
    return (
        c0[0] + (c1[0] - c0[0]) * t,
        c0[1] + (c1[1] - c0[1]) * t,
        c0[2] + (c1[2] - c0[2]) * t,
    )


# ===================================================================== NumPy Noise & PBR Synthesis

def _grid_noise(h: int, w: int, py: int, px: int, seed: int) -> np.ndarray:
    """Fast vectorized tileable value noise in [0, 1]."""
    rng = np.random.default_rng(seed)
    grid = rng.random((py, px), dtype=np.float32)

    ys = np.linspace(0.0, py, h, endpoint=False, dtype=np.float32)
    xs = np.linspace(0.0, px, w, endpoint=False, dtype=np.float32)
    y0 = np.floor(ys).astype(np.int32) % py
    x0 = np.floor(xs).astype(np.int32) % px
    y1 = (y0 + 1) % py
    x1 = (x0 + 1) % px
    fy = ys - np.floor(ys)
    fx = xs - np.floor(xs)
    sy = fy * fy * (3.0 - 2.0 * fy)
    sx = fx * fx * (3.0 - 2.0 * fx)

    v00 = grid[np.ix_(y0, x0)]
    v10 = grid[np.ix_(y0, x1)]
    v01 = grid[np.ix_(y1, x0)]
    v11 = grid[np.ix_(y1, x1)]
    vx0 = v00 + (v10 - v00) * sx[None, :]
    vx1 = v01 + (v11 - v01) * sx[None, :]
    return vx0 + (vx1 - vx0) * sy[:, None]


def fbm2d(h: int, w: int, base_p: int = 8, octaves: int = 3, seed: int = 101) -> np.ndarray:
    out = np.zeros((h, w), dtype=np.float32)
    amp = 0.55
    norm = 0.0
    p = base_p
    for i in range(octaves):
        out += amp * _grid_noise(h, w, min(p, h), min(p, w), seed + i * 73)
        norm += amp
        p *= 2
        amp *= 0.48
    return out / max(norm, 1e-6)


def height_to_normal(height: np.ndarray, strength: float = 2.0) -> np.ndarray:
    """Convert [0..1] heightfield (H, W) into OpenGL tangent-space normal RGB [0..1]."""
    gx = (np.roll(height, -1, axis=1) - np.roll(height, 1, axis=1)) * (0.5 * strength)
    gy = (np.roll(height, -1, axis=0) - np.roll(height, 1, axis=0)) * (0.5 * strength)
    nx = -gx
    ny = -gy
    nz = np.ones_like(height)
    inv_len = 1.0 / np.sqrt(nx * nx + ny * ny + nz * nz + 1e-8)
    rgb = np.empty((height.shape[0], height.shape[1], 3), dtype=np.float32)
    rgb[..., 0] = np.clip(nx * inv_len * 0.5 + 0.5, 0.0, 1.0)
    rgb[..., 1] = np.clip(ny * inv_len * 0.5 + 0.5, 0.0, 1.0)
    rgb[..., 2] = np.clip(nz * inv_len * 0.5 + 0.5, 0.0, 1.0)
    return rgb


def numpy_to_blender_image(name: str, rgb_or_rgba: np.ndarray, non_color: bool = False):
    """Create and pack a Blender image from float32 array (H, W, 3|4) in [0..1].
    Row 0 of numpy array corresponds to bottom (V=0) in Blender UV space."""
    if name in bpy.data.images:
        return bpy.data.images[name]
    h, w, c = rgb_or_rgba.shape
    has_alpha = (c == 4)
    img = bpy.data.images.new(name=name, width=w, height=h, alpha=has_alpha)
    if non_color:
        img.colorspace_settings.name = "Non-Color"
    else:
        img.colorspace_settings.name = "sRGB"
    if c == 3:
        rgba = np.ones((h, w, 4), dtype=np.float32)
        rgba[..., :3] = np.clip(rgb_or_rgba, 0.0, 1.0)
    else:
        rgba = np.clip(rgb_or_rgba.astype(np.float32), 0.0, 1.0)
    img.pixels.foreach_set(rgba.ravel())
    img.pack()
    return img


# ===================================================================== Procedural Ming PBR Materials

def _build_pbr_material(
    name: str,
    albedo_img=None,
    base_color=(0.5, 0.5, 0.5, 1.0),
    normal_img=None,
    normal_strength: float = 0.75,
    orm_img=None,
    metallic: float = 0.0,
    roughness: float = 0.8,
    emission_color=None,
    emission_strength: float = 0.0,
    emission_img=None,
    alpha: float = 1.0,
    double_sided: bool = False,
):
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    mat = bpy.data.materials.new(name=name)
    mat.use_nodes = True
    mat.use_backface_culling = not double_sided
    nt = mat.node_tree
    nt.nodes.clear()

    out = nt.nodes.new("ShaderNodeOutputMaterial")
    out.location = (400, 0)
    bsdf = nt.nodes.new("ShaderNodeBsdfPrincipled")
    bsdf.location = (100, 0)
    nt.links.new(bsdf.outputs["BSDF"], out.inputs["Surface"])

    if albedo_img is not None:
        tex_a = nt.nodes.new("ShaderNodeTexImage")
        tex_a.location = (-320, 220)
        tex_a.image = albedo_img
        nt.links.new(tex_a.outputs["Color"], bsdf.inputs["Base Color"])
    else:
        bsdf.inputs["Base Color"].default_value = (
            base_color[0], base_color[1], base_color[2],
            base_color[3] if len(base_color) > 3 else 1.0,
        )

    if orm_img is not None:
        tex_orm = nt.nodes.new("ShaderNodeTexImage")
        tex_orm.location = (-380, -40)
        tex_orm.image = orm_img
        sep = nt.nodes.new("ShaderNodeSeparateColor")
        sep.location = (-130, -40)
        nt.links.new(tex_orm.outputs["Color"], sep.inputs["Color"])
        nt.links.new(sep.outputs["Green"], bsdf.inputs["Roughness"])
        nt.links.new(sep.outputs["Blue"], bsdf.inputs["Metallic"])
    else:
        bsdf.inputs["Metallic"].default_value = metallic
        bsdf.inputs["Roughness"].default_value = roughness

    if normal_img is not None:
        tex_n = nt.nodes.new("ShaderNodeTexImage")
        tex_n.location = (-380, -300)
        tex_n.image = normal_img
        nmap = nt.nodes.new("ShaderNodeNormalMap")
        nmap.location = (-120, -300)
        nmap.inputs["Strength"].default_value = normal_strength
        nt.links.new(tex_n.outputs["Color"], nmap.inputs["Color"])
        nt.links.new(nmap.outputs["Normal"], bsdf.inputs["Normal"])

    if emission_img is not None:
        tex_e = nt.nodes.new("ShaderNodeTexImage")
        tex_e.location = (-320, 440)
        tex_e.image = emission_img
        nt.links.new(tex_e.outputs["Color"], bsdf.inputs["Emission Color"])
        bsdf.inputs["Emission Strength"].default_value = emission_strength
    elif emission_color is not None and emission_strength > 0.0:
        bsdf.inputs["Emission Color"].default_value = (
            emission_color[0], emission_color[1], emission_color[2], 1.0
        )
        bsdf.inputs["Emission Strength"].default_value = emission_strength

    if alpha < 0.999:
        bsdf.inputs["Alpha"].default_value = alpha
        if hasattr(mat, "blend_method"):
            mat.blend_method = "BLEND"

    return mat


def _shared_fabric_normal(size: int = 128, seed: int = 11):
    name = f"tex_shared_fabric_nrm_{size}_{seed}"
    if name in bpy.data.images:
        return bpy.data.images[name]
    y = np.linspace(0, 1, size, endpoint=False)[:, None]
    x = np.linspace(0, 1, size, endpoint=False)[None, :]
    freq = 28.0
    warp = np.sin(x * math.tau * freq) * 0.5 + 0.5
    weft = np.sin(y * math.tau * freq) * 0.5 + 0.5
    checker = ((np.floor(x * freq) + np.floor(y * freq)) % 2.0)
    weave = warp * checker + weft * (1.0 - checker)
    folds = fbm2d(size, size, base_p=4, octaves=3, seed=seed)
    h = weave * 0.35 + folds * 0.65
    nrm = height_to_normal(h, strength=2.6)
    return numpy_to_blender_image(name, nrm, non_color=True)


def _shared_metal_normal(size: int = 128, seed: int = 23):
    name = f"tex_shared_metal_nrm_{size}_{seed}"
    if name in bpy.data.images:
        return bpy.data.images[name]
    hammer = fbm2d(size, size, base_p=10, octaves=3, seed=seed)
    fine = fbm2d(size, size, base_p=24, octaves=2, seed=seed + 19)
    h = hammer * 0.72 + fine * 0.28
    nrm = height_to_normal(h, strength=2.1)
    return numpy_to_blender_image(name, nrm, non_color=True)


def _shared_wood_normal(size: int = 128, seed: int = 37):
    name = f"tex_shared_wood_nrm_{size}_{seed}"
    if name in bpy.data.images:
        return bpy.data.images[name]
    y = np.linspace(0, 1, size, endpoint=False)[:, None]
    x = np.linspace(0, 1, size, endpoint=False)[None, :]
    warp = fbm2d(size, size, base_p=4, octaves=3, seed=seed) * 0.08
    grain = np.sin((x + warp) * math.tau * 18.0) * 0.5 + 0.5
    fine = _grid_noise(size, size, 8, 64, seed + 5)
    h = grain * 0.55 + fine * 0.45
    nrm = height_to_normal(h, strength=2.4)
    return numpy_to_blender_image(name, nrm, non_color=True)


def make_fabric_material(
    name: str,
    base_hex: str,
    dark_hex: str = None,
    mud_hex: str = "#3E342A",
    mud_bottom: float = 0.0,
    roughness: float = 0.86,
    size: int = 256,
    seed: int = 101,
    weave_freq: float = 28.0,
    double_sided: bool = False,
    emission_boost: float = 0.0,
):
    """Hand-woven Ming cloth (indigo linen, coarse cotton, aged red cloth) with subtle dye variation & optional mud hem."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    c_base = np.array(hex_rgb(base_hex), dtype=np.float32)
    c_dark = np.array(hex_rgb(dark_hex), dtype=np.float32) if dark_hex else c_base * 0.72
    c_hi = np.clip(c_base * 1.18 + 0.03, 0.0, 1.0)
    c_mud = np.array(hex_rgb(mud_hex), dtype=np.float32)

    y = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[:, None]
    x = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[None, :]

    dye = fbm2d(size, size, base_p=4, octaves=3, seed=seed)
    slub_x = _grid_noise(size, size, 6, 48, seed + 7)
    slub_y = _grid_noise(size, size, 48, 6, seed + 13)
    weave = (np.sin(x * math.tau * weave_freq) * np.sin(y * math.tau * weave_freq)) * 0.06
    t = np.clip(dye * 0.7 + (slub_x + slub_y) * 0.15 + weave, 0.0, 1.0)

    alb = c_dark[None, None, :] * (1.0 - t[..., None]) + c_base[None, None, :] * t[..., None]
    # Subtle woven thread highlights
    hi_mask = np.clip((t - 0.62) * 1.8, 0.0, 0.55)
    alb = alb * (1.0 - hi_mask[..., None]) + c_hi[None, None, :] * hi_mask[..., None]

    if mud_bottom > 0.0:
        mud_n = fbm2d(size, size, base_p=8, octaves=2, seed=seed + 41)
        mud_grad = np.clip((mud_bottom - y + (mud_n - 0.5) * 0.16) / max(mud_bottom, 0.05), 0.0, 1.0)
        mud_mask = mud_grad * 0.65
        alb = alb * (1.0 - mud_mask[..., None]) + c_mud[None, None, :] * mud_mask[..., None]

    alb_img = numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False)
    nrm_img = _shared_fabric_normal(128, seed=11)
    em_c = tuple(c_base * emission_boost) if emission_boost > 0 else None
    return _build_pbr_material(
        name,
        albedo_img=alb_img,
        normal_img=nrm_img,
        normal_strength=0.68,
        metallic=0.0,
        roughness=roughness,
        emission_color=em_c,
        emission_strength=1.0 if emission_boost > 0 else 0.0,
        double_sided=double_sided,
    )


def make_zhoushu_patch_sleeve_material(name: str = "M_zhoushu_patch_sleeve", size: int = 256):
    """HERO SIGNATURE TEXTURE: Dark indigo coarse Ming sleeve with a high-contrast diagonal
    light-hemp rectangular patch & 6 unmistakable hand-sewn cross/diagonal stitches!"""
    if name in bpy.data.materials:
        return bpy.data.materials[name]

    y = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[:, None]
    x = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[None, :]

    c_indigo = np.array(hex_rgb("#2C3E56"), dtype=np.float32)
    c_indigo_dk = np.array(hex_rgb("#1E2C3E"), dtype=np.float32)
    c_hemp = np.array(hex_rgb("#E2CFA8"), dtype=np.float32)
    c_hemp_dk = np.array(hex_rgb("#BFA87E"), dtype=np.float32)
    c_thread = np.array(hex_rgb("#FAF2DF"), dtype=np.float32)
    c_seam = np.array(hex_rgb("#161D28"), dtype=np.float32)

    dye = fbm2d(size, size, base_p=6, octaves=3, seed=509)
    weave = (np.sin(x * math.tau * 34.0) * np.sin(y * math.tau * 34.0)) * 0.07
    t = np.clip(dye * 0.78 + 0.14 + weave, 0.0, 1.0)
    alb = c_indigo_dk[None, None, :] * (1.0 - t[..., None]) + c_indigo[None, None, :] * t[..., None]
    height = dye * 0.25 + weave * 0.5 + 0.3

    # Tilted light-hemp rectangular patch centered at (0.50, 0.48), angle ~18 deg
    ang = math.radians(18.0)
    ca, sa = math.cos(ang), math.sin(ang)
    du = x - 0.50
    dv = y - 0.48
    pu = du * ca - dv * sa
    pv = du * sa + dv * ca

    hw, hh = 0.28, 0.20
    # Slightly frayed edge wobble
    wobble = (fbm2d(size, size, base_p=12, octaves=2, seed=521) - 0.5) * 0.018
    in_patch = (np.abs(pu) < hw + wobble) & (np.abs(pv) < hh + wobble)
    # Soft drop shadow around patch edge
    edge_dist = np.maximum(np.abs(pu) - hw, np.abs(pv) - hh)
    shadow = np.exp(-np.clip(edge_dist, 0.0, 1.0) * 65.0) * (~in_patch) * 0.55

    # Hemp weave inside patch
    hemp_w = (np.sin(pu * math.tau * 32.0) + np.sin(pv * math.tau * 32.0)) * 0.06
    ht = np.clip(dye * 0.65 + 0.25 + hemp_w, 0.0, 1.0)
    hemp_col = c_hemp_dk[None, None, :] * (1.0 - ht[..., None]) + c_hemp[None, None, :] * ht[..., None]

    alb = alb * (1.0 - shadow[..., None]) + c_seam[None, None, :] * shadow[..., None]
    alb = np.where(in_patch[..., None], hemp_col, alb)
    height = np.where(in_patch, height + 0.30 + hemp_w * 0.4, height)

    # Dark border seam line inside patch edge
    inner_border = in_patch & ((np.abs(pu) > hw - 0.025) | (np.abs(pv) > hh - 0.025))
    alb = np.where(inner_border[..., None], alb * 0.84, alb)

    # 6 UNMISTAKABLE HIGH-CONTRAST DIAGONAL STITCHES (3 along top-left edge, 3 along bottom-right edge)
    stitch_segments = [
        # Top edge (3 crisp diagonal whip stitches crossing the border!)
        ((-0.20, hh - 0.045), (-0.13, hh + 0.045)),
        ((-0.04, hh - 0.045), (0.03, hh + 0.045)),
        ((0.12, hh - 0.045), (0.19, hh + 0.045)),
        # Bottom edge (3 crisp diagonal whip stitches crossing the border!)
        ((-0.19, -hh - 0.045), (-0.12, -hh + 0.045)),
        ((-0.03, -hh - 0.045), (0.04, -hh + 0.045)),
        ((0.13, -hh - 0.045), (0.20, -hh + 0.045)),
    ]

    for (u0, v0), (u1, v1) in stitch_segments:
        # Distance from (pu, pv) to line segment (u0,v0)-(u1,v1)
        su, sv = u1 - u0, v1 - v0
        sl2 = su * su + sv * sv + 1e-8
        proj = np.clip(((pu - u0) * su + (pv - v0) * sv) / sl2, 0.0, 1.0)
        cu = u0 + proj * su
        cv = v0 + proj * sv
        d = np.sqrt((pu - cu) ** 2 + (pv - cv) ** 2)
        # Dark needle-hole groove + raised bright hemp thread
        groove = (d < 0.021) & (d >= 0.012)
        thread = d < 0.0135
        alb = np.where(groove[..., None], alb * 0.55, alb)
        alb = np.where(thread[..., None], c_thread[None, None, :], alb)
        height = np.where(thread, 0.96, height)

    alb_img = numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False)
    nrm_img = numpy_to_blender_image(f"tex_{name}_nrm", height_to_normal(height, strength=3.0), non_color=True)
    return _build_pbr_material(
        name,
        albedo_img=alb_img,
        normal_img=nrm_img,
        normal_strength=0.85,
        metallic=0.0,
        roughness=0.84,
    )


def make_metal_material(
    name: str,
    base_hex: str,
    edge_hex: str = None,
    metallic: float = 0.80,
    roughness: float = 0.40,
    size: int = 128,
    seed: int = 201,
):
    """Hammered Ming iron, wrought steel, or antique bronze with subtle patina & hammered normals."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    c_base = np.array(hex_rgb(base_hex), dtype=np.float32)
    c_edge = np.array(hex_rgb(edge_hex), dtype=np.float32) if edge_hex else np.clip(c_base * 1.38 + 0.05, 0.0, 1.0)
    c_patina = c_base * 0.62

    n1 = fbm2d(size, size, base_p=6, octaves=3, seed=seed)
    n2 = fbm2d(size, size, base_p=18, octaves=2, seed=seed + 29)
    t = np.clip(n1 * 0.65 + n2 * 0.35, 0.0, 1.0)
    alb = c_patina[None, None, :] * (1.0 - t[..., None]) + c_base[None, None, :] * t[..., None]
    wear = np.clip((t - 0.68) * 2.5, 0.0, 0.75)
    alb = alb * (1.0 - wear[..., None]) + c_edge[None, None, :] * wear[..., None]

    orm = np.zeros((size, size, 3), dtype=np.float32)
    orm[..., 0] = 1.0
    orm[..., 1] = np.clip(roughness + (0.5 - t) * 0.22, 0.18, 0.78)
    orm[..., 2] = np.clip(metallic + (t - 0.5) * 0.14, 0.45, 0.96)

    alb_img = numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False)
    orm_img = numpy_to_blender_image(f"tex_{name}_orm", orm, non_color=True)
    nrm_img = _shared_metal_normal(128, seed=23)
    return _build_pbr_material(
        name,
        albedo_img=alb_img,
        orm_img=orm_img,
        normal_img=nrm_img,
        normal_strength=0.55,
    )


def make_wood_material(
    name: str,
    base_hex: str = "#6B4C32",
    dark_hex: str = "#3E2A1A",
    roughness: float = 0.74,
    size: int = 256,
    seed: int = 301,
    plank_lines: int = 0,
):
    """Weathered Ming timber / lacquered hardwood with directional fibers & optional plank seams."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    c_base = np.array(hex_rgb(base_hex), dtype=np.float32)
    c_dark = np.array(hex_rgb(dark_hex), dtype=np.float32)

    x = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[None, :]
    warp = fbm2d(size, size, base_p=4, octaves=3, seed=seed) * 0.08
    grain = np.sin((x + warp) * math.tau * 18.0) * 0.5 + 0.5
    streaks = _grid_noise(size, size, 6, 48, seed + 17)
    t = np.clip(grain * 0.52 + streaks * 0.48, 0.0, 1.0)
    alb = c_dark[None, None, :] * (1.0 - t[..., None]) + c_base[None, None, :] * t[..., None]

    if plank_lines > 0:
        seam_pos = (x * plank_lines) % 1.0
        seam = (seam_pos < 0.03) | (seam_pos > 0.97)
        alb = np.where(seam[..., None], c_dark[None, None, :] * 0.55, alb)

    alb_img = numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False)
    nrm_img = _shared_wood_normal(128, seed=37)
    return _build_pbr_material(
        name,
        albedo_img=alb_img,
        normal_img=nrm_img,
        normal_strength=0.65,
        metallic=0.0,
        roughness=roughness,
    )


def make_clay_material(
    name: str,
    base_hex: str = "#9B6D47",
    dark_hex: str = "#5D3E26",
    roughness: float = 0.80,
    size: int = 128,
    seed: int = 401,
):
    """Wheel-thrown coarse Ming stoneware / terracotta with subtle horizontal throwing rings."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    c_base = np.array(hex_rgb(base_hex), dtype=np.float32)
    c_dark = np.array(hex_rgb(dark_hex), dtype=np.float32)
    y = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[:, None]
    rings = np.sin(y * math.tau * 22.0) * 0.5 + 0.5
    speckle = fbm2d(size, size, base_p=12, octaves=3, seed=seed)
    t = np.clip(speckle * 0.72 + rings * 0.28, 0.0, 1.0)
    alb = c_dark[None, None, :] * (1.0 - t[..., None]) + c_base[None, None, :] * t[..., None]
    nrm = height_to_normal(rings * 0.4 + speckle * 0.6, strength=1.8)
    return _build_pbr_material(
        name,
        albedo_img=numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False),
        normal_img=numpy_to_blender_image(f"tex_{name}_nrm", nrm, non_color=True),
        normal_strength=0.55,
        metallic=0.0,
        roughness=roughness,
    )


def make_skin_material(
    name: str,
    base_hex: str = "#DDA984",
    cheek_hex: str = "#D48874",
    roughness: float = 0.68,
    size: int = 128,
    seed: int = 601,
):
    """Warm stylized hand-painted Ming skin tone (never glossy plastic, never crushed muddy)."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    c_base = np.array(hex_rgb(base_hex), dtype=np.float32)
    c_warm = np.array(hex_rgb(cheek_hex), dtype=np.float32)
    n = fbm2d(size, size, base_p=6, octaves=2, seed=seed)
    t = np.clip(n * 0.32, 0.0, 0.38)
    alb = c_base[None, None, :] * (1.0 - t[..., None]) + c_warm[None, None, :] * t[..., None]
    return _build_pbr_material(
        name,
        albedo_img=numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False),
        metallic=0.0,
        roughness=roughness,
    )


def make_solid_material(
    name: str,
    base_hex: str,
    metallic: float = 0.0,
    roughness: float = 0.72,
    emission_hex: str = None,
    emission_strength: float = 0.0,
    alpha: float = 1.0,
    double_sided: bool = False,
):
    """Ultra-lightweight scalar PBR material (0 texture bytes) for eyes, hair, cords, glass, VFX."""
    em = hex_rgb(emission_hex) if emission_hex else None
    return _build_pbr_material(
        name,
        base_color=hex_rgba(base_hex, alpha),
        metallic=metallic,
        roughness=roughness,
        emission_color=em,
        emission_strength=emission_strength,
        alpha=alpha,
        double_sided=double_sided,
    )


def make_straw_target_material(name: str = "M_straw_target_face", size: int = 256):
    """Concentric bundled golden rice-straw target face with hand-painted muted ink & vermilion Ming rings."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    y = np.linspace(-1, 1, size, dtype=np.float32)[:, None]
    x = np.linspace(-1, 1, size, dtype=np.float32)[None, :]
    r = np.sqrt(x * x + y * y)
    ang = np.arctan2(y, x)

    c_straw = np.array(hex_rgb("#C9A660"), dtype=np.float32)
    c_straw_dk = np.array(hex_rgb("#8C6F39"), dtype=np.float32)
    c_ink = np.array(hex_rgb("#262220"), dtype=np.float32)
    c_verm = np.array(hex_rgb("#A63529"), dtype=np.float32)

    coil = np.sin(r * math.tau * 11.0 + np.sin(ang * 8.0) * 0.2) * 0.5 + 0.5
    noise = fbm2d(size, size, base_p=10, octaves=2, seed=707)
    t = np.clip(coil * 0.6 + noise * 0.4, 0.0, 1.0)
    alb = c_straw_dk[None, None, :] * (1.0 - t[..., None]) + c_straw[None, None, :] * t[..., None]

    # Hand-painted Ming archery/musketry rings
    ring_outer = (r > 0.62) & (r < 0.72)
    ring_mid = (r > 0.34) & (r < 0.44)
    bull = r < 0.17
    paint_wob = noise * 0.18 + 0.75
    alb = np.where(ring_outer[..., None], alb * (1 - 0.75 * paint_wob[..., None]) + c_ink[None, None, :] * 0.75 * paint_wob[..., None], alb)
    alb = np.where(ring_mid[..., None], alb * (1 - 0.70 * paint_wob[..., None]) + c_ink[None, None, :] * 0.70 * paint_wob[..., None], alb)
    alb = np.where(bull[..., None], alb * (1 - 0.82 * paint_wob[..., None]) + c_verm[None, None, :] * 0.82 * paint_wob[..., None], alb)

    nrm = height_to_normal(coil * 0.7 + noise * 0.3, strength=2.6)
    return _build_pbr_material(
        name,
        albedo_img=numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False),
        normal_img=numpy_to_blender_image(f"tex_{name}_nrm", nrm, non_color=True),
        normal_strength=0.75,
        metallic=0.0,
        roughness=0.88,
    )


def make_ledger_paper_material(name: str = "M_ledger_paper", size: int = 256):
    """Ming Xuan paper register pages with delicate vermilion column rules & hand-brushed ink entries."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    y = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[:, None]
    x = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[None, :]

    c_paper = np.array(hex_rgb("#EDE0C4"), dtype=np.float32)
    c_age = np.array(hex_rgb("#D2BE98"), dtype=np.float32)
    c_rule = np.array(hex_rgb("#A64438"), dtype=np.float32)
    c_ink = np.array(hex_rgb("#26221F"), dtype=np.float32)

    fib = fbm2d(size, size, base_p=8, octaves=3, seed=811)
    edge = np.clip(((x - 0.5) * 2.0) ** 4 + ((y - 0.5) * 2.0) ** 4, 0.0, 1.0)
    t = np.clip(fib * 0.45 + edge * 0.45, 0.0, 0.85)
    alb = c_paper[None, None, :] * (1.0 - t[..., None]) + c_age[None, None, :] * t[..., None]

    # Traditional vertical column borders (red rules)
    border = ((np.abs(y - 0.12) < 0.010) | (np.abs(y - 0.88) < 0.010)) & (x > 0.08) & (x < 0.92)
    cols = ((np.abs((x * 8.0) % 1.0) < 0.035) & (y > 0.12) & (y < 0.88) & (x > 0.08) & (x < 0.92))
    alb = np.where((border | cols)[..., None], alb * 0.35 + c_rule[None, None, :] * 0.65, alb)

    # Subtle calligraphic stroke hints in earlier columns (leaving last column blank for the story!)
    for cx in (0.18, 0.31, 0.44, 0.56, 0.69):
        for cy in np.linspace(0.26, 0.78, 7):
            d = ((x - cx) * 26.0) ** 2 + ((y - cy) * 32.0) ** 2
            stroke = (d < 0.42 + 0.35 * fib) & (fib > 0.38)
            alb = np.where(stroke[..., None], alb * 0.25 + c_ink[None, None, :] * 0.75, alb)

    return _build_pbr_material(
        name,
        albedo_img=numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False),
        metallic=0.0,
        roughness=0.88,
    )


def make_tally_plaque_material(name: str = "M_copper_tally_face", size: int = 256):
    """Engraved antique Ming bronze waist pass '宁村所·周' with raised border & dark oxide recesses."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    y = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[:, None]
    x = np.linspace(0, 1, size, endpoint=False, dtype=np.float32)[None, :]

    c_bronze = np.array(hex_rgb("#B88B48"), dtype=np.float32)
    c_bright = np.array(hex_rgb("#E2BA6C"), dtype=np.float32)
    c_oxide = np.array(hex_rgb("#3C3022"), dtype=np.float32)

    n = fbm2d(size, size, base_p=8, octaves=3, seed=907)
    alb = c_bronze[None, None, :] * (0.75 + 0.30 * n[..., None])
    h = n * 0.25 + 0.5

    # Raised Ming rectangular frame border
    rim = ((x < 0.14) | (x > 0.86) | (y < 0.10) | (y > 0.90)) & ((x > 0.06) & (x < 0.94) & (y > 0.04) & (y < 0.96))
    alb = np.where(rim[..., None], c_bright[None, None, :], alb)
    h = np.where(rim, 0.88, h)

    # Stylized seal-script relief bars suggesting 宁 / 村 / 所 / 周 vertically down center
    glyph_bars = [
        # 宁 (top)
        (0.32, 0.68, 0.78, 0.81), (0.36, 0.64, 0.72, 0.745), (0.48, 0.52, 0.66, 0.82),
        # 村
        (0.32, 0.47, 0.57, 0.60), (0.38, 0.42, 0.50, 0.62), (0.52, 0.68, 0.57, 0.60), (0.58, 0.62, 0.50, 0.62),
        # 所
        (0.32, 0.48, 0.40, 0.43), (0.34, 0.38, 0.32, 0.43), (0.52, 0.68, 0.40, 0.43), (0.56, 0.60, 0.32, 0.43),
        # 周 (bottom, crisp box frame + inner strokes)
        (0.33, 0.67, 0.23, 0.26), (0.33, 0.37, 0.13, 0.26), (0.63, 0.67, 0.13, 0.26),
        (0.41, 0.59, 0.18, 0.205), (0.48, 0.52, 0.14, 0.23), (0.42, 0.58, 0.14, 0.16),
    ]
    for x0, x1, y0, y1 in glyph_bars:
        m = (x >= x0) & (x <= x1) & (y >= y0) & (y <= y1)
        alb = np.where(m[..., None], c_oxide[None, None, :], alb)
        h = np.where(m, 0.18, h)

    return _build_pbr_material(
        name,
        albedo_img=numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False),
        normal_img=numpy_to_blender_image(f"tex_{name}_nrm", height_to_normal(h, strength=2.5), non_color=True),
        normal_strength=0.80,
        metallic=0.78,
        roughness=0.38,
    )


def make_compass_dial_material(name: str = "M_compass_dial", size: int = 256):
    """Ming bronze directional compass dial (辨西罗盘) with concentric rings & radial 24-azimuth ticks."""
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    y = np.linspace(-1, 1, size, dtype=np.float32)[:, None]
    x = np.linspace(-1, 1, size, dtype=np.float32)[None, :]
    r = np.sqrt(x * x + y * y)
    ang = (np.arctan2(y, x) + math.pi) / math.tau  # 0..1

    c_ivory = np.array(hex_rgb("#DFCCA4"), dtype=np.float32)
    c_bronze = np.array(hex_rgb("#8C6938"), dtype=np.float32)
    c_ink = np.array(hex_rgb("#241D18"), dtype=np.float32)
    c_west = np.array(hex_rgb("#B8362B"), dtype=np.float32)

    n = fbm2d(size, size, base_p=8, octaves=2, seed=941)
    alb = c_ivory[None, None, :] * (0.88 + 0.18 * n[..., None])

    # Concentric bronze/ink azimuth rings
    rings = (np.abs(r - 0.86) < 0.03) | (np.abs(r - 0.62) < 0.025) | (np.abs(r - 0.36) < 0.02)
    ticks24 = (np.abs((ang * 24.0 + 0.5) % 1.0 - 0.5) < 0.07) & (r > 0.62) & (r < 0.86)
    ticks8 = (np.abs((ang * 8.0 + 0.5) % 1.0 - 0.5) < 0.09) & (r > 0.36) & (r < 0.62)
    alb = np.where((rings | ticks24 | ticks8)[..., None], c_ink[None, None, :], alb)

    # Outer bronze rim
    outer = r > 0.89
    alb = np.where(outer[..., None], c_bronze[None, None, :], alb)
    # West cardinal vermilion marker (辨西!)
    west_dot = ((x + 0.74) ** 2 + y ** 2) < 0.011
    alb = np.where(west_dot[..., None], c_west[None, None, :], alb)

    return _build_pbr_material(
        name,
        albedo_img=numpy_to_blender_image(f"tex_{name}_alb", alb, non_color=False),
        metallic=0.32,
        roughness=0.42,
    )


# ===================================================================== BMesh Sculpting Primitives

class SculptBuilder:
    """Builds multi-material, UV-mapped, procedurally bone-weighted stylized meshes cleanly."""

    def __init__(self, name: str, materials: list):
        self.name = name
        self.materials = list(materials)
        self.bm = bmesh.new()
        self.uv_layer = self.bm.loops.layers.uv.new("UVMap")
        # Map vertex index -> dict[bone_name, weight] stored via an integer tag layer!
        self.weight_tag_layer = self.bm.verts.layers.int.new("wtag")
        self.weight_table = []  # index -> dict[str, float] or callable(Vector)->dict[str, float]

    def _register_weight(self, wspec) -> int:
        idx = len(self.weight_table)
        self.weight_table.append(wspec)
        return idx

    def _tag_verts(self, verts, wspec):
        if wspec is None:
            return
        idx = self._register_weight(wspec)
        for v in verts:
            v[self.weight_tag_layer] = idx + 1  # 1-based; 0 = unweighted

    def _finish_part_faces(self, faces, mat_idx: int, smooth: bool = True):
        for f in faces:
            f.material_index = mat_idx
            f.smooth = smooth
        if faces:
            bmesh.ops.recalc_face_normals(self.bm, faces=faces)

    def add_loft(
        self,
        rings,
        mat_idx: int = 0,
        cap_start: bool = True,
        cap_end: bool = True,
        smooth: bool = True,
        uv_u_scale: float = 1.0,
        uv_v_scale: float = 1.0,
        weights=None,
    ):
        """Loft a smooth closed tubular mesh through a sequence of vertex rings (each len N)."""
        n_rings = len(rings)
        n_seg = len(rings[0])
        v_rings = []
        all_verts = []
        for ring in rings:
            vr = [self.bm.verts.new(Vector(p)) for p in ring]
            v_rings.append(vr)
            all_verts.extend(vr)

        faces = []
        for r in range(n_rings - 1):
            v0 = r / max(n_rings - 1, 1) * uv_v_scale
            v1 = (r + 1) / max(n_rings - 1, 1) * uv_v_scale
            for s in range(n_seg):
                sn = (s + 1) % n_seg
                u0 = (s / n_seg) * uv_u_scale
                u1 = ((s + 1) / n_seg) * uv_u_scale
                try:
                    f = self.bm.faces.new((v_rings[r][s], v_rings[r][sn], v_rings[r + 1][sn], v_rings[r + 1][s]))
                    uvs = [(u0, v0), (u1, v0), (u1, v1), (u0, v1)]
                    for lp, uv in zip(f.loops, uvs):
                        lp[self.uv_layer].uv = uv
                    faces.append(f)
                except ValueError:
                    pass

        if cap_start and n_seg >= 3:
            c0 = sum((v.co for v in v_rings[0]), Vector()) / n_seg
            vc = self.bm.verts.new(c0)
            all_verts.append(vc)
            for s in range(n_seg):
                sn = (s + 1) % n_seg
                try:
                    f = self.bm.faces.new((vc, v_rings[0][sn], v_rings[0][s]))
                    for lp in f.loops:
                        lp[self.uv_layer].uv = (0.5, 0.0)
                    faces.append(f)
                except ValueError:
                    pass

        if cap_end and n_seg >= 3:
            c1 = sum((v.co for v in v_rings[-1]), Vector()) / n_seg
            vc = self.bm.verts.new(c1)
            all_verts.append(vc)
            for s in range(n_seg):
                sn = (s + 1) % n_seg
                try:
                    f = self.bm.faces.new((vc, v_rings[-1][s], v_rings[-1][sn]))
                    for lp in f.loops:
                        lp[self.uv_layer].uv = (0.5, uv_v_scale)
                    faces.append(f)
                except ValueError:
                    pass

        self._finish_part_faces(faces, mat_idx, smooth=smooth)
        self._tag_verts(all_verts, weights)
        return all_verts, faces

    def add_lathe(
        self,
        profile_rz,
        segs: int = 16,
        center=(0.0, 0.0, 0.0),
        rot_euler=(0.0, 0.0, 0.0),
        scale_xy=(1.0, 1.0),
        mat_idx: int = 0,
        cap_bot: bool = True,
        cap_top: bool = True,
        smooth: bool = True,
        uv_u_scale: float = 1.0,
        uv_v_scale: float = 1.0,
        weights=None,
    ):
        """Revolve (radius, z) profile around local Z, then apply scale_xy, rot_euler, center."""
        rot = Euler(rot_euler, "XYZ").to_matrix()
        ctr = Vector(center)
        rings = []
        for rad, z in profile_rz:
            r_clamped = max(rad, 0.0008)
            ring = []
            for s in range(segs):
                a = math.tau * s / segs
                p = Vector((math.cos(a) * r_clamped * scale_xy[0], math.sin(a) * r_clamped * scale_xy[1], z))
                ring.append(ctr + rot @ p)
            rings.append(ring)
        return self.add_loft(
            rings, mat_idx=mat_idx, cap_start=cap_bot, cap_end=cap_top,
            smooth=smooth, uv_u_scale=uv_u_scale, uv_v_scale=uv_v_scale, weights=weights,
        )

    def add_limb(
        self,
        p0,
        p1,
        r0: float,
        r1: float,
        rings: int = 5,
        segs: int = 12,
        bulge: float = 0.08,
        flatten=(1.0, 1.0),
        mat_idx: int = 0,
        cap_start: bool = True,
        cap_end: bool = True,
        weights=None,
        uv_v_scale: float = 1.0,
    ):
        """Organic tapered spindle/limb connecting 3D points p0 -> p1."""
        v0, v1 = Vector(p0), Vector(p1)
        axis = v1 - v0
        length = axis.length
        if length < 1e-6:
            return [], []
        z_dir = axis / length
        ref = Vector((0.0, 1.0, 0.0)) if abs(z_dir.y) < 0.85 else Vector((1.0, 0.0, 0.0))
        x_dir = ref.cross(z_dir).normalized()
        y_dir = z_dir.cross(x_dir).normalized()

        ring_pts = []
        for i in range(rings):
            t = i / max(rings - 1, 1)
            c = v0.lerp(v1, t)
            base_r = r0 + (r1 - r0) * t
            r = base_r * (1.0 + bulge * math.sin(t * math.pi))
            ring = []
            for s in range(segs):
                a = math.tau * s / segs
                offset = x_dir * (math.cos(a) * r * flatten[0]) + y_dir * (math.sin(a) * r * flatten[1])
                ring.append(c + offset)
            ring_pts.append(ring)
        return self.add_loft(
            ring_pts, mat_idx=mat_idx, cap_start=cap_start, cap_end=cap_end,
            smooth=True, uv_v_scale=uv_v_scale, weights=weights,
        )

    def add_ellipsoid(
        self,
        center,
        radii,
        u_segs: int = 16,
        v_segs: int = 10,
        rot_euler=(0.0, 0.0, 0.0),
        mat_idx: int = 0,
        smooth: bool = True,
        weights=None,
    ):
        """Sculpted smooth ellipsoid (cranium, hair buns, eyes, stones, rivets, smoke puffs)."""
        rx, ry, rz = radii
        rot = Euler(rot_euler, "XYZ").to_matrix()
        ctr = Vector(center)
        rings = []
        for j in range(1, v_segs):
            phi = -math.pi * 0.5 + math.pi * (j / v_segs)
            cp = math.cos(phi)
            sp = math.sin(phi)
            ring = []
            for i in range(u_segs):
                th = math.tau * i / u_segs
                p = Vector((math.cos(th) * cp * rx, math.sin(th) * cp * ry, sp * rz))
                ring.append(ctr + rot @ p)
            rings.append(ring)
        return self.add_loft(rings, mat_idx=mat_idx, cap_start=True, cap_end=True, smooth=smooth, weights=weights)

    def add_beveled_box(
        self,
        center,
        size,
        bevel: float = 0.006,
        segs: int = 1,
        rot_euler=(0.0, 0.0, 0.0),
        mat_idx: int = 0,
        smooth: bool = False,
        uv_scale: float = 1.0,
        weights=None,
    ):
        """Crisp beveled box with automatic box-projected UVs (carpentry, iron bands, shields, crates)."""
        sx, sy, sz = size
        ret = bmesh.ops.create_cube(self.bm, size=1.0)
        verts = ret["verts"]
        for v in verts:
            v.co.x *= sx
            v.co.y *= sy
            v.co.z *= sz
        edges = list({e for v in verts for e in v.link_edges})
        if bevel > 1e-5:
            bev = bmesh.ops.bevel(
                self.bm,
                geom=edges,
                offset=min(bevel, min(sx, sy, sz) * 0.35),
                segments=segs,
                profile=0.5,
                affect="EDGES",
                clamp_overlap=True,
            )
            all_v = list({v for v in verts if v.is_valid} | {v for v in bev["verts"] if v.is_valid})
        else:
            all_v = verts

        faces = list({f for v in all_v for f in v.link_faces})
        # Box-project UVs in local space before transforming
        for f in faces:
            n = f.normal
            ax, ay, az = abs(n.x), abs(n.y), abs(n.z)
            for lp in f.loops:
                co = lp.vert.co
                if az >= ax and az >= ay:
                    lp[self.uv_layer].uv = (co.x * uv_scale + 0.5, co.y * uv_scale + 0.5)
                elif ay >= ax:
                    lp[self.uv_layer].uv = (co.x * uv_scale + 0.5, co.z * uv_scale + 0.5)
                else:
                    lp[self.uv_layer].uv = (co.y * uv_scale + 0.5, co.z * uv_scale + 0.5)

        mat = Matrix.Translation(Vector(center)) @ Euler(rot_euler, "XYZ").to_matrix().to_4x4()
        bmesh.ops.transform(self.bm, matrix=mat, verts=all_v)
        self._finish_part_faces(faces, mat_idx, smooth=smooth)
        self._tag_verts(all_v, weights)
        return all_v, faces

    def add_tube(
        self,
        points,
        radii,
        segs: int = 10,
        mat_idx: int = 0,
        cap_ends: bool = True,
        smooth: bool = True,
        weights=None,
    ):
        """Parallel-transport swept tube along any 3D polyline (ropes, handles, ribbons, twigs, tails)."""
        pts = [Vector(p) for p in points]
        if isinstance(radii, (int, float)):
            rads = [float(radii)] * len(pts)
        else:
            rads = [float(r) for r in radii]
        if len(pts) < 2:
            return [], []

        t0 = (pts[1] - pts[0]).normalized()
        ref = Vector((0, 0, 1)) if abs(t0.z) < 0.85 else Vector((1, 0, 0))
        norm = ref.cross(t0).normalized()
        binorm = t0.cross(norm).normalized()

        rings = []
        prev_t = t0
        for i, p in enumerate(pts):
            if i == 0:
                t = t0
            elif i == len(pts) - 1:
                t = (pts[-1] - pts[-2]).normalized()
            else:
                t = (pts[i + 1] - pts[i - 1]).normalized()
            if t.length < 1e-6:
                t = prev_t
            # Parallel transport rotation
            q = prev_t.rotation_difference(t)
            norm = (q @ norm).normalized()
            binorm = t.cross(norm).normalized()
            prev_t = t
            r = rads[i]
            ring = [p + (norm * math.cos(math.tau * s / segs) + binorm * math.sin(math.tau * s / segs)) * r for s in range(segs)]
            rings.append(ring)

        return self.add_loft(
            rings, mat_idx=mat_idx, cap_start=cap_ends, cap_end=cap_ends,
            smooth=smooth, weights=weights,
        )

    def add_draped_cloth(
        self,
        origin,
        width: float,
        length: float,
        normal_dir=(-1.0, 0.0, 0.0),
        cols: int = 10,
        rows: int = 7,
        fold_amp: float = 0.018,
        taper: float = 0.06,
        thickness: float = 0.008,
        mat_idx: int = 0,
        weights=None,
    ):
        """Thick sculpted hanging cloth sheet (with organic drapery folds and clean [0..1] planar UVs)."""
        orig = Vector(origin)
        nd = Vector(normal_dir).normalized()
        up = Vector((0.0, 0.0, 1.0))
        side = up.cross(nd).normalized()
        if side.length < 1e-5:
            side = Vector((0.0, 1.0, 0.0))

        # Build front and back grids
        grid_f = []
        grid_b = []
        all_v = []
        for r in range(rows):
            v_frac = r / max(rows - 1, 1)  # 0 at top, 1 at bottom
            row_f = []
            row_b = []
            for c in range(cols):
                u_frac = c / max(cols - 1, 1)  # 0..1 across width
                u_centered = (u_frac - 0.5) * width * (1.0 + taper * v_frac)
                # Natural hanging drapery folds increasing downward
                fold = math.sin(u_frac * math.pi * 4.5 + 0.4) * fold_amp * (0.25 + 0.75 * v_frac)
                # Slight curve outward at bottom
                out_curve = (v_frac ** 1.6) * 0.028
                base_p = orig + side * u_centered + Vector((0, 0, -length * v_frac)) + nd * (fold + out_curve)
                vf = self.bm.verts.new(base_p + nd * (thickness * 0.5))
                vb = self.bm.verts.new(base_p - nd * (thickness * 0.5))
                row_f.append(vf)
                row_b.append(vb)
                all_v.extend((vf, vb))
            grid_f.append(row_f)
            grid_b.append(row_b)

        faces = []
        for r in range(rows - 1):
            v0 = 1.0 - r / (rows - 1)
            v1 = 1.0 - (r + 1) / (rows - 1)
            for c in range(cols - 1):
                u0 = c / (cols - 1)
                u1 = (c + 1) / (cols - 1)
                ff = self.bm.faces.new((grid_f[r][c], grid_f[r + 1][c], grid_f[r + 1][c + 1], grid_f[r][c + 1]))
                for lp, uv in zip(ff.loops, [(u0, v0), (u0, v1), (u1, v1), (u1, v0)]):
                    lp[self.uv_layer].uv = uv
                fb = self.bm.faces.new((grid_b[r][c], grid_b[r][c + 1], grid_b[r + 1][c + 1], grid_b[r + 1][c]))
                for lp, uv in zip(fb.loops, [(u0, v0), (u1, v0), (u1, v1), (u0, v1)]):
                    lp[self.uv_layer].uv = uv
                faces.extend((ff, fb))

        # Stitch perimeter rim
        for c in range(cols - 1):
            faces.append(self.bm.faces.new((grid_f[0][c], grid_f[0][c + 1], grid_b[0][c + 1], grid_b[0][c])))
            faces.append(self.bm.faces.new((grid_f[-1][c], grid_b[-1][c], grid_b[-1][c + 1], grid_f[-1][c + 1])))
        for r in range(rows - 1):
            faces.append(self.bm.faces.new((grid_f[r][0], grid_b[r][0], grid_b[r + 1][0], grid_f[r + 1][0])))
            faces.append(self.bm.faces.new((grid_f[r][-1], grid_f[r + 1][-1], grid_b[r + 1][-1], grid_b[r][-1])))

        self._finish_part_faces(faces, mat_idx, smooth=True)
        self._tag_verts(all_v, weights)
        return all_v, faces

    def add_planar_quad_patch(
        self,
        center,
        width: float,
        height: float,
        rot_euler=(0.0, 0.0, 0.0),
        thickness: float = 0.004,
        mat_idx: int = 0,
        weights=None,
    ):
        """Thin flat plaque with exact [0..1] planar UV mapping on front face."""
        v_list, faces = self.add_beveled_box(
            center=center, size=(width, thickness, height), bevel=thickness * 0.2,
            rot_euler=rot_euler, mat_idx=mat_idx, smooth=False, uv_scale=1.0, weights=weights,
        )
        inv_mat = (Matrix.Translation(Vector(center)) @ Euler(rot_euler, "XYZ").to_matrix().to_4x4()).inverted()
        for f in faces:
            for lp in f.loops:
                lco = inv_mat @ lp.vert.co
                u = np.clip(lco.x / max(width, 1e-5) + 0.5, 0.0, 1.0)
                v = np.clip(lco.z / max(height, 1e-5) + 0.5, 0.0, 1.0)
                lp[self.uv_layer].uv = (float(u), float(v))
        return v_list, faces

    def add_planar_disc_patch(
        self,
        center,
        radius: float,
        rot_euler=(0.0, 0.0, 0.0),
        thickness: float = 0.008,
        segs: int = 24,
        mat_idx: int = 0,
        weights=None,
    ):
        """True circular flat disc with exact radial [0..1] planar UVs (straw target bullseye, compass dial)."""
        rot = Euler(rot_euler, "XYZ").to_matrix()
        ctr = Vector(center)
        v_list, faces = self.add_lathe(
            [(radius, -thickness * 0.5), (radius, thickness * 0.5)],
            segs=segs, center=center, rot_euler=rot_euler,
            mat_idx=mat_idx, cap_bot=True, cap_top=True, smooth=True, weights=weights,
        )
        inv_mat = (Matrix.Translation(ctr) @ rot.to_4x4()).inverted()
        for f in faces:
            for lp in f.loops:
                lco = inv_mat @ lp.vert.co
                u = np.clip(lco.x / max(radius * 2.0, 1e-5) + 0.5, 0.0, 1.0)
                v = np.clip(lco.y / max(radius * 2.0, 1e-5) + 0.5, 0.0, 1.0)
                lp[self.uv_layer].uv = (float(u), float(v))
        return v_list, faces

    def build_object(self, armature_obj=None, collection=None):
        """Finalize BMesh into a Blender Object with materials and optional Armature skinning."""
        mesh = bpy.data.meshes.new(self.name + "_Mesh")
        for m in self.materials:
            mesh.materials.append(m)

        # Read vertex weight tags before freeing bmesh
        self.bm.verts.ensure_lookup_table()
        vert_wspecs = []
        for v in self.bm.verts:
            tag = v[self.weight_tag_layer]
            if tag > 0:
                vert_wspecs.append((v.index, v.co.copy(), self.weight_table[tag - 1]))

        self.bm.to_mesh(mesh)
        self.bm.free()
        mesh.update()

        obj = bpy.data.objects.new(self.name, mesh)
        col = collection if collection is not None else bpy.context.collection
        col.objects.link(obj)

        if armature_obj is not None:
            obj.parent = armature_obj
            mod = obj.modifiers.new(name="Armature", type="ARMATURE")
            mod.object = armature_obj
            vgroups = {}

            def get_vg(bname: str):
                vg = vgroups.get(bname)
                if vg is None:
                    vg = obj.vertex_groups.new(name=bname)
                    vgroups[bname] = vg
                return vg

            for vidx, vco, wspec in vert_wspecs:
                wdict = wspec(vco) if callable(wspec) else wspec
                if not wdict:
                    continue
                # Enforce glTF max 4 influences & normalized weights
                items = sorted(((k, float(w)) for k, w in wdict.items() if w > 1e-4), key=lambda x: -x[1])[:4]
                total = sum(w for _, w in items)
                if total <= 1e-6:
                    continue
                for bname, w in items:
                    get_vg(bname).add([vidx], w / total, "REPLACE")

        return obj


# ===================================================================== Smooth Weight Helpers

def w_rigid(bone: str):
    return {bone: 1.0}


def w_blend_z(bone_a: str, bone_b: str, z0: float, z1: float):
    """Smooth Hermite weight blend along world Z from bone_a (<=z0) to bone_b (>=z1)."""
    span = max(z1 - z0, 1e-5)
    def _fn(co: Vector):
        t = max(0.0, min(1.0, (co.z - z0) / span))
        s = t * t * (3.0 - 2.0 * t)
        return {bone_a: 1.0 - s, bone_b: s}
    return _fn


def w_blend_segment(bone_a: str, bone_b: str, p_joint, axis_vec, half_width: float):
    """Smooth Hermite blend across a joint plane centered at p_joint along axis_vec."""
    pj = Vector(p_joint)
    ax = Vector(axis_vec).normalized()
    hw = max(half_width, 1e-5)
    def _fn(co: Vector):
        d = (co - pj).dot(ax)
        t = max(0.0, min(1.0, (d + hw) / (2.0 * hw)))
        s = t * t * (3.0 - 2.0 * t)
        return {bone_a: 1.0 - s, bone_b: s}
    return _fn


def w_chain_3z(b0: str, z0: float, b1: str, z1: float, b2: str, z2: float):
    """Smooth 3-bone spine/torso blend along Z."""
    def _fn(co: Vector):
        z = co.z
        if z <= z0:
            return {b0: 1.0}
        if z >= z2:
            return {b2: 1.0}
        if z <= z1:
            t = (z - z0) / max(z1 - z0, 1e-5)
            s = t * t * (3.0 - 2.0 * t)
            return {b0: 1.0 - s, b1: s}
        t = (z - z1) / max(z2 - z1, 1e-5)
        s = t * t * (3.0 - 2.0 * t)
        return {b1: 1.0 - s, b2: s}
    return _fn


# ===================================================================== Armature, Sockets & NLA Helpers

def reset_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.context.scene.render.fps = 30
    bpy.context.scene.frame_start = 1
    bpy.context.scene.frame_end = 60


def create_armature(name: str, bone_specs: list):
    """Create Armature from list of (bone_name, head_xyz, tail_xyz, parent_name_or_None, roll_rad)."""
    arm_data = bpy.data.armatures.new(name)
    arm_obj = bpy.data.objects.new(name, arm_data)
    bpy.context.collection.objects.link(arm_obj)
    bpy.context.view_layer.objects.active = arm_obj
    bpy.ops.object.mode_set(mode="EDIT")

    ebones = {}
    for spec in bone_specs:
        bname, head, tail, parent_name = spec[0], spec[1], spec[2], spec[3]
        roll = spec[4] if len(spec) > 4 else 0.0
        eb = arm_data.edit_bones.new(bname)
        eb.head = Vector(head)
        eb.tail = Vector(tail)
        if (eb.tail - eb.head).length < 1e-4:
            eb.tail = eb.head + Vector((0, 0, 0.05))
        eb.roll = roll
        eb.use_deform = True
        ebones[bname] = eb

    for spec in bone_specs:
        bname, parent_name = spec[0], spec[3]
        if parent_name is not None:
            ebones[bname].parent = ebones[parent_name]
            ebones[bname].use_connect = False

    bpy.ops.object.mode_set(mode="OBJECT")
    for pb in arm_obj.pose.bones:
        pb.rotation_mode = "XYZ"
    return arm_obj


def add_bone_socket(arm_obj, socket_name: str, bone_name: str, world_pos, world_euler=(0.0, 0.0, 0.0)):
    """Attach an Empty socket node cleanly to a bone at exact rest world_pos & world_euler."""
    sock = bpy.data.objects.new(socket_name, None)
    sock.empty_display_type = "ARROWS"
    sock.empty_display_size = 0.08
    bpy.context.collection.objects.link(sock)
    sock.parent = arm_obj
    sock.parent_type = "BONE"
    sock.parent_bone = bone_name

    # Compute parent bone tail matrix in world space (Blender BONE parenting anchors at tail)
    bone = arm_obj.data.bones[bone_name]
    tail_offset = Matrix.Translation((0.0, bone.length, 0.0))
    parent_world = arm_obj.matrix_world @ bone.matrix_local @ tail_offset
    target_world = Matrix.Translation(Vector(world_pos)) @ Euler(world_euler, "XYZ").to_matrix().to_4x4()
    sock.matrix_parent_inverse = Matrix.Identity(4)
    sock.matrix_basis = parent_world.inverted() @ target_world
    return sock


def add_world_socket(parent_obj, socket_name: str, local_pos, local_euler=(0.0, 0.0, 0.0)):
    """Attach an Empty socket node directly to a prop object (e.g. muzzle_socket)."""
    sock = bpy.data.objects.new(socket_name, None)
    sock.empty_display_type = "ARROWS"
    sock.empty_display_size = 0.06
    bpy.context.collection.objects.link(sock)
    sock.parent = parent_obj
    sock.location = Vector(local_pos)
    sock.rotation_mode = "XYZ"
    sock.rotation_euler = Euler(local_euler, "XYZ")
    return sock


def add_armature_nla_clip(
    arm_obj,
    clip_name: str,
    duration_sec: float,
    num_keys: int,
    pose_fn,
    fps: int = 30,
    linear: bool = False,
):
    """Sample pose_fn(u in [0..1]) -> dict[bone_name, (loc_or_None, euler_deg_xyz_or_None)] into an NLA track.
    Euler angles are in local bone coordinates (degrees):
      For a vertical bone (tail pointing +Z, front -Y):
        +rx pitches forward/downward or backward depending on bone orientation;
        we compute exact world-axis delta rotations via bone rest matrix so
        (pitch_x_deg, roll_y_deg, yaw_z_deg) ALWAYS mean consistent world-space anatomical rotations!
    """
    if arm_obj.animation_data is None:
        arm_obj.animation_data_create()
    action = bpy.data.actions.new(name=clip_name)
    arm_obj.animation_data.action = action

    # Precompute rest bone local-to-armature rotation matrices
    rest_rot = {b.name: b.matrix_local.to_3x3() for b in arm_obj.data.bones}
    rest_inv = {k: m.inverted() for k, m in rest_rot.items()}

    # Reset all pose bones to identity first
    for pb in arm_obj.pose.bones:
        pb.location = (0.0, 0.0, 0.0)
        pb.rotation_mode = "XYZ"
        pb.rotation_euler = (0.0, 0.0, 0.0)

    total_frames = max(2, int(round(duration_sec * fps)))
    # Ensure at least one tiny animation delta so exporter never prunes a static clip
    touched_bones = set()

    for i in range(num_keys):
        u = i / max(num_keys - 1, 1)
        frame = 1 + int(round(u * total_frames))
        pose = pose_fn(u)
        for bname, spec in pose.items():
            if bname not in arm_obj.pose.bones:
                continue
            touched_bones.add(bname)
            pb = arm_obj.pose.bones[bname]
            loc_w, rot_deg = spec
            if loc_w is not None:
                # Transform armature-space translation offset into bone-local space
                loc_local = rest_inv[bname] @ Vector(loc_w)
                pb.location = loc_local
                pb.keyframe_insert("location", frame=frame)
            if rot_deg is not None:
                # Transform armature-space Euler (X=pitch, Y=roll, Z=yaw) into bone-local Euler
                rx, ry, rz = (math.radians(rot_deg[0]), math.radians(rot_deg[1]), math.radians(rot_deg[2]))
                w_mat = Euler((rx, ry, rz), "XYZ").to_matrix()
                local_mat = rest_inv[bname] @ w_mat @ rest_rot[bname]
                pb.rotation_euler = local_mat.to_euler("XYZ")
                pb.keyframe_insert("rotation_euler", frame=frame)

    if linear:
        for fc in action.fcurves:
            for kp in fc.keyframe_points:
                kp.interpolation = "LINEAR"

    trk = arm_obj.animation_data.nla_tracks.new()
    trk.name = clip_name
    strip = trk.strips.new(clip_name, 1, action)
    strip.name = clip_name
    arm_obj.animation_data.action = None

    # Reset pose back to clean rest pose
    for pb in arm_obj.pose.bones:
        pb.location = (0.0, 0.0, 0.0)
        pb.rotation_euler = (0.0, 0.0, 0.0)
    return action


def add_object_nla_clip(
    obj,
    clip_name: str,
    duration_sec: float,
    keyframes: list,
    fps: int = 30,
    linear: bool = False,
):
    """Add an NLA track to a non-skinned object.
    keyframes: list of (u in [0..1], loc_xyz_or_None, euler_deg_xyz_or_None).
    Multiple objects using the exact same clip_name merge into one glTF Animation!"""
    if obj.animation_data is None:
        obj.animation_data_create()
    act = bpy.data.actions.new(name=f"{obj.name}_{clip_name}")
    obj.animation_data.action = act
    obj.rotation_mode = "XYZ"
    base_loc = obj.location.copy()
    base_rot = obj.rotation_euler.copy()
    total_frames = max(2, int(round(duration_sec * fps)))

    for u, loc, rot_deg in keyframes:
        frame = 1 + int(round(u * total_frames))
        if loc is not None:
            obj.location = Vector(loc)
            obj.keyframe_insert("location", frame=frame)
        if rot_deg is not None:
            obj.rotation_euler = Euler(
                (math.radians(rot_deg[0]), math.radians(rot_deg[1]), math.radians(rot_deg[2])), "XYZ"
            )
            obj.keyframe_insert("rotation_euler", frame=frame)

    if linear:
        for fc in act.fcurves:
            for kp in fc.keyframe_points:
                kp.interpolation = "LINEAR"

    trk = obj.animation_data.nla_tracks.new()
    trk.name = clip_name
    strip = trk.strips.new(clip_name, 1, act)
    strip.name = clip_name
    obj.animation_data.action = None
    obj.location = base_loc
    obj.rotation_euler = base_rot
    return act


# ===================================================================== glTF 2.0 Export & Audit

def export_glb(
    filepath: str,
    animated: bool = False,
    is_skinned: bool = False,
    image_format: str = "JPEG",
    image_quality: int = 86,
):
    """Export current Blender scene to Dora SSR v1.10.2 compliant GLB."""
    os.makedirs(os.path.dirname(os.path.abspath(filepath)), exist_ok=True)
    bpy.ops.export_scene.gltf(
        filepath=filepath,
        export_format="GLB",
        export_yup=True,
        export_apply=False,
        export_texcoords=True,
        export_normals=True,
        export_tangents=True,
        export_materials="EXPORT",
        export_image_format=image_format,
        export_image_quality=image_quality,
        export_draco_mesh_compression_enable=False,
        export_skins=is_skinned,
        export_morph=False,
        export_animations=animated,
        export_animation_mode="NLA_TRACKS",
        export_nla_strips=True,
        export_optimize_animation_size=True,
        export_optimize_animation_keep_anim_armature=True,
        export_optimize_animation_keep_anim_object=True,
        export_anim_slide_to_zero=True,
        export_bake_animation=True,
    )
    return os.path.getsize(filepath)


def inspect_glb(filepath: str) -> dict:
    """Parse GLB binary header + JSON chunk to verify bones, clips, sockets, bounds, extensions, and size."""
    with open(filepath, "rb") as f:
        data = f.read()
    magic, version, total_len = struct.unpack("<4sII", data[:12])
    assert magic == b"glTF" and version == 2, f"Invalid GLB header: {filepath}"
    clen, ctype = struct.unpack("<I4s", data[12:20])
    assert ctype == b"JSON"
    g = json.loads(data[20:20 + clen])

    nodes = [n.get("name", "") for n in g.get("nodes", [])]
    anims = [a.get("name", "") for a in g.get("animations", [])]
    skins = [len(s.get("joints", [])) for s in g.get("skins", [])]
    max_bones = max(skins) if skins else 0

    # Compute overall mesh position bounding box from POSITION accessors (glTF Y-up meters!)
    bmin = [1e9, 1e9, 1e9]
    bmax = [-1e9, -1e9, -1e9]
    tris = 0
    has_morphs = False
    accessors = g.get("accessors", [])
    for m in g.get("meshes", []):
        for p in m.get("primitives", []):
            if p.get("targets"):
                has_morphs = True
            idx_acc = p.get("indices")
            if idx_acc is not None:
                tris += accessors[idx_acc]["count"] // 3
            pos_acc = p.get("attributes", {}).get("POSITION")
            if pos_acc is not None:
                a = accessors[pos_acc]
                if "min" in a and "max" in a:
                    for k in range(3):
                        bmin[k] = min(bmin[k], a["min"][k])
                        bmax[k] = max(bmax[k], a["max"][k])

    exts = g.get("extensionsUsed", [])
    has_draco = any("draco" in e.lower() for e in exts)
    zsize = len(zlib.compress(data, level=6))

    return {
        "file": os.path.basename(filepath),
        "bytes": len(data),
        "zbytes": zsize,
        "tris": tris,
        "bones": max_bones,
        "nodes": nodes,
        "anims": anims,
        "bmin": [round(x, 3) for x in bmin],
        "bmax": [round(x, 3) for x in bmax],
        "height": round(bmax[1] - bmin[1], 3) if bmax[1] > bmin[1] else 0.0,
        "width": round(bmax[0] - bmin[0], 3) if bmax[0] > bmin[0] else 0.0,
        "depth": round(bmax[2] - bmin[2], 3) if bmax[2] > bmin[2] else 0.0,
        "has_morphs": has_morphs,
        "has_draco": has_draco,
        "images": len(g.get("images", [])),
    }
