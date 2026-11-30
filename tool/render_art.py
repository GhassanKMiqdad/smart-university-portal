"""Render the original portal illustrations with Blender 4.3 (background mode)."""
import math
import sys
from pathlib import Path

import bpy
from mathutils import Vector

OUTPUT = Path("assets/illustrations").resolve()
GOLD = (0.93, 0.51, 0.08)
MINT = (0.05, 0.84, 0.54)
GREEN = (0.014, 0.28, 0.19)
INK = (0.014, 0.05, 0.077)
CREAM = (0.95, 0.83, 0.52)
BLUE = (0.038, 0.48, 0.95)
WHITE = (0.87, 0.95, 0.94)
PURPLE = (0.43, 0.14, 0.92)
RED = (0.84, 0.08, 0.055)


def material(color, metal=0.24, glow=0):
    name = str((color, metal, glow))
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    shader = mat.node_tree.nodes.get("Principled BSDF")
    shader.inputs["Base Color"].default_value = (*color, 1)
    shader.inputs["Metallic"].default_value = metal
    shader.inputs["Roughness"].default_value = 0.25
    shader.inputs["Emission Color"].default_value = (*color, 1)
    shader.inputs["Emission Strength"].default_value = glow
    return mat


def finish(obj, color, bevel, glow=0):
    obj.data.materials.append(material(color, glow=glow))
    if bevel:
        mod = obj.modifiers.new("Rounded edges", "BEVEL")
        mod.width = bevel
        mod.segments = 3
        obj.modifiers.new("Face normals", "WEIGHTED_NORMAL")
    return obj


def box(xyz, size, color, bevel=0.065, angle=0):
    bpy.ops.mesh.primitive_cube_add(size=1, location=xyz)
    obj = bpy.context.object
    obj.dimensions = size
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    obj.rotation_euler.z = angle
    return finish(obj, color, bevel)


def cyl(xyz, radius, depth, color, vertices=64, tilt=0):
    bpy.ops.mesh.primitive_cylinder_add(vertices=vertices, radius=radius, depth=depth, location=xyz)
    obj = bpy.context.object
    obj.rotation_euler.x = tilt
    return finish(obj, color, 0.035)


def ball(xyz, size, color):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=32, ring_count=16, location=xyz)
    obj = bpy.context.object
    obj.scale = size
    for face in obj.data.polygons:
        face.use_smooth = True
    return finish(obj, color, 0)


def ring(xyz, radius, color, tube=0.025, tilt=0):
    bpy.ops.mesh.primitive_torus_add(major_segments=64, minor_segments=12,
                                    major_radius=radius, minor_radius=tube, location=xyz)
    obj = bpy.context.object
    obj.rotation_euler.x = tilt
    return finish(obj, color, 0, 0.8)


def label(text, xyz, size, color):
    bpy.ops.object.text_add(location=xyz, rotation=(math.pi / 2, 0, 0))
    obj = bpy.context.object
    obj.data.body = text
    obj.data.align_x = "CENTER"
    obj.data.align_y = "CENTER"
    obj.data.size = size
    obj.data.extrude = 0.018
    obj.data.bevel_depth = 0.007
    return finish(obj, color, 0, 0.45)


def plate(accent):
    cyl((0, 0, 0.05), 1.32, 0.17, INK)
    cyl((0, 0, 0.15), 1.23, 0.14, GREEN)
    ring((0, 0, 0.14), 1.27, accent, 0.035)
    ring((0, 0, 0.23), 1.06, GOLD, 0.017)
    for x, y, z in [(-1.14, 0.35, 0.9), (1.07, 0.32, 1.65), (-0.88, 0.66, 1.9)]:
        ball((x, y, z), (0.036, 0.036, 0.036), accent)


def books(x=0, y=0, z=0.3, scale=1):
    for i, (color, angle, dx) in enumerate([(GREEN, -0.12, 0), (GOLD, 0.15, 0.02), (INK, -0.08, -0.08)]):
        h = z + 0.28 * i * scale
        box((x + dx, y, h), (1.75 * scale, 1.04 * scale, 0.27 * scale), color, angle=angle)
        box((x + dx + 0.02, y - 0.105 * scale, h), (1.6 * scale, 0.88 * scale, 0.17 * scale), CREAM, angle=angle)


def cap(x=0, y=0, z=1.42, scale=1):
    cyl((x, y, z), 0.56 * scale, 0.27 * scale, INK)
    box((x, y, z + 0.23 * scale), (1.37 * scale, 1.37 * scale, 0.15 * scale), INK, angle=0.68)
    cyl((x + 0.51 * scale, y - 0.45 * scale, z + 0.03 * scale), 0.041 * scale, 0.51 * scale, GOLD)
    ball((x + 0.51 * scale, y - 0.45 * scale, z - 0.23 * scale), (0.10 * scale,) * 3, GOLD)


def screen(mark, accent, upright=False, x=0, z=1.14, y=0):
    width = 1.18 if upright else 1.92
    height = 1.9 if upright else 1.26
    box((x, y, z), (width, 0.18, height), INK, 0.12)
    box((x, y - 0.10, z + 0.02), (width * 0.90, 0.057, height * 0.87), GREEN, 0.045)
    for n in range(3):
        box((x, y - 0.137, z - height * (0.22 + n * 0.074)), (width * (0.47 - n * 0.087), .018, .035), accent, .008)
    label(mark, (x, y - 0.15, z + .11), 0.47 if not upright else 0.37, accent)
    if not upright:
        box((x, y - 0.38, z - 0.73), (2.05, 0.90, 0.12), accent, 0.07)
        box((x, y - 0.52, z - 0.66), (1.27, 0.31, 0.024), INK)


def document(mark, accent):
    box((0, 0, 1.12), (1.43, 0.24, 1.82), INK, 0.10)
    box((0, -0.13, 1.12), (1.25, 0.065, 1.65), CREAM, 0.06)
    box((0, -0.19, 1.98), (.59, .19, .20), GOLD)
    for i in range(4):
        h = 1.62 - i * 0.25
        box((-0.18, -0.18, h), (0.61, 0.023, 0.045), GREEN, .01)
    cyl((0.49, -0.29, 0.73), 0.46, 0.14, accent, tilt=math.pi / 2)
    label(mark, (0.49, -0.39, 0.72), .50, WHITE)


def gem(mark, accent, shape):
    if shape == "database":
        for h in (0.53, 0.97, 1.41):
            cyl((0, 0, h), .76, .37, accent)
            ring((0, 0, h+.14), .69, CREAM)
    elif shape == "cloud":
        for xyz, r in [((-.49, 0, .93), .49), ((.47, 0, .94), .54), ((-.02, 0, 1.26), .69)]:
            ball(xyz, (r, r*.65, r), accent)
    elif shape == "network":
        for x, z in [(-.74, .66), (.74, .66), (0, 1.65)]:
            ball((x, 0, z), (.29,)*3, accent)
            rod = box((x/2, 0, (z+1.0)/2), (.12, .12, .82), GOLD)
            rod.rotation_euler.y = math.atan2(x, z-1.0)
        ball((0, -.11, .99), (.36,)*3, GREEN)
    elif shape == "flutter":
        for x, z, angle in [(0, 1.40, -.78), (.08, .94, -.78), (.36, .73, .78)]:
            obj = box((x, -.1, z), (.96, .23, .29), accent if z > 1 else BLUE, .035)
            obj.rotation_euler.y = angle
    elif shape == "dart":
        cyl((0, 0, 1.14), .85, .54, accent, vertices=5, tilt=math.pi/2)
        cyl((0.15, -.30, 1.08), .63, .29, BLUE, vertices=5, tilt=math.pi/2)
    else:
        cyl((0, 0, 1.19), 0.84, .39, accent, vertices=8 if shape == "shield" else 64, tilt=math.pi/2)
        ring((0, -.24, 1.19), .68, GOLD, tilt=math.pi/2)
        label(mark, (0, -.31, 1.18), .49, WHITE)


def gate():
    for side in (-1, 1):
        box((side*1.09, .11, 1.05), (.72, .82, 2.00), CREAM, .06)
        box((side*1.43, .08, .95), (.16, .98, 1.90), GOLD)
        for h in (.39, .76, 1.23, 1.66):
            box((side*1.1, -.32, h), (.20, .05, .22), GREEN)
        for x, y in [(side*1.67, .54), (side*1.54, -.52)]:
            cyl((x,y,.6), .05, .90, GOLD)
            for i in range(6):
                a = math.tau*i/6
                leaf = ball((x+math.cos(a)*.2,y+math.sin(a)*.2,1.10),(.35,.09,.08),MINT if i%2==0 else GREEN)
                leaf.rotation_euler.z = a
    for i in range(9):
        a = math.pi*i/8
        obj = box((.80*math.cos(a), .10, 1.16+.80*math.sin(a)),(.37,.82,.32), GOLD, .035)
        obj.rotation_euler.y = a
    box((0, .09, 2.13),(2.97,.97,.43),CREAM,.07)
    box((0, -.43, 2.13),(1.27,.074,.23),GREEN)
    label("AL-AQSA", (0,-.48,2.12), .19, GOLD)


def setup(wide):
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete(use_global=False)
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    scene.cycles.samples = 28
    scene.cycles.use_denoising = False
    scene.render.threads_mode = "FIXED"
    scene.render.threads = 5
    scene.render.film_transparent = True
    scene.render.resolution_x = 600 if wide else 280
    scene.render.resolution_y = 430 if wide else 280
    scene.view_settings.view_transform = "AgX"
    scene.world.color = (.26, .26, .26)
    bpy.ops.object.camera_add(location=(4.2,-8.4,4.7))
    camera = bpy.context.object
    camera.rotation_euler = (Vector((0, 0, 1.12))-camera.location).to_track_quat("-Z","Y").to_euler()
    camera.data.type = "ORTHO"
    camera.data.ortho_scale = 5.1 if wide else 3.34
    scene.camera = camera
    for loc, power, color, size in [
        ((-3,-4,6), 400, (1,.86,.61), 4),
        ((3,-1,4), 330, (.29,1,.84), 3),
        ((-2,3,4), 450, (.26,.76,1), 2),
        ((1,-4,1), 70, (1,1,1), 2),
    ]:
        bpy.ops.object.light_add(type="AREA",location=loc)
        lamp = bpy.context.object
        lamp.rotation_euler = (Vector((0,0,1))-lamp.location).to_track_quat("-Z","Y").to_euler()
        lamp.data.energy, lamp.data.color, lamp.data.size = power, color, size
    return scene


ART = {
    "portrait": ("portrait", "", MINT), "campus": ("gate", "", GOLD), "academic": ("books", "", GOLD),
    "registration": ("doc", "+", MINT), "advising": ("advising", "?", GOLD),
    "learning": ("screen", ">", MINT), "library": ("library", "", GOLD),
    "exams": ("doc", "A+", MINT), "scholarships": ("scholarships", "", GOLD),
    "certificates": ("certificates", "*", GOLD), "complaints": ("doc", "!", RED),
    "flutter": ("flutter", "", BLUE), "dart": ("dart", "", BLUE),
    "java": ("java", "J", RED), "python": ("python", "", BLUE),
    "database": ("database", "", MINT), "web": ("screen", "</>", BLUE),
    "networking": ("network", "", BLUE), "ai": ("ai", "AI", PURPLE),
    "cybersecurity": ("shield", "+", MINT), "cloud": ("cloud", "", BLUE),
    "sofra": ("sofra", "F", RED), "vision": ("vision", "O", BLUE),
    "ai_learning": ("screen", "AI", PURPLE), "finance": ("finance", "$", GOLD),
    "goalzone": ("ball", "", MINT), "commerce": ("commerce", "S", GOLD),
    "library_project": ("library_project", "", BLUE), "cowork": ("buildings", "", MINT),
    "nesthire": ("nesthire", "N", BLUE), "portal": ("portal", "U", MINT),
}


def draw(kind, mark, color):
    plate(color)
    if kind == "gate":
        gate()
    elif kind == "portrait":
        ball((0,0,1.50),(.43,.34,.49),MINT)
        ball((0,0,.63),(.83,.40,.46),GREEN)
        ring((0,0,1.26),.93,GOLD,tube=.017,tilt=math.pi/2)
    elif kind in ("books", "library"):
        books()
        if kind == "books":
            cap()
        else:
            obj = box((.53,.31,1.29),(.22,.52,.98),GOLD)
            obj.rotation_euler.y = -.32
    elif kind == "sofra":
        screen("", color, upright=True, x=.35, y=.30)
        for depth, radius, tone in [(.14,.45,GOLD), (.24,.46,GREEN), (.30,.42,RED), (.44,.43,GOLD)]:
            cyl((-.45,-.52,.23+depth),radius,.13,tone)
        ball((-.45,-.52,.72),(.46,.46,.22),GOLD)
    elif kind == "vision":
        ball((0,0,1.19),(.91,.65,.91),INK)
        cyl((0,-.57,1.19),.58,.30,BLUE,tilt=math.pi/2)
        ring((0,-.73,1.19),.48,MINT,tube=.035,tilt=math.pi/2)
        ball((0,-.75,1.19),(.29,.15,.29),INK)
        ball((-.09,-.87,1.32),(.084,.04,.084),WHITE)
    elif kind == "finance":
        for x, height, tone in [(-.65,.57,GREEN),(-.22,1.03,MINT),(.21,1.38,BLUE),(.64,1.78,GOLD)]:
            box((x,.02,.25+height/2),(.31,.49,height),tone,.04)
        cyl((-.52,-.52,.98),.36,.14,GOLD,tilt=math.pi/2)
        label("$",(-.52,-.61,.98),.33,INK)
    elif kind == "commerce":
        screen("", color, upright=True, x=.27, y=.27)
        for i in range(5):
            box((-.28+i*.225,-.18,1.92),(.224,.54,.18),RED if i%2 else CREAM,.035)
        for x,size in [(-.64,.53),(-.24,.33)]:
            box((x,-.50,.25+size/2),(size,.45,size),GOLD if size>.4 else GREEN,.04)
    elif kind == "nesthire":
        screen("AI", color, x=.23, y=.13)
        box((-.51,-.74,.73),(.91,.12,.58),CREAM)
        ball((-.77,-.81,.76),(.12,.038,.12),GREEN)
        for i in range(3):
            box((-.42,-.818,.84-i*.1),(.30,.013,.023),GREEN,.005)
    elif kind == "portal":
        screen("", color, upright=True, x=.30, y=.19)
        for row in range(2):
            for col in range(2):
                box((.11+col*.37,.035,1.35+row*.31),(.28,.038,.24),GOLD if row==0 else MINT,.035)
        cap(-.63,-.25,.6,.49)
    elif kind == "java":
        cyl((0,0,.55),.73,.10,BLUE)
        bpy.ops.mesh.primitive_cone_add(vertices=48,radius1=.37,radius2=.53,depth=.56,location=(0,0,.88))
        finish(bpy.context.object, INK, .025)
        ring((0,0,1.16),.48,CREAM,.052)
        ring((.55,0,.95),.26,BLUE,.055,math.pi/2)
        for i in range(6):
            obj = ball((.09*math.sin(i),0,1.31+i*.12),(.078,.061,.15),RED)
            obj.rotation_euler.y = math.cos(i)*.57
    elif kind == "ai":
        box((0,0,1.10),(1.27,.31,1.27),PURPLE,.09)
        box((0,-.165,1.10),(1.02,.035,1.02),INK,.075)
        label("AI",(0,-.198,1.10),.49,WHITE)
        for i in range(4):
            for side in (-1,1):
                box((side*.70,.01,.64+i*.29),(.31,.22,.072),GOLD,.023)
    elif kind == "advising":
        for x,y,z,tone in [(-.36,.02,.94,MINT),(.42,.29,1.54,GOLD)]:
            box((x,y,z),(1.27,.27,.59),tone,.11)
            point = box((x-.31,y,z-.30),(.25,.16,.25),tone,.03)
            point.rotation_euler.y = .58
            label("..." if x<0 else "?",(x,y-.15,z+.03),.30,INK)
    elif kind == "certificates":
        document("*", GOLD)
        cyl((-.64,-.46,.53),.22,.89,WHITE,tilt=math.pi/2)
        cyl((-.64,-.51,.53),.232,.16,RED,tilt=math.pi/2)
    elif kind == "scholarships":
        books(z=.32,scale=.83)
        for x,z in [(-.49,1.24),(.30,1.48)]:
            cyl((x,-.15,z),.36,.18,GOLD,tilt=math.pi/2)
            label("*",(x,-.26,z),.31,INK)
    elif kind == "library_project":
        for x,h,tone in [(-.50,1.07,GREEN),(-.13,1.32,GOLD),(.25,1.26,BLUE),(.62,1.14,CREAM)]:
            box((x,0,.23+h/2),(.30,.80,h),tone,.045)
            box((x,-.414,.33+h*.64),(.21,.027,.08),WHITE,.015)
    elif kind == "doc":
        document(mark, color)
    elif kind in ("screen", "phone"):
        screen(mark, color, upright=kind == "phone")
    elif kind == "ball":
        ball((0,0,1.04),(.86,)*3,WHITE)
        for i in range(6):
            a = math.tau*i/6
            ball((math.cos(a)*.59,-.59,1.04+math.sin(a)*.52),(.19,.105,.19),INK)
    elif kind == "buildings":
        for x,w,h in [(-.60,.56,1.56),(.09,.64,2.04),(.68,.52,1.31)]:
            box((x,0,(h+.28)/2),(w,.44,h-.28),GREEN)
            for row in range(1,int(h/.26)):
                box((x,-.23,.33+row*.23),(w*.63,.026,.075),GOLD)
    elif kind == "python":
        for x,z,c in [(-.23,1.40,BLUE),(.23,.89,GOLD)]:
            box((x,0,z), (1.22,.42,.55),c,.17)
            box((x-math.copysign(.34,-x),0,z+math.copysign(.25,x)),(.52,.42,.48),c,.16)
            ball((x-.12,-.225,z+.11),(.065,.035,.065),WHITE)
    else:
        gem(mark,color,kind)


selection = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
for name, (kind, mark, color) in ART.items():
    if selection and name not in selection:
        continue
    scene = setup(name == "campus")
    draw(kind, mark, color)
    scene.render.filepath = str(OUTPUT / f"{name}.png")
    bpy.ops.render.render(write_still=True)
