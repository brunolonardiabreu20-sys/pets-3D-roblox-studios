"""Build an animated Blender 5.2 lineup from Studio ellipsoids and group poses.

blender -b -t 3 --factory-startup --python-exit-code 1 -P bake_pets.py -- take.json Pets.blend
Run in a fresh background process. The output path must be new.
"""

import json
import math
from pathlib import Path
import sys

import bmesh
import bpy
from bpy_extras import anim_utils
from mathutils import Color, Matrix, Vector

# One stud is one scene unit. Roblox +Z faces the camera at Blender -Y.
BASIS = Matrix(((1, 0, 0, 0), (0, 0, -1, 0), (0, 1, 0, 0), (0, 0, 0, 1)))


def transform(row):
    if len(row) != 12 or not all(math.isfinite(x) for x in row):
        raise ValueError("Expected a finite CFrame.GetComponents() row")
    x, y, z, *r = row
    m = Matrix(((*r[:3], x), (*r[3:6], y), (*r[6:], z), (0, 0, 0, 1)))
    if abs(m.determinant() - 1) > 1e-3:
        raise ValueError(f"Expected rigid rotation in {row!r}")
    return BASIS @ m @ BASIS.transposed()


def add(collection, name, data=None):
    ob = bpy.data.objects.new(name, data)
    if ob.name != name:
        raise ValueError(f"Duplicate or long object name {name!r}")
    collection.objects.link(ob)
    return ob


def palette(color, cache):
    if color in cache:
        return cache[color]
    rgb = bytes.fromhex(color.lstrip("#"))
    rgba = (*Color(tuple(x / 255 for x in rgb)).from_srgb_to_scene_linear(), 1)
    mat = bpy.data.materials.new("Pigment " + color)
    mat.diffuse_color = rgba
    shader = next(n for n in mat.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
    shader.inputs["Base Color"].default_value = rgba
    shader.inputs["Roughness"].default_value = .38
    cache[color] = mat
    return mat


def ellipsoid(size, color, meshes, colors):
    dims = (size[0], size[2], size[1])
    if not all(x > 0 and math.isfinite(x) for x in dims):
        raise ValueError(f"Invalid dimensions {dims}")
    # Keep scale applied and share matching primitive/material pairs.
    key = dims, color
    if key in meshes:
        return meshes[key]
    mesh = bpy.data.meshes.new(f"Oval {len(meshes)+1:03}")
    bm = bmesh.new()
    bm.loops.layers.uv.new("UVMap")
    n = 24 if max(dims) >= 1.25 else 16 if max(dims) >= .32 else 12
    bmesh.ops.create_uvsphere(bm, u_segments=n, v_segments=n // 2,
                              radius=.5, calc_uvs=True)
    bmesh.ops.scale(bm, vec=Vector(dims), verts=list(bm.verts))
    for f in bm.faces:
        f.smooth = True
    bm.to_mesh(mesh)
    bm.free()
    mesh.update()
    mesh.materials.append(palette(color, colors))
    meshes[key] = mesh
    return mesh


def animate(control, action, poses):
    slot = action.slots.new(id_type="OBJECT", name=control.name)
    ad = control.animation_data_create()
    ad.action = action
    ad.action_slot = slot
    control.rotation_mode = "QUATERNION"
    cb = anim_utils.action_ensure_channelbag_for_slot(action, slot)
    quats = []
    for m in poses:
        q = m.to_quaternion()
        if quats:
            q.make_compatible(quats[-1])
        quats.append(q)
    for path, keys in (("location", [m.translation for m in poses]),
                       ("rotation_quaternion", quats)):
        for i in range(len(keys[0])):
            curve = cb.fcurves.ensure(path, index=i)
            curve.keyframe_points.add(len(keys))
            coords = [v for j, key in enumerate(keys, 1) for v in (j, key[i])]
            curve.keyframe_points.foreach_set("co", coords)
            for point in curve.keyframe_points:
                point.interpolation = "LINEAR"
            curve.update()


def lineup(pets):
    meshes, colors = {}, {}
    lo, hi = Vector((1e8,)*3), Vector((-1e8,)*3)
    for index, pet in enumerate(pets):
        name = pet["name"]
        col = bpy.data.collections.new(name)
        bpy.context.scene.collection.children.link(col)
        root = add(col, name)
        root.empty_display_size = .23
        root.location.x = (index - (len(pets)-1)/2) * 5
        action = bpy.data.actions.new(name + "_Loop")
        action.use_fake_user = True
        groups, poses = {}, {}
        for group in sorted({part["group"] for part in pet["parts"]}):
            ctrl = add(col, f"CTRL {name} | {group}")
            ctrl.parent = root
            ctrl.empty_display_type = "PLAIN_AXES"
            ctrl.empty_display_size = .12
            poses[group] = [transform(row[group]) for row in pet["frames"]]
            animate(ctrl, action, poses[group])
            groups[group] = ctrl
        for n, part in enumerate(pet["parts"], 1):
            geo = ellipsoid(part["size"], part["color"], meshes, colors)
            ob = add(col, f"{name} {n:03} {part['name']}", geo)
            ob.parent = groups[part["group"]]
            local = transform(part["cf"])
            ob.matrix_basis = local
            ob.color = geo.materials[0].diffuse_color
            # Exact axis-aligned extrema for each transformed ellipsoid.
            radii = Vector((part["size"][0], part["size"][2], part["size"][1])) / 2
            for pose in poses[part["group"]]:
                m = pose @ local
                for i in range(3):
                    span = math.sqrt(sum((m[i][j]*radii[j])**2 for j in range(3)))
                    center = m[i][3]+root.location[i]
                    lo[i], hi[i] = min(lo[i], center-span), max(hi[i], center+span)
    return lo, hi


def preview(scene, lo, hi):
    col = bpy.data.collections.new("Portrait camera and lighting")
    scene.collection.children.link(col)
    center, span = (hi + lo) * .5, hi - lo
    cam = add(col, "Lineup", bpy.data.cameras.new("Lineup"))
    cam.location = center + Vector((0, -45, 7.5))
    cam.rotation_euler = (center - cam.location).to_track_quat("-Z", "Y").to_euler()
    cam.data.type = "ORTHO"
    cam.data.ortho_scale = max(span.x, (span.z + .167*span.y)*3.2)*1.11
    cam.data.clip_end = 200
    scene.camera = cam
    scene.render.resolution_x, scene.render.resolution_y = 2304, 720
    scene.render.resolution_percentage = 100
    scene.view_settings.view_transform = "Standard"
    scene.render.engine = "BLENDER_WORKBENCH"
    scene.world = bpy.data.worlds.new("Iris")
    scene.world.color = (.022, .034, .094)
    for x in (-8, 8):
        lamp = add(col, f"Softbox {x}", bpy.data.lights.new(f"Softbox {x}", type="AREA"))
        lamp.data.energy, lamp.data.shape, lamp.data.size = 1600, "DISK", 9
        lamp.location = (x, -6, 10)
        lamp.rotation_euler = (Vector((x*.75, 0, 1)) - lamp.location).to_track_quat("-Z","Y").to_euler()
    for area in bpy.context.screen.areas:
        if area.type == "VIEW_3D":
            space = area.spaces.active
            space.region_3d.view_perspective = "CAMERA"
            space.region_3d.view_camera_zoom = 14
            space.overlay.show_overlays = False
            space.shading.type = "SOLID"
            space.shading.light, space.shading.color_type = "STUDIO", "MATERIAL"
            space.shading.background_type = "WORLD"
    sh = scene.display.shading
    sh.light, sh.color_type = "STUDIO", "MATERIAL"
    sh.background_type = "WORLD"
    sh.show_object_outline = False


def bake(source, output):
    if not bpy.app.background or output.exists() or output.suffix.lower() != ".blend":
        raise ValueError("Run in background with a new .blend output filename")
    data = json.loads(source.read_text(encoding="utf-8-sig"))
    pets = data["pets"]
    count = len(pets[0]["frames"])
    if count < 3 or any(len(p["frames"]) != count for p in pets):
        raise ValueError("All pets must have the same loop length")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    scene.render.fps = int(data["fps"])
    # A duplicated closing key is kept for editing but not replayed twice.
    scene.frame_start, scene.frame_end = 1, count-1
    scene.timeline_markers.new("Loop start", frame=1)
    scene.timeline_markers.new("Closing key", frame=count)
    preview(scene, *lineup(pets))
    scene.frame_set(1)
    result = bpy.ops.wm.save_as_mainfile(filepath=str(output), compress=True)
    if "FINISHED" not in result:
        raise RuntimeError("Unable to save scene")
    print(f"{len(pets)} pets, {count-1} playback frames plus closing key, "
          f"{len(bpy.data.meshes)} mesh datablocks, {len(bpy.data.materials)} materials")


if __name__ == "__main__":
    source, output = [Path(s).resolve() for s in sys.argv[sys.argv.index("--")+1:]]
    bake(source, output)
