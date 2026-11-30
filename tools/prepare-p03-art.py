"""Bake P03's registered pixel-art poses into three 20-frame pages (Pillow)."""

from math import cos, pi, sin
from pathlib import Path

from PIL import Image, ImageDraw, ImageEnhance, ImageFilter, ImageOps


ART = Path(__file__).resolve().parents[1] / "assets/art"
SIZE = (480, 270)
FPS = 20
POSES = [Image.open(ART / "slides" / f"cuff_p03_0{i}.png").convert("RGBA") for i in range(1, 5)]


def ease(a, b, t):
    u = max(0, min(1, (t - a) / (b - a)))
    return u * u * (3 - 2 * u)


def isolate(src, outline):
    matte = Image.new("L", src.size)
    ImageDraw.Draw(matte).polygon(outline, fill=255)
    sprite = src.copy()
    sprite.putalpha(matte)
    return sprite


SLEEVE_PAD = 140


def extend_left_sleeve(sprite):
    """Continue the cropped sleeve outside the frame before rotating it."""
    extended = Image.new("RGBA", (sprite.width + SLEEVE_PAD, sprite.height))
    extended.paste(sprite, (SLEEVE_PAD, 0))
    for x in range(SLEEVE_PAD):
        distance = SLEEVE_PAD - x
        source_x = min(20, distance // 3)
        for y in range(sprite.height):
            source_y = y + round(distance * 0.26 + source_x * 0.25)
            if source_y < sprite.height:
                extended.putpixel((x, y), sprite.getpixel((source_x, source_y)))
    return extended


def composite(dst, layer, anchor, at, angle=0, sx=1, sy=1, clip_x=None):
    """In-place pose placement about a stable anatomical anchor, not its bounding box."""
    c, s = cos(angle * pi / 180), sin(angle * pi / 180)
    a, b, d, e = c / sx, s / sx, -s / sy, c / sy
    x, y = at
    part = layer.transform(SIZE, Image.Transform.AFFINE,
                           (a, b, anchor[0] - a*x - b*y, d, e, anchor[1] - d*x - e*y),
                           Image.Resampling.NEAREST)
    if clip_x is not None:
        part.paste((0, 0, 0, 0), (clip_x, 0, SIZE[0], SIZE[1]))
    dst.alpha_composite(part)


# Same cabinet and sill throughout. Remove only the fingers and porcelain from
# the first painting; replace slivers of sill with nearby paint on the same plane.
plate = POSES[0].copy()
finger_boxes = [(326, 80, 350, 126), (370, 107, 395, 160)]
finger_sprites = []
for i, box in enumerate(finger_boxes):
    piece = POSES[0].crop(box)
    # The original dark outline belongs to the fingers too. Keep it in the
    # sprite, and repaint a slightly wider patch so no outline remains behind.
    matte = Image.new("L", piece.size)
    for x in range(piece.width):
        for y in range(piece.height):
            r, g, b, _ = piece.getpixel((x, y))
            if b > r + 4 and r + g + b > 72:
                matte.putpixel((x, y), 255)
    piece.putalpha(matte.filter(ImageFilter.MaxFilter(3)))
    clean = Image.new("L", SIZE)
    clean.paste(matte, box[:2])
    clean = clean.filter(ImageFilter.MaxFilter(13))
    # Borrow wood above the fingers, lining up each row with the original
    # silhouette of the cabinet opening rather than pasting a rectangular crop.
    ref_y = 67 if i == 0 else 80
    ref_edge = 338 if i == 0 else 386
    x0, y0, x1, y1 = clean.getbbox()
    for row in range(y0, y1):
        shift = 0 if i == 0 else round(3 * (row - 80) / 65)
        for col in range(x0, x1):
            if clean.getpixel((col, row)):
                source_x = col - shift
                inside = col >= ref_edge if i == 0 else col < ref_edge + shift
                ref = POSES[0].getpixel((360, row)) if inside else POSES[0].getpixel((source_x, ref_y - ((row - ref_y) % 14)))
                plate.putpixel((col, row), ref)
    finger_sprites.append(piece)
# The far right hand is tucked behind the original jamb, not pasted over it.
jamb = plate.crop((388, 0, 480, 270))
shard_shapes = [
    [(78, 180), (105, 183), (111, 191), (99, 196), (84, 195)],
    [(108, 158), (128, 162), (142, 172), (133, 179), (119, 177)],
    [(140, 183), (164, 175), (171, 179), (177, 186), (166, 191), (141, 193)],
    [(145, 152), (156, 152), (160, 160), (147, 164)],
    [(188, 182), (197, 178), (210, 180), (204, 190), (192, 191)],
    [(213, 186), (224, 181), (235, 193), (229, 203), (215, 199)],
    [(240, 178), (254, 174), (262, 181), (249, 188)],
    [(175, 153), (200, 158), (223, 133), (243, 117), (250, 121), (247, 155),
     (238, 168), (223, 176), (194, 176), (181, 169)],
]
shards = [isolate(POSES[0], shape) for shape in shard_shapes]


def back_of_sill(x):
    # Follow the back edge of the sill in the painted perspective.
    seam = [(0, 173), (88, 164), (143, 158), (179, 158), (212, 165), (241, 167), (265, 173)]
    for (ax, ay), (bx, by) in zip(seam, seam[1:]):
        if x <= bx:
            return ay + (by-ay) * (x-ax) / (bx-ax)
    return seam[-1][1]


for i, shard in enumerate(shards):
    # Restore the surface outside each cutout as well, including painted glints.
    repair = shard.getchannel("A").filter(ImageFilter.MaxFilter(9)).filter(ImageFilter.BoxBlur(1))
    x0, y0, x1, y1 = repair.getbbox()
    for y in range(y0, y1):
        for x in range(x0, x1):
            mix = repair.getpixel((x, y))
            if mix == 0:
                continue
            if y < back_of_sill(x):
                # Above the sill, borrow the unobstructed part of its upright.
                sample = POSES[0].getpixel((x, min(y, 121) - 13))
            else:
                # The unobstructed leftmost board is the same ground plane.
                xx = 17 + x % 41
                yy = min(269, y + round((x - xx) * 0.17))
                sample = POSES[0].getpixel((xx, yy))
            if mix < 255:
                original = plate.getpixel((x, y))
                sample = tuple((b*mix + a*(255-mix)) // 255 for a, b in zip(original, sample))
            plate.putpixel((x, y), sample)

wipe = isolate(POSES[1], [
    (0, 0), (36, 0), (65, 36), (91, 43), (110, 65), (135, 79), (169, 91), (179, 106),
    (198, 118), (227, 113), (248, 108), (263, 112), (274, 121), (282, 136), (287, 149),
    (283, 166), (275, 177), (268, 178), (262, 168), (256, 164), (241, 170), (221, 174),
    (200, 167), (173, 162), (161, 173), (145, 188), (116, 181), (85, 175), (65, 167),
    (42, 163), (0, 151),
])
offer = isolate(POSES[2], [
    (0, 0), (15, 0), (41, 22), (62, 41), (85, 55), (113, 74), (152, 89), (156, 101),
    (174, 111), (193, 112), (218, 102), (233, 98), (284, 99), (292, 102), (294, 107),
    (289, 115), (277, 121), (259, 119), (255, 124), (270, 132), (298, 143), (317, 147),
    (331, 152), (333, 160), (330, 165), (312, 163), (299, 160), (321, 172), (331, 179),
    (331, 184), (325, 189), (312, 187), (311, 193), (303, 198), (289, 199), (276, 201),
    (267, 205), (253, 205), (226, 196), (209, 187), (180, 175), (163, 170), (142, 169),
    (125, 181), (111, 185), (83, 176), (63, 172), (38, 160), (0, 136),
])
wipe = extend_left_sleeve(wipe)
offer = extend_left_sleeve(offer)
child = isolate(POSES[3], [
    (387, 63), (409, 57), (419, 95), (409, 146), (388, 157), (367, 165), (350, 168),
    (333, 161), (319, 146), (307, 154), (290, 162), (274, 169), (258, 180), (252, 179),
    (251, 173), (240, 181), (234, 181), (230, 176), (224, 180), (219, 177), (219, 170),
    (211, 177), (206, 172), (210, 164), (205, 162), (205, 157), (212, 145), (217, 139),
    (210, 147), (205, 145), (208, 138), (225, 125), (243, 120), (260, 118), (283, 110),
    (315, 101), (330, 97), (340, 87), (360, 81), (375, 72),
])
child = ImageEnhance.Color(child).enhance(0.77)

pouch = Image.open(ART / "cutscene_cuff_rig.png").convert("RGBA").crop((488, 231, 690, 438))
pouch = pouch.rotate(-24, Image.Resampling.BICUBIC, expand=True)
pouch = pouch.crop(pouch.getbbox())
pouch.thumbnail((51, 49), Image.Resampling.LANCZOS)
matte = pouch.getchannel("A").point(lambda v: 255 if v > 104 else 0)
pouch = ImageOps.posterize(ImageEnhance.Color(pouch.convert("RGB")).enhance(0.87), 5).convert("RGBA")
pouch.putalpha(matte)


def contact(dst, x, y, width, height, alpha):
    shadow = Image.new("RGBA", SIZE)
    ImageDraw.Draw(shadow).ellipse((x-width, y-height, x+width, y+height), fill=(3, 4, 7, int(alpha)))
    dst.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(3)))


def frame(t):
    shot = plate.copy()
    # A brief hover before she withdraws; the black slit stays in the same place.
    fingers = ease(0.02, 0.28, t) * (1 - ease(0.38, 0.61, t))
    for i, (box, piece) in enumerate(zip(finger_boxes, finger_sprites)):
        if fingers > 0:
            inset = round(12 * (1 - fingers)) * (-1 if i == 0 else 1)
            # Finger tips emerge from the wood instead of fading in on the rim.
            shot.alpha_composite(piece, (box[0] + inset, box[1] + round((1-fingers)*4)))

    for i, shard in enumerate(shards):
        x0, y0, x1, y1 = shard.getbbox()
        x, y = (x0+x1)*0.5, (y0+y1)*0.5
        hit = 0.70 + (x - 87) * 0.00165
        u = max(0, t-hit)
        travel = min(u, 0.16)
        # The cloth drags the porcelain across the ledge first; gravity starts
        # only as the individual shard reaches the front lip.
        fall = max(0, u-0.10)
        dy = 36*travel + 980*fall*fall
        if y+dy < 294:
            composite(shot, shard, (x, y), (x+95*travel+26*fall, y+dy),
                      (155 + i*31) * fall * (-1 if i % 2 else 1))

    if 0.40 <= t < 1.14:
        enter = ease(0.40, 0.69, t)
        sweep = ease(0.68, 1.12, t)
        turn = ease(1.01, 1.14, t)
        x = -28 + 128*enter + 168*sweep
        y = 86 + 100*enter - 19*sweep - 9*turn
        contact(shot, x-27, 190 - (x-100)*0.15, 29, 4, 145*enter)
        composite(shot, wipe, (275+SLEEVE_PAD, 171), (x, y), -13*(1-enter) + 6*sweep + 3*turn,
                  .9+.1*sweep-.10*turn, .94+.06*enter-.42*turn)

    land = ease(1.44, 1.78, t)
    pickup = ease(2.47, 2.89, t)
    bag_x = 273 + 137*pickup
    bag_y = 186 - 30*(1-land) - 19*pickup
    if 1.36 <= t:
        contact(shot, bag_x-5, 185, 22, 4, 190*land*(1-pickup))
    if 1.14 <= t < 2.13:
        turn = ease(1.14, 1.38, t)
        retreat = ease(1.82, 2.13, t)
        x = 268 + 22*turn - 383*retreat
        y = 158 - 8*turn + 13*land - 59*retreat
        contact(shot, x-34, 181-(x-270)*0.15, 63, 5, 135*(1-retreat))
        composite(shot, offer, (330+SLEEVE_PAD, 167), (x, y), 9*(1-turn) - 12*retreat,
                  0.87 + 0.12*turn, 0.52 + 0.48*turn)

    if t >= 1.36:
        composite(shot, pouch, (pouch.width*0.50, pouch.height-2), (bag_x, bag_y),
                  -12*(1-land)+14*pickup, 1, 1, clip_x=388 if pickup > 0 else None)

    if 2.03 <= t < 2.93:
        reach = ease(2.03, 2.43, t)
        flex = ease(2.37, 2.57, t)
        # Reach from behind a fixed jamb: changing visible forearm length and
        # wrist roll, then curl and pull back together with the needle case.
        tip_x = 389 - 124*reach + 135*pickup
        tip_y = 146 + 12*reach - 13*pickup
        contact(shot, tip_x+18, 182, 30, 4, 95*reach*(1-pickup))
        composite(shot, child, (207, 154), (tip_x, tip_y), 12-18*reach+17*flex,
                  .58+.34*reach, 0.77+0.17*flex, clip_x=388)
    if t > 2.03:
        shot.paste(jamb, (388, 0))
    return shot.convert("RGB")


def main():
    target = ART / "slides"
    for page in range(3):
        atlas = Image.new("RGB", (1920, 1350))
        for i in range(20):
            atlas.paste(frame((page*20+i)/FPS), ((i%4)*480, (i//4)*270))
        atlas.save(target / f"p03_handover_{page+1}.png", optimize=True)


if __name__ == "__main__":
    main()
