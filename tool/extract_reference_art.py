"""Extract isolated decorative artwork from the six approved mockups.

Coordinates describe the art on the 490-pixel review thumbnails. The exporter
uses the original-resolution images and clips away UI text, badges and buttons.
"""
from pathlib import Path
import sys

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "design" / "references"
OUTPUT = ROOT / "assets" / "illustrations"
OUTPUT.mkdir(exist_ok=True)
SELECTION = set(sys.argv[1:])


def export(name, reference, bounds, shape=None, max_width=750, feather=4):
    if SELECTION and name not in SELECTION:
        return
    source = Image.open(SOURCE / f"{reference}.png").convert("RGBA")
    factor = source.width / 490
    x1, y1, x2, y2 = bounds
    crop = source.crop(tuple(round(value * factor) for value in bounds))
    mask = Image.new("L", crop.size)
    painter = ImageDraw.Draw(mask)
    if shape is None:
        inset = round(feather * factor)
        painter.rounded_rectangle(
            (inset, inset, crop.width - inset - 1, crop.height - inset - 1),
            radius=round(14 * factor), fill=255
        )
    else:
        painter.polygon(
            [(round((x - x1) * factor), round((y - y1) * factor)) for x, y in shape],
            fill=255,
        )
    crop.putalpha(mask.filter(ImageFilter.GaussianBlur(feather * factor / 2)))
    crop.thumbnail((max_width, max_width), Image.Resampling.LANCZOS)
    crop.save(OUTPUT / f"reference_{name}.webp", method=6, quality=92)


for name, box in {
    "registration": (21,310,107,402),
    "library": (250,311,346,403),
    "learning": (22,421,111,514),
    "exams": (253,423,344,513),
    "certificates": (252,654,349,746),
}.items():
    export(name, "services", box, max_width=220)

for name, box in {
    "flutter": (27,295,114,370),
    "dart": (257,295,341,370),
    "java": (27,656,118,738),
    "python": (257,657,343,737),
}.items():
    export(name, "technologies", box, max_width=220)

for name, box in {
    "sofra": (19,321,111,379),
    "vision": (255,318,352,379),
    "ai_learning": (20,411,113,474),
    "finance": (256,416,351,472),
    "goalzone": (19,503,111,565),
    "commerce": (251,509,351,564),
    "library_project": (19,598,111,657),
    "cowork": (253,590,351,657),
    "nesthire": (19,690,110,747),
    "portal": (252,686,350,747),
}.items():
    export(name, "projects", box, max_width=220)


for name, box in {
    "home_students": (26,446,180,520),
    "home_courses": (204,447,247,484),
    "home_departments": (344,445,384,483),
    "home_labs": (204,494,246,537),
    "home_instructors": (346,496,388,536),
    "home_graduation": (346,547,389,591),
}.items():
    export(name, "home", box, max_width=220, feather=3)

export("home_commerce", "home", (21,652,101,755), [
    (21,652),(96,652),(100,683),(99,710),(91,735),(89,752),(21,752)
], max_width=220, feather=2)
export("home_library_project", "home", (178,651,251,739), [
    (179,652),(249,652),(249,699),(230,706),(226,738),(179,738)
], max_width=220, feather=2)
export("home_vision", "home", (328,649,410,746), [
    (329,650),(409,650),(409,699),(396,705),(393,744),(329,744)
], max_width=220, feather=2)
