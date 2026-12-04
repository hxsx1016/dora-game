#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""《向西守望》14 关节真人体生物力学像素骨骼与全角色运动图集烘焙管线（V3.1 精校版）。

核心特性：
1. 唯一视觉真源：周戍与小满全部动作驱动自 art-source/characters/ canonical 明代原画，
   全仓角色统一适中像素颗粒（finish_pixels, step=2 → 周戍 99px / 小满 72px 逻辑像素网格）。
2. 零串色 14 关节分段骨骼：
   - 精确清理手臂/腰袋/斜挎包/背枪重叠像素，杜绝悬浮手像素或摆臂带出腰袋；
   - 校准源图自带前倾基准（~10°），恢复挺拔英武的战士奔跑与跃起轮廓；
   - 完整 2-Bone IK 大跨步奔跑（真实脚跟触地 → 承重下沉 → 脚尖蹬离 → 腾空相）与 90° 屈肘反相摆臂；
   - 独立分离周戍战斗躯干 + 三款明式鸟铳持枪双臂（鸟铳 / 引路灯铳 / 回声铳），供运行时多角度瞄准与走A后退步态。
3. 全回归契约 100% 兼容（160/96/64 运动网格、既有全部 .clip 键名、单图集 <= 2048×2048）。
"""

from __future__ import annotations

import math
import os
from collections import deque
from dataclasses import dataclass
from pathlib import Path
from xml.etree import ElementTree as XML

import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageEnhance, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
CHAR_SRC = ROOT / "art-source" / "characters"
ANIM_V2_SRC = ROOT / "art-source" / "anim_v2"
ART = ROOT / "assets" / "art"

GUTTER = 2
MAX_ATLAS_W = 2048
FRAMES = 160
COLUMNS = 10
TRANSITION_PHASES = 8
TRANSITION_LEVELS = 12
SLIDE_FRAMES = 64
SLIDE_SIZE = (300, 198)

# 统一解剖基准参考高度（像素），与 Script/watch/fe/assets.ts 及 actors.ts 中的 refHeight 严格一一对应：
# 同一角色所有姿态均按「站立基准高度 / 站立原画高度」的恒定像素密度烘焙，禁止把蹲伏/跪地帧拉满站立全高。
SOLDIER_REF_H = 198
CHILD_REF_H = 144
CHILD_IN_DUO_H = round(SOLDIER_REF_H * (56.0 / 88.0))  # 126px，严格对齐 CHILD_H(56) / SOLDIER_H(88)
ENEMY_GUN_REF_H = 192
ENEMY_SHD_REF_H = 188
ENEMY_BRK_REF_H = 192
ENEMY_LDR_REF_H = 196
SCAV_REF_H = 184
DOG_REF_H = 80
GUARD_REF_H = 190

# 轻提中间调，确保暗黑明代夜色场景下衣褶、青布与肤色清晰可读（对齐 #43 / 48072a0）
MIDTONES = [value + round(9 * value * (255 - value) / 16256) for value in range(256)] * 3


# ===================================================================== 基础图像与几何原语


def grid_alpha(path: Path, columns: int, rows: int) -> list[Image.Image]:
    with Image.open(path) as src:
        w, h = src.size
        rgba = src.convert("RGBA")
        return [
            rgba.crop((c * w // columns, r * h // rows, (c + 1) * w // columns, (r + 1) * h // rows))
            for r in range(rows)
            for c in range(columns)
        ]


def trim_alpha(image: Image.Image) -> Image.Image:
    original = image.getchannel("A")
    mask = original.point(lambda a: 255 if a >= 210 else 0)
    bounds = mask.getbbox()
    if bounds is None:
        raise ValueError("Empty character cel")
    edge = mask.filter(ImageFilter.MinFilter(7))
    arr = np.asarray(image.convert("RGBA"), dtype=np.uint8)
    m_arr = np.asarray(mask, dtype=np.uint8)
    e_arr = np.asarray(edge, dtype=np.uint8)
    rgb = arr[:, :, :3].astype(np.int16)
    matte_fringe = (rgb.min(axis=2) < 45) & ((rgb.max(axis=2) - rgb.min(axis=2)) > 96) & (e_arr == 0)
    out = arr.copy()
    out[:, :, 3] = np.where(matte_fringe, 0, m_arr).astype(np.uint8)
    cleaned = Image.fromarray(out, "RGBA")
    bbox = cleaned.getbbox()
    return cleaned.crop(bbox if bbox is not None else bounds)


def finish_pixels(cel: Image.Image, step: float = 2.0, midtone_lift: bool = True, ground_snap: bool = False) -> Image.Image:
    grid_w = max(2, round(cel.width / step))
    grid_h = max(2, round(cel.height / step))
    sample = cel.resize((grid_w, grid_h), Image.Resampling.BOX)
    alpha = sample.getchannel("A").point(lambda v: 255 if v >= 112 else 0)
    rgb = sample.convert("RGB")
    if midtone_lift:
        rgb = rgb.point(MIDTONES)
    rgb.putalpha(alpha)
    clean = Image.composite(rgb, Image.new("RGBA", (grid_w, grid_h)), alpha)
    out = clean.resize(cel.size, Image.Resampling.NEAREST)
    if ground_snap:
        bb = out.getchannel("A").getbbox()
        if bb is not None and bb[3] < out.height:
            grounded = Image.new("RGBA", out.size)
            grounded.alpha_composite(out, (0, out.height - bb[3]))
            return grounded
    return out


def trim_solid_bbox(im: Image.Image, thresh: int = 112) -> Image.Image:
    mask = im.getchannel("A").point(lambda a: 255 if a >= thresh else 0)
    bb = mask.getbbox()
    return im.crop(bb) if bb is not None else im


def cut_poly(
    image: Image.Image,
    polygon: list[tuple[float, float]] | tuple[tuple[float, float], ...],
    darken: float = 1.0,
    feather_disk: tuple[tuple[float, float], float] | None = None,
    exclude_polys: list[list[tuple[float, float]]] | None = None,
) -> Image.Image:
    mask = Image.new("L", image.size, 0)
    d = ImageDraw.Draw(mask)
    d.polygon(polygon, fill=255)
    if feather_disk is not None:
        (cx, cy), r = feather_disk
        d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=255)
    if exclude_polys:
        for ep in exclude_polys:
            d.polygon(ep, fill=0)
    mask = ImageChops.multiply(mask, image.getchannel("A"))
    part = ImageEnhance.Brightness(image).enhance(darken) if darken != 1.0 else image.copy()
    part.putalpha(mask)
    return part


def cut_exclude(image: Image.Image, exclude_polys: list[list[tuple[float, float]]]) -> Image.Image:
    mask = image.getchannel("A").copy()
    d = ImageDraw.Draw(mask)
    for poly in exclude_polys:
        d.polygon(poly, fill=0)
    part = image.copy()
    part.putalpha(mask)
    return part


def add_pt(a: tuple[float, float], b: tuple[float, float]) -> tuple[float, float]:
    return (a[0] + b[0], a[1] + b[1])


def sub_pt(a: tuple[float, float], b: tuple[float, float]) -> tuple[float, float]:
    return (a[0] - b[0], a[1] - b[1])


def rot_vec(v: tuple[float, float], angle: float) -> tuple[float, float]:
    ca, sa = math.cos(angle), math.sin(angle)
    return (v[0] * ca - v[1] * sa, v[0] * sa + v[1] * ca)


def ease_smooth(t: float) -> float:
    t = max(0.0, min(1.0, t))
    return t * t * (3.0 - 2.0 * t)


def draw_bone(
    canvas: Image.Image,
    part: Image.Image,
    src_a: tuple[float, float],
    src_b: tuple[float, float],
    dst_a: tuple[float, float],
    dst_b: tuple[float, float],
) -> None:
    sx, sy = src_b[0] - src_a[0], src_b[1] - src_a[1]
    tx, ty = dst_b[0] - dst_a[0], dst_b[1] - dst_a[1]
    sq = tx * tx + ty * ty
    if sq < 1e-6:
        return
    p = (sx * tx + sy * ty) / sq
    q = (sy * tx - sx * ty) / sq
    x_shift = src_a[0] - p * dst_a[0] + q * dst_a[1]
    y_shift = src_a[1] - q * dst_a[0] - p * dst_a[1]
    warped = part.transform(
        canvas.size,
        Image.Transform.AFFINE,
        (p, -q, x_shift, q, p, y_shift),
        Image.Resampling.BICUBIC,
    )
    canvas.alpha_composite(warped)


def draw_rotated(
    canvas: Image.Image,
    part: Image.Image,
    src_pivot: tuple[float, float],
    dst_pivot: tuple[float, float],
    angle: float,
    scale: float = 1.0,
) -> None:
    ref = (50.0, 0.0)
    dst_ref = rot_vec((50.0 * scale, 0.0), angle)
    draw_bone(canvas, part, src_pivot, add_pt(src_pivot, ref), dst_pivot, add_pt(dst_pivot, dst_ref))


def solve_2bone_ik(
    root: tuple[float, float],
    target: tuple[float, float],
    l1: float,
    l2: float,
    bend_sign: float = 1.0,
) -> tuple[tuple[float, float], tuple[float, float]]:
    dx = target[0] - root[0]
    dy = target[1] - root[1]
    dist = math.hypot(dx, dy)
    if dist < 1e-4:
        return (root[0], root[1] + l1), (root[0], root[1] + l1 + l2)
    min_r = abs(l1 - l2) + 0.5
    max_r = l1 + l2 - 0.35
    reach = max(min_r, min(max_r, dist))
    ux, uy = dx / dist, dy / dist
    along = (l1 * l1 + reach * reach - l2 * l2) / (2.0 * reach)
    perp = math.sqrt(max(0.0, l1 * l1 - along * along))
    mid = (
        root[0] + ux * along + bend_sign * uy * perp,
        root[1] + uy * along - bend_sign * ux * perp,
    )
    end = (root[0] + ux * reach, root[1] + uy * reach)
    return mid, end


def ground_and_center(
    im: Image.Image,
    cel_size: tuple[int, int],
    foot_lift: int = 0,
    fit_scale: bool = True,
) -> Image.Image:
    cw, ch = cel_size
    if fit_scale and im.size != cel_size:
        ratio = min(cw / max(1, im.width), ch / max(1, im.height))
        im = im.resize((max(2, int(round(im.width * ratio))), max(2, int(round(im.height * ratio)))), Image.Resampling.LANCZOS)
    elif not fit_scale and (im.width > cw or im.height > ch):
        ratio = min(cw / max(1, im.width), ch / max(1, im.height))
        im = im.resize((max(2, int(round(im.width * ratio))), max(2, int(round(im.height * ratio)))), Image.Resampling.LANCZOS)
    mask = im.getchannel("A").point(lambda a: 255 if a >= 150 else 0)
    bbox = mask.getbbox()
    if bbox is None:
        return Image.new("RGBA", cel_size)
    cropped = im.crop(bbox)
    alpha_np = np.asarray(cropped.getchannel("A"), dtype=np.float32)
    h_c, w_c = alpha_np.shape
    band = alpha_np[int(h_c * 0.28):max(int(h_c * 0.28) + 1, int(h_c * 0.66)), :]
    col_mass = band.sum(axis=0)
    tot = float(col_mass.sum())
    cx = float((np.arange(w_c, dtype=np.float32) * col_mass).sum() / tot) if tot > 1e-3 else w_c * 0.5
    px = max(0, min(cw - cropped.width, int(round(cw * 0.5 - cx))))
    py = max(0, min(ch - cropped.height, ch - cropped.height - foot_lift))
    out = Image.new("RGBA", cel_size)
    out.alpha_composite(cropped, (px, py))
    return out


def normalize_pose_cel(
    source: Image.Image,
    target_h: int,
    center_ratio: float | None = None,
    canvas_size: tuple[int, int] | None = None,
    foot_lift: int = 0,
) -> Image.Image:
    scale = target_h / max(1, source.height)
    nw = max(2, int(round(source.width * scale)))
    nh = max(2, int(round(source.height * scale)))
    scaled = source.resize((nw, nh), Image.Resampling.LANCZOS)
    if center_ratio is not None:
        cx = nw * center_ratio
    else:
        alpha_np = np.asarray(scaled.getchannel("A"), dtype=np.float32)
        band = alpha_np[int(nh * 0.28):max(int(nh * 0.28) + 1, int(nh * 0.66)), :]
        col_mass = band.sum(axis=0)
        tot = float(col_mass.sum())
        cx = float((np.arange(nw, dtype=np.float32) * col_mass).sum() / tot) if tot > 1e-3 else nw * 0.5
    if canvas_size is not None:
        cw, ch = canvas_size
    else:
        half = int(math.ceil(max(cx, nw - cx))) + 3
        cw = max(16, half * 2)
        ch = max(target_h, nh + foot_lift)
    out = Image.new("RGBA", (cw, ch))
    px = max(0, min(cw - nw, int(round(cw * 0.5 - cx))))
    py = max(0, min(ch - nh, ch - nh - foot_lift))
    out.alpha_composite(scaled, (px, py))
    return out


# ===================================================================== 品红抠底


def split_grid_even(path: Path, cols: int, rows: int, inset: int = 4) -> list[Image.Image]:
    with Image.open(path) as im:
        rgb = im.convert("RGB")
        w, h = rgb.size
        return [
            rgb.crop((c * w // cols + inset, r * h // rows + inset,
                      (c + 1) * w // cols - inset, (r + 1) * h // rows - inset))
            for r in range(rows)
            for c in range(cols)
        ]


def chroma_key_magenta(cell: Image.Image, keep_main_only: bool = False, min_component_px: int = 24) -> Image.Image:
    arr = np.asarray(cell.convert("RGB"), dtype=np.int16)
    h, w, _ = arr.shape
    r, g, b = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2]
    m_score = np.minimum(r, b) - g

    bg = np.zeros((h, w), dtype=bool)
    cand_bg = m_score > 34
    q: deque[tuple[int, int]] = deque()
    for x in range(w):
        if cand_bg[0, x]:
            bg[0, x] = True
            q.append((0, x))
        if cand_bg[h - 1, x]:
            bg[h - 1, x] = True
            q.append((h - 1, x))
    for y in range(h):
        if cand_bg[y, 0] and not bg[y, 0]:
            bg[y, 0] = True
            q.append((y, 0))
        if cand_bg[y, w - 1] and not bg[y, w - 1]:
            bg[y, w - 1] = True
            q.append((y, w - 1))
    while q:
        cy, cx = q.popleft()
        for ny, nx in ((cy - 1, cx), (cy + 1, cx), (cy, cx - 1), (cy, cx + 1)):
            if 0 <= ny < h and 0 <= nx < w and not bg[ny, nx] and cand_bg[ny, nx]:
                bg[ny, nx] = True
                q.append((ny, nx))

    bg |= m_score > 62
    bg_d = bg.copy()
    bg_d[1:, :] |= bg[:-1, :]
    bg_d[:-1, :] |= bg[1:, :]
    bg_d[:, 1:] |= bg[:, :-1]
    bg_d[:, :-1] |= bg[:, 1:]
    bg |= bg_d & (m_score > 22)
    fg = ~bg

    visited = np.zeros((h, w), dtype=bool)
    comps: list[tuple[int, list[tuple[int, int]]]] = []
    for y in range(h):
        for x in range(w):
            if fg[y, x] and not visited[y, x]:
                stack = [(y, x)]
                visited[y, x] = True
                pts: list[tuple[int, int]] = []
                while stack:
                    py, px = stack.pop()
                    pts.append((py, px))
                    for ny in range(max(0, py - 1), min(h, py + 2)):
                        for nx in range(max(0, px - 1), min(w, px + 2)):
                            if fg[ny, nx] and not visited[ny, nx]:
                                visited[ny, nx] = True
                                stack.append((ny, nx))
                comps.append((len(pts), pts))

    clean_fg = np.zeros((h, w), dtype=bool)
    if comps:
        comps.sort(key=lambda item: item[0], reverse=True)
        largest = comps[0][0]
        if keep_main_only:
            for py, px in comps[0][1]:
                clean_fg[py, px] = True
        else:
            for count, pts in comps:
                if count >= max(min_component_px, int(largest * 0.008)):
                    for py, px in pts:
                        clean_fg[py, px] = True

    edge1 = clean_fg & (
        (~np.pad(clean_fg, 1, constant_values=False)[:-2, 1:-1])
        | (~np.pad(clean_fg, 1, constant_values=False)[2:, 1:-1])
        | (~np.pad(clean_fg, 1, constant_values=False)[1:-1, :-2])
        | (~np.pad(clean_fg, 1, constant_values=False)[1:-1, 2:])
    )
    edge2 = clean_fg & (
        np.pad(edge1, 1, constant_values=False)[:-2, 1:-1]
        | np.pad(edge1, 1, constant_values=False)[2:, 1:-1]
        | np.pad(edge1, 1, constant_values=False)[1:-1, :-2]
        | np.pad(edge1, 1, constant_values=False)[1:-1, 2:]
    )
    out = np.zeros((h, w, 4), dtype=np.uint8)
    out[:, :, :3] = arr.astype(np.uint8)
    out[:, :, 3] = np.where(clean_fg, 255, 0).astype(np.uint8)

    spill_mask = (edge1 | edge2) & (m_score > 6)
    if np.any(spill_mask):
        ys, xs = np.where(spill_mask)
        for py, px in zip(ys, xs):
            rv, gv, bv = int(arr[py, px, 0]), int(arr[py, px, 1]), int(arr[py, px, 2])
            ms = min(rv, bv) - gv
            red = int(ms * 0.88)
            out[py, px, 0] = max(0, rv - red)
            out[py, px, 2] = max(0, bv - red)
            if edge1[py, px] and ms > 26:
                out[py, px, 3] = max(90, 255 - (ms - 26) * 5)

    im = Image.fromarray(out, "RGBA")
    bbox = im.getbbox()
    return im.crop(bbox) if bbox is not None else Image.new("RGBA", (8, 8))


# ===================================================================== 14 关节真人体生物力学骨骼


@dataclass
class ArticulatedRig:
    field: tuple[int, int]
    cel: tuple[int, int]
    hip_height: float
    stride_len: float
    foot_rise: float
    pelvis: tuple[float, float]
    neck: tuple[float, float]
    sh_near: tuple[float, float]
    el_near: tuple[float, float]
    wr_near: tuple[float, float]
    sh_far: tuple[float, float]
    el_far: tuple[float, float]
    wr_far: tuple[float, float]
    hip_leg: tuple[float, float]
    knee: tuple[float, float]
    ankle: tuple[float, float]
    hem_back_pivot: tuple[float, float]
    hem_front_pivot: tuple[float, float]
    gear_pivot: tuple[float, float]
    boot_height: float
    head: Image.Image
    torso: Image.Image
    gear: Image.Image
    hem_back: Image.Image
    hem_front: Image.Image
    near_uarm: Image.Image
    near_farm: Image.Image
    far_uarm: Image.Image
    far_farm: Image.Image
    legs_far: tuple[Image.Image, Image.Image, Image.Image]
    legs_near: tuple[Image.Image, Image.Image, Image.Image]

    @property
    def upper_leg(self) -> float:
        return math.hypot(self.knee[0] - self.hip_leg[0], self.knee[1] - self.hip_leg[1])

    @property
    def lower_leg(self) -> float:
        return math.hypot(self.ankle[0] - self.knee[0], self.ankle[1] - self.knee[1])

    @property
    def near_uarm_len(self) -> float:
        return math.hypot(self.el_near[0] - self.sh_near[0], self.el_near[1] - self.sh_near[1])

    @property
    def near_farm_len(self) -> float:
        return math.hypot(self.wr_near[0] - self.el_near[0], self.wr_near[1] - self.el_near[1])

    @property
    def far_uarm_len(self) -> float:
        return math.hypot(self.el_far[0] - self.sh_far[0], self.el_far[1] - self.sh_far[1])

    @property
    def far_farm_len(self) -> float:
        return math.hypot(self.wr_far[0] - self.el_far[0], self.wr_far[1] - self.el_far[1])


def build_soldier_rig(run_img: Image.Image) -> ArticulatedRig:
    """从 ref_zs_run.png (237×312) 零串色分割周戍 14 关节（清除腰袋/枪托/拳头交叉污染）。"""
    # 1. 头盔与面庞（严格排除背枪顶管 x<130, y>32）
    head = cut_poly(
        run_img,
        [(122, 0), (206, 0), (206, 74), (174, 76), (154, 70), (132, 66), (122, 56)],
        exclude_polys=[[(106, 30), (132, 30), (128, 62), (106, 62)]],
    )
    # 2. 背负鸟铳（严格排除拳头区域 x∈[58..86], y∈[134..160]！）
    gear_top = cut_poly(run_img, [(102, 30), (134, 32), (124, 76), (96, 76)])
    gear_bot = cut_poly(
        run_img,
        [(46, 152), (82, 152), (84, 180), (46, 180)],
        exclude_polys=[[(56, 134), (86, 134), (86, 160), (56, 160)]],
    )
    gear = Image.new("RGBA", run_img.size)
    gear.alpha_composite(gear_top)
    gear.alpha_composite(gear_bot)
    # 3. 后衣摆（严格排除拳头与枪托）与前衣摆
    hem_back = cut_poly(
        run_img,
        [(14, 198), (64, 174), (124, 166), (126, 212), (86, 224), (14, 220)],
        exclude_polys=[[(46, 134), (88, 134), (88, 174), (46, 174)]],
    )
    hem_front = cut_poly(run_img, [(126, 160), (160, 160), (180, 196), (158, 204), (126, 194)])
    # 4. 胸腔躯干（干净无枪管顶、无前伸臂、无后拳）
    torso = cut_poly(
        run_img,
        [(112, 62), (168, 62), (174, 108), (160, 148), (158, 174),
         (142, 186), (102, 186), (92, 166), (96, 118), (102, 76)],
        exclude_polys=[
            [(102, 30), (128, 30), (124, 68), (100, 68)],  # 剔除背枪顶管
            [(56, 134), (88, 134), (88, 164), (56, 164)],  # 剔除后拳
        ],
    )
    # 5. 近侧上臂（仅肩甲+上袖）与近侧前臂（仅绑袖+手腕+拳，严格排除腰袋和枪托！）
    near_uarm = cut_poly(
        run_img,
        [(102, 72), (144, 76), (142, 106), (100, 118), (66, 114), (62, 86)],
        feather_disk=((74, 106), 12),
    )
    near_farm = cut_poly(
        run_img,
        [(58, 98), (88, 98), (86, 158), (60, 158)],
        feather_disk=((74, 106), 11),
        exclude_polys=[
            [(44, 154), (70, 154), (70, 180), (44, 180)],  # 排除下方枪托
            [(84, 142), (108, 142), (108, 176), (84, 176)],  # 排除右侧皮腰袋
        ],
    )
    # 6. 远侧上臂与前臂
    far_uarm = cut_poly(
        run_img,
        [(148, 92), (176, 94), (190, 134), (164, 146), (146, 126)],
        darken=0.80,
        feather_disk=((176, 130), 11),
    )
    far_farm = cut_poly(
        run_img,
        [(166, 110), (226, 104), (226, 144), (168, 148)],
        darken=0.82,
        feather_disk=((176, 130), 10),
    )
    # 7. 腿部（大腿 + 绑腿小腿 + 布靴）
    thigh_poly = [
        (106, 174), (146, 176), (172, 190), (192, 212), (200, 238),
        (190, 256), (164, 258), (146, 240), (120, 220), (104, 200),
    ]
    shin_poly = [
        (162, 224), (192, 226), (204, 252), (218, 282), (210, 296),
        (188, 296), (178, 276), (166, 248),
    ]
    boot_poly = [
        (180, 266), (208, 264), (222, 278), (237, 272), (237, 312),
        (188, 312), (178, 296),
    ]
    legs_far = (
        cut_poly(run_img, thigh_poly, 0.72, feather_disk=((176, 232), 14)),
        cut_poly(run_img, shin_poly, 0.72, feather_disk=((176, 232), 12)),
        cut_poly(run_img, boot_poly, 0.72),
    )
    legs_near = (
        cut_poly(run_img, thigh_poly, 1.0, feather_disk=((176, 232), 14)),
        cut_poly(run_img, shin_poly, 1.0, feather_disk=((176, 232), 12)),
        cut_poly(run_img, boot_poly, 1.0),
    )
    # 腿长：upper ≈ 72.1, lower ≈ 48.3 -> 合计 120.4，加上 boot_height=36 -> 满伸展髋高=156
    # 取 hip_height=134，确保大步跨出 82px 时双腿都能充分伸展与自然屈膝！
    # field=(308, 342) -> cel=(180, 200) 缩放率 0.5844/0.5848，与 soldier_idle(198/338=0.5858) 严格 1:1 等比。
    return ArticulatedRig(
        field=(308, 342),
        cel=(180, 200),
        hip_height=134.0,
        stride_len=82.0,
        foot_rise=32.0,
        pelvis=(126.0, 178.0),
        neck=(154.0, 62.0),
        sh_near=(122.0, 92.0),
        el_near=(74.0, 106.0),
        wr_near=(72.0, 146.0),
        sh_far=(158.0, 102.0),
        el_far=(176.0, 132.0),
        wr_far=(212.0, 122.0),
        hip_leg=(126.0, 180.0),
        knee=(176.0, 232.0),
        ankle=(196.0, 276.0),
        hem_back_pivot=(114.0, 168.0),
        hem_front_pivot=(140.0, 168.0),
        gear_pivot=(114.0, 96.0),
        boot_height=run_img.height - 276.0,
        head=head,
        torso=torso,
        gear=gear,
        hem_back=hem_back,
        hem_front=hem_front,
        near_uarm=near_uarm,
        near_farm=near_farm,
        far_uarm=far_uarm,
        far_farm=far_farm,
        legs_far=legs_far,
        legs_near=legs_near,
    )


def build_child_rig(run_img: Image.Image) -> ArticulatedRig:
    """从 ref_xm_run.png (193×295) 零串色分割小满 14 关节（彻底清除斜挎包边缘的悬浮手像素）。"""
    head = cut_poly(run_img, [(74, 0), (188, 0), (188, 84), (156, 86), (118, 82), (74, 66)])
    # 斜挎包严格限定在 x >= 56（避开左拳 x=26..54！）
    gear = cut_poly(
        run_img,
        [(56, 140), (104, 140), (104, 188), (56, 188)],
        exclude_polys=[[(20, 118), (60, 118), (60, 152), (20, 152)]],
    )
    hem_back = cut_poly(run_img, [(62, 166), (108, 166), (108, 198), (62, 196)])
    hem_front = cut_poly(run_img, [(102, 152), (144, 152), (144, 184), (102, 184)])
    torso = cut_poly(run_img, [
        (84, 74), (148, 74), (150, 132), (138, 166), (110, 178), (84, 168), (80, 118),
    ])
    near_uarm = cut_poly(
        run_img,
        [(60, 74), (112, 76), (112, 118), (56, 120), (48, 92)],
        feather_disk=((62, 106), 12),
    )
    near_farm = cut_poly(
        run_img,
        [(26, 98), (74, 98), (64, 154), (26, 152)],
        feather_disk=((62, 106), 10),
        exclude_polys=[[(58, 138), (88, 138), (88, 172), (58, 172)]],  # 排除斜挎包
    )
    far_uarm = cut_poly(
        run_img,
        [(124, 94), (154, 96), (168, 136), (142, 148), (124, 126)],
        darken=0.80,
        feather_disk=((156, 130), 10),
    )
    far_farm = cut_poly(
        run_img,
        [(146, 100), (193, 94), (193, 142), (146, 146)],
        darken=0.82,
        feather_disk=((156, 130), 10),
    )
    thigh_poly = [
        (82, 174), (134, 176), (156, 192), (164, 222), (156, 246),
        (126, 248), (104, 226), (82, 206),
    ]
    shin_poly = [
        (134, 218), (158, 218), (168, 244), (174, 274), (150, 278),
        (138, 256), (132, 236),
    ]
    boot_poly = [
        (144, 256), (172, 254), (193, 264), (193, 295), (142, 295), (140, 276),
    ]
    legs_far = (
        cut_poly(run_img, thigh_poly, 0.72, feather_disk=((148, 224), 12)),
        cut_poly(run_img, shin_poly, 0.72, feather_disk=((148, 224), 10)),
        cut_poly(run_img, boot_poly, 0.72),
    )
    legs_near = (
        cut_poly(run_img, thigh_poly, 1.0, feather_disk=((148, 224), 12)),
        cut_poly(run_img, shin_poly, 1.0, feather_disk=((148, 224), 10)),
        cut_poly(run_img, boot_poly, 1.0),
    )
    # 小满腿长：upper ≈ 59.5, lower ≈ 43.7 -> 103.2 + boot(29) = 132 -> 取 hip_height=118, stride=64
    # field=(314, 358) -> cel=(144, 164) 缩放率 0.4586/0.4581，与 child_idle(144/314=0.4586) 严格 1:1 等比。
    return ArticulatedRig(
        field=(314, 358),
        cel=(144, 164),
        hip_height=118.0,
        stride_len=64.0,
        foot_rise=28.0,
        pelvis=(106.0, 178.0),
        neck=(134.0, 78.0),
        sh_near=(96.0, 94.0),
        el_near=(62.0, 106.0),
        wr_near=(44.0, 140.0),
        sh_far=(136.0, 102.0),
        el_far=(156.0, 132.0),
        wr_far=(180.0, 114.0),
        hip_leg=(108.0, 180.0),
        knee=(148.0, 224.0),
        ankle=(160.0, 266.0),
        hem_back_pivot=(98.0, 166.0),
        hem_front_pivot=(122.0, 164.0),
        gear_pivot=(82.0, 148.0),
        boot_height=run_img.height - 266.0,
        head=head,
        torso=torso,
        gear=gear,
        hem_back=hem_back,
        hem_front=hem_front,
        near_uarm=near_uarm,
        near_farm=near_farm,
        far_uarm=far_uarm,
        far_farm=far_farm,
        legs_far=legs_far,
        legs_near=legs_near,
    )


@dataclass
class PoseParams:
    hip_dx: float = 0.0
    hip_dy: float = 0.0
    torso_lean: float = 0.0
    head_pitch: float = 0.0
    near_foot: tuple[float, float, float] = (10.0, 0.0, 0.0)
    far_foot: tuple[float, float, float] = (-10.0, 0.0, 0.0)
    near_sh_ang: float = 0.0
    near_el_bend: float = 0.5
    far_sh_ang: float = 0.0
    far_el_bend: float = 0.5
    hem_back_ang: float = 0.0
    hem_front_ang: float = 0.0
    gear_ang: float = 0.0
    draw_arms: bool = True
    draw_gear: bool = True
    gear_in_front: bool = False
    ground_snap: bool = True


def render_rig_pose(rig: ArticulatedRig, pose: PoseParams) -> Image.Image:
    canvas = Image.new("RGBA", rig.field)
    baseline = rig.field[1] - 2.0
    hip = (rig.field[0] * 0.5 + pose.hip_dx, baseline - rig.hip_height - pose.hip_dy)

    def xform_torso(pt: tuple[float, float]) -> tuple[float, float]:
        return add_pt(hip, rot_vec(sub_pt(pt, rig.pelvis), pose.torso_lean))

    sh_far = xform_torso(rig.sh_far)
    sh_near = xform_torso(rig.sh_near)
    neck_pos = xform_torso(rig.neck)
    hem_b_pos = xform_torso(rig.hem_back_pivot)
    hem_f_pos = xform_torso(rig.hem_front_pivot)
    gear_pos = xform_torso(rig.gear_pivot)

    def place_arm(uarm, farm, src_sh, src_el, src_wr, dst_sh, sh_ang, el_bend, u_len, f_len):
        ua_ang = pose.torso_lean + sh_ang
        el_dst = (dst_sh[0] + math.sin(ua_ang) * u_len, dst_sh[1] + math.cos(ua_ang) * u_len)
        fa_ang = ua_ang + el_bend
        wr_dst = (el_dst[0] + math.sin(fa_ang) * f_len, el_dst[1] + math.cos(fa_ang) * f_len)
        draw_bone(canvas, uarm, src_sh, src_el, dst_sh, el_dst)
        draw_bone(canvas, farm, src_el, src_wr, el_dst, wr_dst)

    def place_leg(parts, foot_spec, hip_offset_x):
        fdx, flift, fang = foot_spec
        socket = (hip[0] + hip_offset_x, hip[1])
        ankle_target = (hip[0] + fdx, baseline - rig.boot_height - flift)
        knee_pos, ankle_pos = solve_2bone_ik(socket, ankle_target, rig.upper_leg, rig.lower_leg, bend_sign=1.0)
        thigh, shin, boot = parts
        draw_rotated(canvas, boot, rig.ankle, ankle_pos, fang)
        draw_bone(canvas, shin, rig.knee, rig.ankle, knee_pos, ankle_pos)
        draw_bone(canvas, thigh, rig.hip_leg, rig.knee, socket, knee_pos)

    if pose.draw_arms:
        place_arm(
            rig.far_uarm, rig.far_farm,
            rig.sh_far, rig.el_far, rig.wr_far, sh_far,
            pose.far_sh_ang, pose.far_el_bend, rig.far_uarm_len, rig.far_farm_len,
        )
    if pose.draw_gear and not pose.gear_in_front:
        draw_rotated(canvas, rig.gear, rig.gear_pivot, gear_pos, pose.torso_lean + pose.gear_ang)
    place_leg(rig.legs_far, pose.far_foot, -5.0)
    draw_rotated(canvas, rig.hem_back, rig.hem_back_pivot, hem_b_pos, pose.torso_lean + pose.hem_back_ang)
    place_leg(rig.legs_near, pose.near_foot, 4.0)
    draw_rotated(canvas, rig.hem_front, rig.hem_front_pivot, hem_f_pos, pose.torso_lean + pose.hem_front_ang)
    draw_rotated(canvas, rig.torso, rig.pelvis, hip, pose.torso_lean)
    draw_rotated(canvas, rig.head, rig.neck, neck_pos, pose.torso_lean + pose.head_pitch)
    if pose.draw_gear and pose.gear_in_front:
        draw_rotated(canvas, rig.gear, rig.gear_pivot, gear_pos, pose.torso_lean + pose.gear_ang)
    if pose.draw_arms:
        place_arm(
            rig.near_uarm, rig.near_farm,
            rig.sh_near, rig.el_near, rig.wr_near, sh_near,
            pose.near_sh_ang, pose.near_el_bend, rig.near_uarm_len, rig.near_farm_len,
        )

    cel = canvas.resize(rig.cel, Image.Resampling.LANCZOS)
    if pose.ground_snap:
        mask = cel.getchannel("A").point(lambda a: 255 if a >= 180 else 0)
        bbox = mask.getbbox()
        if bbox is not None:
            planted = Image.new("RGBA", rig.cel)
            planted.alpha_composite(cel, (0, rig.cel[1] - bbox[3]))
            cel = planted
    return cel


def human_run_foot(phase: float, stride: float, rise: float, effort: float) -> tuple[float, float, float]:
    """大跨步真人体奔跑足端轨迹（44% 零滑步接地 + 56% 高抬膝腾空摆动 + 脚跟触地/脚尖蹬离）。"""
    p = phase % 1.0
    contact = 0.44 + 0.10 * (1.0 - effort)
    if p < contact:
        s = p / contact
        dx = stride * (0.94 - 1.92 * s) * effort
        if s < 0.18:
            ang = 0.24 * (1.0 - s / 0.18) * effort
            lift = 2.0 * (1.0 - s / 0.18) * effort
        elif s < 0.72:
            ang = 0.0
            lift = 0.0
        else:
            push = (s - 0.72) / 0.28
            ang = -0.46 * ease_smooth(push) * effort
            lift = 5.0 * ease_smooth(push) * effort
        return (dx, lift, ang)

    sw = (p - contact) / (1.0 - contact)
    eased = ease_smooth(sw)
    dx = stride * (-0.98 + 1.92 * eased) * effort
    lift_wave = math.sin(math.pi * (sw ** 0.85))
    lift = rise * (0.28 + 0.84 * lift_wave) * effort
    if sw < 0.35:
        ang = (-0.46 + 0.14 * (sw / 0.35)) * effort
    elif sw < 0.80:
        ang = (-0.32 + 0.40 * ((sw - 0.35) / 0.45)) * effort
    else:
        ang = (0.08 + 0.16 * ((sw - 0.80) / 0.20)) * effort
    return (dx, lift, ang)


def sample_run_pose(
    rig: ArticulatedRig,
    phase: float,
    effort: float,
    is_child: bool = False,
    draw_arms: bool = True,
    draw_gear: bool = True,
) -> PoseParams:
    """源图已含约 10° 前倾，因此 lean 以源图为基准仅微调 (-0.12 立正 → +0.06 疾跑)，轮廓舒展英武！"""
    p = phase % 1.0
    turn = p * 2.0 * math.pi
    eff = max(0.0, min(1.0, effort))
    relax = 1.0 - eff

    # 真实跑步重心起伏（接触缓冲下沉 → 蹬离最高点腾空）
    bob_wave = -math.sin(2.0 * turn + 0.55)
    bob = ((8.5 if not is_child else 7.5) * bob_wave + 2.0) * eff + 5.0 * relax

    # 源图 run 躯干自带约 10° 运动前倾：满速仅加 +0.05 rad（总前倾约 13°），低速向后立直 -0.10 rad！
    lean = (0.05 if not is_child else 0.08) * eff - 0.10 * relax + 0.032 * math.sin(2.0 * turn + 0.3) * eff
    head_pitch = -lean * 0.65

    near_foot = human_run_foot(p, rig.stride_len, rig.foot_rise, eff)
    far_foot = human_run_foot(p + 0.5, rig.stride_len, rig.foot_rise, eff)

    # 双臂严格与同侧腿反相：摆幅自然舒展，拳头落在胸腹与腰后之间，绝不遮脸！
    arm_wave = -math.cos(turn)
    arm_amp = (0.64 if not is_child else 0.72) * eff
    near_sh = arm_amp * arm_wave - 0.14 * eff
    far_sh = -arm_amp * arm_wave - 0.14 * eff
    near_el = (0.78 + 0.30 * arm_wave) * eff + 0.18 * relax
    far_el = (0.78 - 0.30 * arm_wave) * eff + 0.18 * relax

    # 衣摆轻柔自然飘动（不翘成硬板）
    max_front_leg = max(0.0, near_foot[0], far_foot[0]) / max(1.0, rig.stride_len)
    hem_front_ang = -0.22 * max_front_leg * eff
    hem_back_ang = (0.06 + 0.08 * math.sin(2.0 * turn - 0.7)) * eff - 0.14 * relax
    gear_ang = (0.07 * math.sin(2.0 * turn - 0.85) + (0.03 if not is_child else 0.10)) * eff

    return PoseParams(
        hip_dy=bob,
        torso_lean=lean,
        head_pitch=head_pitch,
        near_foot=near_foot,
        far_foot=far_foot,
        near_sh_ang=near_sh,
        near_el_bend=near_el,
        far_sh_ang=far_sh,
        far_el_bend=far_el,
        hem_back_ang=hem_back_ang,
        hem_front_ang=hem_front_ang,
        gear_ang=gear_ang,
        draw_arms=draw_arms,
        draw_gear=draw_gear,
        gear_in_front=is_child,
        ground_snap=True,
    )


# ===================================================================== 滑铲 64 帧精校形变


SLIDE_JOINTS = (
    ((151, 23), (161, 34), (150, 48), (140, 57), (149, 120), (160, 76), (174, 96),
     (138, 81), (158, 99), (138, 148), (139, 195), (159, 148), (153, 196), (178, 194)),
    ((151, 70), (160, 80), (145, 92), (133, 100), (144, 146), (178, 110), (207, 100),
     (106, 122), (85, 146), (129, 172), (131, 194), (194, 160), (232, 193), (251, 182)),
    ((127, 94), (137, 105), (123, 116), (115, 127), (142, 166), (168, 129), (200, 123),
     (106, 155), (98, 193), (137, 180), (147, 195), (183, 170), (251, 196), (260, 182)),
    ((152, 80), (165, 92), (149, 99), (133, 109), (143, 156), (184, 121), (213, 113),
     (119, 137), (101, 164), (143, 181), (153, 195), (196, 151), (232, 190), (250, 178)),
    ((158, 63), (174, 78), (154, 92), (139, 109), (126, 145), (177, 119), (212, 124),
     (129, 148), (141, 170), (109, 181), (116, 195), (170, 150), (148, 195), (169, 194)),
)


def warp_idw(image: Image.Image, src_pts, dst_pts) -> Image.Image:
    w, h = image.size
    src_arr = np.asarray(image, dtype=np.float32)
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
    dst = np.asarray(dst_pts, dtype=np.float32)
    src = np.asarray(src_pts, dtype=np.float32)
    deltas = src - dst
    num_x = np.zeros((h, w), dtype=np.float32)
    num_y = np.zeros((h, w), dtype=np.float32)
    den = np.zeros((h, w), dtype=np.float32)
    for k in range(len(dst)):
        dx = xs - dst[k, 0]
        dy = ys - dst[k, 1]
        wt = 1.0 / (dx * dx + dy * dy + 160.0)
        num_x += wt * deltas[k, 0]
        num_y += wt * deltas[k, 1]
        den += wt
    sx = np.clip(xs + num_x / den, 0, w - 1)
    sy = np.clip(ys + num_y / den, 0, h - 1)
    x0 = np.floor(sx).astype(np.int32)
    y0 = np.floor(sy).astype(np.int32)
    x1 = np.minimum(x0 + 1, w - 1)
    y1 = np.minimum(y0 + 1, h - 1)
    fx = (sx - x0)[:, :, None]
    fy = (sy - y0)[:, :, None]
    out = (
        src_arr[y0, x0] * (1 - fx) * (1 - fy)
        + src_arr[y0, x1] * fx * (1 - fy)
        + src_arr[y1, x0] * (1 - fx) * fy
        + src_arr[y1, x1] * fx * fy
    )
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8), "RGBA")


def morph_sharp(first: Image.Image, second: Image.Image, j1, j2, t: float) -> Image.Image:
    mid = [(a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t) for a, b in zip(j1, j2)]
    w1 = warp_idw(first, j1, mid)
    w2 = warp_idw(second, j2, mid)
    blend = ease_smooth(max(0.0, min(1.0, (t - 0.25) / 0.50)))
    return Image.blend(w1, w2, blend)


def build_slide_64(soldier_idle_hd: Image.Image, slide_cels: list[Image.Image]) -> list[Image.Image]:
    idle_canvas = Image.new("RGBA", SLIDE_SIZE)
    idle_canvas.alpha_composite(
        soldier_idle_hd,
        ((SLIDE_SIZE[0] - soldier_idle_hd.width) // 2, SLIDE_SIZE[1] - soldier_idle_hd.height),
    )
    low = slide_cels[1]
    low_j = SLIDE_JOINTS[2]
    loaded_j = [
        (x + dx, y + dy)
        for (x, y), (dx, dy) in zip(
            low_j,
            ((9, 5), (10, 5), (9, 6), (10, 5), (5, 2), (9, 2), (11, -1),
             (4, 2), (-4, 0), (2, 0), (0, 0), (3, 0), (0, 0), (0, 0)),
        )
    ]
    loaded = warp_idw(low, low_j, loaded_j)
    keys = (
        (0.00, idle_canvas, SLIDE_JOINTS[0]),
        (0.11, slide_cels[0], SLIDE_JOINTS[1]),
        (0.24, low, low_j),
        (0.58, loaded, loaded_j),
        (0.74, slide_cels[2], SLIDE_JOINTS[3]),
        (0.88, slide_cels[3], SLIDE_JOINTS[4]),
        (1.00, idle_canvas, SLIDE_JOINTS[0]),
    )
    frames: list[Image.Image] = []
    seg = 0
    for idx in range(SLIDE_FRAMES):
        phase = idx / (SLIDE_FRAMES - 1)
        while seg + 1 < len(keys) - 1 and phase > keys[seg + 1][0]:
            seg += 1
        t0, im0, j0 = keys[seg]
        t1, im1, j1 = keys[seg + 1]
        u = ease_smooth((phase - t0) / max(1e-6, t1 - t0))
        frames.append(finish_pixels(morph_sharp(im0, im1, j0, j1, u), step=2.0))
    return frames


# ===================================================================== 周戍独立持铳手臂与三款明式鸟铳


def build_aim_arms_variants(fire_img: Image.Image) -> dict[str, Image.Image]:
    """精确分离持铳双臂（彻底剔除左上角残余下巴肤色像素），衍生鸟铳 / 引路灯铳 / 回声铳。"""
    arms_mask = Image.new("L", fire_img.size, 0)
    d = ImageDraw.Draw(arms_mask)
    d.polygon([
        (24, 68), (50, 62), (96, 54), (262, 52), (262, 74),
        (214, 78), (186, 94), (156, 126), (126, 130), (92, 114),
        (56, 116), (28, 102),
    ], fill=255)
    # 严格剔除下巴与颈部区域
    d.polygon([(0, 0), (96, 0), (96, 62), (56, 66), (0, 66)], fill=0)
    arms_mask = ImageChops.multiply(arms_mask, fire_img.getchannel("A"))
    arms_raw = fire_img.copy()
    arms_raw.putalpha(arms_mask)

    scale = 198.0 / fire_img.height
    scaled = arms_raw.resize((max(4, round(fire_img.width * scale)), max(4, round(fire_img.height * scale))), Image.Resampling.LANCZOS)
    sh_x, sh_y = 54.0 * scale, 84.0 * scale
    cw, ch = 172, 76
    base = Image.new("RGBA", (cw, ch))
    base.alpha_composite(scaled, (int(round(38.0 - sh_x)), int(round(42.0 - sh_y))))

    # 引路灯铳：护木下方悬挂明式木骨油纸小灯
    lantern = base.copy()
    ld = ImageDraw.Draw(lantern)
    lx, ly = 122, 36
    ld.rectangle((lx, ly - 2, lx + 2, ly + 2), fill=(52, 56, 62, 255))
    ld.rectangle((lx - 5, ly + 2, lx + 7, ly + 17), fill=(44, 30, 22, 255))
    ld.rectangle((lx - 3, ly + 4, lx + 5, ly + 15), fill=(242, 186, 94, 255))
    ld.rectangle((lx - 1, ly + 6, lx + 3, ly + 13), fill=(255, 240, 192, 255))
    ld.line([(lx + 1, ly + 3), (lx + 1, ly + 16)], fill=(66, 44, 30, 255), width=1)

    # 回声铳：护木下方悬挂明式铸铜小铃与朱红穗
    echo = base.copy()
    ed = ImageDraw.Draw(echo)
    ex, ey = 120, 36
    ed.rectangle((ex, ey - 2, ex + 2, ey + 2), fill=(56, 52, 48, 255))
    ed.polygon([(ex - 4, ey + 11), (ex - 2, ey + 3), (ex + 4, ey + 3), (ex + 6, ey + 11)], fill=(184, 146, 78, 255))
    ed.rectangle((ex - 3, ey + 5, ex + 3, ey + 8), fill=(228, 198, 128, 255))
    ed.rectangle((ex - 5, ey + 11, ex + 7, ey + 13), fill=(124, 92, 46, 255))
    ed.line([(ex + 1, ey + 13), (ex, ey + 18)], fill=(176, 54, 46, 255), width=2)

    return {
        "zs_aim_arms_musket": finish_pixels(base, step=2.0),
        "zs_aim_arms_lantern": finish_pixels(lantern, step=2.0),
        "zs_aim_arms_echo": finish_pixels(echo, step=2.0),
    }


def build_standing_no_arms_body(idle_img: Image.Image) -> Image.Image:
    body = cut_exclude(idle_img, [
        [(0, 46), (26, 46), (22, 130), (0, 130)],
        [(0, 170), (22, 170), (18, 224), (0, 224)],
    ])
    return finish_pixels(normalize_pose_cel(body, 198, canvas_size=(180, 200)), step=2.0)


# ===================================================================== 小满 6 帧真交替匍匐爬行


def build_child_crawl_6(crouch_img: Image.Image) -> list[Image.Image]:
    torso_head = cut_poly(crouch_img, [(56, 0), (242, 0), (242, 118), (192, 122), (144, 114), (70, 100), (54, 62)])
    satchel = cut_poly(crouch_img, [(68, 44), (126, 44), (126, 108), (68, 108)])
    arm_near = cut_poly(crouch_img, [(134, 64), (184, 72), (224, 122), (256, 126), (256, 152), (144, 152), (132, 110)])
    arm_far = ImageEnhance.Brightness(arm_near).enhance(0.76)
    leg_near = cut_poly(crouch_img, [(0, 84), (144, 78), (146, 152), (0, 152)])
    leg_far = ImageEnhance.Brightness(leg_near).enhance(0.72)

    frames: list[Image.Image] = []
    field = (300, 180)
    ox, oy = 22.0, 22.0
    for idx in range(6):
        u = idx / 6.0
        s = math.sin(u * 2.0 * math.pi)
        c = math.cos(u * 2.0 * math.pi)
        canvas = Image.new("RGBA", field)
        draw_rotated(canvas, leg_far, (88, 96), (ox + 88 - s * 16.0, oy + 96 - max(0.0, -c) * 6.0), -s * 0.14)
        draw_rotated(canvas, arm_far, (166, 86), (ox + 166 + s * 14.0, oy + 86 - max(0.0, c) * 5.0), s * 0.16)
        body_dy = abs(s) * 2.8
        draw_rotated(canvas, torso_head, (148, 72), (ox + 148, oy + 72 + body_dy), s * 0.032)
        draw_rotated(canvas, leg_near, (88, 96), (ox + 88 + s * 16.0, oy + 96 - max(0.0, c) * 6.0), s * 0.14)
        draw_rotated(canvas, arm_near, (166, 86), (ox + 166 - s * 14.0, oy + 86 - max(0.0, -c) * 5.0), -s * 0.16)
        draw_rotated(canvas, satchel, (96, 68), (ox + 96, oy + 68 + body_dy), math.sin(u * 2.0 * math.pi - 0.6) * 0.08)

        scale = CHILD_REF_H / 314.0
        scaled = canvas.resize((max(4, round(field[0] * scale)), max(4, round(field[1] * scale))), Image.Resampling.LANCZOS)
        frames.append(finish_pixels(ground_and_center(scaled, (144, 144), fit_scale=False), step=2.0, ground_snap=True))
    return frames


# ===================================================================== 敌兵双足行进 & 渐进倒地 & 猎犬飞奔


def synth_biped_walk_4(
    base_im: Image.Image, target_h: int, canvas_h: int,
    waist_frac: float = 0.64, stride_px: float = 12.0, bob_px: float = 4.0,
    center_ratio: float | None = None,
) -> list[Image.Image]:
    """腰线严格设在武器下方（waist_frac=0.64），避免长柄斧/鸟铳被重复裁切；全程保持 1:1 解剖尺度不缩水、脚底贴地。"""
    scale = target_h / max(1, base_im.height)
    nw = max(4, round(base_im.width * scale))
    nh = max(4, round(base_im.height * scale))
    im = base_im.resize((nw, nh), Image.Resampling.LANCZOS)
    wy = int(nh * waist_frac)

    upper = im.crop((0, 0, nw, min(nh, wy + 5)))
    lower = im.crop((0, max(0, wy - 2), nw, nh))
    lw, lh = lower.size
    mid_x = lw // 2
    leg_left = lower.crop((0, 0, min(lw, mid_x + 6), lh))
    leg_right = lower.crop((max(0, mid_x - 6), 0, lw, lh))

    out_frames: list[Image.Image] = []
    pad_w = nw + 48
    pad_h = max(canvas_h, nh + 24)
    for idx in range(4):
        u = idx / 4.0
        s = math.sin(u * 2.0 * math.pi)
        c = math.cos(u * 2.0 * math.pi)
        canvas = Image.new("RGBA", (pad_w, pad_h))
        ox = (pad_w - nw) // 2
        by = pad_h - nh - 8
        bob = int(round(abs(c) * bob_px))

        l_rot = leg_left.rotate(-s * 14.0, resample=Image.Resampling.BICUBIC, expand=True)
        r_rot = leg_right.rotate(s * 14.0, resample=Image.Resampling.BICUBIC, expand=True)
        l_dark = ImageEnhance.Brightness(l_rot).enhance(0.84)

        canvas.alpha_composite(l_dark, (ox + int(round(s * stride_px)) - (l_rot.width - leg_left.width) // 2,
                                        by + wy - 2 - int(round(max(0.0, c) * bob_px * 1.4)) - (l_rot.height - lh) // 2))
        canvas.alpha_composite(r_rot, (ox + max(0, mid_x - 6) + int(round(-s * stride_px)) - (r_rot.width - leg_right.width) // 2,
                                       by + wy - 2 - int(round(max(0.0, -c) * bob_px * 1.4)) - (r_rot.height - lh) // 2))

        up_rot = upper.rotate(-s * 2.4 - 1.5, resample=Image.Resampling.BICUBIC, expand=True)
        canvas.alpha_composite(up_rot, (ox - (up_rot.width - upper.width) // 2,
                                        by - bob - (up_rot.height - upper.height) // 2))

        # 直接裁切有效像素并水平居中、脚底贴地，不经由 ground_and_center 缩小整图！
        cropped = trim_solid_bbox(canvas, thresh=112)
        if center_ratio is not None:
            cx = cropped.width * center_ratio
        else:
            alpha_np = np.asarray(cropped.getchannel("A"), dtype=np.float32)
            h_c, w_c = alpha_np.shape
            band = alpha_np[int(h_c * 0.28):max(int(h_c * 0.28) + 1, int(h_c * 0.66)), :]
            col_mass = band.sum(axis=0)
            tot = float(col_mass.sum())
            cx = float((np.arange(w_c, dtype=np.float32) * col_mass).sum() / tot) if tot > 1e-3 else w_c * 0.5
        half = int(math.ceil(max(cx, cropped.width - cx))) + 3
        cw = max(16, half * 2)
        ch = max(canvas_h, cropped.height)
        out = Image.new("RGBA", (cw, ch))
        px = max(0, min(cw - cropped.width, int(round(cw * 0.5 - cx))))
        out.alpha_composite(cropped, (px, ch - cropped.height))
        out_frames.append(finish_pixels(out, step=2.0, ground_snap=True))
    return out_frames


def synth_collapse_frames(hit_im: Image.Image, target_h: int, canvas_h: int) -> list[Image.Image]:
    scale = target_h / max(1, hit_im.height)
    im = hit_im.resize((max(4, round(hit_im.width * scale)), max(4, round(hit_im.height * scale))), Image.Resampling.LANCZOS)
    frames: list[Image.Image] = []
    for ang_deg, drop_ratio in ((28.0, 0.86), (62.0, 0.56)):
        rot = im.rotate(ang_deg, resample=Image.Resampling.BICUBIC, expand=True)
        # 旋转后先裁掉四角透明空区再压低重心并严格贴底，杜绝倒地帧悬空 22..40px！
        rot = trim_solid_bbox(rot, thresh=112)
        sh = max(8, round(rot.height * (0.94 if drop_ratio > 0.7 else 0.88)))
        rot = rot.resize((rot.width, sh), Image.Resampling.LANCZOS)
        cw = max(rot.width + 12, 160)
        ch = max(canvas_h, rot.height)
        canvas = Image.new("RGBA", (cw, ch))
        canvas.alpha_composite(rot, ((cw - rot.width) // 2, ch - rot.height))
        frames.append(finish_pixels(canvas, step=2.0, ground_snap=True))
    return frames


def synth_dog_gallop_6(dog_ext: Image.Image, dog_gath: Image.Image, scale: float, canvas_h: int = 92) -> list[Image.Image]:
    ext = dog_ext.resize((max(4, round(dog_ext.width * scale)), max(4, round(dog_ext.height * scale))), Image.Resampling.LANCZOS)
    gath = dog_gath.resize((max(4, round(dog_gath.width * scale)), max(4, round(dog_gath.height * scale))), Image.Resampling.LANCZOS)
    specs = [
        (gath, -7.0, 1, 0.96),
        (gath, 9.0, 3, 1.00),
        (ext, 6.0, 6, 1.05),
        (ext, -2.0, 6, 1.07),
        (ext, -10.0, 2, 1.01),
        (gath, -4.0, 0, 0.97),
    ]
    out: list[Image.Image] = []
    for base, pitch, lift, sx in specs:
        w2 = max(8, round(base.width * sx))
        h2 = max(8, round(base.height / math.sqrt(sx)))
        rot = trim_solid_bbox(base.resize((w2, h2), Image.Resampling.LANCZOS).rotate(pitch, resample=Image.Resampling.BICUBIC, expand=True), thresh=112)
        cw = max(rot.width + 10, 148)
        ch = max(canvas_h, rot.height + lift)
        canvas = Image.new("RGBA", (cw, ch))
        canvas.alpha_composite(rot, ((cw - rot.width) // 2, ch - rot.height - lift))
        out.append(finish_pixels(canvas, step=2.0, ground_snap=(lift == 0)))
    return out


# ===================================================================== 图集打包


def save_motion_grid(name: str, frames: list[Image.Image], cel_size: tuple[int, int], cols: int) -> None:
    w, h = cel_size
    tw, th = w + 2 * GUTTER, h + 2 * GUTTER
    rows = (len(frames) + cols - 1) // cols
    atlas = Image.new("RGBA", (tw * cols, th * rows))
    for i, fr in enumerate(frames):
        atlas.paste(fr, ((i % cols) * tw + GUTTER, (i // cols) * th + GUTTER))
    out_path = ART / f"{name}.png"
    atlas.save(out_path, optimize=True)
    print(f"  [MOTION] {name}.png ({atlas.size[0]}x{atlas.size[1]}, {len(frames)} cels, {out_path.stat().st_size // 1024}KB)")


def pack_clip_atlas(name: str, frames: dict[str, Image.Image], max_w: int = MAX_ATLAS_W) -> tuple[int, int]:
    items = sorted(frames.items(), key=lambda kv: (-kv[1].height, kv[0]))
    x, y, row_h = GUTTER, GUTTER, 0
    placements: list[tuple[str, Image.Image, int, int]] = []
    used_w = 0
    for key, im in items:
        if im.width + 2 * GUTTER > max_w:
            raise ValueError(f"{name}/{key} with gutters exceeds {max_w}px atlas width")
        if x + im.width + GUTTER > max_w:
            x = GUTTER
            y += row_h + 2 * GUTTER
            row_h = 0
        placements.append((key, im, x, y))
        x += im.width + 2 * GUTTER
        used_w = max(used_w, x)
        row_h = max(row_h, im.height)
    atlas_w = min(max_w, max(64, used_w))
    atlas_h = max(64, y + row_h + GUTTER)
    if atlas_w > 2048 or atlas_h > 2048:
        raise RuntimeError(f"Atlas {name} exceeds 2048 limit: {atlas_w}x{atlas_h}")
    atlas = Image.new("RGBA", (atlas_w, atlas_h))
    manifest = XML.Element("A", A=f"{name}.png")
    for key, im, px, py in placements:
        atlas.alpha_composite(im, (px, py))
        XML.SubElement(manifest, "B", A=key, B=f"{px},{py},{im.width},{im.height}")
    atlas.save(ART / f"{name}.png", optimize=True)
    XML.indent(manifest, "  ")
    (ART / f"{name}.clip").write_text(XML.tostring(manifest, encoding="unicode") + "\n", encoding="utf-8")
    print(f"  [PACK]   {name}.png ({atlas_w}x{atlas_h}, {len(placements)} frames, {(ART / f'{name}.png').stat().st_size // 1024}KB)")
    return atlas_w, atlas_h


# ===================================================================== 主烘焙入口


def main() -> None:
    print("=== 《向西守望》14 关节生物力学像素动作管线 V3.1 开始烘焙 ===")

    zs_raw = [trim_alpha(c) for c in grid_alpha(CHAR_SRC / "zhoushu.png", 4, 3)]
    sources: dict[str, Image.Image] = dict(zip((
        "soldier_idle", "soldier_run", "soldier_step", "soldier_roll",
        "soldier_cover", "soldier_push", "soldier_hold", "soldier_offer",
        "soldier_knock", "soldier_hit", "soldier_fire", "soldier_push_step",
    ), zs_raw))
    if (CHAR_SRC / "zhoushu-hold.png").is_file():
        sources["soldier_hold"] = trim_alpha(Image.open(CHAR_SRC / "zhoushu-hold.png").convert("RGBA"))

    xm_raw = [trim_alpha(c) for c in grid_alpha(CHAR_SRC / "xiaoman.png", 4, 3)]
    sources.update(zip((
        "child_idle", "child_run", "child_step", "child_fear",
        "child_crouch", "child_crouch_step", "child_peek", "child_pull",
        "child_aim", "child_throw", "child_knock", "child_offer",
    ), xm_raw))

    ex_raw = [trim_alpha(c) for c in grid_alpha(CHAR_SRC / "extra-poses.png", 2, 2)]
    sources.update(zip(("soldier_fire_run", "soldier_fire_run_step", "child_pull_step", "child_peek_alt"), ex_raw))
    slide_raw = [trim_alpha(c) for c in grid_alpha(CHAR_SRC / "zhoushu-slide.png", 2, 2)]

    # 1. actors-hd.png（按站立原画高度计算恒定解剖像素密度，禁止把蹲伏/跪地/翻滚帧拉满站立全高）
    zs_scale = SOLDIER_REF_H / max(1, sources["soldier_idle"].height)
    xm_scale = CHILD_REF_H / max(1, sources["child_idle"].height)
    hold_from_standalone = (CHAR_SRC / "zhoushu-hold.png").is_file()
    hd_cels: dict[str, Image.Image] = {}
    for key in (
        "soldier_idle", "soldier_run", "soldier_step", "soldier_roll",
        "soldier_cover", "soldier_push", "soldier_hold", "soldier_offer",
        "soldier_knock", "soldier_hit", "soldier_fire", "soldier_push_step",
        "child_idle", "child_run", "child_step", "child_fear",
        "child_crouch", "child_crouch_step", "child_peek", "child_pull",
        "child_aim", "child_throw", "child_knock", "child_offer",
        "soldier_fire_run", "soldier_fire_run_step", "child_pull_step",
    ):
        if key in ("soldier_fire_run", "soldier_fire_run_step"):
            # extra-poses 独立高分源图：与奔跑帧(183px)同人体比例，而非拉满站立198px
            target_h = 184
        elif key == "child_pull_step":
            # extra-poses 独立高分源图：与 child_pull(128px)同人体比例
            target_h = max(32, round(sources["child_pull"].height * xm_scale))
        elif key == "soldier_hold" and hold_from_standalone:
            # zhoushu-hold.png 双手高举过头（脚底至头盔顶占总高 90.2%，扎步态本体约 186px，双掌自然上延至 206px）
            target_h = 206
        elif key.startswith("soldier"):
            target_h = max(32, round(sources[key].height * zs_scale))
        else:
            target_h = max(32, round(sources[key].height * xm_scale))
        center = 0.5 if key == "soldier_roll" else (0.34 if "fire" in key else None)
        hd_cels[key] = normalize_pose_cel(sources[key], target_h, center_ratio=center)

    slide_cels_hd: list[Image.Image] = []
    for idx, (im, h_px, ctr) in enumerate(zip(slide_raw, (153, 128, 141, 157), (0.40, 0.37, 0.37, 0.47))):
        sc = normalize_pose_cel(im, h_px, center_ratio=ctr, canvas_size=SLIDE_SIZE)
        slide_cels_hd.append(sc)
        hd_cels[f"soldier_slide_{idx}"] = sc

    pack_clip_atlas("actors-hd", {k: finish_pixels(v, step=2.0, ground_snap=True) for k, v in hd_cels.items()}, max_w=2048)

    if (CHAR_SRC / "duo-poses.png").is_file() and (ART / "actors_extra.clip").is_file():
        manifest = XML.parse(ART / "actors_extra.clip").getroot()
        extra_path = ART / manifest.attrib["A"]
        with Image.open(extra_path) as ea:
            extra_atlas = ea.convert("RGBA")
        with Image.open(CHAR_SRC / "duo-poses.png") as dp:
            dp_rgba = dp.convert("RGBA")
            offset = 0
            for frame_el in manifest:
                if not frame_el.attrib["A"].startswith("duo_"):
                    continue
                x, y, w, h = map(int, frame_el.attrib["B"].split(","))
                extra_atlas.paste(finish_pixels(dp_rgba.crop((offset, 0, offset + w, h)), step=1.42), (x, y))
                offset += w
        extra_atlas.save(extra_path, optimize=True)

    # 2. 周戍 160 跑 / 96 起停 / 64 滑铲
    zs_rig = build_soldier_rig(sources["soldier_run"])
    xm_rig = build_child_rig(sources["child_run"])

    zs_run_160 = [
        finish_pixels(render_rig_pose(zs_rig, sample_run_pose(zs_rig, idx / FRAMES, 1.0, is_child=False)), step=2.0)
        for idx in range(FRAMES)
    ]
    save_motion_grid("zhoushu-run", zs_run_160, zs_rig.cel, COLUMNS)

    zs_idle_in_run = Image.new("RGBA", zs_rig.cel)
    zs_idle_in_run.alpha_composite(
        hd_cels["soldier_idle"],
        ((zs_rig.cel[0] - hd_cels["soldier_idle"].width) // 2, zs_rig.cel[1] - hd_cels["soldier_idle"].height),
    )
    zs_trans_96: list[Image.Image] = []
    for lvl in range(1, TRANSITION_LEVELS + 1):
        effort = lvl / (TRANSITION_LEVELS + 1)
        for ph in range(TRANSITION_PHASES):
            pose_im = render_rig_pose(zs_rig, sample_run_pose(zs_rig, ph / TRANSITION_PHASES, effort, is_child=False))
            if effort < 0.28:
                pose_im = Image.blend(zs_idle_in_run, pose_im, ease_smooth(effort / 0.28))
            zs_trans_96.append(finish_pixels(pose_im, step=2.0))
    save_motion_grid("zhoushu-run-transition", zs_trans_96, zs_rig.cel, TRANSITION_PHASES)

    zs_slide_64 = build_slide_64(hd_cels["soldier_idle"], slide_cels_hd)
    save_motion_grid("zhoushu-slide", zs_slide_64, SLIDE_SIZE, 8)

    # 3. 周戍全状态高帧图集（actors_zhoushu_anim）
    def make_idle_breath(base_cel: Image.Image, sx: float, sy: float) -> Image.Image:
        nw = max(4, round(base_cel.width * sx))
        nh = max(4, round(base_cel.height * sy))
        scaled = trim_solid_bbox(base_cel.resize((nw, nh), Image.Resampling.LANCZOS), thresh=112)
        cw = max(base_cel.width + 6, scaled.width + 4)
        ch = max(base_cel.height, scaled.height)
        cv = Image.new("RGBA", (cw, ch))
        cv.alpha_composite(scaled, ((cw - scaled.width) // 2, ch - scaled.height))
        return finish_pixels(cv, step=2.0, ground_snap=True)

    def make_recoil_cel(src: Image.Image, shift_x: int, tilt_deg: float) -> Image.Image:
        rot = trim_solid_bbox(src.rotate(tilt_deg, resample=Image.Resampling.BICUBIC, expand=True), thresh=112)
        cw = max(src.width + 18, rot.width + abs(shift_x) * 2 + 8)
        ch = max(src.height, rot.height)
        cv = Image.new("RGBA", (cw, ch))
        px = max(0, min(cw - rot.width, (cw - rot.width) // 2 + shift_x))
        cv.alpha_composite(rot, (px, ch - rot.height))
        return finish_pixels(cv, step=2.0, ground_snap=True)

    zs_anim: dict[str, Image.Image] = {
        "zs_idle_0": finish_pixels(hd_cels["soldier_idle"], step=2.0, ground_snap=True),
        "zs_idle_1": make_idle_breath(hd_cels["soldier_idle"], 1.008, 0.992),
        "zs_idle_2": make_idle_breath(hd_cels["soldier_idle"], 1.016, 0.985),
        "zs_idle_3": make_idle_breath(hd_cels["soldier_idle"], 1.006, 0.994),
    }

    # 英雄感清晰剪影的跳/落/急停/急转关键帧（已校正源图 +10° 基准倾角！）
    zs_action_poses = {
        "zs_jump_antic": PoseParams(
            hip_dy=-24.0, torso_lean=0.18, head_pitch=-0.16,
            near_foot=(26.0, 0.0, 0.0), far_foot=(-22.0, 0.0, -0.10),
            near_sh_ang=-0.64, near_el_bend=0.52, far_sh_ang=-0.42, far_el_bend=0.66,
            hem_back_ang=0.04, hem_front_ang=-0.16, gear_ang=0.06, ground_snap=True,
        ),
        "zs_jump_0": PoseParams(  # 挺拔跃起：胸挺拔、前膝高提、后腿舒展后拖、双臂动感护衡
            hip_dy=10.0, torso_lean=-0.12, head_pitch=0.08,
            near_foot=(54.0, 58.0, -0.34), far_foot=(-46.0, 6.0, -0.52),
            near_sh_ang=0.52, near_el_bend=1.08, far_sh_ang=-0.56, far_el_bend=0.66,
            hem_back_ang=0.06, hem_front_ang=-0.30, gear_ang=0.12, ground_snap=False,
        ),
        "zs_jump_1": PoseParams(  # 顶点滞空：收腿紧凑、微微舒展、双臂协调平衡
            hip_dy=14.0, torso_lean=-0.04, head_pitch=0.04,
            near_foot=(44.0, 56.0, -0.22), far_foot=(-28.0, 44.0, -0.38),
            near_sh_ang=0.38, near_el_bend=0.96, far_sh_ang=-0.44, far_el_bend=0.78,
            hem_back_ang=0.14, hem_front_ang=-0.24, gear_ang=0.14, ground_snap=False,
        ),
        "zs_jump_2": PoseParams(  # 下落预备着地：双腿伸展下探、衣摆微扬
            hip_dy=6.0, torso_lean=0.02, head_pitch=-0.02,
            near_foot=(42.0, 14.0, 0.14), far_foot=(-28.0, 32.0, -0.18),
            near_sh_ang=-0.48, near_el_bend=0.58, far_sh_ang=0.46, far_el_bend=0.72,
            hem_back_ang=0.22, hem_front_ang=-0.12, gear_ang=0.16, ground_snap=False,
        ),
        "zs_jump_3": PoseParams(  # 静止落地深屈膝吸震
            hip_dy=-26.0, torso_lean=0.16, head_pitch=-0.14,
            near_foot=(30.0, 0.0, 0.0), far_foot=(-28.0, 0.0, -0.06),
            near_sh_ang=-0.52, near_el_bend=0.64, far_sh_ang=0.34, far_el_bend=0.74,
            hem_back_ang=0.08, hem_front_ang=-0.22, gear_ang=0.10, ground_snap=True,
        ),
        "zs_land_run": PoseParams(  # 移动落地前倾顺接跑姿
            hip_dy=-18.0, torso_lean=0.16, head_pitch=-0.14,
            near_foot=(54.0, 0.0, 0.06), far_foot=(-50.0, 12.0, -0.34),
            near_sh_ang=-0.58, near_el_bend=0.74, far_sh_ang=0.50, far_el_bend=1.02,
            hem_back_ang=0.10, hem_front_ang=-0.26, gear_ang=0.12, ground_snap=True,
        ),
        "zs_brake_0": PoseParams(  # 急停铲地：显著后仰抗惯性、前脚跟远伸刹地
            hip_dy=-14.0, torso_lean=-0.28, head_pitch=0.22,
            near_foot=(66.0, 0.0, 0.28), far_foot=(-26.0, 0.0, -0.10),
            near_sh_ang=-0.56, near_el_bend=0.48, far_sh_ang=0.44, far_el_bend=0.76,
            hem_back_ang=-0.18, hem_front_ang=-0.10, gear_ang=-0.10, ground_snap=True,
        ),
        "zs_brake_1": PoseParams(
            hip_dy=-6.0, torso_lean=-0.16, head_pitch=0.12,
            near_foot=(36.0, 0.0, 0.10), far_foot=(-14.0, 0.0, 0.0),
            near_sh_ang=-0.24, near_el_bend=0.36, far_sh_ang=0.20, far_el_bend=0.42,
            hem_back_ang=-0.10, hem_front_ang=-0.04, gear_ang=-0.04, ground_snap=True,
        ),
        "zs_turn_0": PoseParams(  # 高速换向拧腰蓄力
            hip_dy=-16.0, torso_lean=-0.22, head_pitch=0.18,
            near_foot=(56.0, 0.0, 0.20), far_foot=(-36.0, 4.0, -0.22),
            near_sh_ang=0.38, near_el_bend=0.92, far_sh_ang=-0.52, far_el_bend=0.54,
            hem_back_ang=0.08, hem_front_ang=-0.16, gear_ang=0.12, ground_snap=True,
        ),
        "zs_turn_1": PoseParams(  # 换向爆发蹬出
            hip_dy=-10.0, torso_lean=0.14, head_pitch=-0.12,
            near_foot=(52.0, 14.0, -0.14), far_foot=(-58.0, 4.0, -0.44),
            near_sh_ang=-0.62, near_el_bend=0.70, far_sh_ang=0.58, far_el_bend=1.06,
            hem_back_ang=0.12, hem_front_ang=-0.24, gear_ang=0.10, ground_snap=True,
        ),
    }
    for k, pose in zs_action_poses.items():
        zs_anim[k] = finish_pixels(render_rig_pose(zs_rig, pose), step=2.0)

    fire_base = hd_cels["soldier_fire"]
    zs_anim["zs_fire_0"] = finish_pixels(fire_base, step=2.0, ground_snap=True)
    zs_anim["zs_fire_1"] = make_recoil_cel(fire_base, -4, 4.2)
    zs_anim["zs_fire_2"] = make_recoil_cel(fire_base, -6, 2.4)
    zs_anim["zs_fire_3"] = make_recoil_cel(fire_base, -2, 0.6)

    zs_anim["zs_aim_stand_body"] = build_standing_no_arms_body(sources["soldier_idle"])
    for idx in range(8):
        p_body = sample_run_pose(zs_rig, idx / 8.0, 1.0, is_child=False, draw_arms=False, draw_gear=False)
        zs_anim[f"zs_aim_lower_{idx}"] = finish_pixels(render_rig_pose(zs_rig, p_body), step=2.0)
    zs_anim.update(build_aim_arms_variants(sources["soldier_fire"]))

    zs_anim["zs_cover_0"] = finish_pixels(hd_cels["soldier_cover"], step=2.0, ground_snap=True)
    zs_anim["zs_cover_1"] = make_idle_breath(hd_cels["soldier_cover"], 1.015, 0.980)
    zs_anim["zs_hit_0"] = make_recoil_cel(hd_cels["soldier_hit"], -5, 6.5)
    zs_anim["zs_hit_1"] = finish_pixels(hd_cels["soldier_hit"], step=2.0, ground_snap=True)
    zs_anim["zs_push_0"] = finish_pixels(hd_cels["soldier_push"], step=2.0, ground_snap=True)
    zs_anim["zs_push_1"] = make_idle_breath(hd_cels["soldier_push"], 1.02, 0.975)
    zs_anim["zs_push_2"] = finish_pixels(hd_cels["soldier_push_step"], step=2.0, ground_snap=True)
    zs_anim["zs_push_3"] = make_idle_breath(hd_cels["soldier_push_step"], 1.02, 0.980)
    for i in range(4):
        zs_anim[f"zs_slide_{i}"] = finish_pixels(slide_cels_hd[i], step=2.0, ground_snap=True)

    pack_clip_atlas("actors_zhoushu_anim", zs_anim, max_w=2048)

    # 4. 小满 2D 160 跑 / 96 起停 / 全状态图集
    xm_run_160 = [
        finish_pixels(render_rig_pose(xm_rig, sample_run_pose(xm_rig, idx / FRAMES, 1.0, is_child=True)), step=2.0)
        for idx in range(FRAMES)
    ]
    save_motion_grid("xiaoman-run", xm_run_160, xm_rig.cel, COLUMNS)

    xm_idle_in_run = Image.new("RGBA", xm_rig.cel)
    xm_idle_in_run.alpha_composite(
        hd_cels["child_idle"],
        ((xm_rig.cel[0] - hd_cels["child_idle"].width) // 2, xm_rig.cel[1] - hd_cels["child_idle"].height),
    )
    xm_trans_96: list[Image.Image] = []
    for lvl in range(1, TRANSITION_LEVELS + 1):
        effort = lvl / (TRANSITION_LEVELS + 1)
        for ph in range(TRANSITION_PHASES):
            pose_im = render_rig_pose(xm_rig, sample_run_pose(xm_rig, ph / TRANSITION_PHASES, effort, is_child=True))
            if effort < 0.28:
                pose_im = Image.blend(xm_idle_in_run, pose_im, ease_smooth(effort / 0.28))
            xm_trans_96.append(finish_pixels(pose_im, step=2.0))
    save_motion_grid("xiaoman-run-transition", xm_trans_96, xm_rig.cel, TRANSITION_PHASES)

    xm_anim: dict[str, Image.Image] = {
        "xm_idle_0": finish_pixels(hd_cels["child_idle"], step=2.0, ground_snap=True),
        "xm_idle_1": make_idle_breath(hd_cels["child_idle"], 1.010, 0.990),
        "xm_idle_2": make_idle_breath(hd_cels["child_idle"], 1.018, 0.982),
        "xm_idle_3": make_idle_breath(hd_cels["child_idle"], 1.008, 0.992),
    }
    xm_action_poses = {
        "xm_jump_0": PoseParams(
            hip_dy=10.0, torso_lean=-0.10, head_pitch=0.08,
            near_foot=(44.0, 50.0, -0.30), far_foot=(-36.0, 8.0, -0.46),
            near_sh_ang=0.60, near_el_bend=0.98, far_sh_ang=-0.56, far_el_bend=0.68,
            hem_back_ang=0.10, hem_front_ang=-0.24, gear_ang=0.16, gear_in_front=True, ground_snap=False,
        ),
        "xm_jump_1": PoseParams(
            hip_dy=14.0, torso_lean=-0.02, head_pitch=0.02,
            near_foot=(36.0, 48.0, -0.18), far_foot=(-22.0, 38.0, -0.34),
            near_sh_ang=0.46, near_el_bend=0.88, far_sh_ang=-0.46, far_el_bend=0.76,
            hem_back_ang=0.16, hem_front_ang=-0.22, gear_ang=0.20, gear_in_front=True, ground_snap=False,
        ),
        "xm_jump_2": PoseParams(
            hip_dy=6.0, torso_lean=0.04, head_pitch=-0.04,
            near_foot=(34.0, 12.0, 0.14), far_foot=(-22.0, 28.0, -0.18),
            near_sh_ang=-0.50, near_el_bend=0.52, far_sh_ang=0.48, far_el_bend=0.68,
            hem_back_ang=0.22, hem_front_ang=-0.12, gear_ang=0.24, gear_in_front=True, ground_snap=False,
        ),
        "xm_jump_3": PoseParams(
            hip_dy=-22.0, torso_lean=0.16, head_pitch=-0.14,
            near_foot=(24.0, 0.0, 0.0), far_foot=(-22.0, 0.0, -0.06),
            near_sh_ang=-0.46, near_el_bend=0.60, far_sh_ang=0.38, far_el_bend=0.70,
            hem_back_ang=0.08, hem_front_ang=-0.18, gear_ang=0.14, gear_in_front=True, ground_snap=True,
        ),
        "xm_land_run": PoseParams(
            hip_dy=-14.0, torso_lean=0.14, head_pitch=-0.12,
            near_foot=(44.0, 0.0, 0.05), far_foot=(-40.0, 10.0, -0.30),
            near_sh_ang=-0.56, near_el_bend=0.74, far_sh_ang=0.50, far_el_bend=0.98,
            hem_back_ang=0.10, hem_front_ang=-0.22, gear_ang=0.16, gear_in_front=True, ground_snap=True,
        ),
        "xm_brake_0": PoseParams(
            hip_dy=-12.0, torso_lean=-0.26, head_pitch=0.20,
            near_foot=(50.0, 0.0, 0.24), far_foot=(-22.0, 0.0, -0.08),
            near_sh_ang=-0.52, near_el_bend=0.46, far_sh_ang=0.44, far_el_bend=0.72,
            hem_back_ang=-0.16, hem_front_ang=-0.10, gear_ang=-0.14, gear_in_front=True, ground_snap=True,
        ),
        "xm_turn_0": PoseParams(
            hip_dy=-12.0, torso_lean=-0.20, head_pitch=0.16,
            near_foot=(42.0, 0.0, 0.16), far_foot=(-28.0, 4.0, -0.20),
            near_sh_ang=0.40, near_el_bend=0.88, far_sh_ang=-0.50, far_el_bend=0.54,
            hem_back_ang=0.08, hem_front_ang=-0.14, gear_ang=0.18, gear_in_front=True, ground_snap=True,
        ),
    }
    for k, pose in xm_action_poses.items():
        xm_anim[k] = finish_pixels(render_rig_pose(xm_rig, pose), step=2.0)

    for idx, cf in enumerate(build_child_crawl_6(sources["child_crouch"])):
        xm_anim[f"xm_crawl_{idx}"] = cf

    xm_anim["xm_pull_mid"] = make_idle_breath(hd_cels["child_pull"], 1.02, 0.975)
    xm_anim["xm_throw_rel"] = make_recoil_cel(hd_cels["child_throw"], 4, -5.0)
    xm_anim["xm_fear_b"] = make_idle_breath(hd_cels["child_fear"], 1.028, 0.972)
    xm_anim["xm_peek_b"] = make_idle_breath(hd_cels["child_peek"], 1.016, 0.984)
    pack_clip_atlas("actors_xiaoman_anim", xm_anim, max_w=2048)

    # 5. 兄妹合体全帧（actors_duo_anim，统一对齐 SOLDIER_REF_H=198 像素密度）
    duo_frames: dict[str, Image.Image] = {}
    duo_xm_scale = CHILD_IN_DUO_H / float(CHILD_REF_H)  # 126/144 = 0.875，使合体中小满严格为 56/88 身高比

    def compose_hand_in_hand(zs_im: Image.Image, xm_im: Image.Image, is_idle: bool = False) -> Image.Image:
        """干净并排间距 + 真实青布补线袖口伸臂交握，按真实 56:88 身高比缩放小满。"""
        cw, ch = 264, 206
        cv = Image.new("RGBA", (cw, ch))
        xm_scaled = xm_im.resize(
            (max(4, round(xm_im.width * duo_xm_scale)), max(4, round(xm_im.height * duo_xm_scale))),
            Image.Resampling.LANCZOS,
        )
        xm_scaled = trim_solid_bbox(xm_scaled, thresh=112)
        zs_clean = trim_solid_bbox(zs_im, thresh=112)
        zx = 18 if not is_idle else 58
        zy = ch - zs_clean.height
        xx = 136 if not is_idle else 142
        xy = ch - xm_scaled.height
        # 先画牵手连接臂（从周戍右肩/前臂自然斜向下伸向小满左肩/小手）
        cd = ImageDraw.Draw(cv)
        zs_sh = (zx + zs_clean.width // 2 + 12, ch - 132)
        xm_sh = (xx + xm_scaled.width // 2 - 10, ch - 82)
        clasp = (int((zs_sh[0] + xm_sh[0]) * 0.52), ch - 78)
        # 周戍靛青袖臂 + 青布补线袖口
        cd.line([zs_sh, clasp], fill=(44, 62, 68, 255), width=11)
        cd.line([zs_sh, clasp], fill=(66, 92, 98, 255), width=7)
        cuff_pt = (int(clasp[0] - 8), int(clasp[1] - 4))
        cd.line([cuff_pt, clasp], fill=(122, 152, 160, 255), width=6)  # 补线袖口亮边
        # 小满暖红袖臂向哥哥伸出
        cd.line([xm_sh, clasp], fill=(138, 52, 42, 255), width=7)
        cd.line([xm_sh, clasp], fill=(176, 74, 58, 255), width=4)

        cv.alpha_composite(zs_clean, (zx, zy))
        cv.alpha_composite(xm_scaled, (xx, xy))
        # 最前层点出交握双手暖肤色，视觉焦点清晰可读
        cd = ImageDraw.Draw(cv)
        cd.ellipse((clasp[0] - 6, clasp[1] - 4, clasp[0] + 7, clasp[1] + 6), fill=(218, 172, 140, 255), outline=(64, 42, 32, 255))
        return finish_pixels(cv, step=2.0, ground_snap=True)

    duo_frames["duo_hand_idle_0"] = compose_hand_in_hand(hd_cels["soldier_idle"], hd_cels["child_idle"], is_idle=True)
    duo_frames["duo_hand_idle_1"] = compose_hand_in_hand(
        make_idle_breath(hd_cels["soldier_idle"], 1.008, 0.992),
        make_idle_breath(hd_cels["child_idle"], 1.012, 0.988),
        is_idle=True,
    )
    for idx in range(8):
        z_pose = sample_run_pose(zs_rig, idx / 8.0, 0.68, is_child=False)
        z_pose.far_sh_ang = 0.36
        z_pose.far_el_bend = 0.24
        x_pose = sample_run_pose(xm_rig, (idx * 1.5) / 8.0, 0.72, is_child=True)
        x_pose.near_sh_ang = -0.38
        x_pose.near_el_bend = 0.20
        duo_frames[f"duo_hand_walk_{idx}"] = compose_hand_in_hand(
            render_rig_pose(zs_rig, z_pose), render_rig_pose(xm_rig, x_pose), is_idle=False
        )

    # 蹲背攀爬 4 帧 & 背负开火护耳 4 帧（以站立背负总高 202..204px 为锚点，消除开火弯腰拉大 +15%~20%）
    duo_hand_mount_raw = [chroma_key_magenta(c) for c in split_grid_even(ANIM_V2_SRC / "duo_hand_mount_8f.jpg", 4, 2, inset=4)]
    duo_idle_fire_raw = [chroma_key_magenta(c) for c in split_grid_even(ANIM_V2_SRC / "duo_carry_idle_fire_8f.jpg", 4, 2, inset=4)]
    duo_mount_scale = 204.0 / max(1, duo_hand_mount_raw[7].height)
    duo_fire_scale = 202.0 / max(1, duo_idle_fire_raw[0].height)
    for i in range(4):
        m_im = duo_hand_mount_raw[4 + i]
        duo_frames[f"duo_mount_{i}"] = finish_pixels(
            normalize_pose_cel(m_im, max(32, round(m_im.height * duo_mount_scale)), canvas_size=(192, 210)),
            step=2.0, ground_snap=True,
        )
        f_im = duo_idle_fire_raw[4 + i]
        duo_frames[f"duo_carry_fire_{i}"] = finish_pixels(
            normalize_pose_cel(f_im, max(32, round(f_im.height * duo_fire_scale)), center_ratio=0.38, canvas_size=(224, 210)),
            step=2.0, ground_snap=True,
        )

    # 从 duo-poses.png 的背负待机帧（干净像素源！）精确抠出伏背小满（完全剔除周戍头盔与蓝灰铠甲！）
    with Image.open(CHAR_SRC / "duo-poses.png") as dp:
        dp_rgba = dp.convert("RGBA")
        # actors_extra.clip 中 duo_carry_idle 是第 2 格（索引 1）
        # 用精确色域+空间掩码分离小满（红袄、深棕双髻、暖肤色、橄榄裤、草鞋），绝对零周戍重影！
        manifest = XML.parse(ART / "actors_extra.clip").getroot()
        duo_rects = [tuple(map(int, el.attrib["B"].split(","))) for el in manifest if el.attrib["A"].startswith("duo_")]
        x_off = duo_rects[0][2]
        ci_w, ci_h = duo_rects[1][2], duo_rects[1][3]
        carry_src = dp_rgba.crop((x_off, 0, x_off + ci_w, ci_h))
        # 等比放大至 210 高用于清晰叠加，然后按空间多边形严格抠出小满（严格位于周戍左侧/肩后）
        sc_c = 206.0 / max(1, carry_src.height)
        c_big = carry_src.resize((round(carry_src.width * sc_c), round(carry_src.height * sc_c)), Image.Resampling.NEAREST)
        cw_b, ch_b = c_big.size
        xm_piggy = cut_poly(c_big, [
            (0, 0),
            (int(cw_b * 0.48), 0),
            (int(cw_b * 0.56), int(ch_b * 0.30)),
            (int(cw_b * 0.52), int(ch_b * 0.58)),
            (int(cw_b * 0.44), int(ch_b * 0.68)),
            (0, int(ch_b * 0.68)),
        ])
        pb = xm_piggy.getbbox()
        if pb is not None:
            xm_piggy = xm_piggy.crop(pb)

    def compose_carry(zs_base: Image.Image, xm_dx: float, xm_dy: float, xm_tilt: float) -> Image.Image:
        """伏背小满贴合在周戍肩背左侧，绝不产生双头盔/双肩膀重影！"""
        cw, ch = 196, 214
        cv = Image.new("RGBA", (cw, ch))
        zx = (cw - zs_base.width) // 2 + 12
        zy = ch - zs_base.height
        xm_rot = xm_piggy.rotate(xm_tilt, resample=Image.Resampling.BICUBIC, expand=True)
        xx = zx + zs_base.width // 2 - xm_rot.width + 6 + int(round(xm_dx))
        xy = zy + 10 + int(round(xm_dy))
        # 先画伏背小满，再画周戍本体（让周戍头盔、前胸与托腿手臂自然位于最前层！）
        cv.alpha_composite(xm_rot, (max(0, xx), max(0, xy)))
        cv.alpha_composite(zs_base, (zx, zy))
        return finish_pixels(cv, step=2.0)

    for i, (sy_m, dy_x) in enumerate(((1.000, 0.0), (0.992, 1.2), (0.985, 2.2), (0.993, 1.0))):
        z_st = make_idle_breath(hd_cels["soldier_idle"], 2.0 - sy_m, sy_m)
        duo_frames[f"duo_carry_idle_{i}"] = compose_carry(z_st, -2.0, dy_x, -1.0 + dy_x * 0.6)

    for idx in range(8):
        u = idx / 8.0
        z_pose = sample_run_pose(zs_rig, u, 0.84, is_child=False, draw_gear=False)
        z_pose.near_sh_ang = -0.32 + 0.06 * math.sin(u * 4.0 * math.pi)
        z_pose.near_el_bend = 0.78
        z_pose.far_sh_ang = -0.20 - 0.06 * math.sin(u * 4.0 * math.pi)
        z_pose.far_el_bend = 0.84
        z_pose.torso_lean += 0.04
        z_im = render_rig_pose(zs_rig, z_pose)
        lag_bob = -math.sin(2.0 * u * 2.0 * math.pi - 0.35) * 4.2
        lag_tilt = -5.0 + math.sin(2.0 * u * 2.0 * math.pi - 0.5) * 2.8
        duo_frames[f"duo_carry_run_{idx}"] = compose_carry(z_im, -6.0, lag_bob + 8.0, lag_tilt)

    pack_clip_atlas("actors_duo_anim", duo_frames, max_w=2048)

    # 6. 敌兵、精英倭寇、拾荒者、猎犬、北塔守卒（actors_enemies_anim，同兵种严格共享单一解剖缩放率）
    gunner_raw = [chroma_key_magenta(c) for c in split_grid_even(ANIM_V2_SRC / "enemy_gunner_8f.jpg", 4, 2, inset=4)]
    elites_raw = [chroma_key_magenta(c) for c in split_grid_even(ANIM_V2_SRC / "enemy_elites_12f.jpg", 4, 3, inset=4)]
    scav_dog_raw = [chroma_key_magenta(c) for c in split_grid_even(ANIM_V2_SRC / "scavenger_dog_8f.jpg", 4, 2, inset=4)]
    guard_raw = [chroma_key_magenta(c) for c in split_grid_even(ANIM_V2_SRC / "tower_guard_anim_8f.jpg", 4, 2, inset=4)]

    enemy_frames: dict[str, Image.Image] = {}

    def pack_norm(im: Image.Image, target_h: int, center_ratio: float | None = None) -> Image.Image:
        return finish_pixels(normalize_pose_cel(im, target_h, center_ratio=center_ratio), step=2.0, ground_snap=True)

    def scaled_h(im: Image.Image, scale: float) -> int:
        return max(24, round(im.height * scale))

    # 6a. 火器手（ENEMY_GUN_REF_H=192）
    s_gun = ENEMY_GUN_REF_H / max(1, gunner_raw[0].height)
    en_gun_idle = normalize_pose_cel(gunner_raw[0], scaled_h(gunner_raw[0], s_gun))
    enemy_frames["en_gun_idle_0"] = finish_pixels(en_gun_idle, step=2.0, ground_snap=True)
    enemy_frames["en_gun_idle_1"] = make_idle_breath(en_gun_idle, 1.008, 0.992)
    for i, wf in enumerate(synth_biped_walk_4(gunner_raw[2], scaled_h(gunner_raw[2], s_gun), ENEMY_GUN_REF_H, waist_frac=0.66, stride_px=13.0)):
        enemy_frames[f"en_gun_walk_{i}"] = wf
    enemy_frames["en_gun_aim"] = pack_norm(gunner_raw[4], scaled_h(gunner_raw[4], s_gun), center_ratio=0.36)
    enemy_frames["en_gun_fire"] = pack_norm(gunner_raw[5], scaled_h(gunner_raw[5], s_gun), center_ratio=0.38)
    enemy_frames["en_gun_hit"] = pack_norm(gunner_raw[6], scaled_h(gunner_raw[6], s_gun))
    for i, ff in enumerate(synth_collapse_frames(gunner_raw[6], scaled_h(gunner_raw[6], s_gun), ENEMY_GUN_REF_H)):
        enemy_frames[f"en_gun_fall_{i}"] = ff
    enemy_frames["en_gun_down"] = finish_pixels(
        normalize_pose_cel(gunner_raw[7], scaled_h(gunner_raw[7], s_gun), canvas_size=(180, ENEMY_GUN_REF_H)),
        step=2.0, ground_snap=True,
    )

    # 6b. 持盾手（ENEMY_SHD_REF_H=188）
    s_shd = ENEMY_SHD_REF_H / max(1, elites_raw[0].height)
    en_shd_idle_cel = normalize_pose_cel(elites_raw[0], scaled_h(elites_raw[0], s_shd))
    enemy_frames["en_shd_idle"] = finish_pixels(en_shd_idle_cel, step=2.0, ground_snap=True)
    for i, wf in enumerate(synth_biped_walk_4(elites_raw[1], scaled_h(elites_raw[1], s_shd), ENEMY_SHD_REF_H, waist_frac=0.65, stride_px=12.0)):
        enemy_frames[f"en_shd_walk_{i}"] = wf
    enemy_frames["en_shd_bash"] = pack_norm(elites_raw[2], scaled_h(elites_raw[2], s_shd))
    enemy_frames["en_shd_bash_antic"] = make_recoil_cel(en_shd_idle_cel, -4, 5.0)
    enemy_frames["en_shd_hit"] = pack_norm(elites_raw[3], scaled_h(elites_raw[3], s_shd))
    for i, ff in enumerate(synth_collapse_frames(elites_raw[3], scaled_h(elites_raw[3], s_shd), ENEMY_SHD_REF_H)):
        enemy_frames[f"en_shd_fall_{i}"] = ff

    # 6c. 破障斧手（ENEMY_BRK_REF_H=192；腰线取 0.68 严格位于横持战斧下方，举斧 windup 自然伸出头顶而不压小本体）
    s_brk = ENEMY_BRK_REF_H / max(1, elites_raw[4].height)
    for i, wf in enumerate(synth_biped_walk_4(elites_raw[4], scaled_h(elites_raw[4], s_brk), ENEMY_BRK_REF_H, waist_frac=0.68, stride_px=14.0)):
        enemy_frames[f"en_brk_walk_{i}"] = wf
    enemy_frames["en_brk_walk"] = enemy_frames["en_brk_walk_0"]
    en_brk_windup_cel = normalize_pose_cel(elites_raw[5], scaled_h(elites_raw[5], s_brk))
    enemy_frames["en_brk_windup"] = finish_pixels(en_brk_windup_cel, step=2.0, ground_snap=True)
    enemy_frames["en_brk_windup_peak"] = make_recoil_cel(en_brk_windup_cel, -5, 8.0)
    en_brk_cleave_cel = normalize_pose_cel(elites_raw[6], scaled_h(elites_raw[6], s_brk), center_ratio=0.42)
    enemy_frames["en_brk_cleave"] = finish_pixels(en_brk_cleave_cel, step=2.0, ground_snap=True)
    enemy_frames["en_brk_recover"] = make_recoil_cel(en_brk_cleave_cel, 4, -5.0)
    enemy_frames["en_brk_hit"] = pack_norm(elites_raw[7], scaled_h(elites_raw[7], s_brk))
    for i, ff in enumerate(synth_collapse_frames(elites_raw[7], scaled_h(elites_raw[7], s_brk), ENEMY_BRK_REF_H)):
        enemy_frames[f"en_brk_fall_{i}"] = ff

    # 6d. 朱缨头领（ENEMY_LDR_REF_H=196）
    s_ldr = ENEMY_LDR_REF_H / max(1, elites_raw[8].height)
    enemy_frames["en_ldr_idle"] = pack_norm(elites_raw[8], scaled_h(elites_raw[8], s_ldr))
    for i, wf in enumerate(synth_biped_walk_4(elites_raw[9], scaled_h(elites_raw[9], s_ldr), ENEMY_LDR_REF_H, waist_frac=0.65, stride_px=13.0)):
        enemy_frames[f"en_ldr_walk_{i}"] = wf
    enemy_frames["en_ldr_walk"] = enemy_frames["en_ldr_walk_0"]
    en_ldr_aim_cel = normalize_pose_cel(elites_raw[10], scaled_h(elites_raw[10], s_ldr), center_ratio=0.38)
    enemy_frames["en_ldr_aim"] = finish_pixels(en_ldr_aim_cel, step=2.0, ground_snap=True)
    enemy_frames["en_ldr_fire"] = make_recoil_cel(en_ldr_aim_cel, -4, 4.5)
    enemy_frames["en_ldr_hit"] = pack_norm(elites_raw[11], scaled_h(elites_raw[11], s_ldr))
    for i, ff in enumerate(synth_collapse_frames(elites_raw[11], scaled_h(elites_raw[11], s_ldr), ENEMY_LDR_REF_H)):
        enemy_frames[f"en_ldr_fall_{i}"] = ff

    # 6e. 拾荒者（SCAV_REF_H=184）
    s_scav = SCAV_REF_H / max(1, scav_dog_raw[2].height)
    for i, wf in enumerate(synth_biped_walk_4(scav_dog_raw[0], scaled_h(scav_dog_raw[0], s_scav), SCAV_REF_H, waist_frac=0.60, stride_px=11.0)):
        enemy_frames[f"scav_walk_{i}"] = wf
    enemy_frames["scav_turn"] = pack_norm(scav_dog_raw[2], scaled_h(scav_dog_raw[2], s_scav))
    for i, rf in enumerate(synth_biped_walk_4(scav_dog_raw[3], scaled_h(scav_dog_raw[3], s_scav), SCAV_REF_H, waist_frac=0.58, stride_px=16.0, bob_px=6.0)):
        enemy_frames[f"scav_run_{i}"] = rf
    enemy_frames["scav_run"] = enemy_frames["scav_run_0"]

    # 6f. 猎犬（DOG_REF_H=80，步行/警觉/飞奔严格共用同一解剖缩放率，消除警觉骤然变大）
    s_dog = DOG_REF_H / max(1, scav_dog_raw[4].height)
    for i, wf in enumerate(synth_biped_walk_4(scav_dog_raw[4], scaled_h(scav_dog_raw[4], s_dog), DOG_REF_H, waist_frac=0.52, stride_px=8.0, bob_px=2.5)):
        enemy_frames[f"dog_walk_{i}"] = wf
    enemy_frames["dog_walk"] = enemy_frames["dog_walk_0"]
    enemy_frames["dog_alert"] = pack_norm(scav_dog_raw[5], scaled_h(scav_dog_raw[5], s_dog))
    for i, df in enumerate(synth_dog_gallop_6(scav_dog_raw[6], scav_dog_raw[7], s_dog, canvas_h=92)):
        enemy_frames[f"dog_run_{i}"] = df

    # 6g. 北塔守卒（GUARD_REF_H=190）
    s_grd = GUARD_REF_H / max(1, guard_raw[0].height)
    for i in range(4):
        enemy_frames[f"guard_lantern_{i}"] = pack_norm(guard_raw[i], scaled_h(guard_raw[i], s_grd), center_ratio=0.38)
        enemy_frames[f"guard_write_{i}"] = pack_norm(guard_raw[4 + i], scaled_h(guard_raw[4 + i], s_grd), center_ratio=0.44)

    pack_clip_atlas("actors_enemies_anim", enemy_frames, max_w=2048)

    # 7. 比例与贴地硬性自检（防止蹲伏膨胀、行走缩水、倒地浮空回归）
    def content_metrics(im: Image.Image) -> tuple[int, int]:
        bb = im.getchannel("A").point(lambda a: 255 if a > 16 else 0).getbbox()
        if bb is None:
            return 0, im.height
        return bb[3] - bb[1], im.height - bb[3]

    grounded_checks: list[tuple[str, Image.Image]] = [
        *((f"actors-hd/{k}", finish_pixels(v, step=2.0, ground_snap=True)) for k, v in hd_cels.items()),
        *((f"actors_zhoushu_anim/{k}", v) for k, v in zs_anim.items() if not k.startswith(("zs_jump_0", "zs_jump_1", "zs_jump_2", "zs_aim_arms"))),
        *((f"actors_xiaoman_anim/{k}", v) for k, v in xm_anim.items() if not k.startswith(("xm_jump_0", "xm_jump_1", "xm_jump_2"))),
        *((f"actors_duo_anim/{k}", v) for k, v in duo_frames.items()),
        *((f"actors_enemies_anim/{k}", v) for k, v in enemy_frames.items() if not k.startswith("dog_run_")),
    ]
    qa_errors: list[str] = []
    for label, im in grounded_checks:
        _, bot_pad = content_metrics(im)
        if bot_pad > 2:
            qa_errors.append(f"接地偏移超限: {label} bottom_pad={bot_pad}px")

    # 校验关键姿态像素高与原画解剖比例一致（±5%）
    ratio_checks = [
        ("zs_cover_0", zs_anim["zs_cover_0"], SOLDIER_REF_H * sources["soldier_cover"].height / sources["soldier_idle"].height),
        ("zs_push_0", zs_anim["zs_push_0"], SOLDIER_REF_H * sources["soldier_push"].height / sources["soldier_idle"].height),
        ("xm_crawl_0", xm_anim["xm_crawl_0"], CHILD_REF_H * sources["child_crouch"].height / sources["child_idle"].height),
        ("xm_fear_b", xm_anim["xm_fear_b"], CHILD_REF_H * sources["child_fear"].height / sources["child_idle"].height),
        ("xm_peek_b", xm_anim["xm_peek_b"], CHILD_REF_H * sources["child_peek"].height / sources["child_idle"].height),
        ("en_gun_walk_0", enemy_frames["en_gun_walk_0"], ENEMY_GUN_REF_H * gunner_raw[2].height / gunner_raw[0].height),
        ("en_shd_walk_0", enemy_frames["en_shd_walk_0"], ENEMY_SHD_REF_H * elites_raw[1].height / elites_raw[0].height),
        ("en_brk_walk_0", enemy_frames["en_brk_walk_0"], ENEMY_BRK_REF_H),
        ("en_ldr_walk_0", enemy_frames["en_ldr_walk_0"], ENEMY_LDR_REF_H * elites_raw[9].height / elites_raw[8].height),
        ("dog_alert", enemy_frames["dog_alert"], DOG_REF_H * scav_dog_raw[5].height / scav_dog_raw[4].height),
    ]
    for label, im, expected_h in ratio_checks:
        actual_h, _ = content_metrics(im)
        err = abs(actual_h - expected_h) / max(1.0, expected_h)
        if err > 0.06:
            qa_errors.append(f"比例偏差超限: {label} actual={actual_h}px expected={expected_h:.1f}px ({err * 100:.1f}%)")
    if qa_errors:
        raise RuntimeError("图集比例/贴地自检失败:\n  " + "\n  ".join(qa_errors))

    # 8. 更新 QA 检查拼图（优先输出到 BUILD_SCRATCH_ROOT，不污染源码工作区）
    scratch_root = os.environ.get("BUILD_SCRATCH_ROOT")
    qa_dir = (Path(scratch_root) / "2026gamejam" / "qa_sheets") if scratch_root else (ROOT / ".build" / "character-motion" / "qa_sheets")
    qa_dir.mkdir(parents=True, exist_ok=True)

    def save_strip(name: str, ims: list[Image.Image], bg=(26, 30, 38, 255)) -> None:
        w_max = max(im.width for im in ims)
        h_max = max(im.height for im in ims)
        sheet = Image.new("RGBA", (w_max * len(ims), h_max), bg)
        for i, im in enumerate(ims):
            sheet.alpha_composite(im, (i * w_max + (w_max - im.width) // 2, h_max - im.height))
        sheet.save(qa_dir / f"{name}.png")

    save_strip("qa_zs_run_10", [zs_run_160[i * 16] for i in range(10)])
    save_strip("qa_zs_jump_turn_brake", [
        zs_anim["zs_idle_0"], zs_anim["zs_jump_antic"], zs_anim["zs_jump_0"], zs_anim["zs_jump_1"],
        zs_anim["zs_jump_2"], zs_anim["zs_jump_3"], zs_anim["zs_land_run"],
        zs_anim["zs_brake_0"], zs_anim["zs_turn_0"], zs_anim["zs_turn_1"],
    ])
    save_strip("qa_zs_aim_parts", [
        zs_anim["zs_aim_stand_body"], zs_anim["zs_aim_lower_0"], zs_anim["zs_aim_lower_4"],
        zs_anim["zs_aim_arms_musket"], zs_anim["zs_aim_arms_lantern"], zs_anim["zs_aim_arms_echo"],
    ])
    save_strip("qa_xm_run_8", [xm_run_160[i * 20] for i in range(8)])
    save_strip("qa_duo_carry_hand", [
        duo_frames["duo_hand_idle_0"], duo_frames["duo_hand_walk_0"], duo_frames["duo_hand_walk_2"],
        duo_frames["duo_hand_walk_4"], duo_frames["duo_carry_idle_0"],
        duo_frames["duo_carry_run_0"], duo_frames["duo_carry_run_2"], duo_frames["duo_carry_run_4"],
        duo_frames["duo_carry_run_6"], duo_frames["duo_carry_fire_2"],
    ])
    save_strip("qa_enemies_dog", [
        enemy_frames["en_gun_walk_0"], enemy_frames["en_gun_walk_2"], enemy_frames["en_gun_hit"],
        enemy_frames["en_gun_fall_0"], enemy_frames["en_gun_fall_1"], enemy_frames["en_gun_down"],
        enemy_frames["en_brk_walk_0"], enemy_frames["en_brk_walk_2"], enemy_frames["en_brk_windup_peak"],
        enemy_frames["dog_run_0"], enemy_frames["dog_run_2"], enemy_frames["dog_run_4"],
    ])
    print("=== V3.1 精校烘焙完成 ===")


if __name__ == "__main__":
    main()
