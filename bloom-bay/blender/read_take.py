"""Extract the JSON chunks written by sample.luau. Supply Roblox XML and a new .json path."""
import argparse
import json
from pathlib import Path
import xml.etree.ElementTree as ET


def extract(source):
    doc = ET.parse(source)
    matches = [f for f in doc.iter("Item") if f.get("class") == "Folder" and
               f.findtext("./Properties/string[@name='Name']") == "BloomBayExport"]
    if len(matches) != 1:
        raise ValueError("Save exactly one BloomBayExport folder as XML")
    chunks = {}
    for value in matches[0].findall("Item[@class='StringValue']"):
        name = value.findtext("./Properties/string[@name='Name']")
        chunks[name] = value.findtext("./Properties/string[@name='Value']")
    text = "".join(chunks[f"Part{i+1:03}"] for i in range(len(chunks)))
    data = json.loads(text)
    if data["fps"] != 24 or len(data["pets"]) != 5 or any(len(p["frames"]) != 97 for p in data["pets"]):
        raise ValueError("Expected 5 complete loops at 24 fps")
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    take = extract(args.source)
    with args.output.open("x", encoding="utf-8", newline="\n") as stream:
        json.dump(take, stream, separators=(",", ":"))
        stream.write("\n")
    print("Recovered", [pet["name"] for pet in take["pets"]])
