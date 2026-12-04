#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""从本作的玩法坐标和五房布景函数构建小满线真 3D 场景。支持 Blender 后台模式与纯 Python 离线导出。"""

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
    "M_xm3d_stone":      ((0.56, 0.55, 0.52, 1.0), 0.82, 0.0),   # 灰砖 / 石阶 / 台面
    "M_xm3d_stone_dark": ((0.34, 0.34, 0.33, 1.0), 0.85, 0.0),   # 暗砖 / 墙根 / 阴影
    "M_xm3d_wood":       ((0.47, 0.38, 0.28, 1.0), 0.80, 0.0),   # 木梁 / 桌 / 门框
    "M_xm3d_wood_dark":  ((0.29, 0.24, 0.18, 1.0), 0.85, 0.0),   # 旧木 / 树皮 / 井沿
    "M_xm3d_plaster":    ((0.62, 0.60, 0.55, 1.0), 0.88, 0.0),   # 灰泥 / 院墙抹面
    "M_xm3d_earth":      ((0.40, 0.36, 0.30, 1.0), 0.90, 0.0),   # 土 / 软土 / 林地
    "M_xm3d_metal":      ((0.30, 0.31, 0.33, 1.0), 0.55, 0.35),  # 铁盆 / 门环 / 窗棂
    "M_xm3d_void":       ((0.13, 0.13, 0.14, 1.0), 0.95, 0.0),   # 后景 / 洞口内
}
STONE, DARK_STONE = "M_xm3d_stone", "M_xm3d_stone_dark"
WOOD, DARK_WOOD = "M_xm3d_wood", "M_xm3d_wood_dark"


class RoomBatch:
    def __init__(self):
        self.by_mat = {m: {"verts": [], "faces": []} for m in MATERIALS}
        self.items = []   # manifest（逻辑条目，GLB 实际按材质合并）
        self.layer = "gameplay"

    def record(self, shape, material, x0, x1, d0, d1, y0, y1):
        self.items.append({
            "layer": self.layer, "shape": shape, "material": material,
            "bounds": [[x0, y0, -d1], [x1, y1, -d0]],
        })

    def _quad(self, mat, verts8, quads):
        b = self.by_mat[mat]
        base = len(b["verts"])
        b["verts"].extend(verts8)
        for q in quads:
            b["faces"].append(tuple(base + i for i in q))

    def box(self, mat, x0, x1, d0, d1, y0, y1):
        """轴对齐实体盒；Blender X=游戏x/100、Y=depth/100、Z=height/100。

        顶点编号 bit0=x、bit1=depth、bit2=height；六个面全部朝外（外法线由 bmesh 复核）。
        """
        xs = (x0, x1); ds = (d0, d1); ys = (y0, y1)
        v = []
        for z in ys:
            for y in ds:
                for x in xs:
                    v.append((x, y, z))
        q = [
            (0, 2, 3, 1),  # -Z 底面
            (4, 5, 7, 6),  # +Z 顶面
            (0, 4, 6, 2),  # -X
            (1, 3, 7, 5),  # +X
            (0, 1, 5, 4),  # -Y
            (2, 6, 7, 3),  # +Y
        ]
        self._quad(mat, v, q)
        self.record("box", mat, x0, x1, d0, d1, y0, y1)

    def cyl(self, mat, cx, cd, r, y0, y1, seg=8, tip_dx=0, tip_radius=None):
        """以两圈多边形和上下封盖组成柱体；树枝可向一侧收尖。"""
        upper_r = r if tip_radius is None else tip_radius
        b = self.by_mat[mat]
        base = len(b["verts"])
        for x, radius, z in ((cx, r, y0), (cx + tip_dx, upper_r, y1)):
            for i in range(seg):
                a = 2 * math.pi * i / seg
                b["verts"].append((x + radius * math.cos(a), cd + radius * math.sin(a), z))
        c_bot = len(b["verts"])
        b["verts"].append((cx, cd, y0))
        c_top = len(b["verts"])
        b["verts"].append((cx + tip_dx, cd, y1))
        for i in range(seg):
            j = (i + 1) % seg
            b["faces"].append((base + i, base + j, base + seg + j, base + seg + i))  # 侧面（外法线）
            b["faces"].append((c_top, base + seg + i, base + seg + j))                # 顶面 +Z
            b["faces"].append((c_bot, base + j, base + i))                            # 底面 -Z
        self.record("cylinder" if tip_radius is None else "tapered cylinder", mat,
                    min(cx - r, cx + tip_dx - upper_r), max(cx + r, cx + tip_dx + upper_r),
                    cd - max(r, upper_r), cd + max(r, upper_r), y0, y1)


def anchors_outside(b):
    """城外：下层贯通通路 + 水门前岸/水道槽 + 架高台面与护栏 + 低拱（rooms.ts arch y:0 h:44）。"""
    # 地面按水门前岸（d >= -1.42）与低拱前侧水道槽（x 2.76–3.64, d < -0.58）裁切，
    # 既开放近屏至 d=-1.40 的完整岸坪，又用凹陷暗河槽物理封堵拱前绕行且零视线遮挡。
    b.box("M_xm3d_earth", 0.0, 2.76, -1.42, 2.4, -0.10, 0.0)
    b.box("M_xm3d_earth", 2.76, 3.64, -0.58, 2.4, -0.10, 0.0)
    b.box("M_xm3d_earth", 3.64, 12.4, -1.42, 2.4, -0.10, 0.0)
    # 护城河前岸与水门水道槽（凹陷水面 + 暗石岸沿，清晰标示近侧可走边界）
    b.box("M_xm3d_stone_dark", 0.0, 12.4, -2.4, -1.42, -0.22, -0.14)
    b.box("M_xm3d_metal", 0.0, 12.4, -2.4, -1.42, -0.14, -0.06)
    b.box("M_xm3d_stone_dark", 2.76, 3.64, -1.42, -0.58, -0.22, -0.14)
    b.box("M_xm3d_metal", 2.76, 3.64, -1.42, -0.58, -0.14, -0.06)
    b.box("M_xm3d_stone_dark", 0.0, 2.76, -1.46, -1.40, -0.10, 0.04)     # 左侧水岸石沿
    b.box("M_xm3d_stone_dark", 3.64, 12.4, -1.46, -1.40, -0.10, 0.04)    # 右侧水岸石沿
    b.box("M_xm3d_stone_dark", 2.70, 2.76, -1.46, -0.58, -0.10, 0.04)    # 水道左岸沿
    b.box("M_xm3d_stone_dark", 3.64, 3.70, -1.46, -0.58, -0.10, 0.04)    # 水道右岸沿
    b.box("M_xm3d_stone_dark", 2.76, 3.64, -0.62, -0.58, -0.10, 0.02)    # 拱口前石唇
    b.box("M_xm3d_stone", 0.0, 0.40, -1.42, 1.15, 0.0, 0.96)             # 街口左墙（齐前岸）
    seg = (1.28 - 0.56) / 6.0                       # rooms.ts steps=5 → buildWorld n=steps+1=6 级
    for i in range(1, 6):                            # k=0 首级与地板齐（几何留给地面）
        x0 = 0.56 + i * seg
        x1 = 0.56 + (i + 1) * seg if i < 5 else 1.28
        b.box("M_xm3d_stone", x0, x1, -0.75, 0.75, 0.0, 0.96 * i / 5.0)
    # 台面 128–512：顶板 0.84–0.96，下层贯通；支柱在可走带 depth 外；前缘设通透木护栏防跳下逃课
    b.box("M_xm3d_stone", 1.28, 5.12, -0.60, 1.55, 0.84, 0.96)
    for px in (1.36, 2.10, 2.86, 3.62, 4.38, 4.96):
        b.box("M_xm3d_stone_dark", px, px + 0.16, 1.19, 1.35, 0.0, 0.84)
    for rx in (1.32, 2.08, 2.84, 3.60, 4.36, 5.04):
        b.box(DARK_WOOD, rx, rx + 0.06, -0.64, -0.58, 0.96, 1.42)
    b.box(WOOD, 1.28, 5.12, -0.64, -0.58, 1.38, 1.43)                    # 护栏上横杆
    b.box(DARK_WOOD, 1.28, 5.12, -0.63, -0.59, 1.16, 1.20)               # 护栏中横杆
    # 低拱在下层：净高 0.44（楣底 0.44、顶 0.56），后拱脚延至背柱 1.15 封实后绕通道
    b.box("M_xm3d_stone_dark", 2.80, 2.92, 0.55, 1.15, 0.0, 0.84)
    b.box("M_xm3d_stone_dark", 3.48, 3.60, 0.55, 1.15, 0.0, 0.84)
    b.box("M_xm3d_stone", 2.80, 3.60, -0.58, 1.15, 0.44, 0.56)
    # 城墙 512–600：y0.96 以上，下面 0–0.96 贯通（不加热断端板）
    b.box("M_xm3d_stone", 5.12, 6.00, -1.42, 1.20, 0.96, 2.30)
    # 墙根阶 700–820 到 0.64；平台 820–940 顶 0.64
    for x0, x1, h in [(7.30, 7.60, 0.64 / 3), (7.60, 7.90, 0.64 * 2 / 3), (7.90, 8.20, 0.64)]:
        b.box("M_xm3d_stone", x0, x1, -0.75, 0.75, 0.0, h)
    b.box("M_xm3d_stone", 8.20, 9.40, -1.30, 1.30, 0.0, 0.64)
    b.box("M_xm3d_stone_dark", 12.00, 12.40, -1.42, 1.15, 0.0, 1.40)


def anchors_village(b):
    # 院坪铺至前墙缘 -1.35，其前设低矮石路沿与略暗外巷地坪自然收边，无莫名空气墙
    b.box("M_xm3d_earth", 0.0, 7.2, -1.36, 2.0, -0.10, 0.0)
    b.box("M_xm3d_stone_dark", 0.0, 7.2, -1.42, -1.35, -0.10, 0.035)     # 前院石路沿
    b.box("M_xm3d_earth", 0.0, 7.2, -2.0, -1.42, -0.14, -0.05)           # 院外低巷地坪
    b.box("M_xm3d_earth", 2.72, 3.04, -0.5, 0.5, -0.06, -0.02)           # 软土
    b.box("M_xm3d_stone", 6.08, 7.20, -0.9, 0.9, 0.0, 0.02)              # 砖地
    b.box("M_xm3d_wood", 3.04, 4.16, -0.42, 0.42, 0.44, 0.50)            # 桌面 44（桌前/桌后可自由绕行）
    for lx in (3.10, 4.02):
        for ld in (-0.34, 0.26):
            b.box("M_xm3d_wood_dark", lx, lx + 0.08, ld, ld + 0.08, 0.0, 0.44)
    b.box("M_xm3d_wood_dark", 0.96, 1.28, -0.44, 0.44, 0.0, 0.48)        # 瓶架
    b.box("M_xm3d_wood", 0.96, 1.28, -0.44, 0.44, 0.48, 0.52)
    b.cyl("M_xm3d_metal", 5.48, 0.18, 0.19, 0.0, 0.10, 10)               # 铁盆
    for a, c in ((0.0, 3.4), (4.4, 6.4)):
        b.box("M_xm3d_plaster", a, c, 1.05, 1.35, 0.0, 2.20)
        b.box("M_xm3d_stone_dark", a, c, 1.03, 1.37, 0.0, 0.28)
    # 补合后院两处墙豁口（矮残墙 + 木栅），让远侧 depth=+95 边界实体可见
    for a, c in ((3.4, 4.4), (6.4, 7.0)):
        b.box("M_xm3d_stone_dark", a, c, 1.05, 1.26, 0.0, 0.52)
        b.box(DARK_WOOD, a, c, 1.10, 1.18, 0.52, 1.02)
    b.box("M_xm3d_plaster", 0.0, 0.30, -1.35, 1.35, 0.0, 2.20)
    b.box("M_xm3d_plaster", 7.00, 7.20, -1.35, 1.35, 0.0, 2.20)
    b.box("M_xm3d_wood_dark", 6.40, 7.20, 1.00, 1.40, 1.20, 1.36)
    # 暗渠口 560–640：蹲下才能钻过去（与 stepVillage 的蹲姿切房同源）
    b.box("M_xm3d_stone_dark", 5.56, 5.64, 0.30, 0.95, 0.0, 0.56)        # 左壁
    b.box("M_xm3d_stone_dark", 6.36, 6.44, 0.30, 0.95, 0.0, 0.56)        # 右壁
    b.box("M_xm3d_stone", 5.56, 6.44, 0.30, 0.95, 0.44, 0.56)            # 矮楣（净高 0.44）
    b.box("M_xm3d_earth", 5.64, 6.36, 0.30, 0.95, -0.08, 0.0)            # 渠底
    b.box("M_xm3d_void", 5.64, 6.36, 0.90, 0.95, 0.0, 0.44)              # 洞内暗
    b.box("M_xm3d_metal", 5.60, 6.40, 0.30, 0.34, 0.0, 0.06)             # 口沿底
    b.box("M_xm3d_metal", 5.60, 6.40, 0.30, 0.34, 0.50, 0.56)            # 口沿顶


def anchors_forest(b):
    b.box("M_xm3d_earth", 0.0, 7.00, -2.2, 2.2, -0.12, 0.0)
    b.box("M_xm3d_earth", 7.90, 11.50, -2.2, 2.2, -0.12, 0.0)
    b.box("M_xm3d_earth", 12.60, 16.0, -2.2, 2.2, -0.12, 0.0)
    # 前景林径腐木路沿（低矮不遮挡，自然收住 depth=-140 前边界）
    for x0, x1 in ((0.0, 6.95), (7.95, 11.42), (12.68, 16.0)):
        b.box(DARK_WOOD, x0, x1, -1.52, -1.44, -0.04, 0.055)
    b.cyl("M_xm3d_wood_dark", 3.02, 0.68, 0.16, 0.0, 0.44, 8)
    b.cyl("M_xm3d_wood_dark", 3.78, 0.68, 0.16, 0.0, 0.44, 8)
    b.box("M_xm3d_wood_dark", 3.00, 3.80, -0.30, 0.72, 0.44, 0.54)
    b.box("M_xm3d_stone_dark", 7.00, 7.90, -0.50, 0.50, -0.18, -0.10)  # 渠槽
    b.box("M_xm3d_metal", 7.00, 7.90, -0.50, 0.50, -0.10, 0.0)  # 旧渠水面与碰撞平齐
    b.box("M_xm3d_stone", 6.92, 7.00, -0.55, 0.55, -0.10, 0.06)        # 渠沿
    b.box("M_xm3d_stone", 7.90, 7.98, -0.55, 0.55, -0.10, 0.06)
    b.box("M_xm3d_earth", 5.20, 6.40, -0.90, 0.90, 0.0, 0.22)
    b.box("M_xm3d_stone", 9.80, 11.00, -0.90, 0.90, 0.0, 0.22)
    b.box("M_xm3d_stone_dark", 11.50, 12.60, -1.10, 1.10, -0.20, -0.10)  # 湾槽
    b.box("M_xm3d_metal", 11.50, 12.60, -1.10, 1.10, -0.10, 0.0)  # 溪湾水面与碰撞平齐
    b.box("M_xm3d_stone_dark", 11.40, 11.52, -1.15, 1.15, -0.10, 0.10)   # 岸
    b.box("M_xm3d_stone_dark", 12.58, 12.70, -1.15, 1.15, -0.10, 0.12)
    b.box("M_xm3d_stone_dark", 12.18, 12.30, 0.58, 0.92, -0.10, 0.34)    # 石灯座（水中）
    b.box("M_xm3d_metal", 12.15, 12.33, 0.60, 0.90, 0.34, 0.48)          # 灯罩
    b.box("M_xm3d_metal", 11.62, 12.42, 0.30, 0.95, -0.02, 0.01)         # 水中灯影（浮在水面上）
    b.box("M_xm3d_void", 14.5, 16.0, 1.55, 2.10, 0.0, 2.40)
    # 水带只占地面中央。岸面接在水面边界，沿用相邻林地的厚度和完整纵深。
    for x0, x1, water_half_depth in ((7.00, 7.90, 0.50), (11.50, 12.60, 1.10)):
        b.box("M_xm3d_earth", x0, x1, -2.2, -water_half_depth, -0.12, 0.0)
        b.box("M_xm3d_earth", x0, x1, water_half_depth, 2.2, -0.12, 0.0)


def anchors_tower(b):
    # 望楼门廊石坪与值夜室暖木地面同齐 y=0.0（零叠面、零 Z-fighting），前侧剖面石沿 -1.16 下沉作台阶落差
    b.box("M_xm3d_stone", 0.0, 4.72, -1.16, 1.9, -0.10, 0.0)
    b.box("M_xm3d_wood_dark", 4.72, 7.00, -1.16, 1.20, -0.10, 0.0)
    b.box("M_xm3d_stone", 4.72, 7.00, 1.20, 1.9, -0.10, 0.0)
    b.box("M_xm3d_stone", 7.00, 7.2, -1.16, 1.9, -0.10, 0.0)
    b.box("M_xm3d_stone_dark", 0.0, 7.2, -1.22, -1.16, -0.14, 0.025)
    b.box("M_xm3d_stone_dark", 0.0, 7.2, -1.9, -1.22, -0.18, -0.08)
    # 塔身左厚墙（前缘剖开收到 depth=0.22，保证 3/4 过肩叩门镜头清晰看到小满与整扇大门）
    b.box("M_xm3d_stone_dark", 1.80, 4.00, 0.22, 1.25, 0.0, 2.25)
    # 门廊顶石楣与深色木过梁（跨过可走带 depth=-0.55..1.25，净高 1.12 供人物与大门通行）
    b.box("M_xm3d_stone", 4.00, 4.90, -0.55, 1.25, 1.14, 1.46)
    b.box("M_xm3d_wood_dark", 4.28, 4.72, -0.52, 0.56, 1.10, 1.16)
    # 实体 3D 门框与门槛（门扇铰链在后侧门柱 x=4.48, depth=0.42 即 z=-0.42，向室内 +X 平开 96°；前侧完全剖空不遮挡过肩运镜）
    b.box("M_xm3d_stone_dark", 4.30, 4.70, 0.46, 1.25, 0.0, 2.15)
    b.box("M_xm3d_wood_dark", 4.34, 4.66, 0.40, 0.48, 0.0, 1.14)
    b.box("M_xm3d_stone", 4.32, 4.68, -0.46, 0.44, 0.0, 0.025)          # 磨旧石门槛
    # 塔身右墙
    b.box("M_xm3d_stone_dark", 7.00, 7.20, -0.85, 1.55, 0.0, 2.25)
    # 值夜室背墙：在西窗 x=6.45..6.95, y=0.92..1.72 真实开孔，透出背后月夜 3D 山峦与天幕！
    b.box("M_xm3d_stone_dark", 4.90, 6.45, 1.20, 1.55, 0.0, 2.10)
    b.box("M_xm3d_stone_dark", 6.45, 7.00, 1.20, 1.55, 0.0, 0.92)       # 西窗下窗肚墙
    b.box("M_xm3d_stone_dark", 6.45, 7.00, 1.20, 1.55, 1.72, 2.10)      # 西窗上墙
    # 值夜桌：collider 高 32（严格保留 5.60..6.50, d=-0.42..0.42, y=0.27..0.32）
    b.box("M_xm3d_wood", 5.60, 6.50, -0.42, 0.42, 0.27, 0.32)
    for lx in (5.66, 6.34):
        for ld in (-0.32, 0.24):
            b.box("M_xm3d_wood_dark", lx, lx + 0.08, ld, ld + 0.08, 0.0, 0.27)
    # 桌面底围挡横枨（增加明代条案厚重感，避开 (605, 0) 采样线）
    b.box("M_xm3d_wood_dark", 5.74, 6.34, 0.24, 0.30, 0.18, 0.27)
    b.box("M_xm3d_wood_dark", 5.74, 6.34, -0.30, -0.24, 0.18, 0.27)
    # 西窗实木深窗台（y=0.95 承托 3D 暖灯 lantern.glb）+ 镂空明式窗棂（外置 d=1.48..1.55 透景）
    b.box("M_xm3d_wood", 6.40, 7.00, 1.04, 1.58, 0.88, 0.95)            # 宽木窗台
    b.box("M_xm3d_wood_dark", 6.43, 6.48, 1.46, 1.55, 0.95, 1.74)       # 左窗框
    b.box("M_xm3d_wood_dark", 6.94, 6.99, 1.46, 1.55, 0.95, 1.74)       # 右窗框
    b.box("M_xm3d_wood_dark", 6.43, 6.99, 1.46, 1.55, 1.69, 1.74)       # 顶窗框
    b.box("M_xm3d_wood_dark", 6.69, 6.73, 1.48, 1.54, 0.95, 1.70)       # 中竖棂
    b.box("M_xm3d_wood_dark", 6.46, 6.96, 1.48, 1.54, 1.24, 1.27)       # 下横棂
    b.box("M_xm3d_wood_dark", 6.46, 6.96, 1.48, 1.54, 1.49, 1.52)       # 上横棂
    # 后侧石梯（收在西窗左侧 4.95..6.25，不遮挡开孔西窗）
    for i in range(5):
        x0 = 4.95 + i * 0.25
        b.box("M_xm3d_stone", x0, x0 + 0.25, 1.56, 2.08, 0.0, 0.18 + i * 0.18)


def anchors_gate(b):
    """城门风台（GATE_ROOM：doorX=860, threshold=874, waitX=960, exitX=1020）：明代城门拱券、护城河石阶、悬挑木栈道。"""
    # 城内石板道 0..8.60 与城外风台基础 8.60..12.60
    b.box("M_xm3d_stone", 0.0, 8.62, -1.60, 1.60, -0.10, 0.0)
    b.box("M_xm3d_stone", 8.62, 12.60, -0.72, 0.52, -0.12, 0.0)
    b.box("M_xm3d_stone_dark", 8.58, 8.86, -0.52, 0.52, 0.0, 0.03)      # 城门厚石门槛（874）
    # 城内街垒与绞盘底座（供 0s 初帧平视角过渡衔接）
    b.box("M_xm3d_stone_dark", 5.20, 6.00, -0.30, 0.70, 0.0, 0.44)
    # 城门厚砖城台（x=8.15..8.78）：后侧实体墙墩 + 上方拱门洞楣 + 垛口（前侧剖空露出重型铁钉城门与贴耳小满）
    b.box("M_xm3d_stone_dark", 8.15, 8.78, 0.50, 2.40, 0.0, 2.75)       # 后侧城门墙墩
    b.box("M_xm3d_stone", 8.15, 8.78, 0.46, 2.44, 2.75, 2.86)           # 城墙压顶
    # 城门巨型木石过梁（净高 1.58m，留出 0..1.58, d=-0.50..0.50 给动态城门扇 gate_door.glb）
    b.box("M_xm3d_stone", 8.10, 8.84, -0.56, 2.40, 1.58, 2.75)
    b.box("M_xm3d_wood_dark", 8.16, 8.76, -0.54, 0.54, 1.52, 1.60)      # 门洞大木门额
    # 城墙垛口（merlons）
    for d0 in (-0.42, 0.24, 0.90, 1.56):
        b.box("M_xm3d_stone", 8.20, 8.74, d0, d0 + 0.42, 2.86, 3.18)
    # 前景悬挑木栈道（x=9.20..12.30）：12s 透视展开时越过下沉石阶，营造强烈 3D 纵深层次
    b.box("M_xm3d_wood_dark", 9.18, 12.32, -0.68, -0.54, -0.10, -0.01)  # 前纵梁
    b.box("M_xm3d_wood_dark", 9.18, 12.32, 0.16, 0.30, -0.10, -0.01)    # 后纵梁
    for i in range(13):
        px0 = 9.24 + i * 0.235
        b.box("M_xm3d_wood", px0, px0 + 0.195, -0.70, 0.34, -0.015, 0.018)
    # 栈道木桩与系红布右柱（x=10.35 为高柱，挂迎风飘动的 3D 红布 gate_cloth.glb，18..24s 清晰入镜）
    for px in (9.40, 10.35, 11.20, 12.05):
        tall = (px == 10.35)
        b.cyl("M_xm3d_wood_dark", px, -0.58, 0.055, -0.68, 0.72 if tall else 0.46)
        b.cyl("M_xm3d_wood", px, -0.58, 0.072, 0.66 if tall else 0.40, 0.71 if tall else 0.45)
    # 后排通往护城河的 5 级下沉石阶（d=0.52..1.90, y=-0.06..-0.66）
    for s in range(5):
        sd0 = 0.52 + s * 0.27
        sy1 = -0.06 - s * 0.12
        b.box("M_xm3d_stone_dark" if s % 2 else "M_xm3d_stone", 9.55, 12.10, sd0, sd0 + 0.28, sy1 - 0.14, sy1)
    # 护城河深暗水面延展至整个木栈道下方与远岸（杜绝栈道底部的灰空）
    b.box("M_xm3d_metal", 8.40, 16.00, -1.80, 4.80, -0.78, -0.64)


ANCHORS = {"outside": anchors_outside, "village": anchors_village,
           "forest": anchors_forest, "tower": anchors_tower, "gate": anchors_gate}


def outside_backdrop(b):
    """水门之后的巡墙道。远垛沿高处的城头分段，近侧留出板车轮廓。"""
    for left, right, top in ((0, 4.75, 2.15), (6.35, 9.70, 1.72), (10.25, 12.4, 1.48)):
        b.box(STONE, left, right, 1.70, 2.08, 0, top)
        b.box(DARK_STONE, left, right, 1.64, 2.12, top, top + 0.09)
        x = left + 0.14
        while x + 0.43 < right:
            b.box(STONE, x, x + 0.43, 1.70, 1.97, top + 0.09, top + 0.40)
            x += 0.82
    # 河岸旧系缆桩；桩头有短木帽，退到路外。
    for x in (6.23, 9.84, 10.31):
        b.cyl(WOOD, x, 0.98, 0.075, 0, 0.48)
        b.cyl(DARK_WOOD, x, 0.98, 0.095, 0.40, 0.45)


def village_backdrop(b):
    """桌后的空院：矮墙压瓦、晾架和封起的木窗，暗渠口周围留白。"""
    for left, right in ((0.12, 3.35), (4.43, 6.36)):
        b.box(DARK_STONE, left, right, 0.99, 1.39, 2.18, 2.26)
    # 闭合的双扇木窗嵌在院墙前缘。
    for cx in (1.78, 5.03):
        b.box(DARK_WOOD, cx - 0.36, cx + 0.36, 0.97, 1.04, 1.02, 1.68)
        for side in (-1, 1):
            x = cx + side * 0.16
            b.box(WOOD, x - 0.14, x + 0.14, 0.94, 0.98, 1.06, 1.64)
            for y in (1.14, 1.52):
                b.box(DARK_WOOD, x - 0.12, x + 0.12, 0.925, 0.95, y, y + 0.035)
    for x in (2.22, 3.05):
        b.cyl(DARK_WOOD, x, 0.75, 0.042, 0, 0.98)
    b.box(WOOD, 2.16, 3.11, 0.72, 0.79, 0.90, 0.97)


def forest_backdrop(b):
    """双排枝干围出林路。旧渠与溪湾后方留空，便于看清水面和犬耳。"""
    for x, depth, height, lean in (
        (0.36, 1.32, 2.42, 0.10), (1.64, 1.92, 3.30, -0.14),
        (2.54, 1.06, 1.84, 0.09), (4.30, 1.68, 2.76, -0.13),
        (5.14, 1.30, 2.08, 0.08), (6.37, 2.05, 3.46, -0.13),
        (8.75, 1.39, 2.58, 0.11), (9.42, 2.08, 3.03, 0.12),
        (10.83, 1.56, 2.91, -0.17), (13.06, 1.65, 2.60, 0.12),
        (14.44, 2.00, 3.14, -0.14), (15.68, 1.23, 2.30, 0.10),
    ):
        girth = height * 0.055
        b.cyl(DARK_WOOD, x, depth, girth * 1.38, 0, height * 0.56, 7, lean, girth * 0.76)
        b.cyl(DARK_WOOD, x + lean, depth, girth * 0.76, height * 0.56, height, 7, lean, 0.025)
        for side, start, reach in ((-1, 0.42, 0.28), (1, 0.58, 0.22)):
            branch_x = x + lean * start / 0.56
            span = side * height * reach
            b.cyl(DARK_WOOD, branch_x, depth, girth * 0.43, height * start,
                  height * (start + 0.23), 6, span, 0.025)
            b.cyl("M_xm3d_earth", branch_x + span * 0.76, depth, height * 0.18,
                  height * (start + 0.18), height * (start + 0.39), 7, span * 0.15, 0.045)
        b.cyl("M_xm3d_earth", x + lean * 2, depth, height * 0.15, height * 0.83,
              height * 1.20, 7, lean, 0.025)


def tower_backdrop(b):
    """望楼门廊的横梁、柱础和值夜室木架，西窗与交物桌留给 3D 运镜演出。"""
    for x in (0.68, 2.68, 4.18, 5.26):
        b.box(DARK_STONE, x - 0.15, x + 0.15, 0.86, 1.18, 0, 0.20)
        b.box(DARK_WOOD, x - 0.085, x + 0.085, 0.90, 1.12, 0.2, 2.08)
        b.box(WOOD, x - 0.18, x + 0.18, 0.87, 1.15, 1.93, 2.08)
    b.box(DARK_WOOD, 0.45, 7.12, 0.88, 1.20, 2.08, 2.22)
    # 值夜室内木壁架与立柱（位于西窗左侧 5.00..6.28，给室内特写增加建筑层次）
    for x in (5.02, 5.66, 6.26):
        b.box(WOOD, x, x + 0.065, 1.12, 1.20, 0.34, 1.82)
    b.box(WOOD, 4.98, 6.32, 1.04, 1.20, 1.10, 1.16)
    b.box(WOOD, 4.98, 6.32, 1.10, 1.20, 1.72, 1.78)


def gate_backdrop(b):
    """城门后景延伸城墙、远垛与护城河对岸石堤。"""
    # 城内远侧延展城墙
    b.box(STONE, 3.20, 8.15, 1.85, 2.38, 0.0, 2.35)
    b.box(DARK_STONE, 3.20, 8.15, 1.80, 2.42, 2.35, 2.45)
    x = 3.35
    while x + 0.44 < 8.10:
        b.box(STONE, x, x + 0.44, 1.88, 2.24, 2.45, 2.78)
        x += 0.84
    # 河对岸低矮远石堤（纵深 3.6..4.1，烘托护城河宽度）
    b.box(DARK_STONE, 8.80, 14.50, 3.70, 4.20, -0.76, -0.18)


BACKDROPS = {"outside": outside_backdrop, "village": village_backdrop,
             "forest": forest_backdrop, "tower": tower_backdrop, "gate": gate_backdrop}


def export_room_pure_python(room, batch, path):
    """无 Blender 环境下直接用纯 Python 导出与 Blender Y-up glTF 完全同构的粗模，再交由 texture-xiaoman-maps 烘焙 PBR。"""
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
    if bpy is not None:
        clear_scene()
        triangles = 0
        for name, geometry in batch.by_mat.items():
            if geometry["verts"]:
                obj, count = build_object(room + "_" + name.removeprefix("M_xm3d_"), geometry)
                obj.data.materials.append(make_material(name))
                triangles += count
        bpy.ops.object.select_all(action="SELECT")
        bpy.ops.export_scene.gltf(filepath=str(path), export_format="GLB", export_yup=True,
                                  export_apply=True, use_selection=True, export_cameras=False, export_lights=False)
    else:
        triangles = export_room_pure_python(room, batch, path)
    textures.process_room(room)
    return {"room": room, "triangles": triangles, "bytes": path.stat().st_size, "items": batch.items}


if __name__ == "__main__":
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    manifest = {
        "generator": "tools/build-xiaoman-map.py",
        "textures": "tools/texture-xiaoman-maps.py",
        "coordinates": "glTF (x, y, z) = game (x, height, -depth) / 100",
        "rooms": [export_room(room) for room in ANCHORS],
    }
    (OUT_DIR / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
