# WRP Forest Set 01 - Prototype Build 0.1 (PO override after Checkpoint 2)
# Generates the Bornean lowland / riverine vegetation set with Blender's Python API.
# 1 Blender unit = 1 Roblox stud. Each asset is built around its own origin (ground level, Z up),
# then shifted along X so the set exports as one file. "<Name>_Origin" is a tiny marker cube at
# each asset's origin, used in Studio to recover the pivot; it is deleted after import.
import bpy, bmesh, math, random
from mathutils import Vector, Matrix, noise

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o, do_unlink=True)
for coll in (bpy.data.meshes, bpy.data.curves, bpy.data.materials):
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

def activate(ob):
    bpy.ops.object.select_all(action="DESELECT")
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob

def new_curve(name, res):
    cu = bpy.data.curves.new(name, "CURVE")
    cu.dimensions = "3D"
    cu.bevel_mode = "ROUND"
    cu.bevel_depth = 1.0
    cu.bevel_resolution = res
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

def grow(rng, start, d, length, r0, r1, n, up=0.0, wob=0.0):
    pts, d, p = [], d.normalized(), start.copy()
    step = length / (n - 1)
    for i in range(n):
        pts.append((p.copy(), r0 + (r1 - r0) * i / (n - 1)))
        j = Vector((rng.uniform(-1, 1), rng.uniform(-1, 1), rng.uniform(-0.3, 0.3))) * wob
        d = (d + Vector((0, 0, up)) + j).normalized()
        p = p + d * step
    return pts

def curve_mesh(cu, name, mat):
    ob = bpy.data.objects.new(name, cu)
    bpy.context.scene.collection.objects.link(ob)
    cu.materials.append(mat)
    activate(ob)
    bpy.ops.object.convert(target="MESH")
    return bpy.context.active_object

def join(obs, name):
    obs = [o for o in obs if o]
    activate(obs[0])
    for o in obs[1:]:
        o.select_set(True)
    bpy.ops.object.join()
    ob = bpy.context.active_object
    ob.name = name
    return ob

def finish(ob, smooth_angle=None, offset=Vector()):
    activate(ob)
    if smooth_angle is not None:
        try:
            bpy.ops.object.shade_smooth_by_angle(angle=math.radians(smooth_angle))
        except Exception:
            bpy.ops.object.shade_smooth()
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.uv.smart_project(angle_limit=1.15, island_margin=0.02)
    bpy.ops.object.mode_set(mode="OBJECT")
    ob.data.transform(Matrix.Translation(offset))
    return ob

def marker(name, offset):
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=0.3)
    bm.to_mesh(me)
    bm.free()
    me.transform(Matrix.Translation(offset))
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob

def clump_mesh(name, items, mat, subdiv, dec=None):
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
    if dec:
        activate(ob)
        m = ob.modifiers.new("Decimate", "DECIMATE")
        m.ratio = dec
        bpy.ops.object.modifier_apply(modifier=m.name)
    return ob

def tree(name, P, seed, offset):
    rng = random.Random(seed)
    H, (lx, ly) = P["fork"], P["lean"]
    def lean(z):
        t = max(0.0, min(1.0, (z + 1.0) / (H + 1.0)))
        x = lx * (t ** 1.5 if P.get("lean_curve") == "bow" else math.sin(t * 2.3))
        return Vector((x, ly * math.sin(t * 3.6 + 0.5), 0))
    bark = material(name + "_Bark", P["bark"])
    li, lm, lt = (material(name + "_" + k, c) for k, c in zip(("LeafInner", "LeafMid", "LeafTop"), P["leaves"]))
    tcu = new_curve(name + "_Trunk", P["trunk_res"])
    r0, r1 = P["trunk_r"]
    trunk = []
    for i in range(9):
        z = -1.0 + (H + 1.0) * i / 8
        trunk.append((lean(z) + Vector((0, 0, z)), r0 - (r0 - r1) * i / 8 + (P.get("flare", 0.25) * r0 if i == 0 else 0.0)))
    spline(tcu, trunk)
    fork = trunk[-1][0]
    bcu = new_curve(name + "_Branches", 1)
    tips, limbs = [], []
    a0 = rng.uniform(0, 2 * math.pi)
    nl = P["limbs"]
    for k in range(nl):
        if P.get("bias"):
            a = rng.gauss(0.0, 0.9)
        else:
            a = a0 + k * 2 * math.pi / nl + rng.uniform(-0.35, 0.35)
        tilt = math.radians(rng.uniform(*P["tilt"]))
        d = Vector((math.cos(a) * math.sin(tilt), math.sin(a) * math.sin(tilt), math.cos(tilt)))
        pts = grow(rng, fork - Vector((0, 0, 0.6)), d, rng.uniform(*P["limb_len"]), P["limb_r"][0], P["limb_r"][1], 6, up=P["up"], wob=0.09)
        spline(bcu, pts)
        limbs.append((pts, a, 1.0))
        tips.append((pts[-1][0], rng.uniform(*P["clump_main"])))
    if P.get("central"):
        pts = grow(rng, fork - Vector((0, 0, 0.5)), Vector((0.12, -0.1, 1)), P["limb_len"][0] * 0.5, P["limb_r"][0] * 0.6, P["limb_r"][1] * 0.8, 4, wob=0.08)
        spline(bcu, pts)
        tips.append((pts[-1][0], P["clump_main"][0] * 0.9))
    for s_i in range(P.get("side", 0)):
        a = a0 + 1.05 + s_i * 2.6 + rng.uniform(-0.3, 0.3)
        el = math.radians(64)
        d = Vector((math.cos(a) * math.sin(el), math.sin(a) * math.sin(el), math.cos(el)))
        pts = grow(rng, trunk[6 - s_i][0], d, P["limb_len"][0] * 0.65, P["limb_r"][0] * 0.58, P["limb_r"][1] * 0.7, 5, up=0.12, wob=0.1)
        spline(bcu, pts)
        limbs.append((pts, a, 0.7))
        tips.append((pts[-1][0], P["clump_main"][0] * 0.8))
    for (pts, a, s) in limbs:
        lo, hi = P["sec"]
        k = min(len(pts) - 3, rng.randint(lo, hi) if s >= 1 else max(1, lo))
        for i in rng.sample(range(2, len(pts) - 1), k):
            a2 = a + rng.choice([-1, 1]) * rng.uniform(0.6, 1.2)
            d2 = Vector((math.cos(a2) * 0.75, math.sin(a2) * 0.75, rng.uniform(0.35, 0.75)))
            p2 = grow(rng, pts[i][0], d2, rng.uniform(*P["sec_len"]) * s, P["limb_r"][0] * 0.42 * s + 0.06, max(0.06, P["limb_r"][1] * 0.45), 4, up=0.12, wob=0.12)
            spline(bcu, p2)
            tips.append((p2[-1][0], rng.uniform(*P["clump_sec"]) * (0.85 + 0.15 * s)))
    for k in range(P.get("roots", 0)):
        a = k * 2 * math.pi / P["roots"] + rng.uniform(-0.3, 0.3)
        out = Vector((math.cos(a), math.sin(a), 0))
        st = lean(2.5) + Vector((0, 0, rng.uniform(2.2, 3.4)))
        spline(bcu, [(st + out * r0 * 0.5, r0 * 0.3), (st + out * 1.6 + Vector((0, 0, 0.2)), r0 * 0.24),
                     (out * 2.6 + Vector((0, 0, 0.6)), r0 * 0.18), (out * 3.3 + Vector((0, 0, -0.7)), r0 * 0.13)])
    wood = [curve_mesh(tcu, name + "_Wood", bark), curve_mesh(bcu, name + "_Br", bark)]
    if P.get("buttress"):
        n, reach_r, height_r, thick = P["buttress"]
        me = bpy.data.meshes.new(name + "_Butt")
        bm = bmesh.new()
        for k in range(n):
            a = k * 2 * math.pi / n + rng.uniform(-0.35, 0.35)
            u = Vector((math.cos(a), math.sin(a), 0))
            v = Vector((-math.sin(a), math.cos(a), 0))
            reach, height = rng.uniform(*reach_r), rng.uniform(*height_r)
            rin = 0.35 * r0
            prof = [(rin + (reach - rin) * s, height * (1 - s) ** 2.0 - 0.7 * s, thick * (1 - s) + 0.2 * thick * s)
                    for s in [i / 6 for i in range(7)]] + [(rin, -0.7, thick)]
            def Pt(r, z, t, side):
                return lean(z) + u * r + Vector((0, 0, z)) + v * (side * t / 2)
            fr = [bm.verts.new(Pt(r, z, t, 1)) for (r, z, t) in prof]
            bk = [bm.verts.new(Pt(r, z, t, -1)) for (r, z, t) in prof]
            bm.faces.new(fr)
            bm.faces.new(list(reversed(bk)))
            for i in range(len(prof)):
                j = (i + 1) % len(prof)
                bm.faces.new((fr[i], fr[j], bk[j], bk[i]))
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        bmesh.ops.triangulate(bm, faces=bm.faces, quad_method="BEAUTY", ngon_method="BEAUTY")
        bm.to_mesh(me)
        bm.free()
        me.materials.append(bark)
        fo = bpy.data.objects.new(name + "_Butt", me)
        bpy.context.scene.collection.objects.link(fo)
        wood.append(fo)
    wood = finish(join(wood, name + "_Wood"), 50, offset)
    light, inner = [], []
    for idx, (p, r) in enumerate(tips):
        od = Vector((p.x - fork.x, p.y - fork.y, 0))
        out = od.normalized() if od.length > 0.1 else Vector((1, 0, 0))
        c0 = p + Vector((0, 0, 0.35 * r))
        light.append((c0, r, rng.uniform(*P["flat"]), rng.uniform(0, 6.28), seed * 0.01 + idx * 3.1))
        for s in range(rng.choice(P.get("sat", [0, 1, 1]))):
            o = Matrix.Rotation(rng.uniform(-1.4, 1.4), 3, "Z") @ out
            c = c0 + o * r * rng.uniform(0.7, 0.95) + Vector((0, 0, -r * rng.uniform(0.1, 0.35)))
            light.append((c, r * rng.uniform(0.55, 0.72), rng.uniform(*P["flat"]), rng.uniform(0, 6.28), seed * 0.01 + idx * 3.1 + 1.7))
        inner.append((c0 - out * 0.35 * r + Vector((0, 0, -0.45 * r)), r * 0.95, P["flat"][0] * 0.85, rng.uniform(0, 6.28), seed * 0.01 + idx * 1.3))
    light.sort(key=lambda it: it[0].z)
    cut = int(len(light) * (1 - P.get("top_frac", 0.4)))
    sd, dec = P["subdiv"], P.get("dec")
    out_objs = [wood,
                finish(clump_mesh(name + "_LeavesInner", inner, li, sd - 1), None, offset),
                finish(clump_mesh(name + "_LeavesMid", light[:cut], lm, sd, dec), None, offset),
                finish(clump_mesh(name + "_LeavesTop", light[cut:], lt, sd, dec), None, offset),
                marker(name + "_Origin", offset)]
    return out_objs

def blades(name, seed, offset, rgb, n, length, width, rise, segs, notch, droop=0.95):
    """Fern / pandan rosette: arching blades, built double-sided (Roblox meshes are single-sided)."""
    rng = random.Random(seed)
    mat = material(name + "_Leaf", rgb)
    me = bpy.data.meshes.new(name + "_Leaves")
    bm = bmesh.new()
    for k in range(n):
        a = k * 2 * math.pi / n + rng.uniform(-0.25, 0.25)
        L = length * rng.uniform(0.75, 1.1)
        el = rise * rng.uniform(0.8, 1.15)
        u = Vector((math.cos(a), math.sin(a), 0))
        side = Vector((-math.sin(a), math.cos(a), 0))
        left, right = [], []
        for i in range(segs + 1):
            s = i / segs
            spine = u * (L * s) + Vector((0, 0, L * el * (s - droop * s * s)))
            w = width * (math.sin(math.pi * min(s, 0.999)) ** 0.7 if s > 0 else 0.02)
            if notch and 0 < i < segs:
                w *= 1.0 if i % 2 else 0.5
            tw = Vector((0, 0, 0.12 * w))
            left.append(bm.verts.new(spine + side * w + tw))
            right.append(bm.verts.new(spine - side * w + tw))
        for i in range(segs):
            q = (left[i], right[i], right[i + 1], left[i + 1])
            bm.faces.new(q)
            bm.faces.new(tuple(reversed([bm.verts.new(v.co) for v in q])))
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name + "_Leaves", me)
    bpy.context.scene.collection.objects.link(ob)
    return [finish(ob, None, offset), marker(name + "_Origin", offset)]

def shrub(name, seed, offset, colors):
    rng = random.Random(seed)
    lm, lt = material(name + "_LeafMid", colors[0]), material(name + "_LeafTop", colors[1])
    lo, hi = [], []
    for k in range(rng.randint(4, 6)):
        a = rng.uniform(0, 6.28)
        d = rng.uniform(0.3, 1.6)
        r = rng.uniform(1.0, 1.8)
        c = Vector((math.cos(a) * d, math.sin(a) * d, r * 0.55 + rng.uniform(0, 0.9)))
        (hi if c.z > 1.6 else lo).append((c, r, rng.uniform(0.6, 0.8), rng.uniform(0, 6.28), seed * 0.01 + k))
    if not hi:
        hi.append(lo.pop())
    return [finish(clump_mesh(name + "_LeavesMid", lo, lm, 2), None, offset),
            finish(clump_mesh(name + "_LeavesTop", hi, lt, 2), None, offset),
            marker(name + "_Origin", offset)]

CANOPY = dict(fork=21.0, lean=(1.1, 0.6), trunk_r=(1.75, 1.05), trunk_res=3, limbs=3, tilt=(40, 58), limb_len=(12, 15),
              limb_r=(0.95, 0.28), up=0.07, central=True, side=1, sec=(2, 3), sec_len=(5, 8), clump_main=(4.0, 4.8),
              clump_sec=(2.9, 3.8), flat=(0.55, 0.68), subdiv=3, dec=0.4, buttress=(5, (3.8, 5.0), (4.5, 6.5), 0.8),
              bark=(0.20, 0.155, 0.11), leaves=((0.035, 0.095, 0.03), (0.07, 0.17, 0.045), (0.12, 0.235, 0.06)))
EMERGENT = dict(fork=38.0, lean=(1.4, 0.8), trunk_r=(2.5, 1.45), trunk_res=3, limbs=4, tilt=(55, 70), limb_len=(15, 19),
                limb_r=(1.25, 0.35), up=0.10, central=True, side=1, sec=(2, 3), sec_len=(6, 9), clump_main=(5.2, 6.4),
                clump_sec=(3.6, 4.6), flat=(0.45, 0.58), subdiv=3, dec=0.35, buttress=(6, (6.0, 7.5), (8.0, 10.5), 1.0),
                bark=(0.27, 0.23, 0.18), leaves=((0.04, 0.10, 0.03), (0.08, 0.18, 0.05), (0.14, 0.25, 0.065)))
UNDERSTORY = dict(fork=6.5, lean=(0.5, 0.3), trunk_r=(0.45, 0.3), trunk_res=2, limbs=3, tilt=(35, 55), limb_len=(3.5, 5),
                  limb_r=(0.28, 0.1), up=0.08, central=True, side=0, sec=(1, 2), sec_len=(1.8, 2.8), clump_main=(1.9, 2.5),
                  clump_sec=(1.4, 1.9), flat=(0.6, 0.75), subdiv=2, dec=None, flare=0.15, sat=[0, 1],
                  bark=(0.16, 0.12, 0.085), leaves=((0.03, 0.085, 0.03), (0.05, 0.13, 0.04), (0.08, 0.17, 0.05)))
RIVERINE = dict(fork=11.0, lean=(4.5, 0.6), lean_curve="bow", trunk_r=(1.15, 0.7), trunk_res=2, limbs=4, bias=True,
                tilt=(60, 76), limb_len=(8, 11), limb_r=(0.6, 0.18), up=0.03, central=False, side=1, sec=(1, 2),
                sec_len=(4, 6), clump_main=(3.2, 4.0), clump_sec=(2.4, 3.0), flat=(0.5, 0.62), subdiv=3, dec=0.35,
                roots=5, flare=0.2, bark=(0.16, 0.145, 0.105),
                leaves=((0.04, 0.10, 0.035), (0.08, 0.19, 0.06), (0.13, 0.26, 0.08)))

def vary(P, rng, keys=("fork", "limb_len", "tilt")):
    Q = dict(P)
    Q["fork"] = P["fork"] * rng.uniform(0.92, 1.08)
    Q["limb_len"] = tuple(v * rng.uniform(0.9, 1.1) for v in P["limb_len"])
    return Q

SET = [("EmergentA", EMERGENT, 501), ("EmergentB", EMERGENT, 502),
       ("CanopyA", CANOPY, 1210), ("CanopyB", CANOPY, 1211), ("CanopyC", CANOPY, 1212),
       ("UnderstoryA", UNDERSTORY, 301), ("UnderstoryB", UNDERSTORY, 302), ("UnderstoryC", UNDERSTORY, 303),
       ("RiverineA", RIVERINE, 701), ("RiverineB", RIVERINE, 702)]
objects = []
x = 0.0
for name, P, seed in SET:
    objects += tree(name, vary(P, random.Random(seed + 7)), seed, Vector((x, 0, 0)))
    x += 80.0
objects += blades("FernA", 901, Vector((x, 0, 0)), (0.06, 0.16, 0.04), 11, 3.2, 0.42, 2.6, 10, True); x += 20
objects += blades("FernB", 902, Vector((x, 0, 0)), (0.07, 0.15, 0.045), 9, 4.2, 0.5, 2.1, 10, True); x += 20
objects += blades("PandanA", 921, Vector((x, 0, 0)), (0.10, 0.19, 0.06), 14, 5.5, 0.32, 1.9, 6, False, droop=0.8); x += 20
objects += shrub("ShrubA", 911, Vector((x, 0, 0)), ((0.045, 0.12, 0.035), (0.08, 0.18, 0.05))); x += 20
objects += shrub("ShrubB", 912, Vector((x, 0, 0)), ((0.05, 0.13, 0.04), (0.09, 0.19, 0.05))); x += 20
bpy.ops.object.select_all(action="DESELECT")
