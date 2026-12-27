"""Bake Bloom Bay's edited CTRL transforms into a new standalone Studio place.

From bloom-bay/blender, run
blender -b Edited.blend --python-exit-code 1 -P to_studio.py -- ../Edited.rbxlx

Keep take.json and ../BloomBay.rbxlx from the same build beside this script.
Edit CTRL objects only. The lineup roots position the preview and are removed.
Frames 1 and 97 must match. Studio plays 1..96, interpolating back to 1.
"""
import json
import math
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

import bpy
from mathutils import Matrix

HERE = Path(__file__).resolve().parent
TO_STUDIO = Matrix(((1, 0, 0, 0), (0, 0, 1, 0), (0, -1, 0, 0), (0, 0, 0, 1)))
NAMES = ["Pip", "Miso", "Tack", "Luma", "Biscuit"]
PLAYER = """local clips = {}
for n = 1, 4 do
    local block = require(script:WaitForChild("BloomClip" .. n))
    for j = 1, 24 do clips[(n-1)*24+j] = block[j] end
end

function Pet.pose(i,time)
    local f = (time % 4)*24
    local k = math.floor(f)
    local a = assert(clips[k%96+1][i], "Unknown pet")
    local b = clips[(k+1)%96+1][i]
    local pose = {}
    for group, cf in a do pose[group] = cf:Lerp(b[group],f-k) end
    return pose
end

"""


def rigid(obj, frame):
    m = obj.matrix_world.copy()
    r = m.to_3x3()
    error = r.transposed() @ r - Matrix.Identity(3)
    if (not all(math.isfinite(v) for row in m for v in row)
            or abs(r.determinant()-1) > 1e-5
            or max(abs(v) for row in error for v in row) > 1e-5):
        raise ValueError(f"{obj.name}, frame {frame}: remove scale, reflection or shear")
    return m


def sample(scene, take):
    if (scene.frame_start, scene.frame_end) != (1, 96) or scene.render.fps / scene.render.fps_base != 24:
        raise ValueError("Use playback frames 1..96 at 24 fps and a closing key at 97")
    if take["fps"] != 24 or [p["name"] for p in take["pets"]] != NAMES:
        raise ValueError("Expected the Bloom Bay take in original pet order")
    rigs = []
    for pet in take["pets"]:
        name = pet["name"]
        root = scene.objects[name]
        groups = sorted({part["group"] for part in pet["parts"]})
        controls = {g: scene.objects[f"CTRL {name} | {g}"] for g in groups}
        if any(c.parent != root for c in controls.values()):
            raise ValueError(f"Keep {name}'s controls parented to the lineup root")
        rigs.append((root, controls))

    first, frames = {}, []
    for frame in range(1, 98):
        scene.frame_set(frame)
        row = []
        for root, controls in rigs:
            back = TO_STUDIO @ rigid(root, frame).inverted()
            pose = []
            for group, ctrl in controls.items():
                m = back @ rigid(ctrl, frame) @ TO_STUDIO.transposed()
                values = [*m.translation, *(v for r in m.to_3x3() for v in r)]
                if frame == 1:
                    first[ctrl.name] = values
                if frame == 97 and max(abs(a-b) for a, b in zip(values, first[ctrl.name])) > 1e-5:
                    raise ValueError(f"{ctrl.name}: frame 97 must match frame 1")
                nums = ",".join(f"{v:.7g}" for v in values)
                pose.append(f"[{json.dumps(group)}]=C({nums})")
            row.append("{" + ",".join(pose) + "}")
        if frame <= 96:
            frames.append("{" + ",\n".join(row) + "}")
    return frames


def export(output):
    if output.exists() or output.suffix.lower() != ".rbxlx":
        raise ValueError("Choose a new .rbxlx output path")
    tree = ET.parse(HERE.parent / "BloomBay.rbxlx")
    module = tree.find(".//Item[@referent='BloomPets']")
    source = module.find("./Properties/ProtectedString[@name='Source']")
    start = source.text.index("function Pet.pose(i,time)")
    end = source.text.index("function Pet.new(index,parent)", start)
    if module.findall("Item") or "local clips =" in source.text:
        raise ValueError("Use the original procedural BloomBay.rbxlx")
    take = json.loads((HERE / "take.json").read_text(encoding="utf-8-sig"))
    frames = sample(bpy.context.scene, take)
    source.text = source.text[:start] + PLAYER + source.text[end:]
    for n in range(4):
        name = f"BloomClip{n+1}"
        chunk = ET.SubElement(module, "Item", {"class": "ModuleScript", "referent": name})
        props = ET.SubElement(chunk, "Properties")
        ET.SubElement(props, "string", name="Name").text = name
        data = ET.SubElement(props, "ProtectedString", name="Source")
        data.text = "local C = CFrame.new\nreturn {\n" + ",\n".join(frames[24*n:24*n+24]) + "\n}\n"
    for script in module.iter("ProtectedString"):
        if len(script.text.encode("utf-8")) >= 200000:
            raise ValueError("Animation module too large for Studio")
    with output.open("xb") as stream:
        tree.write(stream, encoding="utf-8", xml_declaration=False)
    print(f"Wrote {output} with five sampled loops, 96 frames each at 24 fps")


if __name__ == "__main__":
    if not bpy.app.background or "--" not in sys.argv or len(sys.argv) != sys.argv.index("--")+2:
        raise SystemExit("Run background Blender with -- new-place.rbxlx")
    export(Path(sys.argv[-1]).resolve())
