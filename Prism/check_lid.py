"""Saved motion checks for Munch and Cabana, run from a fresh Blender process.

blender --background --factory-startup --python-exit-code 1 -P check_lid.py

Units are studs. In these Blender files +Z is height and -Y is forward.
All meshes from make.py are convex rigid blocks or triangular prisms.
"""
import math
from pathlib import Path
import bpy

HERE = Path(__file__).resolve().parent
EPS = 1e-4


class Solid:
    def __init__(self, obj):
        self.obj = obj
        self.name = obj["label"]
        self.points = [obj.matrix_world @ v.co for v in obj.data.vertices]
        self.bounds = [(min(a), max(a)) for a in zip(*self.points)]

    def edges(self):
        for edge in self.obj.data.edges:
            a, b = edge.vertices
            yield self.points[b] - self.points[a]

    def normals(self):
        for face in self.obj.data.polygons:
            a, b, c = (self.points[j] for j in face.vertices[:3])
            yield (b-a).cross(c-a)

    def project(self, axis):
        values = [v.dot(axis) for v in self.points]
        return min(values), max(values)


def axis_gap(a, b):
    return max(a[0]-b[1], b[0]-a[1])


def clearance(a, b):
    """Conservative separation. Narrow phase checks both face and edge axes."""
    gap = max(map(axis_gap, a.bounds, b.bounds))
    if gap >= -EPS:
        return gap
    axes = list(a.normals()) + list(b.normals())
    axes.extend(u.cross(v) for u in a.edges() for v in b.edges())
    for axis in axes:
        if axis.length_squared > 1e-12:
            axis.normalize()
            gap = max(gap, axis_gap(a.project(axis), b.project(axis)))
    return gap


def check(asset, group):
    path = HERE / 'blend' / (asset + '.blend')
    assert 'FINISHED' in bpy.ops.wm.open_mainfile(filepath=str(path), load_ui=False)
    scene = bpy.context.scene
    scene.frame_set(1)
    bpy.context.view_layer.update()
    driver = bpy.data.objects[group]
    moving = [o for o in driver.children_recursive if o.type == 'MESH']
    static = [Solid(o) for o in scene.objects if o.type == 'MESH' and o not in moving]
    assert static and moving
    # Pivots and end caps intentionally meet the chest lid at the hinge.
    targets = [obj for obj in static if obj.name not in ('Pivot', 'Endcap')]
    errors = {}
    tooth_gap = math.inf
    lowest = math.inf
    for step in range(193):
        frame = 1 + step * .5
        scene.frame_set(int(frame), subframe=frame % 1)
        bpy.context.view_layer.update()
        solids = [Solid(o) for o in moving]
        floor = min(s.bounds[2][0] for s in solids)
        lowest = min(lowest, floor)
        assert floor >= -EPS, (asset, frame, 'below floor', floor)
        if group == 'Lid':
            teeth = [s for s in solids if s.name == 'Tooth']
            assert teeth
            if frame in (1, 97):
                # Enclosed by the four inside walls and below the upper rail.
                assert all(abs(v.x) < 1.973 and abs(v.y) < 1.3955 and .953 < v.z < 1.911
                           for tooth in teeth for v in tooth.points)
            if frame == 49:
                angle = math.degrees(driver.matrix_world.to_quaternion().angle)
                assert abs(angle - 100) < .001, angle
        else:
            assert any(s.name == 'Deck' for s in solids)
            if frame == 49:
                assert abs(floor) < EPS, floor
                assert min(s.bounds[0][0] for s in solids) > max(s.bounds[0][1] for s in static)
        for obj in solids:
            is_tooth = obj.name == 'Tooth'
            for target in static if is_tooth else targets:
                gap = clearance(obj, target)
                if is_tooth:
                    tooth_gap = min(tooth_gap, gap)
                if gap < -EPS:
                    key = (obj.name, target.name)
                    if key not in errors or gap < errors[key][0]:
                        errors[key] = (gap, frame)
    print(asset, '193 half-frame samples, including both endpoints')
    if group == 'Lid':
        print('Lid angle %.4f degrees, minimum tooth clearance >= %.5f studs' %
              (angle, tooth_gap))
    else:
        print('Minimum hut height %.5f studs' % lowest)
    if errors:
        print('Intersections (signed depth, frame)', errors)
    return not errors


if __name__ == '__main__':
    assert bpy.app.background, 'Run this check in a fresh background process.'
    ok = [check('Munch', 'Lid'), check('Cabana', 'Hut')]
    assert all(ok), 'A moving part intersects the stationary model'
