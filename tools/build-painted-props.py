"""生成《向西守望》粮棚场景的木柱与板车贴图。

旧版用的是 24x64 / 80x27 的像素小图，放大 4—5 倍后只剩噪点和模糊，
和 bg_granary 这类「平涂块面 + 柔和渐变 + 细颗粒」的插画背景并排时读成一块脏色。

本版按背景的实际取色（bg_granary 柱子受光面 ~(46,36,28)、暗面 ~(24,26,33)、
石础 ~(58,62,70)）重画，并补上背景里有的东西：

* 竖向木纹多尺度拉丝，不是纯渐变；
* 受光左棱 + 冷色右暗面 + 转角面线；
* 铁箍上下压光、铆钉、石础与落地上翻的暗部；
* 板车车板横纹、立柱投影、铁包角、轮辐受光、布褶，
* 以及一圈柔和的深色轮廓——背景里的道具都有这道边，缺了就会读成贴纸。

输出：
    assets/art/prop_post_ming.png   240x900   （世界 40x150，比例 0.2667）
    assets/art/prop_cart_ming.png   480x324   （世界 65x44，比例 1.481）

运行：uv run --no-project --with pillow --with numpy python tools/build-painted-props.py
"""

from __future__ import annotations

import math
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ART = Path(__file__).resolve().parents[1] / "assets" / "art"
SS = 2

# 木色（受光 → 中间调 → 暗部），整体压在背景的明度区间里
WOOD_LIT = (82, 64, 48)
WOOD_TOP = (56, 44, 34)
WOOD_MID = (50, 39, 31)
WOOD_LOW = (34, 27, 22)
WOOD_EDGE = (22, 18, 15)
SHADOW_COOL = (26, 29, 37)

IRON = (64, 68, 76)
IRON_LIT = (112, 118, 128)
IRON_DARK = (28, 30, 36)

CLOTH_DARK = (52, 23, 20)
CLOTH_MID = (86, 38, 30)
CLOTH_LIT = (124, 62, 46)

STONE = (58, 62, 70)
STONE_LIT = (86, 90, 99)
STONE_DARK = (34, 37, 44)

OUTLINE = (14, 15, 18)


# ─────────────────────────────── 基础工具 ───────────────────────────────

def c(rgb):
    return np.array(rgb, dtype=np.float32) / 255.0


def mix(a, b, t):
    t = np.clip(t, 0.0, 1.0)
    if np.isscalar(t):
        return c(a) * (1 - t) + c(b) * t
    t = t[..., None]
    return c(a) * (1 - t) + c(b) * t


def mask_canvas(w, h):
    return Image.new("L", (w, h), 0)


def blur(mask, r):
    if r > 0:
        mask = mask.filter(ImageFilter.GaussianBlur(r))
    return np.asarray(mask, dtype=np.float32) / 255.0


def over(canvas, color, alpha):
    a = alpha[..., None]
    col = color if isinstance(color, np.ndarray) and color.ndim == 3 else c(color)
    canvas *= (1 - a)
    canvas += col * a


def soft_noise(w, h, seed, cell_w, cell_h, scale=1.0):
    """低分辨率噪声拉成指定尺寸：cell 越扁越像笔触，越方越像颗粒。"""
    rng = np.random.default_rng(seed)
    small = rng.random((max(2, int(h / cell_h)), max(2, int(w / cell_w)))).astype(np.float32)
    img = Image.fromarray((small * 255).astype(np.uint8)).resize((w, h), Image.BICUBIC)
    return (np.asarray(img, dtype=np.float32) / 255.0 - 0.5) * scale


def streaks(w, h, seed, scale=1.0):
    """竖向木纹：粗、中、细三层叠加，归一到 ±1 再按需取幅。"""
    s = (
        soft_noise(w, h, seed, 38, 6, 1.00)
        + soft_noise(w, h, seed + 1, 14, 3, 0.55)
        + soft_noise(w, h, seed + 2, 5, 2, 0.28)
    ) / 1.55
    return s * scale


def hstreaks(w, h, seed, scale=1.0):
    s = (
        soft_noise(w, h, seed, 8, 34, 1.00)
        + soft_noise(w, h, seed + 1, 4, 14, 0.55)
        + soft_noise(w, h, seed + 2, 2, 5, 0.28)
    ) / 1.55
    return s * scale


def patches(w, h, seed, scale=1.0):
    """大块色斑：手绘感的来源，比细噪点重要。"""
    s = (
        soft_noise(w, h, seed, 120, 150, 1.00)
        + soft_noise(w, h, seed + 7, 46, 60, 0.60)
        + soft_noise(w, h, seed + 9, 20, 24, 0.32)
    ) / 1.55
    return s * scale


def vgrad(h, stops):
    ys = np.linspace(0.0, 1.0, h)
    out = np.zeros((h, 3), dtype=np.float32)
    pts = sorted(stops, key=lambda s: s[0])
    for i in range(len(pts) - 1):
        (t0, c0), (t1, c1) = pts[i], pts[i + 1]
        seg = (ys >= t0) & (ys <= t1)
        k = (ys[seg] - t0) / max(1e-6, (t1 - t0))
        out[seg] = c(c0) * (1 - k[:, None]) + c(c1) * k[:, None]
    return out


def vfield(h, w, stops):
    """纵向渐变铺满（h 方向变化，横向一致）。"""
    return np.broadcast_to(vgrad(h, stops)[:, None, :], (h, w, 3)).copy()


def rim_alpha(alpha, px, soft):
    """轮廓内收：alpha 减掉内缩后的 alpha，得到一圈贴边。"""
    a = Image.fromarray((np.clip(alpha, 0, 1) * 255).astype(np.uint8), "L")
    inner = a.filter(ImageFilter.MinFilter(int(max(3, px * 2 + 1)))).filter(ImageFilter.GaussianBlur(soft))
    return np.clip(alpha - np.asarray(inner, dtype=np.float32) / 255.0, 0, 1)


def downsample(canvas, alpha, size):
    rgb = Image.fromarray((np.clip(canvas, 0, 1) * 255).astype(np.uint8), "RGB").resize(size, Image.LANCZOS)
    a = Image.fromarray((np.clip(alpha, 0, 1) * 255).astype(np.uint8), "L").resize(size, Image.LANCZOS)
    out = rgb.convert("RGBA")
    out.putalpha(a)
    return out


def lerp(a, b, t):
    return a + (b - a) * t


def scene_match(canvas, w, h, seed, cool=0.10, warm=0.05, grain_amt=0.075):
    """统一压到场景的暗调里：降一点饱和、偏冷一点、加细颗粒。"""
    luma = canvas @ np.array([0.299, 0.587, 0.114], dtype=np.float32)
    canvas = canvas * 0.86 + luma[..., None] * 0.14        # 收饱和度
    canvas = canvas * (1.0 - cool) + c(SHADOW_COOL) * cool  # 冷环境光
    canvas = canvas * (1.0 + warm) - c((18, 10, 6)) * warm  # 一点点暖
    canvas = canvas * (1 + soft_noise(w, h, seed, 2.2, 2.2, grain_amt)[..., None])
    return np.clip(canvas, 0, 1)


# ─────────────────────────────── 木柱 ───────────────────────────────

def build_post(out_w=240, out_h=900):
    w, h = out_w * SS, out_h * SS
    yy = np.linspace(0, 1, h)[:, None]
    xx = np.linspace(0, 1, w)[None, :]

    # 竖向大色块：上端压在梁下最暗，中段受光，柱脚再落一档
    canvas = vfield(h, w, [
        (0.000, WOOD_EDGE),
        (0.012, (34, 27, 21)),
        (0.060, WOOD_TOP),
        (0.240, (60, 47, 36)),
        (0.430, WOOD_MID),
        (0.620, (54, 42, 33)),
        (0.790, (44, 34, 27)),
        (0.930, (31, 25, 21)),
        (1.000, (20, 17, 15)),
    ])

    # 方木的受光左棱 + 右侧冷暗面（背景柱子就是这个结构）
    left_lit = np.exp(-((xx - 0.155) ** 2) / (2 * 0.115 ** 2)) * (1.0 - 0.35 * yy)
    canvas = canvas * (1 + left_lit[..., None] * 0.42)
    edge_dark = np.exp(-((xx - 0.955) ** 2) / (2 * 0.055 ** 2))
    canvas = canvas * (1 - edge_dark[..., None] * 0.30)
    right_shadow = np.clip((xx - 0.62) / 0.38, 0, 1) ** 1.4
    canvas = canvas * (1 - right_shadow[..., None] * 0.34) + c(SHADOW_COOL) * right_shadow[..., None] * 0.115

    # 转角面线：木方两个面之间那道软暗线，靠左一点更自然
    facet = mask_canvas(w, h)
    fd = ImageDraw.Draw(facet)
    pts = [(0.655 * w + math.sin(t * 2.1) * w * 0.006, t * h) for t in np.linspace(0, 1, 24)]
    for i in range(len(pts) - 1):
        fd.line([pts[i], pts[i + 1]], fill=150, width=max(2, int(w * 0.014)))
    canvas *= (1 - blur(facet, w * 0.012)[..., None] * 0.26)

    # 竖向木纹：贴边处淡一点，避免整根柱子长毛
    grain = streaks(w, h, 11, 1.0)
    grain_v = np.clip(0.55 + 0.75 * np.sin(yy * 3.1 + 0.6), 0, 1)  # 中段更明显
    canvas = canvas * (1 + grain[..., None] * 0.085 * grain_v[..., None])

    # 几道深色木裂（多数在中下段）
    for gx, gtop, glow_p, darkness in (
        (0.245, 0.30, 0.52, 0.30),
        (0.335, 0.48, 0.34, 0.24),
        (0.520, 0.36, 0.46, 0.26),
        (0.735, 0.22, 0.40, 0.20),
        (0.885, 0.44, 0.30, 0.18),
    ):
        line = mask_canvas(w, h)
        ld = ImageDraw.Draw(line)
        pts = [(gx * w + math.sin(t * 5.4 + gx * 12) * w * 0.010, (gtop + t * glow_p) * h)
               for t in np.linspace(0, 1, 28)]
        for i in range(len(pts) - 1):
            ld.line([pts[i], pts[i + 1]], fill=255, width=max(2, int(w * 0.013)))
        canvas *= (1 - blur(line, w * 0.006)[..., None] * darkness)

    # 两道铁箍
    for by in (0.315, 0.655):
        band_h = int(h * 0.0125)
        y0 = int(by * h)
        seg = vgrad(band_h, [
            (0.00, IRON_DARK),
            (0.16, IRON_LIT),
            (0.38, IRON),
            (0.82, IRON_DARK),
            (1.00, (18, 20, 24)),
        ])
        band = np.zeros((h, w, 3), dtype=np.float32)
        band[y0:y0 + band_h] = seg[:, None, :]
        band = band * (1 + soft_noise(w, h, 31 + y0, 4, 2, 0.10)[..., None])
        m = mask_canvas(w, h)
        ImageDraw.Draw(m).rectangle([-w * 0.02, y0, w * 1.02, y0 + band_h], fill=255)
        bm = blur(m, w * 0.0022)
        over(canvas, np.clip(band, 0, 1), bm)
        # 箍下投影 + 箍上细亮线
        sh = mask_canvas(w, h)
        ImageDraw.Draw(sh).rectangle([-w * 0.02, y0 + band_h, w * 1.02, y0 + band_h + int(h * 0.009)], fill=255)
        canvas *= (1 - blur(sh, h * 0.0055)[..., None] * 0.55)
        top = mask_canvas(w, h)
        ImageDraw.Draw(top).rectangle([-w * 0.02, y0, w * 1.02, y0 + max(2, band_h * 0.18)], fill=255)
        over(canvas, IRON_LIT, blur(top, w * 0.002) * 0.42)
        # 铆钉
        studs = mask_canvas(w, h)
        sd = ImageDraw.Draw(studs)
        for nx in (0.10, 0.35, 0.66, 0.90):
            sd.ellipse([nx * w - w * 0.008, y0 + band_h * 0.30,
                        nx * w + w * 0.008, y0 + band_h * 0.82], fill=255)
        st = blur(studs, w * 0.0018)
        over(canvas, IRON_LIT, st * 0.55)
        canvas *= (1 - (np.roll(st, (int(band_h * 0.5), int(w * 0.002)), axis=(0, 1)) -
                        st).clip(0, 1)[..., None] * 0.35)

    # 柱脚石础
    plinth_top = int(h * 0.944)
    plinth = mask_canvas(w, h)
    ImageDraw.Draw(plinth).rectangle([-w * 0.05, plinth_top, w * 1.05, h], fill=255)
    pm = blur(plinth, w * 0.0035)
    stone = vfield(h, w, [
        (0.000, STONE_LIT),
        (0.006, STONE),
        (0.030, (46, 49, 56)),
        (1.000, STONE_DARK),
    ])
    stone = stone * (1 + soft_noise(w, h, 41, 7, 3, 0.10)[..., None])
    over(canvas, np.clip(stone, 0, 1), pm)
    # 石础上棱的亮口 + 与柱子交接的暗线
    lip = mask_canvas(w, h)
    ImageDraw.Draw(lip).rectangle([-w * 0.05, plinth_top, w * 1.05, plinth_top + h * 0.004], fill=255)
    over(canvas, (120, 124, 132), blur(lip, w * 0.0022) * 0.45)
    seam = mask_canvas(w, h)
    ImageDraw.Draw(seam).rectangle([-w * 0.05, plinth_top - h * 0.004, w * 1.05, plinth_top], fill=255)
    canvas *= (1 - blur(seam, h * 0.004)[..., None] * 0.45)

    # 顶部压在梁下
    cap = mask_canvas(w, h)
    ImageDraw.Draw(cap).rectangle([-w * 0.02, 0, w * 1.02, int(h * 0.022)], fill=255)
    canvas *= (1 - blur(cap, h * 0.010)[..., None] * 0.55)
    # 柱脚落地暗
    foot = mask_canvas(w, h)
    ImageDraw.Draw(foot).rectangle([-w * 0.05, int(h * 0.992), w * 1.05, h], fill=255)
    canvas *= (1 - blur(foot, h * 0.005)[..., None] * 0.45)

    canvas = scene_match(canvas, w, h, 3, cool=0.095, warm=0.04, grain_amt=0.070)

    # 左右各留一像素柔边，贴到背景里不出现硬切
    alpha = np.ones((h, w), dtype=np.float32)
    lr = np.clip(np.minimum(xx, 1 - xx) / 0.012, 0, 1)
    alpha = alpha * (0.55 + 0.45 * lr)
    return downsample(canvas, alpha, (out_w, out_h))


# ─────────────────────────────── 板车 ───────────────────────────────

def build_cart(out_w=480, out_h=324):
    w, h = out_w * SS, out_h * SS
    canvas = np.zeros((h, w, 3), dtype=np.float32)
    alpha = np.zeros((h, w), dtype=np.float32)

    # 沿用旧精灵在游戏里的版面：左 1/4 是红布位，车身占右侧，两轮压在下沿
    bx0, bx1 = 0.255 * w, 0.982 * w
    top, bot = 0.062 * h, 0.560 * h
    wr = 0.266 * h
    cy = 0.732 * h
    wheels = (0.415 * w, 0.790 * w)
    XX = np.arange(w)[None, :]
    YY = np.arange(h)[:, None]

    # ── 车轮
    for cx in wheels:
        wmask = mask_canvas(w, h)
        ImageDraw.Draw(wmask).ellipse([cx - wr, cy - wr, cx + wr, cy + wr], fill=255)
        wm = blur(wmask, w * 0.0012)

        # 轮辐
        spokes = mask_canvas(w, h)
        sd = ImageDraw.Draw(spokes)
        for s_i in range(8):
            a = s_i * math.tau / 8 + 0.22
            hx, hy = math.cos(a), math.sin(a)
            nx, ny = -hy, hx
            r0, r1 = wr * 0.14, wr * 0.80
            h0, h1 = wr * 0.060, wr * 0.038
            sd.polygon([
                (cx + hx * r0 + nx * h0, cy + hy * r0 + ny * h0),
                (cx + hx * r0 - nx * h0, cy + hy * r0 - ny * h0),
                (cx + hx * r1 - nx * h1, cy + hy * r1 - ny * h1),
                (cx + hx * r1 + nx * h1, cy + hy * r1 + ny * h1),
            ], fill=255)
        sp = blur(spokes, w * 0.0012)
        spoke_col = vfield(h, w, [(0.0, (118, 94, 68)), (0.45, (92, 73, 54)), (1.0, (58, 46, 36))])
        spoke_col = spoke_col * (1 + soft_noise(w, h, 53, 3, 26, 0.10)[..., None])
        over(canvas, np.clip(spoke_col, 0, 1), sp)
        # 辐条压一圈暗边，避免糊成一片
        canvas *= (1 - (rim_alpha(sp, 1, w * 0.0009))[..., None] * 0.28)
        alpha = np.maximum(alpha, sp * wm)

        # 轮辋（外圈木）
        felloe = mask_canvas(w, h)
        fd = ImageDraw.Draw(felloe)
        fd.ellipse([cx - wr * 0.94, cy - wr * 0.94, cx + wr * 0.94, cy + wr * 0.94], fill=255)
        fd.ellipse([cx - wr * 0.74, cy - wr * 0.74, cx + wr * 0.74, cy + wr * 0.74], fill=0)
        fl = blur(felloe, w * 0.0012)
        fy = np.clip((YY - (cy - wr)) / (2 * wr), 0, 1)
        felloe_col = np.zeros((h, w, 3), dtype=np.float32)
        felloe_col[:] = (mix((110, 88, 64), (140, 112, 84), 0.45) * (1.06 - 0.44 * fy))[:, None, :]
        over(canvas, np.clip(felloe_col, 0, 1), fl)
        # 轮辋分节暗缝
        seg = mask_canvas(w, h)
        sgd = ImageDraw.Draw(seg)
        for s_i in range(8):
            a = s_i * math.tau / 8 + 0.22 + math.tau / 16
            sgd.line([
                (cx + math.cos(a) * wr * 0.74, cy + math.sin(a) * wr * 0.74),
                (cx + math.cos(a) * wr * 0.94, cy + math.sin(a) * wr * 0.94),
            ], fill=255, width=max(2, int(wr * 0.03)))
        canvas *= (1 - blur(seg, w * 0.0016)[..., None] * 0.42)
        alpha = np.maximum(alpha, fl * wm)

        # 铁箍胎面
        tyre = mask_canvas(w, h)
        td = ImageDraw.Draw(tyre)
        td.ellipse([cx - wr, cy - wr, cx + wr, cy + wr], fill=255)
        td.ellipse([cx - wr * 0.94, cy - wr * 0.94, cx + wr * 0.94, cy + wr * 0.94], fill=0)
        ty = blur(tyre, w * 0.0012)
        over(canvas, (36, 38, 43), ty)
        arc = mask_canvas(w, h)
        ImageDraw.Draw(arc).arc([cx - wr * 0.97, cy - wr * 0.97, cx + wr * 0.97, cy + wr * 0.97],
                               158, 300, fill=255, width=max(2, int(wr * 0.055)))
        over(canvas, (86, 92, 102), blur(arc, w * 0.0035) * 0.55)
        alpha = np.maximum(alpha, ty * wm)

        # 轮毂
        hub = mask_canvas(w, h)
        ImageDraw.Draw(hub).ellipse([cx - wr * 0.175, cy - wr * 0.175, cx + wr * 0.175, cy + wr * 0.175], fill=255)
        hb = blur(hub, w * 0.0012)
        hub_col = vfield(h, w, [(0.0, (128, 102, 78)), (0.55, (96, 76, 58)), (1.0, (56, 44, 35))])
        over(canvas, np.clip(hub_col, 0, 1), hb)
        alpha = np.maximum(alpha, hb * wm)
        hband = mask_canvas(w, h)
        ImageDraw.Draw(hband).ellipse([cx - wr * 0.115, cy - wr * 0.115, cx + wr * 0.115, cy + wr * 0.115],
                                      outline=255, width=max(2, int(wr * 0.028)))
        over(canvas, (42, 44, 49), blur(hband, w * 0.0018) * 0.9)
        canvas *= (1 - rim_alpha(hb, 1, w * 0.0012)[..., None] * 0.30)

        # 车轮整体受光（左上亮、右下暗）
        gx = np.linspace(-1, 1, w)[None, :]
        gy = np.linspace(-1, 1, h)[:, None]
        lit = np.clip(1.06 - 0.20 * ((gx * 0.8 + 0.25) ** 2 + (gy * 0.8 + 0.3) ** 2), 0.80, 1.06)
        canvas = canvas * (1 + (lit - 1)[..., None] * wm[..., None])

    # ── 车斗
    body_field = vfield(h, w, [
        (0.00, (94, 74, 55)),
        (0.35, (78, 61, 46)),
        (0.75, (60, 47, 37)),
        (1.00, (44, 35, 28)),
    ])
    body_field = body_field * (1 + hstreaks(w, h, 21, 1.0)[..., None] * 0.075)
    bx = np.clip((XX - bx0) / (bx1 - bx0), 0, 1)
    body_field = body_field * (1.02 - 0.14 * bx ** 1.5)[..., None]

    bmask = mask_canvas(w, h)
    ImageDraw.Draw(bmask).rounded_rectangle([bx0, top, bx1, bot], radius=w * 0.005, fill=255)
    bm = blur(bmask, w * 0.0010)
    over(canvas, np.clip(body_field, 0, 1), bm)
    alpha = np.maximum(alpha, bm)

    # 板缝（上亮下暗，像手绘的板缘）
    for i in (1, 2):
        y = top + (bot - top) * i / 3.0
        m = mask_canvas(w, h)
        ImageDraw.Draw(m).rectangle([bx0, y - h * 0.0035, bx1, y + h * 0.0035], fill=255)
        canvas *= (1 - blur(m, h * 0.0018)[..., None] * 0.62)
        lit = mask_canvas(w, h)
        ImageDraw.Draw(lit).rectangle([bx0, y + h * 0.0045, bx1, y + h * 0.0085], fill=255)
        over(canvas, (146, 120, 92), blur(lit, h * 0.0024) * 0.20)
    # 车板上缘受光
    toplight = mask_canvas(w, h)
    ImageDraw.Draw(toplight).rectangle([bx0, top, bx1, top + h * 0.012], fill=255)
    over(canvas, (132, 108, 82), blur(toplight, h * 0.004) * 0.30)

    # 上下包木
    for y0, y1, c_top, c_low in ((top - h * 0.024, top + h * 0.005, (128, 104, 80), (88, 69, 52)),
                                 (bot - h * 0.022, bot + h * 0.004, (66, 52, 41), (36, 28, 23))):
        m = mask_canvas(w, h)
        ImageDraw.Draw(m).rectangle([bx0 - w * 0.004, y0, bx1 + w * 0.004, y1], fill=255)
        mm = blur(m, w * 0.0012)
        col = np.zeros((h, w, 3), dtype=np.float32)
        col[:] = vgrad(h, [(0.0, c_top), (1.0, c_low)])[:, None, :]
        over(canvas, col, mm)
        alpha = np.maximum(alpha, mm)

    # 四根立柱：柱头略高出车斗上沿，柱侧带投影
    for cx_n in (0.272, 0.475, 0.700, 0.955):
        px = cx_n * w
        pw = w * 0.0105
        m = mask_canvas(w, h)
        ImageDraw.Draw(m).rectangle([px - pw, top - h * 0.046, px + pw, bot + h * 0.004], fill=255)
        pm = blur(m, w * 0.0011)
        col = np.zeros((h, w, 3), dtype=np.float32)
        col[:] = vgrad(h, [(0.0, (126, 102, 78)), (0.45, (88, 70, 53)), (1.0, (44, 35, 28))])[:, None, :]
        over(canvas, col, pm)
        alpha = np.maximum(alpha, pm)
        # 柱左侧亮棱
        hi = mask_canvas(w, h)
        ImageDraw.Draw(hi).rectangle([px - pw, top - h * 0.046, px - pw + w * 0.0035, bot], fill=255)
        over(canvas, (158, 130, 100), blur(hi, w * 0.0016) * 0.34)
        # 柱右侧投在车板上的暗影
        cast = mask_canvas(w, h)
        ImageDraw.Draw(cast).rectangle([px + pw, top, px + pw + w * 0.012, bot], fill=255)
        canvas *= (1 - blur(cast, w * 0.004)[..., None] * 0.34)
        # 柱头下沿暗边
        capsh = mask_canvas(w, h)
        ImageDraw.Draw(capsh).rectangle([px - pw, top - h * 0.024, px + pw, top - h * 0.016], fill=255)
        canvas *= (1 - blur(capsh, w * 0.0018)[..., None] * 0.40)

    # 铁包角
    for cx_n in (0.272, 0.955):
        px = cx_n * w
        m = mask_canvas(w, h)
        ImageDraw.Draw(m).rectangle([px - w * 0.015, top - h * 0.030, px + w * 0.015, top + h * 0.030], fill=255)
        mm = blur(m, w * 0.0012)
        over(canvas, (58, 61, 68), mm)
        alpha = np.maximum(alpha, mm)
        top_hi = mask_canvas(w, h)
        ImageDraw.Draw(top_hi).rectangle([px - w * 0.015, top - h * 0.030, px + w * 0.015, top - h * 0.024], fill=255)
        over(canvas, (96, 101, 110), blur(top_hi, w * 0.0014) * 0.45)

    # ── 左端旧红布
    cx_top0, cx_top1 = 0.148 * w, 0.258 * w
    cx_low0, cx_low1 = 0.098 * w, 0.286 * w
    c_top = 0.105 * h
    c_low = 0.985 * h
    poly = [(cx_top0, c_top), (cx_top1, c_top + h * 0.012)]
    steps = 8
    for i in range(steps + 1):
        t = i / steps
        x = lerp(cx_top1, cx_low1, t) + math.sin(t * 3.4) * w * 0.006
        poly.append((x, lerp(c_top + h * 0.012, c_low - h * 0.05, t)))
    for i in range(1, 6):
        t = i / 5
        drop = h * 0.042 if i % 2 else 0.0
        poly.append((lerp(cx_low1, cx_low0, t), c_low - h * 0.05 + drop))
    for i in range(steps + 1):
        t = i / steps
        x = lerp(cx_low0, cx_top0, t) - math.sin(t * 3.1) * w * 0.004
        poly.append((x, lerp(c_low - h * 0.05, c_top, t)))
    cloth = mask_canvas(w, h)
    ImageDraw.Draw(cloth).polygon(poly, fill=255)
    cm = blur(cloth, w * 0.0014)

    xx = np.arange(w)[None, :] / w
    yy = np.arange(h)[:, None] / h
    fold = 0.5 + 0.28 * np.sin(xx * 46 + 0.7) + 0.14 * np.sin(xx * 96 + 2.4) + 0.10 * np.sin(yy * 6 + xx * 9)
    cloth_col = mix(CLOTH_DARK, CLOTH_MID, np.clip(fold, 0, 1))
    cloth_col = cloth_col * (1.03 - 0.34 * np.clip((yy - 0.10) * 1.2, 0, 1))[..., None]
    # 布料自身的细横纹
    cloth_col = cloth_col * (1 + hstreaks(w, h, 63, 1.0)[..., None] * 0.10)
    over(canvas, np.clip(cloth_col, 0, 1), cm)
    alpha = np.maximum(alpha, cm)

    fold_edge = mask_canvas(w, h)
    fe = ImageDraw.Draw(fold_edge)
    for i in range(3):
        fx = lerp(cx_top0, cx_low1, 0.25 + i * 0.25)
        fe.line([(fx, c_top + h * 0.04), (fx + w * 0.012, c_low - h * 0.10)], fill=255,
                width=max(2, int(w * 0.0040)))
    over(canvas, CLOTH_LIT, blur(fold_edge, w * 0.0030) * 0.26)

    # 红布压住车身的接触暗部
    cast = mask_canvas(w, h)
    ImageDraw.Draw(cast).rectangle([cx_top1 - w * 0.01, c_top, cx_top1 + w * 0.022, bot], fill=255)
    canvas *= (1 - blur(cast, w * 0.006)[..., None] * 0.34)

    # 车斗下沿贴地暗
    under = mask_canvas(w, h)
    ImageDraw.Draw(under).rectangle([bx0, bot, bx1, bot + h * 0.045], fill=255)
    canvas *= (1 - blur(under, h * 0.012)[..., None] * 0.28)

    # ── 统一气氛
    yv = np.linspace(0, 1, h)[:, None]
    canvas = canvas * np.clip(1.00 - 0.22 * yv, 0.80, 1.00)[..., None]
    canvas = scene_match(canvas, w, h, 12, cool=0.10, warm=0.05, grain_amt=0.075)

    # 轮廓：背景道具都有一圈柔和的深边，贴纸感主要来自缺这一圈
    rim = rim_alpha(alpha, max(1, int(w * 0.0035)), w * 0.0028)
    canvas *= (1 - rim[..., None] * 0.42)

    img = downsample(canvas, alpha, (out_w, out_h))
    # 最终轻微软化，和背景的边缘柔度对齐
    blurred = img.filter(ImageFilter.GaussianBlur(0.4))
    blurred.putalpha(img.getchannel("A"))
    return blurred


def main() -> None:
    build_post().save(ART / "prop_post_ming.png")
    build_cart().save(ART / "prop_cart_ming.png")
    print("wrote", ART / "prop_post_ming.png")
    print("wrote", ART / "prop_cart_ming.png")


if __name__ == "__main__":
    main()
