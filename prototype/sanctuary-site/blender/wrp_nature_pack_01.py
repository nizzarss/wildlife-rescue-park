# WRP Nature Pack 01 - natural objects for the sanctuary site (paket alam 1b, PROPOSED)
# Open-grown tropical trees for the raw land, movable mossy boulders, a stump and a fallen
# log (what remains after a player fells a tree), and a curved waterfall curtain.
# 1 Blender unit = 1 Roblox stud, Z up. Every asset is built around its own origin
# (ground level) and shifted along X; "<Name>_Origin" marks the pivot for Roblox.
# Mesh names follow "<Name>_<Layer>" so the Roblox library builder can map layers
# (Wood, Roots, FoliageLow, FoliageHigh, FoliageAccent, Rock, Moss, Water) to materials.
# Fixed seeds: running the script again gives the same meshes.
import bpy, bmesh, math, random
from mathutils import Vector, Matrix, noise


# ---------------------------------------------------------------------------- helpers

def clear_scene():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    for coll in (bpy.data.meshes, bpy.data.curves, bpy.data.materials, bpy.data.cameras, bpy.data.lights):
        for d in list(coll):
            if d.users == 0:
                coll.remove(d)


def material(name, rgb, rough=0.85):
    m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value = (*rgb, 1)
    b.inputs["Roughness"].default_value = rough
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
    if len(cu.splines) == 0:
        bpy.data.curves.remove(cu)
        return None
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
    """Rounded, lumpy leaf clusters. items: (centre, radius, sx, sz, rot, seed)."""
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    for (c, r, sx, sz, rot, seed) in items:
        geom = bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=1.0)
        R = Matrix.Rotation(rot, 3, "Z")
        s1 = Vector((seed * 1.7, seed * 0.3, seed * 2.9))
        for vt in geom["verts"]:
            n = vt.co.normalized()
            disp = 1.0 + 0.22 * noise.noise(n * 2.1 + s1) + 0.10 * noise.noise(n * 5.0 - s1)
            z = n.z * sz * (0.78 if n.z < 0 else 1.0)
            vt.co = (R @ Vector((n.x * sx, n.y * sx, z))) * (r * disp) + c
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def tri_count(ob):
    return sum(len(p.vertices) - 2 for p in ob.data.polygons)


# ---------------------------------------------------------------------------- beringin

def beringin(name, seed, offset):
    """Open-grown banyan fig (beringin): fluted trunk of fused stems, long spreading limbs,
    a broad low dome crown, curtains of hanging aerial roots and pillar roots."""
    rng = random.Random(seed)
    bark = material(name + "_Bark", (0.13, 0.10, 0.075))
    rootm = material(name + "_RootMat", (0.10, 0.075, 0.055))
    fol_low = material(name + "_FolLow", (0.022, 0.060, 0.022))
    fol_high = material(name + "_FolHigh", (0.045, 0.112, 0.030))
    FORK = 8.5
    heavy = rng.uniform(0, 2 * math.pi)  # the crown leans a little towards this side

    def lean(z):
        t = max(0.0, min(1.0, z / FORK))
        return Vector((math.cos(heavy), math.sin(heavy), 0)) * (0.9 * t * t)

    wood = new_curve(name + "_Trunk", 1)
    # core
    spline(wood, [(lean(z) + Vector((0, 0, z)), r) for z, r in ((-1.0, 1.9), (2.0, 1.6), (5.0, 1.45), (FORK + 1.0, 1.4))])
    # fused stems twisting around the core; their feet run out over the ground as root flare
    n_str = 7
    for k in range(n_str):
        a0 = k * 2 * math.pi / n_str + rng.uniform(-0.25, 0.25)
        twist = rng.uniform(0.6, 1.1) * (1 if k % 2 else -1)
        foot = rng.uniform(4.0, 5.8)
        pts = [(Vector((math.cos(a0) * foot, math.sin(a0) * foot, -0.6)), 0.3),
               (Vector((math.cos(a0) * 3.0, math.sin(a0) * 3.0, 0.1)), 0.8)]
        for i in range(1, 6):
            t = i / 5
            a = a0 + twist * t
            rr = 1.55 + 0.45 * (1 - t)
            z = 0.8 + t * (FORK + 0.6 - 0.8)
            pts.append((lean(z) + Vector((math.cos(a) * rr, math.sin(a) * rr, z)), 0.8 - 0.2 * t))
        spline(wood, pts)

    # limbs: long, nearly horizontal, longer on the heavy side; short branches rise into the crown
    limbs = []
    n_limb = 7
    for k in range(n_limb):
        a = k * 2 * math.pi / n_limb + rng.uniform(-0.3, 0.3)
        reach = rng.uniform(13.0, 17.0) * (1.0 + 0.22 * math.cos(a - heavy))
        z0 = FORK - 1.0 + rng.uniform(0, 2.2)
        start = lean(z0) + Vector((math.cos(a) * 0.8, math.sin(a) * 0.8, z0))
        d = Vector((math.cos(a), math.sin(a), rng.uniform(0.26, 0.46)))
        pts = grow(rng, start, d, reach, 1.15, 0.32, 5, up=0.025, wob=0.07)
        spline(wood, pts)
        limbs.append((a, pts))
        for f in (0.45, 0.75):
            p = pts[min(4, int(f * 4 + 0.5))][0]
            b = a + rng.uniform(-0.9, 0.9)
            dd = Vector((math.cos(b), math.sin(b), 0)) * 0.9 + Vector((0, 0, 0.8))
            spline(wood, grow(rng, p, dd, rng.uniform(3.5, 5.5), 0.42, 0.15, 4, up=0.0, wob=0.1))

    # pillar roots (aerial roots that reached the ground) with a flared foot and thin roots winding round
    roots = new_curve(name + "_Hanging", 0)
    roots.resolution_u = 1
    for k, (a, pts) in enumerate(limbs):
        if k % 2 == 0:
            p = pts[3][0]
            sway = Vector((rng.uniform(-0.4, 0.4), rng.uniform(-0.4, 0.4), 0))
            g = Vector((p.x, p.y, 0)) + sway
            spline(wood, [(p, 0.22), (p.lerp(g, 0.45), 0.3), (g + Vector((0, 0, 0.6)), 0.42), (g + Vector((0, 0, -0.8)), 0.7)])
            for s in range(2):
                ph = rng.uniform(0, 6.28)
                wind = []
                for i in range(5):
                    t = i / 4
                    ang = ph + t * 4.0 * (1 if s else -1)
                    wind.append((p.lerp(g, t) + Vector((math.cos(ang), math.sin(ang), 0)) * (0.32 + 0.2 * t), 0.09))
                spline(roots, wind)
    # curtains of hanging aerial roots: two clusters per limb, lengths varied
    for (a, pts) in limbs:
        for _ in range(2):
            t = rng.uniform(0.3, 0.97)
            i = min(3, int(t * 4))
            c = pts[i][0].lerp(pts[i + 1][0], t * 4 - i)
            for _ in range(rng.randint(3, 5)):
                p = c + Vector((rng.uniform(-0.6, 0.6), rng.uniform(-0.6, 0.6), rng.uniform(-0.2, 0.1)))
                frac = rng.choice((0.35, 0.5, 0.65, 0.8, 0.95)) * rng.uniform(0.85, 1.05)
                length = (p.z + 0.4) * min(frac, 0.97)
                sway = Vector((rng.uniform(-0.35, 0.35), rng.uniform(-0.35, 0.35), 0))
                r = rng.uniform(0.06, 0.12)
                spline(roots, [(p, r), (p + sway * 0.5 - Vector((0, 0, length * 0.55)), r * 0.85),
                               (p + sway - Vector((0, 0, length)), r * 0.55)])

    # crown: structure clumps on a broad low dome, small detail clumps breaking the outline
    Rx, Rz = 20.0, 8.0
    centre = Vector((math.cos(heavy), math.sin(heavy), 0)) * 2.0 + Vector((0, 0, FORK + 11.0))
    items = []
    count = 32
    for i in range(count):
        t = (i + 0.5) / count
        zc = max(-0.3, 1.0 - t * 1.3)
        rxy = math.sqrt(max(0.0, 1.0 - zc * zc))
        phi = i * 2.39996 + rng.uniform(-0.3, 0.3)
        asym = 1.0 + 0.15 * math.cos(phi - heavy) + 0.08 * math.sin(3 * phi + seed)
        pos = centre + Vector((rxy * math.cos(phi) * Rx * 0.8 * asym, rxy * math.sin(phi) * Rx * 0.8 * asym, zc * Rz * 0.75))
        pos += Vector((rng.uniform(-0.8, 0.8), rng.uniform(-0.8, 0.8), rng.uniform(-0.5, 0.5)))
        items.append((pos, rng.uniform(4.8, 5.8) * (1.0 if zc > 0.0 else 0.88), zc, 0.68))
    for (a, pts) in limbs:
        items.append((pts[-1][0] + Vector((0, 0, 1.4)), rng.uniform(3.8, 4.5), 0.05, 0.7))
    for j in range(4):
        items.append((centre + Vector((rng.uniform(-5, 5), rng.uniform(-5, 5), 2.5 + rng.uniform(0, 1.5))), 6.5, 0.6, 0.66))
    detail = 44
    for i in range(detail):
        t = (i + 0.5) / detail
        zc = max(-0.2, 1.0 - t * 1.2)
        rxy = math.sqrt(max(0.0, 1.0 - zc * zc))
        phi = i * 2.39996 + 1.1 + rng.uniform(-0.4, 0.4)
        asym = 1.0 + 0.15 * math.cos(phi - heavy) + 0.08 * math.sin(3 * phi + seed)
        k = rng.uniform(1.02, 1.16)
        pos = centre + Vector((rxy * math.cos(phi) * Rx * 0.8 * asym * k, rxy * math.sin(phi) * Rx * 0.8 * asym * k,
                               zc * Rz * 0.75 * k + 2.2 * max(zc, 0)))
        items.append((pos, rng.uniform(2.2, 3.0), zc, 0.8))
    high, low = [], []
    for i, (p, r, zc, sz) in enumerate(items):
        it = (p, r, rng.uniform(1.0, 1.12), sz * rng.uniform(0.92, 1.08), rng.uniform(0, 6.28), seed * 0.01 + i)
        (high if zc > 0.15 else low).append(it)

    return [finish(curve_mesh(wood, name + "_Wood", bark), 50, offset),
            finish(curve_mesh(roots, name + "_Roots", rootm), 50, offset),
            finish(clump_mesh(name + "_FoliageLow", low, fol_low), None, offset),
            finish(clump_mesh(name + "_FoliageHigh", high, fol_high), None, offset),
            marker(name + "_Origin", offset)]


# ---------------------------------------------------------------------------- ketapang

def ketapang(name, seed, offset):
    """Tropical almond (ketapang): a straight trunk with whorls of near-horizontal branches,
    flat plates of foliage in tiers (pagoda shape) and a few clusters of red ageing leaves."""
    rng = random.Random(seed)
    bark = material(name + "_Bark", (0.12, 0.10, 0.08))
    fol_low = material(name + "_FolLow", (0.03, 0.085, 0.022))
    fol_high = material(name + "_FolHigh", (0.07, 0.16, 0.035))
    fol_red = material(name + "_FolAccent", (0.24, 0.045, 0.018))
    TOP = 24.0
    wood = new_curve(name + "_Trunk", 1)
    bend = Vector((rng.uniform(-0.6, 0.6), rng.uniform(-0.6, 0.6), 0))
    trunk = [(bend * (z / TOP) ** 2 + Vector((0, 0, z)), r) for z, r in ((-1.0, 1.15), (1.0, 0.95), (8.0, 0.8), (16.0, 0.6), (TOP, 0.3))]
    spline(wood, trunk)
    for k in range(5):  # root flare
        a = k * 2 * math.pi / 5 + rng.uniform(-0.3, 0.3)
        out = Vector((math.cos(a), math.sin(a), 0))
        spline(wood, [(out * 0.4 + Vector((0, 0, 1.6)), 0.45), (out * 1.6 + Vector((0, 0, 0.3)), 0.35), (out * 2.6 + Vector((0, 0, -0.5)), 0.2)])
    tiers = [(6.5, 5, 11.5), (10.5, 5, 10.5), (14.0, 5, 9.0), (17.5, 4, 7.0), (20.5, 3, 5.0), (23.0, 2, 3.0)]
    plates = []
    phase = rng.uniform(0, 6.28)
    for ti, (z, n, length) in enumerate(tiers):
        phase += 0.6
        for k in range(n):
            a = phase + k * 2 * math.pi / n + rng.uniform(-0.25, 0.25)
            base = bend * (z / TOP) ** 2 + Vector((0, 0, z))
            d = Vector((math.cos(a), math.sin(a), rng.uniform(0.05, 0.16)))
            L = length * rng.uniform(0.85, 1.1)
            pts = grow(rng, base, d, L, 0.34 - 0.04 * ti, 0.1, 4, up=0.04, wob=0.05)
            spline(wood, pts)
            # plates of leaves along the outer half of the branch, the largest at the tip
            for f, rr in ((0.55, 0.75), (1.0, 1.0)):
                i = min(3, int(f * 3))
                p = pts[i][0].lerp(pts[min(3, i + 1)][0], f * 3 - i)
                r = (2.4 + 0.17 * L) * rr * rng.uniform(0.9, 1.1)
                plates.append((p + Vector((0, 0, 0.5)), r, ti))
    plates.append((bend + Vector((0, 0, TOP + 0.8)), 2.6, len(tiers)))
    low, high, red = [], [], []
    for i, (p, r, ti) in enumerate(plates):
        it = (p, r, rng.uniform(1.05, 1.2), rng.uniform(0.44, 0.54), rng.uniform(0, 6.28), seed * 0.01 + i)
        roll = rng.random()
        if roll < 0.08:
            red.append(it)
        elif ti >= 2 or roll > 0.72:
            high.append(it)
        else:
            low.append(it)
    return [finish(curve_mesh(wood, name + "_Wood", bark), 50, offset),
            finish(clump_mesh(name + "_FoliageLow", low, fol_low), None, offset),
            finish(clump_mesh(name + "_FoliageHigh", high, fol_high), None, offset),
            finish(clump_mesh(name + "_FoliageAccent", red, fol_red), None, offset),
            marker(name + "_Origin", offset)]


# ---------------------------------------------------------------------------- giant buttressed tree

def buttress(name, rng, lean, r0, n, reach_r, height_r, thick, mat):
    """Thin plank buttresses round the trunk base (double-sided slabs)."""
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    for k in range(n):
        a = k * 2 * math.pi / n + rng.uniform(-0.35, 0.35)
        u = Vector((math.cos(a), math.sin(a), 0))
        v = Vector((-math.sin(a), math.cos(a), 0))
        reach, height = rng.uniform(*reach_r), rng.uniform(*height_r)
        rin = 0.35 * r0
        prof = [(rin + (reach - rin) * s, height * (1 - s) ** 2.0 - 0.7 * s, thick * (1 - s) + 0.2 * thick * s)
                for s in [i / 6 for i in range(7)]] + [(rin, -0.7, thick)]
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


def tualang(name, seed, offset):
    """Landmark giant (tualang-like): very tall, straight pale trunk on wide plank buttresses,
    a few heavy limbs carrying separate cloud-like sub-crowns."""
    rng = random.Random(seed)
    bark = material(name + "_Bark", (0.21, 0.19, 0.16), 0.7)
    fol_low = material(name + "_FolLow", (0.03, 0.08, 0.03))
    fol_high = material(name + "_FolHigh", (0.065, 0.14, 0.04))
    FORK = 42.0
    lx = Vector((rng.uniform(-1, 1), rng.uniform(-1, 1), 0)).normalized() * 1.2

    def lean(z):
        t = max(0.0, min(1.0, z / FORK))
        return lx * math.sin(t * 1.6)

    wood = new_curve(name + "_Trunk", 2)
    spline(wood, [(lean(z) + Vector((0, 0, z)), r) for z, r in ((-1.0, 3.2), (4.0, 2.6), (16.0, 2.2), (30.0, 1.9), (FORK + 1.0, 1.6))])
    fork = lean(FORK) + Vector((0, 0, FORK))
    subs = []
    n = 5
    for k in range(n):
        a = k * 2 * math.pi / n + rng.uniform(-0.35, 0.35)
        d = Vector((math.cos(a), math.sin(a), rng.uniform(0.55, 0.85)))
        L = rng.uniform(14.0, 19.0)
        pts = grow(rng, fork - Vector((0, 0, rng.uniform(0, 2.5))), d, L, 1.05, 0.35, 5, up=-0.05, wob=0.08)
        spline(wood, pts)
        tip = pts[-1][0]
        for j in range(2):
            b = a + (j - 0.5) * 1.1 + rng.uniform(-0.2, 0.2)
            spline(wood, grow(rng, pts[3][0], Vector((math.cos(b), math.sin(b), 0.5)), rng.uniform(4.0, 6.0), 0.35, 0.12, 3, wob=0.08))
        subs.append(tip)
    subs.append(fork + Vector((0, 0, 14.0)))
    items = []
    for si, c in enumerate(subs):
        count = 8 if si < n else 7
        for i in range(count):
            t = (i + 0.5) / count
            zc = max(-0.25, 1.0 - t * 1.3)
            rxy = math.sqrt(max(0.0, 1.0 - zc * zc))
            phi = i * 2.39996 + si
            R = rng.uniform(7.0, 8.5)
            pos = c + Vector((rxy * math.cos(phi) * R, rxy * math.sin(phi) * R, zc * 3.0 + 1.2))
            items.append((pos, rng.uniform(4.0, 5.0), zc))
        items.append((c + Vector((0, 0, 2.5)), 5.2, 0.6))
    high, low = [], []
    for i, (p, r, zc) in enumerate(items):
        it = (p, r, rng.uniform(1.0, 1.12), rng.uniform(0.66, 0.78), rng.uniform(0, 6.28), seed * 0.01 + i)
        (high if zc > 0.2 else low).append(it)
    parts = [curve_mesh(wood, name + "_Trunk", bark),
             buttress(name + "_Butt", rng, lean, 2.9, 6, (7.5, 10.0), (11.0, 15.0), 1.1, bark)]
    return [finish(join(parts, name + "_Wood"), 50, offset),
            finish(clump_mesh(name + "_FoliageLow", low, fol_low), None, offset),
            finish(clump_mesh(name + "_FoliageHigh", high, fol_high), None, offset),
            marker(name + "_Origin", offset)]


# ---------------------------------------------------------------------------- rocks, stump, log

def _mesh_object(name, bm, mat, smooth=True):
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = smooth
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob


def _moss_from(bm_src, name, mat, rng, up=0.72, lift=0.05, seed=0.0, keep=0.12):
    """Moss: one continuous skin over the upward-facing part of the rock (shared vertices,
    large low-frequency patches), lifted slightly off the surface."""
    bm = bmesh.new()
    s1 = Vector((seed, seed * 0.7, seed * 1.3))
    vmap = {}
    for f in bm_src.faces:
        c = f.calc_center_median()
        if f.normal.z > up and noise.noise(c * 0.18 + s1) > keep:
            vs = []
            for v in f.verts:
                nv = vmap.get(v.index)
                if nv is None:
                    nv = bm.verts.new(v.co + v.normal * lift)
                    vmap[v.index] = nv
                vs.append(nv)
            bm.faces.new(vs)
    return _mesh_object(name, bm, mat)


def boulder(name, seed, offset, radius, subdiv, squash=(0.75, 0.9)):
    """Natural boulder with a few flat fracture faces, a flattened base and moss on top.
    Movable by players later (catalog BIO-065)."""
    rng = random.Random(seed)
    rock = material(name + "_RockMat", (0.095, 0.09, 0.08), 0.9)
    moss = material(name + "_MossMat", (0.05, 0.12, 0.03), 0.95)
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=subdiv, radius=1.0)
    bm.verts.index_update()
    sx, sy, sz = rng.uniform(1.0, 1.3), rng.uniform(0.8, 1.05), rng.uniform(*squash)
    planes = []
    for _ in range(12):  # fracture faces: makes the rock angular instead of a smooth dome
        a, e = rng.uniform(0, 6.28), rng.uniform(-0.3, 1.1)
        planes.append((Vector((math.cos(a) * math.cos(e), math.sin(a) * math.cos(e), math.sin(e))), rng.uniform(0.5, 0.75)))
    s1 = Vector((seed * 0.37, seed * 0.11, seed * 0.53))
    for v in bm.verts:
        p = v.co.copy()
        for n, d in planes:
            k = p.dot(n)
            if k > d:
                p -= n * (k - d)
        p += p.normalized() * (0.11 * noise.noise(p * 1.4 + s1) + 0.04 * noise.noise(p * 4.2 - s1))
        p = Vector((p.x * sx, p.y * sy, p.z * sz))
        if p.z < -0.35 * sz:
            p.z = -0.35 * sz + (p.z + 0.35 * sz) * 0.4
        v.co = p * radius
    bmesh.ops.translate(bm, verts=bm.verts, vec=(0, 0, 0.12 * radius * sz))  # lower third sits in the ground
    bm.normal_update()
    moss_ob = _moss_from(bm, name + "_Moss", moss, rng, lift=0.03 * radius, seed=seed * 0.1)
    rock_ob = _mesh_object(name + "_Rock", bm, rock)
    return [finish(rock_ob, None, offset), finish(moss_ob, None, offset), marker(name + "_Origin", offset)]


def _bark_ring_tube(bm, path, radii, segs, seed, rough=0.08):
    """Tube along a polyline with bark-like radius noise. Returns the vertex rings."""
    rings = []
    s1 = Vector((seed, seed * 0.3, seed * 0.7))
    for i, (p, r) in enumerate(zip(path, radii)):
        t = (path[min(i + 1, len(path) - 1)] - path[max(i - 1, 0)]).normalized()
        a = t.orthogonal().normalized()
        b = t.cross(a)
        ring = []
        for k in range(segs):
            ang = k * 2 * math.pi / segs
            d = a * math.cos(ang) + b * math.sin(ang)
            rr = r * (1.0 + rough * noise.noise(Vector((ang * 1.7, i * 0.6, 0)) + s1))
            ring.append(bm.verts.new(p + d * rr))
        rings.append(ring)
    for i in range(len(rings) - 1):
        for k in range(segs):
            j = (k + 1) % segs
            bm.faces.new((rings[i][k], rings[i][j], rings[i + 1][j], rings[i + 1][k]))
    return rings


def stump(name, seed, offset, radius=1.5):
    """Tree stump left after felling: rough bark, a slanted pale cut face and a root flare."""
    rng = random.Random(seed)
    bark = material(name + "_Bark", (0.11, 0.09, 0.07))
    cutm = material(name + "_CutMat", (0.42, 0.30, 0.17), 0.8)
    bm = bmesh.new()
    tilt = Vector((rng.uniform(-1, 1), rng.uniform(-1, 1), 0)).normalized() * 0.18
    hs = [-0.6, 0.2, 1.0, 1.6]
    rs = [radius * 1.25, radius * 1.08, radius * 1.0, radius * 0.98]
    rings = _bark_ring_tube(bm, [Vector((0, 0, h)) for h in hs], rs, 16, seed, 0.1)
    top = rings[-1]
    for v in top:  # slanted cut
        v.co.z += v.co.xy.dot(tilt.xy)
    top_co = [v.co.copy() for v in top]
    wood = _mesh_object(name + "_WoodTube", bm, bark)
    bmc = bmesh.new()
    cv = [bmc.verts.new(c + Vector((0, 0, 0.02))) for c in top_co]
    bmc.faces.new(cv)
    bmesh.ops.triangulate(bmc, faces=bmc.faces)
    cut = _mesh_object(name + "_Cut", bmc, cutm, smooth=False)
    roots = new_curve(name + "_Roots", 1)
    for k in range(5):
        a = k * 2 * math.pi / 5 + rng.uniform(-0.3, 0.3)
        out = Vector((math.cos(a), math.sin(a), 0))
        spline(roots, [(out * radius * 0.6 + Vector((0, 0, 0.6)), radius * 0.4), (out * radius * 1.5 + Vector((0, 0, 0.0)), radius * 0.3),
                       (out * radius * 2.3 + Vector((0, 0, -0.45)), radius * 0.16)])
    wood_all = join([wood, curve_mesh(roots, name + "_RootMesh", bark)], name + "_Wood")
    return [finish(wood_all, 50, offset), finish(cut, None, offset), marker(name + "_Origin", offset)]


def fallen_log(name, seed, offset, length=20.0, radius=1.3):
    """Fallen trunk lying on the ground: slight bend, broken branch stubs, cut ends, moss on top."""
    rng = random.Random(seed)
    bark = material(name + "_Bark", (0.11, 0.09, 0.07))
    cutm = material(name + "_CutMat", (0.40, 0.29, 0.17), 0.8)
    moss = material(name + "_MossMat", (0.05, 0.12, 0.03), 0.95)
    n = 9
    path, radii = [], []
    for i in range(n):
        t = i / (n - 1)
        r = radius * (1.0 - 0.3 * t)
        path.append(Vector((-length / 2 + length * t, 0.8 * math.sin(t * 2.6 + seed), r * 0.78)))
        radii.append(r)
    bm = bmesh.new()
    rings = _bark_ring_tube(bm, path, radii, 14, seed, 0.07)
    ends = [[v.co.copy() for v in rings[0]], [v.co.copy() for v in rings[-1]]]
    wood = _mesh_object(name + "_Tube", bm, bark)
    bmc = bmesh.new()
    for ring in ends:
        bmc.faces.new([bmc.verts.new(c) for c in ring])
    bmesh.ops.recalc_face_normals(bmc, faces=bmc.faces)
    bmesh.ops.triangulate(bmc, faces=bmc.faces)
    cut = _mesh_object(name + "_Cut", bmc, cutm, smooth=False)
    stubs = new_curve(name + "_Stubs", 1)
    for k in range(3):
        i = rng.randint(2, n - 3)
        p = path[i]
        d = Vector((rng.uniform(-0.3, 0.3), rng.choice((-1, 1)) * rng.uniform(0.5, 1.0), rng.uniform(0.3, 1.0))).normalized()
        spline(stubs, [(p, radii[i] * 0.32), (p + d * (radii[i] + 1.2), radii[i] * 0.22), (p + d * (radii[i] + 2.2), radii[i] * 0.14)])
    wood_all = join([wood, curve_mesh(stubs, name + "_StubMesh", bark)], name + "_Wood")
    items = []
    for k in range(5):
        i = rng.uniform(0.5, n - 1.5)
        j = int(i)
        p = path[j].lerp(path[j + 1], i - j)
        r = radii[j]
        items.append((p + Vector((rng.uniform(-0.3, 0.3), rng.uniform(-0.25, 0.25), r * 0.88)), rng.uniform(0.8, 1.2), 1.4, 0.16, rng.uniform(0, 6.28), seed + k))
    moss_ob = clump_mesh(name + "_Moss", items, moss)
    return [finish(wood_all, 50, offset), finish(cut, None, offset), finish(moss_ob, None, offset), marker(name + "_Origin", offset)]


# ---------------------------------------------------------------------------- waterfall curtain

def waterfall_curtain(name, seed, offset, width=24.0, height=49.0, lip=6.0, nu=14, nv=28):
    """Curved sheet of falling water for the sanctuary waterfall. Origin = bottom centre of the
    fall at pool level; the lip runs back (−Y) into the upper river. Double-sided, UVs run down
    the flow (V) for a scrolling texture later. Bends back at the sides like the horseshoe cliff."""
    rng = random.Random(seed)
    water = material(name + "_WaterMat", (0.62, 0.76, 0.76), 0.1)
    # flow path in the Y-Z plane: along the lip, round the edge, then down with a slight bulge
    prof = []
    for i in range(6):
        t = i / 5
        prof.append(Vector((0, -lip + lip * t, height + 0.3)))
    for i in range(1, 5):
        a = i / 4 * math.pi / 2
        prof.append(Vector((0, 1.6 * math.sin(a), height + 0.3 - 1.6 * (1 - math.cos(a)))))
    drop = nv - len(prof) + 1
    top = prof[-1].z
    for i in range(1, drop):
        t = i / (drop - 1)
        prof.append(Vector((0, 1.6 + 1.4 * math.sin(math.pi * t) + 0.8 * t, top - (top + 0.3) * t)))
    total = [0.0]
    for i in range(1, len(prof)):
        total.append(total[-1] + (prof[i] - prof[i - 1]).length)
    bm = bmesh.new()
    s1 = Vector((seed * 0.3, seed * 0.1, 0))
    grid = []
    for j, p in enumerate(prof):
        t = j / (len(prof) - 1)
        w = width * (1.0 + 0.08 * t)  # spreads a little as it falls
        row = []
        for i in range(nu + 1):
            u = i / nu
            x = (u - 0.5) * w
            edge = 1.0 - abs(u - 0.5) * 2
            x += (0.8 * noise.noise(Vector((u * 3, t * 6, 0)) + s1)) * (1 - edge) * (t > 0.3)
            y = p.y - 0.010 * x * x + 0.22 * math.sin(x * 1.35 + 2.0 * noise.noise(Vector((u * 5, 0, 0)) + s1))
            row.append(bm.verts.new(Vector((x, y, p.z))))
        grid.append(row)
    uv_rows = []
    for j in range(len(grid) - 1):
        for i in range(nu):
            q = (grid[j][i], grid[j][i + 1], grid[j + 1][i + 1], grid[j + 1][i])
            f = bm.faces.new(q)
            uv_rows.append((f, j, i))
    back = [bm.faces.new(tuple(bm.verts.new(v.co) for v in reversed(f.verts))) for f, _, _ in uv_rows]
    uvl = bm.loops.layers.uv.new("UVMap")
    for f, j, i in uv_rows:
        for loop, (di, dj) in zip(f.loops, ((0, 0), (1, 0), (1, 1), (0, 1))):
            loop[uvl].uv = ((i + di) / nu, total[j + dj] / total[-1])
    for f in back:
        for loop in f.loops:
            loop[uvl].uv = (0.5, 0.5)
    bmesh.ops.triangulate(bm, faces=bm.faces)
    ob = _mesh_object(name + "_Water", bm, water)
    ob.data.transform(Matrix.Translation(offset))
    return [ob, marker(name + "_Origin", offset)]


# ---------------------------------------------------------------------------- render helpers

def render_setup(target, cam_loc, lens=35, size=(1280, 800), ground_rgb=(0.10, 0.16, 0.05), figure_at=None):
    """Simple daylight scene for review renders: ground, sun, sky, camera, 5-stud figure."""
    scn = bpy.context.scene
    for o in list(bpy.data.objects):
        if o.name.startswith("REN_"):
            bpy.data.objects.remove(o, do_unlink=True)
    me = bpy.data.meshes.new("REN_Ground")
    bm = bmesh.new()
    bmesh.ops.create_grid(bm, x_segments=1, y_segments=1, size=400)
    bm.to_mesh(me)
    bm.free()
    g = bpy.data.objects.new("REN_Ground", me)
    scn.collection.objects.link(g)
    g.location = (target.x, target.y, 0)
    me.materials.append(material("REN_GroundMat", ground_rgb, 0.95))
    sun_d = bpy.data.lights.new("REN_Sun", "SUN")
    sun_d.energy = 4.0
    sun_d.angle = math.radians(3)
    sun = bpy.data.objects.new("REN_Sun", sun_d)
    scn.collection.objects.link(sun)
    sun.rotation_euler = (math.radians(50), 0, math.radians(35))
    w = scn.world or bpy.data.worlds.new("World")
    scn.world = w
    w.use_nodes = True
    bg = w.node_tree.nodes.get("Background")
    bg.inputs["Color"].default_value = (0.42, 0.58, 0.82, 1)
    bg.inputs["Strength"].default_value = 0.9
    cam_d = bpy.data.cameras.new("REN_Cam")
    cam_d.lens = lens
    cam_d.clip_end = 2000
    cam = bpy.data.objects.new("REN_Cam", cam_d)
    scn.collection.objects.link(cam)
    cam.location = cam_loc
    d = target - Vector(cam_loc)
    cam.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()
    scn.camera = cam
    if figure_at is not None:
        fm = bpy.data.meshes.new("REN_Figure")
        bm = bmesh.new()
        bmesh.ops.create_cone(bm, cap_ends=True, segments=12, radius1=0.9, radius2=0.9, depth=3.6)
        bmesh.ops.translate(bm, verts=bm.verts, vec=(0, 0, 1.8))
        h = bmesh.ops.create_uvsphere(bm, u_segments=12, v_segments=8, radius=0.75)
        bmesh.ops.translate(bm, verts=h["verts"], vec=(0, 0, 4.25))
        bm.to_mesh(fm)
        bm.free()
        f = bpy.data.objects.new("REN_Figure", fm)
        scn.collection.objects.link(f)
        f.location = figure_at
        fm.materials.append(material("REN_FigureMat", (0.6, 0.35, 0.12), 0.6))
    scn.render.resolution_x, scn.render.resolution_y = size
    scn.render.resolution_percentage = 100
    scn.render.film_transparent = False
    scn.eevee.taa_render_samples = 16  # review renders: fast enough on the test PC
    return cam


def render_to(path):
    scn = bpy.context.scene
    scn.render.filepath = path
    scn.render.image_settings.file_format = "PNG"
    bpy.ops.render.render(write_still=True)
    return path


# ---------------------------------------------------------------------------- build and export

PLAN = [  # (variant, builder, x offset); seeds are fixed
    ("BeringinA", lambda o: beringin("BeringinA", 701, o), 0),
    ("KetapangA", lambda o: ketapang("KetapangA", 711, o), 60),
    ("TualangA", lambda o: tualang("TualangA", 721, o), 120),
    ("BoulderS", lambda o: boulder("BoulderS", 731, o, 1.6, 3, squash=(0.8, 0.95)), 172),
    ("BoulderM", lambda o: boulder("BoulderM", 732, o, 3.2, 4), 182),
    ("BoulderL", lambda o: boulder("BoulderL", 733, o, 5.5, 4, squash=(0.7, 0.85)), 197),
    ("StumpA", lambda o: stump("StumpA", 741, o), 212),
    ("FallenLogA", lambda o: fallen_log("FallenLogA", 742, o), 232),
    ("WaterfallCurtain", lambda o: waterfall_curtain("WaterfallCurtain", 751, o), 320),
]


def build_all():
    """Clears the scene, builds every asset and returns triangle counts per mesh."""
    clear_scene()
    counts = {}
    for name, fn, x in PLAN:
        obs = fn(Vector((x, 0, 0)))
        counts[name] = {o.name.split("_", 1)[1]: tri_count(o) for o in obs if not o.name.endswith("_Origin")}
    return counts


def export_glb(path):
    """Exports every asset object (not the REN_/BG_ review-render helpers) to one GLB.
    Exporting writes a local file only; uploading to Roblox needs the PO's approval."""
    bpy.ops.object.select_all(action="DESELECT")
    for o in bpy.data.objects:
        if not o.name.startswith(("REN_", "BG_")) and o.type == "MESH":
            o.select_set(True)
    bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True, export_apply=True)
    return path
