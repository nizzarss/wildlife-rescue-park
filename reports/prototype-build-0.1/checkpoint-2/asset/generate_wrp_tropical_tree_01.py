# WRP Tropical Tree 01 (v2) - Prototype Build 0.1, Checkpoint 2
# One stylized-natural Bornean lowland canopy tree, generated with Blender's Python API.
# 1 Blender unit = 1 Roblox stud. Origin at the trunk base (ground level), Z up.
# Objects: Wood (trunk, plank buttresses, branches), Leaves_Inner, Leaves_Mid, Leaves_Top.
# Note: bmesh icosphere subdivisions=1 is the bare 20-face icosahedron; 3 = 320 faces.
import bpy, bmesh, math, random
from mathutils import Vector, Matrix, noise

SEED = 1210
random.seed(SEED)

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o, do_unlink=True)
for coll in (bpy.data.meshes, bpy.data.curves):
    for d in list(coll):
        if d.users == 0:
            coll.remove(d)

def material(name, rgb):
    m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value = (*rgb, 1)
    b.inputs["Roughness"].default_value = 0.85
    m.diffuse_color = (*rgb, 1)
    return m

BARK = material("WRP_Bark", (0.20, 0.155, 0.11))
LEAF_INNER = material("WRP_Leaf_Inner", (0.035, 0.095, 0.03))
LEAF_MID = material("WRP_Leaf_Mid", (0.07, 0.17, 0.045))
LEAF_TOP = material("WRP_Leaf_Top", (0.12, 0.235, 0.06))

def activate(ob):
    bpy.ops.object.select_all(action="DESELECT")
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob

def new_curve(name, sides_res):
    cu = bpy.data.curves.new(name, "CURVE")
    cu.dimensions = "3D"
    cu.bevel_mode = "ROUND"
    cu.bevel_depth = 1.0
    cu.bevel_resolution = sides_res
    cu.resolution_u = 3
    cu.use_fill_caps = True
    return cu

def spline(cu, pts):
    s = cu.splines.new("NURBS")
    s.points.add(len(pts) - 1)
    for p, (co, r) in zip(s.points, pts):
        p.co = (co.x, co.y, co.z, 1.0)
        p.radius = r
    s.use_endpoint_u = True
    s.order_u = min(4, len(pts))
    s.use_smooth = True

def grow(start, d, length, r0, r1, n, up=0.0, wob=0.0):
    pts, d, p = [], d.normalized(), start.copy()
    step = length / (n - 1)
    for i in range(n):
        pts.append((p.copy(), r0 + (r1 - r0) * i / (n - 1)))
        j = Vector((random.uniform(-1, 1), random.uniform(-1, 1), random.uniform(-0.3, 0.3))) * wob
        d = (d + Vector((0, 0, up)) + j).normalized()
        p = p + d * step
    return pts

def rotz(v, a):
    return Matrix.Rotation(a, 3, "Z") @ v

H = 21.0
def lean(z):
    t = (z + 1.0) / (H + 1.0)
    return Vector((1.1 * math.sin(t * 2.3), 0.6 * math.sin(t * 3.6 + 0.5), 0))

# ---- trunk (rounder, 10 sides) ----
trunk_cu = new_curve("Trunk", 3)
trunk = []
for i in range(9):
    z = -1.0 + (H + 1.0) * i / 8
    trunk.append((lean(z) + Vector((0, 0, z)), 1.75 - 0.7 * i / 8 + (0.45 if i == 0 else 0.0)))
spline(trunk_cu, trunk)
fork = trunk[-1][0]

# ---- branches: sympodial fork into 3 limbs + central limb + a lower side limb ----
br_cu = new_curve("Branches", 1)
tips = []
limbs = []
a0 = random.uniform(0, 2 * math.pi)
for k in range(3):
    a = a0 + k * 2.1 + random.uniform(-0.35, 0.35)
    tilt = math.radians(random.uniform(40, 58))
    d = Vector((math.cos(a) * math.sin(tilt), math.sin(a) * math.sin(tilt), math.cos(tilt)))
    pts = grow(fork - Vector((0, 0, 0.8)), d, random.uniform(12, 15), 0.95, 0.28, 6, up=0.07, wob=0.09)
    spline(br_cu, pts)
    limbs.append((pts, a, 1.0))
    tips.append((pts[-1][0], random.uniform(4.0, 4.8)))
pts = grow(fork - Vector((0, 0, 0.5)), Vector((0.12, -0.1, 1)), 6.5, 0.6, 0.22, 4, wob=0.08)
spline(br_cu, pts)
tips.append((pts[-1][0], 3.9))
a = a0 + 1.05 + random.uniform(-0.3, 0.3)
d = Vector((math.cos(a) * math.sin(math.radians(64)), math.sin(a) * math.sin(math.radians(64)), math.cos(math.radians(64))))
pts = grow(trunk[6][0], d, 9.0, 0.55, 0.2, 5, up=0.12, wob=0.1)
spline(br_cu, pts)
limbs.append((pts, a, 0.7))
tips.append((pts[-1][0], 3.4))
for (pts, a, s) in limbs:
    idxs = random.sample(range(2, len(pts) - 1), 2 if s < 1 else random.choice([2, 3]))
    for i in idxs:
        a2 = a + random.choice([-1, 1]) * random.uniform(0.6, 1.2)
        d2 = Vector((math.cos(a2) * 0.75, math.sin(a2) * 0.75, random.uniform(0.35, 0.75)))
        p2 = grow(pts[i][0], d2, random.uniform(5, 8) * s, 0.4 * s + 0.08, 0.12, 4, up=0.12, wob=0.12)
        spline(br_cu, p2)
        tips.append((p2[-1][0], random.uniform(2.9, 3.8) * (0.85 + 0.15 * s)))

def curve_to_mesh(cu, name):
    ob = bpy.data.objects.new(name, cu)
    bpy.context.scene.collection.objects.link(ob)
    cu.materials.append(BARK)
    activate(ob)
    bpy.ops.object.convert(target="MESH")
    return bpy.context.active_object

wood = curve_to_mesh(trunk_cu, "Wood")
branches = curve_to_mesh(br_cu, "Branches")

# ---- plank buttresses (typical of Bornean dipterocarps) ----
me = bpy.data.meshes.new("Buttress")
bm = bmesh.new()
for k in range(5):
    a = k * 2 * math.pi / 5 + random.uniform(-0.35, 0.35)
    u = Vector((math.cos(a), math.sin(a), 0))
    v = Vector((-math.sin(a), math.cos(a), 0))
    reach, height = random.uniform(3.8, 5.0), random.uniform(4.5, 6.5)
    prof = [(0.6 + (reach - 0.6) * s, height * (1 - s) ** 2.0 - 0.7 * s, 0.8 * (1 - s) + 0.18 * s)
            for s in [i / 6 for i in range(7)]] + [(0.6, -0.7, 0.8)]
    def P(r, z, t, side):
        return lean(z) + u * r + Vector((0, 0, z)) + v * (side * t / 2)
    front = [bm.verts.new(P(r, z, t, 1)) for (r, z, t) in prof]
    back = [bm.verts.new(P(r, z, t, -1)) for (r, z, t) in prof]
    bm.faces.new(front)
    bm.faces.new(list(reversed(back)))
    n = len(prof)
    for i in range(n):
        j = (i + 1) % n
        bm.faces.new((front[i], front[j], back[j], back[i]))
bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
bmesh.ops.triangulate(bm, faces=bm.faces, quad_method="BEAUTY", ngon_method="BEAUTY")
bm.to_mesh(me)
bm.free()
me.materials.append(BARK)
fins = bpy.data.objects.new("Buttress", me)
bpy.context.scene.collection.objects.link(fins)

activate(wood)
branches.select_set(True)
fins.select_set(True)
bpy.ops.object.join()
wood = bpy.context.active_object
wood.name = "Wood"
try:
    bpy.ops.object.shade_smooth_by_angle(angle=math.radians(50))
except Exception:
    bpy.ops.object.shade_smooth()

# ---- leaf clumps: lighter sunlit top, mid body, dark inner mass ----
def build(name, items, mat, subdiv):
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    for (c, r, flat, rot, seed) in items:
        geom = bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=1.0)
        R = Matrix.Rotation(rot, 3, "Z")
        s1 = Vector((seed * 1.7, seed * 0.3, seed * 2.9))
        for vt in geom["verts"]:
            n = vt.co.normalized()
            disp = 1.0 + 0.24 * noise.noise(n * 1.9 + s1) + 0.10 * noise.noise(n * 4.6 - s1)
            z = n.z * flat * (0.62 if n.z < 0 else 1.0)
            vt.co = (R @ Vector((n.x, n.y, z))) * (r * disp) + c
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob

light, inner = [], []
for idx, (p, r) in enumerate(tips):
    od = Vector((p.x - fork.x, p.y - fork.y, 0))
    out = od.normalized() if od.length > 0.1 else Vector((1, 0, 0))
    c0 = p + Vector((0, 0, 0.35 * r))
    light.append((c0, r, random.uniform(0.55, 0.68), random.uniform(0, 6.28), idx * 3.1))
    for s in range(random.choice([0, 1, 1])):
        o = rotz(out, random.uniform(-1.4, 1.4))
        c = c0 + o * r * random.uniform(0.7, 0.95) + Vector((0, 0, -r * random.uniform(0.1, 0.35)))
        light.append((c, r * random.uniform(0.55, 0.72), random.uniform(0.55, 0.68), random.uniform(0, 6.28), idx * 3.1 + 1.7))
    inner.append((c0 - out * 0.35 * r + Vector((0, 0, -0.45 * r)), r * 0.95, 0.5, random.uniform(0, 6.28), idx * 1.3))

light.sort(key=lambda it: it[0].z)
cut = int(len(light) * 0.6)
leaves_mid = build("Leaves_Mid", light[:cut], LEAF_MID, 3)
leaves_top = build("Leaves_Top", light[cut:], LEAF_TOP, 3)
leaves_inner = build("Leaves_Inner", inner, LEAF_INNER, 2)

for ob in (leaves_mid, leaves_top):
    activate(ob)
    m = ob.modifiers.new("Decimate", "DECIMATE")
    m.ratio = 0.45
    bpy.ops.object.modifier_apply(modifier=m.name)

for ob in (wood, leaves_inner, leaves_mid, leaves_top):
    activate(ob)
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.uv.smart_project(angle_limit=1.15, island_margin=0.02)
    bpy.ops.object.mode_set(mode="OBJECT")
bpy.ops.object.select_all(action="DESELECT")
