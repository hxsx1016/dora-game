#!/usr/bin/env python3
"""《向西守望》高帧角色动作与暗黑像素特效图集自动化构建管线。

用法:
    uv run --with pillow --with numpy python3 tools/build_anim_atlases.py

角色帧和运动网格由 V3 生成器构建。本脚本另从 anim_v2 的战斗与场景原画构建 vfx_ming_fx。
"""

from __future__ import annotations

from build_character_motion_v3 import main as build_character_motion
from collections import deque
from pathlib import Path
from xml.etree import ElementTree as XML

import numpy as np
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "art-source" / "anim_v2"
ART = ROOT / "assets" / "art"

GUTTER = 2
MAX_ATLAS_W = 2048


def split_grid_valleys(
    path: Path,
    cols: int,
    rows: int,
    search_x: int = 48,
    search_y: int = 32,
    inset: int = 2,
) -> list[Image.Image]:
    """沿相邻格间最纯净品红谷底自动微调切缝，避免伸出肢体/投掷物被均分网格误切到相邻格。"""
    with Image.open(path) as im:
        rgb = im.convert("RGB")
        w, h = rgb.size
        arr = np.asarray(rgb, dtype=np.int16)
        fg_mask = (np.minimum(arr[:, :, 0], arr[:, :, 2]) - arr[:, :, 1]) <= 46

        row_bounds = [0]
        for r in range(1, rows):
            nom = r * h // rows
            lo = max(row_bounds[-1] + 24, nom - search_y)
            hi = min(h - 24, nom + search_y)
            row_fg = fg_mask[lo : hi + 1, :].sum(axis=1)
            # 优先选前景最少且最接近标称线的行
            best_off = min(range(len(row_fg)), key=lambda idx: (int(row_fg[idx]), abs(lo + idx - nom)))
            row_bounds.append(lo + best_off)
        row_bounds.append(h)

        cells: list[Image.Image] = []
        for r in range(rows):
            y0_raw = row_bounds[r]
            y1_raw = row_bounds[r + 1]
            col_bounds = [0]
            for c in range(1, cols):
                nom = c * w // cols
                lo = max(col_bounds[-1] + 24, nom - search_x)
                hi = min(w - 24, nom + search_x)
                col_fg = fg_mask[y0_raw:y1_raw, lo : hi + 1].sum(axis=0)
                best_off = min(range(len(col_fg)), key=lambda idx: (int(col_fg[idx]), abs(lo + idx - nom)))
                col_bounds.append(lo + best_off)
            col_bounds.append(w)

            for c in range(cols):
                x0 = col_bounds[c] + inset
                y0 = y0_raw + inset
                x1 = col_bounds[c + 1] - inset
                y1 = y1_raw - inset
                cells.append(rgb.crop((x0, y0, x1, y1)))
        return cells


def chroma_key_magenta(
    cell: Image.Image,
    keep_all_components: bool = False,
    keep_main_only: bool = False,
    min_component_px: int = 24,
    drop_top_right_detached: bool = False,
    bg_thresh: int = 34,
    inner_thresh: int = 62,
    dilate_thresh: int = 22,
) -> Image.Image:
    """针对明代写实色板与 JPEG 品红底的无损锐利抠底 + 去品红溢色。"""
    arr = np.asarray(cell.convert("RGB"), dtype=np.int16)
    h, w, _ = arr.shape
    r = arr[:, :, 0]
    g = arr[:, :, 1]
    b = arr[:, :, 2]

    # 品红特征量：明代所有色系（青灰、暗铁、旧锈红、褐木、肤色、暖金）均满足 min(R, B) - G <= 18
    m_score = np.minimum(r, b) - g

    # 1. 从四边漫水填充所有外部品红背景（容忍 JPEG 边缘压缩波动）
    bg = np.zeros((h, w), dtype=bool)
    cand_bg = m_score > bg_thresh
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

    # 2. 清除闭合孔洞（如腿间、臂下、盾牌与手之间、飘带缝隙的孤立品红区）
    inner_magenta = m_score > inner_thresh
    bg |= inner_magenta

    # 3. 剥离紧贴背景的 1px 半品红 JPEG 过渡像素
    bg_dilated = bg.copy()
    bg_dilated[1:, :] |= bg[:-1, :]
    bg_dilated[:-1, :] |= bg[1:, :]
    bg_dilated[:, 1:] |= bg[:, :-1]
    bg_dilated[:, :-1] |= bg[:, 1:]
    bg |= bg_dilated & (m_score > dilate_thresh)

    fg = ~bg

    # 4. 连通域去噪（保留主体与有效独立配件如飞起的斗笠/火花，滤除 JPEG 杂点）
    visited = np.zeros((h, w), dtype=bool)
    comps: list[tuple[int, int, int, int, int, list[tuple[int, int]]]] = []
    for y in range(h):
        for x in range(w):
            if fg[y, x] and not visited[y, x]:
                stack = [(y, x)]
                visited[y, x] = True
                pts: list[tuple[int, int]] = []
                min_x = max_x = x
                min_y = max_y = y
                while stack:
                    py, px = stack.pop()
                    pts.append((py, px))
                    if px < min_x: min_x = px
                    if px > max_x: max_x = px
                    if py < min_y: min_y = py
                    if py > max_y: max_y = py
                    for ny in range(max(0, py - 1), min(h, py + 2)):
                        for nx in range(max(0, px - 1), min(w, px + 2)):
                            if fg[ny, nx] and not visited[ny, nx]:
                                visited[ny, nx] = True
                                stack.append((ny, nx))
                comps.append((len(pts), min_x, min_y, max_x, max_y, pts))

    clean_fg = np.zeros((h, w), dtype=bool)
    if comps:
        comps.sort(key=lambda item: item[0], reverse=True)
        largest = comps[0][0]
        if keep_main_only:
            for py, px in comps[0][5]:
                clean_fg[py, px] = True
        else:
            for count, cx0, cy0, cx1, cy1, pts in comps:
                if drop_top_right_detached and count < largest * 0.15 and cx0 > w * 0.58 and cy1 < h * 0.55:
                    continue
                if keep_all_components:
                    if count >= max(3, min_component_px):
                        for py, px in pts:
                            clean_fg[py, px] = True
                else:
                    if count >= max(min_component_px, int(largest * 0.008)):
                        for py, px in pts:
                            clean_fg[py, px] = True

    # 5. 边缘去品红溢色（针对前景外圈 2px 抑制过高 R/B，保证深暗场景下轮廓绝对干净无粉边）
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
    edge_band = edge1 | edge2

    out = np.zeros((h, w, 4), dtype=np.uint8)
    out[:, :, 0] = arr[:, :, 0].astype(np.uint8)
    out[:, :, 1] = arr[:, :, 1].astype(np.uint8)
    out[:, :, 2] = arr[:, :, 2].astype(np.uint8)
    out[:, :, 3] = np.where(clean_fg, 255, 0).astype(np.uint8)

    # 在边界带抑制品红溢色：当 min(R, B) > G + 4 时压低溢色并适度柔化最外缘半透明
    spill_mask = edge_band & (m_score > 6)
    if np.any(spill_mask):
        ys, xs = np.where(spill_mask)
        for py, px in zip(ys, xs):
            rv, gv, bv = int(arr[py, px, 0]), int(arr[py, px, 1]), int(arr[py, px, 2])
            ms = min(rv, bv) - gv
            # 将品红背景贡献线性扣除（保持暗轮廓与暖红/青灰本色）
            reduce = int(ms * 0.88)
            out[py, px, 0] = max(0, rv - reduce)
            out[py, px, 2] = max(0, bv - reduce)
            if edge1[py, px] and ms > 26:
                out[py, px, 3] = max(90, 255 - (ms - 26) * 5)

    im = Image.fromarray(out, "RGBA")
    bbox = im.getbbox()
    if bbox is None:
        return Image.new("RGBA", (8, 8))
    return im.crop(bbox)


def normalize_vfx_cel(im: Image.Image, target_max: int) -> Image.Image:
    """保持纵横比缩放特效精灵至清晰紧凑尺寸并去微弱半透杂边。"""
    scale = target_max / max(1, max(im.width, im.height))
    nw = max(4, int(round(im.width * scale)))
    nh = max(4, int(round(im.height * scale)))
    resized = im.resize((nw, nh), Image.Resampling.LANCZOS)
    ra = np.asarray(resized, dtype=np.uint8).copy()
    ra[:, :, 3] = np.where(ra[:, :, 3] < 48, 0, ra[:, :, 3])
    return Image.fromarray(ra, "RGBA")


def pack_clip_atlas(name: str, frames: dict[str, Image.Image], max_w: int = MAX_ATLAS_W) -> tuple[int, int]:
    """紧凑行打包 Dora .png + .clip 图集，严格确保宽/高 <= 2048。"""
    items = sorted(frames.items(), key=lambda kv: (-kv[1].height, kv[0]))
    x, y, row_h = GUTTER, GUTTER, 0
    placements: list[tuple[str, Image.Image, int, int]] = []
    used_w = 0
    for key, im in items:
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
    print(f"  [PACK] {name}.png ({atlas_w}x{atlas_h}, {len(placements)} frames, {(ART / f'{name}.png').stat().st_size // 1024}KB)")
    return atlas_w, atlas_h


def make_pixel_leaf(variant: int) -> Image.Image:
    """生成 2 帧精致明代松叶/暗林飘叶像素精灵（无粗黑边，暗松青 + 浅玉青叶脉高光）。"""
    im = Image.new("RGBA", (14, 10), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    if variant == 0:
        d.polygon([(1, 6), (5, 2), (12, 3), (8, 7)], fill=(44, 82, 68, 255))
        d.line([(2, 6), (11, 3)], fill=(112, 152, 134, 255), width=1)
        d.point([(6, 3), (9, 4)], fill=(154, 188, 168, 255))
    else:
        d.polygon([(2, 2), (10, 3), (12, 8), (5, 7)], fill=(58, 96, 78, 255))
        d.line([(3, 3), (11, 7)], fill=(134, 172, 148, 255), width=1)
        d.point([(7, 4), (4, 5)], fill=(176, 206, 184, 255))
    return im


def main() -> None:
    print("=== 开始构建《向西守望》高帧动画与暗黑像素特效图集 ===")

    build_character_motion()

    # ------------------------------------------------------------------ 6. 暗黑像素多帧战斗 & 场景 VFX 图集
    combat_vfx_cells = split_grid_valleys(SRC / "vfx_combat_pixel_12f.jpg", 4, 3, inset=2)
    combat_vfx_raw = [
        chroma_key_magenta(
            c,
            keep_all_components=True,
            min_component_px=3,
            bg_thresh=66 if idx == 7 else 34,
            inner_thresh=84 if idx == 7 else 62,
            dilate_thresh=54 if idx == 7 else 22,
        )
        for idx, c in enumerate(combat_vfx_cells)
    ]
    scene_vfx_cells = split_grid_valleys(SRC / "vfx_scene_alive_12f.jpg", 4, 3, inset=2)
    scene_vfx_raw = [
        chroma_key_magenta(
            c,
            keep_all_components=True,
            min_component_px=3,
            bg_thresh=68 if idx in (6, 7) else 34,
            inner_thresh=86 if idx in (6, 7) else 62,
            dilate_thresh=56 if idx in (6, 7) else 22,
        )
        for idx, c in enumerate(scene_vfx_cells)
    ]

    vfx_frames: dict[str, Image.Image] = {
        "muzzle_0": normalize_vfx_cel(combat_vfx_raw[0], 112),
        "muzzle_1": normalize_vfx_cel(combat_vfx_raw[1], 136),
        "muzzle_2": normalize_vfx_cel(combat_vfx_raw[2], 128),
        "muzzle_3": normalize_vfx_cel(combat_vfx_raw[3], 116),
        "smoke_0": normalize_vfx_cel(combat_vfx_raw[4], 108),
        "smoke_1": normalize_vfx_cel(combat_vfx_raw[5], 128),
        "smoke_2": normalize_vfx_cel(combat_vfx_raw[6], 132),
        "smoke_3": normalize_vfx_cel(combat_vfx_raw[7], 118),
        "hit_spark_0": normalize_vfx_cel(combat_vfx_raw[8], 116),
        "debris_0": normalize_vfx_cel(combat_vfx_raw[9], 124),
        "dust_0": normalize_vfx_cel(combat_vfx_raw[10], 108),
        "dust_1": normalize_vfx_cel(combat_vfx_raw[11], 128),
        "flame_0": normalize_vfx_cel(scene_vfx_raw[0], 96),
        "flame_1": normalize_vfx_cel(scene_vfx_raw[1], 96),
        "flame_2": normalize_vfx_cel(scene_vfx_raw[2], 96),
        "flame_3": normalize_vfx_cel(scene_vfx_raw[3], 96),
        "lantern_flame_0": normalize_vfx_cel(scene_vfx_raw[4], 68),
        "lantern_flame_1": normalize_vfx_cel(scene_vfx_raw[5], 68),
        "rain_splash_0": normalize_vfx_cel(scene_vfx_raw[6], 64),
        "rain_splash_1": normalize_vfx_cel(scene_vfx_raw[7], 68),
        "flag_red_0": normalize_vfx_cel(scene_vfx_raw[8], 108),
        "flag_red_1": normalize_vfx_cel(scene_vfx_raw[9], 108),
        "flag_red_2": normalize_vfx_cel(scene_vfx_raw[10], 108),
        "flag_red_3": normalize_vfx_cel(scene_vfx_raw[11], 108),
        "leaf_0": make_pixel_leaf(0),
        "leaf_1": make_pixel_leaf(1),
    }
    pack_clip_atlas("vfx_ming_fx", vfx_frames)

    print("=== 全部图集构建完成！ ===")


if __name__ == "__main__":
    main()
