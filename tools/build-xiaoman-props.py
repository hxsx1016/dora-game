#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build dark-realistic 3D NPCs and interactive dynamic props for Xiaoman's 4 rooms.

Outputs under assets/xiaoman3d/:
  - scavenger.glb  (village dark hunched patrol NPC with readable boots + lantern + animations)
  - dog.glb        (forest dark hunting hound with alert ears + glowing eyes + animations)
  - guard.glb      (north tower watchman with lantern / writing animations)
  - cart.glb       (outside Ming timber maintenance cart with rotating wheels + fixed left red cloth)
  - bottle.glb     (village coarse terracotta bottle)
  - basin.glb      (village hammered iron washbasin with cool moonlight rim)
  - door.glb       (north tower hinged heavy timber door with iron ring knockers)
  - lantern.glb    (warm Ming paper lantern with glowing core)
  - ledger.glb     (north tower watch desk open rice-paper register book + inkstone)
  - pouch.glb      (needle cloth pouch + brass compass + folded paper note for desk handover)
"""

import math
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(SCRIPT_DIR)
sys.path.insert(0, SCRIPT_DIR)

from glb_voxel_lib import (
    GlbBuilder,
    PaletteAtlas,
    VoxelGrid,
    build_box_primitive,
    clamp_u8,
    encode_png_rgba,
    euler_deg_to_quat,
    hex_rgb,
    resolve_deferred_uvs,
)

OUT_DIR = os.path.join(ROOT, "assets", "xiaoman3d")


def q(rx=0.0, ry=0.0, rz=0.0):
    return euler_deg_to_quat(rx, ry, rz)


def export_voxel_rig(filename: str, parts: dict, hierarchy: list, anims_fn,
                     mat_specs: dict, generator: str = "tools/build-xiaoman-props.py"):
    """Generic helper: builds palette atlas (2-pass UV safe), meshes, node tree, animations, and writes GLB."""
    atlas = PaletteAtlas(cell_px=4)
    part_prims = {k: g.build_primitives_deferred(atlas, bake_ao=True) for k, g in parts.items()}
    resolve_deferred_uvs(part_prims, atlas)

    glb = GlbBuilder(generator=generator)
    sampler = glb.add_sampler(mag=9728, min_f=9728, wrap_s=33071, wrap_t=33071)
    tex_pal = glb.add_png_texture(atlas.to_png(), sampler, name=filename + "_pal")

    mat_map = {}
    for mtag, spec in mat_specs.items():
        mat_map[mtag] = glb.add_material(
            spec["name"],
            base_color=spec.get("baseColor", (1.0, 1.0, 1.0, 1.0)),
            metallic=spec.get("metallic", 0.0),
            roughness=spec.get("roughness", 0.85),
            base_tex=tex_pal,
            emissive_tex=tex_pal if spec.get("emissive") else None,
            emissive_factor=spec.get("emissive"),
        )

    meshes = {}
    tris = 0
    for k, by_mat in part_prims.items():
        plist = [(prim, mat_map[mtag]) for mtag, prim in by_mat.items()]
        for prim, _ in plist:
            tris += len(prim["indices"]) // 3
        meshes[k] = glb.add_mesh("mesh_" + k, plist)

    nodes = {}
    for nname, mesh_key, trans, parent_name in hierarchy:
        parent_idx = nodes[parent_name] if parent_name is not None else None
        mesh_idx = meshes[mesh_key] if mesh_key is not None else None
        nodes[nname] = glb.add_node(nname, mesh=mesh_idx, translation=trans, parent=parent_idx)

    if anims_fn is not None:
        for aname, tracks in anims_fn(nodes):
            glb.add_animation(aname, tracks)

    os.makedirs(OUT_DIR, exist_ok=True)
    path = os.path.join(OUT_DIR, filename)
    nb = glb.save(path)
    print(f"[prop3d] {filename:<15s} {nb:6d}B  {tris:4d} tris  mats={len(mat_map)} anims={len(glb.animations)}")


# ==================================================================== 1. Scavenger (Village)

def build_scavenger():
    vs = 0.030  # ~28 voxels tall = 0.84 m (matches scavenger.h = 82)
    COAT     = hex_rgb("#2C2A28")
    COAT_SH  = hex_rgb("#1E1C1B")
    COAT_RIM = hex_rgb("#645E56")
    SACK     = hex_rgb("#5A4D3E")
    SKIN_DK  = hex_rgb("#786252")
    BOOT     = hex_rgb("#352A20")
    BOOT_RIM = hex_rgb("#A28B72")  # readable shoe rim & toe under table shadow!
    EYE_DIM  = hex_rgb("#F4B252")

    def g(ox, oy, oz): return VoxelGrid(vs, (ox * vs, oy * vs, oz * vs))

    torso = g(-3.5, 0.0, -2.5)
    torso.fill(0, 6, 0, 9, 0, 4, COAT)
    torso.paint_box(0, 6, 0, 1, 0, 4, COAT_SH)
    torso.paint_box(1, 5, 8, 9, 1, 3, COAT_RIM)
    # Cloth bundle slung on back (-Z)
    torso.fill(1, 5, 2, 7, -2, -1, SACK)
    torso.paint_box(1, 5, 6, 7, -2, -1, COAT_RIM)

    head = g(-2.5, 0.0, -2.5)
    head.fill(0, 4, 0, 4, 0, 4, COAT)
    head.paint_box(1, 3, 1, 3, 4, 4, SKIN_DK)
    head.set(1, 2, 4, EYE_DIM, "glow")
    head.set(3, 2, 4, EYE_DIM, "glow")
    head.paint_box(0, 4, 4, 4, 0, 4, COAT_RIM)  # hood rim

    arm_l = g(-1.0, -4.0, -1.0)
    arm_l.fill(0, 1, 0, 3, 0, 1, COAT)
    forearm_l = g(-1.0, -4.0, -1.0)
    forearm_l.fill(0, 1, 1, 3, 0, 1, COAT)
    forearm_l.fill(0, 1, 0, 0, 0, 1, SKIN_DK)

    arm_r = g(-1.0, -4.0, -1.0)
    arm_r.fill(0, 1, 0, 3, 0, 1, COAT)
    forearm_r = g(-1.0, -4.0, -1.0)
    forearm_r.fill(0, 1, 1, 3, 0, 1, COAT)
    forearm_r.fill(0, 1, 0, 0, 0, 1, SKIN_DK)

    def make_thigh():
        lg = g(-1.5, -6.0, -1.5)
        lg.fill(0, 2, 0, 5, 0, 2, COAT_SH)
        return lg

    def make_shin():
        sh = g(-1.5, -6.0, -1.5)
        sh.fill(0, 2, 3, 5, 0, 2, COAT_SH)
        sh.fill(0, 2, 0, 2, 0, 3, BOOT)          # prominent heavy boot extending +Z toe!
        sh.paint_box(0, 2, 0, 0, 0, 3, BOOT_RIM)  # bright sole rim for under-table shoe readability!
        sh.set(1, 1, 3, BOOT_RIM)                 # toe tip highlight
        return sh

    parts = {
        "torso": torso, "head": head,
        "arm_L": arm_l, "forearm_L": forearm_l,
        "arm_R": arm_r, "forearm_R": forearm_r,
        "leg_L": make_thigh(), "shin_L": make_shin(),
        "leg_R": make_thigh(), "shin_R": make_shin(),
    }
    hierarchy = [
        ("root", None, (0, 0, 0), None),
        ("pelvis", None, (0, 12.0 * vs, 0), "root"),
        ("torso", "torso", (0, 0, 0), "pelvis"),
        ("head", "head", (0, 9.6 * vs, 0.8 * vs), "torso"),
        ("arm_L", "arm_L", (-4.2 * vs, 8.2 * vs, 0), "torso"),
        ("forearm_L", "forearm_L", (0, -4.0 * vs, 0), "arm_L"),
        ("arm_R", "arm_R", (4.2 * vs, 8.2 * vs, 0), "torso"),
        ("forearm_R", "forearm_R", (0, -4.0 * vs, 0), "arm_R"),
        ("leg_L", "leg_L", (-1.8 * vs, 0, 0), "pelvis"),
        ("shin_L", "shin_L", (0, -6.0 * vs, 0), "leg_L"),
        ("leg_R", "leg_R", (1.8 * vs, 0, 0), "pelvis"),
        ("shin_R", "shin_R", (0, -6.0 * vs, 0), "leg_R"),
    ]

    def make_anims(nodes):
        out = []
        def clip(name, dur, n, fn):
            ts = [dur * i / (n - 1) for i in range(n)]
            mp = {}
            for i in range(n):
                for k, v in fn(i / (n - 1)).items():
                    mp.setdefault(k, []).append(v)
            out.append((name, [(nodes[nk], p, ts, vs_) for (nk, p), vs_ in mp.items()]))

        def scav_leg(phase, amp, knee_amp):
            s = math.sin(phase)
            c = math.cos(phase)
            return -s * amp, max(0.0, c) * knee_amp + max(0.0, -c) * 10.0

        clip("idle", 2.0, 9, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs + math.sin(u * 2 * math.pi) * 0.005, 0),
            ("torso", "rotation"): q(16.0 + math.sin(u * 2 * math.pi) * 2.4, 0, 0),
            ("head", "rotation"): q(-10.0, math.sin(u * 2 * math.pi) * 8.0, 0),
            ("leg_L", "rotation"): q(-4, 0, 0), ("shin_L", "rotation"): q(8, 0, 0),
            ("leg_R", "rotation"): q(4, 0, 0), ("shin_R", "rotation"): q(6, 0, 0),
            ("arm_L", "rotation"): q(-10, 0, 5), ("forearm_L", "rotation"): q(-22, 0, 0),
            ("arm_R", "rotation"): q(-10, 0, -5), ("forearm_R", "rotation"): q(-22, 0, 0),
        })
        def scav_walk(u):
            a = u * 2 * math.pi
            s = math.sin(a)
            bob = -math.cos(2 * a)
            lh, lk = scav_leg(a, 28.0, 40.0)
            rh, rk = scav_leg(a + math.pi, 28.0, 40.0)
            return {
                ("pelvis", "translation"): (0, 12.0 * vs + bob * 0.014 - 0.008, 0),
                ("pelvis", "rotation"): q(0, s * 6.0, -s * 3.5),
                ("torso", "rotation"): q(20.0 + bob * 2.0, -s * 7.0, s * 3.0),
                ("head", "rotation"): q(-14.0, s * 5.0, 0),
                ("leg_L", "rotation"): q(lh, 0, 0), ("shin_L", "rotation"): q(lk, 0, 0),
                ("leg_R", "rotation"): q(rh, 0, 0), ("shin_R", "rotation"): q(rk, 0, 0),
                ("arm_L", "rotation"): q(s * 20.0 - 8.0, 0, 6),
                ("forearm_L", "rotation"): q(-26.0 - max(0.0, -s) * 16.0, 0, 0),
                ("arm_R", "rotation"): q(-s * 20.0 - 8.0, 0, -6),
                ("forearm_R", "rotation"): q(-26.0 - max(0.0, s) * 16.0, 0, 0),
            }
        clip("walk", 0.88, 13, scav_walk)
        clip("turn", 0.55, 9, lambda u: {
            ("torso", "rotation"): q(11.0, math.sin(u * math.pi) * 18.0, 0),
            ("head", "rotation"): q(-10.0, math.sin(u * math.pi) * 38.0, 0),
            ("leg_L", "rotation"): q(-6 * math.sin(u * math.pi), 0, 0), ("shin_L", "rotation"): q(14 * math.sin(u * math.pi), 0, 0),
            ("leg_R", "rotation"): q(6 * math.sin(u * math.pi), 0, 0), ("shin_R", "rotation"): q(10 * math.sin(u * math.pi), 0, 0),
            ("arm_L", "rotation"): q(-24 * math.sin(u * math.pi), 0, 12), ("forearm_L", "rotation"): q(-34 * math.sin(u * math.pi) - 16, 0, 0),
            ("arm_R", "rotation"): q(-24 * math.sin(u * math.pi), 0, -12), ("forearm_R", "rotation"): q(-34 * math.sin(u * math.pi) - 16, 0, 0),
        })
        def scav_chase(u):
            a = u * 2 * math.pi
            s = math.sin(a)
            bob = -math.cos(2 * a)
            lh, lk = scav_leg(a, 44.0, 68.0)
            rh, rk = scav_leg(a + math.pi, 44.0, 68.0)
            return {
                ("pelvis", "translation"): (0, 12.0 * vs + bob * 0.024 - 0.015, 0),
                ("pelvis", "rotation"): q(0, s * 10.0, -s * 5.0),
                ("torso", "rotation"): q(28.0 + bob * 3.0, -s * 12.0, s * 4.0),
                ("head", "rotation"): q(-20.0, 0, 0),
                ("leg_L", "rotation"): q(lh, 0, 0), ("shin_L", "rotation"): q(lk, 0, 0),
                ("leg_R", "rotation"): q(rh, 0, 0), ("shin_R", "rotation"): q(rk, 0, 0),
                ("arm_L", "rotation"): q(s * 38.0 - 18.0, 0, 12),
                ("forearm_L", "rotation"): q(-54.0 - max(0.0, -s) * 20.0, 0, 0),
                ("arm_R", "rotation"): q(-s * 38.0 - 18.0, 0, -12),
                ("forearm_R", "rotation"): q(-54.0 - max(0.0, s) * 20.0, 0, 0),
            }
        clip("chase", 0.48, 13, scav_chase)
        return out

    export_voxel_rig("scavenger.glb", parts, hierarchy, make_anims, {
        "main": {"name": "M_scav_dark", "roughness": 0.88, "metallic": 0.0, "emissive": (0.05, 0.05, 0.06)},
        "glow": {"name": "M_scav_eye", "roughness": 0.30, "emissive": (0.90, 0.58, 0.20)},
    })


# ==================================================================== 2. Forest Dog

def build_dog():
    vs = 0.024
    FUR     = hex_rgb("#2D343E")
    FUR_DK  = hex_rgb("#1C2128")
    FUR_RIM = hex_rgb("#748AA0")  # crisp cool moonlight rim on spine & pointed ears
    EYE     = hex_rgb("#F8B24A")

    def g(ox, oy, oz): return VoxelGrid(vs, (ox * vs, oy * vs, oz * vs))

    body = g(-2.5, -2.0, -7.0)
    body.fill(0, 4, 0, 4, 0, 13, FUR)
    body.paint_box(1, 3, 4, 4, 1, 12, FUR_RIM)  # moonlit spine
    body.paint_box(0, 4, 0, 1, 2, 11, FUR_DK)

    head = g(-2.0, -1.5, 0.0)
    head.fill(0, 3, 0, 3, 0, 4, FUR)
    head.fill(1, 2, 0, 1, 5, 7, FUR_DK)         # snout
    head.set(0, 2, 4, EYE, "glow")
    head.set(3, 2, 4, EYE, "glow")

    ear = g(-0.5, 0.0, -0.5)
    ear.fill(0, 0, 0, 4, 0, 1, FUR)
    ear.set(0, 4, 0, FUR_RIM)                   # tall moonlit ear tip readable above wild grass!
    ear.set(0, 3, 1, FUR_RIM)
    ear.set(0, 2, 1, FUR_RIM)

    tail = g(-0.5, -0.5, -5.0)
    tail.fill(0, 0, 0, 0, 0, 4, FUR)
    tail.set(0, 0, 0, FUR_RIM)

    leg = g(-0.5, -7.0, -0.5)
    leg.fill(0, 1, 0, 6, 0, 1, FUR_DK)
    leg.paint_box(0, 1, 0, 0, 0, 1, FUR_RIM)

    parts = {
        "body": body, "head": head, "ear_L": ear, "ear_R": ear, "tail": tail,
        "leg_FL": leg, "leg_FR": leg, "leg_BL": leg, "leg_BR": leg,
    }
    hierarchy = [
        ("root", None, (0, 0, 0), None),
        ("body", "body", (0, 8.0 * vs, 0), "root"),
        ("head", "head", (0, 2.4 * vs, 6.6 * vs), "body"),
        ("ear_L", "ear_L", (-1.5 * vs, 2.5 * vs, 1.2 * vs), "head"),
        ("ear_R", "ear_R", (1.5 * vs, 2.5 * vs, 1.2 * vs), "head"),
        ("tail", "tail", (0, 1.8 * vs, -6.8 * vs), "body"),
        ("leg_FL", "leg_FL", (-1.6 * vs, -1.0 * vs, 4.6 * vs), "body"),
        ("leg_FR", "leg_FR", (1.6 * vs, -1.0 * vs, 4.6 * vs), "body"),
        ("leg_BL", "leg_BL", (-1.6 * vs, -1.0 * vs, -4.6 * vs), "body"),
        ("leg_BR", "leg_BR", (1.6 * vs, -1.0 * vs, -4.6 * vs), "body"),
    ]

    def make_anims(nodes):
        out = []
        def clip(name, dur, n, fn):
            ts = [dur * i / (n - 1) for i in range(n)]
            mp = {}
            for i in range(n):
                for k, v in fn(i / (n - 1)).items():
                    mp.setdefault(k, []).append(v)
            out.append((name, [(nodes[nk], p, ts, vs_) for (nk, p), vs_ in mp.items()]))

        clip("idle", 1.6, 9, lambda u: {
            ("body", "translation"): (0, 8.0 * vs + math.sin(u * 2 * math.pi) * 0.004, 0),
            ("head", "rotation"): q(math.sin(u * 2 * math.pi) * 4.0, math.sin(u * math.pi) * 4.0, 0),
            ("ear_L", "rotation"): q(-10 + math.sin(u * 4 * math.pi) * 3, 0, 12),
            ("ear_R", "rotation"): q(-10 - math.sin(u * 4 * math.pi) * 3, 0, -12),
            ("tail", "rotation"): q(20, math.sin(u * 2 * math.pi) * 20, 0),
        })
        # 4-beat quadruped patrol walk with lateral spine sway and tail counterweight
        clip("walk", 0.58, 13, lambda u: {
            ("body", "translation"): (0, 8.0 * vs + abs(math.sin(u * 2 * math.pi)) * 0.013, 0),
            ("body", "rotation"): q(math.sin(u * 4 * math.pi) * 2.5, math.sin(u * 2 * math.pi) * 4.0, 0),
            ("head", "rotation"): q(4 + math.sin(u * 4 * math.pi) * 2.5, -math.sin(u * 2 * math.pi) * 3.0, 0),
            ("ear_L", "rotation"): q(-12, 0, 10), ("ear_R", "rotation"): q(-12, 0, -10),
            ("tail", "rotation"): q(14, -math.sin(u * 2 * math.pi) * 14, 0),
            ("leg_FL", "rotation"): q(math.sin(u * 2 * math.pi) * 34, 0, 0),
            ("leg_BR", "rotation"): q(math.sin(u * 2 * math.pi + 0.55) * 34, 0, 0),
            ("leg_FR", "rotation"): q(-math.sin(u * 2 * math.pi) * 34, 0, 0),
            ("leg_BL", "rotation"): q(-math.sin(u * 2 * math.pi + 0.55) * 34, 0, 0),
        })
        # Sharp alert ear-snap + braced stance
        clip("ear", 0.48, 9, lambda u: {
            ("body", "translation"): (0, 8.0 * vs + math.sin(u * math.pi) * 0.010, 0),
            ("body", "rotation"): q(-4 * math.sin(u * math.pi), 0, 0),
            ("head", "rotation"): q(-22, math.sin(u * math.pi) * 18, 0),
            ("ear_L", "rotation"): q(18, 0, 3), ("ear_R", "rotation"): q(18, 0, -3),
            ("tail", "rotation"): q(44, 0, 0),
        })
        # Authentic rotary hound gallop: strong spine pitch flex + staggered front/hind pairs + pinned ears
        clip("chase", 0.34, 13, lambda u: {
            ("body", "translation"): (0, 8.0 * vs + math.sin(u * 2 * math.pi) * 0.030, 0),
            ("body", "rotation"): q(math.cos(u * 2 * math.pi) * 12.5, 0, 0),
            ("head", "rotation"): q(-10 - math.cos(u * 2 * math.pi) * 5.0, 0, 0),
            ("ear_L", "rotation"): q(-30, 0, 8), ("ear_R", "rotation"): q(-30, 0, -8),
            ("tail", "rotation"): q(6 - math.cos(u * 2 * math.pi) * 16, 0, 0),
            ("leg_FL", "rotation"): q(math.sin(u * 2 * math.pi) * 56, 0, 0),
            ("leg_FR", "rotation"): q(math.sin(u * 2 * math.pi + 0.42) * 56, 0, 0),
            ("leg_BL", "rotation"): q(-math.sin(u * 2 * math.pi + 0.25) * 56, 0, 0),
            ("leg_BR", "rotation"): q(-math.sin(u * 2 * math.pi + 0.67) * 56, 0, 0),
        })
        clip("sniff", 1.05, 11, lambda u: {
            ("body", "rotation"): q(6, 0, 0),
            ("head", "rotation"): q(36 + math.sin(u * 6 * math.pi) * 7, math.sin(u * 2 * math.pi) * 16, 0),
            ("ear_L", "rotation"): q(-8, 0, 14), ("ear_R", "rotation"): q(-8, 0, -14),
            ("tail", "rotation"): q(16, math.sin(u * 4 * math.pi) * 10, 0),
        })
        return out

    export_voxel_rig("dog.glb", parts, hierarchy, make_anims, {
        "main": {"name": "M_dog_dark", "roughness": 0.86, "metallic": 0.0, "emissive": (0.05, 0.07, 0.09)},
        "glow": {"name": "M_dog_eye", "roughness": 0.25, "emissive": (1.0, 0.48, 0.16)},
    })


# ==================================================================== 3. Tower Guard

def build_guard():
    vs = 0.030  # ~29 voxels = 0.87 m
    ROBE    = hex_rgb("#26313E")
    ROBE_DK = hex_rgb("#19212A")
    COLLAR  = hex_rgb("#9B8D76")
    TRIM    = hex_rgb("#7A6E5E")
    BRASS   = hex_rgb("#C9A258")
    SKIN    = hex_rgb("#B58F70")
    SKIN_SH = hex_rgb("#8C6C54")
    HAT     = hex_rgb("#1E2228")
    HAT_BND = hex_rgb("#8B342A")
    BOOT    = hex_rgb("#231D1A")

    def g(ox, oy, oz): return VoxelGrid(vs, (ox * vs, oy * vs, oz * vs))

    torso = g(-3.5, 0.0, -2.5)
    torso.fill(0, 6, 0, 10, 0, 4, ROBE)
    torso.paint_box(0, 6, 0, 1, 0, 4, ROBE_DK)
    torso.paint_box(0, 6, 2, 2, 0, 4, TRIM)       # waist sash
    torso.set(3, 2, 4, BRASS)                     # bronze belt clasp
    torso.paint_box(2, 4, 8, 10, 4, 4, COLLAR)    # warm linen inner collar

    head = g(-2.5, 0.0, -2.5)
    head.fill(0, 4, 0, 4, 0, 4, SKIN)
    head.paint_box(1, 3, 0, 1, 4, 4, SKIN_SH)     # weathered beard shadow
    head.fill(-1, 5, 4, 5, -1, 5, HAT)            # Ming watchman cap
    head.paint_box(0, 4, 4, 4, 0, 4, HAT_BND)

    def make_upper_arm():
        ua = g(-1.0, -4.0, -1.0)
        ua.fill(0, 1, 0, 3, 0, 1, ROBE)
        return ua

    def make_forearm():
        fa = g(-1.0, -4.0, -1.0)
        fa.fill(0, 1, 1, 3, 0, 1, ROBE)
        fa.paint_box(0, 1, 1, 1, 0, 1, TRIM)      # sleeve cuff
        fa.fill(0, 1, 0, 0, 0, 1, SKIN)           # hand
        return fa

    leg = g(-1.5, -12.0, -1.5)
    leg.fill(0, 2, 2, 11, 0, 2, ROBE_DK)
    leg.fill(0, 2, 0, 1, 0, 2, BOOT)

    parts = {
        "torso": torso, "head": head,
        "arm_L": make_upper_arm(), "forearm_L": make_forearm(),
        "arm_R": make_upper_arm(), "forearm_R": make_forearm(),
        "leg_L": leg, "leg_R": leg,
    }
    hierarchy = [
        ("root", None, (0, 0, 0), None),
        ("pelvis", None, (0, 12.0 * vs, 0), "root"),
        ("torso", "torso", (0, 0, 0), "pelvis"),
        ("head", "head", (0, 10.5 * vs, 0), "torso"),
        ("arm_L", "arm_L", (-4.2 * vs, 9.0 * vs, 0), "torso"),
        ("forearm_L", "forearm_L", (0, -4.0 * vs, 0), "arm_L"),
        ("hand_L_socket", None, (0, -4.2 * vs, 0.8 * vs), "forearm_L"),
        ("arm_R", "arm_R", (4.2 * vs, 9.0 * vs, 0), "torso"),
        ("forearm_R", "forearm_R", (0, -4.0 * vs, 0), "arm_R"),
        ("hand_R_socket", None, (0, -4.2 * vs, 0.8 * vs), "forearm_R"),
        ("leg_L", "leg_L", (-1.8 * vs, 0, 0), "pelvis"),
        ("leg_R", "leg_R", (1.8 * vs, 0, 0), "pelvis"),
    ]

    def make_anims(nodes):
        out = []
        def clip(name, dur, n, fn):
            ts = [dur * i / (n - 1) for i in range(n)]
            mp = {}
            for i in range(n):
                for k, v in fn(i / (n - 1)).items():
                    mp.setdefault(k, []).append(v)
            out.append((name, [(nodes[nk], p, ts, vs_) for (nk, p), vs_ in mp.items()]))

        clip("idle", 2.2, 9, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs + math.sin(u * 2 * math.pi) * 0.004, 0),
            ("torso", "rotation"): q(3.0 + math.sin(u * 2 * math.pi) * 1.4, 0, 0),
            ("head", "rotation"): q(-1.0, math.sin(u * 2 * math.pi) * 4.0, 0),
            ("arm_L", "rotation"): q(-6.0, 0, 5.0),
            ("forearm_L", "rotation"): q(-14.0, 0, 0),
            ("arm_R", "rotation"): q(-6.0, 0, -5.0),
            ("forearm_R", "rotation"): q(-14.0, 0, 0),
            ("leg_L", "rotation"): q(0, 0, 0),
            ("leg_R", "rotation"): q(0, 0, 0),
        })
        clip("walk", 0.92, 13, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs + abs(math.sin(u * 2 * math.pi)) * 0.012, 0),
            ("torso", "rotation"): q(6.0, -math.sin(u * 2 * math.pi) * 4.5, 0),
            ("head", "rotation"): q(-2.0, math.sin(u * 2 * math.pi) * 3.0, 0),
            ("leg_L", "rotation"): q(math.sin(u * 2 * math.pi) * 24.0, 0, 0),
            ("leg_R", "rotation"): q(-math.sin(u * 2 * math.pi) * 24.0, 0, 0),
            ("arm_L", "rotation"): q(-math.sin(u * 2 * math.pi) * 18.0 - 4.0, 0, 5.0),
            ("forearm_L", "rotation"): q(-18.0, 0, 0),
            ("arm_R", "rotation"): q(-48.0 + math.sin(u * 2 * math.pi) * 8.0, 0, -5.0),
            ("forearm_R", "rotation"): q(-34.0, 0, 0),
        })
        clip("open_door", 1.1, 11, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs + math.sin(u * math.pi) * 0.006, 0),
            ("torso", "rotation"): q(8.0 * math.sin(u * math.pi), -12.0 * math.sin(u * math.pi), 0),
            ("head", "rotation"): q(-2.0, 10.0 * math.sin(u * math.pi), 0),
            ("arm_L", "rotation"): q(-58.0 * math.sin(u * math.pi) - 10.0, -18.0 * u, 8.0),
            ("forearm_L", "rotation"): q(-28.0, 0, 0),
            ("arm_R", "rotation"): q(-56.0, 0, -6.0),
            ("forearm_R", "rotation"): q(-38.0, 0, 0),
            ("leg_L", "rotation"): q(0, 0, 0),
            ("leg_R", "rotation"): q(0, 0, 0),
        })
        clip("lantern", 2.0, 9, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs + math.sin(u * 2 * math.pi) * 0.004, 0),
            ("torso", "rotation"): q(5.0 + math.sin(u * 2 * math.pi) * 1.6, math.sin(u * math.pi) * 2.5, 0),
            ("head", "rotation"): q(-2.0, math.sin(u * 2 * math.pi) * 4.5, 0),
            ("arm_R", "rotation"): q(-54.0 + math.sin(u * 2 * math.pi) * 3.5, 0, -6.0),
            ("forearm_R", "rotation"): q(-40.0 + math.cos(u * 2 * math.pi) * 2.5, 0, 0),
            ("arm_L", "rotation"): q(-12.0 + math.cos(u * 2 * math.pi) * 2.5, 0, 6.0),
            ("forearm_L", "rotation"): q(-16.0, 0, 0),
            ("leg_L", "rotation"): q(0, 0, 0),
            ("leg_R", "rotation"): q(0, 0, 0),
        })
        clip("write", 1.2, 13, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs - 0.015, 0),
            ("torso", "rotation"): q(24.0 + math.sin(u * 2 * math.pi) * 1.6, -4.0, 0),
            ("head", "rotation"): q(18.0 + math.sin(u * 4 * math.pi) * 1.8, math.sin(u * 2 * math.pi) * 3.0, 0),
            ("arm_R", "rotation"): q(-48.0 + math.sin(u * 4 * math.pi) * 5.0, 12.0 + math.cos(u * 2 * math.pi) * 4.0, -8.0),
            ("forearm_R", "rotation"): q(-32.0 + math.sin(u * 6 * math.pi) * 6.5, 0, 0),
            ("arm_L", "rotation"): q(-42.0, -14.0, 8.0),
            ("forearm_L", "rotation"): q(-26.0, 0, 0),
            ("leg_L", "rotation"): q(0, 0, 0),
            ("leg_R", "rotation"): q(0, 0, 0),
        })
        clip("hover", 1.8, 9, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs - 0.012 + math.sin(u * 2 * math.pi) * 0.003, 0),
            ("torso", "rotation"): q(18.0 + math.sin(u * 2 * math.pi) * 1.0, -2.0, 0),
            ("head", "rotation"): q(6.0, -10.0 + math.sin(u * 2 * math.pi) * 2.5, 0),
            ("arm_R", "rotation"): q(-44.0 + math.sin(u * 2 * math.pi) * 1.5, 10.0, -6.0),
            ("forearm_R", "rotation"): q(-28.0 + math.sin(u * 2 * math.pi) * 2.0, 0, 0),
            ("arm_L", "rotation"): q(-36.0, -10.0, 8.0),
            ("forearm_L", "rotation"): q(-22.0, 0, 0),
            ("leg_L", "rotation"): q(0, 0, 0),
            ("leg_R", "rotation"): q(0, 0, 0),
        })
        clip("carry_lamp", 1.1, 11, lambda u: {
            ("pelvis", "translation"): (0, 12.0 * vs + abs(math.sin(u * 2 * math.pi)) * 0.008, 0),
            ("torso", "rotation"): q(2.0, 0, 0),
            ("head", "rotation"): q(-10.0, 0, 0),
            ("arm_R", "rotation"): q(-76.0 + math.sin(u * 2 * math.pi) * 3.0, 4.0, -6.0),
            ("forearm_R", "rotation"): q(-36.0, 0, 0),
            ("arm_L", "rotation"): q(-28.0, -6.0, 6.0),
            ("forearm_L", "rotation"): q(-24.0, 0, 0),
            ("leg_L", "rotation"): q(math.sin(u * 2 * math.pi) * 16.0, 0, 0),
            ("leg_R", "rotation"): q(-math.sin(u * 2 * math.pi) * 16.0, 0, 0),
        })
        return out

    export_voxel_rig("guard.glb", parts, hierarchy, make_anims, {
        "main": {"name": "M_guard_dark", "roughness": 0.86, "metallic": 0.0},
    })


# ==================================================================== 4. Outside Red-Cloth Cart

def build_cart():
    # Matches rooms.ts: bodyW=48 (0.48m), bodyH=26 (0.26m), wheelR=12 (0.12m), handleOffset=+40 (+0.40m)
    vs = 0.025
    WOOD     = hex_rgb("#483525")
    WOOD_DK  = hex_rgb("#2C2016")
    IRON     = hex_rgb("#35393F")
    RED_CL   = hex_rgb("#B83228")   # iconic Ming patched red cloth (bright enough to read in night!)
    RED_HI   = hex_rgb("#DC4A3C")
    PATCH    = hex_rgb("#D8C29C")   # family stitched patch!

    def g(ox, oy, oz): return VoxelGrid(vs, (ox * vs, oy * vs, oz * vs))

    body = g(-10.0, 4.0, -6.0)
    # Bed floor (x=0..19 -> -0.25..+0.25m, z=0..11 -> -0.15..+0.15m)
    body.fill(0, 19, 0, 1, 0, 11, WOOD_DK)
    # Side wooden rails
    body.fill(0, 19, 2, 9, 0, 0, WOOD)
    body.fill(0, 19, 2, 9, 11, 11, WOOD)
    body.fill(0, 0, 2, 9, 0, 11, WOOD)
    body.fill(19, 19, 2, 9, 0, 11, WOOD)
    # Corner posts & iron brackets
    for px in (0, 19):
        for pz in (0, 11):
            body.paint_box(px, px, 2, 10, pz, pz, WOOD_DK)
            body.set(px, 2, pz, IRON, "iron")
            body.set(px, 9, pz, IRON, "iron")
    # Right-side (+X) pull handle beams extending to +0.40 m (x=20..26)
    body.fill(20, 26, 5, 6, 1, 2, WOOD)
    body.fill(20, 26, 5, 6, 9, 10, WOOD)
    body.fill(25, 26, 5, 6, 1, 10, PATCH)  # hand-worn bright handle bar!

    # Fixed left-end (-X) red cloth draped over left rim (never flips!)
    cloth = g(-1.0, -8.0, -4.0)
    cloth.fill(0, 1, 2, 8, 0, 7, RED_CL, "cloth")
    cloth.paint_box(0, 0, 5, 8, 1, 6, RED_HI, "cloth")
    cloth.carve(0, 1, 2, 3, 0, 1)
    cloth.carve(0, 1, 2, 2, 6, 7)
    cloth.set(0, 4, 3, PATCH, "cloth")  # mother's stitch patch
    cloth.set(0, 5, 4, PATCH, "cloth")

    # Wooden spoked wheel (radius ~0.12 m = 5 voxels)
    wheel = g(-4.5, -4.5, -0.5)
    for ix in range(9):
        for iy in range(9):
            d = math.hypot(ix - 4, iy - 4)
            if 3.2 <= d <= 4.4:
                wheel.set(ix, iy, 0, IRON if d >= 3.9 else WOOD_DK, "iron" if d >= 3.9 else "main")
            elif d <= 1.2 or ix == 4 or iy == 4:
                if d <= 3.4:
                    wheel.set(ix, iy, 0, WOOD)

    parts = {"body": body, "cloth": cloth, "wheel_F": wheel, "wheel_B": wheel}
    hierarchy = [
        ("root", None, (0, 0, 0), None),
        ("body", "body", (0, 0, 0), "root"),
        ("cloth", "cloth", (-0.255, 0.34, 0.0), "body"),
        ("wheel_F", "wheel_F", (0.0, 0.12, 0.165), "body"),
        ("wheel_B", "wheel_B", (0.0, 0.12, -0.165), "body"),
    ]

    def make_anims(nodes):
        ts = [0.0, 0.5, 1.0]
        return [
            ("idle", [(nodes["cloth"], "rotation", ts, [q(0, 0, -4), q(0, 0, 6), q(0, 0, -4)])]),
            ("roll", [
                (nodes["cloth"], "rotation", ts, [q(0, 0, -10), q(0, 0, 12), q(0, 0, -10)]),
                (nodes["wheel_F"], "rotation", [0.0, 0.25, 0.5, 0.75, 1.0],
                 [q(0, 0, 0), q(0, 0, -90), q(0, 0, -180), q(0, 0, -270), q(0, 0, -360)]),
                (nodes["wheel_B"], "rotation", [0.0, 0.25, 0.5, 0.75, 1.0],
                 [q(0, 0, 0), q(0, 0, -90), q(0, 0, -180), q(0, 0, -270), q(0, 0, -360)]),
            ]),
        ]

    export_voxel_rig("cart.glb", parts, hierarchy, make_anims, {
        "main":  {"name": "M_cart_wood", "roughness": 0.86, "metallic": 0.0},
        "iron":  {"name": "M_cart_iron", "roughness": 0.45, "metallic": 0.55},
        "cloth": {"name": "M_cart_red_cloth", "roughness": 0.78, "emissive": (0.22, 0.05, 0.04)},
    })


# ==================================================================== 5. Simple 3D Props

def build_simple_props():
    # ---- bottle.glb (coarse Ming clay bottle, ~0.12 m tall)
    vs = 0.018
    g = VoxelGrid(vs, (-2.0 * vs, 0.0, -2.0 * vs))
    CLAY = hex_rgb("#9E744C")
    CLAY_HI = hex_rgb("#C99E6E")
    CLAY_DK = hex_rgb("#64482E")
    g.fill(0, 3, 0, 3, 0, 3, CLAY)
    g.paint_box(0, 3, 0, 0, 0, 3, CLAY_DK)
    g.paint_box(1, 2, 3, 3, 1, 2, CLAY_HI)
    g.fill(1, 2, 4, 5, 1, 2, CLAY_HI)  # neck
    g.fill(1, 2, 6, 6, 1, 2, CLAY_DK)  # rim
    export_voxel_rig("bottle.glb", {"bottle": g}, [("root", "bottle", (0, 0, 0), None)], None, {
        "main": {"name": "M_bottle_clay", "roughness": 0.78, "emissive": (0.14, 0.10, 0.06)},
    })

    # ---- basin.glb (village hammered iron washbasin, diameter ~0.38 m, height 0.11 m)
    vs = 0.028
    g = VoxelGrid(vs, (-7.0 * vs, 0.0, -7.0 * vs))
    IRON_DK = hex_rgb("#262D36")
    IRON_RIM = hex_rgb("#889AA8")  # moonlight glinting rim!
    for ix in range(14):
        for iz in range(14):
            d = math.hypot(ix - 6.5, iz - 6.5)
            if d <= 5.8:
                g.set(ix, 0, iz, IRON_DK)
            if 4.6 <= d <= 6.4:
                g.set(ix, 1, iz, IRON_DK)
                g.set(ix, 2, iz, IRON_DK)
                g.set(ix, 3, iz, IRON_RIM)  # bright rim readable in dark!
    export_voxel_rig("basin.glb", {"basin": g}, [("root", "basin", (0, 0, 0), None)], None, {
        "main": {"name": "M_basin_iron", "roughness": 0.34, "metallic": 0.62, "emissive": (0.06, 0.08, 0.10)},
    })

    # ---- door.glb (North Tower bi-fold inner heavy timber leaf: hinged at z=0 extending +Z 0.80 m, height 1.12 m, animated knockers!)
    vs = 0.040
    door_g = VoxelGrid(vs, (-0.75 * vs, 0.0, 0.0))
    DOOR_W = hex_rgb("#3A291D")
    DOOR_HI = hex_rgb("#4B3626")
    DOOR_DK = hex_rgb("#221710")
    BAND = hex_rgb("#2F3640")
    RIVET = hex_rgb("#5A6472")
    KNOCK = hex_rgb("#D8AF60")
    # 2 voxels thick (~0.08m centered X: -0.03..+0.05), 28 voxels tall (1.12m), 20 voxels wide along +Z (0..0.80m)
    door_g.fill(0, 1, 0, 27, 0, 19, DOOR_W)
    for pz in (0, 5, 10, 15, 19):
        door_g.paint_box(0, 1, 0, 27, pz, pz, DOOR_DK)
    for pz in (2, 7, 13, 17):
        door_g.paint_box(0, 1, 1, 26, pz, pz, DOOR_HI)
    # Iron strap hinges & rivets
    for py in (4, 14, 23):
        door_g.paint_box(0, 1, py, py, 0, 19, BAND, "iron")
        for pz in (2, 8, 13, 17):
            door_g.set(0, py, pz, RIVET, "iron")
            door_g.set(1, py, pz, RIVET, "iron")
    # Door knocker boss plates at z=10..12 (0.40..0.52m, world z≈0 when hinged at z=-0.44), y=11..13 (0.44..0.56m)
    door_g.paint_box(0, 1, 11, 13, 10, 12, BAND, "iron")
    door_g.set(0, 12, 11, KNOCK, "brass")
    door_g.set(1, 12, 11, KNOCK, "brass")

    # Separate swinging brass ring knockers (pivoted at top mount)
    kv = 0.015
    knocker_out = VoxelGrid(kv, (-1.0 * kv, -6.0 * kv, -2.5 * kv))
    for iy in range(6):
        for iz in range(5):
            if iy in (0, 5) or iz in (0, 4):
                if not (iy in (0, 5) and iz in (0, 4)):
                    knocker_out.set(0, iy, iz, KNOCK, "brass")
    knocker_in = VoxelGrid(kv, (0.0, -6.0 * kv, -2.5 * kv))
    for iy in range(6):
        for iz in range(5):
            if iy in (0, 5) or iz in (0, 4):
                if not (iy in (0, 5) and iz in (0, 4)):
                    knocker_in.set(0, iy, iz, KNOCK, "brass")

    def door_anims(nodes):
        ko, ki = nodes["knocker_out"], nodes["knocker_in"]
        return [
            ("idle", [
                (ko, "rotation", [0.0, 1.0], [q(0, 0, 0), q(0, 0, 0)]),
                (ki, "rotation", [0.0, 1.0], [q(0, 0, 0), q(0, 0, 0)]),
            ]),
            ("knock", [
                (ko, "rotation", [0.0, 0.10, 0.18, 0.28, 0.36, 0.48],
                 [q(0, 0, 0), q(0, 0, -48), q(0, 0, 2), q(0, 0, -42), q(0, 0, 0), q(0, 0, 0)]),
                (ki, "rotation", [0.0, 0.18, 0.25, 0.36, 0.48],
                 [q(0, 0, 0), q(0, 0, 12), q(0, 0, -4), q(0, 0, 10), q(0, 0, 0)]),
            ]),
            ("reply", [
                (ki, "rotation", [0.0, 0.10, 0.18, 0.28, 0.36, 0.48],
                 [q(0, 0, 0), q(0, 0, 48), q(0, 0, -2), q(0, 0, 42), q(0, 0, 0), q(0, 0, 0)]),
                (ko, "rotation", [0.0, 0.18, 0.26, 0.38, 0.48],
                 [q(0, 0, 0), q(0, 0, -16), q(0, 0, 4), q(0, 0, -12), q(0, 0, 0)]),
            ]),
        ]

    export_voxel_rig(
        "door.glb",
        {"door": door_g, "knocker_out": knocker_out, "knocker_in": knocker_in},
        [
            ("root", None, (0, 0, 0), None),
            ("door", "door", (0, 0, 0), "root"),
            ("knocker_out", "knocker_out", (-0.036, 0.49, 0.44), "door"),
            ("knocker_in", "knocker_in", (0.056, 0.49, 0.44), "door"),
        ],
        door_anims,
        {
            "main":  {"name": "M_tower_door_wood", "roughness": 0.86},
            "iron":  {"name": "M_tower_door_iron", "roughness": 0.45, "metallic": 0.55},
            "brass": {"name": "M_tower_door_ring", "roughness": 0.32, "metallic": 0.68, "emissive": (0.24, 0.17, 0.06)},
        },
    )

    # ---- door_ext.glb (North Tower bi-fold outer leaf: hinged on -X edge x=0..0.08, z=0..0.80m, height 1.12m)
    # Mounted at doorPivot-local (-0.03, 0, +0.80):
    # - Closed (0 deg): seamless flush continuation spanning total 1.60m (d=-1.16..+0.44) right to the porch front curb;
    # - Open (-170 deg): book-folds cleanly onto the -X face of door.glb with zero desk collision and zero camera occlusion.
    ext_g = VoxelGrid(vs, (0.0, 0.0, 0.0))
    ext_g.fill(0, 1, 0, 27, 0, 19, DOOR_W)
    for pz in (0, 5, 10, 15, 19):
        ext_g.paint_box(0, 1, 0, 27, pz, pz, DOOR_DK)
    for pz in (2, 7, 12, 17):
        ext_g.paint_box(0, 1, 1, 26, pz, pz, DOOR_HI)
    # Matching horizontal iron straps & rivets + folding-seam iron knuckles along pz=0
    for py in (4, 14, 23):
        ext_g.paint_box(0, 1, py, py, 0, 19, BAND, "iron")
        ext_g.paint_box(0, 1, py - 1, py + 1, 0, 0, BAND, "iron")
        for pz in (2, 8, 13, 17):
            ext_g.set(0, py, pz, RIVET, "iron")
            ext_g.set(1, py, pz, RIVET, "iron")
    export_voxel_rig(
        "door_ext.glb",
        {"door_ext": ext_g},
        [("root", "door_ext", (0, 0, 0), None)],
        None,
        {
            "main": {"name": "M_tower_door_wood", "roughness": 0.86},
            "iron": {"name": "M_tower_door_iron", "roughness": 0.45, "metallic": 0.55},
        },
    )

    # ---- lantern.glb (Warm Ming paper lantern, ~0.24 m tall)
    vs = 0.020
    g = VoxelGrid(vs, (-3.0 * vs, 0.0, -3.0 * vs))
    FRAME = hex_rgb("#2B1E16")
    PAPER = hex_rgb("#FFE096")
    CORE  = hex_rgb("#FFF6D2")
    g.fill(0, 5, 0, 1, 0, 5, FRAME)
    g.fill(0, 5, 9, 10, 0, 5, FRAME)
    g.fill(1, 4, 11, 12, 1, 4, FRAME)
    g.fill(1, 4, 2, 8, 1, 4, PAPER, "glow")
    g.paint_box(2, 3, 4, 6, 1, 4, CORE, "glow")
    for cx in (0, 5):
        for cz in (0, 5):
            g.fill(cx, cx, 2, 8, cz, cz, FRAME)
    export_voxel_rig("lantern.glb", {"lantern": g}, [("root", "lantern", (0, 0, 0), None)], None, {
        "main": {"name": "M_lantern_frame", "roughness": 0.82},
        "glow": {"name": "M_lantern_paper", "roughness": 0.40, "emissive": (1.0, 0.78, 0.38)},
    })

    # ---- ledger.glb (North Tower hero open Ming register book + inkstone + brass paperweight; top page at y=0.030m!)
    vs = 0.015
    g = VoxelGrid(vs, (-13.0 * vs, 0.0, -8.5 * vs))
    PAPER_BOOK = hex_rgb("#EAE0C8")
    PAPER_EDGE = hex_rgb("#CFC2A6")
    COVER      = hex_rgb("#253042")  # traditional Ming indigo cloth binding
    STITCH     = hex_rgb("#D8CEB8")
    INKSTONE   = hex_rgb("#1C2026")
    INK_WET    = hex_rgb("#0B0D10")
    WEIGHT     = hex_rgb("#C8A256")
    # Blue cloth book cover base (y=0 -> 0..0.015m)
    g.fill(0, 25, 0, 0, 0, 16, COVER)
    # Thick Xuan paper block (y=1 -> 0.015..0.030m)
    g.fill(1, 24, 1, 1, 1, 15, PAPER_BOOK)
    g.paint_box(1, 24, 1, 1, 1, 1, PAPER_EDGE)
    g.paint_box(1, 24, 1, 1, 15, 15, PAPER_EDGE)
    # Center spine crease + thread stitch dots on right/left outer margin
    g.fill(12, 13, 1, 1, 1, 15, COVER)
    for sz in (3, 7, 11, 13):
        g.set(1, 1, sz, STITCH)
    # Brass paperweight resting cleanly on left margin
    g.fill(2, 2, 2, 2, 4, 12, WEIGHT, "brass")
    # Dark stone inkslab (砚台) + glossy wet ink well to the right of register
    g.fill(28, 33, 0, 1, 4, 12, INKSTONE)
    g.fill(29, 32, 1, 1, 6, 10, INK_WET, "ink")
    export_voxel_rig("ledger.glb", {"ledger": g}, [("root", "ledger", (0, 0, 0), None)], None, {
        "main":  {"name": "M_desk_ledger", "roughness": 0.84, "emissive": (0.14, 0.12, 0.09)},
        "brass": {"name": "M_ledger_weight", "roughness": 0.34, "metallic": 0.62, "emissive": (0.18, 0.13, 0.05)},
        "ink":   {"name": "M_ledger_ink", "roughness": 0.16, "metallic": 0.10},
    })

    # ---- pouch.glb (Mother's stitched red cloth pouch + Ming Ningcunsuo bronze waist token + folded Xuan paper letter)
    vs = 0.015
    g = VoxelGrid(vs, (-6.0 * vs, 0.0, -4.5 * vs))
    POUCH    = hex_rgb("#9E342D")
    POUCH_DK = hex_rgb("#74231E")
    POUCH_ST = hex_rgb("#E8D8B8")
    CORD     = hex_rgb("#C94B3A")
    BRONZE   = hex_rgb("#C89B54")
    BRONZE_H = hex_rgb("#E8C478")
    ENGRAVE  = hex_rgb("#3C3022")
    NOTE     = hex_rgb("#F4EDE0")
    INK      = hex_rgb("#262220")
    # 1) Mother's worn crimson stitched cloth pouch (left side, flat on desk)
    g.fill(0, 4, 0, 1, 1, 5, POUCH)
    g.paint_box(0, 4, 0, 0, 1, 5, POUCH_DK)
    g.set(1, 1, 2, POUCH_ST)
    g.set(2, 1, 3, POUCH_ST)
    g.set(3, 1, 4, POUCH_ST)
    g.fill(1, 3, 1, 1, 0, 0, CORD)
    # 2) Elongated arched Ming bronze military waist-token plaque (「宁村所·周」腰牌, center-right)
    g.fill(6, 8, 0, 1, 1, 6, BRONZE, "brass")
    g.set(7, 0, 0, BRONZE, "brass")
    g.set(7, 1, 0, BRONZE_H, "brass")
    g.paint_box(6, 8, 1, 1, 1, 1, BRONZE_H, "brass")
    g.paint_box(6, 8, 1, 1, 6, 6, BRONZE_H, "brass")
    # Engraved vertical seal line on bronze face + red lanyard cord loop
    g.fill(7, 7, 1, 1, 2, 5, ENGRAVE, "brass")
    g.set(7, 0, -1, CORD)
    g.set(6, 0, -1, CORD)
    # 3) Folded Xuan paper letter tucked beside token
    g.fill(4, 10, 0, 0, 7, 9, NOTE)
    g.fill(5, 9, 0, 0, 8, 8, INK)
    export_voxel_rig("pouch.glb", {"pouch": g}, [("root", "pouch", (0, 0, 0), None)], None, {
        "main":  {"name": "M_pouch_cloth", "roughness": 0.80, "emissive": (0.18, 0.10, 0.09)},
        "brass": {"name": "M_pouch_token", "roughness": 0.34, "metallic": 0.62, "emissive": (0.38, 0.28, 0.12)},
    })

    # ---- brush.glb (Ming bamboo calligraphy brush; local origin (0,0,0) = exact ink tip!)
    vs = 0.008
    g = VoxelGrid(vs, (-1.0 * vs, 0.0, -1.0 * vs))
    TIP_INK = hex_rgb("#111318")
    TIP_HR  = hex_rgb("#3D352C")
    FERRULE = hex_rgb("#26221E")
    BAMBOO  = hex_rgb("#9E7A4B")
    BAMBOO_D = hex_rgb("#6E5230")
    g.set(0, 0, 0, TIP_INK, "ink")
    g.fill(0, 1, 1, 2, 0, 1, TIP_INK, "ink")
    g.fill(0, 1, 3, 4, 0, 1, TIP_HR)
    g.fill(0, 1, 5, 6, 0, 1, FERRULE)
    g.fill(0, 1, 7, 23, 0, 1, BAMBOO)
    for ny in (12, 18, 23):
        g.paint_box(0, 1, ny, ny, 0, 1, BAMBOO_D)
    export_voxel_rig("brush.glb", {"brush": g}, [("root", "brush", (0, 0, 0), None)], None, {
        "main": {"name": "M_brush_bamboo", "roughness": 0.72, "emissive": (0.12, 0.09, 0.05)},
        "ink":  {"name": "M_brush_ink", "roughness": 0.18, "metallic": 0.05},
    })

    # ---- bowl.glb (North Tower coarse Ming stoneware hot porridge bowl, ~0.14m diameter)
    vs = 0.014
    g = VoxelGrid(vs, (-5.0 * vs, 0.0, -5.0 * vs))
    BOWL_DK = hex_rgb("#2F2722")
    BOWL_RM = hex_rgb("#5A4A3E")
    PORRIDGE = hex_rgb("#E8D6AE")
    for ix in range(10):
        for iz in range(10):
            d = math.hypot(ix - 4.5, iz - 4.5)
            if d <= 2.9:
                g.set(ix, 0, iz, BOWL_DK)
            if d <= 3.7:
                g.set(ix, 1, iz, BOWL_DK)
            if 2.8 <= d <= 4.3:
                g.set(ix, 2, iz, BOWL_DK)
            if 3.2 <= d <= 4.7:
                g.set(ix, 3, iz, BOWL_DK)
                g.set(ix, 4, iz, BOWL_RM)
            if d <= 3.5:
                g.set(ix, 3, iz, PORRIDGE, "warm")
    export_voxel_rig("bowl.glb", {"bowl": g}, [("root", "bowl", (0, 0, 0), None)], None, {
        "main": {"name": "M_bowl_clay", "roughness": 0.78},
        "warm": {"name": "M_bowl_porridge", "roughness": 0.48, "emissive": (0.36, 0.28, 0.16)},
    })

    # ---- gate_door.glb (Heavy Ming iron-studded city gate leaf hinged at z=0, width 1.04m along +Z, height 1.56m)
    vs = 0.056
    g = VoxelGrid(vs, (-1.0 * vs, 0.0, 0.0))
    G_WOOD = hex_rgb("#2C2119")
    G_DARK = hex_rgb("#1B140F")
    G_IRON = hex_rgb("#2D343E")
    G_STUD = hex_rgb("#8C744A")
    g.fill(0, 1, 0, 27, 0, 18, G_WOOD)
    for pz in (0, 6, 12, 18):
        g.paint_box(0, 1, 0, 27, pz, pz, G_DARK)
    for py in (3, 12, 20, 26):
        g.paint_box(0, 1, py, py, 0, 18, G_IRON, "iron")
    # Classic Ming gate bronze studs grid on outer (+X) & inner (-X) faces
    for py in (7, 16, 23):
        for pz in (3, 7, 11, 15):
            g.set(1, py, pz, G_STUD, "brass")
            g.set(0, py, pz, G_STUD, "brass")
    export_voxel_rig("gate_door.glb", {"gate_door": g}, [("root", "gate_door", (0, 0, 0), None)], None, {
        "main":  {"name": "M_gate_door_wood", "roughness": 0.88},
        "iron":  {"name": "M_gate_door_iron", "roughness": 0.48, "metallic": 0.55},
        "brass": {"name": "M_gate_door_stud", "roughness": 0.36, "metallic": 0.62, "emissive": (0.14, 0.10, 0.04)},
    })

    # ---- gate_cloth.glb (Wind-fluttering 3D red cloth tied to Gate jetty post)
    vs = 0.022
    RED_A = hex_rgb("#BA3228")
    RED_B = hex_rgb("#DE4D3E")
    STCH  = hex_rgb("#E2CBA2")
    seg0 = VoxelGrid(vs, (0.0, -3.0 * vs, -0.5 * vs))
    seg0.fill(0, 4, 0, 5, 0, 0, RED_A, "cloth")
    seg0.paint_box(0, 4, 4, 5, 0, 0, RED_B, "cloth")
    seg0.set(2, 2, 0, STCH, "cloth")
    seg1 = VoxelGrid(vs, (0.0, -2.5 * vs, -0.5 * vs))
    seg1.fill(0, 5, 0, 4, 0, 0, RED_A, "cloth")
    seg1.paint_box(0, 5, 3, 4, 0, 0, RED_B, "cloth")
    seg2 = VoxelGrid(vs, (0.0, -2.0 * vs, -0.5 * vs))
    seg2.fill(0, 4, 1, 3, 0, 0, RED_B, "cloth")
    seg2.set(4, 2, 0, RED_A, "cloth")

    def cloth_anims(nodes):
        ts = [0.0, 0.35, 0.70, 1.05, 1.40]
        return [("flutter", [
            (nodes["seg0"], "rotation", ts, [q(0, -10, -4), q(0, 12, 3), q(0, -6, -2), q(0, 16, 5), q(0, -10, -4)]),
            (nodes["seg1"], "rotation", ts, [q(0, 16, -6), q(0, -18, 4), q(0, 14, -5), q(0, -12, 6), q(0, 16, -6)]),
            (nodes["seg2"], "rotation", ts, [q(0, -22, -8), q(0, 26, 8), q(0, -18, -6), q(0, 20, 4), q(0, -22, -8)]),
        ])]

    export_voxel_rig(
        "gate_cloth.glb",
        {"seg0": seg0, "seg1": seg1, "seg2": seg2},
        [
            ("root", None, (0, 0, 0), None),
            ("seg0", "seg0", (0, 0, 0), "root"),
            ("seg1", "seg1", (5.0 * vs, 0, 0), "seg0"),
            ("seg2", "seg2", (6.0 * vs, 0, 0), "seg1"),
        ],
        cloth_anims,
        {"cloth": {"name": "M_gate_cloth_red", "roughness": 0.76, "emissive": (0.28, 0.06, 0.04)}},
    )

    # ---- latch.glb (Outside arch-blocking iron & dark timber crossbar, bright oxidized iron rim for clear readability)
    vs = 0.040
    g = VoxelGrid(vs, (-6.0 * vs, 0.0, -0.5 * vs))
    TIMBER  = hex_rgb("#463628")
    IRON_B  = hex_rgb("#6E7E90")
    IRON_HI = hex_rgb("#9EB0C4")
    g.fill(0, 11, 8, 9, 0, 0, TIMBER)            # wooden blocking beam
    g.fill(0, 11, 10, 10, 0, 0, IRON_HI, "iron") # bright iron top plate readable inside arch
    g.fill(0, 0, 0, 10, 0, 0, TIMBER)            # left post
    g.fill(11, 11, 0, 10, 0, 0, TIMBER)          # right post
    g.set(0, 5, 0, IRON_HI, "iron")
    g.set(11, 5, 0, IRON_HI, "iron")
    g.fill(5, 6, 11, 22, 0, 0, IRON_B, "iron")   # vertical link rod up to cart axle
    g.set(5, 14, 0, IRON_HI, "iron")
    g.set(6, 18, 0, IRON_HI, "iron")
    export_voxel_rig("latch.glb", {"latch": g}, [("root", "latch", (0, 0, 0), None)], None, {
        "main": {"name": "M_latch_wood", "roughness": 0.84, "emissive": (0.05, 0.04, 0.03)},
        "iron": {"name": "M_latch_iron", "roughness": 0.40, "metallic": 0.58, "emissive": (0.14, 0.16, 0.20)},
    })

    # ---- grass.glb (Lush multi-tiered woodland stealth bush & wild reed clump, ~0.72 m wide x 0.47 m tall!)
    vs = 0.026
    g = VoxelGrid(vs, (-14.0 * vs, 0.0, -7.5 * vs))
    G_BASE = hex_rgb("#1E382C")
    G_MID  = hex_rgb("#34634C")
    G_LEAF = hex_rgb("#548F70")
    G_TIP  = hex_rgb("#8BC4A6")
    # Dense low mossy bush bed so hiding patches look solid and unmistakably conceal crouching Xiaoman
    g.fill(6, 21, 0, 2, 4, 10, G_BASE)
    g.fill(8, 19, 3, 4, 5, 9, G_MID)
    for bx_ in range(5, 23, 2):
        for bz_ in (3, 11):
            g.fill(bx_, bx_ + 1, 0, 2, bz_, bz_, G_BASE)
    # 15 radiating dense tall arched blades & fern fronds (heights 11..18 voxels = 0.29..0.47 m)
    tufts = [
        (4,  6, 12, -1,  0), (7,  8, 15, -1,  1), (10, 5, 16, -1, -1),
        (13, 7, 18,  0,  0), (16, 6, 17,  1, -1), (19, 8, 15,  1,  1),
        (22, 6, 12,  1,  0), (8,  4, 13, -1, -1), (12, 9, 15,  0,  1),
        (15, 4, 14,  0, -1), (18, 9, 14,  1,  1), (6,  9, 11, -1,  1),
        (21, 4, 11,  1, -1), (11, 7, 17,  0,  1), (15, 8, 16,  1,  0),
    ]
    for cx_, cz_, bh, lean_x, lean_z in tufts:
        # Broad leafy base rosette
        g.fill(cx_ - 1, cx_ + 1, 0, 3, cz_ - 1, cz_ + 1, G_BASE)
        g.fill(cx_, cx_ + (1 if lean_x >= 0 else 0), 3, 5, cz_, cz_, G_MID)
        # Curving arched main reed/fern blade (2-voxel thick lower stem tapering to bright moonlit tip)
        for y in range(4, bh):
            frac = (y - 3) / max(1, bh - 3)
            shift = 0 if frac < 0.35 else (1 if frac < 0.72 else 2)
            bx = cx_ + lean_x * shift
            bz = cz_ + lean_z * (1 if frac >= 0.55 else 0)
            col = G_TIP if y >= bh - 2 else (G_LEAF if y >= bh - 5 else G_MID)
            g.set(bx, y, bz, col)
            if y < bh - 3:
                g.set(bx - lean_x if lean_x != 0 else bx + 1, y, bz, G_LEAF if y >= bh - 5 else G_MID)
        # Secondary fanning side frond for fuller silhouette
        side_h = max(6, bh - 4)
        for y in range(2, side_h):
            sx = cx_ - lean_x * (1 if y >= 4 else 0) + (1 if lean_x == 0 and y >= 4 else 0)
            sz = cz_ + (1 if y >= side_h - 2 else 0)
            g.set(sx, y, sz, G_TIP if y >= side_h - 1 else G_LEAF)
    export_voxel_rig("grass.glb", {"grass": g}, [("root", "grass", (0, 0, 0), None)], None, {
        "main": {"name": "M_forest_grass", "roughness": 0.84, "emissive": (0.07, 0.13, 0.10)},
    })

    # ---- twig.glb (Readable bleached forest snapping twigs cluster on trail)
    vs = 0.024
    g = VoxelGrid(vs, (-7.0 * vs, 0.0, -5.0 * vs))
    TW_DK = hex_rgb("#745B40")
    TW    = hex_rgb("#A68764")
    TW_HI = hex_rgb("#D2B790")
    # Branch A (diagonal criss-cross with Y-fork)
    for k in range(12):
        g.set(k + 1, 0, (k // 2) + 2, TW if k % 2 == 0 else TW_HI)
        if k in (4, 5, 6):
            g.set(k + 1, 1, (k // 2) + 2, TW_HI)
    for k in range(4):
        g.set(8 + k, 1 if k >= 2 else 0, 5 - k, TW_HI)
    # Branch B (crossing opposite angle)
    for k in range(10):
        g.set(k + 2, 1 if k in (4, 5) else 0, 8 - (k // 2), TW_DK if k < 3 else TW_HI)
    export_voxel_rig("twig.glb", {"twig": g}, [("root", "twig", (0, 0, 0), None)], None, {
        "main": {"name": "M_forest_twig", "roughness": 0.82, "emissive": (0.15, 0.12, 0.08)},
    })

    # ---- bough.glb (Fine 2.8cm Ming pine bough anchored at trunk pivot (0,0,0), extending +X ~1.18m!)
    vs = 0.028
    g = VoxelGrid(vs, (0.0, -2.0 * vs, -2.0 * vs))
    BARK_D = hex_rgb("#2C2119")
    BARK_H = hex_rgb("#4A382B")
    PINE_D = hex_rgb("#1E362D")
    PINE_M = hex_rgb("#2F5243")
    PINE_H = hex_rgb("#527C69")
    # Tapering gnarled pine branch growing outward from trunk (x=0 -> 40)
    for x in range(0, 41):
        drop = int(round((x / 40.0) ** 1.45 * 4.0))
        y_b = 5 - drop
        thick = 1 if x < 18 else 0
        g.fill(x, x, y_b, y_b + thick, 1, 1 + thick, BARK_D)
        g.set(x, y_b + thick, 2 if thick else 1, BARK_H)
    # 4 natural layered pine-needle spray clusters hanging along branch
    sprays = [
        (6, 15, 3, 4),
        (14, 24, 2, 5),
        (23, 33, 1, 5),
        (31, 41, 0, 4),
    ]
    for sx0, sx1, base_y, depth_drop in sprays:
        mid = (sx0 + sx1) * 0.5
        half = max(1.0, (sx1 - sx0) * 0.5)
        for bx in range(sx0, sx1 + 1):
            t = 1.0 - abs(bx - mid) / (half + 0.5)
            h_spray = max(2, int(round(depth_drop * (0.55 + 0.45 * t))))
            for dy in range(h_spray):
                yy = base_y + 2 - dy
                col = PINE_H if dy == h_spray - 1 else (PINE_M if dy >= h_spray - 2 else PINE_D)
                g.set(bx, yy, 2, col)
                if dy < h_spray - 1:
                    g.set(bx, yy, 1, PINE_D)
                    if t > 0.35:
                        g.set(bx, yy, 3, PINE_M if dy >= h_spray - 2 else PINE_D)
    export_voxel_rig("bough.glb", {"bough": g}, [("root", "bough", (0, 0, 0), None)], None, {
        "main": {"name": "M_forest_bough", "roughness": 0.88, "emissive": (0.04, 0.07, 0.06)},
    })

    # ---- sky_backdrop.glb (Pure wraparound midnight sky dome + 2 layered mountain ridges; distant North Tower decoupled!)
    w, h = 512, 256
    px = bytearray(w * h * 4)
    for py in range(h):
        v = py / (h - 1)  # 0=top sky, 1=bottom horizon
        base_r = 6 + 18 * (v ** 1.7)
        base_g = 10 + 24 * (v ** 1.55)
        base_b = 18 + 34 * (v ** 1.4)
        for px_i in range(w):
            u = px_i / (w - 1)
            r, g_, b = base_r, base_g, base_b
            # Subtle cold night starfield in upper sky
            if v < 0.62:
                sh = ((px_i * 374761393 + py * 668265263) ^ ((px_i * 19) * 1442695041)) & 0xFFFF
                if sh > 65470:
                    st = (1.0 - v / 0.62) * (0.45 + 0.55 * ((sh & 63) / 63.0))
                    r += 115 * st
                    g_ += 130 * st
                    b += 155 * st
            # High wisps of cold nocturnal clouds
            cloud = math.sin(u * 14.0 + v * 5.0) * math.cos(u * 23.0 - v * 9.0)
            if 0.12 < v < 0.72 and cloud > 0.35:
                cw = (cloud - 0.35) * 0.45 * math.sin((v - 0.12) / 0.60 * math.pi)
                r += 18 * cw
                g_ += 24 * cw
                b += 34 * cw
            # Crisp cold moon + soft atmospheric halo around (0.68, 0.24)
            md = math.hypot((u - 0.68) * 2.4, (v - 0.24))
            if md < 0.040:
                r, g_, b = 212, 224, 240
            elif md < 0.26:
                glow = max(0.0, 1.0 - md / 0.26) ** 2.3
                r += 46 * glow
                g_ += 60 * glow
                b += 80 * glow
            # Horizon silver-blue mist band
            if v > 0.70:
                hm = ((v - 0.70) / 0.30) ** 1.3
                r += 14 * hm
                g_ += 18 * hm
                b += 24 * hm
            o = (py * w + px_i) * 4
            px[o] = clamp_u8(r)
            px[o + 1] = clamp_u8(g_)
            px[o + 2] = clamp_u8(b)
            px[o + 3] = 255
    sky_png = encode_png_rgba(w, h, px)
    glb = GlbBuilder(generator="tools/build-xiaoman-props.py")
    samp = glb.add_sampler(mag=9729, min_f=9729, wrap_s=33071, wrap_t=33071)
    tex = glb.add_png_texture(sky_png, samp, name="sky_night")
    mat_sky = glb.add_material("M_sky_night", base_color=(1, 1, 1, 1), metallic=0.0, roughness=1.0,
                               base_tex=tex, emissive_tex=tex, emissive_factor=(0.94, 0.96, 1.0))
    mat_ridge_far = glb.add_material("M_sky_ridge_far", base_color=(0.035, 0.050, 0.082, 1.0), metallic=0.0, roughness=1.0,
                                     emissive_factor=(0.018, 0.026, 0.044))
    mat_ridge_mid = glb.add_material("M_sky_ridge_mid", base_color=(0.022, 0.032, 0.054, 1.0), metallic=0.0, roughness=1.0,
                                     emissive_factor=(0.012, 0.018, 0.030))
    mat_tower_sil = glb.add_material("M_sky_tower_sil", base_color=(0.035, 0.042, 0.058, 1.0), metallic=0.0, roughness=0.95,
                                     emissive_factor=(0.015, 0.020, 0.028))
    mat_beacon = glb.add_material("M_sky_beacon", base_color=(1.0, 0.86, 0.56, 1.0), metallic=0.0, roughness=0.3,
                                  emissive_factor=(1.0, 0.82, 0.44))

    # 1. Curved wraparound midnight sky cylinder-dome (radius=22m, azimuth -130..+130 deg around -Z)
    segs_u, segs_v = 28, 10
    radius = 22.0
    sky_pos, sky_nrm, sky_uv, sky_tng, sky_idx = [], [], [], [], []
    for iv in range(segs_v + 1):
        vf = iv / segs_v  # 0=top, 1=bottom
        y_val = 14.5 - vf * 19.0
        # Gently curve top inward like a dome cap
        r_ring = radius * (1.0 - 0.18 * ((1.0 - vf) ** 2))
        for iu in range(segs_u + 1):
            uf = iu / segs_u
            az = math.radians(-130.0 + uf * 260.0)
            sx = math.sin(az) * r_ring
            sz = -math.cos(az) * r_ring
            nx, nz = -math.sin(az), math.cos(az)
            sky_pos.extend((sx, y_val, sz))
            sky_nrm.extend((nx, 0.0, nz))
            sky_uv.extend((uf, vf))
            sky_tng.extend((math.cos(az), 0.0, math.sin(az), 1.0))
    for iv in range(segs_v):
        for iu in range(segs_u):
            a = iv * (segs_u + 1) + iu
            b_ = a + 1
            c = a + (segs_u + 1)
            d = c + 1
            # Inward-facing CCW (viewed from origin looking toward -Z)
            sky_idx.extend((a, c, b_, b_, c, d))
    sky_prim = {"positions": sky_pos, "normals": sky_nrm, "uvs": sky_uv, "tangents": sky_tng, "indices": sky_idx}

    def build_ridge_ribbon(r_dist: float, y_base: float, amp1: float, amp2: float, phase: float, segs: int = 36):
        pos, nrm, uv, tng, idx = [], [], [], [], []
        for i in range(segs + 1):
            uf = i / segs
            az = math.radians(-118.0 + uf * 236.0)
            sx = math.sin(az) * r_dist
            sz = -math.cos(az) * r_dist
            nx, nz = -math.sin(az), math.cos(az)
            crest = y_base + amp1 * (0.5 + 0.5 * math.sin(uf * 6.4 + phase)) + amp2 * math.sin(uf * 15.2 - phase * 1.3)
            # Bottom vertex & crest vertex
            pos.extend((sx, -4.2, sz, sx, crest, sz))
            nrm.extend((nx, 0.0, nz, nx, 0.0, nz))
            uv.extend((uf, 1.0, uf, 0.0))
            tng.extend((math.cos(az), 0.0, math.sin(az), 1.0, math.cos(az), 0.0, math.sin(az), 1.0))
        for i in range(segs):
            b0 = i * 2
            t0 = b0 + 1
            b1 = b0 + 2
            t1 = b0 + 3
            idx.extend((t0, b0, t1, t1, b0, b1))
        return {"positions": pos, "normals": nrm, "uvs": uv, "tangents": tng, "indices": idx}

    ridge_far = build_ridge_ribbon(17.5, 0.95, 1.45, 0.48, 0.4)
    ridge_mid = build_ridge_ribbon(13.2, 0.10, 0.88, 0.30, 1.9)

    def make_solid_box(pmin, pmax):
        x0, y0, z0 = pmin
        x1, y1, z1 = pmax
        faces = [
            ((1, 0, 0),  [(x1, y0, z1), (x1, y0, z0), (x1, y1, z0), (x1, y1, z1)], (0, 0, -1, 1)),
            ((-1, 0, 0), [(x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0)], (0, 0, 1, 1)),
            ((0, 1, 0),  [(x0, y1, z1), (x1, y1, z1), (x1, y1, z0), (x0, y1, z0)], (1, 0, 0, 1)),
            ((0, -1, 0), [(x0, y0, z0), (x1, y0, z0), (x1, y0, z1), (x0, y0, z1)], (1, 0, 0, 1)),
            ((0, 0, 1),  [(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], (1, 0, 0, 1)),
            ((0, 0, -1), [(x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0)], (-1, 0, 0, 1)),
        ]
        pos, nrm, uv, tng, idx = [], [], [], [], []
        for fn, cs, tg in faces:
            base = len(pos) // 3
            for c in cs:
                pos.extend(c)
                nrm.extend(fn)
                uv.extend((0.5, 0.5))
                tng.extend(tg)
            idx.extend((base, base + 1, base + 2, base, base + 2, base + 3))
        return {"positions": pos, "normals": nrm, "uvs": uv, "tangents": tng, "indices": idx}

    mesh_sky = glb.add_mesh("sky_dome", [
        (sky_prim, mat_sky),
        (ridge_far, mat_ridge_far),
        (ridge_mid, mat_ridge_mid),
    ])
    glb.add_node("sky", mesh=mesh_sky)
    total_sky_tris = (len(sky_idx) + len(ridge_far["indices"]) + len(ridge_mid["indices"])) // 3
    nb = glb.save(os.path.join(OUT_DIR, "sky_backdrop.glb"))
    print(f"[prop3d] sky_backdrop.glb {nb:6d}B  {total_sky_tris:4d} tris  mats=3 anims=0")

    # ---- distant_tower.glb (Decoupled distant Ming North Tower silhouette + warm glowing beacon; hidden inside tower room!)
    dt_glb = GlbBuilder(generator="tools/build-xiaoman-props.py")
    dt_sil = dt_glb.add_material("M_dt_tower_sil", base_color=(0.06, 0.08, 0.11, 1.0), metallic=0.0, roughness=0.92,
                                 emissive_factor=(0.032, 0.044, 0.062))
    dt_eave = dt_glb.add_material("M_dt_tower_eave", base_color=(0.09, 0.11, 0.15, 1.0), metallic=0.0, roughness=0.88,
                                  emissive_factor=(0.045, 0.058, 0.080))
    dt_halo = dt_glb.add_material("M_dt_beacon_halo", base_color=(1.0, 0.78, 0.42, 1.0), metallic=0.0, roughness=0.4,
                                  emissive_factor=(0.90, 0.62, 0.24))
    dt_core = dt_glb.add_material("M_dt_beacon_core", base_color=(1.0, 0.94, 0.72, 1.0), metallic=0.0, roughness=0.2,
                                  emissive_factor=(1.0, 0.90, 0.56))
    dt_mesh = dt_glb.add_mesh("distant_tower", [
        (make_solid_box((-0.52, -0.40, -0.52), (0.52, 0.45, 0.52)), dt_sil),     # hill rock base
        (make_solid_box((-0.34, 0.45, -0.34), (0.34, 2.55, 0.34)), dt_sil),      # lower watchtower shaft
        (make_solid_box((-0.54, 2.48, -0.54), (0.54, 2.68, 0.54)), dt_eave),     # lower Ming eave
        (make_solid_box((-0.26, 2.68, -0.26), (0.26, 3.35, 0.26)), dt_sil),      # upper lantern pavilion
        (make_solid_box((-0.46, 3.30, -0.46), (0.46, 3.52, 0.46)), dt_eave),     # upper Ming eave
        (make_solid_box((-0.24, 3.52, -0.24), (0.24, 3.74, 0.24)), dt_eave),     # hipped roof crest
        (make_solid_box((-0.18, 2.74, 0.25), (0.18, 3.22, 0.32)), dt_halo),      # warm window frame glow
        (make_solid_box((-0.11, 2.82, 0.28), (0.11, 3.14, 0.36)), dt_core),      # bright west-window beacon
    ])
    dt_glb.add_node("distant_tower", mesh=dt_mesh)
    nb_dt = dt_glb.save(os.path.join(OUT_DIR, "distant_tower.glb"))
    print(f"[prop3d] distant_tower.glb {nb_dt:5d}B    96 tris  mats=4 anims=0")

    # ---- vfx_orb.glb (Lightweight 3D luminous octahedron for depth-tested aim dots, motes, steam & cold breath)
    def build_vfx_primitives():
        # 1. vfx_orb.glb
        g_orb = GlbBuilder(generator="tools/build-xiaoman-props.py")
        m_orb = g_orb.add_material("M_vfx_orb", base_color=(1.0, 0.94, 0.78, 1.0), metallic=0.0, roughness=0.4,
                                   emissive_factor=(1.0, 0.92, 0.72))
        r = 0.024
        pts = [(0, r, 0), (r, 0, 0), (0, 0, r), (-r, 0, 0), (0, 0, -r), (0, -r, 0)]
        tris_o = [(0, 2, 1), (0, 3, 2), (0, 4, 3), (0, 1, 4), (5, 1, 2), (5, 2, 3), (5, 3, 4), (5, 4, 1)]
        pos, nrm, uv, tng, idx = [], [], [], [], []
        for a, b_, c in tris_o:
            pa, pb, pc = pts[a], pts[b_], pts[c]
            e1 = (pb[0] - pa[0], pb[1] - pa[1], pb[2] - pa[2])
            e2 = (pc[0] - pa[0], pc[1] - pa[1], pc[2] - pa[2])
            nx = e1[1] * e2[2] - e1[2] * e2[1]
            ny = e1[2] * e2[0] - e1[0] * e2[2]
            nz = e1[0] * e2[1] - e1[1] * e2[0]
            ln = max(1e-8, math.sqrt(nx * nx + ny * ny + nz * nz))
            base = len(pos) // 3
            for p_ in (pa, pb, pc):
                pos.extend(p_)
                nrm.extend((nx / ln, ny / ln, nz / ln))
                uv.extend((0.5, 0.5))
                tng.extend((1.0, 0.0, 0.0, 1.0))
            idx.extend((base, base + 1, base + 2))
        mesh_o = g_orb.add_mesh("vfx_orb", [({"positions": pos, "normals": nrm, "uvs": uv, "tangents": tng, "indices": idx}, m_orb)])
        g_orb.add_node("root", mesh=mesh_o)
        nb_o = g_orb.save(os.path.join(OUT_DIR, "vfx_orb.glb"))
        print(f"[prop3d] vfx_orb.glb     {nb_o:6d}B     8 tris  mats=1 anims=0")

        # 2. vfx_ring.glb (Unit-radius thin horizontal 3D ring for depth-tested aim reticle & echo shockwaves)
        g_ring = GlbBuilder(generator="tools/build-xiaoman-props.py")
        m_ring = g_ring.add_material("M_vfx_ring", base_color=(0.98, 0.92, 0.76, 1.0), metallic=0.0, roughness=0.4,
                                     emissive_factor=(0.95, 0.88, 0.70))
        segs = 28
        rin, rout = 0.88, 1.00
        rpos, rnrm, ruv, rtng, ridx = [], [], [], [], []
        for i in range(segs):
            a0 = 2.0 * math.pi * i / segs
            a1 = 2.0 * math.pi * ((i + 1) % segs) / segs
            c0, s0 = math.cos(a0), math.sin(a0)
            c1, s1 = math.cos(a1), math.sin(a1)
            base = len(rpos) // 3
            for px_, pz_ in ((c0 * rin, s0 * rin), (c0 * rout, s0 * rout), (c1 * rout, s1 * rout), (c1 * rin, s1 * rin)):
                rpos.extend((px_, 0.012, pz_))
                rnrm.extend((0.0, 1.0, 0.0))
                ruv.extend((0.5, 0.5))
                rtng.extend((1.0, 0.0, 0.0, 1.0))
            ridx.extend((base, base + 2, base + 1, base, base + 3, base + 2))
        mesh_r = g_ring.add_mesh("vfx_ring", [({"positions": rpos, "normals": rnrm, "uvs": ruv, "tangents": rtng, "indices": ridx}, m_ring)])
        g_ring.add_node("root", mesh=mesh_r)
        nb_r = g_ring.save(os.path.join(OUT_DIR, "vfx_ring.glb"))
        print(f"[prop3d] vfx_ring.glb    {nb_r:6d}B  {len(ridx)//3:4d} tris  mats=1 anims=0")

        # 3. vfx_shard.glb (3D tumbling shard for bottle shatter & snapped twigs)
        g_sh = GlbBuilder(generator="tools/build-xiaoman-props.py")
        m_sh = g_sh.add_material("M_vfx_shard", base_color=(0.82, 0.70, 0.54, 1.0), metallic=0.0, roughness=0.72,
                                 emissive_factor=(0.24, 0.19, 0.14))
        sh_prim = make_solid_box((-0.016, -0.009, -0.012), (0.016, 0.009, 0.012))
        mesh_s = g_sh.add_mesh("vfx_shard", [(sh_prim, m_sh)])
        g_sh.add_node("root", mesh=mesh_s)
        nb_s = g_sh.save(os.path.join(OUT_DIR, "vfx_shard.glb"))
        print(f"[prop3d] vfx_shard.glb   {nb_s:6d}B    12 tris  mats=1 anims=0")

    build_vfx_primitives()


def main():
    build_scavenger()
    build_dog()
    build_guard()
    build_cart()
    build_simple_props()


if __name__ == "__main__":
    main()
