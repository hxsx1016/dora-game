#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""《向西守望》全 15 份精雕 3D 关卡地图生成器、几何硬校验与游戏机位预览渲染器.

严格对齐 3d_contract.md / rooms.ts / tutorial_stage.ts / world3d.ts / tower3d.ts:
- 统一 1m = 52u，无共面 z-fight，全闭合法线朝外，所有坡地松树深扎土中 >= 0.55m；
- 单张地图材质槽严格 <= 12，全套 15 份 GLB ZIP 总包体严格 <= 8.5 MB（无 Draco）。
"""

from __future__ import annotations

import json
import math
import struct
import sys
import time
import zipfile
from pathlib import Path
from typing import List, Optional, Tuple

import bpy
from mathutils import Vector

THIS_DIR = Path(__file__).resolve().parent
REPO_ROOT = THIS_DIR.parents[1]
OUT_DIR = REPO_ROOT / "assets" / "models3d" / "maps"
PREVIEW_DIR = Path("/home/lvziw/.build/2026gamejam/previews")

sys.path.insert(0, str(THIS_DIR))
from build_ming_kit import (
    FOREST_DEPTH,
    LANE_ROAD,
    MUSEUM_DEPTH,
    MingMapBuilder,
    OUTSIDE_DEPTH,
    TOWER_DEPTH,
    U2M,
    UNITS_PER_METER,
    VILLAGE_DEPTH,
    lane_ranges,
    u,
)

# ============================================================================
# 1. title_diorama.glb — 3D 实时动态标题场景
#    camera3d.ts: eye=Blender(-0.6,-9.4,3.25) -> target=(1.6,4.5,2.05), FOV=42°
# ============================================================================

def build_title_diorama() -> MingMapBuilder:
    b = MingMapBuilder("title_diorama")

    # 前景微雨青石城台地坪
    b.box("M_ming_flagstone", -8.0, 5.2, -4.8, 1.4, -1.8, 0.0)
    # 左前破败青砖城垛残墙，营造斜向纵深框架
    b.fortress_wall(-8.2, -2.6, -3.5, 0.68, -1.2, 2.05, crenellations=True, merlon_w=0.72, gap_w=0.38, buttresses=False)
    b.foreground_bollard(-2.1, -3.2, 0.0, 0.48)
    b.foreground_ruin_corner(2.2, -3.8, 0.0, 1.05, 0.40)
    b.rubble_scatter(-0.8, -2.9, 0.0, 0.9, 6, seed=10)

    # 清晰可读的斜向湿青石阶（从左前 X=-2.4,Y=-2.0 缓步攀升向中景城门石道，绝不被高栏挡住！）
    for i in range(11):
        t = i / 10.0
        sx0 = -2.5 + t * 4.2
        sx1 = sx0 + 2.35 - t * 0.35
        sy0 = -2.2 + t * 5.6
        sy1 = sy0 + 0.62
        sz = 0.08 + t * 1.48
        b.box("M_ming_brick_dark", sx0, sx1, sy0, sy1, -0.8, sz - 0.07)
        b.bevel_box("M_ming_flagstone", sx0 - 0.04, sx1 + 0.04, sy0 - 0.03, sy1 + 0.03, sz - 0.07, sz, bevel=0.016)
    # 极低矮台阶石沿（仅高出踏步 0.14m，让整条青石阶完全通透！）
    b.taper_box("M_ming_brick_dark", -2.72, 1.85, -2.35, -2.10, -0.4, 1.72, z1_left=0.26, z1_right=1.68)
    b.taper_box("M_ming_brick_dark", 0.05, 4.15, -1.85, -1.60, -0.4, 1.66, z1_left=0.22, z1_right=1.64)

    # 中景左侧：微雨江南宁村残城屋脊、筒瓦飞檐与阶梯马头墙
    b.jiangnan_shopfront(-8.6, -3.1, 1.1, 3.6, -0.2, stories=1, bays=3, has_banner=False, has_matou=True, seed=11, ruined=True)
    b.box("M_ming_brick_dark", -3.05, 0.45, 2.2, 5.1, -0.8, 1.35)
    b.box("M_ming_plaster", -2.95, 0.35, 2.32, 4.98, 1.35, 2.25)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   -3.00, 0.40, 2.22, 5.08, 2.22, 0.90, rib_step=0.36)
    b.horse_head_wall(0.48, 0.28, 2.12, 5.12, 0.0, 2.40, tiers=3, tier_h=0.38)

    # 中景右侧：青砖城墙垛口沿坡延展，右上保留开阔海雾视窗直望远山北塔完整轮廓！
    b.fortress_wall(2.4, 10.6, 3.8, 0.95, -1.5, 2.45, crenellations=True, merlon_w=0.82, gap_w=0.46, buttresses=True)
    # 海湾雨夜倒影水面 + 柔和海岸礁岩地形
    b.box("M_ming_water", -14.0, 18.0, 5.0, 16.0, -2.4, -1.45)

    def coast_z(x, y, tx, ty):
        return (
            -1.65
            + max(0.0, (1.0 - ty) * 1.25 - abs(x - 1.2) * 0.10)
            + math.sin(x * 0.45) * 0.28
            + (ty * 1.1 if x > 4.2 else 0.0)
        )

    b.terrain_grid("M_ming_moss_rock", -10.0, 12.0, 4.2, 13.0, 18, 8, coast_z, thickness=1.2)

    # 盘山古松剪影（深扎地面与坡地，造型如水墨云片！）
    b.ming_pine_tree(-5.5, -1.5, 0.0, height=4.4, lean_x=0.85, seed=101)
    b.ming_pine_tree(6.2, 5.4, coast_z(6.2, 5.4, 0.73, 0.13), height=3.8, lean_x=-0.52, seed=102)
    b.ming_pine_tree(-1.5, 6.6, coast_z(-1.5, 6.6, 0.38, 0.27), height=3.5, lean_x=0.42, seed=103)
    b.rock_cluster(3.4, 1.3, -0.1, 1.8, 1.4, 1.0, seed=104, count=3)
    b.rock_cluster(-4.2, 0.2, 0.0, 1.3, 1.1, 0.72, seed=105, count=2)

    b.mark_landmark("title_foreground_steps", 0.0, 0.0, 0.0)
    return b


# ============================================================================
# 2. sky_north_beacon.glb — 全室外关共享深蓝海夜远山天幕 + 远山恒定北塔孤灯
#    world3d.ts 挂载: Title=(0, 0, -14), Play=(cam.x*U2M, 0, -18.5)
# ============================================================================

def build_sky_north_beacon() -> MingMapBuilder:
    b = MingMapBuilder("sky_north_beacon")

    # 1. 深蓝海夜弧形天幕 (局部 Y=+16..+44m，覆盖 X=-68..+68m)
    bm_sky = b._bm("M_ming_sky")
    seg_x, seg_z = 26, 8
    r_sky = 48.0
    z_lo, z_hi = -10.0, 36.0
    grid = []
    for iz in range(seg_z + 1):
        z = z_lo + (z_hi - z_lo) * (iz / seg_z)
        row = []
        for ix in range(seg_x + 1):
            ang = math.radians(172.0 - (ix / seg_x) * 164.0)
            row.append(bm_sky.verts.new((math.cos(ang) * r_sky * 1.45, 8.0 + math.sin(ang) * r_sky * 0.72, z)))
        grid.append(row)
    for iz in range(seg_z):
        for ix in range(seg_x):
            b._add_face_checked(bm_sky, (grid[iz][ix], grid[iz][ix + 1], grid[iz + 1][ix + 1], grid[iz + 1][ix]), True)

    # 2. 东海远平夜水
    b.box("M_ming_water", -68.0, 68.0, 2.0, 38.0, -5.2, -3.4)

    # 3. 两层视差浙东海防远山剪影（全部使用自然青岩苔山 M_ming_moss_rock / M_ming_earth，绝不用砖纹！）
    def near_ridge_z(x, y, tx, ty):
        ridge_peak = 3.10 * math.exp(-((x - 6.8) / 7.2) ** 2)
        left_hill = 2.45 * math.exp(-((x + 16.5) / 11.0) ** 2)
        mid_saddle = 1.25 * math.exp(-((x + 3.0) / 9.0) ** 2)
        far_right = 2.55 * math.exp(-((x - 24.0) / 10.5) ** 2)
        env = math.sin(ty * math.pi)
        rough = 0.28 * math.sin(x * 0.35) * math.cos(y * 0.40)
        return -3.5 + (ridge_peak + left_hill + mid_saddle + far_right + 1.5) * (0.35 + 0.65 * env) + rough

    b.terrain_grid("M_ming_moss_rock", -52.0, 52.0, 4.0, 15.0, 36, 7, near_ridge_z, thickness=2.0)

    def far_ridge_z(x, y, tx, ty):
        h = (
            4.2 * math.exp(-((x + 26.0) / 14.0) ** 2)
            + 3.0 * math.exp(-((x - 2.0) / 15.0) ** 2)
            + 4.5 * math.exp(-((x - 28.0) / 13.0) ** 2)
            + 1.3 * math.sin(x * 0.14)
        )
        return -3.4 + (2.0 + h) * math.sin(ty * math.pi)

    b.terrain_grid("M_ming_earth", -62.0, 62.0, 14.5, 29.0, 30, 5, far_ridge_z, thickness=2.0)

    # 4. 空间北极星：固定北山顶海防北塔 + 唯一一豆暖黄西窗孤灯！
    #    精校高度：塔基 Z=2.35m, 塔高 4.45m -> 屋脊宝顶 Z=7.3m，西窗灯 Z=5.0..5.7m，
    #    在 Title 42° 机位中完整展现攒尖飞檐宝顶 + 唯一一豆西窗灯，留出优雅天际余白！
    tx, ty = 6.8, 8.6
    tz = near_ridge_z(tx, ty, (tx + 52.0) / 104.0, (ty - 4.0) / 11.0) + 0.25
    b.ming_watchtower(tx, ty, tz, width=2.35, depth=2.35, height=4.45, west_glow=True, glow_dir="-Y")

    # 塔畔两株远山苍松深扎山坡
    for px, py, ph, lean, sd in ((tx - 2.6, ty - 0.5, 3.0, 0.35, 201), (tx + 2.4, ty + 0.4, 2.7, -0.30, 202), (-14.5, 8.8, 3.6, 0.45, 203)):
        pz = near_ridge_z(px, py, (px + 52.0) / 104.0, (py - 4.0) / 11.0)
        b.ming_pine_tree(px, py, pz, height=ph, lean_x=lean, seed=sd)

    b.mark_landmark("north_beacon_window", tx * UNITS_PER_METER, ty * UNITS_PER_METER, (tz + 3.0) * UNITS_PER_METER)
    return b


# ============================================================================
# 3. tutorial.glb — 清晨明代卫所演武庭 (0..1760u, LANE_ROAD -95..95)
#    严格 <= 12 材质槽
# ============================================================================

def build_tutorial() -> MingMapBuilder:
    b = MingMapBuilder("tutorial")
    d0, d1 = LANE_ROAD

    b.flat_road_slab("M_ming_flagstone", u(-80), u(1160), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.flat_road_slab("M_ming_earth", u(1160), u(1418), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.box("M_ming_soft_soil", u(1418), u(1468), u(d0), u(d1), -0.42, 0.0)
    b.flat_road_slab("M_ming_earth", u(1468), u(1595), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.box("M_ming_hard_brick_floor", u(1595), u(1840), u(d0), u(d1), -0.42, 0.0)
    b.bevel_box("M_ming_brick_dark", u(1593), u(1598), u(d0), u(d1), -0.04, 0.012, bevel=0.005)

    # 第 1 节：演练木栏 (220..288, h=46, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_cabinet(220, 68, r0, r1, 0, 46, style="counter")
    b.mark_landmark("tut_wood_barrier", 254, -30, 46)

    # 第 2 节：演练石垒 (470..534, h=44, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_stone_cover(470, 64, r0, r1, 0, 44, ruined=False)
    b.mark_landmark("tut_stone_cover", 502, -30, 44)

    # 箭垛靶坪挡土背墙
    b.bevel_box("M_ming_earth", u(610), u(780), u(114), u(156), 0.0, 1.95, bevel=0.14)
    b.bevel_box("M_ming_wood_dark", u(616), u(774), u(108), u(114), 0.0, 1.85, bevel=0.02)

    # 第 3 节：推车石辙 (840..968) 与轮窝 (968)
    b.wheel_ruts(u(800), u(1000), 0.0, 0.0)
    b.bevel_box("M_ming_brick", u(956), u(980), -0.42, 0.42, 0.001, 0.015, bevel=0.006)

    # 第 4 节：带矮拱的木构小棚 (1210..1290, 净高 44u, 顶厚 10u -> 54u)
    ax0, ax1 = u(1210), u(1290)
    for py0, py1 in ((u(d0), u(d0 + 22)), (u(d1 - 22), u(d1))):
        b.box("M_ming_brick_dark", ax0 - 0.16, ax0 - 0.004, py0, py1, 0.0, u(54))
        b.box("M_ming_brick_dark", ax1 + 0.004, ax1 + 0.16, py0, py1, 0.0, u(54))
    b.bevel_box("M_ming_wood_dark", ax0, ax1, u(d0), u(d1), u(44), u(54), bevel=0.016)
    for px in (ax0 + 0.08, ax1 - 0.08):
        for py in (u(d0 + 10), u(d1 - 10)):
            b.cylinder("M_ming_wood_dark", px, py, u(54), u(96), 0.07, 0.065, segs=8)
    b.pitched_roof("M_ming_tile", "M_ming_wood", "M_ming_brick_dark",
                   ax0 - 0.05, ax1 + 0.05, u(d0 - 6), u(d1 + 6), u(96), 0.56,
                   overhang_x=0.22, overhang_y=0.22, rib_step=0.35)
    b.mark_landmark("tut_arch_clear", 1250, 0, 44)

    # 瓶架 (1334..1366, h=52, middle)
    for r0, r1 in lane_ranges(["middle"]):
        b.ming_cabinet(1334, 32, r0, r1, 0, 52, style="counter")
    b.mark_landmark("tut_bottle_shelf", 1350, 0, 52)

    # 习场终门柱 (1680..1714, h=132, lower+upper)
    for idx, (r0, r1) in enumerate(lane_ranges(["lower", "upper"])):
        b.ming_gate_post(1680, 34, r0, r1, 0, 132, is_stone=True, front_slim=(idx == 0))
    b.bevel_box("M_ming_wood_dark", u(1674), u(1720), u(d0 - 8), u(d1 + 8), u(132), u(148), bevel=0.02)
    b.pitched_roof("M_ming_tile", "M_ming_wood", "M_ming_brick_dark",
                   u(1672), u(1722), u(d0 - 12), u(d1 + 12), u(148), 0.58,
                   overhang_x=0.25, overhang_y=0.20, rib_step=0.0)

    # 背景演武庭围墙、营房与古松（不引入额外多余材质，严控 <= 12 槽）
    b.box("M_ming_earth", u(-140), u(1920), u(d1) + 0.24, 10.5, -0.45, -0.02)
    b.box("M_ming_earth", u(-140), u(1920), -4.5, u(d0) - 0.22, -0.45, -0.05)

    b.fortress_wall(u(-100), u(420), 3.4, 0.55, 0.0, 2.05, crenellations=True, merlon_w=0.72, gap_w=0.45, buttresses=False)
    b.jiangnan_shopfront(u(430), u(780), 3.6, 3.2, 0.0, stories=1, bays=3, has_matou=True, seed=31)
    b.fortress_wall(u(800), u(1320), 3.5, 0.55, 0.0, 1.95, crenellations=True, merlon_w=0.72, gap_w=0.45, buttresses=False)
    b.jiangnan_shopfront(u(1350), u(1760), 3.7, 3.2, 0.0, stories=1, bays=3, has_matou=True, seed=32)

    for i, px in enumerate((2.2, 16.5, 22.8, 34.5)):
        b.ming_pine_tree(px, 5.4 + (i % 2) * 1.4, 0.0, height=4.4 + (i % 3) * 0.5, lean_x=0.35 if i % 2 == 0 else -0.35, seed=300 + i)
    for fx in (1.2, 9.8, 19.6, 28.4):
        b.foreground_bollard(fx, -2.45, 0.0, 0.44)
    b.foreground_ruin_corner(14.8, -2.75, 0.0, 1.1, 0.42)
    return b


# ============================================================================
# 4. city_night_a.glb — 周家半塌江南木铺与青苔石井庭院 (0..980u)
#    严格 <= 12 材质槽
# ============================================================================

def build_city_night_a() -> MingMapBuilder:
    b = MingMapBuilder("city_night_a")
    d0, d1 = LANE_ROAD

    # 地面：室内木铺地板 (0..365u) -> 青苔石井半塌院坪青石板 (365..960u) + 重叠唇 (960..980u)
    b.flat_road_slab("M_ming_wood_dark", u(-40), u(365), u(d0), u(d1), z_top=0.0, add_curbs=False)
    b.flat_road_slab("M_ming_flagstone", u(365), u(960), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.box("M_ming_flagstone", u(960), u(980), u(d0), u(d1), -0.42, -0.004)
    b.box("M_ming_earth", u(-80), u(980), u(d1) + 0.24, 9.5, -0.45, -0.02)
    b.box("M_ming_earth", u(-80), u(980), -4.2, u(d0) - 0.22, -0.45, -0.04)

    # 侧灶 (56..100, h=18, 贴靠内后墙)
    b.ming_stove(56, 44, 34, 92, 0, 18)

    # 倒柜 (152..250, h=32, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_cabinet(152, 98, r0, r1, 0, 32, style="counter")
    b.mark_landmark("cna_fallen_cabinet", 200, -30, 32)

    # 青苔古石井 (396..430, 坐落于湿青石庭院内，配木辘轳井架！)
    b.ming_well(413, 62, 0, outer_r_u=21, h_u=14)
    b.cylinder("M_ming_wood_dark", u(392), u(84), 0.0, 1.48, 0.06, 0.055, segs=8)
    b.cylinder("M_ming_wood_dark", u(434), u(84), 0.0, 1.48, 0.06, 0.055, segs=8)
    b.bevel_box("M_ming_wood", u(386), u(440), u(80), u(88), 1.34, 1.44, bevel=0.01)
    # 井架小灰瓦顶盖
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   u(386), u(440), u(72), u(94), 1.48, 0.24, overhang_x=0.14, overhang_y=0.14, rib_step=0.0)

    # 周家半塌江南木铺剖切内景 (0..640u, 前侧 -Y 敞开不挡相机)
    x_l = u(-24)
    y_back = u(d1) + 0.25
    b.box("M_ming_brick_dark", x_l - 0.36, x_l, u(d0) - 0.15, y_back + 0.35, 0.0, 0.72)
    b.box("M_ming_plaster", x_l - 0.34, x_l, u(d0) - 0.12, y_back + 0.32, 0.72, 3.65)
    b.horse_head_wall(x_l - 0.18, 0.34, u(d0) - 0.2, y_back + 0.4, 0.0, 3.65, tiers=3, tier_h=0.42)

    # 后墙左半段 (0..365u)：带老账柜、十字窗棂与斑驳粉墙
    b.box("M_ming_brick_dark", x_l, u(365), y_back, y_back + 0.36, 0.0, 0.68)
    b.box("M_ming_plaster", x_l, u(365), y_back + 0.02, y_back + 0.34, 0.68, 3.45)
    b.bevel_box("M_ming_wood", u(116), u(256), y_back - 0.36, y_back - 0.004, 0.0, 1.82, bevel=0.015)
    # 后墙直棂窗框（嵌入暗木背板与十字窗棂）
    b.box("M_ming_wood_dark", u(274), u(346), y_back - 0.01, y_back + 0.02, 1.18, 2.38)
    for k in range(5):
        kx = u(274) + (u(346) - u(274)) * (k / 4.0)
        b.box("M_ming_wood", kx - 0.022, kx + 0.022, y_back - 0.03, y_back - 0.005, 1.18, 2.38)
    b.box("M_ming_wood", u(274), u(346), y_back - 0.03, y_back - 0.005, 1.75, 1.80)
    b.bevel_box("M_ming_wood_dark", u(268), u(352), y_back - 0.06, y_back + 0.04, 1.11, 1.18, bevel=0.012)
    b.bevel_box("M_ming_wood_dark", u(268), u(352), y_back - 0.06, y_back + 0.04, 2.38, 2.46, bevel=0.012)

    # 半塌院墙断茬 (365..640u 坍塌缺口，清透直望远山北塔孤灯！)
    b.bevel_box("M_ming_brick", u(365), u(465), y_back, y_back + 0.34, 0.0, 1.12, bevel=0.025)
    b.bevel_box("M_ming_brick_dark", u(465), u(555), y_back, y_back + 0.34, 0.0, 0.62, bevel=0.025)
    b.bevel_box("M_ming_brick", u(555), u(645), y_back, y_back + 0.36, 0.0, 1.55, bevel=0.025)
    b.rubble_scatter(u(485), y_back - 0.28, 0.0, 0.72, 7, seed=41)
    b.rubble_scatter(u(610), -1.45, 0.0, 0.55, 5, seed=42)

    # 抬梁木架与半塌露椽屋面
    for bx in (u(80), u(220), u(360)):
        b.cylinder("M_ming_wood_dark", bx, y_back - 0.05, 0.0, 3.40, 0.10, 0.09, segs=8)
        b.box("M_ming_wood_dark", bx - 0.09, bx + 0.09, u(d0) + 0.2, y_back + 0.1, 3.32, 3.52)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   x_l, u(395), u(d0) + 0.4, y_back + 0.65, 3.48, 1.15,
                   overhang_x=0.22, overhang_y=0.25, rib_step=0.38)
    b.taper_box("M_ming_wood_dark", u(390), u(520), y_back - 0.45, y_back - 0.25, 3.32, 3.50, z1_left=3.50, z1_right=3.05)

    # 碎瓷门槛与周家屋门框 (640u)
    b.bevel_box("M_ming_flagstone", u(632), u(652), u(d0), u(d1), 0.001, 0.024, bevel=0.008)
    b.ming_gate_post(626, 28, -95, -52, 0, 140, is_stone=False, front_slim=True)
    b.ming_gate_post(626, 28, 52, 95, 0, 140, is_stone=False, front_slim=False)
    b.box("M_ming_wood_dark", u(622), u(658), u(d0), u(d1), u(140), u(154))

    # 后院矮墙与望塔大缺口 (720..845u 低残墙)
    b.box("M_ming_brick_dark", u(645), u(720), y_back + 0.45, y_back + 0.80, 0.0, 0.62)
    b.box("M_ming_plaster", u(645), u(720), y_back + 0.48, y_back + 0.78, 0.62, 2.25)
    b.bevel_box("M_ming_tile", u(642), u(724), y_back + 0.36, y_back + 0.90, 2.25, 2.40, bevel=0.02)
    b.bevel_box("M_ming_brick", u(720), u(845), y_back + 0.48, y_back + 0.78, 0.0, 0.92, bevel=0.03)
    b.box("M_ming_brick_dark", u(845), u(965), y_back + 0.45, y_back + 0.80, 0.0, 0.62)
    b.box("M_ming_plaster", u(845), u(965), y_back + 0.48, y_back + 0.78, 0.62, 2.55)
    b.bevel_box("M_ming_tile", u(842), u(968), y_back + 0.36, y_back + 0.90, 2.55, 2.70, bevel=0.02)

    b.ming_pine_tree(u(765), 4.6, 0.0, height=4.8, lean_x=0.55, seed=401)
    b.ming_pine_tree(u(470), 5.6, 0.0, height=4.4, lean_x=-0.45, seed=402)
    b.rock_cluster(u(690), 3.6, 0.0, 1.2, 0.9, 0.65, seed=403, count=3)

    # 院门拱柱入集市 (934..962u)
    b.ming_gate_post(934, 28, -95, -52, 0, 146, is_stone=True, front_slim=True)
    b.ming_gate_post(934, 28, 52, 95, 0, 146, is_stone=True, front_slim=False)
    b.bevel_box("M_ming_brick", u(930), u(966), u(d0), u(d1), u(146), u(168), bevel=0.025)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   u(926), u(970), u(d0 - 10), u(d1 + 10), u(168), 0.56, rib_step=0.0)

    b.foreground_ruin_corner(u(110), -2.45, 0.0, 1.05, 0.44)
    b.foreground_bollard(u(520), -2.35, 0.0, 0.42)
    b.foreground_ruin_corner(u(810), -2.55, 0.0, 0.95, 0.40)
    return b


# ============================================================================
# 5. city_night_b.glb — 城西集市与二层布行 (940..2780u)
#    精修：门前粗木柱改纤细明代挑檐灯杆 + 暖色半透油纸灯笼与素色布招幌！严格 <= 12 材质
# ============================================================================

def build_city_night_b() -> MingMapBuilder:
    b = MingMapBuilder("city_night_b")
    d0, d1 = LANE_ROAD

    b.box("M_ming_flagstone", u(940), u(960), u(d0), u(d1), -0.42, -0.004)
    b.flat_road_slab("M_ming_flagstone", u(960), u(2760), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.box("M_ming_flagstone", u(2760), u(2780), u(d0), u(d1), -0.42, -0.004)
    b.box("M_ming_earth", u(940), u(2780), u(d1) + 0.24, 10.0, -0.45, -0.02)
    b.box("M_ming_earth", u(940), u(2780), -4.2, u(d0) - 0.22, -0.45, -0.04)

    # 1180..1252 cn_basket_1 动态掩体区，后沿立纤细摊柱
    b.cylinder("M_ming_wood_dark", u(1182), u(d1 + 16), 0.0, 2.35, 0.065, 0.06, segs=8)
    b.cylinder("M_ming_wood_dark", u(1250), u(d1 + 16), 0.0, 2.35, 0.065, 0.06, segs=8)

    # 货摊木柜 (1360..1452, h=44, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_cabinet(1360, 92, r0, r1, 0, 44, style="counter")
    b.mark_landmark("cnb_stall_counter", 1406, 30, 44)

    # 布行长柜台 (1690..1790, h=44, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_cabinet(1690, 100, r0, r1, 0, 44, style="counter")
    b.mark_landmark("cnb_cloth_counter", 1740, -30, 44)

    # 【Parent 精修 #5】布行窗板索杆 (1890..1926, h=120, upper)
    # 彻底改细为精雕明代挑檐灯杆 + 暖色油纸灯笼 + 素色布招幌！
    b.ming_lantern_post(u(1908), u(60), 0.0, height=u(124), arm_dx=0.58, arm_dy=0.0, with_banner=True)
    # 市井街段再点缀 2 盏克制的铺檐挑灯，烘托《南都繁会图》江南夜市生活感（绝非满街红灯笼）
    b.ming_lantern_post(u(1318), u(102), 0.0, height=2.55, arm_dx=-0.46, arm_dy=-0.22, with_banner=False)
    b.ming_lantern_post(u(2405), u(102), 0.0, height=2.50, arm_dx=-0.46, arm_dy=-0.22, with_banner=False)

    # 染坊石墩 (2080..2158, h=42, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_stone_cover(2080, 78, r0, r1, 0, 42, ruined=False)
    b.mark_landmark("cnb_dye_plinth", 2119, 30, 42)

    # 街尾石槽 (2420..2478, h=36, lower)
    for r0, r1 in lane_ranges(["lower"]):
        b.ming_stone_cover(2420, 58, r0, r1, 0, 36, ruined=True)
    b.mark_landmark("cnb_stone_trough", 2449, -60, 36)

    # 错落江南铺面与二层布行建筑群
    b.jiangnan_shopfront(u(990), u(1310), 2.25, 3.6, 0.0, stories=1, bays=3, has_banner=True, has_matou=True, seed=51)
    b.jiangnan_shopfront(u(1335), u(1610), 2.38, 3.5, 0.0, stories=1, bays=3, has_banner=False, has_matou=True, seed=52)
    b.jiangnan_shopfront(u(1640), u(2095), 2.22, 4.1, 0.0, stories=2, bays=4, has_balcony=True, has_banner=True, has_matou=True, seed=53)
    # 染坊晾布院
    b.box("M_ming_brick_dark", u(2125), u(2410), 2.35, 2.70, 0.0, 0.65)
    b.box("M_ming_plaster", u(2125), u(2410), 2.38, 2.68, 0.65, 1.85)
    b.bevel_box("M_ming_tile", u(2120), u(2415), 2.28, 2.78, 1.85, 1.98, bevel=0.02)
    for rx in (u(2180), u(2290), u(2385)):
        b.cylinder("M_ming_wood_dark", rx, 3.45, 0.0, 3.85, 0.075, 0.068, segs=8)
    b.box("M_ming_wood", u(2170), u(2395), 3.40, 3.50, 3.55, 3.65)
    b.box("M_ming_cloth", u(2195), u(2275), 3.43, 3.47, 1.65, 3.55)
    b.box("M_ming_cloth", u(2305), u(2372), 3.43, 3.47, 1.90, 3.55)
    # 战火残毁铺面与倾倒货车残骸
    b.jiangnan_shopfront(u(2430), u(2730), 2.30, 3.6, 0.0, stories=1, bays=3, has_banner=False, has_matou=True, seed=55, ruined=True)
    b.broken_cart_prop(u(2560), 2.05, 0.0)
    b.rubble_scatter(u(2540), 1.45, 0.0, 0.85, 7, seed=56)

    b.ming_pine_tree(u(2255), 5.6, 0.0, height=5.4, lean_x=-0.45, seed=501)
    b.ming_pine_tree(u(1320), 6.5, 0.0, height=5.8, lean_x=0.40, seed=502)

    for i, fx in enumerate((u(1080), u(1560), u(2040), u(2360), u(2660))):
        b.foreground_bollard(fx, -2.42, 0.0, 0.44 + (i % 2) * 0.08)
    b.foreground_ruin_corner(u(1840), -2.68, 0.0, 1.10, 0.44)
    b.foreground_ruin_corner(u(2510), -2.58, 0.0, 1.25, 0.48)
    return b


# ============================================================================
# 6. city_night_c.glb — 明代石牌楼、候检院与大型木构军粮棚 (2740..5380u)
# ============================================================================

def build_city_night_c() -> MingMapBuilder:
    b = MingMapBuilder("city_night_c")
    d0, d1 = LANE_ROAD

    b.box("M_ming_flagstone", u(2740), u(2760), u(d0), u(d1), -0.42, -0.004)
    b.flat_road_slab("M_ming_flagstone", u(2760), u(5350), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.box("M_ming_flagstone", u(5350), u(5380), u(d0), u(d1), -0.42, -0.004)
    b.box("M_ming_earth", u(2740), u(5380), u(d1) + 0.24, 10.5, -0.45, -0.02)
    b.box("M_ming_earth", u(2740), u(5380), -4.2, u(d0) - 0.22, -0.45, -0.04)

    # 明代三间石牌楼 (x=2898u)
    b.stone_paifang(u(2898), u(d0), u(d1), 0.0)

    # 候检木栅 (3160..3228, h=40, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_fence(3160, 68, r0, r1, 0, 40)
    b.mark_landmark("cnc_yard_fence", 3194, -30, 40)

    # 候检查验台 (3420..3516, h=44, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_cabinet(3420, 96, r0, r1, 0, 44, style="counter")
    b.mark_landmark("cnc_inspect_desk", 3468, 30, 44)

    b.jiangnan_shopfront(u(2970), u(3360), 2.35, 3.6, 0.0, stories=1, bays=3, has_matou=True, seed=61)
    b.fortress_wall(u(3380), u(3830), 2.45, 0.65, 0.0, 2.65, crenellations=False, buttresses=False)
    b.bevel_box("M_ming_tile", u(3376), u(3834), 2.32, 3.22, 2.65, 2.82, bevel=0.02)

    # 粮棚侧门框架 (3826..3854)
    b.ming_gate_post(3826, 28, -95, -52, 0, 152, is_stone=True, front_slim=True)
    b.ming_gate_post(3826, 28, 52, 95, 0, 152, is_stone=True, front_slim=False)
    b.bevel_box("M_ming_wood_dark", u(3820), u(3860), u(d0 - 8), u(d1 + 8), u(152), u(174), bevel=0.02)

    # 军粮棚车轮槽 (4500..5020u) 与轮窝 (4940u)
    b.wheel_ruts(u(4500), u(5020), 0.0, 0.0)
    b.bevel_box("M_ming_brick", u(4926), u(4954), -0.45, 0.45, 0.001, 0.016, bevel=0.006)

    # 高垛粮袋掩体 (4080..4192, h=48 & 4380..4472, h=46)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_grain_sacks(4080, 112, r0, r1, 0, 48, seed=62)
    for r0, r1 in lane_ranges(["upper"]):
        b.ming_grain_sacks(4380, 92, r0, r1, 0, 46, seed=63)
    b.mark_landmark("cnc_grain_sacks_a", 4136, -30, 48)
    b.mark_landmark("cnc_grain_sacks_b", 4426, 60, 46)

    # 粮棚远柱 (4720..4756, h=148, upper)
    for r0, r1 in lane_ranges(["upper"]):
        b.ming_gate_post(4720, 36, r0, r1, 0, 148, is_stone=False, front_slim=False)
    b.box("M_ming_wood", u(4736), u(4866), u(55), u(65), u(140), u(147))

    # 粮棚后栅门框 (5264..5292)
    b.ming_gate_post(5264, 28, -95, -52, 0, 154, is_stone=False, front_slim=True)
    b.ming_gate_post(5264, 28, 52, 95, 0, 154, is_stone=False, front_slim=False)
    b.bevel_box("M_ming_wood_dark", u(5258), u(5298), u(d0 - 8), u(d1 + 8), u(154), u(176), bevel=0.02)

    # 军粮棚剖切巨型木构建筑 (3840..5286u)
    gx0, gx1 = u(3840), u(5286)
    gy_back = u(d1) + 0.30
    b.box("M_ming_brick_dark", gx0, gx1, gy_back, gy_back + 0.44, 0.0, 1.05)
    b.box("M_ming_wood", gx0, gx1, gy_back + 0.06, gy_back + 0.40, 1.05, 3.85)
    n_bays = 6
    bay_w = (gx1 - gx0) / n_bays
    for i in range(n_bays + 1):
        tx = gx0 + i * bay_w
        b.cylinder("M_ming_brick_dark", tx, gy_back - 0.04, 0.0, 0.36, 0.22, 0.18, segs=8)
        b.cylinder("M_ming_wood_dark", tx, gy_back - 0.04, 0.36, 3.85, 0.14, 0.13, segs=8)
        b.bevel_box("M_ming_wood_dark", tx - 0.11, tx + 0.11, u(d0) + 0.15, gy_back + 0.22, 3.55, 3.82, bevel=0.02)
        b.box("M_ming_wood", tx - 0.09, tx + 0.09, -0.15, 0.15, 3.82, 4.95)
        b.taper_box("M_ming_wood_dark", tx - 0.08, tx + 0.08, u(d0) + 0.2, 0.0, 3.72, 4.98, z1_front=3.82, z1_back=4.98)
        b.taper_box("M_ming_wood_dark", tx - 0.08, tx + 0.08, 0.0, gy_back + 0.2, 3.72, 4.98, z1_front=4.98, z1_back=3.82)
        if i < n_bays:
            # 沿后墙贴放整齐军粮木仓格与矮垛粮包（严格位于 y <= gy_back - 0.02 绝不穿墙！）
            b.bevel_box("M_ming_wood_dark", tx + 0.55, tx + bay_w - 0.55, gy_back - 0.34, gy_back - 0.02, 0.0, 0.92, bevel=0.015)
            b.bevel_box("M_ming_wood", tx + 0.62, tx + bay_w - 0.62, gy_back - 0.36, gy_back - 0.06, 0.44, 0.50, bevel=0.01)
            wx0, wx1 = tx + bay_w * 0.25, tx + bay_w * 0.75
            b.box("M_ming_wood_dark", wx0, wx1, gy_back + 0.01, gy_back + 0.05, 2.55, 3.25)
            for k in range(1, 5):
                kx = wx0 + (wx1 - wx0) * (k / 5.0)
                b.box("M_ming_wood", kx - 0.024, kx + 0.024, gy_back - 0.01, gy_back + 0.04, 2.55, 3.25)

    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   gx0, gx1, -0.35, gy_back + 1.2, 3.85, 1.35,
                   overhang_x=0.35, overhang_y=0.30, rib_step=0.58, front_only=False)

    b.ming_pine_tree(u(2790), 5.6, 0.0, height=5.2, lean_x=0.42, seed=601)
    b.ming_pine_tree(u(3640), 5.4, 0.0, height=4.8, lean_x=-0.38, seed=602)
    for fx in (u(3040), u(3580), u(4260), u(4840), u(5180)):
        b.foreground_bollard(fx, -2.42, 0.0, 0.45)
    return b


# ============================================================================
# 7. city_night_d.glb — 北城门广场与 7.5m 高厚重青砖券北城门 (5320..7060u)
#    【Parent 精修 #3】零重面黑条、城外树干深扎实坡地、立体青石雕纹城门匾额、严控 <= 12 材质
# ============================================================================

def build_city_night_d() -> MingMapBuilder:
    b = MingMapBuilder("city_night_d")
    d0, d1 = LANE_ROAD

    # 冰火材质过渡：城内广场湿青石板 (5350..6696u) -> 城外寒夜苔石泥道 (6696..7080u)
    b.box("M_ming_flagstone", u(5320), u(5350), u(d0), u(d1), -0.42, -0.004)
    b.flat_road_slab("M_ming_flagstone", u(5350), u(6696), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.flat_road_slab("M_ming_moss_rock", u(6696), u(7080), u(d0), u(d1), z_top=0.0, add_curbs=True)

    b.box("M_ming_flagstone", u(5320), u(6520), u(d1) + 0.24, 10.5, -0.45, -0.02)
    b.box("M_ming_brick_dark", u(5320), u(6520), -4.5, u(d0) - 0.22, -0.45, -0.05)

    # 护城河深蓝寒水 (仅在桥台外 6710..6890u 河道内) + 城外对岸坚实青苔河岸坡地 (6890..7200u)!
    b.box("M_ming_water", u(6710), u(7140), u(d1) + 0.30, 5.2, -1.5, -0.68)
    b.box("M_ming_water", u(6710), u(7140), -5.5, u(d0) - 0.28, -1.5, -0.68)
    # 河对岸自然起伏坡地（位于 Y=4.2..11.0m），城外古松树干深扎其上，彻底消除树干悬空！
    def outer_bank_z(x, y, tx, ty):
        return -0.85 + (ty ** 0.85) * 2.45 + math.sin(x * 0.45) * 0.22

    b.terrain_grid("M_ming_moss_rock", u(6720), u(7200), 3.8, 11.5, 16, 5, outer_bank_z, thickness=1.2)
    # 护城河石桥护墩与矮石栏
    b.bevel_box("M_ming_brick_dark", u(6720), u(7080), u(d1) + 0.02, u(d1) + 0.34, -0.95, 0.56, bevel=0.03)
    b.bevel_box("M_ming_brick_dark", u(6720), u(7080), u(d0) - 0.28, u(d0) - 0.02, -0.95, 0.28, bevel=0.025)

    # 绞盘青石台座 (5720..5780, middle)
    b.bevel_box("M_ming_brick_dark", u(5714), u(5792), u(-36), u(36), -0.04, 0.09, bevel=0.02)
    b.bevel_box("M_ming_iron", u(5724), u(5782), u(-28), u(28), 0.091, 0.125, bevel=0.01)

    # 城门街垒 (6200..6280, h=44, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_stone_cover(6200, 80, r0, r1, 0, 44, ruined=True)
    b.mark_landmark("cnd_gate_barricade", 6240, 30, 44)

    # ---- 7.5m 厚重青砖券北城门 (6520..6720u = 125.38..129.23m) ----
    # 严格非共面分块设计，彻底消灭任何黑缝或重面！
    gx0, gx1 = u(6520), u(6720)
    arch_x0, arch_x1 = gx0 + 0.54, gx1 - 0.54
    gate_h_clear = u(160)   # 3.077m
    wall_top = 5.65         # 加敌楼达 7.55m

    # 广场后侧连绵主城墙（严格止于 gx0 - 0.005，绝不与门楼共面重叠！）
    b.fortress_wall(u(5340), gx0 - 0.005, 3.15, 1.35, 0.0, 4.95, crenellations=True, merlon_w=0.88, gap_w=0.46)

    # 北城门后侧(+Y)实心砖墩
    b.box("M_ming_brick", gx0, gx1, u(d1) + 0.02, 5.20, 0.0, wall_top)
    # 门洞前侧(-Y)左右厚实门墩 (严格止于 arch_x0 与 arch_x1，与中央砖券完美无缝咬合！)
    yf0, yf1 = u(d0) - 0.62, u(d0) + 0.14
    b.box("M_ming_brick", gx0, arch_x0, yf0, yf1, 0.0, wall_top)
    b.box("M_ming_brick", arch_x1, gx1, yf0, yf1, 0.0, wall_top)
    # 门墩底部青石护脚与转角隅石 (外凸 3cm 绝不共面)
    b.bevel_box("M_ming_brick_dark", gx0 - 0.04, arch_x0 + 0.02, yf0 - 0.04, yf1 + 0.04, 0.0, 0.52, bevel=0.02)
    b.bevel_box("M_ming_brick_dark", arch_x1 - 0.02, gx1 + 0.04, yf0 - 0.04, yf1 + 0.04, 0.0, 0.52, bevel=0.02)
    # 闸门滑槽铁轨 (x=6540)
    b.box("M_ming_iron", u(6536), u(6546), yf1 + 0.005, yf1 + 0.11, 0.0, gate_h_clear)
    b.box("M_ming_iron", u(6536), u(6546), u(d1) - 0.10, u(d1) + 0.01, 0.0, gate_h_clear)

    # 门洞中央青砖拱券（jamb_w=0.0 严格落在 [arch_x0, arch_x1] 与 [yf0, yf1]，零重面！）
    b.brick_archway(
        "M_ming_brick", "M_ming_brick_dark",
        arch_x0, arch_x1, yf0, yf1,
        z_floor=0.0, z_spring=gate_h_clear * 0.72, z_crown=gate_h_clear, z_top=wall_top,
        segs=14, jamb_w=0.0, trim_out=0.065,
    )
    # 门洞顶部实心券身（严格夹在 yf1 + 0.004 .. u(d1) + 0.016 之间，零共面重叠！）
    b.box("M_ming_brick", gx0, gx1, yf1 + 0.004, u(d1) + 0.016, gate_h_clear, wall_top)
    # 城门楼挑出青石檐顶压条
    b.bevel_box("M_ming_brick_dark", gx0 - 0.14, gx1 + 0.14, yf0 - 0.14, 5.32, wall_top, wall_top + 0.24, bevel=0.04)

    # 【Parent 精修 #3】立体青石雕纹城门匾额（三重台阶石雕边框 + 青石铭碑面，绝不用死黑平面！）
    px0, px1, pz0, pz1 = gx0 + 0.92, gx1 - 0.92, 3.68, 4.58
    b.bevel_box("M_ming_brick_dark", px0 - 0.14, px1 + 0.14, yf0 - 0.14, yf0 - 0.004, pz0 - 0.14, pz1 + 0.14, bevel=0.03)
    b.bevel_box("M_ming_flagstone",  px0, px1, yf0 - 0.20, yf0 - 0.142, pz0, pz1, bevel=0.02)
    # 匾内四边回纹青石阴刻框条 + 居中古碑纹饰块
    b.box("M_ming_brick_dark", px0 + 0.10, px1 - 0.10, yf0 - 0.225, yf0 - 0.202, pz0 + 0.09, pz0 + 0.15)
    b.box("M_ming_brick_dark", px0 + 0.10, px1 - 0.10, yf0 - 0.225, yf0 - 0.202, pz1 - 0.15, pz1 - 0.09)
    b.box("M_ming_brick_dark", px0 + 0.10, px0 + 0.16, yf0 - 0.225, yf0 - 0.202, pz0 + 0.15, pz1 - 0.15)
    b.box("M_ming_brick_dark", px1 - 0.16, px1 - 0.10, yf0 - 0.225, yf0 - 0.202, pz0 + 0.15, pz1 - 0.15)
    for k in range(4):
        cx_c = px0 + 0.38 + k * ((px1 - px0 - 0.76) / 3.0)
        b.bevel_box("M_ming_brick_dark", cx_c - 0.09, cx_c + 0.09, yf0 - 0.23, yf0 - 0.202, pz0 + 0.28, pz1 - 0.28, bevel=0.01)

    # 城门顶雉堞垛口与 7.55m 明代北城敌楼
    wt = wall_top + 0.24
    for mx in (gx0 + 0.15, gx0 + 1.15, gx0 + 2.15, gx0 + 3.05):
        if mx + 0.68 <= gx1 - 0.08:
            b.bevel_box("M_ming_brick", mx, mx + 0.68, yf0 - 0.06, yf0 + 0.30, wt, wt + 0.62, bevel=0.02)
            b.bevel_box("M_ming_brick_dark", mx - 0.03, mx + 0.71, yf0 - 0.09, yf0 + 0.33, wt + 0.62, wt + 0.72, bevel=0.015)

    p_x0, p_x1 = gx0 + 0.35, gx1 - 0.35
    p_y0, p_y1 = -1.10, 2.65
    for px in (p_x0, 0.5 * (p_x0 + p_x1), p_x1):
        for py in (p_y0, p_y1):
            b.cylinder("M_ming_wood_dark", px, py, wt, wt + 1.15, 0.095, 0.085, segs=8)
    b.box("M_ming_brick_dark", p_x0 + 0.12, p_x1 - 0.12, p_y0 + 0.18, p_y1 - 0.18, wt, wt + 1.02)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   p_x0 - 0.10, p_x1 + 0.10, p_y0 - 0.15, p_y1 + 0.15,
                   wt + 1.08, 0.88, overhang_x=0.32, overhang_y=0.32, rib_step=0.40)

    # 广场后侧青砖兵营配房 + 门边守夜灯杆 + 城外深扎河岸坡地的寒松！
    b.box("M_ming_brick_dark", u(5420), u(5860), 3.9, 7.0, 0.0, 0.65)
    b.box("M_ming_brick", u(5425), u(5855), 3.95, 6.95, 0.65, 2.85)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   u(5415), u(5865), 3.85, 7.05, 2.85, 1.15, rib_step=0.42)
    b.ming_lantern_post(u(6465), u(102), 0.0, height=2.65, arm_dx=-0.42, arm_dy=-0.20, with_banner=False)
    for px, py, ph, lean, sd in ((u(6860), 5.6, 4.6, -0.45, 701), (u(7030), 6.8, 5.2, 0.35, 702)):
        pz = outer_bank_z(px, py, (px - u(6720)) / (u(7200) - u(6720)), (py - 3.8) / 7.7)
        b.ming_pine_tree(px, py, pz, height=ph, lean_x=lean, seed=sd)
    b.rock_cluster(u(6810), 4.8, outer_bank_z(u(6810), 4.8, 0.2, 0.13) - 0.1, 1.8, 1.3, 1.0, seed=703, count=3)

    for fx in (u(5540), u(6020), u(6420)):
        b.foreground_bollard(fx, -2.42, 0.0, 0.46)
    b.foreground_ruin_corner(u(5860), -2.68, 0.0, 1.15, 0.45)

    b.mark_landmark("cnd_gate_arch_clear", 6620, 0, 160)
    return b


# ============================================================================
# 8. north_road_a.glb — 城外残坊与盘山高石阶 (0..1940u)
# ============================================================================

def build_north_road_a() -> MingMapBuilder:
    b = MingMapBuilder("north_road_a")
    d0, d1 = LANE_ROAD

    b.flat_road_slab("M_ming_earth", u(-40), u(1920), u(d0), u(d1), z_top=0.0, curb_mat="M_ming_moss_rock", add_curbs=True)
    b.box("M_ming_earth", u(1920), u(1940), u(d0), u(d1), -0.42, -0.004)
    for sx in range(40, 1880, 95):
        if 660 <= sx <= 800:
            continue
        b.box("M_ming_flagstone", u(sx), u(sx + 54), -0.52, 0.52, 0.001, 0.008)

    # 城外矮石墙 (340..424, h=38, upper)
    for r0, r1 in lane_ranges(["upper"]):
        b.ming_stone_cover(340, 84, r0, r1, 0, 38, ruined=True)
    b.mark_landmark("nra_low_wall", 382, 60, 38)

    # 盘山高石阶 (680..780, y=0..36, steps=4, 全路宽)
    b.stair_flight("M_ming_flagstone", "M_ming_brick_dark", 680, 780, d0, d1, 0, 36, steps=4, cheek_walls=True)
    b.mark_landmark("nra_high_stairs_top", 770, 0, 36)

    # 断墙掩体 (1080..1170, h=44, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_stone_cover(1080, 90, r0, r1, 0, 44, ruined=True)
    b.mark_landmark("nra_ruin_cover", 1125, -30, 44)

    # 残木车厢 (1440..1520, h=42, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_cabinet(1440, 80, r0, r1, 0, 42, style="counter")
        b.cylinder("M_ming_wood_dark", u(1480), u(r0) - 0.05, 0.04, 0.14, 0.32, 0.32, segs=12)
    b.mark_landmark("nra_cart_cover", 1480, 30, 42)

    # 背景城墙背影、残坊民居与连续山坡
    b.fortress_wall(u(-60), u(260), 2.55, 1.10, 0.0, 4.40, crenellations=True, merlon_w=0.82, gap_w=0.44)
    b.jiangnan_shopfront(u(310), u(620), 2.55, 3.2, 0.0, stories=1, bays=3, has_matou=True, seed=81, ruined=True)

    def hill_a_z(x, y, tx, ty):
        return -0.10 + ty * 4.6 + math.sin(x * 0.28) * 0.45 + (0.55 if x > 14.0 else 0.0)

    b.terrain_grid("M_ming_moss_rock", u(-60), u(1940), 2.08, 12.5, 30, 8, hill_a_z, thickness=1.2)
    b.terrain_grid(
        "M_ming_earth", u(-60), u(1940), -5.2, u(d0) - 0.20, 20, 4,
        lambda x, y, tx, ty: -1.6 + ty * 1.50 + math.sin(x * 0.42) * 0.14,
        thickness=0.8,
    )

    for i, px in enumerate((u(650), u(860), u(1010), u(1260), u(1560), u(1790))):
        py = 3.6 + (i % 3) * 1.6
        pz = hill_a_z(px, py, (px - u(-60)) / (u(1940) - u(-60)), (py - 2.08) / 10.42)
        b.ming_pine_tree(px, py, pz, height=4.6 + (i % 3) * 0.6, lean_x=0.45 if i % 2 == 0 else -0.40, seed=810 + i)
    for i, rx in enumerate((u(540), u(920), u(1340), u(1710))):
        pz = hill_a_z(rx, 2.75, 0.5, (2.75 - 2.08) / 10.42)
        b.rock_cluster(rx, 2.75, pz - 0.15, 1.5, 1.1, 0.90, seed=830 + i, count=3)
    b.broken_cart_prop(u(960), 2.35, 0.0)
    for fx in (u(220), u(820), u(1290), u(1680)):
        b.foreground_bollard(fx, -2.38, 0.0, 0.42)
    return b


# ============================================================================
# 9. north_road_b.glb — 山腰暖灯避风木棚与工台试射坪 (1900..3640u)
#    精修：避风棚立柱完美错开暖窗两侧，开出真实暖黄油灯纸窗洞 + 棚内暖灯挂架！
# ============================================================================

def build_north_road_b() -> MingMapBuilder:
    b = MingMapBuilder("north_road_b")
    d0, d1 = LANE_ROAD

    b.box("M_ming_earth", u(1900), u(1920), u(d0), u(d1), -0.42, -0.004)
    b.flat_road_slab("M_ming_earth", u(1920), u(2420), u(d0), u(d1), z_top=0.0, curb_mat="M_ming_moss_rock", add_curbs=True)
    b.flat_road_slab("M_ming_flagstone", u(2420), u(3080), u(d0), u(d1), z_top=0.0, curb_mat="M_ming_brick_dark", add_curbs=True)
    b.flat_road_slab("M_ming_earth", u(3080), u(3620), u(d0), u(d1), z_top=0.0, curb_mat="M_ming_moss_rock", add_curbs=True)
    b.box("M_ming_earth", u(3620), u(3640), u(d0), u(d1), -0.42, -0.004)

    # 避风棚实体木工台 (2560..2680, h=44, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_cabinet(2560, 120, r0, r1, 0, 44, style="workbench")
    b.mark_landmark("nrb_workbench", 2620, 30, 44)

    # 试射薄石垒掩体 (2740..2788, h=52, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_stone_cover(2740, 48, r0, r1, 0, 52, ruined=False)
    b.mark_landmark("nrb_test_cover", 2764, -30, 52)

    # 出棚山门木柱 (3180..3216, h=136, lower+upper)
    for idx, (r0, r1) in enumerate(lane_ranges(["lower", "upper"])):
        b.ming_gate_post(3180, 36, r0, r1, 0, 136, is_stone=False, front_slim=(idx == 0))
    b.bevel_box("M_ming_wood_dark", u(3172), u(3224), u(d0 - 10), u(d1 + 10), u(136), u(152), bevel=0.02)
    b.pitched_roof("M_ming_tile", "M_ming_wood", "M_ming_brick_dark",
                   u(3168), u(3228), u(d0 - 14), u(d1 + 14), u(152), 0.56, rib_step=0.0)

    # ---- 山腰暖灯避风木棚 (2440..3060u) ----
    sx0, sx1 = u(2440), u(3060)
    sy_back = u(d1) + 0.25
    wx0, wx1 = u(2568), u(2672)   # 工台正后方温暖避风油灯窗洞
    wz0, wz1 = 1.44, 2.34

    # 后侧石基勒脚
    b.bevel_box("M_ming_brick_dark", sx0 - 0.15, sx1 + 0.15, sy_back, sy_back + 0.42, 0.0, 0.92, bevel=0.03)
    # 后木墙严格分块留出真实窗洞 [wx0, wx1] x [wz0, wz1]（零穿柱、零遮挡！）
    b.box("M_ming_wood", sx0, wx0, sy_back + 0.05, sy_back + 0.34, 0.92, 3.15)
    b.box("M_ming_wood", wx1, u(2820), sy_back + 0.05, sy_back + 0.34, 0.92, 3.15)
    b.box("M_ming_wood", wx0, wx1, sy_back + 0.05, sy_back + 0.34, 0.92, wz0)
    b.box("M_ming_wood", wx0, wx1, sy_back + 0.05, sy_back + 0.34, wz1, 3.15)
    # 发光暖黄避风油灯窗 + 纤细十字木棂与窗台
    b.box("M_ming_glow_warm", wx0 + 0.02, wx1 - 0.02, sy_back + 0.14, sy_back + 0.24, wz0 + 0.02, wz1 - 0.02)
    b.bevel_box("M_ming_wood_dark", wx0 - 0.06, wx1 + 0.06, sy_back - 0.06, sy_back + 0.36, wz0 - 0.06, wz0 + 0.02, bevel=0.01)
    b.bevel_box("M_ming_wood_dark", wx0 - 0.06, wx1 + 0.06, sy_back - 0.06, sy_back + 0.36, wz1 - 0.02, wz1 + 0.06, bevel=0.01)
    for k in (1, 2):
        kx = wx0 + (wx1 - wx0) * (k / 3.0)
        b.box("M_ming_wood_dark", kx - 0.020, kx + 0.020, sy_back + 0.08, sy_back + 0.135, wz0 + 0.02, wz1 - 0.02)
    b.box("M_ming_wood_dark", wx0 + 0.02, wx1 - 0.02, sy_back + 0.08, sy_back + 0.135, 0.5 * (wz0 + wz1) - 0.018, 0.5 * (wz0 + wz1) + 0.018)

    # 试射草靶坪挡土护木墙 (2820..3060u)
    b.bevel_box("M_ming_earth", u(2820), sx1, sy_back + 0.10, sy_back + 0.68, 0.0, 2.15, bevel=0.10)
    b.box("M_ming_wood_dark", u(2824), sx1 - 0.06, sy_back + 0.02, sy_back + 0.095, 0.0, 2.05)

    # 避风棚后排立柱精准落在暖窗外侧 (u(2440), u(2550), u(2690), u(2825), u(3060))，完美框景！
    post_xs = (sx0, u(2550), u(2690), u(2825), sx1)
    for px in post_xs:
        b.cylinder("M_ming_brick_dark", px, sy_back - 0.05, 0.0, 0.30, 0.15, 0.12, segs=8)
        b.cylinder("M_ming_wood_dark", px, sy_back - 0.05, 0.30, 3.35, 0.10, 0.095, segs=8)
        b.box("M_ming_wood_dark", px - 0.08, px + 0.08, u(d0) + 0.25, sy_back + 0.18, 3.12, 3.32)
    # 棚内工台上方悬吊一盏暖黄避风油纸灯笼！
    lx = u(2620)
    b.cylinder("M_ming_iron", lx, 1.15, 2.55, 3.12, 0.014, 0.014, segs=6)
    b.bevel_box("M_ming_wood_dark", lx - 0.12, lx + 0.12, 1.03, 1.27, 2.52, 2.57, bevel=0.01)
    b.bevel_box("M_ming_wood_dark", lx - 0.11, lx + 0.11, 1.04, 1.26, 2.22, 2.27, bevel=0.01)
    b.box("M_ming_glow_warm", lx - 0.09, lx + 0.09, 1.06, 1.24, 2.27, 2.52)

    for ex in (sx0, sx1):
        b.cylinder("M_ming_wood_dark", ex, u(d0) - 0.14, 0.0, 3.22, 0.085, 0.08, segs=8)
    b.box("M_ming_wood_dark", sx0 - 0.15, sx1 + 0.15, u(d0) - 0.20, u(d0) - 0.04, 3.10, 3.28)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   sx0, sx1, u(d0) - 0.10, sy_back + 0.72, 3.25, 1.05,
                   overhang_x=0.35, overhang_y=0.28, rib_step=0.42)

    def hill_b_z(x, y, tx, ty):
        return -0.08 + ty * 5.2 + math.cos(x * 0.24) * 0.58

    b.terrain_grid("M_ming_moss_rock", u(1900), u(3640), 2.15, 13.0, 28, 7, hill_b_z, thickness=1.2)
    b.terrain_grid(
        "M_ming_earth", u(1900), u(3640), -5.4, u(d0) - 0.20, 18, 4,
        lambda x, y, tx, ty: -2.0 + ty * 1.90 + math.sin(x * 0.35) * 0.15,
        thickness=0.8,
    )
    for i, px in enumerate((u(2040), u(2280), u(2390), u(3110), u(3380), u(3560))):
        py = 3.8 + (i % 2) * 1.8
        pz = hill_b_z(px, py, (px - u(1900)) / (u(3640) - u(1900)), (py - 2.15) / 10.85)
        b.ming_pine_tree(px, py, pz, height=4.8 + (i % 3) * 0.6, lean_x=0.42 if i % 2 == 0 else -0.42, seed=910 + i)
    for i, rx in enumerate((u(2160), u(2350), u(3300), u(3500))):
        pz = hill_b_z(rx, 2.7, 0.5, (2.7 - 2.15) / 10.85)
        b.rock_cluster(rx, 2.7, pz - 0.15, 1.5, 1.1, 0.95, seed=930 + i, count=3)

    for fx in (u(2060), u(2430), u(3070), u(3460)):
        b.foreground_bollard(fx, -2.38, 0.0, 0.42)
    return b


# ============================================================================
# 10. north_road_c.glb — 东海危崖破晓山道直抵北塔山门 (3600..5600u)
#     【Parent 精修 #4】山坡松树 100% 深扎地形零悬空零黑洞 + 庄严拱券北塔山门！
# ============================================================================

def build_north_road_c() -> MingMapBuilder:
    b = MingMapBuilder("north_road_c")
    d0, d1 = LANE_ROAD

    b.box("M_ming_earth", u(3600), u(3620), u(d0), u(d1), -0.42, -0.004)
    b.flat_road_slab("M_ming_earth", u(3620), u(5180), u(d0), u(d1), z_top=0.0, curb_mat="M_ming_moss_rock", add_curbs=True)
    b.flat_road_slab("M_ming_flagstone", u(5180), u(5620), u(d0), u(d1), z_top=0.0, curb_mat="M_ming_brick_dark", add_curbs=True)

    # 塌方石堆 (3820..3908, h=42, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_stone_cover(3820, 88, r0, r1, 0, 42, ruined=True)
        b.rock_cluster(u(3864), u(0.5 * (r0 + r1)), 0.0, 0.85, 0.90, 0.60, seed=1001, count=2)
    b.mark_landmark("nrc_landslide", 3864, -30, 42)

    # 危崖石墩 (4480..4574, h=44, middle+upper)
    for r0, r1 in lane_ranges(["middle", "upper"]):
        b.ming_stone_cover(4480, 94, r0, r1, 0, 44, ruined=False)
    b.mark_landmark("nrc_cliff_plinth", 4527, 30, 44)

    # 塔道残碑 (4920..5006, h=42, lower+middle)
    for r0, r1 in lane_ranges(["lower", "middle"]):
        b.ming_stone_cover(4920, 86, r0, r1, 0, 42, ruined=True)
    b.mark_landmark("nrc_broken_stele", 4963, -30, 42)

    # ---- 庄严拱券北塔山门壁 (5540..5600, h=200, depth=LANE_ROAD) ----
    wx0, wx1 = u(5540), u(5600)
    # 实心石座与收分青砖山门壁，配双侧护壁扶垛与灰瓦挑檐门楼！
    b.bevel_box("M_ming_brick_dark", wx0 - 0.08, wx1 + 0.65, u(d0) - 0.85, u(d1) + 2.8, 0.0, 0.62, bevel=0.03)
    b.box("M_ming_brick", wx0, wx1 + 0.60, u(d0) - 0.80, u(d1) + 2.75, 0.62, u(200))
    b.bevel_box("M_ming_brick_dark", wx0 - 0.14, wx1 + 0.72, u(d0) - 0.90, u(d1) + 2.88, u(200), u(214), bevel=0.04)
    # 山门壁挑出双侧石抱鼓墩 + 立体木框双扇门扉浮雕（位于 wx0 - 0.14..wx0 - 0.004，绝不共面！）
    b.bevel_box("M_ming_brick_dark", wx0 - 0.24, wx0 - 0.004, -1.16, -0.78, 0.0, 2.38, bevel=0.025)
    b.bevel_box("M_ming_brick_dark", wx0 - 0.24, wx0 - 0.004,  0.78,  1.16, 0.0, 2.38, bevel=0.025)
    b.bevel_box("M_ming_brick_dark", wx0 - 0.28, wx0 - 0.004, -1.26,  1.26, 2.38, 2.66, bevel=0.03)
    # 双扇厚重深木山门板 + 门缝暖光微泄
    b.box("M_ming_wood_dark", wx0 - 0.12, wx0 - 0.004, -0.78, -0.025, 0.0, 2.36)
    b.box("M_ming_wood_dark", wx0 - 0.12, wx0 - 0.004,  0.025, 0.78, 0.0, 2.36)
    b.box("M_ming_glow_warm", wx0 - 0.10, wx0 - 0.004, -0.024, 0.024, 0.04, 2.32)
    # 门楼灰瓦小挑檐雨棚 + 山门旁迎客挑檐暖灯杆
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   wx0 - 0.65, wx1 + 0.65, u(d0) - 0.55, u(d1) + 0.85, u(214), 0.78, rib_step=0.40)
    b.ming_lantern_post(wx0 - 0.95, 1.38, 0.0, height=2.55, arm_dx=-0.38, arm_dy=-0.22, with_banner=False)
    # 山门后方高耸入云的北塔实体与温暖西窗灯
    b.ming_watchtower(wx1 + 2.2, 1.6, 0.0, width=3.6, depth=3.6, height=7.6, west_glow=True, glow_dir="-X")

    # 东海危崖峭壁地形（所有山坡松树与岩簇严格采样 cliff_z，绝不悬空！）
    def cliff_z(x, y, tx, ty):
        return -0.08 + ty * 5.8 + math.sin(x * 0.22) * 0.75 + math.cos(x * 0.52) * 0.28

    b.terrain_grid("M_ming_moss_rock", u(3600), u(5640), 2.08, 13.5, 32, 8, cliff_z, thickness=1.4)
    b.terrain_grid(
        "M_ming_moss_rock", u(3600), u(5640), -5.8, u(d0) - 0.20, 22, 4,
        lambda x, y, tx, ty: -3.2 + (ty ** 1.6) * 3.12 + math.sin(x * 0.32) * 0.20,
        thickness=1.2,
    )
    b.box("M_ming_water", u(3560), u(5700), -12.0, -4.6, -3.4, -2.55)

    # 悬崖海风古松（精准贴合 cliff_z，外加岩簇包根，视觉浑然天成！）
    for i, px in enumerate((u(3740), u(4060), u(4350), u(4680), u(5050), u(5340))):
        py = 3.6 + (i % 3) * 1.45
        tx_n = (px - u(3600)) / (u(5640) - u(3600))
        ty_n = (py - 2.08) / (13.5 - 2.08)
        pz = cliff_z(px, py, tx_n, ty_n)
        b.ming_pine_tree(px, py, pz, height=4.6 + (i % 2) * 0.9, lean_x=-0.55 if i % 2 == 0 else 0.45, seed=1010 + i)
        b.rock_cluster(px, py - 0.25, pz - 0.25, 1.35, 0.95, 0.75, seed=1060 + i, count=2)

    for i, fx in enumerate((u(3720), u(4180), u(4640), u(5100), u(5380))):
        b.foreground_bollard(fx, -2.25, 0.0, 0.48)
        b.rock_cluster(fx + 0.55, -2.85, -0.35, 1.0, 0.8, 0.65, seed=1040 + i, count=2)
    return b


# ============================================================================
# 11. outside.glb — 城外 · 雨墙 (0..1240u, OUTSIDE_DEPTH -140..115u)
#     【Parent 精修 #1】彻底消除低拱两侧纯黑竖缝与拱洞发黑：零共面重叠 + 拱内青灰砖砌！
# ============================================================================

def build_outside() -> MingMapBuilder:
    b = MingMapBuilder("outside")
    d0, d1 = OUTSIDE_DEPTH  # -140..115u

    # 1. 下层地坪 (y=0)，276..364u 前侧 (-140..-58u) 为凹陷月夜寒水暗渠槽 (y=-6u)
    b.box("M_ming_flagstone", u(-40), u(276), u(d0), u(d1), -0.45, 0.0)
    b.box("M_ming_flagstone", u(276), u(364), u(-58), u(d1), -0.45, 0.0)
    b.box("M_ming_flagstone", u(364), u(1280), u(d0), u(d1), -0.45, 0.0)
    b.box("M_ming_brick_dark", u(276), u(364), u(d0) - 0.6, u(-58), -0.45, u(-12))
    b.box("M_ming_water", u(276), u(364), u(d0) - 0.6, u(-58), u(-12), u(-6))
    b.bevel_box("M_ming_brick_dark", u(270), u(275.8), u(d0) - 0.5, u(-58), u(-12), 0.025, bevel=0.015)
    b.bevel_box("M_ming_brick_dark", u(364.2), u(370), u(d0) - 0.5, u(-58), u(-12), 0.025, bevel=0.015)
    b.mark_landmark("outside_moat_water", 320, -100, -6)

    # 2. 上层 y=96u 宽阔装卸台面 (128..512u, depth=-60..115u)
    #    严格杜绝任何共面重叠：左砖体 [128..280], 右砖体 [360..512], 拱券 [280..360] jamb_w=0.0!
    y96 = u(96)
    b.box("M_ming_brick", u(128), u(280), u(-58), u(d1), 0.0, y96 - 0.09)
    b.box("M_ming_brick", u(360), u(512), u(-58), u(d1), 0.0, y96 - 0.09)
    # 砖砌矮拱 (280..360u, depth=-58..+55u, 拱肩 42u -> 拱冠 46u, jamb_w=0.0 零共面黑缝!)
    b.brick_archway(
        "M_ming_brick", "M_ming_flagstone",
        u(280), u(360), u(-58), u(55),
        z_floor=0.0, z_spring=u(42), z_crown=u(46), z_top=y96 - 0.09,
        segs=14, jamb_w=0.0, trim_out=0.045,
    )
    # 拱洞后侧实心拱脚与浅灰青砖背墙（让拱洞内壁呈清晰柔和深青灰石砖，绝不发黑！）
    b.box("M_ming_brick", u(280), u(292), u(55) + 0.004, u(d1), 0.0, y96 - 0.09)
    b.box("M_ming_brick", u(348), u(360), u(55) + 0.004, u(d1), 0.0, y96 - 0.09)
    b.box("M_ming_brick", u(292), u(348), u(55) + 0.004, u(d1), u(46), y96 - 0.09)
    b.box("M_ming_flagstone", u(292), u(348), u(d1) - 0.14, u(d1), 0.0, u(46))

    # 上层台面铺装青石板 (严格平齐 y=96u)
    b.bevel_box("M_ming_flagstone", u(128), u(512), u(-60), u(d1), y96 - 0.09, y96, bevel=0.018)
    b.wheel_ruts(u(270), u(472), 0.0, y96)
    b.bevel_box("M_ming_brick_dark", u(424), u(440), -0.38, 0.38, y96 + 0.001, y96 + 0.016, bevel=0.006)
    # 上层前缘低矮斜边石车档 (11cm) + 后缘木栏杆
    b.taper_box("M_ming_brick_dark", u(132), u(508), u(-62), u(-54), y96 + 0.002, y96 + 0.11, in_y0=0.02, in_y1=0.02)
    for rx in (u(160), u(250), u(340), u(430), u(495)):
        b.bevel_box("M_ming_wood_dark", rx - 0.05, rx + 0.05, u(d1 - 12), u(d1), y96 + 0.002, y96 + 0.72, bevel=0.01)
    b.box("M_ming_wood", u(132), u(508), u(d1 - 10), u(d1 - 2), y96 + 0.62, y96 + 0.70)
    b.mark_landmark("outside_upper_deck", 304, 0, 96)
    b.mark_landmark("outside_arch_crown", 320, 0, 46)

    # 3. 5 级湿滑石阶 (56..128u)
    b.stair_flight("M_ming_flagstone", "M_ming_brick_dark", 56, 128, -75, 75, 0, 96, steps=5, cheek_walls=True)

    # 4. 街口左墙 & 台面右端跨空城墙 (512..600u, y=96..230u, 下层畅通!)
    b.bevel_box("M_ming_brick", u(0), u(40), u(d0), u(d1), 0.0, y96, bevel=0.03)
    b.box("M_ming_brick_dark", u(512.2), u(600), u(d1) + 0.005, u(d1) + 0.60, 0.0, u(230))
    b.box("M_ming_brick", u(512.2), u(600), u(-62), u(d1), y96, u(230))
    b.bevel_box("M_ming_brick_dark", u(512.2), u(602), u(-68), u(d1) + 0.28, y96 - 0.04, y96 + 0.14, bevel=0.025)
    for mx in (u(518), u(562)):
        b.bevel_box("M_ming_brick", mx, mx + 0.62, u(-60), u(-38), u(230), u(258), bevel=0.02)

    # 5. 墙根石阶 (700..820u) & 平台 (820..940u, y=64u)
    b.stair_flight("M_ming_flagstone", "M_ming_brick_dark", 700, 820, -75, 75, 0, 64, steps=3, cheek_walls=True)
    b.box("M_ming_brick", u(820), u(940), u(-130), u(d1), 0.0, u(64) - 0.08)
    b.bevel_box("M_ming_flagstone", u(820), u(940), u(-130), u(d1), u(64) - 0.08, u(64), bevel=0.018)
    b.mark_landmark("outside_wallfoot_ledge", 880, 0, 64)

    # 6. 墙根尽头岩墙 (1200..1240u)
    b.bevel_box("M_ming_brick_dark", u(1200), u(1240), u(d0), u(d1), 0.0, u(140), bevel=0.04)

    # 宏伟宁村所外城青砖雨墙背景 + 右端断垣透见北塔西窗灯
    b.fortress_wall(u(-60), u(980), u(d1) + 0.25, 1.35, 0.0, 4.85, crenellations=True, merlon_w=0.84, gap_w=0.44, buttresses=True)
    b.fortress_wall(u(980), u(1160), u(d1) + 0.30, 1.10, 0.0, 2.35, crenellations=False, buttresses=False)
    b.ming_pine_tree(u(1080), 4.6, 0.0, height=4.4, lean_x=-0.45, seed=1101)
    b.ming_pine_tree(u(1220), 3.9, 0.0, height=4.0, lean_x=0.35, seed=1102)
    b.rock_cluster(u(1040), 3.1, 0.0, 1.4, 1.0, 0.85, seed=1103, count=3)

    b.box("M_ming_earth", u(-60), u(276), -4.5, u(d0) - 0.02, -0.45, -0.06)
    b.box("M_ming_earth", u(364), u(1260), -4.5, u(d0) - 0.02, -0.45, -0.06)
    b.foreground_bollard(u(180), -3.05, 0.0, 0.44)
    b.foreground_bollard(u(650), -3.05, 0.0, 0.46)
    b.foreground_ruin_corner(u(1020), -3.15, 0.0, 1.0, 0.40)
    return b


# ============================================================================
# 12. village.glb — 空村 · 桌下 (0..720u, VILLAGE_DEPTH -130..95u)
#     严格 <= 12 材质槽
# ============================================================================

def build_village() -> MingMapBuilder:
    b = MingMapBuilder("village")
    d0, d1 = VILLAGE_DEPTH

    # 软土 vs 亮边硬砖地双地表
    b.box("M_ming_earth", u(-40), u(225), u(d0), u(d1), -0.42, 0.0)
    b.box("M_ming_soft_soil", u(225), u(318), u(d0), u(d1), -0.42, 0.0)
    b.box("M_ming_earth", u(318), u(440), u(d0), u(d1), -0.42, 0.0)
    b.box("M_ming_hard_brick_floor", u(440), u(740), u(d0), u(d1), -0.42, 0.0)
    # 软土/硬砖交界青石过门条 (passLine=440u)
    b.bevel_box("M_ming_brick", u(436), u(444), u(d0), u(d1), 0.001, 0.010, bevel=0.004)

    # 左院墙 & 瓶架台 (96..128, top=52u)
    b.box("M_ming_brick_dark", u(0), u(30), u(d0), u(d1) + 0.3, 0.0, 0.72)
    b.box("M_ming_plaster", u(0), u(30), u(d0), u(d1) + 0.3, 0.72, u(220))
    b.bevel_box("M_ming_tile", u(-6), u(36), u(d0) - 0.1, u(d1) + 0.4, u(220), u(232), bevel=0.02)

    b.ming_cabinet(96, 32, -44, 44, 0, 52, style="counter")
    b.mark_landmark("village_bottle_shelf", 112, 0, 52)

    # 英雄粗木长桌 (304..416, depth=-42..42, 净高 44u, 顶 50u)
    b.ming_table_heavy(304, 416, -42, 42, clear_u=44, top_u=50)
    b.mark_landmark("village_table_under", 360, 0, 44)
    b.mark_landmark("village_table_top", 360, 0, 50)

    # 铁栅暗渠 (560..640, depth=30..95, 净高 44u, 顶梁 44..56u)
    b.bevel_box("M_ming_brick_dark", u(556), u(564), u(30), u(95), 0.0, u(56), bevel=0.015)
    b.bevel_box("M_ming_brick_dark", u(636), u(644), u(30), u(95), 0.0, u(56), bevel=0.015)
    b.bevel_box("M_ming_brick", u(564), u(636), u(30), u(95), u(44), u(56), bevel=0.016)
    b.box("M_ming_brick_dark", u(554), u(646), u(95.2), u(158), u(44), u(62))
    b.box("M_ming_brick_dark", u(554), u(562), u(95.2), u(158), 0.0, u(44))
    b.box("M_ming_brick_dark", u(638), u(646), u(95.2), u(158), 0.0, u(44))
    b.box("M_ming_brick_dark", u(562), u(638), u(152), u(160), 0.0, u(44))
    for gx in (u(570), u(582), u(618), u(630)):
        b.cylinder("M_ming_iron", gx, u(33), u(18), u(45), 0.016, 0.016, segs=6)
    for gx in (u(594), u(606)):
        b.cylinder("M_ming_iron", gx, u(33), u(36), u(45), 0.016, 0.016, segs=6)
    b.mark_landmark("village_culvert_clear", 600, 60, 44)

    # 右院墙 (672..720, h=96u)
    b.box("M_ming_brick_dark", u(672), u(720), u(d0), u(d1) + 0.3, 0.0, 0.55)
    b.box("M_ming_plaster", u(672), u(720), u(d0), u(d1) + 0.3, 0.55, u(96) - 0.10)
    b.bevel_box("M_ming_tile", u(666), u(726), u(d0) - 0.08, u(d1) + 0.38, u(96) - 0.10, u(96), bevel=0.02)

    # 江南院落正房 + 院门月光缺口 (362..486u)
    yb = u(d1) + 0.14
    b.jiangnan_shopfront(u(28), u(362), yb + 0.15, 3.2, 0.0, stories=1, bays=3, has_matou=True, seed=121, ruined=True)
    b.bevel_box("M_ming_wood_dark", u(362), u(376), yb, yb + 0.24, 0.0, 2.35, bevel=0.015)
    b.bevel_box("M_ming_wood_dark", u(472), u(486), yb, yb + 0.24, 0.0, 2.35, bevel=0.015)
    b.bevel_box("M_ming_wood_dark", u(356), u(492), yb - 0.04, yb + 0.28, 2.35, 2.52, bevel=0.015)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   u(352), u(496), yb - 0.14, yb + 0.42, 2.52, 0.52, rib_step=0.0)
    b.box("M_ming_brick", u(350), u(510), yb + 0.1, 7.5, -0.30, -0.02)
    b.ming_pine_tree(u(425), 5.6, 0.0, height=5.0, lean_x=-0.38, seed=1201)

    b.box("M_ming_brick_dark", u(486), u(556), yb, yb + 0.36, 0.0, 0.65)
    b.box("M_ming_plaster", u(486), u(556), yb + 0.02, yb + 0.34, 0.65, 2.55)
    b.box("M_ming_plaster", u(556), u(646), yb + 0.02, yb + 0.34, u(56), 2.55)
    b.box("M_ming_brick_dark", u(646), u(725), yb, yb + 0.36, 0.0, 0.65)
    b.box("M_ming_plaster", u(646), u(725), yb + 0.02, yb + 0.34, 0.65, 2.55)
    b.bevel_box("M_ming_tile", u(482), u(730), yb - 0.10, yb + 0.46, 2.55, 2.70, bevel=0.02)
    b.ming_pine_tree(u(660), 4.8, 0.0, height=4.6, lean_x=0.45, seed=1202)
    b.rubble_scatter(u(505), yb - 0.25, 0.0, 0.6, 5, seed=125)

    b.box("M_ming_earth", u(-40), u(740), -4.2, u(d0) - 0.02, -0.45, -0.05)
    b.foreground_ruin_corner(u(160), -2.85, 0.0, 0.90, 0.36)
    b.foreground_bollard(u(530), -2.82, 0.0, 0.34)
    return b


# ============================================================================
# 13. forest.glb — 密林 · 溪湾 (0..1600u, FOREST_DEPTH -140..100u)
#     【Parent 精修 #4】消除石台共面黑顶、消除溪岸竖直切墙改为柔和自然溪岸斜坡、全部古松深扎地面！
# ============================================================================

def build_forest() -> MingMapBuilder:
    b = MingMapBuilder("forest")
    d0, d1 = FOREST_DEPTH  # -140..100u

    # 1. 林间踩实泥土小径 (y=0) + 石盖旧水渠 (700..790u) + 溪湾浅滩 (1140..1560u)
    b.box("M_ming_earth", u(-40), u(700), u(d0), u(d1), -0.45, 0.0)
    b.box("M_ming_flagstone", u(700), u(790), u(-105), u(82), -0.14, 0.0)
    b.box("M_ming_water", u(700), u(790), u(d0) - 1.5, u(-105) - 0.01, -0.42, -0.14)
    b.box("M_ming_water", u(700), u(790), u(82) + 0.01, u(d1) + 2.4, -0.42, -0.14)
    b.bevel_box("M_ming_brick_dark", u(694), u(699.8), u(d0) - 0.8, u(d1) + 1.5, -0.35, 0.04, bevel=0.015)
    b.bevel_box("M_ming_brick_dark", u(790.2), u(796), u(d0) - 0.8, u(d1) + 1.5, -0.35, 0.04, bevel=0.015)

    b.box("M_ming_earth", u(790), u(1140), u(d0), u(d1), -0.45, 0.0)
    # 溪湾步行岸道保持 y=0，水湾在两侧平缓延展，配自然青石汀步石
    b.box("M_ming_earth", u(1140), u(1620), u(-74), u(56), -0.45, 0.0)
    b.box("M_ming_water", u(1110), u(1580), u(56) - 0.2, 6.8, -0.55, -0.05)
    b.box("M_ming_water", u(1110), u(1580), -4.8, u(-74) + 0.2, -0.55, -0.05)
    for sx in (u(1195), u(1272), u(1356), u(1442), u(1512)):
        b.bevel_box("M_ming_flagstone", sx - 0.38, sx + 0.38, -0.52, 0.52, 0.001, 0.014, bevel=0.01)

    # 2. 古松盘根窄洞 (300..380u, depth=-30..72u, 净高 44u 顶 54u)
    b.bevel_box("M_ming_bark", u(300), u(380), u(-30), u(72), u(44), u(54), bevel=0.025)
    b.box("M_ming_bark", u(286), u(318), u(52), u(84), 0.0, u(44) - 0.004)
    b.box("M_ming_bark", u(362), u(394), u(52), u(84), 0.0, u(44) - 0.004)
    b.icosphere_blob("M_ming_bark", u(340), u(42), u(64), rx=0.88, ry=0.82, rz=0.22, subdiv=2, seed=1301, noise_amp=0.16)
    b.ming_pine_tree(u(340), u(66), u(54), height=5.2, lean_x=0.35, seed=1302)
    b.mark_landmark("forest_burrow_clear", 340, 0, 44)

    # 3. 【Parent 精修 #4】两处矮石台 (520..640u & 980..1100u, EXACT top y=22u!)
    #    严格分层绝不共面：底层苔岩台基 -0.10..u(16)，顶层湿滑青石板面 u(16)..u(22)（零黑顶！）
    for sx0, sx1, tag in ((520, 640, "forest_step_1"), (980, 1100, "forest_step_2")):
        b.bevel_box("M_ming_moss_rock", u(sx0), u(sx1), u(-90), u(90), -0.10, u(16), bevel=0.03)
        b.bevel_box("M_ming_flagstone", u(sx0 + 3), u(sx1 - 3), u(-86), u(86), u(16), u(22), bevel=0.018)
        b.mark_landmark(tag, 0.5 * (sx0 + sx1), 0, 22)

    # 4. 溪湾石灯座 (1215..1233u, depth=58..92u, h=48u) — 六角明式石灯柱配小宝盖
    lx, ly = u(1224), u(75)
    b.cylinder("M_ming_moss_rock", lx, ly, -0.18, 0.16, 0.30, 0.22, segs=6, smooth=False)
    b.cylinder("M_ming_brick", lx, ly, 0.16, u(38), 0.14, 0.12, segs=6, smooth=False)
    b.cylinder("M_ming_brick_dark", lx, ly, u(38), u(48), 0.26, 0.22, segs=6, smooth=False)
    b.mark_landmark("forest_lantern_plinth", 1224, 75, 48)

    # 5. 林缘岩壁 (1560..1600u, h=160u)
    b.bevel_box("M_ming_moss_rock", u(1560), u(1605), u(d0), u(d1) + 1.2, -0.2, u(160), bevel=0.06)

    # ---- 【Parent 精修 #4】连续平滑溪岸地形（彻底消除 1160 处的竖直切墙！） ----
    def forest_bank_z(x, y, tx, ty):
        # 在溪湾区间 x = 21.0..30.2m (1092..1570u) 内前缘平滑下沉至水下 -0.45m，形成自然缓坡弯岸！
        cove = 0.0
        if x > 19.8 and x < 30.8:
            # 平滑 S 型入水过渡
            s_in = min(1.0, max(0.0, (x - 19.8) / 3.2))
            s_in = s_in * s_in * (3.0 - 2.0 * s_in)
            s_out = min(1.0, max(0.0, (30.8 - x) / 2.2))
            s_out = s_out * s_out * (3.0 - 2.0 * s_out)
            cove = s_in * s_out
        base_slope = -0.04 + (ty ** 1.05) * 3.1 + math.sin(x * 0.34) * 0.32
        # 溪湾前半段(ty < 0.45)平缓下沉浸入水面，后岸(ty > 0.45)温柔抬升为溪畔青苔山坡
        dip = cove * 1.45 * max(0.0, 1.0 - ty * 2.15)
        return base_slope - dip

    b.terrain_grid("M_ming_earth", u(-60), u(1640), u(d1) - 0.15, 11.5, 44, 9, forest_bank_z, thickness=1.0)
    b.terrain_grid(
        "M_ming_earth", u(-60), u(1160), -5.0, u(d0) + 0.04, 18, 4,
        lambda x, y, tx, ty: -0.95 + ty * 0.90 + math.sin(x * 0.40) * 0.14,
        thickness=0.6,
    )

    # 12 株深扎斜坡的古松（精准查询 forest_bank_z，绝不悬空！）
    forest_pines = [
        (u(90),  3.2, 5.2,  0.45), (u(230), 4.8, 5.8, -0.35),
        (u(455), 3.4, 4.9,  0.38), (u(600), 5.6, 6.2, -0.42),
        (u(760), 3.9, 5.4,  0.32), (u(910), 3.3, 4.7, -0.45),
        (u(1055), 5.2, 5.9, 0.40), (u(1165), 6.8, 5.4, -0.50),
        (u(1335), 7.6, 5.6, 0.36), (u(1495), 6.2, 5.5, -0.48),
        (u(1590), 3.8, 4.8, -0.35),
    ]
    for i, (px, py, ph, lean) in enumerate(forest_pines):
        tx_n = (px - u(-60)) / (u(1640) - u(-60))
        ty_n = (py - (u(d1) - 0.15)) / (11.5 - (u(d1) - 0.15))
        pz = forest_bank_z(px, py, tx_n, ty_n)
        b.ming_pine_tree(px, py, pz, height=ph, lean_x=lean, seed=1310 + i)

    # 溪岸过渡卵石与苔岩，自然衔接土岸与深蓝溪湾
    creek_rocks = (
        (u(160), 2.35, 0.0), (u(480), 2.95, 0.1), (u(860), 2.45, 0.0),
        (u(1105), 2.05, -0.15), (u(1155), 2.75, -0.20), (u(1290), 4.35, -0.15),
        (u(1425), 3.85, -0.15), (u(1525), 2.85, -0.10),
    )
    for i, (rx, ry, rz) in enumerate(creek_rocks):
        b.rock_cluster(rx, ry, rz, 1.30, 0.95, 0.72, seed=1340 + i, count=3)

    for i, fx in enumerate((u(190), u(670), u(1040), u(1420))):
        b.rock_cluster(fx, -3.15, -0.15, 0.85, 0.65, 0.42, seed=1370 + i, count=2)
    return b


# ============================================================================
# 14. tower.glb — 双线共享精雕砖石海防北塔 (0..720u, TOWER_DEPTH -108..110u)
#     【Parent 精修 #2】承重木柱精准退至西窗左右两侧，西窗洞内仅保留纤细明式直棂窗格！
# ============================================================================

def build_tower() -> MingMapBuilder:
    b = MingMapBuilder("tower")
    d0, d1 = TOWER_DEPTH

    b.flat_road_slab("M_ming_flagstone", u(-40), u(465), u(d0), u(d1), z_top=0.0, add_curbs=True)
    b.box("M_ming_brick_dark", u(465), u(725), u(d0), u(d1), -0.42, 0.0)
    b.bevel_box("M_ming_flagstone", u(438), u(472), u(-60), u(60), 0.001, 0.018, bevel=0.008)

    # 塔身左侧外廓墩墙 (180..390u)
    b.box("M_ming_brick_dark", u(180), u(390), u(d0) - 0.1, u(d1) + 0.5, 0.0, 0.85)
    b.taper_box("M_ming_brick", u(180), u(390), u(d0), u(d1) + 0.4, 0.85, u(200), in_x0=0.14, in_y0=0.10)
    b.bevel_box("M_ming_brick_dark", u(174), u(396), u(d0) - 0.12, u(d1) + 0.52, u(200), u(214), bevel=0.03)
    b.box("M_ming_earth", u(-60), u(180), u(d1) + 0.24, 7.5, -0.45, -0.02)
    b.box("M_ming_earth", u(-60), u(740), -4.2, u(d0) - 0.22, -0.45, -0.05)

    # 北塔双扇门框 (440..470u, 中央 Y=-0.92..+0.92m, Z=0..2.12m 彻底敞通给 tower_door.glb!)
    b.bevel_box("M_ming_brick_dark", u(438), u(472), u(52), u(d1) + 0.35, 0.0, u(122), bevel=0.025)
    b.bevel_box("M_ming_wood_dark", u(440), u(470), u(47), u(51.8), 0.0, u(110), bevel=0.012)
    b.bevel_box("M_ming_brick_dark", u(438), u(472), u(d0) - 0.12, u(-56), 0.0, u(122), bevel=0.025)
    b.bevel_box("M_ming_wood_dark", u(440), u(470), u(-55.8), u(-51), 0.0, u(110), bevel=0.012)
    b.bevel_box("M_ming_wood_dark", u(436), u(474), u(d0) - 0.14, u(d1) + 0.38, u(110), u(124), bevel=0.02)
    b.bevel_box("M_ming_brick", u(398), u(492), u(d0) - 0.18, u(d1) + 0.42, u(124), u(146), bevel=0.025)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   u(390), u(478), u(d0) - 0.15, u(d1) + 0.48, u(146), 0.68,
                   overhang_x=0.22, overhang_y=0.25, rib_step=0.36)

    # ---- 值夜室剖切内景与核心地标「朝西单窗」 ----
    rx0, rx1 = u(470), u(700)
    yb = u(d1) + 0.02   # +2.115m
    wx0, wx1 = 10.82, 12.18   # 宽 1.36m 经典明代单窗构图
    wz0, wz1 = 1.48, 2.62     # 实体窗台面精确 Z=1.480m，精准接住老守卒放置的提灯!

    b.box("M_ming_brick_dark", rx0, rx1 + 0.45, yb, yb + 0.48, 0.0, 0.72)
    b.box("M_ming_brick", rx0, rx1 + 0.45, yb, yb + 0.48, 0.72, wz0)
    b.box("M_ming_brick", rx0, wx0, yb, yb + 0.48, wz0, 3.65)
    b.box("M_ming_brick", wx1, rx1 + 0.45, yb, yb + 0.48, wz0, 3.65)
    b.box("M_ming_brick", wx0, wx1, yb, yb + 0.48, wz1, 3.65)
    # 精雕实体西窗台青石板（严格平齐 Z=1.480m）
    b.bevel_box("M_ming_flagstone", wx0 - 0.16, wx1 + 0.16, 1.50, yb + 0.56, wz0 - 0.11, wz0, bevel=0.018)
    # 纤细明式直棂窗框与优雅细竖棂（窗中彻底通透，0 粗柱阻挡！）
    b.box("M_ming_wood_dark", wx0 - 0.05, wx0 + 0.03, yb + 0.06, yb + 0.34, wz0, wz1)
    b.box("M_ming_wood_dark", wx1 - 0.03, wx1 + 0.05, yb + 0.06, yb + 0.34, wz0, wz1)
    b.box("M_ming_wood_dark", wx0 - 0.05, wx1 + 0.05, yb + 0.06, yb + 0.34, wz1 - 0.06, wz1 + 0.04)
    for k in range(1, 5):
        mx = wx0 + (wx1 - wx0) * (k / 5.0)
        b.box("M_ming_wood", mx - 0.015, mx + 0.015, yb + 0.18, yb + 0.23, wz0 + 0.01, wz1 - 0.06)
    b.box("M_ming_wood", wx0 + 0.03, wx1 - 0.03, yb + 0.18, yb + 0.23, wz1 - 0.34, wz1 - 0.31)
    b.mark_landmark("tower_west_window_sill", 11.45 * UNITS_PER_METER, 1.68 * UNITS_PER_METER, 1.48 * UNITS_PER_METER)

    # 塔身右墙 (700..726u)
    b.box("M_ming_brick_dark", u(700), u(726), u(d0) - 0.12, yb + 0.48, 0.0, 0.85)
    b.box("M_ming_brick", u(700), u(726), u(d0) - 0.12, yb + 0.48, 0.85, 3.85)
    b.bevel_box("M_ming_wood_dark", u(662), u(700), yb - 0.24, yb - 0.004, u(120) - 0.08, u(120), bevel=0.015)

    # 【Parent 精修 #2】室内承重老杉木柱精准移至西窗左右两侧 (10.56m & 12.44m) 对称夹框！
    for tx in (u(488), 10.56, 12.44, u(694)):
        b.cylinder("M_ming_brick_dark", tx, yb - 0.08, 0.0, 0.24, 0.14, 0.12, segs=8)
        b.cylinder("M_ming_wood_dark", tx, yb - 0.08, 0.24, 3.55, 0.095, 0.090, segs=10)
        b.bevel_box("M_ming_wood_dark", tx - 0.085, tx + 0.085, u(d0) + 0.15, yb + 0.25, 3.40, 3.62, bevel=0.015)
        # 梁下明式雀替托木
        b.box("M_ming_wood", tx - 0.06, tx + 0.06, yb - 0.36, yb - 0.10, 3.22, 3.40)

    # 左侧值夜名册木架 (492..542u，整齐退让窗左木柱)
    b.bevel_box("M_ming_wood_dark", u(494), u(542), yb - 0.36, yb - 0.004, 0.0, 1.72, bevel=0.015)
    b.box("M_ming_wood", u(497), u(539), yb - 0.38, yb - 0.04, 0.56, 0.62)
    b.box("M_ming_wood", u(497), u(539), yb - 0.38, yb - 0.04, 1.12, 1.18)

    # 塔顶宏伟海防砖檐与灰瓦攒尖顶
    b.bevel_box("M_ming_brick_dark", u(464), u(732), u(d0) - 0.22, yb + 0.62, 3.62, 3.92, bevel=0.04)
    b.pitched_roof("M_ming_tile", "M_ming_wood_dark", "M_ming_brick_dark",
                   u(460), u(736), u(d0) - 0.15, yb + 0.65, 3.92, 1.45,
                   overhang_x=0.35, overhang_y=0.35, rib_step=0.42)

    # 值夜木案 (560..650u, depth=-42..42u, EXACT top y=32u=0.615m)
    b.ming_cabinet(560, 90, -42, 42, 0, 32, style="counter")
    b.mark_landmark("tower_desk", 605, 0, 32)

    b.ming_pine_tree(u(95), 3.6, 0.0, height=5.0, lean_x=0.48, seed=1401)
    b.rock_cluster(u(145), 2.8, 0.0, 1.4, 1.1, 0.85, seed=1402, count=3)
    b.foreground_bollard(u(340), -2.42, 0.0, 0.44)
    return b


# ============================================================================
# 15. museum.glb — 现代 · 温州宁村海防抗战纪念展厅 (0..1400u, MUSEUM_DEPTH -115..115u)
#     【Parent 精修 #6】后墙面板间嵌入 3 处历史展板相框与浅浮雕陈列龛（暖灰背板+黄铜细框+洗墙柔光）
#     + 右侧朝西全景大玻璃窗透望宁村海防古北塔暮色剪影！
# ============================================================================

def build_museum() -> MingMapBuilder:
    b = MingMapBuilder("museum")
    d0, d1 = MUSEUM_DEPTH
    x_min, x_max = u(-30), u(1400)
    y_front, y_back = u(d0) - 0.18, u(d1) + 0.08  # -2.39m .. +2.29m

    # 1. 肃穆水磨石地面 + 古铜分格导引线
    b.box("M_museum_terrazzo", x_min, x_max, y_front - 0.6, y_back + 0.5, -0.40, 0.0)
    for gx in (4.0, 10.2, 15.4, 19.6, 23.2):
        b.box("M_museum_bronze", gx - 0.025, gx + 0.025, y_front, y_back, 0.001, 0.005)
    b.box("M_museum_bronze", x_min + 0.4, x_max - 0.6, -1.65, -1.61, 0.001, 0.005)
    b.box("M_museum_bronze", x_min + 0.4, x_max - 0.6,  1.61,  1.65, 0.001, 0.005)

    # 2. 肃穆深灰清水混凝土背墙 (Y=+2.29..+2.76m)
    b.box("M_museum_wall", x_min, 23.35, y_back, y_back + 0.48, 0.0, 4.75)
    b.box("M_museum_wall", x_min - 0.45, x_min + 0.12, y_front, y_back + 0.48, 0.0, 4.75)
    b.box("M_museum_bronze", x_min + 0.12, 23.35, y_back - 0.04, y_back - 0.002, 0.0, 0.14)
    b.box("M_museum_light", x_min + 0.4, 23.15, y_back - 0.12, y_back - 0.02, 4.46, 4.54)

    # 3. 序厅纪念展台 (180..260u = 3.46..5.00m, h=64u)
    b.bevel_box("M_museum_wall", u(180), u(260), 1.48, y_back - 0.004, 0.0, u(64) - 0.06, bevel=0.02)
    b.bevel_box("M_museum_bronze", u(178), u(262), 1.44, y_back - 0.004, u(64) - 0.06, u(64), bevel=0.015)

    # 4. 左侧「明洪武宁村所→近代浙东海防」主历史铭牌墙框 (X=7.20m, 留出平整背墙给 world3d.ts Surface3D)
    px0, px1, pz0, pz1 = 4.65, 9.75, 1.05, 2.86
    b.bevel_box("M_museum_bronze", px0, px1, y_back - 0.08, y_back - 0.004, pz0 - 0.07, pz0, bevel=0.012)
    b.bevel_box("M_museum_bronze", px0, px1, y_back - 0.08, y_back - 0.004, pz1, pz1 + 0.07, bevel=0.012)
    b.bevel_box("M_museum_bronze", px0 - 0.07, px0, y_back - 0.08, y_back - 0.004, pz0 - 0.07, pz1 + 0.07, bevel=0.012)
    b.bevel_box("M_museum_bronze", px1, px1 + 0.07, y_back - 0.08, y_back - 0.004, pz0 - 0.07, pz1 + 0.07, bevel=0.012)
    b.box("M_museum_bronze", px0 + 0.3, px1 - 0.3, y_back - 0.30, y_back - 0.04, pz1 + 0.24, pz1 + 0.32)
    b.box("M_museum_light",  px0 + 0.4, px1 - 0.4, y_back - 0.26, y_back - 0.12, pz1 + 0.21, pz1 + 0.24)

    # 5. 【Parent 精修 #6】后墙柱间 3 处嵌入式历史展板相框与浅浮雕陈列龛（暖灰石背板 + 黄铜细框 + 柔光洗墙灯！）
    #    分布于柱间黄金中心：X=12.6m (主展柜后方历史叙事龛)、X=16.0m (宁村古海防浮雕框)、X=19.0m (近代浙东抗战纪念框)
    b.museum_relief_niche(12.60, y_back, 1.12, 2.74, width=2.40, with_relief=True)
    b.museum_relief_niche(16.00, y_back, 1.18, 2.68, width=2.15, with_relief=True)
    b.museum_relief_niche(19.00, y_back, 1.18, 2.68, width=1.95, with_relief=True)
    # 沿展墙中部贯通一条极简黄铜水平基准线（连接各展龛）
    b.box("M_museum_bronze", 10.6, 22.6, y_back - 0.025, y_back - 0.003, 0.88, 0.915)

    # 6. 展墙隔断翼片 (540..600u)
    b.bevel_box("M_museum_wall", u(540), u(600), 1.65, y_back - 0.004, 0.0, u(140), bevel=0.02)
    b.box("M_museum_bronze", u(538), u(602), 1.62, 1.65, 0.0, u(140))

    # 7. 中央主展柜基座 (museum_vitrine.glb @ X=12.6, Y=+0.45, Z=0.0)
    b.bevel_box("M_museum_bronze", 11.75, 13.45, -0.32, 1.22, 0.001, 0.022, bevel=0.008)
    b.box("M_museum_terrazzo", 11.86, 13.34, -0.22, 1.12, 0.022, 0.026)
    b.bevel_box("M_museum_wall", 11.6, 13.6, -0.45, 1.35, 4.18, 4.45, bevel=0.02)
    b.box("M_museum_light", 11.8, 13.4, -0.25, 1.15, 4.13, 4.18)
    b.mark_landmark("museum_vitrine_pad", 12.6 * UNITS_PER_METER, 0.45 * UNITS_PER_METER, 0.026 * UNITS_PER_METER)

    # 8. 极简柱廊 + 格栅天花板
    for cx in (2.2, 6.2, 10.2, 14.4, 17.6, 20.4):
        b.bevel_box("M_museum_wall", cx - 0.22, cx + 0.22, y_back - 0.34, y_back - 0.004, 0.0, 4.55, bevel=0.02)
        b.box("M_museum_bronze", cx - 0.24, cx + 0.24, y_back - 0.36, y_back - 0.342, 0.0, 0.24)
        b.box("M_museum_bronze", cx - 0.24, cx + 0.24, y_back - 0.36, y_back - 0.342, 4.35, 4.52)
    b.box("M_museum_wall", x_min, x_max + 0.4, y_front - 0.2, y_back + 0.5, 4.65, 4.95)
    bx = x_min + 0.5
    while bx < x_max - 0.3:
        b.box("M_ming_wood_dark", bx - 0.06, bx + 0.06, y_front, y_back + 0.1, 4.40, 4.65)
        bx += 0.92
    b.box("M_museum_light", 1.2, 22.4, -0.14, 0.14, 4.58, 4.64)

    # 9. 末厅铜台灯陈列台 (EXACT top Z=0.850m 精准托住 museum_lamp.glb @ X=21.2, Y=+0.55!)
    b.bevel_box("M_museum_wall", 20.58, 21.82, 0.22, 0.88, 0.0, 0.81, bevel=0.02)
    b.bevel_box("M_museum_bronze", 20.52, 21.88, 0.18, 0.92, 0.81, 0.85, bevel=0.012)
    b.mark_landmark("museum_lamp_pedestal", 21.2 * UNITS_PER_METER, 0.55 * UNITS_PER_METER, 0.85 * UNITS_PER_METER)

    # 10. 末厅古铜门柱 (1180..1220u = 22.69..23.46m)
    b.bevel_box("M_museum_wall", u(1180), u(1220), 1.50, y_back + 0.42, 0.0, 4.65, bevel=0.025)
    b.bevel_box("M_museum_bronze", u(1184), u(1216), y_front - 0.06, -1.68, 0.0, 4.65, bevel=0.02)
    b.bevel_box("M_museum_wall", u(1178), u(1222), y_front - 0.08, y_back + 0.44, 3.35, 4.65, bevel=0.025)

    # 11. 朝西全景大玻璃窗框（通透幕墙框架直望暮色海岸与修复后的明代古北塔孤灯！）
    wx_end = u(1365)  # 26.25m
    b.bevel_box("M_museum_wall", 23.38, wx_end + 0.25, y_back - 0.48, y_back + 0.35, 0.0, 0.42, bevel=0.02)
    b.bevel_box("M_museum_wall", wx_end - 0.45, wx_end + 0.35, y_front, y_back + 0.35, 0.0, 0.42, bevel=0.02)
    # 纤细古铜落地全景幕墙竖梃与上下横梁（窗格敞透，让窗外古今守望的宁村海岸与北塔一览无余！）
    for mx in (23.46, 24.42, 25.36, wx_end + 0.05):
        b.box("M_museum_bronze", mx - 0.045, mx + 0.045, y_back + 0.04, y_back + 0.22, 0.42, 4.65)
    for my in (y_front + 0.08, -0.75, 0.75, y_back + 0.10):
        b.box("M_museum_bronze", wx_end - 0.04, wx_end + 0.16, my - 0.045, my + 0.045, 0.42, 4.65)
    for mz in (0.42, 2.55, 4.46):
        b.box("M_museum_bronze", 23.40, wx_end + 0.18, y_back + 0.04, y_back + 0.20, mz - 0.04, mz + 0.04)
        b.box("M_museum_bronze", wx_end - 0.04, wx_end + 0.16, y_front, y_back + 0.18, mz - 0.04, mz + 0.04)
    # 窗外暮色海岸、远海天幕与静静伫立的明代古北塔
    b.box("M_museum_glass", 23.2, 44.0, 14.5, 14.8, -4.0, 16.0)   # 远方暮空背景屏
    b.box("M_museum_glass", 43.8, 44.1, -6.0, 14.8, -4.0, 16.0)
    b.box("M_ming_water", 26.8, 44.0, -4.0, 14.4, -2.5, -1.2)
    b.terrain_grid(
        "M_ming_moss_rock", 27.5, 42.0, 1.0, 13.5, 14, 5,
        lambda x, y, tx, ty: -1.3 + 2.4 * math.exp(-((x - 34.5) / 5.5) ** 2) * math.sin(ty * math.pi),
        thickness=1.0,
    )
    b.ming_watchtower(34.5, 6.8, 0.85, width=1.85, depth=1.85, height=3.8, west_glow=True, glow_dir="-Y")

    b.box("M_museum_bronze", 0.25, 0.42, y_front - 0.12, y_front + 0.04, 0.0, 4.65)
    return b


# ============================================================================
# 地图注册表、GLB 几何硬校验与游戏机位 Cycles 预览渲染器
# ============================================================================

MAP_BUILDERS = [
    ("title_diorama",    build_title_diorama,    "3D 实时动态标题场景（宁村微雨残城屋脊 + 石阶 + 远山北塔孤灯）",  (-8, 12)),
    ("sky_north_beacon", build_sky_north_beacon, "全室外关共享深蓝海夜远山天幕 + 远山恒定北塔西窗暖灯",         (-68, 68)),
    ("tutorial",         build_tutorial,         "清晨明代卫所演武庭（0..1760u，LANE_ROAD）",                  (0, 1760)),
    ("city_night_a",     build_city_night_a,     "周家半塌江南木铺与青苔石井庭院（0..980u）",                  (0, 980)),
    ("city_night_b",     build_city_night_b,     "城西集市与二层布行（940..2780u）",                           (940, 2780)),
    ("city_night_c",     build_city_night_c,     "明代石牌楼、候检院与大型木构军粮棚（2740..5380u）",           (2740, 5380)),
    ("city_night_d",     build_city_night_d,     "北城门广场与 7.5m 青砖券北城门（5320..7060u）",               (5320, 7060)),
    ("north_road_a",     build_north_road_a,     "城外残坊与盘山高石阶（0..1940u）",                           (0, 1940)),
    ("north_road_b",     build_north_road_b,     "山腰暖灯避风木棚与工台试射坪（1900..3640u）",                 (1900, 3640)),
    ("north_road_c",     build_north_road_c,     "东海危崖破晓山道与北塔山门（3600..5600u）",                   (3600, 5600)),
    ("outside",          build_outside,          "城外·雨墙（0..1240u，高台96u，无垂布矮拱46u）",               (0, 1240)),
    ("village",          build_village,          "空村·桌下（0..720u，粗木桌44/50u，软土vs硬砖，铁栅暗渠）",     (0, 720)),
    ("forest",           build_forest,           "密林·溪湾（0..1600u，盘根窄洞44u，双矮台22u，溪湾倒影）",     (0, 1600)),
    ("tower",            build_tower,            "双线共用海防北塔（0..720u，门廊+值夜案32u+朝西单窗台）",       (0, 720)),
    ("museum",           build_museum,           "现代·温州宁村海防抗战纪念展厅（0..1400u，全景西窗）",         (0, 1400)),
]


def _read_glb_triangles(glb_path: Path):
    raw = glb_path.read_bytes()
    jlen = struct.unpack("<I", raw[12:16])[0]
    gltf = json.loads(raw[20 : 20 + jlen])
    bin_chunk = raw[20 + jlen + 8 :]

    def read_acc(idx: int):
        acc = gltf["accessors"][idx]
        bv = gltf["bufferViews"][acc["bufferView"]]
        off = bv.get("byteOffset", 0) + acc.get("byteOffset", 0)
        ctype = acc["componentType"]
        fmt_ch = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}[ctype]
        csize = {5121: 1, 5123: 2, 5125: 4, 5126: 4}[ctype]
        ncomp = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[acc["type"]]
        stride = bv.get("byteStride", csize * ncomp)
        out = []
        for i in range(acc["count"]):
            vals = struct.unpack_from(f"<{ncomp}{fmt_ch}", bin_chunk, off + i * stride)
            out.append(vals[0] if ncomp == 1 else vals)
        return out

    tris = []
    for mesh in gltf.get("meshes", []):
        for prim in mesh.get("primitives", []):
            pts = read_acc(prim["attributes"]["POSITION"])
            idxs = read_acc(prim["indices"]) if "indices" in prim else list(range(len(pts)))
            for k in range(0, len(idxs), 3):
                tris.append((pts[idxs[k]], pts[idxs[k + 1]], pts[idxs[k + 2]]))
    return tris


def _probe_surface_y_u(tris, x_u: float, depth_u: float) -> List[float]:
    qx = x_u * U2M
    qz = -depth_u * U2M
    hits = set()
    for (ax, ay, az), (bx, by, bz), (cx, cy, cz) in tris:
        if qx < min(ax, bx, cx) - 1e-4 or qx > max(ax, bx, cx) + 1e-4:
            continue
        if qz < min(az, bz, cz) - 1e-4 or qz > max(az, bz, cz) + 1e-4:
            continue
        det = (bx - ax) * (cz - az) - (cx - ax) * (bz - az)
        if abs(det) < 1e-10:
            continue
        u_b = ((qx - ax) * (cz - az) - (cx - ax) * (qz - az)) / det
        v_b = ((bx - ax) * (qz - az) - (qx - ax) * (bz - az)) / det
        if min(u_b, v_b, 1.0 - u_b - v_b) >= -1e-5:
            hits.add(round((ay + u_b * (by - ay) + v_b * (cy - ay)) * UNITS_PER_METER, 1))
    return sorted(hits)


def verify_exported_glb(name: str, glb_path: Path, landmarks: List[dict]) -> List[dict]:
    if not landmarks:
        return []
    tris = _read_glb_triangles(glb_path)
    results = []
    for lm in landmarks:
        if name in ("title_diorama", "sky_north_beacon"):
            continue
        hits = _probe_surface_y_u(tris, lm["x_u"], lm["depth_u"])
        exp = lm["expected_y_u"]
        matched = any(abs(h - exp) <= 1.2 for h in hits)
        results.append({
            "landmark": lm["name"],
            "x_u": lm["x_u"],
            "depth_u": lm["depth_u"],
            "expected_y_u": exp,
            "measured_hits_u": hits,
            "ok": matched,
        })
        if not matched:
            print(f"  [WARN] {name}.{lm['name']} @ ({lm['x_u']}, {lm['depth_u']}): expected {exp}u, measured {hits}")
    return results


PREVIEW_SHOTS = {
    "title_diorama": ((-0.6, -9.4, 3.25), (1.6, 4.5, 2.05),   "night_rain", True),
    "tutorial":      ((14.5, -9.2, 4.2),  (16.8, 0.2, 1.45),  "morning",    True),
    "city_night_a":  ((6.2, -8.2, 3.6),   (7.2, 0.5, 1.4),    "night_warm", True),
    "city_night_b":  ((35.8, -9.4, 4.2),  (36.2, 0.8, 1.75),  "night_city", True),
    "city_night_c":  ((84.5, -9.2, 4.1),  (84.5, 0.8, 1.8),   "night_warm", True),
    "city_night_d":  ((121.0, -10.2, 4.8),(126.8, 0.6, 2.55), "night_fire", True),
    "north_road_a":  ((14.5, -9.2, 4.0),  (15.2, 0.8, 1.5),   "night_cold", True),
    "north_road_b":  ((51.2, -8.8, 3.7),  (51.6, 0.6, 1.5),   "night_warm", True),
    "north_road_c":  ((100.8, -9.8, 4.4), (105.6, 0.8, 2.15), "dawn",       True),
    "outside":       ((6.0, -8.4, 3.1),   (6.2, 0.2, 1.35),   "night_rain", True),
    "village":       ((7.1, -6.2, 1.45),  (7.6, 0.6, 0.85),   "night_cold", True),
    "forest":        ((21.5, -8.4, 3.4),  (21.5, 0.5, 1.35),  "night_cold", True),
    "tower":         ((10.8, -7.2, 2.75), (11.2, 0.6, 1.35),  "night_warm", True),
    "museum":        ((16.8, -7.6, 2.55), (19.0, 0.8, 1.65),  "museum",     False),
}


def render_map_preview(map_name: str, glb_path: Path, sky_glb: Optional[Path]):
    if map_name not in PREVIEW_SHOTS:
        return
    eye, target, mood, use_sky = PREVIEW_SHOTS[map_name]
    PREVIEW_DIR.mkdir(parents=True, exist_ok=True)
    out_png = PREVIEW_DIR / f"maps_{map_name}.png"

    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    bpy.ops.import_scene.gltf(filepath=str(glb_path))

    if use_sky and sky_glb is not None and sky_glb.is_file():
        before = set(bpy.data.objects)
        bpy.ops.import_scene.gltf(filepath=str(sky_glb))
        added = [o for o in bpy.data.objects if o not in before and o.parent is None]
        sky_x = 0.0 if map_name == "title_diorama" else target[0]
        sky_y = 14.0 if map_name == "title_diorama" else 18.5
        for o in added:
            o.location = (sky_x, sky_y, 0.0)

    cam_data = bpy.data.cameras.new("GameCam")
    cam_data.lens_unit = "FOV"
    cam_data.angle = math.radians(42.0 if map_name == "title_diorama" else 45.0)
    cam_data.clip_end = 250.0
    cam_obj = bpy.data.objects.new("GameCam", cam_data)
    scene.collection.objects.link(cam_obj)
    cam_obj.location = Vector(eye)
    direction = Vector(target) - Vector(eye)
    cam_obj.rotation_euler = direction.to_track_quat("-Z", "Y").to_euler()
    scene.camera = cam_obj

    world = bpy.data.worlds.new("World")
    scene.world = world
    world.use_nodes = True
    bg = world.node_tree.nodes["Background"]

    sun_data = bpy.data.lights.new("KeySun", type="SUN")
    sun_obj = bpy.data.objects.new("KeySun", sun_data)
    scene.collection.objects.link(sun_obj)

    if mood == "morning":
        bg.inputs["Color"].default_value = (0.28, 0.36, 0.48, 1.0)
        bg.inputs["Strength"].default_value = 0.9
        sun_data.color = (1.0, 0.92, 0.78)
        sun_data.energy = 3.0
        sun_obj.rotation_euler = (math.radians(52), math.radians(-18), math.radians(-32))
    elif mood == "dawn":
        bg.inputs["Color"].default_value = (0.14, 0.20, 0.32, 1.0)
        bg.inputs["Strength"].default_value = 0.80
        sun_data.color = (1.0, 0.74, 0.50)
        sun_data.energy = 2.6
        sun_obj.rotation_euler = (math.radians(64), math.radians(15), math.radians(-52))
        pl = bpy.data.lights.new("GateWarm", type="POINT")
        pl.color = (1.0, 0.72, 0.36)
        pl.energy = 280
        pl.shadow_soft_size = 0.4
        po = bpy.data.objects.new("GateWarm", pl)
        po.location = (u(5540) - 1.2, 0.8, 2.2)
        scene.collection.objects.link(po)
    elif mood == "museum":
        bg.inputs["Color"].default_value = (0.14, 0.16, 0.20, 1.0)
        bg.inputs["Strength"].default_value = 0.72
        sun_data.color = (0.88, 0.92, 1.0)
        sun_data.energy = 1.6
        sun_obj.rotation_euler = (math.radians(56), math.radians(24), math.radians(48))
        for lx, ly, lz, en in ((12.6, 1.2, 3.2, 320), (16.0, 1.3, 3.2, 300), (19.0, 1.3, 3.2, 280), (21.2, 0.4, 2.2, 260), (25.4, 0.0, 2.8, 240)):
            pl = bpy.data.lights.new("MusPt", type="POINT")
            pl.color = (1.0, 0.88, 0.72)
            pl.energy = en
            pl.shadow_soft_size = 0.65
            po = bpy.data.objects.new("MusPt", pl)
            po.location = (lx, ly, lz)
            scene.collection.objects.link(po)
    else:
        bg.inputs["Color"].default_value = (0.09, 0.14, 0.24, 1.0)
        bg.inputs["Strength"].default_value = 0.78
        sun_data.color = (0.64, 0.78, 1.0)
        sun_data.energy = 2.4
        sun_obj.rotation_euler = (math.radians(52), math.radians(14), math.radians(-28))

        warm_pts = []
        if mood in ("night_warm", "night_city", "night_fire"):
            warm_pts.append((target[0] - 1.5, 0.8, 2.4, 280 if mood != "night_fire" else 420))
            warm_pts.append((target[0] + 2.2, 0.4, 2.1, 220))
        if map_name == "city_night_b":
            warm_pts.append((u(1908) + 0.58, u(60) - 0.15, u(110), 260))
        if map_name == "north_road_b":
            warm_pts.append((u(2620), 1.15, 2.35, 360))
        if map_name == "outside":
            # 低拱口外柔和冷月反射补光，清晰展示拱内青砖结构
            pl = bpy.data.lights.new("ArchFill", type="POINT")
            pl.color = (0.72, 0.82, 1.0)
            pl.energy = 85
            pl.shadow_soft_size = 0.6
            po = bpy.data.objects.new("ArchFill", pl)
            po.location = (u(320), -1.65, 0.62)
            scene.collection.objects.link(po)
        if map_name == "tower":
            warm_pts.append((11.45, 1.35, 1.72, 340))
        if map_name == "village":
            warm_pts.append((8.2, 2.8, 2.2, 180))
            warm_pts.append((10.5, -0.4, 1.4, 140))
        for lx, ly, lz, en in warm_pts:
            pl = bpy.data.lights.new("WarmPt", type="POINT")
            pl.color = (1.0, 0.72, 0.36) if map_name != "village" else (0.78, 0.86, 1.0)
            pl.energy = en
            pl.shadow_soft_size = 0.45
            po = bpy.data.objects.new("WarmPt", pl)
            po.location = (lx, ly, lz)
            scene.collection.objects.link(po)

    scene.render.engine = "CYCLES"
    scene.cycles.device = "CPU"
    scene.cycles.samples = 28
    scene.cycles.use_denoising = True
    scene.cycles.max_bounces = 4
    scene.render.resolution_x = 960
    scene.render.resolution_y = 540
    scene.render.image_settings.file_format = "PNG"
    scene.view_settings.view_transform = "AgX"
    scene.view_settings.exposure = 0.35
    scene.render.filepath = str(out_png)
    bpy.ops.render.render(write_still=True)
    print(f"  [preview] rendered {out_png.name} ({out_png.stat().st_size // 1024} KB)")


def parse_args():
    argv = sys.argv
    if "--" in argv:
        argv = argv[argv.index("--") + 1 :]
    else:
        argv = []
    only = None
    render_previews = False
    jpeg_quality = 80
    i = 0
    while i < len(argv):
        if argv[i] == "--only" and i + 1 < len(argv):
            only = set(argv[i + 1].split(","))
            i += 2
        elif argv[i] == "--render-previews":
            render_previews = True
            i += 1
        elif argv[i] == "--quality" and i + 1 < len(argv):
            jpeg_quality = int(argv[i + 1])
            i += 2
        else:
            i += 1
    return only, render_previews, jpeg_quality


def main():
    t0 = time.time()
    only, render_previews, jpeg_quality = parse_args()
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    manifest_maps = []
    total_raw = 0
    all_checks_ok = True
    max_mats = 0

    print(f"=== Building Ming 3D Maps (Blender {bpy.app.version_string}, U2M=1/52, JPEG q={jpeg_quality}) ===")
    for name, builder_fn, desc, span_u in MAP_BUILDERS:
        if only is not None and name not in only:
            continue
        ts = time.time()
        builder = builder_fn()
        glb_path = OUT_DIR / f"{name}.glb"
        stats = builder.export_glb(glb_path, jpeg_quality=jpeg_quality)
        checks = verify_exported_glb(name, glb_path, stats["landmarks"])
        if any(not c["ok"] for c in checks):
            all_checks_ok = False
        max_mats = max(max_mats, stats["material_count"])
        stats["description"] = desc
        stats["coverage_u"] = list(span_u)
        stats["surface_checks"] = checks
        del stats["landmarks"]

        manifest_maps.append(stats)
        total_raw += stats["raw_bytes"]
        dt = time.time() - ts
        ok_str = "OK" if all(c["ok"] for c in checks) else "FAIL"
        print(
            f"  [glb] {name:<18s} tris={stats['triangles']:6d}  mats={stats['material_count']:2d}  "
            f"raw={stats['raw_bytes']/1024:6.1f}KB  zip={stats['zip_bytes']/1024:5.1f}KB  "
            f"checks={len(checks)}({ok_str})  ({dt:.2f}s)"
        )

    if only is None:
        all_zip_path = OUT_DIR / "_tmp_check.zip"
        with zipfile.ZipFile(all_zip_path, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
            for name, _, _, _ in MAP_BUILDERS:
                p = OUT_DIR / f"{name}.glb"
                if p.is_file():
                    zf.write(p, p.name)
        combined_zip_bytes = all_zip_path.stat().st_size
        all_zip_path.unlink()

        manifest = {
            "generator": "tools/blender/build_maps.py",
            "blender_version": bpy.app.version_string,
            "units_per_meter": UNITS_PER_METER,
            "coordinate_mapping": "glTF(X, Y, Z) = (game_x/52, game_y/52, -game_depth/52)",
            "map_count": len(manifest_maps),
            "max_materials_per_map": max_mats,
            "total_raw_bytes": total_raw,
            "total_zip_bytes": combined_zip_bytes,
            "total_zip_mb": round(combined_zip_bytes / (1024 * 1024), 3),
            "all_surface_checks_passed": all_checks_ok,
            "maps": manifest_maps,
        }
        (OUT_DIR / "map_manifest.json").write_text(
            json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        print(
            f"=== DONE: {len(manifest_maps)} maps | max_mats={max_mats} | raw={total_raw/(1024*1024):.2f} MB | "
            f"ZIP={combined_zip_bytes/(1024*1024):.2f} MB | checks={'PASS' if all_checks_ok else 'FAIL'} "
            f"({time.time()-t0:.1f}s) ==="
        )

    if render_previews:
        print("=== Rendering Cycles Game-Camera Previews ===")
        sky_glb = OUT_DIR / "sky_north_beacon.glb"
        for name, _, _, _ in MAP_BUILDERS:
            if only is not None and name not in only:
                continue
            if name in PREVIEW_SHOTS:
                render_map_preview(name, OUT_DIR / f"{name}.glb", sky_glb)


if __name__ == "__main__":
    main()
