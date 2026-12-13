# WRP Import Pack 01 - third-party nature assets collected by the PO (Sketchfab GLB files).
# Step 1 (this file): import every GLB, shrink textures to 1024 px in memory, scale each asset
# to a real-world size in studs, put its pivot at the base centre and lay everything out
# in rows for review. Decimation (Roblox triangle budgets) and export come in step 2.
#
# Scale: 1 m = 2.85 studs (a 5-stud avatar ~ 1.75 m). PROPOSED convention.
# Licences are read from the GLB metadata (Sketchfab stores title, author, licence, source).
# CC-BY-NC assets and assets with an unknown licence are tagged PLACEHOLDER: they may be used
# in the private prototype only and must be replaced before any release.
import bpy, os, json, math, time
from mathutils import Vector, Matrix

SRC = r"C:\Users\User\Documents\WildlifeRescuePark\assets\sumber\3d assets"
LOG = r"C:\Users\User\Documents\WildlifeRescuePark\assets\nature_pack_01\import_log.json"
M2S = 2.85          # studs per metre
MAX_TEX = 1024      # Roblox SurfaceAppearance maximum

# file -> (short name, row, measure, metres)
#   measure "h" = height of the reference object, "l" = its longest horizontal side
#   for packs the reference object is the largest single object in the file
ASSETS = {
    "mossy_rock.glb":                                       ("RockMossy", "rock", "l", 2.0),
    "free_rock_assets_pack.glb":                            ("RockPack", "rock", "l", 2.6),
    "a_moss-covered_rock_or_mossy_boulder_3d_model.glb":    ("RockMossBoulder", "rock", "l", 2.6),
    "flat_rock_agisoft_photoscan.glb":                      ("RockFlat", "rock", "l", 2.4),
    "rock_01.glb":                                          ("Rock01", "rock", "l", 2.4),
    "fallen_tree.glb":                                      ("LogFallen", "wood", "l", 9.0),
    "mossy_old_tree_log.glb":                               ("LogMossy", "wood", "l", 4.5),
    "tree_stump.glb":                                       ("Stump", "wood", "h", 0.9),
    "tree_stump_in_a_german_forest.glb":                    ("StumpForest", "wood", "h", 1.0),
    "a_tree_roots.glb":                                     ("Roots", "wood", "l", 4.0),
    "alocasia_macrorrhizos.glb":                            ("Alocasia", "plant", "h", 2.0),
    "taro.glb":                                             ("Taro", "plant", "h", 1.3),
    "taro_small.glb":                                       ("TaroSmall", "plant", "h", 0.6),
    "3d_fern_-_01.glb":                                     ("Fern01", "plant", "h", 1.0),
    "realistic_beech_fern_plant__games__film.glb":          ("FernBeech", "plant", "h", 0.6),
    "monstera_plant_stylized_bush_low_poly_game_ready.glb": ("MonsteraBush", "plant", "h", 1.0),
    "monstera_tree.glb":                                    ("MonsteraTree", "plant", "h", 2.5),
    "plant_lowpoly.glb":                                    ("PlantLow", "plant", "h", 1.0),
    "tropical_plant_2.glb":                                 ("TropicalPlant2", "plant", "h", 0.9),
    "real_bush.glb":                                        ("BushReal", "plant", "h", 1.4),
    "low_poly_shrub.glb":                                   ("ShrubLow", "plant", "h", 1.2),
    "shrub_pack.glb":                                       ("ShrubPack", "plant", "h", 1.2),
    "tropical_palm_tree.glb":                               ("PalmTropical", "tree", "h", 10.0),
    "realistic_palm_tree_free.glb":                         ("PalmReal", "tree", "h", 12.0),
    "free_bamboo_set.glb":                                  ("BambooSet", "tree", "h", 10.0),
    "bamboo_asset_pack.glb":                                ("BambooPack", "tree", "h", 12.0),
    "bamboo_tree.glb":                                      ("BambooTree", "tree", "h", 12.0),
    "tree_low_poly_lowpoly.glb":                            ("TreeLow", "tree", "h", 7.0),
    "pohutukawa_tree_4.glb":                                ("Pohutukawa", "tree", "h", 12.0),
    r"big-banyan-tree-3d-model-free\source\azx2.glb":       ("BanyanBig", "tree", "h", 20.0),
}
ROW_Y = {"rock": 60.0, "wood": 100.0, "plant": 140.0, "tree": 200.0}  # behind the nature pack row (y = 0)


def glb_meta(path):
    """title/author/licence/source from the GLB JSON chunk (Sketchfab writes them in asset.extras)."""
    import struct
    with open(path, "rb") as f:
        f.read(12)
        clen, _ = struct.unpack("<II", f.read(8))
        js = json.loads(f.read(clen))
    ex = js.get("asset", {}).get("extras", {})
    return {k: ex.get(k) for k in ("title", "author", "license", "source")}


def licence_tag(lic):
    if not lic:
        return "PLACEHOLDER-UNKNOWN"
    if "NC" in lic.upper().replace("-", "") or "by-nc" in lic.lower():
        return "PLACEHOLDER-NC"
    if lic.upper().startswith("CC-BY"):
        return "CC-BY"
    if "STANDARD" in lic.upper():
        return "STANDARD"
    return "CHECK"


def import_one(fname):
    name, row, measure, metres = ASSETS[fname]
    path = os.path.join(SRC, fname)
    before_obj = set(bpy.data.objects)
    before_img = set(bpy.data.images)
    bpy.ops.import_scene.gltf(filepath=path)
    new = [o for o in bpy.data.objects if o not in before_obj]
    # textures: never larger than 1024 px (Roblox limit); also keeps memory and .blend size down
    for img in set(bpy.data.images) - before_img:
        w, h = img.size
        if max(w, h) > MAX_TEX:
            k = MAX_TEX / max(w, h)
            img.scale(max(1, int(w * k)), max(1, int(h * k)))
    coll = bpy.data.collections.new("PK_" + name)
    bpy.context.scene.collection.children.link(coll)
    for o in new:
        for c in list(o.users_collection):
            c.objects.unlink(o)
        coll.objects.link(o)
    bpy.context.view_layer.update()
    meshes = [o for o in new if o.type == "MESH"]

    def bbox(objs):
        pts = [o.matrix_world @ Vector(c) for o in objs for c in o.bound_box]
        lo = Vector((min(p.x for p in pts), min(p.y for p in pts), min(p.z for p in pts)))
        hi = Vector((max(p.x for p in pts), max(p.y for p in pts), max(p.z for p in pts)))
        return lo, hi

    lo, hi = bbox(meshes)
    # reference object: the largest single mesh object (packs hold several rocks or plants)
    ref = max(meshes, key=lambda o: (lambda a, b: (b - a).length)(*bbox([o])))
    rlo, rhi = bbox([ref])
    size = (rhi.z - rlo.z) if measure == "h" else max(rhi.x - rlo.x, rhi.y - rlo.y)
    k = metres * M2S / max(size, 1e-6)
    root = bpy.data.objects.new("PK_" + name + "_Root", None)
    coll.objects.link(root)
    root.location = Vector(((lo.x + hi.x) / 2, (lo.y + hi.y) / 2, lo.z))
    bpy.context.view_layer.update()
    tops = [o for o in new if o.parent is None]
    for o in tops:
        mw = o.matrix_world.copy()
        o.parent = root
        o.matrix_parent_inverse = root.matrix_world.inverted()
        o.matrix_world = mw
    root.scale = (k, k, k)
    tris = sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for o in meshes)
    meta = glb_meta(path)
    meta.update({"name": name, "row": row, "file": fname, "scale": round(k, 5), "tris": tris,
                 "objects": len(meshes), "tag": licence_tag(meta.get("license")),
                 "size_studs": [round((hi.x - lo.x) * k, 1), round((hi.y - lo.y) * k, 1), round((hi.z - lo.z) * k, 1)]})
    for key in ("name", "tag", "license", "author", "source"):
        root[key] = str(meta.get(key))
    return root, meta


def layout(results):
    """Rows by kind, left to right, with gaps proportional to size."""
    xs = {r: 0.0 for r in ROW_Y}
    for root, meta in results:
        w = meta["size_studs"][0]
        root.location = Vector((xs[meta["row"]] + w / 2, ROW_Y[meta["row"]], 0))
        xs[meta["row"]] += w + 6.0


def run_all(log_path=LOG, files=None):
    """Imports the given files (default: all) one per timer tick and writes progress to LOG.
    Import in small batches on PCs with little RAM: 30 assets at once filled the pagefile."""
    queue = list(files) if files else list(ASSETS.keys())
    results, state = [], {"done": [], "errors": {}, "started": time.time()}

    def tick():
        if not queue:
            layout(results)
            state["finished"] = time.time()
            state["meta"] = [m for _, m in results]
            json.dump(state, open(log_path, "w"), indent=1)
            return None
        fname = queue.pop(0)
        try:
            results.append(import_one(fname))
            state["done"].append(fname)
        except Exception as e:
            state["errors"][fname] = str(e)[:200]
        json.dump(state, open(log_path, "w"), indent=1, default=str)
        return 0.2

    bpy.app.timers.register(tick, first_interval=0.2)


def render_rows(out_dir, rows=("rock", "wood", "plant", "tree"), log_path=LOG):
    """Review renders, one image per row; the other rows and the nature pack are hidden.
    Uses the review scene from wrp_nature_pack_01 (sys.modules["wrpnp"]) and a 5-stud figure."""
    import sys
    W = sys.modules["wrpnp"]
    meta = json.load(open(log_path))["meta"]
    queue = list(rows)

    def figure(name, loc):
        old = bpy.data.objects.get(name)
        if old:
            bpy.data.objects.remove(old, do_unlink=True)
        bpy.ops.mesh.primitive_cylinder_add(radius=0.9, depth=3.6, location=(loc.x, loc.y, 1.8))
        body = bpy.context.active_object
        bpy.ops.mesh.primitive_uv_sphere_add(radius=0.75, location=(loc.x, loc.y, 4.25))
        head = bpy.context.active_object
        fig = W.join([body, head], name)
        fig.data.materials.clear()
        fig.data.materials.append(W.material("REN_FigureMat", (0.6, 0.35, 0.12), 0.6))
        return fig

    def tick():
        if not queue:
            return None
        row = queue.pop(0)
        names = {m["name"] for m in meta if m["row"] == row}
        for c in bpy.context.scene.collection.children:
            if c.name.startswith("PK_"):
                c.hide_render = c.name[3:] not in names
        for o in bpy.context.scene.collection.objects:
            if not o.name.startswith(("REN_", "BG_")):
                o.hide_render = True
        roots = [bpy.data.objects["PK_" + n + "_Root"] for n in names]
        xs = [r.location.x for r in roots]
        sizes = {m["name"]: m["size_studs"] for m in meta}
        x0 = min(r.location.x - sizes[r.name[3:-5]][0] / 2 for r in roots)
        x1 = max(r.location.x + sizes[r.name[3:-5]][0] / 2 for r in roots)
        y = roots[0].location.y
        h = max(sizes[n][2] for n in names)
        span = x1 - x0
        target = Vector(((x0 + x1) / 2, y, h * 0.35))
        dist = span * 0.95 + 10
        W.render_setup(target, (target.x - span * 0.08, y - dist, h * 0.5 + dist * 0.35), lens=35, size=(1600, 900))
        figure("BG_Figure_" + row, Vector((x0 - 4, y - 4, 0)))
        bpy.context.scene.eevee.taa_render_samples = 16
        W.render_to(os.path.join(out_dir, "import_%s_v1.png" % row))
        return 0.5

    bpy.app.timers.register(tick, first_interval=0.5)


# ---------------------------------------------------------------------------- step 2: optimise and export

# Triangle targets per asset (catalog budgets: S 800, M 2500, L 6000, XL 12000). None = keep as is.
TARGETS = {
    "RockMossy": 2500, "RockPack": None, "RockMossBoulder": 2500, "RockFlat": 2500, "Rock01": 2500,  # Rock01 = one scan split in 7 chunks
    "LogFallen": 6000, "LogMossy": 2500, "Stump": 1500, "StumpForest": 2500, "Roots": 2500,  # one scan split in chunks
    "Alocasia": None, "Taro": None, "TaroSmall": None, "Fern01": 6000, "FernBeech": None,
    "MonsteraBush": None, "MonsteraTree": 6000,  # 2500 shredded the leaves
    "PlantLow": None, "TropicalPlant2": None,
    "BushReal": None, "ShrubLow": None, "ShrubPack": 5000,
    "PalmTropical": None, "PalmReal": 6000, "BambooSet": None, "BambooPack": 12000, "BambooTree": 6000,
    "TreeLow": None, "Pohutukawa": None, "BanyanBig": None,
}
EXPORT_DIR = r"C:\Users\User\Documents\WildlifeRescuePark\assets\nature_pack_01\export"


def asset_meshes(name):
    coll = bpy.data.collections["PK_" + name]
    return [o for o in coll.objects if o.type == "MESH"]


def tri_total(objs):
    return sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for o in objs)


def optimise(name, target):
    """Collapse-decimates every mesh of an asset by the same ratio so the total fits `target`.
    UVs are kept, so the original textures (and normal maps) still line up."""
    objs = asset_meshes(name)
    before = tri_total(objs)
    if not target or before <= target:
        return before, before
    ratio = max(0.002, target / before)
    dg = bpy.context.evaluated_depsgraph_get()
    for o in objs:
        if o.data.users > 1:
            o.data = o.data.copy()
        m = o.modifiers.new("WRP_Decimate", "DECIMATE")
        m.decimate_type = "COLLAPSE"
        m.ratio = ratio
        m.use_collapse_triangulate = True
    dg = bpy.context.evaluated_depsgraph_get()
    for o in objs:
        new = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
        o.modifiers.clear()
        old = o.data
        o.data = new
        if old.users == 0:
            bpy.data.meshes.remove(old)
    return before, tri_total(objs)


def export_asset(name, out_dir=EXPORT_DIR):
    """Exports one asset as GLB with its pivot (the root empty) at the origin."""
    os.makedirs(out_dir, exist_ok=True)
    root = bpy.data.objects["PK_" + name + "_Root"]
    keep = root.location.copy()
    root.location = (0, 0, 0)
    bpy.context.view_layer.update()
    bpy.ops.object.select_all(action="DESELECT")
    for o in [root] + list(root.children_recursive):
        o.select_set(True)
    path = os.path.join(out_dir, "WRP_TP_%s.glb" % name)
    bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True,
                              export_image_format="AUTO", export_apply=True)
    root.location = keep
    return path, os.path.getsize(path)


# ---------------------------------------------------------------------------- step 2a: per-asset clean-up

def drop_objects(name, pred):
    """Removes mesh objects of an asset for which pred(obj) is true (watermark planes, extra LODs)."""
    gone = []
    for o in asset_meshes(name):
        if pred(o):
            gone.append(o.name)
            bpy.data.objects.remove(o, do_unlink=True)
    return gone


def rescale_longest(name, studs):
    """Scales an asset so its longest horizontal side is `studs` (after clean-up changed its size)."""
    root = bpy.data.objects["PK_" + name + "_Root"]
    bpy.context.view_layer.update()
    pts = [o.matrix_world @ Vector(c) for o in asset_meshes(name) for c in o.bound_box]
    cur = max(max(p.x for p in pts) - min(p.x for p in pts), max(p.y for p in pts) - min(p.y for p in pts))
    root.scale = root.scale * (studs / cur)
    return studs / cur


def remove_ground(name, tol_frac=0.05, normal_min=0.7, keep_frac=0.05):
    """Removes a scanned ground patch: fits a plane to the lowest vertices, deletes near-flat faces lying
    on it, drops small leftover islands, then sets the asset back down on its pivot."""
    import bmesh
    import numpy as np
    bpy.context.view_layer.update()
    root = bpy.data.objects["PK_" + name + "_Root"]
    report = {}
    for o in asset_meshes(name):
        mw = o.matrix_world
        bm = bmesh.new()
        bm.from_mesh(o.data)
        bm.verts.ensure_lookup_table()
        W = np.array([tuple(mw @ v.co) for v in bm.verts])
        z0, z1 = W[:, 2].min(), W[:, 2].max()
        h = z1 - z0
        low = W[W[:, 2] < z0 + 0.2 * h]
        A = np.c_[low[:, 0], low[:, 1], np.ones(len(low))]
        a, b, c = np.linalg.lstsq(A, low[:, 2], rcond=None)[0]
        tol = tol_frac * h
        nm = mw.to_3x3().inverted().transposed()
        kill = []
        for f in bm.faces:
            cw = mw @ f.calc_center_median()
            nw = (nm @ f.normal).normalized()
            if abs(cw.z - (a * cw.x + b * cw.y + c)) < tol and abs(nw.z) > normal_min:
                kill.append(f)
        bmesh.ops.delete(bm, geom=kill, context="FACES")
        # keep only the big connected pieces
        seen, comps = set(), []
        for f in bm.faces:
            if f.index in seen:
                continue
            stack, comp = [f], []
            seen.add(f.index)
            while stack:
                g = stack.pop()
                comp.append(g)
                for e in g.edges:
                    for k in e.link_faces:
                        if k.index not in seen:
                            seen.add(k.index)
                            stack.append(k)
            comps.append(comp)
        bm.faces.index_update()
        big = max(len(cc) for cc in comps) if comps else 0
        small = [g for cc in comps if len(cc) < keep_frac * big for g in cc]
        bmesh.ops.delete(bm, geom=small, context="FACES")
        loose = [v for v in bm.verts if not v.link_faces]
        bmesh.ops.delete(bm, geom=loose, context="VERTS")
        bm.to_mesh(o.data)
        bm.free()
        o.data.update()
        report[o.name] = {"ground_faces": len(kill), "islands_removed": len(small)}
    # set it back down: lowest remaining point on the pivot height
    bpy.context.view_layer.update()
    zmin = min((o.matrix_world @ v.co).z for o in asset_meshes(name) for v in o.data.vertices)
    for o in asset_meshes(name):
        if o.parent is not None and o.parent.name == root.name:
            pass
    dz = zmin - root.location.z
    for ch in root.children:
        ch.matrix_world = Matrix.Translation((0, 0, -dz)) @ ch.matrix_world
    report["lowered"] = round(dz, 2)
    return report


def join_chunks(name, merge_dist=0.002):
    """Sketchfab splits big scans into several objects (16-bit index limit). Decimating the chunks
    separately opens cracks along the seams, so join them into one mesh and weld the seam first."""
    import bmesh
    objs = asset_meshes(name)
    if len(objs) < 2:
        return 1
    with bpy.context.temp_override(active_object=objs[0], selected_editable_objects=objs, selected_objects=objs):
        bpy.ops.object.join()
    o = asset_meshes(name)[0]
    bm = bmesh.new()
    bm.from_mesh(o.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=merge_dist)
    bm.to_mesh(o.data)
    bm.free()
    return len(objs)


def set_down(name):
    """Moves an asset so its lowest point sits on the pivot height (after clean-up or decimation)."""
    bpy.context.view_layer.update()
    root = bpy.data.objects["PK_" + name + "_Root"]
    zmin = min((o.matrix_world @ v.co).z for o in asset_meshes(name) for v in o.data.vertices)
    dz = zmin - root.location.z
    for ch in root.children:
        ch.matrix_world = Matrix.Translation((0, 0, -dz)) @ ch.matrix_world
    return round(dz, 2)


def remove_asset(name):
    c = bpy.data.collections.get("PK_" + name)
    if not c:
        return 0
    n = len(c.objects)
    for o in list(c.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    bpy.data.collections.remove(c)
    bpy.data.orphans_purge(do_local_ids=True, do_linked_ids=True, do_recursive=True)
    return n


# ---------------------------------------------------------------------------- step 2b: foliage fixes

def _alpha_images(name):
    """Base-colour images whose alpha drives the material's opacity (leaf cards)."""
    imgs = {}
    for o in asset_meshes(name):
        for s in o.material_slots:
            mat = s.material
            if not mat or not mat.use_nodes:
                continue
            bsdf = next((n for n in mat.node_tree.nodes if n.type == "BSDF_PRINCIPLED"), None)
            if not bsdf or not bsdf.inputs["Alpha"].links:
                continue
            for l in bsdf.inputs["Base Color"].links:
                img = getattr(l.from_node, "image", None)
                if img is not None:
                    imgs[img.name] = img
    return list(imgs.values())


def bleed_alpha(name, passes=24):
    """Leaf textures often store white RGB under transparent pixels. Texture filtering and
    mipmaps then pull that white into the leaf edges (pale or white fringes, here and in
    Roblox). This grows the leaf colour outwards into the transparent area and fills the rest
    with the mean leaf colour. Alpha itself is not changed."""
    import numpy as np
    done = {}
    for img in _alpha_images(name):
        w, h = img.size
        px = np.empty(w * h * 4, dtype=np.float32)
        img.pixels.foreach_get(px)
        px = px.reshape(h, w, 4)
        rgb, a = px[..., :3].copy(), px[..., 3]
        known = a > 0.5
        if known.all() or not known.any():
            continue
        mean = rgb[known].mean(0)
        for _ in range(passes):
            acc = np.zeros_like(rgb)
            cnt = np.zeros((h, w), dtype=np.float32)
            for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                k = np.roll(known, (dy, dx), (0, 1))
                acc += np.roll(rgb, (dy, dx), (0, 1)) * k[..., None]
                cnt += k
            grow = (~known) & (cnt > 0)
            if not grow.any():
                break
            rgb[grow] = acc[grow] / cnt[grow][:, None]
            known = known | grow
        rgb[~known] = mean
        px[..., :3] = rgb
        img.pixels.foreach_set(px.ravel())
        img.update()
        done[img.name] = [round(float(v), 3) for v in mean]
    return done


def planar_reduce(name, angle_deg=4.0):
    """Planar decimation: merges nearly flat faces (broad leaves) without shredding them, which
    a hard collapse does to thin leaf geometry. Run before optimise() if still over budget."""
    objs = asset_meshes(name)
    before = tri_total(objs)
    for o in objs:
        if o.data.users > 1:
            o.data = o.data.copy()
        m = o.modifiers.new("WRP_Planar", "DECIMATE")
        m.decimate_type = "DISSOLVE"
        m.angle_limit = math.radians(angle_deg)
        m.delimit = {"UV"}
    dg = bpy.context.evaluated_depsgraph_get()
    for o in objs:
        new = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
        o.modifiers.clear()
        old = o.data
        o.data = new
        if old.users == 0:
            bpy.data.meshes.remove(old)
    # count triangles as Roblox will see them
    for o in objs:
        tri = o.modifiers.new("WRP_Tri", "TRIANGULATE")
    dg = bpy.context.evaluated_depsgraph_get()
    for o in objs:
        new = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
        o.modifiers.clear()
        old = o.data
        o.data = new
        if old.users == 0:
            bpy.data.meshes.remove(old)
    return before, tri_total(objs)


# ---------------------------------------------------------------------------- record of the 2026-12-13 run
# Steps actually used per asset, in order, on top of import_one() + optimise(name, TARGETS[name]).
# Kept here so the export can be repeated. "per-object" = a COLLAPSE decimate per mesh to the given count.
RECIPE_2026_12_13 = {
    "Rock01":      ["join_chunks", "optimise 2500", "remove_ground", "set_down"],
    "StumpForest": ["join_chunks", "optimise 2500", "set_down"],
    "Roots":       ["drop watermark plane", "join_chunks", "rescale_longest 10", "optimise 2500", "set_down"],
    "LogFallen":   ["remove_ground", "optimise 6000", "set_down"],
    "RockFlat":    ["optimise 2500", "set_down"],
    "MonsteraTree": ["planar_reduce 5 deg (little effect)", "optimise 6000"],
    "BushReal":    ["bleed_alpha"], "MonsteraBush": ["bleed_alpha"], "PlantLow": ["bleed_alpha"],
    "TropicalPlant2": ["bleed_alpha"], "ShrubLow": ["bleed_alpha"], "ShrubPack": ["bleed_alpha", "optimise 5000"],
    "Fern01":      ["bleed_alpha", "optimise 6000"],
    "PalmReal":    ["per-object: trunk 1000, Leaf_2 3000", "bleed_alpha", "rescale_longest 27 (x0.6, trunk was too thick)"],
    "TreeLow":     ["bleed_alpha"],
    "BambooTree":  ["drop Mf_Grass tuft", "per-object: trunk 3000, leaves 4300 + 4700"],
    "BambooSet":   ["bleed_alpha"],
    "BambooPack":  ["per-object: fences 2000 each, short fences 1200 each, culms 3000 / 3500", "bleed_alpha"],
    "BanyanBig":   ["not processed: unknown licence"],
    "Pohutukawa":  ["not used: sky artefacts in the scan"],
}
