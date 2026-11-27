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


export("campus", "home", (165, 60, 490, 272), [
    (247,96),(335,83),(490,83),(490,242),(409,241),(354,263),
    (252,270),(174,252),(194,225),(211,202),(234,188),(211,181),
    (206,160),(245,146),(245,127),
], feather=9)
export("splash_campus", "splash", (0, 495, 361, 766), [
    (0,514),(40,502),(75,554),(83,581),(143,599),(186,612),(238,644),
    (349,659),(353,707),(315,728),(229,744),(107,749),(0,749),
], feather=14)
export("leaves_top", "services", (0,0,240,104), [
    (70,0),(240,0),(226,19),(182,28),(138,25),(70,24),
], feather=2)
export("leaves_side", "services", (0,25,41,104), [
    (0,27),(23,30),(40,47),(30,81),(0,104)
], feather=2)
export("leaves_bottom", "services", (0,743,22,873), [
    (0,745),(21,769),(20,797),(15,832),(22,873),(0,873),
], feather=3)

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

export("academic", "profile", (341,643,490,766), [
    (423,645),(486,656),(481,707),(489,727),(479,753),
    (446,766),(359,760),(346,741),(362,691),(368,663)
], feather=5)
export("technologies_hero", "technologies", (236,133,479,244), [
    (243,159),(275,137),(316,134),(386,145),(416,166),
    (474,209),(465,239),(286,243),(242,219),(235,176)
], feather=5)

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

export("services_hero", "services", (204,100,483,242), [
    (210,212),(222,190),(233,171),(243,144),(298,123),(327,126),
    (351,145),(374,141),(431,134),(466,142),(478,185),(476,227),
    (420,236),(252,241),(208,230)
], feather=5)
export("projects_hero", "projects", (218,70,430,195), [
    (228,173),(237,139),(238,113),(254,95),(251,81),(268,75),
    (317,76),(344,87),(345,119),(365,133),(410,145),(425,169),
    (393,190),(312,195),(239,192)
], feather=5)

# Isolated splash decorations. These areas contain only scenic artwork.
export("splash_upper_ribbons", "splash", (0,0,292,238), [
    (0,0),(286,0),(235,33),(192,61),(152,100),(119,148),
    (71,194),(35,218),(0,234)
], feather=7)
export("splash_lower_ribbons", "splash", (0,684,490,871), [
    (0,852),(69,824),(142,797),(214,776),(287,764),(355,750),
    (430,722),(490,687),(490,871),(0,871)
], feather=7)
export("splash_cap", "splash", (296,36,490,201), [
    (300,89),(401,42),(490,84),(490,199),(365,186),(325,160)
], feather=8)
export("splash_book", "splash", (342,587,490,696), [
    (348,629),(397,593),(490,590),(490,688),(349,693)
], feather=8)


export("home_students_city", "home", (25,568,182,596), [
    (26,575),(48,574),(62,572),(112,573),(153,570),(179,579),
    (176,590),(164,596),(40,596),(27,587)
], max_width=294, feather=3)
