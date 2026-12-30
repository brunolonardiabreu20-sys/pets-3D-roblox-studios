"""Compare the five editable Facets models with their placements in the gallery."""
import argparse
import math
from pathlib import Path
from xml.etree import ElementTree as ET

HERE = Path(__file__).resolve().parent
NAMES = ("Miso", "Captain", "Turbo", "Bonsai", "Quartz")
PARTS = {"Part", "WedgePart"}
ALLOWED = PARTS | {"Folder", "Model", "Attachment", "PointLight"}
AXES = "X Y Z R00 R01 R02 R10 R11 R12 R20 R21 R22".split()
EPS = 1e-4


def prop(item, key):
    return item.findtext(f"Properties/*[@name='{key}']")


def named(parent, name):
    matches = [o for o in parent.findall("Item") if prop(o, "Name") == name]
    if len(matches) != 1:
        raise ValueError(f"Expected one {name}, found {len(matches)}")
    return matches[0]


def frame(item, label):
    path = ("*[@name='WorldPivotData']/CFrame" if item.get("class") == "Model"
            else "*[@name='CFrame']")
    cf = item.find("Properties/" + path)
    if cf is None:
        raise ValueError(f"{label} missing transform")
    values = [float(cf.findtext(axis, "nan")) for axis in AXES]
    if not all(map(math.isfinite, values)):
        raise ValueError(f"{label} incomplete or nonfinite transform")
    return values


def compare(local, placed, offset, label, root=False):
    kind = local.get("class")
    if kind not in ALLOWED or placed.get("class") != kind:
        raise ValueError(f"{label} unexpected or mismatched class {kind}")
    if prop(local, "Name") != prop(placed, "Name"):
        raise ValueError(f"{label} name differs in gallery")
    if kind in PARTS:
        for part in (local, placed):
            if kind == "Part" and prop(part, "shape") != "1":
                raise ValueError(f"{label} must be a block")
            if prop(part, "Anchored") != "true":
                raise ValueError(f"{label} unanchored")
            for key in ("CanCollide", "CanTouch", "CanQuery"):
                if prop(part, key) != "false":
                    raise ValueError(f"{label} {key} must be false")
    if kind in PARTS or kind in ("Attachment", "Model"):
        expected, actual = frame(local, label), frame(placed, label)
        if root and any(abs(v) > EPS for v in expected[:3]):
            raise ValueError(f"{label} standalone pivot must be at ground origin")
        if kind != "Attachment":  # Attachment frames are relative to their parent.
            expected[0] += offset
        for axis, a, b in zip(AXES, expected, actual):
            if abs(a - b) > EPS:
                raise ValueError(f"{label} gallery {axis} expected {a}, found {b}")
    children, peers = local.findall("Item"), placed.findall("Item")
    if len(children) != len(peers):
        raise ValueError(f"{label} child counts differ")
    count = int(kind in PARTS)
    for a, b in zip(children, peers):
        count += compare(a, b, offset, f"{label}/{prop(a, 'Name')}")
    return count


def main(directory):
    world = ET.parse(directory / "Facets.rbxlx").find("Item[@class='Workspace']")
    if world is None:
        raise ValueError("Missing Workspace")
    lab = named(world, "FacetLab")
    for index, name in enumerate(NAMES):
        items = ET.parse(directory / "models" / f"{name}.rbxmx").findall("Item")
        if len(items) != 1 or items[0].get("class") != "Model":
            raise ValueError(f"{name} must contain one top-level Model")
        count = compare(items[0], named(lab, name), 120 * index, name, root=True)
        if not count:
            raise ValueError(f"{name} has no editable parts")
        print(f"{name}: {count} anchored parts, gallery X = {120 * index}")
    print("PASS")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("directory", nargs="?", type=Path, default=HERE)
    main(cli.parse_args().directory)
