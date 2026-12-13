# WRP Forest Set 02 - Bornean lowland rainforest refinement (Prototype Build 0.1)
# Rounded "cauliflower" crowns instead of flat umbrella layers, a layered forest
# (emergent, canopy, mid-storey, riverine), understory palms, a rattan-like palm clump
# and an aroid. Lighter than set 01: trees use 3 meshes (wood, low foliage, high foliage)
# and roughly 1-2.5k triangles. 1 Blender unit = 1 Roblox stud, Z up. Each asset is built
# around its own origin (ground level) and shifted along X; "<Name>_Origin" marks the pivot.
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
    cu.resolution_u = 2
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
    ob.data.name = name
    return ob


def finish(ob, smooth_angle, offset):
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


def clump_mesh(name, items, mat, subdiv=2):
    """Rounded, slightly lumpy leaf clusters (no pancake undersides)."""
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    for (c, r, sx, sz, rot, seed) in items:
        geom = bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=1.0)
        R = Matrix.Rotation(rot, 3, "Z")
        s1 = Vector((seed * 1.7, seed * 0.3, seed * 2.9))
        for vt in geom["verts"]:
            n = vt.co.normalized()
            disp = 1.0 + 0.20 * noise.noise(n * 2.1 + s1) + 0.09 * noise.noise(n * 5.0 - s1)
            z = n.z * sz * (0.8 if n.z < 0 else 1.0)
            vt.co = (R @ Vector((n.x * sx, n.y * sx, z))) * (r * disp) + c
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def buttress(name, rng, lean, r0, n, reach_r, height_r, thick, mat):
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    for k in range(n):
        a = k * 2 * math.pi / n + rng.uniform(-0.35, 0.35)
        u = Vector((math.cos(a), math.sin(a), 0))
        v = Vector((-math.sin(a), math.cos(a), 0))
        reach, height = rng.uniform(*reach_r), rng.uniform(*height_r)
        rin = 0.35 * r0
        prof = [(rin + (reach - rin) * s, height * (1 - s) ** 2.0 - 0.7 * s, thick * (1 - s) + 0.2 * thick * s)
                for s in [i / 5 for i in range(6)]] + [(rin, -0.7, thick)]
        fr = [bm.verts.new(lean(z) + u * r + Vector((0, 0, z)) + v * (t / 2)) for (r, z, t) in prof]
        bk = [bm.verts.new(lean(z) + u * r + Vector((0, 0, z)) - v * (t / 2)) for (r, z, t) in prof]
        bm.faces.new(fr)
        bm.faces.new(list(reversed(bk)))
        for i in range(len(prof)):
            j = (i + 1) % len(prof)
            bm.faces.new((fr[i], fr[j], bk[j], bk[i]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bmesh.ops.triangulate(bm, faces=bm.faces, quad_method="BEAUTY", ngon_method="BEAUTY")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def tree(name, P, seed, offset):
    rng = random.Random(seed)
    H, (lx, ly) = P["fork"], P["lean"]

    def lean(z):
        t = max(0.0, min(1.0, (z + 1.0) / (H + 1.0)))
        x = lx * (t ** 1.6 if P.get("bow") else math.sin(t * 2.2))
        return Vector((x, ly * math.sin(t * 3.3 + 0.6), 0))

    bark = material(name + "_Bark", P["bark"])
    fol_low = material(name + "_FolLow", P["low"])
    fol_high = material(name + "_FolHigh", P["high"])

    tcu = new_curve(name + "_Trunk", P["trunk_res"])
    r0, r1 = P["trunk_r"]
    trunk = []
    for i in range(7):
        z = -1.0 + (H + 1.0) * i / 6
        trunk.append((lean(z) + Vector((0, 0, z)), r0 - (r0 - r1) * i / 6 + (P.get("flare", 0.25) * r0 if i == 0 else 0.0)))
    spline(tcu, trunk)
    fork = trunk[-1][0]

    # Dome crown: clumps spread over an ellipsoid shell (golden-angle spiral), denser on top.
    Rx, Rz, count, cr = P["crown"]
    center = fork + Vector((P.get("crown_shift", 0.0), 0, P.get("crown_lift", 0.35) * Rz))
    items = []
    for i in range(count):
        t = (i + 0.5) / count
        zc = max(-0.3, 1.0 - t * 1.3)
        rxy = math.sqrt(max(0.0, 1.0 - zc * zc))
        phi = i * 2.39996 + rng.uniform(-0.35, 0.35)
        asym = 1.0 + 0.18 * math.sin(phi * 2.0 + seed)
        pos = center + Vector((rxy * math.cos(phi) * Rx * 0.78 * asym, rxy * math.sin(phi) * Rx * 0.78 * asym, zc * Rz * 0.72))
        pos += Vector((rng.uniform(-0.6, 0.6), rng.uniform(-0.6, 0.6), rng.uniform(-0.5, 0.5)))
        items.append((pos, cr * rng.uniform(0.82, 1.18) * (1.0 if zc > 0.1 else 0.88), zc))
    items.append((center + Vector((0, 0, 0.15 * Rz)), cr * 1.55, 0.4))
    high, low = [], []
    for i, (p, r, zc) in enumerate(items):
        it = (p, r, rng.uniform(0.95, 1.08), rng.uniform(0.72, 0.86), rng.uniform(0, 6.28), seed * 0.01 + i)
        (high if zc > 0.2 else low).append(it)

    # Limbs from the fork to the underside of the lower clumps (visible under the crown).
    bcu = new_curve(name + "_Branches", 1)
    lower = [it for it in items if it[2] < 0.45]
    rng.shuffle(lower)
    for (p, r, zc) in lower[:P["limbs"]]:
        start = fork - Vector((0, 0, rng.uniform(0.3, 1.5)))
        target = p - Vector((0, 0, r * 0.4))
        d = target - start
        spline(bcu, grow(rng, start, d, d.length * 0.9, P["limb_r"][0], P["limb_r"][1], 4, up=0.05, wob=0.07))
    for k in range(P.get("roots", 0)):
        a = k * 2 * math.pi / P["roots"] + rng.uniform(-0.3, 0.3)
        out = Vector((math.cos(a), math.sin(a), 0))
        st = lean(2.5) + Vector((0, 0, rng.uniform(2.2, 3.4)))
        spline(bcu, [(st + out * r0 * 0.5, r0 * 0.3), (st + out * 1.6 + Vector((0, 0, 0.2)), r0 * 0.24),
                     (out * 2.6 + Vector((0, 0, 0.6)), r0 * 0.18), (out * 3.3 + Vector((0, 0, -0.7)), r0 * 0.13)])

    wood = [curve_mesh(tcu, name + "_Wood", bark), curve_mesh(bcu, name + "_Br", bark)]
    if P.get("buttress"):
        n, reach_r, height_r, thick = P["buttress"]
        wood.append(buttress(name + "_Butt", rng, lean, r0, n, reach_r, height_r, thick, bark))
    return [finish(join(wood, name + "_Wood"), 50, offset),
            finish(clump_mesh(name + "_FoliageLow", low, fol_low), None, offset),
            finish(clump_mesh(name + "_FoliageHigh", high, fol_high), None, offset),
            marker(name + "_Origin", offset)]


def leaf(bm, base, a, L, W, pitch, droop, segs, notch, wpow=0.6):
    """Double-sided leaf/frond strip (Roblox meshes are single-sided)."""
    u = Vector((math.cos(a), math.sin(a), 0))
    side = Vector((-math.sin(a), math.cos(a), 0))
    left, right = [], []
    for i in range(segs + 1):
        s = i / segs
        spine = base + u * (L * s * math.cos(pitch)) + Vector((0, 0, L * s * math.sin(pitch) - droop * L * s * s))
        w = W * (math.sin(math.pi * min(s, 0.999)) ** wpow if s > 0 else 0.02)
        if notch and 0 < i < segs:
            w *= 1.0 if i % 2 else 0.35
        left.append(bm.verts.new(spine + side * w))
        right.append(bm.verts.new(spine - side * w))
    for i in range(segs):
        q = (left[i], right[i], right[i + 1], left[i + 1])
        bm.faces.new(q)
        bm.faces.new(tuple(reversed([bm.verts.new(v.co) for v in q])))


def leaf_object(name, mat, build):
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    build(bm)
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def palm(name, seed, offset, height, n_fronds, frond_len, trunk_rgb, frond_rgb):
    rng = random.Random(seed)
    bark = material(name + "_Bark", trunk_rgb)
    fr = material(name + "_Frond", frond_rgb)
    cu = new_curve(name + "_Trunk", 1)
    bend = Vector((rng.uniform(-0.6, 0.6), rng.uniform(-0.6, 0.6), 0))
    pts = [(Vector((0, 0, -0.5)) + bend * 0, 0.24), (bend * 0.3 + Vector((0, 0, height * 0.4)), 0.2),
           (bend * 0.7 + Vector((0, 0, height * 0.75)), 0.17), (bend + Vector((0, 0, height)), 0.15)]
    spline(cu, pts)
    top = bend + Vector((0, 0, height))
    wood = curve_mesh(cu, name + "_Wood", bark)

    def build(bm):
        for k in range(n_fronds):
            a = k * 2 * math.pi / n_fronds + rng.uniform(-0.25, 0.25)
            leaf(bm, top, a, frond_len * rng.uniform(0.8, 1.1), 0.42, rng.uniform(0.55, 0.85), rng.uniform(0.5, 0.7), 10, True)
    fronds = leaf_object(name + "_Fronds", fr, build)
    return [finish(wood, 50, offset), finish(fronds, None, offset), marker(name + "_Origin", offset)]


def palm_clump(name, seed, offset, n, length, rgb):
    rng = random.Random(seed)
    fr = material(name + "_Frond", rgb)

    def build(bm):
        for k in range(n):
            a = k * 2 * math.pi / n + rng.uniform(-0.3, 0.3)
            base = Vector((math.cos(a) * 0.3, math.sin(a) * 0.3, 0.1))
            leaf(bm, base, a, length * rng.uniform(0.75, 1.1), 0.38, rng.uniform(0.85, 1.15), rng.uniform(0.55, 0.75), 10, True)
    return [finish(leaf_object(name + "_Fronds", fr, build), None, offset), marker(name + "_Origin", offset)]


def aroid(name, seed, offset, n, rgb):
    rng = random.Random(seed)
    m = material(name + "_Leaf", rgb)

    def build(bm):
        for k in range(n):
            a = k * 2 * math.pi / n + rng.uniform(-0.3, 0.3)
            hp = rng.uniform(1.0, 2.0)
            pitch = math.radians(rng.uniform(65, 78))
            plen = hp / math.sin(pitch)
            leaf(bm, Vector((0, 0, 0)), a, plen, 0.05, pitch, 0.0, 2, False, wpow=0.0)
            base = Vector((math.cos(a) * plen * math.cos(pitch), math.sin(a) * plen * math.cos(pitch), hp))
            leaf(bm, base, a, rng.uniform(1.5, 2.1), rng.uniform(0.6, 0.8), math.radians(rng.uniform(-30, -12)), 0.12, 6, False, wpow=0.5)
    return [finish(leaf_object(name + "_Leaves", m, build), None, offset), marker(name + "_Origin", offset)]


BARK_PALE = (0.30, 0.27, 0.22)
BARK = (0.17, 0.14, 0.10)
EMERGENT_A = dict(fork=46.0, lean=(1.2, 0.6), trunk_r=(2.4, 1.5), trunk_res=2, crown=(16, 8, 20, 5.8), crown_lift=0.3,
                  limbs=6, limb_r=(1.2, 0.4), buttress=(6, (6.0, 7.5), (8.0, 10.5), 1.0), bark=BARK_PALE,
                  low=(0.035, 0.085, 0.03), high=(0.08, 0.155, 0.04))
EMERGENT_B = dict(EMERGENT_A, fork=42.0, crown=(14, 9, 18, 5.4), low=(0.03, 0.085, 0.04), high=(0.06, 0.145, 0.07))
CANOPY_A = dict(fork=24.0, lean=(1.0, 0.5), trunk_r=(1.6, 1.05), trunk_res=2, crown=(11, 7.5, 16, 4.6), limbs=5,
                limb_r=(0.85, 0.3), buttress=(5, (3.5, 4.8), (4.0, 6.0), 0.7), bark=BARK,
                low=(0.04, 0.10, 0.03), high=(0.08, 0.17, 0.045))
CANOPY_B = dict(CANOPY_A, fork=21.0, crown=(12.5, 7, 17, 4.8), low=(0.05, 0.10, 0.03), high=(0.10, 0.16, 0.04))
CANOPY_C = dict(CANOPY_A, fork=26.0, crown=(10, 8.5, 15, 4.4), low=(0.03, 0.09, 0.045), high=(0.06, 0.15, 0.07))
MID_A = dict(fork=6.5, lean=(0.5, 0.3), trunk_r=(0.42, 0.3), trunk_res=1, crown=(4.2, 5.6, 9, 2.6), crown_lift=0.6,
             limbs=3, limb_r=(0.25, 0.1), flare=0.15, bark=(0.14, 0.11, 0.08), low=(0.03, 0.08, 0.03), high=(0.05, 0.12, 0.04))
MID_B = dict(MID_A, fork=8.5, crown=(5, 4.6, 10, 2.9), low=(0.035, 0.085, 0.035), high=(0.06, 0.13, 0.05))
RIVERINE_A = dict(fork=10.0, lean=(5.0, 0.4), bow=True, trunk_r=(1.1, 0.7), trunk_res=1, crown=(9, 6, 13, 3.8),
                  crown_shift=2.5, limbs=4, limb_r=(0.55, 0.2), roots=5, flare=0.2, bark=(0.15, 0.13, 0.09),
                  low=(0.04, 0.10, 0.035), high=(0.09, 0.18, 0.06))
RIVERINE_B = dict(RIVERINE_A, fork=12.0, lean=(4.0, 0.5), crown=(10, 5.5, 14, 3.9), high=(0.08, 0.17, 0.05))

objects = []
x = 0.0
for name, P, seed in [("EmergentA", EMERGENT_A, 601), ("EmergentB", EMERGENT_B, 602),
                      ("CanopyA", CANOPY_A, 611), ("CanopyB", CANOPY_B, 612), ("CanopyC", CANOPY_C, 613),
                      ("MidA", MID_A, 621), ("MidB", MID_B, 622),
                      ("RiverineA", RIVERINE_A, 631), ("RiverineB", RIVERINE_B, 632)]:
    objects += tree(name, P, seed, Vector((x, 0, 0)))
    x += 60.0
objects += palm("PalmA", 641, Vector((x, 0, 0)), 7.5, 10, 3.8, (0.12, 0.10, 0.07), (0.05, 0.13, 0.035)); x += 20
objects += palm("PalmB", 642, Vector((x, 0, 0)), 10.5, 11, 4.5, (0.13, 0.11, 0.08), (0.06, 0.14, 0.04)); x += 20
objects += palm_clump("PalmClumpA", 651, Vector((x, 0, 0)), 12, 5.0, (0.06, 0.14, 0.04)); x += 20
objects += aroid("AroidA", 661, Vector((x, 0, 0)), 7, (0.03, 0.10, 0.03)); x += 20
bpy.ops.object.select_all(action="DESELECT")
