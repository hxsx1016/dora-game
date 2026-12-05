#!/usr/bin/env python3
"""
Build 1:1 world-space Ming architectural facade atlas (`assets/art/world_facades.png` + `.clip`)
from existing 640x360 Ming backdrops using top-down silhouette sky-stripping (zero roof tile erosion)
and alpha-composited warm lanterns.

Run with Pillow-enabled Python:
  /home/lvziw/.venvs/vnc/bin/python tools/build-world-facades.py
"""
import os
from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ART = os.path.join(ROOT, "assets", "art")
OUT_PNG = os.path.join(ART, "world_facades.png")
OUT_CLIP = os.path.join(ART, "world_facades.clip")


def luma_of(rgb):
    return 0.299 * rgb[0] + 0.587 * rgb[1] + 0.114 * rgb[2]


def strip_sky_clean(img: Image.Image, plinth_y: int, mode: str) -> Image.Image:
    """Crop bottom cleanly at plinth_y+4 and remove sky ONLY above the architectural silhouette."""
    w, h = img.size
    crop_h = min(h, plinth_y + 4)
    im = img.crop((0, 0, w, crop_h)).convert("RGBA")
    if mode == "interior":
        return im

    px = im.load()
    cw, ch = im.size

    if mode == "ridge":
        # Smooth sky fade above mountains so zero horizontal seam appears against L0 night sky
        for y in range(ch):
            for x in range(cw):
                r, g, b, _ = px[x, y]
                if y < 126:
                    t = max(0.0, min(1.0, (y - 36) / 90.0))
                    px[x, y] = (r, g, b, int(255 * (t * t)))
        return im.crop((0, 32, cw, ch))

    # Helper: piecewise-linear envelope y(x) defining minimum valid y before roofline can start
    def poly_env(x: int, pts):
        if x <= pts[0][0]:
            return pts[0][1]
        for i in range(len(pts) - 1):
            x0, y0 = pts[i]
            x1, y1 = pts[i + 1]
            if x0 <= x <= x1:
                if x1 == x0:
                    return y0
                t = (x - x0) / float(x1 - x0)
                return int(round(y0 + (y1 - y0) * t))
        return pts[-1][1]

    # Top-down per-column silhouette finder constrained by exact architectural roof envelopes
    roof_y = [0] * cw
    for x in range(cw):
        hit = 0
        if mode == "gate":
            # Left wall battlements start at y=58 (brazier at x=36..72 reaches y=38);
            # Right gatehouse eaves start around x=334 (upturned corner y=26, upper tier y=0..24)
            env = poly_env(x, [(0, 56), (34, 56), (44, 38), (66, 38), (74, 58), (330, 58), (336, 26), (374, 24), (404, 18), (639, 18)])
            max_scan = 84 if x < 332 else 46
            hit = max_scan
            for y in range(env, max_scan):
                r, g, b, _ = px[x, y]
                l = luma_of((r, g, b))
                if b >= r + 2 and l >= 24:
                    hit = y
                    break
                if 34 <= x <= 74 and r > 140 and g > 65:
                    hit = y
                    break
        elif mode == "checkpoint":
            # Keep cranes + stone wall + shed + right bastion cleanly
            max_scan = 158
            hit = max_scan
            for y in range(18, max_scan):
                r, g, b, _ = px[x, y]
                l = luma_of((r, g, b))
                if (r >= b + 4 and l > 20) or (l < 22 and y > 22):
                    hit = y
                    break
                if x >= 528 and y >= 28 and l < 62:
                    hit = y
                    break
        elif mode == "archway":
            # Exact 3-tier archway envelope: left battlements (y=138), stepped 3-tier pagoda roof (x=166..476 up to y=30), right battlements (y=138)
            env = poly_env(x, [
                (0, 140), (120, 140), (144, 166), (168, 128), (186, 114),
                (206, 92), (242, 68), (254, 30), (388, 30), (400, 68),
                (436, 92), (456, 114), (474, 128), (496, 166), (520, 140), (639, 140),
            ])
            max_scan = min(192, env + 48)
            hit = max_scan
            for y in range(env, max_scan):
                r, g, b, _ = px[x, y]
                l = luma_of((r, g, b))
                if (r >= b - 3 and l > 16) or l < 24:
                    hit = y
                    break
        elif mode == "drygoods":
            # Exact roof ridge envelope of drygoods shops (skips moon & clouds completely!)
            env = poly_env(x, [
                (0, 44), (72, 44), (96, 36), (114, 72), (126, 62),
                (176, 66), (314, 66), (336, 34), (506, 38), (524, 24), (639, 28),
            ])
            max_scan = min(116, env + 36)
            hit = max_scan
            for y in range(env, max_scan):
                r, g, b, _ = px[x, y]
                l = luma_of((r, g, b))
                if y < 96 and l > 125 and b >= r - 2:
                    continue
                if l < 22 or (r >= b + 2 and l > 20):
                    hit = y
                    break
        else:
            # "street": 3 two-story Ming shops + 2 alley walls
            env = poly_env(x, [
                (0, 82), (48, 82), (62, 42), (174, 42), (206, 66), (238, 120),
                (256, 82), (402, 82), (424, 120), (450, 74), (540, 64), (574, 42), (639, 68),
            ])
            max_scan = min(162, env + 36)
            hit = max_scan
            for y in range(env, max_scan):
                r, g, b, _ = px[x, y]
                l = luma_of((r, g, b))
                if l < 20:
                    hit = y
                    break
                prev_l = luma_of(px[x, max(0, y - 2)][:3])
                if l - prev_l > 26 and l > 58:
                    hit = y
                    break
        roof_y[x] = hit

    # 3-tap median smoothing on roof_y
    smooth_y = list(roof_y)
    for x in range(1, cw - 1):
        tri = sorted((roof_y[x - 1], roof_y[x], roof_y[x + 1]))
        smooth_y[x] = tri[1]

    for x in range(cw):
        ry = smooth_y[x]
        for y in range(0, min(ch, ry)):
            dist = ry - y
            if dist <= 3:
                r, g, b, _ = px[x, y]
                a = int(255 * (1.0 - dist / 4.0) * 0.60)
                px[x, y] = (r, g, b, a)
            else:
                px[x, y] = (0, 0, 0, 0)

    # Interior sky-pocket cleanup: remove bright sky triangles trapped inside crane trusses,
    # Paifang archway openings, and stray sky/fire nubs above wall battlements.
    if mode in ("archway", "checkpoint", "street", "gate"):
        max_pocket_y = int(ch * (0.72 if mode == "archway" else (0.58 if mode == "checkpoint" else 0.42)))
        for y in range(0, min(ch, max_pocket_y)):
            for x in range(cw):
                r, g, b, a = px[x, y]
                if a == 0:
                    continue
                l = luma_of((r, g, b))
                if mode == "archway":
                    # Light-blue/silver dithered night sky trapped under stone Paifang lintels & eaves
                    if (b >= r + 10 and b >= 84 and l >= 72) or (y < 145 and b >= r + 6 and l >= 96):
                        px[x, y] = (0, 0, 0, 0)
                elif mode == "checkpoint":
                    # Light-blue sky trapped inside triangular timber crane trusses & between wall crenels
                    if b >= r + 10 and b >= 80 and l >= 66:
                        px[x, y] = (0, 0, 0, 0)
                elif mode == "street":
                    # Stray bright cloud/sky patch behind high roof ridges
                    if y < 92 and b >= r + 6 and l >= 94:
                        px[x, y] = (0, 0, 0, 0)
                elif mode == "gate":
                    # Stray warm fire-sky rectangle peeking above the left wall crenellations (x=130..336)
                    if y < 74 and 130 <= x <= 338 and r > b + 28 and r > 110:
                        px[x, y] = (0, 0, 0, 0)

    top_y = max(0, min(smooth_y) - 4)
    return im.crop((0, top_y, cw, ch))


def composite_glow(base: Image.Image, cx: int, cy: int, rings):
    """Properly alpha-composite soft warm lantern glow OVER an opaque RGBA base (never punching holes)."""
    glow = Image.new("RGBA", base.size, (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    for rad, rgba in rings:
        gd.ellipse([(cx - rad, cy - rad), (cx + rad, cy + rad)], fill=rgba)
    return Image.alpha_composite(base, glow)


def build_courtyard_wall(w: int = 320, h: int = 230) -> Image.Image:
    """Ming blue-grey courtyard brick wall with tiled coping and open arched wooden gateway."""
    im = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    # Stone plinth along bottom
    d.rectangle([(0, h - 18), (w - 1, h - 1)], fill=(38, 46, 60, 255), outline=(12, 16, 24, 255))
    # Main brick wall body (y = 64..h-18)
    wall_top = 64
    d.rectangle([(0, wall_top), (w - 1, h - 18)], fill=(28, 36, 48, 255), outline=(10, 14, 22, 255))
    for row_i, y in enumerate(range(wall_top + 6, h - 22, 12)):
        d.line([(0, y), (w - 1, y)], fill=(16, 22, 32, 255), width=1)
        off = (row_i % 2) * 14
        for x in range(off, w, 28):
            d.line([(x, y), (x, min(h - 19, y + 12))], fill=(18, 24, 34, 255), width=1)
            if (x + row_i * 7) % 5 == 0:
                d.rectangle([(x + 2, y + 2), (min(w - 2, x + 24), min(h - 21, y + 9))], fill=(38, 48, 64, 255))
    # Tiled coping eave
    d.polygon([(0, 64), (10, 42), (w - 10, 42), (w - 1, 64)], fill=(22, 30, 44, 255), outline=(10, 14, 20, 255))
    for x in range(12, w - 12, 14):
        d.line([(x, 42), (x - 4, 63)], fill=(44, 56, 74, 255), width=2)
    d.line([(8, 42), (w - 8, 42)], fill=(80, 98, 120, 255), width=2)

    # Open arched courtyard gateway on right (x = 186..282)
    gx0, gx1 = 188, 282
    gy0 = 84
    d.polygon([(gx0 - 24, 56), (gx0 - 10, 14), (gx1 + 10, 14), (gx1 + 24, 56)], fill=(26, 34, 48, 255), outline=(10, 14, 22, 255))
    d.line([(gx0 - 14, 14), (gx1 + 14, 14)], fill=(96, 114, 136, 255), width=2)
    for x in range(gx0 - 8, gx1 + 10, 12):
        d.line([(x, 16), (x, 54)], fill=(48, 62, 82, 255), width=2)
    d.rectangle([(gx0 - 10, 56), (gx0, h - 18)], fill=(54, 34, 24, 255), outline=(14, 10, 8, 255))
    d.rectangle([(gx1, 56), (gx1 + 10, h - 18)], fill=(54, 34, 24, 255), outline=(14, 10, 8, 255))
    d.rectangle([(gx0 - 12, 56), (gx1 + 12, 74)], fill=(64, 42, 28, 255), outline=(14, 10, 8, 255))
    # Punch transparent arch opening so night sky & street show right through
    d.rectangle([(gx0 + 1, gy0 + 18), (gx1 - 1, h - 18)], fill=(0, 0, 0, 0))
    d.pieslice([(gx0 + 1, gy0 - 10), (gx1 - 1, gy0 + 54)], 180, 360, fill=(0, 0, 0, 0))

    # Alpha-composited warm iron wall lantern left of gate
    lx, ly = gx0 - 30, 112
    im = composite_glow(im, lx, ly + 5, [
        (36, (214, 132, 58, 28)),
        (22, (232, 158, 76, 48)),
        (12, (246, 194, 108, 78)),
    ])
    d2 = ImageDraw.Draw(im)
    d2.line([(lx, 84), (lx, ly)], fill=(20, 22, 28, 255), width=2)
    d2.rectangle([(lx - 5, ly), (lx + 5, ly + 11)], fill=(244, 186, 102, 255), outline=(34, 22, 14, 255))
    return im


def build_cutaway_roof(w: int = 384, h: int = 128) -> Image.Image:
    """Dark Ming tiled cutaway roof cap (fades smoothly over interiors when player steps outside)."""
    im = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.polygon([(0, h - 10), (26, 18), (w - 26, 18), (w - 1, h - 10)], fill=(18, 24, 36, 250), outline=(8, 11, 18, 255))
    d.line([(22, 18), (w - 22, 18)], fill=(92, 110, 134, 255), width=3)
    d.polygon([(14, 24), (24, 6), (34, 20)], fill=(38, 48, 66, 255), outline=(10, 14, 22, 255))
    d.polygon([(w - 34, 20), (w - 24, 6), (w - 14, 24)], fill=(38, 48, 66, 255), outline=(10, 14, 22, 255))
    for x in range(28, w - 26, 14):
        d.line([(x, 20), (x - 6, h - 12)], fill=(34, 44, 62, 255), width=2)
        d.line([(x + 3, 22), (x - 3, h - 12)], fill=(10, 14, 22, 255), width=1)
    d.rectangle([(0, h - 14), (w - 1, h - 1)], fill=(44, 28, 20, 255), outline=(14, 10, 8, 255))
    return im


def build_shelter_shed(w: int = 360, h: int = 236) -> Image.Image:
    """Mid-mountain wooden wind-lantern shelter shed for north_road Segment B (alpha-composited glow)."""
    im = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    # Stone floor plinth
    d.rectangle([(12, h - 16), (w - 12, h - 1)], fill=(46, 52, 64, 255), outline=(16, 20, 28, 255))
    # Back timber wall
    d.rectangle([(26, 74), (w - 26, h - 16)], fill=(32, 24, 19, 255), outline=(12, 10, 8, 255))
    for x in range(42, w - 26, 18):
        d.line([(x, 76), (x, h - 17)], fill=(20, 15, 12, 255), width=1)

    # Softly alpha-composite warm lantern glow over the solid timber wall
    cx, cy = w // 2, 114
    im = composite_glow(im, cx, cy, [
        (96, (212, 134, 56, 26)),
        (64, (230, 158, 72, 42)),
        (36, (244, 186, 98, 66)),
        (18, (252, 214, 138, 96)),
    ])
    d = ImageDraw.Draw(im)
    # Timber posts
    for px in (24, 112, w - 122, w - 34):
        d.rectangle([(px, 68), (px + 10, h - 16)], fill=(66, 44, 28, 255), outline=(18, 12, 8, 255))
    # Crossbeam
    d.rectangle([(18, 66), (w - 18, 78)], fill=(74, 48, 30, 255), outline=(18, 12, 8, 255))
    # Pitched roof
    d.polygon([(4, 72), (34, 18), (w - 34, 18), (w - 4, 72)], fill=(30, 34, 44, 255), outline=(12, 14, 20, 255))
    d.line([(30, 18), (w - 30, 18)], fill=(102, 116, 134, 255), width=3)
    for x in range(38, w - 36, 14):
        d.line([(x, 20), (x - 8, 70)], fill=(48, 56, 70, 255), width=2)
    # Hanging lantern
    d.line([(cx, 78), (cx, cy - 10)], fill=(24, 18, 14, 255), width=2)
    d.rectangle([(cx - 8, cy - 10), (cx + 8, cy + 12)], fill=(248, 206, 124, 255), outline=(48, 30, 16, 255))
    # Straw mat on left corner
    d.rectangle([(48, h - 30), (108, h - 16)], fill=(122, 98, 62, 255), outline=(34, 26, 16, 255))
    return im


def main():
    specs = [
        ("facade_prologue", "prologue.png", 293, "interior"),
        ("facade_street", "street.png", 298, "street"),
        ("facade_drygoods", "bg_crossroad_drygoods.png", 311, "drygoods"),
        ("facade_archway", "bg_archway_yard.png", 300, "archway"),
        ("facade_checkpoint", "checkpoint.png", 289, "checkpoint"),
        ("facade_granary", "bg_granary.png", 261, "interior"),
        ("facade_gate", "gate.png", 319, "gate"),
        ("facade_ridge", "bg_escort_ridge.png", 290, "ridge"),
    ]
    pieces = []
    for name, fn, py, mode in specs:
        src = Image.open(os.path.join(ART, fn))
        cut = strip_sky_clean(src, py, mode)
        pieces.append((name, cut))
        print(f"  {name:20s} <- {fn:26s} size={cut.size}")

    pieces.append(("facade_courtyard", build_courtyard_wall(320, 230)))
    pieces.append(("facade_cutaway_roof", build_cutaway_roof(384, 128)))
    pieces.append(("facade_shelter", build_shelter_shed(360, 236)))

    ATLAS_W = 1960
    pad = 4
    cur_x = pad
    cur_y = pad
    row_h = 0
    placements = []
    for name, im in pieces:
        pw, ph = im.size
        if cur_x + pw + pad > ATLAS_W:
            cur_x = pad
            cur_y += row_h + pad
            row_h = 0
        placements.append((name, im, cur_x, cur_y, pw, ph))
        cur_x += pw + pad
        row_h = max(row_h, ph)

    atlas_h = cur_y + row_h + pad
    atlas = Image.new("RGBA", (ATLAS_W, atlas_h), (0, 0, 0, 0))
    clip_lines = ['<A A="world_facades.png">']
    for name, im, x, y, pw, ph in placements:
        atlas.paste(im, (x, y), im)
        clip_lines.append(f'  <B A="{name}" B="{x},{y},{pw},{ph}" />')
    clip_lines.append("</A>")

    atlas.save(OUT_PNG, "PNG", optimize=True)
    with open(OUT_CLIP, "w", encoding="utf-8") as fh:
        fh.write("\n".join(clip_lines) + "\n")
    print(f"Saved {OUT_PNG} ({ATLAS_W}x{atlas_h}) and {OUT_CLIP} ({len(placements)} frames)")

    # Visual verification panorama on realistic midnight sky
    scratch = "/home/lvziw/.build/2026gamejam/seamless-world-narrative-overhaul"
    os.makedirs(scratch, exist_ok=True)
    preview = Image.new("RGBA", (2480, 380), (14, 22, 38, 255))
    pd = ImageDraw.Draw(preview)
    for y in range(380):
        t = y / 380.0
        col = (int(10 + 18 * t), int(16 + 24 * t), int(30 + 36 * t), 255)
        pd.line([(0, y), (2480, y)], fill=col)
    by_name = {n: im for n, im, *_ in placements}
    seq = [
        ("facade_prologue", 220),
        ("facade_courtyard", 190),
        ("facade_street", 230),
        ("facade_drygoods", 235),
        ("facade_archway", 255),
        ("facade_checkpoint", 215),
        ("facade_granary", 225),
        ("facade_gate", 285),
    ]
    px_cursor = 10
    for k, target_h in seq:
        im = by_name[k]
        sc = target_h / max(1, im.height)
        nw = int(im.width * sc)
        nh = int(im.height * sc)
        rs = im.resize((nw, nh), Image.Resampling.NEAREST)
        preview.paste(rs, (px_cursor, 345 - nh), rs)
        px_cursor += nw - 2
    preview.save(os.path.join(scratch, "m2_facades_preview.png"))
    print("Saved preview:", os.path.join(scratch, "m2_facades_preview.png"))


if __name__ == "__main__":
    main()
