# WRP Orangutan 01 - adult (model A) and baby (model C) for the growth and breeding loop.
# Status: PROPOSED prototype work. Nothing here is uploaded to Roblox.
#
# Sources (all CC-BY-4.0, credited in docs/asset-credits/THIRD_PARTY_ASSETS.md):
#   A  "orangutan" by boy the insane         - adult flanged male, already rigged (28 bones), 13,714 tris
#   C  "Orangutan" by Betopratama             - stylised baby, T-pose, no rig, 18,910 tris
#   B  "Orangutan animal 3d model free"       - 1.97 M tris, not used (too heavy to convert and rig)
#
# PO decisions 2026-12-14: animals grow (C is the young stage, A the adult) and breed; C is used as
# the baby after its texture is repainted; nothing is bought.
#
# Steps used on 2026-12-14 (Blender 5.3, scene "WRP_Orangutan"):
#   1. rename_adult_bones(): A's glTF bone names (Hips_25_8 ...) -> clean names (Hips ...). Vertex
#      groups follow the rename. Both animals then share one bone naming.
#   2. Baby texture: orangutan_texture_tools.py (OpenCV, run outside Blender) repaints C's texture:
#      doll-pink skin -> dusky grey-brown, cartoon eye whites -> dark brown, white muzzle -> pale
#      pink (real infants have pale skin round the mouth and eyes), drawn smile and catchlights
#      removed by inpainting.
#   3. build_baby_rig(): armature with the same 28 bone names and hierarchy as A, placed from the
#      baby mesh's own height and arm span; split vertices welded first (the mesh had 13,236 verts,
#      9,457 after welding, one connected island) so the skin does not crack when posed; automatic
#      weights; Root, RootOffset and Jaw do not deform (the baby has no separate mouth).
#   4. Adult coat: fur hue +3 deg, saturation x0.9, value x0.8 (adult males are darker and browner);
#      baby fur value x1.1.
#
# Known limits: C's rest pose is a T-pose and A's is on all fours, so animations made for A need
# retargeting before they play on C. A's flanges are part of its head mesh: a baby cannot be made
# from A by script (two attempts, see the report).
import bpy, bmesh
from mathutils import Vector

ADULT_RENAME = {
    "GLTF_created_0_rootJoint": "Root", "GLTF_created_0_rootJoint_5": "RootOffset", "Hips_25_8": "Hips",
    "LeftUpLeg_2_9": "LeftUpLeg", "LeftLeg_1_10": "LeftLeg", "LeftFoot_0_11": "LeftFoot",
    "RightUpLeg_5_12": "RightUpLeg", "RightLeg_4_13": "RightLeg", "RightFoot_3_14": "RightFoot",
    "Spine_24_15": "Spine", "Spine1_23_16": "Spine1", "Neck_15_24": "Neck", "Head_14_25": "Head", "jaw_13_26": "Jaw",
    "RightShoulder_12_17": "RightShoulder", "RightArm_11_18": "RightArm", "RightForeArm_10_19": "RightForeArm",
    "RightHand_9_20": "RightHand", "RightHand_End_8_21": "RightFinger1", "Rhit_Finger_7_22": "RightFinger2",
    "Rhit_Finger_End_6_23": "RightFinger3",
    "LeftShoulder_22_27": "LeftShoulder", "LeftArm_21_28": "LeftArm", "LeftForeArm_20_29": "LeftForeArm",
    "LeftHand_19_30": "LeftHand", "Left__Finger_18_31": "LeftFinger1", "Left_Finger_17_32": "LeftFinger2",
    "Left_Finger_End_16_33": "LeftFinger3",
}


def rename_adult_bones(armature_obj):
    for old, new in ADULT_RENAME.items():
        b = armature_obj.data.bones.get(old)
        if b:
            b.name = new


def weld(mesh_obj, rel=1e-4):
    """Merges split vertices (UV seams) so the skin moves as one surface. UVs live on face corners
    and are kept."""
    bm = bmesh.new()
    bm.from_mesh(mesh_obj.data)
    ext = max(mesh_obj.dimensions) / max(mesh_obj.matrix_world.to_scale())
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=ext * rel)
    bm.to_mesh(mesh_obj.data)
    bm.free()
    mesh_obj.data.update()


# Baby bone layout as fractions of the baby's height H (feet at 0) and of its half arm span S,
# measured on model C in its T-pose (H = 1.3, S = 0.848 in studs). Character faces -Y, left is +X.
BABY_LAYOUT = {
    "Root": ((0, 0, 0.000), (0, 0, 0.062), None, False),
    "RootOffset": ((0, 0, 0.062), (0, 0, 0.231), "Root", False),
    "Hips": ((0, 0, 0.262), (0, 0, 0.354), "RootOffset", True),
    "Spine": ((0, 0, 0.354), (0, 0, 0.477), "Hips", True),
    "Spine1": ((0, 0, 0.477), (0, 0, 0.615), "Spine", True),
    "Neck": ((0, -0.008, 0.615), (0, -0.015, 0.677), "Spine1", True),
    "Head": ((0, -0.015, 0.677), (0, -0.015, 1.000), "Neck", True),
    "Jaw": ((0, -0.023, 0.731), (0, -0.154, 0.677), "Head", False),
}


def build_baby_rig(mesh_obj, name="BabyC_Armature", arm_z_frac=0.645, shoulder_frac=0.224):
    mw = mesh_obj.matrix_world
    pts = [mw @ v.co for v in mesh_obj.data.vertices]
    zmin = min(p.z for p in pts); zmax = max(p.z for p in pts); H = zmax - zmin
    xmin = min(p.x for p in pts); xmax = max(p.x for p in pts)
    cx = (xmin + xmax) / 2; S = (xmax - xmin) / 2
    ys = sorted(p.y for p in pts); cy = ys[len(ys) // 2]
    az = zmin + arm_z_frac * H
    data = bpy.data.armatures.new(name + "_Rig")
    arm = bpy.data.objects.new(name, data)
    mesh_obj.users_collection[0].objects.link(arm)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode="EDIT")
    eb = data.edit_bones

    def P(fx, fy, fz):  # fx, fy in H units except arms
        return Vector((cx + fx * H, cy + fy * H, zmin + fz * H))

    def add(n, h, t, parent, deform):
        b = eb.new(n)
        b.head, b.tail, b.roll = h, t, 0.0
        if parent:
            b.parent = eb[parent]
        b.use_deform = deform

    for n, (h, t, parent, deform) in BABY_LAYOUT.items():
        add(n, P(*h), P(*t), parent, deform)
    sh = shoulder_frac * S
    for side, s in (("Left", 1), ("Right", -1)):
        L = S - sh
        ax = lambda f: Vector((cx + s * f, cy, az))
        add(side + "Shoulder", P(s * 0.031, 0, 0.615), ax(sh), "Spine1", True)
        add(side + "Arm", ax(sh), ax(sh + 0.38 * L), side + "Shoulder", True)
        add(side + "ForeArm", ax(sh + 0.38 * L), ax(sh + 0.72 * L), side + "Arm", True)
        add(side + "Hand", ax(sh + 0.72 * L), ax(0.849 * S), side + "ForeArm", True)
        add(side + "Finger1", ax(0.849 * S), ax(0.902 * S), side + "Hand", True)
        add(side + "Finger2", ax(0.902 * S), ax(0.949 * S), side + "Finger1", True)
        add(side + "Finger3", ax(0.949 * S), ax(S), side + "Finger2", True)
        add(side + "UpLeg", P(s * 0.077, 0, 0.254), P(s * 0.077, -0.008, 0.138), "Hips", True)
        add(side + "Leg", P(s * 0.077, -0.008, 0.138), P(s * 0.077, 0, 0.046), side + "UpLeg", True)
        add(side + "Foot", P(s * 0.077, 0, 0.046), P(s * 0.077, -0.077, 0.015), side + "Leg", True)
    bpy.ops.object.mode_set(mode="OBJECT")
    weld(mesh_obj)
    for o in bpy.context.view_layer.objects:
        o.select_set(False)
    mesh_obj.select_set(True)
    arm.select_set(True)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.parent_set(type="ARMATURE_AUTO", keep_transform=True)
    return arm
