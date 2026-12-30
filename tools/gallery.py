"""Extract script-free models and a clean gallery from a saved Studio test copy."""
from copy import deepcopy
import xml.etree.ElementTree as ET

KEEP = set("""
Name AttributesSerialize NeedsPivotMigration PrimaryPart ScaleFactor Anchored CastShadow CanCollide CanQuery CanTouch Transparency
Color3uint8 CFrame Material Reflectance shape size TopSurface BottomSurface WorldPivotData
Visible FogColor FogStart FogEnd Brightness Ambient LightingStyle OutdoorAmbient ShadowSoftness TimeOfDay
ExposureCompensation GlobalShadows PrioritizeLightingQuality CameraType Focus FieldOfView
""".split())
CLASSES = {"Model", "Folder", "Part", "WedgePart", "Attachment", "Workspace", "Lighting", "Camera"}


def named(parent, key):
    matches = [c for c in parent.findall("Item")
               if c.findtext("Properties/string[@name='Name']") == key]
    if len(matches) != 1:
        raise ValueError(f"Expected a single {key}")
    return matches[0]


def clean(node, recurse=True):
    kind = node.get("class")
    if kind not in CLASSES:
        raise ValueError(f"Unexpected class {kind}")
    item = ET.Element("Item", {"class": kind})
    props = ET.SubElement(item, "Properties")
    for prop in node.find("Properties"):
        key = prop.get("name")
        if key in KEEP and (key != "AttributesSerialize" or kind == "Model"):
            copy = deepcopy(prop)
            if key == "AttributesSerialize":
                copy.text = "".join((copy.text or "").split())
            props.append(copy)
    if recurse:
        for child in node.findall("Item"):
            item.append(clean(child))
    return item


def export(path, *nodes):
    doc = ET.Element("roblox", version="4")
    ET.SubElement(doc, "External").text = "null"
    ET.SubElement(doc, "External").text = "nil"
    for n in nodes:
        doc.append(deepcopy(n))
    for n, item in enumerate(doc.iter("Item")):
        item.set("referent", f"RBX{n+1:032X}")
    world = doc.find("Item[@class='Workspace']")
    if world is not None:
        cam = world.find("Item[@class='Camera']")
        ET.SubElement(world.find("Properties"), "Ref", name="CurrentCamera").text = cam.get("referent")
    for node in doc.iter():
        node.tail = "\n" if node.tag == "Item" else ""
        if node.text and not node.text.strip():
            node.text = ""
    path.write_bytes(ET.tostring(doc, encoding="utf-8") + b"\n")
    print("Saved", path.name)
