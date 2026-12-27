"""Compare each Blender pose, mesh, material and loop seam with the source take.

blender -b -t 3 --factory-startup Pets.blend --python-exit-code 1 -P check_pets.py -- take.json
"""

import json
import math
from pathlib import Path
import sys

import bpy
from bpy_extras import anim_utils
from mathutils import Matrix, Vector


def cf(row):
    x, y, z, *r = row
    return Matrix(((*r[:3], x), (*r[3:6], y), (*r[6:], z), (0, 0, 0, 1)))


def measure(data):
    scene = bpy.context.scene
    pets = data["pets"]
    count = len(pets[0]["frames"])
    assert scene.frame_start == 1 and scene.frame_end == count-1
    assert scene.render.fps/scene.render.fps_base == data["fps"]
    assert scene.camera.data.type == "ORTHO"
    to_studio = Matrix(((1,0,0,0),(0,0,1,0),(0,-1,0,0),(0,0,0,1)))
    to_blender = to_studio.transposed()
    all_parts, groups = [], []
    report = {}
    for index, pet in enumerate(pets):
        name = pet["name"]
        root = scene.objects[name]
        x = 5*(index-(len(pets)-1)/2)
        assert (root.location-Vector((x, 0, 0))).length < .00001
        action = bpy.data.actions[name+"_Loop"]
        assert action.use_fake_user
        names = {part["group"] for part in pet["parts"]}
        assert len(names) == len(action.slots)
        controls = {}
        for n in names:
            ctrl = scene.objects[f"CTRL {name} | {n}"]
            assert ctrl.parent == root and ctrl.rotation_mode == "QUATERNION"
            ad = ctrl.animation_data
            assert ad.action == action
            cb = anim_utils.action_get_channelbag_for_slot(action, ad.action_slot)
            assert len(cb.fcurves) == 7
            for curve in cb.fcurves:
                assert len(curve.keyframe_points) == count
                for i, k in enumerate(curve.keyframe_points, 1):
                    assert (k.co.x, k.interpolation) == (i, "LINEAR")
            groups.append(ctrl)
            controls[n] = ctrl
        tris = []
        for n, part in enumerate(pet["parts"], 1):
            obj = scene.objects[f"{name} {n:03} {part['name']}"]
            assert obj.type=="MESH" and obj.parent==controls[part["group"]]
            mesh = obj.data
            assert len(mesh.uv_layers) and all(f.use_smooth for f in mesh.polygons)
            triangles = sum(len(f.vertices)-2 for f in mesh.polygons)
            assert 0 < triangles <= 20000
            tris.append(triangles)
            rgb = bytes.fromhex(part["color"].lstrip("#"))
            mat = obj.material_slots[0].material
            for channel, byte in zip(mat.diffuse_color, rgb):
                v = byte/255
                linear = ((v+.055)/1.055)**2.4 if v>.04045 else v/12.92
                assert abs(channel-linear) < 1e-5
            sx, sy, sz = part["size"]
            bounds = [Vector((*pt, 1)) for pt in obj.bound_box]
            for axis, size in enumerate((sx, sz, sy)):
                assert abs(max(p[axis] for p in bounds) - size/2) < 1e-4
                assert abs(min(p[axis] for p in bounds) + size/2) < 1e-4
            all_parts.append((obj, pet["frames"], part["group"], cf(part["cf"]), bounds,
                              Matrix.Translation((-x, 0, 0))))
        report[name] = dict(parts=len(tris), controls=len(names), triangles=sum(tris),
                            triangles_per_mesh=sorted(set(tris)))
    previous, first = {}, {}
    pos, basis, seam = 0., 0., 0.
    margin = 1.
    cam, r = scene.camera, scene.render
    scene.frame_set(1)
    screen = cam.calc_matrix_camera(bpy.context.evaluated_depsgraph_get(),
                                    x=r.resolution_x, y=r.resolution_y) @ cam.matrix_world.inverted()
    for i in range(count):
        scene.frame_set(i+1)
        for g in groups:
            q = g.rotation_quaternion.copy()
            assert q.dot(previous.get(g,q)) >= 0, (g.name, i, "quaternion reversal")
            previous[g] = q
            if i==0:
                first[g] = g.matrix_world.copy()
            elif i==count-1:
                seam=max(seam,max(abs(v) for row in g.matrix_world-first[g] for v in row))
        for obj, rows, group, local, bounds, off in all_parts:
            expected = cf(rows[i][group]) @ local
            actual = to_studio @ off @ obj.matrix_world @ to_blender
            delta = expected - actual
            pos=max(pos,delta.translation.length)
            basis=max(basis,max(abs(v) for row in delta.to_3x3() for v in row))
            clip = screen @ obj.matrix_world
            for point in bounds:
                x, y, z, w = clip @ point
                margin = min(margin, .5*(1-max(abs(x/w),abs(y/w))))
    print(json.dumps(dict(pets=report, poses=count*len(all_parts),
                          max_position_error=pos, max_basis_error=basis,
                          max_seam_error=seam, camera_clearance=margin), indent=2))
    assert pos<.0001 and basis<.0001 and seam<.0001 and margin>0


if __name__ == "__main__":
    take = Path(sys.argv[sys.argv.index("--")+1])
    measure(json.loads(take.read_text(encoding="utf-8-sig")))
