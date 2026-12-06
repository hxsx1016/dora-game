#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build all 8 stylized Ming-era low-poly PBR skinned characters with full biomechanical
NLA animation libraries for 《向西守望》 (assets/models3d/chars/*.glb).

Artistic standard (Ming coastal garrison × Little Nightmares stylized sculpture):
  - Clean sloping Ming cloth shoulders, continuous surface-hugging right-lapel cross-collars (右衽交领),
    flared tunic skirts with zero trouser clip, sculpted Ming footwear with rounded soles (千层底),
    expressive faces with brow ridges, eyelids, gleaming iris catchlights, and authentic Ming headwear.
  - Zero Qing braids, zero modern tactical gear, zero fantasy glow.

Run via:
    /home/lvziw/.local/bin/blender -b --factory-startup --python tools/blender/build_characters.py
"""

import math
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ROOT_DIR = os.path.dirname(os.path.dirname(SCRIPT_DIR))
OUT_DIR = os.path.join(ROOT_DIR, "assets", "models3d", "chars")
sys.path.insert(0, SCRIPT_DIR)

import bpy
from mathutils import Euler, Vector
import common_pbr as cp


# ===================================================================== Shared Humanoid Proportions & Rig

def build_humanoid_proportions(total_h: float, is_child: bool = False, shoulder_w: float = None):
    if is_child:
        head_top = total_h - 0.042
        head_h = 0.228
        head_bot = head_top - head_h
        neck_z = head_bot - 0.022
        shoulder_z = neck_z - 0.042
        chest_z = shoulder_z - 0.068
        waist_z = shoulder_z - 0.175
        pelvis_z = waist_z - 0.055
        hip_z = pelvis_z - 0.032
        knee_z = hip_z * 0.50
        ankle_z = 0.052
        sh_half = (shoulder_w * 0.5) if shoulder_w else 0.135
        hip_half = 0.068
        elbow_z = shoulder_z - 0.145
        wrist_z = elbow_z - 0.130
        hand_end_z = wrist_z - 0.064
    else:
        head_top = total_h - 0.052
        head_h = total_h * 0.136
        head_bot = head_top - head_h
        neck_z = head_bot - total_h * 0.030
        shoulder_z = neck_z - total_h * 0.036
        chest_z = shoulder_z - total_h * 0.095
        waist_z = shoulder_z - total_h * 0.228
        pelvis_z = waist_z - total_h * 0.058
        hip_z = pelvis_z - total_h * 0.038
        knee_z = hip_z * 0.525
        ankle_z = 0.072
        sh_half = (shoulder_w * 0.5) if shoulder_w else (total_h * 0.128)
        hip_half = sh_half * 0.47
        elbow_z = shoulder_z - total_h * 0.165
        wrist_z = elbow_z - total_h * 0.148
        hand_end_z = wrist_z - total_h * 0.075

    return {
        "total_h": total_h,
        "head_top": head_top,
        "head_h": head_h,
        "head_bot": head_bot,
        "neck_z": neck_z,
        "shoulder_z": shoulder_z,
        "chest_z": chest_z,
        "waist_z": waist_z,
        "pelvis_z": pelvis_z,
        "hip_z": hip_z,
        "knee_z": knee_z,
        "ankle_z": ankle_z,
        "sh_half": sh_half,
        "hip_half": hip_half,
        "elbow_z": elbow_z,
        "wrist_z": wrist_z,
        "hand_end_z": hand_end_z,
        "is_child": is_child,
    }


def make_humanoid_bone_specs(p: dict, extra_bones: list = None):
    """Standard 20-26 bone GPU-skinned humanoid rig (strictly <= 32).
    Blender coords: Front = -Y, Up = +Z, Anatomical Right = -X, Anatomical Left = +X."""
    sh = p["sh_half"]
    hh = p["hip_half"]
    arm_x = sh * 0.96
    specs = [
        ("root", (0, 0, 0.0), (0, 0, 0.10), None),
        ("pelvis", (0, 0, p["pelvis_z"]), (0, 0, p["waist_z"]), "root"),
        ("spine", (0, 0, p["waist_z"]), (0, 0, p["chest_z"]), "pelvis"),
        ("chest", (0, 0, p["chest_z"]), (0, 0, p["neck_z"]), "spine"),
        ("neck", (0, 0, p["neck_z"]), (0, 0, p["head_bot"]), "chest"),
        ("head", (0, 0, p["head_bot"]), (0, 0, p["head_top"]), "neck"),
        # Anatomical Right arm (-X)
        ("clavicle_R", (-sh * 0.25, 0, p["shoulder_z"]), (-arm_x, 0, p["shoulder_z"] - 0.015), "chest"),
        ("upperarm_R", (-arm_x, 0, p["shoulder_z"] - 0.015), (-arm_x * 1.12, 0.01, p["elbow_z"]), "clavicle_R"),
        ("forearm_R", (-arm_x * 1.12, 0.01, p["elbow_z"]), (-arm_x * 1.15, -0.02, p["wrist_z"]), "upperarm_R"),
        ("hand_R", (-arm_x * 1.15, -0.02, p["wrist_z"]), (-arm_x * 1.15, -0.03, p["hand_end_z"]), "forearm_R"),
        # Anatomical Left arm (+X)
        ("clavicle_L", (sh * 0.25, 0, p["shoulder_z"]), (arm_x, 0, p["shoulder_z"] - 0.015), "chest"),
        ("upperarm_L", (arm_x, 0, p["shoulder_z"] - 0.015), (arm_x * 1.12, 0.01, p["elbow_z"]), "clavicle_L"),
        ("forearm_L", (arm_x * 1.12, 0.01, p["elbow_z"]), (arm_x * 1.15, -0.02, p["wrist_z"]), "upperarm_L"),
        ("hand_L", (arm_x * 1.15, -0.02, p["wrist_z"]), (arm_x * 1.15, -0.03, p["hand_end_z"]), "forearm_L"),
        # Anatomical Right leg (-X)
        ("thigh_R", (-hh, 0, p["hip_z"]), (-hh, -0.01, p["knee_z"]), "pelvis"),
        ("shin_R", (-hh, -0.01, p["knee_z"]), (-hh, 0.01, p["ankle_z"]), "thigh_R"),
        ("foot_R", (-hh, 0.01, p["ankle_z"]), (-hh, -0.14 if not p["is_child"] else -0.09, 0.02), "shin_R"),
        # Anatomical Left leg (+X)
        ("thigh_L", (hh, 0, p["hip_z"]), (hh, -0.01, p["knee_z"]), "pelvis"),
        ("shin_L", (hh, -0.01, p["knee_z"]), (hh, 0.01, p["ankle_z"]), "thigh_L"),
        ("foot_L", (hh, 0.01, p["ankle_z"]), (hh, -0.14 if not p["is_child"] else -0.09, 0.02), "shin_L"),
    ]
    if extra_bones:
        specs.extend(extra_bones)
    assert len(specs) <= 32, f"Bone budget exceeded: {len(specs)}"
    return specs


# ===================================================================== Refined Head & Facial Sculpt

def sculpt_stylized_head(
    sb: cp.SculptBuilder,
    p: dict,
    mat_skin: int,
    mat_hair: int,
    mat_eye_white: int,
    mat_eye_dark: int,
    mat_brow: int,
    mat_mouth: int,
    beard_mat: int = None,
    has_topknot: bool = True,
    under_helmet: bool = False,
    child_bangs: bool = False,
):
    """Refined stylized Ming portrait head: graceful brow-to-jaw sculpt, angular nose bridge,
    expressive eyes with upper lid lash & gleaming catchlight, crisp hairline never clipping headwear."""
    w_head = cp.w_rigid("head")
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hh = p["head_h"] * 0.5
    is_child = p["is_child"]
    rx = hh * (0.93 if is_child else 0.77)
    ry = hh * (0.94 if is_child else 0.85)
    rz = hh * 1.02

    # Smooth tapered neck
    neck_r = rx * (0.43 if is_child else 0.50)
    sb.add_limb(
        (0, 0.006, p["neck_z"] - 0.025), (0, 0.0, p["head_bot"] + 0.032),
        neck_r * 1.12, neck_r * 0.90, rings=4, segs=12, mat_idx=mat_skin,
        weights=cp.w_blend_z("chest", "neck", p["neck_z"] - 0.01, p["head_bot"] + 0.01),
    )

    if is_child:
        head_profile = [
            (0.34, -0.96, -0.08, 0.68),
            (0.72, -0.76, -0.05, 0.86),
            (0.95, -0.36, -0.01, 0.95),
            (1.01, 0.04, 0.00, 0.99),
            (0.99, 0.42, 0.02, 0.99),
            (0.89, 0.74, 0.03, 0.93),
            (0.62, 0.93, 0.03, 0.78),
            (0.24, 1.01, 0.03, 0.50),
        ]
    else:
        head_profile = [
            (0.30, -0.98, -0.10, 0.56),   # sculpted firm chin
            (0.62, -0.80, -0.06, 0.78),   # angular jaw
            (0.84, -0.46, -0.02, 0.89),   # cheek plane
            (0.95, -0.06, 0.00, 0.95),    # cheekbone
            (0.97, 0.28, 0.02, 0.97),     # brow ridge
            (0.92, 0.64, 0.03, 0.95),     # forehead
            (0.70, 0.88, 0.04, 0.84),     # upper skull
            (0.30, 1.00, 0.04, 0.58),     # crown
        ]

    segs = 20
    rings = []
    for rad_f, z_f, y_shift, depth_f in head_profile:
        ring = []
        for s in range(segs):
            a = math.tau * s / segs
            ca, sa = math.cos(a), math.sin(a)
            y_mod = 0.91 if sa < 0 else 1.05
            px = ca * rx * rad_f
            py = (sa * ry * rad_f * depth_f * y_mod) + y_shift * ry
            pz = hc_z + z_f * rz
            ring.append((px, py, pz))
        rings.append(ring)
    sb.add_loft(rings, mat_idx=mat_skin, cap_start=True, cap_end=True, smooth=True, weights=w_head)

    # Ears tucked gracefully against sides of head
    for side in (-1.0, 1.0):
        sb.add_ellipsoid(
            (side * rx * 0.94, 0.02 * ry, hc_z - 0.05 * rz),
            (rx * 0.14, ry * 0.18, rz * 0.23),
            u_segs=10, v_segs=6, rot_euler=(0, 0, side * 0.22),
            mat_idx=mat_skin, weights=w_head,
        )

    # Refined Nose (gentle cute button on child; sculpted angular bridge on adult!)
    nose_y = -ry * (0.87 if is_child else 0.86)
    if is_child:
        sb.add_ellipsoid(
            (0.0, nose_y - 0.009, hc_z - 0.12 * rz),
            (rx * 0.11, ry * 0.11, rz * 0.10), u_segs=10, v_segs=6, mat_idx=mat_skin, weights=w_head,
        )
    else:
        # Tapered anatomical Ming nose bridge from brow down to nasal tip
        sb.add_limb(
            (0.0, nose_y - 0.002, hc_z + 0.14 * rz),
            (0.0, nose_y - 0.017, hc_z - 0.13 * rz),
            rx * 0.075, rx * 0.115, rings=4, segs=8, flatten=(0.95, 1.15),
            mat_idx=mat_skin, weights=w_head,
        )

    # Expressive Eyes with upper-lid contour + dark iris + bright specular catchlight!
    eye_z = hc_z + (0.02 if is_child else 0.07) * rz
    eye_x = rx * (0.37 if is_child else 0.35)
    eye_y = -ry * (0.82 if is_child else 0.80)
    es = rx * (0.175 if is_child else 0.125)

    for side in (-1.0, 1.0):
        # Sclera almond slightly recessed
        sb.add_ellipsoid(
            (side * eye_x, eye_y, eye_z),
            (es * 1.12, es * 0.45, es * (0.94 if is_child else 0.68)),
            u_segs=10, v_segs=6, rot_euler=(0, 0, -side * 0.16),
            mat_idx=mat_eye_white, weights=w_head,
        )
        # Dark iris
        sb.add_ellipsoid(
            (side * eye_x * 0.99, eye_y - es * 0.34, eye_z),
            (es * 0.72, es * 0.30, es * (0.80 if is_child else 0.60)),
            u_segs=10, v_segs=6, mat_idx=mat_eye_dark, weights=w_head,
        )
        # Gleaming tiny catchlight spark (instantly gives Pixar/stylized life!)
        sb.add_ellipsoid(
            (side * eye_x * 0.99 - es * 0.24, eye_y - es * 0.56, eye_z + es * 0.24),
            (es * 0.22, es * 0.12, es * 0.22),
            u_segs=6, v_segs=4, mat_idx=mat_eye_white, weights=w_head,
        )
        # Upper eyelid lash arch
        sb.add_tube(
            [
                (side * eye_x - es * 1.05, eye_y - es * 0.22, eye_z + es * (0.55 if is_child else 0.38)),
                (side * eye_x, eye_y - es * 0.46, eye_z + es * (0.88 if is_child else 0.66)),
                (side * eye_x + es * 1.05, eye_y - es * 0.20, eye_z + es * (0.52 if is_child else 0.36)),
            ],
            es * 0.18, segs=6, mat_idx=mat_eye_dark, weights=w_head,
        )
        # Refined expressive eyebrows sitting cleanly ABOVE eyes!
        brow_z = eye_z + es * (1.52 if is_child else 1.44)
        if not is_child:
            # Noble Ming sword-brows (剑眉): slightly angled upward toward temples with crisp taper!
            sb.add_tube(
                [
                    (side * (eye_x - es * 0.98), eye_y - es * 0.28, brow_z - es * 0.14),
                    (side * (eye_x + es * 0.10), eye_y - es * 0.36, brow_z + es * 0.14),
                    (side * (eye_x + es * 1.15), eye_y - es * 0.12, brow_z + es * 0.24),
                ],
                [es * 0.24, es * 0.26, es * 0.14], segs=6, mat_idx=mat_brow, weights=w_head,
            )
        else:
            sb.add_tube(
                [
                    (side * (eye_x - es * 0.95), eye_y - es * 0.22, brow_z + es * 0.08),
                    (side * eye_x, eye_y - es * 0.36, brow_z + es * 0.22),
                    (side * (eye_x + es * 1.02), eye_y - es * 0.16, brow_z - es * 0.04),
                ],
                es * 0.20, segs=6, mat_idx=mat_brow, weights=w_head,
            )

    # Subtle recessed natural mouth lip crease (warm skin-blended, zero protruding capsule!)
    mouth_z = hc_z - (0.42 if is_child else 0.44) * rz
    mouth_y = -ry * (0.82 if is_child else 0.785)
    mw = rx * (0.20 if is_child else 0.22)
    smile = 0.005 if is_child else -0.001
    lip_r = rx * (0.040 if is_child else 0.028)
    sb.add_tube(
        [(-mw, mouth_y + 0.006, mouth_z + smile), (0.0, mouth_y - 0.001, mouth_z), (mw, mouth_y + 0.006, mouth_z + smile)],
        [lip_r * 0.65, lip_r, lip_r * 0.65], segs=6, mat_idx=mat_mouth, weights=w_head,
    )

    # Sculpted Ming hair cap (slightly tucked inward under helmets/caps so ZERO clipping!)
    cap_scale = 0.94 if under_helmet else 1.04
    h_prof = [
        (0.92, -0.34, 0.18),
        (1.00, 0.06, 0.14),
        (1.03, 0.48, 0.07),
        (0.98, 0.78, 0.04),
        (0.72, 0.98, 0.04),
        (0.30, 1.06, 0.04),
    ]
    hair_rings = []
    for rad_f, z_f, y_sh in h_prof:
        ring = []
        for s in range(18):
            a = math.tau * s / 18
            ca, sa = math.cos(a), math.sin(a)
            if z_f < 0.46 and sa < -0.08:
                py = max(sa * ry * rad_f, -0.04 * ry) + y_sh * ry * 0.5
                px = ca * rx * rad_f * cap_scale
            else:
                px = ca * rx * rad_f * cap_scale
                py = sa * ry * rad_f * cap_scale + y_sh * ry
            # If under helmet, keep crown cleanly inside helmet volume
            pz = hc_z + z_f * rz * (0.94 if under_helmet and z_f > 0.45 else 1.0)
            ring.append((px, py, pz))
        hair_rings.append(ring)
    sb.add_loft(hair_rings, mat_idx=mat_hair, cap_start=False, cap_end=True, smooth=True, weights=w_head)

    if child_bangs:
        # Sleek sculpted curved child fringe sweeping cleanly across forehead!
        bang_rings = []
        for row_t, z_off, rad_sc in [(0.0, 0.76, 1.00), (0.5, 0.56, 1.05), (1.0, 0.40, 1.02)]:
            ring = []
            for k in range(11):
                u = k / 10.0  # 0..1 across forehead
                ang = math.radians(-148.0 + u * 116.0)
                # Gentle scalloped fringe edge at bottom
                scallop = -0.05 * abs(math.sin(u * math.pi * 3.0)) * row_t
                px = math.cos(ang) * rx * rad_sc * 1.03
                py = math.sin(ang) * ry * rad_sc * 0.98
                pz = hc_z + (z_off + scallop) * rz
                ring.append((px, py, pz))
            bang_rings.append(ring)
        # Turn fringe strip into sleek layered hair locks
        for k in range(len(bang_rings[0]) - 1):
            p0 = Vector(bang_rings[0][k])
            p1 = Vector(bang_rings[1][k])
            p2 = Vector(bang_rings[2][k])
            sb.add_tube([p0, p1, p2], [0.014, 0.015, 0.008], segs=6, mat_idx=mat_hair, weights=w_head)

    if has_topknot:
        sb.add_ellipsoid(
            (0.0, 0.10 * ry, hc_z + 1.07 * rz),
            (rx * 0.34, ry * 0.34, rz * 0.30),
            u_segs=12, v_segs=7, mat_idx=mat_hair, weights=w_head,
        )

    if beard_mat is not None:
        # Dignified elderly Ming mustache & tapered chin beard
        sb.add_tube(
            [(-rx * 0.32, -ry * 0.80, hc_z - 0.42 * rz), (0.0, -ry * 0.87, hc_z - 0.34 * rz), (rx * 0.32, -ry * 0.80, hc_z - 0.42 * rz)],
            [0.008, 0.012, 0.008], segs=6, mat_idx=beard_mat, weights=w_head,
        )
        sb.add_limb(
            (0.0, -ry * 0.72, hc_z - 0.56 * rz),
            (0.0, -ry * 0.79, hc_z - 1.18 * rz),
            rx * 0.36, rx * 0.12, rings=5, segs=10, bulge=0.10, flatten=(1.0, 0.60),
            mat_idx=beard_mat, weights=w_head,
        )


# ===================================================================== Refined Ming Tunic & Right-Lapel Collar

def sculpt_ming_torso_and_tunic(
    sb: cp.SculptBuilder,
    p: dict,
    mat_tunic: int,
    mat_collar: int,
    mat_belt: int,
    mat_buckle: int = None,
    tunic_hem_z: float = None,
    slim_factor: float = 1.0,
    has_skirt_bones: bool = True,
    quilted: bool = False,
):
    """Sculpted Ming short jacket (短袄 / 战袄) with graceful sloping shoulders, continuous
    surface-hugging right-lapel cross-collar (右衽交领), and generous A-line skirt hem."""
    sh = p["sh_half"]
    hh = p["hip_half"]
    is_child = p["is_child"]
    hem_z = tunic_hem_z if tunic_hem_z is not None else (p["hip_z"] - (0.12 if is_child else 0.20))

    w_torso = cp.w_chain_3z("pelvis", p["pelvis_z"], "spine", p["waist_z"], "chest", p["chest_z"])
    cx = sh * 0.94 * slim_factor
    cy = (0.095 if is_child else 0.132) * (1.10 if quilted else 1.0)
    wx = hh * (1.36 if is_child else 1.42) * slim_factor
    wy = cy * 0.86

    # Graceful sloping Ming shoulder-to-waist profile
    torso_specs = [
        (wx * 1.08, wy * 1.04, p["pelvis_z"] - 0.02, 0.0),
        (wx * 0.96, wy * 0.94, p["waist_z"], 0.0),
        (cx * 0.94, cy * 0.96, p["chest_z"], -0.008),
        (cx * 1.02, cy * 0.98, p["shoulder_z"] - 0.015, -0.005),
        (cx * 0.78, cy * 0.78, p["shoulder_z"] + 0.024, 0.004),
        (sh * 0.36, cy * 0.52, p["neck_z"] + 0.008, 0.004),
    ]

    def sample_torso_surface(z_val: float, angle_rad: float, pad: float = 0.009):
        """Exact point hugging the outer torso loft at height z_val and azimuth angle_rad."""
        # Clamp and linearly interpolate between torso_specs rows
        if z_val <= torso_specs[0][2]:
            rx, ry, _, yo = torso_specs[0]
        elif z_val >= torso_specs[-1][2]:
            rx, ry, _, yo = torso_specs[-1]
        else:
            rx, ry, _, yo = torso_specs[0]
            for i in range(len(torso_specs) - 1):
                z0, z1 = torso_specs[i][2], torso_specs[i + 1][2]
                if z0 <= z_val <= z1:
                    t = (z_val - z0) / max(z1 - z0, 1e-5)
                    rx = torso_specs[i][0] + (torso_specs[i + 1][0] - torso_specs[i][0]) * t
                    ry = torso_specs[i][1] + (torso_specs[i + 1][1] - torso_specs[i][1]) * t
                    yo = torso_specs[i][3] + (torso_specs[i + 1][3] - torso_specs[i][3]) * t
                    break
        ca, sa = math.cos(angle_rad), math.sin(angle_rad)
        sq = 1.0 + 0.05 * math.cos(2.0 * angle_rad)
        return Vector((ca * (rx * sq + pad), sa * (ry + pad) + yo, z_val))

    segs = 20
    rings = []
    for rx, ry, z, y_off in torso_specs:
        ring = []
        for s in range(segs):
            a = math.tau * s / segs
            ca, sa = math.cos(a), math.sin(a)
            sq = 1.0 + 0.05 * math.cos(2.0 * a)
            ring.append((ca * rx * sq, sa * ry + y_off, z))
        rings.append(ring)
    sb.add_loft(rings, mat_idx=mat_tunic, cap_start=True, cap_end=True, smooth=True, uv_u_scale=1.6, weights=w_torso)

    # CONTINUOUS SURFACE-HUGGING MING RIGHT-LAPEL CROSS-COLLAR (右衽交领)!
    # Wraps cleanly around nape -> left collar (+X) -> diagonally across chest to right waist (-X) with ZERO clipping!
    col_r = 0.011 if is_child else 0.015
    nz = p["neck_z"] + 0.008
    wz = p["waist_z"] + 0.025
    # Neck ring back & sides (from right front neck around back to left front neck)
    neck_pts = [sample_torso_surface(nz, math.radians(deg), pad=0.009) for deg in (-55, -20, 20, 60, 90, 120, 160, 200, 232)]
    # Diagonal top overlap running smoothly along torso surface from left neck (-55? Wait: -Y is -90 deg! Left +X is 0 deg, Right -X is -180 deg!)
    # Let's verify angles! cos(a) = X, sin(a) = Y:
    #   Front (-Y) = -90 deg; Left (+X) = 0 deg; Back (+Y) = +90 deg; Right (-X) = +180 / -180 deg!
    # So nape goes from right-front (-130 deg) around back (+180 -> +90 -> 0 deg) to left-front (-52 deg)!
    nape_degs = [-132, -165, 160, 125, 90, 55, 20, -18, -54]
    outer_lapel = [sample_torso_surface(nz, math.radians(d), pad=0.009) for d in nape_degs]
    # Now continue diagonally down the front chest surface from left-neck (-54 deg, nz) to right-waist (-142 deg, wz)!
    for k in range(1, 7):
        t = k / 6.0
        z_k = nz + (wz - nz) * t
        ang_k = math.radians(-54.0 + (-144.0 - (-54.0)) * t)
        outer_lapel.append(sample_torso_surface(z_k, ang_k, pad=0.008))
    sb.add_tube(outer_lapel, col_r, segs=8, mat_idx=mat_collar, weights=w_torso)

    # Shorter inner right lapel running from right-neck (-132 deg, nz) diagonally to meet center-chest (-92 deg)!
    inner_lapel = []
    for k in range(5):
        t = k / 4.0
        z_k = nz + ((p["chest_z"] + 0.01) - nz) * t
        ang_k = math.radians(-132.0 + (-92.0 - (-132.0)) * t)
        inner_lapel.append(sample_torso_surface(z_k, ang_k, pad=0.006))
    sb.add_tube(inner_lapel, col_r * 0.88, segs=8, mat_idx=mat_collar, weights=w_torso)

    # Waist sash / Ming belt (束带)
    belt_h = 0.044 if is_child else 0.066
    sb.add_lathe(
        [
            (wx * 1.02, p["waist_z"] - belt_h * 0.52),
            (wx * 1.09, p["waist_z"] - belt_h * 0.34),
            (wx * 1.10, p["waist_z"] + belt_h * 0.34),
            (wx * 1.03, p["waist_z"] + belt_h * 0.52),
        ],
        segs=20, scale_xy=(1.0, (wy / max(wx, 1e-4)) * 1.04),
        mat_idx=mat_belt, weights=cp.w_blend_z("pelvis", "spine", p["pelvis_z"], p["waist_z"] + 0.05),
    )
    if mat_buckle is not None:
        sb.add_beveled_box(
            (0.0, -wy * 1.10, p["waist_z"]),
            (0.050 if not is_child else 0.030, 0.018, belt_h * 0.88),
            bevel=0.004, mat_idx=mat_buckle, smooth=True, weights=cp.w_rigid("spine"),
        )
    # Soft knotted hanging sash tails
    for idx_t, (tx, tl) in enumerate([(wx * 0.34, 0.14 if is_child else 0.21), (wx * 0.50, 0.11 if is_child else 0.17)]):
        sb.add_tube(
            [
                (tx, -wy * 1.08, p["waist_z"] - 0.01),
                (tx + 0.012 * (idx_t + 1), -wy * 1.18, p["waist_z"] - tl * 0.55),
                (tx + 0.020 * (idx_t + 1), -wy * 1.24, p["waist_z"] - tl),
            ],
            [0.011 if is_child else 0.016, 0.013 if is_child else 0.018, 0.009 if is_child else 0.013],
            segs=6, mat_idx=mat_belt,
            weights=cp.w_rigid("tunic_F" if has_skirt_bones else "pelvis"),
        )

    # Generous flared Ming short jacket skirt (ZERO trouser clipping!)
    skirt_top = p["waist_z"] - belt_h * 0.28
    flare_x = 1.46 if is_child else (1.28 if slim_factor < 0.96 else 1.36)
    flare_y = 1.34 if is_child else (1.20 if slim_factor < 0.96 else 1.28)
    n_s = 5
    sk_rings = []
    for i in range(n_s):
        t = i / (n_s - 1)
        z = skirt_top + (hem_z - skirt_top) * t
        rx = wx * (1.14 + (flare_x - 1.14) * (t ** 0.85))
        ry = wy * (1.12 + (flare_y - 1.12) * (t ** 0.85))
        ring = []
        for s in range(20):
            a = math.tau * s / 20
            pleat = 1.0 + 0.032 * math.sin(a * 6.0) * t
            ring.append((math.cos(a) * rx * pleat, math.sin(a) * ry * pleat, z))
        sk_rings.append(ring)

    def skirt_weight(co: Vector):
        t = max(0.0, min(1.0, (skirt_top - co.z) / max(skirt_top - hem_z, 1e-4)))
        if has_skirt_bones:
            b = "tunic_F" if co.y < 0.0 else "tunic_B"
            return {"pelvis": 1.0 - t * 0.72, b: t * 0.72}
        leg_b = "thigh_L" if co.x >= 0.0 else "thigh_R"
        return {"pelvis": 1.0 - t * 0.50, leg_b: t * 0.50}

    sb.add_loft(sk_rings, mat_idx=mat_tunic, cap_start=False, cap_end=False, smooth=True, uv_u_scale=1.6, weights=skirt_weight)
    # Matching hem trim ring directly extending from bottom skirt ring (zero Z-fighting!)
    trim_top = [Vector(pt) * Vector((1.012, 1.012, 1.0)) + Vector((0, 0, 0.018)) for pt in sk_rings[-1]]
    trim_bot = [Vector(pt) * Vector((1.015, 1.015, 1.0)) + Vector((0, 0, -0.002)) for pt in sk_rings[-1]]
    sb.add_loft([trim_bot, trim_top], mat_idx=mat_collar, cap_start=False, cap_end=False, smooth=True, weights=skirt_weight)


# ===================================================================== Refined Limbs, Sleeves & Ming Cloth Boots

def sculpt_humanoid_limbs(
    sb: cp.SculptBuilder,
    p: dict,
    mat_sleeve: int,
    mat_cuff: int,
    mat_skin: int,
    mat_pants: int,
    mat_wrap: int,
    mat_boot: int,
    mat_sole: int,
    left_forearm_mat: int = None,
    rolled_sleeves: bool = False,
    boot_rim_bright: bool = False,
    wide_sleeves: bool = False,
):
    sh = p["sh_half"]
    hh = p["hip_half"]
    is_child = p["is_child"]
    arm_x = sh * 0.96
    arm_r = (0.038 if is_child else 0.054) * (1.16 if wide_sleeves else 1.0)
    wrist_r = (0.026 if is_child else 0.038) * (1.16 if wide_sleeves else 1.0)

    for side, sfx in ((-1.0, "R"), (1.0, "L")):
        # Natural tucked shoulder seam (NOT bulbous Popeye pads!)
        p_sh_in = Vector((side * sh * 0.72, 0.0, p["shoulder_z"] - 0.005))
        p_sh = Vector((side * arm_x, 0.0, p["shoulder_z"] - 0.015))
        p_el = Vector((side * arm_x * 1.12, 0.01, p["elbow_z"]))
        p_wr = Vector((side * arm_x * 1.15, -0.02, p["wrist_z"]))
        p_hd = Vector((side * arm_x * 1.15, -0.03, p["hand_end_z"]))

        # Smooth sloping deltoid-to-shoulder transition (tucked cleanly into tunic chest!)
        sb.add_limb(
            p_sh_in, p_el, arm_r * 1.10, arm_r * 0.89, rings=6, segs=12, bulge=0.05,
            mat_idx=mat_sleeve,
            weights=cp.w_blend_segment("chest", f"upperarm_{sfx}", p_sh, Vector((side, 0, -0.45)), 0.055),
        )

        # Smooth overlapping elbow & forearm sleeve
        fa_mat = left_forearm_mat if (sfx == "L" and left_forearm_mat is not None) else (mat_skin if rolled_sleeves else mat_sleeve)
        p_mid = p_el.lerp(p_wr, 0.56)
        p_el_ov = p_sh.lerp(p_el, 0.92)
        sb.add_limb(
            p_el_ov, p_mid if not rolled_sleeves else p_wr,
            arm_r * 0.88, wrist_r * (1.06 if not rolled_sleeves else 0.90),
            rings=5, segs=12, bulge=0.05, mat_idx=fa_mat,
            weights=cp.w_blend_segment(f"upperarm_{sfx}", f"forearm_{sfx}", p_el, (p_wr - p_el), 0.038),
        )
        # Hemp bracer / rolled sleeve cuff (护臂 / 袖口)
        sb.add_limb(
            p_mid, p_wr, wrist_r * 1.14, wrist_r * 0.95, rings=4, segs=12, bulge=0.04,
            mat_idx=mat_cuff, weights=cp.w_rigid(f"forearm_{sfx}"),
        )

        # Refined stylized hand (smooth palm + curved finger silhouette + natural tucked thumb)
        hand_r = 0.023 if is_child else 0.032
        p_knuc = p_wr.lerp(p_hd, 0.58)
        sb.add_limb(
            p_wr, p_knuc, hand_r * 0.88, hand_r * 0.92, rings=3, segs=10, flatten=(0.68, 1.05),
            mat_idx=mat_skin, weights=cp.w_rigid(f"hand_{sfx}"),
        )
        sb.add_limb(
            p_knuc, p_hd + Vector((-side * 0.008, -0.008, 0.0)), hand_r * 0.88, hand_r * 0.52,
            rings=3, segs=10, flatten=(0.62, 1.02), mat_idx=mat_skin, weights=cp.w_rigid(f"hand_{sfx}"),
        )
        p_th0 = p_wr.lerp(p_knuc, 0.45) + Vector((-side * hand_r * 0.45, -hand_r * 0.55, 0.0))
        p_th1 = p_th0 + Vector((-side * hand_r * 0.30, -hand_r * 0.58, -hand_r * 0.62))
        sb.add_limb(p_th0, p_th1, hand_r * 0.34, hand_r * 0.24, rings=3, segs=8, mat_idx=mat_skin, weights=cp.w_rigid(f"hand_{sfx}"))

        # Legs: Ming trousers -> cloth leg bindings (绑腿) -> Sculpted rounded Ming cloth boots (千层底布靴)
        p_hp = Vector((side * hh, 0.0, p["hip_z"] + 0.03))
        p_kn = Vector((side * hh, -0.01, p["knee_z"]))
        p_an = Vector((side * hh, 0.01, p["ankle_z"]))
        thigh_r = 0.052 if is_child else 0.076
        knee_r = 0.042 if is_child else 0.060
        ankle_r = 0.032 if is_child else 0.044

        sb.add_limb(
            p_hp, p_kn, thigh_r, knee_r, rings=5, segs=12, bulge=0.08, flatten=(0.96, 1.04),
            mat_idx=mat_pants,
            weights=cp.w_blend_segment(f"thigh_{sfx}", f"shin_{sfx}", p_kn, (p_kn - p_hp), 0.055),
        )
        p_wrap_top = p_kn.lerp(p_an, 0.22)
        sb.add_limb(
            p_kn, p_wrap_top, knee_r * 1.00, knee_r * 0.88, rings=3, segs=12,
            mat_idx=mat_pants,
            weights=cp.w_blend_segment(f"thigh_{sfx}", f"shin_{sfx}", p_kn, (p_an - p_kn), 0.05),
        )
        sb.add_limb(
            p_wrap_top, p_an, knee_r * 0.85, ankle_r, rings=5, segs=12, bulge=0.05,
            mat_idx=mat_wrap,
            weights=cp.w_blend_z(f"foot_{sfx}", f"shin_{sfx}", p["ankle_z"], p["ankle_z"] + 0.07),
        )

        # Sculpted rounded Ming Cloth Boot with organic curved sole (千层底) strictly at Z = 0.000!
        boot_len = 0.145 if is_child else 0.225
        boot_w = 0.066 if is_child else 0.090
        sole_h = 0.015 if is_child else 0.022
        upper_h = 0.048 if is_child else 0.068
        foot_cy = -boot_len * 0.22
        w_ft = cp.w_rigid(f"foot_{sfx}")

        # Smooth oval-footed layered cloth sole (ZERO boxy slabs!)
        sb.add_lathe(
            [(boot_w * 0.48, 0.0), (boot_w * 0.50, sole_h * 0.5), (boot_w * 0.48, sole_h)],
            segs=16, center=(side * hh, foot_cy, 0.0), scale_xy=(1.0, boot_len / boot_w),
            mat_idx=mat_sole, weights=w_ft,
        )
        # Sculpted rounded boot upper + upturned Ming toe
        sb.add_ellipsoid(
            (side * hh, foot_cy - boot_len * 0.03, sole_h + upper_h * 0.40),
            (boot_w * 0.48, boot_len * 0.48, upper_h * 0.52),
            u_segs=14, v_segs=7, mat_idx=mat_boot, weights=w_ft,
        )
        sb.add_limb(
            (side * hh, 0.01, sole_h + upper_h * 0.45),
            (side * hh, 0.01, p["ankle_z"] + (0.035 if not is_child else 0.02)),
            ankle_r * 1.12, ankle_r * 1.05, rings=3, segs=10,
            mat_idx=mat_boot, weights=w_ft,
        )
        if boot_rim_bright:
            sb.add_ellipsoid(
                (side * hh, foot_cy - boot_len * 0.40, sole_h + upper_h * 0.20),
                (boot_w * 0.36, boot_len * 0.14, upper_h * 0.20),
                u_segs=10, v_segs=6, mat_idx=mat_sole, weights=w_ft,
            )


# ===================================================================== Biomechanical Animation Helpers

def _leg_cycle(phase_rad: float, stride_deg: float, swing_knee: float, stance_knee: float):
    s = math.sin(phase_rad)
    c = math.cos(phase_rad)
    hip_rx = -s * stride_deg
    swing_lift = max(0.0, c)
    push_bend = max(0.0, -c) * 0.30
    strike_cush = max(0.0, s - 0.35) * 0.26
    knee_rx = swing_knee * (swing_lift ** 1.15) + stance_knee * (push_bend + strike_cush)
    foot_rx = -knee_rx * 0.38 + s * (stride_deg * 0.25)
    return hip_rx, knee_rx, foot_rx


def _pose(loc=None, rot=None):
    return (loc, rot)


# ===================================================================== 1. ZHOUSHU (1.69 m, 18 anims, 4 sockets)

def build_zhoushu():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.69, is_child=False, shoulder_w=0.47)

    mats = [
        cp.make_fabric_material("M_zs_indigo", "#2D425C", "#1D2C40", mud_bottom=0.22, size=256, seed=101),  # 0 tunic
        cp.make_fabric_material("M_zs_hemp", "#D6C4A2", "#A39070", size=128, seed=103),                     # 1 collar/wraps/patch
        cp.make_zhoushu_patch_sleeve_material("M_zs_patch_sleeve", size=256),                               # 2 HERO 6-stitch patch sleeve!
        cp.make_metal_material("M_zs_iron", "#4E5762", "#8E99A6", metallic=0.84, roughness=0.38, seed=105), # 3 plain iron helmet
        cp.make_fabric_material("M_zs_plume", "#962B24", "#5F1B16", size=128, seed=107),                    # 4 dark-red short plume
        cp.make_skin_material("M_zs_skin", "#D6A17C", "#BA7E5E", seed=109),                                 # 5 skin
        cp.make_solid_material("M_zs_hair", "#261B15", roughness=0.52),                                     # 6 deep-brown hair & heroic sword brows
        cp.make_solid_material("M_zs_eye_w", "#EEE8DC", roughness=0.25),                                    # 7 eye white / catchlight
        cp.make_solid_material("M_zs_eye_d", "#151110", roughness=0.16),                                    # 8 iris / lashes
        cp.make_solid_material("M_zs_mouth", "#9A624E", roughness=0.72),                                    # 9 natural warm-skin lip tone
        cp.make_fabric_material("M_zs_pants", "#24303E", "#17202B", mud_bottom=0.30, size=128, seed=111),   # 10 trousers
        cp.make_wood_material("M_zs_belt", "#4D3624", "#2D1E13", roughness=0.68, size=128, seed=113),       # 11 leather belt
        cp.make_metal_material("M_zs_bronze", "#AE8748", "#E0BC72", metallic=0.80, roughness=0.36, seed=115),# 12 bronze buckle
        cp.make_fabric_material("M_zs_boot", "#2A2420", "#1A1614", size=128, seed=117),                     # 13 cloth boot
        cp.make_solid_material("M_zs_sole", "#8F826C", roughness=0.88),                                     # 14 muted hemp cloth sole
        cp.make_solid_material("M_zs_stitch_thread", "#F8F0DE", roughness=0.82),                            # 15 crisp 3D hemp thread
    ]

    extra_bones = [
        ("tunic_F", (0, -0.09, p["waist_z"] - 0.03), (0, -0.11, p["hip_z"] - 0.20), "pelvis"),
        ("tunic_B", (0, 0.09, p["waist_z"] - 0.03), (0, 0.11, p["hip_z"] - 0.20), "pelvis"),
        ("plume", (0, 0.01, p["head_top"] + 0.03), (0, 0.09, p["head_top"] + 0.01), "head"),
    ]
    arm = cp.create_armature("Zhoushu_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("Zhoushu", mats)

    sculpt_stylized_head(sb, p, mat_skin=5, mat_hair=6, mat_eye_white=7, mat_eye_dark=8, mat_brow=6, mat_mouth=9, has_topknot=False, under_helmet=True)

    # Ming Plain Iron Helmet (素铁盔) lifted +1.8cm at brow to reveal heroic sword-brows & steady eyes!
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hh = p["head_h"] * 0.5
    rx, ry = hh * 0.79, hh * 0.87
    w_head = cp.w_rigid("head")
    helmet_base_z = hc_z + hh * 0.40
    helmet_top_z = p["total_h"] - 0.036

    sb.add_lathe(
        [
            (rx * 1.24, helmet_base_z - 0.006),
            (rx * 1.15, helmet_base_z + 0.008),
            (rx * 1.10, helmet_base_z + 0.036),
            (rx * 1.01, helmet_base_z + 0.072),
            (rx * 0.78, helmet_top_z - 0.028),
            (rx * 0.40, helmet_top_z - 0.006),
            (rx * 0.16, helmet_top_z),
        ],
        segs=22, center=(0, 0.006, 0), scale_xy=(1.0, ry / rx * 1.04),
        mat_idx=3, cap_bot=False, cap_top=True, weights=w_head,
    )
    # Slightly raised forged iron brow visor letting upper eyes & sword-brows shine cleanly!
    sb.add_beveled_box(
        (0.0, -ry * 1.10, helmet_base_z + 0.006),
        (rx * 1.54, 0.042, 0.010), bevel=0.003, rot_euler=(0.06, 0, 0),
        mat_idx=3, smooth=True, weights=w_head,
    )
    for k in range(8):
        ang = math.tau * k / 8.0
        sb.add_ellipsoid(
            (math.cos(ang) * rx * 1.14, math.sin(ang) * ry * 1.18 + 0.006, helmet_base_z + 0.022),
            (0.0065, 0.0065, 0.0065), u_segs=6, v_segs=4, mat_idx=3, weights=w_head,
        )
    # Forged top spire reaching exact 1.69 m!
    sb.add_lathe(
        [(0.024, helmet_top_z - 0.004), (0.011, helmet_top_z + 0.018), (0.015, p["total_h"] - 0.006), (0.004, p["total_h"])],
        segs=10, center=(0, 0.008, 0), mat_idx=3, weights=w_head,
    )
    # Prominent short dark-red Ming plume (暗红短缨) arching gracefully behind crown
    sb.add_tube(
        [
            (0.0, 0.008, p["total_h"] - 0.010),
            (0.0, 0.046, p["total_h"] - 0.004),
            (0.0, 0.098, p["total_h"] - 0.028),
            (0.0, 0.132, p["total_h"] - 0.082),
        ],
        [0.013, 0.023, 0.021, 0.009], segs=8, mat_idx=4, weights=cp.w_rigid("plume"),
    )
    # Quilted dark-indigo neck guard (顿项)
    sb.add_draped_cloth(
        origin=(0.0, ry * 0.96, helmet_base_z + 0.006),
        width=rx * 1.98, length=0.115, normal_dir=(0.0, 1.0, 0.0),
        cols=8, rows=4, fold_amp=0.005, taper=0.12, thickness=0.012,
        mat_idx=0, weights=cp.w_blend_z("chest", "head", p["neck_z"], helmet_base_z),
    )

    sculpt_ming_torso_and_tunic(sb, p, mat_tunic=0, mat_collar=1, mat_belt=11, mat_buckle=12, has_skirt_bones=True)
    sb.add_beveled_box(
        (-p["hip_half"] * 1.54, -0.02, p["waist_z"] - 0.068),
        (0.052, 0.074, 0.088), bevel=0.010, mat_idx=11, smooth=True, weights=cp.w_rigid("pelvis"),
    )

    sculpt_humanoid_limbs(
        sb, p,
        mat_sleeve=0, mat_cuff=1, mat_skin=5, mat_pants=10, mat_wrap=1, mat_boot=13, mat_sole=14,
        left_forearm_mat=2,
    )

    # HERO TAILORED CURVED DIAGONAL LIGHT-HEMP PATCH + 6 SNUG HAND-SEWN STITCHES ON LEFT SLEEVE (+X forearm_L)!
    arm_x = p["sh_half"] * 0.96
    p_el_l = Vector((arm_x * 1.12, 0.01, p["elbow_z"]))
    p_wr_l = Vector((arm_x * 1.15, -0.02, p["wrist_z"]))
    w_fl = cp.w_rigid("forearm_L")
    patch_center = p_el_l.lerp(p_wr_l, 0.34)
    # Clean solid curved cylindrical collar patch wrapping snugly around left forearm (slanted diagonally!)
    r_patch = 0.0485
    tilt = 0.24
    p_rings = []
    for z_step in (-0.042, -0.014, 0.014, 0.042):
        ring = []
        for s_i in range(14):
            ang = math.tau * s_i / 14
            # Thicker proud relief on outer-front quadrant (-65..+75 deg), tucked flush on inner arm
            ang_deg = math.degrees(ang)
            if ang_deg > 180:
                ang_deg -= 360
            in_front_outer = -75.0 <= ang_deg <= 80.0
            rad_here = r_patch if in_front_outer else (r_patch - 0.009)
            z_slant = z_step + math.sin(ang) * 0.036 * tilt * 2.2
            ring.append(patch_center + Vector((math.cos(ang) * rad_here, math.sin(ang) * rad_here, z_slant)))
        p_rings.append(ring)
    sb.add_loft(p_rings, mat_idx=1, cap_start=True, cap_end=True, smooth=True, weights=w_fl)

    # 6 crisp, taut diagonal hemp whip-stitches snugly straddling top & bottom seams of the diagonal patch!
    for row_z in (-0.042, 0.042):
        for col_i in (-1, 0, 1):
            ang = math.radians(2.0 + col_i * 32.0)
            z_sl = row_z + math.sin(ang) * 0.036 * tilt * 2.2
            r_st = r_patch + 0.0012
            p0 = patch_center + Vector((math.cos(ang - 0.10) * r_st, math.sin(ang - 0.10) * r_st, z_sl - 0.008))
            p1 = patch_center + Vector((math.cos(ang) * (r_st + 0.0020), math.sin(ang) * (r_st + 0.0020), z_sl))
            p2 = patch_center + Vector((math.cos(ang + 0.10) * r_st, math.sin(ang + 0.10) * r_st, z_sl + 0.008))
            sb.add_tube([p0, p1, p2], 0.0030, segs=6, mat_idx=15, weights=w_fl)

    sb.build_object(armature_obj=arm)

    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", (-arm_x * 1.15, -0.045, p["wrist_z"] - 0.035))
    cp.add_bone_socket(arm, "hand_L_socket", "hand_L", (arm_x * 1.15, -0.045, p["wrist_z"] - 0.035))
    cp.add_bone_socket(arm, "back_socket", "chest", (0.0, 0.18, p["chest_z"] - 0.04))
    cp.add_bone_socket(arm, "head_socket", "head", (0.0, 0.0, p["total_h"]))

    # 18 Biomechanical NLA Animations
    def clip(name, dur, keys, fn, linear=False):
        cp.add_armature_nla_clip(arm, name, dur, keys, fn, linear=linear)

    clip("idle", 2.0, 9, lambda u: {
        "pelvis": _pose((0, 0, math.sin(u * math.tau) * 0.006), (1.0, 0, 0)),
        "chest": _pose(None, (1.5 + math.sin(u * math.tau) * 1.8, 0, 0)),
        "head": _pose(None, (-1.0, 0, math.sin(u * math.tau) * 3.0)),
        "upperarm_R": _pose(None, (-14.0, 5.0, 0)), "forearm_R": _pose(None, (-24.0, 0, 8.0)),
        "upperarm_L": _pose(None, (-10.0, -5.0, 0)), "forearm_L": _pose(None, (-18.0, 0, -6.0)),
        "plume": _pose(None, (math.sin(u * math.tau) * 6.0, math.cos(u * math.tau) * 4.0, 0)),
    })

    def walk_pose(u, stride=28.0, knee_sw=42.0, bob=0.022, lean=6.0, arm_sw=24.0):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, stride, knee_sw, 12.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, stride, knee_sw, 12.0)
        s = math.sin(ph)
        return {
            "pelvis": _pose((0, 0, abs(math.cos(ph)) * bob - bob * 0.5), (lean * 0.4, s * 2.5, -s * 5.0)),
            "spine": _pose(None, (lean * 0.6, 0, s * 6.0)),
            "chest": _pose(None, (lean * 0.4, -s * 2.0, s * 5.0)),
            "head": _pose(None, (-lean * 0.6, 0, -s * 4.0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_L": _pose(None, (-10.0 + s * arm_sw, -5.0, 0)),
            "forearm_L": _pose(None, (-22.0 - max(0, -s) * 18.0, 0, 0)),
            "upperarm_R": _pose(None, (-14.0 - s * arm_sw, 5.0, 0)),
            "forearm_R": _pose(None, (-26.0 - max(0, s) * 18.0, 0, 0)),
            "tunic_F": _pose(None, (-abs(s) * 14.0 - 4.0, 0, 0)),
            "tunic_B": _pose(None, (abs(s) * 14.0 + 4.0, 0, 0)),
            "plume": _pose(None, (12.0 + math.sin(ph * 2) * 8.0, s * 6.0, 0)),
        }

    clip("walk", 0.90, 13, lambda u: walk_pose(u, 28.0, 42.0, 0.022, 6.0, 24.0))
    clip("run", 0.56, 13, lambda u: walk_pose(u, 46.0, 74.0, 0.045, 16.0, 44.0))

    def aim_upper(recoil=0.0, breathe=0.0):
        return {
            "spine": _pose(None, (8.0 - recoil * 6.0, 0, -14.0)),
            "chest": _pose(None, (4.0 - recoil * 10.0 + breathe, 0, -14.0)),
            "head": _pose(None, (-4.0, 5.0, 22.0)),
            "upperarm_R": _pose(None, (-72.0 - recoil * 16.0, 10.0, 20.0)),
            "forearm_R": _pose(None, (-46.0 - recoil * 14.0, 0, 26.0)),
            "upperarm_L": _pose(None, (-78.0 - recoil * 8.0, -16.0, -24.0)),
            "forearm_L": _pose(None, (-28.0, 0, -18.0)),
        }

    clip("aim_idle", 1.6, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.03), (2.0, 0, -8.0)),
        "thigh_L": _pose(None, (-14.0, 0, 0)), "shin_L": _pose(None, (18.0, 0, 0)),
        "thigh_R": _pose(None, (12.0, 0, 0)), "shin_R": _pose(None, (10.0, 0, 0)),
        **aim_upper(0.0, math.sin(u * math.tau) * 1.2),
    })

    def aim_run_pose(u):
        wp = walk_pose(u, 38.0, 60.0, 0.032, 10.0, 0.0)
        wp.update(aim_upper(0.0, math.sin(u * math.tau * 2) * 2.0))
        return wp

    clip("aim_run", 0.62, 13, aim_run_pose)

    def fire_pose(u):
        rec = math.sin(min(1.0, u / 0.35) * math.pi) if u < 0.35 else max(0.0, 1.0 - (u - 0.35) / 0.65) * 0.25
        return {
            "pelvis": _pose((0, rec * 0.03, -0.03), (-rec * 4.0, 0, -8.0)),
            "thigh_L": _pose(None, (-14.0, 0, 0)), "shin_L": _pose(None, (18.0, 0, 0)),
            "thigh_R": _pose(None, (14.0, 0, 0)), "shin_R": _pose(None, (12.0, 0, 0)),
            "plume": _pose(None, (-rec * 28.0, 0, 0)),
            **aim_upper(rec),
        }

    clip("fire", 0.42, 9, fire_pose)

    def roll_pose(u):
        tuck = math.sin(u * math.pi)
        return {
            "pelvis": _pose((0, 0, -0.44 * tuck), (u * 360.0, 0, 0)),
            "spine": _pose(None, (28.0 * tuck, 0, 0)),
            "chest": _pose(None, (24.0 * tuck, 0, 0)),
            "head": _pose(None, (35.0 * tuck, 0, 0)),
            "thigh_L": _pose(None, (-95.0 * tuck, 0, 0)), "shin_L": _pose(None, (125.0 * tuck, 0, 0)),
            "thigh_R": _pose(None, (-95.0 * tuck, 0, 0)), "shin_R": _pose(None, (125.0 * tuck, 0, 0)),
            "upperarm_L": _pose(None, (-65.0 * tuck, 12.0 * tuck, 0)), "forearm_L": _pose(None, (-90.0 * tuck, 0, 0)),
            "upperarm_R": _pose(None, (-65.0 * tuck, -12.0 * tuck, 0)), "forearm_R": _pose(None, (-90.0 * tuck, 0, 0)),
        }

    clip("roll", 0.36, 9, roll_pose, linear=True)

    clip("cover", 1.4, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.34 + math.sin(u * math.tau) * 0.008), (12.0, 0, 0)),
        "spine": _pose(None, (22.0, 0, 0)),
        "chest": _pose(None, (14.0 + math.sin(u * math.tau) * 1.5, 0, 0)),
        "head": _pose(None, (-24.0, 0, 0)),
        "thigh_L": _pose(None, (-72.0, -6.0, 0)), "shin_L": _pose(None, (108.0, 0, 0)),
        "thigh_R": _pose(None, (-58.0, 6.0, 0)), "shin_R": _pose(None, (96.0, 0, 0)),
        "upperarm_R": _pose(None, (-48.0, 14.0, 18.0)), "forearm_R": _pose(None, (-65.0, 0, 22.0)),
        "upperarm_L": _pose(None, (-52.0, -14.0, -18.0)), "forearm_L": _pose(None, (-60.0, 0, -20.0)),
    })

    def push_pose(u):
        wp = walk_pose(u, 26.0, 36.0, 0.018, 26.0, 0.0)
        wp.update({
            "spine": _pose(None, (16.0, 0, 0)),
            "chest": _pose(None, (14.0, 0, 0)),
            "head": _pose(None, (-18.0, 0, 0)),
            "upperarm_L": _pose(None, (-82.0, -6.0, 0)), "forearm_L": _pose(None, (-16.0, 0, 0)),
            "upperarm_R": _pose(None, (-82.0, 6.0, 0)), "forearm_R": _pose(None, (-16.0, 0, 0)),
        })
        return wp

    clip("push", 0.90, 13, push_pose)

    clip("kneel", 1.8, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.44 + math.sin(u * math.tau) * 0.005), (4.0, 0, 0)),
        "spine": _pose(None, (14.0, 0, 0)),
        "chest": _pose(None, (8.0 + math.sin(u * math.tau) * 1.4, 0, 0)),
        "head": _pose(None, (10.0, 0, 0)),
        "thigh_L": _pose(None, (-86.0, 0, 0)), "shin_L": _pose(None, (92.0, 0, 0)),
        "thigh_R": _pose(None, (12.0, 0, 0)), "shin_R": _pose(None, (105.0, 0, 0)),
        "upperarm_L": _pose(None, (-36.0, -8.0, 0)), "forearm_L": _pose(None, (-42.0, 0, 0)),
        "upperarm_R": _pose(None, (-28.0, 8.0, 0)), "forearm_R": _pose(None, (-34.0, 0, 0)),
    })

    def carry_upper(fire_rec=None):
        d = {
            "spine": _pose(None, (16.0, 0, 0)),
            "chest": _pose(None, (10.0, 0, 0)),
            "head": _pose(None, (-16.0, 0, 0)),
            "upperarm_L": _pose(None, (28.0, -10.0, 12.0)),
            "forearm_L": _pose(None, (-58.0, 0, 16.0)),
        }
        if fire_rec is None:
            d["upperarm_R"] = _pose(None, (24.0, 10.0, -12.0))
            d["forearm_R"] = _pose(None, (-54.0, 0, -16.0))
        else:
            d["upperarm_R"] = _pose(None, (-78.0 - fire_rec * 18.0, 6.0, 12.0))
            d["forearm_R"] = _pose(None, (-24.0 - fire_rec * 12.0, 0, 10.0))
        return d

    clip("carry_idle", 1.8, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.02 + math.sin(u * math.tau) * 0.008), (4.0, 0, 0)),
        **carry_upper(None),
    })

    def carry_run_pose(u):
        wp = walk_pose(u, 34.0, 52.0, 0.026, 16.0, 0.0)
        wp.update(carry_upper(None))
        return wp

    clip("carry_run", 0.68, 13, carry_run_pose)

    def carry_fire_pose(u):
        rec = math.sin(min(1.0, u / 0.38) * math.pi) if u < 0.38 else 0.0
        return {
            "pelvis": _pose((0, rec * 0.025, -0.02), (4.0 - rec * 5.0, 0, 0)),
            **carry_upper(rec),
        }

    clip("carry_fire", 0.45, 9, carry_fire_pose)

    def knock_pose(u):
        tap = max(math.exp(-((u - 0.28) / 0.08) ** 2), math.exp(-((u - 0.68) / 0.08) ** 2))
        return {
            "pelvis": _pose((0, 0, -0.18), (6.0, 0, 0)),
            "spine": _pose(None, (14.0, 0, 0)),
            "head": _pose(None, (8.0, 0, 0)),
            "thigh_L": _pose(None, (-36.0, 0, 0)), "shin_L": _pose(None, (56.0, 0, 0)),
            "thigh_R": _pose(None, (-30.0, 0, 0)), "shin_R": _pose(None, (52.0, 0, 0)),
            "upperarm_R": _pose(None, (-58.0 - tap * 24.0, 8.0, 10.0)),
            "forearm_R": _pose(None, (-68.0 + tap * 38.0, 0, 8.0)),
            "upperarm_L": _pose(None, (-22.0, -6.0, 0)), "forearm_L": _pose(None, (-32.0, 0, 0)),
        }

    clip("knock", 0.85, 13, knock_pose)

    clip("offer", 1.2, 9, lambda u: {
        "pelvis": _pose((0, 0, -0.24), (8.0, 0, 0)),
        "spine": _pose(None, (18.0, 0, 0)),
        "head": _pose(None, (14.0, 0, 0)),
        "thigh_L": _pose(None, (-45.0, 0, 0)), "shin_L": _pose(None, (68.0, 0, 0)),
        "thigh_R": _pose(None, (-38.0, 0, 0)), "shin_R": _pose(None, (62.0, 0, 0)),
        "upperarm_R": _pose(None, (-64.0 - math.sin(u * math.pi) * 14.0, 6.0, 12.0)),
        "forearm_R": _pose(None, (-24.0, 0, 6.0)),
        "upperarm_L": _pose(None, (-48.0 - math.sin(u * math.pi) * 8.0, -6.0, -10.0)),
        "forearm_L": _pose(None, (-30.0, 0, -6.0)),
    })

    clip("hit", 0.42, 7, lambda u: {
        "pelvis": _pose((0, math.sin(u * math.pi) * 0.08, -math.sin(u * math.pi) * 0.05), (-math.sin(u * math.pi) * 16.0, 0, 0)),
        "spine": _pose(None, (-math.sin(u * math.pi) * 18.0, math.sin(u * math.pi) * 8.0, 0)),
        "head": _pose(None, (-math.sin(u * math.pi) * 26.0, 0, 0)),
        "upperarm_R": _pose(None, (-20.0, 28.0 * math.sin(u * math.pi), 0)),
        "upperarm_L": _pose(None, (-20.0, -28.0 * math.sin(u * math.pi), 0)),
        "plume": _pose(None, (-math.sin(u * math.pi) * 35.0, 0, 0)),
    })

    def limp_pose(u):
        ph = u * math.tau
        s, c = math.sin(ph), math.cos(ph)
        return {
            "pelvis": _pose((s * 0.025, 0, -0.06 - max(0, s) * 0.05), (10.0, -8.0 - max(0, s) * 8.0, 0)),
            "spine": _pose(None, (14.0, -6.0, 0)),
            "head": _pose(None, (10.0, 8.0, 0)),
            "thigh_L": _pose(None, (-s * 24.0 - 8.0, 0, 0)), "shin_L": _pose(None, (max(0, c) * 34.0 + 14.0, 0, 0)),
            "thigh_R": _pose(None, (s * 12.0 - 4.0, 0, 0)), "shin_R": _pose(None, (16.0, 0, 0)),
            "upperarm_L": _pose(None, (-28.0, 14.0, -18.0)), "forearm_L": _pose(None, (-68.0, 0, -24.0)),
            "upperarm_R": _pose(None, (-12.0 + s * 10.0, 8.0, 0)), "forearm_R": _pose(None, (-26.0, 0, 0)),
        }

    clip("limp", 1.15, 13, limp_pose)

    def down_pose(u):
        t = min(1.0, u * 1.15)
        e = t * t * (3.0 - 2.0 * t)
        return {
            "pelvis": _pose((0, e * 0.15, -e * 0.72), (e * 84.0, e * 14.0, 0)),
            "spine": _pose(None, (e * 12.0, 0, 0)),
            "head": _pose(None, (-e * 14.0, e * 18.0, 0)),
            "thigh_L": _pose(None, (-e * 32.0, -e * 10.0, 0)), "shin_L": _pose(None, (e * 48.0, 0, 0)),
            "thigh_R": _pose(None, (-e * 18.0, e * 10.0, 0)), "shin_R": _pose(None, (e * 30.0, 0, 0)),
            "upperarm_L": _pose(None, (-e * 62.0, -e * 28.0, 0)), "forearm_L": _pose(None, (-e * 40.0, 0, 0)),
            "upperarm_R": _pose(None, (-e * 44.0, e * 32.0, 0)), "forearm_R": _pose(None, (-e * 28.0, 0, 0)),
        }

    clip("down", 0.85, 9, down_pose)

    out_path = os.path.join(OUT_DIR, "zhoushu.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== 2. XIAOMAN (1.08 m, 16 anims, 1 socket)

def build_xiaoman():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.08, is_child=True, shoulder_w=0.27)

    mats = [
        cp.make_fabric_material("M_xm_tunic", "#A83F35", "#6E251F", mud_bottom=0.14, size=256, seed=201),    # 0 aged dark-red short jacket
        cp.make_fabric_material("M_xm_cream", "#EADBC0", "#C0AA84", size=128, seed=203),                     # 1 cream hemp collar/sash/cuffs
        cp.make_fabric_material("M_xm_pants", "#4A6472", "#2F434E", mud_bottom=0.20, size=128, seed=205),    # 2 slate-blue Ming trousers
        cp.make_fabric_material("M_xm_red_pouch", "#C4362B", "#7E2019", size=128, seed=207, emission_boost=0.05), # 3 red pouch & ribbons
        cp.make_metal_material("M_xm_brass", "#DAA94E", "#F5D27E", metallic=0.76, roughness=0.32, seed=209), # 4 wrist compass brass rim
        cp.make_skin_material("M_xm_skin", "#F0C3A0", "#E49A84", seed=211),                                  # 5 warm sunlit peach child skin
        cp.make_solid_material("M_xm_hair", "#1A1311", roughness=0.44),                                      # 6 glossy dark ebony hair!
        cp.make_solid_material("M_xm_eye_w", "#FAF6EE", roughness=0.22),                                     # 7 eye sclera & catchlight
        cp.make_solid_material("M_xm_eye_d", "#18100C", roughness=0.14),                                     # 8 bright dark iris
        cp.make_solid_material("M_xm_mouth", "#B45E52", roughness=0.58),                                     # 9 gentle mouth
        cp.make_fabric_material("M_xm_shoe", "#443226", "#281C14", size=128, seed=213),                      # 10 cloth shoes
        cp.make_solid_material("M_xm_sole", "#B5A58B", roughness=0.86),                                      # 11 stitched pale sole
    ]

    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hh = p["head_h"] * 0.5
    rx, ry = hh * 0.93, hh * 0.94
    bun_z = hc_z + hh * 0.78
    bun_x = rx * 1.08

    extra_bones = [
        ("bun_L", (bun_x * 0.85, 0.01, bun_z), (bun_x * 1.35, 0.02, bun_z + 0.05), "head"),
        ("bun_R", (-bun_x * 0.85, 0.01, bun_z), (-bun_x * 1.35, 0.02, bun_z + 0.05), "head"),
        ("ribbon_L", (bun_x * 1.05, 0.04, bun_z - 0.02), (bun_x * 1.25, 0.09, bun_z - 0.16), "bun_L"),
        ("ribbon_R", (-bun_x * 1.05, 0.04, bun_z - 0.02), (-bun_x * 1.25, 0.09, bun_z - 0.16), "bun_R"),
        ("pouch_swing", (p["hip_half"] * 1.55, -0.02, p["waist_z"] - 0.02), (p["hip_half"] * 1.70, -0.02, p["waist_z"] - 0.13), "pelvis"),
    ]
    arm = cp.create_armature("Xiaoman_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("Xiaoman", mats)

    sculpt_stylized_head(
        sb, p, mat_skin=5, mat_hair=6, mat_eye_white=7, mat_eye_dark=8, mat_brow=6,
        mat_mouth=9, has_topknot=False, child_bangs=True,
    )

    # Twin buns (双髻) + dark-red ribbon wraps + flowing trailing ribbons!
    for side, sfx in ((-1.0, "R"), (1.0, "L")):
        wb = cp.w_rigid(f"bun_{sfx}")
        wr = cp.w_rigid(f"ribbon_{sfx}")
        sb.add_ellipsoid(
            (side * bun_x, 0.015, bun_z + 0.015),
            (0.054, 0.050, 0.056), u_segs=14, v_segs=8, mat_idx=6, weights=wb,
        )
        sb.add_lathe(
            [(0.038, -0.011), (0.046, 0.0), (0.038, 0.011)],
            segs=14, center=(side * (bun_x - 0.024), 0.015, bun_z + 0.005),
            rot_euler=(0.0, side * 1.15, 0.0), mat_idx=3, weights=wb,
        )
        sb.add_tube(
            [
                (side * (bun_x + 0.008), 0.042, bun_z - 0.01),
                (side * (bun_x + 0.032), 0.072, bun_z - 0.08),
                (side * (bun_x + 0.046), 0.092, bun_z - 0.16),
            ],
            [0.011, 0.014, 0.009], segs=6, mat_idx=3, weights=wr,
        )

    sculpt_ming_torso_and_tunic(sb, p, mat_tunic=0, mat_collar=1, mat_belt=1, has_skirt_bones=False)
    sculpt_humanoid_limbs(sb, p, mat_sleeve=0, mat_cuff=1, mat_skin=5, mat_pants=2, mat_wrap=1, mat_boot=10, mat_sole=11)

    # Iconic red-cloth waist pouch + right wrist compass pouch wrap
    w_pouch = cp.w_rigid("pouch_swing")
    px = p["hip_half"] * 1.65
    pz = p["waist_z"] - 0.085
    sb.add_ellipsoid((px, -0.025, pz), (0.040, 0.050, 0.060), u_segs=12, v_segs=7, mat_idx=3, weights=w_pouch)
    sb.add_tube([(px - 0.012, -0.02, p["waist_z"]), (px, -0.025, pz + 0.052)], 0.0055, segs=6, mat_idx=1, weights=w_pouch)
    sb.add_ellipsoid((px + 0.035, -0.025, pz), (0.011, 0.022, 0.022), u_segs=10, v_segs=6, mat_idx=4, weights=w_pouch)

    arm_x = p["sh_half"] * 0.96
    w_fr = cp.w_rigid("forearm_R")
    wr_pos = Vector((-arm_x * 1.15, -0.02, p["wrist_z"] + 0.016))
    sb.add_lathe(
        [(0.032, -0.018), (0.036, 0.0), (0.032, 0.018)],
        segs=12, center=wr_pos, mat_idx=3, weights=w_fr,
    )
    sb.add_ellipsoid(
        wr_pos + Vector((-0.032, -0.012, 0.0)), (0.011, 0.017, 0.017),
        u_segs=10, v_segs=6, mat_idx=4, weights=w_fr,
    )

    sb.build_object(armature_obj=arm)
    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", (-arm_x * 1.15, -0.038, p["wrist_z"] - 0.028))

    def clip(name, dur, keys, fn, linear=False):
        cp.add_armature_nla_clip(arm, name, dur, keys, fn, linear=linear)

    clip("idle", 2.0, 9, lambda u: {
        "pelvis": _pose((0, 0, math.sin(u * math.tau) * 0.005), (0.5, 0, 0)),
        "chest": _pose(None, (1.5 + math.sin(u * math.tau) * 2.0, 0, 0)),
        "head": _pose(None, (math.sin(u * math.tau) * 2.5, math.cos(u * math.tau) * 2.0, 0)),
        "upperarm_L": _pose(None, (-6.0, -7.0, 0)), "forearm_L": _pose(None, (-16.0, 0, 0)),
        "upperarm_R": _pose(None, (-8.0, 7.0, 0)), "forearm_R": _pose(None, (-18.0, 0, 0)),
        "ribbon_L": _pose(None, (6.0 + math.sin(u * math.tau) * 7.0, 0, 0)),
        "ribbon_R": _pose(None, (6.0 - math.sin(u * math.tau) * 7.0, 0, 0)),
        "pouch_swing": _pose(None, (0, math.sin(u * math.tau) * 4.0, 0)),
    })

    def child_stride(u, stride=30.0, knee_sw=48.0, bob=0.018, lean=7.0, arm_sw=32.0):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, stride, knee_sw, 12.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, stride, knee_sw, 12.0)
        s = math.sin(ph)
        return {
            "pelvis": _pose((0, 0, abs(math.cos(ph)) * bob - bob * 0.4), (lean * 0.4, s * 3.0, -s * 6.0)),
            "spine": _pose(None, (lean * 0.6, 0, s * 7.0)),
            "chest": _pose(None, (lean * 0.4, 0, s * 5.0)),
            "head": _pose(None, (-lean * 0.5, -s * 2.0, -s * 4.0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_L": _pose(None, (-6.0 + s * arm_sw, -8.0, 0)), "forearm_L": _pose(None, (-24.0 - max(0, -s) * 22.0, 0, 0)),
            "upperarm_R": _pose(None, (-6.0 - s * arm_sw, 8.0, 0)), "forearm_R": _pose(None, (-24.0 - max(0, s) * 22.0, 0, 0)),
            "ribbon_L": _pose(None, (18.0 + abs(s) * 24.0, s * 10.0, 0)),
            "ribbon_R": _pose(None, (18.0 + abs(s) * 24.0, -s * 10.0, 0)),
            "pouch_swing": _pose(None, (s * 14.0, math.cos(ph) * 8.0, 0)),
        }

    clip("walk", 0.78, 13, lambda u: child_stride(u, 30.0, 48.0, 0.018, 7.0, 30.0))
    clip("run", 0.48, 13, lambda u: child_stride(u, 48.0, 82.0, 0.036, 18.0, 52.0))

    clip("jump", 0.60, 9, lambda u: {
        "pelvis": _pose((0, 0, math.sin(u * math.pi) * 0.09 - (1.0 - math.sin(u * math.pi)) * 0.05), (8.0, 0, 0)),
        "spine": _pose(None, (10.0, 0, 0)),
        "thigh_L": _pose(None, (-58.0 * math.sin(u * math.pi) - 10.0, 0, 0)),
        "shin_L": _pose(None, (86.0 * math.sin(u * math.pi) + 15.0, 0, 0)),
        "thigh_R": _pose(None, (-42.0 * math.sin(u * math.pi) - 10.0, 0, 0)),
        "shin_R": _pose(None, (70.0 * math.sin(u * math.pi) + 15.0, 0, 0)),
        "upperarm_L": _pose(None, (-65.0 * math.sin(u * math.pi), -22.0, 0)),
        "upperarm_R": _pose(None, (-65.0 * math.sin(u * math.pi), 22.0, 0)),
        "ribbon_L": _pose(None, (35.0 * math.sin(u * math.pi), 0, 0)),
        "ribbon_R": _pose(None, (35.0 * math.sin(u * math.pi), 0, 0)),
    })

    def crouch_pose(u, moving=False):
        ph = u * math.tau
        s = math.sin(ph) if moving else 0.0
        c = math.cos(ph) if moving else 0.0
        return {
            "pelvis": _pose((0, 0, -0.31 + (abs(c) * 0.016 if moving else math.sin(ph) * 0.004)), (14.0, s * 4.0, 0)),
            "spine": _pose(None, (24.0, 0, s * 5.0)),
            "chest": _pose(None, (18.0, 0, 0)),
            "head": _pose(None, (-28.0, 0, 0)),
            "thigh_L": _pose(None, (-82.0 - s * 18.0, -6.0, 0)), "shin_L": _pose(None, (118.0 + max(0, c) * 14.0, 0, 0)),
            "thigh_R": _pose(None, (-82.0 + s * 18.0, 6.0, 0)), "shin_R": _pose(None, (118.0 + max(0, -c) * 14.0, 0, 0)),
            "upperarm_L": _pose(None, (-34.0 + s * 14.0, -10.0, 0)), "forearm_L": _pose(None, (-58.0, 0, 0)),
            "upperarm_R": _pose(None, (-34.0 - s * 14.0, 10.0, 0)), "forearm_R": _pose(None, (-58.0, 0, 0)),
            "ribbon_L": _pose(None, (22.0, 0, 0)), "ribbon_R": _pose(None, (22.0, 0, 0)),
        }

    clip("crouch_idle", 1.8, 7, lambda u: crouch_pose(u, False))
    clip("crouch_walk", 0.85, 13, lambda u: crouch_pose(u, True))

    def pull_pose(u, moving=False):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, 22.0, 32.0, 10.0) if moving else (-14.0, 22.0, -4.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, 22.0, 32.0, 10.0) if moving else (16.0, 18.0, 4.0)
        return {
            "pelvis": _pose((0, 0, -0.04 + (abs(math.cos(ph)) * 0.012 if moving else math.sin(ph) * 0.005)), (-12.0, 0, 0)),
            "spine": _pose(None, (-10.0, 0, 0)),
            "chest": _pose(None, (-6.0, 0, 0)),
            "head": _pose(None, (8.0, 0, 0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_L": _pose(None, (-126.0, -8.0, 0)), "forearm_L": _pose(None, (-14.0, 0, 0)),
            "upperarm_R": _pose(None, (-126.0, 8.0, 0)), "forearm_R": _pose(None, (-14.0, 0, 0)),
        }

    clip("pull_idle", 1.5, 7, lambda u: pull_pose(u, False))
    clip("pull_walk", 0.90, 13, lambda u: pull_pose(u, True))

    clip("aim", 1.2, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.02), (4.0, 0, -14.0)),
        "spine": _pose(None, (6.0, 0, -12.0)),
        "head": _pose(None, (-6.0, 0, 22.0)),
        "upperarm_R": _pose(None, (-115.0 + math.sin(u * math.tau) * 3.0, 22.0, -12.0)),
        "forearm_R": _pose(None, (-58.0, 0, 0)),
        "upperarm_L": _pose(None, (-68.0, -14.0, 12.0)),
        "forearm_L": _pose(None, (-14.0, 0, 0)),
    })

    def throw_pose(u):
        if u < 0.30:
            t = u / 0.30
            arm_r, torso_z = -120.0 - 25.0 * t, -24.0 * t
        elif u < 0.60:
            t = (u - 0.30) / 0.30
            arm_r, torso_z = -145.0 + 115.0 * t, -24.0 + 52.0 * t
        else:
            t = (u - 0.60) / 0.40
            arm_r, torso_z = -30.0 + 18.0 * t, 28.0 * (1.0 - t)
        return {
            "pelvis": _pose((0, 0, -0.03), (8.0, 0, torso_z * 0.35)),
            "spine": _pose(None, (10.0, 0, torso_z * 0.65)),
            "head": _pose(None, (-6.0, 0, -torso_z * 0.5)),
            "upperarm_R": _pose(None, (arm_r, 14.0, 0)),
            "forearm_R": _pose(None, (-24.0 if u > 0.35 else -65.0, 0, 0)),
            "upperarm_L": _pose(None, (-40.0 + torso_z * 0.5, -16.0, 0)),
        }

    clip("throw", 0.52, 9, throw_pose)

    def xm_knock_pose(u):
        tap = max(math.exp(-((u - 0.28) / 0.08) ** 2), math.exp(-((u - 0.68) / 0.08) ** 2))
        return {
            "pelvis": _pose((0, 0, tap * 0.015), (4.0, 0, 0)),
            "spine": _pose(None, (6.0, 0, 0)),
            "head": _pose(None, (-12.0, 0, 0)),
            "upperarm_R": _pose(None, (-94.0 - tap * 20.0, 8.0, 8.0)),
            "forearm_R": _pose(None, (-58.0 + tap * 36.0, 0, 6.0)),
            "upperarm_L": _pose(None, (-24.0, -8.0, 0)), "forearm_L": _pose(None, (-36.0, 0, 0)),
        }

    clip("knock", 0.85, 13, xm_knock_pose)

    clip("offer", 1.3, 9, lambda u: {
        "pelvis": _pose((0, 0, 0.0), (4.0, 0, 0)),
        "spine": _pose(None, (10.0, 0, 0)),
        "head": _pose(None, (-12.0, 0, 0)),
        "upperarm_R": _pose(None, (-72.0 - math.sin(u * math.pi) * 14.0, 6.0, 14.0)),
        "forearm_R": _pose(None, (-28.0, 0, 12.0)),
        "upperarm_L": _pose(None, (-68.0 - math.sin(u * math.pi) * 12.0, -6.0, -14.0)),
        "forearm_L": _pose(None, (-28.0, 0, -12.0)),
    })

    clip("listen", 1.6, 9, lambda u: {
        "pelvis": _pose((0, 0, -0.05), (8.0, 0, 0)),
        "spine": _pose(None, (14.0, 0, 0)),
        "head": _pose(None, (-6.0, 12.0 + math.sin(u * math.tau) * 3.0, -16.0)),
        "thigh_L": _pose(None, (-16.0, 0, 0)), "shin_L": _pose(None, (24.0, 0, 0)),
        "thigh_R": _pose(None, (-12.0, 0, 0)), "shin_R": _pose(None, (20.0, 0, 0)),
        "upperarm_R": _pose(None, (-65.0, 12.0, 18.0)), "forearm_R": _pose(None, (-85.0, 0, 12.0)),
        "upperarm_L": _pose(None, (-22.0, -8.0, 0)), "forearm_L": _pose(None, (-40.0, 0, 0)),
    })

    clip("fear", 1.1, 9, lambda u: {
        "pelvis": _pose((0, 0, -0.14), (10.0, 0, 0)),
        "spine": _pose(None, (18.0, 0, 0)),
        "chest": _pose(None, (14.0, 0, 0)),
        "head": _pose(None, (-10.0, 0, math.sin(u * math.tau * 2) * 8.0)),
        "thigh_L": _pose(None, (-34.0, 0, 0)), "shin_L": _pose(None, (52.0, 0, 0)),
        "thigh_R": _pose(None, (-34.0, 0, 0)), "shin_R": _pose(None, (52.0, 0, 0)),
        "upperarm_L": _pose(None, (-48.0, 12.0, -18.0)), "forearm_L": _pose(None, (-96.0, 0, -24.0)),
        "upperarm_R": _pose(None, (-48.0, -12.0, 18.0)), "forearm_R": _pose(None, (-96.0, 0, 24.0)),
    })

    clip("shiver", 0.55, 11, lambda u: {
        "pelvis": _pose((math.sin(u * math.tau * 4) * 0.005, 0, -0.10), (8.0, 0, 0)),
        "spine": _pose(None, (16.0, math.sin(u * math.tau * 4) * 2.5, 0)),
        "chest": _pose(None, (12.0, 0, math.sin(u * math.tau * 5) * 4.0)),
        "head": _pose(None, (6.0, math.sin(u * math.tau * 4) * 3.0, 0)),
        "thigh_L": _pose(None, (-24.0, 0, 0)), "shin_L": _pose(None, (38.0, 0, 0)),
        "thigh_R": _pose(None, (-24.0, 0, 0)), "shin_R": _pose(None, (38.0, 0, 0)),
        "upperarm_L": _pose(None, (-44.0, 14.0, -24.0)), "forearm_L": _pose(None, (-98.0, 0, -28.0)),
        "upperarm_R": _pose(None, (-44.0, -14.0, 24.0)), "forearm_R": _pose(None, (-98.0, 0, 28.0)),
    })

    clip("back_ride", 1.2, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.22 + math.sin(u * math.tau) * 0.010), (14.0, 0, 0)),
        "spine": _pose(None, (14.0, 0, 0)),
        "head": _pose(None, (-12.0, math.sin(u * math.tau) * 3.0, 0)),
        "thigh_L": _pose(None, (-68.0, -26.0, 0)), "shin_L": _pose(None, (78.0, 0, 0)),
        "thigh_R": _pose(None, (-68.0, 26.0, 0)), "shin_R": _pose(None, (78.0, 0, 0)),
        "upperarm_L": _pose(None, (-84.0, 10.0, -16.0)), "forearm_L": _pose(None, (-48.0, 0, -26.0)),
        "upperarm_R": _pose(None, (-84.0, -10.0, 16.0)), "forearm_R": _pose(None, (-48.0, 0, 26.0)),
        "ribbon_L": _pose(None, (24.0 + math.sin(u * math.tau) * 10.0, 0, 0)),
        "ribbon_R": _pose(None, (24.0 - math.sin(u * math.tau) * 10.0, 0, 0)),
    })

    out_path = os.path.join(OUT_DIR, "xiaoman.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== Shared Enemy Animations

def _add_common_enemy_anims(arm):
    def clip(name, dur, keys, fn):
        cp.add_armature_nla_clip(arm, name, dur, keys, fn)

    def stride(u, sdeg=26.0, ksw=40.0, lean=8.0):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, sdeg, ksw, 12.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, sdeg, ksw, 12.0)
        s = math.sin(ph)
        return {
            "pelvis": _pose((0, 0, abs(math.cos(ph)) * 0.020 - 0.010), (lean * 0.4, s * 2.5, -s * 5.0)),
            "spine": _pose(None, (lean * 0.6, 0, s * 5.0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_L": _pose(None, (-12.0 + s * 22.0, -6.0, 0)), "forearm_L": _pose(None, (-24.0, 0, 0)),
            "upperarm_R": _pose(None, (-18.0 - s * 18.0, 6.0, 0)), "forearm_R": _pose(None, (-30.0, 0, 0)),
            "tunic_F": _pose(None, (-abs(s) * 12.0 - 3.0, 0, 0)),
            "tunic_B": _pose(None, (abs(s) * 12.0 + 3.0, 0, 0)),
        }

    clip("idle", 2.0, 7, lambda u: {
        "pelvis": _pose((0, 0, math.sin(u * math.tau) * 0.005), (1.0, 0, 0)),
        "chest": _pose(None, (2.0 + math.sin(u * math.tau) * 1.8, 0, 0)),
        "head": _pose(None, (0, 0, math.sin(u * math.tau) * 3.5)),
        "upperarm_R": _pose(None, (-16.0, 5.0, 0)), "forearm_R": _pose(None, (-28.0, 0, 8.0)),
        "upperarm_L": _pose(None, (-12.0, -5.0, 0)), "forearm_L": _pose(None, (-22.0, 0, -6.0)),
    })
    clip("walk", 0.92, 13, lambda u: stride(u))
    clip("hit", 0.40, 7, lambda u: {
        "pelvis": _pose((0, math.sin(u * math.pi) * 0.08, -math.sin(u * math.pi) * 0.04), (-math.sin(u * math.pi) * 15.0, 0, 0)),
        "spine": _pose(None, (-math.sin(u * math.pi) * 20.0, math.sin(u * math.pi) * 9.0, 0)),
        "head": _pose(None, (-math.sin(u * math.pi) * 28.0, 0, 0)),
        "upperarm_R": _pose(None, (-18.0, 28.0 * math.sin(u * math.pi), 0)),
        "upperarm_L": _pose(None, (-18.0, -28.0 * math.sin(u * math.pi), 0)),
    })
    clip("stagger", 0.72, 9, lambda u: {
        "pelvis": _pose((math.sin(u * math.tau) * 0.04, math.sin(u * math.pi) * 0.14, -0.08), (-math.sin(u * math.pi) * 20.0, math.sin(u * math.tau) * 10.0, 0)),
        "spine": _pose(None, (-14.0 * math.sin(u * math.pi), 0, math.sin(u * math.tau) * 16.0)),
        "head": _pose(None, (16.0 * math.sin(u * math.pi), 0, -math.sin(u * math.tau) * 18.0)),
        "thigh_L": _pose(None, (-22.0, 0, 0)), "shin_L": _pose(None, (38.0, 0, 0)),
        "thigh_R": _pose(None, (14.0, 0, 0)), "shin_R": _pose(None, (24.0, 0, 0)),
        "upperarm_L": _pose(None, (-36.0, -40.0 * math.sin(u * math.pi), 0)),
        "upperarm_R": _pose(None, (-36.0, 40.0 * math.sin(u * math.pi), 0)),
    })

    def down_pose(u):
        t = min(1.0, u * 1.15)
        e = t * t * (3.0 - 2.0 * t)
        return {
            "pelvis": _pose((0, e * 0.18, -e * 0.68), (-e * 86.0, 0, e * 10.0)),
            "spine": _pose(None, (-e * 10.0, 0, 0)),
            "head": _pose(None, (e * 16.0, 0, 0)),
            "thigh_L": _pose(None, (-e * 14.0, -e * 12.0, 0)), "shin_L": _pose(None, (e * 24.0, 0, 0)),
            "thigh_R": _pose(None, (-e * 22.0, e * 12.0, 0)), "shin_R": _pose(None, (e * 32.0, 0, 0)),
            "upperarm_L": _pose(None, (-e * 25.0, -e * 52.0, 0)), "forearm_L": _pose(None, (-e * 28.0, 0, 0)),
            "upperarm_R": _pose(None, (-e * 25.0, e * 52.0, 0)), "forearm_R": _pose(None, (-e * 28.0, 0, 0)),
        }

    clip("down", 0.85, 9, down_pose)


# ===================================================================== 3. ENEMY GUNNER (1.62 m)

def build_enemy_gunner():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.62, is_child=False, shoulder_w=0.41)

    mats = [
        cp.make_fabric_material("M_eg_tunic", "#4D453B", "#2F2A24", mud_bottom=0.22, size=256, seed=301),
        cp.make_fabric_material("M_eg_trim", "#947952", "#635034", size=128, seed=303),
        cp.make_wood_material("M_eg_bamboo", "#8F7044", "#594426", roughness=0.80, size=256, seed=305),
        cp.make_wood_material("M_eg_bandolier", "#5A3F28", "#342316", roughness=0.76, size=128, seed=307),
        cp.make_skin_material("M_eg_skin", "#CE9B78", "#AD7658", seed=309),
        cp.make_solid_material("M_eg_hair", "#1B1614", roughness=0.48),
        cp.make_solid_material("M_eg_eye_w", "#E6E0D4", roughness=0.25),
        cp.make_solid_material("M_eg_eye_d", "#151110", roughness=0.16),
        cp.make_solid_material("M_eg_mouth", "#7E4C3E", roughness=0.68),
        cp.make_fabric_material("M_eg_pants", "#34322F", "#201E1C", mud_bottom=0.28, size=128, seed=311),
        cp.make_fabric_material("M_eg_boot", "#2E2620", "#1B1612", size=128, seed=313),
        cp.make_solid_material("M_eg_sole", "#8A7D66", roughness=0.88),
    ]
    extra_bones = [
        ("tunic_F", (0, -0.08, p["waist_z"] - 0.03), (0, -0.09, p["hip_z"] - 0.21), "pelvis"),
        ("tunic_B", (0, 0.08, p["waist_z"] - 0.03), (0, 0.09, p["hip_z"] - 0.21), "pelvis"),
    ]
    arm = cp.create_armature("EnemyGunner_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("EnemyGunner", mats)

    sculpt_stylized_head(sb, p, 4, 5, 6, 7, 5, 8, has_topknot=False, under_helmet=True)

    # Woven Ming bamboo conical hat (明代斗笠)
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hat_base_z = hc_z + p["head_h"] * 0.16
    hat_top_z = p["total_h"]
    w_head = cp.w_rigid("head")
    sb.add_lathe(
        [
            (0.248, hat_base_z - 0.014), (0.255, hat_base_z - 0.003), (0.208, hat_base_z + 0.032),
            (0.138, hat_base_z + 0.072), (0.068, hat_top_z - 0.028), (0.022, hat_top_z - 0.005), (0.005, hat_top_z),
        ],
        segs=24, center=(0, 0.01, 0), mat_idx=2, weights=w_head,
    )
    sb.add_tube(
        [(-0.078, -0.02, hat_base_z), (-0.050, -0.055, p["head_bot"] + 0.01), (0.0, -0.068, p["head_bot"] - 0.005),
         (0.050, -0.055, p["head_bot"] + 0.01), (0.078, -0.02, hat_base_z)],
        0.0042, segs=6, mat_idx=3, weights=w_head,
    )

    sculpt_ming_torso_and_tunic(sb, p, mat_tunic=0, mat_collar=1, mat_belt=3, slim_factor=0.92, has_skirt_bones=True)
    # Ming bamboo powder-charge bandolier cleanly hugging front chest
    w_ch = cp.w_rigid("chest")
    strap_pts = [
        (p["sh_half"] * 0.58, -0.06, p["shoulder_z"] + 0.008),
        (p["sh_half"] * 0.14, -0.142, p["chest_z"] + 0.02),
        (-p["hip_half"] * 1.12, -0.132, p["waist_z"] + 0.025),
    ]
    sb.add_tube(strap_pts, 0.011, segs=6, mat_idx=3, weights=w_ch)
    for k in range(5):
        t = 0.20 + k * 0.15
        pt = Vector(strap_pts[0]).lerp(Vector(strap_pts[2]), t) + Vector((0, -0.018, 0))
        sb.add_limb(pt + Vector((0, 0, 0.024)), pt - Vector((0, 0, 0.024)), 0.009, 0.009, rings=3, segs=8, mat_idx=2, weights=w_ch)

    sculpt_humanoid_limbs(sb, p, mat_sleeve=0, mat_cuff=1, mat_skin=4, mat_pants=9, mat_wrap=1, mat_boot=10, mat_sole=11)
    sb.build_object(armature_obj=arm)

    arm_x = p["sh_half"] * 0.96
    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", (-arm_x * 1.15, -0.04, p["wrist_z"] - 0.03))
    _add_common_enemy_anims(arm)

    cp.add_armature_nla_clip(arm, "aim", 1.2, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.03), (2.0, 0, -10.0)),
        "spine": _pose(None, (8.0, 0, -14.0)),
        "chest": _pose(None, (4.0 + math.sin(u * math.tau) * 1.2, 0, -14.0)),
        "head": _pose(None, (-4.0, 4.0, 24.0)),
        "thigh_L": _pose(None, (-14.0, 0, 0)), "shin_L": _pose(None, (18.0, 0, 0)),
        "thigh_R": _pose(None, (12.0, 0, 0)), "shin_R": _pose(None, (10.0, 0, 0)),
        "upperarm_R": _pose(None, (-74.0, 10.0, 18.0)), "forearm_R": _pose(None, (-44.0, 0, 24.0)),
        "upperarm_L": _pose(None, (-78.0, -14.0, -24.0)), "forearm_L": _pose(None, (-28.0, 0, -18.0)),
    })

    def eg_fire(u):
        rec = math.sin(min(1.0, u / 0.35) * math.pi) if u < 0.35 else 0.0
        return {
            "pelvis": _pose((0, rec * 0.035, -0.03), (-rec * 5.0, 0, -10.0)),
            "spine": _pose(None, (8.0 - rec * 10.0, 0, -14.0)),
            "chest": _pose(None, (4.0 - rec * 14.0, 0, -14.0)),
            "head": _pose(None, (-4.0 - rec * 8.0, 4.0, 24.0)),
            "upperarm_R": _pose(None, (-74.0 - rec * 20.0, 10.0, 18.0)),
            "forearm_R": _pose(None, (-44.0 - rec * 14.0, 0, 24.0)),
            "upperarm_L": _pose(None, (-78.0 - rec * 10.0, -14.0, -24.0)),
            "forearm_L": _pose(None, (-28.0, 0, -18.0)),
        }

    cp.add_armature_nla_clip(arm, "fire", 0.45, 9, eg_fire)

    out_path = os.path.join(OUT_DIR, "enemy_gunner.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== 4. ENEMY SHIELD (1.62 m)

def build_enemy_shield():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.62, is_child=False, shoulder_w=0.44)

    mats = [
        cp.make_fabric_material("M_es_vest", "#3F463D", "#262B25", mud_bottom=0.18, size=256, seed=401),
        cp.make_fabric_material("M_es_sleeve", "#3D3530", "#25201D", size=128, seed=403),
        cp.make_metal_material("M_es_iron", "#4B545E", "#8A96A2", metallic=0.84, roughness=0.40, seed=405),
        cp.make_wood_material("M_es_rattan", "#917045", "#5B4426", roughness=0.82, size=256, seed=407),
        cp.make_skin_material("M_es_skin", "#CE9874", "#AA7254", seed=409),
        cp.make_solid_material("M_es_hair", "#1B1614", roughness=0.48),
        cp.make_solid_material("M_es_eye_w", "#E6E0D4", roughness=0.25),
        cp.make_solid_material("M_es_eye_d", "#151110", roughness=0.16),
        cp.make_solid_material("M_es_mouth", "#7E4C3E", roughness=0.68),
        cp.make_fabric_material("M_es_hemp", "#B09E80", "#7E7058", size=128, seed=411),
        cp.make_fabric_material("M_es_boot", "#2D2520", "#1B1612", size=128, seed=413),
        cp.make_solid_material("M_es_sole", "#887B66", roughness=0.88),
    ]
    extra_bones = [
        ("tunic_F", (0, -0.09, p["waist_z"] - 0.03), (0, -0.10, p["hip_z"] - 0.19), "pelvis"),
        ("tunic_B", (0, 0.09, p["waist_z"] - 0.03), (0, 0.10, p["hip_z"] - 0.19), "pelvis"),
    ]
    arm = cp.create_armature("EnemyShield_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("EnemyShield", mats)

    sculpt_stylized_head(sb, p, 4, 5, 6, 7, 5, 8, has_topknot=False, under_helmet=True)

    # Forged Ming Iron Kettle Helmet (铁笠盔)
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hb = hc_z + p["head_h"] * 0.14
    ht = p["total_h"]
    w_head = cp.w_rigid("head")
    sb.add_lathe(
        [
            (0.198, hb - 0.012), (0.204, hb), (0.148, hb + 0.025),
            (0.114, hb + 0.056), (0.092, ht - 0.038), (0.048, ht - 0.010), (0.010, ht),
        ],
        segs=22, center=(0, 0.008, 0), mat_idx=2, weights=w_head,
    )

    sculpt_ming_torso_and_tunic(sb, p, mat_tunic=0, mat_collar=9, mat_belt=10, mat_buckle=2, quilted=True, has_skirt_bones=True)
    w_ch = cp.w_rigid("chest")
    for rz_i in (-0.05, 0.02, 0.09):
        for rx_i in (-0.085, 0.0, 0.085):
            sb.add_ellipsoid((rx_i, -0.148, p["chest_z"] + rz_i), (0.008, 0.006, 0.008), u_segs=6, v_segs=4, mat_idx=2, weights=w_ch)

    sculpt_humanoid_limbs(sb, p, mat_sleeve=1, mat_cuff=9, mat_skin=4, mat_pants=1, mat_wrap=9, mat_boot=10, mat_sole=11)

    # Sculpted Ming Iron-Rimmed Rattan-Wood Round Shield (包铁木藤盾) mounted on hand_L (+X)!
    arm_x = p["sh_half"] * 0.96
    w_hl = cp.w_rigid("hand_L")
    sc = Vector((arm_x * 1.28, -0.08, p["wrist_z"] + 0.04))
    shield_rot = (0.0, math.radians(90.0), math.radians(-22.0))
    sb.add_lathe(
        [(0.31, -0.018), (0.31, 0.008), (0.24, 0.042), (0.12, 0.068), (0.02, 0.078)],
        segs=24, center=sc, rot_euler=shield_rot, mat_idx=3, weights=w_hl,
    )
    sb.add_lathe(
        [(0.292, -0.022), (0.320, -0.016), (0.320, 0.016), (0.292, 0.020)],
        segs=24, center=sc, rot_euler=shield_rot, mat_idx=2, cap_bot=False, cap_top=False, weights=w_hl,
    )
    sb.add_lathe(
        [(0.082, 0.058), (0.064, 0.088), (0.022, 0.106), (0.004, 0.110)],
        segs=14, center=sc, rot_euler=shield_rot, mat_idx=2, weights=w_hl,
    )

    sb.build_object(armature_obj=arm)
    cp.add_bone_socket(arm, "hand_L_socket", "hand_L", (arm_x * 1.16, -0.04, p["wrist_z"] - 0.03))
    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", (-arm_x * 1.15, -0.04, p["wrist_z"] - 0.03))
    _add_common_enemy_anims(arm)

    cp.add_armature_nla_clip(arm, "guard", 1.4, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.10 + math.sin(u * math.tau) * 0.006), (8.0, 0, 18.0)),
        "spine": _pose(None, (10.0, 0, 14.0)),
        "head": _pose(None, (-6.0, 0, -28.0)),
        "thigh_L": _pose(None, (-28.0, 0, 0)), "shin_L": _pose(None, (42.0, 0, 0)),
        "thigh_R": _pose(None, (16.0, 0, 0)), "shin_R": _pose(None, (24.0, 0, 0)),
        "upperarm_L": _pose(None, (-52.0, 18.0, -42.0)), "forearm_L": _pose(None, (-56.0, 0, -45.0)),
        "upperarm_R": _pose(None, (-24.0, 14.0, 0)), "forearm_R": _pose(None, (-46.0, 0, 0)),
    })

    def bash_pose(u):
        lunge = math.sin(min(1.0, u / 0.55) * math.pi) if u < 0.55 else 0.0
        return {
            "pelvis": _pose((0, -lunge * 0.18, -0.10), (14.0 + lunge * 14.0, 0, 22.0 - lunge * 36.0)),
            "spine": _pose(None, (14.0 + lunge * 12.0, 0, 16.0 - lunge * 38.0)),
            "head": _pose(None, (-10.0, 0, -18.0 + lunge * 18.0)),
            "thigh_L": _pose(None, (-36.0 - lunge * 14.0, 0, 0)), "shin_L": _pose(None, (48.0, 0, 0)),
            "thigh_R": _pose(None, (22.0 + lunge * 18.0, 0, 0)), "shin_R": _pose(None, (20.0, 0, 0)),
            "upperarm_L": _pose(None, (-68.0 - lunge * 24.0, 12.0 - lunge * 28.0, -32.0 + lunge * 28.0)),
            "forearm_L": _pose(None, (-58.0 + lunge * 28.0, 0, -30.0)),
            "upperarm_R": _pose(None, (16.0 * lunge, 18.0, 0)),
        }

    cp.add_armature_nla_clip(arm, "bash", 0.65, 9, bash_pose)

    def shield_break_pose(u):
        s = math.sin(min(1.0, u / 0.65) * math.pi)
        return {
            "pelvis": _pose((0, s * 0.14, -0.06), (-s * 18.0, 0, -s * 26.0)),
            "spine": _pose(None, (-s * 22.0, 0, -s * 28.0)),
            "head": _pose(None, (-s * 24.0, 0, s * 20.0)),
            "upperarm_L": _pose(None, (-25.0, -78.0 * s - 14.0, 48.0 * s)),
            "forearm_L": _pose(None, (-18.0, 0, 32.0 * s)),
            "upperarm_R": _pose(None, (-15.0, 34.0 * s, 0)),
        }

    cp.add_armature_nla_clip(arm, "shield_break", 0.72, 9, shield_break_pose)

    out_path = os.path.join(OUT_DIR, "enemy_shield.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== 5. ENEMY BREAKER (1.66 m)

def build_enemy_breaker():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.66, is_child=False, shoulder_w=0.47)

    mats = [
        cp.make_fabric_material("M_eb_jerkin", "#583729", "#362017", mud_bottom=0.20, size=256, seed=501),
        cp.make_fabric_material("M_eb_tunic", "#484440", "#2C2926", size=128, seed=503),
        cp.make_fabric_material("M_eb_band", "#883228", "#521D17", size=128, seed=505),
        cp.make_wood_material("M_eb_haft", "#66482E", "#3B2818", roughness=0.74, size=128, seed=507),
        cp.make_metal_material("M_eb_axe", "#525B66", "#A4B0BC", metallic=0.88, roughness=0.32, seed=509),
        cp.make_skin_material("M_eb_skin", "#C9926E", "#A66B4C", seed=511),
        cp.make_solid_material("M_eb_hair", "#181311", roughness=0.46),
        cp.make_solid_material("M_eb_eye_w", "#E6E0D4", roughness=0.25),
        cp.make_solid_material("M_eb_eye_d", "#151110", roughness=0.16),
        cp.make_solid_material("M_eb_mouth", "#7E4C3E", roughness=0.68),
        cp.make_fabric_material("M_eb_hemp", "#BAA686", "#87765B", size=128, seed=513),
        cp.make_fabric_material("M_eb_boot", "#2A221D", "#181310", size=128, seed=515),
        cp.make_solid_material("M_eb_sole", "#8A7D66", roughness=0.88),
    ]
    extra_bones = [
        ("tunic_F", (0, -0.09, p["waist_z"] - 0.03), (0, -0.10, p["hip_z"] - 0.18), "pelvis"),
        ("tunic_B", (0, 0.09, p["waist_z"] - 0.03), (0, 0.10, p["hip_z"] - 0.18), "pelvis"),
    ]
    arm = cp.create_armature("EnemyBreaker_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("EnemyBreaker", mats)

    sculpt_stylized_head(sb, p, 5, 6, 7, 8, 6, 9, has_topknot=True, under_helmet=False)
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hh = p["head_h"] * 0.5
    w_head = cp.w_rigid("head")
    sb.add_lathe(
        [(hh * 0.85, hc_z + hh * 0.28), (hh * 0.89, hc_z + hh * 0.44), (hh * 0.85, hc_z + hh * 0.56)],
        segs=18, scale_xy=(1.0, 1.09), mat_idx=2, cap_bot=False, cap_top=False, weights=w_head,
    )
    sb.add_tube([(0.0, hh * 0.92, hc_z + hh * 0.36), (0.04, hh * 1.15, hc_z + hh * 0.12)], 0.012, segs=6, mat_idx=2, weights=w_head)

    sculpt_ming_torso_and_tunic(sb, p, mat_tunic=0, mat_collar=1, mat_belt=2, mat_buckle=4, quilted=True, has_skirt_bones=True)
    sculpt_humanoid_limbs(sb, p, mat_sleeve=1, mat_cuff=10, mat_skin=5, mat_pants=1, mat_wrap=10, mat_boot=11, mat_sole=12, rolled_sleeves=True)

    # Forged Ming Breaching Short-Axe (破障短斧) held forward-downward cleanly in hand_R!
    arm_x = p["sh_half"] * 0.96
    w_hr = cp.w_rigid("hand_R")
    grip = Vector((-arm_x * 1.15, -0.04, p["wrist_z"] - 0.04))
    axe_dir = Vector((-0.06, -0.96, -0.26)).normalized()
    butt_p = grip - axe_dir * 0.22
    tip_p = grip + axe_dir * 0.56
    sb.add_limb(butt_p, tip_p, 0.016, 0.020, rings=5, segs=10, mat_idx=3, weights=w_hr)
    # Bearded axe blade hanging downward from near tip_p + rear hammer poll
    head_p = grip + axe_dir * 0.48
    sb.add_beveled_box(head_p + Vector((0, 0, -0.065)), (0.022, 0.125, 0.175), bevel=0.005, rot_euler=(0.24, 0, 0), mat_idx=4, smooth=False, weights=w_hr)
    sb.add_beveled_box(head_p + Vector((0, 0, 0.042)), (0.032, 0.058, 0.048), bevel=0.005, rot_euler=(0.24, 0, 0), mat_idx=4, smooth=False, weights=w_hr)

    sb.build_object(armature_obj=arm)
    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", tuple(grip))
    _add_common_enemy_anims(arm)

    def charge_pose(u):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, 44.0, 72.0, 14.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, 44.0, 72.0, 14.0)
        s = math.sin(ph)
        return {
            "pelvis": _pose((0, 0, abs(math.cos(ph)) * 0.040 - 0.04), (16.0, s * 3.0, -s * 6.0)),
            "spine": _pose(None, (18.0, 0, -14.0)),
            "chest": _pose(None, (12.0, 0, -12.0)),
            "head": _pose(None, (-22.0, 0, 18.0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_R": _pose(None, (-128.0, 26.0, -14.0)), "forearm_R": _pose(None, (-48.0, 0, 0)),
            "upperarm_L": _pose(None, (-52.0, -18.0, 12.0)), "forearm_L": _pose(None, (-36.0, 0, 0)),
        }

    cp.add_armature_nla_clip(arm, "charge", 0.54, 13, charge_pose)

    def swing_pose(u):
        if u < 0.35:
            t = u / 0.35
            ax_p, tor_z, lean = -135.0 - 25.0 * t, -34.0 * t, -8.0 * t
        elif u < 0.65:
            t = (u - 0.35) / 0.30
            ax_p, tor_z, lean = -160.0 + 175.0 * t, -34.0 + 72.0 * t, -8.0 + 38.0 * t
        else:
            t = (u - 0.65) / 0.35
            ax_p, tor_z, lean = 15.0 - 35.0 * t, 38.0 * (1.0 - t), 30.0 * (1.0 - t)
        return {
            "pelvis": _pose((0, -0.10 if 0.45 < u < 0.8 else 0.0, -0.06), (lean * 0.4, 0, tor_z * 0.35)),
            "spine": _pose(None, (lean * 0.6, 0, tor_z * 0.65)),
            "head": _pose(None, (-lean * 0.4, 0, -tor_z * 0.4)),
            "thigh_L": _pose(None, (-28.0, 0, 0)), "shin_L": _pose(None, (36.0, 0, 0)),
            "thigh_R": _pose(None, (20.0, 0, 0)), "shin_R": _pose(None, (22.0, 0, 0)),
            "upperarm_R": _pose(None, (ax_p, 18.0, 0)),
            "forearm_R": _pose(None, (-22.0 if u > 0.42 else -55.0, 0, 0)),
            "upperarm_L": _pose(None, (-46.0 + tor_z * 0.5, -14.0, 0)),
        }

    cp.add_armature_nla_clip(arm, "swing", 0.68, 11, swing_pose)

    out_path = os.path.join(OUT_DIR, "enemy_breaker.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== 6. SCAVENGER (1.62 m)

def build_scavenger():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.66, is_child=False, shoulder_w=0.41)

    mats = [
        cp.make_fabric_material("M_sc_coat", "#524A41", "#312C26", mud_bottom=0.28, size=256, seed=601),
        cp.make_fabric_material("M_sc_patch", "#85725A", "#5A4B39", size=128, seed=603),
        cp.make_fabric_material("M_sc_sack", "#74624B", "#4B3E2E", size=256, seed=605),
        cp.make_fabric_material("M_sc_rope", "#9E8762", "#6B593D", size=128, seed=607),
        cp.make_skin_material("M_sc_skin", "#C29476", "#9A6E54", seed=609),
        cp.make_solid_material("M_sc_hair", "#26201D", roughness=0.55),
        cp.make_solid_material("M_sc_eye_w", "#E2DBC9", roughness=0.28),
        cp.make_solid_material("M_sc_eye_d", "#161210", roughness=0.18),
        cp.make_solid_material("M_sc_mouth", "#7A5044", roughness=0.70),
        cp.make_fabric_material("M_sc_pants", "#383430", "#221F1D", mud_bottom=0.32, size=128, seed=611),
        cp.make_fabric_material("M_sc_boot", "#332920", "#1E1712", size=128, seed=613),
        cp.make_solid_material("M_sc_boot_rim", "#B8A488", roughness=0.82),
    ]
    extra_bones = [
        ("tunic_F", (0, -0.09, p["waist_z"] - 0.03), (0, -0.10, p["hip_z"] - 0.22), "pelvis"),
        ("tunic_B", (0, 0.09, p["waist_z"] - 0.03), (0, 0.10, p["hip_z"] - 0.22), "pelvis"),
        ("sack", (0.04, 0.15, p["chest_z"] + 0.06), (0.08, 0.24, p["waist_z"] - 0.04), "chest"),
    ]
    arm = cp.create_armature("Scavenger_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("Scavenger", mats)

    sculpt_stylized_head(sb, p, 4, 5, 6, 7, 5, 8, has_topknot=False, under_helmet=True)
    # Ming civilian cloth head-kerchief (粗布头巾) wrapped cleanly ABOVE forehead & down behind nape!
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hh = p["head_h"] * 0.5
    w_head = cp.w_rigid("head")
    sb.add_lathe(
        [(hh * 0.86, hc_z + hh * 0.34), (hh * 0.90, hc_z + hh * 0.58), (hh * 0.80, hc_z + hh * 0.88), (hh * 0.36, hc_z + hh * 1.06)],
        segs=18, center=(0, 0.015, 0), scale_xy=(1.0, 1.08), mat_idx=0, weights=w_head,
    )
    sb.add_draped_cloth(
        origin=(0.0, hh * 0.96, hc_z + hh * 0.38), width=hh * 1.50, length=0.14,
        normal_dir=(0, 1, 0), cols=6, rows=4, fold_amp=0.006, thickness=0.012,
        mat_idx=0, weights=cp.w_blend_z("chest", "head", p["neck_z"], hc_z),
    )

    sculpt_ming_torso_and_tunic(sb, p, mat_tunic=0, mat_collar=1, mat_belt=3, tunic_hem_z=p["hip_z"] - 0.24, has_skirt_bones=True)
    sb.add_beveled_box((-0.10, -0.132, p["chest_z"] + 0.03), (0.070, 0.012, 0.080), bevel=0.003, rot_euler=(0, 0.14, 0), mat_idx=1, smooth=True, weights=cp.w_rigid("chest"))
    sb.add_beveled_box((0.09, -0.148, p["hip_z"] - 0.12), (0.078, 0.012, 0.074), bevel=0.003, rot_euler=(0, -0.12, 0), mat_idx=1, smooth=True, weights=cp.w_rigid("tunic_F"))

    # Slung coarse burlap sack over back (NO weapon!)
    w_sk = cp.w_rigid("sack")
    sb.add_ellipsoid((0.06, 0.21, p["chest_z"] - 0.02), (0.16, 0.14, 0.22), u_segs=14, v_segs=9, rot_euler=(0.22, -0.18, 0), mat_idx=2, weights=w_sk)
    sb.add_tube(
        [(0.11, 0.10, p["shoulder_z"] + 0.015), (0.05, -0.142, p["chest_z"]), (-0.11, -0.132, p["waist_z"] + 0.025), (-0.08, 0.14, p["waist_z"] + 0.04)],
        0.015, segs=8, mat_idx=2, weights=cp.w_rigid("chest"),
    )

    sculpt_humanoid_limbs(
        sb, p, mat_sleeve=0, mat_cuff=1, mat_skin=4, mat_pants=9, mat_wrap=3, mat_boot=10, mat_sole=11,
        boot_rim_bright=True, wide_sleeves=True,
    )
    sb.build_object(armature_obj=arm)

    arm_x = p["sh_half"] * 0.96
    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", (-arm_x * 1.15, -0.04, p["wrist_z"] - 0.03))

    def clip(name, dur, keys, fn):
        cp.add_armature_nla_clip(arm, name, dur, keys, fn)

    clip("idle", 2.0, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.04 + math.sin(u * math.tau) * 0.005), (6.0, 0, 0)),
        "spine": _pose(None, (14.0, 0, 0)),
        "chest": _pose(None, (10.0 + math.sin(u * math.tau) * 1.5, 0, 0)),
        "head": _pose(None, (-12.0, 0, math.sin(u * math.tau) * 8.0)),
        "upperarm_R": _pose(None, (-44.0, 6.0, 0)), "forearm_R": _pose(None, (-36.0, 0, 0)),
        "upperarm_L": _pose(None, (-26.0, -8.0, -14.0)), "forearm_L": _pose(None, (-58.0, 0, -18.0)),
    })

    def scav_walk(u, stride=26.0, knee_sw=38.0, lean=16.0):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, stride, knee_sw, 12.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, stride, knee_sw, 12.0)
        s = math.sin(ph)
        return {
            "pelvis": _pose((0, 0, -0.05 + abs(math.cos(ph)) * 0.020), (8.0, s * 3.0, -s * 5.0)),
            "spine": _pose(None, (lean, 0, s * 5.0)),
            "head": _pose(None, (-lean * 0.6, 0, -s * 4.0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_R": _pose(None, (-48.0 + s * 6.0, 6.0, 0)), "forearm_R": _pose(None, (-38.0, 0, 0)),
            "upperarm_L": _pose(None, (-24.0 + s * 14.0, -6.0, 0)), "forearm_L": _pose(None, (-46.0, 0, 0)),
            "sack": _pose(None, (abs(s) * 6.0, s * 5.0, 0)),
        }

    clip("walk", 1.05, 13, lambda u: scav_walk(u, 24.0, 36.0, 15.0))
    clip("turn", 0.72, 9, lambda u: {
        "pelvis": _pose((0, 0, -0.04), (6.0, 0, math.sin(u * math.pi) * 14.0)),
        "spine": _pose(None, (10.0, 0, math.sin(u * math.pi) * 24.0)),
        "head": _pose(None, (-10.0, 0, math.sin(u * math.pi) * 58.0)),
        "upperarm_R": _pose(None, (-52.0 - math.sin(u * math.pi) * 34.0, 8.0, 0)),
        "forearm_R": _pose(None, (-36.0 - math.sin(u * math.pi) * 18.0, 0, 0)),
        "upperarm_L": _pose(None, (-28.0, -10.0, 0)), "forearm_L": _pose(None, (-48.0, 0, 0)),
    })
    clip("chase", 0.62, 13, lambda u: scav_walk(u, 38.0, 60.0, 22.0))

    out_path = os.path.join(OUT_DIR, "scavenger.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== 7. DOG (Shoulder 0.62 m, 5 anims)

def build_dog():
    cp.reset_scene()
    mats = [
        cp.make_fabric_material("M_dog_fur", "#6E4F34", "#442E1C", mud_bottom=0.22, roughness=0.88, size=256, seed=701),
        cp.make_fabric_material("M_dog_tan", "#BCA078", "#8B7250", roughness=0.86, size=128, seed=703),
        cp.make_solid_material("M_dog_nose", "#1A1412", roughness=0.24),
        cp.make_solid_material("M_dog_eye", "#D89A3C", roughness=0.20, emission_hex="#C48228", emission_strength=0.16),
        cp.make_solid_material("M_dog_pupil", "#120D0A", roughness=0.14),
    ]

    bone_specs = [
        ("root", (0, 0, 0.0), (0, 0, 0.10), None),
        ("pelvis", (0, 0.28, 0.51), (0, 0.14, 0.51), "root"),
        ("spine1", (0, 0.14, 0.51), (0, -0.06, 0.52), "pelvis"),
        ("spine2", (0, -0.06, 0.52), (0, -0.26, 0.54), "spine1"),
        ("neck", (0, -0.26, 0.54), (0, -0.38, 0.68), "spine2"),
        ("head", (0, -0.38, 0.68), (0, -0.58, 0.66), "neck"),
        ("jaw", (0, -0.44, 0.63), (0, -0.57, 0.61), "head"),
        ("ear_L", (0.055, -0.38, 0.74), (0.085, -0.39, 0.89), "head"),
        ("ear_R", (-0.055, -0.38, 0.74), (-0.085, -0.39, 0.89), "head"),
        ("tail1", (0, 0.34, 0.52), (0, 0.50, 0.58), "pelvis"),
        ("tail2", (0, 0.50, 0.58), (0, 0.64, 0.70), "tail1"),
        ("front_upper_L", (0.086, -0.22, 0.50), (0.086, -0.20, 0.27), "spine2"),
        ("front_lower_L", (0.086, -0.20, 0.27), (0.086, -0.23, 0.025), "front_upper_L"),
        ("front_upper_R", (-0.086, -0.22, 0.50), (-0.086, -0.20, 0.27), "spine2"),
        ("front_lower_R", (-0.086, -0.20, 0.27), (-0.086, -0.23, 0.025), "front_upper_R"),
        ("back_upper_L", (0.088, 0.28, 0.50), (0.088, 0.35, 0.27), "pelvis"),
        ("back_lower_L", (0.088, 0.35, 0.27), (0.088, 0.30, 0.025), "back_upper_L"),
        ("back_upper_R", (-0.088, 0.28, 0.50), (-0.088, 0.35, 0.27), "pelvis"),
        ("back_lower_R", (-0.088, 0.35, 0.27), (-0.088, 0.30, 0.025), "back_upper_R"),
    ]
    arm = cp.create_armature("Dog_Rig", bone_specs)
    sb = cp.SculptBuilder("Dog", mats)

    b_prof = [
        (0.36, 0.50, 0.060, 0.070),
        (0.26, 0.51, 0.105, 0.102),
        (0.08, 0.51, 0.080, 0.082),   # sleek lean tucked waist
        (-0.10, 0.49, 0.108, 0.122),
        (-0.24, 0.50, 0.114, 0.120),  # shoulder crest exact 0.620 m!
        (-0.34, 0.54, 0.080, 0.086),
    ]
    body_rings = [[(math.cos(math.tau * s / 16) * rx, y_c, z_c + math.sin(math.tau * s / 16) * rz) for s in range(16)] for y_c, z_c, rx, rz in b_prof]

    def body_weight(co: Vector):
        if co.y >= 0.16:
            return {"pelvis": 1.0}
        if co.y >= -0.04:
            t = (0.16 - co.y) / 0.20
            return {"pelvis": 1.0 - t, "spine1": t}
        t = min(1.0, (-0.04 - co.y) / 0.22)
        return {"spine1": 1.0 - t, "spine2": t}

    sb.add_loft(body_rings, mat_idx=0, cap_start=True, cap_end=True, smooth=True, weights=body_weight)
    sb.add_ellipsoid((0, -0.22, 0.415), (0.075, 0.14, 0.058), u_segs=10, v_segs=6, mat_idx=1, weights=cp.w_rigid("spine2"))

    sb.add_limb((0, -0.28, 0.54), (0, -0.40, 0.67), 0.078, 0.064, rings=4, segs=12, mat_idx=0,
                weights=cp.w_blend_z("spine2", "neck", 0.53, 0.65))
    w_hd = cp.w_rigid("head")
    sb.add_ellipsoid((0, -0.43, 0.68), (0.076, 0.104, 0.074), u_segs=14, v_segs=8, mat_idx=0, weights=w_hd)
    sb.add_limb((0, -0.48, 0.66), (0, -0.635, 0.635), 0.054, 0.030, rings=4, segs=10, flatten=(1.0, 0.88), mat_idx=1, weights=w_hd)
    sb.add_ellipsoid((0, -0.642, 0.644), (0.021, 0.017, 0.015), u_segs=8, v_segs=5, mat_idx=2, weights=w_hd)
    sb.add_limb((0, -0.46, 0.625), (0, -0.59, 0.610), 0.036, 0.020, rings=3, segs=8, flatten=(1.0, 0.65), mat_idx=1, weights=cp.w_rigid("jaw"))
    for side in (-1.0, 1.0):
        sb.add_ellipsoid((side * 0.054, -0.50, 0.706), (0.014, 0.013, 0.013), u_segs=8, v_segs=5, mat_idx=3, weights=w_hd)
        sb.add_ellipsoid((side * 0.056, -0.511, 0.706), (0.008, 0.006, 0.008), u_segs=6, v_segs=4, mat_idx=4, weights=w_hd)

    # Prominent upright alert ears (竖耳醒目!)
    for side, sfx in ((-1.0, "R"), (1.0, "L")):
        we = cp.w_rigid(f"ear_{sfx}")
        sb.add_limb((side * 0.054, -0.40, 0.735), (side * 0.086, -0.41, 0.892), 0.036, 0.008, rings=4, segs=8, flatten=(0.95, 0.55), mat_idx=0, weights=we)
        sb.add_limb((side * 0.056, -0.415, 0.745), (side * 0.080, -0.422, 0.862), 0.021, 0.005, rings=3, segs=6, flatten=(0.90, 0.35), mat_idx=1, weights=we)

    sb.add_tube(
        [(0, 0.34, 0.51), (0, 0.48, 0.56), (0, 0.59, 0.65), (0, 0.66, 0.73)],
        [0.036, 0.028, 0.022, 0.013], segs=8, mat_idx=0,
        weights=lambda co: {"tail1": 1.0} if co.y < 0.50 else {"tail2": 1.0},
    )

    for side, sfx in ((-1.0, "R"), (1.0, "L")):
        sb.add_limb((side * 0.086, -0.22, 0.50), (side * 0.086, -0.20, 0.27), 0.048, 0.032, rings=4, segs=10, mat_idx=0,
                    weights=cp.w_blend_z(f"front_lower_{sfx}", f"front_upper_{sfx}", 0.24, 0.33))
        sb.add_limb((side * 0.086, -0.20, 0.27), (side * 0.086, -0.23, 0.022), 0.030, 0.020, rings=4, segs=10, mat_idx=1,
                    weights=cp.w_rigid(f"front_lower_{sfx}"))
        sb.add_lathe([(0.025, 0.0), (0.028, 0.014), (0.020, 0.032)], segs=10, center=(side * 0.086, -0.252, 0.0), scale_xy=(1.0, 1.55),
                     mat_idx=1, weights=cp.w_rigid(f"front_lower_{sfx}"))

        sb.add_limb((side * 0.088, 0.27, 0.50), (side * 0.088, 0.35, 0.27), 0.062, 0.036, rings=4, segs=10, mat_idx=0,
                    weights=cp.w_blend_z(f"back_lower_{sfx}", f"back_upper_{sfx}", 0.24, 0.34))
        sb.add_limb((side * 0.088, 0.35, 0.27), (side * 0.088, 0.30, 0.022), 0.032, 0.020, rings=4, segs=10, mat_idx=1,
                    weights=cp.w_rigid(f"back_lower_{sfx}"))
        sb.add_lathe([(0.025, 0.0), (0.028, 0.014), (0.020, 0.032)], segs=10, center=(side * 0.088, 0.278, 0.0), scale_xy=(1.0, 1.55),
                     mat_idx=1, weights=cp.w_rigid(f"back_lower_{sfx}"))

    sb.build_object(armature_obj=arm)

    def clip(name, dur, keys, fn):
        cp.add_armature_nla_clip(arm, name, dur, keys, fn)

    clip("idle", 1.8, 7, lambda u: {
        "pelvis": _pose((0, 0, math.sin(u * math.tau) * 0.005), (0, 0, 0)),
        "spine2": _pose(None, (math.sin(u * math.tau) * 2.0, 0, 0)),
        "head": _pose(None, (math.sin(u * math.tau) * 3.0, 0, math.cos(u * math.tau) * 4.0)),
        "ear_L": _pose(None, (0, 0, math.sin(u * math.tau * 2) * 8.0)),
        "ear_R": _pose(None, (0, 0, -math.sin(u * math.tau * 2) * 8.0)),
        "tail1": _pose(None, (0, 0, math.sin(u * math.tau) * 14.0)),
        "tail2": _pose(None, (0, 0, math.sin(u * math.tau - 0.6) * 18.0)),
    })

    def dog_walk(u):
        ph = u * math.tau
        s, c = math.sin(ph), math.cos(ph)
        return {
            "pelvis": _pose((0, 0, abs(s) * 0.014), (s * 2.5, 0, -s * 4.0)),
            "spine2": _pose(None, (-s * 2.5, 0, s * 5.0)),
            "head": _pose(None, (4.0, 0, -s * 3.0)),
            "front_upper_L": _pose(None, (-s * 28.0, 0, 0)), "front_lower_L": _pose(None, (max(0, c) * 36.0, 0, 0)),
            "front_upper_R": _pose(None, (s * 28.0, 0, 0)), "front_lower_R": _pose(None, (max(0, -c) * 36.0, 0, 0)),
            "back_upper_R": _pose(None, (-s * 26.0, 0, 0)), "back_lower_R": _pose(None, (-max(0, c) * 28.0, 0, 0)),
            "back_upper_L": _pose(None, (s * 26.0, 0, 0)), "back_lower_L": _pose(None, (-max(0, -c) * 28.0, 0, 0)),
            "tail1": _pose(None, (0, 0, s * 16.0)),
        }

    clip("walk", 0.72, 13, dog_walk)
    clip("ear", 0.75, 9, lambda u: {
        "neck": _pose(None, (-18.0 * math.sin(u * math.pi), 0, math.sin(u * math.pi) * 16.0)),
        "head": _pose(None, (-12.0 * math.sin(u * math.pi), math.sin(u * math.pi) * 10.0, math.sin(u * math.pi) * 24.0)),
        "ear_L": _pose(None, (-24.0 * math.sin(u * math.pi), -12.0 * math.sin(u * math.pi), 22.0 * math.sin(u * math.tau))),
        "ear_R": _pose(None, (-24.0 * math.sin(u * math.pi), 12.0 * math.sin(u * math.pi), -22.0 * math.sin(u * math.tau))),
        "tail1": _pose(None, (-16.0 * math.sin(u * math.pi), 0, 0)),
    })

    def dog_chase(u):
        ph = u * math.tau
        s, c = math.sin(ph), math.cos(ph)
        return {
            "pelvis": _pose((0, 0, c * 0.055), (s * 14.0, 0, 0)),
            "spine1": _pose(None, (-s * 18.0, 0, 0)),
            "spine2": _pose(None, (-s * 14.0, 0, 0)),
            "neck": _pose(None, (14.0, 0, 0)),
            "head": _pose(None, (-12.0, 0, 0)),
            "ear_L": _pose(None, (18.0, 0, 0)), "ear_R": _pose(None, (18.0, 0, 0)),
            "front_upper_L": _pose(None, (-s * 48.0 - 10.0, 0, 0)), "front_lower_L": _pose(None, (max(0, c) * 62.0, 0, 0)),
            "front_upper_R": _pose(None, (-math.sin(ph - 0.5) * 48.0 - 10.0, 0, 0)), "front_lower_R": _pose(None, (max(0, math.cos(ph - 0.5)) * 62.0, 0, 0)),
            "back_upper_L": _pose(None, (s * 48.0 + 8.0, 0, 0)), "back_lower_L": _pose(None, (-max(0, -c) * 45.0, 0, 0)),
            "back_upper_R": _pose(None, (math.sin(ph - 0.5) * 48.0 + 8.0, 0, 0)), "back_lower_R": _pose(None, (-max(0, -math.cos(ph - 0.5)) * 45.0, 0, 0)),
            "tail1": _pose(None, (12.0 - s * 10.0, 0, 0)),
        }

    clip("chase", 0.44, 13, dog_chase)
    clip("sniff", 1.3, 11, lambda u: {
        "pelvis": _pose((0, 0, -0.04), (6.0, 0, 0)),
        "spine2": _pose(None, (14.0, 0, 0)),
        "neck": _pose(None, (44.0, 0, math.sin(u * math.tau * 2) * 14.0)),
        "head": _pose(None, (24.0 + math.sin(u * math.tau * 4) * 5.0, 0, math.sin(u * math.tau * 2) * 18.0)),
        "ear_L": _pose(None, (16.0, 0, 0)), "ear_R": _pose(None, (16.0, 0, 0)),
        "tail1": _pose(None, (0, 0, math.sin(u * math.tau * 2) * 18.0)),
    })

    out_path = os.path.join(OUT_DIR, "dog.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== 8. GUARD (1.69 m)

def build_guard():
    cp.reset_scene()
    p = build_humanoid_proportions(total_h=1.69, is_child=False, shoulder_w=0.44)

    mats = [
        cp.make_fabric_material("M_gd_robe", "#3B393B", "#232123", mud_bottom=0.14, size=256, seed=801),
        cp.make_fabric_material("M_gd_collar", "#D4C6A8", "#9E9176", size=128, seed=803),
        cp.make_fabric_material("M_gd_cap", "#29313E", "#191E28", size=128, seed=805),
        cp.make_fabric_material("M_gd_sash", "#5D4838", "#382A1F", size=128, seed=807),
        cp.make_metal_material("M_gd_brass", "#BD9450", "#E4C076", metallic=0.78, roughness=0.36, seed=809),
        cp.make_skin_material("M_gd_skin", "#D4A382", "#B27F62", seed=811),
        cp.make_solid_material("M_gd_silver", "#BDBBB4", roughness=0.72),
        cp.make_solid_material("M_gd_eye_w", "#ECE6DA", roughness=0.25),
        cp.make_solid_material("M_gd_eye_d", "#181412", roughness=0.18),
        cp.make_solid_material("M_gd_mouth", "#8C584A", roughness=0.68),
        cp.make_fabric_material("M_gd_pants", "#2B2B2E", "#1A1A1C", size=128, seed=813),
        cp.make_fabric_material("M_gd_boot", "#2A2420", "#181412", size=128, seed=815),
        cp.make_solid_material("M_gd_sole", "#968A74", roughness=0.88),
    ]
    extra_bones = [
        ("tunic_F", (0, -0.09, p["waist_z"] - 0.03), (0, -0.10, p["hip_z"] - 0.28), "pelvis"),
        ("tunic_B", (0, 0.09, p["waist_z"] - 0.03), (0, 0.10, p["hip_z"] - 0.28), "pelvis"),
    ]
    arm = cp.create_armature("Guard_Rig", make_humanoid_bone_specs(p, extra_bones))
    sb = cp.SculptBuilder("Guard", mats)

    # Elderly watchman with silver brows/beard + tucked hair (under_helmet=True so ZERO cap clipping!)
    sculpt_stylized_head(sb, p, 5, 6, 7, 8, 6, 9, beard_mat=6, has_topknot=False, under_helmet=True)

    # Authentic Ming Soft Six-Panel Melon Cap (六合一统帽) cleanly enveloping crown
    hc_z = (p["head_bot"] + p["head_top"]) * 0.5
    hh = p["head_h"] * 0.5
    cb = hc_z + hh * 0.26
    ct = p["total_h"] - 0.014
    w_head = cp.w_rigid("head")
    sb.add_lathe(
        [
            (hh * 0.90, cb), (hh * 0.95, cb + 0.028), (hh * 0.91, cb + 0.048),
            (hh * 0.85, cb + 0.092), (hh * 0.58, ct - 0.018), (hh * 0.14, ct),
        ],
        segs=20, center=(0, 0.008, 0), scale_xy=(1.0, 1.08), mat_idx=2, weights=w_head,
    )
    sb.add_ellipsoid((0, 0.008, p["total_h"] - 0.008), (0.012, 0.012, 0.008), u_segs=8, v_segs=5, mat_idx=4, weights=w_head)

    sculpt_ming_torso_and_tunic(
        sb, p, mat_tunic=0, mat_collar=1, mat_belt=3, mat_buckle=4,
        tunic_hem_z=p["hip_z"] - 0.30, quilted=True, has_skirt_bones=True,
    )
    sculpt_humanoid_limbs(sb, p, mat_sleeve=0, mat_cuff=1, mat_skin=5, mat_pants=10, mat_wrap=3, mat_boot=11, mat_sole=12, wide_sleeves=True)
    sb.build_object(armature_obj=arm)

    arm_x = p["sh_half"] * 0.96
    cp.add_bone_socket(arm, "hand_R_socket", "hand_R", (-arm_x * 1.15, -0.045, p["wrist_z"] - 0.035))

    def clip(name, dur, keys, fn):
        cp.add_armature_nla_clip(arm, name, dur, keys, fn)

    clip("idle", 2.2, 7, lambda u: {
        "pelvis": _pose((0, 0, math.sin(u * math.tau) * 0.004), (2.0, 0, 0)),
        "spine": _pose(None, (4.0, 0, 0)),
        "chest": _pose(None, (2.0 + math.sin(u * math.tau) * 1.4, 0, 0)),
        "head": _pose(None, (-2.0, 0, math.sin(u * math.tau) * 3.0)),
        "upperarm_R": _pose(None, (-34.0, 5.0, 0)), "forearm_R": _pose(None, (-38.0, 0, 0)),
        "upperarm_L": _pose(None, (-14.0, -5.0, 0)), "forearm_L": _pose(None, (-22.0, 0, 0)),
    })

    def guard_walk(u, lamp_high=False):
        ph = u * math.tau
        lh, lk, lf = _leg_cycle(ph, 22.0, 32.0, 10.0)
        rh, rk, rf = _leg_cycle(ph + math.pi, 22.0, 32.0, 10.0)
        s = math.sin(ph)
        return {
            "pelvis": _pose((0, 0, abs(math.cos(ph)) * 0.015), (4.0, s * 2.0, -s * 4.0)),
            "spine": _pose(None, (6.0, 0, s * 4.0)),
            "head": _pose(None, (-4.0, 0, -s * 3.0)),
            "thigh_L": _pose(None, (lh, 0, 0)), "shin_L": _pose(None, (lk, 0, 0)), "foot_L": _pose(None, (lf, 0, 0)),
            "thigh_R": _pose(None, (rh, 0, 0)), "shin_R": _pose(None, (rk, 0, 0)), "foot_R": _pose(None, (rf, 0, 0)),
            "upperarm_R": _pose(None, (-72.0 + s * 4.0 if lamp_high else -36.0 + s * 10.0, 6.0, 0)),
            "forearm_R": _pose(None, (-44.0 if lamp_high else -34.0, 0, 0)),
            "upperarm_L": _pose(None, (-14.0 + s * 16.0, -6.0, 0)),
            "forearm_L": _pose(None, (-22.0, 0, 0)),
        }

    clip("walk", 1.10, 13, lambda u: guard_walk(u, False))
    clip("open_door", 1.15, 9, lambda u: {
        "pelvis": _pose((0, 0, 0.0), (4.0, 0, -u * 18.0)),
        "spine": _pose(None, (8.0, 0, -u * 22.0)),
        "head": _pose(None, (-4.0, 0, u * 14.0)),
        "upperarm_L": _pose(None, (-68.0 + u * 30.0, -14.0 - u * 26.0, 0)),
        "forearm_L": _pose(None, (-36.0 - u * 28.0, 0, 0)),
        "upperarm_R": _pose(None, (-58.0 - math.sin(u * math.pi) * 24.0, 8.0, 0)),
        "forearm_R": _pose(None, (-48.0, 0, 0)),
    })
    clip("lantern", 1.6, 7, lambda u: {
        "pelvis": _pose((0, 0, 0.0), (4.0, 0, 0)),
        "spine": _pose(None, (8.0, 0, 0)),
        "head": _pose(None, (10.0, 0, math.sin(u * math.tau) * 4.0)),
        "upperarm_R": _pose(None, (-78.0 + math.sin(u * math.tau) * 3.0, 6.0, 8.0)),
        "forearm_R": _pose(None, (-38.0, 0, 6.0)),
        "upperarm_L": _pose(None, (-24.0, -8.0, -8.0)), "forearm_L": _pose(None, (-32.0, 0, 0)),
    })
    clip("write", 1.4, 13, lambda u: {
        "pelvis": _pose((0, 0, -0.04), (8.0, 0, 0)),
        "spine": _pose(None, (18.0, 0, 0)),
        "chest": _pose(None, (12.0, 0, 0)),
        "head": _pose(None, (24.0, 0, math.sin(u * math.tau) * 4.0)),
        "upperarm_R": _pose(None, (-54.0 + math.sin(u * math.tau * 2) * 6.0, 8.0, 14.0)),
        "forearm_R": _pose(None, (-42.0 + math.cos(u * math.tau * 2) * 8.0, 0, 12.0)),
        "hand_R": _pose(None, (math.sin(u * math.tau * 4) * 8.0, 0, 0)),
        "upperarm_L": _pose(None, (-46.0, -8.0, -14.0)), "forearm_L": _pose(None, (-34.0, 0, -12.0)),
    })
    clip("hover", 1.8, 7, lambda u: {
        "pelvis": _pose((0, 0, -0.04), (8.0, 0, 0)),
        "spine": _pose(None, (16.0, 0, 0)),
        "chest": _pose(None, (10.0 + math.sin(u * math.tau) * 1.2, 0, 0)),
        "head": _pose(None, (22.0, 0, 0)),
        "upperarm_R": _pose(None, (-58.0, 8.0, 14.0)),
        "forearm_R": _pose(None, (-48.0 + math.sin(u * math.tau) * 2.5, 0, 10.0)),
        "upperarm_L": _pose(None, (-44.0, -8.0, -14.0)), "forearm_L": _pose(None, (-32.0, 0, -10.0)),
    })
    clip("carry_lamp", 1.08, 13, lambda u: guard_walk(u, True))

    out_path = os.path.join(OUT_DIR, "guard.glb")
    cp.export_glb(out_path, animated=True, is_skinned=True)
    return out_path


# ===================================================================== Contract Audit

CHAR_CONTRACT = {
    "zhoushu.glb": {
        "target_h": 1.69, "tol": 0.04,
        "sockets": ["hand_R_socket", "hand_L_socket", "back_socket", "head_socket"],
        "anims": ["idle", "walk", "run", "aim_idle", "aim_run", "fire", "roll", "cover", "push", "kneel",
                  "carry_idle", "carry_run", "carry_fire", "knock", "offer", "hit", "limp", "down"],
    },
    "xiaoman.glb": {
        "target_h": 1.08, "tol": 0.04,
        "sockets": ["hand_R_socket"],
        "anims": ["idle", "walk", "run", "jump", "crouch_idle", "crouch_walk", "pull_idle", "pull_walk",
                  "aim", "throw", "knock", "offer", "listen", "fear", "shiver", "back_ride"],
    },
    "enemy_gunner.glb": {
        "target_h": 1.62, "tol": 0.04,
        "sockets": ["hand_R_socket"],
        "anims": ["idle", "walk", "aim", "fire", "hit", "stagger", "down"],
    },
    "enemy_shield.glb": {
        "target_h": 1.62, "tol": 0.04,
        "sockets": ["hand_L_socket", "hand_R_socket"],
        "anims": ["idle", "walk", "guard", "bash", "shield_break", "hit", "stagger", "down"],
    },
    "enemy_breaker.glb": {
        "target_h": 1.66, "tol": 0.04,
        "sockets": ["hand_R_socket"],
        "anims": ["idle", "walk", "charge", "swing", "hit", "stagger", "down"],
    },
    "scavenger.glb": {
        "target_h": 1.62, "tol": 0.04,
        "sockets": ["hand_R_socket"],
        "anims": ["idle", "walk", "turn", "chase"],
    },
    "dog.glb": {
        "target_h": 0.89, "tol": 0.08,
        "sockets": [],
        "anims": ["idle", "walk", "ear", "chase", "sniff"],
    },
    "guard.glb": {
        "target_h": 1.69, "tol": 0.04,
        "sockets": ["hand_R_socket"],
        "anims": ["idle", "walk", "open_door", "lantern", "write", "hover", "carry_lamp"],
    },
}


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    builders = [
        build_zhoushu,
        build_xiaoman,
        build_enemy_gunner,
        build_enemy_shield,
        build_enemy_breaker,
        build_scavenger,
        build_dog,
        build_guard,
    ]
    total_raw = 0
    total_z = 0
    errors = []

    print("\n================ BUILDING 8 REFINED MING CHARACTERS ================")
    for fn in builders:
        path = fn()
        info = cp.inspect_glb(path)
        fname = info["file"]
        spec = CHAR_CONTRACT[fname]
        total_raw += info["bytes"]
        total_z += info["zbytes"]

        missing_socks = [s for s in spec["sockets"] if s not in info["nodes"]]
        missing_anims = [a for a in spec["anims"] if a not in info["anims"]]
        if missing_socks:
            errors.append(f"{fname}: missing sockets {missing_socks}")
        if missing_anims:
            errors.append(f"{fname}: missing anims {missing_anims}")
        if info["bones"] > 32:
            errors.append(f"{fname}: bones {info['bones']} > 32!")
        if info["has_morphs"] or info["has_draco"]:
            errors.append(f"{fname}: forbidden morph/draco detected!")
        if abs(info["bmin"][1]) > 0.025:
            errors.append(f"{fname}: ground min_y={info['bmin'][1]} not near 0!")
        if abs(info["height"] - spec["target_h"]) > spec["tol"]:
            errors.append(f"{fname}: height={info['height']}m vs target {spec['target_h']}m (tol {spec['tol']})")

        print(
            f"[CHAR] {fname:<20s} {info['bytes']/1024:6.1f}KB (z:{info['zbytes']/1024:5.1f}KB) "
            f"tris={info['tris']:4d} bones={info['bones']:2d} anims={len(info['anims']):2d} "
            f"h={info['height']:.3f}m y0={info['bmin'][1]:.3f}m imgs={info['images']}"
        )

    print(f"TOTAL CHARS: {total_raw/1024/1024:.2f} MB raw / {total_z/1024/1024:.2f} MB compressed")
    if errors:
        print("CONTRACT ERRORS:")
        for e in errors:
            print("  ERROR:", e)
        sys.exit(1)
    print("ALL 8 CHARACTERS PASSED 100% CONTRACT VALIDATION!")


if __name__ == "__main__":
    main()
