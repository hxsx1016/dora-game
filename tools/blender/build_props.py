#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build all 33 stylized Ming-era low-poly PBR weapons, narrative relics,
interactive mechanisms, museum exhibits, and 3D VFX primitives for 《向西守望》
(assets/models3d/props/*.glb).

Run via:
    /home/lvziw/.local/bin/blender -b --factory-startup --python tools/blender/build_props.py
"""

import math
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ROOT_DIR = os.path.dirname(os.path.dirname(SCRIPT_DIR))
OUT_DIR = os.path.join(ROOT_DIR, "assets", "models3d", "props")
sys.path.insert(0, SCRIPT_DIR)

import bpy
from mathutils import Euler, Vector
import common_pbr as cp


# ===================================================================== Shared Ming Bird-Gun Builder

def _build_ming_musket_base(sb: cp.SculptBuilder, mat_wood: int, mat_iron: int, mat_brass: int, mat_cord: int, mat_ember: int):
    """Sculpt authentic 1.32 m Ming matchlock bird-gun (明式鸟铳).
    Origin (0,0,0) = right-hand trigger grip; barrel points along Blender -Y (glTF +Z) to y = -0.98 m;
    curved wooden cheek-butt extends to y = +0.34 m (total length = 1.32 m exact!)."""
    # Curved Ming walnut/hardwood stock (butt -> grip -> full fore-end channel)
    stock_pts = [
        (0.0, 0.34, -0.075),   # curved Ming butt-heel (authentic slender cheek stock, NOT modern rifle stock!)
        (0.0, 0.16, -0.030),
        (0.0, 0.00, 0.000),    # grip origin
        (0.0, -0.18, 0.015),
        (0.0, -0.52, 0.020),
        (0.0, -0.84, 0.022),   # fore-end tip
    ]
    # Tapered rectangular/oval wooden stock body
    sb.add_beveled_box((0.0, 0.22, -0.052), (0.034, 0.25, 0.068), bevel=0.008, rot_euler=(-0.22, 0, 0), mat_idx=mat_wood, smooth=True)
    sb.add_beveled_box((0.0, 0.01, -0.006), (0.032, 0.22, 0.044), bevel=0.007, rot_euler=(-0.10, 0, 0), mat_idx=mat_wood, smooth=True)
    sb.add_beveled_box((0.0, -0.46, 0.016), (0.030, 0.76, 0.034), bevel=0.006, mat_idx=mat_wood, smooth=True)

    # Forged blackened-iron octagonal-to-round long barrel (y = -0.04 to -0.98 m!)
    barrel_prof = [
        (0.020, 0.00), (0.019, 0.18), (0.016, 0.48), (0.014, 0.84),
        (0.015, 0.90), (0.021, 0.93), (0.016, 0.94),  # flared Ming bird-gun trumpet muzzle!
    ]
    sb.add_lathe(
        barrel_prof, segs=10, center=(0.0, -0.04, 0.044),
        rot_euler=(math.radians(90.0), 0.0, 0.0), mat_idx=mat_iron, smooth=False,
    )
    # Dark bore recess at muzzle face
    sb.add_lathe(
        [(0.009, 0.935), (0.009, 0.942)], segs=8, center=(0.0, -0.04, 0.044),
        rot_euler=(math.radians(90.0), 0.0, 0.0), mat_idx=mat_iron,
    )
    # 3 hammered brass barrel bands securing barrel to wooden fore-end
    for by in (-0.22, -0.52, -0.78):
        sb.add_beveled_box((0.0, by, 0.032), (0.036, 0.024, 0.056), bevel=0.003, mat_idx=mat_brass, smooth=True)

    # Rear iron sight & front brass bead sight
    sb.add_beveled_box((0.0, -0.10, 0.068), (0.012, 0.020, 0.014), bevel=0.002, mat_idx=mat_iron)
    sb.add_ellipsoid((0.0, -0.94, 0.066), (0.005, 0.006, 0.007), u_segs=6, v_segs=4, mat_idx=mat_brass)

    # Authentic Ming matchlock side-plate, flash pan, trigger lever & curved S-serpentine (火绳龙头)!
    sb.add_beveled_box((-0.020, -0.08, 0.022), (0.008, 0.14, 0.032), bevel=0.002, mat_idx=mat_brass)
    sb.add_beveled_box((-0.026, -0.12, 0.042), (0.014, 0.026, 0.012), bevel=0.002, mat_idx=mat_iron)  # flash pan
    # S-curved serpentine holding smoldering slow-match cord!
    sb.add_tube(
        [(-0.025, -0.04, 0.026), (-0.028, -0.055, 0.062), (-0.028, -0.095, 0.072), (-0.026, -0.118, 0.055)],
        0.0045, segs=6, mat_idx=mat_iron,
    )
    # Coiled slow-match hemp cord + faint warm glowing tip
    sb.add_tube(
        [(-0.030, -0.122, 0.052), (-0.034, -0.08, 0.086), (-0.024, 0.04, 0.024), (-0.020, 0.14, -0.02)],
        0.0035, segs=6, mat_idx=mat_cord,
    )
    sb.add_ellipsoid((-0.030, -0.125, 0.051), (0.006, 0.006, 0.006), u_segs=6, v_segs=4, mat_idx=mat_ember)

    # Simple curved Ming iron trigger bar (no modern trigger guard box!)
    sb.add_tube([(0.0, -0.01, -0.015), (0.0, 0.015, -0.048), (0.0, 0.045, -0.055)], 0.0042, segs=6, mat_idx=mat_iron)
    # Wooden cleaning ramrod tucked neatly under fore-end
    sb.add_limb((0.0, -0.24, -0.005), (0.0, -0.92, 0.006), 0.0055, 0.0050, rings=3, segs=8, mat_idx=mat_wood)


# ===================================================================== 1-4. WEAPONS

def build_musket_standard():
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_mk_wood", "#634128", "#382213", roughness=0.64, size=128, seed=1001),
        cp.make_metal_material("M_mk_iron", "#3C424A", "#7A8490", metallic=0.86, roughness=0.38, seed=1003),
        cp.make_metal_material("M_mk_brass", "#BA9048", "#E6BE70", metallic=0.82, roughness=0.34, seed=1005),
        cp.make_solid_material("M_mk_cord", "#9E845A", roughness=0.88),
        cp.make_solid_material("M_mk_ember", "#FF7830", roughness=0.4, emission_hex="#FF6A20", emission_strength=2.2),
    ]
    sb = cp.SculptBuilder("MusketStandard", mats)
    _build_ming_musket_base(sb, 0, 1, 2, 3, 4)
    obj = sb.build_object()
    cp.add_world_socket(obj, "muzzle_socket", (0.0, -0.985, 0.044))
    return cp.export_glb(os.path.join(OUT_DIR, "musket_standard.glb")), os.path.join(OUT_DIR, "musket_standard.glb")


def build_musket_lantern():
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_ml_wood", "#634128", "#382213", roughness=0.64, size=128, seed=1011),
        cp.make_metal_material("M_ml_iron", "#3C424A", "#7A8490", metallic=0.86, roughness=0.38, seed=1013),
        cp.make_metal_material("M_ml_copper", "#C88246", "#F0B472", metallic=0.82, roughness=0.32, seed=1015),
        cp.make_solid_material("M_ml_cord", "#9E845A", roughness=0.88),
        cp.make_solid_material("M_ml_ember", "#FF7830", roughness=0.4, emission_hex="#FF6A20", emission_strength=2.2),
        cp.make_solid_material("M_ml_glow", "#FFE2A0", roughness=0.35, emission_hex="#FFB84A", emission_strength=3.2),
    ]
    sb = cp.SculptBuilder("MusketLantern", mats)
    _build_ming_musket_base(sb, 0, 1, 2, 3, 4)
    # Slung warm hammered-copper hooded wayfinder lamp mounted beneath fore-end (-0.64 m)!
    sb.add_beveled_box((0.0, -0.64, -0.010), (0.032, 0.042, 0.038), bevel=0.004, mat_idx=2)
    sb.add_lathe(
        [(0.032, -0.105), (0.044, -0.095), (0.048, -0.042), (0.056, -0.032), (0.028, -0.012)],
        segs=12, center=(0.0, -0.64, 0.0), mat_idx=2,
    )
    # Warm lantern oil-paper glowing cylinder inside copper cage ribs
    sb.add_lathe([(0.036, -0.092), (0.038, -0.044)], segs=12, center=(0.0, -0.64, 0.0), mat_idx=5)
    for k in range(4):
        a = math.tau * k / 4.0 + math.pi * 0.25
        sb.add_limb((math.cos(a) * 0.042, -0.64 + math.sin(a) * 0.042, -0.095),
                    (math.cos(a) * 0.046, -0.64 + math.sin(a) * 0.046, -0.032), 0.004, 0.004, rings=2, segs=6, mat_idx=2)
    obj = sb.build_object()
    cp.add_world_socket(obj, "muzzle_socket", (0.0, -0.985, 0.044))
    return cp.export_glb(os.path.join(OUT_DIR, "musket_lantern.glb")), os.path.join(OUT_DIR, "musket_lantern.glb")


def build_musket_echo():
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_me_wood", "#5D3D26", "#352012", roughness=0.64, size=128, seed=1021),
        cp.make_metal_material("M_me_iron", "#3C424A", "#7A8490", metallic=0.86, roughness=0.38, seed=1023),
        cp.make_metal_material("M_me_bronze", "#C49C4E", "#EED082", metallic=0.84, roughness=0.30, seed=1025),
        cp.make_solid_material("M_me_cord", "#9E845A", roughness=0.88),
        cp.make_solid_material("M_me_ember", "#FF7830", roughness=0.4, emission_hex="#FF6A20", emission_strength=2.2),
        cp.make_fabric_material("M_me_tassel", "#9E2B22", "#621A15", size=128, seed=1027),
    ]
    sb = cp.SculptBuilder("MusketEcho", mats)
    _build_ming_musket_base(sb, 0, 1, 2, 3, 4)
    # Cast-bronze echo bell slung beneath barrel fore-end + dark-red knot tassel!
    sb.add_tube([(0.0, -0.62, 0.010), (0.0, -0.62, -0.028)], 0.005, segs=6, mat_idx=5)
    sb.add_lathe(
        [(0.040, -0.095), (0.036, -0.082), (0.025, -0.046), (0.016, -0.030), (0.008, -0.024)],
        segs=14, center=(0.0, -0.62, 0.0), mat_idx=2,
    )
    sb.add_ellipsoid((0.0, -0.62, -0.096), (0.009, 0.009, 0.009), u_segs=8, v_segs=5, mat_idx=2)
    sb.add_tube([(0.0, -0.62, -0.098), (0.0, -0.60, -0.145), (0.0, -0.58, -0.185)], [0.007, 0.011, 0.006], segs=6, mat_idx=5)
    obj = sb.build_object()
    cp.add_world_socket(obj, "muzzle_socket", (0.0, -0.985, 0.044))
    return cp.export_glb(os.path.join(OUT_DIR, "musket_echo.glb")), os.path.join(OUT_DIR, "musket_echo.glb")


def build_time_shuttler():
    """Antique Ming bronze & rosewood directional compass (古铜辨西罗盘, dia 0.16 m)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_ts_wood", "#583422", "#311B11", roughness=0.52, size=128, seed=1031),
        cp.make_metal_material("M_ts_bronze", "#BA9048", "#E6C274", metallic=0.84, roughness=0.32, seed=1033),
        cp.make_compass_dial_material("M_ts_dial", size=256),
        cp.make_solid_material("M_ts_needle_w", "#B82F25", metallic=0.4, roughness=0.35),
        cp.make_solid_material("M_ts_needle_e", "#2A3038", metallic=0.8, roughness=0.30),
        cp.make_solid_material("M_ts_glass", "#EEF8FF", metallic=0.04, roughness=0.04, alpha=0.08),
    ]
    sb = cp.SculptBuilder("TimeShuttler", mats)
    # Turned lacquered hardwood Ming compass housing resting cleanly at Z=0
    sb.add_lathe([(0.068, 0.0), (0.078, 0.008), (0.080, 0.024), (0.072, 0.032)], segs=24, mat_idx=0)
    # Engraved cast-bronze rim bezel
    sb.add_lathe([(0.062, 0.028), (0.075, 0.030), (0.075, 0.038), (0.060, 0.038)], segs=24, mat_idx=1)
    # Calibrated Ming 24-azimuth circular dial plate with exact radial planar UV!
    sb.add_planar_disc_patch((0.0, 0.0, 0.032), 0.062, rot_euler=(0.0, 0.0, 0.0), thickness=0.004, segs=24, mat_idx=2)
    # Poised Ming magnetic needle pointing West (-X vermilion tip, +X blackened-iron tail)
    sb.add_limb((0.0, 0.0, 0.038), (-0.048, 0.0, 0.038), 0.0055, 0.0015, rings=3, segs=6, flatten=(1.0, 0.45), mat_idx=3)
    sb.add_limb((0.0, 0.0, 0.038), (0.044, 0.0, 0.038), 0.0055, 0.0015, rings=3, segs=6, flatten=(1.0, 0.45), mat_idx=4)
    sb.add_ellipsoid((0.0, 0.0, 0.039), (0.007, 0.007, 0.006), u_segs=8, v_segs=5, mat_idx=1)
    # Bronze carrying bail ring at top edge (+Y)
    bail_pts = [(math.cos(a) * 0.022, 0.088 + math.sin(a) * 0.022, 0.018) for a in [math.tau * k / 12 for k in range(13)]]
    sb.add_tube(bail_pts, 0.004, segs=6, mat_idx=1)
    # Subtle crystal lens dome
    sb.add_lathe([(0.060, 0.037), (0.044, 0.043), (0.015, 0.046)], segs=18, mat_idx=5, cap_bot=False)
    sb.build_object()
    p = os.path.join(OUT_DIR, "time_shuttler.glb")
    return cp.export_glb(p), p


# ===================================================================== 5-12. NARRATIVE CORE PROPS

def build_cart_red_cloth():
    """HERO NARRATIVE PROP: 1.8m x 1.1m Ming timber handcart, handle height 0.86m,
    CONSTANT dark-vermilion aged red cloth draped at LEFT END (-X), animated idle + roll!"""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_ct_wood", "#6E5035", "#3F2B1B", roughness=0.80, size=256, seed=1101, plank_lines=6),
        cp.make_wood_material("M_ct_worn", "#A68860", "#765D3F", roughness=0.58, size=128, seed=1103),  # hand-polished handles!
        cp.make_metal_material("M_ct_iron", "#3E454E", "#7B8590", metallic=0.80, roughness=0.44, seed=1105),
        cp.make_fabric_material("M_ct_red", "#B23228", "#6E1C16", size=256, seed=1107, emission_boost=0.06),  # iconic red cloth!
        cp.make_fabric_material("M_ct_patch", "#DCC8A2", "#A99570", size=128, seed=1109),  # stitched family patch
    ]

    # Root empty at ground center (0, 0, 0)
    root = bpy.data.objects.new("cart_root", None)
    bpy.context.collection.objects.link(root)

    # 1. Cart Body (deck length 1.56 m + handles reaching 1.80 m total X, width 1.10 m total Y, handle bar Z = 0.86 m!)
    sb = cp.SculptBuilder("cart_body", mats)
    wheel_r = 0.34
    bed_z = 0.44
    # Heavy oak undercarriage beams & axle block
    sb.add_beveled_box((0.0, 0.0, wheel_r), (0.14, 1.06, 0.11), bevel=0.008, mat_idx=0)
    for sy in (-0.36, 0.36):
        sb.add_beveled_box((0.0, sy, bed_z - 0.05), (1.46, 0.08, 0.08), bevel=0.006, mat_idx=0)
    # Planked wooden deck (1.42 m x 0.90 m)
    for k in range(5):
        py = -0.36 + k * 0.18
        sb.add_beveled_box((0.0, py, bed_z), (1.42, 0.168, 0.040), bevel=0.005, mat_idx=0)
    # Raised slatted Ming cargo side walls (height up to 0.86 m!)
    for sy in (-0.45, 0.45):
        sb.add_beveled_box((0.0, sy, bed_z + 0.18), (1.42, 0.042, 0.32), bevel=0.005, mat_idx=0)
        sb.add_beveled_box((0.0, sy, bed_z + 0.36), (1.44, 0.055, 0.050), bevel=0.006, mat_idx=0)
    for sx in (-0.70, 0.70):
        sb.add_beveled_box((sx, 0.0, bed_z + 0.18), (0.044, 0.90, 0.32), bevel=0.005, mat_idx=0)
        sb.add_beveled_box((sx, 0.0, bed_z + 0.36), (0.056, 0.94, 0.052), bevel=0.006, mat_idx=0)
    # 4 corner posts + forged iron corner straps + rivets
    for sx in (-0.70, 0.70):
        for sy in (-0.45, 0.45):
            sb.add_beveled_box((sx, sy, bed_z + 0.21), (0.072, 0.072, 0.46), bevel=0.006, mat_idx=0)
            for iz in (bed_z + 0.04, bed_z + 0.35):
                sb.add_beveled_box((sx, sy, iz), (0.082, 0.082, 0.042), bevel=0.004, mat_idx=2)
    # Supporting resting legs on left/right ends (so cart sits balanced!)
    for sx in (-0.56, 0.56):
        for sy in (-0.36, 0.36):
            sb.add_limb((sx, sy, bed_z - 0.04), (sx, sy, 0.04), 0.032, 0.026, rings=3, segs=8, mat_idx=0)

    # HANDLES AT EXACT HEIGHT Z = 0.86 m (left push shafts to -0.90 m, right pull shafts to +0.90 m -> total 1.80 m!)
    for side in (-1.0, 1.0):
        for sy in (-0.36, 0.36):
            sb.add_limb((side * 0.70, sy, bed_z + 0.34), (side * 0.90, sy, 0.86), 0.028, 0.025, rings=4, segs=10, mat_idx=0)
        # Hand-worn polished crossbar handle at EXACT Z = 0.86 m!
        sb.add_limb((side * 0.88, -0.38, 0.86), (side * 0.88, 0.38, 0.86), 0.026, 0.026, rings=5, segs=12, mat_idx=1)

    body_obj = sb.build_object()
    body_obj.parent = root

    # 2. CONSTANT LEFT-END (-X) AGED DARK-VERMILION RED CLOTH draped boldly over left rail & front-left corner!
    sb_c = cp.SculptBuilder("cart_red_cloth_drape", mats)
    # Top saddle fold wrapping cleanly across left top rail
    sb_c.add_beveled_box((0.03, 0.0, 0.015), (0.11, 0.66, 0.048), bevel=0.014, mat_idx=3, smooth=True)
    # Bold outer hanging red drapery down the -X side (reads strongly from left & 3/4 angles!)
    sb_c.add_draped_cloth(
        origin=(-0.02, 0.0, 0.01), width=0.66, length=0.52, normal_dir=(-1.0, 0.0, 0.0),
        cols=10, rows=7, fold_amp=0.026, taper=0.10, thickness=0.014, mat_idx=3,
    )
    # Front-left corner wrap draping over the front (-Y) rail edge so side-scroller camera ALWAYS sees rich red cloth!
    sb_c.add_draped_cloth(
        origin=(0.14, -0.47, 0.01), width=0.34, length=0.40, normal_dir=(0.0, -1.0, 0.0),
        cols=8, rows=6, fold_amp=0.018, taper=0.08, thickness=0.013, mat_idx=3,
    )
    # Family stitched hemp patch square visible on both outer -X face & front-left wrap!
    sb_c.add_beveled_box((-0.052, 0.05, -0.24), (0.010, 0.14, 0.12), bevel=0.002, rot_euler=(0.14, 0, 0), mat_idx=4, smooth=True)
    sb_c.add_beveled_box((0.15, -0.502, -0.18), (0.11, 0.010, 0.095), bevel=0.002, rot_euler=(0, 0.15, 0), mat_idx=4, smooth=True)
    cloth_obj = sb_c.build_object()
    cloth_obj.parent = body_obj
    cloth_obj.location = (-0.74, 0.0, bed_z + 0.39)

    # 3. Spoked Iron-Rimmed Ming Wooden Wheels (radius 0.34 m, touching Z = 0.000 exact!)
    wheels = []
    for wname, wy in (("wheel_F", -0.51), ("wheel_B", 0.51)):
        sb_w = cp.SculptBuilder(wname, mats)
        # Wheel lies in XZ plane (axle along Y!) -> rotate lathe Z-axis onto Y-axis (rot_euler=(90,0,0))
        rot_w = (math.radians(90.0), 0.0, 0.0)
        # Outer forged iron tire (r = 0.34 m exact!)
        sb_w.add_lathe([(0.322, -0.036), (0.340, -0.032), (0.340, 0.032), (0.322, 0.036)], segs=24, rot_euler=rot_w, mat_idx=2, cap_bot=False, cap_top=False)
        # Wooden felloe rim
        sb_w.add_lathe([(0.275, -0.032), (0.325, -0.032), (0.325, 0.032), (0.275, 0.032)], segs=24, rot_euler=rot_w, mat_idx=0, cap_bot=False, cap_top=False)
        # Turned hub + iron linchpin cap
        sb_w.add_lathe([(0.075, -0.060), (0.088, 0.0), (0.075, 0.060)], segs=14, rot_euler=rot_w, mat_idx=0)
        sb_w.add_lathe([(0.042, -0.074), (0.042, 0.074)], segs=12, rot_euler=rot_w, mat_idx=2)
        # 8 turned wooden spokes
        for k in range(8):
            a = math.tau * k / 8.0
            sb_w.add_limb((math.cos(a) * 0.07, 0.0, math.sin(a) * 0.07), (math.cos(a) * 0.29, 0.0, math.sin(a) * 0.29),
                          0.022, 0.018, rings=3, segs=8, mat_idx=0)
        wobj = sb_w.build_object()
        wobj.parent = body_obj
        wobj.location = (0.0, wy, wheel_r)
        wheels.append(wobj)

    # Animations: idle (gentle breeze flutter on red cloth) & roll (360-deg linear wheel spin + brisk cloth flutter!)
    cp.add_object_nla_clip(cloth_obj, "idle", 1.8, [
        (0.0, None, (0, -3.5, 0)), (0.5, None, (0, 5.0, 0)), (1.0, None, (0, -3.5, 0)),
    ])
    cp.add_object_nla_clip(cloth_obj, "roll", 0.9, [
        (0.0, None, (0, -10.0, 0)), (0.5, None, (0, 14.0, 0)), (1.0, None, (0, -10.0, 0)),
    ])
    for wobj in wheels:
        cp.add_object_nla_clip(wobj, "idle", 1.8, [(0.0, None, (0, 0, 0)), (1.0, None, (0, 0.2, 0))])
        # 5-keyframe 90-deg LINEAR steps prevent quaternion 180-deg flip!
        cp.add_object_nla_clip(wobj, "roll", 0.9, [
            (0.00, None, (0, 0.0, 0)),
            (0.25, None, (0, 90.0, 0)),
            (0.50, None, (0, 180.0, 0)),
            (0.75, None, (0, 270.0, 0)),
            (1.00, None, (0, 360.0, 0)),
        ], linear=True)

    p = os.path.join(OUT_DIR, "cart_red_cloth.glb")
    return cp.export_glb(p, animated=True, is_skinned=False), p


def build_copper_tally_pouch():
    """Mother's aged-red cloth pouch + '宁村所·周' bronze waist tally + folded paper note."""
    cp.reset_scene()
    mats = [
        cp.make_fabric_material("M_ctp_pouch", "#AF3228", "#6E1D17", size=256, seed=1111, emission_boost=0.05),
        cp.make_tally_plaque_material("M_ctp_tally", size=256),
        cp.make_metal_material("M_ctp_bronze", "#BA9048", "#E6C070", metallic=0.80, roughness=0.36, seed=1113),
        cp.make_solid_material("M_ctp_cord", "#C8A66A", roughness=0.82),
        cp.make_fabric_material("M_ctp_note", "#E8DBC0", "#C4B18C", roughness=0.90, size=128, seed=1115),
    ]
    sb = cp.SculptBuilder("CopperTallyPouch", mats)
    # Plump stitched aged-red cloth pouch resting softly at left
    sb.add_ellipsoid((-0.045, 0.0, 0.036), (0.058, 0.070, 0.036), u_segs=16, v_segs=8, mat_idx=0)
    sb.add_lathe([(0.024, 0.058), (0.018, 0.072), (0.030, 0.088)], segs=14, center=(-0.045, 0.035, 0.0), rot_euler=(-0.55, 0, 0), mat_idx=0)
    sb.add_tube([(-0.068, 0.032, 0.068), (-0.045, 0.012, 0.074), (-0.020, 0.034, 0.068), (0.018, 0.028, 0.038)], 0.0045, segs=6, mat_idx=3)
    # Engraved Ming bronze waist pass '宁村所·周' resting tilted slightly forward-up at right!
    sb.add_planar_quad_patch((0.055, -0.008, 0.024), 0.068, 0.112, rot_euler=(math.radians(-68.0), 0.0, math.radians(-16.0)), thickness=0.009, mat_idx=1)
    # Suspension eyelet ring on top of tally
    sb.add_tube([(0.042, 0.048, 0.048), (0.058, 0.062, 0.052), (0.072, 0.046, 0.046)], 0.0038, segs=6, mat_idx=2)
    # Folded aged farewell paper note tucked beside pouch
    sb.add_beveled_box((0.005, -0.058, 0.009), (0.082, 0.052, 0.012), bevel=0.002, rot_euler=(0.0, 0.0, 0.28), mat_idx=4)
    sb.build_object()
    p = os.path.join(OUT_DIR, "copper_tally_pouch.glb")
    return cp.export_glb(p), p


def build_lantern_ming():
    """Ming ribbed timber & warm oiled-paper oil lantern (明式纸罩油灯, h 0.36 m)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_lm_wood", "#4F3420", "#2B1B10", roughness=0.72, size=128, seed=1121),
        cp.make_solid_material("M_lm_paper", "#F5D294", roughness=0.55, emission_hex="#FFB84C", emission_strength=2.6),
        cp.make_metal_material("M_lm_iron", "#3A4048", "#747E8A", metallic=0.82, roughness=0.42, seed=1123),
        cp.make_solid_material("M_lm_flame", "#FFF2C2", roughness=0.2, emission_hex="#FFCC58", emission_strength=5.0),
    ]
    sb = cp.SculptBuilder("LanternMing", mats)
    # Carved hexagonal Ming timber base (Z=0..0.045) & eaves cap (Z=0.24..0.29)
    sb.add_lathe([(0.076, 0.0), (0.084, 0.014), (0.074, 0.036), (0.068, 0.045)], segs=6, mat_idx=0, smooth=False)
    sb.add_lathe([(0.095, 0.240), (0.102, 0.248), (0.072, 0.275), (0.034, 0.292)], segs=6, mat_idx=0, smooth=False)
    # Warm glowing hexagonal oiled-paper shade
    sb.add_lathe([(0.064, 0.044), (0.076, 0.140), (0.070, 0.242)], segs=6, mat_idx=1, smooth=False)
    # 6 slender wooden corner ribs framing paper panels
    for k in range(6):
        a = math.tau * k / 6.0
        sb.add_limb((math.cos(a) * 0.072, math.sin(a) * 0.042 * 0 + math.sin(a) * 0.072, 0.036),
                    (math.cos(a) * 0.080, math.sin(a) * 0.080, 0.245), 0.007, 0.007, rings=3, segs=6, mat_idx=0)
    # Arched forged-iron carrying bail handle (reaches Z = 0.365 m!)
    bail = [(math.cos(a) * 0.072, 0.0, 0.285 + math.sin(a) * 0.080) for a in [math.pi * k / 10 for k in range(11)]]
    sb.add_tube(bail, 0.0055, segs=6, mat_idx=2)
    sb.add_ellipsoid((0.0, 0.0, 0.12), (0.016, 0.016, 0.032), u_segs=8, v_segs=5, mat_idx=3)
    sb.build_object()
    p = os.path.join(OUT_DIR, "lantern_ming.glb")
    return cp.export_glb(p), p


def build_porridge_bowl():
    """Coarse Ming stoneware bowl filled with warm steaming porridge + bamboo spoon."""
    cp.reset_scene()
    mats = [
        cp.make_clay_material("M_pb_clay", "#6E5644", "#3E2E22", roughness=0.72, size=128, seed=1131),
        cp.make_fabric_material("M_pb_porridge", "#E8D7B0", "#C6AE82", roughness=0.45, size=128, seed=1133, emission_boost=0.08),
        cp.make_wood_material("M_pb_spoon", "#A68452", "#6E5430", roughness=0.68, size=128, seed=1135),
    ]
    sb = cp.SculptBuilder("PorridgeBowl", mats)
    # Footed wheel-thrown Ming ceramic bowl (outer & inner rim profile!)
    sb.add_lathe(
        [(0.044, 0.0), (0.048, 0.012), (0.072, 0.034), (0.086, 0.068), (0.090, 0.088),
         (0.082, 0.088), (0.074, 0.066)],
        segs=20, mat_idx=0, cap_bot=True, cap_top=False,
    )
    # Warm porridge surface dome inside bowl
    sb.add_lathe([(0.078, 0.068), (0.048, 0.074), (0.010, 0.076)], segs=16, mat_idx=1, cap_bot=False)
    # Simple carved bamboo spoon resting diagonally across bowl rim
    sb.add_limb((-0.03, 0.0, 0.072), (0.11, -0.02, 0.118), 0.012, 0.006, rings=4, segs=8, flatten=(1.0, 0.45), mat_idx=2)
    sb.add_ellipsoid((-0.035, 0.002, 0.072), (0.024, 0.018, 0.008), u_segs=10, v_segs=5, mat_idx=2)
    sb.build_object()
    p = os.path.join(OUT_DIR, "porridge_bowl.glb")
    return cp.export_glb(p), p


def build_ledger_book():
    """Open Ming thread-bound night-watch register (值夜线装收籍簿) + inkstone & inkstick."""
    cp.reset_scene()
    mats = [
        cp.make_fabric_material("M_lb_cover", "#293B52", "#182433", size=128, seed=1141),
        cp.make_ledger_paper_material("M_lb_paper", size=256),
        cp.make_solid_material("M_lb_thread", "#E5D8BC", roughness=0.85),
        cp.make_metal_material("M_lb_slate", "#2E3238", "#505660", metallic=0.15, roughness=0.48, seed=1143),
        cp.make_solid_material("M_lb_ink", "#121316", roughness=0.12),
    ]
    sb = cp.SculptBuilder("LedgerBook", mats)
    # Indigo Ming thread-bound cover resting flat at Z=0
    sb.add_beveled_box((-0.03, 0.0, 0.005), (0.37, 0.255, 0.009), bevel=0.002, mat_idx=0)
    # Left & right open Xuan paper page blocks with exact planar UV!
    sb.add_planar_quad_patch((-0.115, 0.0, 0.016), 0.165, 0.235, rot_euler=(math.radians(-90.0), 0.0, 0.0), thickness=0.012, mat_idx=1)
    sb.add_planar_quad_patch((0.055, 0.0, 0.016), 0.165, 0.235, rot_euler=(math.radians(-90.0), 0.0, 0.0), thickness=0.012, mat_idx=1)
    # Spine gutter shadow + traditional 4-hole Ming binding stitches along right outer margin
    for sy in (-0.08, -0.028, 0.028, 0.08):
        sb.add_tube([(0.125, sy, 0.023), (0.145, sy, 0.023)], 0.0028, segs=6, mat_idx=2)
    # Carved dark-slate inkstone (砚台) with glossy wet ink pool & inkstick on right!
    sb.add_beveled_box((0.235, 0.02, 0.013), (0.092, 0.135, 0.026), bevel=0.004, mat_idx=3)
    sb.add_beveled_box((0.235, 0.035, 0.025), (0.064, 0.072, 0.004), bevel=0.001, mat_idx=4)
    sb.add_beveled_box((0.242, -0.068, 0.012), (0.022, 0.088, 0.018), bevel=0.002, rot_euler=(0, 0, 0.35), mat_idx=4)
    sb.build_object()
    p = os.path.join(OUT_DIR, "ledger_book.glb")
    return cp.export_glb(p), p


def build_calligraphy_brush():
    """Slender mottled bamboo Ming calligraphy brush (竹管毛笔, len 0.26 m)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_cb_bamboo", "#A88852", "#6E552E", roughness=0.48, size=128, seed=1151),
        cp.make_solid_material("M_cb_ferrule", "#2B221D", roughness=0.40),
        cp.make_solid_material("M_cb_hair", "#D8CEBA", roughness=0.78),
        cp.make_solid_material("M_cb_inktip", "#181615", roughness=0.22),
    ]
    sb = cp.SculptBuilder("CalligraphyBrush", mats)
    # Aligned along Z with tip at Z=0 (or easy hand grip at Z=0.08!)
    sb.add_lathe([(0.0008, 0.0), (0.0055, 0.016)], segs=12, mat_idx=3)  # ink-dipped tip
    sb.add_lathe([(0.0055, 0.016), (0.0068, 0.028), (0.0055, 0.038)], segs=12, mat_idx=2)  # bristles
    sb.add_lathe([(0.0062, 0.036), (0.0068, 0.056)], segs=12, mat_idx=1)  # bone/horn ferrule
    # Slender bamboo shaft with subtle bamboo nodes up to 0.26 m
    sb.add_lathe([(0.0062, 0.056), (0.0058, 0.13), (0.0066, 0.135), (0.0056, 0.14), (0.0054, 0.24), (0.0030, 0.26)], segs=12, mat_idx=0)
    sb.build_object()
    p = os.path.join(OUT_DIR, "calligraphy_brush.glb")
    return cp.export_glb(p), p


def build_ceramic_bottle():
    """Coarse wheel-thrown Ming earthenware bottle (粗陶瓶, h 0.22 m) for village distraction throw."""
    cp.reset_scene()
    mats = [
        cp.make_clay_material("M_bt_clay", "#A4764C", "#604127", roughness=0.76, size=128, seed=1161),
        cp.make_solid_material("M_bt_cord", "#CBB68A", roughness=0.88),
    ]
    sb = cp.SculptBuilder("CeramicBottle", mats)
    sb.add_lathe(
        [(0.044, 0.0), (0.068, 0.045), (0.074, 0.095), (0.058, 0.142),
         (0.026, 0.168), (0.023, 0.200), (0.032, 0.214), (0.026, 0.222), (0.018, 0.214)],
        segs=18, mat_idx=0, cap_bot=True, cap_top=False,
    )
    # Tied hemp throat cord
    sb.add_lathe([(0.027, 0.170), (0.030, 0.176), (0.027, 0.182)], segs=14, mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "ceramic_bottle.glb")
    return cp.export_glb(p), p


def build_iron_basin():
    """Hammered wrought-iron wide courtyard washbasin (弧面金属高光铁盆, dia 0.44 m, h 0.13 m)."""
    cp.reset_scene()
    mats = [
        cp.make_metal_material("M_ib_iron", "#404A56", "#9AAAB8", metallic=0.86, roughness=0.30, seed=1171),
        cp.make_metal_material("M_ib_rim", "#8C9CAA", "#CEDAE4", metallic=0.90, roughness=0.22, seed=1173),
    ]
    sb = cp.SculptBuilder("IronBasin", mats)
    sb.add_lathe(
        [(0.145, 0.0), (0.168, 0.025), (0.195, 0.072), (0.212, 0.118),
         (0.202, 0.118), (0.184, 0.072), (0.155, 0.026), (0.135, 0.012)],
        segs=24, mat_idx=0, cap_bot=True, cap_top=True,
    )
    # Bright burnished rolled outer rim catching moonlight!
    sb.add_lathe([(0.200, 0.118), (0.222, 0.126), (0.224, 0.134), (0.204, 0.132)], segs=24, mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "iron_basin.glb")
    return cp.export_glb(p), p


# ===================================================================== 13-28. INTERACTIVE & ENV PROPS

def build_powder_keg():
    """Explosive Ming black-powder stoneware jar (黑火药陶瓮) with unmistakable crimson seal ropes!"""
    cp.reset_scene()
    mats = [
        cp.make_clay_material("M_pk_jar", "#3F3530", "#221C19", roughness=0.66, size=256, seed=1201),
        cp.make_fabric_material("M_pk_red_rope", "#C42E24", "#7C1A14", size=128, seed=1203, emission_boost=0.08),
        cp.make_fabric_material("M_pk_cloth", "#B43026", "#701C16", size=128, seed=1205),
        cp.make_solid_material("M_pk_fuse", "#C4A874", roughness=0.88),
        cp.make_solid_material("M_pk_spark", "#FF9238", roughness=0.3, emission_hex="#FF7A22", emission_strength=2.8),
    ]
    sb = cp.SculptBuilder("PowderKeg", mats)
    # Stout Ming glazed stoneware powder jar (dia 0.48 m, h 0.58 m)
    sb.add_lathe(
        [(0.155, 0.0), (0.215, 0.11), (0.242, 0.25), (0.228, 0.39),
         (0.165, 0.48), (0.115, 0.52), (0.128, 0.55), (0.112, 0.56)],
        segs=20, mat_idx=0,
    )
    # Crimson cloth seal cap tied over mouth
    sb.add_lathe([(0.128, 0.50), (0.134, 0.54), (0.118, 0.575), (0.045, 0.585)], segs=18, mat_idx=2)
    # UNMISTAKABLE RED SEAL ROPES around waist, shoulders, and crossed vertically!
    for rz, rr in ((0.25, 0.248), (0.31, 0.244), (0.51, 0.132)):
        pts = [(math.cos(math.tau * k / 20) * rr, math.sin(math.tau * k / 20) * rr, rz) for k in range(21)]
        sb.add_tube(pts, 0.014, segs=6, mat_idx=1)
    for ang_deg in (0, 90, 180, 270):
        a = math.radians(ang_deg)
        ca, sa = math.cos(a), math.sin(a)
        sb.add_tube([
            (ca * 0.17, sa * 0.17, 0.06), (ca * 0.248, sa * 0.248, 0.26),
            (ca * 0.22, sa * 0.22, 0.43), (ca * 0.13, sa * 0.13, 0.53),
        ], 0.011, segs=6, mat_idx=1)
    # Coiled braided fuse peeking out of seal
    sb.add_tube([(0.0, 0.0, 0.57), (0.04, -0.05, 0.63), (0.09, -0.09, 0.61), (0.11, -0.11, 0.57)], 0.008, segs=6, mat_idx=3)
    sb.add_ellipsoid((0.112, -0.112, 0.566), (0.011, 0.011, 0.011), u_segs=6, v_segs=4, mat_idx=4)
    sb.build_object()
    p = os.path.join(OUT_DIR, "powder_keg.glb")
    return cp.export_glb(p), p


def build_wooden_barricade():
    """Destructible Ming street barricade (木拒马 + 竹筐障, 1.25 m wide x 0.90 m tall)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_wb_wood", "#684B31", "#3B2818", roughness=0.84, size=256, seed=1211),
        cp.make_wood_material("M_wb_bamboo", "#9C7E4C", "#654F2C", roughness=0.86, size=128, seed=1213),
        cp.make_solid_material("M_wb_rope", "#AE9468", roughness=0.90),
    ]
    sb = cp.SculptBuilder("WoodenBarricade", mats)
    # Heavy horizontal crossbar beam supported by 2 crossed timber X-trestles (木拒马)
    sb.add_beveled_box((0.0, 0.0, 0.52), (1.24, 0.11, 0.11), bevel=0.010, mat_idx=0)
    sb.add_beveled_box((0.0, -0.04, 0.78), (1.18, 0.075, 0.075), bevel=0.008, mat_idx=0)
    for sx in (-0.44, 0.44):
        sb.add_limb((sx, -0.34, 0.0), (sx, 0.30, 0.88), 0.042, 0.036, rings=4, segs=8, mat_idx=0)
        sb.add_limb((sx, 0.34, 0.0), (sx, -0.30, 0.88), 0.042, 0.036, rings=4, segs=8, mat_idx=0)
        # Hemp lashing at X-intersection
        sb.add_ellipsoid((sx, 0.0, 0.48), (0.068, 0.072, 0.068), u_segs=10, v_segs=6, mat_idx=2)
    # Woven split-bamboo garrison supply basket tucked behind/beside barricade
    sb.add_lathe([(0.18, 0.0), (0.24, 0.20), (0.26, 0.46), (0.23, 0.48)], segs=14, center=(0.18, 0.16, 0.0), mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "wooden_barricade.glb")
    return cp.export_glb(p), p


def build_window_shutter():
    """Deployable Ming wooden shop shutter / slatted wood blind (木窗板/木帘, 1.40m x 1.15m)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_ws_wood", "#61442B", "#372415", roughness=0.80, size=256, seed=1221, plank_lines=4),
        cp.make_metal_material("M_ws_iron", "#3C424A", "#7A8490", metallic=0.82, roughness=0.44, seed=1223),
    ]
    sb = cp.SculptBuilder("WindowShutter", mats)
    # Mortised outer wooden frame & vertical slatted planks (bottom at Z=0, top Z=1.15 m)
    for k in range(7):
        px = -0.60 + k * 0.20
        sb.add_beveled_box((px, 0.0, 0.575), (0.186, 0.048, 1.12), bevel=0.005, mat_idx=0)
    # Horizontal top/mid/bottom mortised battens & iron hinge straps
    for bz in (0.12, 0.58, 1.06):
        sb.add_beveled_box((0.0, -0.032, bz), (1.40, 0.036, 0.095), bevel=0.005, mat_idx=0)
    for hx in (-0.54, 0.54):
        sb.add_beveled_box((hx, -0.042, 1.06), (0.055, 0.025, 0.22), bevel=0.003, mat_idx=1)
        sb.add_beveled_box((hx, -0.042, 0.18), (0.055, 0.025, 0.22), bevel=0.003, mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "window_shutter.glb")
    return cp.export_glb(p), p


def build_gate_winch():
    """Heavy North City Gate timber windlass (城门大木绞盘, animated idle + spin!)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_gw_oak", "#5B4029", "#332215", roughness=0.82, size=256, seed=1231),
        cp.make_wood_material("M_gw_handle", "#94744E", "#644D32", roughness=0.62, size=128, seed=1233),
        cp.make_fabric_material("M_gw_rope", "#9C845C", "#665539", roughness=0.90, size=128, seed=1235),
        cp.make_metal_material("M_gw_iron", "#3C434B", "#78828E", metallic=0.82, roughness=0.42, seed=1237),
    ]
    root = bpy.data.objects.new("winch_root", None)
    bpy.context.collection.objects.link(root)

    # Static heavy mortised oak A-frame stand
    sb_f = cp.SculptBuilder("winch_frame", mats)
    drum_z = 0.86
    for sx in (-0.68, 0.68):
        sb_f.add_beveled_box((sx, 0.0, 0.055), (0.14, 1.06, 0.11), bevel=0.008, mat_idx=0)  # ground skid
        sb_f.add_limb((sx, -0.40, 0.08), (sx, -0.04, drum_z + 0.14), 0.062, 0.056, rings=4, segs=8, mat_idx=0)
        sb_f.add_limb((sx, 0.40, 0.08), (sx, 0.04, drum_z + 0.14), 0.062, 0.056, rings=4, segs=8, mat_idx=0)
        sb_f.add_beveled_box((sx, 0.0, drum_z), (0.16, 0.22, 0.18), bevel=0.008, mat_idx=3)  # iron axle pillow block
    sb_f.add_beveled_box((0.0, 0.0, 0.18), (1.42, 0.12, 0.12), bevel=0.008, mat_idx=0)  # lower cross tie
    frame_obj = sb_f.build_object()
    frame_obj.parent = root

    # Rotating ribbed wooden drum + coiled hemp rope + iron ratchet gear + 4 turned crank handles!
    sb_d = cp.SculptBuilder("winch_drum", mats)
    rot_x = (0.0, math.radians(90.0), 0.0)
    sb_d.add_lathe([(0.16, -0.60), (0.16, 0.60)], segs=16, rot_euler=rot_x, mat_idx=0)
    # Coiled thick hemp rope rings wrapped tightly around central drum
    for k in range(9):
        rx = -0.36 + k * 0.09
        sb_d.add_lathe([(0.17, rx - 0.036), (0.205, rx), (0.17, rx + 0.036)], segs=18, rot_euler=rot_x, mat_idx=2)
    # Iron end flanges & ratchet wheel
    for fx in (-0.54, 0.54):
        sb_d.add_lathe([(0.24, fx - 0.025), (0.24, fx + 0.025)], segs=18, rot_euler=rot_x, mat_idx=3)
    # Extended iron axle & 4 radial hand-crank spokes on right side (+X = 0.80)
    sb_d.add_lathe([(0.045, -0.82), (0.045, 0.84)], segs=12, rot_euler=rot_x, mat_idx=3)
    for k in range(4):
        a = math.tau * k / 4.0
        sb_d.add_limb((0.80, 0.0, 0.0), (0.80, math.cos(a) * 0.52, math.sin(a) * 0.52), 0.028, 0.022, rings=3, segs=8, mat_idx=1)
        sb_d.add_limb((-0.80, 0.0, 0.0), (-0.80, math.cos(a + 0.4) * 0.52, math.sin(a + 0.4) * 0.52), 0.028, 0.022, rings=3, segs=8, mat_idx=1)

    drum_obj = sb_d.build_object()
    drum_obj.parent = root
    drum_obj.location = (0.0, 0.0, drum_z)

    cp.add_object_nla_clip(drum_obj, "idle", 1.8, [(0.0, None, (0, 0, 0)), (0.5, None, (2.2, 0, 0)), (1.0, None, (0, 0, 0))])
    cp.add_object_nla_clip(drum_obj, "spin", 1.0, [
        (0.00, None, (0.0, 0, 0)), (0.25, None, (90.0, 0, 0)), (0.50, None, (180.0, 0, 0)),
        (0.75, None, (270.0, 0, 0)), (1.00, None, (360.0, 0, 0)),
    ], linear=True)

    p = os.path.join(OUT_DIR, "gate_winch.glb")
    return cp.export_glb(p, animated=True, is_skinned=False), p


def build_gate_door():
    """Massive iron-clad North City Gate timber slab (厚重包铁北城门闸门, 3.20m W x 3.80m H)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_gd_timber", "#463122", "#261A11", roughness=0.84, size=256, seed=1241, plank_lines=8),
        cp.make_metal_material("M_gd_iron", "#363D45", "#6E7884", metallic=0.84, roughness=0.44, seed=1243),
    ]
    sb = cp.SculptBuilder("GateDoor", mats)
    # 8 thick chamfered vertical oak timbers (total width 3.20 m, height 3.80 m, thick 0.22 m)
    for k in range(8):
        px = -1.40 + k * 0.40
        sb.add_beveled_box((px, 0.0, 1.90), (0.388, 0.22, 3.80), bevel=0.012, mat_idx=0)
    # 5 heavy horizontal forged-iron straps & square-head forged iron rivets
    for iz in (0.28, 1.05, 1.90, 2.75, 3.52):
        sb.add_beveled_box((0.0, 0.0, iz), (3.24, 0.26, 0.14), bevel=0.006, mat_idx=1)
        for rx in (-1.30, -0.78, -0.26, 0.26, 0.78, 1.30):
            for side_y in (-0.138, 0.138):
                sb.add_ellipsoid((rx, side_y, iz), (0.032, 0.018, 0.032), u_segs=8, v_segs=5, mat_idx=1)
    # Heavy forged iron bottom kickplate
    sb.add_beveled_box((0.0, 0.0, 0.07), (3.24, 0.25, 0.14), bevel=0.006, mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "gate_door.glb")
    return cp.export_glb(p), p


def build_tower_door():
    """North Tower Ming double timber doors (北塔双扇木门, 1.56m W x 2.28m H) with dual swinging
    brass ring knockers and 4 exact contract animations: idle, knock, reply, open!"""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_td_wood", "#4F3725", "#2B1D13", roughness=0.80, size=256, seed=1251, plank_lines=4),
        cp.make_metal_material("M_td_iron", "#383F48", "#747E8A", metallic=0.82, roughness=0.42, seed=1253),
        cp.make_metal_material("M_td_brass", "#C49B4E", "#ECD082", metallic=0.84, roughness=0.32, seed=1255),
    ]
    root = bpy.data.objects.new("tower_door_root", None)
    bpy.context.collection.objects.link(root)

    leaf_w = 0.77
    leaf_h = 2.26
    leaves = []
    knockers_out = []
    knockers_in = []

    for side, lname in ((-1.0, "leaf_L"), (1.0, "leaf_R")):
        # Pivot strictly at outer vertical hinge edge (x = -0.78 or +0.78)!
        sb_l = cp.SculptBuilder(lname, mats)
        cx = -side * (leaf_w * 0.5)  # leaf extends inward toward X = 0
        # 3 vertical chamfered oak planks per door leaf
        for k in range(3):
            px = cx + (k - 1) * (leaf_w / 3.0)
            sb_l.add_beveled_box((px, 0.0, leaf_h * 0.5), (leaf_w / 3.0 - 0.008, 0.095, leaf_h), bevel=0.006, mat_idx=0)
        # 3 forged iron strap hinges + subtle studs
        for iz in (0.34, 1.14, 1.92):
            sb_l.add_beveled_box((cx, 0.0, iz), (leaf_w - 0.02, 0.112, 0.075), bevel=0.004, mat_idx=1)
            for sx_off in (-0.24, 0.0, 0.24):
                for sy_f in (-0.060, 0.060):
                    sb_l.add_ellipsoid((cx + sx_off, sy_f, iz), (0.016, 0.010, 0.016), u_segs=6, v_segs=4, mat_idx=1)
        # Iron knocker boss plate near inner edge (at height Z = 1.05 m — reachable by Xiaoman too!)
        kx = -side * (leaf_w - 0.18)
        for sy_f in (-0.056, 0.056):
            sb_l.add_lathe([(0.065, -0.008), (0.058, 0.010)], segs=12, center=(kx, sy_f, 1.05),
                           rot_euler=(math.radians(90.0), 0, 0), mat_idx=1)
            sb_l.add_ellipsoid((kx, sy_f + (-0.012 if sy_f < 0 else 0.012), 1.05), (0.020, 0.018, 0.020), u_segs=8, v_segs=5, mat_idx=2)

        lobj = sb_l.build_object()
        lobj.parent = root
        lobj.location = (side * 0.78, 0.0, 0.0)
        leaves.append((side, lobj))

        # Swinging brass ring knockers (exterior -Y and interior +Y)
        for ktag, sy_k, arr in (("out", -0.074, knockers_out), ("in", 0.074, knockers_in)):
            sb_k = cp.SculptBuilder(f"knocker_{ktag}_{lname}", mats)
            ring_pts = [(math.cos(a) * 0.048, 0.0, -0.052 + math.sin(a) * 0.048) for a in [math.tau * i / 14 for i in range(15)]]
            sb_k.add_tube(ring_pts, 0.009, segs=8, mat_idx=2)
            kobj = sb_k.build_object()
            kobj.parent = lobj
            kobj.location = (kx, sy_k, 1.05)
            arr.append(kobj)

    # 4 Required Contract Animations: idle, knock, reply, open!
    for side, lobj in leaves:
        cp.add_object_nla_clip(lobj, "idle", 1.5, [(0.0, None, (0, 0, 0)), (0.5, None, (0, 0, side * 0.15)), (1.0, None, (0, 0, 0))])
        # Subtle wood shudder when knocked
        cp.add_object_nla_clip(lobj, "knock", 0.65, [
            (0.0, None, (0, 0, 0)), (0.28, None, (0, 0, side * 1.6)), (0.40, None, (0, 0, 0)),
            (0.70, None, (0, 0, side * 1.4)), (0.85, None, (0, 0, 0)), (1.0, None, (0, 0, 0)),
        ])
        cp.add_object_nla_clip(lobj, "reply", 0.65, [
            (0.0, None, (0, 0, 0)), (0.28, None, (0, 0, -side * 1.5)), (0.40, None, (0, 0, 0)),
            (0.70, None, (0, 0, -side * 1.3)), (0.85, None, (0, 0, 0)), (1.0, None, (0, 0, 0)),
        ])
        # Both double leaves swing smoothly inward (+Y interior) ~90 deg!
        cp.add_object_nla_clip(lobj, "open", 1.2, [
            (0.0, None, (0, 0, 0)), (0.5, None, (0, 0, -side * 48.0)), (1.0, None, (0, 0, -side * 90.0)),
        ])

    for kobj in knockers_out:
        cp.add_object_nla_clip(kobj, "idle", 1.5, [(0.0, None, (0, 0, 0)), (1.0, None, (0, 0, 0))])
        cp.add_object_nla_clip(kobj, "knock", 0.65, [
            (0.00, None, (0, 0, 0)), (0.16, None, (-52, 0, 0)), (0.28, None, (2, 0, 0)),
            (0.54, None, (-46, 0, 0)), (0.70, None, (0, 0, 0)), (1.00, None, (0, 0, 0)),
        ])
        cp.add_object_nla_clip(kobj, "reply", 0.65, [
            (0.00, None, (0, 0, 0)), (0.30, None, (-14, 0, 0)), (0.46, None, (0, 0, 0)),
            (0.72, None, (-12, 0, 0)), (1.00, None, (0, 0, 0)),
        ])
        cp.add_object_nla_clip(kobj, "open", 1.2, [(0.0, None, (0, 0, 0)), (0.5, None, (-10, 0, 0)), (1.0, None, (0, 0, 0))])

    for kobj in knockers_in:
        cp.add_object_nla_clip(kobj, "idle", 1.5, [(0.0, None, (0, 0, 0)), (1.0, None, (0, 0, 0))])
        cp.add_object_nla_clip(kobj, "knock", 0.65, [
            (0.00, None, (0, 0, 0)), (0.30, None, (12, 0, 0)), (0.46, None, (0, 0, 0)),
            (0.72, None, (10, 0, 0)), (1.00, None, (0, 0, 0)),
        ])
        cp.add_object_nla_clip(kobj, "reply", 0.65, [
            (0.00, None, (0, 0, 0)), (0.16, None, (52, 0, 0)), (0.28, None, (-2, 0, 0)),
            (0.54, None, (46, 0, 0)), (0.70, None, (0, 0, 0)), (1.00, None, (0, 0, 0)),
        ])
        cp.add_object_nla_clip(kobj, "open", 1.2, [(0.0, None, (0, 0, 0)), (0.5, None, (10, 0, 0)), (1.0, None, (0, 0, 0))])

    p = os.path.join(OUT_DIR, "tower_door.glb")
    return cp.export_glb(p, animated=True, is_skinned=False), p


def build_arch_latch():
    """Weathered forged-iron sliding bar bolt & wall brackets (城外矮拱铁栓)."""
    cp.reset_scene()
    mats = [
        cp.make_metal_material("M_al_iron", "#3C444E", "#7B8592", metallic=0.84, roughness=0.40, seed=1261),
        cp.make_metal_material("M_al_grip", "#8C98A4", "#C8D4E0", metallic=0.88, roughness=0.24, seed=1263),  # hand-polished handle!
    ]
    sb = cp.SculptBuilder("ArchLatch", mats)
    # Wall mounting backplate & 2 forged iron guide staples
    sb.add_beveled_box((0.0, 0.025, 0.08), (0.56, 0.022, 0.14), bevel=0.004, mat_idx=0)
    for bx in (-0.18, 0.16):
        sb.add_beveled_box((bx, -0.015, 0.08), (0.048, 0.068, 0.085), bevel=0.004, mat_idx=0)
    # Heavy forged sliding iron bar
    sb.add_beveled_box((0.02, -0.022, 0.08), (0.64, 0.032, 0.036), bevel=0.005, mat_idx=0)
    # Hand-worn polished curved lift-handle loop
    sb.add_tube([(-0.12, -0.030, 0.08), (-0.12, -0.085, 0.05), (-0.02, -0.085, 0.05), (-0.02, -0.030, 0.08)], 0.011, segs=8, mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "arch_latch.glb")
    return cp.export_glb(p), p


def build_pickup_ammo():
    """Ming bamboo gunpowder-charge tubes & stitched leather lead-shot pouch (火药弹丸补给)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_pa_bamboo", "#9C7B48", "#654D2B", roughness=0.72, size=128, seed=1271),
        cp.make_wood_material("M_pa_leather", "#5A3A24", "#321E12", roughness=0.68, size=128, seed=1273),
        cp.make_fabric_material("M_pa_ribbon", "#B8342A", "#781E18", size=128, seed=1275, emission_boost=0.06),
        cp.make_metal_material("M_pa_lead", "#4E5660", "#8A94A0", metallic=0.80, roughness=0.42, seed=1277),
    ]
    sb = cp.SculptBuilder("PickupAmmo", mats)
    # Stitched leather pouch resting at Z=0
    sb.add_ellipsoid((-0.05, 0.0, 0.075), (0.095, 0.075, 0.075), u_segs=14, v_segs=7, mat_idx=1)
    sb.add_lathe([(0.042, 0.12), (0.032, 0.145), (0.048, 0.165)], segs=12, center=(-0.05, 0.0, 0.0), mat_idx=1)
    # 3 bundled Ming bamboo gunpowder tubes with waxed wood caps + crimson tie ribbon
    for k, (bx, by) in enumerate([(0.07, -0.03), (0.11, 0.02), (0.06, 0.04)]):
        sb.add_lathe([(0.024, 0.0), (0.024, 0.18)], segs=10, center=(bx, by, 0.0), rot_euler=(0.08 * (k - 1), 0.12, 0), mat_idx=0)
        sb.add_lathe([(0.026, 0.175), (0.022, 0.205)], segs=10, center=(bx, by, 0.0), rot_euler=(0.08 * (k - 1), 0.12, 0), mat_idx=1)
    sb.add_lathe([(0.075, 0.082), (0.080, 0.095), (0.075, 0.108)], segs=14, center=(0.08, 0.01, 0.0), mat_idx=2)
    # 3 cast lead musket balls nestled in front
    for lx, ly in [(-0.02, -0.10), (0.015, -0.11), (-0.005, -0.078)]:
        sb.add_ellipsoid((lx, ly, 0.016), (0.016, 0.016, 0.016), u_segs=8, v_segs=5, mat_idx=3)
    sb.build_object()
    p = os.path.join(OUT_DIR, "pickup_ammo.glb")
    return cp.export_glb(p), p


def build_pickup_wood():
    """Bundled chamfered hardwood reinforcement wedges & wooden mallet (木楔加固材)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_pw_oak", "#7C5836", "#4B321C", roughness=0.78, size=128, seed=1281),
        cp.make_wood_material("M_pw_cut", "#B89360", "#876940", roughness=0.72, size=128, seed=1283),
        cp.make_solid_material("M_pw_rope", "#AE9468", roughness=0.90),
    ]
    sb = cp.SculptBuilder("PickupWood", mats)
    # 3 bundled hardwood timber planks/wedges tied together
    for wx, wz, ang in [(-0.045, 0.045, 0.0), (0.045, 0.045, 0.0), (0.0, 0.115, 0.05)]:
        sb.add_beveled_box((wx, 0.0, wz), (0.082, 0.34, 0.072), bevel=0.008, rot_euler=(0.0, 0.0, ang), mat_idx=0)
    # Hemp binding straps
    for by in (-0.09, 0.09):
        sb.add_beveled_box((0.0, by, 0.078), (0.195, 0.022, 0.165), bevel=0.006, mat_idx=2)
    # Small carpenter's mallet leaning cleanly alongside
    sb.add_limb((0.12, -0.12, 0.03), (0.14, 0.14, 0.08), 0.014, 0.012, rings=3, segs=8, mat_idx=1)
    sb.add_beveled_box((0.14, 0.14, 0.085), (0.11, 0.062, 0.062), bevel=0.008, rot_euler=(0, 0, 0.15), mat_idx=0)
    sb.build_object()
    p = os.path.join(OUT_DIR, "pickup_wood.glb")
    return cp.export_glb(p), p


def build_pickup_bell():
    """Cast-bronze Ming echo/signal hand-bell (铜铃) with turned wood grip & red tassel."""
    cp.reset_scene()
    mats = [
        cp.make_metal_material("M_pbl_bronze", "#CA9E4C", "#F2D282", metallic=0.86, roughness=0.28, seed=1291),
        cp.make_wood_material("M_pbl_grip", "#5A3822", "#321D10", roughness=0.62, size=128, seed=1293),
        cp.make_fabric_material("M_pbl_red", "#B23026", "#701C16", size=128, seed=1295, emission_boost=0.06),
    ]
    sb = cp.SculptBuilder("PickupBell", mats)
    sb.add_lathe(
        [(0.092, 0.0), (0.088, 0.018), (0.064, 0.068), (0.048, 0.118), (0.026, 0.140), (0.014, 0.150)],
        segs=18, mat_idx=0,
    )
    sb.add_ellipsoid((0.0, 0.0, 0.018), (0.018, 0.018, 0.018), u_segs=8, v_segs=5, mat_idx=0)
    sb.add_lathe([(0.014, 0.148), (0.019, 0.195), (0.016, 0.245), (0.010, 0.258)], segs=12, mat_idx=1)
    sb.add_tube([(0.0, 0.0, 0.255), (0.04, -0.02, 0.23), (0.065, -0.03, 0.175)], [0.007, 0.011, 0.008], segs=6, mat_idx=2)
    sb.build_object()
    p = os.path.join(OUT_DIR, "pickup_bell.glb")
    return cp.export_glb(p), p


def build_pickup_shield():
    """Battle-scarred round iron-rimmed rattan-wood Ming buckler (残盾, dia 0.58 m)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_psh_rattan", "#947246", "#5D4527", roughness=0.82, size=256, seed=1301),
        cp.make_metal_material("M_psh_iron", "#48525C", "#8A96A4", metallic=0.84, roughness=0.38, seed=1303),
        cp.make_wood_material("M_psh_strap", "#4E3422", "#2A1B11", roughness=0.75, size=128, seed=1305),
    ]
    sb = cp.SculptBuilder("PickupShield", mats)
    # Standing upright tilted slightly back at 18 deg on ground (bottom strictly Z = 0.000!)
    c = Vector((0.0, 0.0, 0.29))
    rot_s = (math.radians(74.0), 0.0, 0.0)
    sb.add_lathe([(0.285, -0.016), (0.285, 0.008), (0.22, 0.040), (0.11, 0.064), (0.02, 0.074)], segs=24, center=c, rot_euler=rot_s, mat_idx=0)
    sb.add_lathe([(0.268, -0.020), (0.294, -0.014), (0.294, 0.014), (0.268, 0.018)], segs=24, center=c, rot_euler=rot_s, mat_idx=1, cap_bot=False, cap_top=False)
    sb.add_lathe([(0.075, 0.056), (0.058, 0.086), (0.018, 0.102)], segs=14, center=c, rot_euler=rot_s, mat_idx=1)
    # Rear leather handle loop
    sb.add_beveled_box((0.0, 0.032, 0.29), (0.18, 0.028, 0.042), bevel=0.005, mat_idx=2)
    sb.build_object()
    p = os.path.join(OUT_DIR, "pickup_shield.glb")
    return cp.export_glb(p), p


def build_straw_target():
    """Ming archery/musketry practice straw target on timber tripod stand (演武草靶, h 1.58 m)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_st_wood", "#684A30", "#3B2818", roughness=0.82, size=128, seed=1311),
        cp.make_straw_target_material("M_st_face", size=256),
        cp.make_fabric_material("M_st_straw", "#BDA05C", "#836B38", roughness=0.90, size=128, seed=1313),
    ]
    sb = cp.SculptBuilder("StrawTarget", mats)
    # Sturdy timber tripod easel stand (resting strictly at Z=0!)
    sb.add_limb((-0.38, -0.14, 0.0), (0.0, 0.02, 1.56), 0.036, 0.030, rings=4, segs=8, mat_idx=0)
    sb.add_limb((0.38, -0.14, 0.0), (0.0, 0.02, 1.56), 0.036, 0.030, rings=4, segs=8, mat_idx=0)
    sb.add_limb((0.0, 0.56, 0.0), (0.0, 0.04, 1.54), 0.034, 0.028, rings=4, segs=8, mat_idx=0)
    sb.add_beveled_box((0.0, -0.11, 0.68), (0.72, 0.06, 0.06), bevel=0.006, mat_idx=0)

    # Thick coiled golden rice-straw target drum (center Z=1.10, facing -Y!)
    tc = Vector((0.0, -0.10, 1.10))
    sb.add_lathe([(0.40, -0.095), (0.42, 0.0), (0.40, 0.095)], segs=24, center=tc, rot_euler=(math.radians(90.0), 0.0, 0.0), mat_idx=2)
    # True circular painted Ming concentric target disc (ZERO square protrusion!)
    sb.add_planar_disc_patch((0.0, -0.198, 1.10), 0.395, rot_euler=(math.radians(90.0), 0.0, 0.0), thickness=0.014, segs=24, mat_idx=1)
    sb.build_object()
    p = os.path.join(OUT_DIR, "straw_target.glb")
    return cp.export_glb(p), p


def build_bush_clump():
    """Layered stylized tall wild mountain grass & sedge hiding clump (隐蔽高草丛, W ~1.1m, H ~0.78m)."""
    cp.reset_scene()
    mats = [
        cp.make_fabric_material("M_bc_deep", "#293E2B", "#162418", roughness=0.88, size=128, seed=1321, double_sided=True),
        cp.make_fabric_material("M_bc_mid", "#3F5634", "#24341E", roughness=0.86, size=128, seed=1323, double_sided=True),
        cp.make_fabric_material("M_bc_dry", "#746840", "#4A4126", roughness=0.90, size=128, seed=1325, double_sided=True),
    ]
    sb = cp.SculptBuilder("BushClump", mats)
    # Soft dense undergrowth mound at ground base (natural wild fern root cushion!)
    sb.add_ellipsoid((0.0, 0.0, 0.14), (0.42, 0.28, 0.16), u_segs=12, v_segs=6, mat_idx=0)
    sb.add_ellipsoid((-0.24, -0.04, 0.10), (0.26, 0.20, 0.12), u_segs=10, v_segs=5, mat_idx=0)
    sb.add_ellipsoid((0.26, 0.04, 0.11), (0.26, 0.20, 0.12), u_segs=10, v_segs=5, mat_idx=1)

    # 28 slender gracefully arching botanical sedge/grass blades (curved flat ribbon-fronds, NOT thick spikes!)
    import random
    rng = random.Random(1329)
    for k in range(28):
        ang = math.tau * (k / 28.0) + rng.uniform(-0.18, 0.18)
        r_base = rng.uniform(0.02, 0.34)
        cx = math.cos(ang) * r_base * 1.15
        cy = math.sin(ang) * r_base * 0.72
        h = rng.uniform(0.42, 0.78) * (1.0 - r_base * 0.45)
        reach = rng.uniform(0.18, 0.40)
        lx = math.cos(ang) * reach
        ly = math.sin(ang) * reach
        mi = 0 if k % 3 == 0 else (1 if k % 3 == 1 else 2)
        p0 = Vector((cx, cy, 0.02))
        p1 = Vector((cx + lx * 0.22, cy + ly * 0.22, h * 0.48))
        p2 = Vector((cx + lx * 0.65, cy + ly * 0.65, h * 0.88))
        p3 = Vector((cx + lx * 1.08, cy + ly * 1.08, h * 0.76))  # graceful drooping natural grass tip!
        sb.add_tube([p0, p1, p2, p3], [0.024, 0.020, 0.012, 0.003], segs=4, mat_idx=mi)
    sb.build_object()
    p = os.path.join(OUT_DIR, "bush_clump.glb")
    return cp.export_glb(p), p


def build_twig_pile():
    """Scattered snapping dry forest twigs & forked branches (枯枝簇)."""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_tw_bark", "#6E543C", "#3D2C1D", roughness=0.88, size=128, seed=1331),
        cp.make_wood_material("M_tw_pale", "#9E825E", "#6E573B", roughness=0.84, size=128, seed=1333),
    ]
    sb = cp.SculptBuilder("TwigPile", mats)
    branches = [
        ([(-0.34, -0.08, 0.018), (-0.08, 0.02, 0.032), (0.28, 0.12, 0.022)], [0.018, 0.014, 0.007], 0),
        ([(-0.08, 0.02, 0.032), (0.06, -0.14, 0.048), (0.18, -0.22, 0.028)], [0.012, 0.009, 0.005], 1),
        ([(-0.24, 0.16, 0.015), (0.04, 0.04, 0.042), (0.32, -0.08, 0.016)], [0.015, 0.012, 0.006], 1),
        ([(-0.18, -0.18, 0.014), (0.02, -0.02, 0.056), (0.16, 0.18, 0.036)], [0.011, 0.009, 0.005], 0),
        ([(0.02, -0.02, 0.056), (-0.10, 0.10, 0.095)], [0.008, 0.004], 1),
        ([(-0.28, 0.04, 0.020), (-0.04, -0.10, 0.038), (0.22, -0.15, 0.018)], [0.013, 0.010, 0.006], 0),
    ]
    for pts, rads, mi in branches:
        sb.add_tube(pts, rads, segs=6, mat_idx=mi)
    sb.build_object()
    p = os.path.join(OUT_DIR, "twig_pile.glb")
    return cp.export_glb(p), p


def build_museum_vitrine():
    """HERO ENDING PROP: Modern Ningcun Coastal Defense Memorial Hall glass showcase
    displaying Zhoushu's dark-indigo Ming sleeve remnant with the iconic 6-stitch light-hemp
    diagonal patch + '宁村所·周' bronze waist tally + bronze directional compass!"""
    cp.reset_scene()
    mats = [
        cp.make_wood_material("M_mv_base", "#2E2A28", "#1B1817", roughness=0.52, size=128, seed=1341),         # 0 sleek dark oak pedestal
        cp.make_metal_material("M_mv_bronze", "#6E5A3E", "#A68B60", metallic=0.80, roughness=0.34, seed=1343),# 1 architectural bronze trim
        cp.make_fabric_material("M_mv_linen", "#DDD4C2", "#BEB39E", roughness=0.88, size=128, seed=1345),     # 2 archival cream linen deck
        cp.make_zhoushu_patch_sleeve_material("M_mv_relic_sleeve", size=256),                                  # 3 HERO 6-stitch indigo sleeve!
        cp.make_tally_plaque_material("M_mv_tally", size=256),                                                 # 4 '宁村所·周' bronze tally!
        cp.make_compass_dial_material("M_mv_compass", size=256),                                               # 5 Ming bronze compass!
        cp.make_solid_material("M_mv_glass", "#EEF8FF", metallic=0.05, roughness=0.04, alpha=0.075),           # 6 crystal-clear museum glass!
        cp.make_solid_material("M_mv_lightbar", "#FFF4D8", roughness=0.2, emission_hex="#FFE0A6", emission_strength=3.8), # 7 museum gallery spotlight strip!
        cp.make_solid_material("M_mv_plaque", "#C8A464", metallic=0.72, roughness=0.35),                       # 8 brass museum label plaque
    ]
    sb = cp.SculptBuilder("MuseumVitrine", mats)
    # 1. Architectural Pedestal Base (1.32 m W x 0.78 m D x 0.96 m H, resting strictly at Z=0!)
    sb.add_beveled_box((0.0, 0.0, 0.04), (1.36, 0.82, 0.08), bevel=0.008, mat_idx=1)  # bronze plinth kick
    sb.add_beveled_box((0.0, 0.0, 0.50), (1.30, 0.76, 0.88), bevel=0.010, mat_idx=0)  # dark wood body
    sb.add_beveled_box((0.0, 0.0, 0.955), (1.34, 0.80, 0.036), bevel=0.006, mat_idx=1)  # bronze collar rim
    # Cream archival linen deck inside display case (Z = 0.98 m)
    sb.add_beveled_box((0.0, 0.0, 0.985), (1.22, 0.68, 0.032), bevel=0.004, mat_idx=2)

    # 2. HERO RELIC #1 (Left): Angled archival mount displaying Zhoushu's dark-indigo Ming sleeve remnant
    # with the unmistakable 6-STITCH LIGHT-HEMP DIAGONAL PATCH (crisp 256px normal-mapped relic!)
    sb.add_beveled_box((-0.26, 0.02, 1.13), (0.50, 0.36, 0.030), bevel=0.005, rot_euler=(math.radians(34.0), 0.0, 0.0), mat_idx=2)
    sb.add_planar_quad_patch((-0.26, 0.00, 1.152), 0.44, 0.30, rot_euler=(math.radians(-56.0), 0.0, 0.0), thickness=0.014, mat_idx=3)

    # 3. HERO RELIC #2 (Center-Right): '宁村所·周' Bronze Waist Tally on archival easel!
    sb.add_beveled_box((0.18, 0.04, 1.07), (0.14, 0.10, 0.14), bevel=0.004, mat_idx=2)
    sb.add_planar_quad_patch((0.18, 0.01, 1.16), 0.12, 0.185, rot_euler=(math.radians(-62.0), 0.0, 0.0), thickness=0.012, mat_idx=4)

    # 4. HERO RELIC #3 (Far Right): Ming '辨西' Bronze Compass on circular plinth
    sb.add_lathe([(0.088, 1.00), (0.098, 1.01), (0.098, 1.045)], segs=22, center=(0.44, -0.02, 0.0), mat_idx=1)
    sb.add_planar_disc_patch((0.44, -0.02, 1.048), 0.082, rot_euler=(0.0, 0.0, 0.0), thickness=0.005, segs=22, mat_idx=5)

    # Front brass museum title caption plaque
    sb.add_beveled_box((0.0, -0.27, 1.02), (0.28, 0.08, 0.018), bevel=0.003, rot_euler=(math.radians(28.0), 0.0, 0.0), mat_idx=8)

    # 5. Slim Bronze Corner Mullions, Warm Gallery LED Spotlight Bar & Crystal-Clear Glass Enclosure!
    for cx in (-0.64, 0.64):
        for cy in (-0.37, 0.37):
            sb.add_beveled_box((cx, cy, 1.445), (0.026, 0.026, 0.95), bevel=0.003, mat_idx=1)
    sb.add_beveled_box((0.0, 0.0, 1.915), (1.32, 0.78, 0.028), bevel=0.004, mat_idx=1)
    # Warm museum interior gallery light bar tucked cleanly under top frame illuminating relics!
    sb.add_beveled_box((0.0, -0.12, 1.892), (1.06, 0.04, 0.014), bevel=0.002, mat_idx=7)
    # Crystal-clear ultra-clean glass panes
    sb.add_beveled_box((0.0, -0.37, 1.44), (1.26, 0.006, 0.92), bevel=0.0, mat_idx=6)
    sb.add_beveled_box((0.0, 0.37, 1.44), (1.26, 0.006, 0.92), bevel=0.0, mat_idx=6)
    sb.add_beveled_box((-0.64, 0.0, 1.44), (0.006, 0.72, 0.92), bevel=0.0, mat_idx=6)
    sb.add_beveled_box((0.64, 0.0, 1.44), (0.006, 0.72, 0.92), bevel=0.0, mat_idx=6)

    sb.build_object()
    p = os.path.join(OUT_DIR, "museum_vitrine.glb")
    return cp.export_glb(p), p


def build_museum_lamp():
    """Pivoted antique-brass museum desk/gallery lamp (可旋铜台灯, h 0.48 m)."""
    cp.reset_scene()
    mats = [
        cp.make_metal_material("M_mlp_brass", "#BD944C", "#EAC67A", metallic=0.86, roughness=0.28, seed=1351),
        cp.make_metal_material("M_mlp_dark", "#3A342C", "#6E6458", metallic=0.72, roughness=0.42, seed=1353),
        cp.make_solid_material("M_mlp_bulb", "#FFF0C6", roughness=0.25, emission_hex="#FFD27A", emission_strength=4.2),
    ]
    sb = cp.SculptBuilder("MuseumLamp", mats)
    # Weighted stepped circular brass base (Z=0..0.042)
    sb.add_lathe([(0.105, 0.0), (0.102, 0.016), (0.082, 0.026), (0.056, 0.042)], segs=22, mat_idx=0)
    # Sleek curved gooseneck / pivoted museum brass stem
    sb.add_tube([
        (0.0, 0.0, 0.038), (0.0, 0.055, 0.22), (0.0, 0.068, 0.39),
        (0.0, 0.00, 0.475), (0.0, -0.095, 0.445), (0.0, -0.125, 0.395),
    ], 0.011, segs=10, mat_idx=0)
    # Swivel knurled joint knob
    sb.add_ellipsoid((0.0, 0.068, 0.39), (0.022, 0.018, 0.018), u_segs=10, v_segs=6, mat_idx=1)
    # Curved spun-brass domed gallery shade angled forward-downward
    shade_rot = (math.radians(-26.0), 0.0, 0.0)
    sb.add_lathe(
        [(0.115, -0.065), (0.102, -0.025), (0.072, 0.015), (0.032, 0.045), (0.018, 0.056)],
        segs=20, center=(0.0, -0.13, 0.375), rot_euler=shade_rot, mat_idx=0, cap_bot=False,
    )
    # Warm glowing inner bulb
    sb.add_ellipsoid((0.0, -0.145, 0.345), (0.032, 0.032, 0.036), u_segs=10, v_segs=6, mat_idx=2)
    sb.build_object()
    p = os.path.join(OUT_DIR, "museum_lamp.glb")
    return cp.export_glb(p), p


# ===================================================================== 29-33. 3D VFX PRIMITIVES

def build_vfx_orb():
    cp.reset_scene()
    mats = [cp.make_solid_material("M_vfx_orb", "#FFF0C8", roughness=0.25, emission_hex="#FFB848", emission_strength=3.6)]
    sb = cp.SculptBuilder("VfxOrb", mats)
    sb.add_ellipsoid((0, 0, 0), (0.18, 0.18, 0.18), u_segs=16, v_segs=10, mat_idx=0)
    sb.build_object()
    p = os.path.join(OUT_DIR, "vfx_orb.glb")
    return cp.export_glb(p), p


def build_vfx_ring():
    """Tapered beveled flat acoustic / shockwave ring lying in horizontal ground plane."""
    cp.reset_scene()
    mats = [cp.make_solid_material("M_vfx_ring", "#F5E4BE", roughness=0.30, emission_hex="#F0C678", emission_strength=2.2)]
    sb = cp.SculptBuilder("VfxRing", mats)
    sb.add_lathe([(0.38, 0.0), (0.44, 0.018), (0.50, 0.0), (0.44, -0.018), (0.38, 0.0)], segs=32, mat_idx=0, cap_bot=False, cap_top=False)
    sb.build_object()
    p = os.path.join(OUT_DIR, "vfx_ring.glb")
    return cp.export_glb(p), p


def build_vfx_shard():
    """Sculpted angular flying wood/ceramic splinter shard."""
    cp.reset_scene()
    mats = [cp.make_wood_material("M_vfx_shard", "#9A744C", "#563D24", roughness=0.78, size=64, seed=1401)]
    sb = cp.SculptBuilder("VfxShard", mats)
    sb.add_loft([
        [(0.0, -0.10, 0.0), (0.008, -0.08, 0.004), (0.0, -0.08, -0.006), (-0.008, -0.08, 0.004)],
        [(0.0, -0.01, 0.022), (0.032, 0.0, 0.004), (0.0, 0.0, -0.018), (-0.026, 0.0, 0.006)],
        [(0.0, 0.09, 0.004), (0.010, 0.09, 0.0), (0.0, 0.09, -0.005), (-0.010, 0.09, 0.0)],
    ], mat_idx=0, smooth=False)
    sb.build_object()
    p = os.path.join(OUT_DIR, "vfx_shard.glb")
    return cp.export_glb(p), p


def build_vfx_tracer():
    """Aerodynamic glowing projectile streak (细长流光弹道体) pointing glTF +Z (Blender -Y)."""
    cp.reset_scene()
    mats = [
        cp.make_solid_material("M_vfx_tracer_head", "#FFF8DC", roughness=0.15, emission_hex="#FFD86B", emission_strength=5.0),
        cp.make_solid_material("M_vfx_tracer_tail", "#FF8A28", roughness=0.25, emission_hex="#FF5A14", emission_strength=3.2),
    ]
    sb = cp.SculptBuilder("VfxTracer", mats)
    # Hot bright bullet head (-0.42 to -0.12)
    sb.add_lathe(
        [(0.004, -0.42), (0.026, -0.36), (0.030, -0.26), (0.022, -0.12)],
        segs=12, rot_euler=(math.radians(-90.0), 0.0, 0.0), mat_idx=0,
    )
    # Tapered glowing ember wake (-0.12 to +0.44)
    sb.add_lathe(
        [(0.022, -0.12), (0.016, 0.08), (0.009, 0.28), (0.002, 0.44)],
        segs=10, rot_euler=(math.radians(-90.0), 0.0, 0.0), mat_idx=1,
    )
    sb.build_object()
    p = os.path.join(OUT_DIR, "vfx_tracer.glb")
    return cp.export_glb(p), p


def build_vfx_smoke():
    """Soft organic multi-lobed sculpted low-poly gunpowder/steam puff (低模软面烟团)."""
    cp.reset_scene()
    mats = [cp.make_fabric_material("M_vfx_smoke", "#CFCBC2", "#9A968E", roughness=0.95, size=128, seed=1411, emission_boost=0.12)]
    sb = cp.SculptBuilder("VfxSmoke", mats)
    lobes = [
        ((0.0, 0.0, 0.0), (0.16, 0.16, 0.15)),
        ((0.11, -0.05, 0.06), (0.12, 0.11, 0.11)),
        ((-0.12, 0.04, 0.04), (0.13, 0.12, 0.12)),
        ((0.02, 0.10, -0.05), (0.11, 0.11, 0.10)),
        ((-0.05, -0.10, -0.04), (0.10, 0.10, 0.10)),
    ]
    for ctr, rads in lobes:
        sb.add_ellipsoid(ctr, rads, u_segs=12, v_segs=7, mat_idx=0)
    sb.build_object()
    p = os.path.join(OUT_DIR, "vfx_smoke.glb")
    return cp.export_glb(p), p


# ===================================================================== Contract & Main

PROP_CONTRACT = {
    "musket_standard.glb": {"sockets": ["muzzle_socket"], "anims": []},
    "musket_lantern.glb": {"sockets": ["muzzle_socket"], "anims": []},
    "musket_echo.glb": {"sockets": ["muzzle_socket"], "anims": []},
    "time_shuttler.glb": {"sockets": [], "anims": []},
    "cart_red_cloth.glb": {"sockets": [], "anims": ["idle", "roll"]},
    "copper_tally_pouch.glb": {"sockets": [], "anims": []},
    "lantern_ming.glb": {"sockets": [], "anims": []},
    "porridge_bowl.glb": {"sockets": [], "anims": []},
    "ledger_book.glb": {"sockets": [], "anims": []},
    "calligraphy_brush.glb": {"sockets": [], "anims": []},
    "ceramic_bottle.glb": {"sockets": [], "anims": []},
    "iron_basin.glb": {"sockets": [], "anims": []},
    "powder_keg.glb": {"sockets": [], "anims": []},
    "wooden_barricade.glb": {"sockets": [], "anims": []},
    "window_shutter.glb": {"sockets": [], "anims": []},
    "gate_winch.glb": {"sockets": [], "anims": ["idle", "spin"]},
    "gate_door.glb": {"sockets": [], "anims": []},
    "tower_door.glb": {"sockets": [], "anims": ["idle", "knock", "reply", "open"]},
    "arch_latch.glb": {"sockets": [], "anims": []},
    "pickup_ammo.glb": {"sockets": [], "anims": []},
    "pickup_wood.glb": {"sockets": [], "anims": []},
    "pickup_bell.glb": {"sockets": [], "anims": []},
    "pickup_shield.glb": {"sockets": [], "anims": []},
    "straw_target.glb": {"sockets": [], "anims": []},
    "bush_clump.glb": {"sockets": [], "anims": []},
    "twig_pile.glb": {"sockets": [], "anims": []},
    "museum_vitrine.glb": {"sockets": [], "anims": []},
    "museum_lamp.glb": {"sockets": [], "anims": []},
    "vfx_orb.glb": {"sockets": [], "anims": []},
    "vfx_ring.glb": {"sockets": [], "anims": []},
    "vfx_shard.glb": {"sockets": [], "anims": []},
    "vfx_tracer.glb": {"sockets": [], "anims": []},
    "vfx_smoke.glb": {"sockets": [], "anims": []},
}


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    builders = [
        build_musket_standard, build_musket_lantern, build_musket_echo, build_time_shuttler,
        build_cart_red_cloth, build_copper_tally_pouch, build_lantern_ming, build_porridge_bowl,
        build_ledger_book, build_calligraphy_brush, build_ceramic_bottle, build_iron_basin,
        build_powder_keg, build_wooden_barricade, build_window_shutter, build_gate_winch,
        build_gate_door, build_tower_door, build_arch_latch,
        build_pickup_ammo, build_pickup_wood, build_pickup_bell, build_pickup_shield,
        build_straw_target, build_bush_clump, build_twig_pile,
        build_museum_vitrine, build_museum_lamp,
        build_vfx_orb, build_vfx_ring, build_vfx_shard, build_vfx_tracer, build_vfx_smoke,
    ]
    total_raw = 0
    total_z = 0
    errors = []

    print("\n================ BUILDING 33 MING PROPS, WEAPONS & VFX ================")
    for fn in builders:
        _, path = fn()
        info = cp.inspect_glb(path)
        fname = info["file"]
        spec = PROP_CONTRACT[fname]
        total_raw += info["bytes"]
        total_z += info["zbytes"]

        missing_socks = [s for s in spec["sockets"] if s not in info["nodes"]]
        missing_anims = [a for a in spec["anims"] if a not in info["anims"]]
        if missing_socks:
            errors.append(f"{fname}: missing sockets {missing_socks}")
        if missing_anims:
            errors.append(f"{fname}: missing anims {missing_anims}")
        if info["has_morphs"] or info["has_draco"]:
            errors.append(f"{fname}: forbidden morph/draco detected!")

        print(
            f"[PROP] {fname:<24s} {info['bytes']/1024:6.1f}KB (z:{info['zbytes']/1024:5.1f}KB) "
            f"tris={info['tris']:4d} anims={len(info['anims']):2d} "
            f"dim=({info['width']:.2f}x{info['height']:.2f}x{info['depth']:.2f}m) imgs={info['images']}"
        )

    print(f"TOTAL PROPS ({len(builders)}): {total_raw/1024/1024:.2f} MB raw / {total_z/1024/1024:.2f} MB compressed")
    if errors:
        print("CONTRACT ERRORS:")
        for e in errors:
            print("  ERROR:", e)
        sys.exit(1)
    print("ALL 33 PROPS PASSED 100% CONTRACT VALIDATION!")


if __name__ == "__main__":
    main()
