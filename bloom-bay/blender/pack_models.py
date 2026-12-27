"""Build a script-free Edit gallery from frame zero. Only Python 3.9+ is required."""
from pathlib import Path
import json
from xml.etree import ElementTree as ET

HERE = Path(__file__).resolve().parent


def compose(a, b, dx):
    """Apply local CFrame b under group a. CFrames are xyz + row-major 3x3."""
    def row(i, j):
        return a[3 + 3 * i + j]
    p = [a[i] + sum(row(i, k) * b[k] for k in range(3)) for i in range(3)]
    p[0] += dx
    r = [sum(row(i, k) * b[3 + 3 * k + j] for k in range(3))
         for i in range(3) for j in range(3)]
    return p + r


def item(parent, kind, ref):
    node = ET.SubElement(parent, "Item", {"class": kind, "referent": ref})
    return node, ET.SubElement(node, "Properties")


def prop(parent, tag, key, value):
    ET.SubElement(parent, tag, name=key).text = str(value)


def vector(parent, tag, key, values):
    fields = "X Y Z R00 R01 R02 R10 R11 R12 R20 R21 R22".split()
    obj = ET.SubElement(parent, tag, name=key)
    for xyz, v in zip(fields, values):
        ET.SubElement(obj, xyz).text = format(v, ".8g")


def build(pets):
    doc = ET.Element("roblox", version="4")
    root, info = item(doc, "Model", "BloomBay")
    prop(info, "string", "Name", "BloomBay")
    for i, pet in enumerate(pets):
        name = pet["name"]
        model, info = item(root, "Model", name)
        prop(info, "string", "Name", name)
        dx = (i - (len(pets) - 1) / 2) * 5.2
        for n, part in enumerate(pet["parts"]):
            ref = f"{name}{n}"
            node, props = item(model, "Part", ref)
            prop(props, "string", "Name", part["name"])
            for field in ("Anchored", "CanCollide", "CanTouch", "CanQuery", "CastShadow"):
                prop(props, "bool", field, "true" if field == "Anchored" else "false")
            prop(props, "token", "Material", 272)
            prop(props, "Color3uint8", "Color3uint8", 0xff000000 + int(part["color"], 16))
            vector(props, "Vector3", "size", part["size"])
            cf = compose(pet["frames"][0][part["group"]], part["cf"], dx)
            vector(props, "CoordinateFrame", "CFrame", cf)
            _, mesh = item(node, "SpecialMesh", "mesh" + ref)
            prop(mesh, "token", "MeshType", 3)
            node.tail = "\n"
    data = ET.tostring(doc, encoding="utf-8")
    (HERE.parent / "BloomBay.rbxmx").write_bytes(data + b"\n")
    print("Exported", len(pets), "models and", sum(len(p["parts"]) for p in pets), "parts")


if __name__ == "__main__":
    build(json.loads((HERE / "take.json").read_text("utf-8"))["pets"])
