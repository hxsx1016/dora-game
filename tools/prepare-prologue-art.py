"""Separate the bowl from the painted stop frame (requires Pillow)."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter


SLIDES = Path(__file__).resolve().parents[1] / "assets/art/slides"
stop = Image.open(SLIDES / "p02_04_bowl_stop.png").convert("RGB")
roll = Image.open(SLIDES / "p02_03_bowl_roll.png").convert("RGB")

# Include the rim and hairline cracks without taking the painted contact shadow.
outline = [
    (258, 191), (265, 182), (277, 174), (292, 169), (306, 165),
    (324, 159), (335, 158), (342, 160), (346, 165), (347, 175),
    (345, 186), (342, 198), (335, 210), (325, 219), (315, 225),
    (302, 228), (291, 227), (279, 223), (269, 217), (262, 209),
    (257, 201),
]
mask = Image.new("L", stop.size)
ImageDraw.Draw(mask).polygon(outline, fill=255)
bowl = stop.convert("RGBA")
bowl.putalpha(mask)
bowl.crop((255, 156, 349, 230)).save(SLIDES / "p02_bowl_sprite.png", optimize=True)

contact = Image.new("RGBA", (92, 22), (9, 8, 11, 0))
soft_edge = Image.new("L", contact.size)
ImageDraw.Draw(soft_edge).ellipse((3, 4, 88, 17), fill=158)
contact.putalpha(soft_edge.filter(ImageFilter.GaussianBlur(2)))
contact.save(SLIDES / "p02_bowl_contact.png", optimize=True)

# Restore the floor and the slant of the sill on their own planes. The second
# painting supplies the exposed upper corner behind the bowl in the stop frame.
repair = Image.new("L", stop.size)
ImageDraw.Draw(repair).polygon([
    (254, 187), (262, 175), (285, 166), (308, 160), (331, 154),
    (345, 156), (351, 164), (350, 196), (338, 217), (325, 229),
    (308, 236), (266, 236), (228, 229), (228, 217), (248, 210),
], fill=255)
repair = repair.filter(ImageFilter.GaussianBlur(1.2))
plate = stop.copy()
for y in range(150, 243):
    for x in range(222, 357):
        if not repair.getpixel((x, y)):
            continue
        sill_top = 148 + (x - 264) * 0.28
        sill_lip = 156 + (x - 264) * 0.49
        sill_foot = 163 + (x - 264) * 0.84
        if x >= 264 and y < sill_top:
            sample = roll.getpixel((x + 19, max(0, y - 12)))
        elif x >= 264 and y < sill_foot:
            # Follow the grain down the right-hand length of the same beam.
            slope = 0.36 if y < sill_lip else 0.74
            sample = stop.getpixel((x + 99, min(269, round(y + slope * 99))))
        else:
            sample = stop.getpixel((x - 112, y))
        plate.putpixel((x, y), sample)
Image.composite(plate, stop, repair).save(SLIDES / "p02_bowl_room.png", optimize=True)
