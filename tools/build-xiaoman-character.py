#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build pure orthogonal voxel 3D Xiaoman character (assets/xiaoman3d/xiaoman.glb).

Design contract (V3 17-joint biomechanical upgrade):
- Pure orthogonal voxel (Style 2, MagicaVoxel / pixel-block aesthetic) faithful to prologue Xiaoman
  (art-source/characters/xiaoman.png & docs/守望-明朝全局美术设定.md).
- Bright luminous Ming palette (bright vermilion-coral tunic, cream cross-collar & sash,
  warm sunlit peach face with bright eyes, bright slate-teal lantern pants, cream leg wraps,
  straw sandals, tan crossbody satchel, warm amber-gold wrist compass pouch) so Xiaoman pops
  clearly against dark realistic 3D scenes.
- 6 full distinct sides (Front +Z, Back -Z, Left -X, Right +X, Top +Y, Bottom -Y).
- Standing height ~0.616 m (aligns with CHILD_H = 56 game units = 0.56 m + twin buns; bounds strictly in 0.54..0.63 m),
  anatomical bent-knee crouch height ~0.39 m (< 0.44 m low arch / table / culvert clearance, zero pelvis scale squash).
- 17 articulated nodes (elbows forearm_L/R, knees shin_L/R, independent swinging satchel) + hand_R_socket
  parented to forearm_R + 13 embedded biomechanical glTF animations (exact contract preserved).

Usage:
    python3 tools/build-xiaoman-character.py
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
    euler_deg_to_quat,
    hex_rgb,
    resolve_deferred_uvs,
)

# ---------------------------------------------------------------- Bright Ming Palette
SKIN       = hex_rgb("#FDE0C0")
SKIN_SHADE = hex_rgb("#EEBE94")
CHEEK      = hex_rgb("#FAA496")
EYE_DARK   = hex_rgb("#241814")
EYE_WHITE  = hex_rgb("#FFFFFF")
BROW       = hex_rgb("#4A2F24")
MOUTH      = hex_rgb("#D87B6E")

HAIR       = hex_rgb("#422D25")
HAIR_HI    = hex_rgb("#68483B")
HAIR_DEEP  = hex_rgb("#2B1C17")
RIBBON     = hex_rgb("#FF493D")
RIBBON_HI  = hex_rgb("#FF7A6B")

TUNIC      = hex_rgb("#F25F48")
TUNIC_HI   = hex_rgb("#FF866E")
TUNIC_DEEP = hex_rgb("#C93E2B")
CREAM      = hex_rgb("#FBF2DA")
CREAM_SH   = hex_rgb("#E5D5B2")
SASH       = hex_rgb("#FCEBBF")
SASH_TIE   = hex_rgb("#F6D488")

SATCHEL    = hex_rgb("#DF9F56")
SATCHEL_HI = hex_rgb("#F5BE76")
SATCHEL_DK = hex_rgb("#A86C32")
STRAP      = hex_rgb("#BA7B3E")

PANTS      = hex_rgb("#648D96")
PANTS_HI   = hex_rgb("#82B0BA")
PANTS_DK   = hex_rgb("#466972")
WRAP       = hex_rgb("#F5EAD0")
WRAP_SH    = hex_rgb("#D5C49E")
SANDAL     = hex_rgb("#D49E5A")
SOLE       = hex_rgb("#6B4B2E")

COMPASS    = hex_rgb("#FFD25A")
COMPASS_DK = hex_rgb("#D49A28")
COMPASS_RD = hex_rgb("#FF4E40")

# Voxel unit: 2.2 cm -> standing height ~28 voxels = 0.616 m (head top ~0.58 m, buns ~0.620 m)
VS = 0.022


def make_grid(ox_vox: float, oy_vox: float, oz_vox: float) -> VoxelGrid:
    """Create voxel grid whose local origin places (0,0,0) voxel corner at (ox_vox, oy_vox, oz_vox)*VS."""
    return VoxelGrid(VS, (ox_vox * VS, oy_vox * VS, oz_vox * VS))


def build_pelvis() -> VoxelGrid:
    # Local pivot at hip center (0, 0.22, 0). Spans y = -1..+1 voxels around hip.
    g = make_grid(-3.5, -1.0, -2.5)
    # Tunic skirt hem (x=0..6, y=0..1, z=0..4)
    g.fill(0, 6, 0, 1, 0, 4, TUNIC)
    # Front (+Z, z=4) lower overlap hem & cream sash tail hanging
    g.fill(0, 6, 0, 0, 4, 4, TUNIC_DEEP)
    g.set(3, 1, 4, SASH)
    g.set(3, 0, 4, SASH_TIE)
    g.set(4, 0, 4, SASH)
    # Back (-Z, z=0) lower tunic hem with small warm patch
    g.fill(0, 6, 0, 0, 0, 0, TUNIC_DEEP)
    g.set(2, 1, 0, TUNIC_HI)
    return g


def build_satchel() -> VoxelGrid:
    """Independent swinging crossbody satchel hanging from left hip pivot (-4.0*VS, 0.5*VS, 0.0)."""
    g = make_grid(-1.0, -2.5, -1.5)
    g.fill(0, 1, 0, 2, 0, 2, SATCHEL)
    g.fill(0, 1, 2, 2, 0, 2, SATCHEL_HI)      # flap top
    g.paint_box(0, 0, 0, 0, 0, 2, SATCHEL_DK) # lower seam shadow
    g.set(0, 1, 1, COMPASS, "brass")          # brass clasp on outer face
    return g


def build_torso() -> VoxelGrid:
    # Local pivot at waist (0, 0.242, 0), extends upward y = 0..7 voxels (0.176 m tall)
    g = make_grid(-3.5, 0.0, -2.5)
    g.fill(0, 6, 0, 6, 0, 4, TUNIC)
    # Slight shoulder taper at top row y=6
    g.carve(0, 0, 6, 6, 0, 0)
    g.carve(6, 6, 6, 6, 0, 0)
    g.carve(0, 0, 6, 6, 4, 4)
    g.carve(6, 6, 6, 6, 4, 4)
    # Bright sunlit upper shoulders & chest highlights
    g.paint_box(1, 5, 5, 6, 1, 3, TUNIC_HI)

    # Cream sash wrapping all 4 sides at y=1
    g.paint_box(0, 6, 1, 1, 0, 4, SASH)
    # Front (+Z, z=4) sash bow knot & Ming right-lapel cross-collar (右衽斜襟)
    g.set(3, 1, 4, SASH_TIE)
    g.set(4, 1, 4, CREAM)
    collar_front = [
        (2, 6, 4), (4, 6, 4),
        (2, 5, 4), (3, 5, 4), (4, 5, 4),
        (3, 4, 4), (4, 4, 4),
        (4, 3, 4),
        (4, 2, 4),
    ]
    for x, y, z in collar_front:
        g.set(x, y, z, CREAM)
    g.set(3, 6, 4, SKIN)
    strap_front = [(5, 6, 4), (4, 5, 4), (3, 4, 4), (2, 3, 4), (1, 2, 4), (0, 2, 4)]
    for x, y, z in strap_front:
        g.set(x, y, z, STRAP)

    # Back (-Z, z=0) details: cream back collar, diagonal strap across back, warm stitched patch
    g.fill(2, 4, 6, 6, 0, 0, CREAM)
    strap_back = [(5, 6, 0), (4, 5, 0), (3, 4, 0), (2, 3, 0), (1, 2, 0), (0, 2, 0)]
    for x, y, z in strap_back:
        g.set(x, y, z, STRAP)
    g.fill(4, 5, 2, 3, 0, 0, TUNIC_HI)
    g.set(5, 2, 0, CREAM_SH)
    g.set(5, 6, 1, STRAP)
    g.set(5, 6, 2, STRAP)
    g.set(5, 6, 3, STRAP)

    # Left side (-X, x=0): satchel strap descending into hip bag
    g.set(0, 2, 1, STRAP)
    g.set(0, 2, 2, STRAP)
    g.set(0, 2, 3, STRAP)
    g.set(0, 1, 2, SATCHEL_DK)

    # Right side (+X, x=6): bright tunic side seam & sash knot detail
    g.set(6, 2, 2, TUNIC_HI)
    g.set(6, 1, 2, SASH_TIE)

    # Neck stub at y=7
    g.fill(2, 4, 7, 7, 1, 3, SKIN_SHADE)
    g.set(3, 7, 3, SKIN)
    return g


def build_head() -> VoxelGrid:
    g = make_grid(-4.5, 0.0, -4.0)
    g.fill(0, 8, 0, 7, 0, 7, SKIN)
    for cx in (0, 8):
        for cy in (0, 7):
            for cz in (0, 7):
                g.clear(cx, cy, cz)
    g.carve(0, 0, 7, 7, 0, 7)
    g.carve(8, 8, 7, 7, 0, 7)

    g.paint_box(0, 8, 6, 7, 0, 7, HAIR)
    g.paint_box(2, 6, 7, 7, 2, 5, HAIR_HI)
    g.paint_box(0, 8, 1, 6, 0, 2, HAIR)
    g.paint_box(1, 7, 4, 6, 0, 0, HAIR_HI)
    g.paint_box(1, 7, 1, 1, 0, 1, HAIR_DEEP)
    g.paint_box(2, 6, 0, 0, 0, 1, SKIN_SHADE)

    for sx in (0, 8):
        g.paint_box(sx, sx, 2, 6, 1, 5, HAIR)
        g.paint_box(sx, sx, 5, 6, 3, 6, HAIR)
        g.paint_box(sx, sx, 4, 5, 2, 3, HAIR_HI)
        g.set(sx, 2, 4, SKIN)
        g.set(sx, 3, 4, SKIN)
        g.set(sx, 2, 3, SKIN_SHADE)

    g.paint_box(1, 7, 6, 6, 7, 7, HAIR)
    g.set(1, 5, 7, HAIR)
    g.set(2, 5, 7, HAIR)
    g.set(4, 5, 7, HAIR)
    g.set(6, 5, 7, HAIR)
    g.set(7, 5, 7, HAIR)
    g.set(3, 6, 7, HAIR_HI)
    g.set(5, 6, 7, HAIR_HI)

    g.set(2, 4, 7, BROW)
    g.set(6, 4, 7, BROW)
    g.set(2, 3, 7, EYE_WHITE)
    g.set(3, 3, 7, EYE_DARK)
    g.set(2, 2, 7, EYE_DARK)
    g.set(3, 2, 7, EYE_DARK)
    g.set(5, 3, 7, EYE_WHITE)
    g.set(6, 3, 7, EYE_DARK)
    g.set(5, 2, 7, EYE_DARK)
    g.set(6, 2, 7, EYE_DARK)
    g.set(1, 1, 7, CHEEK)
    g.set(7, 1, 7, CHEEK)
    g.set(4, 1, 7, MOUTH)
    g.paint_box(2, 6, 0, 0, 6, 7, SKIN_SHADE)
    g.set(4, 0, 7, SKIN)
    return g


def build_bun(side: int) -> VoxelGrid:
    """Ming twin hair bun (双髻) with bright red ribbon wrap! side=-1 (left) or +1 (right)."""
    g = make_grid(-2.0, -2.0, -2.0)
    g.fill(0, 3, 0, 3, 0, 3, HAIR)
    for cx in (0, 3):
        for cy in (0, 3):
            for cz in (0, 3):
                g.clear(cx, cy, cz)
    g.paint_box(1, 2, 3, 3, 1, 2, HAIR_HI)
    inner_x = 3 if side < 0 else 0
    g.paint_box(inner_x, inner_x, 0, 3, 0, 3, RIBBON)
    g.paint_box(inner_x, inner_x, 2, 3, 1, 2, RIBBON_HI)
    g.fill(1, 2, 1, 2, 0, 0, RIBBON)
    g.set(1, 2, 0, RIBBON_HI)
    return g


def build_ribbon() -> VoxelGrid:
    """Trailing bright vermilion voxel hair ribbon hanging down behind each bun (animated!)."""
    g = make_grid(-0.5, -4.0, -0.5)
    g.set(0, 3, 0, RIBBON_HI)
    g.set(0, 2, 0, RIBBON)
    g.set(0, 1, -1, RIBBON)
    g.set(0, 0, -1, RIBBON_HI)
    return g


def build_upper_arm() -> VoxelGrid:
    """Upper Ming wide sleeve from shoulder pivot y=0 down to elbow y=-3*VS."""
    g = make_grid(-1.0, -3.0, -1.0)
    g.fill(0, 1, 0, 2, 0, 1, TUNIC)
    g.paint_box(0, 1, 1, 2, 0, 1, TUNIC_HI)
    return g


def build_forearm(is_right: bool) -> VoxelGrid:
    """Lower sleeve + rolled cream cuff + hand (+ right wrist compass) from elbow pivot y=0 down to y=-3*VS."""
    g = make_grid(-1.0, -3.0, -1.0)
    # Elbow overlap & rolled cream cuff (y=2)
    g.fill(0, 1, 2, 2, 0, 1, CREAM)
    # Right wrist Ming compass pouch (腕上指南针布套)
    if is_right:
        g.set(1, 1, 1, COMPASS, "brass")
        g.set(1, 1, 0, COMPASS_DK, "brass")
        g.set(1, 2, 1, COMPASS_RD)
    # Warm peach voxel hand (y=0..1)
    g.fill(0, 1, 0, 1, 0, 1, SKIN)
    if is_right:
        g.set(2, 1, 1, COMPASS, "brass")
        g.set(2, 1, 0, COMPASS_DK, "brass")
    return g


def build_thigh() -> VoxelGrid:
    """Upper puffy Ming lantern trouser thigh from hip pivot y=0 down to knee y=-5*VS."""
    g = make_grid(-1.5, -5.0, -1.5)
    g.fill(0, 2, 0, 4, 0, 2, PANTS)
    g.paint_box(0, 2, 2, 4, 2, 2, PANTS_HI)   # front thigh highlight
    g.paint_box(0, 2, 0, 1, 0, 0, PANTS_DK)   # back knee fold
    return g


def build_shin() -> VoxelGrid:
    """Cream Ming leg wraps + straw cloth sandal from knee pivot y=0 down to sole y=-5*VS."""
    g = make_grid(-1.5, -5.0, -1.5)
    # Slight trouser-to-wrap overlap tuck at top knee voxel y=4
    g.fill(0, 1, 2, 4, 0, 1, WRAP)
    g.set(0, 3, 1, WRAP_SH)
    g.set(1, 2, 0, WRAP_SH)
    # Straw cloth sandal (y=0..1, extended forward to +Z=2 for toe!)
    g.fill(0, 1, 0, 0, 0, 2, SOLE)
    g.fill(0, 1, 1, 1, 0, 2, SANDAL)
    g.set(0, 1, 2, WRAP)
    return g


# ---------------------------------------------------------------- Biomechanical Keyframe Animations

def build_animations(nodes):
    """Build 13 biomechanically articulated glTF keyframe animations targeting the 17 rigid nodes.

    Rotation sign convention (+Z front, -Y downward limb):
      - Negative rx swings limbs FORWARD (+Z) / bends elbows forward (anatomical flexion).
      - Positive rx swings limbs BACKWARD (-Z) / bends knees backward (anatomical flexion) / leans torso forward.
    """
    anims = []
    pelvis_rest_y = 10.0 * VS  # 0.220 m

    def q(rx=0.0, ry=0.0, rz=0.0):
        return euler_deg_to_quat(rx, ry, rz)

    def make_clip(name, duration, samples, pose_fn):
        times = [duration * i / (samples - 1) for i in range(samples)]
        tracks_map = {}
        for i in range(samples):
            u = i / (samples - 1)
            pose = pose_fn(u)
            for (nkey, path), val in pose.items():
                tracks_map.setdefault((nkey, path), []).append(val)
        tracks = []
        for (nkey, path), vals in tracks_map.items():
            tracks.append((nodes[nkey], path, times, vals))
        anims.append((name, tracks))

    def leg_cycle(phase_rad: float, stride_deg: float, swing_knee: float, stance_knee: float):
        """Biomechanical human leg curve: asymmetric swing knee tuck + cushioned heel-strike flexion."""
        # hip: negative = forward (+Z), positive = backward (-Z)
        s = math.sin(phase_rad)
        c = math.cos(phase_rad)
        hip_rx = -s * stride_deg
        # During forward swing (c > 0), knee bends deeply to clear ground; on heel-strike (s > 0.5), soft cushion
        swing_lift = max(0.0, c)
        push_bend = max(0.0, -c) * 0.35
        strike_cushion = max(0.0, s - 0.35) * 0.28
        knee_rx = swing_knee * (swing_lift ** 1.15) + stance_knee * (push_bend + strike_cushion)
        return hip_rx, knee_rx

    # 1. idle: calm breathing, slight relaxed elbow bend, subtle weight shift, delayed ribbons & satchel
    def idle_pose(u):
        a = u * 2.0 * math.pi
        s = math.sin(a)
        c = math.cos(a)
        s_lag = math.sin(a - 0.7)
        return {
            ("pelvis", "translation"): (s * 0.003, pelvis_rest_y + s * 0.004, 0.0),
            ("pelvis", "rotation"): q(0.0, s * 1.5, s * 1.2),
            ("torso", "rotation"): q(2.0 + s * 2.2, -s * 1.5, -s * 1.0),
            ("head", "rotation"): q(-2.0 - s * 1.6, math.sin(a * 0.5) * 3.5, 0.0),
            ("arm_L", "rotation"): q(4.0 + s * 3.5, 0.0, 6.0 + c * 1.5),
            ("forearm_L", "rotation"): q(-14.0 - c * 3.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(4.0 - s * 3.5, 0.0, -6.0 - c * 1.5),
            ("forearm_R", "rotation"): q(-16.0 + c * 3.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(-3.0, 0.0, 1.5),
            ("shin_L", "rotation"): q(5.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(3.0, 0.0, -1.5),
            ("shin_R", "rotation"): q(4.0, 0.0, 0.0),
            ("satchel", "rotation"): q(2.0 + s_lag * 3.0, 0.0, 3.0 + s_lag * 2.0),
            ("ribbon_L", "rotation"): q(10.0 + s_lag * 9.0, 0.0, 4.0 + c * 3.5),
            ("ribbon_R", "rotation"): q(10.0 - s_lag * 8.0, 0.0, -4.0 - c * 3.5),
        }
    make_clip("idle", 2.1, 11, idle_pose)

    # 2. walk: authentic child heel-strike / passing / toe-off with knees, bent elbows & trailing satchel
    def walk_pose(u):
        a = u * 2.0 * math.pi
        s = math.sin(a)
        bob = -math.cos(2.0 * a)  # highest at passing (u=0.25, 0.75), lowest at contact (u=0, 0.5)
        bob_lag = -math.cos(2.0 * a - 0.85)
        l_hip, l_knee = leg_cycle(a, 28.0, 42.0, 14.0)
        r_hip, r_knee = leg_cycle(a + math.pi, 28.0, 42.0, 14.0)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y + bob * 0.012 - 0.005, 0.0),
            ("pelvis", "rotation"): q(0.0, s * 6.5, -s * 3.2),
            ("torso", "rotation"): q(7.0 + bob * 1.5, -s * 9.0, s * 2.8),
            ("head", "rotation"): q(-5.0 - bob * 1.0, s * 4.0, 0.0),
            ("leg_L", "rotation"): q(l_hip, 0.0, 0.0),
            ("shin_L", "rotation"): q(l_knee, 0.0, 0.0),
            ("leg_R", "rotation"): q(r_hip, 0.0, 0.0),
            ("shin_R", "rotation"): q(r_knee, 0.0, 0.0),
            ("arm_L", "rotation"): q(s * 26.0 + 4.0, 0.0, 8.0),
            ("forearm_L", "rotation"): q(-24.0 - max(0.0, -s) * 20.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-s * 26.0 + 4.0, 0.0, -8.0),
            ("forearm_R", "rotation"): q(-24.0 - max(0.0, s) * 20.0, 0.0, 0.0),
            ("satchel", "rotation"): q(8.0 + bob_lag * 7.0, 0.0, 6.0 + s * 6.0),
            ("ribbon_L", "rotation"): q(20.0 + bob_lag * 10.0, 0.0, 6.0 + s * 6.0),
            ("ribbon_R", "rotation"): q(20.0 + bob_lag * 10.0, 0.0, -6.0 + s * 6.0),
        }
    make_clip("walk", 0.68, 13, walk_pose)

    # 3. run: crisp energetic Ming child sprint — high knee lift, 80° elbow pump, counter-twist, streaming ribbons
    def run_pose(u):
        a = u * 2.0 * math.pi
        s = math.sin(a)
        flight = -math.cos(2.0 * a)  # double-bounce flight apex
        lag_f = -math.cos(2.0 * a - 0.95)
        l_hip, l_knee = leg_cycle(a, 50.0, 86.0, 22.0)
        r_hip, r_knee = leg_cycle(a + math.pi, 50.0, 86.0, 22.0)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y + flight * 0.024 - 0.014, 0.0),
            ("pelvis", "rotation"): q(3.0, s * 10.0, -s * 5.0),
            ("torso", "rotation"): q(16.0 + flight * 3.5, -s * 14.0, s * 4.0),
            ("head", "rotation"): q(-13.0 - flight * 2.0, s * 7.0, 0.0),
            ("leg_L", "rotation"): q(l_hip - 6.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(l_knee, 0.0, 0.0),
            ("leg_R", "rotation"): q(r_hip - 6.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(r_knee, 0.0, 0.0),
            ("arm_L", "rotation"): q(s * 48.0 + 12.0, 0.0, 12.0),
            ("forearm_L", "rotation"): q(-64.0 - max(0.0, -s) * 26.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-s * 48.0 + 12.0, 0.0, -12.0),
            ("forearm_R", "rotation"): q(-64.0 - max(0.0, s) * 26.0, 0.0, 0.0),
            ("satchel", "rotation"): q(24.0 + lag_f * 14.0, 0.0, 14.0 + s * 8.0),
            ("ribbon_L", "rotation"): q(52.0 + lag_f * 16.0, 0.0, 12.0 + s * 8.0),
            ("ribbon_R", "rotation"): q(52.0 + lag_f * 16.0, 0.0, -12.0 + s * 8.0),
        }
    make_clip("run", 0.42, 13, run_pose)

    # 4. jump: dynamic asymmetric tuck — lead knee high, rear leg trailing, bent arms balanced
    def jump_pose(u):
        arc = math.sin(u * math.pi)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y + 0.022 * arc, 0.0),
            ("pelvis", "rotation"): q(-4.0 * arc, 0.0, 0.0),
            ("torso", "rotation"): q(10.0 * arc + 4.0, 0.0, 0.0),
            ("head", "rotation"): q(-8.0 * arc, 0.0, 0.0),
            ("leg_L", "rotation"): q(-48.0 * arc - 14.0, 0.0, 4.0),
            ("shin_L", "rotation"): q(78.0 * arc + 24.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(22.0 * arc + 6.0, 0.0, -4.0),
            ("shin_R", "rotation"): q(34.0 * arc + 14.0, 0.0, 0.0),
            ("arm_L", "rotation"): q(-32.0 * arc - 8.0, 0.0, 34.0 * arc + 14.0),
            ("forearm_L", "rotation"): q(-52.0 * arc - 18.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-24.0 * arc - 4.0, 0.0, -34.0 * arc - 14.0),
            ("forearm_R", "rotation"): q(-46.0 * arc - 18.0, 0.0, 0.0),
            ("satchel", "rotation"): q(28.0 + 18.0 * arc, 0.0, 16.0),
            ("ribbon_L", "rotation"): q(38.0 + 26.0 * arc, 0.0, 14.0),
            ("ribbon_R", "rotation"): q(38.0 + 26.0 * arc, 0.0, -14.0),
        }
    make_clip("jump", 0.50, 9, jump_pose)

    # 5. crouch_idle: REAL anatomical deep knee-bend crouch (~0.39 m tall < 0.44 m clearance, NO pelvis scale squash!)
    def crouch_idle_pose(u):
        s = math.sin(u * 2.0 * math.pi)
        return {
            ("pelvis", "translation"): (0.0, 5.2 * VS + s * 0.004, 0.0),
            ("pelvis", "rotation"): q(8.0, 0.0, 0.0),
            ("torso", "rotation"): q(32.0 + s * 2.0, 0.0, 0.0),
            ("head", "rotation"): q(-32.0 - s * 1.5, 0.0, 0.0),
            ("leg_L", "rotation"): q(-72.0, 0.0, 8.0),
            ("shin_L", "rotation"): q(112.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(-72.0, 0.0, -8.0),
            ("shin_R", "rotation"): q(112.0, 0.0, 0.0),
            ("arm_L", "rotation"): q(-24.0, 0.0, 14.0),
            ("forearm_L", "rotation"): q(-48.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-24.0, 0.0, -14.0),
            ("forearm_R", "rotation"): q(-48.0, 0.0, 0.0),
            ("satchel", "rotation"): q(12.0, 0.0, 10.0),
            ("ribbon_L", "rotation"): q(22.0 + s * 6.0, 0.0, 6.0),
            ("ribbon_R", "rotation"): q(22.0 - s * 6.0, 0.0, -6.0),
        }
    make_clip("crouch_idle", 1.6, 9, crouch_idle_pose)

    # 6. crouch_walk: low stealth duck-creep under tables/arches with real alternating bent knees
    def crouch_walk_pose(u):
        a = u * 2.0 * math.pi
        s = math.sin(a)
        b = abs(s)
        return {
            ("pelvis", "translation"): (0.0, 5.2 * VS + b * 0.011, 0.0),
            ("pelvis", "rotation"): q(10.0, s * 8.0, -s * 4.0),
            ("torso", "rotation"): q(34.0, -s * 10.0, s * 4.5),
            ("head", "rotation"): q(-34.0, s * 6.0, 0.0),
            ("leg_L", "rotation"): q(-68.0 - s * 22.0, 0.0, 8.0),
            ("shin_L", "rotation"): q(108.0 + max(0.0, s) * 18.0 - max(0.0, -s) * 16.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(-68.0 + s * 22.0, 0.0, -8.0),
            ("shin_R", "rotation"): q(108.0 + max(0.0, -s) * 18.0 - max(0.0, s) * 16.0, 0.0, 0.0),
            ("arm_L", "rotation"): q(-28.0 + s * 18.0, 0.0, 15.0),
            ("forearm_L", "rotation"): q(-52.0 - max(0.0, -s) * 14.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-28.0 - s * 18.0, 0.0, -15.0),
            ("forearm_R", "rotation"): q(-52.0 - max(0.0, s) * 14.0, 0.0, 0.0),
            ("satchel", "rotation"): q(18.0 + b * 8.0, 0.0, 12.0 + s * 5.0),
            ("ribbon_L", "rotation"): q(32.0 + b * 10.0, 0.0, 8.0),
            ("ribbon_R", "rotation"): q(32.0 + b * 10.0, 0.0, -8.0),
        }
    make_clip("crouch_walk", 0.62, 13, crouch_walk_pose)

    # 7. pull_idle: child reaching UP high to grip the cart handle (人小柄高) with braced stance
    def pull_idle_pose(u):
        s = math.sin(u * 2.0 * math.pi)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y - 0.016, 0.0),
            ("torso", "rotation"): q(-10.0 + s * 2.0, 0.0, 0.0),
            ("head", "rotation"): q(6.0, 0.0, 0.0),
            ("arm_L", "rotation"): q(-94.0, 0.0, -8.0),
            ("forearm_L", "rotation"): q(-26.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-94.0, 0.0, 8.0),
            ("forearm_R", "rotation"): q(-26.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(-18.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(24.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(16.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(18.0, 0.0, 0.0),
            ("satchel", "rotation"): q(-6.0, 0.0, 4.0),
            ("ribbon_L", "rotation"): q(16.0 + s * 6.0, 0.0, 6.0),
            ("ribbon_R", "rotation"): q(16.0 - s * 6.0, 0.0, -6.0),
        }
    make_clip("pull_idle", 1.2, 9, pull_idle_pose)

    # 8. pull_walk: leaning & digging heels in while hauling the red-cloth cart
    def pull_walk_pose(u):
        a = u * 2.0 * math.pi
        s = math.sin(a)
        b = abs(s)
        l_hip, l_knee = leg_cycle(a, 30.0, 38.0, 18.0)
        r_hip, r_knee = leg_cycle(a + math.pi, 30.0, 38.0, 18.0)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y - 0.024 + b * 0.013, 0.0),
            ("torso", "rotation"): q(-16.0 - b * 4.5, s * 7.0, 0.0),
            ("head", "rotation"): q(12.0, -s * 5.0, 0.0),
            ("arm_L", "rotation"): q(-98.0 + b * 5.0, 0.0, -8.0),
            ("forearm_L", "rotation"): q(-28.0 - b * 6.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-98.0 + b * 5.0, 0.0, 8.0),
            ("forearm_R", "rotation"): q(-28.0 - b * 6.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(l_hip - 6.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(l_knee + 12.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(r_hip - 6.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(r_knee + 12.0, 0.0, 0.0),
            ("satchel", "rotation"): q(-10.0 + b * 8.0, 0.0, 8.0),
            ("ribbon_L", "rotation"): q(26.0 + b * 12.0, 0.0, 8.0),
            ("ribbon_R", "rotation"): q(26.0 + b * 12.0, 0.0, -8.0),
        }
    make_clip("pull_walk", 0.66, 13, pull_walk_pose)

    # 9. aim: coiled throwing wind-up — cocked right elbow holding bottle high, left arm sighting
    def aim_pose(u):
        s = math.sin(u * 2.0 * math.pi)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y - 0.018, 0.0),
            ("pelvis", "rotation"): q(0.0, -12.0, 0.0),
            ("torso", "rotation"): q(6.0, -26.0 + s * 3.0, 0.0),
            ("head", "rotation"): q(-4.0, 34.0, 0.0),
            ("arm_L", "rotation"): q(-62.0, 14.0, 14.0),
            ("forearm_L", "rotation"): q(-24.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-116.0 + s * 4.0, -12.0, -20.0),
            ("forearm_R", "rotation"): q(-54.0 + s * 3.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(-22.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(24.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(16.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(20.0, 0.0, 0.0),
            ("satchel", "rotation"): q(8.0, 0.0, 10.0),
            ("ribbon_L", "rotation"): q(22.0, 0.0, 8.0),
            ("ribbon_R", "rotation"): q(22.0, 0.0, -8.0),
        }
    make_clip("aim", 1.0, 9, aim_pose)

    # 10. throw: kinetic-chain whip release (pelvis/torso -> shoulder -> forearm snap -> follow-through)
    def throw_pose(u):
        body_u = min(1.0, u / 0.55)
        arm_u = max(0.0, min(1.0, (u - 0.08) / 0.48))
        whip_u = max(0.0, min(1.0, (u - 0.16) / 0.42))
        b_sw = math.sin(body_u * math.pi * 0.5)
        a_sw = math.sin(arm_u * math.pi * 0.5)
        w_sw = math.sin(whip_u * math.pi * 0.5)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y - 0.014, 0.0),
            ("pelvis", "rotation"): q(4.0 * b_sw, -12.0 + 26.0 * b_sw, 0.0),
            ("torso", "rotation"): q(14.0 * b_sw, -26.0 + 56.0 * b_sw, 0.0),
            ("head", "rotation"): q(-6.0 * b_sw, 32.0 - 44.0 * b_sw, 0.0),
            ("arm_L", "rotation"): q(-54.0 + 72.0 * a_sw, 0.0, 16.0),
            ("forearm_L", "rotation"): q(-24.0 - 32.0 * a_sw, 0.0, 0.0),
            ("arm_R", "rotation"): q(-122.0 + 104.0 * a_sw, 0.0, -14.0),
            ("forearm_R", "rotation"): q(-62.0 + 50.0 * w_sw, 0.0, 0.0),
            ("leg_L", "rotation"): q(-26.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(28.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(22.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(24.0, 0.0, 0.0),
            ("satchel", "rotation"): q(22.0 * w_sw + 8.0, 0.0, 18.0 * w_sw + 6.0),
            ("ribbon_L", "rotation"): q(34.0 + 24.0 * w_sw, 0.0, 14.0),
            ("ribbon_R", "rotation"): q(34.0 + 24.0 * w_sw, 0.0, -14.0),
        }
    make_clip("throw", 0.40, 11, throw_pose)

    # 11. knock: two crisp elbow-pivoted knocks aligned to North Tower door (u ≈ 0.12 & 0.46)
    def knock_pose(u):
        k1 = math.exp(-((u - 0.12) / 0.075) ** 2)
        k2 = math.exp(-((u - 0.46) / 0.075) ** 2)
        tap = max(k1, k2)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y, 0.0),
            ("torso", "rotation"): q(6.0 + tap * 5.0, -4.0, 0.0),
            ("head", "rotation"): q(-6.0, 4.0, 0.0),
            ("arm_L", "rotation"): q(-12.0, 0.0, 8.0),
            ("forearm_L", "rotation"): q(-20.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-68.0 - tap * 14.0, 0.0, -6.0),
            ("forearm_R", "rotation"): q(-58.0 + tap * 34.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(-4.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(6.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(4.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(6.0, 0.0, 0.0),
            ("satchel", "rotation"): q(4.0 + tap * 5.0, 0.0, 4.0),
            ("ribbon_L", "rotation"): q(14.0 + tap * 9.0, 0.0, 4.0),
            ("ribbon_R", "rotation"): q(14.0 + tap * 9.0, 0.0, -4.0),
        }
    make_clip("knock", 0.60, 13, knock_pose)

    # 12. offer: holding out needle pouch & compass gently with both bent forearms at tower desk
    def offer_pose(u):
        s = math.sin(u * 2.0 * math.pi)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y - 0.008, 0.0),
            ("torso", "rotation"): q(11.0 + s * 2.0, 0.0, 0.0),
            ("head", "rotation"): q(-5.0, 0.0, 0.0),
            ("arm_L", "rotation"): q(-48.0 + s * 2.5, -14.0, 6.0),
            ("forearm_L", "rotation"): q(-42.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-48.0 + s * 2.5, 14.0, -6.0),
            ("forearm_R", "rotation"): q(-42.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(-5.0, 0.0, 0.0),
            ("shin_L", "rotation"): q(8.0, 0.0, 0.0),
            ("leg_R", "rotation"): q(5.0, 0.0, 0.0),
            ("shin_R", "rotation"): q(8.0, 0.0, 0.0),
            ("satchel", "rotation"): q(6.0, 0.0, 4.0),
            ("ribbon_L", "rotation"): q(12.0 + s * 6.0, 0.0, 4.0),
            ("ribbon_R", "rotation"): q(12.0 - s * 6.0, 0.0, -4.0),
        }
    make_clip("offer", 1.2, 9, offer_pose)

    # 13. listen: twig-snap / dog-ear attentive crouch-dip & ear tilt
    def listen_pose(u):
        s = math.sin(u * math.pi)
        return {
            ("pelvis", "translation"): (0.0, pelvis_rest_y - 0.018 * s, 0.0),
            ("torso", "rotation"): q(7.0 * s, 10.0 * s, 0.0),
            ("head", "rotation"): q(-4.0 * s, 26.0 * s, 13.0 * s),
            ("arm_L", "rotation"): q(-22.0 * s, 0.0, 16.0 * s),
            ("forearm_L", "rotation"): q(-32.0 * s - 12.0, 0.0, 0.0),
            ("arm_R", "rotation"): q(-32.0 * s, 0.0, -18.0 * s),
            ("forearm_R", "rotation"): q(-54.0 * s - 12.0, 0.0, 0.0),
            ("leg_L", "rotation"): q(-12.0 * s, 0.0, 0.0),
            ("shin_L", "rotation"): q(22.0 * s, 0.0, 0.0),
            ("leg_R", "rotation"): q(-12.0 * s, 0.0, 0.0),
            ("shin_R", "rotation"): q(22.0 * s, 0.0, 0.0),
            ("satchel", "rotation"): q(10.0 * s, 0.0, 8.0 * s),
            ("ribbon_L", "rotation"): q(16.0 + 10.0 * s, 0.0, 10.0 * s),
            ("ribbon_R", "rotation"): q(16.0 + 10.0 * s, 0.0, -10.0 * s),
        }
    make_clip("listen", 0.55, 9, listen_pose)

    return anims


def main():
    atlas = PaletteAtlas(cell_px=4)
    parts = {
        "pelvis": build_pelvis(),
        "satchel": build_satchel(),
        "torso": build_torso(),
        "head": build_head(),
        "bun_L": build_bun(-1),
        "bun_R": build_bun(1),
        "ribbon_L": build_ribbon(),
        "ribbon_R": build_ribbon(),
        "arm_L": build_upper_arm(),
        "forearm_L": build_forearm(False),
        "arm_R": build_upper_arm(),
        "forearm_R": build_forearm(True),
        "leg_L": build_thigh(),
        "shin_L": build_shin(),
        "leg_R": build_thigh(),
        "shin_R": build_shin(),
    }

    part_prims = {k: g.build_primitives_deferred(atlas, bake_ao=True) for k, g in parts.items()}
    resolve_deferred_uvs(part_prims, atlas)

    glb = GlbBuilder(generator="tools/build-xiaoman-character.py")
    sampler_nearest = glb.add_sampler(mag=9728, min_f=9728, wrap_s=33071, wrap_t=33071)
    tex_pal = glb.add_png_texture(atlas.to_png(), sampler_nearest, name="xiaoman_voxel_palette")

    mat_main = glb.add_material(
        "M_xiaoman_bright",
        base_color=(1.0, 1.0, 1.0, 1.0),
        metallic=0.0,
        roughness=0.72,
        base_tex=tex_pal,
        emissive_tex=tex_pal,
        emissive_factor=(0.24, 0.21, 0.18),
    )
    mat_brass = glb.add_material(
        "M_xiaoman_brass",
        base_color=(1.0, 1.0, 1.0, 1.0),
        metallic=0.45,
        roughness=0.34,
        base_tex=tex_pal,
        emissive_tex=tex_pal,
        emissive_factor=(0.45, 0.36, 0.16),
    )
    mat_map = {"main": mat_main, "brass": mat_brass}

    meshes = {}
    total_tris = 0
    for name, by_mat in part_prims.items():
        plist = [(prim, mat_map[mtag]) for mtag, prim in by_mat.items()]
        for prim, _ in plist:
            total_tris += len(prim["indices"]) // 3
        meshes[name] = glb.add_mesh("mesh_" + name, plist)

    # Hierarchical 17-node skeleton matching exact joint pivots (meters)
    nodes = {}
    nodes["root"] = glb.add_node("root", translation=(0.0, 0.0, 0.0))
    nodes["pelvis"] = glb.add_node("pelvis", mesh=meshes["pelvis"],
                                   translation=(0.0, 10.0 * VS, 0.0), parent=nodes["root"])
    nodes["satchel"] = glb.add_node("satchel", mesh=meshes["satchel"],
                                    translation=(-3.8 * VS, 0.5 * VS, 0.0), parent=nodes["pelvis"])
    nodes["torso"] = glb.add_node("torso", mesh=meshes["torso"],
                                  translation=(0.0, 1.0 * VS, 0.0), parent=nodes["pelvis"])
    nodes["head"] = glb.add_node("head", mesh=meshes["head"],
                                 translation=(0.0, 7.2 * VS, 0.0), parent=nodes["torso"])
    nodes["bun_L"] = glb.add_node("bun_L", mesh=meshes["bun_L"],
                                  translation=(-4.7 * VS, 7.2 * VS, -0.6 * VS), parent=nodes["head"])
    nodes["bun_R"] = glb.add_node("bun_R", mesh=meshes["bun_R"],
                                  translation=(4.7 * VS, 7.2 * VS, -0.6 * VS), parent=nodes["head"])
    nodes["ribbon_L"] = glb.add_node("ribbon_L", mesh=meshes["ribbon_L"],
                                     translation=(-0.3 * VS, -1.0 * VS, -2.0 * VS), parent=nodes["bun_L"])
    nodes["ribbon_R"] = glb.add_node("ribbon_R", mesh=meshes["ribbon_R"],
                                     translation=(0.3 * VS, -1.0 * VS, -2.0 * VS), parent=nodes["bun_R"])
    nodes["arm_L"] = glb.add_node("arm_L", mesh=meshes["arm_L"],
                                  translation=(-4.4 * VS, 5.6 * VS, 0.0), parent=nodes["torso"])
    nodes["forearm_L"] = glb.add_node("forearm_L", mesh=meshes["forearm_L"],
                                      translation=(0.0, -3.0 * VS, 0.0), parent=nodes["arm_L"])
    nodes["arm_R"] = glb.add_node("arm_R", mesh=meshes["arm_R"],
                                  translation=(4.4 * VS, 5.6 * VS, 0.0), parent=nodes["torso"])
    nodes["forearm_R"] = glb.add_node("forearm_R", mesh=meshes["forearm_R"],
                                      translation=(0.0, -3.0 * VS, 0.0), parent=nodes["arm_R"])
    nodes["hand_R_socket"] = glb.add_node("hand_R_socket",
                                          translation=(0.0, -2.6 * VS, 0.5 * VS), parent=nodes["forearm_R"])
    nodes["leg_L"] = glb.add_node("leg_L", mesh=meshes["leg_L"],
                                  translation=(-1.7 * VS, 0.0, 0.0), parent=nodes["pelvis"])
    nodes["shin_L"] = glb.add_node("shin_L", mesh=meshes["shin_L"],
                                   translation=(0.0, -5.0 * VS, 0.0), parent=nodes["leg_L"])
    nodes["leg_R"] = glb.add_node("leg_R", mesh=meshes["leg_R"],
                                  translation=(1.7 * VS, 0.0, 0.0), parent=nodes["pelvis"])
    nodes["shin_R"] = glb.add_node("shin_R", mesh=meshes["shin_R"],
                                   translation=(0.0, -5.0 * VS, 0.0), parent=nodes["leg_R"])

    anims = build_animations(nodes)
    for anim_name, tracks in anims:
        glb.add_animation(anim_name, tracks)

    out_dir = os.path.join(ROOT, "assets", "xiaoman3d")
    os.makedirs(out_dir, exist_ok=True)
    out_path = os.path.join(out_dir, "xiaoman.glb")
    nbytes = glb.save(out_path)
    print(f"[xiaoman-voxel] saved {out_path}: {nbytes}B, {total_tris} tris, {len(atlas.colors)} palette colors, {len(nodes)} nodes, {len(anims)} animations")


if __name__ == "__main__":
    main()
