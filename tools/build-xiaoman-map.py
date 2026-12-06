#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""从本作的玩法坐标和五房布景函数构建小满线真 3D 场景。支持 Blender 后台模式与纯 Python 离线导出。

3D 场景可视性与造型规范：
- 相机位于 +glTF Z（游戏负 depth）一侧；近相机带 (depth < -0.25) 严禁立起高于 0.14m 的遮挡物；
- 上层平台防掉落视觉采用明代低矮斜边石车档 (10cm) + 后缘高护栏，0% 遮挡主角与板车；
- 全五房使用 14 槽明代建筑/自然 PBR 材质 + 倒角/拱券/苍松/叠岩原语，确保野外与建筑 0.5 秒可读。
"""

import json
import math
import sys
from importlib import import_module
from pathlib import Path

try:
    import bpy
    import bmesh
except ImportError:
    bpy = None
    bmesh = None

TOOLS = Path(__file__).resolve().parent
OUT_DIR = TOOLS.parent / "assets" / "xiaoman3d"
sys.path.insert(0, str(TOOLS))
textures = import_module("texture-xiaoman-maps")
from glb_voxel_lib import GlbBuilder

MATERIALS = {
    "M_xm3d_stone":        ((0.56, 0.58, 0.62, 1.0), 0.80, 0.04),  # 明代青灰条石 / 砖地 / 台面
    "M_xm3d_stone_dark":   ((0.38, 0.40, 0.44, 1.0), 0.84, 0.04),  # 暗青砖 / 墙根 / 支柱 / 檐瓦
    "M_xm3d_wood":         ((0.54, 0.42, 0.30, 1.0), 0.78, 0.00),  # 暖褐木梁 / 桌 / 门框 / 后栏杆
    "M_xm3d_wood_dark":    ((0.34, 0.27, 0.20, 1.0), 0.84, 0.00),  # 深褐旧木 / 桩 / 过梁
    "M_xm3d_plaster":      ((0.64, 0.64, 0.66, 1.0), 0.86, 0.00),  # 灰白抹灰院墙
    "M_xm3d_earth":        ((0.36, 0.38, 0.34, 1.0), 0.90, 0.00),  # 林地深苔土 / 院外地坪
    "M_xm3d_metal":        ((0.40, 0.44, 0.50, 1.0), 0.48, 0.50),  # 铁件 / 铁栅 / 车档铁环
    "M_xm3d_void":         ((0.08, 0.09, 0.11, 1.0), 0.98, 0.00),  # 暗渠洞内深影（绝不作室外立墙）
    "M_xm3d_foliage_pine": ((0.26, 0.44, 0.35, 1.0), 0.86, 0.00),  # 苍松针叶冠簇
    "M_xm3d_bark":         ((0.35, 0.27, 0.21, 1.0), 0.90, 0.00),  # 粗裂松树皮 / 盘根
    "M_xm3d_moss_rock":    ((0.44, 0.49, 0.48, 1.0), 0.84, 0.02),  # 苔藓山岩 / 溪岸卵石
    "M_xm3d_trail_dirt":   ((0.50, 0.44, 0.37, 1.0), 0.88, 0.00),  # 踩实浅褐林径 / 院道
    "M_xm3d_water":        ((0.20, 0.38, 0.46, 1.0), 0.24, 0.28),  # 独立冷月夜水（护城河/旧渠/溪湾）
    "M_xm3d_soft_soil":    ((0.30, 0.24, 0.19, 1.0), 0.94, 0.00),  # 翻松深褐软土（空村无声区）
    "M_xm3d_beacon_warm":  ((0.96, 0.78, 0.46, 1.0), 0.72, 0.00),  # 北塔二层望窗暖光灯纸
}

STONE, DARK_STONE = "M_xm3d_stone", "M_xm3d_stone_dark"
WOOD, DARK_WOOD = "M_xm3d_wood", "M_xm3d_wood_dark"
PLASTER, EARTH = "M_xm3d_plaster", "M_xm3d_earth"
METAL, VOID = "M_xm3d_metal", "M_xm3d_void"
PINE, BARK = "M_xm3d_foliage_pine", "M_xm3d_bark"
MOSS_ROCK, TRAIL = "M_xm3d_moss_rock", "M_xm3d_trail_dirt"
WATER, SOFT_SOIL = "M_xm3d_water", "M_xm3d_soft_soil"
BEACON_WARM = "M_xm3d_beacon_warm"


def _det_rand(seed: int) -> float:
    n = (seed * 374761393 + 668265263) & 0xFFFFFFFF
    n = ((n ^ (n >> 13)) * 1274126177) & 0xFFFFFFFF
    return ((n ^ (n >> 16)) & 0xFFFFFF) / 16777216.0


class RoomBatch:
    def __init__(self):
        self.by_mat = {m: {"verts": [], "faces": []} for m in MATERIALS}
        self.items = []   # manifest（逻辑条目，GLB 实际按材质合并）
        self.layer = "gameplay"

    def record(self, shape, material, x0, x1, d0, d1, y0, y1):
        self.items.append({
            "layer": self.layer, "shape": shape, "material": material,
            "bounds": [[round(x0, 4), round(y0, 4), round(-d1, 4)],
                       [round(x1, 4), round(y1, 4), round(-d0, 4)]],
        })

    def _quad(self, mat, verts, quads):
        b = self.by_mat[mat]
        base = len(b["verts"])
        b["verts"].extend(verts)
        for q in quads:
            b["faces"].append(tuple(base + i for i in q))

    def hex8(self, mat, pts8, shape="prism"):
        """任意 8 顶点凸六面体（与 box 相同拓扑：bit0=x、bit1=depth、bit2=height），保证全外法线。"""
        q = [
            (0, 2, 3, 1),  # -Z 底面
            (4, 5, 7, 6),  # +Z 顶面
            (0, 4, 6, 2),  # -X
            (1, 3, 7, 5),  # +X
            (0, 1, 5, 4),  # -Y（朝相机 +glTF Z）
            (2, 6, 7, 3),  # +Y（背相机 -glTF Z）
        ]
        self._quad(mat, pts8, q)
        xs = [p[0] for p in pts8]
        ds = [p[1] for p in pts8]
        ys = [p[2] for p in pts8]
        self.record(shape, mat, min(xs), max(xs), min(ds), max(ds), min(ys), max(ys))

    def box(self, mat, x0, x1, d0, d1, y0, y1):
        """轴对齐实体盒；Blender X=游戏x/100、Y=depth/100、Z=height/100。"""
        xs = (x0, x1); ds = (d0, d1); ys = (y0, y1)
        v = []
        for z in ys:
            for y in ds:
                for x in xs:
                    v.append((x, y, z))
        self.hex8(mat, v, shape="box")

    def taper_box(self, mat, x0, x1, d0, d1, y0, y1,
                  inset_x0=0.0, inset_x1=0.0, inset_d0=0.0, inset_d1=0.0,
                  y1_front=None, y1_back=None, y1_left=None, y1_right=None):
        """收口/斜顶棱台（用于石车档、斜坡土坎、明代飞檐、阶梯退台墙等）。"""
        tx0 = x0 + inset_x0
        tx1 = x1 - inset_x1
        td0 = d0 + inset_d0
        td1 = d1 - inset_d1
        yf = y1 if y1_front is None else y1_front
        yb = y1 if y1_back is None else y1_back
        # 顶面四角高度支持前后或左右坡度
        if y1_left is not None or y1_right is not None:
            yl = y1 if y1_left is None else y1_left
            yr = y1 if y1_right is None else y1_right
            z4, z5, z6, z7 = yl, yr, yl, yr
        else:
            z4, z5, z6, z7 = yf, yf, yb, yb
        pts = [
            (x0, d0, y0), (x1, d0, y0), (x0, d1, y0), (x1, d1, y0),
            (tx0, td0, z4), (tx1, td0, z5), (tx0, td1, z6), (tx1, td1, z7),
        ]
        self.hex8(mat, pts, shape="taper_box")

    def bevel_box(self, mat, x0, x1, d0, d1, y0, y1, bevel=0.025):
        """顶缘倒角石台/木梁（单壳 12 顶点无内部隔面，顶面平整 y1 供采样，边缘 45° 斜面抓冷月高光）。"""
        bv = min(bevel, (x1 - x0) * 0.25, (d1 - d0) * 0.25, (y1 - y0) * 0.45)
        if bv <= 0.003:
            self.box(mat, x0, x1, d0, d1, y0, y1)
            return
        ym = y1 - bv
        if ym <= y0 + 0.002:
            self.taper_box(mat, x0, x1, d0, d1, y0, y1, bv, bv, bv, bv)
            return
        verts = [
            (x0, d0, y0), (x1, d0, y0), (x0, d1, y0), (x1, d1, y0),
            (x0, d0, ym), (x1, d0, ym), (x0, d1, ym), (x1, d1, ym),
            (x0 + bv, d0 + bv, y1), (x1 - bv, d0 + bv, y1),
            (x0 + bv, d1 - bv, y1), (x1 - bv, d1 - bv, y1),
        ]
        quads = [
            (0, 2, 3, 1),    # -Z 底面
            (0, 4, 6, 2),    # 下段 -X
            (1, 3, 7, 5),    # 下段 +X
            (0, 1, 5, 4),    # 下段 -Y
            (2, 6, 7, 3),    # 下段 +Y
            (4, 8, 10, 6),   # 倒角 -X
            (5, 7, 11, 9),   # 倒角 +X
            (4, 5, 9, 8),    # 倒角 -Y
            (6, 10, 11, 7),  # 倒角 +Y
            (8, 9, 11, 10),  # +Z 顶面
        ]
        self._quad(mat, verts, quads)
        self.record("bevel_box", mat, x0, x1, d0, d1, y0, y1)

    def cyl(self, mat, cx, cd, r, y0, y1, seg=8, tip_dx=0.0, tip_radius=None, tip_dd=0.0):
        """以两圈多边形和上下封盖组成柱体；支持向 X/depth 倾斜收尖。"""
        upper_r = r if tip_radius is None else tip_radius
        b = self.by_mat[mat]
        base = len(b["verts"])
        for x, d, radius, z in ((cx, cd, r, y0), (cx + tip_dx, cd + tip_dd, upper_r, y1)):
            for i in range(seg):
                a = 2 * math.pi * i / seg
                b["verts"].append((x + radius * math.cos(a), d + radius * math.sin(a), z))
        c_bot = len(b["verts"])
        b["verts"].append((cx, cd, y0))
        c_top = len(b["verts"])
        b["verts"].append((cx + tip_dx, cd + tip_dd, y1))
        for i in range(seg):
            j = (i + 1) % seg
            b["faces"].append((base + i, base + j, base + seg + j, base + seg + i))
            b["faces"].append((c_top, base + seg + i, base + seg + j))
            b["faces"].append((c_bot, base + j, base + i))
        self.record("cylinder" if tip_radius is None else "tapered cylinder", mat,
                    min(cx - r, cx + tip_dx - upper_r), max(cx + r, cx + tip_dx + upper_r),
                    min(cd - r, cd + tip_dd - upper_r), max(cd + r, cd + tip_dd + upper_r), y0, y1)

    def lathe(self, mat, cx, cd, rings, seg=7, seed=0, tilt_x=0.0, tilt_d=0.0, shape="organic"):
        """多层多边形有机回转体（苍松叶云团 / 苔藓自然岩块）。rings=[(z, rx, rd), ...] 从底到顶递增。"""
        b = self.by_mat[mat]
        base = len(b["verts"])
        n_rings = len(rings)
        z0 = rings[0][0]
        all_pts = []
        for ri, (z, rx, rd) in enumerate(rings):
            dz = z - z0
            ox = cx + tilt_x * dz
            od = cd + tilt_d * dz
            for i in range(seg):
                a = 2.0 * math.pi * i / seg + (ri * 0.28)
                jit = 0.84 + 0.32 * _det_rand(seed * 97 + ri * 31 + i * 13)
                pt = (ox + rx * jit * math.cos(a), od + rd * jit * math.sin(a), z)
                b["verts"].append(pt)
                all_pts.append(pt)
        c_bot = len(b["verts"])
        b["verts"].append((cx, cd, rings[0][0]))
        c_top = len(b["verts"])
        top_dz = rings[-1][0] - z0
        b["verts"].append((cx + tilt_x * top_dz, cd + tilt_d * top_dz, rings[-1][0]))

        for ri in range(n_rings - 1):
            r0 = base + ri * seg
            r1 = base + (ri + 1) * seg
            for i in range(seg):
                j = (i + 1) % seg
                b["faces"].append((r0 + i, r0 + j, r1 + j, r1 + i))
        for i in range(seg):
            j = (i + 1) % seg
            b["faces"].append((c_bot, base + j, base + i))
            top_r = base + (n_rings - 1) * seg
            b["faces"].append((c_top, top_r + i, top_r + j))

        xs = [p[0] for p in all_pts]
        ds = [p[1] for p in all_pts]
        ys = [p[2] for p in all_pts]
        self.record(shape, mat, min(xs), max(xs), min(ds), max(ds), min(ys), max(ys))

    def boulder(self, mat, cx, cd, y0, rx, rd, ry, seed=1, seg=7):
        """自然低模多面岩块/卵石。"""
        rings = [
            (y0, rx * 0.92, rd * 0.92),
            (y0 + ry * 0.42, rx * 1.05, rd * 1.02),
            (y0 + ry * 0.82, rx * 0.72, rd * 0.70),
            (y0 + ry, rx * 0.28, rd * 0.28),
        ]
        self.lathe(mat, cx, cd, rings, seg=seg, seed=seed, shape="boulder")

    def arch_ring(self, mat, x0, x1, d0, d1, spring_y, crown_y, top_y, segs=6):
        """多段弧形石券/树根拱券：底沿呈拱形从两侧 spring_y 拱起至中央 crown_y，顶面齐平 top_y。"""
        span = x1 - x0
        for i in range(segs):
            u0 = i / segs
            u1 = (i + 1) / segs
            xa = x0 + span * u0
            xb = x0 + span * u1
            ya = spring_y + (crown_y - spring_y) * math.sin(u0 * math.pi)
            yb = spring_y + (crown_y - spring_y) * math.sin(u1 * math.pi)
            pts = [
                (xa, d0, ya), (xb, d0, yb), (xa, d1, ya), (xb, d1, yb),
                (xa, d0, top_y), (xb, d0, top_y), (xa, d1, top_y), (xb, d1, top_y),
            ]
            self.hex8(mat, pts, shape="arch_segment")

    def rock_mound(self, mat_top, mat_side, x0, x1, d0, d1, y_top, skirt=0.18, seed=1, rocky=False):
        """自然坡坎土包/苔岩阶台：中央 [x0,x1]×[d0,d1] 严格平整对齐 y_top 供踩踏与探测，四周斜坡叠石过渡。"""
        # 核心可走平顶（严格保持与 rooms.ts / verify-map-surfaces.py 一致，不叠底面避免多采样）
        self.box(mat_top, x0, x1, d0, d1, 0.0, y_top)
        # 四周斜坡裙边（仅包裹外圈，不侵入核心 [x0,x1]×[d0,d1]）
        self.taper_box(mat_side, x0 - skirt, x0, d0 - skirt * 0.7, d1 + skirt * 0.7,
                       0.0, y_top, y1_left=0.02, y1_right=y_top - 0.01)
        self.taper_box(mat_side, x1, x1 + skirt, d0 - skirt * 0.7, d1 + skirt * 0.7,
                       0.0, y_top, y1_left=y_top - 0.01, y1_right=0.02)
        self.taper_box(mat_side, x0, x1, d0 - skirt * 0.75, d0,
                       0.0, y_top, y1_front=0.02, y1_back=y_top - 0.01)
        self.taper_box(mat_side, x0, x1, d1, d1 + skirt * 0.75,
                       0.0, y_top, y1_front=y_top - 0.01, y1_back=0.02)
        # 四角与前后坡脚点缀自然叠岩/碎石块
        rock_mat = MOSS_ROCK if rocky else (STONE if seed % 2 else MOSS_ROCK)
        corners = [
            (x0 - skirt * 0.45, d0 - 0.08, 0.16, 0.14, y_top * 0.78),
            (x1 + skirt * 0.42, d0 - 0.06, 0.18, 0.15, y_top * 0.84),
            (x0 - skirt * 0.38, d1 + 0.08, 0.20, 0.16, y_top * 0.92),
            (x1 + skirt * 0.40, d1 + 0.08, 0.17, 0.15, y_top * 0.86),
            ((x0 + x1) * 0.5 - 0.28, d0 - skirt * 0.58, 0.14, 0.10, y_top * 0.50),
            ((x0 + x1) * 0.5 + 0.30, d0 - skirt * 0.54, 0.13, 0.10, y_top * 0.46),
        ]
        for idx, (bx, bd, rx, rd, ry) in enumerate(corners):
            self.boulder(rock_mat, bx, bd, -0.02, rx, rd, ry, seed=seed * 23 + idx * 7, seg=6)
        if rocky:
            # 苔岩台外沿阶梯岩坎
            self.taper_box(MOSS_ROCK, x0 - skirt * 0.4, x1 + skirt * 0.4,
                           d0 - skirt * 0.55, d0 - 0.02,
                           0.0, y_top * 0.58, 0.04, 0.04, 0.03, 0.02)

    def pine_tree(self, cx, cd, height, lean=0.0, seed=1):
        """明代水墨苍松：抓地树根 + 弯曲粗树皮主干 + 伸展枝杈 + 3–4 层宽阔错落松针叶云团。"""
        base_r = max(0.085, height * 0.052)
        mid_x = cx + lean * 0.55
        top_x = cx + lean * 1.15
        h1 = height * 0.42
        h2 = height * 0.78

        # 1. 抓地盘根（3 根斜楔根脚）
        for r_idx in range(3):
            ang = r_idx * (2.0 * math.pi / 3.0) + _det_rand(seed * 17 + r_idx) * 0.7
            rx = cx + math.cos(ang) * base_r * 1.65
            rd = cd + math.sin(ang) * base_r * 1.45
            self.cyl(BARK, rx, rd, base_r * 0.58, -0.03, height * 0.14, seg=6,
                     tip_dx=(cx - rx) * 0.85, tip_dd=(cd - rd) * 0.85, tip_radius=base_r * 0.40)

        # 2. 三段微弯树皮主干
        self.cyl(BARK, cx, cd, base_r * 1.25, -0.02, h1, seg=7,
                 tip_dx=mid_x - cx, tip_dd=0.04, tip_radius=base_r * 0.82)
        self.cyl(BARK, mid_x, cd + 0.04, base_r * 0.82, h1 - 0.04, h2, seg=7,
                 tip_dx=top_x - mid_x, tip_dd=-0.03, tip_radius=base_r * 0.48)
        self.cyl(BARK, top_x, cd + 0.01, base_r * 0.48, h2 - 0.04, height * 0.98, seg=6,
                 tip_dx=lean * 0.32, tip_dd=0.02, tip_radius=0.028)

        # 3. 错落斜伸主枝 + 宽扁多层苍松针叶云团（彻底取代孤立小尖锥！）
        tiers = [
            (-1, 0.46, 0.36, 0.28, 0.52, 0.36, 0.32),
            ( 1, 0.58, 0.34, 0.24, 0.56, 0.38, 0.34),
            (-1, 0.72, 0.28, 0.20, 0.48, 0.34, 0.30),
        ]
        for ti, (side, h_frac, reach, rise, pad_rx, pad_rd, pad_h) in enumerate(tiers):
            s_dir = side if (seed % 2 == 0) else -side
            bx0 = cx + lean * h_frac
            by0 = height * h_frac
            span = s_dir * height * reach * (0.88 + 0.24 * _det_rand(seed * 31 + ti))
            bd_off = (0.14 if ti % 2 == 0 else -0.14)
            # 粗枝干
            self.cyl(BARK, bx0, cd, base_r * 0.42, by0, by0 + height * rise * 0.65, seg=6,
                     tip_dx=span * 0.85, tip_dd=bd_off, tip_radius=0.028)
            # 宽扁松针冠簇（下平宽、上微拱、多层叠加）
            px = bx0 + span * 0.82
            pd = cd + bd_off
            py = by0 + height * rise * 0.52
            w_scale = height / 2.6
            rx = pad_rx * w_scale
            rd = pad_rd * w_scale
            ph = pad_h * w_scale
            rings = [
                (py, rx * 0.78, rd * 0.74),
                (py + ph * 0.38, rx * 1.06, rd * 1.02),
                (py + ph, rx * 0.22, rd * 0.22),
            ]
            self.lathe(PINE, px, pd, rings, seg=6, seed=seed * 53 + ti * 19,
                       tilt_x=s_dir * 0.12, shape="pine_canopy")

        # 4. 树顶蓬松主冠
        w_scale = height / 2.6
        crown_x = top_x + lean * 0.26
        crown_y = height * 0.84
        rx_top = 0.66 * w_scale
        rd_top = 0.48 * w_scale
        h_top = 0.52 * w_scale
        self.lathe(PINE, crown_x, cd, [
            (crown_y, rx_top * 0.74, rd_top * 0.72),
            (crown_y + h_top * 0.36, rx_top * 1.08, rd_top * 1.02),
            (crown_y + h_top, rx_top * 0.20, rd_top * 0.20),
        ], seg=6, seed=seed * 71 + 5, tilt_x=lean * 0.12, shape="pine_crown")


# ==================================================================== 1. Outside (城墙外 · 拱与红布)

def anchors_outside(b: RoomBatch):
    """城外：下层贯通通路 + 水门前岸/水道槽 + 架高台面（前缘 10cm 矮石车档、后缘木护栏，0% 遮挡）+ 缩退弧券低拱。"""
    # 1. 下层地面（分区不重叠、顶齐 y=0.0 零 Z-fighting：可走土石通道 TRAIL + 近/远岸泥土 EARTH）
    # 左侧地坪 0..2.76
    b.box(EARTH, 0.0, 2.76, -1.42, -0.58, -0.10, 0.0)
    b.box(TRAIL, 0.0, 2.76, -0.58, 0.92, -0.10, 0.0)
    b.box(EARTH, 0.0, 2.76, 0.92, 2.40, -0.10, 0.0)
    # 拱下地坪 2.76..3.64（depth >= -0.58，前侧让位给水道槽）
    b.box(TRAIL, 2.76, 3.64, -0.58, 0.92, -0.10, 0.0)
    b.box(EARTH, 2.76, 3.64, 0.92, 2.40, -0.10, 0.0)
    # 右侧地坪 3.64..12.40
    b.box(EARTH, 3.64, 12.40, -1.42, -0.58, -0.10, 0.0)
    b.box(TRAIL, 3.64, 12.40, -0.58, 0.92, -0.10, 0.0)
    b.box(EARTH, 3.64, 12.40, 0.92, 2.40, -0.10, 0.0)

    # 2. 护城河前岸与水门水道槽（独立冷月夜水 M_xm3d_water，顶面严格在 y=-0.06 满足探针）
    b.box(DARK_STONE, 0.0, 12.40, -2.40, -1.42, -0.22, -0.14)
    b.box(WATER,      0.0, 12.40, -2.40, -1.42, -0.14, -0.06)
    b.box(DARK_STONE, 2.76, 3.64, -1.42, -0.58, -0.22, -0.14)
    b.box(WATER,      2.76, 3.64, -1.42, -0.58, -0.14, -0.06)
    # 水岸倒角青石堤沿（低矮不遮挡）
    b.bevel_box(STONE, 0.0, 2.74, -1.48, -1.40, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 3.66, 12.40, -1.48, -1.40, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 2.68, 2.76, -1.48, -0.56, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 3.64, 3.72, -1.48, -0.56, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 2.76, 3.64, -0.62, -0.56, -0.10, 0.028, bevel=0.012)

    # 3. 左端街口墙（前低后高阶梯退台，消除近侧大斜切遮挡）
    b.taper_box(STONE, 0.0, 0.40, -1.42, -0.45, 0.0, 0.96, y1_front=0.38, y1_back=0.96)
    b.bevel_box(STONE, 0.0, 0.40, -0.45, 1.15, 0.0, 0.96, bevel=0.025)

    # 4. 左侧 5 级上台石阶（56–128，严格对齐 rooms.ts steps=5）
    seg = (1.28 - 0.56) / 6.0
    for i in range(1, 6):
        x0 = 0.56 + i * seg
        x1 = 0.56 + (i + 1) * seg if i < 5 else 1.28
        b.bevel_box(STONE, x0, x1, -0.75, 0.75, 0.0, 0.96 * i / 5.0, bevel=0.016)

    # 5. 上层台面 128–512（顶板 0.84–0.96，支柱退在后侧 depth 1.19–1.35）
    b.bevel_box(STONE, 1.28, 5.12, -0.60, 1.55, 0.84, 0.96, bevel=0.02)
    for px in (1.36, 2.10, 2.86, 3.62, 4.38, 4.96):
        b.box(DARK_STONE, px, px + 0.16, 1.19, 1.35, 0.0, 0.84)
        # 柱础石墩
        b.bevel_box(STONE, px - 0.03, px + 0.19, 1.16, 1.38, 0.0, 0.10, bevel=0.02)

    # 【方案 A 核心改造】前缘拆除 47cm 挡视野高木栅 -> 改为 9.5cm 明代石砌车档矮坎 + 两端矮石墩（0% 遮挡小满与红布车！）
    for cx0, cx1 in ((1.42, 2.26), (2.32, 3.16), (3.22, 4.06), (4.12, 4.96)):
        b.taper_box(STONE, cx0, cx1, -0.62, -0.55, 0.96, 1.055,
                    inset_x0=0.015, inset_x1=0.015, inset_d0=0.022, inset_d1=0.012)
    # 车档嵌铁系绳环扣
    for ix in (1.84, 2.74, 3.64, 4.54):
        b.box(METAL, ix - 0.03, ix + 0.03, -0.625, -0.58, 0.985, 1.035)
    # 台面最左/最右两端矮石望柱（避开板车与拉车区 x=2.8..4.6）
    for bx0, bx1 in ((1.28, 1.38), (5.00, 5.10)):
        b.bevel_box(DARK_STONE, bx0, bx1, -0.63, -0.54, 0.96, 1.17, bevel=0.018)
        b.bevel_box(STONE, bx0 - 0.01, bx1 + 0.01, -0.64, -0.53, 1.17, 1.20, bevel=0.01)

    # 将高通透木护栏移至台面【后缘】depth=1.18..1.24（完全在主角身后，保留明代栈台韵味且零遮挡）
    for rx in (1.36, 2.12, 2.88, 3.64, 4.40, 5.02):
        b.box(DARK_WOOD, rx, rx + 0.065, 1.18, 1.24, 0.96, 1.44)
    b.bevel_box(WOOD, 1.30, 5.10, 1.17, 1.25, 1.39, 1.45, bevel=0.012)
    b.box(DARK_WOOD, 1.32, 5.08, 1.19, 1.23, 1.17, 1.21)

    # 上层板车轨道辙槽与空窝（x=4.32）暗铁限位块（视觉直观指引拉车落点）
    b.box(DARK_WOOD, 2.62, 4.66, -0.18, -0.13, 0.96, 0.972)
    b.box(DARK_WOOD, 2.62, 4.66,  0.13,  0.18, 0.96, 0.972)
    b.bevel_box(METAL, 4.10, 4.17, -0.22, 0.22, 0.96, 1.005, bevel=0.012)
    b.bevel_box(METAL, 4.47, 4.54, -0.22, 0.22, 0.96, 1.005, bevel=0.012)

    # 6. 下层低拱 280–360（前唇后缩至 depth=-0.34，大幅暴露铁栓与蹲姿小满，同时保真 (320, -32) {0,44,56} 探针）
    b.box(DARK_STONE, 2.80, 2.92, 0.55, 1.15, 0.0, 0.84)
    b.box(DARK_STONE, 3.48, 3.60, 0.55, 1.15, 0.0, 0.84)
    # 拱顶核心平板（x=2.80..3.60, d=-0.34..1.15, y=0.44..0.56）
    b.box(STONE, 2.80, 3.60, -0.34, 1.15, 0.44, 0.56)
    # 前口修饰弧形券眉与拱心石（位于 d=-0.39..-0.345，避开 d=-0.32 采样点；底沿不低于 0.42 零遮挡蹲姿小满头顶）
    b.arch_ring(DARK_STONE, 2.76, 3.64, -0.39, -0.345, 0.42, 0.47, 0.58, segs=6)
    b.bevel_box(STONE, 3.14, 3.26, -0.40, -0.345, 0.48, 0.60, bevel=0.014)  # 拱心石

    # 7. 台面右端城墙 512–600（前缘从 depth=-1.42 回缩至 -0.58 与台面齐平，告别悬空黑铡刀！）
    b.bevel_box(STONE, 5.12, 6.00, -0.58, 1.20, 0.96, 2.28, bevel=0.03)
    b.bevel_box(DARK_STONE, 5.09, 6.03, -0.61, 1.23, 0.94, 1.04, bevel=0.02)  # 腰线挑檐
    b.bevel_box(DARK_STONE, 5.09, 6.03, -0.61, 1.23, 2.26, 2.35, bevel=0.02)  # 墙顶压砖
    for md in (-0.48, 0.08, 0.64):
        b.bevel_box(STONE, 5.18, 5.94, md, md + 0.38, 2.35, 2.64, bevel=0.02)
    # 城墙下方后侧砖墩支撑（位于可走带之外 depth=0.95..1.28，消除悬空失重感）
    b.box(DARK_STONE, 5.14, 5.98, 0.95, 1.28, 0.0, 0.96)
    b.arch_ring(DARK_STONE, 5.12, 6.00, -0.58, 0.95, 0.80, 0.96, 1.02, segs=4)

    # 8. 右段墙根石阶 700–820 & 平台 820–940（顶高 0.64，近侧做倒角阶梯收边）
    for x0, x1, h in [(7.30, 7.60, 0.64 / 3), (7.60, 7.90, 0.64 * 2 / 3), (7.90, 8.20, 0.64)]:
        b.bevel_box(STONE, x0, x1, -0.75, 0.75, 0.0, h, bevel=0.018)
    b.bevel_box(STONE, 8.20, 9.40, -1.06, 1.30, 0.0, 0.64, bevel=0.028)
    # 平台前坡脚台阶收边（避免厚黑垂直面直撞屏底）
    b.taper_box(DARK_STONE, 8.20, 9.40, -1.26, -1.04, 0.0, 0.28,
                inset_x0=0.04, inset_x1=0.04, y1_front=0.08, y1_back=0.28)

    # 9. 右尽头端墙 1200–1240（前低后高退台）
    b.taper_box(DARK_STONE, 12.00, 12.40, -1.42, -0.42, 0.0, 1.40, y1_front=0.42, y1_back=1.40)
    b.bevel_box(DARK_STONE, 12.00, 12.40, -0.42, 1.15, 0.0, 1.40, bevel=0.025)


def outside_backdrop(b: RoomBatch):
    """水门之后的巡墙道与远垛，加挑檐层次和系缆桩。"""
    for left, right, top in ((0.0, 4.75, 2.12), (6.35, 9.70, 1.72), (10.25, 12.40, 1.48)):
        b.box(STONE, left, right, 1.70, 2.08, 0.0, top)
        b.box(DARK_STONE, left, right, 1.66, 2.10, 0.0, 0.26)  # 墙脚基座
        b.bevel_box(DARK_STONE, left - 0.02, right + 0.02, 1.63, 2.13, top, top + 0.10, bevel=0.02)
        x = left + 0.14
        while x + 0.43 < right:
            b.bevel_box(STONE, x, x + 0.43, 1.70, 1.97, top + 0.10, top + 0.42, bevel=0.02)
            x += 0.82
    # 河岸旧系缆桩（退在路后）
    for x in (6.23, 9.84, 10.31):
        b.cyl(WOOD, x, 1.02, 0.075, 0.0, 0.48)
        b.cyl(DARK_WOOD, x, 1.02, 0.095, 0.41, 0.46)
    # 远侧点缀两株耐寒城根矮松（丰富剪影）
    b.pine_tree(10.00, 2.55, 2.15, lean=-0.12, seed=41)
    b.pine_tree(11.85, 2.45, 2.35, lean=0.14, seed=42)
    # 出口远景地标（x>12.50，远离碰撞探针）：城外空村灰瓦斜檐与粉墙矮院，预告下一段「空村」去处
    b.box(DARK_STONE, 12.55, 14.55, 1.85, 2.95, 0.0, 0.30)
    b.box(PLASTER,    12.60, 14.50, 1.90, 2.90, 0.30, 1.68)
    b.taper_box(DARK_STONE, 12.42, 14.68, 1.72, 3.08, 1.66, 2.36, inset_d0=0.48, inset_d1=0.48)
    b.box(DARK_WOOD,  13.15, 13.78, 1.86, 1.92, 0.30, 1.24)  # 虚掩木门轮廓
    b.box(WOOD,       13.08, 13.85, 1.83, 1.92, 1.24, 1.32)  # 门额横梁
    b.bevel_box(PLASTER, 12.46, 13.05, 1.48, 1.72, 0.0, 0.88, bevel=0.02)  # 村口残垣矮墙


# ==================================================================== 2. Village (空村 · 桌下与拾荒者)

def anchors_village(b: RoomBatch):
    """空村：真实裁口显露软土区 + 亮青砖硬地 + 嵌墙石拱暗渠 + 镂空木栅豁口 + 退台残垣。"""
    # 1. 院坪地面（按软土 2.72..3.04 与硬砖 6.08..7.20 严格分区，零重叠、零 Z-fighting！）
    # 软土左侧 0..2.72
    b.box(EARTH, 0.0, 2.72, -1.36, -0.62, -0.10, 0.0)
    b.box(TRAIL, 0.0, 2.72, -0.62,  0.72, -0.10, 0.0)
    b.box(EARTH, 0.0, 2.72,  0.72,  2.00, -0.10, 0.0)
    # 软土段 2.72..3.04（真翻松深褐软土区，明确可见无声落点！）
    b.box(EARTH,     2.72, 3.04, -1.36, -0.55, -0.10, 0.0)
    b.box(SOFT_SOIL, 2.72, 3.04, -0.55,  0.55, -0.10, 0.0)
    b.box(EARTH,     2.72, 3.04,  0.55,  2.00, -0.10, 0.0)
    # 软土周边微凸松土小埂（自然标记软土范围，高度仅 2.5cm 零遮挡）
    for sx, sd, sr in ((2.78, -0.46, 0.09), (2.98, 0.42, 0.10), (2.82, 0.36, 0.08), (2.96, -0.38, 0.08)):
        b.boulder(SOFT_SOIL, sx, sd, -0.01, sr, sr * 0.85, 0.032, seed=int(sx * 100 + sd * 50), seg=6)
    # 软土右侧至硬砖 3.04..6.08
    b.box(EARTH, 3.04, 6.08, -1.36, -0.62, -0.10, 0.0)
    b.box(TRAIL, 3.04, 6.08, -0.62,  0.72, -0.10, 0.0)
    b.box(EARTH, 3.04, 6.08,  0.72,  2.00, -0.10, 0.0)
    # 硬砖区下方及外沿 6.08..7.20
    b.box(EARTH, 6.08, 7.20, -1.36, -0.90, -0.10, 0.0)
    b.box(EARTH, 6.08, 7.20, -0.90,  0.90, -0.10, 0.0)
    b.box(EARTH, 6.08, 7.20,  0.90,  2.00, -0.10, 0.0)
    # 明亮青灰硬砖地 6.08..7.20（清晰对比周围泥坪，提示投瓶脆响！）
    b.bevel_box(STONE, 6.08, 7.20, -0.90, 0.90, 0.0, 0.024, bevel=0.012)

    # 前院石路沿与院外低巷
    b.bevel_box(DARK_STONE, 0.0, 7.20, -1.43, -1.35, -0.10, 0.04, bevel=0.014)
    b.box(EARTH, 0.0, 7.20, -2.10, -1.43, -0.14, -0.05)

    # 2. 核心木桌 3.04..4.16（桌下净高 0.44，顶 0.50，对齐 (360, 0) {0,44,50} 探针）
    b.bevel_box(WOOD, 3.04, 4.16, -0.42, 0.42, 0.44, 0.50, bevel=0.012)
    for lx in (3.10, 4.02):
        for ld in (-0.34, 0.26):
            b.box(DARK_WOOD, lx, lx + 0.08, ld, ld + 0.08, 0.0, 0.44)
    # 桌底侧枨（仅在左右短边，不挡桌前窥视视线）
    b.box(DARK_WOOD, 3.12, 3.18, -0.26, 0.26, 0.36, 0.43)
    b.box(DARK_WOOD, 4.02, 4.08, -0.26, 0.26, 0.36, 0.43)

    # 3. 左侧瓶架（0.96..1.28, top=0.52，对齐 (108..117, -5..5) {52} 探针）
    b.box(DARK_WOOD, 0.98, 1.26, -0.42, 0.42, 0.0, 0.48)
    b.bevel_box(WOOD, 0.96, 1.28, -0.44, 0.44, 0.48, 0.52, bevel=0.01)
    # 瓶架横档与格架细节
    b.box(WOOD, 0.95, 1.29, -0.43, 0.43, 0.24, 0.27)

    # 4. 铁盆底座圆盘（实体铁盆由运行时 basin.glb 渲染，保留低矮石垫基座）
    b.cyl(METAL, 5.48, 0.18, 0.19, 0.0, 0.10, 10)

    # 5. 后院实体青砖抹灰墙（在暗渠 5.56..6.44 下方真实开口，上方砖墙承托，让暗渠与院墙浑然一体！）
    # 墙段 A: 0..3.40
    b.box(PLASTER,    0.0, 3.40, 1.05, 1.35, 0.28, 2.20)
    b.box(DARK_STONE, 0.0, 3.40, 1.03, 1.37, 0.0,  0.28)
    # 墙段 B: 4.40..5.56（暗渠左侧）
    b.box(PLASTER,    4.40, 5.56, 1.05, 1.35, 0.28, 2.20)
    b.box(DARK_STONE, 4.40, 5.56, 1.03, 1.37, 0.0,  0.28)
    # 墙段 C: 暗渠上方墙体 5.56..6.44（y=0.56..2.20，使暗渠真实嵌于墙根而非独立蓝箱子！）
    b.box(PLASTER,    5.56, 6.44, 1.05, 1.35, 0.56, 2.20)

    # 后院两处豁口（3.4..4.4、6.4..7.0）：残砖矮墙 + 透景稀疏明式木栅（透出远山夜色）
    for a, c in ((3.40, 4.40), (6.44, 7.00)):
        b.bevel_box(DARK_STONE, a, c, 1.05, 1.28, 0.0, 0.48, bevel=0.02)
        b.box(WOOD, a, c, 1.12, 1.18, 0.94, 0.99)   # 木栅横梁
        px = a + 0.08
        while px + 0.05 < c:
            b.box(DARK_WOOD, px, px + 0.05, 1.12, 1.18, 0.48, 1.04)
            px += 0.18

    # 左右封墙（近侧做阶梯残垣退台，告别压迫感大斜面）
    b.taper_box(PLASTER, 0.0, 0.30, -1.35, -0.35, 0.0, 2.20, y1_front=0.68, y1_back=1.85)
    b.box(PLASTER, 0.0, 0.30, -0.35, 1.35, 0.0, 2.20)
    b.taper_box(PLASTER, 7.00, 7.20, -1.35, -0.35, 0.0, 2.20, y1_front=0.68, y1_back=1.85)
    b.box(PLASTER, 7.00, 7.20, -0.35, 1.35, 0.0, 2.20)
    b.box(DARK_WOOD, 6.40, 7.20, 1.00, 1.40, 1.20, 1.36)

    # 6. 嵌墙式排水暗渠口 560–640（向后伸入墙体至 depth=1.35，弧券门额 + 残铁栅，对齐 (600, 36) {0,44,56}）
    b.box(DARK_STONE, 5.56, 5.64, 0.30, 1.35, 0.0, 0.56)        # 左石壁
    b.box(DARK_STONE, 6.36, 6.44, 0.30, 1.35, 0.0, 0.56)        # 右石壁
    b.box(STONE,      5.56, 6.44, 0.30, 1.35, 0.44, 0.56)       # 矮楣平板（净高 0.44）
    b.arch_ring(DARK_STONE, 5.54, 6.46, 0.26, 0.33, 0.34, 0.45, 0.59, segs=6)  # 拱券门环
    b.box(WATER,      5.64, 6.36, 0.30, 1.28, -0.06, -0.01)     # 渠底浅暗水流
    b.box(VOID,       5.64, 6.36, 1.24, 1.35, 0.0, 0.44)        # 深洞背影
    # 渠口顶部残断铁栅齿（一眼识别排水暗渠）
    b.box(METAL, 5.60, 6.40, 0.28, 0.32, 0.48, 0.53)
    for gx in (5.74, 5.92, 6.10, 6.26):
        b.box(METAL, gx, gx + 0.025, 0.28, 0.31, 0.39, 0.49)


def village_backdrop(b: RoomBatch):
    """空村后景：斜坡明代灰瓦压顶、雕框木窗、错位木晾架（避开桌腿重叠）与院外夜松。"""
    for left, right in ((0.06, 3.42), (4.38, 6.46)):
        # 坡顶瓦檐
        b.taper_box(DARK_STONE, left, right, 0.95, 1.44, 2.18, 2.34,
                    inset_d0=0.20, inset_d1=0.20)
    # 闭合双扇木窗（带外凸石窗台与雕框）
    for cx in (1.72, 5.02):
        b.bevel_box(STONE, cx - 0.40, cx + 0.40, 0.94, 1.06, 0.96, 1.03, bevel=0.015)  # 窗台
        b.box(DARK_WOOD, cx - 0.36, cx + 0.36, 0.97, 1.05, 1.03, 1.68)
        for side in (-1, 1):
            x = cx + side * 0.16
            b.box(WOOD, x - 0.14, x + 0.14, 0.94, 0.98, 1.06, 1.64)
            for y in (1.14, 1.52):
                b.box(DARK_WOOD, x - 0.12, x + 0.12, 0.925, 0.95, y, y + 0.035)
    # 晾架左移至 1.85..2.58（与 3.10 桌腿完全错开，剪影清爽）
    for x in (1.88, 2.54):
        b.cyl(DARK_WOOD, x, 0.82, 0.038, 0.0, 0.96)
    b.box(WOOD, 1.82, 2.60, 0.79, 0.85, 0.89, 0.95)
    # 院墙外两棵剪影老松（透过墙豁口可见，烘托空村荒凉纵深）
    b.pine_tree(3.92, 2.40, 2.75, lean=-0.16, seed=51)
    b.pine_tree(6.72, 2.55, 2.55, lean=0.14, seed=52)
    # 暗渠口外远景地标（depth>1.65，零遮挡暗渠探针）：密林松干、盘根与苔岩，预告钻出暗渠即入「北塔森林」
    b.pine_tree(5.48, 2.42, 2.90, lean=-0.10, seed=53)
    b.pine_tree(6.18, 3.02, 3.25, lean=0.12, seed=54)
    b.pine_tree(7.35, 2.38, 2.70, lean=0.18, seed=55)
    b.boulder(MOSS_ROCK, 5.82, 1.85, -0.04, 0.32, 0.24, 0.24, seed=56, seg=6)
    b.boulder(MOSS_ROCK, 6.62, 1.92, -0.04, 0.36, 0.26, 0.28, seed=57, seg=6)
    b.cyl(BARK, 6.42, 1.82, 0.11, -0.02, 0.52, seg=6, tip_dx=0.38, tip_dd=0.25, tip_radius=0.06)


# ==================================================================== 3. Forest (北塔森林 · 野外全面重塑)

def anchors_forest(b: RoomBatch):
    """北塔森林：浅褐踩实林径 + 苍松盘根拱洞 + 阶梯苔岩矮台 + 贯通水系旧渠/溪湾 + 敞开远塔观景窗。"""
    # 1. 林地三段地面：清晰拆分【中央踩实土径 TRAIL】与【两侧深苔林地 EARTH】，零重叠、顶齐 y=0.0！
    for x0, x1 in ((0.0, 7.00), (7.90, 11.50), (12.60, 16.00)):
        b.box(EARTH, x0, x1, -2.20, -0.52, -0.12, 0.0)
        b.box(TRAIL, x0, x1, -0.52,  0.48, -0.12, 0.0)
        b.box(EARTH, x0, x1,  0.48,  2.20, -0.12, 0.0)

    # 沿林径零星点缀贴地踏脚青石板（避开所有精确采样点，高度仅 1.2cm 零遮挡）
    for sx, sd, sw, sdp in (
        (1.45, -0.05, 0.28, 0.22), (2.05, 0.14, 0.24, 0.20), (4.25, -0.10, 0.30, 0.24),
        (4.82,  0.12, 0.26, 0.20), (8.40, -0.04, 0.28, 0.22), (9.15,  0.10, 0.26, 0.22),
        (13.10, -0.06, 0.32, 0.24), (13.78, 0.08, 0.30, 0.24), (14.42, -0.02, 0.34, 0.26),
    ):
        b.bevel_box(MOSS_ROCK, sx - sw * 0.5, sx + sw * 0.5, sd - sdp * 0.5, sd + sdp * 0.5,
                    -0.02, 0.012, bevel=0.008)

    # 近侧自然林缘界标（移除笔直铁轨木条 -> 改为错落低矮苔石与半朽残桩，全部 <= 11cm 零遮挡！）
    fg_rocks = [
        (0.65, -1.52, 0.26, 0.16, 0.09), (1.85, -1.56, 0.22, 0.14, 0.08),
        (3.15, -1.50, 0.30, 0.15, 0.10), (4.65, -1.55, 0.25, 0.14, 0.085),
        (6.20, -1.52, 0.28, 0.16, 0.095), (8.55, -1.54, 0.26, 0.15, 0.09),
        (10.10, -1.52, 0.32, 0.16, 0.10), (13.25, -1.52, 0.28, 0.15, 0.095),
        (14.70, -1.55, 0.30, 0.16, 0.10),
    ]
    for ri, (rx, rd, rw, rdp, rh) in enumerate(fg_rocks):
        b.boulder(MOSS_ROCK if ri % 2 == 0 else BARK, rx, rd, -0.03, rw, rdp, rh, seed=90 + ri * 11, seg=6)

    # 2. 树根窄洞 3.00..3.80（彻底重塑为古松盘根拱门，前唇回缩至 depth=-0.18，遮挡从 42% 降至 < 4%！）
    #    严格保持 (340, 0) 采样命中 {0, 44, 54}
    b.box(BARK, 3.02, 3.78, -0.18, 0.72, 0.44, 0.54)  # 核心洞顶梁（净高 0.44、顶 0.54）
    # 弧形树根前拱券（位于 d=-0.24..-0.185，避开 d=0 采样线，塑造鲜明盘根拱门轮廓）
    b.arch_ring(BARK, 2.84, 3.96, -0.24, -0.185, 0.24, 0.45, 0.57, segs=6)
    # 左右粗壮外展盘根腿（斜插入土，告别光溜直圆柱）
    b.cyl(BARK, 2.82, 0.56, 0.19, -0.04, 0.48, seg=7, tip_dx=0.18, tip_dd=-0.04, tip_radius=0.13)
    b.cyl(BARK, 3.98, 0.56, 0.19, -0.04, 0.48, seg=7, tip_dx=-0.18, tip_dd=-0.04, tip_radius=0.13)
    b.cyl(BARK, 2.68, 0.20, 0.12, -0.04, 0.36, seg=6, tip_dx=0.26, tip_dd=0.22, tip_radius=0.07)
    b.cyl(BARK, 4.12, 0.20, 0.12, -0.04, 0.36, seg=6, tip_dx=-0.26, tip_dd=0.22, tip_radius=0.07)
    # 洞顶左右苔石土包与古树母干（避开正中 x=3.40, d=0 处 0.54 探针，母干立在后侧 d=1.08）
    b.boulder(EARTH, 3.05, 0.42, 0.48, 0.28, 0.34, 0.18, seed=101, seg=7)
    b.boulder(EARTH, 3.75, 0.44, 0.48, 0.28, 0.34, 0.19, seed=102, seg=7)
    b.boulder(PINE,  3.12, 0.52, 0.58, 0.22, 0.24, 0.14, seed=103, seg=7)
    b.boulder(PINE,  3.68, 0.54, 0.58, 0.20, 0.22, 0.13, seed=104, seg=7)
    b.pine_tree(3.40, 1.12, 2.95, lean=0.12, seed=105)  # 盘根母古松

    # 3. 两处林间矮台（5.20..6.40 土坡台 / 9.80..11.00 苔岩台，用 rock_mound 彻底替代尖锐水泥盒！）
    b.rock_mound(TRAIL, EARTH, 5.20, 6.40, -0.90, 0.90, 0.22, skirt=0.20, seed=201, rocky=False)
    b.rock_mound(MOSS_ROCK, DARK_STONE, 9.80, 11.00, -0.90, 0.90, 0.22, skirt=0.22, seed=202, rocky=True)

    # 4. 旧渠 7.00..7.90（沿全纵深 -2.2..2.2 贯通流动，不再截成方浴缸！顶齐 y=0.0 满足 (745, 0) {0}）
    b.box(DARK_STONE, 7.00, 7.90, -2.20, 2.20, -0.20, -0.10)
    b.box(WATER,      7.00, 7.90, -2.20, 2.20, -0.10,  0.00)
    # 破损明代青石旧渠岸沿（分段参差石块 + 远侧翘起残石板，极易与溪湾区分）
    for bd0, bd1 in ((-1.45, -0.68), (-0.60, 0.22), (0.30, 1.18), (1.28, 2.05)):
        b.bevel_box(STONE, 6.86, 7.01, bd0, bd1, -0.08, 0.065, bevel=0.018)
        b.bevel_box(STONE, 7.89, 8.04, bd0 + 0.06, bd1 + 0.04, -0.08, 0.065, bevel=0.018)
    # 远岸翘角旧石盖板（标志古水渠）
    b.taper_box(STONE, 7.04, 7.46, 0.88, 1.32, 0.0, 0.16, y1_front=0.03, y1_back=0.16)

    # 5. 溪湾 11.50..12.60（沿全纵深 -2.2..2.2 贯通流动，删除浮空金属方片！用自然苔石岸沿与水中灯座）
    b.box(DARK_STONE, 11.50, 12.60, -2.20, 2.20, -0.22, -0.10)
    b.box(WATER,      11.50, 12.60, -2.20, 2.20, -0.10,  0.00)
    # 自然错落溪岸苔石（左右两岸）
    creek_stones = [
        (11.42, -1.25, 0.22, 0.24, 0.10), (11.45, -0.58, 0.20, 0.22, 0.09),
        (11.44,  0.18, 0.22, 0.26, 0.11), (11.40,  0.88, 0.26, 0.28, 0.14),
        (11.42,  1.58, 0.28, 0.30, 0.16),
        (12.66, -1.18, 0.22, 0.24, 0.10), (12.65, -0.45, 0.20, 0.22, 0.095),
        (12.66,  0.28, 0.24, 0.26, 0.11), (12.68,  0.96, 0.26, 0.28, 0.15),
        (12.65,  1.65, 0.30, 0.30, 0.18),
    ]
    for ci, (cx_, cd_, rx, rd, ry) in enumerate(creek_stones):
        b.boulder(MOSS_ROCK, cx_, cd_, -0.08, rx, rd, ry + 0.08, seed=300 + ci * 13, seg=7)

    # 水中石灯座（12.18..12.30, d=0.58..0.92，配底层溪石礁盘与明代六角灯台）
    b.boulder(MOSS_ROCK, 12.24, 0.75, -0.14, 0.22, 0.22, 0.18, seed=350, seg=7)
    b.bevel_box(DARK_STONE, 12.16, 12.32, 0.66, 0.84, 0.02, 0.36, bevel=0.018)
    b.bevel_box(STONE,      12.12, 12.36, 0.62, 0.88, 0.36, 0.45, bevel=0.02)
    b.bevel_box(DARK_STONE, 12.14, 12.34, 0.64, 0.86, 0.45, 0.48, bevel=0.012)

    # 6. 林缘右侧界石（彻底移除原 x=14.5..16.0 的纯黑 M_xm3d_void 巨碑！改为低矮溪岸山岩，敞开远塔视野！）
    b.boulder(MOSS_ROCK, 15.72, -0.35, -0.04, 0.34, 0.42, 0.42, seed=401, seg=7)
    b.boulder(MOSS_ROCK, 15.78,  0.48, -0.04, 0.38, 0.48, 0.56, seed=402, seg=7)
    b.boulder(DARK_STONE, 15.65, 1.15, -0.04, 0.46, 0.52, 0.72, seed=403, seg=7)


def forest_backdrop(b: RoomBatch):
    """双排苍松林带：在旧渠 (7.0..8.1) 与溪岸仰拍北塔窗口 (13.3..15.1) 刻意留出通透景窗！"""
    # 前排中景古松（depth 1.30..1.90；注意 x=13.05 与 x=15.40 恰好作为溪岸拨枝 boughL/boughR 的真实依托树干！）
    mid_pines = (
        (0.45, 1.42, 2.55,  0.14, 11),
        (1.95, 1.72, 2.95, -0.16, 12),
        (4.55, 1.55, 2.72, -0.12, 13),
        (5.95, 1.80, 3.05,  0.12, 14),
        (8.65, 1.48, 2.68,  0.14, 15),
        (10.55, 1.62, 2.92, -0.16, 16),
        (12.74, 1.38, 2.85, -0.14, 17),   # 溪岸左框景苍松（外倾让出宽阔中景窗，承载左侧垂枝）
        (15.66, 1.38, 2.92,  0.14, 18),   # 溪岸右框景苍松（外倾让出宽阔中景窗，13.0..15.4 完整无遮挡望北塔！）
    )
    for x, depth, h, lean, sd in mid_pines:
        b.pine_tree(x, depth, h, lean=lean, seed=sd)

    # 后排高松剪影（depth 2.55..3.15，避开 13.3..15.1 远塔视窗）
    far_pines = (
        (1.18, 2.75, 3.55,  0.15, 21),
        (3.15, 2.90, 3.70, -0.18, 22),
        (5.25, 2.65, 3.40,  0.12, 23),
        (6.62, 2.95, 3.60, -0.14, 24),
        (9.45, 2.80, 3.45,  0.16, 25),
        (11.20, 2.95, 3.30, -0.15, 26),
        (12.30, 2.85, 3.10, -0.12, 27),
        (16.05, 2.60, 3.45, -0.14, 28),
    )
    for x, depth, h, lean, sd in far_pines:
        b.pine_tree(x, depth, h, lean=lean, seed=sd)

    # 后排林间错落苔石与倒木桩（丰富自然地貌细节）
    for bx, bd, brx, brd, bry, sd in (
        (0.95, 1.25, 0.34, 0.24, 0.26, 61),
        (4.80, 1.28, 0.38, 0.26, 0.30, 62),
        (8.95, 1.22, 0.36, 0.25, 0.28, 63),
        (13.65, 1.85, 0.42, 0.28, 0.24, 64),
        (14.65, 1.92, 0.38, 0.26, 0.22, 65),
    ):
        b.boulder(MOSS_ROCK, bx, bd, -0.04, brx, brd, bry, seed=sd, seg=7)
    # 森林出口远景地标（x>16.02，保持 13.0..15.4 远塔视窗完全敞开）：上山石阶与路旁旧石灯座，通向北塔门廊
    for si in range(5):
        sx0 = 16.06 + si * 0.32
        sx1 = sx0 + 0.34
        sh = 0.16 * (si + 1)
        b.bevel_box(STONE if si % 2 == 0 else DARK_STONE, sx0, sx1, 0.35 + si * 0.14, 1.35 + si * 0.14, 0.0, sh, bevel=0.018)
    b.bevel_box(DARK_STONE, 16.22, 16.44, 1.48, 1.70, 0.0, 0.68, bevel=0.018)
    b.bevel_box(STONE,      16.16, 16.50, 1.42, 1.76, 0.68, 0.84, bevel=0.02)
    b.taper_box(DARK_STONE, 16.12, 16.54, 1.38, 1.80, 0.84, 1.02, inset_x0=0.14, inset_x1=0.14, inset_d0=0.14, inset_d1=0.14)


# ==================================================================== 4. Tower (北塔 · 门廊与值夜室)

def anchors_tower(b: RoomBatch):
    """北塔：精修门廊檐楣（回缩至 depth=-0.22 消除悬空大灰块）+ 塔身石雕细节 + 开孔西窗。"""
    # 1. 门廊石坪与值夜室暖木地板同齐 y=0.0（零 Z-fighting）
    b.box(STONE,     0.0,  4.72, -1.16, 1.90, -0.10, 0.0)
    b.box(DARK_WOOD, 4.72, 7.00, -1.16, 1.20, -0.10, 0.0)
    b.box(STONE,     4.72, 7.00,  1.20, 1.90, -0.10, 0.0)
    b.box(STONE,     7.00, 7.20, -1.16, 1.90, -0.10, 0.0)
    b.bevel_box(DARK_STONE, 0.0, 7.20, -1.24, -1.16, -0.14, 0.028, bevel=0.012)
    b.box(DARK_STONE, 0.0, 7.20, -1.90, -1.24, -0.18, -0.08)

    # 2. 塔身左厚墙 1.80..4.00（增加条石基座、腰线、壁龛细节，告别单调大灰块）
    b.box(DARK_STONE, 1.80, 4.00, 0.22, 1.25, 0.0, 2.25)
    b.bevel_box(STONE, 1.76, 4.02, 0.16, 1.28, 0.0, 0.26, bevel=0.025)          # 条石基座
    b.bevel_box(STONE, 1.76, 4.02, 0.17, 1.27, 1.12, 1.20, bevel=0.02)          # 水平腰线石带
    b.bevel_box(STONE, 1.76, 4.02, 0.16, 1.28, 2.16, 2.28, bevel=0.025)         # 顶部挑檐
    # 塔壁箭窗/石龛装饰（x=2.70..3.10）
    b.box(VOID,  2.74, 3.06, 0.20, 0.25, 0.62, 1.02)
    b.bevel_box(STONE, 2.66, 3.14, 0.17, 0.25, 0.56, 0.63, bevel=0.015)
    b.bevel_box(STONE, 2.66, 3.14, 0.17, 0.25, 1.01, 1.09, bevel=0.015)

    # 3. 门廊顶石楣与明代挑檐（前缘从 -0.55 回缩至 -0.24，配斜檐与斗拱托木，消除浮空灰砖感！）
    b.bevel_box(STONE, 4.00, 4.90, -0.24, 1.25, 1.16, 1.38, bevel=0.022)
    b.taper_box(DARK_STONE, 3.96, 4.94, -0.28, 1.28, 1.38, 1.48, inset_d0=0.14, inset_d1=0.06)
    b.box(DARK_WOOD, 4.28, 4.72, -0.22, 0.56, 1.10, 1.16)
    # 门廊斗拱托木
    for tx in (4.06, 4.78):
        b.box(WOOD, tx, tx + 0.08, -0.20, 0.42, 1.04, 1.16)

    # 4. 实体 3D 门框、贯通前缘的加长青石门槛与前缘矮石门墩（与 1.60m 双折厚木塔门严丝合缝，消除门边绕行视觉缝隙）
    b.box(DARK_STONE, 4.30, 4.70, 0.46, 1.25, 0.0, 2.15)
    b.box(DARK_WOOD,  4.34, 4.66, 0.40, 0.48, 0.0, 1.14)
    b.bevel_box(STONE, 4.32, 4.68, -1.16, 0.44, 0.0, 0.025, bevel=0.008)
    b.bevel_box(DARK_STONE, 4.32, 4.68, -1.24, -1.14, 0.0, 0.14, bevel=0.015)

    # 5. 塔身右墙（前缘略收至 -0.68，让西窗视线更开阔）
    b.box(DARK_STONE, 7.00, 7.20, -0.68, 1.55, 0.0, 2.25)

    # 6. 值夜室背墙与实体开孔西窗（x=6.45..6.95, y=0.92..1.72）
    b.box(DARK_STONE, 4.90, 6.45, 1.20, 1.55, 0.0,  2.10)
    b.box(DARK_STONE, 6.45, 7.00, 1.20, 1.55, 0.0,  0.92)
    b.box(DARK_STONE, 6.45, 7.00, 1.20, 1.55, 1.72, 2.10)

    # 7. 值夜桌（collider 高 32，严格保留 5.60..6.50, d=-0.42..0.42, y=0.27..0.32 满足 (605,0) {27,32}）
    b.bevel_box(WOOD, 5.60, 6.50, -0.42, 0.42, 0.27, 0.32, bevel=0.01)
    for lx in (5.66, 6.34):
        for ld in (-0.32, 0.24):
            b.box(DARK_WOOD, lx, lx + 0.08, ld, ld + 0.08, 0.0, 0.27)
    b.box(DARK_WOOD, 5.74, 6.34,  0.24,  0.30, 0.18, 0.27)
    b.box(DARK_WOOD, 5.74, 6.34, -0.30, -0.24, 0.18, 0.27)

    # 8. 西窗宽木窗台 + 镂空明式窗棂
    b.bevel_box(WOOD, 6.40, 7.00, 1.04, 1.58, 0.88, 0.95, bevel=0.012)
    b.box(DARK_WOOD, 6.43, 6.48, 1.46, 1.55, 0.95, 1.74)
    b.box(DARK_WOOD, 6.94, 6.99, 1.46, 1.55, 0.95, 1.74)
    b.box(DARK_WOOD, 6.43, 6.99, 1.46, 1.55, 1.69, 1.74)
    b.box(DARK_WOOD, 6.69, 6.73, 1.48, 1.54, 0.95, 1.70)
    b.box(DARK_WOOD, 6.46, 6.96, 1.48, 1.54, 1.24, 1.27)
    b.box(DARK_WOOD, 6.46, 6.96, 1.48, 1.54, 1.49, 1.52)

    # 9. 后侧石梯
    for i in range(5):
        x0 = 4.95 + i * 0.25
        b.bevel_box(STONE, x0, x0 + 0.25, 1.56, 2.08, 0.0, 0.18 + i * 0.18, bevel=0.014)


def tower_backdrop(b: RoomBatch):
    """望楼门廊梁柱与充实的值夜室木壁架（放上书卷、灯油壶、木匣小件告别空井字架）。"""
    for x in (0.68, 2.68, 4.18, 5.26):
        b.bevel_box(DARK_STONE, x - 0.15, x + 0.15, 0.86, 1.18, 0.0, 0.20, bevel=0.02)
        b.box(DARK_WOOD, x - 0.085, x + 0.085, 0.90, 1.12, 0.20, 2.08)
        b.bevel_box(WOOD, x - 0.18, x + 0.18, 0.87, 1.15, 1.93, 2.08, bevel=0.015)
    b.box(DARK_WOOD, 0.45, 7.12, 0.88, 1.20, 2.08, 2.22)

    # 值夜室内木壁架（x=5.00..6.28）
    for x in (5.02, 5.66, 6.24):
        b.box(DARK_WOOD, x, x + 0.06, 1.12, 1.20, 0.34, 1.82)
    b.bevel_box(WOOD, 4.98, 6.32, 1.02, 1.20, 0.72, 0.77, bevel=0.008)
    b.bevel_box(WOOD, 4.98, 6.32, 1.02, 1.20, 1.14, 1.19, bevel=0.008)
    b.bevel_box(WOOD, 4.98, 6.32, 1.06, 1.20, 1.56, 1.61, bevel=0.008)
    # 架上明代值夜杂物：一摞簿册、油壶、木匣、卷轴（让背景真实可信）
    b.box(PLASTER,   5.12, 5.42, 1.04, 1.18, 0.77, 0.86)   # 叠放旧册
    b.box(DARK_WOOD, 5.14, 5.40, 1.04, 1.18, 0.86, 0.89)
    b.cyl(METAL,     5.54, 1.10, 0.048, 0.77, 0.94, seg=8, tip_radius=0.028)  # 锡油壶
    b.bevel_box(WOOD, 5.76, 6.12, 1.04, 1.18, 0.77, 0.94, bevel=0.01)         # 军需木匣
    b.box(PLASTER,   5.14, 5.38, 1.05, 1.17, 1.19, 1.32)   # 上层卷簿
    b.box(DARK_STONE, 5.46, 5.60, 1.06, 1.17, 1.19, 1.34)  # 粗陶罐
    b.cyl(WOOD,      5.88, 1.11, 0.032, 1.19, 1.42, seg=7) # 竖放签筒
    b.box(PLASTER,   6.00, 6.20, 1.06, 1.18, 1.19, 1.28)   # 备纸


# ==================================================================== 5. Gate (城门风台 24s 真 3D)

def anchors_gate(b: RoomBatch):
    """城门风台：重型城门拱券 + 悬挑木栈道（4 根木桩移至后缘 depth=+0.34，0% 遮挡小满与红布！）。"""
    # 1. 城内石板道与城外石台基础
    b.box(STONE, 0.0,  8.62, -1.60, 1.60, -0.10, 0.0)
    b.box(STONE, 8.62, 12.60, -0.72, 0.52, -0.12, 0.0)
    b.bevel_box(DARK_STONE, 8.58, 8.86, -0.52, 0.52, 0.0, 0.032, bevel=0.01)

    # 城内街垒
    b.bevel_box(DARK_STONE, 5.20, 6.00, -0.30, 0.70, 0.0, 0.44, bevel=0.022)

    # 2. 城门厚砖城台（前缘门楣由 -0.56 回缩至 -0.34 并配石拱/挑檐，不再凌空截断）
    b.box(DARK_STONE, 8.15, 8.78, 0.50, 2.40, 0.0, 2.75)
    b.bevel_box(STONE, 8.12, 8.81, 0.46, 2.44, 2.75, 2.86, bevel=0.02)
    b.bevel_box(STONE, 8.10, 8.84, -0.34, 2.40, 1.58, 2.75, bevel=0.028)
    b.bevel_box(DARK_WOOD, 8.16, 8.76, -0.36, 0.54, 1.50, 1.60, bevel=0.016)  # 门额大木
    # 门洞顶部石券装饰
    b.arch_ring(DARK_STONE, 8.10, 8.84, -0.36, -0.26, 1.44, 1.58, 1.68, segs=4)
    for d0 in (-0.28, 0.28, 0.90, 1.56):
        b.bevel_box(STONE, 8.20, 8.74, d0, d0 + 0.42, 2.86, 3.18, bevel=0.02)

    # 3. 悬挑木栈道 9.20..12.30
    b.box(DARK_WOOD, 9.18, 12.32, -0.68, -0.54, -0.10, -0.01)
    b.box(DARK_WOOD, 9.18, 12.32,  0.16,  0.30, -0.10, -0.01)
    for i in range(13):
        px0 = 9.24 + i * 0.235
        b.bevel_box(WOOD, px0, px0 + 0.195, -0.70, 0.34, -0.015, 0.020, bevel=0.006)
    # 栈道近侧极低 5cm 防滑木档边（完全不遮挡小满脚部）
    b.bevel_box(DARK_WOOD, 9.22, 12.30, -0.70, -0.64, 0.02, 0.068, bevel=0.01)

    # 【零遮挡改造】4 根栈道高木桩全部移至栈道后缘 depth=+0.34（z=-0.34），让小满与迎风红布 0% 遮挡！
    for px in (9.40, 10.35, 11.20, 12.05):
        tall = (px == 10.35)
        b.cyl(DARK_WOOD, px, 0.34, 0.055, -0.68, 0.72 if tall else 0.46)
        b.cyl(WOOD,      px, 0.34, 0.072, 0.66 if tall else 0.40, 0.71 if tall else 0.45)

    # 下沉石阶（d=0.52..1.90）
    for s in range(5):
        sd0 = 0.52 + s * 0.27
        sy1 = -0.06 - s * 0.12
        b.bevel_box(DARK_STONE if s % 2 else STONE, 9.55, 12.10, sd0, sd0 + 0.28, sy1 - 0.14, sy1, bevel=0.014)

    # 护城河冷月夜水（独立 M_xm3d_water）
    b.box(WATER, 8.40, 16.00, -1.80, 4.80, -0.78, -0.64)


def gate_backdrop(b: RoomBatch):
    """城门后景延伸城墙、远垛与护城河对岸石堤。"""
    b.box(STONE, 3.20, 8.15, 1.85, 2.38, 0.0, 2.35)
    b.bevel_box(DARK_STONE, 3.20, 8.15, 1.80, 2.42, 2.35, 2.46, bevel=0.02)
    x = 3.35
    while x + 0.44 < 8.10:
        b.bevel_box(STONE, x, x + 0.44, 1.88, 2.24, 2.46, 2.78, bevel=0.02)
        x += 0.84
    b.bevel_box(DARK_STONE, 8.80, 14.50, 3.70, 4.20, -0.76, -0.16, bevel=0.03)
    # 河对岸低矮夜松点缀轮廓
    b.pine_tree(12.80, 4.35, 2.20, lean=-0.12, seed=71)


# ==================================================================== Seamless Unified World Chunks (0.00m .. 56.80m)
# 统一世界坐标基准：
#   Zone 0 北城门外风台 :  0.00 ..  4.60 m (gate 偏移 -8.20，城门在 x=0.40)
#   Zone 1 城外栈台墙根 :  4.60 .. 16.60 m (outside 偏移 +4.20)
#   Bridge 1->2 荒道残门: 16.60 .. 20.20 m (城郊荒道 + 倾塌粉墙残门)
#   Zone 2 废弃空村     : 20.20 .. 27.20 m (village 偏移 +20.00)
#   Bridge 2->3 砖拱暗渠: 27.20 .. 31.60 m (右院墙底 1.8m 砖拱暗渠涵洞 + 林缘出水沟)
#   Zone 3 北塔密林     : 31.60 .. 46.40 m (forest 偏移 +30.80)
#   Bridge 3->4 上山塔道: 46.40 .. 52.00 m (青石山道 + 石灯 + 塔院前坪)
#   Zone 4 北塔值夜室   : 52.00 .. 56.80 m (tower 偏移 +49.60，增建二层实景塔身飞檐)


def _build_xm_world_0(b: RoomBatch):
    """Chunk 0 (x: -3.00 .. 18.50 m)：北城门外风台 + 跨河石桥 + 城外栈台/低拱/双阶 + 荒道前半。"""
    ox = 4.20  # outside 偏移量

    # ---- Zone 0: 北城门外风台（gate 偏移 -8.20，城门 x=0.40，红布木桩 x=2.15）----
    gx = -8.20
    # 城内后延地坪与城门台石坪（防镜头在起点左偏露空）
    b.box(STONE, -2.60, 0.42, -1.60, 1.60, -0.10, 0.0)
    b.box(STONE, 0.42, 4.10, -0.72, 0.52, -0.12, 0.0)
    b.bevel_box(DARK_STONE, 0.38, 0.66, -0.52, 0.52, 0.0, 0.032, bevel=0.01)

    # 闭合北城门厚砖城台（前缘门楣回缩至 -0.34）
    b.box(DARK_STONE, 8.15 + gx, 8.78 + gx, 0.50, 2.40, 0.0, 2.75)
    b.bevel_box(STONE, 8.12 + gx, 8.81 + gx, 0.46, 2.44, 2.75, 2.86, bevel=0.02)
    b.bevel_box(STONE, 8.10 + gx, 8.84 + gx, -0.34, 2.40, 1.58, 2.75, bevel=0.028)
    b.bevel_box(DARK_WOOD, 8.16 + gx, 8.76 + gx, -0.36, 0.54, 1.50, 1.60, bevel=0.016)
    b.arch_ring(DARK_STONE, 8.10 + gx, 8.84 + gx, -0.36, -0.26, 1.44, 1.58, 1.68, segs=4)
    for d0 in (-0.28, 0.28, 0.90, 1.56):
        b.bevel_box(STONE, 8.20 + gx, 8.74 + gx, d0, d0 + 0.42, 2.86, 3.18, bevel=0.02)

    # 悬挑木栈道 1.00 .. 4.10（y=0.00，近侧 5cm 防滑木档边，4 根木桩退至后缘 d=+0.34）
    b.box(DARK_WOOD, 0.98, 4.12, -0.68, -0.54, -0.10, -0.01)
    b.box(DARK_WOOD, 0.98, 4.12,  0.16,  0.30, -0.10, -0.01)
    for i in range(13):
        px0 = 1.04 + i * 0.235
        b.bevel_box(WOOD, px0, px0 + 0.195, -0.70, 0.34, -0.015, 0.020, bevel=0.006)
    b.bevel_box(DARK_WOOD, 1.02, 4.10, -0.70, -0.64, 0.02, 0.068, bevel=0.01)
    for px in (1.20, 2.15, 3.00, 3.85):
        tall = (px == 2.15)
        b.cyl(DARK_WOOD, px, 0.34, 0.055, -0.68, 0.72 if tall else 0.46)
        b.cyl(WOOD,      px, 0.34, 0.072, 0.66 if tall else 0.40, 0.71 if tall else 0.45)

    # 下沉石阶与栈道下方护城河（0.20..4.60）
    for s in range(5):
        sd0 = 0.52 + s * 0.27
        sy1 = -0.06 - s * 0.12
        b.bevel_box(DARK_STONE if s % 2 else STONE, 1.35, 3.95, sd0, sd0 + 0.28, sy1 - 0.14, sy1, bevel=0.014)
    b.box(WATER, 0.20, 4.60, -2.40, 4.80, -0.78, -0.64)

    # 跨河青石桥台 4.10 .. 4.60（平接木栈道 y=0 与城外下层地面 y=0，水堰自然衔接前后护城河！）
    b.box(EARTH, 4.10, 4.60, -1.42, -0.58, -0.10, 0.0)
    b.box(STONE, 4.10, 4.60, -0.58,  0.92, -0.12, 0.0)
    b.box(EARTH, 4.10, 4.60,  0.92,  2.40, -0.10, 0.0)
    b.box(DARK_STONE, 4.12, 4.60, -1.42, 0.92, -0.78, -0.12)  # 桥台石墩入水
    b.bevel_box(STONE, 4.10, 4.60, -1.48, -1.40, -0.10, 0.045, bevel=0.018)
    b.bevel_box(DARK_STONE, 4.12, 4.58, 0.94, 1.18, 0.0, 0.42, bevel=0.02)  # 桥台后石栏

    # ---- Zone 1: 城外栈台、低拱与墙根（4.60 .. 16.60，拆除原左端 0..40 与右端 1200..1240 封墙！）----
    # 1. 下层地坪（分区零重叠、顶齐 y=0.0）
    b.box(EARTH, 4.60, 2.76 + ox, -1.42, -0.58, -0.10, 0.0)
    b.box(TRAIL, 4.60, 2.76 + ox, -0.58,  0.92, -0.10, 0.0)
    b.box(EARTH, 4.60, 2.76 + ox,  0.92,  2.40, -0.10, 0.0)
    b.box(TRAIL, 2.76 + ox, 3.64 + ox, -0.58, 0.92, -0.10, 0.0)
    b.box(EARTH, 2.76 + ox, 3.64 + ox,  0.92, 2.40, -0.10, 0.0)
    b.box(EARTH, 3.64 + ox, 16.60, -1.42, -0.58, -0.10, 0.0)
    b.box(TRAIL, 3.64 + ox, 16.60, -0.58,  0.92, -0.10, 0.0)
    b.box(EARTH, 3.64 + ox, 16.60,  0.92,  2.40, -0.10, 0.0)

    # 2. 护城河前岸与水门水道槽（y=-0.06，延伸至 17.40 自然收岸）
    b.box(DARK_STONE, 4.60, 17.40, -2.40, -1.42, -0.22, -0.14)
    b.box(WATER,      4.60, 17.40, -2.40, -1.42, -0.14, -0.06)
    b.box(DARK_STONE, 2.76 + ox, 3.64 + ox, -1.42, -0.58, -0.22, -0.14)
    b.box(WATER,      2.76 + ox, 3.64 + ox, -1.42, -0.58, -0.14, -0.06)
    b.bevel_box(STONE, 4.60, 2.74 + ox, -1.48, -1.40, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 3.66 + ox, 17.40, -1.48, -1.40, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 2.68 + ox, 2.76 + ox, -1.48, -0.56, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 3.64 + ox, 3.72 + ox, -1.48, -0.56, -0.10, 0.045, bevel=0.018)
    b.bevel_box(STONE, 2.76 + ox, 3.64 + ox, -0.62, -0.56, -0.10, 0.028, bevel=0.012)

    # 3. 左侧 5 级上台石阶（4.76 .. 5.48）
    seg = (1.28 - 0.56) / 6.0
    for i in range(1, 6):
        x0 = 0.56 + ox + i * seg
        x1 = (0.56 + ox + (i + 1) * seg) if i < 5 else (1.28 + ox)
        b.bevel_box(STONE, x0, x1, -0.75, 0.75, 0.0, 0.96 * i / 5.0, bevel=0.016)

    # 4. 上层台面 5.48 .. 9.32（y=0.84..0.96，前缘 9.5cm 石车档 + 后缘木护栏，0% 遮挡）
    b.bevel_box(STONE, 1.28 + ox, 5.12 + ox, -0.60, 1.55, 0.84, 0.96, bevel=0.02)
    for px in (1.36, 2.10, 2.86, 3.62, 4.38, 4.96):
        b.box(DARK_STONE, px + ox, px + 0.16 + ox, 1.19, 1.35, 0.0, 0.84)
        b.bevel_box(STONE, px - 0.03 + ox, px + 0.19 + ox, 1.16, 1.38, 0.0, 0.10, bevel=0.02)
    for cx0, cx1 in ((1.42, 2.26), (2.32, 3.16), (3.22, 4.06), (4.12, 4.96)):
        b.taper_box(STONE, cx0 + ox, cx1 + ox, -0.62, -0.55, 0.96, 1.055,
                    inset_x0=0.015, inset_x1=0.015, inset_d0=0.022, inset_d1=0.012)
    for ix in (1.84, 2.74, 3.64, 4.54):
        b.box(METAL, ix - 0.03 + ox, ix + 0.03 + ox, -0.625, -0.58, 0.985, 1.035)
    for bx0, bx1 in ((1.28, 1.38), (5.00, 5.10)):
        b.bevel_box(DARK_STONE, bx0 + ox, bx1 + ox, -0.63, -0.54, 0.96, 1.17, bevel=0.018)
        b.bevel_box(STONE, bx0 - 0.01 + ox, bx1 + 0.01 + ox, -0.64, -0.53, 1.17, 1.20, bevel=0.01)
    for rx in (1.36, 2.12, 2.88, 3.64, 4.40, 5.02):
        b.box(DARK_WOOD, rx + ox, rx + 0.065 + ox, 1.18, 1.24, 0.96, 1.44)
    b.bevel_box(WOOD, 1.30 + ox, 5.10 + ox, 1.17, 1.25, 1.39, 1.45, bevel=0.012)
    b.box(DARK_WOOD, 1.32 + ox, 5.08 + ox, 1.19, 1.23, 1.17, 1.21)
    b.box(DARK_WOOD, 2.62 + ox, 4.66 + ox, -0.18, -0.13, 0.96, 0.972)
    b.box(DARK_WOOD, 2.62 + ox, 4.66 + ox,  0.13,  0.18, 0.96, 0.972)
    b.bevel_box(METAL, 4.10 + ox, 4.17 + ox, -0.22, 0.22, 0.96, 1.005, bevel=0.012)
    b.bevel_box(METAL, 4.47 + ox, 4.54 + ox, -0.22, 0.22, 0.96, 1.005, bevel=0.012)

    # 5. 下层低拱 7.00 .. 7.80（净高 0.44，前唇缩退至 d=-0.34）
    b.box(DARK_STONE, 2.80 + ox, 2.92 + ox, 0.55, 1.15, 0.0, 0.84)
    b.box(DARK_STONE, 3.48 + ox, 3.60 + ox, 0.55, 1.15, 0.0, 0.84)
    b.box(STONE, 2.80 + ox, 3.60 + ox, -0.34, 1.15, 0.44, 0.56)
    b.arch_ring(DARK_STONE, 2.76 + ox, 3.64 + ox, -0.39, -0.345, 0.42, 0.47, 0.58, segs=6)
    b.bevel_box(STONE, 3.14 + ox, 3.26 + ox, -0.40, -0.345, 0.48, 0.60, bevel=0.014)

    # 6. 台面右端城墙 9.32 .. 10.20（下层贯通）
    b.bevel_box(STONE, 5.12 + ox, 6.00 + ox, -0.58, 1.20, 0.96, 2.28, bevel=0.03)
    b.bevel_box(DARK_STONE, 5.09 + ox, 6.03 + ox, -0.61, 1.23, 0.94, 1.04, bevel=0.02)
    b.bevel_box(DARK_STONE, 5.09 + ox, 6.03 + ox, -0.61, 1.23, 2.26, 2.35, bevel=0.02)
    for md in (-0.48, 0.08, 0.64):
        b.bevel_box(STONE, 5.18 + ox, 5.94 + ox, md, md + 0.38, 2.35, 2.64, bevel=0.02)
    b.box(DARK_STONE, 5.14 + ox, 5.98 + ox, 0.95, 1.28, 0.0, 0.96)
    b.arch_ring(DARK_STONE, 5.12 + ox, 6.00 + ox, -0.58, 0.95, 0.80, 0.96, 1.02, segs=4)

    # 7. 右段墙根上阶 11.20..12.40 + 高台 12.40..13.60 + 【新增】下台 3 级石阶 13.60..14.50
    for x0, x1, h in [(7.30, 7.60, 0.64 / 3), (7.60, 7.90, 0.64 * 2 / 3), (7.90, 8.20, 0.64)]:
        b.bevel_box(STONE, x0 + ox, x1 + ox, -0.75, 0.75, 0.0, h, bevel=0.018)
    b.bevel_box(STONE, 8.20 + ox, 9.40 + ox, -1.06, 1.30, 0.0, 0.64, bevel=0.028)
    b.taper_box(DARK_STONE, 8.20 + ox, 9.40 + ox, -1.26, -1.04, 0.0, 0.28,
                inset_x0=0.04, inset_x1=0.04, y1_front=0.08, y1_back=0.28)
    for x0, x1, h in [(9.40, 9.70, 0.64 * 2 / 3), (9.70, 10.00, 0.64 / 3)]:
        b.bevel_box(STONE, x0 + ox, x1 + ox, -0.75, 0.75, 0.0, h, bevel=0.018)
    b.bevel_box(STONE, 10.00 + ox, 10.30 + ox, -0.75, 0.75, 0.0, 0.11, bevel=0.014)

    # ---- Bridge 1->2 前半：城郊荒道（16.60 .. 18.50，与 Chunk 1 在 x=18.50 严丝合缝）----
    b.box(EARTH, 16.60, 18.50, -1.36, -0.62, -0.10, 0.0)
    b.box(TRAIL, 16.60, 18.50, -0.62,  0.72, -0.10, 0.0)
    b.box(EARTH, 16.60, 18.50,  0.72,  2.00, -0.10, 0.0)
    # 护城河于 17.40 经乱石挡岸自然收束，转入空村外低巷地面
    b.bevel_box(DARK_STONE, 17.34, 17.48, -2.40, -1.36, -0.20, 0.045, bevel=0.015)
    b.box(EARTH, 17.48, 18.50, -2.10, -1.36, -0.14, -0.05)
    b.bevel_box(DARK_STONE, 17.48, 18.50, -1.43, -1.35, -0.10, 0.04, bevel=0.014)
    b.boulder(MOSS_ROCK, 17.42, -1.58, -0.06, 0.28, 0.22, 0.13, seed=411, seg=6)
    b.boulder(MOSS_ROCK, 17.95, -1.55, -0.06, 0.24, 0.18, 0.10, seed=412, seg=6)
    # 荒道踏脚青石板
    for sx, sd in ((16.85, 0.05), (17.55, -0.08), (18.15, 0.06)):
        b.bevel_box(STONE, sx - 0.18, sx + 0.18, sd - 0.14, sd + 0.14, -0.02, 0.012, bevel=0.008)

    # ---- Backdrop (Gate + Outside + Suburb Road) ----
    b.layer = "backdrop"
    # 北城门后景延伸城墙与河对岸石堤
    b.box(STONE, -3.00, -0.05, 1.85, 2.38, 0.0, 2.35)
    b.bevel_box(DARK_STONE, -3.00, -0.05, 1.80, 2.42, 2.35, 2.46, bevel=0.02)
    x = -2.85
    while x + 0.44 < -0.10:
        b.bevel_box(STONE, x, x + 0.44, 1.88, 2.24, 2.46, 2.78, bevel=0.02)
        x += 0.84
    b.bevel_box(DARK_STONE, 0.60, 6.00, 3.70, 4.20, -0.76, -0.16, bevel=0.03)
    b.pine_tree(3.85, 4.35, 2.20, lean=-0.12, seed=71)

    # 城外巡墙道与远垛（右端渐矮过渡为残垣）
    for left, right, top in ((4.50, 8.95, 2.12), (10.55, 13.90, 1.72), (14.45, 16.55, 1.48)):
        b.box(STONE, left, right, 1.70, 2.08, 0.0, top)
        b.box(DARK_STONE, left, right, 1.66, 2.10, 0.0, 0.26)
        b.bevel_box(DARK_STONE, left - 0.02, right + 0.02, 1.63, 2.13, top, top + 0.10, bevel=0.02)
        x = left + 0.14
        while x + 0.43 < right:
            b.bevel_box(STONE, x, x + 0.43, 1.70, 1.97, top + 0.10, top + 0.42, bevel=0.02)
            x += 0.82
    # 城墙尽头自然退台残垣（16.55..18.40，预告空村粉墙）
    b.taper_box(DARK_STONE, 16.55, 17.55, 1.68, 2.04, 0.0, 1.32, y1_left=1.32, y1_right=0.68)
    b.bevel_box(PLASTER, 17.55, 18.45, 1.38, 1.64, 0.0, 0.92, bevel=0.02)
    b.box(DARK_STONE, 17.52, 18.48, 1.35, 1.67, 0.0, 0.24)

    for bx in (10.43, 14.04, 14.51):
        b.cyl(WOOD, bx, 1.02, 0.075, 0.0, 0.48)
        b.cyl(DARK_WOOD, bx, 1.02, 0.095, 0.41, 0.46)
    b.pine_tree(14.20, 2.55, 2.15, lean=-0.12, seed=41)
    b.pine_tree(16.05, 2.45, 2.35, lean=0.14, seed=42)
    b.pine_tree(17.90, 2.48, 2.55, lean=-0.10, seed=43)


def _build_xm_world_1(b: RoomBatch):
    """Chunk 1 (x: 18.50 .. 29.60 m)：村口残门 + 废弃空村 + 右院墙底 1.80m 砖拱暗渠涵洞。"""
    ox = 20.00  # village 偏移量

    # ---- Bridge 1->2 后半：荒道与倾塌村口残门（18.50 .. 20.20）----
    b.box(EARTH, 18.50, 20.20, -1.36, -0.62, -0.10, 0.0)
    b.box(TRAIL, 18.50, 20.20, -0.62,  0.72, -0.10, 0.0)
    b.box(EARTH, 18.50, 20.20,  0.72,  2.00, -0.10, 0.0)
    b.bevel_box(DARK_STONE, 18.50, 27.20, -1.43, -1.35, -0.10, 0.04, bevel=0.014)
    b.box(EARTH, 18.50, 27.20, -2.10, -1.43, -0.14, -0.05)

    # 倾塌明代村口残门（18.85..19.45：后侧砖门墩 + 高挑旧木门额 y=1.52..1.66，近侧仅 11cm 矮残坎，零遮挡自由穿行！）
    b.box(PLASTER,    18.88, 19.42, 1.00, 1.36, 0.28, 2.20)
    b.box(DARK_STONE, 18.85, 19.45, 0.98, 1.38, 0.0,  0.28)
    b.bevel_box(DARK_WOOD, 18.86, 19.44, -0.22, 1.10, 1.52, 1.66, bevel=0.015)  # 高挑门额大梁
    b.taper_box(DARK_STONE, 18.78, 19.52, -0.26, 1.42, 1.66, 1.84, inset_d0=0.14, inset_d1=0.08)
    b.bevel_box(STONE, 18.92, 19.38, -1.36, 1.00, -0.02, 0.016, bevel=0.008)    # 青石门槛
    b.bevel_box(DARK_STONE, 18.90, 19.36, -1.44, -1.28, 0.0, 0.11, bevel=0.015) # 矮门枕石 <=11cm
    # 衔接后院墙（19.42..20.20）
    b.box(PLASTER,    19.42, 20.20, 1.05, 1.35, 0.28, 2.20)
    b.box(DARK_STONE, 19.42, 20.20, 1.03, 1.37, 0.0,  0.28)

    # ---- Zone 2: 废弃空村（20.20 .. 27.20，1:1 保留全部玩法锚点）----
    # 1. 院坪地面（20.20..22.72 / 软土 22.72..23.04 / 23.04..26.08 / 硬砖 26.08..27.20）
    b.box(EARTH, 20.20, 2.72 + ox, -1.36, -0.62, -0.10, 0.0)
    b.box(TRAIL, 20.20, 2.72 + ox, -0.62,  0.72, -0.10, 0.0)
    b.box(EARTH, 20.20, 2.72 + ox,  0.72,  2.00, -0.10, 0.0)

    b.box(EARTH,     2.72 + ox, 3.04 + ox, -1.36, -0.55, -0.10, 0.0)
    b.box(SOFT_SOIL, 2.72 + ox, 3.04 + ox, -0.55,  0.55, -0.10, 0.0)
    b.box(EARTH,     2.72 + ox, 3.04 + ox,  0.55,  2.00, -0.10, 0.0)
    for sx, sd, sr in ((2.78, -0.46, 0.09), (2.98, 0.42, 0.10), (2.82, 0.36, 0.08), (2.96, -0.38, 0.08)):
        b.boulder(SOFT_SOIL, sx + ox, sd, -0.01, sr, sr * 0.85, 0.032, seed=int(sx * 100 + sd * 50), seg=6)

    b.box(EARTH, 3.04 + ox, 6.08 + ox, -1.36, -0.62, -0.10, 0.0)
    b.box(TRAIL, 3.04 + ox, 6.08 + ox, -0.62,  0.72, -0.10, 0.0)
    b.box(EARTH, 3.04 + ox, 6.08 + ox,  0.72,  2.00, -0.10, 0.0)

    b.box(EARTH, 6.08 + ox, 7.20 + ox, -1.36, -0.90, -0.10, 0.0)
    b.box(EARTH, 6.08 + ox, 7.20 + ox, -0.90,  0.90, -0.10, 0.0)
    b.box(EARTH, 6.08 + ox, 7.20 + ox,  0.90,  2.00, -0.10, 0.0)
    b.bevel_box(STONE, 6.08 + ox, 7.20 + ox, -0.90, 0.90, 0.0, 0.024, bevel=0.012)

    # 2. 核心木桌 23.04..24.16（净高 0.44，顶 0.50）
    b.bevel_box(WOOD, 3.04 + ox, 4.16 + ox, -0.42, 0.42, 0.44, 0.50, bevel=0.012)
    for lx in (3.10, 4.02):
        for ld in (-0.34, 0.26):
            b.box(DARK_WOOD, lx + ox, lx + 0.08 + ox, ld, ld + 0.08, 0.0, 0.44)
    b.box(DARK_WOOD, 3.12 + ox, 3.18 + ox, -0.26, 0.26, 0.36, 0.43)
    b.box(DARK_WOOD, 4.02 + ox, 4.08 + ox, -0.26, 0.26, 0.36, 0.43)

    # 3. 左侧瓶架 20.96..21.28（顶 0.52）
    b.box(DARK_WOOD, 0.98 + ox, 1.26 + ox, -0.42, 0.42, 0.0, 0.48)
    b.bevel_box(WOOD, 0.96 + ox, 1.28 + ox, -0.44, 0.44, 0.48, 0.52, bevel=0.01)
    b.box(WOOD, 0.95 + ox, 1.29 + ox, -0.43, 0.43, 0.24, 0.27)

    # 4. 铁盆底座圆盘 25.48
    b.cyl(METAL, 5.48 + ox, 0.18, 0.19, 0.0, 0.10, 10)

    # 5. 后院实体抹灰墙（20.20..27.20，两处透景木栅豁口 23.40..24.40 & 26.20..26.95）
    for a, c in ((20.20, 23.40), (24.40, 26.20), (26.95, 27.20)):
        b.box(PLASTER,    a, c, 1.05, 1.35, 0.28, 2.20)
        b.box(DARK_STONE, a, c, 1.03, 1.37, 0.0,  0.28)
    for a, c in ((23.40, 24.40), (26.20, 26.95)):
        b.bevel_box(DARK_STONE, a, c, 1.05, 1.28, 0.0, 0.48, bevel=0.02)
        b.box(WOOD, a, c, 1.12, 1.18, 0.94, 0.99)
        px = a + 0.08
        while px + 0.05 < c:
            b.box(DARK_WOOD, px, px + 0.05, 1.12, 1.18, 0.48, 1.04)
            px += 0.18

    # ---- Bridge 2->3 前半：右院墙底 1.80m 砖拱排水暗渠涵洞（27.20 .. 29.00，+X 轴连贯蹲钻！）----
    # 暗渠可走青石底板（d=-0.36..0.64 齐 y=0.00，内侧 d=0.64..0.90 留浅排水细流 y=-0.02）
    b.box(STONE, 27.20, 29.00, -0.36, 0.64, -0.12, 0.00)
    b.box(DARK_STONE, 27.20, 29.00, 0.64, 0.90, -0.14, -0.06)
    b.box(WATER, 27.20, 29.00, 0.64, 0.90, -0.06, -0.02)
    b.box(EARTH, 27.20, 29.00, 0.90, 2.20, -0.12, 0.00)

    # 前侧下沉排水沟槽（d=-2.20..-0.36, y=-0.08）：物理拦住从前侧绕过暗渠，同时 0% 遮挡涵洞内蹲姿小满！
    b.box(DARK_STONE, 27.20, 29.00, -2.20, -0.36, -0.22, -0.14)
    b.box(WATER,      27.20, 29.00, -2.20, -0.36, -0.14, -0.08)
    b.bevel_box(STONE, 27.14, 27.22, -1.44, -0.36, -0.10, 0.04, bevel=0.012)
    b.bevel_box(STONE, 28.98, 29.06, -1.44, -0.36, -0.10, 0.04, bevel=0.012)
    b.bevel_box(STONE, 27.20, 29.00, -0.40, -0.35, -0.10, 0.025, bevel=0.01)

    # 暗渠后石壁（d=0.90..1.35）与核心矮楣顶板（净高 0.44，顶 0.56，前唇缩退至 d=-0.36）
    b.box(DARK_STONE, 27.20, 29.00,  0.90, 1.35, 0.00, 0.56)
    b.box(STONE,      27.20, 29.00, -0.36, 1.35, 0.44, 0.56)
    # 涵洞前缘弧券石眉与西口/东口残断铁栅齿（清晰辨识明代排水暗渠，且底沿 >=0.41 不挡蹲姿头顶）
    b.arch_ring(DARK_STONE, 27.18, 29.02, -0.40, -0.355, 0.42, 0.47, 0.58, segs=8)
    b.box(METAL, 27.20, 27.26, -0.35, 0.88, 0.46, 0.51)
    for gd in (-0.22, -0.04, 0.14, 0.34, 0.54, 0.72):
        b.box(METAL, 27.21, 27.24, gd, gd + 0.025, 0.40, 0.48)
    b.box(METAL, 28.94, 29.00, -0.35, 0.88, 0.46, 0.51)
    for gd in (-0.20, 0.02, 0.24, 0.46, 0.68):
        b.box(METAL, 28.96, 28.99, gd, gd + 0.025, 0.40, 0.48)

    # 暗渠上方厚青砖抹灰院墙与灰瓦压顶（y=0.56..2.36，物理彻底封死上方空间，拦住拾荒者！）
    b.box(DARK_STONE, 27.20, 29.00, -0.36, 1.35, 0.56, 0.74)
    b.box(PLASTER,    27.20, 29.00, -0.34, 1.33, 0.74, 2.18)
    b.taper_box(DARK_STONE, 27.12, 29.08, -0.44, 1.42, 2.16, 2.38, inset_x0=0.22, inset_x1=0.22, inset_d0=0.20, inset_d1=0.20)

    # 暗渠东口出水石坪（29.00 .. 29.60，与 Chunk 2 森林地面在 x=29.60 严丝合缝！）
    b.box(EARTH, 29.00, 29.60, -2.20, -0.52, -0.12, 0.0)
    b.box(TRAIL, 29.00, 29.60, -0.52,  0.48, -0.12, 0.0)
    b.box(EARTH, 29.00, 29.60,  0.48,  2.20, -0.12, 0.0)
    b.bevel_box(STONE, 29.00, 29.45, -0.34, 0.48, -0.02, 0.012, bevel=0.008)
    b.boulder(MOSS_ROCK, 29.35, -1.48, -0.04, 0.28, 0.18, 0.10, seed=521, seg=6)
    b.boulder(MOSS_ROCK, 29.28,  1.12, -0.04, 0.34, 0.24, 0.22, seed=522, seg=6)

    # ---- Backdrop (Village eaves, windows, drying rack, exterior pines) ----
    b.layer = "backdrop"
    for left, right in ((19.40, 23.42), (24.38, 26.22)):
        b.taper_box(DARK_STONE, left, right, 0.95, 1.44, 2.18, 2.34, inset_d0=0.20, inset_d1=0.20)
    for cx in (21.72, 25.02):
        b.bevel_box(STONE, cx - 0.40, cx + 0.40, 0.94, 1.06, 0.96, 1.03, bevel=0.015)
        b.box(DARK_WOOD, cx - 0.36, cx + 0.36, 0.97, 1.05, 1.03, 1.68)
        for side in (-1, 1):
            x = cx + side * 0.16
            b.box(WOOD, x - 0.14, x + 0.14, 0.94, 0.98, 1.06, 1.64)
            for y in (1.14, 1.52):
                b.box(DARK_WOOD, x - 0.12, x + 0.12, 0.925, 0.95, y, y + 0.035)
    for x in (21.88, 22.54):
        b.cyl(DARK_WOOD, x, 0.82, 0.038, 0.0, 0.96)
    b.box(WOOD, 21.82, 22.60, 0.79, 0.85, 0.89, 0.95)
    b.pine_tree(23.92, 2.40, 2.75, lean=-0.16, seed=51)
    b.pine_tree(26.62, 2.55, 2.65, lean=0.14, seed=52)
    b.pine_tree(29.30, 2.25, 2.95, lean=0.12, seed=55)


def _build_xm_world_2(b: RoomBatch):
    """Chunk 2 (x: 29.60 .. 39.00 m)：暗渠林缘出水沟 + 北塔密林前半（盘根洞、矮台一、旧渠）。"""
    ox = 30.80  # forest 偏移量

    # 1. 林地地面 29.60..37.80 & 38.70..39.00（顶齐 y=0.00）
    for x0, x1 in ((29.60, 7.00 + ox), (7.90 + ox, 39.00)):
        b.box(EARTH, x0, x1, -2.20, -0.52, -0.12, 0.0)
        b.box(TRAIL, x0, x1, -0.52,  0.48, -0.12, 0.0)
        b.box(EARTH, x0, x1,  0.48,  2.20, -0.12, 0.0)

    # 踏脚青石与近侧低矮苔石（<=11cm）
    for sx, sd, sw, sdp in (
        (30.10, 0.04, 0.28, 0.22), (30.80, -0.06, 0.26, 0.22),
        (1.45 + ox, -0.05, 0.28, 0.22), (2.05 + ox, 0.14, 0.24, 0.20),
        (4.25 + ox, -0.10, 0.30, 0.24), (4.82 + ox, 0.12, 0.26, 0.20),
    ):
        b.bevel_box(MOSS_ROCK, sx - sw * 0.5, sx + sw * 0.5, sd - sdp * 0.5, sd + sdp * 0.5,
                    -0.02, 0.012, bevel=0.008)
    for ri, (rx, rd, rw, rdp, rh) in enumerate((
        (30.25, -1.52, 0.26, 0.16, 0.09), (31.45, -1.52, 0.26, 0.16, 0.09),
        (32.65, -1.56, 0.22, 0.14, 0.08), (33.95, -1.50, 0.30, 0.15, 0.10),
        (35.45, -1.55, 0.25, 0.14, 0.085), (37.00, -1.52, 0.28, 0.16, 0.095),
    )):
        b.boulder(MOSS_ROCK if ri % 2 == 0 else BARK, rx, rd, -0.03, rw, rdp, rh, seed=90 + ri * 11, seg=6)

    # 2. 古松盘根窄洞 33.80..34.60（净高 0.44，顶 0.54）
    b.box(BARK, 3.02 + ox, 3.78 + ox, -0.18, 0.72, 0.44, 0.54)
    b.arch_ring(BARK, 2.84 + ox, 3.96 + ox, -0.24, -0.185, 0.24, 0.45, 0.57, segs=6)
    b.cyl(BARK, 2.82 + ox, 0.56, 0.19, -0.04, 0.48, seg=7, tip_dx=0.18, tip_dd=-0.04, tip_radius=0.13)
    b.cyl(BARK, 3.98 + ox, 0.56, 0.19, -0.04, 0.48, seg=7, tip_dx=-0.18, tip_dd=-0.04, tip_radius=0.13)
    b.cyl(BARK, 2.68 + ox, 0.20, 0.12, -0.04, 0.36, seg=6, tip_dx=0.26, tip_dd=0.22, tip_radius=0.07)
    b.cyl(BARK, 4.12 + ox, 0.20, 0.12, -0.04, 0.36, seg=6, tip_dx=-0.26, tip_dd=0.22, tip_radius=0.07)
    b.boulder(EARTH, 3.05 + ox, 0.42, 0.48, 0.28, 0.34, 0.18, seed=101, seg=7)
    b.boulder(EARTH, 3.75 + ox, 0.44, 0.48, 0.28, 0.34, 0.19, seed=102, seg=7)
    b.boulder(PINE,  3.12 + ox, 0.52, 0.58, 0.22, 0.24, 0.14, seed=103, seg=7)
    b.boulder(PINE,  3.68 + ox, 0.54, 0.58, 0.20, 0.22, 0.13, seed=104, seg=7)
    b.pine_tree(3.40 + ox, 1.12, 2.95, lean=0.12, seed=105)

    # 3. 林间土坡矮台 36.00..37.20（顶 0.22）
    b.rock_mound(TRAIL, EARTH, 5.20 + ox, 6.40 + ox, -0.90, 0.90, 0.22, skirt=0.20, seed=201, rocky=False)

    # 4. 旧渠 37.80..38.70（全纵深贯通流水，顶齐 y=0.0）
    b.box(DARK_STONE, 7.00 + ox, 7.90 + ox, -2.20, 2.20, -0.20, -0.10)
    b.box(WATER,      7.00 + ox, 7.90 + ox, -2.20, 2.20, -0.10,  0.00)
    for bd0, bd1 in ((-1.45, -0.68), (-0.60, 0.22), (0.30, 1.18), (1.28, 2.05)):
        b.bevel_box(STONE, 6.86 + ox, 7.01 + ox, bd0, bd1, -0.08, 0.065, bevel=0.018)
        b.bevel_box(STONE, 7.89 + ox, 8.04 + ox, bd0 + 0.06, bd1 + 0.04, -0.08, 0.065, bevel=0.018)
    b.taper_box(STONE, 7.04 + ox, 7.46 + ox, 0.88, 1.32, 0.0, 0.16, y1_front=0.03, y1_back=0.16)

    # ---- Backdrop (林缘与前半密林双排苍松) ----
    b.layer = "backdrop"
    for x, depth, h, lean, sd in (
        (30.15, 1.48, 2.75, -0.12, 10),
        (0.45 + ox, 1.42, 2.55,  0.14, 11),
        (1.95 + ox, 1.72, 2.95, -0.16, 12),
        (4.55 + ox, 1.55, 2.72, -0.12, 13),
        (5.95 + ox, 1.80, 3.05,  0.12, 14),
    ):
        b.pine_tree(x, depth, h, lean=lean, seed=sd)
    for x, depth, h, lean, sd in (
        (30.65, 2.65, 3.30, 0.10, 20),
        (1.18 + ox, 2.75, 3.55,  0.15, 21),
        (3.15 + ox, 2.90, 3.70, -0.18, 22),
        (5.25 + ox, 2.65, 3.40,  0.12, 23),
        (6.62 + ox, 2.95, 3.60, -0.14, 24),
    ):
        b.pine_tree(x, depth, h, lean=lean, seed=sd)
    for bx, bd, brx, brd, bry, sd in (
        (30.35, 1.24, 0.34, 0.24, 0.24, 60),
        (0.95 + ox, 1.25, 0.34, 0.24, 0.26, 61),
        (4.80 + ox, 1.28, 0.38, 0.26, 0.30, 62),
    ):
        b.boulder(MOSS_ROCK, bx, bd, -0.04, brx, brd, bry, seed=sd, seg=7)


def _build_xm_world_3(b: RoomBatch):
    """Chunk 3 (x: 39.00 .. 49.20 m)：北塔密林后半（矮台二、溪湾水灯、双松景窗）+ 上山青石道前半。"""
    ox = 30.80  # forest 偏移量

    # 1. 林地地面 39.00..42.30 & 43.40..46.40
    for x0, x1 in ((39.00, 11.50 + ox), (12.60 + ox, 46.40)):
        b.box(EARTH, x0, x1, -2.20, -0.52, -0.12, 0.0)
        b.box(TRAIL, x0, x1, -0.52,  0.48, -0.12, 0.0)
        b.box(EARTH, x0, x1,  0.48,  2.20, -0.12, 0.0)

    for sx, sd, sw, sdp in (
        (8.40 + ox, -0.04, 0.28, 0.22), (9.15 + ox, 0.10, 0.26, 0.22),
        (13.10 + ox, -0.06, 0.32, 0.24), (13.78 + ox, 0.08, 0.30, 0.24), (14.42 + ox, -0.02, 0.34, 0.26),
    ):
        b.bevel_box(MOSS_ROCK, sx - sw * 0.5, sx + sw * 0.5, sd - sdp * 0.5, sd + sdp * 0.5,
                    -0.02, 0.012, bevel=0.008)
    for ri, (rx, rd, rw, rdp, rh) in enumerate((
        (39.35, -1.54, 0.26, 0.15, 0.09), (40.90, -1.52, 0.32, 0.16, 0.10),
        (44.05, -1.52, 0.28, 0.15, 0.095), (45.50, -1.55, 0.30, 0.16, 0.10),
    )):
        b.boulder(MOSS_ROCK if ri % 2 == 0 else BARK, rx, rd, -0.03, rw, rdp, rh, seed=130 + ri * 11, seg=6)

    # 2. 苔岩矮台 40.60..41.80（顶 0.22）
    b.rock_mound(MOSS_ROCK, DARK_STONE, 9.80 + ox, 11.00 + ox, -0.90, 0.90, 0.22, skirt=0.22, seed=202, rocky=True)

    # 3. 溪湾 42.30..43.40 + 水中石灯座 43.04
    b.box(DARK_STONE, 11.50 + ox, 12.60 + ox, -2.20, 2.20, -0.22, -0.10)
    b.box(WATER,      11.50 + ox, 12.60 + ox, -2.20, 2.20, -0.10,  0.00)
    creek_stones = [
        (11.42, -1.25, 0.22, 0.24, 0.10), (11.45, -0.58, 0.20, 0.22, 0.09),
        (11.44,  0.18, 0.22, 0.26, 0.11), (11.40,  0.88, 0.26, 0.28, 0.14),
        (11.42,  1.58, 0.28, 0.30, 0.16),
        (12.66, -1.18, 0.22, 0.24, 0.10), (12.65, -0.45, 0.20, 0.22, 0.095),
        (12.66,  0.28, 0.24, 0.26, 0.11), (12.68,  0.96, 0.26, 0.28, 0.15),
        (12.65,  1.65, 0.30, 0.30, 0.18),
    ]
    for ci, (cx_, cd_, rx, rd, ry) in enumerate(creek_stones):
        b.boulder(MOSS_ROCK, cx_ + ox, cd_, -0.08, rx, rd, ry + 0.08, seed=300 + ci * 13, seg=7)
    b.boulder(MOSS_ROCK, 12.24 + ox, 0.75, -0.14, 0.22, 0.22, 0.18, seed=350, seg=7)
    b.bevel_box(DARK_STONE, 12.16 + ox, 12.32 + ox, 0.66, 0.84, 0.02, 0.36, bevel=0.018)
    b.bevel_box(STONE,      12.12 + ox, 12.36 + ox, 0.62, 0.88, 0.36, 0.45, bevel=0.02)
    b.bevel_box(DARK_STONE, 12.14 + ox, 12.34 + ox, 0.64, 0.86, 0.45, 0.48, bevel=0.012)

    # ---- Bridge 3->4 前半：上山青石阶道（46.40 .. 49.20，平顺过渡至北塔石坪）----
    b.box(EARTH, 46.40, 49.20, -1.16, -0.58, -0.12, 0.0)
    b.box(STONE, 46.40, 49.20, -0.58,  0.95, -0.12, 0.0)
    b.box(EARTH, 46.40, 49.20,  0.95,  2.20, -0.12, 0.0)
    # 前侧低崖坎微沉（营造行于山脊赴北塔的高差氛围，同时 0% 遮挡）
    b.bevel_box(DARK_STONE, 46.40, 49.20, -1.24, -1.16, -0.14, 0.028, bevel=0.012)
    b.box(DARK_STONE, 46.40, 49.20, -1.90, -1.24, -0.18, -0.08)
    # 路旁散落青石板与明代路灯石柱（47.55）
    for si in range(5):
        sx = 46.65 + si * 0.50
        b.bevel_box(STONE if si % 2 == 0 else MOSS_ROCK, sx - 0.18, sx + 0.18, -0.26, 0.32, -0.015, 0.014, bevel=0.008)
    b.bevel_box(DARK_STONE, 47.44, 47.66, 1.32, 1.54, 0.0, 0.68, bevel=0.018)
    b.bevel_box(STONE,      47.38, 47.72, 1.26, 1.60, 0.68, 0.84, bevel=0.02)
    b.taper_box(DARK_STONE, 47.34, 47.76, 1.22, 1.64, 0.84, 1.02, inset_x0=0.14, inset_x1=0.14, inset_d0=0.14, inset_d1=0.14)

    # ---- Backdrop (后半密林苍松 + 溪岸双松景窗 + 山道挡土墙) ----
    b.layer = "backdrop"
    for x, depth, h, lean, sd in (
        (8.65 + ox, 1.48, 2.68,  0.14, 15),
        (10.55 + ox, 1.62, 2.92, -0.16, 16),
        (12.74 + ox, 1.38, 2.85, -0.14, 17),  # 溪岸左框景苍松 (43.54)
        (15.66 + ox, 1.38, 2.92,  0.14, 18),  # 溪岸右框景苍松 (46.46)
        (48.45,      2.24, 2.78,  0.10, 19),
    ):
        b.pine_tree(x, depth, h, lean=lean, seed=sd)
    for x, depth, h, lean, sd in (
        (9.45 + ox, 2.80, 3.45,  0.16, 25),
        (11.20 + ox, 2.95, 3.30, -0.15, 26),
        (12.30 + ox, 2.85, 3.10, -0.12, 27),
        (47.20,      2.85, 3.35, -0.14, 28),
    ):
        b.pine_tree(x, depth, h, lean=lean, seed=sd)
    for bx, bd, brx, brd, bry, sd in (
        (8.95 + ox, 1.22, 0.36, 0.25, 0.28, 63),
        (13.65 + ox, 1.85, 0.42, 0.28, 0.24, 64),
        (14.65 + ox, 1.92, 0.38, 0.26, 0.22, 65),
    ):
        b.boulder(MOSS_ROCK, bx, bd, -0.04, brx, brd, bry, seed=sd, seg=7)
    # 沿山道后缘逐级攀升的青石挡土墙（视觉强化登塔感）
    for ti, (tx0, tx1, th) in enumerate(((46.50, 47.40, 0.56), (47.40, 48.30, 0.84), (48.30, 49.20, 1.12))):
        b.bevel_box(DARK_STONE, tx0, tx1, 1.56, 1.96, 0.0, th, bevel=0.02)
        b.bevel_box(STONE, tx0 - 0.02, tx1 + 0.02, 1.52, 2.00, th, th + 0.08, bevel=0.015)


def _build_xm_world_4(b: RoomBatch):
    """Chunk 4 (x: 49.20 .. 56.80 m)：塔院前坪 + 北塔门廊/值夜室/开孔西窗 + 二层实景塔身飞檐。"""
    ox = 49.60  # tower 偏移量

    # 1. 塔院前坪石地 + 门廊 + 值夜室暖木地板（顶齐 y=0.00，49.20 严丝合缝接 Chunk 3）
    b.box(STONE,     49.20, 4.72 + ox, -1.16, 1.90, -0.10, 0.0)
    b.box(DARK_WOOD, 4.72 + ox, 7.00 + ox, -1.16, 1.20, -0.10, 0.0)
    b.box(STONE,     4.72 + ox, 7.00 + ox,  1.20, 1.90, -0.10, 0.0)
    b.box(STONE,     7.00 + ox, 7.20 + ox, -1.16, 1.90, -0.10, 0.0)
    b.bevel_box(DARK_STONE, 49.20, 7.20 + ox, -1.24, -1.16, -0.14, 0.028, bevel=0.012)
    b.box(DARK_STONE, 49.20, 7.20 + ox, -1.90, -1.24, -0.18, -0.08)

    # 前坪后缘低矮青石院墙（49.20..51.40，引向北塔左厚墙）
    b.bevel_box(DARK_STONE, 49.20, 51.40, 1.22, 1.58, 0.0, 1.26, bevel=0.02)
    b.bevel_box(STONE,      49.18, 51.42, 1.18, 1.62, 1.26, 1.36, bevel=0.018)

    # 2. 塔身左厚墙 51.40..53.60（严格位于后景 d=0.22..1.25，前侧 -1.16..+0.22 完全畅通直抵门廊！）
    b.box(DARK_STONE, 1.80 + ox, 4.00 + ox, 0.22, 1.25, 0.0, 2.25)
    b.bevel_box(STONE, 1.76 + ox, 4.02 + ox, 0.16, 1.28, 0.0, 0.26, bevel=0.025)
    b.bevel_box(STONE, 1.76 + ox, 4.02 + ox, 0.17, 1.27, 1.12, 1.20, bevel=0.02)
    b.bevel_box(STONE, 1.76 + ox, 4.02 + ox, 0.16, 1.28, 2.16, 2.28, bevel=0.025)
    b.box(VOID,  2.74 + ox, 3.06 + ox, 0.20, 0.25, 0.62, 1.02)
    b.bevel_box(STONE, 2.66 + ox, 3.14 + ox, 0.17, 0.25, 0.56, 0.63, bevel=0.015)
    b.bevel_box(STONE, 2.66 + ox, 3.14 + ox, 0.17, 0.25, 1.01, 1.09, bevel=0.015)

    # 3. 门廊顶石楣与明代挑檐 53.60..54.50
    b.bevel_box(STONE, 4.00 + ox, 4.90 + ox, -0.24, 1.25, 1.16, 1.38, bevel=0.022)
    b.taper_box(DARK_STONE, 3.96 + ox, 4.94 + ox, -0.28, 1.28, 1.38, 1.48, inset_d0=0.14, inset_d1=0.06)
    b.box(DARK_WOOD, 4.28 + ox, 4.72 + ox, -0.22, 0.56, 1.10, 1.16)
    for tx in (4.06, 4.78):
        b.box(WOOD, tx + ox, tx + 0.08 + ox, -0.20, 0.42, 1.04, 1.16)

    # 4. 实体 3D 门框、加长青石门槛与前缘矮门墩
    b.box(DARK_STONE, 4.30 + ox, 4.70 + ox, 0.46, 1.25, 0.0, 2.15)
    b.box(DARK_WOOD,  4.34 + ox, 4.66 + ox, 0.40, 0.48, 0.0, 1.14)
    b.bevel_box(STONE, 4.32 + ox, 4.68 + ox, -1.16, 0.44, 0.0, 0.025, bevel=0.008)
    b.bevel_box(DARK_STONE, 4.32 + ox, 4.68 + ox, -1.24, -1.14, 0.0, 0.14, bevel=0.015)

    # 5. 塔身右墙 56.60..56.80
    b.box(DARK_STONE, 7.00 + ox, 7.20 + ox, -0.68, 1.55, 0.0, 2.25)

    # 6. 值夜室背墙与实体开孔西窗（56.05..56.55, y=0.92..1.72）
    b.box(DARK_STONE, 4.90 + ox, 6.45 + ox, 1.20, 1.55, 0.0,  2.10)
    b.box(DARK_STONE, 6.45 + ox, 7.00 + ox, 1.20, 1.55, 0.0,  0.92)
    b.box(DARK_STONE, 6.45 + ox, 7.00 + ox, 1.20, 1.55, 1.72, 2.10)

    # 7. 值夜桌 55.20..56.10（y=0.27..0.32）
    b.bevel_box(WOOD, 5.60 + ox, 6.50 + ox, -0.42, 0.42, 0.27, 0.32, bevel=0.01)
    for lx in (5.66, 6.34):
        for ld in (-0.32, 0.24):
            b.box(DARK_WOOD, lx + ox, lx + 0.08 + ox, ld, ld + 0.08, 0.0, 0.27)
    b.box(DARK_WOOD, 5.74 + ox, 6.34 + ox,  0.24,  0.30, 0.18, 0.27)
    b.box(DARK_WOOD, 5.74 + ox, 6.34 + ox, -0.30, -0.24, 0.18, 0.27)

    # 8. 西窗宽木窗台 + 镂空明式窗棂
    b.bevel_box(WOOD, 6.40 + ox, 7.00 + ox, 1.04, 1.58, 0.88, 0.95, bevel=0.012)
    b.box(DARK_WOOD, 6.43 + ox, 6.48 + ox, 1.46, 1.55, 0.95, 1.74)
    b.box(DARK_WOOD, 6.94 + ox, 6.99 + ox, 1.46, 1.55, 0.95, 1.74)
    b.box(DARK_WOOD, 6.43 + ox, 6.99 + ox, 1.46, 1.55, 1.69, 1.74)
    b.box(DARK_WOOD, 6.69 + ox, 6.73 + ox, 1.48, 1.54, 0.95, 1.70)
    b.box(DARK_WOOD, 6.46 + ox, 6.96 + ox, 1.48, 1.54, 1.24, 1.27)
    b.box(DARK_WOOD, 6.46 + ox, 6.96 + ox, 1.48, 1.54, 1.49, 1.52)

    # 9. 后侧石梯
    for i in range(5):
        x0 = 4.95 + ox + i * 0.25
        b.bevel_box(STONE, x0, x0 + 0.25, 1.56, 2.08, 0.0, 0.18 + i * 0.18, bevel=0.014)

    # ---- Backdrop (门廊梁柱 + 值夜室木壁架 + 【新增】二层实体北塔楼与西向暖窗灯火) ----
    b.layer = "backdrop"
    for x in (0.68, 2.68, 4.18, 5.26):
        b.bevel_box(DARK_STONE, x - 0.15 + ox, x + 0.15 + ox, 0.86, 1.18, 0.0, 0.20, bevel=0.02)
        b.box(DARK_WOOD, x - 0.085 + ox, x + 0.085 + ox, 0.90, 1.12, 0.20, 2.08)
        b.bevel_box(WOOD, x - 0.18 + ox, x + 0.18 + ox, 0.87, 1.15, 1.93, 2.08, bevel=0.015)
    b.box(DARK_WOOD, 0.45 + ox, 7.12 + ox, 0.88, 1.20, 2.08, 2.22)

    # 值夜室木壁架杂物
    for x in (5.02, 5.66, 6.24):
        b.box(DARK_WOOD, x + ox, x + 0.06 + ox, 1.12, 1.20, 0.34, 1.82)
    b.bevel_box(WOOD, 4.98 + ox, 6.32 + ox, 1.02, 1.20, 0.72, 0.77, bevel=0.008)
    b.bevel_box(WOOD, 4.98 + ox, 6.32 + ox, 1.02, 1.20, 1.14, 1.19, bevel=0.008)
    b.bevel_box(WOOD, 4.98 + ox, 6.32 + ox, 1.06, 1.20, 1.56, 1.61, bevel=0.008)
    b.box(PLASTER,    5.12 + ox, 5.42 + ox, 1.04, 1.18, 0.77, 0.86)
    b.box(DARK_WOOD,  5.14 + ox, 5.40 + ox, 1.04, 1.18, 0.86, 0.89)
    b.cyl(METAL,      5.54 + ox, 1.10, 0.048, 0.77, 0.94, seg=8, tip_radius=0.028)
    b.bevel_box(WOOD, 5.76 + ox, 6.12 + ox, 1.04, 1.18, 0.77, 0.94, bevel=0.01)
    b.box(PLASTER,    5.14 + ox, 5.38 + ox, 1.05, 1.17, 1.19, 1.32)
    b.box(DARK_STONE, 5.46 + ox, 5.60 + ox, 1.06, 1.17, 1.19, 1.34)
    b.cyl(WOOD,       5.88 + ox, 1.11, 0.032, 1.19, 1.42, seg=7)
    b.box(PLASTER,    6.00 + ox, 6.20 + ox, 1.06, 1.18, 1.19, 1.28)

    # 【新增】二层实体明代望楼塔身（y=2.25..5.10，严格在室内镜位上方，从森林溪湾松窗清晰遥望！）
    b.taper_box(DARK_STONE, 51.05, 57.10, 0.05, 1.95, 2.25, 2.60, inset_x0=0.35, inset_x1=0.35, inset_d0=0.22, inset_d1=0.22)
    b.box(STONE, 51.55, 56.65, 0.32, 1.68, 2.60, 4.10)
    b.bevel_box(DARK_STONE, 51.45, 56.75, 0.26, 1.74, 4.04, 4.18, bevel=0.025)
    # 望楼二层西向（朝向森林）与前向（朝向镜头）微暖值夜灯窗（发光窗纸外露于窗框，叠置明式十字窗棂）
    b.box(DARK_WOOD,   51.48, 51.56, 0.60, 1.38, 2.90, 3.70)
    b.box(BEACON_WARM, 51.455, 51.54, 0.67, 1.31, 2.97, 3.63)
    b.box(DARK_WOOD,   51.44, 51.465, 0.97, 1.01, 2.95, 3.65)
    b.box(DARK_WOOD,   51.44, 51.465, 0.65, 1.33, 3.28, 3.32)
    b.box(DARK_WOOD,   52.95, 53.85, 0.28, 0.35, 2.93, 3.68)
    b.box(BEACON_WARM, 53.03, 53.77, 0.255, 0.33, 3.00, 3.60)
    b.box(DARK_WOOD,   53.38, 53.42, 0.235, 0.265, 2.98, 3.62)
    b.box(DARK_WOOD,   53.00, 53.80, 0.235, 0.265, 3.28, 3.32)
    # 望楼歇山顶飞檐
    b.taper_box(DARK_STONE, 50.95, 57.20, -0.05, 2.02, 4.16, 4.98, inset_x0=0.95, inset_x1=0.95, inset_d0=0.68, inset_d1=0.68)
    b.bevel_box(STONE, 51.90, 56.25, 0.65, 1.35, 4.96, 5.14, bevel=0.02)
    # 塔外左侧护院孤松
    b.pine_tree(50.25, 2.15, 2.85, lean=-0.10, seed=81)


WORLD_CHUNK_BUILDERS = {
    "xm_world_0": _build_xm_world_0,
    "xm_world_1": _build_xm_world_1,
    "xm_world_2": _build_xm_world_2,
    "xm_world_3": _build_xm_world_3,
    "xm_world_4": _build_xm_world_4,
}


def export_world_chunk(name):
    batch = RoomBatch()
    WORLD_CHUNK_BUILDERS[name](batch)
    path = OUT_DIR / (name + ".glb")
    triangles = export_room_pure_python(name, batch, path)
    textures.process_room(name)
    return {"room": name, "triangles": triangles, "bytes": path.stat().st_size, "items": batch.items}


ANCHORS = {
    "outside": anchors_outside,
    "village": anchors_village,
    "forest": anchors_forest,
    "tower": anchors_tower,
    "gate": anchors_gate,
}
BACKDROPS = {
    "outside": outside_backdrop,
    "village": village_backdrop,
    "forest": forest_backdrop,
    "tower": tower_backdrop,
    "gate": gate_backdrop,
}


def export_room_pure_python(room, batch, path):
    """无 Blender 环境下直接用纯 Python 导出与 Blender Y-up glTF 完全同构的网格，再交由 texture-xiaoman-maps 烘焙 PBR。"""
    glb = GlbBuilder(generator="tools/build-xiaoman-map.py")
    triangles = 0
    for mat_name, geometry in batch.by_mat.items():
        verts = geometry["verts"]
        faces = geometry["faces"]
        if not verts or not faces:
            continue
        color, rough, metal = MATERIALS[mat_name]
        mat_idx = glb.add_material(mat_name, base_color=color, metallic=metal, roughness=rough)
        positions, normals, indices = [], [], []
        for face in faces:
            if len(face) == 3:
                tris = (face,)
            elif len(face) == 4:
                tris = ((face[0], face[1], face[2]), (face[0], face[2], face[3]))
            else:
                tris = tuple((face[0], face[k], face[k + 1]) for k in range(1, len(face) - 1))
            for i0, i1, i2 in tris:
                # Blender (x, y=depth, z=height) -> glTF Y-up (x, z, -y)（右手系 +90° 绕 X 旋转，绕序保真）
                a = verts[i0]
                b_pt = verts[i1]
                c = verts[i2]
                p0 = (a[0], a[2], -a[1])
                p1 = (b_pt[0], b_pt[2], -b_pt[1])
                p2 = (c[0], c[2], -c[1])
                e1 = (p1[0] - p0[0], p1[1] - p0[1], p1[2] - p0[2])
                e2 = (p2[0] - p0[0], p2[1] - p0[1], p2[2] - p0[2])
                nx = e1[1] * e2[2] - e1[2] * e2[1]
                ny = e1[2] * e2[0] - e1[0] * e2[2]
                nz = e1[0] * e2[1] - e1[1] * e2[0]
                nlen = math.sqrt(nx * nx + ny * ny + nz * nz)
                if nlen < 1e-10:
                    continue
                n = (nx / nlen, ny / nlen, nz / nlen)
                base = len(positions) // 3
                positions.extend(p0)
                positions.extend(p1)
                positions.extend(p2)
                normals.extend(n)
                normals.extend(n)
                normals.extend(n)
                indices.extend((base, base + 1, base + 2))
                triangles += 1
        obj_name = room + "_" + mat_name.removeprefix("M_xm3d_")
        uvs = [0.0] * ((len(positions) // 3) * 2)
        mesh_idx = glb.add_mesh(obj_name + "_mesh", [({"positions": positions, "normals": normals, "uvs": uvs, "indices": indices}, mat_idx)])
        glb.add_node(obj_name, mesh=mesh_idx)
    glb.save(str(path))
    return triangles


def export_room(room):
    batch = RoomBatch()
    ANCHORS[room](batch)
    batch.layer = "backdrop"
    BACKDROPS[room](batch)
    path = OUT_DIR / (room + ".glb")
    triangles = export_room_pure_python(room, batch, path)
    textures.process_room(room)
    return {"room": room, "triangles": triangles, "bytes": path.stat().st_size, "items": batch.items}


if __name__ == "__main__":
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    world_only = "--world-only" in sys.argv
    if world_only:
        manifest_path = OUT_DIR / "manifest.json"
        existing = json.loads(manifest_path.read_text(encoding="utf-8")) if manifest_path.exists() else {"rooms": []}
        legacy_rooms = [r for r in existing.get("rooms", []) if not r.get("room", "").startswith("xm_world_")]
        chunk_rooms = [export_world_chunk(name) for name in WORLD_CHUNK_BUILDERS]
        manifest = {
            "generator": "tools/build-xiaoman-map.py",
            "textures": "tools/texture-xiaoman-maps.py",
            "coordinates": "glTF (x, y, z) = game (x, height, -depth) / 100",
            "rooms": legacy_rooms + chunk_rooms,
        }
    else:
        manifest = {
            "generator": "tools/build-xiaoman-map.py",
            "textures": "tools/texture-xiaoman-maps.py",
            "coordinates": "glTF (x, y, z) = game (x, height, -depth) / 100",
            "rooms": [export_room(room) for room in ANCHORS] + [export_world_chunk(name) for name in WORLD_CHUNK_BUILDERS],
        }
    (OUT_DIR / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
