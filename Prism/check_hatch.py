"""Check the evaluated Hatch half-cycle in headless Blender.

From this directory run
    blender -b blend/Hatch.blend --python-exit-code 1 -P check_hatch.py
Use -- --step 1 for every authored frame from closed through fully open.
Add --verbose to list the designed contacts separately. No writes to the scene.

The default 13 samples are discrete pose checks, not continuous collision tests.
A contact fails if the convex overlap is greater than 0.0001 stud, except for
explicitly listed armor mounts and the telescoping mechanism. This routine checks
across assemblies only, so bevel seams within the same rigid plate are ignored.
Each closed convex block or wedge is a separate object in a named assembly.
"""
from collections import defaultdict
from itertools import combinations
from mathutils.bvhtree import BVHTree
import argparse
import bpy
import sys

EPS = 0.0001  # Numerical tolerance in studs.


def kind(group):
    if group.startswith(("Vane", "Tail")):
        return "moving"
    if group.startswith("Armor"):
        return "lower"
    if group in ("Rise", "Root"):
        return "body"
    raise ValueError(f"Unknown assembly {group}")


class Piece:
    """World vertices and separating axes for one evaluated convex primitive."""
    def __init__(self, ob):
        self.label = ob.get("label", ob.name)
        if ob.get("native_shape") not in ("Part", "WedgePart"):
            raise ValueError(f"Expected a convex box or wedge, got {ob.name}")
        self.vertices = [ob.matrix_world @ v.co for v in ob.data.vertices]
        self.lo = tuple(min(p[i] for p in self.vertices) for i in range(3))
        self.hi = tuple(max(p[i] for p in self.vertices) for i in range(3))
        self.normals = [ob.matrix_world.to_3x3() @ f.normal for f in ob.data.polygons]
        self.edges = [self.vertices[a] - self.vertices[b] for a,b in (e.vertices for e in ob.data.edges)]

    def depth(self, other):
        # SAT rejects coplanar faces and catches complete containment missed by
        # triangle intersections. A negative result means separated solids.
        if any(min(self.hi[i]-other.lo[i], other.hi[i]-self.lo[i]) <= EPS for i in range(3)):
            return 0.0
        best = float("inf")
        axes = self.normals + other.normals
        axes.extend(a.cross(b) for a in self.edges for b in other.edges)
        seen = set()
        for axis in axes:
            if axis.length_squared < 1e-14:
                continue
            unit = axis.normalized()
            key = tuple(round(v, 6) for v in unit)
            if key in seen:
                continue
            seen.add(key)
            left = [unit.dot(v) for v in self.vertices]
            right = [unit.dot(v) for v in other.vertices]
            dist = min(max(left)-min(right), max(right)-min(left))
            if dist <= EPS:
                return 0.0
            best = min(best, dist)
        return best


class Group:
    def __init__(self, name, objects):
        self.name = name
        self.kind = kind(name)
        vertices, triangles, self.source, self.parts = [], [], [], []
        for ob in objects:
            piece = Piece(ob)
            self.parts.append(piece)
            offset = len(vertices)
            vertices.extend(piece.vertices)
            ob.data.calc_loop_triangles()
            for face in ob.data.loop_triangles:
                self.source.append(piece)
                triangles.append(tuple(offset + i for i in face.vertices))
        self.tree = BVHTree.FromPolygons(vertices, triangles, all_triangles=True)

    def contacts(self, other):
        surface = {(self.source[a], other.source[b]) for a,b in self.tree.overlap(other.tree)}
        for p in self.parts:
            for q in other.parts:
                depth = p.depth(q)
                if depth > EPS:
                    yield p, q, depth, ("crossing" if (p,q) in surface else "contained")


def sample(scene, frame):
    scene.frame_set(frame)
    deps = bpy.context.evaluated_depsgraph_get()
    parts = defaultdict(list)
    for item in scene.objects:
        if item.type == 'MESH':
            assert item.parent, f"Ungrouped mesh {item.name}"
            parts[item.parent.name].append(item.evaluated_get(deps))
    groups = [Group(n, obs) for n, obs in sorted(parts.items())]
    expected = {"Root","Rise","TailL","TailR","Vane0L","Vane0R","Vane1L","Vane1R"}
    expected.update("Armor"+str(n) for n in range(6))
    if set(parts) != expected:
        raise ValueError(f"Inconsistent group inventory {set(parts)^expected}")
    for a, b in combinations(groups, 2):
        for p,q,depth,mode in a.contacts(b):
            yield a, p, b, q, depth, mode


def intended(a, p, b, q):
    # Lower shell fastened to the boots, torso and heart emblem.
    if a.kind == "lower" and b.name == "Root":
        return p.label in ("Facet","Shell") and q.label.startswith(("BootPlate","Belly","Heart","Gem","Paw"))
    # Telescoping dragon nested inside the torso; exclude only its mating parts.
    if a.name == "Rise" and b.name == "Root" and q.label.startswith("Belly"):
        return p.label.startswith(("Chest","Neck","Mitten","Head","Snout"))
    return False


def run(step=4, verbose=False):
    scene = bpy.context.scene
    start = scene.frame_current
    frames = sorted({*range(1,50,step),1,25,49})
    logs = defaultdict(list)
    try:
        for f in frames:
            for a,p,b,q,d,mode in sample(scene,f):
                tag = "joint" if intended(a,p,b,q) else "inspect"
                logs[tag,a.name,p.label,b.name,q.label,mode].append((f,d))
    finally:
        scene.frame_set(start)
    for (tag,a,p,b,q,mode), hits in sorted(logs.items()):
        if tag == "joint" and not verbose:
            continue
        deepest = max(hits,key=lambda v:v[1])
        print(f"{tag} {a}.{p} / {b}.{q} {mode} {deepest[1]:.4f} at {deepest[0]}, frames",sorted({f for f,d in hits}))
    count = sum(key[0] == "inspect" for key in logs)
    print("Sampled", frames)
    print(f"Hatch: {len(frames)} frames, {len(logs)-count} designed contact types, {count} contact types to inspect")
    return count


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--step", type=int, choices=range(1,5), default=4)
    parser.add_argument("--verbose",action="store_true")
    args = parser.parse_args(sys.argv[sys.argv.index("--")+1:] if "--" in sys.argv else [])
    if run(args.step, args.verbose):
        raise RuntimeError("Unexpected interpenetration")
